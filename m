Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361073;
	b=B7yR1d0PWMeoDABq2ZeGbaRaj+yt1Tpswr2xg3Z3zp8H8oSyMW+vaU3rtMwWQB++IVq1
	 Xdhc3Cq1wmxGqVQoaEPWmbWOOh+Zuyv0MnUtaHeWWF9lLOy5uttfF8vKY0Acstf6ODDwg
	 fTx3vMf+gB9GorkNRzJ1IXLkc8ZF870eA0gfHPH+2F7RKSyCi+AZpKEoAGsurUcxG8KJL
	 dFxR2a/U7+CYOPMcodh0ZWx/iFAHWJh0keuuBlEOEondiFrZUDxH3zPtNo9OE5+Ze0iRn
	 UA4WG8Em2QZGXwpSDSC4qX8cpbl0sGwT+YfTPc0hvvr+SUAQf1YiZv3d8N62JltaaQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361073;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=8PXMsdwXeLqDuXd91UntVl8qxQS4zvSYbRZN0lbRR00=;
	b=fu7kX/NJCeiqQg+BcOFzfnvXp4pvL5CAm8GWUnFc0DOFB3ke/CBOsui3t0ILIeGs22XK
	 hyTxa/MAZNHfLtq7lpZJR1hVudrt551z5e9VjGSN3252NEjUby5NGST7jQxYZrUATUBk7
	 WcKxQZjYDFJHS2BPjL76rFHUMKMbIwRzMRRjNwaHKoODfa8Hz8vJNwFUtmJw4562hZ4+E
	 Cr3o7irF3fMo1V+1zUbV40aUWOIkD9cLnUqQVgLO61p2V+7KBTm8fnXi8uUOgSVRcmJMt
	 jUceFu4wmd5CwtWHtsWX92QxEBuX55PLMTHpCpnpVbnHIKO4WWcmTyVQmPnq4U/0MVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Lt0NR2R6;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8AC606A337
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8AC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Lt0NR2R6
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso705642a91.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:57:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361072; x=1797965872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PXMsdwXeLqDuXd91UntVl8qxQS4zvSYbRZN0lbRR00=;
        b=bkW+/yN16VM9HjaMeLneNJPAMWP53ipaCH9gHjF7EFGlLSJaNGh/8bp+XSqRUZ+5LZ
         BLxkgXDeCMNw2Lp97TunQ+vYIoK53oM8nFBwT+9h4nh5GqNftitmGeE4zUQl0a0UrVsE
         zD/zDFglxmRbV2VCQV42wTKxV7j6kDozkqQ7mNthN8oY30exXXbeSyDa5HhCQ65Oy+Ph
         u+Q3G1gTvanIks75e7wuDDc+RYWJTeA9+hB17vMtJr5Jj100Fk89teFouH9OcHTf7a+4
         42XQV8G212JH5I6hr3fFRXTZBwdoSj+Ncb3r+rrCS/rqVZoB5vK57IEJNk5L39t4eOHR
         hd9g==
X-Gm-Message-State: AB4q+uGx7ZTUkcXCB2xSM3ITq+5PTPV77JVqY4z9GZdg6rQIlKY2OQbl
	wz4+xsQA3HWu8YwpUGMnW7v4vxjnM51SWa36krJsQ53m4dGYJl8cwMIcfRN9PFiKasVZYcw/mOu
	m/pJvXGOxDRLoX8x8NbrRezCvE2u8KfHkkZcoe6Wc40Z7nS2v8r4S+sCbiOoFsVrSeqZgYp2CvB
	zYobAypoEx2JyKo6X5qOjzd3cNFx50LU8hhUyNml+F3Yaz5oYw6oRrjpyIGMBWYMswobg3DthBX
	32/Ur+CMGHQ4/dI
X-Gm-Gg: AZFdTZeKvLuJldG9pGCtsQsI7vnfdhkvTu8eFeNGgNh6vW37q7Fp/3o/0ZUL99DVsJg
	jyGgutWQRRZsA/P0gCCm7g098liFkUn2rMFcQZtJuw4yGGzhl+uAmQzdHWo/+CAD6kXmJC/k17Q
	lJUaDn++4iq5YhHQDU6PapQKVApCiFehpJrxG9uizN/nhq76dqClCbzmfQ3jQ+lXRJd9+EASPSd
	+kz8llTQUPxNLFB6V6LizSKNBWv0drfVXwomSDGe3l5Q3OKhc9zbG3qUk/KhzkHiY/gB1kYiAYd
	gYvkTvg/kDmctgTdYUh0p9YWJFHeNZtXGsMv6ftIJBCxVllFwiWFNNde/MAd7tLc6x4/mvdnNCK
	xd/fmbJIQInFRAUVcOY0Fr+6Hd9xiliGJPtUmPuJWTEWqpjDH7wh6WNthOxSyBzS50yYE75moAV
	g=
X-Received: by 2002:a17:90b:5243:b0:3b9:31dd:333f with SMTP id 98e67ed59e1d1-3b9460463b1mr356039a91.28.1797361071899;
        Tue, 15 Dec 2026 10:57:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f509a2e08csm1064835ad.17.2026.12.15.10.57.51
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:57:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1434316eec.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797361070; x=1797965870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8PXMsdwXeLqDuXd91UntVl8qxQS4zvSYbRZN0lbRR00=;
        b=Lt0NR2R6WgqjL6IxWqKJQZlt9n7uVwe+Bfg3Hq2MBf1pSpQ2RH99ia5NvN14j4MUb8
         e7tPdiZMjjvAKaD/Bu8lS+FVGzaBeRtKB6Q6hzmEUs21e0y/Drpix94SAQxELpaRNg6c
         PkzWaoCjWqm3fP4jdIriugpjLCkPL6J3mbIH0=
