Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942261;
	b=0zVCixuY8/OYG9gnxtEEHWtAp1c9BeU8q6qUlAB6Gz3uY14F1Nf7/N0DLzI4M4Iq2dQa
	 Zz8fVAwsEIoq1R1SU8M5NucRRDaqAvqh0+N5pDotpZrx1MEuTN8mlY123OEhXjzJ6u3h0
	 68ju6xTw4RGgX+k/nwmBk6/hC1V6hrWUeVkhGonYfTYiG+eoFl/QM8K7sUWVLX3qRLOBK
	 1H+tuahWqL6aO0tW7MRP2uGBD/Nxehj9372daUESijUKbNAoT+KeQhIOZ4NaARqCm6FB8
	 5buMFjTv/wl1MqPCV0G7lpskUAQykN2oihbDD0A7jrMvxVHE1BGVBBnPdVJT/ovU5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0qPjACytFl+k6m4jViEWb7hJO9/tXB3SKzeO6u00L24=;
	b=jSCcIb6tAq9rnYvlWZC0deDfcH8Yjew6DoY+GIHqPgpe1I2K4h6XUA6vf4dOp6HK3El+
	 EaWcfpS/TGf63wdMzzgkM8BGexSaIyw06sDM9+JZ2qgaRzl5Zh2n1maJeJKCtFDujEhbp
	 8gL84s0pilbe5zX18uxX0bRcvWFuKJu8defADcKEIIl05ChDTjPOkTFsbvMIHHU7AEhRg
	 W+bSKf43+AbwWqn5W5RY6UsPwx46oN7KCxDj0frOo0p0v5kXwjaGe1huYpxJZvCMVrgGC
	 Eae84mSqp1S9TtM9AtGQR9MAvYrGndmDe/9YKzfMD1aWP4f+d5fNW1fSlpkCIoLtqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TbWzRrB7;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581D7606A6A6
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 581D7606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TbWzRrB7
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so3042295e9.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942260; x=1797547060; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0qPjACytFl+k6m4jViEWb7hJO9/tXB3SKzeO6u00L24=;
        b=TbWzRrB7ZQSeNPCno24aQvvcTtg2lqcuCroF+6dB1wPDof8q45IMjESUPRFozxBD2b
         Hzvj4OyPXcqr2jNLmmkbMx1C53aLir4lxLvM9a1gE6GUXcq7TTkUvgdqXW5xaXAToOt7
         z64JmLaA1JFnuWWCzvY1rZ1quCgfZn5A+UvWBEepYnyfi7iOZsxdPgFCiEjCEbKdFYkP
         NT92li6oKXN0Z9kT+MJeVSk4wLq/unpbbVlEh/fv7nFBMCdA1WGuDf3yNN1vREyGnZNw
         /zNXZhT7UC6WWW/XQoTIug816aDYFstWllOGZiga8OmkegsZWmsaLZLnQZlWAc2VLhKs
         vHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942260; x=1797547060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0qPjACytFl+k6m4jViEWb7hJO9/tXB3SKzeO6u00L24=;
        b=dnTF+XoO3cgGIrpHvdevmwdT9cEg1w8zIO6uqPpmcO96vmctdqegBQu01YtGz2e9yW
         Pq05gaVmYvC8Kgcbx4TPv0zz1R1f/1ZkBFbw+urJyi5RtzfEyBPf+tCjRGlOfW7kuaHz
         YS1owhG2pc4KYdSKQfYWjDINkyVJ4ClFixCz/cutAYXC0SAcx5Oq8sqT3tVNIy18T0VJ
         T+2OXQmpPWN6EVbo2NflZRfKJJHLGuFp4Qfvdpt0nXNGLayk7eLsRMVKDUOq5E5RzBjR
         J5LjV1yxSjQXp8ZoIW4EoWmRwUkQcIpwe36Ot3AeSs+a2519tJpdVPIA5CZAm5HH3nLA
         g41w==
