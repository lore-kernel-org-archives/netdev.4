Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351885;
	b=MCjuRnAjl+8KCJmOvWcfvr2RHx5nfvYlpIMctdixPlzd5AjiCWT6aBWuWwp9OelBydsT
	 FXR49pajYNsLfSc511ueSsLJ6VIw7DPcqy/W6Ep/2vLj0hiC09r/eZa+gUFU26WTFu79Q
	 5/4zMijoCDWTYrX7uGBRVlU5VTHfVUZDnSief3o8IUsd0wtflL+YC0D6uXWEdzqSIkxvO
	 gk2TcoPTmMexSUYSjrmw9So3j1JdUOeVcrVEKRsLhZ+dIkdopjKNIMJiP1u2se4EftorU
	 Mo+vCMlCqDcrfXqikyASu/OUhP0jEHUYSyDEdb5p0qcpEdwMLvAM7lJJudrnpmoYziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=4A6X2LXBlDQ3vLoFU2UPY1gkkJNVt05qC4nVkJeI3R0=;
	b=cF1h549JD6k5UUCGSiApJmxI6yrr06fX/Fxkb+qU1M1FJys69mX1KQCbUxPvn1GmJrCb
	 HSNgKRmqIe1b5N5DFgEmrU/RjeEJV3Di26TaNe6Am2GCJJw3f3oz85jcid/Ul2WPiUUx/
	 yGhAAPKCAcsH1+lSKvQ3lG1dbwenT4ibNQX8x35lMlnyXWqvQEI9t0aLpOzhe4rG0v9jm
	 4fXkV2L9UaMdS+vrgoVw5BDxiyu5+uUVSizwdhLsEyyZZcp/29q70ygXDrBOp63MkWOIz
	 rdH+1fyTZfeVtw2RKHSmJlScbkQfrstqs3P3K99R7sb7gc4/XadTuvjaI6axEJgBkxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VC8oD4Lw;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B448606A33B
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B448606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VC8oD4Lw
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71b30ed75a1so254860eaf.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 18:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351883; x=1796956683; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4A6X2LXBlDQ3vLoFU2UPY1gkkJNVt05qC4nVkJeI3R0=;
        b=VC8oD4LwjzVeupOa2yXIfDcx/AhLsCbv2C0gJmIAOkA9ZHOqHa8IUCM8GvYKovjdZn
         FzyZ5UUpQneDS7mB97D0ZACN4e/3nRmjmU6jJ+V8g/ve5zgHanS7SKAIlRFlNZnKrdeX
         1e03KqYPjPghYmmx2dznkXkDkjQq2USVzgNkEtMbk3XNwqBOteuz0EVaDdyaHwTrsykZ
         6eSxMEOakDRQ72QIPxlaTsnp7hItd/xFTxu35hbMAsMoK7vhn461GDDr+JTpLwHA3hOz
         Ob1ySSd8nq/wahstPnJY1aPKBNvtmHf9qcd5naXUMxTK+sdnp4KTlm4OdegXvNob3/kS
         GWFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351883; x=1796956683;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4A6X2LXBlDQ3vLoFU2UPY1gkkJNVt05qC4nVkJeI3R0=;
        b=2IYw0EiRLYkdn/6AOigFL5hdxxW8brHZ2zyUrYo9qYcgW6LtTDdLdSXu6z8/oj+Rx4
         jTcAqkKbeoJyDTG/KvAadwll1QwynCmk1tUL4eZApBiVhZyfevlNUIbR2gI8QRloLqQj
         EOh1Y1AzyORFF+ARkaUooj5POAndevh7Ui33EUNlhCnSn4qp/eNtnx+avNrUP41/oqH8
         nc5f+7nQQo5vqLiOiLNO+Ywx2h4UkMtmrljk8SP/7/WPg+mzh1AFAAX457t9iPcAaTHN
         zeLvI9tCsRw8XwsaMn7d1z2wbD0hLtdzVow7SgyZBEbGPrS3EYkljJg20QrdvXR6d4/B
         GebA==
