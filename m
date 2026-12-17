Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528961;
	b=yerqWzVfv/J5R3dDKtdQ5nKOZZ6InoJrQDXLCvA6SY8/oAo9KnH1BlGzmUvSjZUf+1Bp
	 z0hDQBJrgjkPuOC+Dz64/XL9XxA0quo2a7CDcNki5hFKJwZ2vHOIdZpp/qoUxoQYbKxxS
	 b8r1nDnn/MEUWveHeCesdY92cQRxXJV6iaGMfQslq0s6HSf7+o/Fkx26tl+OZzeeDoGMK
	 FzqrZBdhn6SF3zmkZCAAB3M5868L/9Z4XWgkTnZPvSAzDcZV++o/JCUivPbgNVgGTbEDu
	 sdBwH3iZmunb6IcfJtEpH42oKlnJXqbd56fQ8x53KU/qy7SFlxldtf592cRYbYHpyag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528961;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=aG9uYxBDnUuM0hNOq6ettqc6kTq1e3NhgcdmKoeU0/A=;
	b=QtZ+rXwtvaClWIdMhspuO9pNhgABGUayi2V7AxVTFck/cI51XAXKYCSka2t9WYmoczfj
	 gFzXrIKSkBkP6mOd/Kuay1qutwqIGXi9vQsc6D0MqJUqPmxiGIPUiCOQmB6CjVpTsy/Wn
	 srz1GnSExdNKXxiwtk80K4mNRxbvdpehutIELFdxwxqHmkKxlTQITu0nbYC1JTwmTIZKv
	 sIEshIJnS3K1yLIGHNwVGuyCJ+hYgscm2alErMtaB2BZGDlC2NxCxt4G3bC1bh+ow8kaM
	 t4o/6JruX6GRrAbgxwJ1lYmw+lfLEI8pBQr1GtwZFka3PWD48QU/RsiONqEcMqRPblw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="fgN6QU/a";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F0E606A68D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F0E606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fgN6QU/a
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso436615a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:36:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528959; x=1798133759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aG9uYxBDnUuM0hNOq6ettqc6kTq1e3NhgcdmKoeU0/A=;
        b=XLWytoL8Io1wFEXZ+ylnW/razq2QdOXN8Wk73CJ24wjctY/OGfE5YuBh94YXWOK84I
         8SKC5e2R8h8/Goahg6DPVBfmxodnJ2LBVwJc3Xxgl4+JsFPNPoLVM4aEtQtk8t6eL6Ik
         Ot8PvdwpEl8l3+FyhavCC5jU/rBmEhU1y80dGsbJvkJi5eB3w40bfftdQu7s9ckUKxwq
         zKw/dXt0fYkFepdSWPmbl4GL9SDx2JdFfre7RPp/xdFrZ0zE1u94T2lkPlsIyvPcX3Vd
         kF2/wF4PYmxSxEnFZ6WgQp5ImdRa0/+K1GwDEQYC2yvow92OobeJ9oToPzwhQhAdcXlP
         Jyxw==
X-Gm-Message-State: AB4q+uET8CFfkPRY/PF0R1Aouerd7cY+UdJPinzZkd71aGD2cbGh41p0
	L/FYI72ysAQ3CBquEPgJ3bK121wrXGRqr/J7TQbY5LHwdTURJcSpMxAJrSHoe5QHlSzy97tr42y
	S3vjBtbt2M9FO+hwpnqrmNgUOuKiTWD/WdcR9KpVYFD04tloDKVFC4EWQ0aZi+zNCjhtgkNBex2
	seIA2lvs91ZwKln65oopQw0Ak7rJv7eP9KWa0FQE5BgJ4eVJesKlpkFMBTpLjRug68/RM7GaQRw
	x+ErSM/oH33VwKr
