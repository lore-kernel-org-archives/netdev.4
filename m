Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528957;
	b=j2PG37d5Vp8ZXLUWfEfQugS2Nv0TALKKyO3LZqqguCjkBNE0w9XtSTzrYhFO5m8AQwhG
	 KLzwup0GGLWtYv+w4Nc8wyQ4ppr8iRqRXO/YsCBtVEcEXqGiEh/gbHCl0GQdsK9LiJvhz
	 4HX5Gi4s5rhTaPWEwmSdX06F5JXH+ey2Da09L9x9eO+J92e3fTDrzdpMSvQE9ZwR4Op9r
	 F4AWWY05BrU974+hGxd4LZ+JW9ddDVh+gnQT5/XtV+JSS8aBH7n3LRWwwUD21dJTk67p/
	 vcpuTJJf1sI10HRJymCk0IhWNP15Lz47SXu34Lgye9BWq5pAOrpUySenAMV+uZf5ogQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528957;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ke3pt7dUghczSQixso2O1duwrZ7OrUp+6QSmF7I2/7k=;
	b=MzC1qI2nL9EdiizvPhC62aBSAOocjgGUH0JrkY7FJr45jqG9bhRP/h3VYijJIzyFSxu2
	 q/a2HG4vCAUIRaOpy8Foo4IVJLKAJteV4Mfq1kECB+iYQ/tNnVRg5mMyIxjGHKR4qqUyI
	 rOqkr89uxvy0ZGj8KY2LSpT6+el2kEuA/ygpiaUjxUNw9tYhM87zbi7JQ4aHpfKF3y5Nb
	 /6BPEY3rXL+7ofvaMwy1IEkp3ipw79w4VIUZ8OB67HqDi44Jq7Ynqg9+KMrlDqpsX4qvZ
	 56N5XVs4xf13viYely11enhGilQU+LavliTIs/FQxb8B1bIgNpJZx8dPOFMjFCfHUcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="N/WnVygD";
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5C9606A683
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5C9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=N/WnVygD
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so507766a12.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528955; x=1798133755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ke3pt7dUghczSQixso2O1duwrZ7OrUp+6QSmF7I2/7k=;
        b=NREqKB8x1L4iRLuMJs6qrKFsVRUPFnEbNb+zxZBw1lSJqneznVUz+dgRwv22VTgqli
         4mzyQB1swnnTQ58mHjm9MjYvnZvMzEadn7G5zbakH2ePaZ3/XNSag7c7Vi54tEUA1xsC
         czee8MOn9XBteYRoweVnTLJ509Zypq75KuDx3Q1EqXTsZZTEREFGQhWKcpyfyGoMAKJi
         9Y3P4j9IJZsTTsjII4UXqBaq4W+wmQXJ+pW1wxFSkDjtw/83Ro2i/69Y3eakmKZFRP3F
         byaoZgoyrqtt71/HOXoQQS2mCgtbwIGg3D+8tSwvYg6xZaQndolbimgJ06HUENNptcI0
         MP4g==
X-Gm-Message-State: AB4q+uEo2H7MWzbedDFFWa08KOQiv3CgDvAta5MsZHHrfXn+vak3U3Oc
	VVsJQ1mY0oYiU5A44vKln5oinSMGAh/nZmaYkDe0U59ipqd4bskvfGkPUeA8uBMad6Hja77O7qL
	WRYp15l6uE0Yi6PWAkCOHlviusGRAIxRufJuCxImXfYZBq5/o/MTIqOXU6kvPl6g1URA1xo0o8W
	eDvLwYeBSc5B+2Fi1U4ZANcx+tq1xq3bkssjK130TP2Dutz5FPRzj5OVyWOQPAERP5Jui6DRTQB
	/D4cW4oIPiJouli
X-Gm-Gg: AZFdTZf2dFqTUAQpcYHzrtg0EJwa13GC2vh+OcbKSFIheqT4Ln6hEx+27emIpQuesgW
	fj+E/cp2gKs79R+p42QDsTM930eKBoBn6kjrmoBzj6pq9s4SFWB0caYWH3iW/tjCf+ay/zPbTDo
	R/coIyAIejpTuf7gSSm0NG2Zte/1s7ehpSgKt++bFYVb3SeG7XUVtDWqDLneyrEbLFpf98I4X/6
	actLPLt39y1ChXUvMotAXE3yovemzGKY2uRx3HDyd17d0ndLdLR5PkCeKReZW4t3HbJk9TzhSR4
	WpFaTNHSSxMaUk4+ngUyGMqxmpK6Tgillv5IYB2N0Kd8pgC4V626qGms67DctxVaAmin9R1BQrR
	cEOrZ2rknfP1Mngw3c1tDdB4NIPAmDAZJkt0VM/yUuKATeM5nBmdB86JMgF0uOs8PxLdE/y7nxl
	lZ/ZXp19e7tsMenIKYxqNmwUBm12BAkORbAGCGPY0+FCvK5XB+4lY=
X-Received: by 2002:a05:6372:45a4:b0:414:1abc:6ea5 with SMTP id adf61e73a8af0-429e5fd57b6mr2759242637.2.1797528955128;
        Thu, 17 Dec 2026 09:35:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 41be03b00d2f7-ce3da58ca80sm46881a12.0.2026.12.17.09.35.54
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:35:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so976918eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797528953; x=1798133753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ke3pt7dUghczSQixso2O1duwrZ7OrUp+6QSmF7I2/7k=;
        b=N/WnVygDkBHocZR2m7BtmPWtKvz3BQHPsd+YK+jdx4AO3DZxMnmD//oCG79RjzGtlw
         IEZh/RHQw1z/SQxTBkRXdEloWUJErASpVEECV5Y1ZlJEo5VQk4GXDOJ1/kxH5VytILJR
         B1u3FYImWrT4j3EkKH7avbyatxsFtFpGwdkuA=
X-Received: by 2002:a05:7301:9c83:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38a725d1853mr3042763eec.17.1797528953045;
        Thu, 17 Dec 2026 09:35:53 -0800 (PST)
X-Received: by 2002:a05:7301:9c83:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38a725d1853mr3042693eec.17.1797528952197;
        Thu, 17 Dec 2026 09:35:52 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm23691810eec.24.2026.12.17.09.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:51 -0800 (PST)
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
Subject: [PATCH net-next v5 4/7] net: phy: broadcom: Wire-up cable tests for BCM54210E
Date: Thu, 17 Dec 2026 09:35:22 -0800
Message-ID: <20261217173525.2300801-5-florian.fainelli@broadcom.com>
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

