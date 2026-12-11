Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017590;
	b=b+A1bwtXUZ8YZplmZ6Q1zTKfuReSj6JgZOz44rBxw4hGlRcqgSpXxfuPzEgnO/x9ZXNP
	 5UTu74vmms4d5wyk9obvVQABXlUfEMO6yufI0L8Zlb1A9Qulkdx7gWupM5hzbHMWZ0xt2
	 1TtFT+gLb3lU++MHMjMa2X2M+atxtQCBCbdV9TboqEsXfEObIIfA6G+t1lPGTI9A7eZLB
	 IiAWBqL6v+o5dowMW7OZQrrNYATFYLPBXSpF0EZB7Ad7AgYc3DJsOX95bwUIrsH7T2Nnz
	 tmIWjAQvYHSQvi8Jl+F8Dw5G7eamVeEvJcGXCd0tQH9i7UTlF19eHbgtxPXsyOaXHKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017590;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Ilhx3gI/rS6UxkFcg/BZRZIDCvsNtui9AB0KTnCZCSg=;
	b=27KKUJQUmmXffXW4NOSan1HSm9sUNbJcEyz2faaArom8zEOue6QCdtT8dJY30ndVO7ap
	 aaUwqFjRvVdrS0hsdEP6U2LJUyiZ17/hB0krl6/JZEpY+BN41E7It1D/wMtFz1ZmFnkVe
	 f+7xhNGN//jLIPg8mUs/k6OsdvD/QtxTv8PRjIn6BBo4OyhcYsz3+iWkSJEewgfoa2fhn
	 1VNMuHYu28aJPsGBAr7Zyjx/7QhDdog5CSR3Y/4bb555kwDdsaXoskPtbAMdC9kRu/hkK
	 WPHSgFL5LPrhhZT25LUmR8nprVQcMAf96spuWFMMXmu9h8Wi9XrCtJEVfSsguXYT4lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Dxpj3gG9;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46BF606A32F
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46BF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Dxpj3gG9
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2874793eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:33:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017589; x=1797622389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ilhx3gI/rS6UxkFcg/BZRZIDCvsNtui9AB0KTnCZCSg=;
        b=s/azX5EwB9/nPnJ1hFWmRgnLdAdXcwB9s9vDrC+8uilyaPSl3QYrF1kAsDBs0GfQjy
         8wWAiG7/nZrSN/Tet9U4dVNkX1Axtp2CTdLzmCc/+W4OiYOzmJ3X+8Lef2Hd2twR3unZ
         uTSXacXxblAotGbkoX3i44UzvtgQd5AcgFupLsfBCBxWtpH1kJPlGjh2qPg6Tcua+zSe
         iWHeRDZwW/p5JCFz2pdtUv0lzAcZ7azeKqGI2CdgRYCBXUlj6n8dcZvKM9kVq+rqY//4
         6SalLoXzcH1HUsGpldU3icr6UDpgEQ1P3RMzRg5pH4zPfFHNLsCfCFxPUgdTkziCekEh
         gklQ==
X-Gm-Message-State: AB4q+uFEwOgwPuD7Nud6jpxBbsQn/0qQB4EmuL2wkbW0lwc2mjGaLdsl
	1Yr0JVgvn7BakB/C2xr2aJ/aXR+jKrM2Bxf84A6RPX4piuUTm5DDuqLk8zFybfCzKUNe50gItQw
	OagmpfkYfAlQ0kLyklM40agVct3nRGtS+IhfVcTQXY/mQDFIk+iYG6XkXwBfUykmh1dqX881677
	z2UnEhsIYebR8iP7YHG7MkVJG17yTbGJTROI4qKqx33UhLN5M6ElQ9ZqHMfXbNtgHNnAAva0L1I
	U6YxQSjJ1FmTEcs
