Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786608;
	b=C3Ph07WN4S7u1D3C6zkuBZuD/cQ+C6KJOgyih2Le9OmE55VJWGJRgAd52dMLmEQA0YZy
	 73gueDfDymv3BcvWLcy3eMgdgS04JiBUKF3Cup4TOVe9Ras8JrJ6dl4OjsCwBDSYiLJgp
	 TK/cZQeyOr4VjW9QnRlRauCu21FirIcyr8gXqIJ+SQij+5UFBbCjfRbC0ZmP0qUKe24rC
	 Pnd4Wo2xl9zUmq8gOGEcEeuwOELvFaddQGp8mO7LGOlCSkz7qGk1pjtl/af1D/gB4BPxF
	 JlaBmT57TlpcXFJQUExXmtAWlZhNDNPPI9HwUE4DGPLcqxbLtoOuMDYLmsfc/TUBflg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786608;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Tqp9RqtD853KY7Cldg1u3ctNb4H5anBR1ZFFttQoAYc=;
	b=TpQtYdt/SypgqnFJ0aunjV/7gMsqZd+7rSVhTlukyON0jQ+QEvAEp1wpyFO53L7LNM0n
	 zXKcMLeulA3N6cP7wMKgpWnhCeloJP6bSlgWt2fUra00T2/zS5eYeBi0ha1x15kgZsvZQ
	 dJy0qSSbkpmoyLyYgEDnYELnyvqXEqDxKZYrCisDcM+Z9StEYSRQyEWk9wVD2N3gUgaYh
	 XgIhMPO9N7uOXlN7F21vwKCwmMGl70LstGrnVDfI+VAGKAg4weP9XLb9MpuEUXJBLiO+a
	 cNiaueX0+F9cKsxGTA6r8RN4z+UaoQveOINcCIw4fT52vRdC9dRfoG0nJ1ALRFhjzNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=hVpGZXnj;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74300606A685
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74300606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=hVpGZXnj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786605;
	bh=TeE9nokk3ScAf8WaBIrNt9yX61Ugh8+SW4n+lwAFcYs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hVpGZXnjfE3M2vQRE+y4hR9QQYN3WgwSgcBo9fgx8uq9FdmHNGaSwgSGjCeK7C1l2
	 aVUM5LsCsi8ds44upx7f+vikNSirjzceFdooSSeaSGx2ZcLHLraoBwfjopAB5cMvml
	 Y/SLnLeNM/tVPHmbhj7Hv2KGuDQIpKUgfD2JKRksMBZSVzrfNJUz173gxI1iReZgJe
	 t9VETtPUdzeGMLSCA8bO5fEoaliifSjQyjOJNMV2phQ8Qw90ba2eJxqhjSH9c+azTY
	 wGCFiBN1WOk2rFhpZzLFZYHeAjxsK5pojPy7OnO8P3HbibK306RwJgu+jxt+ftgyCP
	 D11NxxUIAA8HQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C40A617E0BDC;
	Wed, 09 Dec 2026 04:23:25 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:55 +0200
Subject: [PATCH net v2 09/11] net: phy: as21xxx: Restore the LED events
 reset by the firmware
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
Message-Id: <20261209-as21xxx-fixes-v2-9-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Passing a new top speed to the firmware over IPC may reset the LED
events of AS21xxx to off.  This happens asynchronously, shortly after
the command completed, and before the link comes up.  The LED config
would thus be lost on the first autoneg configuration following the
probe and on every change of the advertisement, regardless of whether it
came from the defaults or from a trigger set up through sysfs, while the
LED core keeps reporting the previous configuration.

Keep a shadow copy of the LED events in led_cfg and fill it from the
hardware at probe.  Update it on every event change, report it back as
the current event, and restore any LED whose event differs on every link
change.  Restoring on link changes covers both resets, as the link
always goes down and up again around them, and only takes a few MDIO
reads when the link state changes.

This is a prerequisite for configuring the autoneg advertisement via
IPC, which is needed to stop advertising link modes the user has not
requested.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 91 +++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 77 insertions(+), 14 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 8adcdb0b19aa..018d8d6b3418 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -186,6 +186,11 @@ struct as21xxx_priv {
 	bool parity_status;
 	/* Protect concurrent IPC access */
 	struct mutex ipc_lock;
+	/* Shadow of the LED configuration, holding the LED events, which
+	 * the firmware may reset behind our back. Access is serialized by
+	 * phydev->lock.
+	 */
+	u16 led_cfg[AEON_MAX_LEDS];
 };
 
 static struct as21xxx_led_pattern_info as21xxx_led_supported_pattern[] = {
@@ -628,7 +633,7 @@ static int aeon_dpc_ra_enable(struct phy_device *phydev)
 static int as21xxx_probe(struct phy_device *phydev)
 {
 	struct as21xxx_priv *priv;
-	int ret;
+	int ret, i, event;
 
 	priv = devm_kzalloc_obj(&phydev->mdio.dev, *priv);
 	if (!priv)
@@ -654,6 +659,17 @@ static int as21xxx_probe(struct phy_device *phydev)
 	if (ret)
 		return ret;
 
+	/* Seed the shadow copy from the current events, so they can be
+	 * restored after the firmware resets them.
+	 */
+	for (i = 0; i < AEON_MAX_LEDS; i++) {
+		event = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_LED_REG(i));
+		if (event < 0)
+			return event;
+
+		priv->led_cfg[i] = FIELD_GET(VEND1_LED_REG_A_EVENT, event);
+	}
+
 	return aeon_dpc_ra_enable(phydev);
 }
 