X-Gm-Gg: AZFdTZfPCRMM+DBqBm+AolYpUsjYM9pItK6AU+Qx8MdIYIrNR7j0i68YyYfGnpgWTt1
	Sp8guvKuAfyhG/jWODRoF+YjiKk3Wr0eRI9qa9kIAjPU415n6tqY+YIuU0IC1KXar883QlD/PNW
	Av8O/DuPO34IK3eIbyJEvulbJIg7s/RaRxW6qIIYHJUjLAVtSqBsnQ2mSlRmBK+G3RnqYalXsvJ
	1aQ21UGVRhrw+R6hrsuxObjgbX1j1sioYYe9gjtDCAN+lHLL9vm4XrHLoO4N3AYcl/PFHG3P0oE
	TFNmI3Z0iZN4Zu2AyN1Y6WjcEkyK6r7AZcEwbQ/z30QRpL75cECJJuB3zVGPEcBaLklprID4Fuu
	6y4rQ4gELoqZIbvY1aOGSUboyR5avum09sccBNf/EdA8icjnRd3rrXFsHR0783tLKt6NXJqHNNP
	PRfX1oaPc9woicUDMEYT+fTJgJzt5bnKULKv9gIQPdE5o5P2LdoAQ=
X-Received: by 2002:a17:90b:48d1:b0:3b9:7cd0:2ebf with SMTP id 98e67ed59e1d1-3b97cd0362fmr1232034a91.45.1797528959403;
        Thu, 17 Dec 2026 09:35:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b93488f5f4sm4154049a91.0.2026.12.17.09.35.58
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:35:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so976999eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797528958; x=1798133758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aG9uYxBDnUuM0hNOq6ettqc6kTq1e3NhgcdmKoeU0/A=;
        b=fgN6QU/aejQbADZRsgsYD6xRmpYQuIxNH/M/zc+6UUUpJLGKwW16t8qYy/DhpWCe1j
         PM/F777i6kFzSMEPqxTnZyVYVk45XzsO/0sRluC6aVF5ZDtGZ4VBrH2YqNMFLzsJrkEI
         q6Q4B8xPZ2ewUOI6PXo8Q98Q++eTXc9F+e/uQ=
X-Received: by 2002:a05:7300:a59a:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-38a725d161bmr2838727eec.16.1797528957624;
        Thu, 17 Dec 2026 09:35:57 -0800 (PST)
X-Received: by 2002:a05:7300:a59a:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-38a725d161bmr2838667eec.16.1797528956552;
        Thu, 17 Dec 2026 09:35:56 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm23691810eec.24.2026.12.17.09.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:55 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Michael Walle <michael@walle.cc>,
	Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: [PATCH net-next v5 6/7] net: phy: broadcom: Restore PTP timestamping config on PHY init
Date: Thu, 17 Dec 2026 09:35:24 -0800
Message-ID: <20261217173525.2300801-7-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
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

The hardware timestamping configuration is programmed into the PHY by
bcm_ptp_hwtstamp_set() and cached in struct bcm_ptp_private, but
bcm_ptp_config_init() does not re-apply it. If the PHY is reset and
initialized again, the cached state claims that timestamping is enabled
while the TX/RX event modes and SLICE_CTRL are back to their defaults,
so no timestamps are inserted or captured.

This already happens on resume for PHYs using PHY_BRCM_IDDQ_SUSPEND,
such as the ones attached to bcmgenet, which soft reset the PHY and call
config_init(), and it is needed by the upcoming BCM54210E cable test
recovery as well.

Split the register programming out of bcm_ptp_hwtstamp_set() and re-apply
it from bcm54xx_ptp_config_init() when a configuration is active. The TX
timestamp queue is purged since the PHY reset dropped the pending
captures, and the update is serialized against bcm_ptp_hwtstamp_set()
with the PTP mutex since config_init() does not run under RTNL.

Fixes: 39db6be781cd ("net: phy: broadcom: Add PTP support for some Broadcom PHYs.")
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/bcm-phy-lib.h |  5 ++
 drivers/net/phy/bcm-phy-ptp.c | 88 ++++++++++++++++++++++++-----------
 drivers/net/phy/broadcom.c    |  4 +-
 3 files changed, 68 insertions(+), 29 deletions(-)

diff --git a/drivers/net/phy/bcm-phy-lib.h b/drivers/net/phy/bcm-phy-lib.h
index bba94ce96195..829eac6e2901 100644
--- a/drivers/net/phy/bcm-phy-lib.h
+++ b/drivers/net/phy/bcm-phy-lib.h
@@ -100,6 +100,7 @@ int bcm_phy_cable_test_get_status(struct phy_device *phydev, bool *finished);
 struct bcm_ptp_private *bcm_ptp_probe(struct phy_device *phydev);
 void bcm_ptp_config_init(struct phy_device *phydev);
 void bcm_ptp_stop(struct bcm_ptp_private *priv);
