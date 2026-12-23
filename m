Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053565;
	b=gHUSNC+TPvTRgXH7yoPh5Wn5sieoChdt3tA6jJrS3v8klCnJ4iAy88A/NZnDVAyCzbL0
	 CcKSUZO2MeEqKBBqllRCvQZHODYQyLGRf9bbw/wXtQVl0/1N5DfW5xpJCOiT6K3tNgvsO
	 Fb3EbMGYYoio+cd+cvS4QJJQaxpuGjo40UMcsWuVnR9rib3BoXV1mca93c9Z8siOs3ko5
	 C2nlOXNLEpjsn2TLcRjAfBnzXnGuY4WHSV//r+eB+QDEac4/xMFsrOAsxdXlKPTH2YZu9
	 bYH9Vz2aT1yhrfsQByTYwmXaCNfW37OHjAIrZu1bsGQzWWvxz1fYvVjkMFoQ8lW+G9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZQoH16w/7VGAok+tYxkRabFMqui2zLT6wj6ULA8FhDM=;
	b=3p3mJvMED3Cdmw9rqZX4vKwr7++azOFFGbENqj9P5K6xBcFHOZg2QY3CtENPrAaW8CuN
	 cOElZjRsLaTG4RdBp9HHeZsG924HccY5aU+5gk+AAexalC3fLDq0BGIaCHO94ZUHNIH0Y
	 vudHXmMpOAgRkil4co8+yS+tVooMWoQaEiczK2r5RrJ9ZJIyMknmQOI/mTBwvmNW3clSd
	 ORF6jWDIDu8qEEY/vrhXyDquw2dtSk6KzbFriuPn3GZN0dn00m+/Tdmfhq0fmU5LJ5yEy
	 Lj4kOGh0CzJFJvJBh4eZjW/Kw9U2hCiteB8ud/+BJx53megYecnvpgWjebH01uhIuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dy0ZGEM9;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC62606A33B
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 19:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC62606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dy0ZGEM9
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b7839816d1so681681c88.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 11:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798053564; x=1798658364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQoH16w/7VGAok+tYxkRabFMqui2zLT6wj6ULA8FhDM=;
        b=Dy0ZGEM9qQVncyoCyL2YiWmIWvWtkjzb018u43fdExg9kxc9vWs3ZDJ2a9MbWvy2je
         7Rxiiu0MWbShjyfK/oCTkYIPbYdy5bN2JX4wfsVxKjn7zD1CYW+FxYkbdon3eFi/qIoM
         H9EVXNfqLLqoM9thTU5b7w8mKmHCCPEH5ibw6Ube522PMnwrNTJmh8tuZjKjhrRBAO1s
         c/ccNSwlwdOPkKv+R8OXHk6ba9pQnf7xxAB0znXdbcd01Q5AifH26o/0JHG7v9cdEZRI
         6vqsKM1qOmLri5OLXovOMA16iDPQ/RsUcAyV/rhSML5UKAlxe7mwEw5Y5bNYKWFeBiAv
         cHtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053564; x=1798658364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQoH16w/7VGAok+tYxkRabFMqui2zLT6wj6ULA8FhDM=;
        b=eFjE/sSzSgCzbs6js2Tji55PC9asIuW3AZmeGG3uXGya26V5r9vWyDCFdc1cVFp6Zd
         WueKXZrVsKpNiwHahzzaxzOEFKZkmytNrg8PVUb5J4MN+8ahJnarsg9FekNH2KXuYsi+
         xXWI3vPitnJMWlNQ324wBuVAQwrJgg5W59CzHMCNrHdCn6waSHZDZlOJOyE1hMWZhwVs
         QC529C5akklN8kPVDvQa7WBPDDkgC97J6FcnFuehZRnW/Q2R9wcCxDJ3RtrBrh62R0B0
         S930p7kxmQF1SEQ643/zr20E6WkZy1xzB9wW+MRkVJ6oZzEW7H4rCw9kGQKhp7y35d/5
         izeg==
