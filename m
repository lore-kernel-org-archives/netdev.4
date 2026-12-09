Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789370;
	b=AG69He+QPs5DGSVFCmS/WwFGHsbjOm3cWPN0daui5OXcmPsSd6ap5Y8BQIQH4F32/F9S
	 9LoOjB2bN8ObEQ04dWTV2Yo0zKA93stDmijfbZ3yaRXsI0rE+/mArISMtXparcpW/pGky
	 dZqwILSv2Iv9pjDDl5e7vrIiZA8eELspXYSWYfAUeden7jhPzz2S3MLDtiaW9ASAVKO1X
	 ZKeXI6AxyPBGzFHbeNaYI1Zo1ITPLaZF7ZzCqjBDlJm+0aRanH2//UAI2nE9lh8hSO6QA
	 QumkV1xTS/TfqWdc03A762MxUu2nbW/IUhBfeQnB8Om/Gy8YaJoQANEs0MWW8ZmwuPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789370;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=30cUkQ5e2XgTixSHgvMN4CoSnhYG5VUGYAVC9xMrxR4=;
	b=y9WUZpRkEJXY+gngEq4zmyP+30+rJS7snZDO+BpL+qDEQMqeBvc9lThYiNJvhf5F2Uv8
	 n3K3zIHkc2aXxRcYJrDA3Jgzh+L/qovQLVjsnXZezkcO/Mvpt7OO2Bj9BFcppXDfjd2It
	 LRmLkITalKBlxWUN5bj4D6yh0apR+KDrwdjsRgxhSbU9tJ9V2UduCX0ht7s+IkBAe27iv
	 BQ2Wi4CpVQE4B9eEadZytlmMVB8+JScD2bZlqSRnN8UZt63SZBfw9oRHkRhXsURLGcZ8z
	 pRwgwOwMk4Eo3rqe03C90rzo44OZjnvSSUbjhlAHD0hzEVH2U2TX9F20ofQcrexDNSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OVApNxFF;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4424D60A2609;
	Wed,  9 Dec 2026 04:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4424D60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OVApNxFF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789368;
	bh=XVVgy2s0QyTvSVl/W+DDHJRDQrr6SpQcWADoa0T5+Jk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=OVApNxFFLypsNSDENFtcgJC/bnp3/q3kqW5zQ0GWg2UqEbSwwdNLxh1SUwlqZv2on
	 c25/1HseUraxfzXj6jCBFIxLToFrveJXmukt+KvbhQQqSgooEhgbKAZQG6DbsDQnBY
	 MAA+2Xo+SpRSR2s0YY0dZcBO6G1dtvuzORJzOLc/pvjylMmixI5PV/qOxID4Q7cZNZ
	 KiEEa6jYwqG1XId3Tk4wLOJeeSAkYvYksTWLU0viGkabl8fdv6bPT3Xnmyt7fKU+/Q
	 N49ykPJeB0pu9yFIU/BUus74fPeM9ZfWTPG56eRDUrfNkHM5SOHCLg5ciuj/WZv03L
	 WCnxtg9+D8j3g==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B4DFD17E005A;
	Wed, 09 Dec 2026 05:09:28 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:16 +0200
Subject: [PATCH net-next 15/23] net: phy: as21xxx: Move LED register access
 to aeon_led_ops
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
Message-Id: <20261209-as21xxx-gen2-v1-15-f38c790f65bb@collabora.com>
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

On upcoming AS22xxx PHYs the LEDs are meant to be driven by the firmware
through a dedicated IPC command rather than by writing the vendor LED
registers directly.

Introduce a generation-specific LED backend infrastructure so that the
translation from trigger rules to LED events stays shared, while
applying an event to an LED, reading it back, and setting its polarity
become generation-specific.  Additionally, change the type of the LED
event stored in struct aeon_led_pattern_info and of the event locals
passed to set_event() from u16 to enum aeon_led_event, matching the
aeon_led_ops prototypes.

Implement aeon_led_ops for AS21xxx so that it keeps writing the LED
registers.  Note the existing enum aeon_led_event is kept as the
reference event space; backends that don't program the LED registers
directly are expected to translate it to their own representation.

