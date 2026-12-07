Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619211;
	b=5hGUfTscH2bnSCbDGWMuHq3wEvM0zyvG5WPMjtLGA528hAduF4rMrbnuAiYOYHTWe23E
	 mlEw17yu2Fcoj0beY3TAwHf8W17YIagO4H8u2J9X1D/V6nl/E/JxU1xbrYrnusK73Qi5+
	 IxNWQ8TJKQf5msRmHsZaWD8L3lywSQK6FN0Xk/YCotO8ZDTDSa8IBgSMikf9Yp+qpnHR2
	 VMqFvOXbjp/c/fLJe1eTJiSBrvcc6qhaEJp9lKQeFo8Eh0Lty9WipET1GVU/O78h6YHdj
	 BFONxx+AOnY0xikB7zY9XYBkndyIuSHAC11v228PP5qsOxUA09WOYdAiy8+UdmoRbCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gAns2wm/SEYwngenvuyCUkVnXnznMjRMVYcep5p3xTo=;
	b=d/63YDVCd/urH/1WQyjZ8+AOZ1jh2JeOyAf47jkwh2ST8E8fDo+gWEBc2Vpuq50R4CEL
	 DmvwfXH/HkPgPdNHg6Y1OI+ULFWVaKIbpKqhC3l1asKzADIUQdd2qGOv3P5HnhZMSpZhG
	 dFlBmc+143KCpmu9zDfS2iJX68pzciONvceFTe3Pi+ZWFAmdJ/G3B3pXwFXrA6hUl+sTi
	 7Hesm/kSMV2EajAxpU8sPgijrSV2ptetEoy0ZVbf6cNQ3HxDVFkvA9TImXVAfBnrQsVKL
	 XOVGV+v7ihcXl5yWEHj0WgS/XtsUHic6+qHLg25lGZZOh9EzRSm6GbPGhzm8d7E68bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6nZjg4k;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A09606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 04:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6nZjg4k
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04bea9a93so28297575ad.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 20:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796619210; x=1797224010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gAns2wm/SEYwngenvuyCUkVnXnznMjRMVYcep5p3xTo=;
        b=i6nZjg4kZBtP4aInS1/9o33FNi0cgilv6sjk2y7NSIqq5ouXuyIMNi+t3US4CoED6k
         6MCR0FTyy9e0G+2eZV8HgStAr3qR2mrNiyKZqzDDL32YrlEHhffV4dMhLPywSkpWrnME
         vpfLQBtuXOt6EJ1rGF7WtqexYn9eVKOJMczAOnA8Eo84GhfssL7/GxdHhLJ3YlTHsIBW
         a05RG6yWQwKHJkjs89zV7EqmRMdjUvEbcZS1ILgi3GDDGJxTX0RtTI9y3q5jI7+yTQau
         QHpFpbf2kwHAhFoIXxVyG8L7tqV5cSvj6zMJ1/SjcrO5Gi1Nj/wHc9grCNhqysleQs4p
         15lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619210; x=1797224010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gAns2wm/SEYwngenvuyCUkVnXnznMjRMVYcep5p3xTo=;
        b=dsVAPz/wOqoQs/fLy6TNLyOkwlnhcrXrTLrGckBQ6lpWt5QmacFeJQtc3NqzWjtSMM
         TRLe7OU0Sl6jEd6cwtSFrYS7swwxSKPRFJRZBYD8uw/9CbqqaNreASD155WJWS7bCHQm
         O0R1kwgje43Q4F/WuxoRHYDFahpk6LaHe1aCur0VpVIZRmVGWfrJcvf0m2gHjKmj7MrD
         d8oq9VMc5N/dGE+z8IAYTAIJFE8tsX0txhT77nrvp6aiDsrBJ58memka6KLFjJJGt5Ue
         fm1EOHiXxu5uoAVsKhDzVaPhFC0MElDsbZXepQBIGFV9s6oZMM3yK8qVVmcblKyuD2I8
         vYZw==
