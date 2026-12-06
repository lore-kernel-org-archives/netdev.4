Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582844;
	b=Y9d7EtLRTSNxPpNnaEEUrYlNZ8c2ub95h2tWXqMV4enEYI8jLBtajxLSY9l18h+YGGsU
	 KnTEuM3p7/GkcbGhNR9zSDNIQJD9gU6ulZ8SMU9l3qw45pYEULjTxZ/d26lddvC75hKVF
	 6ibUDkDu4/Q3BHVxcZQdU7WeI6vZaTMJ9qRZPzl6m/wWKIkIjiqIeVQapUdceBq4ekqkU
	 t0vyKeslJQPUDIMP8oIYq9LXw4BsDjfGQERHnXEP6jFpmEeALsHiLRD5FMcH5cEGhdm+0
	 yngPazoY2S/Rb/8HcYpE9apMjrH/8ajuLZD1Nkkpx2rCm/pzXbJv2Pd65jxnl1e10gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582844;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=g0jwPvGbokCNS/likNVRoBN3aMNQUjCKN1Vjz3DpUmE=;
	b=HAio6jPL6AeuTo+XH4ER+J3k4rV/wTLn8BKhkF2YIXnC8C5RvyAARb5fBi33P/2eukjO
	 Y/VB3nzg94dNFsfQpwgxyWL6U7rRhr8cTMeOd67paGw1jjm3xvoXVQ7CFZ5v3ASss8pB6
	 58Q+J06wXZgDOQZy0nSTfdaLQZsLM6OWRqh2kwkadyOu3CsfSWD+Mk/QfKszusDGaH2dx
	 2hs0AxoKSwg1hZfc/xZiNnEYuK4ljjcIzCOyjzjY+SMkEdFD5unI8FPiCSIQI93AMeMtI
	 jeMOjA7SRR8x3KN/DBZc2bLYML1XVcxm6gY6MJj3pRZCdsv8Spzd4higinXG7UK4zqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=+jzTSCaF;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b="pikmu/Pq";
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCE60606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 18:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=+jzTSCaF;
	dkim=pass (2048-bit key) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=pikmu/Pq
Received: from smtpauth-2019-1.uniroma2.it (smtpauth.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6B6IkYat015767;
	Sun, 6 Dec 2026 19:46:39 +0100
Received: from localhost.localdomain (unknown [160.80.105.87])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 17BE312293C;
	Sun,  6 Dec 2026 19:46:30 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1796582790; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g0jwPvGbokCNS/likNVRoBN3aMNQUjCKN1Vjz3DpUmE=;
	b=+jzTSCaFWYzva+brD2FPeweUcaibir+IG8v6658rUBPoGzjcTVsUX179Ys4cGVlfj7TBZC
	LcKVtB2INDABeGCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1796582790; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g0jwPvGbokCNS/likNVRoBN3aMNQUjCKN1Vjz3DpUmE=;
	b=pikmu/Pq8RJY4CP3oDP5bTdbxJ8JV5PRbRmxU1Dh2HSByblLFKvaVdE9708F2o5CnhsLfr
	1Dz53BNZEPDzYpSGkTd4F3uk/JVq0NuYT1efRMm2mEjzo4UpV84Bz6JgMeX4tNUP+ykexy
	tbpe3ZJiSdsSiBrpbvf5tSr0bRnP7YdgQ+kK07zyL9SxGcq6UN/gGzUyi5+9pxaPxN3wGK
	EXlb6yFWuobZpU1E/FPc3j3bcTEcLD8FQI9RpZjaRRLrxgNMQlbhxQhpAtxnJLGCXBUDRz
	r5b5Qhm4jZx7ql80E2BFU+IDKXFVSbQtdmndr+TUMfjEEjITluP4JHUfLe6uZw==
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
        Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>,
        Alexander Aring <alex.aring@gmail.com>,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Hui Peng <benquike@gmail.com>, Dickson Wu <dickson.wu@certik.com>,
        Andrea Mayer <andrea.mayer@uniroma2.it>,
        Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net v2 2/2] ipv6: rpl: unclone the skb before modifying the packet
Date: Sun,  6 Dec 2026 19:45:13 +0100
Message-Id: <20261206184514.38-3-andrea.mayer@uniroma2.it>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261206184514.38-1-andrea.mayer@uniroma2.it>
References: <20261206184514.38-1-andrea.mayer@uniroma2.it>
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
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

ipv6_rpl_srh_rcv() modifies the SRH and the IPv6 destination address
without ensuring the packet data is writable. The skb may be cloned, for
example by an AF_PACKET socket receiving on the ingress device.
ipv6_rpl_srh_rcv() then writes into the packet data shared with the
clone. A read from that socket can return the modified packet instead of
the received one.

Fix this by replacing the existing pskb_expand_head() with skb_cow(),
which also unclones a cloned skb, and still makes room for the new
header. After patch "ipv6: rpl: fix skb->csum updates in
ipv6_rpl_srh_rcv()", Segments Left and the destination address are
written into the packet after this call. On failure, the packet is
dropped with SKB_DROP_REASON_NOMEM.

Depends on patch "ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()".

Found by the Sashiko review of an SRv6 patch, and reproduced in a VM
without kernel changes or error injection: an AF_PACKET socket on the
ingress device reads the modified packet. With this patch, it reads the
packet unmodified, as it was received. The failure path was tested with
failslab.

Fixes: a2f4c143d76b ("ipv6: rpl: Fix Route of Death.")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260925133807.32-1-andrea.mayer%40uniroma2.it
Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Andrea Mayer <andrea.mayer@uniroma2.it>
---
 net/ipv6/exthdrs.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 2df32872bced..843f78d2c6c0 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -584,15 +584,12 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	skb_postpull_rcsum(skb, skb_network_header(skb),
 			   -skb_network_offset(skb));
 	chdr_len = sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3);
-	if (unlikely(!ohdr->segments_left ||
-		     skb_headroom(skb) < chdr_len + skb->mac_len)) {
-		if (pskb_expand_head(skb, chdr_len + skb->mac_len, 0,
-				     GFP_ATOMIC)) {
-			__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)), IPSTATS_MIB_OUTDISCARDS);
-			kfree_skb(skb);
-			kfree(buf);
-			return -1;
-		}
+	if (unlikely(skb_cow(skb, chdr_len + skb->mac_len))) {
+		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
+				IPSTATS_MIB_OUTDISCARDS);
+		kfree_skb_reason(skb, SKB_DROP_REASON_NOMEM);
+		kfree(buf);
+		return -1;
 	}
 
 	oldhdr = ipv6_hdr(skb);
-- 
2.43.0

