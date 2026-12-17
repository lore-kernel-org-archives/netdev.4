Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528252;
	b=zDcmSAiXmsm41McaPMlXJrNTL3UGAu9j4aIZ12bi2CNrkWIH4I6FIgqXmapRWVemaou1
	 SJ8ahrGcTFYBO3A8VwTBWmNATMk5Nmh/N9YVheq07xPPdooNcq+X9W+dbQh5H8jCBngDe
	 9kN4rX7zV/7as+Ndo5kA8Q8/dZRKDLXXXXdi7OoFiayIxpRKrHpeGQ+vkWUemOvpo31A0
	 nFHQvXg9/w2gJ0cK8pN0Py1QpdM4ZX+QRSMJiVoyg/As0kihvi/PbvS+68VQXoLy0/+qQ
	 fM8312DkNLMaPYhmxWxWwiG6at6RZsBW93D7fo4i5lsa2HSrPpRUFk1yFhrgYGCEhkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4v4jVIWoXI9Crz5Q6mThZyVuOURK5RfN3ZZ0Wqn019k=;
	b=PJd9DxZVKcPzQmJbvXTod11ROUW8CWm7KzVQyL4beSXSMX4pbU2Iwfj4w8lExxUaNl0s
	 JhLcc8qI8Jx17exwUuGS8xiHG6hjKIm8OkLVZhzxi4bCLKRIS9iW2DtYnst4kNSv+qQUP
	 tHnhyTkcBS9YJb43IjVmAlKL18C80gnitwIV7ChDx4t776o8byWByBWqELrds4FXnBdac
	 me9Osegh45t5+2Ad6rUFytyTDGX8uIiSgIGEBGIZWug9ZbKRmwZZEA/UW2+m01g1GXWOB
	 exNAyb/7tNy06GasWd3ukdzu9gLWCl0m1FMIBWW7eFRBrlRDaDXJfrDTMuoX+d1decw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=CutGO9K3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B03606A69D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B03606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=CutGO9K3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so8902055e9.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528249; x=1798133049; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4v4jVIWoXI9Crz5Q6mThZyVuOURK5RfN3ZZ0Wqn019k=;
        b=CutGO9K3U93kotvRNinyizxtNqCAoHNT5iuFI4Y4/51rlp3QVLx8r5C3sfPtDpcn32
         S6NwvS4P4x/2CUHdylrk8rFPaIpvCtEABj42XeXbaHIU4/cbohZEkT0dGKfkYKt7RqaM
         1sOikFSIYQtSZVC4hFiuq4DZdyCC5EmwabfObAddgihI2IhFomQxkkAsJJGUFnoKzNZM
         C8eeJlxFutCtJDSP3BTyLofbJ8riHurmw+JyNbGKZWnfTN9D1DuhQAerFAqRdZa7DHm9
         4qoKQfWLJVRsNVZ+XGaemH+2BbpRg4YKQkbOPh2fge27shi2jbCkwFsXnZjCpFmrIFcr
         9cbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528249; x=1798133049;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4v4jVIWoXI9Crz5Q6mThZyVuOURK5RfN3ZZ0Wqn019k=;
        b=bPUFbsvmNv5OrKN5ul7j7b9C4+GEsFfPIeDjnxRoiHhfg9tJkKNX2cLXWP+qc/Z2dt
         aBsh27c9SJJmkGXaUQELR25ifiakAiqlUl+iGyRTv2kHdKCLqU4idWDxnw5nts4tvATr
         lZ/QmpeS9obLqy53avFoSd5x/SXZUOoAyUG/gIdkrBV8TlYhToK8EZzbKoGMRJfhapTl
         l9kq/2i2FDGKi6AHrTRgw6193zqK6vG5D/LSaruK07dsy1ZeWSRdQLwmQMn92gy8Ejil
         F67IPHs+xiEw55QXa31dtiUcFydjzrHGSLDhP2IkZVLYT0A2bTN5SuuGfKC1nQbMRx3F
         sD5g==
X-Forwarded-Encrypted: i=1; AL+hErHbofH6adLUhwJIdfX80rUyvkGoFcUIzzk0YeQ4o4P7uDHT4P8rB/yv9lXQf3lzId1SW6RcnsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtKUzcru2DxvoqRAYXgATb96l5dr/luis5wj905NLfscxA4ABQ
	Q4t2k6nqkfvHR1Esqdah0kIMGBJbC0kWG2+l2Xwr2xLHcBu/W1HbXEh3cRTXFFBFWw==
