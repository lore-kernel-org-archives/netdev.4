Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591909;
	b=ckG/CnHBrW3ZBrkh4Y24xo3eo/7IE6C8Qmt3FyL4gPgHu+pfPxig7IeHq7goMBA1YgGG
	 kEmSO3Q+CgdBpvuc/c8KOksUxTLMZDwhwlWA5eG9EP0axylfUvY2GXV6iGvlhDOXAJxe2
	 ueSAyRUc9zw/EP9vYU21cE1CTbuAdaQq1/gQ6h2EiosxTOcj9DEylTn/y9clVC2ZOreFM
	 mJqh3/tx4avU8GljJzG+7YtBeFT8Zm+X0JGcgIP/b4Ibdk6hDydp65WGBzyfhntGdnUPw
	 F2C+Ij8vLskatatdw3jK/b9j2zG3ChCAjkI0H0K+mGS/dYr0d3VSKB/QRYi9/kL7fKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591909;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=0UCEZMhqqaSghA9x3YYE8XpJV2igsp2W2yWZzYCBEjU=;
	b=Uaa5TGnVS9UQRZlNuOe/hU6GI7EC3RrzxYiXiBZYy8FbmPOZLCcfII8ou/7jsgwJGtNM
	 eeBBqvW8zby8np9CkmntJxmyQAYCLfOCoY5WQ91t3HHZrAoMgscGunn64Q/bQ0rMmVHBw
	 rB/Gnv6YgPwfvW0WO3zvW+ZXCklnxeg5K13TR8f76ADXuSeQ+ijbdIuRHcS63uMYrJDzd
	 +tgt85g+mGaEtox+bVulfhaomZHGnlSVwoJDCv7kOxbtzyEObEwJKxCYTvxO47mIh2/dp
	 iSAAXm6yY4nGyzb5SpW+nT2So/QBxRGc4lV1nVN/wx/rn/JYnz0+Ko0+mw5Tfi+e8VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WBEgYOIa;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDD9606A336
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDD9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WBEgYOIa
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1EDA5C0A29E;
	Fri, 18 Dec 2026 11:05:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 268776054E;
	Fri, 18 Dec 2026 11:05:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3B564103C11C5;
	Fri, 18 Dec 2026 12:04:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797591900; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0UCEZMhqqaSghA9x3YYE8XpJV2igsp2W2yWZzYCBEjU=;
	b=WBEgYOIasQh6MgogvVzZn9BhA7OX18Y9PXE0rZYt0cjdbpXiUEjmlMOOWlOSxmTPLbUlGu
	4fTTfW8lm20GCABsvlVZpbe0TjLLS8/RT/tu5y7smHpyH0R/2SDXoHjuDsrLkktuOrk+yv
	/jbDwRTxOJ2wemnjHiScQCYi8i8zpm8FuYK392OnRqD3Cmrl5cacmfXtWFJ+bOpfgZM7wV
	WM7R0f6SzE0qUpCzJZDvNqYdqw5Jln4+kdkmBsPzoMoYjpYZSi13WhMFaZKn49QIl0TReM
	q1K5HXHZcZRy6qFeBGZiNSifgOyf6rFghNYSBFgIsjxh4Ef66I9evyatlLQ2NA==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Fri, 18 Dec 2026 12:04:11 +0100
Subject: [PATCH net-next v4 8/9] net: pse-pd: tps23881: Add reset assert
 action on unregister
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
Message-Id: <20261218-feat_tps23861-v4-8-932bd38b723d@bootlin.com>
References: <20261218-feat_tps23861-v4-0-932bd38b723d@bootlin.com>
In-Reply-To: <20261218-feat_tps23861-v4-0-932bd38b723d@bootlin.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: roman@damex.org, maxime.chevallier@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com, 
 devicetree@vger.kernel.org, 
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

In preparation for adding support for the TPS23881 power supplies, add
an action that asserts the reset on unregister. The reset must be
asserted to turn off the PIs before powering off the controller, to
avoid possible back-powering.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---

Changes in v3:
- New patch
---
 drivers/net/pse-pd/tps23881.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 4fb8f72ba49c5..1b868e9aa3be3 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -1440,6 +1440,13 @@ static int tps23881_setup_irq(struct tps23881_priv *priv, int irq)
 	return devm_pse_irq_helper(&priv->pcdev, irq, 0, &irq_desc);
 }
 
+static void tps23881_reset_assert(void *data)
+{
+	struct gpio_desc *reset = data;
+
+	gpiod_set_value_cansleep(reset, 1);
+}
+
 static int tps23881_i2c_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
@@ -1470,6 +1477,10 @@ static int tps23881_i2c_probe(struct i2c_client *client)
 		/* TPS23880 datasheet (Rev G) indicates minimum reset pulse is 5us */
 		usleep_range(5, 10);
 		gpiod_set_value_cansleep(reset, 0); /* De-assert reset */
+		ret = devm_add_action_or_reset(dev, tps23881_reset_assert,
+					       reset);
+		if (ret)
+			return ret;
 
 		/* TPS23880 datasheet indicates the minimum time after power on reset
 		 * should be 20ms, but the document describing how to load SRAM ("How

-- 
2.43.0