X-Forwarded-Encrypted: i=1; AL+hErEwCrlBjDhPbWzwIRapu+gAkmhCDG47z5Cq7YtK8Drk25WT4kbMFlizuUYVJFOxOamRDIU/dFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zx/jAI88jA1vOR/TDfSboFGQJguQ85e6VifiMWJGm/ZDFJf1v
	bDiqe9xX7uNiVkdadY8Vc9JSVuzQS2CVgODyioHJLFpA+qcATJPoNBlIUYHjSS4As2lKumE+Aoa
	BCqMCDA==
X-Gm-Gg: AZFdTZfQ0Te4vKXZ00Ecz4oX63gD1qU5LlXyRJ+4EDgxrDEoH4mB9FIKDMooKINUPdE
	2AAxH75VU5NpCSkhTWRkNgX+GvU9slHx9lDPEk9PDARJMPEsam60FqN8ERY542++Hfbj5C2BKjl
	pReb5ZeRKv+YZ7jWupS/PUF8KPSs8ep+9zbwNto4EDfeIXHhJPoohYl0cm0i7yEwZEkx6kZ50uS
	U8b87XgR0Tbi3C4cLNxuKm8MWnR7JNcfAnvQnlKTt3forIZvcaMY0eT7N1gyz6XvKuIlPq49tGX
	YyH2WmNm5xGwmGOIt5fK3TwRDoUOgHnr8X/q7oclXgzTKDLp+/4uj7VvvUUcx57rn52fHX49BO/
	qzO1Ck7Ipui+5vHKWQMwYVBJn8agvYcxvzsd2S6dQWfsTmLAFDH6WoIF7xdol+YRjgeSJXxZrwA
	b9oYMtdFWgNcix7v2HCzUfzC/3MuKKwcv9cyMl+WUjt6Z9tAwGPfxGvctjxyTb7OmU6iyB2w4Wz
	vtVJFMPrrxxT40RAy/SPw+dr7l5OxHIMNdtBzYUwPyL8d6kQgCCyTghDW5kiD5qvYbzi+Nhe+iC
	r16kZWSZWhZ1M4vWDEhFE9oX+lELDCnDHzENQYk=
X-Received: by 2002:a05:600c:468a:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bc27a0dea4mr13284055e9.14.1796942259744;
        Thu, 10 Dec 2026 14:37:39 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:39 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 10 Dec 2026 23:36:19 +0100
