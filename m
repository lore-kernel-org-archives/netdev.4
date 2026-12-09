Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789369;
	b=nnQu4val1W70ZVtuCeCdh/1f+A/yJ0KMPQeVisEp/kbqwswxQqrXxXePqDrakqM93NWR
	 oI4+lnCPZ/11Cx5wtS8suz1oiMHWe14y4ok5PVcYV/v5Z14azL35i9MEwXTZPYoRTpyfm
	 Gvg+EVLqzyJRAZbyNNOzFQa3kC77jxOWpM+ib9NefeE6W+0GUX47YSM0n6jDYBLozBbZ9
	 sU5mGiAN0GWsuub8Ee3QEGPX++Ew8cl+E1bq//QihVOP7vr8YG/O9L7mtUQ4gNqAUeltW
	 H/wTCVZrWV62UXHDyuie4rt3vyGUBvq7dbECe+OJfnoV7SDSyaKq6sRrD7edFlUP/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789369;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=820J+8LGpXxSAk7gxouZZOSa36dkZZdF/JEs1dGSFaA=;
	b=0G1EWgxxPaGlJuUOa5lbYAob+bObjFnWYOi8kHVy/wgwvH8hag0oSMoOyg9yfBCm5ko2
	 IuoFezQHTi4ysR/PAlDvPmtJKFB+eQBSaD891hqD8b2rw0WrH9J70g7A/nwt4X0jQpRpK
	 TjSoj5ZC4Bt5bh2e6av8VLnZCorEr19NKSbiS0WLiLzA4tXIdduxhnQB4ix+7jMm52gbr
	 ytveD1ZZ+Zn5a86MbDnKY549OcvWJnMPVSVBhZbZg1jzXhj7vTQTabajjs7M2eMKMKiIb
	 wcNwrLPCRAyCBt8kaTxZnpazh9iEut+RDooXcWlNDI8CG3mYcfkOk/JLXOGGEX9w86g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QD41FlLQ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24CD606A68F;
	Wed,  9 Dec 2026 04:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24CD606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QD41FlLQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789367;
	bh=iPgKsdokF+fk1or6JgsC07pu8Jq1kWq3Oc5m9TspGcI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=QD41FlLQqh8CVDopLGeg9QmUW5j6nkiXGD243ycfgZv1ddBk2LDUKEHaSiB4/+Uc+
	 7Y4+w0+1HaCYSwnorDIHDDCnjYLuLkt5GIBVugx3GIC2+7JvwXwBbzTbQHCyLBo+Qt
	 dN7j9ZmpHc6JTFVv37dA0bLaROIvDDOoYFoKFubGvRDLX8Td8xmD92U9+8v+yGaqhG
	 z8yvhGzKPzQ1IaMmia9tbhkQMcCr7Mz2oOaLxeUDv4+kPD2+jho1PI3a65bByZLzFW
	 FTkM/Cy1f2HYvlM+ZV9y38EOMerDuvVwHndYaJBKeS9MUSDtumFF48oNmUSuxXJj6d
	 oNPHq10VMs2Yw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2AAFF17E0C9E;
	Wed, 09 Dec 2026 05:09:27 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:14 +0200
Subject: [PATCH net-next 13/23] net: phy: as21xxx: Describe the driver
 entries in driver_data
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
Message-Id: <20261209-as21xxx-gen2-v1-13-f38c790f65bb@collabora.com>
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

The AS21xxx exposes a generic PHY ID as long as no firmware is loaded,
and only switches to its model specific ID once the firmware has booted.
as21xxx_match_phy_device() therefore compares the ID it reads against
that generic ID, which is hardcoded to PHY_ID_AS21XXX.  The upcoming
AS22xxx generation uses a different generic ID and keeps exposing it
after the firmware has booted, so the hardcoded comparison does not
scale.

Introduce struct aeon_phy_data, attach it to every driver entry through
driver_data, and use it to tell the entry that loads the firmware from
the ones that claim a model.  The generic ID is now simply the ID of the
entry describing it, so matching compares against phydrv->phy_id alone.

The 10/100/1000BASE-T link modes advertised by the firmware differ
between generations as well, and cannot be reliably read from the
hardware.  Hence describe them in struct aeon_phy_data too, and set them
unconditionally instead of relying on the abilities reported by the PMA.
For AS21xxx this keeps 100baseT/Full and 1000baseT/Full, as before.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 114 +++++++++++++++++++++++++++++++++-------------
 1 file changed, 82 insertions(+), 32 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index e4e439bdc4ac..a3007fe36cad 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -129,7 +129,6 @@
 
 #define AS21XXX_MDIO_AN_C22		0xffe0
 
