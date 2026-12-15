Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354486;
	b=zGXUYwMK0pPzgPx+ZlVQ/fUZtZBr/Syt1jESlCDPnzHp5ZU0USLLioOZqqYKbz9y7QPO
	 ner+AMPECaIrI+vpqJ8ItaRGDuqXXCNNM6a5HQpSdmLYoKsL+kP+WC3Fx6zkd/l7CWkti
	 9GJ7Jd46uRmsqHsSUeeABFDJDt9tdX4YOJF6lIdw4mb8//hdKlDWz/uYzFbdoFocVviKl
	 NGtlluV0wfdNWHYsYTJnIdpb2CoCe2fKqSYDWR0MvsqCllZM+nlQw+57JAySn0BkfVS2v
	 UapoS42Fh0CzE/90XnRwjuiP77eEKuCwbtJjb3BAlSdlraKAD3aGwNazvVpxz6J3r8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354486;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WSvPXm0ElUqeKTe2PZrzVKKRTMFY1gMaPdEuGs/Bgow=;
	b=sdkr3d347sXrujzGBmAYmRgsBVffDU0gkRwWQv3lorDNU45UL+WGvQLKZnsddB20W+pi
	 UmUsxHuYziYTofc+F04BzYNHAgk57q9ell6T/JyQSsDkN/ZFj3IJMueOHximJQJ9lD0nq
	 ozZdso8KpNovnFMdssrYq8fR4Qcp4gwL8MdocIiU88CxfzEihTDaijzVWiWMFWpUnXXVh
	 b12VxrNaibO0+36IzZREQEYguK2zX1+o80QXK6+l26+45zI1cGJMAxYPf5vjXUsBv6GsR
	 UO3WloKahdaVatdolbDAVn8l9r4Uli4eYXMxGpTPJ+ArXbGCc0b6TVritcpzyEx3Gug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8C7SetG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F36606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8C7SetG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7401F01567;
	Tue, 15 Dec 2026 17:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354486;
	bh=WSvPXm0ElUqeKTe2PZrzVKKRTMFY1gMaPdEuGs/Bgow=;
	h=From:To:Cc:Subject:Date;
	b=i8C7SetG29nMLERUGJKlvy0jbDN4TehB5JVLXooSR+fBVhO3smSe/ZtvpsVv3bZV8
	 nYp/W2Ihh7vlPM2634Zt1zp8hLiU7RCEmyBeGJQ50EiDWc/F6AlQUxAV3kq6GTeuAK
	 hGjJEmNgN6GbC3ximrPrTRxg1Y+4grT3L6vSxMC7T4a539BdXuWxzxEbJ0Xwu0mGxY
	 iUoq9EclXBI8S83TpEiRmustvswKde9MTKvZE+R5MAUR7WT+w5ekyXG2rW4JHmBU4P
	 zK51q5AHkcX63DYvG+wJN7dna0dQUA0E+PA9DMdPClwagwbujvUvmHNWKCjS4292QI
	 5iu2XTygInw9g==
From: Sasha Levin <sashal@kernel.org>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ying Xue <ying.xue@windriver.com>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: [PATCH net] tipc: free nested messages that tipc_data_input() does not take
Date: Tue, 15 Dec 2026 12:08:02 -0500
Message-ID: <20261215170802.852106-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tipc_data_input() returns false without consuming the buffer for
MSG_BUNDLER, TUNNEL_PROTOCOL, MSG_FRAGMENTER and BCAST_PROTOCOL messages
and leaves them to its caller. tipc_link_rcv() and tipc_link_tnl_rcv()
act on that, but tipc_link_input() ignores the result for the messages
it extracts from a bundle and for a reassembled fragmented message. When
one of those is again of the four kinds above, nobody frees it and the
receiving node leaks the buffer.

The transmit side does not nest messages this way, so free the buffer in
both places.

Found while reading the code around a lock recursion reported by
slockdep.

Fixes: c637c1035534 ("tipc: resolve race problem at unicast message reception")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/link.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/tipc/link.c b/net/tipc/link.c
index ce6739d6cbba6..1f674481948c6 100644
--- a/net/tipc/link.c
+++ b/net/tipc/link.c
@@ -1306,15 +1306,18 @@ static int tipc_link_input(struct tipc_link *l, struct sk_buff *skb,
 		skb_queue_head_init(&tmpq);
 		l->stats.recv_bundles++;
 		l->stats.recv_bundled += msg_msgcnt(hdr);
-		while (tipc_msg_extract(skb, &iskb, &pos))
-			tipc_data_input(l, iskb, &tmpq);
+		while (tipc_msg_extract(skb, &iskb, &pos)) {
+			if (!tipc_data_input(l, iskb, &tmpq))
+				kfree_skb(iskb);
+		}
 		tipc_skb_queue_splice_tail(&tmpq, inputq);
 		return 0;
 	} else if (usr == MSG_FRAGMENTER) {
 		l->stats.recv_fragments++;
 		if (tipc_buf_append(reasm_skb, &skb)) {
 			l->stats.recv_fragmented++;
-			tipc_data_input(l, skb, inputq);
+			if (!tipc_data_input(l, skb, inputq))
+				kfree_skb(skb);
 		} else if (!*reasm_skb && !link_is_bc_rcvlink(l)) {
 			pr_warn_ratelimited("Unable to build fragment list\n");
 			return tipc_link_fsm_evt(l, LINK_FAILURE_EVT);
-- 
2.53.0

