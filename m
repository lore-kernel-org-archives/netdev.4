Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517218;
	b=owkS1yyEguRAKaVesE6bgzL5HM7KB7hKNoNUVMxBWqsKHxFYBMO4Oqtv1iQ/JiMKCoan
	 W95RHGLmgtNGrj5CWj3t1/7xLr5L05RGGoMmz7N8TBtEvax+4er9MOfIBae77A6EXpipe
	 /4mUXbv/4p7eSlzBD9MxpyJ9WDNUzTVwLnkxv6/VT9jTeyQdd9K9akwUhi4/ydFURf04w
	 Ax1ilmDo2xUajv2pQpad4Wn1YvBHDTGrjRdv1ln87H6ac6jeY96xGzD7MUrthrTXXgC38
	 EmYQO/COWGJBDt9X0tBYPJ53/5rqFuXufpBqXce2C1sStexi/W5hJK8iS9Dg2OMzF3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517218;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z6qK8TDLjcVaqXbtm+tb+g/YVDrbUvwRM8bygT5vmXE=;
	b=U6kpW2MBUyu91EMaBALK5HAszibYuTrmBWXAgdQnoc/WOFZbBCwV//xxGk/gb+pj71M7
	 9DYHhZCZaBl/4KpuZb4Oo1CnpJehs4vw9J6oxX4PJYXlO0jaozbFqiE5tSzmA6kjmPcen
	 mT7KxlmZrLHR4Loy8NKT9fAYo7RdFUG3LO06Ve+mANVpjWwyN6NRpwPwnH1X/qLellpA0
	 qPbN+G5VXvi1IXwl7eTOM/Qr4NBNFlC9woGWGgcGtk+GXLAiAcMeRbdhQDvV8q1IZI8TS
	 rGTb+PRWAtBYHCNEDNo9fk4SHcvZd7Iqyexab5ojNyMl82utH9lS/YGhFMt8dypBnpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB02606A31D;
	Thu, 17 Dec 2026 14:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xeAkC-000000005vp-1XGE;
	Thu, 17 Dec 2026 14:20:16 +0000
Date: Thu, 17 Dec 2026 14:20:13 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Piotr Kubik <piotr.kubik@adtran.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: Chad Monroe <chad.monroe@adtran.com>,
	Piotr Kubik <piotr.kubik@adtran.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH net-next 4/4] net: pse-pd: si3474: support reset-gpios
Message-ID: <b7998df56d2ba305b2614406230ed5e6f51d2575.1797515533.git.daniel@makrotopia.org>
References: <cover.1797515533.git.daniel@makrotopia.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797515533.git.daniel@makrotopia.org>

The Si3474 keeps its port configuration across a host reboot, so a PI
that was enabled while waiting for a PD reads as disabled when the
driver probes again. Pulse the RESETb input described by reset-gpios
at probe and wait the 30 ms the firmware needs to boot (data sheet rev
0.5, 2.13); the controller does not acknowledge its I2C address before
that, although table 5.3 lists 5 ms. A hard reset requires
the host to write PORT_REMAP and PORTnm_2P4P_MODE once (4.24, 4.26), so
write the identity remap the channel numbering assumes and the 4-pair
mode of each PI, and keep the power allocation set by the AUTO pin or
the reset default.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 drivers/net/pse-pd/si3474.c | 86 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 84 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pse-pd/si3474.c b/drivers/net/pse-pd/si3474.c
index 966a47cd026e2..f992cc12319d9 100644
--- a/drivers/net/pse-pd/si3474.c
+++ b/drivers/net/pse-pd/si3474.c
@@ -88,6 +88,8 @@
 
 #include <linux/bitmap.h>
 #include <linux/bitops.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -100,6 +102,16 @@
 #define IC_ID 0x05
 #define SI3474_DEVICE_ID (MANUFACTURER_ID << 3 | IC_ID)
 
+/* Data sheet rev 0.5: RESETb pulse width (pin 44) and boot time (2.13) */
+#define SI3474_RESET_PULSE_US 10
+#define SI3474_BOOT_US (30 * USEC_PER_MSEC)
+
+/* Port configuration registers, written once after a hard reset */
+#define PORT_REMAP_REG 0x26
+#define PORT_REMAP_IDENTITY 0xE4
+#define POWER_ALLOCATION_REG 0x29
+#define POWER_ALLOCATION_4P_MASK (BIT(7) | BIT(3))
+
 /* Misc registers */
 #define VENDOR_IC_ID_REG 0x1B
 #define TEMPERATURE_REG 0x2C
