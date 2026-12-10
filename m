Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921741;
	b=JR7TjaaZy+Rk10+/YmFFWxxYh8kBRp999E2HdymWzFIxnoRmWvSp20Idx5DKSlV/49o4
	 ZuWUtrpkzgV6P+VT1ST42/MGhCg0xw7lEXTL8KHJ7OrGj9hM74tXjrnanRCAlwv/1x16o
	 smT7oC25S7XRgFn8ksgI/eptmhDjzRO/y/YX+R8sMXS84FS1+4oMwpPf5lxN2rPcsNVcq
	 zARhVDriJAb8yPyJNK7QJES/LGm18ezp9k6rBRv2V1i66zdmCMj/3b52I4M2/WhHiHViN
	 CWdoyIc9GSzvoQzBW2+cNZ3w/rONM9kJ50W9bM4KtorOobANJdc2rAj2MOcD/HD07ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921741;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=WbfcJaQnxRQghYz7ObNI09vOLtBw+8VSN/qfvZWJ5G0=;
	b=QoTQlGcC1w4WuUSF+BTA7HbdXrlvQnWJaThi/YmyaL7Zn0ZKLIEeDLDQo4Y9g1FnMW7P
	 honnMncHSOeYXh7C8LlXni4vOZhz+MKPsF4uyoKyCU5nDhCMapSbuFsCHPJq/+Vtmo5Rs
	 TuGF/BupLoBmhDpDsH1QVq0HRm+RKBiMzZdU4eALlkaELWLTROe7o6CNj+QmxDwzWZMVQ
	 2QJsEM/gcM15HLNAGbaET1n2+CIaGIj6Dj4ZJyGX8Xe1qdkRWH+KN6cs0Qf6Vwa8rE1Dq
	 WH9r/iiu5UoxGWOIEtoZN4Zled+S9YYVYXpgnsXLQsSUTqAbZHpLWN6AYydi08lAdlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QCS36L4r;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6662606A6B5
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6662606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QCS36L4r
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8CF931A1A1D;
	Thu, 10 Dec 2026 16:55:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 61F5D60861;
	Thu, 10 Dec 2026 16:55:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 412BE11ED0046;
	Thu, 10 Dec 2026 17:55:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921737; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WbfcJaQnxRQghYz7ObNI09vOLtBw+8VSN/qfvZWJ5G0=;
	b=QCS36L4rWEz/OTnq3cXiQwRJyCscSbUo8dDXv8Ad0sLe2IZYJezBgGulkzR28OaCtZ0cpl
	Q6oCDupMu/73AcoskPZE9N3Vhql9IYXldL1eQDJ4IP7J/KRch3wY+lCtlFHuEP7s4mzBLp
	R2Kh3R07fepQWHdy0QP6B5YrVWMUoyw8n+sRQRLxNCRuCHt7Qojl/aIX3TJ0kTvjsAsmjo
	Ournr9sHN9cUZ+2y9lxls0Ou6zfZ3nOEueFjxnREWiLqeyISceQCm3KFBY5wNxuKPctftn
	LENbHKmX5dyS7Mi9W1Ul2+IZzNlS0fFZuKeBS9u8wnzWESfMCf1vI+yqkxEiQA==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Thu, 10 Dec 2026 17:55:07 +0100
Subject: [PATCH net-next 4/4] net: dsa: lan9303: move driver under
 microchip/
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lan9303-leds-feature-v1-4-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
In-Reply-To: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com
Cc: Maxime Chevalier <maxime.chevallier@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Pascal Eberhard <pascal.eberhard@se.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, 
 "Paul Louvel (Schneider Eletric)" <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796921716; l=7654;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=2Dte8E+VkfY35qL/VsLLfj4r1HxMg1JoGYR20ihDiDo=;
 b=bXYe4QMbTZGm+11euETQeZ1Rs3k5rQcdPezx0+ch/LP9lOctmz1bMiLQgvB0pV72WUBIDMq51
 nK1kc+IDEakAsAMzXoSNYrcDeCUu4G3zxkmCxF0JFRSbdqCoPJd7vyX
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The LAN9303 driver is spread over several files in drivers/net/dsa/ next
to unrelated drivers.  Move it below drivers/net/dsa/microchip/ with the
other Microchip switches so its Kconfig, Makefile and sources stay
together.

No functional change.

Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
---
 drivers/net/dsa/Kconfig                            | 38 ++--------------------
 drivers/net/dsa/Makefile                           |  4 ---
 drivers/net/dsa/microchip/Makefile                 |  1 +
 drivers/net/dsa/microchip/lan9303/Kconfig          | 36 ++++++++++++++++++++
 drivers/net/dsa/microchip/lan9303/Makefile         |  5 +++
 .../net/dsa/{ => microchip/lan9303}/lan9303-core.c |  0
 drivers/net/dsa/{ => microchip/lan9303}/lan9303.h  |  0
 .../net/dsa/{ => microchip/lan9303}/lan9303_i2c.c  |  0
 .../net/dsa/{ => microchip/lan9303}/lan9303_leds.c |  0
 .../net/dsa/{ => microchip/lan9303}/lan9303_mdio.c |  0
 include/linux/dsa/lan9303.h                        |  5 ++-
 11 files changed, 48 insertions(+), 41 deletions(-)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index 8f041254367c..a6f698a07dbd 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -82,6 +82,8 @@ config NET_DSA_MV88E6060
 
 source "drivers/net/dsa/microchip/Kconfig"
 
