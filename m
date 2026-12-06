Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598132;
	b=3FQAx2oeMuAMCriT35nUkf+1DXN+BeHJenJFhrC1fv+O4ZsTSeqzZP7KpbnR7k+juTOM
	 olMQMajP625V2fnl97RkLQYFFurTWzTe96cJxG2lPD46EArM2F+1O8Fo/xzi/9pXQ5gKZ
	 /kEIK3yDlCEKFZCr/8t1+LfhMxVrKlIoDtlb+6l1oSEmdgNcYgCaD5q5p9sYOL/c8YkvF
	 2jJW50Fxfso0woqNtPUedbOla6TCVB48SWlP6xTZ9ZVW2XqQjka2IwvBOzg0ZoXEu6aBr
	 /ntRlDmv/B20jALw4b2J4ni2J8iNtGpwjHAUyUXHpUbqbJOR+0iJv6zDBsWUSoL2mcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5l+QHiof5Xv6iSe7SOHSB9uFV8xtuMV7XKoOBTMOwv0=;
	b=jpqpzOZxnZAEWeu6RfqJIZbfTSFs1Z9BJpz4Vi/yEQcGkXUKVIZycUFdnorXGQc16NkC
	 8/9rNrhKtKhnx6UGCvgoL9JOukUROAe3YuCUS6h5rsPt0KnUfG9Z9y7B2lzQKQFyWz805
	 30LTwxa6k72an9lFs3snWUOu9Yc0FHplygMGSgSmjWMOCRkG0h8MWDaPb3Q9L2YDgWjqk
	 c75br1L5AIL1uU/3GK7pAELzSywn7DoF34ohTPe8DEscG691wdFhjfPTlIKQrQp4hwLK9
	 aQXMXLRq5zZEmtV2zTGQeUjhpQIXfu++m5wGzkPm4ZOyuTUTPoGCW6A0wVQj1MIfnkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doLp0E22;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B710606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B710606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doLp0E22
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4b467581b98so22038675e9.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598130; x=1797202930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5l+QHiof5Xv6iSe7SOHSB9uFV8xtuMV7XKoOBTMOwv0=;
        b=doLp0E22KKFZhQeEMoUKjY2U/GL+Pk6v5DMNxrq2EJSV4rYHRvGzKwkkE/SWys5YsR
         cVmmk6JZQBlH6Ao/oFZ67SNfnyxnWlgIszXFxymK/ysHh9sZ89KHLhuJ7TtH3XqzDxvX
         oh/pdNNtTIB8OxDRD78b77DDXm33SoNV3Ca0cPrg7UlR8uC4BKEPA+JUMUxx0jFcgXsq
         Kcl+GYZbV3/evI2vawUzIIuJo1/jOXtABY/kP7KkkPtNmI/I8j3KYH554HsfRS6FSPYH
         sGMK4KyfMxYcDw+jatpvIRYO5CB7Lcy4LDLL4EeXqjnR2cTOpp1aLHm7dDbjDcZtVNP7
         a4Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598130; x=1797202930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5l+QHiof5Xv6iSe7SOHSB9uFV8xtuMV7XKoOBTMOwv0=;
        b=QyTRIKVxjUvHwXOteIy9djJHi0hBIxxPfAltXBq093L4WoKBLmz3zUut0sjI9KdaZW
         GaV+xd/5kxKWLRe6cIWUFg96kQycKkYM+byk+z/fQr8piy0KACxNnSvSl0iQANmOMB9Q
         PuttCOMqR9l7OLhYgwbtfVPHWk55FlqwfO479kwow0MnpQGD1wlqZMvXnX8JZAK5BpDz
         cjf+5DTGmML/0YU6Gem6QGMyDKcgE0xKbvvZFEBdp75ZHsSWeCGP94apTdLvGEDzLQUj
         7APrVl5ajIEzwNEeT65332MIP8neJAf3dpkBeOogmhLdATuqT3IXvjhbw5jilv3WHjis
         arCw==
