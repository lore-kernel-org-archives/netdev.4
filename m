Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789368;
	b=prxqbEAcEQWcUxjsHyDWjyK/+06nUS+fTPb6GnfPLFhY1FuuKYqeiwNqIyOUf9NPGN1c
	 5T5ugmmTrpPXMmSnL4RPaaHCuKCQsyTV1vFo95ObJi+A+qxEKAJwt2GIod1+YZVAbt+Wn
	 s0Rjuljs3Q7D4NP59WJ9ACD18gVlkOjcWM7tRvmkPolFTxIVX3oGpxFqRpUY0D6hPX2u2
	 qO9xIzQQLMhKDllD0TrheyWZ8JDhFLWOhBPYRjp1JkJ76pYoruh6piEUPHnndJub1gzUi
	 hISEYZpG98eTP+xDLPtIAwnaXTEBwiJNk9QtKLdrqH8XoWD3gPih8vJZoaI8HLaTsVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789368;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=m+xr/57sLXU+oegulyaxyCxYmCPAcTftAz80aDtcVAg=;
	b=m6NMIyxBZueGHBlgfirWkaC8Bwi0PLZ5lOj6DmGaZ6hl7FSZ/pcHHY+JatMSqZyR2EHY
	 wdbnYtxrDxAgrxge9RGp6eIkeUXk81ey6oOido4fkE0IkLSvj5fyBtd5JV9LXUMgpWADy
	 7ibzG3A9DF7fSVlEqX7RP2x10qvxi3wruc5/pqnDafXADHHqMXoGD5sSZI5OmkhL0xwsI
	 nrKrrL/22LkIED+5Rgt6rf7kSUeyxifQXiMJ7QbHJxCC70omgt+WjdjUEEGrc81Pcnx1J
	 8JSDm0GvctvOgXf03f6cx8pW5ikAIZ5od/yFNtwPJizBy24p7L9aiFCZJXnZsLdpPuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=f5M2+pvO;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D2B606A69A;
	Wed,  9 Dec 2026 04:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D2B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=f5M2+pvO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789366;
	bh=d4F1lkUpIgYOklz7K4i+LRJY4L5Meq56AEm+J1K2ylg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=f5M2+pvO7j3ns13zdploq/XQkvSw0RrtjepiaJmOOEBf265dbfTysovDdo40nWpP1
	 3QtLmJRXk+p+1NvemysQaG5Ju1n2amT3wfP5cvfS8dn9nMA7CqUi5l2iBJ7oe1aXGN
	 Scxk3/jR1Y56JzLfVyfDDhdEVQHe9eXVpeYUqEJ+sEvVh2ZV2i2jJD4qRwornyo0s1
	 f7lchHOi7bKvGO4KhG8xZf0mFpoOW0O492UyFN86FIBfRwyTqtFUOAjmiZ0x1JUIsl
	 L/7BlswhVfeSVaBRrSk6Z2cCyHp5Nvgiy88IQzl8G1/gAawBMzZTVAh8XCA0R2+y6T
	 dZToR6PCA12TA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 61DB117E0939;
	Wed, 09 Dec 2026 05:09:26 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:13 +0200
Subject: [PATCH net-next 12/23] net: phy: as21xxx: Use aeon_ prefix for
 generation independent code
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
Message-Id: <20261209-as21xxx-gen2-v1-12-f38c790f65bb@collabora.com>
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

The driver uses aeon_ for generation independent code (firmware load,
IPC transport) and as21xxx_ for AS21xxx specific code.

The link/status, autoneg and LED helpers, along with the private data,
the LED event enum and pattern table, the driver array and the device ID
table, are not AS21xxx specific and will be shared with the upcoming
AS22xxx, so rename them to the aeon_ prefix.

No functional change intended.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 123 +++++++++++++++++++++++-----------------------
 1 file changed, 61 insertions(+), 62 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 221199857827..e4e439bdc4ac 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -143,7 +143,7 @@
 #define AEON_CPU_CTRL_FW_LOAD		(BIT(4) | BIT(2) | BIT(1) | BIT(0))
 #define AEON_CPU_CTRL_FW_START		BIT(0)
 
