Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672819;
	b=bVsQ79+Nb+xDjCVbW57EK9JpJQ+CUK1sqFjhBELNbLZOm4V5RlI7k6xaaf7jss2OfHvK
	 xYm9tE5mf3dWXUAzNDOk85vFP/KdFqp3idhsKrXGYJdicQhY1V3HAqMgtJ/oDQ6XpZQYL
	 /HX7bhzXQ9aIwa7DtiR7h37M4VUwV9FEpOPVz2nw10WPa/HKZj6BW8WFs/MSdk5zHv84+
	 e3a5BXvo02p7JuVuRM5seQ2vlmZEGfsxEmYygJadGOwOCe5KfMhlxUN090AL+AFYe+Pwr
	 TpMpcmK0x6TJvo1zKY5CHsDEqqEPF9JT6Mq0/ebvpyJHY5mhqT96Nz61Si/hjoHABIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672819;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=D7/9wca4i/M8jHhrIBWXxYO5HLjuMjLyQ3LGlj/ed6c=;
	b=005D0oqELKlE6x4upXmN4iGp6TlGPvRcpbpcY3Ew3L7u+ZkS5bM+pGX2D9HCZRXZxN8Y
	 0SyN9XelXxlUxH41lYoAFoBJManTH3OrzqSlcAtZyJ+CEFSr7zYn6UaH6hR8UjWB/ybxj
	 ow7f3rckexzNH5KcN4+fDmz+DUqPvccOHPNc0shXi6D5EvGpgsPTK5FPFR9ITFAg29nld
	 1Nb9V3iBL/DeYmzArdr6Qr2XbZdtKr7CJbKhKEPhiJLLRtarR21ZmEZhfYdx2K7doiZW6
	 o96oBHLLMUZtfnBEwUJtP/OTKX9T6Fb6hKu+CI1TwKfhYWoQRqMminNiCh03Z/JieUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=an4IzNxz;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD98B606A32F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD98B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=an4IzNxz
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-3874cf36e63so5697315eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672818; x=1797277618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7/9wca4i/M8jHhrIBWXxYO5HLjuMjLyQ3LGlj/ed6c=;
        b=uOvdDJ9Fh9RkX3gOzhPe0bZEQ1J3yCH+m3lYiWQkWSKbkST9chKR6zD8qYt/bq6VsN
         abVA8id9eVeKEFby2zSKxV4jf7n2aPK0gzFCs3FM28uKemfhLIjHiGnSBCd3HXsRH3/W
         cSnQfdtDjIDPVUjvDFy9rjY5MmwnxzHexb4nGYNUXn3L03rYfTUKVOuXygnFcJQQPPKy
         ptKmrZIneboAncKSYba765jScHAVxMTYDhaw24n2Nu9ErkFJng5tjmihsm1w/malUDtp
         BWNAUboG1qRNymztELvzCUk4k0JxtyXf4bERrzyjHu7eGD2yLDmQWO5uDNmou8ErcJDq
         mWXw==
X-Gm-Message-State: AB4q+uGCMM80oCylcYYD1plM5xFJt334GZMrS61vNux/aYm/GUp0yHhi
	XBFWWLFFtWgiCf4fr4UOzz744rUdDSIGy1U1eJe1uEN5lZlp7yRURWYAhdJlbOI+fj3Tb+8n24C
	BtylRNyVKmX/qWeggJZh2ca8cJ/rjZsmJAlgYwfkyUSZlxmXn2xpJNu3urKRHItlY8KYZ6opyo/
	ZHuXbJV3URoOc0US9JBfi32PTHGi5cpTyDAeT2M1VRhrNpJSO0qN8NX/D+UJv4A9sbKI+7AzrRm
	Pfqkw8hCORaypYj
X-Gm-Gg: AZFdTZf8YXsHEEBJrq0M+3ikbOH8e5cw1Jqcau3CSeOFDV/jor+JUVTG32vS3ANXoZd
	J1I3gK8w6sBEFRg/uHikP/t7shkbkaSdWF6dE4tFXSqltVUfUFwg/ElyzWrXFbtToHZktvuR+xr
	aEL5j3Cih47r/1OBXCgQnFu/4G05/hEQk7/8ETAXR77azBHQUEDi5H8nz5uI/QBSyu9ZBLg2VCh
	prixt8f66/JXl8Gb/OacxWPfDE+XgAZRf9fhScjyUxOx4+sSiGWqkxnn9IL7XtCMzlmE8YohUdI
	EO1DiSs6hkdfE4i0q7bR6bWRPvDVn/3fjaHSdFBaqLIyk75ffG0s6PKGn1wrrEWW85SF7ks/j5v
	39UblxMzZocQStCCw9VOga/536SfD6BEej9L9JAP2rc0Ekk/JQO8FqtusLLK2Dg4ZG8yQb6nskz
	Dm1VRE/w0Y0fBb0/9+ImUvuqX0GH/+7OxE/GMLP9bE
X-Received: by 2002:a05:7301:1699:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38752162e08mr14954214eec.26.1796672817364;
        Mon, 07 Dec 2026 11:46:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875220a322sm1766158eec.26.2026.12.07.11.46.56
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:46:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0dbd5so3183761c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796672815; x=1797277615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7/9wca4i/M8jHhrIBWXxYO5HLjuMjLyQ3LGlj/ed6c=;
        b=an4IzNxzuy9j0KtZOo4QPyWcmrFarhf6lYS+roFdtEOn3t/Kbw6YPIL1cRX6ZQZajv
         ANCEYBY4aebVThVyssIh1JcuOJBd6zVWQ3EpGnELT3rmdB4ekKYA50cnA7o7LGY+y+GV
         Ps5G5BshieLoDJ9jZQBkbZaYkXfd3VTpO2+IM=
