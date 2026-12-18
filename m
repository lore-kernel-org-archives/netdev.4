Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591875;
	b=i8iEsSwTvD/3S/UYJqBpk0Ks/uWCf99n6mz7pTfD5X5siI0LLF95ZGh+hGl7WFHFjNaT
	 DRMCCkWhyyw+ctYYJ2BfqlR0a3kN4H/J+kdiSA9JPsel6VZHHnrgo+wDcEPKwndaKTKGz
	 k0AYKRqNlXsFOhvkivWoF8XyP78DtXPeviFB7mKVVPUw7Jc5LoSnMF4u3Ca/J+rGEp8B3
	 k/YsZBnW72q65GuzBdXx1ieV/jZ7CTrhKrHOlB7o0J9Jb4Ua7GprtR3ltMjs5/vLwqM8o
	 6qIrD98BoaOIzLn1UsbYXj28ROt+/GZuq8emlUaV1P3O3m5/eKgDhbTEbwiDc5b9oUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591875;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=tkkGsAgbstc5BJGeu6yCxx6aDNQ/g+gTgV79HALTitA=;
	b=x8DRtQK1ktOekTadWSHGVyvjuxkiXGmXg5988H99du67Pvnxmk28D4sYMxv8UZ4ZvKGS
	 6p5a2/80pE2F7xmaasrMOwKYHmW/+QNSZCxIQHEtSmWQ7lMu8tFG++k5TMLtCtKj7bgfO
	 CO75Gunkrx6zOPVek+doNiSDHmSibEriU83hvoUlCaAlGLhpSFiChd3Jv0V6G4MQ0c9It
	 xVPrEde26eHT/Bead0VzVwy89rzFbeXwXH0vL0gvzgG9i+UiLheRClTrrf1dYtMuzpT0M
	 vtzFuPF+LOLcdrxIxMLYwg9NIRds6OQWOKbomx5qCPIDnu9A680SqEFcVFDWjVI+Brw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oMM+tqa9;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAA8606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAA8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oMM+tqa9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C748E1A1B21;
	Fri, 18 Dec 2026 11:04:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9CA956054E;
	Fri, 18 Dec 2026 11:04:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E9683103C14BA;
	Fri, 18 Dec 2026 12:04:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797591871; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tkkGsAgbstc5BJGeu6yCxx6aDNQ/g+gTgV79HALTitA=;
	b=oMM+tqa9xUGC12vpZe33SxJAMbMT4+etyNzJU2mwdypeILXdqznSfYtJZ0gSGgC3g+M27L
	hyNmY1bOEqGia7aXDo4rYDtTRUy5OFYPzNopGu24ILvisVhYk1OnccAh2Vq75TH2XpGedz
	BcZJ5Bdspy4dplzGVfWPXwYccUF/m5RuNzqmQoAGAUUPnb3g6GYrFSWYD9UQsh4T9SMVLi
	nU7FSB586IByy56obzD13XPuX/0RqR+2EI8oLpyVomkMhZPFi01f74nnclcONRbKZeWHAD
	7e3hvi1aFPlI/m7gI7zcEH4SiR8GIoTWGo0HrN8rFIp35gHQ9uNAQZdY1ahB4g==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Fri, 18 Dec 2026 12:04:06 +0100
Subject: [PATCH net-next v4 3/9] net: pse-pd: si3474: Use new mW/uA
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
Message-Id: <20261218-feat_tps23861-v4-3-932bd38b723d@bootlin.com>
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

