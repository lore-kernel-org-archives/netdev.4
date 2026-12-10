Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.220.189.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931542;
	b=Ldv3HVGbEMq2OxcWUAr1CdJKLVcv0pOJJeL9vSatyX2DlAEZAXHTZhf9GJ/IIy23kspK
	 SfE9vP9FDm8qtN34+buKLvPjN1j2p2TGbW/ZDQMA586GOp2cP9HCQJFZt0evmWGFkcd+/
	 pQ+ReOHkaWVqAy33870iieYRLKBKGEf0g7xiB95bJxhtUSA65KrTcsN62Kw+h0anXS88J
	 z4d6LHPt1Ls+irfoUDpIpV69fpU0BhYD6z7JpM+rF3YyZ/15kWPDYaq28denyBfxjcEBT
	 quDoh88UX61CnTDDE6nf2CBwH8Ol3+YvUldz0lEInRxulLTzXoAPZpRrD1o/yJ5B34Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931542;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-UID:X-Rspamd-UID;
	bh=W1qLtHFyemO/lIFL6brqdlSnpYov4C0IXsqfHknr4u8=;
	b=4otqSkNNbid4FYfVDa7Lx2q73+TSZmCQ1KN7DDLrfMYaxkBd/zr4fK1+o1tBA+9Dv8Y6
	 AU8Vh8+f6anCngRMLUMtkDsyjuosyH5cYhAZ2YldZHIKYulj845rDS/Afu/934nHxs+3V
	 Y/OX5NNXcMZ5E/d7O7+B/KEhyGnV703eq/RrLxDZCJADvmNpWOGyt2sRY4ce5YntUrBPw
	 3LhTX0gJ6248ucWNR3aLpabHm6zf+CuhQcC0d3Ovs2ARoJi+rJQvO3BwKWDhg+qzkI5Nx
	 Unc1r2wIuvSs19zP9vVYXyL5/EVFEV4Kb9GUZob0hW7bHqsRPYksM0UmP+GkdLlKBbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tk154.de;
	spf=pass smtp.mailfrom=tk154.de;
	dkim=pass header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=FSXtmaGr;
	arc=none smtp.remote-ip=85.220.189.104
