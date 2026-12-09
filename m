Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789370;
	b=RnQNPsbJcvIadlDFXNleX9g6eTPO+xWwo0s4o+muIus6GdVj1UiIWywmlAjcCWKeBPwu
	 fvsZzSfDY90hspJpbcVw6bGTvHgbj67NDyNP3J/BJwBdaef6f5E8A6uKRqX4KDeTULJN6
	 y7Bsrzmv7A682UEkZ8HZZjBwSQ677U344BBTkcBWkStR1QTzvAX4/JUU1vwGz2pIaPi1g
	 k26BuK0Ee2G7XeumzUhC8YYm0Ik9/QXJ4o/ruIZTuVEk42stnpOWNArjkYhWF0L9LB9nm
	 Wz5hABptazndmdafKUeDxUknMX0KUr9R0mgJFODh0sttb9BP+gCTx4Jyxdai3bF6mYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789370;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=AfBJhj5uA99a2hMDFmFzspgHw1fQnRRhErINmzMk5UA=;
	b=G+RV2WIVtieCwPuAG+UmiyLRdbkfHPajiA7QpKodmnEuW99+ZE/H182P4otxfPGbayYr
	 Q24GRhjFNUxnIkelVPqd84WMpXaSXnVVkwL2QLIPNWtyZghSzWhDQXPmBdR1S0cN8QuJK
	 o+YYJI4r3L4DBWywoVRHX37AMO+EBoB199xXpbZ+ZDtp9S07e9XPZfhckbOnthIo4wnYk
	 LW3DPPOPbi6gE0TKaUt7oNCDEvKrD280LWAS5NtETzMPYo7Vm6qzwELCjpb/0e3mITxTj
	 xCX4m3nnVbCfwPrgpyi0uE0qzH+jCKZSzkzIZHPOT3DghZ/hH46zpx3Pq6yH9FZtcsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="O7/9qb3t";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44E760A2605;
	Wed,  9 Dec 2026 04:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44E760A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=O7/9qb3t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789368;
	bh=Yg0OZ0DGu5n/L8PWir03StKIQDoTa4Hz0zG9kv87eUQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=O7/9qb3tq0RyqUoexWi/Mf4Spkoho9JxDPv1qXBSsv1d3BG6nYWm1pOu3WVoOoqxa
	 MjvqZqmwIeKLUDBpWkFQFatPXyqTVqhEAADoTW8AG34Iui7mP7BGNsn+9PB5vUJQwX
	 K6YikPV2EYG926tKms+WWv7xOE7d+4447SmmOyoA+7uBZ/Jx1GDxut0ogCjghIUGia
	 aPPg0kyMDJPZDsw/jykB43zRvUmrYrXjKBmlNRYZt1ft1B1X66KVY4B5QLfcJ/sqkG
	 IncwrKJJmwWvh1kbuInNVLt98+6nBpWyzQBrdhoPjG7z8lo6dcITw6sjEqj8mrasuh
	 P8mb8AQwVCg1A==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EB8DC17E0FC9;
	Wed, 09 Dec 2026 05:09:27 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:15 +0200
Subject: [PATCH net-next 14/23] net: phy: as21xxx: Make probe generic with
 a post_fw_setup() hook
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
Message-Id: <20261209-as21xxx-gen2-v1-14-f38c790f65bb@collabora.com>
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

as21xxx_probe() ends by enabling the PTP clock, seeding the LED shadow
copy from the LED registers and enabling DPC RA, but those steps are
specific to the AS21xxx.  Everything before them, allocating the private
data, syncing the IPC parity and reporting the firmware version, can be
shared with the upcoming AS22xxx generation.

Turn the function into a generic aeon_probe().  Move the AS21xxx
specific steps to as21xxx_post_fw_setup() and add a post_fw_setup() hook
to the model data, which aeon_probe() calls once the firmware answers
IPC commands.  A PHY generation that needs a different sequence can then
provide its own hook.

