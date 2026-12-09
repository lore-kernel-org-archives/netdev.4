Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855562;
	b=B3nu24rQrHeMgRj21Z9W/zhuEPIFStwJbAcrVgd8T6dEcmc0aIHRxyslJOLp5QEcLhJg
	 OLXPUiTY+wZeTTq0jS7ZTMIDVpCdsgar/mWNpqZ7IwXIcswnKKRESSIWWn1WPxg2+rCAd
	 XTRBS9lAva8qff+klRwVy/IZN5AlA1UU8x6AYXWBsm4svBn6tZfFDBERokwPMknwkq52h
	 2G8CVjv1TKeTlYcPWZiqrDXkRPNNarN6xp7MC3p60PIRXdi3gcc6g4MPoYostgFi/iNVU
	 3+a25JABbLjkO7V+jBbJYNHJ6HZaDZyThKS1pxBlpTRKakke4eiXw6bH9fvzz2iRpyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
	b=DWLRrPsqOBvgvWN6nkb2WlfX3OOq5DFRHfEM0wdo2+Th41KjQDE5oGrL0zG312gnwv2K
	 9UMsbmRxO1v+P6+1F+7S7SK/X/gAoDRLZV5JKCQ3POpVvq5ETdclDvtZx7C1rHSjdUA4n
	 Pob2Kv1Y7EwoTPZbo/ONSNT3KAS76fH0/+b2BH5XOabu4D5xEpKVknlh39zm/jfz9O/WY
	 wj+BDc3q8F5FPzfmAtcJ2SAkjcNYaWNgVkiXj9pPxPLH1myQCCwitqvMoTtrZDnZxJ5RG
	 CHY9R41yAdgnOtV2QAeNXMEvMhhApcd+LcEnKHA1NoZ3yxVXBddMJkrO7yQCdJ2ILWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajMP1d7r;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9469606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 22:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9469606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajMP1d7r
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39d7480d3so1160444e87.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 14:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855560; x=1797460360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
        b=ajMP1d7rWIOk6fhFUb9jGwyyFN96/Ne97y52CLLEez3MHv2g8JkGOYdE028TLhgdJC
         7fwp5MdhWagTlX5T2MwK+/wyMkFEgk5M1OWtrAbINrfEMv/2jbUbb6klePkr2Y8rO5LD
         k9EI9wCc25e+Plal7/VSXezpp6vry764YeiDlWw/xH7rqVJR2gcZJkRAfVyoVcfowogv
         kLeAGf6K3x3tKQL3CqrXG5kaM+kYuhf9At+cHdiGPD+RXHNTzhOlMyu+VaRk4xby+c8W
         DrdmdP55jIPEBTQzObXpbXiNjcXWTXJFV6TIQJpaskeV1WenNpmT2K8Yu5I+93jgD3DE
         mlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855560; x=1797460360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
        b=LA5n3/YB6i695bu8LX8klLLGBJTRuo/KOi6kTJLixuJjK3jaMwBcgK2k/u8l+prrOc
         dhYYf3RxeuUFtKXX7MrdqT5Nl8kANg8lYQp7G39UroSoHAtmmxMtbsYlUzg5jYpVpr57
         HhNrQVcF74pb46SY68P2jYKNiM4h0DjdXGA8poRNFAc42S3NeG/k9wlM42/8R8QaFcqY
         SXoCDso91vxigW7tgNqUHjYuzYPvn4JuD9BjY3+Tmyse4wj9sNmwkel6qDta9V5rv45t
         aOIUXxHhCJkPVi3+gF02HaVYsbFmQDNeTa3BpGn2Yva1bdDbQ2IDmUEvW+GlciqUsYCT
         WCjQ==
