Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000145;
	b=as+S1Ftgrk6Gndr4Xmv8jxTMP2Ybs9rlMkF42Tfb9csNOv+oHjfTFgg+E+YoVXkT8r2n
	 COfN+kuiTjqqvOzjocJn3OeeNWIc8cC/AoBOqfnQaaa8DmFj6AOTiRySUoGrChRbg94yv
	 j748XQFouJRTBeCwGvDLJ671szJhYC1VZn4B/GHBlXyyjYx+4Nem67w0BU9xHOvt1qOW2
	 gWnkCH6CniLSNHfJdxEWj6PQ0q6oA7/NTvfG3EG1Qc3tk8Ci4f/2ZZyOPfHPEgITHxAdq
	 R8piC1oLUVapD4m+9K2GdTHN/hhqW435J00f/dZ9gdGOQ99hoT4vv1W/PqlF5rspmbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000145;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=OWfvBfmtYUplmO/OjtQCry8914uVr0x0R2AsHnqo2ME=;
	b=esxZQRHLnF6ekBZTpN1lQ3hYD4hoizXNWrsiL8IvUI3wOqTZIxoFne4lREj2EeguutA2
	 fHfuZbTwBXHqe6cqndkQtERQ2zDmmnIeBKSMUDllBd8LI+7gB9+WcC45wXTWD+F36EPTZ
	 p42TK5AEDhTMfgQZw6b5REHk8EprfGss6c6LNymYqe2+Aos7/kx6YKop9ZaR3ia1KigP8
	 trwQkARXb9xLsH59EyFotIwSIDoJUasTZJ7adm4ef0Irrc6RcN0ELeA9h/zU9wT9qkgE7
	 DqFka8ETbIqbN9OFI6fKxkWPi8K+TQEVpuAyK7/ATABBjVPizpebkmqvMTxXE/0laoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=D8XhXkLm;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E22606A6A7
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E22606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=D8XhXkLm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796000141;
	bh=pABiFGFk6l+BYx6STXmJZCDz0aXNhiN4nGMrsAfJCow=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=D8XhXkLmlFEd9jRtuayD9UZxip8v1JbeKU2/YVIXpzc4qhJccarXg2qAvcjRjmIWt
	 GaQWlo59s5stSwj89v8RU7MpxBS0xXcccg6yANhRsoo2bwkBiQ/0RM+RmmtZhSohId
	 MUQw2r57K/Jgu0tPx1HTZFLZ5cr2R0uR0wjFhtP9CEcyFwM95NfFkhjy7abUW7osEF
	 0zIMncXgs8Sc5cN18XXWoLhQ/rulsKQAP4oU8KOMZLICGySuMd75S42W9KlmL6xJgJ
	 LTgOdKOXc0DBmEa8i4Vq8xj/3tsLjHcPyHqb1uCuuwrnYXAC9zoHCpbHqW6gz/CXVl
	 OztveyKmZLPWQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 13B9717E3673;
	Mon, 30 Nov 2026 01:55:41 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Mon, 30 Nov 2026 02:55:18 +0200
Subject: [PATCH net 11/14] net: phy: as21xxx: Read 10/100/1000 link modes
 from C22 advertisement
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
Message-Id: <20261130-as21xxx-fixes-v1-11-1bd2eae6ccbc@collabora.com>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
In-Reply-To: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

The Clause 45 ability registers hold a single bit for 10BASE-T and one
for 100BASE-TX, so genphy_c45_pma_read_abilities() derives both the full
and half duplex link modes from each of them, even on PHYs that support
neither 10BASE-T nor half duplex.

Read the 2.5G, 5G and 10G abilities from the Clause 45 registers as
before, then take the 10M, 100M and 1G link modes from the Clause 22
ADVERTISE and CTRL1000 registers mapped in the AN MMD.  The firmware
does not update the C22 BMSR/ESTATUS ability bits, but its default
advertisement reflects the modes the PHY actually supports.  If the
advertisement reads back empty, keep the Clause 45 derived modes.

