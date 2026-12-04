Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427407;
	b=KMI4x0+jdPkNPERxQBAvkNOaFQZFTjHQrVwhCoHuqtUlsbuu978/yR4Y+BxClWdROkHr
	 DU3ICokYEWhxqBn/7rb+5Y80tN0TD+WzmZrHzeemlhb4wBp1hmSNxWY5yt0Ga1LRCscTo
	 P4cCDp0J2AIvOg9myZhsAlAjT3SOjcCqg03v0+evFxyryFzNRPGzI2ik1QWvJWS+rrHu2
	 XGxby6VWpE98+cyUGQk87BoRbDszpSG+baLklQNY9lgSWtzUfFZuz9IwpNnUxbziVcx/Z
	 qlyoY6E1RjrMdwaZRO2LAWklsNaxzbZSGI8jWGJqEa3/A3PHfkgofJ0olhedueWE0CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427407;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=wlEamQzKRUH9DfnTqJ10HpC9PRdIoaeP+n8Bys9qDAk=;
	b=sEUjRtsVxZNncKGzuTU1yFxzyNUcZPBD5gjbnqbi39mv9JGTn02YLEl5OOXZ66SA5MDq
	 FWH3is6lpRqjlxY/Xq6SAVLgVKXWjDJXeLnso8XQDg/6lalPeVJr1PgF0HBQptEG2C4Zq
	 HIx8JXl+JNH6hlaL2IszKmTqEacwAyZDe8nA4go9Wxmf62pljHcH5Okz/VWqX3bzmeLUS
	 7EVFr1nqFWLQq1IuOEmYAZ7WWfV88vGj3LlIl0azLYvR+QMu1aeKHqH3+p4CvIFVOqZP2
	 1HsJr8xRWYGpYgFGsIe7EPWTBa3d0sGjgxhwAZEG8UizsMrpx6G+zXDtapXXTS2zyNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=V9SzJmyz;
	arc=none smtp.remote-ip=74.125.224.100
Received: from mail-yx1-f100.google.com (mail-yx1-f100.google.com [74.125.224.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B75A606A697
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B75A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=V9SzJmyz
Received: by mail-yx1-f100.google.com with SMTP id 956f58d0204a3-67da3d03263so1515216d50.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:36:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427406; x=1797032206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlEamQzKRUH9DfnTqJ10HpC9PRdIoaeP+n8Bys9qDAk=;
        b=Zc570UyKhPwB+cKIWXTMMkdilUr8F7Zne+t2RMfOg3cl6XqaDuN2f1dldaQ1EPcZMX
         K/cHl8Ju0TaffgDr7DxxYMs0VHox/Dw7kp1lu4ztdGKzwzCA/rucNSThFlEHcE0KSdfL
         tDtSl9wwrdKX8IhyFXAWJAfqch9gsUvcdt8MmOfWAWElUrCAyn5YSomyTJ+yT0Hz0qjX
         qUNJ/MJKD5wGtCNL2F5ZKdM1nw9qOwQzwvOdAceZ1B0J//E81aMoR2q1n+V+rTuOhmbU
         OmTUh8hoEmgoGa1kZmhfuO+Y9Og5PMT0Wg7vSKpubuV0zu/8Kz31sSs3PH2SZawVtNnQ
         YDHA==
X-Gm-Message-State: AB4q+uE37LCnBAoXC0OT5Vn921b18XglzS3g7DkmkQeNoF8FOrPt/b4d
	8sxBOFFeBKNb1FoXh+IIGi8ZCSttAaQh/BUdAO8IOUYRle9gMYdedT9zqhypCYNFbHxjQqYZ/14
	VzJP3V6XppcW1kAHkaPzUWFzxS+Q5a1voRREmnrhzDtKCZkHr7MkkTU0KJva8jPAR44+so8Gu9e
	CxALxJ/9jbHWmwDYiUvLMVitgYLlJc9X4tElDQXprponZ4Vkzyet8kygsHCmarMdVxWHOA9KqYw
	Bh2yZmpa9X+XjBJ
X-Gm-Gg: AZFdTZfW7svrOsC08vyBQMk6NUv0VtluyfI5QXP6rGLNfn8HOLSzP2DFB3HTsN9pFZH
	XaY4ICfeTdx1WuVZR9pZhkV0uGGG0ZwkBxFeSl65CTCpbnDGsNxru6k1zj78E5b+MWGG1hVD2Cn
	jAvgd9HzyskP6w09yU122SfCQPonADH1qph/27eYDtCgizFpixubfAZg3wDt56spZPGsKBv4TPM
	tocu4z8t3wHTgs8lItNBvGutzvgPBH5mq94pFUwaaaQ1LqJxcxKTWPLfiUZJbUmEzevEGf+iY0v
	kuVhQyubvM2cIwmm0w844hleC4Q/mXiC9AsK13yHlBJIavP9EOozp4hg5CblloJU4T4u3/Qy/Y2
	XqjpjOSMevBjYwYlSwOJJUAJdLiURm9otsUaLgt9jb8wcOS5ZlMO/3/Gf/w3aLaKD/13jCS/LcK
	KQmRrPjhcX/TnFehDqVjfVt/oYMxH1q52im6GQ7hGu
X-Received: by 2002:a05:690e:4885:20b0:679:94b3:a257 with SMTP id 956f58d0204a3-67f72458713mr887876d50.115.1796427406255;
        Fri, 04 Dec 2026 15:36:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-67f0cd622e0sm40216d50.55.2026.12.04.15.36.45
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:36:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so385133585a.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796427405; x=1797032205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlEamQzKRUH9DfnTqJ10HpC9PRdIoaeP+n8Bys9qDAk=;
        b=V9SzJmyzfEuJKv0LDHu7bDFniAeQ87uQTo0rw8a7pkcrIq1GMZyTU9SgaChdwcYm4D
         4lvMmaSwpzrTlYVe4sUzBRvopGkoPVAJ3GqqnA6qCLxTvA+uYEy5AgjiWXHzMdgmU1tp
         0I00daEhQ75Bvuc5lZO10BBfe2PFwfLh9/JQ4=
X-Received: by 2002:a05:620a:260d:b0:947:8018:978e with SMTP id af79cd13be357-94a826b7006mr575913885a.6.1796427404997;
        Fri, 04 Dec 2026 15:36:44 -0800 (PST)
X-Received: by 2002:a05:620a:260d:b0:947:8018:978e with SMTP id af79cd13be357-94a826b7006mr575910485a.6.1796427404415;
        Fri, 04 Dec 2026 15:36:44 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm341803785a.31.2026.12.04.15.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:36:43 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 3/4] net: phy: broadcom: Wire-up cable tests for BCM54210E
Date: Fri,  4 Dec 2026 15:36:32 -0800
Message-ID: <20261204233633.3790143-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204233633.3790143-1-florian.fainelli@broadcom.com>
References: <20261204233633.3790143-1-florian.fainelli@broadcom.com>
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

Wire up the cable diagnostics now that we have implemented the cable
test feature, this was verified with a Raspberry Pi 4B using a BCM54210E
PHY, Raspberry Pi CM4 and CM5 boards using BCM54210PE.

With auto power-down enabled the ECD run never finishes on an open
cable. The PHY stays in PHY_CABLETEST and the link stays down until the
interface is bounced. Turn auto power-down off during the test and
restore it via bcm54xx_adjust_rxrefclk() to ensure all cases are
covered.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Co-developed-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 drivers/net/phy/broadcom.c | 43 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index 9085b72e322f..19b97beb8be8 100644
--- a/drivers/net/phy/broadcom.c
+++ b/drivers/net/phy/broadcom.c
@@ -1469,6 +1469,44 @@ static int bcm54xx_disable_autonomous_eee(struct phy_device *phydev)
 				  BCM54XX_MII_BUF_CNTL0_AUTOGREEEN_EN, 0);
 }
 