X-Gm-Message-State: AB4q+uHQOd2Q52/KocLji4QJD922A2ElB2GJ6zXxfqUltQm0Djqq58ym
	qjvdjtohyA9VAJZmkgpevQBM2WqW9VTIcuXKfbEYnJCeZC4Dh0tsUvuA
X-Gm-Gg: AZFdTZdJtgpd5IiZqxb0tX4DSTHFNuKPwxN3o/vSW7W36kf10yCDX4vjsAn0H8dkxLN
	G898fto2h9QBNN4WgJVyp4zVaPldntN9fiIaVk/sQmJG5kmj9BG+L6TuqF2k0Ci0Ouc7EsQ3ThS
	26EFAIXERKJbhzESGLy1cm5cURwskReTr+e5f4bnTlEJ6qp/82bANDXdNgRn9VjE1raQu6q7nRO
	d2KxH8tCDORJIOtwOEe4yiQu5+q86B2raTQDwEgoQxbeLCFJW4uvLfOnWEY8T43VLSB2t9U6+xJ
	28qwqXDwKm0tQXaY6MN4Uxk3QpCPnezMgUym5qLLfgPS9NRF0dciaSoMlwVLMVu9xORoM95pguU
	iN96Szz1qBtlu0JIlq0wfK4ClhYl2ldla1lfiJinB5aYVUrXD06ta4i4JElYM8j2dv7tqJQ1cKo
	ZQy9zAcAlziZ/8H6tMg6nX/aQf54bhB8TmsMIORaRm3G/1Vy1XhUOKDnfRHLryn01BSeAK7Tmux
	ZMj0jVzSv9kfsiBZbKWtFnURj2FTDFd7vg/6SYK6wd8gs8OAR6na+UQQ2B1y2iPRi7h8uxtV2yY
	PdcpdYvb/RFhR2S2iS7uFn7aapF6KvdUB4oBdnd4T7DMT8EknqgJrZ5n7WPs2TnfCJfsEr3MFKK
	9KsdicPGUDj6pawR8zNLiUDFU
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr8689178eec.12.1798053564109;
        Wed, 23 Dec 2026 11:19:24 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm13712366eec.0.2026.12.23.11.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:19:23 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+b3e1928dd33a1bd6@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: mpls: keep transport offsets valid across label changes
Date: Wed, 23 Dec 2026 11:19:05 -0800
Message-ID: <20261223191903.2113888-3-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

