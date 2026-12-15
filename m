Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319302;
	b=po1yXm+xYF99PHbzF7Gxsnx+pE7r7BApEfKlaHMSNmkJci/kiavLLF+9++CTZqY1d2FP
	 dsoFcy0tIiKf2YN3DKVHr7xLI215Sh9UQF1FS6M3K78GE730gVxpdRjggRmn3rLKPUshC
	 +FBh+9uaJOEktE6OVsKFLZAQ5sid0w3oCF0jivSYKN5WQd135HOx2LzMHMWAop23OFde1
	 EQ3Bkqmos2TFpHXBwT2Bn/yhGunlvoQnpVf285a6iLu0LydHv1sBxImGjAa6J7HgaXR70
	 waDUeOx2J5acKsh7NRsIs7gVveYxdUFxcylB+7keXGE29oXePm5DiutVCqLuaQX5Bww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rH8JU1qCuizHZCbyXkO3Np0xu5YrRdn5ph4R35EBet8=;
	b=GitmjrCprsRtC0bfyoGXUfC+1fsgIZOEE0QZlH5dWmUw50Uas0Cea59t6Egp29j3dg0T
	 1JlVlNQlo9JQ/4RKYpzORJabqMAQPHE+EYpEOTt1q5dPwGP5AIlJqd7iR9nYm8hmC37fu
	 njnybYApnjRQSa5NbMEoMqMPDvnFpesz3GG4cSNwTFaQwgXHNXTP8+g8CwNtuXZMlrMdC
	 kgx8i7x5KwaMQjxY5XGXVfcNH1qW2d9nZ+ws26iDOxiOwy8g454aTgfe2Jzd67WXsufMa
	 a4t+ZCr+GarZyKCIADQBMG8qVobc4e9aHWg0wR4XDPyDKs0Vw1whjyMsvNG9GeP0N8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KttOSArl;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7469606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7469606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KttOSArl
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so344161a91.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319301; x=1797924101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rH8JU1qCuizHZCbyXkO3Np0xu5YrRdn5ph4R35EBet8=;
        b=KttOSArl/J7shUcw/jI/RDoN8tgiglUBdJSV/M6HBU8PiN2QyhT6Apmyf9e+z2ICf0
         rrwM//+HOJ0e4+AhgsRGzeS7PVq7shkjWEKd1lok6A0R2Zzpc4bD21KrRPTNaN4wakCm
         jpUUhfiAD1EY6LneyLk5Ir1LIzAkFacJX61Eq3sN0cb434Im9XqVL8UAn8YAgEmfBilb
         Rnq1nD7le5xXpqDJ06rwPw4S3uuxY4jAWiU5Wmny90O69bXOgvHKHeWFUbMKbV+RdexT
         ii5FrLEEzesBwLD8WMRH7+UbwCxMRAWYvairVvNZTkzDFOD17vs2aW5TOEdidK72fyWd
         vEig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319301; x=1797924101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rH8JU1qCuizHZCbyXkO3Np0xu5YrRdn5ph4R35EBet8=;
        b=HY1k+in9ORoixrxKVKuSg7zjXfvIK1KwIBXcQ9QgNWq0I2w/kT2ewFVMnbolq/EvAf
         CUMR+jG0DpTsums2Q6QKfv0/kNzA977SO7jvEWabcn3ahVa7fMwdD7EX9SJjGOT7Augo
         3cQszyGP4xtKRDVEEouDFkNbQgad0BPwlA2fg88zcTFFvoRMwrqLGqVtlli/M5krC8Wc
         wLyBsgPozYMw6Ppbh3/TtqjyzsGc7t1mMOj4ZRbj+zGLo+wuqaOB6wZExWbvNac5wF0F
         KU82LGRdQmzRrtN1ohxMGlvvuHTdvO+lMY6njhqJEwngBXFEfR/4wdjAUB9MuBXHQCXa
         kN/A==
X-Gm-Message-State: AB4q+uGNDlq2XJmEFgH3WHLTlv7oAddC2rs5enW1hu4LxjBKw5cgUaui
	X4IfaK4bbebxyM19s8YzuRSfelh1HMfVwZlD5aXPkIfzWU27O5AdoB0bwDLACGIPLyJ7Ow==