X-Gm-Gg: AZFdTZdageeIx2KM0gDv+mmkZ1U4LCkk6eXlTVVmUVJBDqNXueBjqsrldYGCuLe2ly1
	vbSuU9dWWqZSBx0rg2z7TrjpVlJ6rwzZvt0/PfQAYq54QHfVMx8lv4lh8T/EpN6GjnBTtzCflL7
	rx9MbFVQdt0IL9HGzpD20OxUAfhQ0bNU4K2lia0kGh56GXthZvurdEpUEZ6vLuvaEa7SPiXXrRK
	IlNrmtoLxey1c4pEdk6MEUcmIc9/b7rpm9Kl51k4+rzl2waEuo5p/6jFV8WfJoxV0McB8GVHfSm
	k125bxo1r9hDQFY24lQkvssfFZA7L0DLd6eRuIlaGpKXOEaDuT62CrfTmVWlaq/beFKCIuPkvkD
	kFUuY4ZpXKfT1rh0LO0Jwat2uxVWT0579EP9xvOvQydeK7JLPpDGqPc5YHJe3VyGWxrmw/hS7kR
	OgKTRoC4Osz+1V9fU/udWWskUlgs1HbY+3tfApSA==
X-Received: by 2002:a05:7300:6917:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-389e3644ae0mr3681346eec.33.1797017588630;
        Fri, 11 Dec 2026 11:33:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f38d034asm20945eec.7.2026.12.11.11.33.08
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:33:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so3462467eec.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797017587; x=1797622387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ilhx3gI/rS6UxkFcg/BZRZIDCvsNtui9AB0KTnCZCSg=;
        b=Dxpj3gG9kFSvo/cQ1UNEgjCrTW/HvX1/UvuWwlu2t/DqagVAgALui9vCKR8pu2xaxk
         hsI2++OdefIJgXwtmA6fBLEaB6LSopDSnyb5b07ATr0KUUdFmZzmEMsoGEaJ5C/JCuId
         QGeEGnayyUE2hS86IwbjOnTUbuWt82kOMzs/8=
X-Received: by 2002:a05:7300:8cac:b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-389e35f80ddmr3625254eec.20.1797017586841;
        Fri, 11 Dec 2026 11:33:06 -0800 (PST)
X-Received: by 2002:a05:7300:8cac:b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-389e35f80ddmr3625207eec.20.1797017585962;
        Fri, 11 Dec 2026 11:33:05 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f3924001sm443775eec.12.2026.12.11.11.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:33:04 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Doug Berger <opendmb@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v4 2/2] net: bcmgenet: add support for NETIF_F_RXFCS
Date: Fri, 11 Dec 2026 11:32:59 -0800
Message-ID: <20261211193259.3750995-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211193259.3750995-1-florian.fainelli@broadcom.com>
References: <20261211193259.3750995-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Allow the Ethernet FCS to be delivered to the network stack, which is
useful for packet capture and for debugging link-level corruption.
The feature is off by default and is toggled with "ethtool -K <dev>
rx-fcs on|off".

bcmgenet_set_features() now programs CMD_CRC_FWD in UMAC_CMD according
to NETIF_F_RXFCS, and keeps RBUF_SKIP_FCS in RBUF_CHK_CTRL in sync so
the RX checksum block ignores the forwarded FCS. CMD_CRC_FWD now simply
mirrors NETIF_F_RXFCS, so priv->crc_fwd_en and the FCS trimming in
bcmgenet_desc_rx() are no longer needed and are removed.

The hardware checksum does not cover the FCS, so it cannot be reported
as CHECKSUM_COMPLETE for frames that still carry it. Add an
ndo_fix_features callback that clears NETIF_F_RXCSUM while
NETIF_F_RXFCS is set, so that "ethtool -k" reports the real state.

Frames already queued in the RX rings were written with the previous
setting and cannot be told apart from new ones, so ndo_fix_features
also pins NETIF_F_RXFCS to its current value while the interface is
running. Other feature changes are not affected. The request is kept in
the device's wanted features, and bcmgenet_close() calls
netdev_update_features() so that it takes effect once the interface is
down. Changing the feature while the interface is down only needs the
register update. The open and resume paths re-apply the current
features, except for a successful Wake-on-LAN exit where
bcmgenet_resume() returns early; there CMD_CRC_FWD is preserved by the
preceding "net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN"
change, which this patch depends on, and RBUF_SKIP_FCS keeps its value
from before suspend.

