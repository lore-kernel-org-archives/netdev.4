Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292676;
	b=4FR3eKuxsGkn+Lp5FXB7YzYf9gkI2hbc2lDKgzIdj86I1QqfrslDOrKLYBPf+nIdIYKd
	 W9OfcEqTcr9jApI3rIBAdCVwUf5KZkrGvSSWyZODVus8zV+GM+9Kky2NjacIYPa/d0J4f
	 gQvVwu4gcH0KBSW/xgjficj3CzKLu34huv7PVDHnR09wlefYb9jdqheIovXBcRB/d69kt
	 Rj3hRsdpgjlF94e6r/VH8XbooVz2uDGYh2cDonawz6Cg0KmzesbbWPUZfY4XkJ2uXpKRf
	 hosj0N4bmCwD91QajYBMyjgA1MdO5CeDKA6KTIG5C/amk9CH0sRzU0JV206VVKPi1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292676;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=SjNxqjYcQSIuUrRua+4qjO7rHySIt2RXz8sv/DvWFW4=;
	b=uqE6hUYW/VEPA7GZ5SxmJXjs4QQroS6SthNKZ/DBUZrmHwdTaWRQlUWANSKeVd7V7ipZ
	 ILgYVdbcvy5fDf6aJE77A3s6R9oyiIRtVxASfJZv/yA4X5CYzwyf8XCPMImZ68IDXgHMP
	 lVJ16gtlFhJg5glct/Sgo55B3hNuh4aKiW/06sOVE9NV0GKNTr6qZd0Ue4zsD94yzQzgu
	 YYrrgywor0lUb14L5U9rLdMzhxSm2NPSxXXLLFKpBIjoAcZ9/3wcUgYSIY+F5a45d5Wb7
	 bIrOlscLg5Fc083W0tCC4G0uez8k9jDfL+Jo8X4bXG0Iw/Gv6CCOjhPKDuCbiSvqlXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="K1jLTpm/";
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0F2606A32C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0F2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=K1jLTpm/
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so80598b3a.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292676; x=1797897476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SjNxqjYcQSIuUrRua+4qjO7rHySIt2RXz8sv/DvWFW4=;
        b=Fhq2H/Z4Ijy/tJLzce1BhJyZdfv07faZneUaq1Ii1K6M3ANTv4AE5+B1ugDaZekyPl
         Ajh5k1QWkP4IF45pgCWZazE+JXgzc4ecTYH3kQnhprJ1gEJVOMLSMr610roXqfTJgivE
         O7PsYt3l5A7838+V5GoAtv1tgbilWyMFrkr1dlXC/xVCzj/VzpidgQwklWxVTs1csM3K
         2Jb8MVJZd4CyipZG3gEfloE9z0t/feuz2CxyaHHoEMTe7fXJoMTzt+LYU2V8TH/OglLJ
         KUN5iucquEGGAGPv4ZmpYpXGjzYU8TOoLLre0ZIjpJilqb6WH0ZDUDbRYoF8pSI1ZClf
         wmFg==
X-Gm-Message-State: AB4q+uHtJ/uNMAAVtNtIucFTCECQrFt4Apmkmc6Uuo9IDPWtiAH8RoK0
	kPKpprvRKPvz11xX/8JaoEDjtIXKNcI+/l+50VVqtHalMs9eQCASveAg5rNVJ24mIcgNOis0mJ1
	riNcMxs5UkfKo6nFPF72chLxdmKeyBFkGzWd9+mnQq+RHbp54IZd5nZ6BbKt67nocsacQqlb/t9
	bAxi9D5VAhtmnmJuZEASkM9sXiQ9G2XWlVBzr+9jFOWOu53/xEnkLK+9GE/8CkJsTD5k6NInsqC
	hzdRqpL6OEKldr0
X-Gm-Gg: AZFdTZeDwcA0CrMYYeY4sq+y8526/XgPekBsEGVTBH4upFy9phh2NLcgPNs7AHZ7Ofg
	X9PMvbiM9DT0OW8ETI0rR5SAwn8wpfe25ACmrHACiUR2re8s6pXwaq6zRw2JwSDIXPKvpheBt2i
	CXJiaAZpvm+Af/0J+OHSnZ1Xl6jWU4Z66oYBqzPEcqiS8jbNZxk7coUAiJtt0/z912abt+7ETvD
	gSuRRZOzWxAGKQviho3QVg2TGqKmSifLgVBpiAn7BgvRzZS9Tgg7fBuUEKDTABV9lo16ua+a9VL
	5jVe5W1Pjnt5tAC+rcy/diR61XbpC/GOUegbu5Qu8DksGMRC3ZCaZ2q7ksf6BmlnIcOVvC2L31H
	PQ9terk4bHjNqXmTWujEiXYSNABrM9fAtBET26YCdqm7urAFJ/8T/fz5CeYILDnHr6OoPVVRTZo
	OS1ml/Xt1v14sSVJklDzhkfdU0iFiZDXhM2sVetLcE