+static int bcm54xx_cable_test_start(struct phy_device *phydev)
+{
+	int val, ret;
+
+	/* The ECD run never finishes on a line without energy while auto
+	 * power-down is enabled.
+	 */
+	val = bcm_phy_read_shadow(phydev, BCM54XX_SHD_APD);
+	if (val < 0)
+		return val;
+
+	ret = bcm_phy_write_shadow(phydev, BCM54XX_SHD_APD,
+				   val & ~BCM54XX_SHD_APD_EN);
+	if (ret < 0)
+		return ret;
+
+	ret = bcm_phy_cable_test_start(phydev);
+	if (ret < 0)
+		bcm54xx_adjust_rxrefclk(phydev);
+
+	return ret;
+}
+
+static int bcm54xx_cable_test_get_status(struct phy_device *phydev,
+					 bool *finished)
+{
+	int ret;
+
+	ret = bcm_phy_cable_test_get_status(phydev, finished);
+	if (ret < 0 || !*finished)
+		return ret;
+
+	/* Put auto power-down back the way config_init() left it */
+	bcm54xx_adjust_rxrefclk(phydev);
+
+	return 0;
+}
+
 static struct phy_driver broadcom_drivers[] = {
 {
 	PHY_ID_MATCH_MODEL(PHY_ID_BCM5411),
@@ -1498,7 +1536,8 @@ static struct phy_driver broadcom_drivers[] = {
 	PHY_ID_MATCH_MODEL(PHY_ID_BCM54210E),
 	.name		= "Broadcom BCM54210E",
 	/* PHY_GBIT_FEATURES */
-	.flags		= PHY_ALWAYS_CALL_SUSPEND,
+	.flags		= PHY_ALWAYS_CALL_SUSPEND |
+			  PHY_POLL_CABLE_TEST,
 	.get_sset_count	= bcm_phy_get_sset_count,
 	.get_strings	= bcm_phy_get_strings,
 	.get_stats	= bcm54xx_get_stats,
@@ -1513,6 +1552,8 @@ static struct phy_driver broadcom_drivers[] = {
 	.set_wol	= bcm54xx_phy_set_wol,
 	.led_brightness_set	= bcm_phy_led_brightness_set,
 	.disable_autonomous_eee	= bcm54xx_disable_autonomous_eee,
+	.cable_test_start = bcm54xx_cable_test_start,
+	.cable_test_get_status = bcm54xx_cable_test_get_status,
 }, {
 	PHY_ID_MATCH_MODEL(PHY_ID_BCM5461),
 	.name		= "Broadcom BCM5461",
-- 
2.56.1