-enum as21xxx_led_event {
+enum aeon_led_event {
 	VEND1_LED_REG_A_EVENT_ON_10 = 0x0,
 	VEND1_LED_REG_A_EVENT_ON_100,
 	VEND1_LED_REG_A_EVENT_ON_1000,
@@ -168,12 +168,12 @@ enum as21xxx_led_event {
 	VEND1_LED_REG_A_EVENT_OFF,
 };
 
-struct as21xxx_led_pattern_info {
+struct aeon_led_pattern_info {
 	unsigned int pattern;
 	u16 val;
 };
 
-struct as21xxx_priv {
+struct aeon_priv {
 	bool parity_status;
 	/* Protect concurrent IPC access */
 	struct mutex ipc_lock;
@@ -184,7 +184,7 @@ struct as21xxx_priv {
 	u16 led_cfg[AEON_MAX_LEDS];
 };
 
-static const struct as21xxx_led_pattern_info as21xxx_led_supported_pattern[] = {
+static const struct aeon_led_pattern_info aeon_led_supported_pattern[] = {
 	{
 		.pattern = BIT(TRIGGER_NETDEV_LINK_10),
 		.val = VEND1_LED_REG_A_EVENT_ON_10
@@ -424,7 +424,7 @@ static int aeon_ipc_wait_cmd(struct phy_device *phydev, bool parity_status)
 }
 
 static int aeon_ipc_send_cmd(struct phy_device *phydev,
-			     struct as21xxx_priv *priv,
+			     struct aeon_priv *priv,
 			     u16 cmd, u16 *ret_sts)
 {
 	bool curr_parity;
@@ -477,7 +477,7 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 			     u16 opcode, u16 *data, unsigned int data_len,
 			     u16 *ret_data)
 {
-	struct as21xxx_priv *priv = phydev->priv;
+	struct aeon_priv *priv = phydev->priv;
 	unsigned int ret_size;
 	u16 cmd, ret_sts;
 	int ret;
@@ -548,7 +548,7 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 }
 
 static int aeon_ipc_noop(struct phy_device *phydev,
-			 struct as21xxx_priv *priv, u16 *ret_sts)
+			 struct aeon_priv *priv, u16 *ret_sts)
 {
 	u16 cmd;
 
@@ -564,7 +564,7 @@ static int aeon_ipc_noop(struct phy_device *phydev,
  * we make sure we are sync for every next cmd.
  */
 static int aeon_ipc_sync_parity(struct phy_device *phydev,
-				struct as21xxx_priv *priv)
+				struct aeon_priv *priv)
 {
 	u16 ret_sts;
 	int ret;
@@ -630,7 +630,7 @@ static int aeon_dpc_ra_enable(struct phy_device *phydev)
 
 static int as21xxx_probe(struct phy_device *phydev)
 {
-	struct as21xxx_priv *priv;
+	struct aeon_priv *priv;
 	int ret, i, event;
 
 	priv = devm_kzalloc_obj(&phydev->mdio.dev, *priv);
@@ -671,7 +671,7 @@ static int as21xxx_probe(struct phy_device *phydev)
 	return aeon_dpc_ra_enable(phydev);
 }
 
-static int as21xxx_get_features(struct phy_device *phydev)
+static int aeon_get_features(struct phy_device *phydev)
 {
 	int ret;
 
@@ -692,7 +692,7 @@ static int as21xxx_get_features(struct phy_device *phydev)
 	return 0;
 }
 
-static int as21xxx_read_link(struct phy_device *phydev)
+static int aeon_read_link(struct phy_device *phydev)
 {
 	int bmcr, status;
 
@@ -728,7 +728,7 @@ static int as21xxx_read_link(struct phy_device *phydev)
 	return 0;
 }
 
-static int as21xxx_read_lpa(struct phy_device *phydev)
+static int aeon_read_lpa(struct phy_device *phydev)
 {
 	int lpa, lpagb;
 
@@ -776,7 +776,7 @@ static int as21xxx_read_lpa(struct phy_device *phydev)
 
 static int as21xxx_led_restore(struct phy_device *phydev)
 {
-	struct as21xxx_priv *priv = phydev->priv;
+	struct aeon_priv *priv = phydev->priv;
 	int i, event, ret;
 
 	for (i = 0; i < AEON_MAX_LEDS; i++) {
@@ -803,7 +803,7 @@ static int as21xxx_led_restore(struct phy_device *phydev)
 /* An unrecognised speed status leaves phydev->speed untouched and holds the
  * link down until the status settles.
  */
-static int as21xxx_read_speed(struct phy_device *phydev)
+static int aeon_read_speed(struct phy_device *phydev)
 {
 	int val;
 
@@ -840,12 +840,12 @@ static int as21xxx_read_speed(struct phy_device *phydev)
 	return 0;
 }
 
-static int as21xxx_read_status(struct phy_device *phydev)
+static int aeon_read_status(struct phy_device *phydev)
 {
 	int old_link = phydev->link;
 	int ret;
 
-	ret = as21xxx_read_link(phydev);
+	ret = aeon_read_link(phydev);
 	if (ret)
 		return ret;
 
@@ -873,14 +873,14 @@ static int as21xxx_read_status(struct phy_device *phydev)
 		if (!phydev->link)
 			return 0;
 
-		return as21xxx_read_speed(phydev);
+		return aeon_read_speed(phydev);
 	}
 
 	phydev->speed = SPEED_UNKNOWN;
 	phydev->duplex = DUPLEX_UNKNOWN;
 	linkmode_zero(phydev->lp_advertising);
 
-	/* as21xxx_read_link() reports link up only once autoneg completed */
+	/* aeon_read_link() reports link up only once autoneg completed */
 	if (!phydev->link)
 		return 0;
 
@@ -889,11 +889,11 @@ static int as21xxx_read_status(struct phy_device *phydev)
 	 * Take it from VEND1_SPEED_STATUS, which the firmware keeps up to
 	 * date in all cases.
 	 */
-	ret = as21xxx_read_speed(phydev);
+	ret = aeon_read_speed(phydev);
 	if (ret || !phydev->link)
 		return ret;
 
-	ret = as21xxx_read_lpa(phydev);
+	ret = aeon_read_lpa(phydev);
 	if (ret)
 		return ret;
 
@@ -964,8 +964,8 @@ static int aeon_top_speed_idx(const unsigned long *advertising)
 	return -1;
 }
 
-static int as21xxx_validate_aneg(struct phy_device *phydev,
-				 const unsigned long *advertising)
+static int aeon_validate_aneg(struct phy_device *phydev,
+			      const unsigned long *advertising)
 {
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(required) = {};
 	int i = aeon_top_speed_idx(advertising);
@@ -996,8 +996,7 @@ static int as21xxx_validate_aneg(struct phy_device *phydev,
 	return linkmode_subset(required, advertising) ? 0 : -EINVAL;
 }
 
-static int as21xxx_check_and_restart_aneg(struct phy_device *phydev,
-					  bool restart)
+static int aeon_check_and_restart_aneg(struct phy_device *phydev, bool restart)
 {
 	int ret, i;
 
@@ -1042,7 +1041,7 @@ static int as21xxx_check_and_restart_aneg(struct phy_device *phydev,
 	return aeon_restart_aneg(phydev);
 }
 
-static int as21xxx_config_aneg(struct phy_device *phydev)
+static int aeon_config_aneg(struct phy_device *phydev)
 {
 	int ret;
 
@@ -1057,13 +1056,13 @@ static int as21xxx_config_aneg(struct phy_device *phydev)
 	if (ret < 0)
 		return ret;
 
-	return as21xxx_check_and_restart_aneg(phydev, ret > 0);
+	return aeon_check_and_restart_aneg(phydev, ret > 0);
 }
 
-static int as21xxx_led_brightness_set(struct phy_device *phydev,
-				      u8 index, enum led_brightness value)
+static int aeon_led_brightness_set(struct phy_device *phydev,
+				   u8 index, enum led_brightness value)
 {
-	struct as21xxx_priv *priv = phydev->priv;
+	struct aeon_priv *priv = phydev->priv;
 	u16 val = VEND1_LED_REG_A_EVENT_OFF;
 	int ret;
 
@@ -1083,25 +1082,25 @@ static int as21xxx_led_brightness_set(struct phy_device *phydev,
 	return ret;
 }
 
-static int as21xxx_led_hw_is_supported(struct phy_device *phydev, u8 index,
-				       unsigned long rules)
+static int aeon_led_hw_is_supported(struct phy_device *phydev, u8 index,
+				    unsigned long rules)
 {
 	int i;
 
 	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
-	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
-		if (rules == as21xxx_led_supported_pattern[i].pattern)
+	for (i = 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++)
+		if (rules == aeon_led_supported_pattern[i].pattern)
 			return 0;
 
 	return -EOPNOTSUPP;
 }
 
-static int as21xxx_led_hw_control_get(struct phy_device *phydev, u8 index,
-				      unsigned long *rules)
+static int aeon_led_hw_control_get(struct phy_device *phydev, u8 index,
+				   unsigned long *rules)
 {
-	struct as21xxx_priv *priv = phydev->priv;
+	struct aeon_priv *priv = phydev->priv;
 	int i, val;
 
 	if (index >= AEON_MAX_LEDS)
@@ -1112,9 +1111,9 @@ static int as21xxx_led_hw_control_get(struct phy_device *phydev, u8 index,
 	 */
 	val = priv->led_cfg[index];
 
-	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
-		if (val == as21xxx_led_supported_pattern[i].val) {
-			*rules = as21xxx_led_supported_pattern[i].pattern;
+	for (i = 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++)
+		if (val == aeon_led_supported_pattern[i].val) {
+			*rules = aeon_led_supported_pattern[i].pattern;
 			return 0;
 		}
 
@@ -1122,23 +1121,23 @@ static int as21xxx_led_hw_control_get(struct phy_device *phydev, u8 index,
 	return -EINVAL;
 }
 
-static int as21xxx_led_hw_control_set(struct phy_device *phydev, u8 index,
-				      unsigned long rules)
+static int aeon_led_hw_control_set(struct phy_device *phydev, u8 index,
+				   unsigned long rules)
 {
-	struct as21xxx_priv *priv = phydev->priv;
+	struct aeon_priv *priv = phydev->priv;
 	int i, ret;
 	u16 val;
 
 	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
-	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
-		if (rules == as21xxx_led_supported_pattern[i].pattern) {
-			val = as21xxx_led_supported_pattern[i].val;
+	for (i = 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++)
+		if (rules == aeon_led_supported_pattern[i].pattern) {
+			val = aeon_led_supported_pattern[i].val;
 			break;
 		}
 
-	if (i == ARRAY_SIZE(as21xxx_led_supported_pattern))
+	if (i == ARRAY_SIZE(aeon_led_supported_pattern))
 		return -EOPNOTSUPP;
 
 	ret = phy_modify_mmd(phydev, MDIO_MMD_VEND1,
@@ -1151,8 +1150,8 @@ static int as21xxx_led_hw_control_set(struct phy_device *phydev, u8 index,
 	return ret;
 }
 
-static int as21xxx_led_polarity_set(struct phy_device *phydev, int index,
-				    unsigned long modes)
+static int aeon_led_polarity_set(struct phy_device *phydev, int index,
+				 unsigned long modes)
 {
 	bool led_active_low = false;
 	u16 mask, val = 0;
@@ -1186,7 +1185,7 @@ static int as21xxx_led_polarity_set(struct phy_device *phydev, int index,
 static int as21xxx_match_phy_device(struct phy_device *phydev,
 				    const struct phy_driver *phydrv)
 {
-	struct as21xxx_priv *priv;
+	struct aeon_priv *priv;
 	u16 ret_sts;
 	u32 phy_id;
 	int ret;
@@ -1265,18 +1264,18 @@ static int as21xxx_match_phy_device(struct phy_device *phydev,
 		.name			= "Aeonsemi " #_model,		\
 		.probe			= as21xxx_probe,		\
 		.match_phy_device	= as21xxx_match_phy_device,	\
-		.read_status		= as21xxx_read_status,		\
-		.get_features		= as21xxx_get_features,		\
-		.config_aneg		= as21xxx_config_aneg,		\
-		.validate_aneg		= as21xxx_validate_aneg,	\
-		.led_brightness_set	= as21xxx_led_brightness_set,	\
-		.led_hw_is_supported	= as21xxx_led_hw_is_supported,	\
-		.led_hw_control_set	= as21xxx_led_hw_control_set,	\
-		.led_hw_control_get	= as21xxx_led_hw_control_get,	\
-		.led_polarity_set	= as21xxx_led_polarity_set,	\
+		.read_status		= aeon_read_status,		\
+		.get_features		= aeon_get_features,		\
+		.config_aneg		= aeon_config_aneg,		\
+		.validate_aneg		= aeon_validate_aneg,		\
+		.led_brightness_set	= aeon_led_brightness_set,	\
+		.led_hw_is_supported	= aeon_led_hw_is_supported,	\
+		.led_hw_control_set	= aeon_led_hw_control_set,	\
+		.led_hw_control_get	= aeon_led_hw_control_get,	\
+		.led_polarity_set	= aeon_led_polarity_set,	\
 	}
 
-static struct phy_driver as21xxx_drivers[] = {
+static struct phy_driver aeon_drivers[] = {
 	{
 		/* PHY expose in C45 as 0x7500 0x9410
 		 * before firmware is loaded.
@@ -1298,13 +1297,13 @@ static struct phy_driver as21xxx_drivers[] = {
 	AEON_PHY_DRIVER(0x75009482, AS21210JB1),
 	AEON_PHY_DRIVER(0x75009492, AS21210PB1),
 };
-module_phy_driver(as21xxx_drivers);
+module_phy_driver(aeon_drivers);
 
-static struct mdio_device_id __maybe_unused as21xxx_tbl[] = {
+static struct mdio_device_id __maybe_unused aeon_tbl[] = {
 	{ PHY_ID_MATCH_VENDOR(PHY_VENDOR_AEONSEMI) },
 	{ }
 };
-MODULE_DEVICE_TABLE(mdio, as21xxx_tbl);
+MODULE_DEVICE_TABLE(mdio, aeon_tbl);
 
 MODULE_DESCRIPTION("Aeonsemi AS21xxx PHY driver");
 MODULE_AUTHOR("Christian Marangi <ansuelsmth@gmail.com>");

-- 
2.56.0