The forwarded FCS is not counted in rx_bytes nor in the DIM byte
count, since rx_bytes is defined to exclude the FCS.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Change-Id: Id77e042db7d871768053415d9b0ff5b8fb5e87ce
---
 .../net/ethernet/broadcom/genet/bcmgenet.c    | 61 ++++++++++++++++---
 .../net/ethernet/broadcom/genet/bcmgenet.h    |  3 -
 .../ethernet/broadcom/genet/bcmgenet_wol.c    |  5 +-
 3 files changed, 54 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index 93a773d0ccf3..f83ac694a7e7 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -807,6 +807,28 @@ static int bcmgenet_set_link_ksettings(struct net_device *dev,
 	return phy_ethtool_ksettings_set(dev->phydev, cmd);
 }
 
+static netdev_features_t bcmgenet_fix_features(struct net_device *dev,
+					       netdev_features_t features)
+{
+	/* Frames already queued in the RX rings were written with the old FCS
+	 * setting and cannot be told apart from new ones, so keep the current
+	 * setting while running. The request stays in wanted_features and is
+	 * applied by bcmgenet_close().
+	 */
+	if (netif_running(dev)) {
+		features &= ~NETIF_F_RXFCS;
+		features |= dev->features & NETIF_F_RXFCS;
+	}
+
+	/* The hardware checksum excludes the FCS, so it cannot be used when
+	 * the FCS is passed up.
+	 */
+	if (features & NETIF_F_RXFCS)
+		features &= ~NETIF_F_RXCSUM;
+
+	return features;
+}
+
 static int bcmgenet_set_features(struct net_device *dev,
 				 netdev_features_t features)
 {
@@ -818,9 +840,25 @@ static int bcmgenet_set_features(struct net_device *dev,
 	if (ret)
 		return ret;
 
-	/* Make sure we reflect the value of CRC_CMD_FWD */
+	/* Forward the FCS to the host when NETIF_F_RXFCS is requested.
+	 * RBUF_SKIP_FCS tells the RX checksum block to ignore the forwarded
+	 * FCS, so keep it in sync with CMD_CRC_FWD.
+	 */
+	spin_lock_bh(&priv->reg_lock);
 	reg = bcmgenet_umac_readl(priv, UMAC_CMD);
-	priv->crc_fwd_en = !!(reg & CMD_CRC_FWD);
+	if (features & NETIF_F_RXFCS)
+		reg |= CMD_CRC_FWD;
+	else
+		reg &= ~CMD_CRC_FWD;
+	bcmgenet_umac_writel(priv, reg, UMAC_CMD);
+
+	reg = bcmgenet_rbuf_readl(priv, RBUF_CHK_CTRL);
+	if (features & NETIF_F_RXFCS)
+		reg |= RBUF_SKIP_FCS;
+	else
+		reg &= ~RBUF_SKIP_FCS;
+	bcmgenet_rbuf_writel(priv, reg, RBUF_CHK_CTRL);
+	spin_unlock_bh(&priv->reg_lock);
 
 	clk_disable_unprepare(priv->clk);
 
@@ -2461,10 +2499,6 @@ static unsigned int bcmgenet_desc_rx(struct bcmgenet_rx_ring *ring,
 		skb_reserve(skb, GENET_RSB_PAD);
 		__skb_put(skb, len - GENET_RSB_PAD);
 
-		if (priv->crc_fwd_en) {
-			skb_trim(skb, skb->len - ETH_FCS_LEN);
-		}
-
 		/* Set up checksum offload */
 		if (dev->features & NETIF_F_RXCSUM) {
 			rx_csum = (__force __be16)(status->rx_csum & 0xffff);
@@ -2474,7 +2508,12 @@ static unsigned int bcmgenet_desc_rx(struct bcmgenet_rx_ring *ring,
 			}
 		}
 
+		/* Do not account for the FCS in the statistics when it is
+		 * forwarded, rx_bytes excludes it.
+		 */
 		len = skb->len;
+		if (dev->features & NETIF_F_RXFCS)
+			len -= ETH_FCS_LEN;
 		bytes_processed += len;
 
 		/*Finish setting up the received SKB and send it to the kernel*/
@@ -2683,7 +2722,7 @@ static void init_umac(struct bcmgenet_priv *priv)
 	/* If UniMAC forwards CRC, we need to skip over it to get
 	 * a valid CHK bit to be set in the per-packet status word
 	 */
-	if (priv->crc_fwd_en)
+	if (priv->dev->features & NETIF_F_RXFCS)
 		reg |= RBUF_SKIP_FCS;
 	else
 		reg &= ~RBUF_SKIP_FCS;
@@ -3552,6 +3591,11 @@ static int bcmgenet_close(struct net_device *dev)
 
 	clk_disable_unprepare(priv->clk);
 
+	/* Apply a feature change, e.g. NETIF_F_RXFCS, that was deferred while
+	 * the interface was running. The device is not running anymore.
+	 */
+	netdev_update_features(dev);
+
 	return ret;
 }
 
@@ -3795,6 +3839,7 @@ static const struct net_device_ops bcmgenet_netdev_ops = {
 	.ndo_set_rx_mode	= bcmgenet_set_rx_mode,
 	.ndo_set_mac_address	= bcmgenet_set_mac_addr,
 	.ndo_eth_ioctl		= phy_do_ioctl_running,
+	.ndo_fix_features	= bcmgenet_fix_features,
 	.ndo_set_features	= bcmgenet_set_features,
 	.ndo_get_stats64	= bcmgenet_get_stats64,
 	.ndo_change_carrier	= bcmgenet_change_carrier,
@@ -4098,7 +4143,7 @@ static int bcmgenet_probe(struct platform_device *pdev)
 	/* Set default features */
 	dev->features |= NETIF_F_SG | NETIF_F_HIGHDMA | NETIF_F_HW_CSUM |
 			 NETIF_F_RXCSUM;
-	dev->hw_features |= dev->features;
+	dev->hw_features |= dev->features | NETIF_F_RXFCS;
 	dev->vlan_features |= dev->features;
 
 	netdev_sw_irq_coalesce_default_on(dev);
diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.h b/drivers/net/ethernet/broadcom/genet/bcmgenet.h
index 6ab3f7347555..75b0d8a695f8 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.h
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.h
@@ -653,9 +653,6 @@ struct bcmgenet_priv {
 	spinlock_t lock;
 	unsigned int irq0_stat;
 
-	/* HW descriptors/checksum variables */
-	bool crc_fwd_en;
-
 	u32 dma_max_burst_length;
 
 	u32 msg_enable;
diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c b/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
index ff34c4df4f4a..7242bb0cf634 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
@@ -190,7 +190,6 @@ int bcmgenet_wol_power_down_cfg(struct bcmgenet_priv *priv,
 	/* Enable CRC forward */
 	spin_lock_bh(&priv->reg_lock);
 	reg = bcmgenet_umac_readl(priv, UMAC_CMD);
-	priv->crc_fwd_en = 1;
 	reg |= CMD_CRC_FWD;
 
 	/* Can't suspend with WoL if MAC is still in reset */
@@ -223,8 +222,6 @@ int bcmgenet_wol_power_up_cfg(struct bcmgenet_priv *priv,
 	}
 
 	clk_disable_unprepare(priv->clk_wol);
-	/* Keep forwarding the FCS if the user asked for it */
-	priv->crc_fwd_en = !!(dev->features & NETIF_F_RXFCS);
 
 	bcmgenet_intrl2_0_writel(priv, UMAC_IRQ_WAKE_EVENT,
 				 INTRL2_CPU_MASK_SET);
@@ -252,7 +249,7 @@ int bcmgenet_wol_power_up_cfg(struct bcmgenet_priv *priv,
 	/* Disable CRC Forward unless NETIF_F_RXFCS needs it */
 	spin_lock_bh(&priv->reg_lock);
 	reg = bcmgenet_umac_readl(priv, UMAC_CMD);
-	if (!priv->crc_fwd_en)
+	if (!(dev->features & NETIF_F_RXFCS))
 		reg &= ~CMD_CRC_FWD;
 	bcmgenet_umac_writel(priv, reg, UMAC_CMD);
 
-- 
2.56.1

