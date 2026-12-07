Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672814;
	b=U0D3PIKAS7mCvonr60xmhPdnRnAp2tKJYCgZ62cSygwHeR8PaiHVsg1CjWpOpH3X1ePB
	 gqy7O2NGMttEajIXM/4855o7tbo6ZkdMrlimEnta9pcnkOsP1PheZ6ztfXLfPYXB4DKXN
	 8VYdb1Kcje+1ocJspQDWgDqZv4FaGJa8Pxw+XUUFGhZb24TCy1j0X/1XlQffBtnm5mORA
	 8fCk4KjMbjbuGkJoQ5DZLLv2l9BF09IIOO3DyuJfQgJPgGYVgtzq+QNpYYM9COP7Zzd1Q
	 rfYi6VEfhwxO+ft6EiDN/Xobm0FcN9cGiVZMGlSxNM4yXDu1johdvITB8rvAcjiwg2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672814;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=VwNg61BvP1aoYFhh2/WrwcAsqx1kAqTI1IOJlGZzdPw=;
	b=o/TuWaO5Gin8wuBlKWoCnGGZO0/C3INbal4mFIxK0bhB46qiVYwVzKr5DD7GvczD6Y0h
	 ZxEVd1RITNCeU9OoIz4hRNUGu+B8/uHJE6lmzT2wVpBJtcbG1iAT3p4Jw2gEdoR47JuLY
	 yL4aW6jEVzYmnmZV+xQRuqSUeJK8IvX4IE7ll6YxRVrZA62weLfai5kQ8iK5O+rbmbTlp
	 rvo0ZWrUgBRotuQ+hPe9d9TFqAluVY5znj4muwBUU2nSMS1DdHSW9fDRo5rwaP3CMGDDd
	 dftRPe2nk7ZVmEnT9nF1Aqf1a6MT9bMiZNppFl+sTUaEhdjaMYQ+mcfmJNkWr/mfxLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VVdsczRE;
	arc=none smtp.remote-ip=209.85.222.227
Received: from mail-qk1-f227.google.com (mail-qk1-f227.google.com [209.85.222.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1192A606A336
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1192A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VVdsczRE
Received: by mail-qk1-f227.google.com with SMTP id af79cd13be357-94961ed97bcso5730885a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672813; x=1797277613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VwNg61BvP1aoYFhh2/WrwcAsqx1kAqTI1IOJlGZzdPw=;
        b=x/RwIpeDtNdgQlsUPLk6rwfvDmQMcFIst4vv79H7KBwHP7kmBT+lQQjCHZfprRB21H
         JarDAibM/4ggDermFfiSVVDelW3lOo32EsBeBp/p79xEtfM+CH9su9SA74BXqBlqi7I9
         TwyGmq9Yu6r2+pUw8hfvlvkjZDwR30PDKVvqHo/XRdhoIQO7Ga6zicW5zkRVX1pknR/Y
         YQsM0GvfHAXcqs9K0lTQt41FNjGJ7bY1OD+1ePPG8apBUfEIJYcxiMRGvB94aSwmqJop
         aLBZhHZ/PH9QumyWR3Bk+Qjo7pa7VbMrzBWUtPRsA2ZgXTyJYMpZNY4nht8ErhJ3cDLN
         stQg==
X-Gm-Message-State: APuU4Z+oPnJ4cS1brzY35xRv5wTwj5IW2bhbHeDTK1KI8VnNG/0dggMm
	nDMuF8BCAjZcQkGjq0Ff4mOBm35M12KungIuV7UnXuF8sONPVbR74rNRrYcqX5TuXyMw6im9mpV
	dFJZr7CUPSSt/++nG0iHb33q4rsgI/aApsgNfqWONIuFYLEUbgleHlUafKzyBa18/QDUWJzAGsh
	68g13uNG2j++qTg2jqsFSVMQJCXEzyx2JWmWkw6fVAdc9wlZujqlPTV40p7jZHYzTUjROYvV7QU
	w5DFEKDZd50vdu0
X-Gm-Gg: AZFdTZfq+6A/9PxWqWGahFywovfI1d7hYw/0HXnIZt5Tnyikb0n4f04ULNMkQ2Q4MDx
	2C0Cz7CHYoDL0INfp8LD2dMyHBlDIOe3Box7o4PfarifztsvDC4ALVuxQfNs6k2s9k7ror5O2Ef
	d6QgP++7It/c1kT7lsg8eNQJuBCE3uTn+s4wIKN3mLKSSMXevrstOXgnZLkvj8zTn8BdSwkkMf2
	JZyW1OvJi8/DVLLonzOcBC8NTCA/InO5dc99TWuBC0dOhCm8nrxGmNthCFpmm+F6e2mD5DqK/d/
	TcHOmjd0i2AvxXIA7z3YPPz5RUYLEcJbsH2zRPvKoZKaf/qBTGs75UJMa1GPNrcBv8z5e96X6hl
	yE5bdUeBFY2eX/nnwylnwFS31qfmpLYYbK8NwFaWbY4yFwXLB4MLJHRYZVrmhyaUfXLi4QhaYqP
	/fEn4VPksmJnLPN69eDCM89OHIf6DlrMQ86cjfT72N
X-Received: by 2002:a05:620a:459e:b0:93f:2ae1:ea06 with SMTP id af79cd13be357-94a827ef658mr1810140285a.44.1796672812930;
        Mon, 07 Dec 2026 11:46:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94a7e63cbfbsm85174085a.2.2026.12.07.11.46.52
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:46:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f0e191so69850c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796672812; x=1797277612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VwNg61BvP1aoYFhh2/WrwcAsqx1kAqTI1IOJlGZzdPw=;
        b=VVdsczRE6SQtly5MEUC/wR6xApYMRAPh0jYHHstZLaqmM80JtU0ow+KJARfn5XHzhh
         IvcV33al6dBxHkY3a+aOIS8qPOFUhzK91tD9coBXgbywb2AtdR6TyWgNrt+66Q+muFW9
         JJHtCnSqDMlkT0+WVtyMqOAAQAq9XKYGpduYo=
X-Received: by 2002:a05:701b:4213:20b0:185:8c9f:de82 with SMTP id a92af1059eb24-1b5d72696ffmr10615601c88.33.1796672811631;
        Mon, 07 Dec 2026 11:46:51 -0800 (PST)
X-Received: by 2002:a05:701b:4213:20b0:185:8c9f:de82 with SMTP id a92af1059eb24-1b5d72696ffmr10615558c88.33.1796672810779;
        Mon, 07 Dec 2026 11:46:50 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38046662c88.1.2026.12.07.11.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:46:49 -0800 (PST)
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
Subject: [PATCH net-next v3 2/5] net: phy: broadcom: Implement cable test initialization for BCM54210E
Date: Mon,  7 Dec 2026 11:46:37 -0800
Message-ID: <20261207194640.1454021-3-florian.fainelli@broadcom.com>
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
index 94b9ef6e7f53..27e89784612b 100644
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