No functional change intended.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 56 ++++++++++++++++++++++++++++++-----------------
 1 file changed, 36 insertions(+), 20 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index a3007fe36cad..98a78e39abed 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -192,11 +192,14 @@ struct aeon_priv {
  * @override_modes: 10/100/1000BASE-T link modes advertised by the firmware,
  *	which cannot be reliably read from the hardware.
  * @num_override_modes: Number of entries in @override_modes.
+ * @post_fw_setup: Hook that runs once the firmware is known to be up and
+ *	answering IPC commands.
  */
 struct aeon_phy_data {
 	bool is_generic_phy_id;
 	const int *override_modes;
 	int num_override_modes;
+	int (*post_fw_setup)(struct phy_device *phydev);
 };
 
 static const struct aeon_phy_data *aeon_get_data(struct phy_device *phydev)
@@ -648,10 +651,11 @@ static int aeon_dpc_ra_enable(struct phy_device *phydev)
 				 sizeof(data), NULL);
 }
 
-static int as21xxx_probe(struct phy_device *phydev)
+static int aeon_probe(struct phy_device *phydev)
 {
+	const struct aeon_phy_data *data = aeon_get_data(phydev);
 	struct aeon_priv *priv;
-	int ret, i, event;
+	int ret;
 
 	priv = devm_kzalloc_obj(&phydev->mdio.dev, *priv);
 	if (!priv)
@@ -671,24 +675,10 @@ static int as21xxx_probe(struct phy_device *phydev)
 	if (ret)
 		return ret;
 
-	/* Enable PTP clk if not already Enabled */
-	ret = phy_set_bits_mmd(phydev, MDIO_MMD_VEND1, VEND1_PTP_CLK,
-			       VEND1_PTP_CLK_EN);
-	if (ret)
-		return ret;
+	if (data->post_fw_setup)
+		ret = data->post_fw_setup(phydev);
 
-	/* Seed the shadow copy from the current events, so they can be
-	 * restored after the firmware resets them.
-	 */
-	for (i = 0; i < AEON_MAX_LEDS; i++) {
-		event = phy_read_mmd(phydev, MDIO_MMD_VEND1, VEND1_LED_REG(i));
-		if (event < 0)
-			return event;
-
-		priv->led_cfg[i] = FIELD_GET(VEND1_LED_REG_A_EVENT, event);
-	}
-
-	return aeon_dpc_ra_enable(phydev);
+	return ret;
 }
 
 static int aeon_get_features(struct phy_device *phydev)
@@ -1291,6 +1281,31 @@ static const int as21xxx_override_modes[] = {
 	ETHTOOL_LINK_MODE_1000baseT_Full_BIT,
 };
 
+static int as21xxx_post_fw_setup(struct phy_device *phydev)
+{
+	struct aeon_priv *priv = phydev->priv;
+	int ret, i, event;
+
+	/* Enable PTP clk if not already Enabled */
+	ret = phy_set_bits_mmd(phydev, MDIO_MMD_VEND1, VEND1_PTP_CLK,
+			       VEND1_PTP_CLK_EN);
+	if (ret)
+		return ret;
+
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
+	return aeon_dpc_ra_enable(phydev);
+}
+
 static const struct aeon_phy_data as21xxx_generic_data = {
 	.is_generic_phy_id = true,
 };
@@ -1299,6 +1314,7 @@ static const struct aeon_phy_data as21xxx_model_data = {
 	.is_generic_phy_id = false,
 	.override_modes = as21xxx_override_modes,
 	.num_override_modes = ARRAY_SIZE(as21xxx_override_modes),
+	.post_fw_setup = as21xxx_post_fw_setup,
 };
 
 /* AS21xxx Model Legend
@@ -1317,7 +1333,7 @@ static const struct aeon_phy_data as21xxx_model_data = {
 		PHY_ID_MATCH_EXACT(_id),				\
 		.name			= "Aeonsemi " #_model,		\
 		.driver_data		= (_data),			\
-		.probe			= as21xxx_probe,		\
+		.probe			= aeon_probe,			\
 		.match_phy_device	= aeon_match_phy_device,	\
 		.read_status		= aeon_read_status,		\
 		.get_features		= aeon_get_features,		\

-- 
2.56.0

