Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343552;
	b=tAiPSSzkwbDL+FV36LEzva+a5+fjBRYJMBMLm074hdoTi9VpAyrvl9S47zCSGX+h44HC
	 90j2JTZSP9wT2D8G7yl6p/L8dMaxMYBzCuulySZUgNLRUaDIHh7mcpK8EUtXGxMIkM+QJ
	 HHRfTHMEj9RppFdOUogHE5DVSE27j5MHekGtt/iy59pOy/EsZcREYpcfc9U7P/4HQjDWL
	 Q6KLeAXt1gmRhTU64Gjz+zxalVHVKF+T53iVL+50g/xiu+6ecQXMQYlVIIoRoldzRq/Si
	 /qCYTRkjMje8NfEuucPFxyaSt0sMbZNFhA1K0DTRIR+c8QS2FZCkdlFGerUnbL77zog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
	b=jyJMu8atZ40ufR7CJ9ufYzMcmsgCJOxaDtcyTRF80P2S0kkmuuxajZkhk74HB8j5cyj9
	 Amw1ovgS7Et4E6Gy/zNOcahl2Gbs3GfU/Nyg6vDf/YqQTGVktmBxmvAPZlCEeeRcPS4ui
	 e/sIm6ga+FffKdlU5pg3lBLpaOHpuLKKki62fenMDuN2dlUjSCrMMT+sAegtd8rfk/c0W
	 Sh6U7ZLiDLChOUTRcYJ2BevAVy/pa91q1RIMuKj4cl1igRf41g/CdYNsp77vYIQUy20UC
	 p3KDZw6jzNifaEl4L5Fht5gYO3O2w1i52QPGw6yYb9XmtOLC8fYjTMhsXoI5NLeVNow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npaaOaaK;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E221606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E221606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npaaOaaK
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so1728495a12.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343551; x=1798948351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
        b=npaaOaaKT8UekuZYPk9mZY49KTdv/EEa4fmWkb35xrVZB7isawTJsZIYTtSM9GLwX4
         tuGGNBi7RDPY8L9o8a7hXntjVTncsV5OCf3VJDVI44Sl7+JXG1k1e+M19lyLIU3lFJT5
         3YuP5qPNW1uyLe+7dBfUXkyfDfnxv3RyoLAD+ieqoPYGck1JKJGKGad8f1aPixgg2gwG
         th1biZz95RkxU1E0ug0IPAhuuCUNYPJjxHcImNHw62LUo9VZFS+hAmUjTeqTRkY0Pjef
         1hnQ2fcyNnd2VZHyz3Emrh5H+h5OX2CpanbGhYzSytMhzn7L1dtFIoApfyObLTVIqp1N
         XnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343551; x=1798948351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
        b=ikUq2aA/4rM7KCeJTLulJFLxkG1c+YAxrO+3Q2iWxx1zL9RrKkS5MWJrkTy30sOSgu
         6pbiM8aG6GSKALAqp+ugqwEM+z4h2tqDd43gSDOAyWkIEFRY6sbZf6KO/NAr/Xxne+Uw
         L60dIuJKvYIUZSKbVdcTh3Ra5a5Z6HsZ6jATLZ6TI3bvSWomKqmAtWf361QzyzbKxRO7
         KAdMyhbXYlYs+2v0DlSQmlnbxHGs/QP51XT5w7n8tEH6GLARDwdel5jTH633ul9f4jhA
         LDOP2MvosyoHAVJQ7gJZB63sZx0pMaKanvxqLS1cM++3XCFR/tua9lvWOuplsK91dkOs
         M7hw==
X-Forwarded-Encrypted: i=1; AL+hErFPqMNoUQdz7gd7bfmljvImTrQ3/bPC1bIG3frJEV87GDaPL2qSI4eSgzcYvo/3NRMZuAGqU8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAwHUKKJSdnCnL4QOoaik71UvKCQf6vf2YQR84uuhpTUqkMEk2
	NOFoYorExSDyGjOjAKxzTf4t0FVxlfqy+SYh2HyT5s+M90A8Sy3g+toHBR1QMEY1vkc=
