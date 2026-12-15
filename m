Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293926;
	b=QtJmfwi11/AlrEn6sKtDeaU0faLTT86bi8QEJveTpSKcwRspmIXwRdSy7xCR2cez9HVq
	 NZgVd3XpgW44zU8imXCWxaM2pdVVPgKdw0felFcBi0QJpeSyzMSnptwAH5RyXhJ67Li0A
	 kS42J3Og+Pe7m8/TXnHFFXXle8VkULs7+H9wnhSno7F0/RMn2mrWP5FddSc/5LFeL7ytW
	 TiuB8IggMZHrani3dJTldi+7JnIcUPGICru77dpKe3fndqu5NCj9V0WgFNtXNrCKmZv4C
	 Dapk2paVJv+jer0q8Cbj360HUz1oADpVmq4jXlznCaxJMvAeTI+vtqLocfCPPyksrkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293926;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=b1koMZ+Ij4b+cVbWw8/Ewy7I0s2QmoI83Vxc9hdHJdA=;
	b=JpwdZcqXpVdYw26InVtQtvhbgsnmph6Sbfzz/4E+EBFgxSMSTMMqB3ywm2HlBizX7BWK
	 yQEZsv9i3TnINatlSCT0yApsXa709NR+iAn/V0xf6dn+aDY1tqiVFG5ysmfCCwRB59kJX
	 4u2t+R/9mEGTqwdo+T0lw9Hi1aShjkiVHjuXyeBEJVm+cWolExZw3iN97LD8zNDaV8y44
	 qfj8RjWCIcTdRguJeNFoaOD76n0VAe+Dp4kWoRD4H/8R6DYk6M6cHp5gVq5/gNv5FDMmZ
	 vR9R2koFIR3ank6BstYlToG30lj6Ou+8uEbliZq8fnjxgmizBi6NZ6e5Oty5uA69qhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=djms7hob;
	arc=none smtp.remote-ip=209.85.219.100
Received: from mail-qv1-f100.google.com (mail-qv1-f100.google.com [209.85.219.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF4A606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=djms7hob
Received: by mail-qv1-f100.google.com with SMTP id 6a1803df08f44-921d253bb28so750766d6.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:18:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797293925; x=1797898725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b1koMZ+Ij4b+cVbWw8/Ewy7I0s2QmoI83Vxc9hdHJdA=;
        b=nI5pjCV9y+nx1HUIESt9IHJTZPT5nah9j8aIF3r1E0pE/F+CHEZJAdINVv+N6606VH
         xQkv8r7OJ/RBuEs80R5vZ3dyUIcEdEzvP/cNbn1smNTEpEoD9m0mEcmGamurkJvkuOmn
         o8CXmS554dcqJYfNqDHj27rrlWAencvVGD4FB9urjVGqJJpLLh8CMl8ffwZvQFqc0r14
         NbZ72jlnN5uBNhJH5WgFlPN80HMDGY4giHeQcNQFDvC/siL+CuvD2Qxcdym70E9X4iQO
         l8XhJn62bJxrOyzzwG4Ne4G+Ec19rqtDdnL1bthh1ncfeOaTIpxiLWqWIfiuH0RNKE8z
         WjVA==
X-Gm-Message-State: AB4q+uFVEQfES/N9G7olyQTfXCPEabsTWdHfFx4pUTW5m4RuxKe5Q1fS
	i/0Tt3Dp3G9mAFT+P2w3SYjEHcYBVsNGIUaqB4tkODSNjYtpf9OHoEnB0R9FcgZ63RuHSQV4vSj
	idNn5Ze53mh6nt7QYWF6kKXdhtGYS5iF/MYagsqQwUCrMJ4Ooa110wU9m9js6gYK6RKIEPTmshx
	7B1RN5jmyP82WQZcGgF+3lncZTvEsYZzla7h3ikDIRL1/bkWR40IyOSGsHWYuuU1zmteZOJQkZy
	B/RvZAoNCc0IEDl
X-Gm-Gg: AZFdTZewYhoC5rcyYyzlGVwyxRLIm+KC0rVZQHElOdI6wdJD8zsu1BriYuJ8jfB+h7t
	MDjNNfpg5Hp3ikW4chgL+9MeWDydMc+TcxIS7P5AHcaUnXM7OlS31V+Ny5W2pJhFp74Vcd02uyH
	JuLieCw/vL/OPeIdBVbHj5Xodjz6oro3sD57MCATC3pLUDXIoybX2UjNUAkz315DBvn94Z/blna
	fMUqD2ewwoYWjUxivS3q99pvpC8smwWNAirb0IX5kjOuGFHHnqVnWfrzbOGyfK7UVaf50wZBzJg
	8Y2KbUVJWlB8H06vnOIc0qkNZ7py3utxN1jS86xzyrthycidlGJnaXqFAaqexybQ47QL8vU6+7a
	C/AGBPpIDX/n4lkqf2UpiZ6SsYk7fbJaS56zcG8cvwDeXssF9XMBsZRgHlSuUNo4QCTT5YIbrK9
	o0/tbwJV1DYHyHGk9UyaUcpfr2MkAA5epvPEQPIp3D
X-Received: by 2002:a05:6214:469b:b0:921:7897:493f with SMTP id 6a1803df08f44-923fc19e0e8mr136304396d6.20.1797293925066;
        Mon, 14 Dec 2026 16:18:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-924236256dcsm150276d6.52.2026.12.14.16.18.44
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:18:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so152424eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797293923; x=1797898723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1koMZ+Ij4b+cVbWw8/Ewy7I0s2QmoI83Vxc9hdHJdA=;
        b=djms7hobaGXLhpOP/lPIs919yGY/aEIlOauODk1YbSBT4CuylNhgtP8F8I2qA3qFUp
         y0wiA/CpSZKJoAh3Q2+AG1jsOMY6Tz1Yzu8k8v5JklyteVfuRxjWFf/MLSCGIea7eBAu
         pWnJh4nYeZTF2nSyS8jUOGMbdGpLCUX5kryic=
X-Received: by 2002:a05:7300:8cac:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-389fc94300fmr8713252eec.15.1797293923126;
        Mon, 14 Dec 2026 16:18:43 -0800 (PST)
X-Received: by 2002:a05:7300:8cac:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-389fc94300fmr8713196eec.15.1797293922240;
        Mon, 14 Dec 2026 16:18:42 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a34425sm702769eec.18.2026.12.14.16.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:18:40 -0800 (PST)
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
Subject: [PATCH net-next v5 2/2] net: bcmgenet: add support for NETIF_F_RXFCS
Date: Mon, 14 Dec 2026 16:18:35 -0800
Message-ID: <20261215001835.3649787-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215001835.3649787-1-florian.fainelli@broadcom.com>
References: <20261215001835.3649787-1-florian.fainelli@broadcom.com>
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

