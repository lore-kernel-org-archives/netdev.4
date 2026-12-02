Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220539;
	b=OSuKUqseDrp4Fs2D0uaP2cU5wQ6SWXfLErgQzdaDnP68Co47uTD1/Pd39/cmU8R+EQHD
	 4estxkG0U/OZRyP/5kaoH2JPfqtzrR4CkJsf6jpeuTCeCl4NVlJqjkxtFZMKICiYOq2IP
	 eAX8ifpPjN5AvBupmZ5b6JPaWna0dnvfCdk3HflFKIEsKmzQnM4DfzWapMdLQHEdt6DKx
	 0p55fiAq/Lg80USKhVDLB0KqYp3FqDNslwh09QKi9ODT+QDnU1ktmeY5rQJdm/fYZmpdA
	 gm1sD2MWF406PBtcMLwXxtfTKdx+YZjJIzDGvGphC4JHcwWjGVCWG89hWOPAFprrBFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220539;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=3tXiJA/ZlN2TlybYth4fl5tGqZCVr1WDwmD1xfpQqXs=;
	b=AG3qhwsa/jyCBC+xP+yLUfFTTGWGSMVCEAYlOprmN57Z+VwTcIOWaOXHigEZsSBRqJ2S
	 +G3wRJe4CW66bSgM4L4AwksoQU/3w1gGB3gQ1nB3dF0gduNnXPLacO8k/dR2M3N6jOh0V
	 4ZIOmQ2ihZHnL4LyOc6QMWAzooi/m5ygCgyOioSzkRo/MA9tQombnPqpe2Ybg9YhmtD+N
	 nlQnPO48ZHouHmjxraEsh0ewOsZ2BvaSytxlM/pMmEdS4iForzt3SFbosLWUCUGltXygw
	 KuWGBSQH4GQ5l0HyFMRN+CJvHO7jOwzNe2j1TqlhHlehlLH85WTtVXMcPQhkYuZqEcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wA4wlxdz;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26B9606A697
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 14:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26B9606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wA4wlxdz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C443D1A18E2;
	Wed,  2 Dec 2026 14:08:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 99BA16075F;
	Wed,  2 Dec 2026 14:08:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9EE0411EA198D;
	Wed, 02 Dec 2026 15:08:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796220536; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3tXiJA/ZlN2TlybYth4fl5tGqZCVr1WDwmD1xfpQqXs=;
	b=wA4wlxdzksvUQ5vd9qKInekMIyamQ5Oy2J8bcArHl9bwYZD/QW4PYAx1jdh9fraUQeN+rB
	dFAg1IMWpBF9PP6TKvCyipX6ilkKS6wmdHFqxyEBpteGiSs99BnTwItDhz1mfyIUSgPZKX
	NLytZtYdsPDVdr1hlazYSPNAw29mjgIcnik746uEctzh7fvAg4GsPY6Texuw1fILTfihVT
	CskwHmkAPDcOj9y5L+A+cVdD1CKieEcqwD5gnRJyHPb6ZS1RZvORRxOWWy0pLyd/5ANEKR
	NBgxfETHzMFBQbFVWqUPAtluIX1yUQXzQM6QGAIoscgdNKX/HPacliK8aWzVuQ==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Wed, 02 Dec 2026 15:08:14 +0100
Subject: [PATCH net-next 7/8] net: pse-pd: tps23881: Use fsleep instead of
 mdelay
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
Message-Id: <20261202-feat_tps23861-v1-7-7d8320369817@bootlin.com>
References: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
In-Reply-To: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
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
---
 drivers/net/pse-pd/tps23881.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index a7ff69e2561b4..5736f052732a2 100644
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
@@ -982,7 +982,7 @@ static int tps23881_pi_get_pw_req(struct pse_controller_dev *pcdev, int id)
 
 	/* For a 4-pair the classification need 5ms to be completed */
 	if (priv->port[id].is_4p)
-		mdelay(5);
+		fsleep(5000);
 
 	chan = priv->port[id].chan[0];
 	reg = TPS23881_REG_DISC + (chan % 4);
@@ -1121,7 +1121,7 @@ static int tps23881_flash_sram_fw(struct i2c_client *client,
 	if (ret)
 		return ret;
 
-	mdelay(12);
+	fsleep(12000);
 
 	return 0;
 }

-- 
2.43.0

