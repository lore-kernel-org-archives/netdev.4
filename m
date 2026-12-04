Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427405;
	b=fYE6y3D6z0jLVfx+/ddOWw+FQUW8+XU0tClmWsz69C7fD2ZFWOY61nYkYFeIn78nbSGS
	 ayTNr0PM+Cla9/YfNBA8L9F4n+uNjmPInWjfk5vOjQk77EapkjzkuFZR4LkBSLYBPbd6n
	 /D1igTZdVkDWpJz9iz+DL8scjVRtVPlfAhleHLIPqE1iJm5lk0m2wUwRbtwGGvEZGfSXB
	 ApV1xPWuCarDAm/eQ+CmCaU9AUzTaVJVZIDVNE4lfZpow0s1F03gp31GZgvFjUt8lqtDU
	 LpvfSKP4vSqqoZ99vuOK5OsgVOjkzHfb5BqkFUkM9qiRHoAPLBqoK+ULMU7PogaJZbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427405;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ilN+5f+QIbMv3Q2AQKssLYsIUtxs/tgClPh90w/WNNM=;
	b=DtNioXUJ/w+Kd8JSS9vTKnj/8VNavIzyqHUK1YfDyMoPBEmqRZxMz6YPgI+a3gPybHn5
	 NnfOHXkKL2Sq2l9db2GtcTA//5VwlYKc65tvhkKLDT2kZbsiLtzShzyRPC2OtuOAISby9
	 gmZBFJX35WbQ+fYiyfMhV3yVyKzmtUbVCKHr7v+8Nni/QzyeLWI3QE9k7wyxRw6yHVNz5
	 ypx4UwVYREY7w2EqaBb8RRdYNWUHOLnV5B1JipC5GUZU4DHqcryjtWY9t3XwvkqsgJN2J
	 ZPtxTFK0HEHv3EtJFElb1NHJ2cTyMycXsasPh9dwUHI33A+T1YndDyvGnAdQxELBxXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F3ghs7X9;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0613C606A6BE
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0613C606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F3ghs7X9
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-33fb4680717so848039eec.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:36:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427404; x=1797032204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilN+5f+QIbMv3Q2AQKssLYsIUtxs/tgClPh90w/WNNM=;
        b=DY6id8+m4ioeV4o8YJSsw7K068zR6RB9paic5kv1k2P89VrV2wx9SCIJ1Rdf0rxqno
         HrX7K6kFg8m3jrH1PaI074caYGOZyYyhQOen4NxQlKINwiLx29aBJjW1dFeAcoPZvm7L
         9tkacbrdUPUKvwnAvTcbgD3B3dPWtJ4pDoS2lXK+s0naJOySBQQPhlMvkeWduM09QgsX
         rhHdPWd1FNrq5v1ov0XgJDpQ80NbWydBvDkYdv+V8QxZ2lBff0Y11lTvbZh06maFrUWA
         YRG02BqdFm4lQQ1Q/yRgNd7weLhnopRyPDbkJoBoMC4CRy+dINTtT3+7J3sthisFrrwv
         sqPA==
X-Gm-Message-State: AB4q+uHei41g2ZS+3dXzc5OXihqc1AZIBvZY+sbhIn3yh1iz430OXA+f
	6vOevElFErHHdru12geDrwhYn6W15B/EzDDx++uyXWXVnDG8urxWhcfXW3VdtEANWAkGLSOzi7s
	EIwCqhLgu9mxyTyt+mN04MQfdcCLGySALgewDkk4xAeR3abZ+Q9g2vaE/aheTtBSCm1RYpIZUQN
	HYiWBF82aOoRpD/DV6HXkN9ByAa55L4U49OjtQ9Yt+x0XmKGC+TM9YFt/Ltgnimus83kTChoLPO
	FNZoqAIuPrQFB+Y
X-Gm-Gg: AZFdTZf5F+rzjf9bdD43oE+fta6NuQiFmi6BNtsqY7uBOVc6SW7r17CX1x7HKDEviUP
	M4qQA4Y0Ty6mnuPzYTayc86IF6AYddDUUH/9hZ+857il/zGWxaZ2B1RQ+Tp6hvzm92T1y9aTOc6
	3WreSGc46jIKYOdPbEnKPwS826306eWicbJwmqGcOPnbymdq/AHPagayC0uzV9yw5Yl8wISIAKK
	jrZZFI5hz/LQdLR3GKXTwBE3S4eETvI5pysa3Rf5fzaKD8DASVflmrcmWoy7P3pj949nni28/Mu
	SYg3+lQgJMbXi7fG2Oc6uxsEPZU28v6aE0U8Om4MketsEC4BSBh786+tJJMxV/nUSF74QP6cI+c
	NNBjTpY+jT7rLw63Lad/ar/U9MHccug4Pe2HBRa+5MTPMyX+vAHtRZ/2R89WS45M+T+N5mdjY5x
	uG+1I2cYFARM46P1IKqS+Aapt+t2udZg783BM9UNSl