+source "drivers/net/dsa/microchip/lan9303/Kconfig"
+
 source "drivers/net/dsa/microchip/lan9645x/Kconfig"
 
 source "drivers/net/dsa/motorcomm/Kconfig"
@@ -122,42 +124,6 @@ config NET_DSA_KS8995
 	  driver which supersedes it. This option will be removed in a future
 	  kernel release.
 
-config NET_DSA_SMSC_LAN9303
-	tristate
-	select NET_DSA_TAG_LAN9303
-	select REGMAP
-	imply SMSC_PHY
-	help
-	  This enables support for the Microchip LAN9303/LAN9354 3 port ethernet
-	  switch chips.
-
-config NET_DSA_SMSC_LAN9303_LEDS
-	bool "LED support for Microchip LAN9303/LAN9354"
-	default y
-	depends on NET_DSA_SMSC_LAN9303
-	depends on LEDS_CLASS=y
-	help
-	  This enables support for the LEDs connected to the Microchip
-	  LAN9303/LAN9354 switch.
-
-config NET_DSA_SMSC_LAN9303_I2C
-	tristate "SMSC/Microchip LAN9303 3-ports 10/100 ethernet switch in I2C managed mode"
-	depends on I2C
-	depends on VLAN_8021Q || VLAN_8021Q=n
-	select NET_DSA_SMSC_LAN9303
-	select REGMAP_I2C
-	help
-	  Enable access functions if the SMSC/Microchip LAN9303 is configured
-	  for I2C managed mode.
-
-config NET_DSA_SMSC_LAN9303_MDIO
-	tristate "Microchip LAN9303/LAN9354 3-ports 10/100 ethernet switch in MDIO managed mode"
-	select NET_DSA_SMSC_LAN9303
-	depends on VLAN_8021Q || VLAN_8021Q=n
-	help
-	  Enable access functions if the Microchip LAN9303/LAN9354 is configured
-	  for MDIO managed mode.
-
 config NET_DSA_VITESSE_VSC73XX
 	tristate
 	select NET_DSA_TAG_VSC73XX_8021Q
diff --git a/drivers/net/dsa/Makefile b/drivers/net/dsa/Makefile
index 763ae3fa47bd..55a87c7399c1 100644
--- a/drivers/net/dsa/Makefile
+++ b/drivers/net/dsa/Makefile
@@ -8,10 +8,6 @@ obj-$(CONFIG_NET_DSA_MT7530_MMIO) += mt7530-mmio.o
 obj-$(CONFIG_NET_DSA_MT7628) += mt7628.o
 obj-$(CONFIG_NET_DSA_MV88E6060) += mv88e6060.o
 obj-$(CONFIG_NET_DSA_RZN1_A5PSW) += rzn1_a5psw.o
-obj-$(CONFIG_NET_DSA_SMSC_LAN9303) += lan9303-core.o
-obj-$(CONFIG_NET_DSA_SMSC_LAN9303_LEDS) += lan9303_leds.o
-obj-$(CONFIG_NET_DSA_SMSC_LAN9303_I2C) += lan9303_i2c.o
-obj-$(CONFIG_NET_DSA_SMSC_LAN9303_MDIO) += lan9303_mdio.o
 obj-$(CONFIG_NET_DSA_VITESSE_VSC73XX) += vitesse-vsc73xx-core.o
 obj-$(CONFIG_NET_DSA_VITESSE_VSC73XX_PLATFORM) += vitesse-vsc73xx-platform.o
 obj-$(CONFIG_NET_DSA_VITESSE_VSC73XX_SPI) += vitesse-vsc73xx-spi.o
diff --git a/drivers/net/dsa/microchip/Makefile b/drivers/net/dsa/microchip/Makefile
index e75f17888f75..20e08f7dae1c 100644
--- a/drivers/net/dsa/microchip/Makefile
+++ b/drivers/net/dsa/microchip/Makefile
@@ -13,3 +13,4 @@ obj-$(CONFIG_NET_DSA_MICROCHIP_KSZ9477_I2C)	+= ksz9477_i2c.o
 obj-$(CONFIG_NET_DSA_MICROCHIP_KSZ_SPI)		+= ksz_spi.o
 obj-$(CONFIG_NET_DSA_MICROCHIP_KSZ8863_SMI)	+= ksz8863_smi.o
 obj-$(CONFIG_NET_DSA_MICROCHIP_LAN9645X)	+= lan9645x/
