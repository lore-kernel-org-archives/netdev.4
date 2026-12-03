Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258912;
	b=qvG5E2ZSdln/oOdTFlhAjeXg2YhCW+BhkxUMcGnci2NA83PXA/zMzhQt0mcaCn7wWPZO
	 cwLjSHUYog2JPpMPVhjv2hJxoDk3Yp2lsZlgdGdZv7J92OgXQBSmboqv274N8MCyOtBBV
	 2WTLmZCzBazfBSnXMGyADc+7Xsvs/ZSFbFNbImyPjnojTWQMY0uqFDN/IkXM2GJ4I4D9K
	 wf+8U2jkl6KL/f3GB/HX+HDXiBCcfd5Vsd2eMXGIpYiecvNTKe4mTragI9ucKAkZd7md0
	 56BZeAcCAgwoJ10o1RcGDZ5GxGJJC+4udqZmTxm+dfbj0O+HRRqKwZnUtr6Po+gBgTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258912;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Z1L+Giemb132UN/OrD0ALHYOez+TRRbXgteOgk0kPls=;
	b=AR4DVLjHFnV3wi3jydHnTAFkvrxvrKXqhvmbMoMkO/ExCeOpRQLMSwjINFr5PMgYQbv3
	 pvHwge9X69dEZ4EpZw/8kPwbgC2jxe7mUWq2G+ayvVV/IaGjnEnuY0gukulOtLM7XJVsO
	 3LC8AXJ2HizGtI6uYA1xAhtvX4DnUqbPiFiUUlETgHIzhdCddGSEdZYNEshOB7ChCAXCi
	 4zVugdfoxzKbzBlluwOOHmKUz7iKP5ZWZ3kMuh6bqF5cKTQ5CSafSPsYHkkbru/Z1WkOb
	 LvqM3II0kjTBP1YAc0btNnE28QeXZtHF/Wp3/CODfqHm0kGFZYu7xMmnIvyDfyBB1kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EbBQcR6U;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9542A606A33C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9542A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EbBQcR6U
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7041625a12.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:48:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258911; x=1796863711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1L+Giemb132UN/OrD0ALHYOez+TRRbXgteOgk0kPls=;
        b=G7Owid2g/rnseVrG+DxTafL99x11bTwVNNfVS8CN5mCVSIswv32E4euiVA17Kecbcy
         NsGdqt5V9l2v/xP7WxQeuooSy7kDLFYHPa1v/h4ejPs3ONxrFaUv1Mwkd4ESmsLMOk80
         ol+V7IxsBZ5vwsS05wHgSmYBVxniY0jX7Hl0ymzBBnXxUCqPupKwO8GTScFOZlXxsK1Z
         wNK00IW3L35QiH9yuGQkY3d1igxmsqkkIEfYrJqPHPou+HtEsorR1xtcdLT6RvhSN9j6
         sAG5bflTLIA0tga3PAn4Jrv3H/K/Uo9CCGmg+bqq0sRCdGRX/lP19y9tAzhKOTvl4loG
         uGTg==
X-Gm-Message-State: APuU4Z9hK2Cynbt8a66u9hgFaSbl4HOyBlT83MvK8MSN3NIiD8cuTgCg
	sR5jsCEo9HWFOvkEFtLwl/LmURvk4oIg9DVH6dgPF/MeYSAOn+67AmNPPwP56MG/z5tpgWDtQhS
	V+UX2+BWikBc6qaoz4LRaSzbMmu4secm5BTN/IZ9OcwJP+hjCqUMgVANLLMja1pYRCaABHoyS52
	Fmb3rhdZgqOrCdLASW2wLSKoWp7yF51Sbsb7QesMEYir+XWgGX7bUf/XbJuXqycEqI0wef9axnZ
	9iuTcssnQrJkq8l
X-Gm-Gg: AZFdTZePlueR9g1vlmSA0Zu74yznRrhVAiG9WZKc7W3nFWRrXcPjCe3w6YlAdfPQILL
	0iwg6g36ZuVqFLf0tIdRpro1US4g5dFvLlkEe7+6uoGACsEzzfRTyM4doe3OW7eF1UtGsPv1DNF
	awiCToByvyt22dyR3S8T+ZCMDAIWRUFBWqHVugd0q9OO7Th/b/nosghxKvuZ6a8ZBICgF75aJ9w
	TfT6GkL/YuHOkIDFu+aPHbMQfnfYDnTNmFp43NkcgSQR5nf2JbgDpQX+tBc6x+FFM7rcp0B8sUp
	94RmWgwz0kkTld1ZHO1iHmV0fbD1C+DpKnX/nN6lL07SjzDWiFoghCzmrvY35dhTfU5u2HZImZj
	dW3oO61OB3B0qrKG9/C3vaJgdPEchImUfdwedBBuYDhhSm+jjSVDn/5XQlg9DyQGKzmGqW3VKBb
	jUObW0aQNUpxAyDDWqkDaZeNe6MO5l7KO0SOriuY9/XNk=
