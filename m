Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689412;
	b=SCpdaDbLRP2maHZtx6ghHFI/d4yDRxFHTrGT6kfRTro+hRzC1mIIB4NdwJSgoWk8u+R4
	 UgbJO16dz0GHCoVGlWBetmEcJELKxsLoRvh0t7O9E4Py9qwidvIzQILU3JXX6IdPeLjyJ
	 ZdvLA+H1kOmnbGqhRVex1jc8CEf94f3iO3vaJWnxSjYkJaFupQxFlBWOzI3ZTWa82BTSJ
	 ++ArgIYtD1rnZckfIip6y0U5NIVP9FY9GBj/bniZQqaWUV/tvpF04UrCN/9/2bDzzAbl6
	 0/VQ34uI6ho1DW/xY0tlO1LfqOFFLC60HQwqIQFhP+Sb4yFanOxKCuFi44Dya3zLfIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689412;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=MJjUiP1QJk6mO4CwfSsdi/aDmU3M9qepeiSvjnKKhBk=;
	b=w/KWFO7RBrCsX6eIPTe5QpRSJ0eCWFcVRvUdM+7pnly70+s3bn3fexBVH2yQ41AGWsyj
	 ccu8kYRgTIws4lqT3LOux4WYY2IE1t6EgybtJeUgb1IvV8lmwdstObja2REWeAhYlweIH
	 ajq1fOxZfHQhFC0WOZiBamcsCTguOujs0vcLGgpWslmYBK830Uph2bTfxyA2jaebyiliq
	 jAcsulG1VwIuWphCr3c5ZKqwTgT28Cj/tJdxTeonFGDMFxTDZatURCfd7EjCobzJON+3N
	 1JnDY4yzMgO+JEBfHJG4/l1ZfHZRdhE2YR+s0WtjGJvSDoDQ4iIp9pcTRzUoZEi6NWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35DF606A33B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35DF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f269e335eso482095885a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:23:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689410; x=1797294210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MJjUiP1QJk6mO4CwfSsdi/aDmU3M9qepeiSvjnKKhBk=;
        b=gLrDwHM9uUF7EEwE16iGmTs4pmglFdCV1JBAiEj+m1Bhro9M/lu05zyI+EE5X6Vl5M
         f9CiRoGbI4+40aD90QfeJKK+rQi0d2Qbx3ge/zdRlkxBBNuGPHV3beGkbe1+JiIMtGYj
         Truqrr5QXkXpKOjJ0BYvCh/igFGH99OJSVhP8Fxb3zmoSlTEFK0N+MkOHgLyMQVAcHE7
         wRUiiKZeVddnC102EBuX5eeLqkblc4NJ+WGaqkr7W9HRZRwiuKCHs0GeEjQm9DYJb+qD
         pEVhgou+riEoiC2RJl5kuBVYrKaZxIahRhjH3xgfBK1JlpnTE2guExov/8hq0X/i1ZvZ
         amag==
X-Forwarded-Encrypted: i=1; AL+hErE6N0jJ78azQwfkRUuuRcjcwo5KKmAev29kag0yC0kcqyB+QNBqtQKUs9Mp3M82gU2dQxGTeL4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lKlUG3t/Nn1Lf/oDJ3NFJ/oXKIAXlEOqT4ALg019mSDd1C+Jz
	z8g5Atm108uNTWkwiGoAX+7w+hxLMf8BJgi7HgTQX1+tQs5MmoGLl4J4
X-Gm-Gg: AZFdTZceIN4nN6g+q+Vw99hUkj79a8BWlKwPgJRlSaRSvTwe/IbQMFyg1lh3zwatPYn
	Vuos2YERaYwE8R3ZuA5+ZcCdsk2ze9K5tqqbFiTO6OTES1XrVPg1/vH+d1AnCUK0ay6gdtS83LL
	BdX/ftTcRS+26RicBHhR1hzYkRKBa4DuGdcV2gQna2Y1T/c9ey6WYy1OqhABUzvcHwnVvnCFftH
	QfqaaKojDhbEKOCUOhshKaVyhEm1EmRoZqGGQEGBVVEvHSCscM8DqJpNSqC23kVyh2aWg+rF+Wp
	56CyF0NikLp+YLYL6sga5e6evrqC7Jvh2zm0oOK7bGr9VD1w3n8VXqrYKdS26CfBd+PBtKhoXqd
	BwbHaS1CuPhP8r3+ZijhUvwsY0j0EbGBuOI5ZO6R9FqmwWuYxV/Kfe9Ax9SED4BTFKFujwPVd4L
	1CIzSGmPg6R9932BvI9QRMrHJRAkBY8ZlbO59maC4BCVcnTs5JSHiIzmSTxkxLMJYgWnmVksBtn
	ZvBxnG+MbPxiGD9+3Gecoo7LA2IeQsp+Obx74dhcVej3eXIWSHmj6MdFP3ies/KCygDP7CU2nxc
	C8fIlZyQUvqN2GtI0dFctLReMk1lD+JZEYXG5ldZYJEAkxkfXdaZUBqS6opjIAyRsfBTYeZFSdQ
	XqMH7bWPZ4/yx219wezStpA47ICGFI/shTowgd4BNZV6KJYwqGiRh2Xz9Y0TVK+lq0awMI3d6Qd
	Tb/sT1vtULd1cbqA9VVvs/zzIUSo/4lqqkWGx5LJGqswSE
X-Received: by 2002:a05:620a:7083:b0:936:ab1f:6aa4 with SMTP id af79cd13be357-94a826b7a0cmr1742888585a.1.1796689410490;
        Mon, 07 Dec 2026 16:23:30 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:23:30 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 07 Dec 2026 19:23:20 -0500
Subject: [PATCH iwl-next v3 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261207-e1000-phylink-v3-1-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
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
index bfa5a7248973..4bb2bfb1cf30 100644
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

