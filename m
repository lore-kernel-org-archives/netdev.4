Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528952;
	b=jG2DswFtEVEtdQnlKTtGrYk9Et+nAguUqsS9KW31bZQsfFcGFXY1nHSPqIfbLBNx53s4
	 LQLqXEorsVXIdNonMxvp57HZUocKFCrb8d0KcDNtY7znavLTW+vqINUePzDSYtq/3Bi1K
	 ws7/+iZSBdr4ozjL3xmYWIum4/U6i9sUamT4YX+cDwA74OpmTLR9jJ0ovilEpvUB3GKKe
	 lPs0IyN4BKdfEXXK3AOqDPI3WJt2lEbQGTzbAQfUJUF8+P7jdy4hAsCBcRxu0Iur7kuFE
	 6wjlz1LlAPpkK6bulNApzhCmtmZ2YuDxkWHzn/RPCv86P0/tF3pJfZUGeQo3dyBaYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528952;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=TpZGXChtE5YRuAYdrPUeT8zLowpPXAi3sjp3HPCxH8s=;
	b=pPHdIzO90TgmEyVWiDL7s5WcYaYIXo5/tVVyJR4C0rOrGBdwlny9yyU5WjeNW/MEeTid
	 93mRYDuWsBYznQnUnBVOmfCs2AKKfCj9lQ5n0Aukk2J7A6PM382u+H+CEzF1nuSH9mxQG
	 ishvUuOi4BUoJpHLre7IzVNLXofImQnZCODtVuWWISrOm/oIgGdNsTquTO0xx2mjWH4zu
	 rW7OHCMwVE0XDbj18SDAKoeCtVXaKCd9DbHoBL/LGFzc0OPM61MaLgwX/fgC313zxEB8E
	 S3ub5IcaDC9CFUaZQJlxnPZzPTtEsE6+tAlpFVHS+RuPd2Ir/E5Z0sXGmEw/CvyQuGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VTR8OHFV;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725B7606A336
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725B7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VTR8OHFV
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so825088a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528952; x=1798133752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpZGXChtE5YRuAYdrPUeT8zLowpPXAi3sjp3HPCxH8s=;
        b=NeCtl7xR8y11mPPhsdQ6Np0jgLfR1r97Ap+xHHa+vW1yL0vfZX/i5/P4CVADfSU7jg
         wNrk8wdlwT1CIgAdlW0fXREGHwNfZZOMfUFtW4HJNbcOfabow8VRI5PoVD4KW9ecR0aT
         oA4UWW1YMuBc1aCbbVW0Mj4Qz2VYBeKyJV/r/7IwZQD0RGYLBURB9eAOStJyCMvZ77GY
         OvvbT25y54z4h770LXlgmpSKVSdFINbkSKe2b8BO/QeGdVGxZMzuUdetIiha6Gw699gY
         EpYjr/4+DO+R4IMhj2eR78a2SA9juhmf9bqtXxeI0UeLeX8MJvKFzOAzgvXtU9NQ1xZj
         t8gw==
X-Gm-Message-State: AB4q+uFYPQwKOnJEkvdWa3fM9cRW7EfvVBrl2b+u3ncOhcBx8HtiYdy0
	ubiVPA2JULwlPWYwqwU3g8WGxs1pwnX0siSHqS+NUvekXABKCooai84gs3JtjEwP28Kq6Vnl4fR
	STZYtOFNXnKXhTI3B7I1LBfoefmO2DI9paTTUd2+8JbDW70YxLpuKw+NAtzUrJ21GBt3bSNrosC
	UNixukAQOvQQeM9zKieLTLfYWDgJIjXghrUKRPLUCqqSEvetVZrxYxQvUQ6TKkQksoAusWcYS6H
	RArnPMqtvpW8yrI
X-Gm-Gg: AZFdTZcUfeIoA47pY2nFicTPAfY22n22ZBFXos68xCtGJ+ZMYadN5xc2lwfcdwixDGI
	fdFTBGi8yubgmjPlj4+oB9t7GD+eMBNk4ZYMLcO8jlpFIz2v8UTvW2yhgDgQVmN9XmQtwI7WmC5
	bS0/AchNeppQkrfHye6whx/td4SlQnXoboxeiudvljrFxfnEy5PT3dbF52gFvuA6bkZRivtjti2
	vvUYGKEmr4CExfsktDekr5fVMO9tlwhdtrs0hkZI1SPBYx4ugqpN7Xa+pT5uaJA1mqbU2Equq+h
	0l6UZ2e3cwYdCdYDhkoErMXVfdqf/ZHSut/kqN4gIEUe04+9G8K0K05xkdiyjoJN/9cL4+vA38m
	FU7jT034vee5I4LMZqDVPG+e+AVa7hi17gAtXW7KzxrCxcwMQMT0oDb1AgJB3QfCAoZyVNKwzj9
	rMOvOjP7ZeyaW7f4Nfmi9U5w9Z2NQ5WZHXIv/wqIQETNelJafF
X-Received: by 2002:a17:90b:5144:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b970171355mr1427721a91.27.1797528951651;
        Thu, 17 Dec 2026 09:35:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9350dad09sm3767849a91.8.2026.12.17.09.35.50
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:35:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a7d1cfb4eso193476eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797528949; x=1798133749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TpZGXChtE5YRuAYdrPUeT8zLowpPXAi3sjp3HPCxH8s=;
        b=VTR8OHFV+2FiP+kwl+Dsxb09X4irHKxoourv2lZYO3by9Jd3ZwQGnxkd0mPpG5KcLe
         9HOoUq4jnkOCvzbd0f7haV55avP4mRX+honGyHo97ZFpJyOx7TwMzf4JLxVTbotJ+4np
         glBKVOdXTFreYe7ZeCLEGD57cVhSf9TgPOj74=
X-Received: by 2002:a05:7300:f3c8:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-38a655ae51cmr3829073eec.0.1797528948961;
        Thu, 17 Dec 2026 09:35:48 -0800 (PST)
X-Received: by 2002:a05:7300:f3c8:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-38a655ae51cmr3829016eec.0.1797528948183;
        Thu, 17 Dec 2026 09:35:48 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm23691810eec.24.2026.12.17.09.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:47 -0800 (PST)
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
Subject: [PATCH net-next v5 2/7] net: phy: broadcom: Implement cable test initialization for BCM54210E
Date: Thu, 17 Dec 2026 09:35:20 -0800
Message-ID: <20261217173525.2300801-3-florian.fainelli@broadcom.com>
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

Load the vendor ECD parameters before starting a cable test on the
BCM54210E. The sequence was verified on a Raspberry Pi 4B with this
PHY. Match the BCM54210E model in the shared start helper so the
BCM54140 continues to use its existing start sequence.

Co-developed-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/bcm-phy-lib.c | 156 ++++++++++++++++++++++++++++++++++
 1 file changed, 156 insertions(+)

diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
index 28f7d4cb8591..4daafe246794 100644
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
+	/* Clear expansion E* staging registers */
+	for (i = 0; i < num_regs; i++) {
+		ret = __bcm_phy_write_exp(phydev, MII_BCM54XX_EXP_SEL_ER +
+					  regs[i].reg, 0);
+		if (ret < 0)
+			return ret;
+	}
+
+	/* And clear the 0xEF register */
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

