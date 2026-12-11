Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951274;
	b=1MSGtmK0mAyc0ZgJuJurTfdGARSYQnYcHfo1tb9yipuPOG0vqBIjFtjYu6emvPx66EPT
	 bI+BDDUcLhzgw3EklganQ2v9wIIuLtrHsJrwjmhm0Oxd9HI/jJAv2FvChZ8cNEIt1/vVl
	 q1pt2/c+A1kodxwDlKAwqMLRkK8oR515TFO1BVzCfxn9Q/Uj5Rgfr/ubp+AcEDonYLRyO
	 5KYU3ZJ/MStUTi46pqgb72gIbcQGO3WQ29KA6L98wjbqNG8wO9+DW94fCuYKCviPkP98k
	 OaiK1tH9rJcg3/t/e70C2WViq3WJykjf/61n36XrsxBhIxxrJGLSEU4b8h8X6z8WImw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951274;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dCHUPYLJN1+pApv0wak+OCccmrLGQelBLXfMtc/AAEk=;
	b=Bpd33GAqIrAOp75U7PdPnBpW9MC9WlyaXLJbk42mkHMAyaDUOvQ69qR3GLxj1Ul3IiTq
	 bFSQY3yRB2YL+BIp3Sw0ICQF4wvJUeQH3IHC7x46DXtkE+w7bqMWdkfRs718TlMIvwggB
	 4b4TAGZxA8xJ5xCrtz3sGcSukh53MJLpo9VA0o19hxS0wUvAaNcBjzit9nH0FrK27XGRM
	 Bv3EapOlz197P5lCOq6wbqVVLR8AePh4hPY9b18SUHZVsD4cLiL9LqZRYT0zcAh9jPYX0
	 2TfI35NqZ7sgDpKSwm671b3cadntphabnkk1Uc4smph27jA7+iRYN5vjUTuTPa6uTBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1490F606A338
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1490F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d07494b0so1750537b3.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:07:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951273; x=1797556073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCHUPYLJN1+pApv0wak+OCccmrLGQelBLXfMtc/AAEk=;
        b=g7RMfMAyguuBZojvlOcLY6aXWmpbuj6xiLcS0f9opXC7LRrgBro7XwpwOZ/n25UGk8
         H9/dEw4y2JKQat1zijWA04m37aiG4ZuhAe/5AhviW8ffU/tMNOH5Dl4JnX+ZjVRHIn/l
         LvqTDZXOHoY9xC3GHaPnIFQIrBDYEvWpvzCHuyOCfTiZApby9vPL5LLPwj6CE8XGnKq7
         Lbe+Pz9tyH8hnOs6br4fVClh6/sxVQe0hPZwGWb+7lFuDuR3yw84bpZ00MyhaE8i5mmt
         1kzo6vATYF5kSZGjE2o9ntrKWk1rPsHN7ehzdQvMOG01kcG71X+D8ThabQzn8MSw5Dnr
         KH1Q==
X-Forwarded-Encrypted: i=1; AL+hErHki6phJ+qp9XeiwMVRJXK0LqAY+tATQSq0yUvWqgizAl/JNFoOKWCKsx7IjJB5NgbwIk4m1jk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Bs/4QqueA47g2o04NKpiew0LIBE7QMFmOhsp9y8ssu7xZ1RkV
	LpcxAunpdNYMe2nYjilsHHDTm96rzLYJ7WIE5NDinieDFb0sDEtcmZ+i
X-Gm-Gg: AZFdTZff+iWf3tlaP+4pG+rhh/PbLsVRr6JIha6ENRYmIdkTs3iSVg5Sh79XyVvgeja
	XYj1yWMUFIzMe3W14oD167m4/6EqYqahbHtZef5Sbli7qmOaER5mcE6PXoigiOc3SxEZo7uyGEl
	bgaAffAkXLAen+/UcjkbBV2Ws7SHjjlT7wEwEBftmnaZkqgmw6vJ3h8D1sGgiFplRKCGuWjZ0rt
	lbwvCoJ8WJO+IpbFPwx+zWI9NdyXIBpd0PYB12kmknQswbrsRTfpFWPCUIpnogxExEhVthTrhHN
	DurvkjrrDXEBIy2F/5oWJprIYPOfrh85GOTWVwHU5J21BdPGMxW+yvxYPHAiPVzvzFdXvKnX1fH
	3KOmKHKR49Q/iiaQJsD31QMemTw0fopO0Et2b8El8LgrAHyuTjdPvyda/QHZ0uzPDg8rNukbbNO
	wsXq3eg0OQQqLC2d8Pk/Ilvpkd/E7R7Ri4Q2Ar6ArPHCFlJlpuU3lGUAkV7xbDeFcGQLnw2W8Mb
	AeS/MU+lylxA9uqc3RMoNeHA61Euqov/4d9DrKr6svmuB4MJncuhe2H6c2LnRjaeobixEYQZV89
	bzRPRXdv6VEvK97ZtngFl+RWVNhAR21YNtRS2Hgq6SaH4RAVrbu+xtFoYWv+MmP7UxFQWz/M99i
	O+MNSHbuIds+VqB7mN8vJOXAgDKfT7hrhOCobwTNZfdSEJVyJX28ER4q9zFYYlAw3NP07+n9j6h
	JMYJI11zWtddSXvNHUAJmOSDal
X-Received: by 2002:a05:690c:7103:b0:8b7:5558:1aa5 with SMTP id 00721157ae682-8b7626ad3e0mr494787b3.17.1796951272989;
        Thu, 10 Dec 2026 17:07:52 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:52 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 10 Dec 2026 20:07:47 -0500
Subject: [PATCH iwl-next v4 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261210-e1000-phylink-v4-1-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
In-Reply-To: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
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
index 000000000000..d7a7a4d0f8d0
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
index 70be821a1bb3..a4994ccd072a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13425,6 +13425,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