Subject: [PATCH net-next v2 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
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
Message-Id: <20261210-umac-v2-3-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
In-Reply-To: <20261210-umac-v2-0-a046cb62323c@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4822;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=f958OBn9eDJW8DTywWMI2EOBCDjHDalx8NLvKOY0eAs=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymmZgxFdVoCeaRzeTeP+kD3JdOV/zPXn6vtf
 8hy2XVbjZiJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxsppgAKCRBimpLMgN6T
 yxkRD/9cdoctdxMm/oGs/XxqdsoRHv4truuPVbox3JGWiNWhpelMKAnSQA43arz2B57/2SpMbOb
 Gui0mXauOxvQePZIzxZZanbksY6aLAWIlxXsXBV5chTIKC26FSN+agdGHzarNFO+m49MCvKtPd9
 4M6pwZULqIK/FOBgV36cCYDQuf/pBSeK1oDssK0654d0calti7rlRhHBraqj7PXlnMXILVZakse
 4AuOd3tDoVUTtuA0WZDfNIog4+0kBATCNRsOL3Hh6A+s2Ifgg5MWCCV7fBymr0+kIbC2DaL8zUD
 8vzEexgdeeyNR/t7z1+cEXWD82RMmmOTxaKMKqB+4q2Nyl4oOUpc0Ftuwj4kG14h3C7INY6Mnib
 Xb7oxJxGorvR+1rg5NiPWDKwV6vkpmjjO0UljNKWo8jFr402P1u1OVqYAQEYIfh7wb7VMxQp8RH
 2FYPl3AUJYiqCn0v0kCgqE+R881nWoI7TcrQjWhOWIYXtrZ9ynSpr0lsAWg0VRH9BWDUqnZp4t3
 jCwN0OhP05QsWY2P1poPJIbezd2ZZOVd+UWCM7qHO/YteDMFRDn3AO965Tb2cAyDGJGi4KM0eLe
 vCpPfwe9b7WJ0YShVTPZFgbGS2GHJC7tog4bwZl8UsPNkQYfjV1K9ElxJciS/fzV7EGiQEteaqZ
 wOlRDbX3ZYjh4yw==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

From: Marcello Sylvester Bauer <marcello.bauer@9elements.com>

Add device tree bindings for the HPE GXP UMAC Ethernet controller and
its associated MDIO bus. The GXP SoC is used as the BMC in HPE ProLiant
Gen10 and Gen11 servers.

The GXP includes two UMAC Ethernet controllers:
- One connected to an external PHY for dedicated BMC management
- One using NC-SI for sideband communication with the host NIC

The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
accessed through a Clause 22 register on a UMAC MDIO bus.

Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
Co-developed-by: Michal Gorlas <michal.gorlas@9elements.com>
Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/net/hpe,gxp-umac.yaml      | 156 +++++++++++++++++++++
 1 file changed, 156 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
new file mode 100644
index 000000000000..9cde099faaea
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
@@ -0,0 +1,156 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/hpe,gxp-umac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HPE GXP UMAC Ethernet Controller
+
+maintainers:
+  - Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+
+description:
+  The HPE GXP SoC includes two UMAC ethernet controllers for BMC
+  network connectivity. One is typically connected to an external
+  Marvell PHY for dedicated management and the other uses NCSI
+  for sideband communication with the host NIC.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+  - if:
+      required:
+        - use-ncsi
+    then:
+      properties:
+        phy-mode: false
+        phy-handle: false
+        pcs-handle: false
+    else:
+      required:
+        - phy-mode
+        - phy-handle
+        - pcs-handle
+
+properties:
+  compatible:
+    const: hpe,gxp-umac
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+    description:
+      Reset line of the UMAC block. The line also includes UMAC's MDIO controller.
+
+  phy-handle:
+    description: Reference to the external PHY
+
+  phy-mode:
+    const: sgmii
+
+  phy-connection-type: false
+
+  fixed-link: false
+
+  managed: false
+
+  pcs-handle:
+    maxItems: 1
+    description: Phandle to the internal SGMII PCS
+
+  use-ncsi:
+    type: boolean
+    description:
+      Whether the device should use NCSI. Only one of the MACs can
+      support NCSI, and it requires a physical connection on the
+      board to be present. This property being set implies that the
+      physical connection is present and should be used.
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      clock-frequency: false
+      suppress-preamble: false
+
+    patternProperties:
+      '^ethernet-pcs@[0-9a-f]+$':
+        type: object
+        description:
+          Internal SGMII PCS bridging a GXP UMAC to an external SGMII PHY,
+          accessed through a Clause 22 register set.
+
+        properties:
+          compatible:
+            const: hpe,gxp-umac-pcs
+
+          reg:
+            maxItems: 1
+
+        required:
+          - compatible
+          - reg
+
+        additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - resets
+  - mdio
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    ethernet@c0004000 {
+        compatible = "hpe,gxp-umac";
+        reg = <0xc0004000 0x100>;
+        interrupts = <10>;
+        resets = <&gxp_rst 2>;
+        nvmem-cells = <&mac0>;
+        nvmem-cell-names = "mac-address";
+        phy-handle = <&ext_phy0>;
+        pcs-handle = <&int_pcs0>;
+        phy-mode = "sgmii";
+
+        mdio {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            ext_phy0: ethernet-phy@0 {
+                reg = <0>;
+            };
+        };
+    };
+
+    ethernet@c0005000 {
+        compatible = "hpe,gxp-umac";
+        reg = <0xc0005000 0x100>;
+        interrupts = <11>;
+        resets = <&gxp_rst 7>;
+        nvmem-cells = <&mac1>;
+        nvmem-cell-names = "mac-address";
+        use-ncsi;
+
+        mdio {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            int_pcs0: ethernet-pcs@0 {
+                compatible = "hpe,gxp-umac-pcs";
+                reg = <0>;
+            };
+
+            ethernet-pcs@1 {
+                compatible = "hpe,gxp-umac-pcs";
+                reg = <1>;
+            };
+        };
+    };

-- 
2.56.0

