Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292678;
	b=rBX47GTSt1S80WLH3VStW+a4Zu7wB+ooADn0ybfMY8hmce7yqyIpwo/9iqGpGHxd6MrF
	 cI6pg2JL0qEKwHfl1frPRs1cabmdkoKjShjNTywKpynzRUyBa2q99blFZNvpazQeYvKZa
	 eDMoYaEZYufwmB7uDCl6B62565nbE2nW0vDmwDuqTzHcZWNWIy66E/Jipri/1uykJ992r
	 i6xIuKn5d06ApALb8+RXr9agMppAUEVfWcbSebzwbolk3b9hfLSJanUALwOxEvN6Dpeb3
	 fdiguaRw0z2iNoeRnVBtjCegVjNIa0QYosOoB3JbAkyECRrHbemzOEwICMw7ivjpimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292678;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=dMyaXY9LPd7+dY3TmJ/vdQX72PRljeeJsJf5E0yvs/4=;
	b=Z8yPLzXfvwbUUt2x+W+uf+OcVpN9qrEZIRAmpaQd9hDA024Bf8E5ONJyL+eG3AIrIdYO
	 A5sauPOak8pNSnNFTCU0zWdCYTwpHR9K6ypC6fri1eRZBsL6Ejx8OCfNuE1hG9ZvksVj7
	 3BYgR5dWdwf5GXgvV0Y9N56yEDCBD4147Xswyrz9aUr6WmAxXS08o9Kj6I38iPPV9RGPT
	 k7pw65HIniWJ1rvAs7o98mrRAMH96uSZyVpZswd1BxRLJ4OEOnvJ4lW5M+ELzJmvKw7Z5
	 v1zBBGZRO49ntmMFEo0HTNulTYqUO407Loxpbm7kYouDY1k3Mu6lh9xGYaF644Xs6Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TbO1s4Yd;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33014606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33014606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TbO1s4Yd
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so63724a91.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292677; x=1797897477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dMyaXY9LPd7+dY3TmJ/vdQX72PRljeeJsJf5E0yvs/4=;
        b=viE6R6Acq5IfoOoQ4AmOwLLzYPN5iMZVauRDp1EZPwBHIGMHxddQ9m0tRDwNTAtZC/
         y9OSRj/1CVaa4k/09azaaLmSmIawJ4EHxz6AoINrMBg3u6kdnOqpyrB6DJUo9y4XpBND
         bUKjGJquGDwczsI3WEybJmU/7zBieRXvoZsDml59OBjXii0cE7zbwtHaZQ6WUcIAnfqt
         DaCxfwNYnpj8RHwmJOVhf5VNCCzq8vwSkGnod7bcrqV2d6kBmINELUQ42Br4+L6c1QG9
         FR2/37md9k9bSWqfYvPhXnaI8n4PaAHzW5rmn9HuiVx8XEuwxcLZFOaGC5TvGP8jjMpf
         uX+g==
X-Gm-Message-State: AB4q+uHF0d+AqBxk4+3rQ24cYYY7JVeSfid9uTUgaZh/YRh2O1s3C8HM
	5qkOSCZugSVzT4X5Q1CXfkHtcOwrQu34bMDM3NNlufT7b2R69c1K/k2t3sNAvu8vDJsXldpkDe+
	GZwB5nQLXLzlgnB3+08VwsD/h0op1iRJ8c7XlB18je9xJfBxCsSIMmPr9wjNVHG2qIa3GakWVLy
	U+JiNcV9M4H2gFH92ukbghJo1BRdA5E8AShD69suWGClgYq5jEqXTGgMY2kIdVDl99LLTe9wrtT
	U6QH9V3jifTJQVb
