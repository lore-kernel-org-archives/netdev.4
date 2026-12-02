Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222618;
	b=h8caTwutB3vcI1JzMIzUI9ihGvnNgKIjXQ6dDpGJYiW292n3ZabqEZuZesBzvQJcBsxz
	 JhZ598o1Mz1Pz+VwRrR4Neg4HRqAhVIgjYeap0ixSYQIUWJfa2t2xwwbXurJ3b8Dmzxwp
	 lYvzEzKGePxqQjwkWBI2Saumig+Q7xXYBZX0hGltUT2UomBXyqaB7tSpGcV4fhkoRdEbp
	 JRu9p1BeB07EW8amPdY942fFmJYAtkLC1ofQ7mATWBRbTKtFvKoBRJ/+t7TpWo2/+UzVH
	 MwSQrqMO5aM14pzUV2XfslNYG6NQ0rQgEnSoDhHMC7JotvIAwLi7rTTe4XKoLj8FGzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2q5rZ2pLb/h6wjidkLZuid95ttDVJZA6ShD+OLAarM8=;
	b=qDC89l8i7NxtwJVJvr2onD2dtcThKrMf6ur6hLz31j9fFLNVmu9nS99GG2OxKJYtWpnW
	 +eqM/xZvsPSvvUItJgtltgUwjtSxm599gf4XejPexxK6wJmYJ/K0GMZTWPDL8TZo9WQHi
	 Vnv6D9+Txf2kwX//gaI+Y6ZVdLlDHPnUH9GOJX62QwkSfl3cNDNE0wPHSRBhjb9+e4Enn
	 uVs28YFZ9s0CwPxsK29IcyGXaCOL7WSoweHplFGJEapAg6yeGA/76dkabU9dS9i5vDjGW
	 GLWTx8N4cU28BIzRugUuwTZsiU5Kccd5Q0MSwEXUN36my9o74CwrhG8dH/Nhcg5sXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESamB4DY;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B6C606A690
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 14:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B6C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESamB4DY
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c15ccd7fb5so8470415e87.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 06:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222617; x=1796827417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2q5rZ2pLb/h6wjidkLZuid95ttDVJZA6ShD+OLAarM8=;
        b=ESamB4DYfwUErwxoj3CsdR6/b+280C20yi4bgJlvuZjN8Dcxf+zT12KjHbMQV95oRI
         HckVvHrty4OjP8YlFHmcnJpAVAhFyxY9ub/C1Keka8OmhzR5OLVGC23+c2+nI0TTE90I
         2tGeoXzmPqohf1ST7ZU6+UEL/YJc5z/Y58tw9WhnzUsmvQAu7aQbrS7pmGwM4u6YBUT6
         m35cqMaybRQ+bP3a3KjToL0j5pgB9vccELlBIn4XSqiMdOAJrPu4sfPlO6/rgqeD3pBZ
         CZuvx4QzfCO4NcmC6ULRszj6N1t6l+n92Ub30eod2oiJ1dN7yKp7Q4oL2NpYgXeVjVDC
         fuWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222617; x=1796827417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2q5rZ2pLb/h6wjidkLZuid95ttDVJZA6ShD+OLAarM8=;
        b=rvMUpRgHodNPs+tZwxZMsIjYbn001Ob0jQjV7n9neKHkHXu4i34+7TyEiATtXlfo6w
         hDQ69+9dByoJUj1uDV4E/ZOjmBuyF5Z8g49BcafJIADa8JtZ0qyN7INezn3CCGtvkKcP
         o41Rrd+cuB3qaL7f4Gu61Q3OpCanYqzz/Bek21HsgNf0vzufDr+1cnVjVxPthdPiLRlM
         ns3jJFdqSDLzV8umEeu1mpHZdRe9Lffm52zGWJPyXfwp3xAJZYDvoYN8mrZQ2Oj+OtQW
         bciM86ChkPwKq7A6yxOfxzUBf7k27lTt7l6JL9g2QxkisjO5w0AhufU51EEypwc9RWuC
         6frg==
X-Forwarded-Encrypted: i=1; AL+hErEiERSvCHEaAp67a+M/krpohqzVVtuXL1lNgLDI/tbXnYKzDqzQJ3HJgm0ZNdt1jOFBmCBHcOI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZxEiyZcXRTNSwkWQG1omqrJy10j3hkspp1A7m442srdV7qncy
	qavCvqyVHp7qXj8Tj9n0IQqwkiS3KrJxlw0knoXnDm+XOT39GXdrboQZ