X-Forwarded-Encrypted: i=1; AL+hErEH0FjX0rVrcC7wiS04hHIvla6t/fZJBnSDURLP35PXExl/Q3b/RbG8MP3dGtz78wOkOWJFvYA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dZs4kthpjB6hgajpNmZSdDVs2BN4k4ftAMmNsWFHkLDlyAp3p
	OmCPmawf1pWkqc5GlnPiHQnG4T5oU7vY0BTklVPk8hZL6e+ykl0EUaJK
X-Gm-Gg: AZFdTZfF8k7qJCs5+S6Kc0nsLXBLE3lK2QEqANMJbFcRMKRp0IpADjl7znCxPEVGTDx
	3Ojkupxoa/gsdyQx7PYSOzJka2NAtTlqPAzDO1wLFnYHefaaksVrNaOALlSCZj1A7lBkRR5W4cN
	dZ6btIy2k+vcQTJv6xykVjkRI/UzIR0rQw+puKzUPSQM1Lu5UvDo09sOQMBQivcWtgAZju9MPUS
	5kWXz3NaBVJ18de05N3PZNsTLQLyVaOL+pUl6VGj7XMGN9PwLKuwGvta6/7FJ1JmKJO5sW0te3P
	KvjsEK9u5V6kZMkCXpl8v1hIpjSfYAkqm0VINGu/3PesyQlXmvFEM1e4ofQEcrHh41uA8mkZJ61
	aP2pHnopQ9MGtELTagZXCkg1cBGUBUuRXWXjUTUb7RtLUKUgr7xEKZetjd6ZxUyT5+LdvSheFMt
	TjBam/gTsndFwYbir40ji6pndUKZuPPiXxb3rFPr0ZTitBgxMVKWdIy4lt6BP9ESdiWTRsihG5Y
	5JWU3XVlz6fGR/Ys2WW0EoJtulXccemoSFNeE+X77AlSGsIJ8tvF9aTL98CqybDraecItwlIKkd
	w9Ug+FYt3C6YGbWp8IDzrHl3zi9A+L4J2mVQqx6Oo97pZMl8UKm0JVmjWV8YFMndlfJeVT6j6T6
	dj177WFLGyerM6YgPHLt2dTymevSKtLonKYfR1I3X
X-Received: by 2002:a05:600c:6385:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bbeb91ec8emr166154805e9.35.1796598129891;
        Sun, 06 Dec 2026 15:02:09 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net ([2001:16a2:c07c:a4b0:dc25:5564:238b:b0d0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm369099095e9.15.2026.12.06.15.02.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 15:02:09 -0800 (PST)
From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
To: jmaloy@redhat.com,
	tung.quang.nguyen@est.tech
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: [PATCH net] tipc: fix skb leak of inner messages in tipc_link_input()
Date: Mon,  7 Dec 2026 02:02:05 +0300
Message-ID: <20261206230206.89095-1-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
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

tipc_data_input() returns false for MSG_BUNDLER, TUNNEL_PROTOCOL,
MSG_FRAGMENTER and BCAST_PROTOCOL messages without queueing or freeing
them, leaving the buffer to the caller. tipc_link_rcv() and
tipc_link_tnl_rcv() then pass it on to tipc_link_input(), but
tipc_link_input() itself ignores the return value in two places: for
each message that tipc_msg_extract() copies out of a bundle, and for
the message that tipc_buf_append() completes from fragments. If such a
message has one of these users, the buffer is neither queued nor freed,
and it leaks.

A correctly working TIPC node never bundles or fragments messages of
these users, so normal traffic is not affected, but a peer node can
otherwise leak unbounded memory by sending them. Before
commit c637c1035534 ("tipc: resolve race problem at unicast message
reception"), such messages were freed: tipc_link_bundle_rcv() dropped
an illegal bundled message, and tipc_rcv() discarded a reassembled
message that tipc_link_input() rejected.

Free the buffer when tipc_data_input() does not consume it, as the
other two callers of tipc_data_input() already arrange.

Fixes: c637c1035534 ("tipc: resolve race problem at unicast message reception")
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
---
 net/tipc/link.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/tipc/link.c b/net/tipc/link.c
index ce6739d..1f67448 100644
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
2.50.1 (Apple Git-155)

