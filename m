Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292676;
	b=WWjLgV+JFKp8TmEHNO9NdqkQgngjkn10v5p6wx+zb07n55fmzfAITe1XBQ03uanjHGd9
	 j7VJoK0lE+5g4+4Uk25YV6lYVsE/SIhapWZ854IQcENfyQfm7YSlRg3HQ5iPcqDrdScYv
	 H9gmlxYYxuUcW3Tf2FCMVeyMoyVORArdQXnWsfIpoRNdx1yqbBEPJsgcFsHW6AguX6D6W
	 7Ca2nOj50IYhpK9hTmMl0A55EgUh9TQzAgvtdtICKdAPr/PR4tqtmCPt/hVNuzHxJMC23
	 3nbes2N+yMq4fhROWeZZHALt+xPtdZELxuKqAkxEzphilnDtiE1RXzweEmO3mGaoElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292676;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ke3pt7dUghczSQixso2O1duwrZ7OrUp+6QSmF7I2/7k=;
	b=uS6CvVBEfYgEm0bDATpDzl9aCI/OR1FZDTwL6fV15qz4KwY5uJdF+uFf6U4MjvV1idUK
	 qdUrxUbrLJ1ckBFAP68O0EdGxrNKCVT6sgVIcCcKtx305AyboJweuVFCgUa/GnlF0SMK6
	 GWfYTgRvdUCv7D+8E4Zut9yHAt/dOfUpL4Al1CuFY0QDzcYihPXjHwLFPw2wrhuXSPUrf
	 cxKper6f0/Emzh3dDl1j+/vE0RDuS98XnT/Jyy+ijcorBVf1AqYbBOWytJ1g90PmOfb/K
	 yd1yUKqEtE02hE9Z9eVZUF0cVGPT7Uaz+ejZyXk4EjerVDghco/b41xzB9SOqeAh8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SYQIQH3W;
	arc=none smtp.remote-ip=209.85.210.100