X-Received: by 2002:a17:90b:4b90:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b9314ab718mr427733a91.36.1797292675576;
        Mon, 14 Dec 2026 15:57:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b935096477sm14195a91.5.2026.12.14.15.57.55
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:57:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so109795eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797292674; x=1797897474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SjNxqjYcQSIuUrRua+4qjO7rHySIt2RXz8sv/DvWFW4=;
        b=K1jLTpm/V3OyCycl1goM2AQSU9vk43Kun0RKLTjbwzojzmSV/KFUXKRQzwZJKrvAWc
         SGuwiktuAnV8bQRQQRyKAfC8tNe5LOQCJR6fYApaQnzppP1MD7DvZ4ev0QtB3aFF6O7L
         wxBIofBHWp3hWpWVLYgP/QsfxeWb1PHmWFkT4=
X-Received: by 2002:a05:7300:324f:b0:386:aaac:7017 with SMTP id 5a478bee46e88-38a40b3529dmr389168eec.26.1797292673713;
        Mon, 14 Dec 2026 15:57:53 -0800 (PST)
X-Received: by 2002:a05:7300:324f:b0:386:aaac:7017 with SMTP id 5a478bee46e88-38a40b3529dmr389116eec.26.1797292672798;
        Mon, 14 Dec 2026 15:57:52 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm365332eec.12.2026.12.14.15.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:57:52 -0800 (PST)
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
Subject: [PATCH net-next v4 5/7] net: phy: broadcom: Use struct bcm54xx_phy_priv for BCM54616S
Date: Mon, 14 Dec 2026 15:56:40 -0800
Message-ID: <20261214235642.3644989-6-florian.fainelli@broadcom.com>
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

bcm54616s_probe() stores a struct bcm54616s_phy_priv, which only holds
a single bool, in phydev->priv. The BCM54616S driver entry however also
uses callbacks shared with the other bcm54xx PHYs, such as
bcm54xx_get_stats() and bcm54xx_config_init(), which cast phydev->priv
to struct bcm54xx_phy_priv and read members like stats and ptp that lie
past the end of the allocation.

Move mode_1000bx_en to struct bcm54xx_phy_priv and have
bcm54616s_probe() go through bcm54xx_phy_probe() so that the private
data has the type the shared callbacks expect.

Fixes: 5a32fcdb1e68 ("net: phy: broadcom: Add statistics for all Gigabit PHYs")
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/broadcom.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index 195b44183ee6..c7e5e5d277c4 100644
--- a/drivers/net/phy/broadcom.c
+++ b/drivers/net/phy/broadcom.c
@@ -36,6 +36,7 @@ struct bcm54xx_phy_priv {
 	int	wake_irq;
 	bool	wake_irq_enabled;
 	bool	brr_mode;
+	bool	mode_1000bx_en;
 };
 
 /* Link modes for BCM58411 PHY */
@@ -814,20 +815,19 @@ static int bcm54811_config_aneg(struct phy_device *phydev)
 	return bcm5481x_config_delay_swap(phydev);
 }
 
-struct bcm54616s_phy_priv {
-	bool mode_1000bx_en;
-};
+static int bcm54xx_phy_probe(struct phy_device *phydev);
 
 static int bcm54616s_probe(struct phy_device *phydev)
 {
-	struct bcm54616s_phy_priv *priv;
-	int val;
+	struct bcm54xx_phy_priv *priv;
+	int val, ret;
 
-	priv = devm_kzalloc_obj(&phydev->mdio.dev, *priv);
-	if (!priv)
-		return -ENOMEM;
+	/* The shared bcm54xx callbacks expect a struct bcm54xx_phy_priv */
+	ret = bcm54xx_phy_probe(phydev);
+	if (ret)
+		return ret;
 
-	phydev->priv = priv;
+	priv = phydev->priv;
 
 	val = bcm_phy_read_shadow(phydev, BCM54XX_SHD_MODE);
 	if (val < 0)
@@ -860,7 +860,7 @@ static int bcm54616s_probe(struct phy_device *phydev)
 
 static int bcm54616s_config_aneg(struct phy_device *phydev)
 {
-	struct bcm54616s_phy_priv *priv = phydev->priv;
+	struct bcm54xx_phy_priv *priv = phydev->priv;
 	int ret;
 
 	/* Aneg firstly. */
@@ -877,7 +877,7 @@ static int bcm54616s_config_aneg(struct phy_device *phydev)
 
 static int bcm54616s_read_status(struct phy_device *phydev)
 {
-	struct bcm54616s_phy_priv *priv = phydev->priv;
+	struct bcm54xx_phy_priv *priv = phydev->priv;
 	bool changed;
 	int err;
 
-- 
2.56.1

