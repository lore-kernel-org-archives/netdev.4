Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528251;
	b=wJGZq19u3VExDi5yUCUYw1aUXGJq/iFQ9md5trmbEoxmO6srGLOCVGhyeHxwnv5LwTgD
	 M70gI6Gf8R6ShGO95p45fKBIl07I07lD04SgLW3bWU83KSRIt8ohSaXehivHOr/O+iIOU
	 VyrPU6RNpRxU0IY5gq2DvXVjF+B6JI8jNCwwy43AP0uGM32COY2wkMT+SLZgTocWsE0vr
	 /FUGg5wImm5jmrSTyFTqn5HeBAA+trJIDudnROlfG1qmtffbwn+56a/AQSPrs5+aLBXTz
	 tmmjoJIQqOQbXdaJwOufAXSLjT4jQrErjUp/r+oytu+1XqUrEZeEXE6BsuFWjH+/+uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JBZgHEgy8NQPh621tDebtGM1i6BTpO0us0E2iVWG+5g=;
	b=BLHdkygyecgS98QhGQMhFH7PbvdlkXHmsDoiJnIHnWBysXUOjZ/Xd877CDO71iJOPgsh
	 TId0Q23eSoZSW6pR6e3JPW+74+MnVCgtEjE1m7tfpVBVI5+TCia95GLGVPyMpRZmpuepF
	 Qt0w7IaB0FGgRx9Ah/jwJbOqk+1CgNlFK/+s56OEINTlUwczjP0RH4YQq1qFMvSYn5CWP
	 yxnR9akwhDNPUSTqQpmvZQOBN+/Ail+CAYcKfvfonjO4dLXK9hX0wuElyaZFNvTreJi2m
	 Zi9gDk+31+hFo1ERE4VPgjHvTTP5HCM2aaazzeRkC+Kc3rs++atP8MQh4Jf7runagaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="QwD/dLSO";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7769606A337
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7769606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=QwD/dLSO
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so8863895e9.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528247; x=1798133047; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBZgHEgy8NQPh621tDebtGM1i6BTpO0us0E2iVWG+5g=;
        b=QwD/dLSO0CWts9kwWE6plagbFSKToDcj3A5jvnMt6U2IV0LwzBMziDLykOYRjZpkg6
         Pp2ZfA+JHKkrWrVS3DDklKJ2u6Vrij8hI9s7kjRNp5qyBiMn0HrdphxVPd8NUrmbO2w0
         btFpxDNX9on3Gm3SoTVPMjFEOKi2QxSUt/R7I36Se2q9PGOfMqKaKHLaCEwW3LRxGp06
         nq0qtP/JOn45BN67iolDkO1r+Ruzgkiil95NHnip6EMM79Sv4LjFTOF/t/Q0Ig4A2GT8
         gWZIFR6pi73n1ejYIkM0bPkNBXhICWYwB6RLhT4pK+s/2hOICbQqsrn9TSKssGSoTzXs
         3UeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528247; x=1798133047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBZgHEgy8NQPh621tDebtGM1i6BTpO0us0E2iVWG+5g=;
        b=JpTzbIcq6InKfPKpw/OQCDsTCZ38z+djyqTKxC7hAA0YJ/+f8QFGCNAahCHCG7+KIs
         jYTVdV6xDT4eGHD66YSOGFg9+3gSMMnPHGzPvVtSSS07ojP0x2IHv6mGHNplSptDgcif
         +VHXxt/Vepa42feGxcelri0xJNTUlmIP1eG+CNf+VoDeSDoHG1VPoKCqGkVklvbIcZ49
         q+StqV3D970Rv7FiA4rnBx7fyRtyJVIfzgH9O7qRs5xRN44nAuK/plTC9z2B2njh+/wu
         58ee3bdcy5TJ2XR/vXRmfctfoktzcM8vz7APwd8xyrX4AH7+VQeVkgTRE8pNz89GIGof
         cB8w==
X-Forwarded-Encrypted: i=1; AL+hErGgN5ZR8wrTP7p1WfOpo39tVZGKJjo/hDix89Xk34jBP+1Zc9hetzMaOW5KfG0hWJTbTJUWR4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxWZKMo8ZAlgNrx0zu5+1wuXLG9MO8+C+qNm0m2bWlXbHjKIl4
	/QJ/8TO+cXTpHCpNmfJM0p9IvtXIHViv1AsEqKcogn25+3XpJsqVfogXyv949ebTCA==
