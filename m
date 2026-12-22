Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953846;
	b=XWYx9xkq3qz8+i1IAJBg0HRqQEGeZFnoQ4Xk6IVfm+DIf8bG8Z3ZZ6ehXGVwTCUdxXnR
	 AdP+UNS0jucfzTvEjIM7auPnKwTpqrSgP+LPxuysAbkDDvHP0RpwOAuD0l45qargOPMiL
	 X1QxxFiLcNsGzDGoQcox32fNddmuHHq8mfOLJWT49Tb09IJ9ExaGvdnYCXdAwKB0KaFZR
	 WN3WkEgYynyzRkOSIKzCOjKQYWFYUH7YX1MEhaTORJzYy3LrzCWGYGbMKtBD1YZyrqRqq
	 8t7q9P3CgE3CHXARCt/f07Jit5UAyIUaqff+bZfdJ40yUVCFV7USsIyPksQnQ53zWYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
	b=Tp6j6puOu5Ky12vo1x2quav/dZNdbZX+RjvHb0fy+POnK81jittn5ZKvygqEHUEz+B4m
	 Qv9NpGYutd/dYhrNmfL+QA3yfqnNMbE64bIyQreRCpwgh+2SzYgmiyQ4nqb7VGkN3rdGr
	 i1gkhA/T1p9abIQlSqRKYJqRWJhS/yz10zrb3+4ObZPb/hpR/xSsGbMpU3d/ZSM5v8/K9
	 PXKBppApV0m0HbglCtUDEfKD7OzVL3j88P5jls2PDnRQ7o5zOoOR9yrg4TZCwH1HOL+zE
	 TPUksHavpWyWadAkZA++ncRHeJAQyp37fserkicNxw/rXElYqbYrh7yCsKoQyw0sIkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxyWOOXb;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14792606A33E
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14792606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxyWOOXb
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so604126f8f.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953844; x=1798558644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
        b=FxyWOOXb2cFzqZnTeuDAm+Rxq+pSitWWvmt/fk2IWWFmcdQ0J5aBLvgm7avw+FTSPN
         QxYOpHSSWvWHCSsgOvxdVeChPQm+xoMmXexasl4+CVt29uIlAeXEgJ3TLCieIh7HYu9P
         rbyKGT+DhzD4P0zPED/6w4wGBQk7vR9fDCCOACqWWuk1+SRKeoCpvCCiBZFq6p1Gi2ou
         xvCQX8fipfrR5+SQvxCe/Ie0GzD/mucTk9plnb9LYyVK5DPZ20qRZo5no4t22VgbgpDw
         qbR9mCl3ac6iK00gGYCKyeOGXHehdGhstykc87Q6BUtt7o9mWISs5c65DMbGvxEA90aL
         P1MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953844; x=1798558644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
        b=ymOi6A14F+NetPShRjjSdPkVWkewMIwWE52OoCboeYd1cGUuXnVmdmbv1xZl4+sf5r
         OKv410y4rv6nwjsFROuWRfvxhrvJjJwNZ6ubSNT6spc1RJCIl7IkxhAYdrcTaPPfkfA7
         WWQDCiyWi25GZ2fjHxfd0ZB/a6iRIJDoL1y/yjSt5sufU8hRK4wJ5kDj2/sCpkJXszST
         opumOakBRwA+G4TecNX5VqFGb7f8mQ3EcV1B8UjUDn2i7SqLPQRO2uNhTRqOSo7wj9Dt
         k3Y6Hlqou4gZhljiZTRtSImbEsNWqafDlF8uSTysus4PFLUrtbT2u+Ut9BVItVIQlocp
         hxyA==
X-Forwarded-Encrypted: i=1; AL+hErEJlhI/HikLDNsPilPSWsFHzitvoneL2Zg7/kgQdEaJt9YjD6cVkvETtTgAR/UujjWmBt/szoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrf5E/ka0Yk7hfKqpNfZ9IRBBrfFZaQz3mc+i89b72rEbyzScW
	jdvvcTMFsild5ldPZT5IV7VH5UBF6MpjGa+VVmZpt3ZuKnodvFsqX8lcoRf7/vcT