X-Gm-Gg: AZFdTZduky5OGpejr4epG+ytglTp3jV1Y+it/M4245DXdDsDxdm+yZR9Fn8aSwDGQWB
	K6Dd3/1kOYdMPu95ajemPUN/1mGXPhrWNcRNPm3q/wQkkqkwunJZp1iHxDXCYw/4sIl3IDB7U+p
	xV4w+6xIcwNvrSpE+EMkEwQp54i6d7YfxCl0w6duxzP0GIvpFQczdLeRaNGksX17M6jGrL2qTgS
	iDIt7s6RTw1KFTVk9Qdx08ihUYQRROl/Km4Ve5DKgHeYoSC+bqUrbFNpsXRvgf0hWOL5wHy5pkP
	TFlkomUqODZzk5qyPNaT2Y/au6wTjY/OTclnp5zx7D7ev8FXuClMqp8Gb3DpSb9YR7vm5mALHqX
	agxzhytIrmLvxULtm4CNmhRAiO9I2WS43VgaGqJI7+9z4ryaNPG/U+Cs2KJoFB0nA
X-Received: by 2002:a17:90b:1dc8:b0:3b4:1336:4f6b with SMTP id 98e67ed59e1d1-3b931318ea2mr514377a91.33.1797292677491;
        Mon, 14 Dec 2026 15:57:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934df640esm23535a91.1.2026.12.14.15.57.57
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:57:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso134728eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797292676; x=1797897476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dMyaXY9LPd7+dY3TmJ/vdQX72PRljeeJsJf5E0yvs/4=;
        b=TbO1s4YdrZ8l+1eo2zabNM6U/I0xTNWqS9gMupLJf/9nFK7bsfnpokMVc7tOt8MkcO
         ZhYMJ9OqWBFHBov7nLnFGfHgyCoHjB4IJYUbCWzQhl+ClP2YDNOFDO6M7PdBDOlZEHPo
         y39NZJLMGI9e/jRL632MSgP6bKSHSGt3ITBOQ=
X-Received: by 2002:a05:7300:50d:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a4081f695mr550385eec.1.1797292675551;
        Mon, 14 Dec 2026 15:57:55 -0800 (PST)
X-Received: by 2002:a05:7300:50d:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a4081f695mr550326eec.1.1797292674568;
        Mon, 14 Dec 2026 15:57:54 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm365332eec.12.2026.12.14.15.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:57:53 -0800 (PST)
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
Subject: [PATCH net-next v4 6/7] net: phy: broadcom: Restore PTP timestamping config on PHY init
Date: Mon, 14 Dec 2026 15:56:41 -0800
Message-ID: <20261214235642.3644989-7-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
References: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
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
 drivers/net/phy/bcm-phy-lib.h |  5 +++
 drivers/net/phy/bcm-phy-ptp.c | 80 ++++++++++++++++++++++++-----------
 drivers/net/phy/broadcom.c    |  4 +-
 3 files changed, 64 insertions(+), 25 deletions(-)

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
index 443917c9d1bc..5a5db425e43e 100644
--- a/drivers/net/phy/bcm-phy-ptp.c
+++ b/drivers/net/phy/bcm-phy-ptp.c
@@ -792,16 +792,47 @@ static int bcm_ptp_hwtstamp_get(struct mii_timestamper *mii_ts,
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
-		priv->hwts_rx = false;
 		break;
 	case HWTSTAMP_FILTER_PTP_V2_L4_EVENT:
 	case HWTSTAMP_FILTER_PTP_V2_L4_SYNC:
@@ -813,36 +844,20 @@ static int bcm_ptp_hwtstamp_set(struct mii_timestamper *mii_ts,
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
+	ctrl = bcm_ptp_hwtstamp_program(priv);
+	mutex_unlock(&priv->mutex);
 
-	if (ctrl & SLICE_TX_EN)
-		bcm_phy_write_exp(priv->phydev, TX_TS_CAPTURE, TX_TS_CAP_EN);
-	else
+	if (!(ctrl & SLICE_TX_EN))
 		ptp_cancel_worker_sync(priv->ptp_clock);
 
 	/* purge existing data */
@@ -880,6 +895,23 @@ void bcm_ptp_stop(struct bcm_ptp_private *priv)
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

