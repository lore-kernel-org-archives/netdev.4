Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591901;
	b=jlupDVIs36+eC9nahJdU4IdqQRFO+0O71dC7ZfaN/wtS09WPgZiLUL0kdyRV94ZStkiF
	 RYzzJ5NipGFjSzjwfkFMWOH9Eq0edr7YH6397MHmFE36wNyNB1TjsJQbOq5qxfGmarHkN
	 yZanQzHiJ2ase/aDTYSHFaBpbgEPoXdES4vCkmW7hre2R91j2jx7Yk4itmi6J719I7asS
	 Dbl5M8mNDJUEGa8i92+TyZVodFNtioHJTGMa6h/WzOVOi9Wkj8Q/OcK0HTfuM61fN43ky
	 VW8alg784UAsX1R/eHm69JOLn9XCqP+WMJZFQSyldBI0PcnoNHxn6woHhWV4eIaRl+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591901;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=XgJ14QYmEjlwe7cRqr9aIquCB4Q5W0QhHu2a4wnibxo=;
	b=gQAIEPAnVklsVHhWzyJEJmPy0leKU8jQpEI3yiL7fpvWZ78fCE4i0Fsh9+guz2ldeTGN
	 lMUwiTB84XvkaJbjpuvyq9q3Y1vfmPdMqLQiHU1LUOCQYRJhG0yXbX3t1X0/Qy+4i9rH6
	 EloXMCRzJJbfTJ+ygl1aMdD97Rr58WTUBV8u7Tljw1+oVFz8NcX+G4SMUbm02zQIy1vM7
	 y58mzORBlvRwyFaJ3k0od8awSheaem/NlrR8MGhyhD81PQhicIuSkDpDAA+MPaHMldk1y
	 1ydV6t8unEfbhA5om6Oajf/Jyyl02Ch8Vy8MK4TxT+Slumnhp7JXEjugGd/F0bTZa1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=byzZOsh5;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEA3606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEA3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=byzZOsh5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 642FA4E41A1F;
	Fri, 18 Dec 2026 11:04:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 37FA36054E;
	Fri, 18 Dec 2026 11:04:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 70EB8103C1F89;
	Fri, 18 Dec 2026 12:04:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797591894; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XgJ14QYmEjlwe7cRqr9aIquCB4Q5W0QhHu2a4wnibxo=;
	b=byzZOsh5TjuAFTmvSHMeSDh4DVi63nrrgmHNTDPOiep4Ouc1UEkTRz5mLl7H3vgyqr3glF
	MJIwUV6AD8ultnnDbUjle+w5q9Qx/hS7CCUwB1/MXiyBOY8m5vJITKu2ni4ZMa/OFDTBPn
	qW3TGagkOHKtuh5qN+0kuB8VGk7018+xI//v+dicTMItoqzkby6u2Go6swiscAeVqi6RW4
	UZ6370P0JR3xhyCm3iUGbhGaVy6aRwu+sbiKw8NLJ7Z0IsXG1P4ARnItPEk9msllb+1BNl
	btY3TjV21wJcip5W6teEphLWz8PFp4w4hg4B7zUf81GATzjlFfyNVCOMomIg1g==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Fri, 18 Dec 2026 12:04:10 +0100
Subject: [PATCH net-next v4 7/9] net: pse-pd: tps23881: Use fsleep instead
 of mdelay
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
Message-Id: <20261218-feat_tps23861-v4-7-932bd38b723d@bootlin.com>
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

The code does not run in atomic context, so busy-waiting with mdelay()
is unnecessary. Use fsleep() instead, which sleeps for the requested
time instead of wasting CPU cycles.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 9b9441736a317..4fb8f72ba49c5 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -260,7 +260,7 @@ static int tps23881_pi_disable(struct pse_controller_dev *pcdev, int id)
 	 * configured again. According to the datasheet "It may take upwards
 	 * of 5ms after PWOFFn command for all register values to be updated"
 	 */
-	mdelay(5);
+	fsleep(5000);
 
 	/* Disable DC disconnect*/
 	chan = priv->port[id].chan[0];
@@ -1002,7 +1002,7 @@ static int tps23881_pi_get_pw_req(struct pse_controller_dev *pcdev, int id)
 
 	/* For a 4-pair the classification need 5ms to be completed */
 	if (priv->port[id].is_4p)
-		mdelay(5);
+		fsleep(5000);
 
 	chan = priv->port[id].chan[0];
 	reg = TPS23881_REG_DISC + (chan % 4);
@@ -1141,7 +1141,7 @@ static int tps23881_flash_sram_fw(struct i2c_client *client,
 	if (ret)
 		return ret;
 
-	mdelay(12);
+	fsleep(12000);
 
 	return 0;
 }

-- 
2.43.0

