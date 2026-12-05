Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491353;
	b=FkYHgw2k2HmaB9p5nXI1RAEiG/aTlPl2b9Mu9wcCgxaWEGmtbnXJxcVDOvSHgQjoAsgj
	 p5IB/9TjMBBxeo6elcTc1eO/TvXmHxnlDgdmXw1VElWRBHMn7vlTFcxRsHinR+cLbCU7B
	 24jiQ52IMGpv9hMdFj+fkTlxgW03QvZyXLtqcjHkyydQa4WOXlmloMJOgpBzEOa6pbQd9
	 CvNl8XSTmX8X4pFmste2+7Jw4rklIwgnexyz8zG0Hed/+vwwUM8W2S7n5JXNPiuwon83N
	 2RXb//pwDT0+Sa936AuC//eOu5T1QeUScrEq1uVPGYgzP2h0Mwyi9A5cFGqKciz4Qrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=snq0kWf5ms61tfTxNScy8+WfqdVNsX8cagFzzwWGkpQ=;
	b=D0P5elpjfXbY6LMtQFI+AbmSgsFo7s957RHhEVy/XSrdl+Cj9SfqjKYgc7DUHuvd+lYW
	 z1ojs5G7qjiW7ciDuNhnQ83bZWcR42/KfeGGe2ekpcFLfF7RV4qO8NgzKFJJ3N48C0wz8
	 /Eh1HfJqXGei5a6ejs0tMShsWpBFjPgkWmrsoPdGyJFFaq1yYad93oeOiWrP+5izFnSTo
	 F6pE5p+bWIbYWgxIzSbxcVQlm5MRZzozpHeH5Bgfx0td6oB2x6xmnUOh6mEUNk1ccU1hi
	 uKNxSutNowghqi0auA8sLaD4PeTWeVxX0pqk4f1z/pxbiMnAt+yNeiFiS4khSn++80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAba6r7H;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE79606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE79606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAba6r7H
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso1784907b3a.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491353; x=1797096153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=snq0kWf5ms61tfTxNScy8+WfqdVNsX8cagFzzwWGkpQ=;
        b=SAba6r7HansUrZSSLfgBoCW9x3n8oyzkc4ipLS30UG/QOYYmVL0A3KeuhXQlSq46Jc
         MgJdcpoTnAqHBs+gouZYsJjzNhDTIzqo5Bx+QYSAfErZAp8y4SxRJxaOlc6OhkTPtzw5
         lyPFY35kuwT9Rlv9LaT+KfeDLu02HO07mpPiB9ZVU7ChkBqIoAcmoMaJ3Dq9RvoCLLAa
         v1dWu2cyZE2E7gg9hCebHon3quj5/sjgZ2mIWcizRxeJIQs2pl1j3IZfQOTRWYir4yuQ
         RNZPxmAazsjlIoaplTaB8EEhsO7hjQdjB28uZ/Sg2ufby2C2tC6S2tEtD5OexZjEXN8l
         UV9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491353; x=1797096153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=snq0kWf5ms61tfTxNScy8+WfqdVNsX8cagFzzwWGkpQ=;
        b=MsDdnaxvCv+XiYNkbcUhuPJcyJ6q8Xy+7mCvrysM2OX+wY5A6vyTb3pFrTAOIHEGHH
         94BeMbEb9nXKUFf8QStDSYoIjWdeyazort8zCxwR1v38GtPw/uyDQ84XMXjrajHrLMXd
         EK5c96PQyHxkxwJdqmnMt7kW9E4nSZ1AlecPRtCS0+2Y5ymOY/Rwmku3a71ITgZWu1OD
         CAKdiwmApddEeE/Zm2aAfxZkKUIIwzBWphusKs6Wg9bC4peJ9RhxxM0gXJAR2C7HLtcP
         LYUBBMss3uq8XqKxmj1W+xvWDoz0vRLSnDHIK7yCFe2/MR07eLSWaa3xNSWh8xQWnmEx
         yiSA==
X-Gm-Message-State: AB4q+uFJtdejJVPxecyul3Z8li7u2wloGtE4VFKaQGHDDn2WTMdHwd2F
	jMmEmL8G9PBWwMF0pkG1fVQs3HTm59UdK3pP0yjf5I2YrOvkxktpzls2
