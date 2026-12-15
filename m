Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342097;
	b=XJ2YcxeRXlR0wi97IrPNH5FcpXVcvAAaHA98CAVKXSURJlADnOeK3xCsgVWxK2yrDJTL
	 lIko/b9mv/jZKSlu3ELwf06MTdp3ve2yyQJxtNkaD6lxSzcXPMxgHDefO9kMSvS+s/TZa
	 Zypd5xalNbHAA/2LGdd6c8+89+rfsIlQ7aKol1ojfsozmIRhcTiO+RVm8zXMNawZvoLp+
	 9G5Zmw7kQwLyhyCAcreyzeTV02JcBUFK4qiqJ9iWLUUB/PY9I1NrEdrcNCRyAtDxZWmqR
	 i8mUATEMPwm4usGTjYABroJiPC30qP/SyWdARefthgk57N+1Yd92QZ+U0s5FDKthxIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342097;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=UlGHvW/iHcdBu8j3EEVbBWULbZpthv63L5Vn4VmfRos=;
	b=WgTnD/HS9A73ntOlm/jObDA58dBYkS0+Jwp27tmKQEcSYYeEQ/ajVrAlyJUZHJhfJOPV
	 pyk7TLqgPMuWhxnoqPYYAJ5dT4ufLLfwZnbI8zYpOdb+XzE4eBxDYPzT4x2JDjQP7hmU+
	 QDXyfH7f/Jp2m+tvjFr+Kr2rPbaatApkuW+0rQlhyEY9Uhsa3NxjnC9cf/MnM6f4JrxsD
	 tV3Gy0sFj8inusx2572Td2ndtvFEpaC/lh6HkBW3MusRIvj38Ca79qe0BrzeNsURDNl1e
	 znX8yO8VSRT7Gt02KyvCwvwshdZA2hVYDTB9XkWZshop+6YDpLBc1QePPWx0SAk7/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=X+e0lx6G;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A30606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=X+e0lx6G
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jpdVz4hblzKm98;
	Tue, 15 Dec 2026 14:41:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797342092;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UlGHvW/iHcdBu8j3EEVbBWULbZpthv63L5Vn4VmfRos=;
	b=X+e0lx6GAfj4ov46vw0n95zcjkg/FjQPaxhUGu1MuwRuGWGkudDOg7vJOAfeOskG62W1Iq
	hLUQ2vL0tOI/UIGOUZbPEuAq0AudNskcRIYOclJZvbDTnqKU29ppEsVZn4pIyM+oktS94Y
	xdz6C7W1L4uyBia42AvJD/5ua8d49qnN1QwwPsTPigWm6LoIDmuuWKRT23W9bYWDx/+cDO
	Gu1SamEm3ea+7NZK1XzKnLWck5jdVMBmMa8gIEIkKsL813KXHri5SJiZE74hU62rnSlXXD
	OimhF6xoVvT3MhQ1GUUftuvfDAs+Y+hrjhVTzM4IV5MKoY79n0lQxw0D0bYjig==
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
	netdev@vger.kernel.org,
	benquike@gmail.com,
	a0yami@mailbox.org
Subject: [PATCH net v2 1/2] ipv6: rpl: preserve the header chain across the in-place SRH rebase
Date: Tue, 15 Dec 2026 21:40:04 +0800
Message-Id: <20261215134005.64036-2-a0yami@mailbox.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215134005.64036-1-a0yami@mailbox.org>
References: <20261215134005.64036-1-a0yami@mailbox.org>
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
X-MBO-RS-ID: 785145f7d48f3da4f8d
X-MBO-RS-META: ytfju3y3pspfg7z1prz5kbthrq9gxiej

ipv6_rpl_srh_rcv() copies only the IPv6 header and the compressed
RPL header when it reinjects a packet.  Any preceding hop-by-hop or
destination-options headers disappear, but IP6CB offsets still refer
to the old layout.  With a sufficiently long hop-by-hop header,
ip6_protocol_deliver_rcu() reads skb_network_header(skb)[nhoff]
outside the skb head.

Send hop-by-hop + destopt + RPL SRH with segments_left=2 and
a local destination on a VRF device.  This bypasses the IFF_LOOPBACK
re-walk.  KASAN reports (decoded with scripts/decode_stacktrace.sh):

  [   57.048780] BUG: KASAN: slab-out-of-bounds in ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:423)
  [   57.052844] Read of size 1 at addr ffff88800489dc08 by task send_rpl_kasan/201
  [   57.055982] CPU: 0 UID: 0 PID: 201 Comm: send_rpl_kasan Not tainted 7.4.0-rc6-00042-g3caa9b7e43fc #1 PREEMPT(full)
  [   57.057502] Call Trace:
  [   57.057510]  <TASK>
  [   57.057598]  ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:423)
  [   57.057628]  ip6_input_finish (net/ipv6/ip6_input.c:538)
  [   57.057640]  ip6_input (net/ipv6/ip6_input.c:549)
  [   57.057652]  dst_input (./include/net/dst.h:471)
  [   57.057717]  ipv6_rthdr_rcv (net/ipv6/exthdrs.c:615 net/ipv6/exthdrs.c:696)
  [   57.057826]  ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:479)
  [   57.057877]  ip6_input_finish (net/ipv6/ip6_input.c:538)
  [   57.057888]  ip6_input (net/ipv6/ip6_input.c:549)
  [   57.057958]  ipv6_rcv (net/ipv6/ip6_input.c:351)
  [   57.058105]  </TASK>

The doubled ip6_input frames are the reinjection: the outer walk runs
the RPL rebase and dst_input() brings the packet back in.  The read
lands 8 bytes past the 1024-byte skb head (kmalloc-1k).

Copy the complete IPv6 and extension-header chain before the RPL
header, using skb_network_header_len(skb) for both the copy and the
header offsets.  IP6CB then continues to describe the packet, and
reinjection can process the remaining RPL segments.

On the 1/2-only kernel, the 20-packet test produced no KASAN report
and entered ipv6_rthdr_rcv() 60 times.  UDP received no packets:
Udp6InCsumErrors rose by 20 because the pre-existing MAC header overlap
remains.  Patch 2 fixes that separate defect.

This was found by AI-assisted source code inspection (Claude), during
a targeted audit of the IPv6 RPL SRH receive path.

Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Cc: stable@vger.kernel.org
Signed-off-by: Qing Ming <a0yami@mailbox.org>
---
 net/ipv6/exthdrs.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 843f78d2c6c0..ca0b0148dfad 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -484,7 +484,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	struct inet6_skb_parm *opt = IP6CB(skb);
 	struct net *net = dev_net(skb->dev);
 	struct ipv6hdr *oldhdr;
-	unsigned int chdr_len;
+	unsigned int chdr_len, nhlen;
 	struct in6_addr addr;
 	unsigned char *buf;
 	int accept_rpl_seg;
@@ -580,10 +580,11 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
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
@@ -597,15 +598,14 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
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
 
@@ -635,7 +635,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 			csum_replace(&skb->csum, (__force __wsum)old,
 				     (__force __wsum)*hlim_word);
 
-		skb_pull(skb, sizeof(struct ipv6hdr));
+		skb_pull(skb, nhlen);
 		goto looped_back;
 	}
 
-- 
2.34.1