@@ -746,6 +762,32 @@ static int as21xxx_read_c22_lpa(struct phy_device *phydev)
 	return 0;
 }
 
+static int as21xxx_led_restore(struct phy_device *phydev)
+{
+	struct as21xxx_priv *priv = phydev->priv;
+	int i, event, ret;
+
+	for (i = 0; i < AEON_MAX_LEDS; i++) {
+		event = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_LED_REG(i));
+		if (event < 0)
+			return event;
+
+		event = FIELD_GET(VEND1_LED_REG_A_EVENT, event);
+
+		if (event == priv->led_cfg[i])
+			continue;
+
+		ret = phy_modify_mmd(phydev, MDIO_MMD_VEND1, VEND1_LED_REG(i),
+				     VEND1_LED_REG_A_EVENT,
+				     FIELD_PREP(VEND1_LED_REG_A_EVENT,
+						priv->led_cfg[i]));
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int as21xxx_read_status(struct phy_device *phydev)
 {
 	int bmcr, old_link = phydev->link;
@@ -755,6 +797,15 @@ static int as21xxx_read_status(struct phy_device *phydev)
 	if (ret)
 		return ret;
 
+	/* The firmware resets the LED events on a new top speed, before the
+	 * link comes up, so restore them on link changes.
+	 */
+	if (old_link != phydev->link) {
+		ret = as21xxx_led_restore(phydev);
+		if (ret)
+			return ret;
+	}
+
 	/* why bother the PHY if nothing can have changed */
 	if (phydev->autoneg == AUTONEG_ENABLE && old_link && phydev->link)
 		return 0;
@@ -823,7 +874,9 @@ static int as21xxx_read_status(struct phy_device *phydev)
 static int as21xxx_led_brightness_set(struct phy_device *phydev,
 				      u8 index, enum led_brightness value)
 {
+	struct as21xxx_priv *priv = phydev->priv;
 	u16 val = VEND1_LED_REG_A_EVENT_OFF;
+	int ret;
 
 	if (index > AEON_MAX_LEDS)
 		return -EINVAL;
@@ -831,10 +884,14 @@ static int as21xxx_led_brightness_set(struct phy_device *phydev,
 	if (value)
 		val = VEND1_LED_REG_A_EVENT_ON;
 
-	return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
-			      VEND1_LED_REG(index),
-			      VEND1_LED_REG_A_EVENT,
-			      FIELD_PREP(VEND1_LED_REG_A_EVENT, val));
+	ret = phy_modify_mmd(phydev, MDIO_MMD_VEND1,
+			     VEND1_LED_REG(index),
+			     VEND1_LED_REG_A_EVENT,
+			     FIELD_PREP(VEND1_LED_REG_A_EVENT, val));
+	if (!ret)
+		priv->led_cfg[index] = val;
+
+	return ret;
 }
 
 static int as21xxx_led_hw_is_supported(struct phy_device *phydev, u8 index,
@@ -855,16 +912,17 @@ static int as21xxx_led_hw_is_supported(struct phy_device *phydev, u8 index,
 static int as21xxx_led_hw_control_get(struct phy_device *phydev, u8 index,
 				      unsigned long *rules)
 {
+	struct as21xxx_priv *priv = phydev->priv;
 	int i, val;
 
 	if (index > AEON_MAX_LEDS)
 		return -EINVAL;
 
-	val = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_LED_REG(index));
-	if (val < 0)
-		return val;
+	/* Report the shadow copy, as the hardware may hold the events reset
+	 * by the firmware until they get restored.
+	 */
+	val = priv->led_cfg[index];
 
-	val = FIELD_GET(VEND1_LED_REG_A_EVENT, val);
 	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
 		if (val == as21xxx_led_supported_pattern[i].val) {
 			*rules = as21xxx_led_supported_pattern[i].pattern;
@@ -878,8 +936,9 @@ static int as21xxx_led_hw_control_get(struct phy_device *phydev, u8 index,
 static int as21xxx_led_hw_control_set(struct phy_device *phydev, u8 index,
 				      unsigned long rules)
 {
+	struct as21xxx_priv *priv = phydev->priv;
+	int i, ret;
 	u16 val;
-	int i;
 
 	if (index > AEON_MAX_LEDS)
 		return -EINVAL;
@@ -893,10 +952,14 @@ static int as21xxx_led_hw_control_set(struct phy_device *phydev, u8 index,
 	if (i == ARRAY_SIZE(as21xxx_led_supported_pattern))
 		return -EOPNOTSUPP;
 
-	return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
-			      VEND1_LED_REG(index),
-			      VEND1_LED_REG_A_EVENT,
-			      FIELD_PREP(VEND1_LED_REG_A_EVENT, val));
+	ret = phy_modify_mmd(phydev, MDIO_MMD_VEND1,
+			     VEND1_LED_REG(index),
+			     VEND1_LED_REG_A_EVENT,
+			     FIELD_PREP(VEND1_LED_REG_A_EVENT, val));
+	if (!ret)
+		priv->led_cfg[index] = val;
+
+	return ret;
 }
 
 static int as21xxx_led_polarity_set(struct phy_device *phydev, int index,

-- 
2.56.0