X-Gm-Message-State: APuU4Z/QjvSXg+PLUX92/xMuRoOt4e1gSOS50GW7oTZ0XYpZK0ptkRQO
	KJuc4bOvspj8MRYw4uSoy+MVMLxyHsrDEFeefCH3SkxlwTwKIdBI22fz
X-Gm-Gg: AZFdTZc5q4lTYk257krMhSjKq9/vuX18S8MpRbbhYa7OvtOOu92snRFDhy2oD39TEV0
	CksX92pblH8/veCbQhsWEo4Fg7vFGi36I1nPFP2/v1XxAFT2wz7012Py+E1ag1UVPQj8cpWw5jR
	OHwsNdoFNPp81ZAqo7SiGWG0L7zoaXphKS/1RFLVn20G0gq+UAOq3zTD4AVAHssXCWXFvb1QWJo
	LSQUEqXuBI2LWBXWLHSQtfXHlE0/IoXEPAS9KlUpAyvKaZCslYwf0emrTbqvdo4FGHsuAf+AQOC
	AAaNZXLoPyOyVc+Io0aAD3AwRDhoe1+WzlGCd1OMFxg7eAEag9O7VFLWbDdkq3/ZoPJdhLpCuZn
	8oO7DMKSNWOexUAuWaVD8kRHsL/542Y1zhppnSe+RWOAf8BDpMa7Yk03KOss31igQhXormZ4IqR
	AI1xNmgTZLB6ntTxylBeP7NVYJ19Gpr9mLXIddd3W6q4X5EvMWyHS9ARK4Q1gCgaSXKt2kUkU5B
	1Nz0yoBA+Lu0vNbMXuXeQzePWcz1eSMrgP7S7+uMg6p02Nw/EsF7b/y0RxbrI0jlmYnosm5sq8l
	mVPloBYQXkmNqOQhaXakvprNQakufeVPooJ1FnNX+e/SjxMcaYj/xYwDD60vNVSbdYJ5yvM4pnt
	z1FJgQKlH/SD33wbFJNcWlxFaJVBoqU2H2+YwTa8MZJLCXK6w64l8Mixm/jEtvVif6fAzbREJ4R
	lgp4pe9tl/Vfc0/UTOIrMGb1IVzinaigWbYWgvB9Vcv16CE3diUOb6QUWh3KzvFSTi2tJLvyZxH
	Q+V
X-Received: by 2002:a05:6820:1ca9:b0:6da:3a3b:5270 with SMTP id 006d021491bc7-71bf21ac25amr617250eaf.61.1796351883455;
        Thu, 03 Dec 2026 18:38:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:38:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:48 -0700
Subject: [PATCH net-next v4 5/5] net: stmmac: dwmac-sun8i: support ethtool
 rx-all
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-5-af22aec6ae13@gmail.com>
References: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
In-Reply-To: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allow packet captures to see complete frames that the sun8i MAC
forwards with wire errors. Mark these frames, including runts, as
errored with an unverified checksum so stmmac can deliver them when
rx-all is enabled. Incomplete frames and DMA errors still require a
drop.

Set runt forwarding from the rx-all setting at initialization and
update just that bit under the RX_CTL1 lock when the setting changes
on a running interface. Keep error forwarding enabled in both modes so
checksum failures still reach the stack.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index ada927fe943f..51209d8cfbe8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -194,6 +194,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -653,7 +654,16 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
 
 	/* Forward checksum failures to software before starting RX. */
-	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
+	v = EMAC_RX_ERR_FRM;
+	if (dev->features & NETIF_F_RXALL)
+		v |= EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
+}
+
+static void sun8i_dwmac_set_rx_all(struct stmmac_priv *priv, bool enable)
+{
+	sun8i_dwmac_update_rx_ctl1(priv->hw, EMAC_RX_RUNT_FRM,
+				   enable ? EMAC_RX_RUNT_FRM : 0);
 }
 
 static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
@@ -1067,6 +1077,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1140,7 +1151,7 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 	if (unlikely(runt || (status & wire_errors))) {
 		if (runt && !(status & RDES0_LENGTH_ERROR))
 			x->rx_length++;
-		return discard_frame;
+		return rx_error_frame | csum_none;
 	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */

-- 
2.53.0

