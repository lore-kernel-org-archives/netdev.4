Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789367;
	b=yx79Cj7nBDQXltZ2bZVUwAb2eu8i/sVsZuRoBmH6VY93rQCGxujlNFLZUgxGqK5tZ8g/
	 sEbNk4os8892Y1dfdz4JKQ1aRG2PtX/XJhPeC00vBLRxV971+S/imYM2QEDdHkNbAqmdp
	 BDN5dK07am1TIRENSJZtNBobpwckLpBgOPBZ+s6AcjQcqE0Iui/C4O5FgSLNlk6enPheE
	 wcvxXrz5JI/7t0EY/QMKkxBERuWcyXwZOJAO1OfZf2RfmW54Rqp92y6djRl5dBECGt7VA
	 4ZX4anMHf6Ssxl0eAq4wS9iG5xjkFl/29OLYNs1tnQzRafXwvkurlGiY0GdBYzXbfVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789367;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=YVS6n+aizS2ROrz8PgFmgJXb4nQeVEcyvMap9JI+/0s=;
	b=DTA2cJ2UtDpdwEcBQiBtURYupMdH4cJFq7NwBW7Lj4i9pO1r8ew6FPQbb+uNI6ywoZpt
	 flaazJ6UMUA9Dfd/iL1qrxvqYtOZYJI5UIx2no4qiMH5MrnfVPuXWxzDHCDlbSwAK/4o8
	 UzZ8rGuSzZcuPFO2jWCwIkozE77wXAOJ+L+vBuisb7Rtw5zAVok+i0XysA0MCNor9cSKV
	 oeRrxdidNMzaKrkq+w5PqhipVeAf7QfX2PYQWDa6HLQMhFfoQctTW4DgZzJxHM9czQowL
	 VBlyhFJMo/xVLKSlTWGKD+L3wzyi5aZ0AGx2JYbvTheNdTJIdYzOyd6pY7Djv66rc8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KxRhEbBl;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26126606A333;
	Wed,  9 Dec 2026 04:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26126606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KxRhEbBl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789365;
	bh=xv94GUSXBzqCawhsnMPZ41hWHtZCCCMixobeg0pCYIA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KxRhEbBlL+fjywIn3aVJrmB/jH4HcbR13y6SgwZph9Ga5CFPker9U/M8CQAOR+875
	 xE5A3VXVXTYnsQKFyhUgw3Txg7Ewkg4I3iaX9BUEYPv0i1GvGONetGW/xUiec4Ru7H
	 Kx2tSTEiqLIFU5zbGkwGDMN76nmWtlCLJka/uNtIg4D2t7yrGZ8PrtGpBSPSyt3e7h
	 tcth0p42+5FkCpDx/pyt7wnXdsmNU1i6CCsx+YWaATHRaZsPrNehj0OjBSZmRGXVro
	 KExgay6CKa3IAHbvWilIk45H293Xud3ztn2BlWg1xcychucbXOQflSysde8q94J7N8
	 n3J3vbEDXOT2g==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9984A17E0A07;
	Wed, 09 Dec 2026 05:09:25 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:12 +0200
Subject: [PATCH net-next 11/23] net: phy: as21xxx: Add macro for PHY driver
 entries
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
Message-Id: <20261209-as21xxx-gen2-v1-11-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
In-Reply-To: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

The as21xxx_drivers entries differ only by PHY ID and name, yet every
callback has to be repeated in each entry.  Such duplication is verbose
and easy to get out of sync when adding new models or callbacks.

Add the AEON_PHY_DRIVER() macro to define the common part once.  The
first entry, which matches the PHY before the firmware is loaded, is
left expanded, as it deliberately provides only the match callback.

As a side effect, the per-model PHY_ID_AS21*B1 defines are dropped,
since the IDs are now passed directly to the macro, and the model legend
comment is moved next to the macro and renamed accordingly.  The entries
are also sorted by PHY ID.

