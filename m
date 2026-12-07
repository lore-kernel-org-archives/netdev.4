Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648999;
	b=tZJR1QsKi8qhreU6z6OBmnx90qLfOkELy3Z+NVBHVdAMJcGRDQa7/dCB/NAtPtlO5VXo
	 D3cBra01HKUCSBxTSn/wcR2YcqgVsk6aHrxWikgNIu9QvWUrkxdgDRSzt8hJsCgsUdGQH
	 Sh0ZmE2bIwgkCV0BNR0Z0v+OAnHp8m/tqDHHt8Qx0DMVLn1PIO8Jbmr/mKLg5HETuAE9E
	 Nn9DNZbC6E6BFeepeEWjra+MM1JsQXTA0BynqYtQ2SJNozNrmEb4NRS3cnxpny/dy0UzC
	 qveEEffEp5+7esNKUNV8MhVF1IqRoOYO3bsJO18LLWFO8lTLdrWP44LaEEME0OfkN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648999;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=V1f1KJGHc/oHBDrfD/PyjRAoiu0ijX7VBUNpx6wccPM=;
	b=U0L6z3gS7u4vJqjxumZpspfF23BR5VQ1Xs9/1AGQ1TnQXPO/V+vWs+E3uBerWqJ5b3En
	 XFEM6d3hwQV6ya9ujSX42zq9P4MSnwd3X54LE51e8U9zVnTFXNXDcp1+MN6CMamJgyURI
	 9PKhQv80wAYwt51HA7szEgYTGVaueJ98AAhtpa5gdzAoBo2dPxDpWuktSr83ArmRcViIU
	 AtoMEhWw7/JEKwc800rDNr7m/9K3hEwvtXsnWGu53aYCPiBIX+KX99Hp3scsEoe4aidH/
	 ODZL5O2vVv8iYvjkMGoGXkZN7z9HnsbnNTQOhZzV7h2xpgNPSI0FrdcQk12+uGF3nkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D4Bm1reO;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D003606A32D;
	Mon,  7 Dec 2026 13:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D003606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D4Bm1reO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E4C76C08C84;
	Mon,  7 Dec 2026 13:10:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BA0E4602E2;
	Mon,  7 Dec 2026 13:09:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B04BF11EA15D0;
	Mon, 07 Dec 2026 14:09:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648996; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=V1f1KJGHc/oHBDrfD/PyjRAoiu0ijX7VBUNpx6wccPM=;
	b=D4Bm1reOd2K0JShUUQ9SvejYcFmXT7EWxQMW+8YqMOkDhTSZv6s6e28keCsuiqyk2LuwBi
	f7ciD4T7+ofin+kx6dDQj35pBq39EV2Oci8qmzW+QOgk2k7KNtjKOPV9XP5ZOOrYqxrdah
	NMEYnY6kuXgokNdXbjasx2yu29WtE+XFPB8ajQm+tsHZ5pDyZxcO7X0gk2J6Xr+ItSkuvw
	KgBpBcH8ayRNNnsaCSyOjAbQgq8Whf84OaAIf4Xngs0wZJVNmy+ZKaC3mpITt2XaIfSw1e
	Kz/O7KPN4jb1tV/5VKGr6BblgCXqhywubQTBGxAhAC3EGEDZ1L0te9sJmMHB7A==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Mon, 07 Dec 2026 14:08:48 +0100
Subject: [PATCH net-next v2 6/8] net: pse-pd: tps23881: Factor out power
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
Message-Id: <20261207-feat_tps23861-v2-6-56cd36af4767@bootlin.com>
References: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
In-Reply-To: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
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
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 41 +++++++++++++++++++----------------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 80391df443511..fbf8c5ae87ec1 100644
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
@@ -1218,17 +1225,7 @@ static int tps23881_irq_event_over_current(struct tps23881_priv *priv,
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

