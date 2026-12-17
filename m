Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466374;
	b=PZgmkdajxqQdAvC7GAEtw1o9o8ht9V2wzbp719TaTuDZl04zCA8SRz5R/DxbgS1ChOlS
	 CJXxOM7gsKUvPN7LeEAEfDrOTld2dhsWUcdPXGsB6SvqgGhimbRMckfg+FjVZDX2BLlRE
	 Bb/O4nIX8H1nR3VPOXSB9+6395Oa8HCj8WYAxXGtKsY/L9z6oDTf37SgR0fHVgxkmU6cA
	 aamSDzxTYmlg9YwWZkjpoSaLNeLAOax57sRAMbuL0kq4P/hXDNd6brhX0L5UnANoaDx5u
	 rS1Q168m9uWX4aJ8UhxKUS0qe09uE965yUBfMbbvnqlvYKE+PShDwhijZ1XKdq3Zafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
	b=gT2DhA6tmWP3xADNtEWnV2MZ79xisvpGYZSXtwYTgLVMlZ7FYXz6HAC8XrXrixBF/6uH
	 V51B9L6dQeRRtrLgf5/gJxXMcEamx8lcjQhltPQL8pPdihhPpRPoCnmTFZgrGZ7OH5U7Q
	 e/PQ6LalT5pP4yLKbIn1rdmOQl8IpZTUS/IHUKxILuVcCl7NKbEa2szt92bliJmMsd2hb
	 /r38sfCXXgT7IWZdJ1M3wPd0BXemo8UGDBoQuAE4TCEqv6L2ZsEX8tNQryuH2HMSBQrC4
	 e4FL9p/mhjCFVKt9l4Cuqltksntkom+f9TPznVowkix99Nn2tYJwXIHXTAWs2ctOEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HXnDGzGb;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0816C606A338
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0816C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HXnDGzGb
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-50bbcd8b12fso122844fac.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466373; x=1798071173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
        b=HXnDGzGbHhOefe1HYccC3udq/qI8DrTLrOjzuJWyxOVuLqpTzrI9kY7cc1w0NZt+qJ
         Cu+UkLT7C2xniqsaYhEH0R4e+IHZkJzRVsGK1fB+2V2Gj7afrNzF5+gWJUyUqfTadhoj
         sM9nkFuwRkSjgKZCNujeNRmE2WxekHw9E5HsKEeZDFluMJSwo1BgP/D+vmR1bcl2z/zl
         Ed2vnE5zTWQy4SXFo7pfy02zXlmFtlpwoQAoThngRr/D+82wB/eC+QuuW7Hnfj1z5jgq
         YiqdV/vHT9gLd0PnGsGoDyG6HG+LjmoVFQmnI2iZOc3bNnEkHB8DjfaPKXSuEnIKeMG7
         jtGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466373; x=1798071173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
        b=T2Pc7vqrjDPD8vpbORv1pdXqldP3CR/sqLbycfT/3L+G/Xjj7CVYKg6ZYZkJ35+zCz
         xBxV0VW4b9kNVVEQ5GMMk5BEA0RSa9bZUQpCwWYkgnznttfpDQmRXXaC8IUX7LO8zVxT
         EJl7O3Bnci69ApDnD8ZwGo5sPG5Ey5/s+Nv4nrxa5OH4IowlW4IrheTt/dpUcs89cOzK
         r3qWy/df46DLGXm/BuMSsJcnWv24kKktgXZ5g+W4v57BYK/dF6QS1GD3s/RSxeHp68pC
         xQ5plWPpnaLnEOF+JWDrmb34aX5IeNhqCfKly7Tls9Dh/a7Y+DZ52t6FWIQzYRvNmtES
         yFpQ==