X-Gm-Gg: AZFdTZdWB1FBa6o5IhmbV/s7RTvFqkdfR3crc/82aZ8rchitT983g4e78G7mBPKWbJE
	VF+RxM2TeFn7d/UzFPFp3fXOMWKcwYnaqMH4B5TCUt69K+RjX5CXuFWc3UAGKk4k04DqpdoC5sa
	if8f/xpwzebTwdF2fKELkBdiR9kAXbMOeXyC3OInEogHsu7T9qLzhLTNvFdo9hmlmO0UWuxok6v
	2Nodyxo/uwV55CqTfo4iuNeiXBWCk8T6OyFTfCiTFsB7vOQxBnNAYkqNTHVE4B1YKwzBlB4HOR9
	AssZShyWqAjDhCQbvu/5o80xBTU8ywUsltqtD5UC+8eqRTwKMfmuIEUBAYK327umOsiSpVWPW9Q
	fhnwpij/PRjbmIPaFxeWewAe8vFzjJA60uUmygq8LXHjWoM2HvMH4bwqwO9m9A6fQsBRROYNKt6
	LrOr5EaPYBcU2PFBh6dRuTBF2Wbdjyio6AB6ZJwQe/OwdoR128Be24UBPdntcOYWZyBMyk52r4Q
	q7ZEO4JxXY0zYKJOQSQnfO8ImmPZFAZidtjlkQu7BJEU9vQWrRhEPzg0Teo1d9L8A2WoCs1M87H
	TUwOTj6JTBVy4ijyu+OxxnZZ+FQtOzw9LToZSqRDbYMFxHOyPawwFLTpoqxjPOlQcGfKSYFUxaO
	5nEXSNg/eLOhbPR36AaqCilB1s/fK1Fb1YqAeM/vttxE9odug
X-Received: by 2002:a17:90b:6cf:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b8ea032235mr7122476a91.66.1797319301030;
        Mon, 14 Dec 2026 23:21:41 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:d232:63e7:915d:560f])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b61f2sm1013139b3a.40.2026.12.14.23.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:21:40 -0800 (PST)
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
Subject: [PATCH net-next v2] net: phy: bcm7xxx: add BCM47622 GPHY support
Date: Tue, 15 Dec 2026 15:19:16 +0800
Message-ID: <20261215071917.2814663-1-hjf3108@gmail.com>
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
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
v2:
- save the PHY counters on suspend (bcm7xxx_28nm_suspend), as the other
  entries with the shadow counters do
- re-apply the AFE setup on resume
v1: https://lore.kernel.org/netdev/20261207045314.623520-1-hjf3108@gmail.com/

 drivers/net/phy/bcm7xxx.c | 67 +++++++++++++++++++++++++++++++++++++++
 include/linux/brcmphy.h   |  1 +
 2 files changed, 68 insertions(+)

diff --git a/drivers/net/phy/bcm7xxx.c b/drivers/net/phy/bcm7xxx.c
index 44147e4ab294..0f71cbef15e3 100644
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
@@ -818,6 +853,18 @@ static int bcm7xxx_28nm_suspend(struct phy_device *phydev)
 	return genphy_suspend(phydev);
 }
 
+static int bcm7xxx_28nm_bca_gphy_resume(struct phy_device *phydev)
+{
+	int ret;
+
+	ret = genphy_resume(phydev);
+	if (ret)
+		return ret;
+
+	/* Re-apply the AFE setup coming out of suspend/resume */
+	return phydev->drv->config_init(phydev);
+}
+
 static int bcm7xxx_28nm_probe(struct phy_device *phydev)
 {
 	struct bcm7xxx_phy_priv *priv;
@@ -917,7 +964,26 @@ static int bcm7xxx_28nm_probe(struct phy_device *phydev)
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
+	.suspend	= bcm7xxx_28nm_suspend,				\
+	.resume		= bcm7xxx_28nm_bca_gphy_resume,			\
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
@@ -943,6 +1009,7 @@ static struct phy_driver bcm7xxx_driver[] = {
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