X-Received: by 2002:a05:693c:63d4:b0:386:e392:5031 with SMTP id 5a478bee46e88-387520db8fcmr3036923eec.14.1796427403845;
        Fri, 04 Dec 2026 15:36:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521735ffsm601735eec.6.2026.12.04.15.36.43
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:36:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so158067485a.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796427402; x=1797032202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ilN+5f+QIbMv3Q2AQKssLYsIUtxs/tgClPh90w/WNNM=;
        b=F3ghs7X9MgeTOFBESivzIziRqs5my3X5fh8mIO1HSCsFUmtUTYGBw1vc1UdqhmWbxi
         n7u5mjtiiH6tEughv6s3dqTOUILb8dJfJERJ6JLKsLtsCi/Dbbe+CM0r7RrYDNSknNHo
         q/W6zfxjk53PdyT9eeLJyOy4IwLRni5zg1RV8=
X-Received: by 2002:a05:620a:2790:b0:94a:8bf:19a8 with SMTP id af79cd13be357-94a82bdcffemr566357285a.53.1796427402525;
        Fri, 04 Dec 2026 15:36:42 -0800 (PST)
X-Received: by 2002:a05:620a:2790:b0:94a:8bf:19a8 with SMTP id af79cd13be357-94a82bdcffemr566353985a.53.1796427401980;
        Fri, 04 Dec 2026 15:36:41 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm341803785a.31.2026.12.04.15.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:36:41 -0800 (PST)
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
Subject: [PATCH net-next v2 2/4] net: phy: broadcom: Implement cable test initialization for BCM54210E
Date: Fri,  4 Dec 2026 15:36:31 -0800
Message-ID: <20261204233633.3790143-3-florian.fainelli@broadcom.com>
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

Load the vendor ECD parameters before starting a cable test on the
BCM54210E. The sequence was verified on a Raspberry Pi 4B with this
PHY. Match the BCM54210E model in the shared start helper so the
BCM54140 continues to use its existing start sequence.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Co-developed-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 drivers/net/phy/bcm-phy-lib.c | 156 ++++++++++++++++++++++++++++++++++
 1 file changed, 156 insertions(+)

diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
index 4911dc8210cd..1a170faf05ae 100644
--- a/drivers/net/phy/bcm-phy-lib.c
+++ b/drivers/net/phy/bcm-phy-lib.c
@@ -657,6 +657,156 @@ static int __bcm_phy_enable_legacy_access(struct phy_device *phydev)
 				   BCM54XX_ACCESS_MODE_LEGACY_EN);
 }
 