+void bcm_ptp_restore_hwtstamp(struct bcm_ptp_private *priv);
 #else
 static inline struct bcm_ptp_private *bcm_ptp_probe(struct phy_device *phydev)
 {
@@ -113,6 +114,10 @@ static inline void bcm_ptp_config_init(struct phy_device *phydev)
 static inline void bcm_ptp_stop(struct bcm_ptp_private *priv)
 {
 }
+
+static inline void bcm_ptp_restore_hwtstamp(struct bcm_ptp_private *priv)
+{
+}
 #endif
 
 int bcm_phy_set_wol(struct phy_device *phydev, struct ethtool_wolinfo *wol);
diff --git a/drivers/net/phy/bcm-phy-ptp.c b/drivers/net/phy/bcm-phy-ptp.c
index 42bd280ec80c..cee52519a877 100644
--- a/drivers/net/phy/bcm-phy-ptp.c
+++ b/drivers/net/phy/bcm-phy-ptp.c
@@ -799,18 +799,53 @@ static int bcm_ptp_hwtstamp_get(struct mii_timestamper *mii_ts,
 	return 0;
 }
 
+/* Program the timestamping engine from the cached configuration, returns the
+ * value written to SLICE_CTRL.
+ */
+static u16 bcm_ptp_hwtstamp_program(struct bcm_ptp_private *priv)
+{
+	u16 mode, ctrl;
+
+	ctrl  = priv->hwts_rx ? SLICE_RX_EN : 0;
+	ctrl |= priv->tx_type != HWTSTAMP_TX_OFF ? SLICE_TX_EN : 0;
+
+	mode = TX_MODE_SEL(PORT, SYNC, REPLACE_TS) |
+	       TX_MODE_SEL(PORT, DELAY_REQ, REPLACE_TS) |
+	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS);
+	if (priv->tx_type == HWTSTAMP_TX_ONESTEP_P2P)
+		mode |= TX_MODE_SEL(PORT, PDELAY_RESP, UPDATE_CF);
+
+	bcm_phy_write_exp(priv->phydev, TX_EVENT_MODE, mode);
+
+	mode = RX_MODE_SEL(PORT, SYNC, INSERT_TS_64) |
+	       RX_MODE_SEL(PORT, DELAY_REQ, INSERT_TS_64) |
+	       RX_MODE_SEL(PORT, PDELAY_RESP, INSERT_TS_64);
+	if (priv->tx_type == HWTSTAMP_TX_ONESTEP_P2P)
+		mode |= RX_MODE_SEL(PORT, PDELAY_REQ, UPDATE_CF);
+	else
+		mode |= RX_MODE_SEL(PORT, PDELAY_REQ, INSERT_TS_64);
+
+	bcm_phy_write_exp(priv->phydev, RX_EVENT_MODE, mode);
+
+	bcm_phy_write_exp(priv->phydev, SLICE_CTRL, ctrl);
+
+	if (ctrl & SLICE_TX_EN)
+		bcm_phy_write_exp(priv->phydev, TX_TS_CAPTURE, TX_TS_CAP_EN);
+
+	return ctrl;
+}
+
 static int bcm_ptp_hwtstamp_set(struct mii_timestamper *mii_ts,
 				struct kernel_hwtstamp_config *cfg,
 				struct netlink_ext_ack *extack)
 {
 	struct bcm_ptp_private *priv = mii2priv(mii_ts);
-	u16 mode, ctrl;
+	u16 ctrl;
 
 	switch (cfg->rx_filter) {
 	case HWTSTAMP_FILTER_NONE:
 		if (cfg->tx_type == HWTSTAMP_TX_ONESTEP_P2P)
 			return -ERANGE;
-		priv->hwts_rx = false;
 		break;
 	case HWTSTAMP_FILTER_PTP_V2_L4_EVENT:
 	case HWTSTAMP_FILTER_PTP_V2_L4_SYNC:
@@ -822,40 +857,20 @@ static int bcm_ptp_hwtstamp_set(struct mii_timestamper *mii_ts,
 	case HWTSTAMP_FILTER_PTP_V2_SYNC:
 	case HWTSTAMP_FILTER_PTP_V2_DELAY_REQ:
 		cfg->rx_filter = HWTSTAMP_FILTER_PTP_V2_EVENT;
-		priv->hwts_rx = true;
 		break;
 	default:
 		return -ERANGE;
 	}
 
+	/* Serialize against bcm_ptp_restore_hwtstamp() */
+	mutex_lock(&priv->mutex);
+	priv->hwts_rx = cfg->rx_filter != HWTSTAMP_FILTER_NONE;
 	priv->tx_type = cfg->tx_type;
 
-	ctrl  = priv->hwts_rx ? SLICE_RX_EN : 0;
-	ctrl |= priv->tx_type != HWTSTAMP_TX_OFF ? SLICE_TX_EN : 0;
-
-	mode = TX_MODE_SEL(PORT, SYNC, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, DELAY_REQ, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS);
-	if (priv->tx_type == HWTSTAMP_TX_ONESTEP_P2P)
-		mode |= TX_MODE_SEL(PORT, PDELAY_RESP, UPDATE_CF);
-
-	bcm_phy_write_exp(priv->phydev, TX_EVENT_MODE, mode);
-
-	mode = RX_MODE_SEL(PORT, SYNC, INSERT_TS_64) |
-	       RX_MODE_SEL(PORT, DELAY_REQ, INSERT_TS_64) |
-	       RX_MODE_SEL(PORT, PDELAY_RESP, INSERT_TS_64);
-	if (priv->tx_type == HWTSTAMP_TX_ONESTEP_P2P)
-		mode |= RX_MODE_SEL(PORT, PDELAY_REQ, UPDATE_CF);
-	else
-		mode |= RX_MODE_SEL(PORT, PDELAY_REQ, INSERT_TS_64);
-
-	bcm_phy_write_exp(priv->phydev, RX_EVENT_MODE, mode);
-
-	bcm_phy_write_exp(priv->phydev, SLICE_CTRL, ctrl);
+	ctrl = bcm_ptp_hwtstamp_program(priv);
+	mutex_unlock(&priv->mutex);
 
-	if (ctrl & SLICE_TX_EN)
-		bcm_phy_write_exp(priv->phydev, TX_TS_CAPTURE, TX_TS_CAP_EN);
-	else
+	if (!(ctrl & SLICE_TX_EN))
 		ptp_cancel_worker_sync(priv->ptp_clock);
 
 	/* purge existing data */
@@ -893,6 +908,23 @@ void bcm_ptp_stop(struct bcm_ptp_private *priv)
 }
 EXPORT_SYMBOL_GPL(bcm_ptp_stop);
 
+/* Re-apply the timestamping configuration after the PHY was reset, the
+ * cached state in @priv is otherwise out of sync with the hardware.
+ */
+void bcm_ptp_restore_hwtstamp(struct bcm_ptp_private *priv)
+{
+	/* The PHY reset dropped whatever was waiting in the TX capture FIFO,
+	 * do not keep the aux worker polling for it.
+	 */
+	skb_queue_purge(&priv->tx_queue);
+
+	mutex_lock(&priv->mutex);
+	if (priv->hwts_rx || priv->tx_type != HWTSTAMP_TX_OFF)
+		bcm_ptp_hwtstamp_program(priv);
+	mutex_unlock(&priv->mutex);
+}
+EXPORT_SYMBOL_GPL(bcm_ptp_restore_hwtstamp);
+
 void bcm_ptp_config_init(struct phy_device *phydev)
 {
 	/* init network sync engine */
diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index c7e5e5d277c4..022041fe4f92 100644
--- a/drivers/net/phy/broadcom.c
+++ b/drivers/net/phy/broadcom.c
@@ -375,8 +375,10 @@ static void bcm54xx_ptp_config_init(struct phy_device *phydev)
 {
 	struct bcm54xx_phy_priv *priv = phydev->priv;
 
-	if (priv->ptp)
+	if (priv->ptp) {
 		bcm_ptp_config_init(phydev);
+		bcm_ptp_restore_hwtstamp(priv->ptp);
+	}
 }
 
 static int bcm5481x_set_brrmode(struct phy_device *phydev, bool on)
-- 
2.56.1

