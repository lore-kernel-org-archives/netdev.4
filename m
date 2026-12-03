Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258910;
	b=AOPRKMqBWETZDInb7U+y/oLjpmUolgdOXDdFB8U4JfLitgUKfndkn6F9BeEarW7JKJcz
	 vFOmJer1SAC8FOds8JC0Jp0xzTvpDVuQ5YRMtm6nJ4cdwYSX2X/plHJVgpDUIeXZHtFRw
	 POkIRQnLkJHgLA/WaUFXl0+k42tORVJZQMNr15E/sr8Oz7IGGUw6UgqzQ2yYtKKrTRfLI
	 a9eXcavTAaBF/72tTIZGZrB4IVeapE6I5ZphHgs0mjMAXvTUwXZeRUI08r3CJiTffnbRQ
	 ERDvkfMRl3ifvb+BmUGbQexBzoheUYo5B8yJEOK3cP8BXMTw/GBw9bmYu95K6vqlswA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258910;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=TkjlzdvI6tW5NXUb3mTBdD7rNdU0Rw3ChPGCyr890Go=;
	b=AWx7VoEmwIrvQAd1TvfeDOk1y2cMj1NGtZhm5Ylv15DwhTxYJ5tFP5N/iBFXhV9FG9Uu
	 RPavK/p6x4kZzqK7OruHsolXfQGxDV6qOD+YWQ3o5gtkwAUieKZY+jvpOX7vvgXRWibLI
	 tHg1rm0EB+da/gkQM1nG52QJPpNF5oQeTVGMjfnylY7YfjZhRNzxRihAre+BrVDusemFe
	 jPTZT222dtmgU3G0HUdxJ8jUZ0+fl5h0f57LrGhvSfsVyyrQraatFgs8Y39JAIfN7dhhT
	 DZrsTo2lQPRTXMj6FIN5Mf5Fil78Z43QpeU61JDL5ITsP+a5NH+mjmLIoat6jw5cJDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WSH1V0XU;
	arc=none smtp.remote-ip=209.85.160.228
Received: from mail-qt1-f228.google.com (mail-qt1-f228.google.com [209.85.160.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D0B606A332
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D0B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WSH1V0XU
Received: by mail-qt1-f228.google.com with SMTP id d75a77b69052e-5495d549924so143154101cf.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:48:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258908; x=1796863708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TkjlzdvI6tW5NXUb3mTBdD7rNdU0Rw3ChPGCyr890Go=;
        b=G9KBkZgOF5vyNHmOp51c7pbNyhMWad+8neIsjwwUX0nZjwPuU5Lt08XPl9mrda83U7
         N7NKSKzJTb58wGYEbvbS/4vUtUf7daJu2magr1GmT1dlA9XPBV/fcyJ0bhUvDFtWHUuK
         86K910bjiALW09e1G3H0TQTvnU6JbAyPKrbmXnieHv2I7jUSlvVMoV9YsWAh4k8kw7Hr
         b0nxZxY//yrUGTKWTPFFPc/3B/YQ/NVTWV7FO8oJDLH6Nn0zvbpmfHcVijL0dy594P49
         jUV5ShHaZw060/0KO2RaNRFnjG19i/lXPjGkDX1apuMaX+WnIvEt6kux+o5tWnJ3vqch
         2dmA==
X-Gm-Message-State: APuU4Z/TCwPKpzvOfCQGUYfpmN8ESCQswzpdY9yXYzR0sO92jgO4++a2
	chtCdXmPHDPbThpuQjhJenn+q0NIgRCEdgDUn5UZTJYAfYv2OCvCGr2nNGK5mWkGMDrnCokkWZA
	2afqNzfhJT1ZkxEcNFQKrVGhbhwzuHzVFjvTxwyu6RhZud4dvVXv9ggxcoz574pUgnTctUP5PaF
	B2XMQu7/pg7++YDUWBmNUjVTx9ojHRoHKYc9Ejpztef7/STgNKc3020A/mtAty6a604zLH+0F0J
	wTBo+BeYxNGTfWh
X-Gm-Gg: AZFdTZfzqke/0cV+DpddZdlBsdJQv7H9vPne7RBgpSeLkPGeDlhYO61RDl2r9gVn6Pt
	yOVDjM2xxffmZhUvTAMcegoB21EQuOYAommHmUUHKKd3w0jQh3h3x3iHPrnLeeXrizHC7tz4YSn
	J71TED4AERx/A/ny+5SHv7cNGH3GDSG/2ycqNKvYj2e3qjUlQZdbpYbTvEJ+gCeFkif6LIXlB2V
	+hmk7YVDJg8HF4AvVwiJBCBmnYNjT6ItKbbLuQzUQhuswZMRvRsziCOvWQNMTd1sUUyJeDtbnpP
	EO89+NuTjDEjGhF1sAKPzwV9ioSym5WkpmqX9bDGOCFpTQ2b66++dKLyTNXqxd0eJ8Sjw1oSRfy
	xIjRh28oLPfY8HMONcCS5jy1C2+i1NQ/471k2PH+T1RrBR7ZgEKdzFVoBHZliYxoxd064/esTp6
	8nGzAi5vlmgoFXQNvbpSH0MlcYEk06+q4N8eWawqVYPTg=
X-Received: by 2002:a05:620a:319e:b0:94a:552a:bccf with SMTP id af79cd13be357-94a552ac86cmr1527759185a.78.1796258908556;
        Wed, 02 Dec 2026 16:48:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb3a8486sm392987085a.14.2026.12.02.16.48.27
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:48:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so77875105ad.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796258906; x=1796863706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkjlzdvI6tW5NXUb3mTBdD7rNdU0Rw3ChPGCyr890Go=;
        b=WSH1V0XUVGnN/UX0nIcEEs3DXeRkJB0x2gaTwS4RItpcKtmoYssDQU7o8RADmgWrFd
         pa7EC8C0NQk3CXDO3OZ/rRV6huSrGuZRsNqEMVDH5K9F+61AqaqD0QOpgOOlp4CgG4lc
         XmuvhfXv91+VfChZiFXea7b8Do0s0bspo3s+o=
X-Received: by 2002:a17:902:dacb:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f03f271e00mr417043635ad.71.1796258906567;
        Wed, 02 Dec 2026 16:48:26 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f03f271e00mr417043405ad.71.1796258906081;
        Wed, 02 Dec 2026 16:48:26 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04ed9620esm206579735ad.26.2026.12.02.16.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:48:24 -0800 (PST)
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
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next 2/3] net: phy: broadcom: Wire-up cable tests for BCM54210E
Date: Wed,  2 Dec 2026 16:48:01 -0800
Message-ID: <20261203004802.85707-3-florian.fainelli@broadcom.com>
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

Wire up the cable diagnostics now that we have implemented the cable
test feature, this was verified with a Raspberry Pi 4B using a BCM54210E
PHY:

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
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
2.53.0

