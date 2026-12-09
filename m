Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782067;
	b=EZlPzPUyA8jTxlHjF0vYJ/9l9bC0T/a1dyJZfR5Q1RY5V9KoxkekWfSgUvLtSADjPiUx
	 GDruH5fgmUFUYF4/isxAIxrR6Qw1D4SMJbSfGZiEtjHQyiIN6PwU4y2SldtGm1ytRQzvP
	 3+31cMwut3OpHriMt/sSNaWCZslDgT5UFtw74Xvs4ziX8T3DukkZbsFCYVnXE6+1vf1CA
	 qzJadzlcJZXbFHhVVyb9FBnjnOkx0g4tEj1kk3DV4pNtNtp2BFmRJcGn7UkX5kqgrOCjM
	 MbLLBdL0MKxTM9kTLlBNvyN16kw2+voc7NOT9uNP40GFsT87z4DxmwWfRFwKzQuUO1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sKjL4jeJStNas6MThIKv7O/mKMywBN7FJKH9Avneo4I=;
	b=UtauhOhS0VySJb65pG/S8BsdvMoq0oGqcS/CBdckcwWRrJqjgcoC6xghrCKba3inFuwX
	 vgx7xUnW+rTcnSxly/DMmKRQpRNQKKEzac4hB0P2hYVTe9Rd/N/o9YiWH7Y2YIHMWDNFY
	 sA7CEuu1soLPgcsKZH1OGR4qYN6XPNAlsW8Sf2TA5abY3jvScJjDpkPjB8A2rozYhyUiA
	 eL8UuppoAaM0AsGWakdOUc2rl2+So0ZLnMLfLnLM324xdbwdS70cwiqiFfM4cyIgQdpB9
	 yIakIMNQhou3O9M1mjnNrbxAuzbG4VHuLjqcB5Smcw8VnLLQUfTXd+PcJBWHoyq8wyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIqU51dh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4D1606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIqU51dh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0411F0092B;
	Wed,  9 Dec 2026 02:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782066;
	bh=sKjL4jeJStNas6MThIKv7O/mKMywBN7FJKH9Avneo4I=;
	h=From:To:Cc:Subject:Date;
	b=NIqU51dhtkI/JyleqE3dFbCAU37DoeMC/u7yk29UZ3rSv5U4IdqaVx+r9JDXWQOba
	 857yWM8VfwJJ4tiEMtXkom49wqwLBg97mgq0CfhQChzC7FGr4eCWh5bCXmH8NmIDys
	 RrjX415VLB/3KrDGuMXw0d1gcbrsAeL4KdsyUBtAuFopb+KlEqo4FdeY7SM1cFDFOX
	 oFBDgP8t33SPVIfj03R+9IZjMn1ULHgTs9yEPuIv6LxvHsnR/UecwrCYaek1M6wdDf
	 VSNT+7GCYQRqqqkYA/TbXhNGc1cb6kRdkemiLbZluhKrh415NVuHQNEy9uNV+0PQ6k
	 4wqx5T8NEKJQA==
From: Sasha Levin <sashal@kernel.org>
To: Justin Iurman <justin.iurman@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>
Subject: [PATCH net] ipv6: ioam6: skip inline insertion when the payload would not fit
Date: Tue,  8 Dec 2026 21:07:43 -0500
Message-ID: <20261209020744.3733546-1-sashal@kernel.org>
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

Since commit 741d069aa488 ("net/ipv6: Drop HBH for BIG TCP on TX side")
and commit 81be30c1f5f2 ("net/ipv6: Drop HBH for BIG TCP on RX side"),
BIG TCP packets no longer start with a Hop-by-Hop header. ioam6_output()
used to skip them in inline mode because of that header. Now it inserts
the IOAM option into them, and ioam6_do_inline() stores
skb->len - sizeof(struct ipv6hdr) in the 16-bit payload_len, which wraps
for anything over 64K.

Software GSO rewrites payload_len per segment, but when the aggregate is
handed over unsegmented, as on veth, the receiver trusts the wrapped
value and trims the packet to it. With gso_max_size 185000 on a veth
pair between two namespaces and an inline IOAM route on the sender, a
64 MiB TCP transfer doesn't finish in 30 seconds and the sender keeps
retransmitting. With either setting alone it finishes right away.

Skip inline insertion when the resulting payload would not fit in
payload_len, the same way we skip packets that already have a Hop-by-Hop
header. This also covers packets just under 64K that the IOAM option
would push over.

Fixes: 741d069aa488 ("net/ipv6: Drop HBH for BIG TCP on TX side")
Fixes: 81be30c1f5f2 ("net/ipv6: Drop HBH for BIG TCP on RX side")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
ioam6_do_encap() has the same 16-bit store for the outer header. That one
isn't new, encap mode never skipped packets with an HBH, so I left it
alone here.

 net/ipv6/ioam6_iptunnel.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/ioam6_iptunnel.c b/net/ipv6/ioam6_iptunnel.c
index e8be0d922f746..9363c3e86cb01 100644
--- a/net/ipv6/ioam6_iptunnel.c
+++ b/net/ipv6/ioam6_iptunnel.c
@@ -375,8 +375,12 @@ static int ioam6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 	switch (ilwt->mode) {
 	case IOAM6_IPTUNNEL_MODE_INLINE:
 do_inline:
-		/* Direct insertion - if there is no Hop-by-Hop yet */
-		if (ipv6_hdr(skb)->nexthdr == NEXTHDR_HOP)
+		/* Direct insertion - if there is no Hop-by-Hop yet and the
+		 * payload length still fits in the IPv6 header
+		 */
+		if (ipv6_hdr(skb)->nexthdr == NEXTHDR_HOP ||
+		    skb->len - sizeof(struct ipv6hdr) +
+		    ipv6_optlen(&ilwt->tuninfo.eh) > IPV6_MAXPLEN)
 			goto out;
 
 		err = ioam6_do_inline(net, skb, &ilwt->tuninfo, dst);
-- 
2.53.0