Received: from mail-ot1-f100.google.com (mail-ot1-f100.google.com [209.85.210.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA125606A324
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA125606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SYQIQH3W
Received: by mail-ot1-f100.google.com with SMTP id 46e09a7af769-86156cf8a7eso460727a34.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292675; x=1797897475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ke3pt7dUghczSQixso2O1duwrZ7OrUp+6QSmF7I2/7k=;
        b=15YOqznxBg9SIOhQiEzt7qBd92gKe6WcBRwd1g561Hx50Xm4QCifSym+7vKh3Uy932
         ArHwOQefxyD+OvQwKFtnW2M0MSEbvP9AxUTBiUwChdin25aiBoW5vEf8u1wKjaSEAQY9
         FcZRgRmO074AKI8qShfwfq/Zt5yUl/oiO8qJgZdk0d1PS+/CK8tTihUCZ0eItFrZ4vjF
         DnO5y2mFNk4XJhD4vy7DHatpW2i1xpYg2yICylnjxpkdRBn5VZWVMvG2RfWv9IKSFBMb
         qBuOlHEAaVZ3mGUOvhD/DmvLY0Gpm5d4oUspKQ86yl8T8VeR2QE8w4qUTAw6uaPI6ZfX
         JixQ==
X-Gm-Message-State: APuU4Z//smu4fU+nM57JaDJFF3Z9jWqtXBrM5DY2K72ch4U8awHSBvkz
	xXbPJJFqz8SK3mv8MrAV2ofcPI8p2O57YCCHYWEhmLQnFAoeu9yAnmUUD3oTTbD0RL4XBzy4QAN
	NayJDkiaTaJMD5RjEA0Qthabzui9km5RUaNoj5/2ZYLk2BtLdXj4z2eLwR94AogRohLZfBxrhJc
	ffTCTO8zP0XLBtpYurdo0+ROG69HLzjdrICQ0kUVG/FQrlwMk71g260Eq8IXYqGj0/JCxXbdIGL
	nDMSGZilsu4DrS2
X-Gm-Gg: AZFdTZdduZ4/EeZ/UZIn7os1ISDIaUzu4b3OQLwXv5FODLLLpFrZWvQCXgktjEXs3Hg
	N+GHP2b4C0guC7ggOgCQgtNk7UYuZu7cD9KI8N76oNYV5pj4oDUokZRcUEPbwNZIUgxwFuBYP3v
	fNFrn+LAodhe/QgPfc8fPAwAh908qXC8xM+r6zMDY/6ZyVubjfpgcpoUtxlsWwaQoXa6dCbiIlK
	e39il8Um/plCKcEFl75SUnW4t0LughhCzKFszXLLA3W3REe31u91nfWMnDu9Uc6iBZy7+QzJe2T
	2alQzeViVeSlVpxrYiUbU5syU6Ae+diczMf0YURPNnYxHo0LJnS1c+sk7DLUcQ2HKoGEXrk7a44
	I/lX1H9ECOWuBCevlHPdzj6M+j9qJDwdo4PeoyguN1BK791Go+nPcAO0U6kXln51tRJyZNcyVHj
	+4ju5lHL/PDZebpVfF1sRIwdrtLVzdEHfvVL3zh4nw
X-Received: by 2002:a05:6820:3092:b0:71b:80a3:1048 with SMTP id 006d021491bc7-71db0c12850mr476505eaf.16.1797292674695;
        Mon, 14 Dec 2026 15:57:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-71dfa2e2176sm10840eaf.31.2026.12.14.15.57.53
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:57:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869accaac2so62139eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797292672; x=1797897472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ke3pt7dUghczSQixso2O1duwrZ7OrUp+6QSmF7I2/7k=;
        b=SYQIQH3WqV0ns4c9bOvAYZHcKn2bQ1XmGaWLOMBxBudz9GpprHsnYEE3HvvCwdQgo/
         eqdqeICzC9VR5D53PkMnra9it3ttdlq6JCvnNqLljzMAtB9Ak9nzSKvmynZk/wUBPXmN
         1/MqbvuO0VuwqzVSEcwrs2TBQ6jKVwbfQ6AGk=
X-Received: by 2002:a05:693c:414f:10b0:389:c322:d18a with SMTP id 5a478bee46e88-38a3eca57b5mr667285eec.18.1797292672388;
        Mon, 14 Dec 2026 15:57:52 -0800 (PST)
X-Received: by 2002:a05:693c:414f:10b0:389:c322:d18a with SMTP id 5a478bee46e88-38a3eca57b5mr667239eec.18.1797292671457;
        Mon, 14 Dec 2026 15:57:51 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm365332eec.12.2026.12.14.15.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:57:50 -0800 (PST)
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
	Michael Walle <michael@walle.cc>,
	Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: [PATCH net-next v4 4/7] net: phy: broadcom: Wire-up cable tests for BCM54210E
Date: Mon, 14 Dec 2026 15:56:39 -0800
Message-ID: <20261214235642.3644989-5-florian.fainelli@broadcom.com>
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

Co-developed-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/broadcom.c | 76 ++++++++++++++++++++++++++++++++++----
 1 file changed, 68 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index 9085b72e322f..195b44183ee6 100644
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
@@ -1469,6 +1477,55 @@ static int bcm54xx_disable_autonomous_eee(struct phy_device *phydev)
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
+		/* phylib does not reprogram the PHY when cable_test_start()
+		 * fails, undo what the cable test start may have changed:
+		 * BMCR, MII_ADVERTISE and MII_CTRL1000, then auto power-down
+		 * and the forced master mode.
+		 */
+		genphy_config_aneg(phydev);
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
@@ -1498,7 +1555,8 @@ static struct phy_driver broadcom_drivers[] = {
 	PHY_ID_MATCH_MODEL(PHY_ID_BCM54210E),
 	.name		= "Broadcom BCM54210E",
 	/* PHY_GBIT_FEATURES */
-	.flags		= PHY_ALWAYS_CALL_SUSPEND,
+	.flags		= PHY_ALWAYS_CALL_SUSPEND |
+			  PHY_POLL_CABLE_TEST,
 	.get_sset_count	= bcm_phy_get_sset_count,
 	.get_strings	= bcm_phy_get_strings,
 	.get_stats	= bcm54xx_get_stats,
@@ -1513,6 +1571,8 @@ static struct phy_driver broadcom_drivers[] = {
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