X-Received: by 2002:a17:90b:4a48:b0:3b1:bf11:c65 with SMTP id 98e67ed59e1d1-3b41c7ac06fmr39899268a91.1.1796258910821;
        Wed, 02 Dec 2026 16:48:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c786ba4csm652231a91.8.2026.12.02.16.48.30
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:48:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso3581298a91.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796258909; x=1796863709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1L+Giemb132UN/OrD0ALHYOez+TRRbXgteOgk0kPls=;
        b=EbBQcR6UiEoAnV3/OH6pRXLnK21E3m0tYC9+AEmLz0fIrRXUn6iJ898drKLjmeT5oz
         Mirv5vWnp8Bjp/s1TIZ0Rgp9SPeOn4q3EzWp+Te7LWroN5CMP4Byaq+TjDiSXKcv7Ah8
         SK+qv22iLXOfJycNfsEbbTA2gW4GFqCoogjSw=
X-Received: by 2002:a17:903:298d:b0:2ed:34e2:a997 with SMTP id d9443c01a7336-2f03f1d6de1mr452861795ad.50.1796258908937;
        Wed, 02 Dec 2026 16:48:28 -0800 (PST)
X-Received: by 2002:a17:903:298d:b0:2ed:34e2:a997 with SMTP id d9443c01a7336-2f03f1d6de1mr452861535ad.50.1796258908435;
        Wed, 02 Dec 2026 16:48:28 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04ed9620esm206579735ad.26.2026.12.02.16.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:48:26 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next 3/3] net: phy: broadcom: Time out a stuck cable test
Date: Wed,  2 Dec 2026 16:48:02 -0800
Message-ID: <20261203004802.85707-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203004802.85707-1-florian.fainelli@broadcom.com>
References: <20261203004802.85707-1-florian.fainelli@broadcom.com>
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

From: Nicolai Buchwitz <nb@tipi-net.de>

A stuck ECD run leaves the PHY in PHY_CABLETEST for good. Give up after
5 seconds and reset the PHY so the link can come back.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/phy/broadcom.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index 19b97beb8be8..776a88caae9b 100644
--- a/drivers/net/phy/broadcom.c
+++ b/drivers/net/phy/broadcom.c
@@ -30,12 +30,16 @@ MODULE_DESCRIPTION("Broadcom PHY driver");
 MODULE_AUTHOR("Maciej W. Rozycki");
 MODULE_LICENSE("GPL");
 
+/* An ECD run takes less than a second */
+#define BCM54XX_CABLE_TEST_TIMEOUT_MS	5000
+
 struct bcm54xx_phy_priv {
 	u64	*stats;
 	struct bcm_ptp_private *ptp;
 	int	wake_irq;
 	bool	wake_irq_enabled;
 	bool	brr_mode;
+	unsigned long cable_test_timeout;
 };
 
 /* Link modes for BCM58411 PHY */
@@ -1471,6 +1475,7 @@ static int bcm54xx_disable_autonomous_eee(struct phy_device *phydev)
 
 static int bcm54xx_cable_test_start(struct phy_device *phydev)
 {
+	struct bcm54xx_phy_priv *priv = phydev->priv;
 	int val, ret;
 
 	/* The ECD run never finishes on a line without energy while auto
@@ -1486,21 +1491,40 @@ static int bcm54xx_cable_test_start(struct phy_device *phydev)
 		return ret;
 
 	ret = bcm_phy_cable_test_start(phydev);
-	if (ret < 0)
+	if (ret < 0) {
 		bcm54xx_adjust_rxrefclk(phydev);
+		return ret;
+	}
 
-	return ret;
+	priv->cable_test_timeout = jiffies +
+		msecs_to_jiffies(BCM54XX_CABLE_TEST_TIMEOUT_MS);
+
+	return 0;
 }
 
 static int bcm54xx_cable_test_get_status(struct phy_device *phydev,
 					 bool *finished)
 {
+	struct bcm54xx_phy_priv *priv = phydev->priv;
 	int ret;
 
 	ret = bcm_phy_cable_test_get_status(phydev, finished);
-	if (ret < 0 || !*finished)
+	if (ret < 0)
 		return ret;
 
+	if (!*finished) {
+		if (time_before(jiffies, priv->cable_test_timeout))
+			return 0;
+
+		/* A stuck ECD run cannot be stopped through ECD_CTRL, only a
+		 * reset gets the PHY back. phylib reruns config_init() when
+		 * it aborts the test.
+		 */
+		genphy_soft_reset(phydev);
+
+		return -ETIMEDOUT;
+	}
+
 	/* Put auto power-down back the way config_init() left it */
 	bcm54xx_adjust_rxrefclk(phydev);
 
-- 
2.53.0