No functional change intended.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 209 +++++++++-------------------------------------
 1 file changed, 38 insertions(+), 171 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 7cf49ee54ee6..221199857827 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -130,27 +130,6 @@
 #define AS21XXX_MDIO_AN_C22		0xffe0
 
 #define PHY_ID_AS21XXX			0x75009410
-/* AS21xxx ID Legend
- * AS21x1xxB1
- *     ^ ^^
- *     | |J: Supports SyncE/PTP
- *     | |P: No SyncE/PTP support
- *     | 1: Supports 2nd Serdes
- *     | 2: Not 2nd Serdes support
- *     0: 10G, 5G, 2.5G
- *     5: 5G, 2.5G
- *     2: 2.5G
- */
-#define PHY_ID_AS21011JB1		0x75009402
-#define PHY_ID_AS21011PB1		0x75009412
-#define PHY_ID_AS21010JB1		0x75009422
-#define PHY_ID_AS21010PB1		0x75009432
-#define PHY_ID_AS21511JB1		0x75009442
-#define PHY_ID_AS21511PB1		0x75009452
-#define PHY_ID_AS21510JB1		0x75009462
-#define PHY_ID_AS21510PB1		0x75009472
-#define PHY_ID_AS21210JB1		0x75009482
-#define PHY_ID_AS21210PB1		0x75009492
 #define PHY_VENDOR_AEONSEMI		0x75009400
 
 #define AEON_MAX_LEDS			5
@@ -1269,6 +1248,34 @@ static int as21xxx_match_phy_device(struct phy_device *phydev,
 	return ret;
 }
 
