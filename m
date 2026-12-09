Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786608;
	b=BpG8G+qnIw70r9Fn9e2/46g82nPuNjJ/PzagkkTkbwvovouWBnO1G/WxzmCvm3u0Qhrb
	 QJpwNX/QcvODqYstFKyhrUxpNUEaq949a5PhMsexXAmqo/UnUIDQqsnN35FBDkz28Snuy
	 8QnmpxJ971AJ+ZPQu4WX3kN1C40vSDjQiZh8Yrpufh0Hwv3PgEn/VGnUBYOO+kMlGvME1
	 TEk30L02Wi8+TKbySf6t71Pq+NuPWBc9qhQ/t+I623ow/qtpki7IcAOFmDu45K/kpkaKW
	 bj2E1b9onn8aFG/0KsBMEXfAFBqGp+ddNfgJ0LLQbdWQST0mr2ZQ/tzma2bWOs01wmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786608;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=l4XijNjgznaW5jEXhoF6NIypIwvJSuktUrCTPnLbFdM=;
	b=VLc2lnumv5UuppQu5h3GRF0XBLulPAlAHpOannGtJCAoWLkcS5Z6IWGcaAoqtNwK8dHW
	 49XKGzHc5a00oZFOyt8EJXHg7ctvlZKmIeEnyFBDjyHazZPe++u1QKRanOX8jRunvvARO
	 ovDw9UurS5mSL6hWs6rYk6XKalBGa6fcdam1B7c/Yrae3HlVqzycQKE6sAleSCYSQM2I+
	 Nl4KuYgH8LqqB9UM3icCeTYVGjbvg/HEfxInWXzDCuhT43CZh3lAVVFLE/DlcW/cmcsXS
	 gGg5nxm45YiXym1LklY+JeidzlHzYV3dGl9BUM/QebB9WP9oBaCLbRs3eXYDyxkSQ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dWbhyv7u;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A77606A68B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A77606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dWbhyv7u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786606;
	bh=Xu6WJSOogI1S9f6LsoExbARP148gFDBk9Y4Ix6xD/oU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dWbhyv7u6iHgH3btZr878umT6z39EBGzVa6jP1MHEre9uI1ks8t08teXdFdvHvrwo
	 oisah9zdy9PWuXl8HRQd3gUE8AwfEhLImrFOKSnDNrcFgzjYD4CGtGU15b0t1KHlDt
	 wknQcgNrb6M624bqfE92iby7A/IDOVCtW+YbRp6d9fSLheCJav+QIajHimH50bYmCe
	 Q3zEJBHS9PjZgFpvddG4Uyril8e2jw73xBrUAUTYzjHSf/Ri8jjVnGUB4An4pbb6iH
	 ohKGytZuZkGcjnzq2Ojz+E1Lq1bFmSUWBcT5wbCbEQQIWeF90MCzCfrK4UnaqPBiZ3
	 OfP4Um7e5vMsg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8F58917E39D9;
	Wed, 09 Dec 2026 04:23:26 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:56 +0200
Subject: [PATCH net v2 10/11] net: phy: as21xxx: Configure autoneg
 advertisement via IPC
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
Message-Id: <20261209-as21xxx-fixes-v2-10-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

The PHY does not properly support the Clause 45 auto-negotiation
registers, hence restricting the advertisement from userspace does not
have the expected outcome on the wire.  For example, setting it to
2500baseT/Full will confuse the peer, as 5000baseT/Full still shows up
in the link partner advertised link modes.  Even worse, setting it to
100baseT/Full + 1000baseT/Full will end up with a broken link, because
the peer would only see the unrelated 2500baseT/Full + 5000baseT/Full
modes.

Implement the .config_aneg() callback, passing the highest advertised
speed to the firmware.  The related IPC command only takes a top speed,
and every slower speed the PHY supports is advertised along with it.
Advertisements that cannot be described this way, i.e. lacking some of
the slower speeds, are extended to all speeds up to the highest
advertised one.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 145 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 145 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 018d8d6b3418..772218503003 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -112,6 +112,18 @@
 #define IPC_CFG_PARAM_DIRECT_TEMP_MON	0x11
 #define IPC_CFG_PARAM_DIRECT_WOL	0x12
 
+/* Sub command of IPC_CFG_PARAM_DIRECT_CU_AN */
+#define IPC_CU_AN_RESTART		0xa
+#define IPC_CU_AN_TOP_SPD		0xc
+
+/* Argument of IPC_CU_AN_TOP_SPD */
+#define IPC_CU_AN_TOP_SPD_10		BIT(1)
+#define IPC_CU_AN_TOP_SPD_100		BIT(2)
+#define IPC_CU_AN_TOP_SPD_1000		BIT(3)
+#define IPC_CU_AN_TOP_SPD_2500		BIT(4)
+#define IPC_CU_AN_TOP_SPD_5000		BIT(5)
+#define IPC_CU_AN_TOP_SPD_10000		BIT(6)
+
 /* Sub command of CMD_TEMP_MON */
 #define IPC_CMD_TEMP_MON_GET		0x4
 
@@ -871,6 +883,129 @@ static int as21xxx_read_status(struct phy_device *phydev)
 	return 0;
 }
 