skb_mpls_push(), skb_mpls_pop() and mpls_forward() move
skb->network_header across MPLS label changes without updating a
transport_header that sat at or before the affected network header.
Commit 35d2d6e5ac0d ("net: reject a negative TCP header offset in
qdisc_pkt_len_segs_init()") stopped the negative-offset TCP read there,
but stale transport offsets still fall behind network_header or
skb->data and underflow unsigned header-length calculations in non-TCP
qdisc_pkt_len_segs_init() and skb_gso_network_seglen(). In addition,
skb_mpls_pop() and mpls_forward() accepted encapsulated GSO skbs even
though simultaneous tunnel and MPLS GSO is unsupported.

Align outer transport headers at or before the affected network header
with its new position while preserving valid later L4 offsets, refresh
mac_len in skb_mpls_pop(), and reject encapsulated GSO skbs in
skb_mpls_pop() and mpls_forward() without dropping non-GSO encapsulated
MPLS packets.

Fixes: 0189197f4416 ("mpls: Basic routing support")
Fixes: 48d2ab609b6b ("net: mpls: Fixups for GSO")
Fixes: 8822e270d697 ("net: core: move push MPLS functionality from OvS to core helper")
Fixes: ed246cee09b9 ("net: core: move pop MPLS functionality from OvS to core helper")
Cc: stable@vger.kernel.org
Reported-by: <co+b3e1928dd33a1bd6@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Apply the same transport_header and encapsulated-GSO adjustments in
    mpls_forward() (Sashiko).
  - Narrow the encapsulation check in skb_mpls_pop() and mpls_forward()
    to skb->encapsulation && skb_is_gso(skb) so non-GSO encapsulated MPLS
    packets are not dropped (Sashiko).
  - Rebase onto net/main and update the commit message after commit
    35d2d6e5ac0d ("net: reject a negative TCP header offset in
    qdisc_pkt_len_segs_init()").
  - v1: https://lore.kernel.org/netdev/20261011041436.1424222-2-bestswngs@gmail.com/
 net/core/skbuff.c  | 13 +++++++++++++
 net/mpls/af_mpls.c | 12 ++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..82f861f064cb 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7105,6 +7105,7 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
 		  int mac_len, bool ethernet)
 {
 	struct mpls_shim_hdr *lse;
+	bool trans_update;
 	int err;
 
 	if (unlikely(!eth_p_mpls(mpls_proto)))
@@ -7123,11 +7124,15 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
 		skb_set_inner_protocol(skb, skb->protocol);
 	}
 
+	trans_update = skb_transport_header_was_set(skb) &&
+		       skb->transport_header <= skb->network_header;
 	skb_push(skb, MPLS_HLEN);
 	memmove(skb_mac_header(skb) - MPLS_HLEN, skb_mac_header(skb),
 		mac_len);
 	skb_reset_mac_header(skb);
 	skb_set_network_header(skb, mac_len);
+	if (trans_update)
+		skb->transport_header = skb->network_header;
 	skb_reset_mac_len(skb);
 
 	lse = mpls_hdr(skb);
@@ -7162,6 +7167,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
 	if (unlikely(!eth_p_mpls(skb->protocol)))
 		return 0;
 
+	/* Networking stack does not allow simultaneous Tunnel and MPLS GSO. */
+	if (unlikely(skb->encapsulation && skb_is_gso(skb)))
+		return -EINVAL;
+
 	err = skb_ensure_writable(skb, mac_len + MPLS_HLEN);
 	if (unlikely(err))
 		return err;
@@ -7173,6 +7182,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
 	__skb_pull(skb, MPLS_HLEN);
 	skb_reset_mac_header(skb);
 	skb_set_network_header(skb, mac_len);
+	if (skb_transport_header_was_set(skb) &&
+	    skb->transport_header <= skb->network_header)
+		skb->transport_header = skb->network_header;
+	skb_reset_mac_len(skb);
 
 	if (ethernet && mac_len >= ETH_HLEN) {
 		struct ethhdr *hdr;
diff --git a/net/mpls/af_mpls.c b/net/mpls/af_mpls.c
index e2e5da8d757b..24f500e4f86b 100644
--- a/net/mpls/af_mpls.c
+++ b/net/mpls/af_mpls.c
@@ -400,6 +400,9 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
 	if (skb->pkt_type != PACKET_HOST)
 		goto err;
 
+	if (unlikely(skb->encapsulation && skb_is_gso(skb)))
+		goto err;
+
 	if ((skb = skb_share_check(skb, GFP_ATOMIC)) == NULL)
 		goto err;
 
@@ -425,6 +428,9 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
 	/* Pop the label */
 	skb_pull(skb, sizeof(*hdr));
 	skb_reset_network_header(skb);
+	if (skb_transport_header_was_set(skb) &&
+	    skb->transport_header <= skb->network_header)
+		skb->transport_header = skb->network_header;
 
 	skb_orphan(skb);
 
@@ -465,10 +471,16 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
 		if (!mpls_egress(net, rt, skb, dec))
 			goto err;
 	} else {
+		bool trans_update;
 		bool bos;
 		int i;
+
+		trans_update = skb_transport_header_was_set(skb) &&
+			       skb->transport_header <= skb->network_header;
 		skb_push(skb, new_header_size);
 		skb_reset_network_header(skb);
+		if (trans_update)
+			skb->transport_header = skb->network_header;
 		/* Push the new labels */
 		hdr = mpls_hdr(skb);
 		bos = dec.bos;
-- 
2.56.1

