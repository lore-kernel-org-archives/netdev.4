Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491348;
	b=JAxKPzBMoX2rGwEwZAO7Iai8axRtfekb1N5ppARgqbHky3H7dN3OtdVxHST3hlmG3rI+
	 vxHHR2nHVFYwyG8y594pvmiLjZQovxuwz6JsO/mfsQvsBgy0OnU+BTzLFJkgeLA3A7uG3
	 e96jFeu58corXBC0qeEH7SQPLotnqKuWEUQbkm3+hd0L6nLM6lzWB6Fr1FQEEdMXg0/7H
	 MenpH67ojROc5h+Vkv7qLyrQAKFNS6zRT7oSYrtEz0SSqygKSR4vIOL4Ri+Fq0RMx6nud
	 pJwStmF93Bbqfr2P9VlNyNzMgXS96wsoaIZtB1W4HTlYB0E9ywSClbObsdzcowyROgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
	b=GOcfCVvGxPmDsfT7PUDex5/IIKDfI37PogPv1qhXjwdQIZw7A7RPE1Jt5A0wI2/7Et4h
	 3ytIlefUhwcsaCXLxeztVmDLVVRC9nzR1sFahxHk8acN93sbQe5NR6QL0syaXr16fj1rm
	 RS0XHjyV4Mb2y3KS+JnYmAf0BoVKxIPsEDSb5nl6lV+bW36Z2gm7MIl/tR+5+s97wmJrt
	 0B2njiro/5P5lqil0ZO/AzZaNJR5l01RdtvemEIJsKVgVyJRq82tQ8r51K47L5VHabqV7
	 MzUvgW8RqSObvU6tT75bG9+olP4LMQ/8bSZ3u4WlXYLDheS0YuPJmKZ+ORvYzvJagMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRBSRRze;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250DD606A333
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250DD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRBSRRze
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1124798a91.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491347; x=1797096147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
        b=XRBSRRzeXRbk/BXPzCeemKo+7SidE2MJnM/ofoy5XQs4HgyFCNEZxix5oAEEwBB1b5
         oSNv5yNQ6M5uqEtvJ3cjsCnxMmRGZBP5p5wJzmwh8nyzEBnjhRdCht6Wr8RPqDno3kc1
         taGmisoNmE45r2AgU3HIajbvWkdXzDEKQvWn8rX+C/3+DrNHax1dh+tLyjqGNWDcxvv/
         nXSyvKSe6H87nCjfn/1yoW1JEUmU6LegLSeB9FmCSQb4WM+ELKDe9jmIDgyWSMa+dsfO
         FV4xt1fBvzSclLVdFAprpg0L68fOEMSL3tHiNh9YFfyNfOTou+HniWMeOuSQPIVMFzym
         VOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491347; x=1797096147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
        b=DiJba/qFAEsrSRKfxehNXSLs/cN7RDdJA7H1pWphMEAOOt8/IXHmBqaZZ+x+RDFDgA
         X0Fb8fHlVRRxt9OdW5A0IZNzR2aOi5f9s2UF7L/HA9aZIQ0+448R29LQ/YQS93Bh0AAq
         4Zbyn4j/U3Q3l9RwWxNX/OqImqN0C3DJh0bTDiwyJz1aChkDhgLa62KfM5b24Gdx0QED
         V6Q0d/BBIufQelC7kv7zyKfNt0o6LX88oDVZpEvcewK0EVIPenPEKaoNcwIEQe2o3nSu
         KHbrsdBgQgm6TAdv4UuI/L5XKMVyrohSQsqY1ISDky6qXYr4T9UcT3kqSptCZEegkBHA
         06lQ==
X-Gm-Message-State: AB4q+uGEQn+jUHSEhygiQepfuRGo7rg93FC+yWQ5tOzsyo/c+m+ttMPw
	l+TqdkNCiGs5nzmFCqOZpTcg6nunWuKPqvfCzUH2w60KMtrJokRiC2rs
X-Gm-Gg: AZFdTZc707l7V+uQ6RHVDF+mAq989sWoCHsKYiPygxrI5XjZnT4QDJYs66tZb62b5Zl
	TDBzirWMgNKx3Y5NUEw2Mt0icfCQM/FEWg7+YLKhgX4clmxeehBIIIEV1dLmlyR00xqMGNb0BXi
	NPIBEBOQm5miupyop+pyTi/iHR+SGdcGcCD+SHCaprl/H1N7AhlN+y68gZ85luuXmpGORM8e3nB
	FU1x9jV5nk1JFwGpCaz9Qv8aLHbYK5JiiAiuD+uCZ2Zld/QFOPXftOBSwmiAWSxKQgLJke+bVVj
	691X+5LiIkqW8v7Fg3Kb9IvNHBBS5s+muM9TG6U+R8NLmouoxgUQwFJNbKsWMNfHuNyIDaEMnRl
	SaSY8KXXW0a+t8K/OU+E868bdm1YTzjgGtICYAqrjhvhWPV6kToxbGYGoylLv8m1GIhUPLGjzNZ
	8nEBg0BGyNIl1eWB6e2YNJFiv63n4rR4fqoGNpu8h4mg/O8Iu2Zhe3r6NGAaExUFdZcwOEAx2QO
	Vu+sZR4KDcnlSWQIHkS2dP8O6SpTaXB4iKgKgfdo5fimytBP6Pazg3Md8IHZdchDDHqYZO5lC6g
	060iNLKqLIFYykwzeYNToTBg5KG6kIBbL9RgvJwww/atv0ktPUwDKFJ1QVl5p3aHtfR6PCzUSjW
	yVow3M26MFpdFgPtAmMW2LpimyoRs+bYLgPK1qrQ6kMNO
