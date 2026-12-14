Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292672;
	b=3Tt5DfkUCqsVCwzXSmyrZuUm+RI8tUVzkzG1WJuCi0LxOZ+vAqFOI5TWqsG5RatIKYzx
	 W2EyfG43f0BHmffhEUQ2LpoLT7Z89rdi+ROECqrve6vH/h+eMxYOHQ7Nw/Gsb2jfggLmF
	 dhaRAi2dHC5yPzuI4vlUfphZI+3B/xoq66Ic1HdAHzlKx8kWn/ziOD08oMIrO7lZANTIA
	 1nAEaRMaIA+dqAZ9bs7wqSmNUGNj5Dhx9kEJXtICKSPngVkdzvy+yM4HvWj2+cFcka9Q8
	 YY7IAgLeyGqO/joIKD4U3fwGuHk3laW4jl7ZRmef7MVhiqF63ShEw/LcnsGBn6auP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292672;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=TpZGXChtE5YRuAYdrPUeT8zLowpPXAi3sjp3HPCxH8s=;
	b=L0fu8ILEkCmWBVyT8dJ5gMpeoJwA7CHDAZypwtu9JsFm46gyRDQRumsuiXu0Aci7mnkk
	 G9/Re8szqxd3t8+VD1ga4jMpI26UiJnS/Ug9NiInzp6flS1Vr++lwpwt5DC8/gySFNoVp
	 KSUH/HmjKE6INGbfj+l/84dP5xfNPkknL2ig+35rNWeYCrW5Vg32LyAPS0SLLu6dOXcU2
	 HjAU4TAQz6s4iAKHGD/YyyzXZaXzPHsVYPhw856VnzCHY9iLOWPVGZX0Cf2YoGCBwBwFD
	 nQGX/taCrYOBTZwwXn5Q4+xfqPnyYBew72iJAMFAeyUE4zqOZymY3Xz1NmORlNsmUqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TmYOQmBr;
	arc=none smtp.remote-ip=209.85.160.225
Received: from mail-qt1-f225.google.com (mail-qt1-f225.google.com [209.85.160.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254CA606A32F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 254CA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TmYOQmBr
Received: by mail-qt1-f225.google.com with SMTP id d75a77b69052e-5430f70c827so772551cf.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292671; x=1797897471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpZGXChtE5YRuAYdrPUeT8zLowpPXAi3sjp3HPCxH8s=;
        b=oyfvsG4K/2va72tu1W1XF0Ot3378wqGPs0L+4K814qssx0HN23vdjTBFHEThAX1iOh
         HioV3NNRN2P7HN/GwZgaF+5MWGhuRZk49hIwHevi4zvFK0M3frF7OeOYufl/RMJ3E7jj
         g3+y5lq+anAwy7JJwJvgPwiE7EasYfJHtGvDBWhePdPciePyV/UOrmpaDPNq0PRq/Vsq
         WyRnrns4B7mY83PwbsWx7JiJ2FfYJUisg+Brti9rfe9drFbNft0Y3Q4SxtbyC54cKF4E
         yq6FHmUw85rRuHvFexPUALMzYBK7hhobd5FZil33xwJG3K7z6QArFr6KP3DrOuvT3LSw
         BG7A==
X-Gm-Message-State: APuU4Z9gCRHChs1JEvrW5w/W5mJBPn5p2LGZPgLibw4A5fX3gH2wgwbM
	aFENFrHKLubsMiR9TnZ3JVhOADi5xHCAI777HN5Ij8ObN28FoixBLTseBwx91TYlOQSxDew3oQ0
	SYIX3jv2Lf9EKkcqVwWdCSzp4SDpx0F7YIqDnWNx3FMwHw8doeA60ieoft9VmjL9B9u7QSn+2xQ
	1jNh5I+5OZmvOZTlMuz3k76elXJ/WSOdUYdH23DNdIC7yUE2WAq9WQrT9BrLrgAFseDWdxRZtUy
	+7XT71KkZ6W2E38
X-Gm-Gg: AZFdTZe4bqtve395m1h8UNxAhLAOUY4F84FGUU2TOY8K18dfzw0442M3jKnv4Z0hKic
	cYaIV3wqKCxcLzythZusqbK2QAH0Ml2LRioDFs1nBka82rSDTekw4j9Lw1PnpTndNHNqPcE9cJa
	Ok7NB0WWPC9mZkY1R8xw/9JJzjViHIDAkT0QgUYYICf3nQalYaY1LMwxciRIWy2kFdF8zVzsB5M
	UbuCQWHUtZtSfJOi4x0UPYcX6G25SizJb5Oa3yCVBxs4Woj9dVWZNBUOcUdTqHLk3GUBlKPjoxs
	hrmzojALcHoA4GlcE6oKqtE88z2QUbhcG9HovIWTKguIRGil0MDG857R21SRan5LOI/h6BmkD2g
	Hi1lvAw4qXACfhsQqbyFNwNJN6y6v599s64l0W//h7U57Y2Nsd+K54pWqgDtknDA4
X-Received: by 2002:a05:622a:1e97:b0:55e:b05f:2e13 with SMTP id d75a77b69052e-55eb05f2eb3mr112300161cf.73.1797292671036;
        Mon, 14 Dec 2026 15:57:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-56030fe670bsm42911cf.46.2026.12.14.15.57.50
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:57:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3be03de8so320417eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797292669; x=1797897469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TpZGXChtE5YRuAYdrPUeT8zLowpPXAi3sjp3HPCxH8s=;
        b=TmYOQmBrm9nPc9KhyBtnGQvwzHkvLKKbKkj6kTmyo4+Up7YcDfYQrVomV9dRqFFxMH
         iOKkXVOz/S3SA4nKSxUfqvYn820IRYA9fqd532MIn0CkMP+35v1bPODucxzrTk5cmZW2
         xy+NCWjJPrwPM1zPweSJ6yZp/LwUgiQL3JHEM=
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389fc90905dmr9861739eec.13.1797292669180;
        Mon, 14 Dec 2026 15:57:49 -0800 (PST)
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389fc90905dmr9861695eec.13.1797292668435;
        Mon, 14 Dec 2026 15:57:48 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm365332eec.12.2026.12.14.15.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:57:47 -0800 (PST)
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
Subject: [PATCH net-next v4 2/7] net: phy: broadcom: Implement cable test initialization for BCM54210E
Date: Mon, 14 Dec 2026 15:56:37 -0800
Message-ID: <20261214235642.3644989-3-florian.fainelli@broadcom.com>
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

