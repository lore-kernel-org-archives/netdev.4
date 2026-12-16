Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405748;
	b=fyAbEFvVuSjfD6g5Tu2oMMmSBeSnLUWyhbgvnBOldMRNqU+3hC0ZRRWwcue9huixVlTJ
	 EHRfwRDTVKoL6VW4fTHsWTLggTcRUCwxyZ6QoVcbC5F4fXKvBsGfyA/VePsjeHcTWvDcI
	 E0mhlZ02AnmzkyADqTmiV/+fnrAB6aJRAlksxqZeRppxWbMLLGqzsLTJ6ThCVdbemhU17
	 oUwBcWoOBkQpfgwVORAztNh9apv1dOD5LSenf57+LiwW3+ZrsE879I5zmOAHQKhiJ2diY
	 To+nGht5hS4nSF07PgpZF1VMK1z654XhHCW+5Cyr6Nw2RwZvfd3vsKEOsGTOP6lAIXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405748;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=zhq9cfm3P/15vtAd/ZjDO8vosvLdo/xGcUhHbjHnvjI=;
	b=DjFLvyXAvzUxCBh2h7WnY6SbBnYWYV9i3Xkj6Iup/eCS54amS5LhJCdpWAhF5O+rmlLu
	 2Da+NYE4CyhE6q80WXwX7GZH1ahOoUmJUOO4D2+gnhPJdIGJfsERx3M8MCSODJfctISCB
	 A+88aAjXZ/KLpBxwngfBCxhqTAa9CW7w0oLSbSqyvWATFKvQswekvyriWTOJG6XCdfss1
	 rVGI3E5bAJ2aSGB+K4UJ3su1jJmHm+Yv+swsAduZmoH1Mvo8/qtK+Y2xGtZFb+FHyIJSj
	 2Xq/pF4P+sH9PXyanrX1wgVQuwn5tc6rjgLJFDrci50zbyLmeSMjxGUtV9d18J+b4bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4F4606A33A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC4F4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55fd7f75ff2so17545521cf.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:22:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405747; x=1798010547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhq9cfm3P/15vtAd/ZjDO8vosvLdo/xGcUhHbjHnvjI=;
        b=ve85/jbiXN2mljw9ugnBdQMwJd26GaZFmEsNOodgylPPmRk9EbWMdWc0zE/3C7gWhl
         kMEn0MEPahhVkr/xvG6iwtXOV8/KbC6EotnlqV3kcq6dz9ElxsWVon6EBOysBtJjIjdw
         4VdPE5ZgL1NqqwHIuy7kYpFdB0sLB9CiYjBa+IrblpYfZpbm/yZemUyARpHuH6rhSsFI
         XCayYsgvxPwgzN+L7hUor0AfPqaEzzTFVOndRcT3heoeIv4pcEceuxD83Ou9ld0zJPWf
         I/rJW4hGzkMxQ1kiZex1yjQ1nQ/e1EtSyTvHmDiUIQ86nH/MUBPTiVwkb2roMmZQPZpe
         LSxA==
X-Forwarded-Encrypted: i=1; AL+hErGdEU0y7d7agUi+PDr/nyV/4z+PflWZGQzbHT6j9VQRTF7c0qELryFgKG6HsF4Pr48RwRnFWwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKONSoYAX1H/9LfzVQPVSAtMkGgXXzbzEZom3vMZNqh3V64pFr
	yc80/yui05jUpLM7+NzRWbdENt45zckwXhV6UAzQhZv8IsRFyYcVdDeG
