Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789361;
	b=swgZIQQAaNs0HME/JIpmhWmycwwja1taOGRubuMx5YB3NoLijR7rL0M2NnVu1NAqih3z
	 km+Ru3k6GmqEeEXUuaJfwz0gbkQPcFYI0ItaxFgQHYFtZmL8tQauRAPMHPPQuBOjFaKgE
	 1Ca1TjsWoyNjxSkTGv9gOrR8Uznwe7+9kz47PZ5hUi0OL5Nxn40mrE6qO0aJZVrJG8S6L
	 u6Fl9QQ31ph7S4DiIBvYFxh92U29mdX86GHKi3ylvhB5B7SczlRnn8fyJgFCJ03LhARuG
	 Gb71zsSeyV1p3p0wQJfC2pHvOIEFI+5cEvviori8fjG4Qt9BMDnosCSfYrQkrWgthAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789361;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=bFvXsPsVJTeKOfIFhS7YXyLlMvKyNc8ZRv6ThaVyiKY=;
	b=sFu/3PCDC6FeikjMQmoIE6XVEynxzUR6h/5GsX45oGcF2BhLnlNh1u5ts6eeKI2z5i2h
	 HVl8MtC+911Ngd1zdykw3Vw93t+CHruVgU/VDKfJlwKzCGeiI9NeBNDocIH10tVFSHHc8
	 HDDa7ZGfXvDmUe0uxCrJnXHY/2yHBcNn/abBwmydq10FC7nQOvVKmzoteX779QpQsemSP
	 z22Rj0Hw5gcSbr6NQxwMXMKXnH+4v1JvL/MHLUD4QPKVRQrBT1aefdbDhEmKSe5cs+VFU
	 TeXAqQJ6AtOJUOmJi7iRKiqQ/BBAoMtig3xBZJpGdnmj+HRu0DvJA1ufnYvUr6Ms+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jMTVEbBK;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E543606A33E;
	Wed,  9 Dec 2026 04:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E543606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jMTVEbBK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789358;
	bh=fuQFWn/dOK5hIioWy9e/1YWFAMsHwA2YLdbtES5cW6s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jMTVEbBKohpEVrbWRZudYVPJKM+ENPrGgygZ2aB+S8ayTN+cCAd1Dhv41RhT3tPYn
	 0utc1EjsJspKY5m8dYU1Hu2Kb2l+hQeb4rpo3q7ex2dPqb3bKXUxeif7OXb5PKTrJc
	 SmGHa+nqyv13zn26XugBdHr4nrJTQcpkHTMxFsgG/UoGy//0EKGiS4SLCI0iwIuQV0
	 1RMlMlDVIlQXJYbDQVZfIbUlJhtXh3rOOfczek8YVAf5eRv/jDr7D8x/8XO/mTnkMP
	 V9hCyn9MmHur8nvBFLNc5fCMh1eVCBm/MZDdLEsJNGfNx21g+6ctU9XeHt4KxtKYDu
	 ZtTTr1AYn5jNg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A5B8F17E3B04;
	Wed, 09 Dec 2026 05:09:18 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:03 +0200
Subject: [PATCH net-next 02/23] net: phy: as21xxx: Reject unsupported
 autoneg advertisements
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
Message-Id: <20261209-as21xxx-gen2-v1-2-f38c790f65bb@collabora.com>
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

The firmware can only be told the highest speed to advertise, while
every slower speed the PHY supports is advertised along with it.  Hence
.config_aneg() extends any advertisement lacking some of the slower
speeds to all speeds up to the highest advertised one, while the
original advertisement is still reported to userspace.

Implement .validate_aneg() to reject such advertisements, as well as
those without any BASE-T speed.  For example, the command

  ethtool -s eth0 autoneg on speed 2500 duplex full

which advertises 2500baseT/Full alone, is now refused instead of
silently advertising 100baseT/Full and 1000baseT/Full too.

Suggested-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 413d8a4971ed..8f8fe3c63b35 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -978,6 +978,38 @@ static int aeon_top_speed_idx(const unsigned long *advertising)
 	return -1;
 }
 
+static int as21xxx_validate_aneg(struct phy_device *phydev,
+				 const unsigned long *advertising)
+{
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(required) = {};
+	int i = aeon_top_speed_idx(advertising);
+
+	if (i < 0)
+		return -EINVAL;
+
+	/* The firmware can only be told the highest speed to advertise, every
+	 * slower one the PHY supports is implicitly advertised along with it.
+	 */
+	for (; i < ARRAY_SIZE(aeon_top_speeds); i++) {
+		linkmode_set_bit(aeon_top_speeds[i].full, required);
+		if (aeon_top_speeds[i].half >= 0)
+			linkmode_set_bit(aeon_top_speeds[i].half, required);
+	}
+
+	/* Slower speeds dropped from phydev->supported by the host, e.g. by
+	 * phylink due to interface limitations, are still advertised on the
+	 * wire, which cannot be prevented here.
+	 */
+	linkmode_and(required, required, phydev->supported);
+
+	/* Modes faster than the top one are not advertised by definition, and
+	 * advertising is restricted to phydev->supported, so this subset check
+	 * is an exact match on the BASE-T modes while still allowing the
+	 * non-speed bits (Pause, Autoneg, TP).
+	 */
+	return linkmode_subset(required, advertising) ? 0 : -EINVAL;
+}
+
 static int as21xxx_check_and_restart_aneg(struct phy_device *phydev,
 					  bool restart)
 {
@@ -1251,6 +1283,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
 		.config_aneg	= as21xxx_config_aneg,
+		.validate_aneg	= as21xxx_validate_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1265,6 +1298,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
 		.config_aneg	= as21xxx_config_aneg,
+		.validate_aneg	= as21xxx_validate_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1279,6 +1313,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
 		.config_aneg	= as21xxx_config_aneg,
+		.validate_aneg	= as21xxx_validate_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1293,6 +1328,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
 		.config_aneg	= as21xxx_config_aneg,
+		.validate_aneg	= as21xxx_validate_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1307,6 +1343,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
 		.config_aneg	= as21xxx_config_aneg,
+		.validate_aneg	= as21xxx_validate_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1321,6 +1358,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
 		.config_aneg	= as21xxx_config_aneg,
+		.validate_aneg	= as21xxx_validate_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1335,6 +1373,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
 		.config_aneg	= as21xxx_config_aneg,
+		.validate_aneg	= as21xxx_validate_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1349,6 +1388,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
 		.config_aneg	= as21xxx_config_aneg,
+		.validate_aneg	= as21xxx_validate_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1363,6 +1403,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
 		.config_aneg	= as21xxx_config_aneg,
+		.validate_aneg	= as21xxx_validate_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,
@@ -1377,6 +1418,7 @@ static struct phy_driver as21xxx_drivers[] = {
 		.read_status	= as21xxx_read_status,
 		.get_features	= as21xxx_get_features,
 		.config_aneg	= as21xxx_config_aneg,
+		.validate_aneg	= as21xxx_validate_aneg,
 		.led_brightness_set = as21xxx_led_brightness_set,
 		.led_hw_is_supported = as21xxx_led_hw_is_supported,
 		.led_hw_control_set = as21xxx_led_hw_control_set,

-- 
2.56.0

