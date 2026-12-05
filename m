Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491406;
	b=FL4yZnXc0Lg512r5C8FF9pYDHE/JsJzObzaRO72qs9ovNI4Xpg2VBPKzalahbMcykux5
	 uZa4vJBgh04HSzaZCmcxsp92RJIiD1Wi5vUuoHTABsCKkxh8xkf4bK3RllHSZVKgFx6zB
	 Nss94mjVHgvyHQsncyK1QtFyYAHyAeponQ/otiG3P+fwz4dHYSP622+WA1jjXTDx8LjhW
	 hIV1UIQZenhhsk0yjyrzCbLLgjL4+/SCttSan2H4534gtLMcSvPHNQr6NZH1g8mwa+3/C
	 WpACe8O5rweyTRGwoX1D3NbVrJz93V3GcLxjh8Qg17iLER3AT8KhganYaV8PBc9DqtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=;
	b=M+N+lbZNe++WLFALO5m5ZDsN/oapj/feqSyj5mQENSK8ymYDLjXoFaHMhaA1VbC5GlNq
	 lcjBiMbzyqsyKcGP/ML1hVE0X+r3LMJ2QliA5mEpotgrgqkHBkylzUsIRfuyTNkbnaIlD
	 nUE7G590juqWXX/0vz6XVcaiX1eRvm5F/dSpLbstFQ3sSTs46c5IvMBiFppiow++b4EXg
	 aTNftQJCOPCG/jVhx+3s0DM5l+8SGvV6HhU1WVQ8l4lRs6QGgGnFwBYLpJsXo3NC6ATeb
	 qk8jIJtXP53t26whK3tOmR25eTrMoGW8YgcCko1q4XXoo4CYwEa1p3dkwx+XlszhFzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi72ws1y;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3D4606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3D4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi72ws1y
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02f04a426so15554815ad.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491405; x=1797096205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=;
        b=hi72ws1yG05zTQRdAT2wmhHQ+U72WsIV6gMYBE+cCoqdHFCQUFe617Y5uEyj/gFuRe
         W3UWKtmPVxW90l+bb6N+1O+IkFOFkx/lMN+WlAJh2qZ4Vekc/S7QojxgKDeSXhhuMeMp
         eNZm1HcJruEazLveWsPXR8wIHSUNgwhkevzu+3RGrjGPSwty3mzmkYCcHZVQZusGxxLS
         UbsEpE/8wlYrSraPdr1YpJhw8NXLm7CGsBX2TuutDKd9CGDEHQDKJAzAtPBPi/6x61+Q
         JPuU0cUXp9odUx40iU+z/7Up2OoBnY+3eDIIhzpCXEy1L77H4Bih18CrcUmnBjpWF39/
         5igQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491405; x=1797096205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=;
        b=EfV38M5yByBy23fsPrexy13VSnIMNWatfh3mXSXM+7MC9A+F7GcshIqfURl1/vSKCM
         Mb/Lj122Sib7Q3PIRDJFEspjXJuU2QheJYsLXaQAJZDJwauJu5TPoWmCMpjXQ186WJw5
         wF1mnMfWWPrB48gDJrsOrEnDRsyf9rzQZWIrr5q19bQZ/LyFfWI3PnXsv1kQ9xZgTCi3
         Vta4zAdVGSIZqAvLxyIJLVcYKT2ztTXmQqKApT6lYduq2vucLWVJkGXlX50t+SeHIpch
         hVTtBkmSGRsnMbBWRXB9DePTAsC2ocPx2bb0R9fNofKYAHZt+UYrTdMRlgJ8ZctY361C
         DodA==
X-Gm-Message-State: AB4q+uGWQguhP2QwUqrRyOX/0kIbesPwAXdYnkvKnZUh3sljCZo+HyMz
	GttWxdDmsA8kqi0TMJr4Vyjc59zjRtdH3VusGMqYqP+AVG2lrT+Xl8h8
