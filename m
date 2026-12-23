Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007970;
	b=wdNUeUkX2ZfmPrrnrk0PbdAQUL3SYy36IA9Z8AAHbMVwi2BPoenPgPjHFgAs2gbd0Mrs
	 bDySekitk0Zp9kmTDh/dBAozWIb/h0an3JUhMkreVO30zg6CZwXRVMurzZNmDg2PKUur9
	 ZFVGXePvfizgYvNGvvrxV4s4doFyEq1k7NlFQ9C+SQIIhrsyqI2tQIQ+C2c/26N+UCW+j
	 0TEPZFBjfTSG6e6Lrkh1WFFD+XZ6UTNrNbGw7GX3Yrm4DvlcIB5ogusQ5Yjf55JzymMmQ
	 a4MIYg62Ahj7997w+6/ZJdAr9SXGvZvdEoh56OKkXVMS/OapcexeylD0+t6C88JLQxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Dp/PV9eB62EoDC7sx/JhNpeHDEfeKqHTy6kqAw01EQU=;
	b=LtyJ2mDcP/yBfjg7mJCyXbkvE7N77jwAPy1VNiqmpNSB8G1F9NB9hNS9o/+4xu9Kl9Qy
	 DtJoVugTT6l07hZqrmMp8eyxUS4GARgbXho5ovPoxfEXXJHPJLR8Kjx2sqaHcMoRLpPNl
	 BpTigrbAQ3wlaeZhrkPvyvd+5DICjo99n1W7TlFOS+nfYGeSJHTFMFZhkLjxjr4FvTfsG
	 eiKqrqK+hsGWulgz4OwVbp+laKZ6WlN/KTqGQF+/j2KUNk3cKMfpngUKFFMV6qASCSNoo
	 lYIdcnMTdrKHeV5FDAJ/ekINWILDtHLn7/O/WJQMMPN0KX+E0ouqbO3UPwbQ00c5svw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A5rjCJn1;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818B6606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818B6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A5rjCJn1
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f242854902so1069594b3a.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798007970; x=1798612770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dp/PV9eB62EoDC7sx/JhNpeHDEfeKqHTy6kqAw01EQU=;
        b=A5rjCJn1fHhlsNREmeXcS5+ePxoGCo4YtmC3UqQ8JPGTWJEMKK4g05EQ57Z23pdi+t
         2EmfD+IZyDLogLEfGUdHTkNt2xh6TjdHzyygxT+jg0IAlZuI8IVBOSCTUAUB9YPUCr5q
         VE6z64UydpYGojRJQMI2sijWsKZT2xaNvLfNigjoLeG9v3AZyiBwSygArTv5QCDkK+5w
         gkHQkTtQUAEadkJDjTumgKv+B2LfOu3fjDcR469cAvJ27UGzSH2CLK5yN320DhPYrpZk
         /Vyl/jkoib3uDSkmuCLdKq/YKmdTELkHvARxR/Uxooxx82gTxzgdf2h4hxEi34iJZIm/
         FTyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007970; x=1798612770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dp/PV9eB62EoDC7sx/JhNpeHDEfeKqHTy6kqAw01EQU=;
        b=Y5pOgW0kUFk41jWGExGsSfUX6NZZIFHiv+KqfaASYWCv+lcwZwYP6r9GYDOOgUUqW4
         QwreMRgxDeje/cPT85SLqqs3aZ/QwQ33IZKF7eB8oYcpqwhvHoxsMfJvH4EKck1r17zH
         0jIjApVrwHUvpHWkgIPf7hHwCFmcNGipH99di3B/Y9oUzt4rBYVqpfJ1qNRK3TcKzwwy
         mXGwCOFyXWFZXMMOZTYcppzhTSv4YXiEAZhJ45WNnz+xOLTl53Iz9lUSsfdygOZWtUi7
         JKwQTh/zUEUwWSPRqpFRP0y91Ucmbz0u5Z685+keFKqXhY8jpIN2VF58m0tVO+1sys3z
         Nw9Q==
