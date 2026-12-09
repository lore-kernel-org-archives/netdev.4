Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789372;
	b=oW/I34HsZxEIB+u2PThgY7DkXsMe3P9sveZXu1pbljkgAtU/FPZYHT1kGjvePPlcXhX5
	 iSd/IssHmw0Zxxq+YE6OYLIPsHfvkyVrx48aCPLXr0i2/P78EsjSFpaU3URK6NzMYnYgp
	 zv28x9so1i34Ay9KpubrjIz7rFAZrM2aTF/tFcNquQy7U0F6xyF1hX7DG3hyQZC05bJrQ
	 rAcCIFDnQZe85g9bwDcryo9eGLtT78KRYWBlF6HVtsMZhmIN09YM1HTd4boU3qYhZP2Fb
	 0AlXmVfMXutSv7cBBLGdIHEYz3A7YaJV4zRCbWxtzlLf2BOdKnhqvVhoFf8k8YvbXkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789372;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=IjX2xd8zv4ElUggjI9PO6UduLlyqiuz926q2+39zQuw=;
	b=xGuWjvQuraW+hKTa8Fn9tZgWsr2sjo9+PhaVrTiQqxgHUGfhiGw66iux/CRX+He8rJLP
	 UckKdtX33SSkz37i+0x0tCldL/IioI3raW3bCCaxuG0Kp9PesutCSf4lGHTPsdRw1Scoc
	 C/R1dse1SeRCTcyg+vwgooIAp3IQW4wb2/+SNz3aMw/RX38Su6FnO5NF/iLHMpM5lUxG9
	 /YxMpSj6kLZS4DAt0f3Bs+Upu2ET4E9IakdPJdL7nfhybkLoF97sw9GxlCPkxZRm1z6bx
	 qiGReqw6kUSnmGuHM2fmuudconQ7kSowDA1hkcYMcSqhS56TNizqmwug1r7m9cXLndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aqR19z5B;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE06760A2605;
	Wed,  9 Dec 2026 04:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE06760A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aqR19z5B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789370;
	bh=lVfZ/F6qaAyqL9zfzQNVT6kb/gpnSy+7ycMBf5NvBIc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=aqR19z5BuAqzDDrjO5X15kgUpF7wViiBFikfJlWjGiQWbzi+Iz3tBCF3BPwRyV2Qi
	 jimuVsZy4PsElEKNhlaSUAFzcZFsu8vij3xL5HgQa5mYi5fS7Z0gFs5tzpEC1+Ezju
	 sZWbXYd0GKa4/m2ASXNfSjUBdb2nz9YHWnvpExErm2nh8JN6K0Q9aQY8MJ6PVoPDMh
	 7hULWyDB3t1qY7tCMiL1GGkoOz5bWvaY2k2tiRE/UOwZO5of6WBu3MBLdxPDFIpxp4
	 WcQSUOfilpkt3HHwSrZKLPoO8yxNlyndR64pzmg0XPluxASppN5IamD6mjPm4tqwOb
	 lMFxv9pY+87XQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4BE7D17E0939;
	Wed, 09 Dec 2026 05:09:30 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:18 +0200
Subject: [PATCH net-next 17/23] dt-bindings: net: aeonsemi,as21xxx: Add
 AS22xxx Ethernet PHY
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
Message-Id: <20261209-as21xxx-gen2-v1-17-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
In-Reply-To: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

AS22xxx is the next generation of Aeonsemi 10G PHYs.  It reports the PHY
ID 0x7500 0x94a1 while no firmware is loaded and, unlike the AS21xxx,
this ID is preserved after the firmware is running.

Document the new ID and require firmware-name for it as well.

While at it, drop the stale 0x7500 0x7500 ID from the description, as
the AS21xxx exposes 0x7500 0x9410 while no firmware is loaded.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 .../devicetree/bindings/net/aeonsemi,as21xxx.yaml    | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml b/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml
index 69eb29dc4d7b..14f4cc96b357 100644
--- a/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml
+++ b/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml
@@ -4,17 +4,22 @@
 $id: http://devicetree.org/schemas/net/aeonsemi,as21xxx.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Aeonsemi AS21XXX Ethernet PHY
+title: Aeonsemi AS21XXX and AS22XXX Ethernet PHYs
 
 maintainers:
   - Christian Marangi <ansuelsmth@gmail.com>
 
 description: |
-  Aeonsemi AS21xxx Ethernet PHYs requires a firmware to be loaded to actually
-  work. The same firmware is compatible with various PHYs of the same family.
+  Aeonsemi AS21xxx and AS22xxx Ethernet PHYs require a firmware to be loaded
+  to actually work. The same firmware is compatible with various PHYs of the
+  same family.
 
-  A PHY with not firmware loaded will be exposed on the MDIO bus with ID
-  0x7500 0x7500 or 0x7500 0x9410 on C45 registers.
+  A PHY with no firmware loaded will be exposed on the MDIO bus with ID
+  0x7500 0x9410 on the C45 registers for the AS21xxx family and with ID
+  0x7500 0x94a1 for the AS22xxx family.
+
+  An AS21xxx PHY switches to a model specific PHY ID once the firmware is
+  running, while an AS22xxx PHY keeps exposing 0x7500 0x94a1.
 
   This can be done and is implemented by OEM in 2 different way:
     - Attached SPI flash directly to the PHY with the firmware. The PHY
@@ -54,6 +59,7 @@ select:
           - ethernet-phy-id7500.9472
           - ethernet-phy-id7500.9482
           - ethernet-phy-id7500.9492
+          - ethernet-phy-id7500.94a1
   required:
     - compatible
 
@@ -73,7 +79,9 @@ if:
   properties:
     compatible:
       contains:
-        const: ethernet-phy-id7500.9410
+        enum:
+          - ethernet-phy-id7500.9410
+          - ethernet-phy-id7500.94a1
 then:
   required:
     - firmware-name

-- 
2.56.0

