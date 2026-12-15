Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328231;
	b=libNO0Efmrjvf0/UYCZq5QqIRpjtbWztIAOmk32D9IhHGx64Q4ciYJkhKjgaqGwU59WY
	 FOshtrA3Mi8PORshZBQxwr4scyoXNdnGVr+lPI3pkYqolH5wVM6GbaF6/IhIUGKNARQBd
	 hx+StNdbjUKKNLwjt5Iaxx7vkNN+ngmOF6O/C+V3r5DiEqr8rZiSzH5cy3sKGSbi2NO+Z
	 v8lJ3aTd/4lGlwGHjI3U+BbIe+YHFsmL6H4gx+4/gxk5LfR+3Tp5131reJbgUK3obv2rh
	 OZ2gWOoS3diNEo5tu3FEau6iBFuD7Y62Kmnv36q4PYQQgQ8a3QV0al/Bz7lBa7Hmh7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328231;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=tkkGsAgbstc5BJGeu6yCxx6aDNQ/g+gTgV79HALTitA=;
	b=SiwDVCSZ/LeBA/GYLS/PdsqNzBz9Ee8WfkRHJsaocSWkHVTniZ7S5JE3KDB+D+0O/41H
	 MhhOPwhLTr6ss2fDajflxW/gAE6Rj3fra6vJINLMbOXn2Z3MEVFaEw8rm7VEz59p58x7D
	 zBMClUsHOMUZy40TIIu4rHxhleZ9YPtOY+vErfKVAQe151Ld+WnLEnfrFJ7c1EOm7k3b9
	 aP04KOQgMsw2K73CJAlQt9za0a/2lhbPPCdjbK8FBAjv/M+nmxJzBWT8/YNcOKJS5gBI7
	 iKEaccfsFoJYsZ/TsNaEIwUo5XygiJCrqoUpLCjt2QOSsuA9e4EJmZ+8Uk8/0LO2juw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M4VRKvpR;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41EA606A339
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A41EA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M4VRKvpR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5B40B1A1AC8;
	Tue, 15 Dec 2026 09:50:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2F48060080;
	Tue, 15 Dec 2026 09:50:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 862D9103C1CB3;
	Tue, 15 Dec 2026 10:50:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328228; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tkkGsAgbstc5BJGeu6yCxx6aDNQ/g+gTgV79HALTitA=;
	b=M4VRKvpR3DK1UDbvOJaMJl9wR/I1t80Q8BecFay9VTGkcoyaWu7bvHrhiE7ScDiKsgCISk
	/WTtRX7vbCAvhfDaX011tkYyKR3t3WEPQ+hJBvUMNPfrk4Razo8utW2VyzW7Xv1fIM4tTW
	Vgh1b4F67++DL4piFzcLJUBmvwqjNo4gw6y4ZA28woJomZLo79ReFw0hVB42tyzmYt0BvH
	RmUsmeuQ40duoKXVps6WQePkwyWqmD+RYUBkghmnJkwiME9oey5OsK2Wp7bd4NFM0E32hA
	3NpEFm41YJJKw2+DKGQkxLgzvM5XRP0Ee3yrFyXQXtLzCv6vGiiRQ2c6jnSgBQ==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:49:59 +0100
Subject: [PATCH net-next v3 04/10] net: pse-pd: si3474: Use new mW/uA
 conversion helpers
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
Message-Id: <20261215-feat_tps23861-v3-4-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
In-Reply-To: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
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

Now that we have helpers for the mW/uA conversion, use them in the
si3474 driver to avoid duplicating the code.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/si3474.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/pse-pd/si3474.c b/drivers/net/pse-pd/si3474.c
index c18df3c2ceb6e..c9b07914e4386 100644
--- a/drivers/net/pse-pd/si3474.c
+++ b/drivers/net/pse-pd/si3474.c
@@ -440,7 +440,6 @@ static int si3474_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 	struct si3474_priv *priv = to_si3474_priv(pcdev);
 	u8 chan0, chan1;
 	u32 uV, uA;
-	u64 tmp_64;
 	s32 ret;
 
 	ret = si3474_pi_get_voltage(&priv->pcdev, id);
@@ -462,10 +461,7 @@ static int si3474_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 		return ret;
 	uA += ret;
 
-	tmp_64 = uV;
-	tmp_64 *= uA;
-	/* mW = uV * uA / 1000000000 */
-	return DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
+	return pse_uA_to_mW(uA, uV);
 }
 
 static const struct pse_controller_ops si3474_ops = {

-- 
2.43.0