X-Gm-Message-State: AB4q+uHOtjxlUJ5yxv9E+Ah2FpWCujn+rfCZHGADZN8PD6o40AQNBFkV
	ghmt7pabVWDDYpZlSEFLoVkEQvEbP1R0w5o3+lan5KaO5Vd58wOk9XJbyZQtiAsbgjjMew==
X-Gm-Gg: AZFdTZfh0jSkzQvey+StYCZUz7IyN2ucIMadTx34X1lVQ+NuFj53NdUNG+fYtQjn2k7
	O0Qs3KYb3ZdAk3Qhxxcb+2hueW/+1hx9wykcjwTjUkKPHGqji43maqTFPrSxE/VQ2DHssTh/f57
	m2XtFaboV97nnY6tKt/wjBaYqR24XCz9T9BFz+7hOFCK/LMJzLxLOaaTCTy+277wFy2Odut9yr6
	DyJsJmbSQ433/e0h/A2hp0Cc91LmX7mgiIQhmzoQ9OJl5Bv2JfKBMmbN7UWkXsfmNnMxUUcYW+0
	FT+hVcTJfNpe7QbWkksyqQBL/YL5lWCtF4WtUT8DxUNzxk/EfwjQheIzZbhHJvcxq3cQFsmR9f9
	cPY8E2RgBY/OzHG+gUlmy6M7DpdHiVyqmdH1bN8M8bLsFgiSRtVVl+6+iRjKtkEVxcxUyKrPiBS
	BeMotyQQIYMuGxSgccVMHcJoYJX7AmiyDqnMmq+ojjlQ1SlSljuuF+HLM78qcBQfdX1g8vpB46d
	iI7heD33ZH2fO62AeSkt3QO8I55x+6XW40BvW/l4sovz0m0hYbvfLPmR3QEw8DUnEiMDoOur+nx
	9m8BBTnJ1G/stTV/tEEDTpjs4hTcIkre8AToAieaGeCZPkub3uzapcCc1qt4KgZOWzswd5gkI8Y
	j/48VFSVItGlMYeJ6kxE9BAy5RTutYxICC7M8qfoajLTITul3
X-Received: by 2002:a17:903:234b:b0:2e9:4175:3079 with SMTP id d9443c01a7336-2f1ba132e84mr98041175ad.21.1796619210322;
        Sun, 06 Dec 2026 20:53:30 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:ce01:b5a4:a3b5:5241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac04sm42175485ad.20.2026.12.06.20.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:53:29 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: netdev@vger.kernel.org
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next] net: phy: bcm7xxx: add BCM47622 GPHY support
Date: Mon,  7 Dec 2026 12:53:13 +0800
Message-ID: <20261207045314.623520-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Support internal Gigabit PHY of the BCM47622 / BCM6755.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/phy/bcm7xxx.c | 55 +++++++++++++++++++++++++++++++++++++++
 include/linux/brcmphy.h   |  1 +
 2 files changed, 56 insertions(+)

diff --git a/drivers/net/phy/bcm7xxx.c b/drivers/net/phy/bcm7xxx.c
index 44147e4ab294..202b2c9b3401 100644
--- a/drivers/net/phy/bcm7xxx.c
+++ b/drivers/net/phy/bcm7xxx.c
@@ -140,6 +140,41 @@ static int bcm7xxx_28nm_a0_patch_afe_config_init(struct phy_device *phydev)
 	return 0;
 }
 