-#define PHY_ID_AS21XXX			0x75009410
 #define PHY_VENDOR_AEONSEMI		0x75009400
 
 #define AEON_MAX_LEDS			5
@@ -184,6 +183,27 @@ struct aeon_priv {
 	u16 led_cfg[AEON_MAX_LEDS];
 };
 
+/**
+ * struct aeon_phy_data - Generation specific PHY description
+ *
+ * @is_generic_phy_id: Set on the driver entry matching the generic PHY ID the
+ *	device exposes before its firmware is loaded. Such an entry loads the
+ *	firmware and never claims the PHY, the model specific entry does.
+ * @override_modes: 10/100/1000BASE-T link modes advertised by the firmware,
+ *	which cannot be reliably read from the hardware.
+ * @num_override_modes: Number of entries in @override_modes.
+ */
+struct aeon_phy_data {
+	bool is_generic_phy_id;
+	const int *override_modes;
+	int num_override_modes;
+};
+
+static const struct aeon_phy_data *aeon_get_data(struct phy_device *phydev)
+{
+	return phydev->drv->driver_data;
+}
+
 static const struct aeon_led_pattern_info aeon_led_supported_pattern[] = {
 	{
 		.pattern = BIT(TRIGGER_NETDEV_LINK_10),
@@ -673,6 +693,7 @@ static int as21xxx_probe(struct phy_device *phydev)
 
 static int aeon_get_features(struct phy_device *phydev)
 {
+	const struct aeon_phy_data *data = aeon_get_data(phydev);
 	int ret;
 
 	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
@@ -681,13 +702,26 @@ static int aeon_get_features(struct phy_device *phydev)
 	if (ret)
 		return ret;
 
-	/* The PHY supports neither 10BASE-T nor half duplex */
+	/* Replace the 10/100/1000BASE-T modes read from the PMA with the
+	 * ones the firmware actually advertises.
+	 */
 	linkmode_clear_bit(ETHTOOL_LINK_MODE_10baseT_Half_BIT,
 			   phydev->supported);
 	linkmode_clear_bit(ETHTOOL_LINK_MODE_10baseT_Full_BIT,
 			   phydev->supported);
 	linkmode_clear_bit(ETHTOOL_LINK_MODE_100baseT_Half_BIT,
 			   phydev->supported);
+	linkmode_clear_bit(ETHTOOL_LINK_MODE_100baseT_Full_BIT,
+			   phydev->supported);
+	linkmode_clear_bit(ETHTOOL_LINK_MODE_1000baseT_Half_BIT,
+			   phydev->supported);
+	linkmode_clear_bit(ETHTOOL_LINK_MODE_1000baseT_Full_BIT,
+			   phydev->supported);
+
+	if (data->num_override_modes)
+		linkmode_set_bit_array(data->override_modes,
+				       data->num_override_modes,
+				       phydev->supported);
 
 	return 0;
 }
@@ -1182,15 +1216,19 @@ static int aeon_led_polarity_set(struct phy_device *phydev, int index,
 			      mask, val);
 }
 
-static int as21xxx_match_phy_device(struct phy_device *phydev,
-				    const struct phy_driver *phydrv)
+static int aeon_match_phy_device(struct phy_device *phydev,
+				 const struct phy_driver *phydrv)
 {
+	/* phydev->drv is not set yet, the generation description has to be
+	 * taken from the driver that is currently being matched.
+	 */
+	const struct aeon_phy_data *data = phydrv->driver_data;
 	struct aeon_priv *priv;
 	u16 ret_sts;
 	u32 phy_id;
 	int ret;
 
-	/* Skip PHY that are not AS21xxx */
+	/* Skip PHY that are not Aeonsemi */
 	if (!phy_id_compare_vendor(phydev->c45_ids.device_ids[MDIO_MMD_PCS],
 				   PHY_VENDOR_AEONSEMI))
 		return genphy_match_phy_device(phydev, phydrv);
@@ -1206,11 +1244,12 @@ static int as21xxx_match_phy_device(struct phy_device *phydev,
 		return ret;
 	phy_id |= ret;
 
-	/* With PHY ID not the generic AS21xxx one assume
-	 * the firmware just loaded
-	 */
-	if (phy_id != PHY_ID_AS21XXX)
-		return phy_id == phydrv->phy_id;
+	if (phy_id != phydrv->phy_id)
+		return 0;
+
+	/* Not the generic entry, so the firmware is already running */
+	if (!data->is_generic_phy_id)
+		return 1;
 
 	/* Allocate temp priv and load the firmware */
 	priv = kzalloc_obj(*priv);
@@ -1247,6 +1286,21 @@ static int as21xxx_match_phy_device(struct phy_device *phydev,
 	return ret;
 }
 
+static const int as21xxx_override_modes[] = {
+	ETHTOOL_LINK_MODE_100baseT_Full_BIT,
+	ETHTOOL_LINK_MODE_1000baseT_Full_BIT,
+};
+
+static const struct aeon_phy_data as21xxx_generic_data = {
+	.is_generic_phy_id = true,
+};
+
+static const struct aeon_phy_data as21xxx_model_data = {
+	.is_generic_phy_id = false,
+	.override_modes = as21xxx_override_modes,
+	.num_override_modes = ARRAY_SIZE(as21xxx_override_modes),
+};
+
 /* AS21xxx Model Legend
  * AS21x1xxB1
  *     ^ ^^
@@ -1258,12 +1312,13 @@ static int as21xxx_match_phy_device(struct phy_device *phydev,
  *     5: 5G, 2.5G
  *     2: 2.5G
  */
-#define AEON_PHY_DRIVER(_id, _model)					\
+#define AEON_PHY_DRIVER(_id, _model, _data)				\
 	{								\
 		PHY_ID_MATCH_EXACT(_id),				\
 		.name			= "Aeonsemi " #_model,		\
+		.driver_data		= (_data),			\
 		.probe			= as21xxx_probe,		\
-		.match_phy_device	= as21xxx_match_phy_device,	\
+		.match_phy_device	= aeon_match_phy_device,	\
 		.read_status		= aeon_read_status,		\
 		.get_features		= aeon_get_features,		\
 		.config_aneg		= aeon_config_aneg,		\
@@ -1276,26 +1331,21 @@ static int as21xxx_match_phy_device(struct phy_device *phydev,
 	}
 
 static struct phy_driver aeon_drivers[] = {
-	{
-		/* PHY expose in C45 as 0x7500 0x9410
-		 * before firmware is loaded.
-		 * This driver entry must be attempted first to load
-		 * the firmware and thus update the ID registers.
-		 */
-		PHY_ID_MATCH_EXACT(PHY_ID_AS21XXX),
-		.name		= "Aeonsemi AS21xxx",
-		.match_phy_device = as21xxx_match_phy_device,
-	},
-	AEON_PHY_DRIVER(0x75009402, AS21011JB1),
-	AEON_PHY_DRIVER(0x75009412, AS21011PB1),
-	AEON_PHY_DRIVER(0x75009422, AS21010JB1),
-	AEON_PHY_DRIVER(0x75009432, AS21010PB1),
-	AEON_PHY_DRIVER(0x75009442, AS21511JB1),
-	AEON_PHY_DRIVER(0x75009452, AS21511PB1),
-	AEON_PHY_DRIVER(0x75009462, AS21510JB1),
-	AEON_PHY_DRIVER(0x75009472, AS21510PB1),
-	AEON_PHY_DRIVER(0x75009482, AS21210JB1),
-	AEON_PHY_DRIVER(0x75009492, AS21210PB1),
+	/* AS21xxx PHY gets exposed in C45 as 0x7500 0x9410 before firmware
+	 * is loaded. This driver entry must be attempted first to load the
+	 * firmware and thus update the ID registers.
+	 */
+	AEON_PHY_DRIVER(0x75009410, AS21xxx,    &as21xxx_generic_data),
+	AEON_PHY_DRIVER(0x75009402, AS21011JB1, &as21xxx_model_data),
+	AEON_PHY_DRIVER(0x75009412, AS21011PB1, &as21xxx_model_data),
+	AEON_PHY_DRIVER(0x75009422, AS21010JB1, &as21xxx_model_data),
+	AEON_PHY_DRIVER(0x75009432, AS21010PB1, &as21xxx_model_data),
+	AEON_PHY_DRIVER(0x75009442, AS21511JB1, &as21xxx_model_data),
+	AEON_PHY_DRIVER(0x75009452, AS21511PB1, &as21xxx_model_data),
+	AEON_PHY_DRIVER(0x75009462, AS21510JB1, &as21xxx_model_data),
+	AEON_PHY_DRIVER(0x75009472, AS21510PB1, &as21xxx_model_data),
+	AEON_PHY_DRIVER(0x75009482, AS21210JB1, &as21xxx_model_data),
+	AEON_PHY_DRIVER(0x75009492, AS21210PB1, &as21xxx_model_data),
 };
 module_phy_driver(aeon_drivers);
 

-- 
2.56.0

