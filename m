Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258908;
	b=tzTS3dsm1MUGAZg6iu7EmGPOl7prdXlms4UQvjHpsCG4sV/Cs9Uw72XykrKgMOet/um+
	 bUt0+ipaNt1ULYG4ABrqkdkA42khGSGR0bLKoUbppZTNhe/a7LBiKr22cQifAXVS/DVeL
	 Q1jhe/Zd02UXkdBgNCmHsVulj/KYFrclZE6jQQ8eBskQk0EY6qGmYmWBG2/DuYbZs9x4s
	 QwnLoScPgM4ht5ggOiksWCxkvOGvrJimaipfAu8c2CsXW6eZHQVCZz8KYi3HOOTLgRAbv
	 L++xmWtPwhs6hzR3E53EnaFdLBx1suaBxoSfAFHSJifvibfKsH2/zp0tNfUcYbXr6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258908;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/l/GPqtBzTa6si8GDivNz4aWibxeVN7qHr1yYD8Ng8U=;
	b=iqGnvotN0pgSj0dFfshsLg6h17+Qssh+1EcEdFZJvXnMA66HFYH+RwEUOyjPsFoxyjXp
	 sxV3sx0o/ymItU+Z1JNByr4KOh4VQWxt7m26Ca2yHZkFIjHf2PPUanuMJjxk/4u19ivib
	 Pcumd7XmZzGLr6Xy3NORz06htoSiWVzWPhA8bkAAOuw3tTi1bHE3cqpr3bRBqFrFA099h
	 5X76O2m0Dmx/wESSqWW494I3GdHdf7pX70Arn8J5ZmTqSYyCZ0Y/9TCu97WHag9pCwrnC
	 doqQyWHE/oGeeLZ4FPMeSGdiiOFgfIc/jH/Hi4TjYAO9D+gr0TYYnTKYqYtJaHgr2IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BWSTt2mx;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CD2606A339
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CD2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BWSTt2mx
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38431138772so18680979eec.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:48:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258907; x=1796863707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/l/GPqtBzTa6si8GDivNz4aWibxeVN7qHr1yYD8Ng8U=;
        b=mjFdOLWG5hDtfnY8/gQomNB0TZwFRTG7h9DIG1zdInyem6cRLJgojAugQHOwN5iz+q
         nuwehrz9HxvCq8Ku8riEZ9fNont/A1Eclkhj5Ym682N+WGI1gfyKt+/4helZ6FdvD+QD
         /yx3pB68t9hlA4iUEVKJx3/u5B6v9o51R9RV+pCxV5fVzK+OEADgougSJDPylT/QZxob
         8tRWPlH5FWAY6a5B/oRJGwAN7i8iVvXJGSseG5DQPV/M6DjpjG4TdtUlBn8+kRQO9nAS
         oJJxcUTJcSCWLKjNezipF+9343VvFCUqO8WEUUEpgbg50kBeondtL4/+GXHzzhy92Keh
         Ts+g==
X-Gm-Message-State: APuU4Z9DQPtixx20y1V+oHbQecfkwLGSU31aeQJ7xHRuG2bc5GX2tdhE
	ayMPQ6yo5ttGrZJz1LtagMQ/f5o0Jl02lxAMqg9FrjE3F6BnWIasxo1IwATLoAOTpXbescxTVAI
	08fUJMo+09rNoOy/v4XmTZJVHKcszyK025PRuGNiF6nU4BOcphVt3lZ9kuv6MKVHKMC12z44JDW
	4QXr54d+dEkdv7KYj7PRq026K5MpC3gWlKEbUYzLg9uOBETwpnmCtxSgTe10U3i++ZhTxCtdZbo
	bD8AxIvRW8IQd06
