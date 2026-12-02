Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220530;
	b=UgInpMg+DBLSAddiTz1MLsrER36bCmEj8PIJ1FsWYaKcb718VXr0eEcgzPt4OqzmVdGu
	 r+AgeIWXoh1O+D1rFdL8IhW27YWeFg4ZZvFUDUJ+Pd9hOyVbBtbLoMh8DOU4uQJ5Dm0gR
	 Jo5sT3u6wmYqKyTeUnaIf/IoITcKelY9xc2fu8yvcxvn6G16aOIh31VD8gaiehV9uBNbu
	 MQRGqvMd5P5TheZICK7zO8vRgGcovkjRdFgJCW+1TtwExiAa2QVPJX9z9R7whbXx9CIcn
	 KDwUaY2mY2aMvcOcbDeDtnZGSuLTtc5xvwM+GWjxUX03bsKKujm7976STSFv5F/HuxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220530;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=9AnUpHrfG/EO0FxrYWIHQjdtcvBmRS3svV5vj/ndBlE=;
	b=VQmaGSn04ezqTTZEFxHDn9P73hpokWJyDgc9H0zZ8kt9I/vxpCaxvqasAY+3cQQcyrmU
	 pboF0gLrk+yYUWJ/+RTa65oaJJNsfT7jg7PyiteuTQ2DQ3nykp+1guFKCYqxaf9SAwNGq
	 DKiDdK1pTpkIYUsX0kJloVLTXweuHu4NojH+X5u7mugbM6unYu0ewweSH2od/xLVbIJNv
	 d48T52q9UFlp672m96Ww8hNVLtdbtAEohJFcRc9ob7PE3Y0gMrYZ7Zmfa9OLulTCvLUx8
	 QLNSj5MGXwV2OOEKxOVBDX1keNjKhedBepBXWbeFRGIUjk0FKisy1i3RIER59SRRcLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2JFfs1Zq;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EBC606A6A3
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 14:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EBC606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2JFfs1Zq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7905C1A18E5;
	Wed,  2 Dec 2026 14:08:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 44A5D6075F;
	Wed,  2 Dec 2026 14:08:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 29D7811EA198D;
	Wed, 02 Dec 2026 15:08:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796220526; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9AnUpHrfG/EO0FxrYWIHQjdtcvBmRS3svV5vj/ndBlE=;
	b=2JFfs1ZqqwdtEUj4xKKdaiD14HHhohD3oSNwGMdOj7vpJ0ur9C1Ges3AvN+noGaSPXJHwh
	3YvOxjnjHieON0dX98dl/P6EAVbW6GS1528WW99BgWd35Cu4fI7fHKsYk8bBPEVJH5NnUq
	gKPkLxnneOF9+6AOXrBx+rqI8Fvx9sHlpiy5f7YbxF0oIE7jm+eyQ5d3OR7G+T4G0eEFRV
	HA2Gqh03VEWN9wP3Uku9bsJY27exCxQmQV7xJfp9+CfBBh+SJeljY5pmK8kcNTslk2wxTF
	PlWpSC2JeVpV0LBOCxYarSrvKM6fEDYueoyCu9SX2vFaNEeTbd9DKXdql2NBFA==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Wed, 02 Dec 2026 15:08:11 +0100
Subject: [PATCH net-next 4/8] net: pse-pd: tps23881: Use new mW/uA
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
Message-Id: <20261202-feat_tps23861-v1-4-7d8320369817@bootlin.com>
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

Now that we have helpers for the mW/uA conversion, use them in the
tps23881 driver to avoid duplicating the code.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---
 drivers/net/pse-pd/tps23881.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 244ce596d845c..d993652a508d1 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -424,7 +424,6 @@ tps23881_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 {
 	struct tps23881_priv *priv = to_tps23881_priv(pcdev);
 	int ret, uV, uA;
-	u64 tmp_64;
 	u8 chan;
 
 	ret = tps23881_pi_get_voltage(&priv->pcdev, id);
@@ -446,10 +445,7 @@ tps23881_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 		uA += ret;
 	}
 
-	tmp_64 = uV;
-	tmp_64 *= uA;
-	/* mW = uV * uA / 1000000000 */
-	return DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
+	return pse_to_mW(uA, uV);
 }
 
 static int

-- 
2.43.0

