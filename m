Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395025;
	b=HFBA2aRzTB3WJOLtP4APPEo/Oy3dU1aepJi6aYyETSm+IZ5E2U2oHj89u03l/VMwuLHj
	 uJOOaNA0VNFUFqIwdci7bxshMakV8nV8Z4Gn9G0eBbk52S5E+fOnxiZ0zBNSvwS7dzEfI
	 zxsnlDZJsWvPLOqCJevXrK9q5ZiOSdXfnVDbQingVEEqmEVFdqe3SorbF9iQGoRmt9+5V
	 fATC2WVIL0FkPJ2xEZr18TwjG7+QhjDt3UMXDCIY3fEt0/Je/qiwC5rTY/yMD9YFkgZ2w
	 EdS4fF/XJICRrxFfNKyUCjpMPI/puHRESG5kb1uioAu0wam7E97jry7KmbJnG+LqKFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
	b=mYRxyYNdJm96uxVYH4sZq0YhZHDTT8H5dgfGKcIljrm/PpEOSrtQQR8YvxJJnZD9VvrK
	 NSTVDDYnfO4OSqF6L8BzUOlh035/xd+BeOmfE0zfTZVFojUSw4X7r7X1OoPbOtIR2jiu1
	 mhvgJf6PRZSI/Fp6a77CnGsCkSYn+uxgvWuIuTlI0pB5RkBHqtX9qXVcYprGG27FmqL66
	 n00D9cAbr7Rho3dQpRSiqOo/QUN2mQu6pvU82AXUxwcr8N3Wu8IENOj8T4b+INyH6c1bY
	 R6meETtZkIQLWkNuMAR7W3OsHQwV3Sghb/Mph0/xVoI49BwF/ZpqN5C5JXCJcpsT3zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcHmcf6v;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A749E606A33B
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 14:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A749E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcHmcf6v
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so1144920a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 06:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395023; x=1796999823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
        b=ZcHmcf6vdgZrpHeNmOoYPR7VNZMYbiRqpzGXZ/YEjA4bTTHuHPxU5MIBHC9jinXgIR
         n2VhGwjbnYDU2KBy0xr2L9dU/Un2110fbYC6+TTT4azt1SY+M90QDwdlPnKBQMaMVCSR
         lLJ2ZtMkNCLZRcAlSPulfmI7QsdOr98kUo3fBOoOXMm+bc1uG8QfijNwo1ZjF39LUmCt
         isxG56q6RQTRk5f/2/o0BJ4NIVsV+YUM0Mzuh2ITQSSneMILTT6CAXcgqEXG4VqSbPIQ
         nlC7DDOuv4YjTVBkWP74eUkiIBdI8toI2mL5WgVqsfLUF1jQgOvcLHFj30hQadNupfUS
         T8PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395023; x=1796999823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ud3SmUL8kWVBA3sKUKwSbhfVDtWZuy4HFDu7eFD0yfg=;
        b=rrRJ6dCi1tWU5TB93uCJ0b2WIILhZnKyJO8bE6VWfamg+oWcvIC5Srw65xcNWgD/V1
         Vmp2cGiLkMgVaPg8Icp26tEhkF8m4osihfCE4beeO+65HW0ZqW3xh6KP/Ol73spH3c15
         pajOtdG4yq2wDlKuSVHtxStHUvp2PnkhctsmlzPErycn27Brk5Z3k71QpJ3AcvgtzItb
         OP65SiPOUj7UGqzgz/HXKr2EuteoH74G01ME33JD6k4IwEzYorw7K/JTLbnYMupVRZpv
         UUUf7xTtvqS5wPiONvOzM9Ue5Uuk0jmltBCB6z61x3xvDNyMvuSwZfUz2Zr7eUVSd4t2
         c3Iw==
X-Gm-Message-State: APuU4Z9n1trUvqYv88bHxtAvTlvtT9iCbqkH52qFImL7HfReuDkm4yX1
	k32S6LcHvz1v1pON7i1pnlW2QvS98Wl6FKdxg2/ga2Mms34xo09yl6Zz/HTt6/MA
X-Gm-Gg: AZFdTZd2Zg7SAIXjoVx0OOnHwsM3koqrMnuy9wQquujlx1aj4pbZ71UbyAUGwsMfKNK
	oKbELTrmTEg58PjP0LN34cTKzv2pdY3Atre9yG3NR91fz/x4qUj9SsBH+IK4/Ib7ZoyjkduHfq4
	5jhFFvhtViMdtUcHg0jBZABwBJG/Ma99LtFY1rpzptryNtvgxFh0phZG88FRoV1mq5T3iqzT1an
	OB7eqURN8ACojgBaiyrsaHl/kZU3e07f9JGIzObo69oyF1c1Cp+jHclrPAPJtHrJr6+iEtbjSX5
	jdO0CQlobzERI5riMKpSXgVbhE/mls8+cqr1wu2DvXj7RLIwou0OK74q9V7emAsUinHqvZOelTr
	wc1LbzYWbg90awR+VkDo4okg6KYzv2UXTftO9ZbB+xBbcqgbk5z02IRbgdRUqdhmUUIU3jsnm56
	J0dtppB5GbpZBq7TeTJJ+UaUGOHyYabPQoXlr+uC9kd7f0E4uMmPnSuMONbuVOhDYDu/5USaj7z
	VaOlv0KGYxlGW7OlV+JYGFkayGcKKF9YNR8S+p8OAUFdvY0IhY3Bbckq6743XZpgG+PJFBLdNPE
	plLOB11EdMVZMgCTIQ+xhMcUQF0=
X-Received: by 2002:a05:6402:1f09:b0:6bc:60a3:3e6b with SMTP id 4fb4d7f45d1cf-6bcc1d0a67amr1311088a12.15.1796395022956;
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2ad7sm930077a12.10.2026.12.04.06.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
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
Subject: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Fri,  4 Dec 2026 15:36:51 +0100
Message-ID: <20261204143652.386911-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com>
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
 .../net/brcm,bcm47622-systemport.yaml         | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000..0fcb6d086
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,57 @@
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
+    items:
+      - description: RX
+      - description: TX completion
+
+  interrupt-names:
+    items:
+      - const: rx
+      - const: tx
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
+                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "rx", "tx";
+        phy-handle = <&phy8>;
+        phy-mode = "internal";
+    };
-- 
2.56.1