+/* BCA SDK GPHY setup, shared by BCM63158, BCM63178, BCM47622 and BCM6756 */
+static int bcm63158_config_init(struct phy_device *phydev)
+{
+	/* Dummy read, see bcm7xxx_28nm_config_init() */
+	phy_read(phydev, MII_BMSR);
+
+	/* AFE_TX_CONFIG_0, turn off AOF */
+	bcm_phy_write_misc(phydev, 0x39, 0x1, 0x0000);
+
+	/* AFE_TX_CONFIG_1, 1000BT AB symmetry Iq */
+	bcm_phy_write_misc(phydev, 0x3a, 0x2, 0x0bcc);
+
+	/* AFE_TX_IQ_RX_LP, LPF bandwidth */
+	bcm_phy_write_misc(phydev, 0x39, 0x0, 0x233f);
+
+	/* AFE_TEMPSEN_OTHERS, RCAL +6 LSB for 100 instead of 112 Ohm */
+	bcm_phy_write_misc(phydev, 0x3b, 0x0, 0xad40);
+
+	/* DSP_TAP10, master current -4% as RCAL makes R smaller */
+	bcm_phy_write_misc(phydev, DSP_TAP10, 0x091b);
+
+	/* Change rx_on_tune 8 to 0xf */
+	bcm_phy_write_misc(phydev, 0x21, 0x2, 0x87f6);
+
+	/* Change 100Tx EEE bandwidth */
+	bcm_phy_write_misc(phydev, 0x22, 0x2, 0x017d);
+
+	/* Enable ffe zero detection for Vitesse interoperability */
+	bcm_phy_write_misc(phydev, 0x26, 0x2, 0x0015);
+
+	bcm_phy_r_rc_cal_reset(phydev);
+
+	return 0;
+}
+
 static int bcm7xxx_28nm_config_init(struct phy_device *phydev)
 {
 	u8 rev = PHY_BRCM_7XXX_REV(phydev->dev_flags);
@@ -917,7 +952,26 @@ static int bcm7xxx_28nm_probe(struct phy_device *phydev)
 	.suspend	= bcm7xxx_28nm_suspend,				\
 }
 
+#define BCM7XXX_28NM_BCA_GPHY(_oui, _name, _config_init)		\
+{									\
+	.phy_id		= (_oui),					\
+	.phy_id_mask	= 0xfffffff0,					\
+	.name		= _name,					\
+	/* PHY_GBIT_FEATURES */						\
+	.flags		= PHY_IS_INTERNAL,				\
+	.soft_reset	= genphy_soft_reset,				\
+	.config_init	= _config_init,					\
+	.suspend	= genphy_suspend,				\
+	.resume		= genphy_resume,				\
+	.get_sset_count	= bcm_phy_get_sset_count,			\
+	.get_strings	= bcm_phy_get_strings,				\
+	.get_stats	= bcm7xxx_28nm_get_phy_stats,			\
+	.probe		= bcm7xxx_28nm_probe,				\
+}
+
 static struct phy_driver bcm7xxx_driver[] = {
+	BCM7XXX_28NM_BCA_GPHY(PHY_ID_BCM47622, "Broadcom BCM47622",
+			      bcm63158_config_init),
 	BCM7XXX_28NM_EPHY(PHY_ID_BCM72113, "Broadcom BCM72113"),
 	BCM7XXX_28NM_EPHY(PHY_ID_BCM72116, "Broadcom BCM72116"),
 	BCM7XXX_16NM_EPHY(PHY_ID_BCM72165, "Broadcom BCM72165"),
@@ -943,6 +997,7 @@ static struct phy_driver bcm7xxx_driver[] = {
 };
 
 static const struct mdio_device_id __maybe_unused bcm7xxx_tbl[] = {
+	{ PHY_ID_BCM47622, 0xfffffff0 },
 	{ PHY_ID_BCM72113, 0xfffffff0 },
 	{ PHY_ID_BCM72116, 0xfffffff0, },
 	{ PHY_ID_BCM72165, 0xfffffff0, },
diff --git a/include/linux/brcmphy.h b/include/linux/brcmphy.h
index 174687c4c80a..371e52c8f300 100644
--- a/include/linux/brcmphy.h
+++ b/include/linux/brcmphy.h
@@ -32,6 +32,7 @@
 #define PHY_ID_BCM57780			0x03625d90
 #define PHY_ID_BCM89610			0x03625cd0
 
+#define PHY_ID_BCM47622			0xae0250f0
 #define PHY_ID_BCM72113			0x35905310
 #define PHY_ID_BCM72116			0x35905350
 #define PHY_ID_BCM72165			0x35905340
-- 
2.53.0

