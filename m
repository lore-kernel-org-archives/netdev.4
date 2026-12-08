Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747197;
	b=cLNcBaKqRFj+h7rrR24s91dq1pSgYJMOSUd0gJUEw1uar3Fg+nDgTCJSkmXi/u/FJb7W
	 sNJO03bRXRQ8zWbB3YJo0MiWdD11+v8vAbZW3Z6Mdi7YQlPC0iG7ifKEW+eN+ipnU2iRu
	 s4k1UIgMj0WVBxQATMPrQfo/+QlN6ImnC68JWAc/lgV+d5jFygZCbJWc6ch7t0eSeBsCm
	 GTYqlI3behoVvzUSfmdRf5ox3fqvd44qS6hClhlGiYCR1jw+AgqokDLlzZEylrcmfFWLF
	 pvRQFWz8QS1/i6sECnWucTAFKrLre9DFFT2qxSIW7EiAO8MNe//cQ+GBgx/YoHbMVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747197;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=S+DyCzeGh/90COT3qmK1BIEodxCmQTvTd6f9FSkQg68=;
	b=nQli9v+FTfGzpfCgLb1XpvfhiYAe58eYo55QBCap7QK2JnoXaBh7ft2Nf7QF5+5HNgMo
	 jGXuen/tqj7yYl4Z1m8KANcQSbIcl4KdwZiZGool1K00ySkcbD7DUL7+4F9yngce9GUNA
	 5VDCRgd6JFU9C1wC06avu21OBwBSkKb3hzTY0le1WpHdjJ+vK23WeVtzA+459dlFwnGoU
	 1wFRoS9xYbjxS9Z2jrmD24H8jWvMqiS21+iuoLuFJoXyaBT02i0vWASn1SDZp7aNdWEWV
	 gyed2WvAJ+t7u1xNuSah/OCCsA9GGQXpEHVdRPumZcHx9/l0zZRIyR02kYcI6tWTIDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Etm8wOWN;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6499E606A6A2;
	Tue,  8 Dec 2026 16:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6499E606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Etm8wOWN
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BC56D1A19CE;
	Tue,  8 Dec 2026 16:26:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9043F60259;
	Tue,  8 Dec 2026 16:26:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3E674102F08F8;
	Tue, 08 Dec 2026 17:26:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796747187; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=S+DyCzeGh/90COT3qmK1BIEodxCmQTvTd6f9FSkQg68=;
	b=Etm8wOWN/eLD+KK/ze8W9D1PGYodKOju0ocvdvOTeUV8JxZN1IlqUYR2PseSDe7gG7U0Ay
	VrtyCNTU5oYPdyYiyTEwQb6PKFJU8coA3BBmMY3sg7+bfTvCIM5WucH74FJAhbEyeIL/sk
	cBjsViHGpoy/6vipAnOaGyjNoQk7bgbB9jNBK1bzU9fOW798yGYQ3j5KvEsnsK0KN7SgUn
	3WuKOwk88qwyoN6SByBU6hlyhyiIeOXggT8UZG5PPMl1XJEIu0an0cOjkLyim4+n7mGdau
	+TgzjegJlyaAH+BUp1uzANEZFEG6MnknJxblApMAlUfr5wh+XGx+ZvFwVeu22w==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Tue, 08 Dec 2026 17:25:34 +0100
Subject: [PATCH net-next] dt-bindings: net: dsa: lan9303: add Microchip
 LAN9354 compatible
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
Message-Id: <20261208-lan9303-compatible-v1-1-9ab313ccdd2a@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBAAvyJ77kKylqL9Sukhiauu2FWSWATx7
 03b4zDMHJA4Cie4VwdEfkuSRQvYSwVhdDowSlcYyNDNkmlwdtrWpsawvFaXxc+MrvPtlcj03hK
 UcI3cy/6bPkA5o/Ke4fk3afMTh/x9wnl+ADEb9ISAAAAA
X-Change-ID: 20261208-lan9303-compatible-adb94220fb12
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 "Paul Louvel (Schneider Electric)" <paul.louvel@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796747182; l=2342;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=HibB7KrlFE/+FtspWkHTxjqlgQJhXEqkdzjyxvdMiow=;
 b=ccFpsJZ01Ecyk2KQNdzPfVWc4ykIi5lrpAncI51OxxfH6h+HUPNzG2q96j+J98zKId5Y0/3Yv
 W3v/CJKNUtgAmpbeOAWifIYdlIY0Pee7lDmO44WIq1yPGjzJhW85ICr
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The driver has matched "microchip,lan9354-mdio" since commit 13248b975038
("net: dsa: LAN9303: Add basic support for LAN9354"), but the binding only
documents the two SMSC compatibles. A board using the LAN9354 therefore
fails dtbs_check even though the driver binds.

Add the compatible to the enum and mention the LAN9354 in the title and
description.

Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml b/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
index 42f8473538a0..95abf043a118 100644
--- a/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/smsc,lan9303.yaml
@@ -4,15 +4,16 @@
 $id: http://devicetree.org/schemas/net/dsa/smsc,lan9303.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: SMSC/MicroChip LAN9303 three port ethernet switch
+title: SMSC/MicroChip LAN9303/LAN9354 three port ethernet switch
 
 maintainers:
   - Frank Li <Frank.Li@nxp.com>
 
 description:
-  The LAN9303 is a three port ethernet switch with integrated PHYs for the
-  two external ports. The third port is an RMII/MII interface to a host
-  processor. The device can be managed via I2C or MDIO.
+  The LAN9303 and LAN9354 are three port ethernet switches with integrated
+  PHYs for the two external ports. The third port is an RMII/MII interface
+  to a host processor. The LAN9303 can be managed via I2C or MDIO. The
+  LAN9354 is supported in MDIO mode.
 
   Note - always use 'reg = <0/1/2>;' for the three DSA ports, even if the
   device is configured to use 1/2/3 instead. This hardware configuration
@@ -23,6 +24,7 @@ properties:
     enum:
       - smsc,lan9303-i2c
       - smsc,lan9303-mdio
+      - microchip,lan9354-mdio
 
   reg:
     maxItems: 1

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261208-lan9303-compatible-adb94220fb12

Best regards,
--  
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

