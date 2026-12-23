Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013144;
	b=c040ltjEM56gZu4jsXF88E04oCtAV8hLGfqWIcaUtAfATP1xl2nq75GLALwe1MT1FS1k
	 N3cqqjQAmEyRqYACG9v1SF0T0VMqlSk/3WaxPi7BPwUuhyKWeVwlbjLIzO5pqTHlIcPRp
	 IcWYrQknCHa75u2+0OoWMIHi7kyKFxdb5NV8nbNGGpA5LS6uwEw14DUHPTv8TWrIW8IfE
	 c3cpkG3MVKmulcKDMt2hKRMmJU+YMxZfEu/n5WcfM5gWmF3dNdD3fjTtsWar4LQcCxyxE
	 taOfB7PwihirknH3siER7IcsxU/in/qghddPyEfdoDVkE2UoLmSh/U6yAvhzwbL8f4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013144;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:
	 X-Rspamd-Queue-Id;
	bh=+9pIDl7pr+OicNlSoSwCx2lDDP5Cuu6Uls+ZPIk33Sc=;
	b=mNlOEHkB9/pcW//eAURspibNWn5I1LzW4a+2HBxdiHb3rI77n92acWW2crIUyX6lSMD8
	 8bg4hvMTr6vJYxOdNWmtmVKNjVYBBAx6X4bfSEdEBU6RdtWYeZupgIj/ktvp7uwausBtg
	 p3ruYsFHEpbxkwDbbh8fEQYq6Cd9HtaON9SDYeyl1XclFhmsM8Uwij9D+JtdcoyPi2IrJ
	 mUfZCb+R2ploqjOT5YDHSVNv5Mb0HipV+RfiorjSQ1Afh9xbZeKi3oohMsS5rB/N7yumX
	 dRPRb6VVoTYnMzMvExF0HP91G0+v/VMNf4mdWocTwG9Thvq95lXXlHKIdTiRjlEhykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=TLu4XkCQ;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3172606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 08:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3172606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=TLu4XkCQ
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jvPgX5vS9zKmTb;
	Wed, 23 Dec 2026 09:05:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798013134;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+9pIDl7pr+OicNlSoSwCx2lDDP5Cuu6Uls+ZPIk33Sc=;
	b=TLu4XkCQSAW3Q5XjCR1JNv9LLtywKWvUtb83BXOqppJXP+ymMJCE/KY625fCWf/sDo2AZ5
	Mw5OWg1pwimNnMm0Li79BOgbhRYYhPYiOLTj9F47o296GJlq7bis6eRJXRIzDmNG1Ld+5H
	L4AXZ3daWDg/X6zysbgbaATYGAQjYFjuHa35Bb0wfROB199HZ+pploIv5d2Qnvt/CGMWsF
	Q+ESnRp5cNKpxYXMeQwuqlB7I3AVTCGmu8tilXEHkJ3GxLCaMs8CIgaauxQ/X5ZNj8EHuS
	s9jFwlSnjP3R2OE8JhDOoyJGIxFI21DOmLavC/1M7frZczswt/mW2ntlHlSHmA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of a0yami@mailbox.org designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=a0yami@mailbox.org
From: Qing Ming <a0yami@mailbox.org>
To: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	alex.aring@gmail.com,
	benquike@gmail.com,
	a0yami@mailbox.org,
	netdev@vger.kernel.org
Subject: [PATCH net v3 1/2] ipv6: rpl: preserve the header chain across the in-place SRH rebase
Date: Wed, 23 Dec 2026 15:50:53 +0800
Message-Id: <20261223075054.406709-2-a0yami@mailbox.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223075054.406709-1-a0yami@mailbox.org>
References: <20261223075054.406709-1-a0yami@mailbox.org>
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
X-MBO-RS-ID: cb8d9ae935b694768e3
X-MBO-RS-META: imy5xik9ahof61ms3ym3zej9aqpfezwz
X-Rspamd-Queue-Id: 4jvPgX5vS9zKmTb