X-Gm-Gg: AZFdTZe+bevqyk85xMJ5M4vG5WuDTYGhJBSrGshzOv4JW9l3fsx5aYkK8Urui5A/pnR
	mvnx9PdAwWYo6qsL5OESYcYjjJXf24YyXHVgcqJotv4Jl0UPzIBWRxQmuEK7Ns7HcimwMBSYYnZ
	wnRa7ps5aNE6tEB97WIFVaIivtaXSHdZE+Q8fDkX5jJVhTEXp6OQ+QExFL+Na4Sl5VMxmyb8Wxq
	KZvHE9+naP1nLOeKB1pZJ49vYeQz5WudzLHcBEyjp7BmtgQ+Dr4rIuDnW5pwvoXvSLMYSV4fg5A
	yjB0lnUwVtCsOwm/CsdNZcR/iC2eTs3xXg+ncrCWmkvKLosC8qGHlhwED3IOi/t+wN7CT8P0LjK
	dnnKBJX/puNmcAeTidCba726PH2r5osgqS6SglLoHvlJ8WloJloHMq84d1CjYlHgus6QeOIujLl
	aUmNGlOhDNJB4QET797HkCHZvGUaNDOFRU+tnQTXf00iGSwsW/2cqzktVj5lmgpXw/N/v4q+Ybk
	nvDGw/9KiURfSe9USYxKxZdrHZMWgtolG+8QiqnFwivzmloCc3buj/SqMcGg8J2KmvR8CF3CBIp
	DV7CjoRJfH10juwPYpiDFs6A4s7pnm7+JvtvrlVNm15cyeF2C4KRi6dJU/V2UsBlMw1P
X-Received: by 2002:a05:6512:1084:b0:5c1:ace0:73f6 with SMTP id 2adb3069b0e04-5c1bc7c1fcbmr15356056e87.12.1796222616661;
        Wed, 02 Dec 2026 06:43:36 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd017708sm9585066e87.35.2026.12.02.06.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:36 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch
Subject: [PATCH net-next v8 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
Date: Wed,  2 Dec 2026 17:43:25 +0300
Message-ID: <20261202144329.3167956-3-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the optional "leds" node supported by the DAP8211R PHY.

The PHY exposes three configurable LED outputs, each of which can be
assigned a color, a function and a default trigger.

Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
---
 .../bindings/net/dptel,dap8211r.yaml          | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
index 4cd0f9730d95..fa379a6c515b 100644
--- a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
+++ b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
@@ -20,6 +20,7 @@ description: |
     - IEEE 802.3az-2010 Energy Efficient Ethernet
     - IEEE 1588 SyncE support
     - Internal packet generator and checker for link diagnostics
+    - Three configurable LEDs (link, speed, duplex, TX/RX activity)
 
 allOf:
   - $ref: ethernet-phy.yaml#
@@ -45,10 +46,34 @@ properties:
     maximum: 2250
     default: 1950
 
+  leds:
+    type: object
+
+    properties:
+      '#address-cells':
+        const: 1
+      '#size-cells':
+        const: 0
+
+    patternProperties:
+      '^led@[0-2]$':
+        type: object
+        $ref: /schemas/leds/common.yaml#
+
+        properties:
+          reg:
+            maximum: 2
+
+        unevaluatedProperties: false
+
+    additionalProperties: false
+
 unevaluatedProperties: false
 
 examples:
   - |
+    #include <dt-bindings/leds/common.h>
+
     mdio {
         #address-cells = <1>;
         #size-cells = <0>;
@@ -58,5 +83,24 @@ examples:
             reg = <1>;
             rx-internal-delay-ps = <1950>;
             tx-internal-delay-ps = <1950>;
+
+            leds {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                led@0 {
+                    reg = <0>;
+                    color = <LED_COLOR_ID_GREEN>;
+                    function = LED_FUNCTION_LAN;
+                    linux,default-trigger = "netdev";
+                };
+
+                led@1 {
+                    reg = <1>;
+                    color = <LED_COLOR_ID_AMBER>;
+                    function = LED_FUNCTION_LAN;
+                    linux,default-trigger = "netdev";
+                };
+            };
         };
     };
-- 
2.43.0

