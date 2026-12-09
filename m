Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789374;
	b=4Pe3Nm2h467qOYDJJvXOvleAF3gKs7N/gS3ZAvprxL1Nn+Po+L1R+Cr7lSolQMDvA7Y8
	 c2UIg3/WUl4XBwJ5LOb0lZK/+fPlmXvS5zs3qWemX78wbAcXVRoehWbpQSQuEOqsXZE7g
	 Hs/mHV+2rZkh3KJ9ENjWkTAisAYa0NnrMrcQU4Nm197FAsFsf6VXoja2edoBEFDNbDttk
	 REftmcMnxj/WP+AIGBunRWHCa6rjc6qmRcCmju4GAmT0IPKU905vjG5EcxKF5MvOblD8W
	 Oo0TJhizTOwZrLc/sor9oMHT5bXRx9Fi0lCvCI08hrCc0WaOgfiCD6ObkHj9/edZfJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789374;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=0BnrtLjHSkIMFhGY32n6QiThuXo3Cno1j4cnll3jFn4=;
	b=O+lXqkrNAghDfE6rxor/VbQ22zmrIPUpBi6nOVlvaLDLQemDVRLKKntRGwCCqt5aO1im
	 ukKvVZUAmsNselplEr4oeI+6EVUWDqB8wESl+CO5wG5zeBlN1+R7+mOMOSxVpcNxBetlX
	 rYBWTSOXcxX7iV9qdbRE6Qx1v0sqVbxY1nnKampyov95sml0wUHE25l9OSoY/BWMqYKD2
	 miQxNhpMu6iR1EasmBIzE5FXA0v+G82oimbf9CYejDo2PWMzuzPN81JHYdCdch5vU82tu
	 r4YC/ZrOiSz63Wmb97AchBM4qYH5IOnytkWku/RGz+cjYKL8RzHbaoX7NMEtGmK3iUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ma4pnqmg;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B7660A261F;
	Wed,  9 Dec 2026 04:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B7660A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ma4pnqmg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789372;
	bh=sqr1I4cgPjZZ7EVoQ9uaA6MuSM3qdgajzIOo3yyx0Hk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ma4pnqmgac8U+NRKZKmQK7ngV5Zza3vdkr6zJRAFdofD+KPAjtfvfpUZ8Y4U8+wKR
	 aD1GCMKkCLO790+RVKVCPEYvwPsLPTfeMsWNy4VlllUaiwYcXMor64eMoovEJymMA6
	 31l+2OZQg6hTbXSaaCh85f/NxxLOQK5jqQ8TCZ6syG4MooP1Jy1aWuR2ECdjBhbE6j
	 5D78X1GXnEywimrlqUbscYw7ESraFTe5nmcLis4NLW9CnPU/OKi2lbN0VijNBC6pts
	 JNjCzfC60jHGv22ihk2t9USIlVbOmUqZulAM2OtqBwVTasBV712Oqiu5/rss2FYBk8
	 RnfNYIeIiqwMQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D49DA17E0C9E;
	Wed, 09 Dec 2026 05:09:31 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:20 +0200
Subject: [PATCH net-next 19/23] net: phy: as21xxx: Drive AS22xxx LEDs via
 IPC SET_LED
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
Message-Id: <20261209-as21xxx-gen2-v1-19-f38c790f65bb@collabora.com>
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

On AS22xxx the LEDs are meant to be driven by the firmware through the
IPC SET_LED command rather than by writing the vendor LED registers
directly.

The IPC takes a mode enumerated differently from the LED event, and it
carries the modes of all the LEDs, the polarity bitmap and the blink
rate in a single command, with no way to read them back.  Keep a shadow
copy of the last configuration sent, and push a known one when the
firmware comes up so that the shadow copy matches the hardware.

This is only done when the DT describes the LEDs, in which case they
start from the driver's default configuration rather than from whatever
the firmware set up.  Otherwise, the firmware defaults are left
untouched.

All LED events supported on AS21xxx are mapped, so the set of usable
triggers is unchanged.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 204 +++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 200 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 35b9a39c236f..7b098460c7ad 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -137,6 +137,13 @@
 #define PHY_VENDOR_AEONSEMI		0x75009400
 
 #define AEON_MAX_LEDS			5
