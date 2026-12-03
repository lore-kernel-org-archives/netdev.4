Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278435;
	b=NQfyu793ZV7QFqYg4XGJiek2kbb7bctA5cBJBsSApkCh5WDIe2GsIZ1PBNOrAL+g9JWI
	 CUCYgnM+IGoDIy6ia3BjBEAI0fC3W+fKaubQpApycMnkdxmgSyOR02C+/6qRAHWmRSqk4
	 j1FCakjkqR0mmmnDON/PjTOTnt7EM7Jp/OKACM0j/qkMoM70jZaDNdz5QGa4MY4qAWei2
	 Q5kCuMiZP0oAYNyJW5sOfKEhl4nmUl/Jn9KlCZTdh5/cqRuRc52lmRx/2k5OHYMucutjA
	 IhP0SuK6kOZtIM7TEqT3Gbw+YO7HNtU7NQBzi9hTRykZBPGrilTBgiPlQ4wgzjVY70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278435;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ygYTH2wMXJCFteNK2MDiELZLL3jXB3zxR0OsifalOWk=;
	b=fpeMzCt9UI9OWYXbwT/7IEpDdhzgzF3/gDMXix9D16OxMFM7EbQ23IaiHX5QwXbQGQw1
	 M7wRn3EIbPZBKZBwemXw4QUeIInSWOGIAEKUQmPTkufaV23v0zvV0hkIySYuRewp/0v2b
	 hGwhrrHCXM5yMrO8G+Gw+A6xYigqU8Ab21brFbW4hOnF2fa693AwFVWkYvrnxHzcril5X
	 3WDs+Si1UWeShXTHnQcYhx4ey3MkydF8k0u4RBGYGwYHgQH83g9sS2Yr56vhuNqhDJHlC
	 a/+Fgq138bj7YK99FEDXvS15mOcG95VQWczXHpEhnLZCA80MjGzWAfW5B4SONBmaizw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BBC606A33F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2BBC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94958650b09so1312235685a.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 22:13:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278434; x=1796883234;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygYTH2wMXJCFteNK2MDiELZLL3jXB3zxR0OsifalOWk=;
        b=cNAPTCRy1Vze5WtXJZZiN6+/n68QTc1DLqbI3Fkc7yN6hHgBeTldjdMQQlZ70eIbAv
         7P+WgLgbs+47fxyBpMDi2gQ1AzVyN9D2JHzfOUzhHxRqJDoE7Z2aMTaldVLWAJ+B3ppX
         3a5bAgbn/FyoB1XP8maCA9pKai+Hr/nrr1kytBJThgyLyfhawXnoPKKLdQOrpSkQBCmE
         9/xyyhLVZvWZf2WWpwKXmIi8JIvMend2J+ocqjAk1kMVwq98YnGA3L549w8W3X/TmwhJ
         O7Ez1/JEESc3rcNQA4gF9NgSunxdac/boBVDsOVHPAnvr+zGwGNwCVhHZI+ccjQR7a+T
         DhBw==
X-Forwarded-Encrypted: i=1; AL+hErEceNaidrvz1ZCEKjrAFkeg9ItWlp/Zw574mtIb4XOhXV12VOTiRFV08jQ5Ij+fInW/jfMafYY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mJ22/ULx97z8EcN0Nfl82MPbjutWQzwKSp8BAFtIQU7XiWzgw
	ptdWtYkqzK0QF+aRKYW1yO3aIAQQ8JVH7f+fm8UcaRgtDQv1xLNxMJ5j
X-Gm-Gg: AZFdTZdiYGKBGzhfBY8yDgUzxicTCVBaP67kYgVNJ2uB/2degOqOI7Ch6GF6yyNFf1q
	BKvjOuB33ojMBi1UoW20EgDqKm7lrKy6alup94SogGJA3O8dOkRek/vMkSwa/ZHYSD9/adtYgSH
	hz5700gF4M5iBhYnfAAHwNbqDBsbOcghrsFHN4ksmO++SdWOdAeEn3ao2YjY2ofkJVqDeX2lZrw
	lU6c3GXgJFhzBojgKaF4C/7k+cyVSwJgyFoSrUA11e2IuP4meFpIo6DS38HG2iBvajgNUrClORd
	RReH2PKHZ4cYjNSYILQgzrHhfKpn2sCJ3f/85CpQJ/6QE+6XdMi/wu3MILUq7VUGoYu+4eoqbYi
	qPMQGaiuDbzp0hjQIh8OOF7CGejA7B6CZu+6rdlgBtk+0XHWamO0JJv5RD0fozgIHyhSpDCnwAj
	KowRLGNVMMQZwCIPtBXyZlaHMlhzQnNE4E0F2k9vPdifLVqb8TLSld47lxYp98I5C/pmRSDCZBZ
	kDB9piyek2wwxQfMcEfOIOky/ZNIu/wA0sUg3o1u9mhG0a0e65IrOtYAhcat+8h9HS40ZbyRCHE
	3Lp7TINcyAAUXbPAKL94+ooVA0o5Efg+XqyPGM4uM67fHiN2SKZxVRSsEeZdm1aPMwYZWu6nwhn
	rNllQQuHJUA2NP2EgbJPoz3Z11vHGLCJLmVcTK9emxS6DqRaggD391NrLsuflMmHB57f0wLGiZ/
	WgkO6h6hwEOwcdP2YrG8U+qVac
X-Received: by 2002:a05:620a:468d:b0:93e:d051:8f19 with SMTP id af79cd13be357-949ba9b3950mr7693112285a.40.1796278434028;
        Wed, 02 Dec 2026 22:13:54 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca98d9d6sm3077137885a.18.2026.12.02.22.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:13:53 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 03 Dec 2026 01:13:47 -0500
Subject: [PATCH iwl-next v2 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
In-Reply-To: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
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

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  | 92 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 93 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
new file mode 100644
index 000000000000..afaab28e4292
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
@@ -0,0 +1,92 @@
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
+  managed: false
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
index 9336fa93ce38..5573e4204746 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13424,6 +13424,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