X-Gm-Gg: AZFdTZcrJC41xK1vZDETBqS/BGWjuqVsedruHtta45UV+T5YdRs1uaNZxd0SqAkyDzE
	8y9/FHMLE/Yf/8GDiNFzGlZU73KEXKTW+RiiBT1hB3C/eRbMd4CYxUtvd9NF+dZxlDBbJOuGGNk
	KzY5Bo9HYML1JobgufQWPY+GEUvvpqWeweND6oagFSqoWDRaTaPTn+xBidIyj92wrbllmGHh1Dt
	yVr+Ow3sKR8BzAFkw5w8SRjFatOu6owdmgOX+OMougnZ7tVoq/W96uBTW1hzTkoZWyemHFskDXJ
	WYKD21xfIEZOoFHfHllekJ9YRY2pA5ABhDVXWGe5YbkltqB5nn6zDZhoxPSRzHrbKnZVJEUeQw4
	waBcAZ5K19KJvAnhn3KFsH9iXuTPlGhkKxmF4wY615pFjVS2zCcwbl1Exc2it3nh6S8B0kBjqu6
	AhK+opo6qRBz1ydY6Q/034i931sClrg5rIWO/OEhZHQGDb9gyt3nvOVOqkbuVBFKuR1W7px4OBE
	JUg31UaDgMfoN7iMLmPwA9+zZpniC9v+yV9KmwvFlaTp5Fkq0LG2fiJ2hX0gwWMu7jyt1osKImm
	7P44hshkUAYyqPRyKOaechOHcCiEpAasifjiQm/k3TEJWzHjY6CssSf9Tq1/BpmPtKJml+xSaa6
	eYzh26U7gVzHxhfidINClXCLQmgoSKH+pcXR14qvhMBTa
X-Received: by 2002:a17:90b:3806:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b5e0630aa1mr3630478a91.18.1796491352622;
        Sat, 05 Dec 2026 09:22:32 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:32 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 03/13] net: ethernet: mtk_eth_soc: add a per-SoC TX done interrupt mask
Date: Sun,  6 Dec 2026 01:21:42 +0800
Message-ID: <20261205172152.3142989-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

Prepare for RT3883, where the TX done interrupt is on another bit.

Add tx.irq_done_mask to struct mtk_soc_data, set it to MTK_TX_DONE_INT
for all SoCs and use it instead. No functional change.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 35 ++++++++++++++-------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  3 +-
 2 files changed, 25 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 20f6566a84..a52f6a57ee 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2603,7 +2603,7 @@ static int mtk_napi_tx(struct napi_struct *napi, int budget)
 
 	if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
 		mtk_handle_status_irq(eth);
-	mtk_w32(eth, MTK_TX_DONE_INT, reg_map->tx_irq_status);
+	mtk_w32(eth, eth->soc->tx.irq_done_mask, reg_map->tx_irq_status);
 	tx_done = mtk_poll_tx(eth, budget);
 
 	if (unlikely(netif_msg_intr(eth))) {
@@ -2616,11 +2616,11 @@ static int mtk_napi_tx(struct napi_struct *napi, int budget)
 	if (tx_done == budget)
 		return budget;
 
-	if (mtk_r32(eth, reg_map->tx_irq_status) & MTK_TX_DONE_INT)
+	if (mtk_r32(eth, reg_map->tx_irq_status) & eth->soc->tx.irq_done_mask)
 		return budget;
 
 	if (napi_complete_done(napi, tx_done))
-		mtk_tx_irq_enable(eth, MTK_TX_DONE_INT);
+		mtk_tx_irq_enable(eth, eth->soc->tx.irq_done_mask);
 
 	return tx_done;
 }
@@ -3438,7 +3438,7 @@ static irqreturn_t mtk_handle_irq_tx(int irq, void *_eth)
 
 	eth->tx_events++;
 	if (likely(napi_schedule_prep(&eth->tx_napi))) {
-		mtk_tx_irq_disable(eth, MTK_TX_DONE_INT);
+		mtk_tx_irq_disable(eth, eth->soc->tx.irq_done_mask);
 		__napi_schedule(&eth->tx_napi);
 	}
 
@@ -3456,8 +3456,10 @@ static irqreturn_t mtk_handle_irq(int irq, void *_eth)
 		    eth->soc->rx.irq_done_mask)
 			mtk_handle_irq_rx(irq, _eth);
 	}
-	if (mtk_r32(eth, reg_map->tx_irq_mask) & MTK_TX_DONE_INT) {
-		if (mtk_r32(eth, reg_map->tx_irq_status) & MTK_TX_DONE_INT)
+	if (mtk_r32(eth, reg_map->tx_irq_mask) &
+	    eth->soc->tx.irq_done_mask) {
+		if (mtk_r32(eth, reg_map->tx_irq_status) &
+		    eth->soc->tx.irq_done_mask)
 			mtk_handle_irq_tx(irq, _eth);
 	}
 
@@ -3470,10 +3472,10 @@ static void mtk_poll_controller(struct net_device *dev)
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 
-	mtk_tx_irq_disable(eth, MTK_TX_DONE_INT);
+	mtk_tx_irq_disable(eth, eth->soc->tx.irq_done_mask);
 	mtk_rx_irq_disable(eth, eth->soc->rx.irq_done_mask);
 	mtk_handle_irq_rx(eth->irq[MTK_FE_IRQ_RX], eth);
-	mtk_tx_irq_enable(eth, MTK_TX_DONE_INT);
+	mtk_tx_irq_enable(eth, eth->soc->tx.irq_done_mask);
 	mtk_rx_irq_enable(eth, eth->soc->rx.irq_done_mask);
 }
 #endif