X-Gm-Gg: AZFdTZf/64SwtXMBrok7Xllw4YKg50oHbPuBGkEg9rYeae8B0mO1HEClwKhb1s8Qb1N
	NVxGPT2vuHn+YdDIKN9/vS/o+bf89DT+Y5n9zHSU455uPtuoxm0C0qC860KQIp2pmXxg34ptIIJ
	zd5xLiMkBLCX3tlcbAoQqN171JJhFuSPvTDCg3Gdt5b0KXMG4sqGI9e4KKQ5S0NNCDHvuw5u3PT
	Rf6W7IEn1rRzhiVeq5A6MqjjSh9Bd7e9N1g8uKG1LkjQKO7H9lbA3OucJ592SyCSwvuddJdgtDN
	yd+vlxiUcM5kZ1ENS8skC9ZhO4LkyHz5vNQAobLOk7lDfaTCJCiFMOxekk1r7PPpIorNAvOBv+N
	1pUEW/wqCezsV9hwPN0mRE7M6UMt2SshCQFBcHbl8r6xqAWwyY/zjjkEhj1pyKHFisrM5OOw6l6
	sM5xf/STHPxlwzFMVsUYAZ7+r2YzKTSPhphcWFqgkiW3AJm//d14OZYP2cnADpRGhwJGonpgrl0
	epFU7mrF3I17rg/Y8g4wq3tG9XemSEVf1N6RA8vwOYxldwyBwO2hu+9y5LEUFS4PkQ9HuTmYLD5
	Bpu1nKWkf031RuRyrM0lXQ0TwyxjPBPqmxp8aJb6dIqTB03bVxaELVGbQMH3Mp0Iov4bCxhIeY9
	e89Ore9P6HVPSMdMFKygOXL+e4R5Ywn25FQ==
X-Received: by 2002:a17:90b:39cf:b0:3bb:9f9e:5f43 with SMTP id 98e67ed59e1d1-3bbbb8dabd3mr13880351a91.48.1798343550792;
        Sat, 26 Dec 2026 19:52:30 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm850675a91.6.2026.12.26.19.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:52:30 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Gal Pressman <gal@nvidia.com>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Daniel Zahka <daniel.zahka@gmail.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Phan Son <sonunix@gmail.com>,
	kernel-team@meta.com,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	regressions@lists.linux.dev,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Sun, 27 Dec 2026 09:22:19 +0530
Message-ID: <20261227035219.91079-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

UDP GSO packets sent through a tunnel such as VXLAN can arrive with a
wrong checksum and get dropped. The reporter sees this with QUIC from a
VM on a host with an ixgbe NIC.

The tunnel code and the drivers expect the checksum of a GSO_PARTIAL skb
to cover the whole skb, like for TCP. Since the commits below it only
covers one segment. Intel NICs and fbnic then send a wrong inner
checksum. For NICs that calculate that one themselves, the outer
checksum is wrong.

