Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926643;
	b=Xz3DcPsxVIwR1VoSmXaEgdeNgkSadBaYxDk6/TDHRtGTY2/C9MZX4FzHRDspwu8X2GgI
	 oKt/ZqzQKz2wKayYuvmNRSHDOT9VTP+JBwShJx5G/e5Dlh5MdPHfGbt+MCxeIs+pfI2yG
	 q8e9E5GznhJ93JC7d8GYNraGo9myXsan9UoqoVhLUtnY9pFQukfuZuiUAvTg28ZvmvgUY
	 08JyibbnVkrhnt8jQsNc2kJhrj6YXMNatwyXyrnNqWKK9k5behbPPtYLEK/bdwIZ7bDK4
	 KkN2MouhmQPrSpKqvPUhOYqYE6BTZjN4DFSqO3UhXcBYc8vISlwpQdipmm9OaAyteXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926643;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=eOB6/T4OUL5sd9JSWIYhmkGNV6VC4Cbo9QrcOa3Ek1Q=;
	b=WNBtQNX+qQ8hUxtkZoipNo1S8JWhiH7FF4y0oKX22+0wqgE5/Gtq33LYbqL0q7f/44qs
	 kSFHtVTJKzcBRKE1lxG8Vwv3HxSXiWNjILjCroTXM/o/Z8sWufjsDOxhCfmyxt1EagcsB
	 7uF7Y5nQW/3iOP3a9UOBW6IuwvJeoQJJ6nl0blN4+TpfTVEF+mO6GaHY6yKl3xX6o67gn
	 GfXYA/XfWPhUIXA/cqgEKFIYZY37+dAInQns5uB3DyuWSvdNkLZ2bDx1qG+XiAWo6nydQ
	 dKcknaYB8q00BMVRhwQzg0/rzUbvV0YNsupqdyGHHY8Kc+adjEy0GlM40sPoDOse70Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=drvm83kN;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5B1606A335
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5B1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=drvm83kN
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-387486ad5abso19294eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:17:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926639; x=1797531439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOB6/T4OUL5sd9JSWIYhmkGNV6VC4Cbo9QrcOa3Ek1Q=;
        b=OkNpqIYSpdM1m8P5d6lZzxrYv/1PpvnG8M5oT0RzSbKTllSOlBaiHNuHH3pmzq2RtQ
         7BKnOKWdbrKASpOcTGvzcSSc8UFQSJTrfRIFsheNtgPGO8cAJYq8u9NCpEdTn7iI6rib
         EWA5ohXq8VUEjO/op8qeqaTo2UhiyW9rpLjK5ZbHhO/QpxYUo8tpKRCVEdCI55L/fpgn
         J8xJoiQOjTKPi38xdGQV8B59CcpdJBXvTLfqmLjJ/ajS4g9mJRxQ5whU1ILzE6r7SEI/
         CMzIy/ZpipABIODtGlMIxTh5Pl6Hcma7HasMrxI8t/pWNNVoLkRcrlFKid+pkZBKjHk0
         BvTQ==
X-Gm-Message-State: AB4q+uFlqPNCxTykzYU1v4T8dRiZpj/H45KvN50v8gpyX58+cwQiaNye
	Polzk61LePCv0b5W3OVjXgLg0g86HN2SoMrtzJDk3dMlx0/scEbWrbhwX0XfWC74TK+1FKIVSVg
	Ix6jP78qNDyP8CcoDW//v7550hWaFMAAz2+3Ox5rw8pHn7G8ixXjuEzHfyVqtte2YKRF1AAg2n/
	d2CoNM1HtJfLLE3CKTrS9ooQeNROu5+pfjU2XRyxecoWqR+d1rbe/4YdOIRxyq8m5GNq9PUoeVZ
	e7aFwSsWDOmA8D2
X-Gm-Gg: AZFdTZfUw3Id8af1ko3Xrc6xXd86DJWvVY8Dao9tjkW9a1sHA/D78xuuXtC75kgmVBR
	3mo6nTkCaE0TZjoq1n6JFkRwa4oJurdh+0ozyvg1oozdn0+21scjQUHyV7Vutl2m8xA/uTVWpk7
	O3NVxPCQGKEl7nNJig1EfO7AnRMmyAZntS9N+WOqFX4h9bZjNRihm3J1ApViMuXu2/8hB6EXxmH
	HFbP18umVAf3+GYTtn/KRHf2532/3TI+aWtdSxZfl0qB2iDsJaOFQ0trZGf4QBoWP9SZ6vVg0eL
	uQnnyDyNvOaq738cJySbf01iCZYoEZXDTWpq5eoyJ5e14Pz+jegHHeeEjOclsbuHgTvsd0CTgm2
	HnwrVY19/NrorYMJH0MlLaxSCg7BDm/7FNof/iDxf+TPfSoLMz6/BAdb3FmGxumh/
X-Received: by 2002:a05:7300:2392:b0:387:4726:abb3 with SMTP id 5a478bee46e88-389bc5c9f1amr9143389eec.29.1796926638676;
        Thu, 10 Dec 2026 10:17:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389beea57c7sm1013640eec.18.2026.12.10.10.17.18
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 10:17:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so18209385a.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796926637; x=1797531437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOB6/T4OUL5sd9JSWIYhmkGNV6VC4Cbo9QrcOa3Ek1Q=;
        b=drvm83kNupPa7n9QJxvVFRYbTQOSpgART+J2qtkATZaR6YyfZ9WW7X+yX5XtyAFHhf
         8fQnf46yxGoQUjE978Gvr3q1nLRuyk3D43HLTeYUf4O5zGXsjciQZGXP+35vZyimADE6
         twX1kHN6LN+scdRvDrnTc6bl/HyNjJ2B9Dhok=
X-Received: by 2002:a05:620a:2688:b0:949:735c:90c4 with SMTP id af79cd13be357-94ac2f69f1emr1171961385a.70.1796926637343;
        Thu, 10 Dec 2026 10:17:17 -0800 (PST)
X-Received: by 2002:a05:620a:2688:b0:949:735c:90c4 with SMTP id af79cd13be357-94ac2f69f1emr1171955885a.70.1796926636778;
        Thu, 10 Dec 2026 10:17:16 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4bfe72csm21995985a.16.2026.12.10.10.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:17:14 -0800 (PST)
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
Subject: [PATCH net-next v3 2/2] net: bcmgenet: add support for NETIF_F_RXFCS
Date: Thu, 10 Dec 2026 10:16:57 -0800
Message-ID: <20261210181657.923745-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210181657.923745-1-florian.fainelli@broadcom.com>
References: <20261210181657.923745-1-florian.fainelli@broadcom.com>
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