X-Gm-Message-State: AB4q+uF539nGsdI0YoJkVDd/FUEp7gBwO+KE9EJwnJrXG5BK2gyAprkM
	Z4gbyAfUIEmOXmJsfw7jod8zIsKBesoPEAjVS1SerEFVArN3ItbKqZHD
X-Gm-Gg: AZFdTZdfREH53bV4fGdkLxlTcqFP2thW59zUoO5Vnz7MUxLKg/JgActh16t0P72bQ84
	Od1F/QsR1f8/XFAJ6W/hKP2w9vSia0t2iyaB7JOY4Dy25S58NIPu6EjHmJnX9TjVc3QLixb9UWm
	NStaLhgUvvukHljeViVZP0hg1+bbwTlFnOfRakfmULwJdS70ksIcbTRQM3XHPn6MvjCZ0+L7IpI
	nftMBIYKPSaKKHQ4T0LJ+vi7TknXFMIW+XonHKdkQeOVGTKMZWdUjc9ARuNNKRslWUUAIOJzp8i
	Kro2YES9zde7QkOFEV9dhXl/rf0nCsqQ0fCJrHGYTSLZA/EnkOnNnGZVEhvg51rr64l21juLWzZ
	HrovZgIHoT+pZ43cMZ4zZdyJE/CpGk71g47cfmH902lC+ZKRyMnGxHQw++aJzyyXOrX6TUWXDKw
	NKhaudxXPjTlbY++s9EHhfMq2R37Ey60rw2gHYXVNCEamtne0tMnuOCjlao62eLrMsK17GJm6oU
	vV+UYykZsLRXsIis6OP+PFYLiZbGQVqezGoJpUk439eE+vlmwOLovkJ5jkDj9BjEoSGX3vGGYvU
	yOIUI2r5MgsuE5Ksp2IIRwrVnta9UF7JsudEkHzopw5eFJRp+0U=
X-Received: by 2002:a05:6a00:1790:b0:8e2:5976:3e47 with SMTP id d2e1a72fcca58-8f274c6bbeemr3892175b3a.11.1798007969725;
        Tue, 22 Dec 2026 22:39:29 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462533ccsm10037022b3a.28.2026.12.22.22.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:39:29 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com
Cc: netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [PATCH net-next] net: stmmac: enable hardware VLAN insertion for TSO on newer cores
Date: Wed, 23 Dec 2026 14:39:20 +0800
Message-Id: <20261223063920.378313-1-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Since commit 3f6a6eb9ef21 ("net: stmmac: move TSO VLAN tag insertion to
core code") the driver always falls back to software VLAN tag insertion
for TSO skbs: with the tag left to hardware, segments produced from
non-first transmit descriptors lose the tag.

This limitation no longer exists on DWMAC 5.50 onwards and DWXGMAC 3.40
onwards (confirmed by Synopsys), so keep the software fallback limited
to earlier cores and let the newer ones insert the tag in hardware: in
stmmac_tso_xmit() prepare a VLAN context descriptor carrying the tag and
set VTIR on the first descriptor, so the MAC adds the tag to every TSO
segment.

Non-TSO VLAN tag insertion is unaffected: it never suffered from the
TSO limitation and keeps using the existing per-descriptor path.

Tested locally on DWMAC 5.50 (Synopsys ID 0x55) and DWXGMAC 3.40
(Synopsys ID 0x34) cores: with TSO traffic over a VLAN subinterface,
every captured segment carries the 802.1Q tag (900/900 and 811/811
segments respectively), and the MMC transmit VLAN frame counter
increments accordingly.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h  |  2 +
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 80 +++++++++++++++----
 2 files changed, 66 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index ca66248b2e41..f0211a921555 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -39,8 +39,10 @@
 #define DWMAC_CORE_5_00		0x50
 #define DWMAC_CORE_5_10		0x51
 #define DWMAC_CORE_5_20		0x52
+#define DWMAC_CORE_5_50		0x55
 #define DWXGMAC_CORE_2_10	0x21
 #define DWXGMAC_CORE_2_20	0x22
+#define DWXGMAC_CORE_3_40	0x34
 #define DWXLGMAC_CORE_2_00	0x20
 
 /* Device ID */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c311f4e5d2d5..a64551fde526 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4559,6 +4559,17 @@ static size_t stmmac_tso_header_size(struct sk_buff *skb)
 	return size;
 }
 