+/* Payload of CMD_SET_LED: one mode for each LED followed by the polarity
+ * bitmap and the blink rate shared by every LED.
+ */
+#define AEON_IPC_LED_POLARITY_PARAM	AEON_MAX_LEDS
+#define AEON_IPC_LED_BLINK_PARAM	(AEON_MAX_LEDS + 1)
+#define AEON_IPC_LED_NUM_PARAM		(AEON_MAX_LEDS + 2)
+
 #define AEON_IPC_DELAY			10000
 #define AEON_IPC_TIMEOUT		(AEON_IPC_DELAY * 100)
 #define AEON_IPC_DATA_NUM_REGISTERS	8
@@ -173,6 +180,7 @@ enum aeon_led_event {
 	VEND1_LED_REG_A_EVENT_ON_FD_BLINK_COLLISION,
 	VEND1_LED_REG_A_EVENT_ON,
 	VEND1_LED_REG_A_EVENT_OFF,
+	VEND1_LED_REG_A_EVENT_MAX, /* number of supported events */
 };
 
 struct aeon_led_pattern_info {
@@ -203,11 +211,12 @@ struct aeon_priv {
 	bool parity_status;
 	/* Protect concurrent IPC access */
 	struct mutex ipc_lock;
-	/* Shadow of the LED configuration, holding the LED events, which
-	 * the firmware may reset behind our back. Access is serialized by
-	 * phydev->lock.
+	/* Shadow of the LED configuration. With the IPC as the LED backend,
+	 * it holds what was last pushed, as the IPC offers no way to read it
+	 * back. Otherwise it holds the LED events, which the firmware may
+	 * reset behind our back. Access is serialized by phydev->lock.
 	 */
-	u16 led_cfg[AEON_MAX_LEDS];
+	u16 led_cfg[AEON_IPC_LED_NUM_PARAM];
 };
 
 /**
@@ -1489,6 +1498,171 @@ static const struct aeon_phy_data as21xxx_model_data = {
 	.post_fw_setup = as21xxx_post_fw_setup,
 };
 
+/* The IPC does not take the LED event directly but a mode of its own,
+ * enumerated in a different order.
+ */
+enum as22xxx_ipc_led_mode {
+	AS22XXX_IPC_LED_MODE_OFF = 0x0,
+	AS22XXX_IPC_LED_ON_NG_BLINK_ACT,
+	AS22XXX_IPC_LED_ON_FE_GE_BLINK_ACT,
+	AS22XXX_IPC_LED_LINK_EST,
+	AS22XXX_IPC_LED_TX_RX_ACT,
+	AS22XXX_IPC_LED_LINK_EST_BLINK_ACT,
+	AS22XXX_IPC_LED_ON_NG_BLINK_FE_GE,
+	AS22XXX_IPC_LED_ON_FE_GE,
+	AS22XXX_IPC_LED_ON_NG,
+	AS22XXX_IPC_LED_ON_FD,
+	AS22XXX_IPC_LED_ON_COLL,
+	AS22XXX_IPC_LED_TX_ACT,
+	AS22XXX_IPC_LED_RX_ACT,
+	AS22XXX_IPC_LED_ON_2P5G,
+	AS22XXX_IPC_LED_ON_1000BT,
+	AS22XXX_IPC_LED_ON_5G,
+	AS22XXX_IPC_LED_LINK_EST_BLINK_RX,
+	AS22XXX_IPC_LED_ON_100TX,
+	AS22XXX_IPC_LED_ON_10BT,
+	AS22XXX_IPC_LED_ON_10G,
+	AS22XXX_IPC_LED_ON_FD_BLINK_COLL,
+	AS22XXX_IPC_LED_MODE_ON,
+};
+
+enum as22xxx_ipc_led_blink_rate {
+	AS22XXX_IPC_LED_BLINK_RATE_15_625HZ = 0x1,
+	AS22XXX_IPC_LED_BLINK_RATE_7_8125HZ,
+	AS22XXX_IPC_LED_BLINK_RATE_3_9063HZ,
+	AS22XXX_IPC_LED_BLINK_RATE_1_9531HZ,
+	AS22XXX_IPC_LED_BLINK_RATE_0_97656HZ,
+	AS22XXX_IPC_LED_BLINK_RATE_0_48828HZ,
+};
+
+/* Every LED event must be mapped. Any hole would silently default to
+ * AS22XXX_IPC_LED_MODE_OFF, turning the LED off on set_event() and making
+ * get_event() potentially report the wrong event.
+ */
+static const u16 as22xxx_led_event_to_mode[] = {
+	[VEND1_LED_REG_A_EVENT_ON_10] = AS22XXX_IPC_LED_ON_10BT,
+	[VEND1_LED_REG_A_EVENT_ON_100] = AS22XXX_IPC_LED_ON_100TX,
+	[VEND1_LED_REG_A_EVENT_ON_1000] = AS22XXX_IPC_LED_ON_1000BT,
+	[VEND1_LED_REG_A_EVENT_ON_2500] = AS22XXX_IPC_LED_ON_2P5G,
+	[VEND1_LED_REG_A_EVENT_ON_5000] = AS22XXX_IPC_LED_ON_5G,
+	[VEND1_LED_REG_A_EVENT_ON_10000] = AS22XXX_IPC_LED_ON_10G,
+	[VEND1_LED_REG_A_EVENT_ON_FE_GE] = AS22XXX_IPC_LED_ON_FE_GE,
+	[VEND1_LED_REG_A_EVENT_ON_NG] = AS22XXX_IPC_LED_ON_NG,
+	[VEND1_LED_REG_A_EVENT_ON_FULL_DUPLEX] = AS22XXX_IPC_LED_ON_FD,
+	[VEND1_LED_REG_A_EVENT_ON_COLLISION] = AS22XXX_IPC_LED_ON_COLL,
+	[VEND1_LED_REG_A_EVENT_BLINK_TX] = AS22XXX_IPC_LED_TX_ACT,
+	[VEND1_LED_REG_A_EVENT_BLINK_RX] = AS22XXX_IPC_LED_RX_ACT,
+	[VEND1_LED_REG_A_EVENT_BLINK_ACT] = AS22XXX_IPC_LED_TX_RX_ACT,
+	[VEND1_LED_REG_A_EVENT_ON_LINK] = AS22XXX_IPC_LED_LINK_EST,
+	[VEND1_LED_REG_A_EVENT_ON_LINK_BLINK_ACT] = AS22XXX_IPC_LED_LINK_EST_BLINK_ACT,
+	[VEND1_LED_REG_A_EVENT_ON_LINK_BLINK_RX] = AS22XXX_IPC_LED_LINK_EST_BLINK_RX,
+	[VEND1_LED_REG_A_EVENT_ON_FE_GE_BLINK_ACT] = AS22XXX_IPC_LED_ON_FE_GE_BLINK_ACT,
+	[VEND1_LED_REG_A_EVENT_ON_NG_BLINK_ACT] = AS22XXX_IPC_LED_ON_NG_BLINK_ACT,
+	[VEND1_LED_REG_A_EVENT_ON_NG_BLINK_FE_GE] = AS22XXX_IPC_LED_ON_NG_BLINK_FE_GE,
+	[VEND1_LED_REG_A_EVENT_ON_FD_BLINK_COLLISION] = AS22XXX_IPC_LED_ON_FD_BLINK_COLL,
+	[VEND1_LED_REG_A_EVENT_ON] = AS22XXX_IPC_LED_MODE_ON,
+	[VEND1_LED_REG_A_EVENT_OFF] = AS22XXX_IPC_LED_MODE_OFF,
+};
+
+static_assert(ARRAY_SIZE(as22xxx_led_event_to_mode) == VEND1_LED_REG_A_EVENT_MAX,
+	      "as22xxx_led_event_to_mode[] must cover all LED events");
+
+/* LED configuration pushed when the firmware comes up */
+static const u16 as22xxx_led_default_cfg[AEON_IPC_LED_NUM_PARAM] = {
+	[0] = AS22XXX_IPC_LED_ON_NG_BLINK_ACT,
+	[1] = AS22XXX_IPC_LED_ON_FE_GE_BLINK_ACT,
+	[2] = AS22XXX_IPC_LED_LINK_EST,
+	[3] = AS22XXX_IPC_LED_TX_RX_ACT,
+	[4] = AS22XXX_IPC_LED_LINK_EST_BLINK_ACT,
+	[AEON_IPC_LED_POLARITY_PARAM] = 0, /* all active high */
+	[AEON_IPC_LED_BLINK_PARAM] = AS22XXX_IPC_LED_BLINK_RATE_3_9063HZ,
+};
+
+static int as22xxx_led_push_cfg(struct phy_device *phydev)
+{
+	struct aeon_priv *priv = phydev->priv;
+
+	return aeon_ipc_send_msg(phydev, IPC_CMD_SET_LED, priv->led_cfg,
+				 sizeof(priv->led_cfg), NULL);
+}
+
+static int as22xxx_led_update(struct phy_device *phydev, unsigned int param,
+			      u16 val)
+{
+	struct aeon_priv *priv = phydev->priv;
+	u16 old;
+	int ret;
+
+	lockdep_assert_held(&phydev->lock);
+
+	if (param >= AEON_IPC_LED_NUM_PARAM)
+		return -EINVAL;
+
+	old = priv->led_cfg[param];
+	priv->led_cfg[param] = val;
+
+	ret = as22xxx_led_push_cfg(phydev);
+	if (ret)
+		priv->led_cfg[param] = old;
+
+	return ret;
+}
+
+static int as22xxx_led_set_event(struct phy_device *phydev, u8 index,
+				 enum aeon_led_event event)
+{
+	if (event >= ARRAY_SIZE(as22xxx_led_event_to_mode))
+		return -EINVAL;
+
+	return as22xxx_led_update(phydev, index,
+				  as22xxx_led_event_to_mode[event]);
+}
+
+static int as22xxx_led_get_event(struct phy_device *phydev, u8 index)
+{
+	struct aeon_priv *priv = phydev->priv;
+	int event;
+
+	for (event = 0; event < ARRAY_SIZE(as22xxx_led_event_to_mode); event++)
+		if (as22xxx_led_event_to_mode[event] == priv->led_cfg[index])
+			return event;
+
+	return -EINVAL;
+}
+
+static int as22xxx_led_set_polarity(struct phy_device *phydev, u8 index,
+				    bool active_low)
+{
+	struct aeon_priv *priv = phydev->priv;
+	u16 val;
+	int ret;
+
+	/* Unlike the other LED callbacks, phylib invokes this one without
+	 * holding phydev->lock, while the LEDs registered before this one may
+	 * already be driven concurrently.
+	 */
+	mutex_lock(&phydev->lock);
+
+	val = priv->led_cfg[AEON_IPC_LED_POLARITY_PARAM];
+
+	if (active_low)
+		val |= BIT(index);
+	else
+		val &= ~BIT(index);
+
+	ret = as22xxx_led_update(phydev, AEON_IPC_LED_POLARITY_PARAM, val);
+
+	mutex_unlock(&phydev->lock);
+
+	return ret;
+}
+
+static const struct aeon_led_ops as22xxx_led_ops = {
+	.set_event = as22xxx_led_set_event,
+	.get_event = as22xxx_led_get_event,
+	.set_polarity = as22xxx_led_set_polarity,
+};
+
 static int as22xxx_dpc_fsm_start(struct phy_device *phydev, bool enable)
 {
 	u16 data[3];
@@ -1503,8 +1677,29 @@ static int as22xxx_dpc_fsm_start(struct phy_device *phydev, bool enable)
 
 static int as22xxx_post_fw_setup(struct phy_device *phydev)
 {
+	struct aeon_priv *priv = phydev->priv;
 	int ret;
 
+	/* The IPC gives no way to read the LED configuration back, so push a
+	 * known one to make sure the shadow copy matches the hardware.
+	 *
+	 * Only do so when the device tree describes the LEDs. Without any
+	 * registered LED none of the led_ops can be invoked and the shadow
+	 * copy is never used, so the firmware default LED behavior can be
+	 * left untouched.
+	 */
+	struct device_node *leds __free(device_node) =
+		of_get_child_by_name(phydev->mdio.dev.of_node, "leds");
+
+	if (leds) {
+		memcpy(priv->led_cfg, as22xxx_led_default_cfg,
+		       sizeof(priv->led_cfg));
+
+		ret = as22xxx_led_push_cfg(phydev);
+		if (ret)
+			return ret;
+	}
+
 	ret = aeon_dpc_ra_enable(phydev);
 	if (ret)
 		return ret;
@@ -1532,6 +1727,7 @@ static const struct aeon_phy_data as22xxx_data = {
 	.keeps_generic_phy_id = true,
 	.override_modes = as22xxx_override_modes,
 	.num_override_modes = ARRAY_SIZE(as22xxx_override_modes),
+	.led_ops = &as22xxx_led_ops,
 	.post_fw_setup = as22xxx_post_fw_setup,
 };
 

-- 
2.56.0

