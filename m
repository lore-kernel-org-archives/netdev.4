Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220536;
	b=S90RoFJCVe+cOTj8H4vJX+qaq+1nYtfP2m3UeeAdyAYGtFDswTUZBtsoJVoHRXBhqZsR
	 CMGeQuxLchGPPh0Vlm7YjTI5oPvu0Y0Owu+rrweaBxH8kqaUMk/lJ//jR//0UHcEsQxtl
	 QJgpMYaElUjlKZu2xsLP63yQjv3/OSVbcDDUrtRLygsMY5EcAEnp1Z0v9HnlDzCU2GgNc
	 WbqWA/bNuCvgjYY6xtfR3FsgF9SpNtBH7+qDWzDpbzmDVPknWCm9EVHKJlaspz4dVan9k
	 MMk5OnV1Nmm0d1RX8e2AEN56KntCWMXF4W+qNOLzgf13wDRU3+8qJlN7xE16xSXxJSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220536;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=gTTN21UvpIHOP1DNUkFx8Pu4vpd4z9Wt332AVprTPJ8=;
	b=jnO+OBKbIzUae9DMFAYcMigRkrHfc3PsCItZTv8lC/dh6ctVmLnwTn3amVp9eiDfVoQj
	 lpoN97RWXKT2emsu98cGzGkuEmhzQgBWXAWD4sXj2r2rbubx0uyAj+ibcwcZyh8JJkUTG
	 Rwj163z+2QN1xhuY3AJspwU3ZobBpFXNBn7/3FyBhcwllVNEA2rpyZTnvuuSCRCzLFctf
	 ZJ2Y5CXKYukRIjzibGZuBDMtMdxf1bOiGBmhQQauXXRfr0fN53e0QwlAOMsCHDuKm1gCK
	 unXx4kFdZtGkOqZmgZ1+i/c4lNkjAkJClDRAgVitPneNadzEt1uhW4g/5M6h5rtBEsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QqxrxO+I;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0BB606A69F
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 14:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0BB606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QqxrxO+I
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 99686C01339;
	Wed,  2 Dec 2026 14:09:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9C9316075F;
	Wed,  2 Dec 2026 14:08:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 85BA511EA19F4;
	Wed, 02 Dec 2026 15:08:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796220533; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=gTTN21UvpIHOP1DNUkFx8Pu4vpd4z9Wt332AVprTPJ8=;
	b=QqxrxO+IXpXZwgPjcxm2op726IK4En7Sh3AhSN2LM78O8E8bjePwwWvO9SuKo1CdIPwEqQ
	kOOCmKDyEH5xT8NrPMJO+02No4mPWfxPYDrAN1CzqyIpWy5SYalf2N9LoVnQ6np7c8vna+
	HKM3Xmb1VO0m65bGglV8mKwo46iKP2VfdA45+qvJkiAqeVUpZRLwEUCu8cWTbQRETn0thg
	iavdWAb6ZT8zXGnVNsoZwWw4IcE70qXx478izQGAMW9WBVOdN9jccannRl/ku28G1f3+X2
	W6u7HLzaGuIlVwmhQisk4Ka8kiiQJD/Q5wY/asxPwAB39LavlloE82oS32q5Ig==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Wed, 02 Dec 2026 15:08:13 +0100
Subject: [PATCH net-next 6/8] net: pse-pd: tps23881: Factor out power
 policy configuration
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
Message-Id: <20261202-feat_tps23861-v1-6-7d8320369817@bootlin.com>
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

The sequence that enables the manual power policy and then programs the
power policy limit is duplicated in tps23881_pi_disable() and
tps23881_irq_event_over_current(). Factor it out into a new
tps23881_pi_conf_pw_pol_limit() helper.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---
 drivers/net/pse-pd/tps23881.c | 41 +++++++++++++++++++----------------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 04ee7f8f3e18a..a7ff69e2561b4 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -215,6 +215,23 @@ static int tps23881_pi_enable(struct pse_controller_dev *pcdev, int id)
 	return 0;
 }
 
+static int tps23881_pi_conf_pw_pol_limit(struct tps23881_priv *priv, int id)
+{
+	int ret;
+
+	/* No power policy */
+	if (priv->port[id].pw_pol < 0)
+		return 0;
+
+	ret = tps23881_pi_enable_manual_pol(priv, id);
+	if (ret < 0)
+		return ret;
+
+	/* Set power policy */
+	return tps23881_pi_set_pw_pol_limit(priv, id, priv->port[id].pw_pol,
+					    priv->port[id].is_4p);
+}
+
 static int tps23881_pi_disable(struct pse_controller_dev *pcdev, int id)
 {
 	struct tps23881_priv *priv = to_tps23881_priv(pcdev);
@@ -277,17 +294,7 @@ static int tps23881_pi_disable(struct pse_controller_dev *pcdev, int id)
 	if (ret)
 		return ret;
 
-	/* No power policy */
-	if (priv->port[id].pw_pol < 0)
-		return 0;
-
-	ret = tps23881_pi_enable_manual_pol(priv, id);
-	if (ret < 0)
-		return ret;
-
-	/* Set power policy */
-	return tps23881_pi_set_pw_pol_limit(priv, id, priv->port[id].pw_pol,
-					    priv->port[id].is_4p);
+	return tps23881_pi_conf_pw_pol_limit(priv, id);
 }
 
 static int
@@ -1198,17 +1205,7 @@ static int tps23881_irq_event_over_current(struct tps23881_priv *priv,
 	 * to configured it again.
 	 */
 	for_each_set_bit(i, notifs_mask, priv->pcdev.nr_lines) {
-		if (priv->port[i].pw_pol < 0)
-			continue;
-
-		ret = tps23881_pi_enable_manual_pol(priv, i);
-		if (ret < 0)
-			return ret;
-
-		/* Set power policy */
-		ret = tps23881_pi_set_pw_pol_limit(priv, i,
-						   priv->port[i].pw_pol,
-						   priv->port[i].is_4p);
+		ret = tps23881_pi_conf_pw_pol_limit(priv, i);
 		if (ret < 0)
 			return ret;
 	}

-- 
2.43.0

