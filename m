Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342103;
	b=hbppyupRS1DETGKQIEo0TIGUApp0umWfXRhHB/9QjQjZu4e66KU+mb1rkEkRfKFZpZaW
	 hA88SfQo97Xy9mLqIsXHmcITiPPtJDS5wXzV+fx688vpxfO/xT1cmXsa2L+HdQiS0eI3w
	 spoUQnvBAuGo+73gLZQktP8PIl+o+iBiDwN4c0M1oas1hGsUQ1FTq63zP93xzKWwu2Fi9
	 4vvXdErLAWl3pTrCt+A3jSn6XmPTTs5ffglUYlSaGvHHe58NnXWGHOzf6KmZWehs/qnww
	 vU870W/ojSumF26+KFu/VmTXtszK71GXiKsuK+TfrtP1NO9lq9rdmYili7GmEfNq6tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342103;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=93EOJBa+taOHI1tFaJoe+00gj1Y1LDClWoIlawcXbro=;
	b=pekmRB8pA1N0bCmMCYb9neLeHEO75YNMOnZ9GBjgXMnBIXtHQCwTFvzbYdKKF1RCWeKg
	 ZbpWt6eHHBWw3DlhNHWEvo9ir+dvuJ9CBnYrPOJsDynAe64jUcvqktM70zO24yfA9imyZ
	 AzCwUbOSynw+SWHGYibS7Cgk6FT4k7MQd/EXcqF6z9L2FcY0AcjtDx7kriQ8t8n+nluG9
	 7bVQ4S+fIHPlOrMWnR1HmyfXRQVAjtzqiwgLMO94CDHdsJ/q3LTCKSs0V1zsFgfbtOGrd
	 aAeP+/qbaxX5zt/HHnQkDzXym7ZgddkpAI74xOV8dIV2yMzhpEQkN3FCV6ZPih9wufQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Yf8Ldiwg;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56749606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56749606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Yf8Ldiwg
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jpdW8124yzKp25;
	Tue, 15 Dec 2026 14:41:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797342100;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=93EOJBa+taOHI1tFaJoe+00gj1Y1LDClWoIlawcXbro=;
	b=Yf8LdiwgnOIR5XFL6dJkKWBIA2dX6B+YcX/1ChiJEes6bPV5RRqmw7/DCwgCcIZo8Twh7Y
	1THfNGtVjZWa3chU3azzbnWemixQGZFNfuG+AASEMa//JDubhrQD0QpxPQ8i44NDIhSx36
	gfn6ugqv5555XbqajHbLcyE4qX0hQSMfpg7S/DuivyQrcNlu+czoVsBQ+qWbntH6cqFOKO
	2Wzh0h/rykdvPpk7wDmlJInXBgSTT5so29137hMSJ3tjd74lcKdUo0/D8lHE3agMRcA4qx
	H8xRR7BP4uyORucLHjokbMZwIZ8nt6c1VB8Jl2e3fhMcNWlbfSac3+OLfkuBgg==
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
Subject: [PATCH net v2 2/2] ipv6: rpl: save the MAC header aside across the SRH rebase
Date: Tue, 15 Dec 2026 21:40:05 +0800
Message-Id: <20261215134005.64036-3-a0yami@mailbox.org>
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
X-MBO-RS-META: 15p71ymown7sfgk9qb6zrefk5wua6g4z
X-MBO-RS-ID: d4f458f38f6a826002f

skb_mac_header_rebuild() moves the MAC header before
ipv6_rpl_srh_rcv() copies the old IPv6 header chain.  If RPL header
recompression shortens the packet, the MAC write overwrites bytes
still needed by that copy.  The IPv6 source address is corrupted
and UDP rejects the packet for a bad checksum.

Reversing the two copies is not enough: if recompression lengthens
the RPL header, copying the chain first overwrites the old MAC header
before it can be moved.

Keep a private copy of the MAC header in the scratch buffer and
rebuild it only after the header chain has been copied, so neither
direction can clobber a source the other step still needs.

With IPv6 + RPL SRH and no preceding extension headers, the old
code corrupts 14 bytes of the source address and increments
Udp6InCsumErrors.  The patched kernel delivers the UDP payload in
this case and when the recompressed RPL header grows.

The growing case was identified by a local AI-assisted Sashiko
review; both the shrinking and the growing case were verified by
packet delivery tests.

Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Reported-by: Hui Peng <benquike@gmail.com>
Link: https://lore.kernel.org/20260919210618.3028986-1-benquike@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Qing Ming <a0yami@mailbox.org>
---
 net/ipv6/exthdrs.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index ca0b0148dfad..e7ec768bd711 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -486,7 +486,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	struct ipv6hdr *oldhdr;
 	unsigned int chdr_len, nhlen;
 	struct in6_addr addr;
-	unsigned char *buf;
+	unsigned char *buf, *mac_save;
 	int accept_rpl_seg;
 	int i, err;
 	u64 n = 0;
@@ -549,7 +549,8 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		return -1;
 	}
 
-	buf = kcalloc(struct_size(hdr, segments.addr, n + 2), 2, GFP_ATOMIC);
+	buf = kzalloc(struct_size(hdr, segments.addr, n + 2) * 2 + skb->mac_len,
+		      GFP_ATOMIC);
 	if (unlikely(!buf)) {
 		kfree_skb(skb);
 		return -1;
@@ -560,6 +561,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	ohdr->segments_left--;
 	i = n - ohdr->segments_left;
 	chdr = (struct ipv6_rpl_sr_hdr *)(buf + ((ohdr->hdrlen + 1) << 3));
+	mac_save = buf + struct_size(hdr, segments.addr, n + 2) * 2;
 
 	if (ipv6_addr_is_multicast(&ohdr->rpl_segaddr[i])) {
 		kfree_skb(skb);
@@ -595,14 +597,25 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 	oldhdr = ipv6_hdr(skb);
 
+	/* Either order of the MAC rebuild and the header-chain copy can
+	 * clobber the other's source (shrink vs grow); keep a private
+	 * copy of the MAC header and rebuild it last.
+	 */
+	if (skb_mac_header_was_set(skb))
+		memcpy(mac_save, skb_mac_header(skb), skb->mac_len);
+
 	skb_push(skb, chdr_len);
 	skb_reset_network_header(skb);
-	skb_mac_header_rebuild(skb);
 	skb_set_transport_header(skb, nhlen);
 
 	memmove(ipv6_hdr(skb), oldhdr, nhlen);
 	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
 
+	if (skb_mac_header_was_set(skb)) {
+		skb_set_mac_header(skb, -skb->mac_len);
+		memcpy(skb_mac_header(skb), mac_save, skb->mac_len);
+	}
+
 	ipv6_hdr(skb)->daddr = addr;
 	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
 	skb_postpush_rcsum(skb, ipv6_hdr(skb), chdr_len);
-- 
2.34.1