X-Gm-Gg: AZFdTZdVtKLuDpX8TfqNo2LHZvRaXFIHi2ocD12af5fX5I4sI5onQgwHztqWs+7Q9Yu
	qly/Legj7dpJ3X/a1vO72//w0GpevRHYsVXdHThUrjguMsd58+O8ERh8iLx3JbPFHItOK7qVGb1
	DQ5JLN+Y07VcXoEdbRZ+K4ZFzYBl18Rx4lSRPgQ6IhsumoDlIFKcykTNKJDShB/RJIt2W3Jjcjs
	bljRICAIbD2KCz7UwnkNqJoYLZBj+o+P+m9Ib2yj4wYKbLhqoWr6h1DYb/yf6T/lKZ/OUfiSCvb
	HJqXY61a9XM05h6uFFwRcFEpYLyS3hU3gxYTI2KjZSXHv3nLMdq39y8D6+XTBtW7K8srrp259kO
	EGJbeDEAk/QS9e/9bR5XVJU6yjN5AwXeIek+IsEDAf9ymxgnT604xMN3Q978PQ7Z82S0U6vhrd1
	chczyLZmwcZTklLVF3iujcsOXfpGnxkNfY5td1UZE3UtNsluN/d8dAfgy0/c7YiAFvn/3bQ8ZDt
	OpJN0D7wf2Yli7+49SuUxEHbkxYVjctW0Wj9OGtHqsUYmphG9tzPeNSjL7eHXErCtHvR09t7RnE
	o/e69JqE7LuyYNOrk8P1ngQGiVBNiW9CHmXBwddIaRMdOuOqJXtB+2EtmtZS
X-Received: by 2002:a05:600c:37cf:b0:4bd:a2ff:c0c6 with SMTP id 5b1f17b1804b1-4bda2ffc593mr10161905e9.32.1797528247247;
        Thu, 17 Dec 2026 09:24:07 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:07 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:38 +0100
Subject: [PATCH net-next v4 3/6] dt-bindings: net: ethernet-controller: Add
 use-ncsi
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
Message-Id: <20261217-umac-v4-3-5b09ed224277@9elements.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1851;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=YBpeCpfU6mV9ao1BRJLAOlwErIDs2RzS71VHpE4kUUw=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqoMhRmFpDwYWhjdsImj2MDav/r3h7JLPlqR
 Mdtu/sOlVqJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQaqAAKCRBimpLMgN6T
 y3A/D/93joFMhJWTQmVRSiiCtsXazsHky87ILCITCF57Wx6H3FheZ3+mts3hWQA5h/d0ug5eGPB
 4wxRpvBt6hNEco5Yg6enxMc+L2NbhtGF8FGaCr7SFr/Op8NUakTq3hSPRiYuophYcgO19IhPlZR
 BRBmKeeMBB5geeNDrYq8BETpq1NS+U3JMKbebnTOODrZ0yJbtsP94IDwMqco4moragUv/LWJLC0
 3Mv0WaLvhD39YlI0iM8dx4k18f5clHzRbA2WGBnw0jateXwWCcnOeWYPpT7pnQjKXan3AmdshsK
 PQ20m9kxE0rLcImYNLDuZCW5/iFdYLM4Rlgi7DOpcRJxrcyTdkXBryd+aB0aMEE3xIAe1hmVZxG
 uXIH5l+FnWvlr8XY4S9E2RGWxfVizgrI6DqXqaK1bFleENx9Z3+q75zcbhaROx5ubrSXKyDL0T5
 DgrlQ5c7Z3dei6paIWzb/ou002Lz5QIBBF9pyd+ZvJPIXmr4oAgtAf+dehfgYITk7tAryGuuaxq
 KLvUxuKLTC32O+kEj63L2JBjnzYudMb9vuqXLBEKukSuFi2FVw5npZ95GtiKb6s+gww/pV+76IX
 JZWDUzpgkVh33rUJ1dCIAsperNWT+Hk0V1CLj4vnWkvXmIA9YxW23tgKEdcBWuvRUUk9DbQw5V+
 4nsLPbbQ+77kYnw==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

The use-ncsi property is used by faraday,ftgmac100. Add it
to ethernet-controller so that future bindings do not have
to redefine it, and drop its definition from faraday,ftgmac100.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 Documentation/devicetree/bindings/net/ethernet-controller.yaml | 6 ++++++
 Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml   | 7 -------
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/ethernet-controller.yaml b/Documentation/devicetree/bindings/net/ethernet-controller.yaml
index 30b2a335116e..e85ef9c68ee6 100644
--- a/Documentation/devicetree/bindings/net/ethernet-controller.yaml
+++ b/Documentation/devicetree/bindings/net/ethernet-controller.yaml
@@ -142,6 +142,12 @@ properties:
       - auto
       - in-band-status
 
+  use-ncsi:
+    description:
+      Specifies a MAC that is connected to NC-SI sideband interface of
+      a network controller instead of a PHY.
+    type: boolean
+
   fixed-link:
     oneOf:
       - $ref: /schemas/types.yaml#/definitions/uint32-array
diff --git a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
index d14410018bcf..6c53179ca474 100644
--- a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
+++ b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
@@ -51,13 +51,6 @@ properties:
 
   phy-handle: true
 
-  use-ncsi:
-    description:
-      Use the NC-SI stack instead of an MDIO PHY. Currently assumes
-      rmii (100bT) but kept as a separate property in case NC-SI grows support
-      for a gigabit link.
-    type: boolean
-
   no-hw-checksum:
     description:
       Used to disable HW checksum support. Here for backward

-- 
2.56.1