Received: from smtp9.goneo.de (smtp9.goneo.de [85.220.189.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9810F606A327;
	Thu, 10 Dec 2026 19:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9810F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tk154.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tk154.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=FSXtmaGr
Received: from hub2.goneo.de (hub2.goneo.de [85.220.129.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by smtp9.goneo.de (Postfix) with ESMTPS id 1BEFF240510;
	Thu, 10 Dec 2026 20:38:53 +0100 (CET)
Received: from hub2.goneo.de (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPS id 560582400ED;
	Thu, 10 Dec 2026 20:38:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tk154.de; s=DKIM001;
	t=1796931531;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W1qLtHFyemO/lIFL6brqdlSnpYov4C0IXsqfHknr4u8=;
	b=FSXtmaGrQ7XK9CyXWo0beEdlQHdUa8IgcimmdcH0y6AD1fhv8/JdPqmRYrFRUfeObkMvoI
	8fiWpQw7o9mVfNIU6IqIFU9L3YIMkeI5nC3eosi38iQd/R4jxWh4QMgmDWgkwltSao5oHH
	9l2vWuDt1A5BabRLtqJNxoYG2zaWEZDuP4y9zzRmFI15HUwamatBHaXyHTmvhJFDx1ipu6
	aYwFdou0vNZAVE7Qpj5ymrAwLsI/N9JFgPSIwOYQWr2W9hTUW97sAUmn9EvAYoGqPMczFT
	ko20nkxPwfBTr85Gub3aSsiig5ydGTP/p+TaXFDEGnqLDqmb5WCtZ/6xS4yyKg==
Received: from CASE (unknown [195.37.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPSA id 7A1A0240115;
	Thu, 10 Dec 2026 20:38:50 +0100 (CET)
From: Til Kaiser <mail@tk154.de>
To: netdev@vger.kernel.org
Cc: Luo Jie <jie.luo@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lei Wei <quic_leiwei@quicinc.com>,
	Suruchi Agarwal <quic_suruchia@quicinc.com>,
	Pavithra R <quic_pavir@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Til Kaiser <mail@tk154.de>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH net-next v3 1/8] dt-bindings: net: qcom,ipq9574-ppe: Add IPQ5332 support
Date: Thu, 10 Dec 2026 20:38:16 +0100
Message-ID: <20261210193823.1419650-2-mail@tk154.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210193823.1419650-1-mail@tk154.de>
References: <20261210193823.1419650-1-mail@tk154.de>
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
X-Rspamd-UID: 854b5f
X-Rspamd-UID: d0ba4a

IPQ5332 uses the same PPE architecture as IPQ9574, but has two front
panel ports instead of six and four interconnect paths instead of seven.

Add the qcom,ipq5332-ppe compatible and constrain the interconnects
and port nodes per SoC. Apply the port-count limit to both container
and port naming forms.

IPQ5332 also needs the GCC IM sleep clock. Keep the shared EDMA sys
and apb resets, and constrain the PPE clock counts per SoC.

IPQ5332 EDMA has 24 TX/completion rings, 16 RX descriptor rings and eight
RX fill rings, so the full EDMA interrupt set comprises 49 interrupts.
Constrain the interrupt counts and ring names per SoC as well.

Signed-off-by: Til Kaiser <mail@tk154.de>
---
Changes since v2:
- Dropped Krzysztof Kozlowski's Reviewed-by: the reviewed binding used
  positional EDMA resets. This version uses the named sys and apb resets
  already in net-next.

  .../bindings/net/qcom,ipq9574-ppe.yaml        | 91 +++++++++++++++++--
 1 file changed, 83 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
index 96e9b9420892..f3708a33ce47 100644
--- a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
@@ -74,6 +74,10 @@ description: |
     +------->|             QCA8075 PHY             | | PHY4  | | PHY5  |
      (clock) +-------------------------------------+ +-------+ +-------+
 
+  IPQ5332 uses the same PPE architecture with two front panel ports and two
+  UNIPHY (PCS) instances. Its Ethernet datapath has a CPU port (port0) and
+  two GMAC/XGMAC ports (port1 and port2).
+
   The IPQ5424 PPE reuses the same switch core, but wires up only 3
   front panel ports (GMAC0-2) and the single EDMA FIFO interface; it
   has no EIP FIFO and no ports 4-6.
@@ -81,6 +85,7 @@ description: |
 properties:
   compatible:
     enum:
+      - qcom,ipq5332-ppe
       - qcom,ipq5424-ppe
       - qcom,ipq9574-ppe
 
@@ -88,18 +93,22 @@ properties:
     maxItems: 1
 
   clocks:
+    minItems: 4
     items:
       - description: PPE core clock
       - description: PPE APB (Advanced Peripheral Bus) clock
       - description: PPE IPE (Ingress Process Engine) clock
       - description: PPE BM, QM and scheduler clock
+      - description: PPE sleep clock from GCC
 
   clock-names:
+    minItems: 4
     items:
       - const: ppe
       - const: apb
       - const: ipe
       - const: btq
+      - const: sleep
 
   resets:
     maxItems: 1
@@ -110,15 +119,15 @@ properties:
     description: PPE switch miscellaneous interrupt
 
   interconnects:
-    minItems: 5
+    minItems: 4
     maxItems: 7
     description:
-      The number of interconnect paths depends on compatible, 5 paths for
-      qcom,ipq5424-ppe and 7 paths for qcom,ipq9574-ppe, enumerated in the
-      allOf conditionals below.
+      The number of interconnect paths depends on compatible, 4 paths for
+      qcom,ipq5332-ppe, 5 paths for qcom,ipq5424-ppe and 7 paths for
+      qcom,ipq9574-ppe, enumerated in the allOf conditionals below.
 
   interconnect-names:
-    minItems: 5
+    minItems: 4
     maxItems: 7
 
   ethernet-dma:
@@ -127,7 +136,9 @@ properties:
     description:
       EDMA (Ethernet DMA) is used to transmit packets between PPE and ARM
       host CPU. There are 32 TX descriptor rings, 32 TX completion rings,
-      24 RX descriptor rings and 8 RX fill rings supported.
+      24 RX descriptor rings and 8 RX fill rings supported on IPQ9574 and
+      IPQ5424. IPQ5332 supports 24 TX descriptor rings, 24 TX completion
+      rings, 16 RX descriptor rings and 8 RX fill rings.
 
     properties:
       clocks:
@@ -151,11 +162,11 @@ properties:
           - const: apb
 
       interrupts:
-        minItems: 65
+        minItems: 49
         maxItems: 65
 
       interrupt-names:
-        minItems: 65
+        minItems: 49
         maxItems: 65
         items:
           oneOf:
@@ -168,6 +179,7 @@ properties:
           Interrupts "rxfill_[0-7]" are the Ethernet DMA RX fill ring interrupts.
           Interrupts "rxdesc_[0-23]" are the Ethernet DMA RX Descriptor ring interrupts.
           Interrupt "misc" is the Ethernet DMA miscellaneous error interrupt.
+          On IPQ5332, only "txcmpl_[0-23]" and "rxdesc_[0-15]" are supported.
 
     required:
       - clocks
@@ -233,6 +245,49 @@ required:
 
 allOf:
   - $ref: ethernet-switch.yaml
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,ipq5332-ppe
+    then:
+      properties:
+        clocks:
+          minItems: 5
+        clock-names:
+          minItems: 5
+        interconnects:
+          items:
+            - description: Bus interconnect path leading to PPE switch core function
+            - description: Bus interconnect path leading to PPE register access
+            - description: Bus interconnect path leading to QoS generation
+            - description: Bus interconnect path leading to timeout reference
+        interconnect-names:
+          items:
+            - const: ppe
+            - const: ppe_cfg
+            - const: qos_gen
+            - const: timeout_ref
+        ethernet-dma:
+          properties:
+            interrupts:
+              maxItems: 49
+            interrupt-names:
+              maxItems: 49
+              items:
+                oneOf:
+                  - pattern: '^txcmpl_(1?[0-9]|2[0-3])$'
+                  - pattern: '^rxfill_[0-7]$'
+                  - pattern: '^rxdesc_([0-9]|1[0-5])$'
+                  - const: misc
+      patternProperties:
+        "^(ethernet-)?ports$":
+          patternProperties:
+            "^(ethernet-)?port@[0-9a-f]+$":
+              properties:
+                reg:
+                  minimum: 1
+                  maximum: 2
   - if:
       properties:
         compatible:
@@ -240,6 +295,16 @@ allOf:
             const: qcom,ipq9574-ppe
     then:
       properties:
+        clocks:
+          maxItems: 4
+        clock-names:
+          maxItems: 4
+        ethernet-dma:
+          properties:
+            interrupts:
+              minItems: 65
+            interrupt-names:
+              minItems: 65
         interconnects:
           items:
             - description: Bus interconnect path leading to PPE switch core function
@@ -266,6 +331,16 @@ allOf:
             const: qcom,ipq5424-ppe
     then:
       properties:
+        clocks:
+          maxItems: 4
+        clock-names:
+          maxItems: 4
+        ethernet-dma:
+          properties:
+            interrupts:
+              minItems: 65
+            interrupt-names:
+              minItems: 65
         interconnects:
           items:
             - description: Bus interconnect path leading to PPE switch core function
-- 
2.56.1