X-Gm-Gg: AZFdTZfp7Q2ibxKJywgxNXoc/G/0z4yTRm+S8u+fUA1RQVLe8G2Qbca9RPM0Wh9kz0h
	jXmt2j3yu4xBrAHy62miuRa1kzo4pXVXlouQndutPOCDKYhmrC2aOlsXemTRf/cMGV+If/qsGuJ
	HLYLar7eBBpi1Wzbt0EifdMxHSUFBd3YiQp9GDixucBv29vxlV8wM0/AxApM5Uo2z0/KRKDcaXo
	Oma/OqD/NUQffbI7PpWOQdaD8N+e6e2YE2pyXWyV3H1SVPKKa08hWB1JLoXe/UA1NbTamIJRArw
	86qfEzLJxtTzQltUidoM6sB1veLkE9W8FCtbqAGzXtnd6mfe6E2fdW56FNjETRFODxCuwWKYFth
	Qy22EdNkGOpaFv7cySEdFrAQsETtR4mnRff799lkWQ/bqeH/lmA3O0FAqHRi0GVJpX1fMiyli45
	2fSszpQA6fJiO9zasOrTzRCTdhS8dllGIDVeM47w8MSQTn3M0DABDwFPmA4LKmE4mei08dRl3wc
	Xgy6sLNWZ1Picw6aQhLWvPcum08fXgQ4y0GehmtSeddA3TZzqOUCqqrSq3ZD0E7qbjWA1TfV8zc
	swucY59hFHcIlYPTgdt9IY678DDi60A3i6v81I9MrXZFXdOsCkYF7r/Gzo1R
X-Received: by 2002:a05:600c:4e15:b0:4bd:8348:62c0 with SMTP id 5b1f17b1804b1-4bd9e0cc8bfmr44055335e9.25.1797528249287;
        Thu, 17 Dec 2026 09:24:09 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:09 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:39 +0100
Subject: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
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
Message-Id: <20261217-umac-v4-4-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4779;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=5dmKCcNEf60Mee8WHTh+CFoqQ6VZyWdwhA3kfTKitsU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqqR20J4FY/zG/tUxSfYJs8GGLM5iEle++94
 tVxGVfHLHyJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQaqgAKCRBimpLMgN6T
 y4F+D/9aDLxyquKh6KtQmFc/BN8mz6tok/IVAer+L6OmkX0Fshv9+PYUsjBOWXsnzRKuoRRxItp
 4/fmYvn9sUH95pc3DLdgi5/sQUMj0bwlOKOT+m9898u/ypMg2W51wMKv0tIgv+0rjXJuAWu7219
 YqssC6HPyeT7mRAeE0JT3N2KGD8+JHeGqA7xs2/FJL4EpKTcY8LmCeetaLoBU3N8Uje5nM85C+c
 nWBepy25cJGdHYnMUlzshV1k8R7YJKFm2c7ifnri7RS21t5vFIrP4HiHsgByOeBgARddnkNuwib
 y9OfYM3eizFHigTErtKER3RO2KuxTO1YRmH3HxP5Xze9bRR5GZuzaf/uG+EXQKDxz9cwEuo4tgC
 bkdiDIdUXqBQSPoBfjMguJviJZgcNu3YxpYNbdMMi/7rPfmAdGLzQ0gs1MMApf1WktLlrSkFRCZ
 CzO8FzDN1bGtdrenuC5Bm92oMA+YaOwR2NyDDTBzsmdbOxMf1E47Jf82qGtuBeA3vt4uUTDidfl
 qZQUN/XkRs0GislZ8152yLhUxT1XnFE7DcnPOANd2ygPqoY1QbeGBphpXuwIX0vLQJpfX/CdUzf
 ig2GEcOhgeOtCmQEO4SRa4wPRIRNj1otg/c3W7Tqyb+4SUfjdIXSM2Dhngt0M45fuOGknNHo1lw
 /F/2t0mS3pQrfrw==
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

The PCS sits on the NC-SI UMAC's MDIO bus, which shares that UMAC's reset.

Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
Co-developed-by: Michal Gorlas <michal.gorlas@9elements.com>
Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/net/hpe,gxp-umac.yaml      | 151 +++++++++++++++++++++
 1 file changed, 151 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
new file mode 100644
index 000000000000..29e0277af8c9
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
@@ -0,0 +1,151 @@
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
+          accessed through a Clause 22 register set. The internal SGMII
+          PCS used by the PHY-connected UMAC sits on the NC-SI UMAC's MDIO
+          bus, which shares that UMAC's reset. The NC-SI UMAC's MDIO holds
+          two SGMII PCS.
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
2.56.1