X-Received: by 2002:a05:7301:686:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38a5434df40mr311273eec.31.1797361069830;
        Tue, 15 Dec 2026 10:57:49 -0800 (PST)
X-Received: by 2002:a05:7301:686:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38a5434df40mr311200eec.31.1797361068905;
        Tue, 15 Dec 2026 10:57:48 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm5975826eec.28.2026.12.15.10.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:57:48 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Doug Berger <opendmb@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v6 2/2] net: bcmgenet: add support for NETIF_F_RXFCS
Date: Tue, 15 Dec 2026 10:57:43 -0800
Message-ID: <20261215185743.1166547-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215185743.1166547-1-florian.fainelli@broadcom.com>
References: <20261215185743.1166547-1-florian.fainelli@broadcom.com>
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
bcmgenet_desc_rx() are no longer needed and are removed. init_umac() no
longer programs RBUF_SKIP_FCS either, since both of its callers,
bcmgenet_open() and bcmgenet_resume(), call bcmgenet_set_features()
right after it.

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
Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 .../net/ethernet/broadcom/genet/bcmgenet.c    | 70 ++++++++++++++-----
 .../net/ethernet/broadcom/genet/bcmgenet.h    |  3 -
 .../ethernet/broadcom/genet/bcmgenet_wol.c    |  5 +-
 3 files changed, 53 insertions(+), 25 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index 832c73142273..2781f984ded4 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -835,6 +835,28 @@ static int bcmgenet_set_link_ksettings(struct net_device *dev,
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
@@ -846,9 +868,25 @@ static int bcmgenet_set_features(struct net_device *dev,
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
 
@@ -2670,23 +2708,20 @@ static unsigned int bcmgenet_desc_rx(struct bcmgenet_rx_ring *ring,
 		}
 
 deliver:
-		/* The FCS trim may free the page with the last status block */
 		rx_csum = (__force __be16)(status->rx_csum & 0xffff);
 
-		if (priv->crc_fwd_en &&
-		    unlikely(pskb_trim(skb, skb->len - ETH_FCS_LEN))) {
-			BCMGENET_STATS64_INC(stats, dropped);
-			dev_kfree_skb_any(skb);
-			goto next;
-		}
-
 		/* Set up checksum offload */
 		if ((dev->features & NETIF_F_RXCSUM) && rx_csum) {
 			skb->csum = (__force __wsum)ntohs(rx_csum);
 			skb->ip_summed = CHECKSUM_COMPLETE;
 		}
 
+		/* Do not account for the FCS in the statistics when it is
+		 * forwarded, rx_bytes excludes it.
+		 */
 		len = skb->len;
+		if (dev->features & NETIF_F_RXFCS)
+			len -= ETH_FCS_LEN;
 		bytes_processed += len;
 
 		/*Finish setting up the received SKB and send it to the kernel*/
@@ -2942,13 +2977,6 @@ static void init_umac(struct bcmgenet_priv *priv)
 	/* enable rx checksumming */
 	reg = bcmgenet_rbuf_readl(priv, RBUF_CHK_CTRL);
 	reg |= RBUF_RXCHK_EN | RBUF_L3_PARSE_DIS;
-	/* If UniMAC forwards CRC, we need to skip over it to get
-	 * a valid CHK bit to be set in the per-packet status word
-	 */
-	if (priv->crc_fwd_en)
-		reg |= RBUF_SKIP_FCS;
-	else
-		reg &= ~RBUF_SKIP_FCS;
 	bcmgenet_rbuf_writel(priv, reg, RBUF_CHK_CTRL);
 
 	if (!GENET_IS_V1(priv) && !GENET_IS_V2(priv))
@@ -3874,6 +3902,11 @@ static int bcmgenet_close(struct net_device *dev)
 
 	clk_disable_unprepare(priv->clk);
 
+	/* Apply a feature change, e.g. NETIF_F_RXFCS, that was deferred while
+	 * the interface was running. The device is not running anymore.
+	 */
+	netdev_update_features(dev);
+
 	return ret;
 }
 
@@ -4208,6 +4241,7 @@ static const struct net_device_ops bcmgenet_netdev_ops = {
 	.ndo_set_rx_mode	= bcmgenet_set_rx_mode,
 	.ndo_set_mac_address	= bcmgenet_set_mac_addr,
 	.ndo_eth_ioctl		= phy_do_ioctl_running,
+	.ndo_fix_features	= bcmgenet_fix_features,
 	.ndo_set_features	= bcmgenet_set_features,
 	.ndo_get_stats64	= bcmgenet_get_stats64,
 	.ndo_change_carrier	= bcmgenet_change_carrier,
@@ -4512,7 +4546,7 @@ static int bcmgenet_probe(struct platform_device *pdev)
 	/* Set default features */
 	dev->features |= NETIF_F_SG | NETIF_F_HIGHDMA | NETIF_F_HW_CSUM |
 			 NETIF_F_RXCSUM;
-	dev->hw_features |= dev->features;
+	dev->hw_features |= dev->features | NETIF_F_RXFCS;
 	dev->vlan_features |= dev->features;
 
 	netdev_sw_irq_coalesce_default_on(dev);
diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.h b/drivers/net/ethernet/broadcom/genet/bcmgenet.h
index 18bc7ae7163d..22692b7a94d2 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.h
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.h
@@ -678,9 +678,6 @@ struct bcmgenet_priv {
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