X-Forwarded-Encrypted: i=1; AL+hErFW4c+IAtFwAAYXearRITLgAqLqz55lxitzpBMRRBITmNh0VVJBs4Tac2DbVtfpvySKX9neXsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu2IK3t7PLzcZ9x0I5GLf2oeycdCRryp/udWo7K5hl/GOnFeLa
	QqsECmJqnIbi+PZuk0ukXdw73c3XQEdzN9ncvE+aIhPJ6Y+xkEes53s=
X-Gm-Gg: AZFdTZdwAFCjoA8A8lIgzaHVA267k8k47O9g4+g+IFyFV8S+DTi6fl+A9OYTOxj0pc7
	Vl/vK9Inx2imCv0Rho2xj/QlQ3io8B3ZM119K8KY3puupQ8zqzrA6HhD9vBRSxe1xdVrC0molRR
	7E2s92ED25Gq2LBGDv1v/V2zqTQlI7FT+tEV/GP6hps17vF3C4edqjRF4NVarVISoaYWP2vinlm
	NQu7hfhR6ysuzY3V+oNGAzNppDiupA22anCv5Shf3GNTmHX96+0BMVVaMv+VpYJca9wQ794YT+3
	+iP4ukgC1BDGVP7YNaAqNJv6kM+OUNDLhk78Qd6MS+mq8Tq+TtIBTYjp4zscETukuwBnqylASCP
	GPOo8oVW6iwMWSeiWBM2QpbyZdgH17eY68IU/mUPx8ZoCGkrxWzNpqNTJRqabJhgkW8jtw8BooD
	Abwb16JVF0ryH76OQzQawvlrBHPWN7ivqEjnVLIzA3twIvv+3KF/T3+mEOp+IVP7PRFmzQRXOjz
	lay5GsaZXEg+k5gsSKhg5MYpB5DV0Z5WZlf3BdBX3jjxbL0p8eLXMnuDE3nGcIJU+4A66sd49I8
	2X3f281pGiiVVj8vLYrEGjOEAmdzLM3u
X-Received: by 2002:a05:6512:2353:b0:5bf:e540:85e6 with SMTP id 2adb3069b0e04-5c3b4b5c8d6mr1048552e87.24.1796855559977;
        Wed, 09 Dec 2026 14:32:39 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:38 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:32:17 +0200
Subject: [PATCH net-next v4 1/2] dt-bindings: net: nfc: samsung,s3fwrn5:
 Add supply properties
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
Message-Id: <20261210-m52xq-nfc-netdev-v4-1-b757b24adcca@gmail.com>
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
In-Reply-To: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

The S3FWRN5 has several power supply pins: AVDD, DVDD, PLLVDD, PVDD,
TVDD and VBAT. On some boards, like the Samsung Galaxy M52 5G, the
PVDD supply is switched by a SoC GPIO, so it has to be powered before
the chip is enabled. Document all of the supplies, so that boards can
describe them and the regulators can be handed to the driver instead
of being kept always on.

Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
index 12baee457..280509dbd 100644
--- a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
+++ b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
@@ -34,6 +34,30 @@ properties:
     description:
       Output GPIO pin used to enter firmware mode and sleep/wakeup control
 
+  avdd-supply:
+    description:
+      Power supply of the AVDD pin
+
+  dvdd-supply:
+    description:
+      Power supply of the DVDD pin
+
+  pllvdd-supply:
+    description:
+      Power supply of the PLLVDD pin
+
+  pvdd-supply:
+    description:
+      Power supply of the PVDD pin
+
+  tvdd-supply:
+    description:
+      Power supply of the TVDD pin
+
+  vbat-supply:
+    description:
+      Power supply of the VBAT pin
+
   s3fwrn5,en-gpios:
     maxItems: 1
     deprecated: true
@@ -84,6 +108,7 @@ examples:
             wake-gpios = <&gpj0 2 GPIO_ACTIVE_HIGH>;
 
             clocks = <&rpmcc 20>;
+            pvdd-supply = <&nfc_pvdd>;
         };
     };
   # UART example on Raspberry Pi

-- 
2.53.0