X-Received: by 2002:a17:90b:3a4d:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b5e0693f13mr5037573a91.19.1796491347392;
        Sat, 05 Dec 2026 09:22:27 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:26 -0800 (PST)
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
Subject: [PATCH net-next 02/13] net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the register map
Date: Sun,  6 Dec 2026 01:21:41 +0800
Message-ID: <20261205172152.3142989-3-hjf3108@gmail.com>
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

Prepare for RT3883, where the PDMA registers are at other offsets.

Add the TX ring registers to the pdma part of struct mtk_reg_map, next
to the RX ones, and use them instead. No functional change.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 18 +++++++++++-------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  6 +++++-
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index e4b703a79d..20f6566a84 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -98,6 +98,10 @@ static const struct mtk_reg_map mt7628_reg_map = {
 	.tx_irq_mask		= 0x0a28,
 	.tx_irq_status		= 0x0a20,
 	.pdma = {
+		.tx_ptr		= MT7628_TX_BASE_PTR0,
+		.tx_cnt_cfg	= MT7628_TX_MAX_CNT0,
+		.pctx_ptr	= MT7628_TX_CTX_IDX0,
+		.pdtx_ptr	= MT7628_TX_DTX_IDX0,
 		.rx_ptr		= 0x0900,
 		.rx_cnt_cfg	= 0x0904,
 		.pcrx_ptr	= 0x0908,
@@ -1709,7 +1713,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 
 		next_idx = NEXT_DESP_IDX(txd_to_idx(ring, txd, soc->tx.desc_size),
 					 ring->dma_size);
-		mtk_w32(eth, next_idx, MT7628_TX_CTX_IDX0);
+		mtk_w32(eth, next_idx, soc->reg_map->pdma.pctx_ptr);
 	}
 
 	return 0;
@@ -2083,7 +2087,7 @@ static int mtk_xdp_submit_frame(struct mtk_eth *eth, struct xdp_frame *xdpf,
 
 		idx = txd_to_idx(ring, txd, soc->tx.desc_size);
 		mtk_w32(eth, NEXT_DESP_IDX(idx, ring->dma_size),
-			MT7628_TX_CTX_IDX0);
+			soc->reg_map->pdma.pctx_ptr);
 	}
 
 	spin_unlock(&eth->page_lock);
@@ -2527,7 +2531,7 @@ static int mtk_poll_tx_pdma(struct mtk_eth *eth, int budget,
 	u32 cpu, dma;
 
 	cpu = ring->cpu_idx;
-	dma = mtk_r32(eth, MT7628_TX_DTX_IDX0);
+	dma = mtk_r32(eth, eth->soc->reg_map->pdma.pdtx_ptr);
 	xdp_frame_bulk_init(&bq);
 
 	while ((cpu != dma) && budget) {
@@ -2750,10 +2754,10 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
 		ring->cpu_idx = 0;
-		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
-		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
-		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);
-		mtk_w32(eth, MT7628_PST_DTX_IDX0, soc->reg_map->pdma.rst_idx);
+		mtk_w32(eth, ring->phys_pdma, soc->reg_map->pdma.tx_ptr);
+		mtk_w32(eth, ring_size, soc->reg_map->pdma.tx_cnt_cfg);
+		mtk_w32(eth, 0, soc->reg_map->pdma.pctx_ptr);
+		mtk_w32(eth, MTK_PST_DTX_IDX0, soc->reg_map->pdma.rst_idx);
 	}
 
 	return 0;
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 88a9b3b23b..1291c324a8 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -203,6 +203,7 @@
 #define MTK_RX_CFG_SDL_OFFSET	16
 
 /* PDMA Reset Index Register */
+#define MTK_PST_DTX_IDX0	BIT(0)
 #define MTK_PST_DRX_IDX0	BIT(16)
 #define MTK_PST_DRX_IDX_CFG(x)	(MTK_PST_DRX_IDX0 << (x))
 
@@ -621,7 +622,6 @@
 #define MT7628_TX_MAX_CNT0	(MT7628_PDMA_OFFSET + 0x04)
 #define MT7628_TX_CTX_IDX0	(MT7628_PDMA_OFFSET + 0x08)
 #define MT7628_TX_DTX_IDX0	(MT7628_PDMA_OFFSET + 0x0c)
-#define MT7628_PST_DTX_IDX0	BIT(0)
 
 #define MT7628_SDM_MAC_ADRL	(MT7628_SDM_OFFSET + 0x0c)
 #define MT7628_SDM_MAC_ADRH	(MT7628_SDM_OFFSET + 0x10)
@@ -1145,6 +1145,10 @@ struct mtk_reg_map {
 	u32	tx_irq_mask;
 	u32	tx_irq_status;
 	struct {
+		u32	tx_ptr;		/* tx base pointer */
+		u32	tx_cnt_cfg;	/* tx max count configuration */
+		u32	pctx_ptr;	/* tx cpu pointer */
+		u32	pdtx_ptr;	/* tx dma pointer */
 		u32	rx_ptr;		/* rx base pointer */
 		u32	rx_cnt_cfg;	/* rx max count configuration */
 		u32	pcrx_ptr;	/* rx cpu pointer */
-- 
2.53.0

