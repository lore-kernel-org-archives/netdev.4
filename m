Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648995;
	b=m4Jm9x1saHseI23zQJZ2oe552reyDJ2NCpZ6gEiv1o4MnbhS+OcEst6h6TMCDoWDywKO
	 pIwJlT6Zr2kCUX8YUggUZ2twQ7I8ie4IBk9aTpXloW5uNuCbN1RaqQe8ST4nYOkdmjxvH
	 TAVFPwU5h7GhUGAxB7ESBmYEkHIKDUtJcL/5krPKAfOtWaCh2eDC0zIIoOFba0xgB4lRR
	 oRpGgCpzW/Dv5oXGuQwKYhD+CzMdJjjBK3LFCciRUY6uOi0n0NBupxtpW9ZnDl8wQP75y
	 7PpmViaxOvdQScV5fxUo+UwdIHvsk0Z64R6kzFfmP7r8OqMtuHDmzoXds6QUNmFmmrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648995;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=fsXqCZUXuzN0bFUkoGI1ub0hW9UCB1DDYnH+S7EXr7k=;
	b=bZNzpnGPovco2mc9Q/b63+XDxPsnF7ygPNWhQ4JjpCqgYQ/Tu4BMwwYkuTc3/Rpcz2Dw
	 Zby9NLjRHy51gGCMJ+9zDCCbFmP1s3woXO6U/6/nkzor2wQFbkCFxeom3gm2mjGOilPNF
	 SjLCcQ/RxlAizUuKk15lFCiGZV/yYC1tv59jovBA2regDiY1Pg/5VioJdwzaJ3JFyAzAh
	 B3rbKhJtY+PRWExvb92sSORDyQswUK7f5zU5KpdeFv9s9SnSRVuqAWwVZO4Yhn+JnAKV8
	 2/e25qlGKEykugS/ay5At4OGuCVapzjlQuH2W77nCCVzNiebuJ1uBdX0inCQ6otNP9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z7u8jMPz;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3955F606A337;
	Mon,  7 Dec 2026 13:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3955F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z7u8jMPz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EB6EE4E418EA;
	Mon,  7 Dec 2026 13:09:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BF3E9602E2;
	Mon,  7 Dec 2026 13:09:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 13EAF11EA15C7;
	Mon, 07 Dec 2026 14:09:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648992; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=fsXqCZUXuzN0bFUkoGI1ub0hW9UCB1DDYnH+S7EXr7k=;
	b=Z7u8jMPzoUKtUFf+obI2Br25jyc+FLiLLUP6IW3CsJC7bbrl9YUlz0noSVaaPhszutpHZQ
	RHAGmdGE3zEOoM8nJynNrFZHEuYGbaMHWYfAIY4hZLjEwjDCW94sP55Kp/AFYqGpdRPREB
	D0MwXTUdLAv2I9wLTkgiMQKC7GDuWD7l/aXjit8peIUwiUJgL3cLhCyq1rZ0ZuWdBqKTP5
	aSwTe+4i2aJtPcD3wRpUDQNNfGLMx3l4F8i10jlizChxfzVcydsgACknsbx+kjUCwqbECO
	FP6AAX/6JOquy4cxJheQLCTC2nZceY8pNjDfo1NMvkoTJnSIeJKgUp7jMPF3qw==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Mon, 07 Dec 2026 14:08:46 +0100
Subject: [PATCH net-next v2 4/8] net: pse-pd: tps23881: Use new mW/uA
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
Message-Id: <20261207-feat_tps23861-v2-4-56cd36af4767@bootlin.com>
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

Now that we have helpers for the mW/uA conversion, use them in the
tps23881 driver to avoid duplicating the code.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 12991c35ed570..93962e0fe3390 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -444,7 +444,6 @@ tps23881_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 {
 	struct tps23881_priv *priv = to_tps23881_priv(pcdev);
 	int ret, uV, uA;
-	u64 tmp_64;
 	u8 chan;
 
 	ret = tps23881_pi_get_voltage(&priv->pcdev, id);
@@ -466,10 +465,7 @@ tps23881_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 		uA += ret;
 	}
 
-	tmp_64 = uV;
-	tmp_64 *= uA;
-	/* mW = uV * uA / 1000000000 */
-	return DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
+	return pse_uA_to_mW(uA, uV);
 }
 
 static int

-- 
2.43.0

