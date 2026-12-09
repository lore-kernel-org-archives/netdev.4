Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789371;
	b=OJr0UJ5pcHmUO6SJBQ1vbs88NeJ+EkWuD/DAfci898idi93IeINghlNF/nhDP/Gehq2F
	 LVtMvLPmR8JfdNDdGVtEqlwGNV+w8e9Lxz7zlzcYsLrdbHB5wM4xj63OlaE4kEylUNPoF
	 Zk5XdyNsaalCyP0Nceb+CA4GZnCY8w7BizeFm6P/cAlFeaTwvKyrOSJbwmQzrCDkg5/3q
	 zKjIIwzAqfhzvoXSEpwwuBAwGDYOzMyAdR9+9u3oidQ1H5gGbHBqCnO8RwuUEWQ3z9yW1
	 YGtPUtsXFhGrdyLb3eCnK5J7qdFqLxdRyb3p03PKlQ9DYEov0DWY3H3fxdL8VrLqx5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789371;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=mq7xEjLDCJFmdpEWPpGgXnMAGn07hAaKiPxzlNYQn1A=;
	b=rDtRdE55hkP1S7X7ruLb1JUG472h4BsSnWgSWSuUPOBxUFp2hGS/WduxpldyEK/8xTiE
	 ylgvUhb5e6gIqocPpP5CzXKIDajyf8SnAxOlvNZ/Q1wCB0VmM+Vf4Ph14v2+rPYwm3yE7
	 57epXlNOYXEjiKbGK2cYcxtGswaVDEXM+GonBIg7FjSNO98ctZzbr0V92F8Tlmg/VJK4i
	 sqkmTueHoXGOMHfjtXInnUcad5S1TtlwsulKOMccrjvP3A0tUSqgzaML2d2q0ii3hyVFJ
	 gIdjY/K1NYlQKBzUm82+J8bQ+7zptDlNNadmz4rQwARI/MbZTfEGu4o/gm54EcsmrwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZdPbPsEc;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4264D60A2610;
	Wed,  9 Dec 2026 04:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4264D60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZdPbPsEc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789369;
	bh=YS6ZVey39ltoesm31WVtHSkNBGi4CP4xb19PobK+XrI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZdPbPsEcyHtzV0+iFMhVBGt12I6wr7cOlNkRilIfaxYnsl4J30MpsKmC76f9R33wC
	 gBtgimlrILnH1CkUzaczMFepnzWY9FjSDGMiHTn7x5TaidzfyAKpVbqp1Iyz+8xm6V
	 pfUAb8pqGO8mVMHvT/5mD9SOMXOHawthFvjp6SSeHYh2SKnMpMqPOueF0+HQCKro1U
	 bk3UcIkOn7sLb9cFxXMJdedm1bbjQ+t/ouZwEJUiGLSupTj9hHYVoeFAu2DGmYy/BN
	 lwmWpKbdKeB64xAUt8ZMnbPzIuxbiq5sIyinDl7lmk8+4qOsFKkU97UJzQMjj5FhXL
	 DUXkt6I21WTFg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7F29717E0883;
	Wed, 09 Dec 2026 05:09:29 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:17 +0200
Subject: [PATCH net-next 16/23] net: phy: as21xxx: Ignore unsupported
 speeds in LED patterns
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
Message-Id: <20261209-as21xxx-gen2-v1-16-f38c790f65bb@collabora.com>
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

Several LED patterns combine link speed rules, e.g. those for 10M, 100M
and 1G, or for 2.5G, 5G and 10G, and the rules have to match them
exactly.  The netdev trigger only exposes the link speed rules of the
speeds the device supports, though.  Hence the patterns relying on any
other speed can never be selected from userspace, like the 10M, 100M and
1G ones on a PHY lacking 10M support, or the 2.5G, 5G and 10G ones on a
PHY limited to 5G.  The trigger then falls back to blinking the LED in
software instead.  Reading the hardware control state back also reports
rules the trigger does not expose.

Ignore the link speed rules of the speeds the PHY does not support when
matching the patterns, and when reporting the rules of the current
event.  Skip the patterns relying only on unsupported speeds, which
could otherwise match a request without any link speed rule.