X-Gm-Gg: AZFdTZcQTTkhsrZuei8k96+NXrcOaLpSjWPoP2sccCDO4HUPR0Hd6HKRrg49qrYLTui
	Hm64WfTXshHbvwUy4dxhAsS8cKV8PtEQx9w+t01G4XMPxx3/62ioL3jZJdkxyG9Atov8r6SoksV
	ffIGE7g9HSvATM/PlUCBSLsD6CxwO+PDQ2Exdgtj07QnGSTAX/g/s+PhSciBkMK/tHJyx4pmE4e
	mzpKmYwcNaeAyVtIZFkQt5nMt1iXGm+qY5RdIsJ6JBIIMEnbU4+BZ+Ncvcy8Ko4HgL7sw+k7kAR
	L98B1EhNkOlFV8HGbI0NuhGRqB9wctpm/WRRFfMdBIE2JYKtxS87tqIVcoOX7CujISDkKmmEPYp
	kTHCSOz5wtXlEH/68fQjjdwejW20LPw9IdgVkLEj1fh2s8qrcva7+h0HnrnRMGIb8CZ251xwL2J
	FjHn73+vheEdKUWulhx9tD5eK/CEbkuAdnZ1mD+GAqipNfTzuyyH1baikgJkZ3o8lCdSky9j742
	WFM7RlTsdf7xPtkmMJqTKJ+8ea9p2XSpfe+4zUw/BI8snHgILXQmacdQE9yspcxxPwTwZpS8xI7
	9PxXvBRUDUlxayb9VVDUxlyyredPo0UxUdKxTE3KrvuY41nN8e0Sz+3JEnbzJCehzCM5M37m80X
	L3ALw3uzWh0uN8/94ipY/ALM4MWPMPohQHF06nkidtGlqjiVYuv31Tng31WVqv8fkidkAN0pRH/
	BJwAemNiX49BiC868yNEehEcP691OO864iMK9lM84OpoaRhg==
X-Received: by 2002:a05:622a:2292:b0:55d:846f:ca79 with SMTP id d75a77b69052e-5604000883dmr20044731cf.55.1797405746781;
        Tue, 15 Dec 2026 23:22:26 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:26 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:22:21 -0500
Subject: [PATCH iwl-next v5 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261216-e1000-phylink-v5-1-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
In-Reply-To: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The Gigabit Ethernet MAC of the Intel CE4100 family (CE4100, CE4200,
CE5300) is a PCI function, 8086:2e6e, driven by e1000. It has an RGMII
interface, which can also run as RMII, and its own MDIO controller.
Boards put a PHY on that bus or wire the MAC straight to a switch port,
which the device tree describes on the PCI device's node with phy-mode
and a phy-handle or a fixed-link. An mdio child node describes the MAC's
MDIO bus. Document the node so those properties have a schema.

The existing falconfalls CE4100 tree lists the full PCI bus binding set
in compatible ("pci8086,2e6e.2", "pci8086,2e6e", "pciclass020000",
"pciclass0200"); only the vendor/device form is documented here, and its
IOAPIC interrupts do not fit the INTx pin pci-device.yaml allows either.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  | 90 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 91 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
new file mode 100644
index 0000000000000..d7a7a4d0f8d0a
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/intel,ce4100-gbe.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Intel CE4100 family Gigabit Ethernet MAC
+
+maintainers:
+  - Joseph Telaak <joseph@telaak.dev>
+
+description:
+  The Gigabit Ethernet MAC built into the Intel CE4100 family of media SoCs
+  (CE4100, CE4200, CE5300), a PCI function on the SoC's internal bus. It has
+  an RGMII interface, which can also run as RMII, and its own MDIO
+  controller. A board either puts a PHY on that MDIO bus or wires the MAC
+  straight to a switch port.
+
+allOf:
+  - $ref: /schemas/pci/pci-device.yaml#
+  - $ref: ethernet-controller.yaml#
+
+properties:
+  compatible:
+    const: pci8086,2e6e
+
+  reg:
+    maxItems: 1
+
+  phy-mode:
+    enum:
+      - rgmii
+      - rgmii-id
+      - rgmii-rxid
+      - rgmii-txid
+      - rmii
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+
+dependencies:
+  fixed-link: [ phy-mode ]
+  phy-handle: [ phy-mode ]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    pci {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        ethernet@c,0 {
+            compatible = "pci8086,2e6e";
+            reg = <0x6000 0 0 0 0>;
+            phy-mode = "rgmii-id";
+            phy-handle = <&phy1>;
+
+            mdio {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                phy1: ethernet-phy@1 {
+                    reg = <1>;
+                };
+            };
+        };
+    };
+  - |
+    pci {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        ethernet@c,0 {
+            compatible = "pci8086,2e6e";
+            reg = <0x6000 0 0 0 0>;
+            /* MAC to MAC: the switch port adds the RGMII delays */
+            phy-mode = "rgmii";
+
+            fixed-link {
+                speed = <1000>;
+                full-duplex;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac6..30b6f4dd2f2a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13427,6 +13427,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