@@ -175,6 +187,9 @@
 /* PORT12 / PORT34 PCUT_FAULT_4P bits of SUPPLY_EVENT */
 #define CHAN_PCUT_FAULT_4P_BIT(chan) BIT(2 + CHAN_IDX(chan) / 2)
 
+/* PORT12 / PORT34 2P4P_MODE bits of POWER_ALLOCATION */
+#define CHAN_2P4P_MODE_BIT(chan) BIT(3 + 4 * (CHAN_IDX(chan) / 2))
+
 struct si3474_pi_desc {
 	u8 chan[2];
 	bool is_4p;
@@ -200,6 +215,7 @@ struct si3474_priv {
 	unsigned long class_pis;
 	unsigned long power_pis;
 	unsigned long pending_pis;
+	bool hw_reset;
 };
 
 static struct si3474_priv *to_si3474_priv(struct pse_controller_dev *pcdev)
@@ -402,17 +418,59 @@ static int si3474_get_of_channels(struct si3474_priv *priv)
 	return 0;
 }
 
+static int si3474_ports_init(struct si3474_priv *priv)
+{
+	u8 mode[2] = {};
+	int quad, id;
+	u8 chan;
+	s32 ret;
+
+	for (id = 0; id < SI3474_MAX_CHANS; id++) {
+		if (!priv->pi[id].is_4p)
+			continue;
+
+		chan = priv->pi[id].chan[0];
+		mode[si3474_chan_quad(chan)] |= CHAN_2P4P_MODE_BIT(chan);
+	}
+
+	for (quad = 0; quad < 2; quad++) {
+		ret = i2c_smbus_write_byte_data(priv->client[quad],
+						PORT_REMAP_REG,
+						PORT_REMAP_IDENTITY);
+		if (ret)
+			return ret;
+
+		ret = i2c_smbus_read_byte_data(priv->client[quad],
+					       POWER_ALLOCATION_REG);
+		if (ret < 0)
+			return ret;
+
+		ret = (ret & ~POWER_ALLOCATION_4P_MASK) | mode[quad];
+		ret = i2c_smbus_write_byte_data(priv->client[quad],
+						POWER_ALLOCATION_REG, ret);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int si3474_setup_pi_matrix(struct pse_controller_dev *pcdev)
 {
 	struct si3474_priv *priv = to_si3474_priv(pcdev);
 	s32 ret;
 
 	ret = si3474_get_of_channels(priv);
-	if (ret < 0)
+	if (ret < 0) {
 		dev_warn(&priv->client[0]->dev,
 			 "Unable to parse DT PSE power interface matrix\n");
+		return ret;
+	}
 
-	return ret;
+	if (!priv->hw_reset)
+		return 0;
+
+	return si3474_ports_init(priv);
 }
 
 static int si3474_pi_power_on(struct si3474_priv *priv, int id)
@@ -937,6 +995,26 @@ static const struct pse_controller_ops si3474_ops = {
 	.pi_get_pw_status = si3474_pi_get_pw_status,
 };
 
+static int si3474_hw_reset(struct si3474_priv *priv, struct device *dev)
+{
+	struct gpio_desc *reset;
+
+	reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset),
+				     "Failed to get reset GPIO\n");
+
+	if (!reset)
+		return 0;
+
+	usleep_range(SI3474_RESET_PULSE_US, 2 * SI3474_RESET_PULSE_US);
+	gpiod_set_value_cansleep(reset, 0);
+	fsleep(SI3474_BOOT_US);
+	priv->hw_reset = true;
+
+	return 0;
+}
+
 static void si3474_ancillary_i2c_remove(void *data)
 {
 	struct i2c_client *client = data;
@@ -960,6 +1038,10 @@ static int si3474_i2c_probe(struct i2c_client *client)
 	if (!priv)
 		return -ENOMEM;
 
+	ret = si3474_hw_reset(priv, dev);
+	if (ret)
+		return ret;
+
 	ret = i2c_smbus_read_byte_data(client, VENDOR_IC_ID_REG);
 	if (ret < 0)
 		return ret;
-- 
2.56.1