+obj-y						+= lan9303/
diff --git a/drivers/net/dsa/microchip/lan9303/Kconfig b/drivers/net/dsa/microchip/lan9303/Kconfig
new file mode 100644
index 000000000000..445ca5a9e6d0
--- /dev/null
+++ b/drivers/net/dsa/microchip/lan9303/Kconfig
@@ -0,0 +1,36 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config NET_DSA_SMSC_LAN9303
+	tristate
+	select NET_DSA_TAG_LAN9303
+	select REGMAP
+	imply SMSC_PHY
+	help
+	  This enables support for the Microchip LAN9303/LAN9354 3 port ethernet
+	  switch chips.
+
+config NET_DSA_SMSC_LAN9303_LEDS
+	bool "LED support for Microchip LAN9303/LAN9354"
+	default y
+	depends on NET_DSA_SMSC_LAN9303
+	depends on LEDS_CLASS=y
+	help
+	  This enables support for the LEDs connected to the Microchip
+	  LAN9303/LAN9354 switch.
+
+config NET_DSA_SMSC_LAN9303_I2C
+	tristate "SMSC/Microchip LAN9303 3-ports 10/100 ethernet switch in I2C managed mode"
+	depends on I2C
+	depends on VLAN_8021Q || VLAN_8021Q=n
+	select NET_DSA_SMSC_LAN9303
+	select REGMAP_I2C
+	help
+	  Enable access functions if the SMSC/Microchip LAN9303 is configured
+	  for I2C managed mode.
+
+config NET_DSA_SMSC_LAN9303_MDIO
+	tristate "Microchip LAN9303/LAN9354 3-ports 10/100 ethernet switch in MDIO managed mode"
+	select NET_DSA_SMSC_LAN9303
+	depends on VLAN_8021Q || VLAN_8021Q=n
+	help
+	  Enable access functions if the Microchip LAN9303/LAN9354 is configured
+	  for MDIO managed mode.
diff --git a/drivers/net/dsa/microchip/lan9303/Makefile b/drivers/net/dsa/microchip/lan9303/Makefile
new file mode 100644
index 000000000000..570f556b4fad
--- /dev/null
+++ b/drivers/net/dsa/microchip/lan9303/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0
+obj-$(CONFIG_NET_DSA_SMSC_LAN9303) += lan9303-core.o
+obj-$(CONFIG_NET_DSA_SMSC_LAN9303_LEDS) += lan9303_leds.o
+obj-$(CONFIG_NET_DSA_SMSC_LAN9303_I2C) += lan9303_i2c.o
+obj-$(CONFIG_NET_DSA_SMSC_LAN9303_MDIO) += lan9303_mdio.o
diff --git a/drivers/net/dsa/lan9303-core.c b/drivers/net/dsa/microchip/lan9303/lan9303-core.c
similarity index 100%
rename from drivers/net/dsa/lan9303-core.c
rename to drivers/net/dsa/microchip/lan9303/lan9303-core.c
diff --git a/drivers/net/dsa/lan9303.h b/drivers/net/dsa/microchip/lan9303/lan9303.h
similarity index 100%
rename from drivers/net/dsa/lan9303.h
rename to drivers/net/dsa/microchip/lan9303/lan9303.h
diff --git a/drivers/net/dsa/lan9303_i2c.c b/drivers/net/dsa/microchip/lan9303/lan9303_i2c.c
similarity index 100%
rename from drivers/net/dsa/lan9303_i2c.c
rename to drivers/net/dsa/microchip/lan9303/lan9303_i2c.c
diff --git a/drivers/net/dsa/lan9303_leds.c b/drivers/net/dsa/microchip/lan9303/lan9303_leds.c
similarity index 100%
rename from drivers/net/dsa/lan9303_leds.c
rename to drivers/net/dsa/microchip/lan9303/lan9303_leds.c
diff --git a/drivers/net/dsa/lan9303_mdio.c b/drivers/net/dsa/microchip/lan9303/lan9303_mdio.c
similarity index 100%
rename from drivers/net/dsa/lan9303_mdio.c
rename to drivers/net/dsa/microchip/lan9303/lan9303_mdio.c
diff --git a/include/linux/dsa/lan9303.h b/include/linux/dsa/lan9303.h
index 2152bfecbfba..3a01485960e9 100644
--- a/include/linux/dsa/lan9303.h
+++ b/include/linux/dsa/lan9303.h
@@ -1,4 +1,7 @@
-/* Included by drivers/net/dsa/lan9303.h and net/dsa/tag_lan9303.c */
+/*
+ * Included by drivers/net/dsa/microchip/lan9303/lan9303.h and
+ * net/dsa/tag_lan9303.c
+ */
 #include <linux/leds.h>
 #include <linux/if_ether.h>
 

-- 
2.56.1