X-Gm-Gg: AZFdTZfVR9wbPJwU8cOJzrHlGwj74O37AzKqxQSs6ZZRyhOrOIt9w7OBjWN6DS0tYTr
	OhzxvdNuFtC/90dfXwgj+vsOGXO7QoV1O/N3bdJAio8NlbYWAweledZnx9mXUjz4uHD6X4H2dOM
	3+m/l05+ca25LiCKOWcUv+sTbRyAO0tbP0EanFjAGueUZFiR/mNhjQxTt32rSbZzz0xLG/EOyQA
	6iSSPf0ie7+YJdphNgbTZQKT7yw7VlWyWHkRlIUQ4cvfWX/lsNr0rm8OWbHc6gSqbgCEghdpWpV
	5h04UaTgYATClyn/X1C9ir4LcDK1JBGApAk6i+tOD+feG70Tod1sCaBw+MBA5mRbgfYrXlP1UZh
	EFA5Ze9Rgok8/0X//JDqKDniEWinG5S2wJFGCXIuFcLUgI1/C4qTfOeLoG+k21jd+EsNj49xxsR
	0rEDL+aAPnheE+eoUzpWKzCxzK7TNuOIhaODhGU49ogd+La026v8CWvu66QrrDzJMxr0wMISWOt
	iwS83nymxIIYLXa18Q1mXuk4VHMkrxqhYoB+cvdmxJEneOTRwJGRFqZOqopReivuYedU0TA3lPp
	tIi04w4Q5lsb56aBqNZctMNzfnJ7QkMmeYu4YA+6tPAK2sj5F49kxFJGbRNBgAPs0kZz7K0WXBx
	J8OwBZfvMw36ejsbIf5033fuu/cuGbPeR+TNp8rIEcPy4
X-Received: by 2002:a17:90b:4fc1:b0:3b5:32db:124 with SMTP id 98e67ed59e1d1-3b5e0549415mr5599828a91.9.1796491405488;
        Sat, 05 Dec 2026 09:23:25 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:25 -0800 (PST)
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
Subject: [PATCH net-next 13/13] net: ethernet: mtk_eth_soc: add RT305x support
Date: Sun,  6 Dec 2026 01:21:52 +0800
Message-ID: <20261205172152.3142989-14-hjf3108@gmail.com>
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

RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
single GMAC, which is wired to port 6 of the embedded switch. It has no
MDIO_CFG to force the link with, so use the MAC operations of MT7628.

Add support for the RT305x SoCs.

Build tested only, as no RT305x hardware was available.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 45 +++++++++++++++++----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  8 +++-
 2 files changed, 45 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index d442c33ee8..e71607feed 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -997,7 +997,7 @@ static void rt5350_mac_link_up(struct phylink_config *config,
 {
 }
 
-/* MT76x8 (rt5350-eth) does not expose any MAC control registers */
+/* RT305x and MT76x8 (rt5350-eth) do not expose any MAC control registers */
 static const struct phylink_mac_ops rt5350_phylink_ops = {
 	.mac_config = rt5350_mac_config,
 	.mac_link_down = rt5350_mac_link_down,
@@ -1050,7 +1050,7 @@ static void rt2880_mac_link_up(struct phylink_config *config,
 		RT_MDIO_RX_SKEW | RT_MDIO_TX_SKEW, val, RT_MDIO_CFG(mac->id));
 }
 
-/* RT2880 family GMACs force the link through MDIO_CFG */
+/* RT2880 family RGMII GMACs force the link through MDIO_CFG */
 static const struct phylink_mac_ops rt2880_phylink_ops = {
 	.mac_config = rt5350_mac_config,
 	.mac_link_down = rt2880_mac_link_down,
@@ -3673,7 +3673,7 @@ static void mtk_gdm_config(struct mtk_eth *eth, u32 id, u32 config)
 	val &= ~0xffff;
 
 	/* take frames up to 2 KB, the RX buffer size */
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880)) {
+	if (eth->soc->rt_jumbo) {
 		val &= ~RT_GDMA_JMB_LEN;
 		val |= RT_GDMA_JMB_EN | FIELD_PREP(RT_GDMA_JMB_LEN, 2);
 	}
@@ -4293,7 +4293,8 @@ static void rt2880_hw_init(struct mtk_eth *eth)
 		FIELD_PREP(RT_US_CYC_CNT, clk_get_rate(clk) / HZ_PER_MHZ),
 		RT_FE_GLO_CFG);
 
-	mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
+	if (eth->soc->pse_fq_cfg)
+		mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
 
 	if (eth->soc->hw_features & NETIF_F_IP_CSUM)
 		mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
@@ -5140,10 +5141,10 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 			  mac->phylink_config.supported_interfaces);
 	}
 
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628))
-		mac_ops = &rt5350_phylink_ops;
-	else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880))
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880 | MTK_RGMII))
 		mac_ops = &rt2880_phylink_ops;
