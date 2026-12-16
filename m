Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458744;
	b=JJOFKFZbig59TIueK4lCshR2QlsJx/6U8wcpChXncld6JS4kCGtnSR3uEm8FzcIJEvg6
	 1yGxpjCg7Dn8uKCs8nQ2j2aF5GUTickmznP9s2jEgeLPWW6wJUR/zElHn65yImQhyEIZx
	 wGIhLiZv55vrG6RWVPCvYG4K2VIJmrgHRKTJ9YA1FLpkEhhVms9i5ig6OgY9YwscGWIqb
	 TnImMiFCRHbAwUT6gKGXFqi/2C1m5Ba/sqnw0lp30M7F9rHridTo3OCVFY+76QhiozwDc
	 VPmJDwf4EbCCm7J8rPhdnGk3P4GWvlI4zf7TiPu/KI1amx8L7M2JqZF9VISZKkN9rKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4bYdZc2m44gUs+SHL1nDCwT6MFrysFssCX5wA16n6AY=;
	b=IgicVSk/OeFVDJWFbNeeLXCG8h0cpP133L9WvAaFzLoirmfjuEgM19qQ2K7d/CGff6mq
	 GZAFQamRY+9PcMrpDHar7TPILYGWt86nkaO8ucHY5fDF2t03pk6rU609JNgz+J1fBTEz2
	 S6TyPsoD+Sp689W6Bvn8AY6qNZJAJ2QvUK5QcymyaSgiDrL43Vll05ZIT8+H3tEYJxpRe
	 yJvI1VW4BEI+0HLy91ifAgP65ca7ajcy/duKKWPTY84GurbFaJdGaRzIuuHf2DKVP6IQN
	 zdn+Rgj9nJmOlOYvHsJxjpnK6UKjqSq47X6ei8Gq+K6VggeLS+TM9DYCymmd1X5wDAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iRdQimO;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D28606A331
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D28606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0iRdQimO
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5688a6079fso31994866b.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458742; x=1798063542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bYdZc2m44gUs+SHL1nDCwT6MFrysFssCX5wA16n6AY=;
        b=0iRdQimO1qGXIJXbPXR7ZMnD+N9MN2GvxvE4DEOrL+dc29NOzO1ABCLXQXSYSxcofT
         WxsmWUZbSRm7cLMYnM9xX1eMgxTE5DrQLzbsJvGtsSqonAh8p+pu25H+lC0n0ZTER3Qw
         AewFgxyCVS3mN8Bo4bXbyEsqVKPTz/+zV5sH8hfYmJ3WTAxnqkQRk/9Rnz90Avqz9TuV
         3nYozVlQyouQHmE0cBx4TTuQJrsw7a8YOrAdzR3EjYSMzzMSxu8pEYxBY4abKbJB5Lgq
         /uXoT2XImqfmdIQw/2VTVDiuImO8UTsRqvysis0wxbJgmNWC7AJc3qs68ItXHd+dKJq+
         lYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458742; x=1798063542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4bYdZc2m44gUs+SHL1nDCwT6MFrysFssCX5wA16n6AY=;
        b=Vm7bJZwpK7cISHnTU0YMbK9o9r778llgJdehPynKkiQg2/VFq4MFbIimBcAGIDlFBn
         WPULfV1m1g2HDz2bJ8xMG+QJD/TqHw8b1rwPjKSLRIZetP5+AgIfpyeDQubZm/CEe6Os
         EypS8zlMWerFIPpA7YepBSKDbjamB8NFW1ttIvysEU58Yb9d+y8tBnUVh07oEeX+/s7B
         tcz3Edbd1+Jn11jIAENlSNlXcoa8GT2TatSITB6aCIaG84qSeoO3pQ0PwPt2dI22e3zK
         Lrsf7LuOlLWAO0a02MrwQwZtj2TEe4E+tPlAiw8P19/O70QBe2OtX5SHb/R7JQ/RJwCc
         bPsA==
X-Gm-Message-State: AB4q+uHvKZnWqWK6HXH4QUCNzxOBxr0SWJ0W/aD0Dum846cmMNaUM6tK
	bIrB/tNs0h2q7i+IZiiW9/piza2BwCve1pglw+Mi8kO3SVjUDJDUTxmcvu+ZIZgY
X-Gm-Gg: AZFdTZdY1X0tzvFCSlcUaviYkxW6fWkiG4UNNGhvmTfH5PVNJyNFipHqaGJU23uTwXH
	sfOyVGV1I9rn1glEZ01fJkeMzSSf9xr5FplBGNH5TUn7/bxKDOPqXjbTOF7yE9xpGME2FtEClPj
	T65wvlgmQ0iPlEMSDYswGF2idbfLHviQFN0trB0BBx8bZ/YvhQMURZGPolRAOO4nITLNY3IrhKB
	fuCdo6zYWPLZZfpofcOID0f8UnLpkLoqckZjsB7fZYRem38GqfkHZRm+w8BqRCTr3enboZtS3V0
	KxJgyaVvyhieiA7KRsIyRFxFCbj9yuYCFdOsCREAwkSwrIXT+PmUAw+XAV6zEw0c/RF4iJs2t+T
	9MYN0pLf/z6XGx+w4pH3JYwAIMADPIcSrO1i8RcT7hEYFIaizUz+ZdWlpEJsILxRsteyHIx94ff
	qQsPkdMtH4aoQW6tqkCkKi1R4B4gE1p3xAMcHdLaVWyn06J9y9BFYhOv3lY34gJt7d0xj3JFWDZ
	IhyvYUlQk8NQEIF34x2mDLzF8RBOaEWb776xfYvdq7b9tbT0gnxz82AI28UiYDgvXIegxA9WEtj
	7gfOKYnsB0JT1uDQonMWjXLKBEQIx+xQXMWBIG/Qa6kF4Qs=
X-Received: by 2002:a17:907:e4ce:b0:c55:5ed1:4583 with SMTP id a640c23a62f3a-c56915cdd45mr81754066b.7.1797458742471;
        Wed, 16 Dec 2026 14:05:42 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2161545a12.17.2026.12.16.14.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:42 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v3 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
Date: Wed, 16 Dec 2026 23:05:33 +0100
Message-ID: <20261216220536.320251-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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

Some boards wire the switch reset to a SoC GPIO, for example the
BCM53134 on ASUS RT-AX56U. Allow to describe it.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
index fbab3a1a8d3e..4526c7e5bdca 100644
--- a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
@@ -72,6 +72,10 @@ properties:
       which contains phy control registers
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  reset-gpios:
+    description: GPIO to reset the switch
+    maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1