This makes the patterns without the 10M rule, added for PHYs lacking 10M
support, redundant, so drop them.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 129 ++++++++++++++++++++++++++++++++++------------
 1 file changed, 97 insertions(+), 32 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 5994ae77d695..ca91db4925ce 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -257,11 +257,6 @@ static const struct aeon_led_pattern_info aeon_led_supported_pattern[] = {
 		.pattern = BIT(TRIGGER_NETDEV_LINK),
 		.val = VEND1_LED_REG_A_EVENT_ON_LINK
 	},
-	{
-		.pattern = BIT(TRIGGER_NETDEV_LINK_100) |
-			   BIT(TRIGGER_NETDEV_LINK_1000),
-		.val = VEND1_LED_REG_A_EVENT_ON_FE_GE
-	},
 	{
 		.pattern = BIT(TRIGGER_NETDEV_LINK_10) |
 			   BIT(TRIGGER_NETDEV_LINK_100) |
@@ -332,13 +327,6 @@ static const struct aeon_led_pattern_info aeon_led_supported_pattern[] = {
 			   BIT(TRIGGER_NETDEV_RX),
 		.val = VEND1_LED_REG_A_EVENT_ON_LINK_BLINK_RX
 	},
-	{
-		.pattern = BIT(TRIGGER_NETDEV_LINK_100) |
-			   BIT(TRIGGER_NETDEV_LINK_1000) |
-			   BIT(TRIGGER_NETDEV_TX) |
-			   BIT(TRIGGER_NETDEV_RX),
-		.val = VEND1_LED_REG_A_EVENT_ON_FE_GE_BLINK_ACT
-	},
 	{
 		.pattern = BIT(TRIGGER_NETDEV_LINK_10) |
 			   BIT(TRIGGER_NETDEV_LINK_100) |
@@ -1106,11 +1094,88 @@ static int aeon_led_brightness_set(struct phy_device *phydev,
 	return data->led_ops->set_event(phydev, index, event);
 }
 
+/* Link speed rules the patterns may be made of */
+#define AEON_LED_LINK_SPEEDS	(BIT(TRIGGER_NETDEV_LINK_10) |		\
+				 BIT(TRIGGER_NETDEV_LINK_100) |		\
+				 BIT(TRIGGER_NETDEV_LINK_1000) |	\
+				 BIT(TRIGGER_NETDEV_LINK_2500) |	\
+				 BIT(TRIGGER_NETDEV_LINK_5000) |	\
+				 BIT(TRIGGER_NETDEV_LINK_10000))
+
+/* The netdev trigger only exposes the link speed rules of the supported
+ * speeds, so return the other ones, to be ignored in the patterns.
+ */
+static unsigned long aeon_led_ignored_speeds(struct phy_device *phydev)
+{
+	struct ethtool_link_ksettings ks;
+	unsigned long speeds = 0;
+	unsigned int mode;
+
+	for_each_set_bit(mode, phydev->supported,
+			 __ETHTOOL_LINK_MODE_MASK_NBITS) {
+		ethtool_params_from_link_mode(&ks, mode);
+
+		switch (ks.base.speed) {
+		case SPEED_10:
+			speeds |= BIT(TRIGGER_NETDEV_LINK_10);
+			break;
+		case SPEED_100:
+			speeds |= BIT(TRIGGER_NETDEV_LINK_100);
+			break;
+		case SPEED_1000:
+			speeds |= BIT(TRIGGER_NETDEV_LINK_1000);
+			break;
+		case SPEED_2500:
+			speeds |= BIT(TRIGGER_NETDEV_LINK_2500);
+			break;
+		case SPEED_5000:
+			speeds |= BIT(TRIGGER_NETDEV_LINK_5000);
+			break;
+		case SPEED_10000:
+			speeds |= BIT(TRIGGER_NETDEV_LINK_10000);
+			break;
+		}
+	}
+
+	return AEON_LED_LINK_SPEEDS & ~speeds;
+}
+
+/* Return the rules a pattern boils down to without the ignored speeds, or
+ * 0 if it only relies on ignored speeds and thus cannot be selected.
+ */
+static unsigned long aeon_led_pattern_rules(unsigned long pattern,
+					    unsigned long ignored)
+{
+	if ((pattern & AEON_LED_LINK_SPEEDS) &&
+	    !(pattern & AEON_LED_LINK_SPEEDS & ~ignored))
+		return 0;
+
+	return pattern & ~ignored;
+}
+
+static const struct aeon_led_pattern_info *
+aeon_led_find_pattern(struct phy_device *phydev, unsigned long rules)
+{
+	unsigned long ignored = aeon_led_ignored_speeds(phydev);
+	const struct aeon_led_pattern_info *info;
+	unsigned long pattern_rules;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++) {
+		info = &aeon_led_supported_pattern[i];
+
+		pattern_rules = aeon_led_pattern_rules(info->pattern, ignored);
+		if (pattern_rules && pattern_rules == rules)
+			return info;
+	}
+
+	return NULL;
+}
+
 static int aeon_led_hw_is_supported(struct phy_device *phydev, u8 index,
 				    unsigned long rules)
 {
 	const struct aeon_phy_data *data = aeon_get_data(phydev);
-	int i;
 
 	if (!data->led_ops || !data->led_ops->set_event)
 		return -EOPNOTSUPP;
@@ -1118,17 +1183,15 @@ static int aeon_led_hw_is_supported(struct phy_device *phydev, u8 index,
 	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
-	for (i = 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++)
-		if (rules == aeon_led_supported_pattern[i].pattern)
-			return 0;
-
-	return -EOPNOTSUPP;
+	return aeon_led_find_pattern(phydev, rules) ? 0 : -EOPNOTSUPP;
 }
 
 static int aeon_led_hw_control_get(struct phy_device *phydev, u8 index,
 				   unsigned long *rules)
 {
 	const struct aeon_phy_data *data = aeon_get_data(phydev);
+	const struct aeon_led_pattern_info *info;
+	unsigned long ignored, pattern_rules;
 	int i, val;
 
 	if (!data->led_ops || !data->led_ops->get_event)
@@ -1141,13 +1204,21 @@ static int aeon_led_hw_control_get(struct phy_device *phydev, u8 index,
 	if (val < 0)
 		return val;
 
-	for (i = 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++)
-		if (val == aeon_led_supported_pattern[i].val) {
-			*rules = aeon_led_supported_pattern[i].pattern;
+	ignored = aeon_led_ignored_speeds(phydev);
+
+	for (i = 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++) {
+		info = &aeon_led_supported_pattern[i];
+		if (val != info->val)
+			continue;
+
+		pattern_rules = aeon_led_pattern_rules(info->pattern, ignored);
+		if (pattern_rules) {
+			*rules = pattern_rules;
 			return 0;
 		}
+	}
 
-	/* Should be impossible */
+	/* No pattern describes the event with the supported speeds */
 	return -EINVAL;
 }
 
@@ -1155,8 +1226,7 @@ static int aeon_led_hw_control_set(struct phy_device *phydev, u8 index,
 				   unsigned long rules)
 {
 	const struct aeon_phy_data *data = aeon_get_data(phydev);
-	enum aeon_led_event event;
-	int i;
+	const struct aeon_led_pattern_info *info;
 
 	if (!data->led_ops || !data->led_ops->set_event)
 		return -EOPNOTSUPP;
@@ -1164,16 +1234,11 @@ static int aeon_led_hw_control_set(struct phy_device *phydev, u8 index,
 	if (index >= AEON_MAX_LEDS)
 		return -EINVAL;
 
-	for (i = 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++)
-		if (rules == aeon_led_supported_pattern[i].pattern) {
-			event = aeon_led_supported_pattern[i].val;
-			break;
-		}
-
-	if (i == ARRAY_SIZE(aeon_led_supported_pattern))
+	info = aeon_led_find_pattern(phydev, rules);
+	if (!info)
 		return -EOPNOTSUPP;
 
-	return data->led_ops->set_event(phydev, index, event);
+	return data->led_ops->set_event(phydev, index, info->val);
 }
 
 static int aeon_led_polarity_set(struct phy_device *phydev, int index,

-- 
2.56.0