@@ -3662,7 +3664,7 @@ static int mtk_open(struct net_device *dev)
 
 		napi_enable(&eth->tx_napi);
 		napi_enable(&eth->rx_napi);
-		mtk_tx_irq_enable(eth, MTK_TX_DONE_INT);
+		mtk_tx_irq_enable(eth, soc->tx.irq_done_mask);
 		mtk_rx_irq_enable(eth, soc->rx.irq_done_mask);
 		refcount_set(&eth->dma_refcnt, 1);
 	} else {
@@ -3747,7 +3749,7 @@ static int mtk_stop(struct net_device *dev)
 	for (i = 0; i < MTK_MAX_DEVS; i++)
 		mtk_gdm_config(eth, i, MTK_GDMA_DROP_ALL);
 
-	mtk_tx_irq_disable(eth, MTK_TX_DONE_INT);
+	mtk_tx_irq_disable(eth, eth->soc->tx.irq_done_mask);
 	mtk_rx_irq_disable(eth, eth->soc->rx.irq_done_mask);
 	napi_disable(&eth->tx_napi);
 	napi_disable(&eth->rx_napi);
@@ -4236,9 +4238,9 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 	mtk_rx_irq_disable(eth, ~0);
 
 	/* FE int grouping */
-	mtk_w32(eth, MTK_TX_DONE_INT, reg_map->pdma.int_grp);
+	mtk_w32(eth, eth->soc->tx.irq_done_mask, reg_map->pdma.int_grp);
 	mtk_w32(eth, eth->soc->rx.irq_done_mask, reg_map->pdma.int_grp + 4);
-	mtk_w32(eth, MTK_TX_DONE_INT, reg_map->qdma.int_grp);
+	mtk_w32(eth, eth->soc->tx.irq_done_mask, reg_map->qdma.int_grp);
 	mtk_w32(eth, eth->soc->rx.irq_done_mask, reg_map->qdma.int_grp + 4);
 	mtk_w32(eth, 0x21021000, MTK_FE_INT_GRP);
 
@@ -5440,6 +5442,7 @@ static const struct mtk_soc_data mt2701_data = {
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5468,6 +5471,7 @@ static const struct mtk_soc_data mt7621_data = {
 	.foe_entry_size = MTK_FOE_ENTRY_V1_SIZE,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5498,6 +5502,7 @@ static const struct mtk_soc_data mt7622_data = {
 	.foe_entry_size = MTK_FOE_ENTRY_V1_SIZE,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5527,6 +5532,7 @@ static const struct mtk_soc_data mt7623_data = {
 	.disable_pll_modes = true,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5553,6 +5559,7 @@ static const struct mtk_soc_data mt7629_data = {
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5583,6 +5590,7 @@ static const struct mtk_soc_data mt7981_data = {
 	.foe_entry_size = MTK_FOE_ENTRY_V2_SIZE,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma_v2),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN_V2,
 		.dma_len_offset = 8,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5613,6 +5621,7 @@ static const struct mtk_soc_data mt7986_data = {
 	.foe_entry_size = MTK_FOE_ENTRY_V2_SIZE,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma_v2),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN_V2,
 		.dma_len_offset = 8,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5643,6 +5652,7 @@ static const struct mtk_soc_data mt7988_data = {
 	.foe_entry_size = MTK_FOE_ENTRY_V3_SIZE,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma_v2),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN_V2,
 		.dma_len_offset = 8,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5667,6 +5677,7 @@ static const struct mtk_soc_data rt5350_data = {
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 1291c324a8..9b20b39eae 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1207,7 +1207,7 @@ struct mtk_reg_map {
  * @has_accounting		Bool indicating support for accounting of
  *				offloaded flows.
  * @desc_size			Tx/Rx DMA descriptor size.
- * @irq_done_mask		Rx irq done register mask.
+ * @irq_done_mask		Tx/Rx irq done register mask.
  * @dma_l4_valid		Rx DMA valid register mask.
  * @dma_max_len			Max DMA tx/rx buffer length.
  * @dma_len_offset		Tx/Rx DMA length field offset.
@@ -1228,6 +1228,7 @@ struct mtk_soc_data {
 	bool		disable_pll_modes;
 	struct {
 		u32	desc_size;
+		u32	irq_done_mask;
 		u32	dma_max_len;
 		u32	dma_len_offset;
 		u32	dma_size;
-- 
2.53.0

