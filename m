Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457226;
	b=JvbYk3iXdEXuWUAYpnl8FiOJ1V0mxYranoUsY7lTwZ3T8n7/gPtI27q5HT8g6LU08mkd
	 4APs7JsVa8SMQOiH7td/5P5PSoeggYWjWMa1G7dBMmwRAcLgZfq1qyxpU+Awz6moFeP8X
	 fkwaj+uCbufPL4MUW+chvZ0Z7WP13r7Ov3ywO1ZfeyhOm+04qseK5pF+lJ13NwYwy9YfX
	 /DiqR0HpRBGowXahYLIqUzcQPC06BlFu72RawA9HA1+J6w8UELF08lDCczXUOHGuVviDr
	 1x8GBZkxxKmOV1G1mS/kmT/LNYMPeKfTcMbwkedhJh2nIB4b2WFIL9tQQ/zv6XgumWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
	b=q5GDgsENg2sHRinVOWT0CEPKPJl8YQX6VdBS0zGBaBEx3+4xWWAgOWq6gB5ch7hyU1kR
	 dRZQ5uL/l/KGWiDJSVs9/4aycWbSAIWwyzlZz3WkiLQAa4pK+heyKD23gnimDg/2z5vGp
	 a89S6vxta88hDn38hINP6I8U0MPRuO9TXPLSJGfIIp7dPirYxyeo1EWl39NQ6cpVmeXYt
	 e8tCAZmztZ8BNJOz8cjsCi4uJg6dTcsOA6YtBxnXPvli2q5eJyq6Wb77g/Wf6H637Fmrb
	 YyDTRuFoUtl+tyuLvwZ5eSZrYgXecDimOtPAs5AsG5ZfmhsXatCR8bfYGHhS/OloLaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQiHfwRE;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532B6606A698
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 532B6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQiHfwRE
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5552e47aa3so16627366b.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457215; x=1798062015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=WQiHfwREeSv5lv7MTV4BV4ohHZt+zCma2FOk1tnz3aXjg7O+jBe+GfRnQG7T1vrVR7
         rctHV86Omc6KUr7INqtSB5RJHlgCU5A2EAY4iVHPndGl+77s562jb3u2eRUM92WBnuFC
         A8jfK1YuD7OfB45Q/vcfT7Qaojie5hd3V7kInQJXpSbW7H1kuRWT0IkevCSTA+mWLXa3
         N3vlndpSRMcfm8mGb95NMuAD1p7t0926jrgLgdh29xBAvpWkgkGZvr//lZD9ULEaFWt9
         j+S2eORaCNhRW57eJvtc5QrQquH5aY5xFtEY/5ws0rskYYwaCFW5tjV+VeMsnC9Sta8Z
         4MHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457215; x=1798062015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+U12Msx/THSJM08V2D7gGhImCQeXFdCjTn3dd8zppMI=;
        b=KZ+sTGZz9xhIMccEdOzUbdU/aacf0rLuIh2AkscvDhtEglRmfr8MdrI/V6xzBZueIv
         0BH3iaeeq5ns4mDItjjt5dA+dlXboVn7C6rE8so4OFRdJDCc10EqWVYG9DSoD9XvVZcr
         cgj3oVN+GN+LRUNqDOyvUJy0nNyCW9NcPbLya7npG7enO9NLjyTNov3rI9/DFR1CftTz
         9B+2OQBiA1BMueI6NvWUiVbDkl9BShm1g8F/dYsF2zeL0gCmwr+wP3vPcO1fvGk/WC1T
         s+qnArblD/C4UVGygGDkWpL5TT27DSQKuinG691JLDrc35ORac8em39VLy2t93C8WTZL
         ft3g==
X-Gm-Message-State: AB4q+uF12dttyK564IF2B4V+Fm57iBU3VtyvXy2/N4iYwA7cNMrHNf87
	s4yfR8nclC6NzEgnUzUUm8J2x0b55fbfD3diemwPdwiMhExGkgO9UUovrWnkYYub
X-Gm-Gg: AZFdTZdQGvcu/y4FUOZ60Ciu+JjjOrvDojO5R30SwGNCCkSk7hZZKUipcMKLpSGqLMk
	ztNoB6MH3h3HPHuSDtCqtNU25OJAIXWDQbGaVyBdZtaoH931ZPtzYND8RbOaEEoXyluZlPOLQCL
	rWT8suqmBcJMKkLWruj4czNBZE9WBSSI6N4d+xMgpzqgT+6kd1qsAJCshTBUU7XgJNiIlJ1xjJC
	WWjyEmpSofA5U7Yu/V+Va3Np5kuDfGEupxYfPgrhikiDJSOrpQgsOvLIgV3VoaVOqBmbEJj04hf
	o/HYko0Jp2/LIhsS/pzVEyndFi2Z0jcrDMfUYH8SMjiT+UZav28ctYLP9kUYyyG/PLM7nqS+8R6
	AP6c9LLptT6IhnZvpucW+9soRaJT5f/xsUYQjsDVI/K+aoEH6JjStx1JFF05nXYFIvdOggrcVVb
	RZWDOaLJSJ0wQ5L1zC34yoFWAiQH+5bk7JgP7K0HhcURD7sqhimMVbtaREd3ql01qjrmltKkBqE
	61N/mRZmPlxaWYlC5m3bFQNLilLb4ApzYjLalYz+2AJclO2/wF2YcNQqMpOLm5GXZFthvERvchB
	vAc6zFAyEBFsxvdngjVzR5Kwg7vZLMSn1o/dIR2+kBDQrJz8
X-Received: by 2002:a17:907:803:b0:c55:4202:adee with SMTP id a640c23a62f3a-c566e605afamr395999366b.21.1797457214532;
        Wed, 16 Dec 2026 13:40:14 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567bbf9dbbsm81114966b.3.2026.12.16.13.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:14 -0800 (PST)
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
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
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
Subject: [PATCH net-next v5 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Wed, 16 Dec 2026 22:40:11 +0100
Message-ID: <20261216214012.273316-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216214012.273316-1-wafgo01@gmail.com>
References: <20261216214012.273316-1-wafgo01@gmail.com>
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

Add binding for the SYSTEMPORT Ethernet controller in the BCM47622 SoC
(also used in BCM6755). It uses the same UniMAC as brcm,systemport but
the DMA engine is different, so it is not compatible.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../net/brcm,bcm47622-systemport.yaml         | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
new file mode 100644
index 000000000000..e42f32445450
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
@@ -0,0 +1,75 @@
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
+  SYSTEMPORT Ethernet controller in the BCM47622 SoC. BCM6755 is a
+  variant of BCM47622 with the same block and uses the same compatible.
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
+    description:
+      The block has an internal interrupt router. Software selects which
+      RDMA/TDMA events go to which of the five INTRL2 outputs, so these
+      lines have no fixed function. Only the Wake-on-LAN line is fixed.
+    items:
+      - description: interrupt router output 0
+      - description: interrupt router output 1
+      - description: interrupt router output 2
+      - description: interrupt router output 3
+      - description: interrupt router output 4
+      - description: Wake-on-LAN (magic packet) interrupt
+
+  interrupt-names:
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
-- 
2.56.1