+static bool stmmac_tso_vlan_insertion_supported(struct stmmac_priv *priv)
+{
+	/* Hardware VLAN tag insertion for TSO segments is only supported
+	 * on GMAC 5.50 onwards and XGMAC 3.40 onwards.
+	 */
+	if (priv->plat->core_type == DWMAC_CORE_XGMAC)
+		return priv->synopsys_id >= DWXGMAC_CORE_3_40;
+
+	return priv->synopsys_id >= DWMAC_CORE_5_50;
+}
+
 /* STM32MP151 (dwmac v4.2) and STM32MP25xx (dwmac v5.3) states for TDES2 normal
  * (read format) descriptor that the maximum header length supported for the
  * TSO feature is 1023 bytes.
@@ -4571,16 +4582,25 @@ static size_t stmmac_tso_header_size(struct sk_buff *skb)
  * and that a the header plus MSS is not larger than 16383 (documented in
  * "Building the Descriptor and the packet for the TSO feature").
  */
-static bool stmmac_tso_valid_packet(struct sk_buff *skb)
+static bool stmmac_tso_valid_packet(struct stmmac_priv *priv,
+				    struct sk_buff *skb)
 {
 	size_t header_len = stmmac_tso_header_size(skb);
 	unsigned int gso_size = skb_shinfo(skb)->gso_size;
 
+	/* When the MAC inserts the VLAN tag itself, the header the TSO
+	 * engine sees is VLAN_HLEN bytes longer than the skb one.
+	 */
+	if (skb_vlan_tag_present(skb) &&
+	    stmmac_tso_vlan_insertion_supported(priv))
+		header_len += VLAN_HLEN;
+
 	return header_len <= 1023 && gso_size >= 64 &&
 	       header_len + gso_size < 16383;
 }
 