X-Gm-Gg: AZFdTZf9SN8cIeDv7BQrjikcZQo80eYnPRK+RQZ1i/snizb0LEVNVELwV96nChlTtrL
	YIqDkQ9xt4BORvxFUMW/E0t/cToJZLPZPvw7h2iiXv9Y3Y6S7BQuyPY/9xDK4VVrLLPabMCSZDn
	BoQO1SyTRT46TDJFUZobo+O+g8T/g7pJv9di4oIK9sqqcNUI6fZf2RZJ6tmHMpln+xsBqTPBUlo
	Bg0MBeg2EXH7L6Lf40Ex9230X5Olb3oyXNyVNayzy6B0Yuv3aEcUB+bGncZLgTt0jdnY0GPugJP
	Jo36ca0kPcOxXp63f0hQlXHtE06lZoIfwzQxCrm585oOtAf09YPajyXmS5BNApcyPOGT8UcM15G
	2Q6HXrO9FhJC/Qd1IhX6SZBaYZsgsrr9sUeX9jJvr83KylQhlbx05K/4qU5a/EP4tu5TTE0SFBT
	++LqDFAZzpuFgx++gzsIxBTqwu63PuxfWfyIPrL4Rqoo4=
X-Received: by 2002:a05:7300:ce8f:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38570b336f4mr37686442eec.23.1796258906477;
        Wed, 02 Dec 2026 16:48:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385677c0c07sm7258777eec.19.2026.12.02.16.48.25
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:48:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0651873abso110394785ad.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 16:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796258905; x=1796863705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/l/GPqtBzTa6si8GDivNz4aWibxeVN7qHr1yYD8Ng8U=;
        b=BWSTt2mxqWuh0Y7WNfHeD0fNcfqOvAcP61qsmeKL2uW0HerQr1oAl0FDNE5a5yLbGU
         LVbsNbnl1Am1ODUXe0UKSZFkAWV4WRBFIAxPilFB2hbdU+iMTBTRcWU0NKxp1p4ahHMF
         fZ/HP25HbhcWAAGeDjxn35XPm1erqW4ohofzc=
X-Received: by 2002:a17:902:e811:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f03f201151mr381678175ad.31.1796258904553;
        Wed, 02 Dec 2026 16:48:24 -0800 (PST)
X-Received: by 2002:a17:902:e811:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f03f201151mr381677895ad.31.1796258904024;
        Wed, 02 Dec 2026 16:48:24 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04ed9620esm206579735ad.26.2026.12.02.16.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:48:23 -0800 (PST)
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
Subject: [PATCH net-next 1/3] net: phy: broadcom: Implement cable test initialization
Date: Wed,  2 Dec 2026 16:48:00 -0800
Message-ID: <20261203004802.85707-2-florian.fainelli@broadcom.com>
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

In order to utilize the Enhanced Cable Diagnostics (ECD) feature of a
number of PHYs, we need to perform an initialization that will load the
PHY with a set of pre-defined values.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Co-developed-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 drivers/net/phy/bcm-phy-lib.c | 198 +++++++++++++++++++++++++++++-----
 include/linux/brcmphy.h       |   1 +
 2 files changed, 172 insertions(+), 27 deletions(-)

diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
index b64beade8dd9..9571928db029 100644
--- a/drivers/net/phy/bcm-phy-lib.c
+++ b/drivers/net/phy/bcm-phy-lib.c
@@ -657,6 +657,154 @@ static int __bcm_phy_enable_legacy_access(struct phy_device *phydev)
 				   BCM54XX_ACCESS_MODE_LEGACY_EN);
 }
 
+struct __bcm_phy_regs {
+	u16 reg;
+	u16 val;
+};
+
+/* Load values from an array of registers and then restores those registers back to 0 */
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
+	/* Specify the number of E* registers to write and the page number */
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
@@ -676,6 +824,10 @@ static int _bcm_phy_cable_test_start(struct phy_device *phydev, bool is_rdb)
 			goto out;
 	}
 
+	ret = __bcm_phy_cable_test_init(phydev);
+	if (ret < 0)
+		goto out;
+
 	mask = BCM54XX_ECD_CTRL_CROSS_SHORT_DIS | BCM54XX_ECD_CTRL_UNIT_MASK;
 	set = BCM54XX_ECD_CTRL_RUN | BCM54XX_ECD_CTRL_BREAK_LINK |
 	      FIELD_PREP(BCM54XX_ECD_CTRL_UNIT_MASK,
@@ -722,21 +874,26 @@ static bool bcm_phy_distance_valid(int result)
 	return false;
 }
 