Cover the whole skb again, and use skb->len for the old length, since
uh->len can be the length of one segment. This also fixes nested
tunnels.

Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
length for other GSO skbs. mpnic relies on the changed checksum, so
adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org # 7.3.x and older: 335a0378a755: net: gso: clear the GSO state of the last output segment
Tested-by: Phan Son <sonunix@gmail.com> # ixgbe X520, port to 7.0.14
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v3:
    - List 335a0378a755 in the stable tag. With this patch but without that
      commit, the short last packet gets the length of a full segment. 7.3.y
      and older don't have it. Found by Phan Son.
    - Don't claim to fix packets over 64K in the commit message, see below.
    - Add Son's Tested-by. No code changes.
    
    v2: https://lore.kernel.org/netdev/20261226032603.36997-1-danishkhateeb03@gmail.com/
    - Always use skb->len for the old length, as suggested by Gal. This fixes
      nested tunnels.
    - Only set uh->len to one segment with GSO_PARTIAL. v1 broke the checksums
      of packets that are split because of their frag_list and then segmented
      again in software. Found by Sashiko.
    - Use 32 bit lengths for the checksum, for packets over 64K. Found by
      Sashiko.
    
    v1: https://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail.com/
    
    Son's mail about v2 isn't on lore. On an X520 with 7.0.14, 750 of 825
    packets over VXLAN are bad without this patch, 75 with it, and none with
    335a0378a755 as well. VXLAN in VXLAN over veth still drops as many as
    without the patch there.
    
    I tested the same on 7.3.11 with an emulated igb. Of 2490 UDP GSO packets
    over VXLAN, GRE, or VXLAN in VXLAN over veth, 120 arrive without this
    patch, 2370 with it, and all with 335a0378a755 as well.
    
    On net, with KASAN, all of them arrive. TCP over VXLAN and plain UDP still
    work, and udpgso.sh passes. The inner checksum that the TSO functions of
    ixgbe, i40e, ice, fbnic and mpnic prepare is correct in all five. I tested
    the frag_list and over 64K cases with skbs built in a test module.
    
    Sashiko: uh->len is still cut to 16 bits when a packet is split because of
    its frag_list and each part is over 64K. I left that. I only get such
    packets from a test module, since sendmsg() and GRO stop at 64K for UDP,
    and inet_gso_segment() cuts iph->tot_len the same way.
    
    VXLAN packets that a device passes on after GSO_PARTIAL, and that are then
    segmented again in software, still have a wrong outer checksum, with and
    without this patch. I only saw that with a test driver.
    
    The mpnic part is only needed since its UDP segmentation offload was
    added (6617d7ba6ea8), so stable kernels don't need it. I can send the
    backports.
    
    An LLM was used to help with this patch.

 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++---
 net/ipv4/udp_offload.c                       | 23 +++++++++++++++-----
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
index c5b606e39090..b3ec16421b80 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
@@ -255,26 +255,25 @@ mpnic_tx_lso(struct mpnic_ring *ring, struct sk_buff *skb, __le64 *meta,
 	struct skb_shared_info *shinfo;
 	unsigned int l4len, hdrlen;
 	unsigned char *l4hdr;
+	__be16 payload_len;
 
 	if (skb_cow_head(skb, 0))
 		return true;
 
 	shinfo = skb_shinfo(skb);
 	l4hdr = skb_checksum_start(skb);
+	payload_len = cpu_to_be16(skb->len - skb_checksum_start_offset(skb));
 
 	if (hdrs->l4_type == MPNIC_TWD_L4_TYPE_TCP) {
 		struct tcphdr *tcph = (struct tcphdr *)l4hdr;
-		__be16 payload_len;
 
 		l4len = __tcp_hdrlen(tcph);
-		payload_len = cpu_to_be16(skb->len -
-					  skb_checksum_start_offset(skb));
 		csum_replace_by_diff(&tcph->check, (__force __wsum)payload_len);
 	} else {
 		struct udphdr *udph = (struct udphdr *)l4hdr;
 
 		l4len = sizeof(*udph);
-		csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
+		csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);
 	}
 
 	*meta |= cpu_to_le64(FIELD_PREP(MPNIC_TWD_L4_HLEN, l4len / 4) |
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95fb1..efd69bf2836a 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -485,8 +485,9 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	unsigned int sum_truesize = 0;
 	struct sk_buff *segs, *seg;
 	struct udphdr *uh;
-	unsigned int mss;
+	unsigned int mss, len;
 	bool copy_dtor;
+	__wsum partial;
 	__sum16 check;
 	int ret = 0;
 	u16 newlen;
@@ -545,6 +546,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 						  ip_hdr(gso_skb)->daddr, 0);
 	}
 
+	/* The checksum covers the whole skb, but after GSO_PARTIAL, uh->len is
+	 * the length of one segment.
+	 */
+	partial = csum_sub(csum_unfold(udp_hdr(gso_skb)->check),
+			   (__force __wsum)htonl(gso_skb->len));
+
 	skb_pull(gso_skb, sizeof(*uh));
 
 	/* clear destructor to avoid skb_segment assigning it to tail */
@@ -573,7 +580,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 
 	/* compute checksum adjustment based on old length versus new */
 	newlen = sizeof(*uh) + mss;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	if (skb_is_gso(segs))
+		mss *= skb_shinfo(segs)->gso_segs;
+	len = sizeof(*uh) + mss;
+	if (!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL))
+		newlen = len;
+	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
 
 	for (;;) {
 		if (copy_dtor) {
@@ -601,9 +613,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
 	 * segment may not be full MSS, account for that in the checksum
 	 */
-	if (!skb_is_gso(seg))
-		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
+	if (!(skb_shinfo(seg)->gso_type & SKB_GSO_PARTIAL))
+		newlen = len;
+	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
 
 	udp_set_len_short(uh, newlen);
 	uh->check = check;

base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.98.0

