Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591865;
	b=CVHXrNVrLyKWe4C31+2/d5sIPEVu9BMLP231pMrzQHFl1JJr8WL/YEwlASa9choSSm+3
	 Od7q/6JsVgLUcyP60RyKKYKueYc0uBfwikTafObmtOaD2bl4NM0sqvmGfvDfurO+UDs3/
	 wwuZt1JhLXYe9B5/9NHGGYg7q0O7HlHWX+L8UNzs01g/IS9RbrldeKrXEFZxGexQTbWBJ
	 K/8E8fC5vVxl3WW9QM4tsv5o+2vD+L9OJV3I9CFD1Z7gKjAXsZ2dBNJBk5gA9ZsDUt7f6
	 fF2Zy2hHn9zwyI8sZ1uvOGQzHHtpNViFhVr/4OxgTuhAS2ydLFlW79sl2fUoWQz8Crg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591865;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=O2Ye25I1lebcX3rvwKtc97coonvhDSH6BFDyaDQ4qNU=;
	b=n+IB4kuKw4pVAH8U+r4yErY20V0dKHS4pNrX72Afu2sP8rJ6v/Wf0hZs9V0Fs/gDKXu+
	 DF2QaGGjIXnAoxsSW70nbVjTNKvDNLQI6aLWItTTg2O6LFb+WuexiXY4vZW9OnA4jb8wH
	 0kS5794EGckR5dV4ls4KHWwbiSR2tSA6wIaybYGzKXg5roKQLcWQO7e7uNob7ixnFE3qh
	 6e4X/xeoMAMAdPpt7wHIVVXCQOy3/xyj0mcbtQfnEymEgct4iX7tm8Idp0G9yzzQlQO5E
	 48NVY3xYJeZ+v11y8XJG/9CWjtMmANMOEaJ7EbP3EPt8k7nXpuBCoOYMpKjolpbiWLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g5fYsVva;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0ED606A334;
	Fri, 18 Dec 2026 11:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0ED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g5fYsVva
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 086DC1A1B21;
	Fri, 18 Dec 2026 11:04:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CDF166054E;
	Fri, 18 Dec 2026 11:04:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9CBA8103C1EFC;
	Fri, 18 Dec 2026 12:04:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797591861; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=O2Ye25I1lebcX3rvwKtc97coonvhDSH6BFDyaDQ4qNU=;
	b=g5fYsVvadVnHb+ESNuHlbfRjFmyosPhRdqttjDclaGd3U+HkgAix+gKXBFzes1RfaNzMoQ
	eYrdBmiQjRhoV/NrGWFKSfuAYrq1LIcTH6FCzyUVr0E/QSwwRqyBy5b0wCUtzxziDRs73E
	Oi+fXvq11+K9qyQKxYdEB+kPg5u6i8j0zbbOVpquG+nu6ACt4Pwl8VhazNBFlPT2Imo5G0
	kwrR/WRRJJSy1+OJ9Kg5A3Mq6RiE054m+xeooWYduyk6dMVgiROmY5AtVZt2Vk7A/zldPY
	e5tuCaSSslGvTnIB9JAb/l+550fuwvoFV+20Yav8NzMLoqDgdNMynj4QGzv4lQ==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Fri, 18 Dec 2026 12:04:04 +0100
Subject: [PATCH net-next v4 1/9] dt-bindings: pse-pd: ti,tps23881: Add VDD
 and VPWR regulator supply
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
Message-Id: <20261218-feat_tps23861-v4-1-932bd38b723d@bootlin.com>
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
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

The TPS23881 takes a 3.3V power supply on VDD and a 54V supply on VPWR.
Document the VDD and VPWR supply properties.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
Change in v2:
- Extend the vpwr supply description
- Modify the vpwr supply devicetree example.
---
 .../devicetree/bindings/net/pse-pd/ti,tps23881.yaml     | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
index 0b3803f647b7b..0c7427335c988 100644
--- a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
+++ b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
@@ -30,6 +30,18 @@ properties:
   reset-gpios:
     maxItems: 1
 
+  vdd-supply:
+    description: Regulator that provides 3.3V VDD power supply.
+
+  vpwr-supply:
+    description: |
+      Regulator that provides 54V VPWR power supply. This supply powers
+      the controller and is also the source of the power delivered to the
+      PSE PIs, therefore the vpwr-supply property of the PIs references
+      the same regulator. This is why the same vpwr naming is used.
+      Describe the supply both at the controller and PSE PI levels to
+      keep the power topology explicit.
+
   channels:
     description: |
       Defines the 8 physical delivery channels on the controller that can
@@ -83,6 +95,7 @@ examples:
         reg = <0x20>;
         interrupts = <8 IRQ_TYPE_LEVEL_HIGH>;
         interrupt-parent = <&gpiog>;
+        vpwr-supply = <&vpwr>;
 
         channels {
           #address-cells = <1>;
@@ -111,7 +124,7 @@ examples:
             pairset-names = "alternative-a", "alternative-b";
             pairsets = <&phys0>, <&phys1>;
             polarity-supported = "MDI", "S";
-            vpwr-supply = <&vpwr1>;
+            vpwr-supply = <&vpwr>;
           };
 
           pse_pi1: pse-pi@1 {
@@ -120,7 +133,7 @@ examples:
             pairset-names = "alternative-a";
             pairsets = <&phys2>;
             polarity-supported = "MDI";
-            vpwr-supply = <&vpwr2>;
+            vpwr-supply = <&vpwr>;
           };
         };
       };

-- 
2.43.0

