Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582844;
	b=d/bdc+l1kgME5rWIH3cjaSxIwQWVNvBDkbX5piYpbgN+c1gulO/pTPLB3XYEa8v4aYFp
	 zeAsp1UUWtBwuFrWD2rwzlg/N7pmuJBkp6sM40VfU0QULxxpz+7f2xoKpGfCD9yzBk/+T
	 Fjcqe6lx0FTYQPNhwCN9QlemOn9kW4y5xz8Obh67j+JoYy+Gs2gS4pPd9fsfxwNytid9W
	 oBmOaqMEDtJDPBU9WGPjV4YBZRkj1Q/BUrcNR5kJphZMXLluFtKKuGqXKK6jQH5KI/F61
	 ua8wgHb0bGffLaGtiPzEPFUsROp1rMKS0pRhN+UlWreTP/IalJx5bA5jzK2huGLoD3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582844;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=MPCxVA+v8sl9BElm1bjbFJ7kKFjeJUryti0IxjbeWVE=;
	b=SKQnbHTVS/it9s1Gs9W/5ySJ0pvc0FaMZXej55rFUY0BwtFd+fJFv/e0V8DqsTV/yKoB
	 LtrHHJhqsEL74NHI78wegnnKjZzEtw8VlgSDV4F3FPjH28l45460McDaSYG7f5QO3IUtm
	 GX5ozUn82BC0mg/RiKLMWqKwFcg4U6RuXEGR1MiiDx2HIdRmu7R0FYGPTwNrNcszlvByd
	 7IdW7uuQJjx63BrsFFT3PoQG7HHtdmdK+uNjmc8K6Rea4zulq3F8ZXEMKRzI8sensDw/I
	 nfyfFYIE1Vxoz0osaZ81Yb4NrP3l2Kq9BeZ9D8FXyJA7ygyq24BqjMhKmdJ5DDwyuLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=+ed0qIlN;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=ENBP4fWM;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD010606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 18:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD010606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=+ed0qIlN;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=ENBP4fWM
Received: from smtpauth-2019-1.uniroma2.it (smtpauth.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6B6IkX8r015766;
	Sun, 6 Dec 2026 19:46:39 +0100
Received: from localhost.localdomain (unknown [160.80.105.87])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 04E1612287D;
	Sun,  6 Dec 2026 19:46:30 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1796582790; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MPCxVA+v8sl9BElm1bjbFJ7kKFjeJUryti0IxjbeWVE=;
	b=+ed0qIlN7ZFkyX86eRP2bburQ/+7xlYNtVaIfFngh7f1ogL+7yMgkm9mvNrygRRYmGBUfI
	3zWKL2EeCzTlqmDg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1796582790; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MPCxVA+v8sl9BElm1bjbFJ7kKFjeJUryti0IxjbeWVE=;
	b=ENBP4fWMN1LEYIwUyrntY17KiKG1MdW4DUJVRUpdRycbxBeFxdoWvS2PFV1LQTlGfs7VOR
	bqHVFF+ugxv2OXZnH/KH9e9uUOhbVM8tz/RJ5rKBID0sFyxQ37ImTMRCmK+UXsMMCzMY7K
	u9mDCi5WBn4AJWcUuahpQ/cIvklRr2JH6nwOYU4NAF9JYXfYjXKxMShKvNne/NV5/UKYq0
	IaUe1kW2nj7D7KTac9YFCaM+D7MGdJiOObxbq3plMss9H38uj5daUiyuuO+ALo3OwdePdt
	cn+rFYfKcFA0K3C/S+lk10p5yNKt6K3QexL2GVoYNdUTPUruw2B0G9KPOpWMSQ==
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
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: [PATCH net v2 1/2] ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()
Date: Sun,  6 Dec 2026 19:45:12 +0100
Message-Id: <20261206184514.38-2-andrea.mayer@uniroma2.it>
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

With CHECKSUM_COMPLETE, ipv6_rpl_srh_rcv() does not update skb->csum
correctly. It decrements Segments Left and writes the next segment into
the IPv6 destination address before skb_postpull_rcsum(), which then
removes the modified bytes instead of the received ones. The same
happens on the loopback path, where skb->csum is not updated for the
Hop Limit decrement.
If the packet is then delivered on the same node and skb->csum was
computed in software, for instance by conntrack, UDP can drop the packet
as a checksum error. With skb->csum computed by the device, TCP can
instead log a "hw csum failure", as if the device had computed a wrong
skb->csum.

Fix this by updating the decompressed copy of the SRH instead, and by
writing the new destination address into the packet after
skb_postpull_rcsum(), which now covers all the bytes between the network
header and skb->data. On the loopback path, update skb->csum for the Hop
Limit decrement with csum_replace().
Since the SRH is updated in the copy, Segments Left and the destination
address are written into the packet after the pskb_expand_head() later
in the function, as the following commit needs. For the same reason,
when a loop is detected, the ICMP Parameter Problem now carries the
packet without the Segments Left decrement for the segment being
processed, as the other Parameter Problems of the routing headers do.

Found by manual code inspection, and reproduced in a VM without kernel
changes or error injection. Kuniyuki Iwashima also pointed out that
skb_postpull_rcsum() is applied to the modified header. With skb->csum
computed by an nftables ct rule, UDP can drop the datagrams sent through
RPL segments of the same node. With this patch, the datagrams sent by
the reproducer are delivered.

Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Andrea Mayer <andrea.mayer@uniroma2.it>
---
 net/ipv6/exthdrs.c | 34 ++++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index ccc549de3c8a..2df32872bced 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -485,6 +485,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	struct net *net = dev_net(skb->dev);
 	struct ipv6hdr *oldhdr;
 	unsigned int chdr_len;
+	struct in6_addr addr;
 	unsigned char *buf;
 	int accept_rpl_seg;
 	int i, err;
@@ -548,9 +549,6 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		return -1;
 	}
 