No functional change intended.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 214 ++++++++++++++++++++++++++++++++--------------
 1 file changed, 149 insertions(+), 65 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 98a78e39abed..5994ae77d695 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -169,7 +169,26 @@ enum aeon_led_event {
 
 struct aeon_led_pattern_info {
 	unsigned int pattern;
-	u16 val;
+	enum aeon_led_event val;
+};
+
+/**
+ * struct aeon_led_ops - Generation specific LED backend
+ *
+ * @set_event: Apply @event, one of enum aeon_led_event, to the LED at @index
+ * @get_event: Return the enum aeon_led_event currently set on the LED at
+ *	@index, or a negative error code
+ * @set_polarity: Drive the LED at @index active low or active high
+ * @restore: Optional, re-apply the LED configuration the firmware may have
+ *	reset. Return 0 or a negative error code
+ */
+struct aeon_led_ops {
+	int (*set_event)(struct phy_device *phydev, u8 index,
+			 enum aeon_led_event event);
+	int (*get_event)(struct phy_device *phydev, u8 index);
+	int (*set_polarity)(struct phy_device *phydev, u8 index,
+			    bool active_low);
+	int (*restore)(struct phy_device *phydev);
 };
 
 struct aeon_priv {
@@ -192,6 +211,7 @@ struct aeon_priv {
  * @override_modes: 10/100/1000BASE-T link modes advertised by the firmware,
  *	which cannot be reliably read from the hardware.
  * @num_override_modes: Number of entries in @override_modes.
+ * @led_ops: Generation specific LED backend.
  * @post_fw_setup: Hook that runs once the firmware is known to be up and
  *	answering IPC commands.
  */
@@ -199,6 +219,7 @@ struct aeon_phy_data {
 	bool is_generic_phy_id;
 	const int *override_modes;
 	int num_override_modes;
+	const struct aeon_led_ops *led_ops;
 	int (*post_fw_setup)(struct phy_device *phydev);
 };
 
@@ -798,30 +819,14 @@ static int aeon_read_lpa(struct phy_device *phydev)
 	return 0;
 }
 
-static int as21xxx_led_restore(struct phy_device *phydev)
+static int aeon_led_restore(struct phy_device *phydev)
 {
-	struct aeon_priv *priv = phydev->priv;
-	int i, event, ret;
+	const struct aeon_phy_data *data = aeon_get_data(phydev);
 
-	for (i = 0; i < AEON_MAX_LEDS; i++) {
-		event = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_LED_REG(i));
-		if (event < 0)
-			return event;
+	if (!data->led_ops || !data->led_ops->restore)
+		return 0;
 
-		event = FIELD_GET(VEND1_LED_REG_A_EVENT, event);
-
-		if (event == priv->led_cfg[i])
-			continue;
-
-		ret = phy_modify_mmd(phydev, MDIO_MMD_VEND1, VEND1_LED_REG(i),
-				     VEND1_LED_REG_A_EVENT,
-				     FIELD_PREP(VEND1_LED_REG_A_EVENT,
-						priv->led_cfg[i]));
-		if (ret)
-			return ret;
-	}
-
-	return 0;
+	return data->led_ops->restore(phydev);
 }
 
 /* An unrecognised speed status leaves phydev->speed untouched and holds the
@@ -877,7 +882,7 @@ static int aeon_read_status(struct phy_device *phydev)
 	 * link comes up, so restore them on link changes.
 	 */
 	if (old_link != phydev->link) {
-		ret = as21xxx_led_restore(phydev);
+		ret = aeon_led_restore(phydev);
 		if (ret)
 			return ret;
 	}
@@ -1086,31 +1091,30 @@ static int aeon_config_aneg(struct phy_device *phydev)
 static int aeon_led_brightness_set(struct phy_device *phydev,
 				   u8 index, enum led_brightness value)
 {
-	struct aeon_priv *priv = phydev->priv;
-	u16 val = VEND1_LED_REG_A_EVENT_OFF;
-	int ret;
+	const struct aeon_phy_data *data = aeon_get_data(phydev);
+	enum aeon_led_event event = VEND1_LED_REG_A_EVENT_OFF;
+
+	if (!data->led_ops || !data->led_ops->set_event)
+		return -EOPNOTSUPP;
 
 	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	if (value)
-		val = VEND1_LED_REG_A_EVENT_ON;
+		event = VEND1_LED_REG_A_EVENT_ON;
 
-	ret = phy_modify_mmd(phydev, MDIO_MMD_VEND1,
-			     VEND1_LED_REG(index),
-			     VEND1_LED_REG_A_EVENT,
-			     FIELD_PREP(VEND1_LED_REG_A_EVENT, val));
-	if (!ret)
-		priv->led_cfg[index] = val;
-
-	return ret;
+	return data->led_ops->set_event(phydev, index, event);
 }
 
 static int aeon_led_hw_is_supported(struct phy_device *phydev, u8 index,
 				    unsigned long rules)
 {
+	const struct aeon_phy_data *data = aeon_get_data(phydev);
 	int i;
 
+	if (!data->led_ops || !data->led_ops->set_event)
+		return -EOPNOTSUPP;
+
 	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
@@ -1124,16 +1128,18 @@ static int aeon_led_hw_is_supported(struct phy_device *phydev, u8 index,
 static int aeon_led_hw_control_get(struct phy_device *phydev, u8 index,
 				   unsigned long *rules)
 {
-	struct aeon_priv *priv = phydev->priv;
+	const struct aeon_phy_data *data = aeon_get_data(phydev);
 	int i, val;
 
+	if (!data->led_ops || !data->led_ops->get_event)
+		return -EOPNOTSUPP;
+
 	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
-	/* Report the shadow copy, as the hardware may hold the events reset
-	 * by the firmware until they get restored.
-	 */
-	val = priv->led_cfg[index];
+	val = data->led_ops->get_event(phydev, index);
+	if (val < 0)
+		return val;
 
 	for (i = 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++)
 		if (val == aeon_led_supported_pattern[i].val) {
@@ -1148,39 +1154,38 @@ static int aeon_led_hw_control_get(struct phy_device *phydev, u8 index,
 static int aeon_led_hw_control_set(struct phy_device *phydev, u8 index,
 				   unsigned long rules)
 {
-	struct aeon_priv *priv = phydev->priv;
-	int i, ret;
-	u16 val;
+	const struct aeon_phy_data *data = aeon_get_data(phydev);
+	enum aeon_led_event event;
+	int i;
+
+	if (!data->led_ops || !data->led_ops->set_event)
+		return -EOPNOTSUPP;
 
 	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
 	for (i = 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++)
 		if (rules == aeon_led_supported_pattern[i].pattern) {
-			val = aeon_led_supported_pattern[i].val;
+			event = aeon_led_supported_pattern[i].val;
 			break;
 		}
 
 	if (i == ARRAY_SIZE(aeon_led_supported_pattern))
 		return -EOPNOTSUPP;
 
-	ret = phy_modify_mmd(phydev, MDIO_MMD_VEND1,
-			     VEND1_LED_REG(index),
-			     VEND1_LED_REG_A_EVENT,
-			     FIELD_PREP(VEND1_LED_REG_A_EVENT, val));
-	if (!ret)
-		priv->led_cfg[index] = val;
-
-	return ret;
+	return data->led_ops->set_event(phydev, index, event);
 }
 
 static int aeon_led_polarity_set(struct phy_device *phydev, int index,
 				 unsigned long modes)
 {
+	const struct aeon_phy_data *data = aeon_get_data(phydev);
 	bool led_active_low = false;
-	u16 mask, val = 0;
 	u32 mode;
 
+	if (!data->led_ops || !data->led_ops->set_polarity)
+		return -EOPNOTSUPP;
+
 	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
@@ -1197,13 +1202,7 @@ static int aeon_led_polarity_set(struct phy_device *phydev, int index,
 		}
 	}
 
-	mask = VEND1_GLB_CPU_CTRL_LED_POLARITY(index);
-	if (led_active_low)
-		val = VEND1_GLB_CPU_CTRL_LED_POLARITY(index);
-
-	return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
-			      VEND1_GLB_REG_CPU_CTRL,
-			      mask, val);
+	return data->led_ops->set_polarity(phydev, index, led_active_low);
 }
 
 static int aeon_match_phy_device(struct phy_device *phydev,
@@ -1281,10 +1280,94 @@ static const int as21xxx_override_modes[] = {
 	ETHTOOL_LINK_MODE_1000baseT_Full_BIT,
 };
 
+static int as21xxx_led_read_event(struct phy_device *phydev, u8 index)
+{
+	int val;
+
+	val = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_LED_REG(index));
+	if (val < 0)
+		return val;
+
+	return FIELD_GET(VEND1_LED_REG_A_EVENT, val);
+}
+
+static int as21xxx_led_write_event(struct phy_device *phydev, u8 index,
+				   enum aeon_led_event event)
+{
+	return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
+			      VEND1_LED_REG(index),
+			      VEND1_LED_REG_A_EVENT,
+			      FIELD_PREP(VEND1_LED_REG_A_EVENT, event));
+}
+
+static int as21xxx_led_set_event(struct phy_device *phydev, u8 index,
+				 enum aeon_led_event event)
+{
+	struct aeon_priv *priv = phydev->priv;
+	int ret;
+
+	ret = as21xxx_led_write_event(phydev, index, event);
+	if (!ret)
+		priv->led_cfg[index] = event;
+
+	return ret;
+}
+
+/* Report the shadow copy, as the hardware may hold the events reset by the
+ * firmware until they get restored.
+ */
+static int as21xxx_led_get_event(struct phy_device *phydev, u8 index)
+{
+	struct aeon_priv *priv = phydev->priv;
+
+	return priv->led_cfg[index];
+}
+
+static int as21xxx_led_restore(struct phy_device *phydev)
+{
+	struct aeon_priv *priv = phydev->priv;
+	int i, event, ret;
+
+	for (i = 0; i < AEON_MAX_LEDS; i++) {
+		event = as21xxx_led_read_event(phydev, i);
+		if (event < 0)
+			return event;
+
+		if (event == priv->led_cfg[i])
+			continue;
+
+		ret = as21xxx_led_write_event(phydev, i, priv->led_cfg[i]);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int as21xxx_led_set_polarity(struct phy_device *phydev, u8 index,
+				    bool active_low)
+{
+	u16 val = 0;
+
+	if (active_low)
+		val = VEND1_GLB_CPU_CTRL_LED_POLARITY(index);
+
+	return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
+			      VEND1_GLB_REG_CPU_CTRL,
+			      VEND1_GLB_CPU_CTRL_LED_POLARITY(index), val);
+}
+
+static const struct aeon_led_ops as21xxx_led_ops = {
+	.set_event = as21xxx_led_set_event,
+	.get_event = as21xxx_led_get_event,
+	.set_polarity = as21xxx_led_set_polarity,
+	.restore = as21xxx_led_restore,
+};
+
 static int as21xxx_post_fw_setup(struct phy_device *phydev)
 {
 	struct aeon_priv *priv = phydev->priv;
-	int ret, i, event;
+	int ret, i;
 
 	/* Enable PTP clk if not already Enabled */
 	ret = phy_set_bits_mmd(phydev, MDIO_MMD_VEND1, VEND1_PTP_CLK,
@@ -1296,11 +1379,11 @@ static int as21xxx_post_fw_setup(struct phy_device *phydev)
 	 * restored after the firmware resets them.
 	 */
 	for (i = 0; i < AEON_MAX_LEDS; i++) {
-		event = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_LED_REG(i));
-		if (event < 0)
-			return event;
+		ret = as21xxx_led_read_event(phydev, i);
+		if (ret < 0)
+			return ret;
 
-		priv->led_cfg[i] = FIELD_GET(VEND1_LED_REG_A_EVENT, event);
+		priv->led_cfg[i] = ret;
 	}
 
 	return aeon_dpc_ra_enable(phydev);
@@ -1314,6 +1397,7 @@ static const struct aeon_phy_data as21xxx_model_data = {
 	.is_generic_phy_id = false,
 	.override_modes = as21xxx_override_modes,
 	.num_override_modes = ARRAY_SIZE(as21xxx_override_modes),
+	.led_ops = &as21xxx_led_ops,
 	.post_fw_setup = as21xxx_post_fw_setup,
 };
 

-- 
2.56.0

