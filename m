Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585724;
	b=n0NZ4ltmQ3J0eoyhtpOuGDf7QqP9aqEoTSCsg9FbEVGXC/ZCrF/UmzThFXR1nV/5bnOD
	 GL759Dzpo/0CnwgwdwGIA53dbJw9Xwd+UIPQOTi0oUq4gCbNfKj0O0vzydVMTS3ltaIaQ
	 G3MvTArUT607641hFeN5zXh+glUCwmHyNqYDxQHN3SPJoDewj8Xg5wl3PhPoV3XYqeErV
	 ixX0Bmmu0pW37dOJTNfvqeu+euvv9SqCw6avMbHQ8et3P4TNCavmtiNioDUksnQgZR64C
	 NxR4bpZYfNPSYVjMzsXoHv0C06Jn9q1411pMzo15WEPbOJmr9/sEHkkPSmUzvrkH5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
	b=wjervtMP8pSMU1Zl6UpuoXym5TVis81e9ZnyqGB3CZ3jq4YHf0ptBf/QCmjAeucukqes
	 4ScjLadyVZBqXbTlon8lAm6+lPsBLInEX2zjFSBZjPei1CsEBwE25EyqxM2Fv3GDZD8uz
	 JR7rpkWuwcxOay0YsTrstRqe2/9kSQQrKM+vgdMQ+LSpnQDSxzqHI+JffKHJnMF8PaUrL
	 kARvayeDn7JLuMTx+CMUKuBTV+fZ+QabbIqO8i/xfcAxNAmc4PJ9dEX7LVJ4UG2yND2uW
	 kA+Q01FxaCjg7khqqOWKvmPGgDSadnWNTLFIqr2oKIHtxDMSUN8VDTqM9rK0DAO3M9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0lEtv0r;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB74606A685
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 19:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB74606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0lEtv0r
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1978162f8f.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 11:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585723; x=1797190523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
        b=l0lEtv0rGAdifVzA6c8quRY5//aG59A/L1NMICtQQSOxXrG0N3s1fMe8ASox0bgD70
         WhBwNqYnzqzNeVUkBu6UtLlvm+gp6A6KeKm0EXtsRak2i/D/waRHtZFGQWqSzWXX38mo
         3r/MFdv6y8lrAh3s7Wzd9ZFIVmOTXL/wYuzwicUR3orfMegGijL/5zBXjKO6iSxxPFG3
         FdqbQdJM4FSs0WHvREcaCqs53GlhAnJr4bu4EJz86irsN2rGhTLkmH0C0BsLJgz7la/i
         Re5PbXrOezjplt03qT+Qi45lXJQRq10mvmfrCNL53RH6f+zzxIT2D9rmKHj8tk/pnsdR
         McqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585723; x=1797190523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Qgfqn0VnSUJ3d9Bom2pJYxMiGPy3dMOuxI4nLfvPwU=;
        b=n0R8LlJPcRWsjkh+gsNWJHSNbMoJyiI4hRQpLFVi4lvTvU7ElXr/RnFmhqOdGlAaRz
         AR/RcDvtqkAbdyjOOGI8R/3p2wuAfq0J4VlGqT99k1zX1nQjQ6Q5sFR3oPyAF7fvsMlR
         0yydKNx5jaHJTUwmVD7gaS+qy3ajdSLWFmJaB0tabVlg2E9X4i9wmTF0X7GHfB/Ohtk8
         Lid6OCryfbv66YJue83mVNMob3fNroK/7tQpb7UqTPVwHcMpz8q9CeYmdvx6yWg2AANc
         qunoCa/P7aepG/s2VTVqtl3nXjhv9eGe641Gh53AgI1PotuT0EXAvXxFVWjjVk+7qWSN
         hdKg==
X-Gm-Message-State: APuU4Z+6uZZ1zPcmih64ubmlWh9J3FIVpol00gu4uM+jLMXpByrC/B0Y
	Y8GPPjM0zeymGytMkNHB5y1akbCgIkbMb3EP1s2FWxsmyItlzrekCS4p/aNY6bc4
X-Gm-Gg: AZFdTZc+7Gwv5hlQaGK28ptw5fTxY3HPTAlYZkSILz63DL9IMyTf+zaZpoZaZel01xM
	cBRg3MYrNYUzO1ekZZqFXSEi80frLjF2UMCjyDVD2BYCz/IYKV7aGeHPVvra2WVn9yzlXdyURJs
	gMIMivLWvTVhYRhd0mGGvzuBCLhZEvIHpqO9FDFo6ej0G3snIglAS0mOA7YV824ZNE1NfE7lJUK
	zT0bGp06M2d/c8wUFCAexz0u36QSllY0cOfrPWIXaVXvKbFc3q8Mop1FMJdCSEiB14BIbxvVtmY
	b8v3eXOous3kp8yVsij4Yd3YrK6T0SZxh0TJGvfusmH7bWBfRFl2Z0/J8PVHoQ9a7mb7bYbs9DF
	LqkwipvmENbA6ykNnnq3VaGi18jOkQxQFCm6Hz1cIAHbsZarwJpwP2+lEiRBrm+sHqMn8JjxQiV
	/4N5XtFEkW/GBkxBQ/b1Pq7yilenE0VvOmdvVaAw9/nKzs7SHQGHRwqzdSVmrSQUIvEr42hWxyq
	HY9RhvFZCiJGG+f8NwOIjDsosEtu2wXul+H4g9fZkdoGSDEaBAzK/TSWiefvlKg+35NSFiJweCm
	eQDLCt71Po1upVZZiO0HTVAecKs=
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr174586715e9.27.1796585722463;
        Sun, 06 Dec 2026 11:35:22 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm316894295e9.12.2026.12.06.11.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:22 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Sun,  6 Dec 2026 20:35:15 +0100
Message-ID: <20261206193516.136771-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193516.136771-1-wafgo01@gmail.com>
References: <20261206193516.136771-1-wafgo01@gmail.com>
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

Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
different, so it is not compatible.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000000..ab489ec1a6ef
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,81 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
+
+maintainers:
+  - Wadim Mueller <wafgo01@gmail.com>
+
+description:
+  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
+  Not compatible with brcm,systemport, the DMA engine is different.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+
+properties:
+  compatible:
+    const: brcm,bcm47622-systemport
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    minItems: 2
+    items:
+      - description: INTRL2_0 interrupt controller output
+      - description: INTRL2_1 interrupt controller output
+      - description: INTRL2_2 interrupt controller output
+      - description: INTRL2_3 interrupt controller output
+      - description: INTRL2_4 interrupt controller output
+      - description: Wake-on-LAN (MPD) interrupt
+
+  interrupt-names:
+    minItems: 2
+    items:
+      - const: intrl2-0
+      - const: intrl2-1
+      - const: intrl2-2
+      - const: intrl2-3
+      - const: intrl2-4
+      - const: wol
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - phy-mode
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    ethernet@80400000 {
+        compatible = "brcm,bcm47622-systemport";
+        reg = <0x80400000 0x10000>;
+        interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 99 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 101 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "intrl2-0", "intrl2-1", "intrl2-2", "intrl2-3",
+                          "intrl2-4", "wol";
+        phy-handle = <&phy8>;
+        phy-mode = "internal";
+    };
+
+    mdio {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        phy8: ethernet-phy@8 {
+            reg = <8>;
+        };
+    };
-- 
2.56.1