-	hdr->segments_left--;
-	i = n - hdr->segments_left;
-
 	buf = kcalloc(struct_size(hdr, segments.addr, n + 2), 2, GFP_ATOMIC);
 	if (unlikely(!buf)) {
 		kfree_skb(skb);
@@ -559,6 +557,8 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 	ohdr = (struct ipv6_rpl_sr_hdr *)buf;
 	ipv6_rpl_srh_decompress(ohdr, hdr, &ipv6_hdr(skb)->daddr, n);
+	ohdr->segments_left--;
+	i = n - ohdr->segments_left;
 	chdr = (struct ipv6_rpl_sr_hdr *)(buf + ((ohdr->hdrlen + 1) << 3));
 
 	if (ipv6_addr_is_multicast(&ohdr->rpl_segaddr[i])) {
@@ -575,17 +575,16 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		return -1;
 	}
 
-	swap(ipv6_hdr(skb)->daddr, ohdr->rpl_segaddr[i]);
+	addr = ohdr->rpl_segaddr[i];
+	ohdr->rpl_segaddr[i] = ipv6_hdr(skb)->daddr;
 
-	ipv6_rpl_srh_compress(chdr, ohdr, &ipv6_hdr(skb)->daddr, n);
-
-	oldhdr = ipv6_hdr(skb);
+	ipv6_rpl_srh_compress(chdr, ohdr, &addr, n);
 
 	skb_pull(skb, ((hdr->hdrlen + 1) << 3));
-	skb_postpull_rcsum(skb, oldhdr,
-			   sizeof(struct ipv6hdr) + ((hdr->hdrlen + 1) << 3));
+	skb_postpull_rcsum(skb, skb_network_header(skb),
+			   -skb_network_offset(skb));
 	chdr_len = sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3);
-	if (unlikely(!hdr->segments_left ||
+	if (unlikely(!ohdr->segments_left ||
 		     skb_headroom(skb) < chdr_len + skb->mac_len)) {
 		if (pskb_expand_head(skb, chdr_len + skb->mac_len, 0,
 				     GFP_ATOMIC)) {
@@ -594,9 +593,10 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 			kfree(buf);
 			return -1;
 		}
-
-		oldhdr = ipv6_hdr(skb);
 	}
+
+	oldhdr = ipv6_hdr(skb);
+
 	skb_push(skb, chdr_len);
 	skb_reset_network_header(skb);
 	skb_mac_header_rebuild(skb);
@@ -605,6 +605,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));
 	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
 
+	ipv6_hdr(skb)->daddr = addr;
 	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
 	skb_postpush_rcsum(skb, ipv6_hdr(skb),
 			   sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3));
@@ -619,6 +620,10 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	}
 
 	if (skb_dst_dev(skb)->flags & IFF_LOOPBACK) {
+		/* payload_len, nexthdr and hop_limit */
+		__be32 *hlim_word = (__be32 *)ipv6_hdr(skb) + 1;
+		__be32 old;
+
 		if (ipv6_hdr(skb)->hop_limit <= 1) {
 			__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
 			icmpv6_send(skb, ICMPV6_TIME_EXCEED,
@@ -626,8 +631,13 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 			kfree_skb_reason(skb, SKB_DROP_REASON_IP_TTL_EXCEEDED);
 			return -1;
 		}
+		old = *hlim_word;
 		ipv6_hdr(skb)->hop_limit--;
 
+		if (skb->ip_summed == CHECKSUM_COMPLETE)
+			csum_replace(&skb->csum, (__force __wsum)old,
+				     (__force __wsum)*hlim_word);
+
 		skb_pull(skb, sizeof(struct ipv6hdr));
 		goto looped_back;
 	}
-- 
2.43.0

