Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666441;
	b=lT9Ca7kOwHcHnE9uEk1iRzUyvndPCohFXbvfCTRm7Il9+3A7+AIW49+f0O/BUJnQSFgJ
	 gfacIIYO8eNkzZyfdSCsuFuXnLyR1RAXDNvqKxMDR1mYbFpVBMhNreUkV4mVLgvRQhlpj
	 kybKkExg5EOVX6+GFMxvBGyZB8/n/h033Yj68vHMrdUBCgCKPRgg6OiuvRGkzvCWRvpQ2
	 AzzRhKq5//MbPCP2rC+BbyWyujBR3aJb698h2W9+eewGD5RLVIjJTga1fktbBdgv8XAva
	 Dmy7e01qhmZW6nvj1bcD5+HdiSWxFl55XiiZYIj1UkHqOOMsgE9f9JfRp2XppB8jEwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666441;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=eOB6/T4OUL5sd9JSWIYhmkGNV6VC4Cbo9QrcOa3Ek1Q=;
	b=UteJqfncOFbaFdIccJe7xgV4eoCcZF6ZnvdsYxUDwaXTz0MO40Prjs4pESTdyCoAstjF
	 HIFe12vbIFiZKoQwNesRnDqMszQ8B0CBbueaCAHVnwA7IXCbifEJe6xyKG+xekcgwzDYJ
	 7CTGrc0owyOWcUArQ65Pun7wHetecgrwuNEOVPjOyzXxtH+NDED3izBN9Bupc2mlLiqlf
	 dOu/LIBK8c/IOktGHd0Ax2OOvhysffrWgOOwiFokf8LJpJEuqQKCH8jPGqkZNlLacUGOQ
	 LmasDx8IXtxIB7SAut39gW+1SuJZdLTX0y9W6rxVM9Fj6cCkfKkN620gotBxxByhXgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=e6QbGHGq;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11802606A681
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11802606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=e6QbGHGq
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cde84cb8803so1260153a12.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:00:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666440; x=1797271240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOB6/T4OUL5sd9JSWIYhmkGNV6VC4Cbo9QrcOa3Ek1Q=;
        b=dYo6zbrTOAmhrUEjfgWn3zjG/S5pxYTtFt2H0Riq/yklkMlQHWMMOq1PCj0wQOJVEb
         v0dWqujCqXb7d7C6KuW5bLEuTB62i6Iihf2SFBQgWj1+nav7WoxxN1RilHztzE8tlxln
         bcsV+vt5a7eeiluyNVfpa8rKL0NlN4CujLTz5ESwBIonI+iWoeYK8EjMQsHnMcT3pc8/
         BocreRRd1pcBbDzwh9ijEKBmJYZQo/E+DbWg6ZXMZ02viXoa8/GO4T6dx5jZmy7JhXt1
         6TeyotklW4ajnL0uUF6mVq6pwcBJ2gr5T5C1fN/QZhqgpsUSqssLV5YQJYgbRg8WLR/L
         pBcw==
X-Gm-Message-State: AB4q+uHB4zz0kwqwIE3JgH1f1pjhrhcQOLnwBqQQQ6uRB2pNbIwH8N/S
	Lqdp72TTToWrJ39XNYOnTvxaCWI+/5zAmqRGHeIQVGNUzpFUa9vgLgFgvcHliXwRVWaGd3YGN3b
	mL74UivZi65jOMc8Pe8R/umjwBdBEEt2tBR5aBRAAGQQObzop6TQ3AG+CUOhYI3qvXxIj8MNvC8
	JCCrCfN/btGuQa7rIzpFsuIlFAZ5KRoM3wawz7NGW0sETrtVgeqsMP0j/JswOO28TbMu3IgGi+O
	aSj6sQqh/yeejgG
X-Gm-Gg: AZFdTZfs0QslsFf/O0CQDJCFTbqqUB3mBxPfzoTYiJkNrod5uVVQXkh+hfP/Krt1v4r
	j4XRBiRDlR+AlLFcTP8YZC4tbAQ4t+gGLsIApVoKiZzCbZ2DpQ4OF/PiN0HAfiL2ge74qkzswT9
	kOsHlMuF2kUT38O5331QYutbsOG9al4qlT8EgXwTTrl/ljgEDOQj7gQZRsY/0egHeBDHN5NTRZo
	8taxvvSt9t1d4KH+EHwUCPr9HFVN+sr++59zx97n8pqfa/CqrF5UZnHj5XOPwEaIdWukWVnHGcJ
	RXwlFPeaJW2F0WaN1KzBbeUmX8BSwE37EA4Z+Ad+upO/zIejjBE8MbXB5140EJqfJS7bNxilgJj
	8zQXhTOc65ncmPwdg6YGK+Pqts03boVBpVnzaQ1VxnihucWA1LBHqtm8rXVrAhEiNR4lrFWpStj
	d/sJjK+74a2L1ggdrDUywbU+S6r4VUT70AbGmIZGKF
