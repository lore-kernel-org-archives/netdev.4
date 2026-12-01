Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109692;
	b=eXpL36DORe8TYVJMYfB3iIFox/jVRM6fnWfmEISld82DSwEu5CPQ+FIzj5/EvIBS6aNu
	 12u24N6cF18E8HGTZWq0tV0nxQTlTdWpD6CWcxeLElRhXShHHiYi80M2M6ixFn8sm968q
	 Yi2NZfn38mD0vI4sWjxgnF40C01P1MqsIdZ8F8n32J7c+RXNJKOUgWZ9gI7GRrkgmNXs/
	 iGBG55ZP5qTWI5K2YXTLIBSdT9ZvDLxH3ckMJNc3EEyJhAJ33PhHwQFemb8cgcPNmpRrB
	 +TAWj+ERNnEhLFS28X5w3jWuqLfsIONK/qX91+R2N+Ze9qKC8B4OT5/L5I1pUCc8pRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109692;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=pmtwH+Tj4EnPT8I69f9BNYADFkI07tF35q4ExoKhLBU=;
	b=pxU0iZBOmwoxVkUxM+Cq/gBCCb9Gu3jkZ+CDG6CuwHgSU04Uss8w+vdPilrtDBOtat72
	 9gSr/LZc6W26or1taqqSRrhIBR4i6Xi7RuY4tVM8AsSzQYoCxeO3L+EktZV7BOnZ2vG1m
	 sJZnDEPSPMj4PtWfuGoJuG1jF70STpRdiVkkc2nfZR+otSy0PnyUiIan3ToL/wcydWYEN
	 tFx1qmix3EwGeU6kJfj+S16cK/nxpHCPBhgFk8A227sVl7sq3mfjHHTzhhRWHqINN5RPn
	 we9aJRXIRVCmhhCU+Ij6UNEmOUCwP84AO2sOaquva67hIEWnCZkxKf+rSwhk2TVnrXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ED7606A686
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07ED7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b335eeb340so98688757b3.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:21:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109687; x=1796714487;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmtwH+Tj4EnPT8I69f9BNYADFkI07tF35q4ExoKhLBU=;
        b=0ydsXgMyH2wRVTRZNpcu/nbtS8HDhXTS0CnDNE3P7dwOAahYSm8xWmEqT79XJQPUsQ
         MsI83gCQJuSU2fs3A650TAZp6cH3a+bzvoUyd1Cy2IbVGy3x9Mc+vQs6V9HHIKbtscy4
         i/0mX0QLQD9VOXOW37VMRQfgEe0lCCKaGej6mLruf2TU3BHOmMQv8D9mK4EfmQKMx+IJ
         gYD4rf5yM5IvOn3FZC43OeMGffnoEIuwg2qEIUeqoAQefkaJoIgH9SrqElDeZjLnhLI4
         WPQVJzGkzqsg/MYaiFGjRC6+nD7DajNwWxMinJ5IMPPbqCib8l69XPJoimxBhcKDrKOw
         ugag==
X-Forwarded-Encrypted: i=1; AL+hErFoO8wjQ/rRUrDDasSA+Si+UVFJWFtSUHYbWbAKD3XOj5LXxMIl/uBehRUsRLG3KgvtkIcW4Ik=@vger.kernel.org
X-Gm-Message-State: APuU4Z+o26gEbwcBCf1DJxmW6OUSOcoMICIvYndzVu+gO+K+EFW2UJwZ
	c6YJE+5Jdj4JUTUGUW6WMlNlcs6+80YWDCZVhe6rlz6kMFBiwg1lteVp
X-Gm-Gg: AZFdTZe37WJitb35muxHXKVQ1qpEkXMaoDeTR7NMYZONJRAcv5jYt3Srmk0AAthfQrX
	uHbBStroAtHGwoAoAM2/47Va0kQmKMyZBwhKPVMAPnvx6DplxIaJ2aw4ZAQfxFzFo32JAMZPNbe
	4rblUuF06PWLk8C+/02WEikip5eaoEGlkEA0EZEzbHWmI78+FHX1SJIOmWcJqSul6hS/btnjEoD
	LlxmP7J6FDkTn7JDF8huSwhxFSqlyztLTrCQoW6qC/SxmIUdBeDt/N8+WjxWBouIhtYjgzxYftP
	yYfgkrpmYTbFXAXvzghz73hs+eoVnWmVT4rxCazr565SUgjEwc1gZZbbpOsX5RGCDnedNiIVkOC
	q/1ALXYetTewbuMCV+mASa10pVbtBSK97vtqxj6x0APC7RHB7+r2H2SD4TWTcCBzy23KhQ4MaVe
	pFmrVpMk0xz+mPAUDrHrhKW2QZp52FMuw7M7VFDZC5GudN9eoORle0JdnUoeHfbpEgWitfiKBHA
	OL+9+4VTrXOhvuVkDJIS9FVdH3y8h8vTPfIq1JpKDPTG1euE4TxTZjRfIFT9LPaw8+U4qDdyd7I
	ZYx3EYB/u+TVuc4JhZ3Uo+Tt7Ld/VJYwzMF6eoSulqZXaePGwQddXbME6HJzChxbSuZcEj9yGjt
	A1PFz4gPuTqJHid5REYi9gvg2Zy3UDtaFXHm2f9NS1uBiBGxG5WtWvmIZR5jigDwyyU4IbMXiMB
	IFByz66Bl6kzk9/R5C0Q5tVlYnnVEyVKb4LKLZM/J6+oqX
X-Received: by 2002:a05:690c:b9a:b0:8b3:398e:7fe5 with SMTP id 00721157ae682-8b52045f900mr122789417b3.39.1796109687040;
        Mon, 30 Nov 2026 23:21:27 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:21:24 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 01 Dec 2026 02:21:17 -0500
Subject: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
In-Reply-To: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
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
interface and its own MDIO controller. Boards put a PHY on that bus or
wire the MAC straight to a switch port, which the device tree describes
on the PCI device's node with phy-mode and a phy-handle with an mdio
node, or a fixed-link. Document the node so those properties have a
schema.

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
index 000000000000..98b56e9bb516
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
+  an RGMII interface and its own MDIO controller. A board either puts a PHY
+  on that MDIO bus or wires the MAC straight to a switch port.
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
+  phy-handle: [ phy-mode, mdio ]
+  mdio: [ phy-handle ]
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