+	else if (mtk_is_ralink(eth))
+		mac_ops = &rt5350_phylink_ops;
 
 	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_2P5GPHY) &&
 	    id == MTK_GMAC2_ID)
@@ -5191,6 +5192,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628))
 		eth->netdev[id]->max_mtu = MTK_MAX_RX_LENGTH - MTK_RX_ETH_HLEN;
+	else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880) &&
+		 !eth->soc->rt_jumbo)
+		eth->netdev[id]->max_mtu = ETH_DATA_LEN;
 	else
 		eth->netdev[id]->max_mtu = MTK_MAX_RX_LENGTH_2K - MTK_RX_ETH_HLEN;
 
@@ -5851,6 +5855,7 @@ static const struct mtk_soc_data rt2880_data = {
 	.required_clks = RT3883_CLKS_BITMAP,
 	.required_pctl = false,
 	.pse_fq_cfg = RT2880_PSE_FQ_128Q,
+	.rt_jumbo = true,
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
@@ -5869,6 +5874,30 @@ static const struct mtk_soc_data rt2880_data = {
 	},
 };
 
+static const struct mtk_soc_data rt3050_data = {
+	.reg_map = &rt2880_reg_map,
+	.caps = RT305X_CAPS,
+	.hw_features = MTK_HW_FEATURES_RT3883,
+	.required_clks = RT3883_CLKS_BITMAP,
+	.required_pctl = false,
+	.version = 1,
+	.tx = {
+		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = RT_INT_TX_DLY,
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+	.rx = {
+		.desc_size = sizeof(struct mtk_rx_dma),
+		.irq_done_mask = RT_INT_RX_DLY,
+		.dma_l4_valid = RX_DMA_L4_VALID_PDMA,
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+};
+
 static const struct mtk_soc_data rt3883_data = {
 	.reg_map = &rt2880_reg_map,
 	.caps = RT3883_CAPS,
@@ -5876,6 +5905,7 @@ static const struct mtk_soc_data rt3883_data = {
 	.required_clks = RT3883_CLKS_BITMAP,
 	.required_pctl = false,
 	.pse_fq_cfg = RT3883_PSE_FQ_256Q,
+	.rt_jumbo = true,
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
@@ -5928,6 +5958,7 @@ const struct of_device_id of_mtk_match[] = {
 	{ .compatible = "mediatek,mt7986-eth", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-eth", .data = &mt7988_data },
 	{ .compatible = "ralink,rt2880-eth", .data = &rt2880_data },
+	{ .compatible = "ralink,rt3050-eth", .data = &rt3050_data },
 	{ .compatible = "ralink,rt3883-eth", .data = &rt3883_data },
 	{ .compatible = "ralink,rt5350-eth", .data = &rt5350_data },
 	{},
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index fbcdcbd849..716dac1536 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1180,6 +1180,8 @@ enum mkt_eth_capabilities {
 
 #define RT3883_CAPS  (MTK_RGMII | MTK_SHARED_INT | MTK_SOC_RT2880)
 
+#define RT305X_CAPS  (MTK_SHARED_INT | MTK_SOC_RT2880)
+
 struct mtk_tx_dma_desc_info {
 	dma_addr_t	addr;
 	u32		size;
@@ -1257,7 +1259,10 @@ struct mtk_reg_map {
  * @foe_entry_size		Foe table entry size.
  * @has_accounting		Bool indicating support for accounting of
  *				offloaded flows.
- * @pse_fq_cfg			PSE free queue config of the RT2880 family.
+ * @pse_fq_cfg			PSE free queue config of the RT2880 family,
+ *				0 keeps the reset value.
+ * @rt_jumbo			Bool indicating that the RT2880 family GDMA
+ *				has a jumbo frame limit.
  * @desc_size			Tx/Rx DMA descriptor size.
  * @irq_done_mask		Tx/Rx irq done register mask.
  * @dma_l4_valid		Rx DMA valid register mask.
@@ -1279,6 +1284,7 @@ struct mtk_soc_data {
 	bool		has_accounting;
 	bool		disable_pll_modes;
 	u32		pse_fq_cfg;
+	bool		rt_jumbo;
 	struct {
 		u32	desc_size;
 		u32	irq_done_mask;
-- 
2.53.0