+/* AS21xxx Model Legend
+ * AS21x1xxB1
+ *     ^ ^^
+ *     | |J: Supports SyncE/PTP
+ *     | |P: No SyncE/PTP support
+ *     | 1: Supports 2nd Serdes
+ *     | 2: Not 2nd Serdes support
+ *     0: 10G, 5G, 2.5G
+ *     5: 5G, 2.5G
+ *     2: 2.5G
+ */
+#define AEON_PHY_DRIVER(_id, _model)					\
+	{								\
+		PHY_ID_MATCH_EXACT(_id),				\
+		.name			= "Aeonsemi " #_model,		\
+		.probe			= as21xxx_probe,		\
+		.match_phy_device	= as21xxx_match_phy_device,	\
+		.read_status		= as21xxx_read_status,		\
+		.get_features		= as21xxx_get_features,		\
+		.config_aneg		= as21xxx_config_aneg,		\
+		.validate_aneg		= as21xxx_validate_aneg,	\
+		.led_brightness_set	= as21xxx_led_brightness_set,	\
+		.led_hw_is_supported	= as21xxx_led_hw_is_supported,	\
+		.led_hw_control_set	= as21xxx_led_hw_control_set,	\
+		.led_hw_control_get	= as21xxx_led_hw_control_get,	\
+		.led_polarity_set	= as21xxx_led_polarity_set,	\
+	}
+
 static struct phy_driver as21xxx_drivers[] = {
 	{
 		/* PHY expose in C45 as 0x7500 0x9410
@@ -1280,156 +1287,16 @@ static struct phy_driver as21xxx_drivers[] = {
 		.name		= "Aeonsemi AS21xxx",
 		.match_phy_device = as21xxx_match_phy_device,
 	},
-	{
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21011JB1),
-		.name		= "Aeonsemi AS21011JB1",
-		.probe		= as21xxx_probe,
-		.match_phy_device = as21xxx_match_phy_device,
-		.read_status	= as21xxx_read_status,
-		.get_features	= as21xxx_get_features,
-		.config_aneg	= as21xxx_config_aneg,
-		.validate_aneg	= as21xxx_validate_aneg,
-		.led_brightness_set = as21xxx_led_brightness_set,
-		.led_hw_is_supported = as21xxx_led_hw_is_supported,
-		.led_hw_control_set = as21xxx_led_hw_control_set,
-		.led_hw_control_get = as21xxx_led_hw_control_get,
-		.led_polarity_set = as21xxx_led_polarity_set,
-	},
-	{
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21011PB1),
-		.name		= "Aeonsemi AS21011PB1",
-		.probe		= as21xxx_probe,
-		.match_phy_device = as21xxx_match_phy_device,
-		.read_status	= as21xxx_read_status,
-		.get_features	= as21xxx_get_features,
-		.config_aneg	= as21xxx_config_aneg,
-		.validate_aneg	= as21xxx_validate_aneg,
-		.led_brightness_set = as21xxx_led_brightness_set,
-		.led_hw_is_supported = as21xxx_led_hw_is_supported,
-		.led_hw_control_set = as21xxx_led_hw_control_set,
-		.led_hw_control_get = as21xxx_led_hw_control_get,
-		.led_polarity_set = as21xxx_led_polarity_set,
-	},
-	{
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21010PB1),
-		.name		= "Aeonsemi AS21010PB1",
-		.probe		= as21xxx_probe,
-		.match_phy_device = as21xxx_match_phy_device,
-		.read_status	= as21xxx_read_status,
-		.get_features	= as21xxx_get_features,
-		.config_aneg	= as21xxx_config_aneg,
-		.validate_aneg	= as21xxx_validate_aneg,
-		.led_brightness_set = as21xxx_led_brightness_set,
-		.led_hw_is_supported = as21xxx_led_hw_is_supported,
-		.led_hw_control_set = as21xxx_led_hw_control_set,
-		.led_hw_control_get = as21xxx_led_hw_control_get,
-		.led_polarity_set = as21xxx_led_polarity_set,
-	},
-	{
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21010JB1),
-		.name		= "Aeonsemi AS21010JB1",
-		.probe		= as21xxx_probe,
-		.match_phy_device = as21xxx_match_phy_device,
-		.read_status	= as21xxx_read_status,
-		.get_features	= as21xxx_get_features,
-		.config_aneg	= as21xxx_config_aneg,
-		.validate_aneg	= as21xxx_validate_aneg,
-		.led_brightness_set = as21xxx_led_brightness_set,
-		.led_hw_is_supported = as21xxx_led_hw_is_supported,
-		.led_hw_control_set = as21xxx_led_hw_control_set,
-		.led_hw_control_get = as21xxx_led_hw_control_get,
-		.led_polarity_set = as21xxx_led_polarity_set,
-	},
-	{
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21210PB1),
-		.name		= "Aeonsemi AS21210PB1",
-		.probe		= as21xxx_probe,
-		.match_phy_device = as21xxx_match_phy_device,
-		.read_status	= as21xxx_read_status,
-		.get_features	= as21xxx_get_features,
-		.config_aneg	= as21xxx_config_aneg,
-		.validate_aneg	= as21xxx_validate_aneg,
-		.led_brightness_set = as21xxx_led_brightness_set,
-		.led_hw_is_supported = as21xxx_led_hw_is_supported,
-		.led_hw_control_set = as21xxx_led_hw_control_set,
-		.led_hw_control_get = as21xxx_led_hw_control_get,
-		.led_polarity_set = as21xxx_led_polarity_set,
-	},
-	{
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21510JB1),
-		.name		= "Aeonsemi AS21510JB1",
-		.probe		= as21xxx_probe,
-		.match_phy_device = as21xxx_match_phy_device,
-		.read_status	= as21xxx_read_status,
-		.get_features	= as21xxx_get_features,
-		.config_aneg	= as21xxx_config_aneg,
-		.validate_aneg	= as21xxx_validate_aneg,
-		.led_brightness_set = as21xxx_led_brightness_set,
-		.led_hw_is_supported = as21xxx_led_hw_is_supported,
-		.led_hw_control_set = as21xxx_led_hw_control_set,
-		.led_hw_control_get = as21xxx_led_hw_control_get,
-		.led_polarity_set = as21xxx_led_polarity_set,
-	},
-	{
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21510PB1),
-		.name		= "Aeonsemi AS21510PB1",
-		.probe		= as21xxx_probe,
-		.match_phy_device = as21xxx_match_phy_device,
-		.read_status	= as21xxx_read_status,
-		.get_features	= as21xxx_get_features,
-		.config_aneg	= as21xxx_config_aneg,
-		.validate_aneg	= as21xxx_validate_aneg,
-		.led_brightness_set = as21xxx_led_brightness_set,
-		.led_hw_is_supported = as21xxx_led_hw_is_supported,
-		.led_hw_control_set = as21xxx_led_hw_control_set,
-		.led_hw_control_get = as21xxx_led_hw_control_get,
-		.led_polarity_set = as21xxx_led_polarity_set,
-	},
-	{
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21511JB1),
-		.name		= "Aeonsemi AS21511JB1",
-		.probe		= as21xxx_probe,
-		.match_phy_device = as21xxx_match_phy_device,
-		.read_status	= as21xxx_read_status,
-		.get_features	= as21xxx_get_features,
-		.config_aneg	= as21xxx_config_aneg,
-		.validate_aneg	= as21xxx_validate_aneg,
-		.led_brightness_set = as21xxx_led_brightness_set,
-		.led_hw_is_supported = as21xxx_led_hw_is_supported,
-		.led_hw_control_set = as21xxx_led_hw_control_set,
-		.led_hw_control_get = as21xxx_led_hw_control_get,
-		.led_polarity_set = as21xxx_led_polarity_set,
-	},
-	{
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21210JB1),
-		.name		= "Aeonsemi AS21210JB1",
-		.probe		= as21xxx_probe,
-		.match_phy_device = as21xxx_match_phy_device,
-		.read_status	= as21xxx_read_status,
-		.get_features	= as21xxx_get_features,
-		.config_aneg	= as21xxx_config_aneg,
-		.validate_aneg	= as21xxx_validate_aneg,
-		.led_brightness_set = as21xxx_led_brightness_set,
-		.led_hw_is_supported = as21xxx_led_hw_is_supported,
-		.led_hw_control_set = as21xxx_led_hw_control_set,
-		.led_hw_control_get = as21xxx_led_hw_control_get,
-		.led_polarity_set = as21xxx_led_polarity_set,
-	},
-	{
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21511PB1),
-		.name		= "Aeonsemi AS21511PB1",
-		.probe		= as21xxx_probe,
-		.match_phy_device = as21xxx_match_phy_device,
-		.read_status	= as21xxx_read_status,
-		.get_features	= as21xxx_get_features,
-		.config_aneg	= as21xxx_config_aneg,
-		.validate_aneg	= as21xxx_validate_aneg,
-		.led_brightness_set = as21xxx_led_brightness_set,
-		.led_hw_is_supported = as21xxx_led_hw_is_supported,
-		.led_hw_control_set = as21xxx_led_hw_control_set,
-		.led_hw_control_get = as21xxx_led_hw_control_get,
-		.led_polarity_set = as21xxx_led_polarity_set,
-	},
+	AEON_PHY_DRIVER(0x75009402, AS21011JB1),
+	AEON_PHY_DRIVER(0x75009412, AS21011PB1),
+	AEON_PHY_DRIVER(0x75009422, AS21010JB1),
+	AEON_PHY_DRIVER(0x75009432, AS21010PB1),
+	AEON_PHY_DRIVER(0x75009442, AS21511JB1),
+	AEON_PHY_DRIVER(0x75009452, AS21511PB1),
+	AEON_PHY_DRIVER(0x75009462, AS21510JB1),
+	AEON_PHY_DRIVER(0x75009472, AS21510PB1),
+	AEON_PHY_DRIVER(0x75009482, AS21210JB1),
+	AEON_PHY_DRIVER(0x75009492, AS21210PB1),
 };
 module_phy_driver(as21xxx_drivers);
 

-- 
2.56.0

