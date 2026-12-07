Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672818;
	b=f8TjZgQy+KCO8sBT3DRMvnyRH2OXM+EiJbBqa2qtMhcD9GldJuuPjJ/L1kLw2b1ah1n5
	 a2fI0bpbeLMI6X54XeqAExt8SdP6mqXVfcCShdZ98lxBVha51w36AByp1lbQLQ51rjlC0
	 E5eNViIeIddewVpa+YZZs0eW47AhzyTUe9owh/Hx8OG2eP/oLPZh3NjaLzyCaRGMGNLpN
	 XZw+YtcJRXrJRhE3WumGbO+8YpX4Z3FT7Nhx4mxK9OFqOfps1U0nN6Et+4yU5Hs/Fs8P4
	 5rCRcZ/L77r7A4Y4iOze4oICl2lbFmstWbSbFTkyjWbpjxmnJwfAFe+IfR6QJt8n9GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672818;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=f1dvoY6nmXYuXWKR9E2fL1qyzCfq2wJWNea/5MmDzv8=;
	b=G0nSTacIgpEKIXqbarjWV7rqMl/eDDgMHmWo1A+VUIDlcd0hIdULL37bUdKihVnbzmAf
	 Q8Q/qtGWy7YDDNsSr9d1jkSZLQ1jmhxiaXnf996vaiMeihOPRsWQkRiZAQhOttEFW8cFR
	 eRBFwlnnITS4wtM6KKjBpMMzlYydjajYJ/nPjUPWGv0uRE7z8dH46dC9UGTizw28TJ/Sz
	 /Fc914XLlto7XbUUSxonc+fOGznpsvzNl1biV1xuZ2i1drdts288kQMk/EI/KbJFnBrSY
	 +mTRjLnXa1LKrRBgp3mtnU8U4sLR+MjuCvqiX1nlWcYa0sNceKvvFkj2hHnjkV7duag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BcCGlSdu;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A1B606A686
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A1B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BcCGlSdu
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso122921a91.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672816; x=1797277616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f1dvoY6nmXYuXWKR9E2fL1qyzCfq2wJWNea/5MmDzv8=;
        b=Z0HaARHxNZbcuuxneBcimqW/QmiMzsm7AQ3mvr5dh1VZprvq7fXg7FkFtmZimyonuV
         o7VnwgHcAwfm/3dlbJfJgqRfDggSVMdg2yieFYKWKjTjulOxMSk6XYJG/XEPjF03JLto
         1SlDrY4pDfNiHuO4dlzzGpd9gdiCFnvc5sRr7vURLbsxvu9hctlMKuUsi5ybmJOsfiOg
         FmjUkBLZQh3fafu5dHSF7SOwkFANJRgiG4UZUfRTrRY8C+UFCzlPVZXAUPG8KKsCqfUb
         XZeBCrKx6sc1ViSW4tAqFc/0gto0fTVz1mDxVV7EAQe3lrj/NYYNNKEx04cZuVpkCeLt
         tuoA==
X-Gm-Message-State: AB4q+uGFH3uJlSnZ5ZPoOaxSpDTSEWUKso8zaew1PShNFVrIQuXUNwNN
	lx4ut9W/dEqSzeklom9U5ijFSU+vdkARQgLrJDTpe9bL9UKD3+tyJ8ra5zIF1PeUTemH9PqzTkk
	wuQtaSR35G84P49q8GbfrLZNFv7ehVWlABPzWYNQ4dOHMnPYaq1avUlxLOzJ/0b0deFaPFuPbWF
	+nODPuXJEtJ78OimL/etBwB5/Nf0TyB4hpL/eq0JRE4ZzDk++/RUO4+ckixCXELIOmJu3UqYufT
	j4EFjyOBlMwsaWN
X-Gm-Gg: AZFdTZeuN9gani/vaoW+RCx1D2AYemYmhgAguZf6CbeXIJg08FJesHNjjMBaPHKnA1P
	uzYNUrfhOxr79zTUPaMKlS23Mezapt9+NV1Wi2e0qS9OKhsl1Q/2w24wO2rnU2hW5jB62DNfeMt
	fC3zbhbF6rjXVwlnDkzeRNm2b6P0xwTC41qWDPzC2+Hzi0UVqilzNcY+V2XCF71WeFDiX5j7hbH
	ie3kk3OoWXrXafk2SQtKD1hYoNo43f6K5y44LboL3lEiD9zN5ogZJa7lbqVP6GgaYJeYgQCZuki
	oIOslf4YChuBNz4Zcxr95sJDZyhk+FVUgGHnZGFFicRx3HpZOtjNxNdkspnBkXFiW9r1Vdxz03j
	cKJatpsC9bEw8wPXtdlWoC5T2NpUrdbqYZ8csP1nrULV2KVJXz0IIDnlll5ODFbiUUaJTfr7jjI
	WbFOoNp3XQ3Pe1Bdx8ReLAja3pUYCvKigWg0UvuuvU