X-Gm-Gg: AZFdTZewl3hwTrKdx96KVZhBYdXZx90RviqEZoLtfc+4/g9n6EZWVs3HDaaG6XhREX4
	B2Jl4p4zRxGZH0kwwMCRhRUBVQYEIBpnHWqm9KsKyFQCUV1je6bw387Efr3Lhf78PMb4x/MWqBN
	BQObPGBgSP+nOUAZWZuJM0xC9ARkXr1Qk8G747jSPYEnPs97MZsUULtM4c/u1cG9tDsIa5qYgOh
	JjcIvp6gnbwOVk+C73RCCi1iib489lPAWKm3z+LNW8dXc7uZhw0NKA0xlineAvMuj4pRnnQQMm/
	Af346UhnX4DNdQp+unWpy2ES9qzLVqNinTkMipqOPSHRgl0sAK2vh0w/RqiUBW3kskli6MHpG1q
	48VxbuTEyqVDW11J2+ydFB8qagHeACmvcFlXfecCs3kh2w8GeWhIQuwLya9BH5eXSZmAhXnuS5Y
	G63MezWyvydSD1d1cDLebZSNAuA/fieQM7FLCPZeML/ecj55wiEJadIzlhDuDW3QKWexaC0pttH
	+qlU3lUpyz9eHQ3nOeP2pkE9tGPqPgAxVti1ZpoBY5HmOF5cUEhhc1AU/ZBxhZkDfs9Z4URmq2M
	iQZqYfTFb3edHbmPduuUt/lVzaS3j3qOfjaAXsVq//2Uflj1FVUskGDg3n7DhPoQf/6pm97JU0K
	gHvOz7plYV5iUXJnRzpsB/WDxzGScmySsu65f80Vr8YZyuZUprYosn9Qq1l6ZW2jz
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id 5b1f17b1804b1-4bdcf8e3bddmr43049115e9.29.1797953844507;
        Tue, 22 Dec 2026 07:37:24 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:23 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: airoha: npu: add clock and OPP property
Date: Tue, 22 Dec 2026 16:37:08 +0100
Message-ID: <20261222153711.369425-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222153711.369425-1-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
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

Permit to attach the NPU clock and OPP table to the NPU node to permit
scaling it with the 3 state of idle, nominal and turbo mode.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 .../bindings/net/airoha,en7581-npu.yaml       | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b424..105ef76efacd 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -23,6 +23,9 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    maxItems: 1
+
   interrupts:
     items:
       - description: mbox host irq line
@@ -64,18 +67,43 @@ properties:
       - description: Firmware name of RiscV core
       - description: Firmware name of Data section
 
+  operating-points-v2:
+    maxItems: 1
+
 required:
   - compatible
   - reg
   - interrupts
   - memory-region
 
+dependentRequired:
+  clocks: [operating-points-v2]
+  operating-points-v2: [clocks]
+
 additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/en7523-clk.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
     #include <dt-bindings/interrupt-controller/irq.h>
+
+    npu_opp_table: opp-table-npu {
+      compatible = "operating-points-v2";
+
+      opp-400000000 {
+        opp-hz = /bits/ 64 <400000000>;
+      };
+
+      opp-600000000 {
+        opp-hz = /bits/ 64 <600000000>;
+      };
+
+      opp-720000000 {
+        opp-hz = /bits/ 64 <720000000>;
+      };
+    };
+
     soc {
       #address-cells = <2>;
       #size-cells = <2>;
@@ -83,6 +111,7 @@ examples:
       npu@1e900000 {
         compatible = "airoha,en7581-npu";
         reg = <0 0x1e900000 0 0x313000>;
+        clocks = <&scuclk EN7523_CLK_NPU>;
         interrupts = <GIC_SPI 125 IRQ_TYPE_LEVEL_HIGH>,
                      <GIC_SPI 103 IRQ_TYPE_LEVEL_HIGH>,
                      <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>,
@@ -103,5 +132,6 @@ examples:
         memory-region-names = "firmware", "pkt", "tx-pkt", "tx-bufid", "ba";
         firmware-name = "airoha/en7581_npu_rv32.bin",
                         "airoha/en7581_npu_data.bin";
+        operating-points-v2 = <&npu_opp_table>;
       };
     };
-- 
2.55.0