Note that those registers mirror the current advertisement rather than a
fixed capability set, so they reflect the supported modes only while the
firmware defaults are in place.  The PHY is reset when the driver is
unbound, so it reports the generic pre-firmware ID again and the
firmware is reloaded from .match_phy_device() before the next probe.
Hence .get_features() always samples the firmware defaults.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 65 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 1c4a808bf01e..3423448a0cb1 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -644,6 +644,61 @@ static int as21xxx_probe(struct phy_device *phydev)
 	return aeon_dpc_ra_enable(phydev);
 }
 
+static int as21xxx_get_features(struct phy_device *phydev)
+{
+	int ret, adv, ctrl1000;
+
+	/* Only the Clause 45 ability registers describe the 2.5G, 5G and 10G
+	 * speeds.
+	 */
+	ret = genphy_c45_pma_read_abilities(phydev);
+	if (ret)
+		return ret;
+
+	/* The C45 registers hold a single bit each for 10BASE-T and 100BASE-TX,
+	 * so phylib sets both duplex modes. The firmware doesn't update the
+	 * ability bits of the C22 BMSR/ESTATUS mapped in the AN MMD, but its
+	 * default advertisement in the mapped ADVERTISE and CTRL1000 reflects
+	 * the modes it actually supports, so take the 10M, 100M and 1G link
+	 * modes from there.
+	 */
+	adv = phy_read_mmd(phydev, MDIO_MMD_AN,
+			   AS21XXX_MDIO_AN_C22 + MII_ADVERTISE);
+	if (adv < 0)
+		return adv;
+
+	ctrl1000 = phy_read_mmd(phydev, MDIO_MMD_AN,
+				AS21XXX_MDIO_AN_C22 + MII_CTRL1000);
+	if (ctrl1000 < 0)
+		return ctrl1000;
+
+	/* If the firmware defaults are not available, keep the C45-derived
+	 * modes rather than dropping all 10/100/1000 link modes.
+	 */
+	if (!(adv & ADVERTISE_ALL) ||
+	    !(ctrl1000 & (ADVERTISE_1000HALF | ADVERTISE_1000FULL))) {
+		phydev_warn(phydev,
+			    "Empty C22 advertisement, using C45 abilities\n");
+		return 0;
+	}
+
+	linkmode_mod_bit(ETHTOOL_LINK_MODE_10baseT_Half_BIT,
+			 phydev->supported, adv & ADVERTISE_10HALF);
+	linkmode_mod_bit(ETHTOOL_LINK_MODE_10baseT_Full_BIT,
+			 phydev->supported, adv & ADVERTISE_10FULL);
+	linkmode_mod_bit(ETHTOOL_LINK_MODE_100baseT_Half_BIT,
+			 phydev->supported, adv & ADVERTISE_100HALF);
+	linkmode_mod_bit(ETHTOOL_LINK_MODE_100baseT_Full_BIT,
+			 phydev->supported, adv & ADVERTISE_100FULL);
+
+	linkmode_mod_bit(ETHTOOL_LINK_MODE_1000baseT_Half_BIT,
+			 phydev->supported, ctrl1000 & ADVERTISE_1000HALF);
+	linkmode_mod_bit(ETHTOOL_LINK_MODE_1000baseT_Full_BIT,
+			 phydev->supported, ctrl1000 & ADVERTISE_1000FULL);
+
+	return 0;
+}
+
 static int as21xxx_read_link(struct phy_device *phydev, int *bmcr)
 {
 	int status;
@@ -981,6 +1036,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -993,6 +1049,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1005,6 +1062,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1017,6 +1075,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1029,6 +1088,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1041,6 +1101,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1053,6 +1114,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1065,6 +1127,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1077,6 +1140,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1089,6 +1153,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.probe		= as21xxx_probe,
 		.match_phy_device = as21xxx_match_phy_device,
 		.read_status	= as21xxx_read_status,
+		.get_features	= as21xxx_get_features,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,

-- 
2.56.0