ipv6_rpl_srh_rcv() copies only the IPv6 header and the compressed
RPL header when it reinjects a packet.  Any preceding hop-by-hop or
destination-options headers disappear, but IP6CB offsets still refer
to the old layout.  With a sufficiently long hop-by-hop header,
ip6_protocol_deliver_rcu() reads skb_network_header(skb)[nhoff]
outside the skb head.

Send hop-by-hop + destopt + RPL SRH with segments_left=2 and
a local destination on a VRF device.  This bypasses the IFF_LOOPBACK
re-walk.  KASAN reports (decoded with scripts/decode_stacktrace.sh):

  BUG: KASAN: slab-out-of-bounds in ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:423)
  Read of size 1 at addr ffff88800489dc08 by task send_rpl_kasan/201
  Call Trace:
   ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:423)
   ip6_input_finish (net/ipv6/ip6_input.c:538)
   ip6_input (net/ipv6/ip6_input.c:549)
   ipv6_rthdr_rcv (net/ipv6/exthdrs.c:615 net/ipv6/exthdrs.c:696)
   ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:479)
   ip6_input_finish (net/ipv6/ip6_input.c:538)
   ip6_input (net/ipv6/ip6_input.c:549)
   ipv6_rcv (net/ipv6/ip6_input.c:351)

The doubled ip6_input frames are the reinjection: the outer walk runs
the RPL rebase and dst_input() brings the packet back in.  The read
lands 8 bytes past the 1024-byte skb head (kmalloc-1k).

Copy the complete IPv6 and extension-header chain before the RPL
header, using skb_network_header_len(skb) for both the copy and the
header offsets.  IP6CB then continues to describe the packet, and
reinjection can process the remaining RPL segments.

This was found by AI-assisted source code inspection (Claude), during
a targeted audit of the IPv6 RPL SRH receive path.

Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Cc: stable@vger.kernel.org
Signed-off-by: Qing Ming <a0yami@mailbox.org>
---
 net/ipv6/exthdrs.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 9e88a0e942f7..a93fb0f31f9a 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -491,8 +491,8 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	struct ipv6_rpl_sr_hdr *hdr, *ohdr, *chdr;
 	struct inet6_skb_parm *opt = IP6CB(skb);
 	struct net *net = dev_net(skb->dev);
+	unsigned int chdr_len, nhlen;
 	struct ipv6hdr *oldhdr;
-	unsigned int chdr_len;
 	struct in6_addr addr;
 	unsigned char *buf;
 	int accept_rpl_seg;
@@ -588,10 +588,11 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 	ipv6_rpl_srh_compress(chdr, ohdr, &addr, n);
 
+	nhlen = skb_network_header_len(skb);
 	skb_pull(skb, ((hdr->hdrlen + 1) << 3));
 	skb_postpull_rcsum(skb, skb_network_header(skb),
 			   -skb_network_offset(skb));
-	chdr_len = sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3);
+	chdr_len = nhlen + ((chdr->hdrlen + 1) << 3);
 	if (unlikely(skb_cow(skb, chdr_len + skb->mac_len))) {
 		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
 				IPSTATS_MIB_OUTDISCARDS);
@@ -605,15 +606,14 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	skb_push(skb, chdr_len);
 	skb_reset_network_header(skb);
 	skb_mac_header_rebuild(skb);
-	skb_set_transport_header(skb, sizeof(struct ipv6hdr));
+	skb_set_transport_header(skb, nhlen);
 
-	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));
+	memmove(ipv6_hdr(skb), oldhdr, nhlen);
 	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
 
 	ipv6_hdr(skb)->daddr = addr;
 	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
-	skb_postpush_rcsum(skb, ipv6_hdr(skb),
-			   sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3));
+	skb_postpush_rcsum(skb, ipv6_hdr(skb), chdr_len);
 
 	kfree(buf);
 
@@ -643,7 +643,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 			csum_replace(&skb->csum, (__force __wsum)old,
 				     (__force __wsum)*hlim_word);
 
-		skb_pull(skb, sizeof(struct ipv6hdr));
+		skb_pull(skb, nhlen);
 		goto looped_back;
 	}
 
-- 
2.34.1