-static int bcm_phy_report_length(struct phy_device *phydev, int pair)
+static void bcm_phy_cable_test_report_pair(struct phy_device *phydev, u8 pair,
+					   int fault)
 {
-	int val;
+	int code = bcm_phy_cable_test_report_trans(fault);
+	int len = -ENODATA;
 
-	val = __bcm_phy_read_exp(phydev,
-				 BCM54XX_EXP_ECD_PAIR_A_LENGTH_RESULTS + pair);
-	if (val < 0)
-		return val;
+	if (bcm_phy_distance_valid(fault))
+		len = __bcm_phy_read_exp(phydev,
+					 BCM54XX_EXP_ECD_PAIR_A_LENGTH_RESULTS +
+					 pair);
 
-	if (val == BCM54XX_ECD_LENGTH_RESULTS_INVALID)
-		return 0;
+	/* The fault type is not valid either when the engine failed */
+	if (len == BCM54XX_ECD_LENGTH_RESULTS_FAILED)
+		code = ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
 
-	ethnl_cable_test_fault_length(phydev, pair, val);
+	ethnl_cable_test_result(phydev, pair, code);
 
-	return 0;
+	if (len >= 0 && len != BCM54XX_ECD_LENGTH_RESULTS_INVALID &&
+	    len != BCM54XX_ECD_LENGTH_RESULTS_FAILED)
+		ethnl_cable_test_fault_length(phydev, pair, len);
 }
 
 static int _bcm_phy_cable_test_get_status(struct phy_device *phydev,
@@ -772,23 +929,10 @@ static int _bcm_phy_cable_test_get_status(struct phy_device *phydev,
 	pair_c = FIELD_GET(BCM54XX_ECD_FAULT_TYPE_PAIR_C_MASK, ret);
 	pair_d = FIELD_GET(BCM54XX_ECD_FAULT_TYPE_PAIR_D_MASK, ret);
 
-	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_A,
-				bcm_phy_cable_test_report_trans(pair_a));
-	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_B,
-				bcm_phy_cable_test_report_trans(pair_b));
-	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_C,
-				bcm_phy_cable_test_report_trans(pair_c));
-	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_D,
-				bcm_phy_cable_test_report_trans(pair_d));
-
-	if (bcm_phy_distance_valid(pair_a))
-		bcm_phy_report_length(phydev, 0);
-	if (bcm_phy_distance_valid(pair_b))
-		bcm_phy_report_length(phydev, 1);
-	if (bcm_phy_distance_valid(pair_c))
-		bcm_phy_report_length(phydev, 2);
-	if (bcm_phy_distance_valid(pair_d))
-		bcm_phy_report_length(phydev, 3);
+	bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_A, pair_a);
+	bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_B, pair_b);
+	bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_C, pair_c);
+	bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_D, pair_d);
 
 	ret = 0;
 	*finished = true;
diff --git a/include/linux/brcmphy.h b/include/linux/brcmphy.h
index 174687c4c80a..e90b0f7fc7b8 100644
--- a/include/linux/brcmphy.h
+++ b/include/linux/brcmphy.h
@@ -527,5 +527,6 @@
 #define BCM54XX_RDB_ECD_PAIR_D_LENGTH_RESULTS	0x2a5
 #define BCM54XX_EXP_ECD_PAIR_D_LENGTH_RESULTS	(MII_BCM54XX_EXP_SEL_ER + 0xc5)
 #define BCM54XX_ECD_LENGTH_RESULTS_INVALID	0xffff
+#define BCM54XX_ECD_LENGTH_RESULTS_FAILED	0x47ae	/* saturated, ECD failure */
 
 #endif /* _LINUX_BRCMPHY_H */
-- 
2.53.0