+struct __bcm_phy_regs {
+	u16 reg;
+	u16 val;
+};
+
+/* Load the ECD page and clear the staging registers afterwards.
+ * The enable mask requires regs[] to list consecutive offsets from 0xe0.
+ */
+static int _bcm_phy_load_values(struct phy_device *phydev,
+				const struct __bcm_phy_regs *regs,
+				size_t num_regs,
+				u16 page_num)
+{
+	unsigned int i;
+	int ret;
+
+	/* Load the registers into the expansion E* registers */
+	for (i = 0; i < num_regs; i++) {
+		ret = __bcm_phy_write_exp(phydev, MII_BCM54XX_EXP_SEL_ER +
+					  regs[i].reg, regs[i].val);
+		if (ret < 0)
+			return ret;
+	}
+
+	/* Set the page number and the E* register enable mask */
+	ret = __bcm_phy_write_exp(phydev, MII_BCM54XX_EXP_SEL_ER + 0xef,
+				  page_num << 14 | GENMASK(num_regs - 1, 0));
+	if (ret < 0)
+		return ret;
+
+	/* Write strobe 1 */
+	ret = __bcm_phy_write_exp(phydev, MII_BCM54XX_EXP_SEL_ER + 0xcd,
+				  0x1000);
+	if (ret < 0)
+		return ret;
+
+	/* Write strobe 0 */
+	ret = __bcm_phy_write_exp(phydev, MII_BCM54XX_EXP_SEL_ER + 0xcd, 0);
+	if (ret < 0)
+		return ret;
+
+	/* Restore expansion E* register values */
+	for (i = 0; i < num_regs; i++) {
+		ret = __bcm_phy_write_exp(phydev, MII_BCM54XX_EXP_SEL_ER +
+					  regs[i].reg, 0);
+		if (ret < 0)
+			return ret;
+	}
+
+	/* And restore 0xEF register */
+	return __bcm_phy_write_exp(phydev, MII_BCM54XX_EXP_SEL_ER + 0xef, 0);
+}
+
+/* Must be called with the MDIO bus lock held and legacy expansion register
+ * access enabled.
+ */
+static int __bcm_phy_cable_test_init(struct phy_device *phydev)
+{
+	static const struct __bcm_phy_regs init_regs[] = {
+		{ 0xc7, 0xA01A },
+		{ 0xc8, 0x0300 },
+		{ 0xc9, 0x00EF },
+		{ 0xcb, 0x1304 },
+		{ 0xcc, 0x0180 },
+		{ 0xce, 0x4000 },
+		{ 0xcf, 0x3000 },
+	};
+	static const struct __bcm_phy_regs page1_init_regs[] = {
+		/* Page 1 */
+		{ 0xe0, 0x0119 },
+		{ 0xe1, 0x0202 },
+		{ 0xe2, 0x000F },
+		{ 0xe3, 0x5000 },
+		{ 0xe4, 0x738E },
+		{ 0xe5, 0x1000 },
+		{ 0xe6, 0x1000 },
+		{ 0xe7, 0xAA00 },
+	};
+	static const struct __bcm_phy_regs page2_init_regs[] = {
+		/* page 2 */
+		{ 0xe0, 0x0B00 },
+		{ 0xe1, 0x313D },
+		{ 0xe2, 0x007C },
+	};
+	static const struct __bcm_phy_regs page0_init_regs[] = {
+		/* page 0 */
+		{ 0xe0, 0x0001 },
+		{ 0xe1, 0x0540 },
+		{ 0xe2, 0x0E40 },
+		{ 0xe3, 0x0841 },
+		{ 0xe4, 0x1344 },
+		{ 0xe8, 0x8760 },
+		{ 0xe9, 0x4B33 },
+		{ 0xea, 0x0400 },
+	};
+	unsigned int i;
+	int ret;
+
+	/* Disable ECD to load parameters. Note that the reference sequence
+	 * soft-resets the PHY first, but that is only needed for the Broadcom
+	 * DVT process and would discard the configuration done at
+	 * config_init() time.
+	 */
+	ret = __bcm_phy_write_exp(phydev, BCM54XX_EXP_ECD_CTRL, 0);
+	if (ret < 0)
+		return ret;
+
+	/* Prepare for loading value */
+	for (i = 0; i < ARRAY_SIZE(init_regs); i++) {
+		ret = __bcm_phy_write_exp(phydev, MII_BCM54XX_EXP_SEL_ER +
+					  init_regs[i].reg,
+					  init_regs[i].val);
+		if (ret < 0)
+			return ret;
+	}
+
+	/* Load page 1 values */
+	ret = _bcm_phy_load_values(phydev, page1_init_regs,
+				   ARRAY_SIZE(page1_init_regs), 1);
+	if (ret < 0)
+		return ret;
+
+	/* Load page 2 values */
+	ret = _bcm_phy_load_values(phydev, page2_init_regs,
+				   ARRAY_SIZE(page2_init_regs), 2);
+	if (ret < 0)
+		return ret;
+
+	/* Load the page 0 values */
+	for (i = 0; i < ARRAY_SIZE(page0_init_regs); i++) {
+		ret = __bcm_phy_write_exp(phydev, MII_BCM54XX_EXP_SEL_ER +
+					  page0_init_regs[i].reg,
+					  page0_init_regs[i].val);
+		if (ret < 0)
+			return ret;
+	}
+
+	/* Finish loading */
+	ret = __bcm_phy_write_exp(phydev, MII_BCM54XX_EXP_SEL_ER + 0xcd, 0xd0);
+	if (ret < 0)
+		return ret;
+
+	/* Dummy read to flush the ECD register */
+	ret = __bcm_phy_read_exp(phydev, BCM54XX_EXP_ECD_CTRL);
+	if (ret < 0)
+		return ret;
+
+	return __bcm_phy_write_exp(phydev, BCM54XX_EXP_ECD_CTRL, 0);
+}
+
 static int _bcm_phy_cable_test_start(struct phy_device *phydev, bool is_rdb)
 {
 	u16 mask, set;
@@ -676,6 +826,12 @@ static int _bcm_phy_cable_test_start(struct phy_device *phydev, bool is_rdb)
 			goto out;
 	}
 
+	if (phy_id_compare_model(phydev->phy_id, PHY_ID_BCM54210E)) {
+		ret = __bcm_phy_cable_test_init(phydev);
+		if (ret < 0)
+			goto out;
+	}
+
 	mask = BCM54XX_ECD_CTRL_CROSS_SHORT_DIS | BCM54XX_ECD_CTRL_UNIT_MASK;
 	set = BCM54XX_ECD_CTRL_RUN | BCM54XX_ECD_CTRL_BREAK_LINK |
 	      FIELD_PREP(BCM54XX_ECD_CTRL_UNIT_MASK,
-- 
2.56.1