-static int stmmac_tso_get_num_desc(struct stmmac_tx_queue *tx_q,
+static int stmmac_tso_get_num_desc(struct stmmac_priv *priv,
+				   struct stmmac_tx_queue *tx_q,
 				   struct sk_buff *skb, u32 pay_len)
 {
 	int i, ndesc = 1;
@@ -4596,6 +4616,8 @@ static int stmmac_tso_get_num_desc(struct stmmac_tx_queue *tx_q,
 	}
 	/* MSS update requires a new descriptor */
 	ndesc += !!(skb_shinfo(skb)->gso_size != tx_q->mss);
+	/* VLAN tag insertion requires a context descriptor */
+	ndesc += !!(priv->dma_cap.vlins && skb_vlan_tag_present(skb));
 
 	return ndesc;
 }
@@ -4641,17 +4663,20 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	unsigned int first_entry, entry, tx_packets, proto_hdr_len;
 	struct dma_desc *desc, *first, *mss_desc = NULL;
+	struct dma_desc *vlan_desc = NULL;
 	struct stmmac_priv *priv = netdev_priv(dev);
 	struct stmmac_txq_stats *txq_stats;
 	u32 tx_coal, pay_len, mss, queue;
 	int i, first_tx, nfrags, ndesc;
 	struct stmmac_tx_queue *tx_q;
 	bool set_ic, is_last_segment;
+	bool has_vlan;
 	dma_addr_t des;
 	u8 hdr;
 
 	nfrags = skb_shinfo(skb)->nr_frags;
 	queue = skb_get_queue_mapping(skb);
+	has_vlan = priv->dma_cap.vlins && skb_vlan_tag_present(skb);
 
 	tx_q = &priv->dma_conf.tx_queue[queue];
 	txq_stats = &priv->xstats.txq_stats[queue];
@@ -4666,7 +4691,7 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 	else
 		hdr = tcp_hdrlen(skb);
 
-	ndesc = stmmac_tso_get_num_desc(tx_q, skb, pay_len);
+	ndesc = stmmac_tso_get_num_desc(priv, tx_q, skb, pay_len);
 	if (unlikely(stmmac_tx_avail(priv, queue) < ndesc)) {
 		if (!netif_tx_queue_stopped(netdev_get_tx_queue(dev, queue))) {
 			netif_tx_stop_queue(netdev_get_tx_queue(priv->dev,
@@ -4703,6 +4728,23 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 	if (mss_desc)
 		first_entry = STMMAC_NEXT_ENTRY(first_entry,
 						priv->dma_conf.dma_tx_size);
+
+	/* Reserve a context descriptor slot for the VLAN tag. It sits
+	 * between the MSS context descriptor (if any) and the first
+	 * transmit descriptor; it is only filled in below, once the DMA
+	 * mappings succeeded, so the error paths never leave a stale
+	 * descriptor behind.
+	 */
+	if (has_vlan) {
+		if (tx_q->tbs & STMMAC_TBS_AVAIL)
+			vlan_desc = &tx_q->dma_entx[first_entry].basic;
+		else
+			vlan_desc = &tx_q->dma_tx[first_entry];
+
+		first_entry = STMMAC_NEXT_ENTRY(first_entry,
+						priv->dma_conf.dma_tx_size);
+	}
+
 	entry = first_entry;
 
 	WARN_ON(tx_q->tx_skbuff[entry]);
@@ -4720,6 +4762,11 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 		goto error;
 
 	stmmac_set_desc_addr(priv, first, des);
+
+	/* Request hardware VLAN insertion for every TSO segment */
+	if (has_vlan)
+		stmmac_set_desc_vlan(priv, first, STMMAC_VLAN_INSERT);
+
 	stmmac_tso_allocator(priv, &entry, des + proto_hdr_len, pay_len,
 			     (nfrags == 0), queue);
 
@@ -4831,13 +4878,16 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 				   is_last_segment, hdr / 4,
 				   skb->len - proto_hdr_len);
 
-	/* If context desc is used to change MSS */
+	/* Grant the context descriptors' ownership only after the first
+	 * descriptor has been completely written, including its own bit.
+	 */
+	if (vlan_desc) {
+		stmmac_set_desc_vlan_tag(priv, vlan_desc,
+					 skb_vlan_tag_get(skb), 0x0, 0x0);
+		dma_wmb();
+		stmmac_set_tx_owner(priv, vlan_desc);
+	}
 	if (mss_desc) {
-		/* Make sure that first descriptor has been completely
-		 * written, including its own bit. This is because MSS is
-		 * actually before first descriptor, so we need to make
-		 * sure that MSS's own bit is the last thing written.
-		 */
 		dma_wmb();
 		stmmac_set_tx_owner(priv, mss_desc);
 	}
@@ -5180,16 +5230,14 @@ static netdev_features_t stmmac_features_check(struct sk_buff *skb,
 
 	if (skb_is_gso(skb)) {
 		if (!stmmac_tso_channel_permitted(priv, queue) ||
-		    !stmmac_tso_valid_packet(skb))
+		    !stmmac_tso_valid_packet(priv, skb))
 			features &= ~NETIF_F_GSO_MASK;
 
-		/* If we are going to be using hardware TSO, always insert
-		 * VLAN tag to SKB payload for TSO frames.
-		 *
-		 * Never insert VLAN tag by HW, since segments split by
-		 * TSO engine will be un-tagged by mistake.
+		/* Fall back to software VLAN tag insertion on cores
+		 * without hardware support for it.
 		 */
-		if (features & NETIF_F_GSO_MASK)
+		if ((features & NETIF_F_GSO_MASK) &&
+		    !stmmac_tso_vlan_insertion_supported(priv))
 			features &= ~(NETIF_F_HW_VLAN_STAG_TX |
 				      NETIF_F_HW_VLAN_CTAG_TX);
 	}
-- 
2.34.1