X-Received: by 2002:a17:90b:58c8:b0:3b3:b71e:b2e7 with SMTP id 98e67ed59e1d1-3b5e063eb9fmr10463246a91.36.1796666439878;
        Mon, 07 Dec 2026 10:00:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bddce9asm105481a91.7.2026.12.07.10.00.39
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:00:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so1144619b3a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796666438; x=1797271238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOB6/T4OUL5sd9JSWIYhmkGNV6VC4Cbo9QrcOa3Ek1Q=;
        b=e6QbGHGqe05nVFy0E3d2JkzM3+utVXUvhPLYgwLx43iJsjePgVZkrxMo8acCYUz2Gy
         QPyXj9bKZssdlTOQo7eSsnJJQznqSjx/QD6iLrlgyy4iVth2nvYneH6JY6EswBry2Cjs
         MGB8PsmdN1T3b1ub3r8osRdkD4MV2K8T4Dj1M=
X-Received: by 2002:a05:6a00:91e1:b0:8df:c787:506 with SMTP id d2e1a72fcca58-8dfc787100dmr6172715b3a.32.1796666437980;
        Mon, 07 Dec 2026 10:00:37 -0800 (PST)
X-Received: by 2002:a05:6a00:91e1:b0:8df:c787:506 with SMTP id d2e1a72fcca58-8dfc787100dmr6172675b3a.32.1796666437337;
        Mon, 07 Dec 2026 10:00:37 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397c685sm6457512b3a.55.2026.12.07.10.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:00:36 -0800 (PST)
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
Subject: [PATCH net-next v2 2/2] net: bcmgenet: add support for NETIF_F_RXFCS
Date: Mon,  7 Dec 2026 10:00:02 -0800
Message-ID: <20261207180003.1342136-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207180003.1342136-1-florian.fainelli@broadcom.com>
References: <20261207180003.1342136-1-florian.fainelli@broadcom.com>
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
features and are not affected.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 .../net/ethernet/broadcom/genet/bcmgenet.c    | 56 ++++++++++++++++---
 .../net/ethernet/broadcom/genet/bcmgenet.h    |  3 -
 .../ethernet/broadcom/genet/bcmgenet_wol.c    |  5 +-
 3 files changed, 49 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index 93a773d0ccf3..233c955861c4 100644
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
@@ -2683,7 +2717,7 @@ static void init_umac(struct bcmgenet_priv *priv)
 	/* If UniMAC forwards CRC, we need to skip over it to get
 	 * a valid CHK bit to be set in the per-packet status word
 	 */
-	if (priv->crc_fwd_en)
+	if (priv->dev->features & NETIF_F_RXFCS)
 		reg |= RBUF_SKIP_FCS;
 	else
 		reg &= ~RBUF_SKIP_FCS;
@@ -3552,6 +3586,11 @@ static int bcmgenet_close(struct net_device *dev)
 
 	clk_disable_unprepare(priv->clk);
 
+	/* Apply a feature change, e.g. NETIF_F_RXFCS, that was deferred while
+	 * the interface was running. The device is not running anymore.
+	 */
+	netdev_update_features(dev);
+
 	return ret;
 }
 
@@ -3795,6 +3834,7 @@ static const struct net_device_ops bcmgenet_netdev_ops = {
 	.ndo_set_rx_mode	= bcmgenet_set_rx_mode,
 	.ndo_set_mac_address	= bcmgenet_set_mac_addr,
 	.ndo_eth_ioctl		= phy_do_ioctl_running,
+	.ndo_fix_features	= bcmgenet_fix_features,
 	.ndo_set_features	= bcmgenet_set_features,
 	.ndo_get_stats64	= bcmgenet_get_stats64,
 	.ndo_change_carrier	= bcmgenet_change_carrier,
@@ -4098,7 +4138,7 @@ static int bcmgenet_probe(struct platform_device *pdev)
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