+static int aeon_restart_aneg(struct phy_device *phydev)
+{
+	u16 data[3];
+
+	data[0] = IPC_CFG_PARAM_DIRECT;
+	data[1] = IPC_CFG_PARAM_DIRECT_CU_AN;
+	data[2] = IPC_CU_AN_RESTART;
+
+	return aeon_ipc_send_msg(phydev, IPC_CMD_CFG_PARAM, data,
+				 sizeof(data), NULL);
+}
+
+static int aeon_set_top_speed(struct phy_device *phydev, u16 top_spd)
+{
+	u16 data[4];
+
+	data[0] = IPC_CFG_PARAM_DIRECT;
+	data[1] = IPC_CFG_PARAM_DIRECT_CU_AN;
+	data[2] = IPC_CU_AN_TOP_SPD;
+	data[3] = top_spd;
+
+	return aeon_ipc_send_msg(phydev, IPC_CMD_CFG_PARAM, data,
+				 sizeof(data), NULL);
+}
+
+/* Highest speed first, the firmware is given the fastest advertised one */
+static const struct {
+	u16 top_spd;
+	int full;
+	int half;	/* -1 if not applicable */
+} aeon_top_speeds[] = {
+	{ IPC_CU_AN_TOP_SPD_10000, ETHTOOL_LINK_MODE_10000baseT_Full_BIT, -1 },
+	{ IPC_CU_AN_TOP_SPD_5000, ETHTOOL_LINK_MODE_5000baseT_Full_BIT, -1 },
+	{ IPC_CU_AN_TOP_SPD_2500, ETHTOOL_LINK_MODE_2500baseT_Full_BIT, -1 },
+	{ IPC_CU_AN_TOP_SPD_1000, ETHTOOL_LINK_MODE_1000baseT_Full_BIT,
+	  ETHTOOL_LINK_MODE_1000baseT_Half_BIT },
+	{ IPC_CU_AN_TOP_SPD_100, ETHTOOL_LINK_MODE_100baseT_Full_BIT,
+	  ETHTOOL_LINK_MODE_100baseT_Half_BIT },
+	{ IPC_CU_AN_TOP_SPD_10, ETHTOOL_LINK_MODE_10baseT_Full_BIT,
+	  ETHTOOL_LINK_MODE_10baseT_Half_BIT },
+};
+
+/* Returns the index of the highest advertised speed in aeon_top_speeds[],
+ * or -1 if none of the BASE-T speeds is advertised.
+ */
+static int aeon_top_speed_idx(const unsigned long *advertising)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(aeon_top_speeds); i++) {
+		if (linkmode_test_bit(aeon_top_speeds[i].full, advertising) ||
+		    (aeon_top_speeds[i].half >= 0 &&
+		     linkmode_test_bit(aeon_top_speeds[i].half, advertising)))
+			return i;
+	}
+
+	return -1;
+}
+
+static int as21xxx_check_and_restart_aneg(struct phy_device *phydev,
+					  bool restart)
+{
+	int ret, i;
+
+	if (!restart) {
+		ret = phy_read_mmd(phydev, MDIO_MMD_AN, MDIO_CTRL1);
+		if (ret < 0)
+			return ret;
+
+		if (!(ret & MDIO_AN_CTRL1_ENABLE))
+			restart = true;
+	}
+
+	if (!restart)
+		return 0;
+
+	/* The C45 autoneg registers are not fully supported, as the firmware
+	 * needs to be configured over IPC about the highest advertised speed,
+	 * while the slower speeds the PHY supports are implicitly advertised
+	 * along with it.  If no BASE-T speed is advertised, fall back to the
+	 * highest supported one, since the firmware cannot be told to
+	 * advertise nothing.
+	 */
+	i = aeon_top_speed_idx(phydev->advertising);
+	if (i < 0)
+		i = aeon_top_speed_idx(phydev->supported);
+
+	if (WARN_ON_ONCE(i < 0))
+		return -EINVAL;
+
+	ret = aeon_set_top_speed(phydev, aeon_top_speeds[i].top_spd);
+	if (ret)
+		return ret;
+
+	ret = phy_set_bits_mmd(phydev, MDIO_MMD_AN, MDIO_CTRL1,
+			       MDIO_AN_CTRL1_ENABLE);
+	if (ret)
+		return ret;
+
+	/* Replace genphy_c45_restart_aneg() with a dedicated IPC call since
+	 * MDIO_AN_CTRL1_RESTART is ignored by the firmware.
+	 */
+	return aeon_restart_aneg(phydev);
+}
+
+static int as21xxx_config_aneg(struct phy_device *phydev)
+{
+	int ret;
+
+	if (phydev->autoneg == AUTONEG_DISABLE)
+		return genphy_c45_pma_setup_forced(phydev);
+
+	/* The firmware may occasionally reset the C45 advertisement registers,
+	 * which is then reported as a change and triggers a spurious, but
+	 * harmless, aneg restart.
+	 */
+	ret = genphy_c45_an_config_aneg(phydev);
+	if (ret < 0)
+		return ret;
+
+	return as21xxx_check_and_restart_aneg(phydev, ret > 0);
+}
+
 static int as21xxx_led_brightness_set(struct phy_device *phydev,
 				      u8 index, enum led_brightness value)
 {
@@ -1079,6 +1214,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
+		.config_aneg	= as21xxx_config_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1092,6 +1228,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
+		.config_aneg	= as21xxx_config_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1105,6 +1242,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
+		.config_aneg	= as21xxx_config_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1118,6 +1256,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
+		.config_aneg	= as21xxx_config_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1131,6 +1270,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
+		.config_aneg	= as21xxx_config_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1144,6 +1284,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
+		.config_aneg	= as21xxx_config_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1157,6 +1298,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
+		.config_aneg	= as21xxx_config_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1170,6 +1312,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
+		.config_aneg	= as21xxx_config_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1183,6 +1326,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
+		.config_aneg	= as21xxx_config_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1196,6 +1340,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
+		.config_aneg	= as21xxx_config_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,

-- 
2.56.0

