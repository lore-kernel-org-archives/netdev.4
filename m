Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921731;
	b=IYSfwbdtNvhWIejO27n0oBPIKd1D8fUGFGP1udW37s6yEhDhYLtp2LhUDs+ABru+dU+F
	 t/zDhPQWrMkenZzlTJ601ojIptnHMLAsWFQ4kyeI6GMuUYS3e2xxmfDuDh9jP1BhahGMJ
	 dmxpYRFl4SZesxwLtDmCvdoVKjyCshgZMq8whWhiq+TO01EIQCRJlIVEOxgxuwyA6iHuk
	 BqdqIXhmkJoYEcxP/KATxO+xJqRzxtsMfTGiasSC/DQZ9fGN3eJfJU7Hzfao31fV+0FNj
	 u37tvM+X40n+5Nd9j/MqtV5JWRJwdJiN2TLecT0XOzmTRxGZdTgCVm1YRiEsEvh9BCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921731;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=Imzfbr3tCvRbtPnexgaomunz5CVdbeAvfRPEpevE9q4=;
	b=L1PoEvHrneXN54KuUhXdQMDE02YSiybe7rP38C7esiMgn4mUtCjXdsPhewXCqIekek0Y
	 tkttWYfDOKj4iwoqevwXS9lDYpFSd9Rc8r6z7cotZmwaPl0MzLBtLFylibn27TBeQ1+fL
	 2KGRTBvfzmD71ezcav6ZocSupBEml+JyQbWB7n7U4PJ3U7QA9w9kjfDIYvkRYKmqlYqLt
	 K48ay6njRD61oUCYW9sl7h80kkmJdj8+CTPXcSKkvt9rogoEZVmzpe80CIt5MJGaVfKN2
	 dd3kScetxDVINOOMnE9TpgIb2d3vtrWLSo0d/u0yURjoIL6VEFMwO6z498OH4G2HbbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ALkR7RKA;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C39B606A335
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C39B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ALkR7RKA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 981D2C026F0;
	Thu, 10 Dec 2026 16:55:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0734460861;
	Thu, 10 Dec 2026 16:55:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 101D411ED12E9;
	Thu, 10 Dec 2026 17:55:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921726; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Imzfbr3tCvRbtPnexgaomunz5CVdbeAvfRPEpevE9q4=;
	b=ALkR7RKA617oj30PaMNOfjtDI1+Lqturmo7dHTMFS9oELtgS4fFl7+zJ8SkcZiAaMdHRKI
	NeXTK25UGM/O67id6zcHYcAULekcmozg79VkrhiMQQVcU4vKCIYMbfIF/1CCejOKvSPPVy
	vXbisbI/Vk0hikQEG2Hpb74jczhUz9afjvE+HxqEIzr1v0Q2b/w37RGnnLHGRpYsvZAu7W
	ClDvvLNteyyQzco5WVGYwfr6n+dFypgvrHuKHa7dTcdsxjIwSSj0Cd7x1RjL5meDasZyUv
	5FPCa7RqYbcbxsz++kAbsDV7eXazpxU0sO8WVaX31Z2u/TyuanuFWwmIEETdUg==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Thu, 10 Dec 2026 17:55:04 +0100
Subject: [PATCH net-next 1/4] dt-bindings: net: dsa: lan9303: document LED
 subnodes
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
Message-Id: <20261210-lan9303-leds-feature-v1-1-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
In-Reply-To: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com
Cc: Maxime Chevalier <maxime.chevallier@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Pascal Eberhard <pascal.eberhard@se.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, 
 "Paul Louvel (Schneider Eletric)" <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796921716; l=3563;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=zNUndRFD868W2f1cswf7+keolcTjPhGyJdGFZczEVLs=;
 b=UTNrbJzaXpdYXXU0I48inYDhEzFxf7v4Eq0dObcziUe97toIwRez5Cp+zshUvpYyrlmnHjX9Q
 g8hNHXljCLkBe9OOIIc3G8xZRDZ79v8tCLRxCBbh7wrDn30QwN+5bCD
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

Describe the LEDs in the Device Tree bindings and add leds node in the
existing example.

Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
---
 .../devicetree/bindings/net/dsa/smsc,lan9303.yaml  | 76 ++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml b/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
index 42f8473538a0..afb67b03823f 100644
--- a/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
@@ -47,6 +47,42 @@ unevaluatedProperties: false
 allOf:
   - $ref: dsa.yaml#
 
+patternProperties:
+  "^(ethernet-)?ports$":
+    type: object
+    additionalProperties: true
+    patternProperties:
+      "^(ethernet-)?port@[1-2]$":
+        type: object
+        description: Ethernet switch ports
+
+        $ref: dsa-port.yaml#
+
+        properties:
+          leds:
+            type: object
+
+            properties:
+              '#address-cells':
+                const: 1
+              '#size-cells':
+                const: 0
+
+            patternProperties:
+              "^led@[0-2]$":
+                type: object
+                $ref: /schemas/leds/common.yaml#
+                properties:
+                  reg:
+                    enum: [0, 1, 2]
+                required:
+                  - reg
+                unevaluatedProperties: false
+
+            additionalProperties: false
+
+        unevaluatedProperties: false
+
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
@@ -87,6 +123,7 @@ examples:
 
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/leds/common.h>
 
     /* MDIO managed mode */
     mdio {
@@ -112,11 +149,50 @@ examples:
                 port@1 {
                     reg = <1>;
                     label = "lan1";
+
+                    leds {
+                      #address-cells = <1>;
+                      #size-cells = <0>;
+
+                      led@0 {
+                        reg = <0>;
+                        color = <LED_COLOR_ID_GREEN>;
+                        function = LED_FUNCTION_LAN;
+                        linux,default-trigger = "netdev";
+                        active-high;
+                      };
+
+                      led@2 {
+                        reg = <2>;
+                        color = <LED_COLOR_ID_YELLOW>;
+                        function = LED_FUNCTION_LAN;
+                        linux,default-trigger = "netdev";
+                      };
+                    };
                 };
 
                 port@2 {
                     reg = <2>;
                     label = "lan2";
+
+                    leds {
+                      #address-cells = <1>;
+                      #size-cells = <0>;
+
+                      led@0 {
+                        reg = <0>;
+                        color = <LED_COLOR_ID_GREEN>;
+                        function = LED_FUNCTION_LAN;
+                        linux,default-trigger = "netdev";
+                      };
+
+                      led@2 {
+                        reg = <2>;
+                        color = <LED_COLOR_ID_YELLOW>;
+                        function = LED_FUNCTION_LAN;
+                        linux,default-trigger = "netdev";
+                      };
+                    };
                 };
             };
         };

-- 
2.56.1