X-Received: by 2002:a05:7023:e51:10b0:1b5:10cf:c402 with SMTP id a92af1059eb24-1b5d70cef24mr10530307c88.10.1796672815337;
        Mon, 07 Dec 2026 11:46:55 -0800 (PST)
X-Received: by 2002:a05:7023:e51:10b0:1b5:10cf:c402 with SMTP id a92af1059eb24-1b5d70cef24mr10530261c88.10.1796672814411;
        Mon, 07 Dec 2026 11:46:54 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38046662c88.1.2026.12.07.11.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:46:53 -0800 (PST)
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
	Michael Walle <michael@walle.cc>
Subject: [PATCH net-next v3 4/5] net: phy: broadcom: Restore PTP timestamping config on PHY init
Date: Mon,  7 Dec 2026 11:46:39 -0800
Message-ID: <20261207194640.1454021-5-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207194640.1454021-1-florian.fainelli@broadcom.com>
References: <20261207194640.1454021-1-florian.fainelli@broadcom.com>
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

Split the register programming out of bcm_ptp_hwtstamp_set() and re-apply
it from bcm54xx_ptp_config_init() when a configuration is active. This is
needed by the upcoming BCM54210E cable test recovery, which resets the PHY.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/bcm-phy-lib.h |  5 +++
 drivers/net/phy/bcm-phy-ptp.c | 69 ++++++++++++++++++++++++-----------
 drivers/net/phy/broadcom.c    |  4 +-
 3 files changed, 55 insertions(+), 23 deletions(-)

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
index 443917c9d1bc..7e2005e6e067 100644
--- a/drivers/net/phy/bcm-phy-ptp.c
+++ b/drivers/net/phy/bcm-phy-ptp.c
@@ -792,12 +792,44 @@ static int bcm_ptp_hwtstamp_get(struct mii_timestamper *mii_ts,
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
+	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS) |
+	       TX_MODE_SEL(PORT, PDELAY_RESP, REPLACE_TS);
+
+	bcm_phy_write_exp(priv->phydev, TX_EVENT_MODE, mode);
+
+	mode = RX_MODE_SEL(PORT, SYNC, INSERT_TS_64) |
+	       RX_MODE_SEL(PORT, DELAY_REQ, INSERT_TS_64) |
+	       RX_MODE_SEL(PORT, PDELAY_REQ, INSERT_TS_64) |
+	       RX_MODE_SEL(PORT, PDELAY_RESP, INSERT_TS_64);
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
@@ -821,28 +853,9 @@ static int bcm_ptp_hwtstamp_set(struct mii_timestamper *mii_ts,
 
 	priv->tx_type = cfg->tx_type;
 
-	ctrl  = priv->hwts_rx ? SLICE_RX_EN : 0;
-	ctrl |= priv->tx_type != HWTSTAMP_TX_OFF ? SLICE_TX_EN : 0;
+	ctrl = bcm_ptp_hwtstamp_program(priv);
 
-	mode = TX_MODE_SEL(PORT, SYNC, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, DELAY_REQ, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS) |
-	       TX_MODE_SEL(PORT, PDELAY_RESP, REPLACE_TS);
-
-	bcm_phy_write_exp(priv->phydev, TX_EVENT_MODE, mode);
-
-	mode = RX_MODE_SEL(PORT, SYNC, INSERT_TS_64) |
-	       RX_MODE_SEL(PORT, DELAY_REQ, INSERT_TS_64) |
-	       RX_MODE_SEL(PORT, PDELAY_REQ, INSERT_TS_64) |
-	       RX_MODE_SEL(PORT, PDELAY_RESP, INSERT_TS_64);
-
-	bcm_phy_write_exp(priv->phydev, RX_EVENT_MODE, mode);
-
-	bcm_phy_write_exp(priv->phydev, SLICE_CTRL, ctrl);
-
-	if (ctrl & SLICE_TX_EN)
-		bcm_phy_write_exp(priv->phydev, TX_TS_CAPTURE, TX_TS_CAP_EN);
-	else
+	if (!(ctrl & SLICE_TX_EN))
 		ptp_cancel_worker_sync(priv->ptp_clock);
 
 	/* purge existing data */
@@ -880,6 +893,18 @@ void bcm_ptp_stop(struct bcm_ptp_private *priv)
 }
 EXPORT_SYMBOL_GPL(bcm_ptp_stop);
 
+/* Re-apply the timestamping configuration after the PHY was reset, the
+ * cached state in @priv is otherwise out of sync with the hardware.
+ */
+void bcm_ptp_restore_hwtstamp(struct bcm_ptp_private *priv)
+{
+	if (!priv->hwts_rx && priv->tx_type == HWTSTAMP_TX_OFF)
+		return;
+
+	bcm_ptp_hwtstamp_program(priv);
+}
+EXPORT_SYMBOL_GPL(bcm_ptp_restore_hwtstamp);
+
 void bcm_ptp_config_init(struct phy_device *phydev)
 {
 	/* init network sync engine */
diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index 586b1e51ccd1..ea581fc4dbce 100644
--- a/drivers/net/phy/broadcom.c
+++ b/drivers/net/phy/broadcom.c
@@ -374,8 +374,10 @@ static void bcm54xx_ptp_config_init(struct phy_device *phydev)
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