X-Forwarded-Encrypted: i=1; AL+hErFn13pP0RjgfkYHl930YcQtIvYPMb4qNCljfpFlucOuq/6JJU+ZFdWDASuvCy+CsLkmS4BroK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHTc+gGCJpF8fsQLxx8lw3F16q5iJRkA10Sl/bQ5LAweUo48kL
	eNgl+1CPUApW+z/0rWtskY6u9EAx2S8U6ZETtS6d6YYp04n0rg+8Sx8iphGYXyybi5E=
X-Gm-Gg: AZFdTZcauQwBgBnEdBCZPuME8Dn5RbfSK9EVVbolJkJoCeZRSXpSU/hnEY1oQtTtDm3
	KkJhno5aQRinp27ekgIabGCxibqL5QhP7eK8iUPyySi2qLGytQ/fCSSGp5dTE4YOTvuN2RbjHxy
	hNkOpc/BzuXdLmxPq9CuZUcUUlXafLovFonPHy+r7INfGGlNAqn8jrz7TwI25beIHB/KMCnZHAo
	dk9zCQUtdF8YMEUrH3+NMEu3h2loC+NumI/heH88LGNFL9KocshUZ4Glx6dtYtrpXJXRWs8HItx
	2kBsdUqULDaVY7LhrYKMCS9bq5GPPoRNtL57ONBn4QjmJBXy+PfNH5zoG42J9877F+TMAvAuA9c
	0tYCHpYcxssEV6bHNJLOjrGu0gcdEnNQy5J+tQLpyxcWvo7OcqVOqALAD4swgP/IBpFG7pZDqIJ
	WjfoqE3jLSRiY8VFJWIhLNN3CtqZc/n59rrYd4vRGs3i0aXcDD0URMQotLdQk3XYwuEYRIxl+BV
	O1qZqEZkfxVfYsClWnQiBG+ohhGdgGX7zSRX3JIgcp0X+t6DsKtyMqoDttZP3Ce3WyB+z1yh147
	FzuZQ2pAcOSP7F0gKMrk7yz6861e3VJRWVUy3vSCEyoASnQVivPipLFrldJe5KLIwaW6zSNtzBW
	McP8=
X-Received: by 2002:a05:6870:3c8b:b0:4a6:f698:df8f with SMTP id 586e51a60fabf-50c8c7a566bmr33740fac.42.1797466372991;
        Wed, 16 Dec 2026 16:12:52 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:52 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>,
	ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: qca,qca808x: Add regulator properties
Date: Wed, 16 Dec 2026 18:12:46 -0600
Message-ID: <20261217001248.2558159-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217001248.2558159-1-elder@riscstar.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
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

From: Daniel Thompson <daniel@riscstar.com>

QCA808x has four different power rails (although in many board designs
the different rails share a regulator). Add each of these to the
corresponding DT binding as optional supplies.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v3: - Added Krzysztof's Acked-by tag

 .../devicetree/bindings/net/qca,qca808x.yaml     | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/qca,qca808x.yaml b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
index e2552655902a3..03daef1c7a4e6 100644
--- a/Documentation/devicetree/bindings/net/qca,qca808x.yaml
+++ b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
@@ -17,6 +17,8 @@ description:
 
   By default this special PIN is set to LED function.
 
+  Additionally, up to four power supplies may be separately specified.
+
 allOf:
   - $ref: ethernet-phy.yaml#
 
@@ -25,6 +27,18 @@ properties:
     enum:
       - ethernet-phy-id004d.d101
 
+  avdd18-supply:
+    description: 1.8v analog power supply.
+
+  vdd-supply:
+    description: 1.05v power supply.
+
+  vdd18-supply:
+    description: 1.8v power supply.
+
+  vdd125-supply:
+    description: (1.25v to 1.98v) LDO regulator power supply.
+
 unevaluatedProperties: false
 
 examples:
@@ -39,6 +53,8 @@ examples:
             compatible = "ethernet-phy-id004d.d101";
             reg = <0>;
 
+            vdd18-supply = <&phy_vreg_1v8>;
+
             leds {
                 #address-cells = <1>;
                 #size-cells = <0>;
-- 
2.53.0