X-Received: by 2002:a17:90b:5410:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b84bd0d55emr296809a91.8.1796672816104;
        Mon, 07 Dec 2026 11:46:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e778637sm63062a91.5.2026.12.07.11.46.55
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:46:56 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5c33529so98909c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796672814; x=1797277614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1dvoY6nmXYuXWKR9E2fL1qyzCfq2wJWNea/5MmDzv8=;
        b=BcCGlSduB/DxaIKtTfQ0Lp3BQ6BwS0NcoHid7wKELYpvnG2L5cuBJA/XblnCkd+JxI
         Qqe2k8rh5lJkj6q8aVhGNheuqIg7MVbwbTeKXTG2mIsQZtdHX7jUu1coQ+wEqO5mob1b
         XSb/OgE1lVJyGdJ4Kbcn/jrAcNyoizoq20r6c=
X-Received: by 2002:a05:7022:4385:b0:1a7:77ae:11f6 with SMTP id a92af1059eb24-1b5f37b66b6mr709908c88.17.1796672813529;
        Mon, 07 Dec 2026 11:46:53 -0800 (PST)
X-Received: by 2002:a05:7022:4385:b0:1a7:77ae:11f6 with SMTP id a92af1059eb24-1b5f37b66b6mr709849c88.17.1796672812761;
        Mon, 07 Dec 2026 11:46:52 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38046662c88.1.2026.12.07.11.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:46:51 -0800 (PST)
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
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Michael Walle <michael@walle.cc>
Subject: [PATCH net-next v3 3/5] net: phy: broadcom: Wire-up cable tests for BCM54210E
Date: Mon,  7 Dec 2026 11:46:38 -0800
Message-ID: <20261207194640.1454021-4-florian.fainelli@broadcom.com>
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

Wire up the cable diagnostics now that we have implemented the cable
test feature, this was verified with a Raspberry Pi 4B using a BCM54210E
PHY, Raspberry Pi CM4 and CM5 boards using BCM54210PE.

With auto power-down enabled the ECD run never finishes on an open
cable. The PHY stays in PHY_CABLETEST and the link stays down until the
interface is bounced. Turn auto power-down off during the test and
restore it via bcm54xx_adjust_rxrefclk() to ensure all cases are
covered.

The cable test also clears MII_CTRL1000, which drops the forced master
mode requested through PHY_BRCM_EN_MASTER_MODE (BCM53573 boards). Re-apply
it along with auto power-down once the test is done.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Co-developed-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 drivers/net/phy/broadcom.c | 70 +++++++++++++++++++++++++++++++++-----
 1 file changed, 62 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index 9085b72e322f..586b1e51ccd1 100644
--- a/drivers/net/phy/broadcom.c
+++ b/drivers/net/phy/broadcom.c
@@ -108,17 +108,25 @@ static int bcm54xx_config_clock_delay(struct phy_device *phydev)
 	return 0;
 }
 
-static int bcm54210e_config_init(struct phy_device *phydev)
+static void bcm54210e_apply_master_mode(struct phy_device *phydev)
 {
 	int val;
 
-	bcm54xx_config_clock_delay(phydev);
+	if (!(phydev->dev_flags & PHY_BRCM_EN_MASTER_MODE))
+		return;
 
-	if (phydev->dev_flags & PHY_BRCM_EN_MASTER_MODE) {
-		val = phy_read(phydev, MII_CTRL1000);
-		val |= CTL1000_AS_MASTER | CTL1000_ENABLE_MASTER;
-		phy_write(phydev, MII_CTRL1000, val);
-	}
+	val = phy_read(phydev, MII_CTRL1000);
+	if (val < 0)
+		return;
+
+	val |= CTL1000_AS_MASTER | CTL1000_ENABLE_MASTER;
+	phy_write(phydev, MII_CTRL1000, val);
+}
+
+static int bcm54210e_config_init(struct phy_device *phydev)
+{
+	bcm54xx_config_clock_delay(phydev);
+	bcm54210e_apply_master_mode(phydev);
 
 	return 0;
 }
@@ -1469,6 +1477,49 @@ static int bcm54xx_disable_autonomous_eee(struct phy_device *phydev)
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
+	if (ret < 0) {
+		bcm54xx_adjust_rxrefclk(phydev);
+		bcm54210e_apply_master_mode(phydev);
+	}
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
+	/* Put auto power-down and the forced master mode back the way
+	 * config_init() left them, the cable test cleared MII_CTRL1000.
+	 */
+	bcm54xx_adjust_rxrefclk(phydev);
+	bcm54210e_apply_master_mode(phydev);
+
+	return 0;
+}
+
 static struct phy_driver broadcom_drivers[] = {
 {
 	PHY_ID_MATCH_MODEL(PHY_ID_BCM5411),
@@ -1498,7 +1549,8 @@ static struct phy_driver broadcom_drivers[] = {
 	PHY_ID_MATCH_MODEL(PHY_ID_BCM54210E),
 	.name		= "Broadcom BCM54210E",
 	/* PHY_GBIT_FEATURES */
-	.flags		= PHY_ALWAYS_CALL_SUSPEND,
+	.flags		= PHY_ALWAYS_CALL_SUSPEND |
+			  PHY_POLL_CABLE_TEST,
 	.get_sset_count	= bcm_phy_get_sset_count,
 	.get_strings	= bcm_phy_get_strings,
 	.get_stats	= bcm54xx_get_stats,
@@ -1513,6 +1565,8 @@ static struct phy_driver broadcom_drivers[] = {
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

