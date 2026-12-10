Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942259;
	b=HCgiHGpJiNkFo5yDIFAo1PifqA8zsbZ55kU1TSrxaqrUDnpwe4yym5tQIizfKWvfayG9
	 XeRC5F1Yh7upL76zxbttEzyQHaX35gG9XmKAOo+oXr8WKjd2vU6Bu+9K7I8cRSETdDuf/
	 ST+i757qQv1gRNDgbNXoc/khS8s35uoB3y4fscek/7+05QRn1SsfujWnOV28oaKS6hIye
	 vvULX7fN/cYuAJKevNGlsBSVa7Rmn0LeQnB2C0Qay5GEKsW8MRaMRPXUYKRSjMALkXcmJ
	 n7BtJguUXBrkmEP+jRE8aMsXJdMunvbLitpkpt5JMl9oHgp3hfjhOFycnGDDqp9ieoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
	b=koJhEqjdBWlYjWnAWVh9jaAz8kefaAFjqO/QxvxX8Y/mETPUUtlAwAjY8h/H6jJJfVQB
	 BzUUJ9P2uTiLc4vUhvH2CIhMLgmBvTDLME2ObG6wjly/FFUN9AP+5Lo7fYG+X1aPHrBNZ
	 MkFLsLOLxVYodL5msvBvMHQkAmSJUspyWnZiR7chj4yLOenMCVKiCejaMqKn5QsgNR30M
	 gNPkd6TvgmEjghp9bQ0WCTe1+ngB/zaiWXhWgjsYE7mW49HMs0o/TSzpfj92bKS7pL7Va
	 EIGyd4AyKOYV3TzuDEn1WI0wAyXk0Na4dkQ8lriKyHBKhDqv95s43xXL6NyhhpcYPKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KSGpx194;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D191606A689
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D191606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KSGpx194
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so136122f8f.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942258; x=1797547058; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=KSGpx194VaXIPgU/WQS5JMgSe5RJRtS0TnmYcasQXO3xZb2Z4vNNCYtUK3lCrnzkTn
         j6gp+oNpPNlDnWOi63CS/c3fuvq1F/vHgBp5FOY/WbVQVjLyRuaCvoHtmOjjpvmIkF63
         maG8PfjoPUzgYcuuYsekbm8qjNk02xaJL3PQmA2kfmI3GFTJ2PnflI1HZ2HhgjsCLiP0
         U7cM43/NFSQCR00ZUB0af57z47F3/7mydti2z+MGdXmkPlgiyeDpOJu0BFUQBLKjgHOU
         F2/Pn9/vU4S6FrsnOXwDdMIC5JIbkr5g+SkbMb7HobFZQjCl7qUSwYBf/jWpHyHu9Qk+
         vgCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942258; x=1797547058;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=VjPvMQioPukCQ6pGJe7Dk4DveXG510cXUH2bHSh2yJ2IRaX3KHT5wwi3SNFBwoANOW
         B5KzH5G78qap0LwXCEUkh2oAn7aTZNVZTLQo1hXN5PFaY3x+9HdpienxSh6/KaQoRF6x
         lnfEAvvVIv2xISCpUzr0CmoZ/lip5mL4uT9GOrA66NcRYKkr5y5+D5hdAl5DTsi7R6JZ
         SiZ1HEZrYGYtq7sYu32ok1s56P3SrdzJm1A6w+ifX1o/G/PqSGzB1MVT1v2QLxxqfZ1t
         HaU+/WfREbi1ArDxsaI/aCteh/84Eah9hHPnWaD9huV6mC73WJFmoFTohrs2eqnb0C1K
         WuIw==
X-Forwarded-Encrypted: i=1; AL+hErH5cimB7VCG8LRD3CQU8L63JAUrx88QIveZWp01UCShRwsgAYDnh/nFbhYemaK7h8IX1IIp7q4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6Ea5TvyUmnjHmeTgehOuKI07a2g2lCFA68k4WXaZB1fIVkV5S
	1w5ibxXuufUdMwJislOt09iFcB07y18EDyFsgXooj1bfcwg2zCc2uVF0iLYFc8IkfVcouHwmKyD
	uDsnJVw==
X-Gm-Gg: AZFdTZcDym+n9reIjgu0zgIeAMJsIK9/cxLwI83WWb4dDSYOdzRZhPLvEnbgEbO7cyo
	/rn4NEur1OM/Twmg+nLrQacK42Raqq5/NDkF9+ta3yjMlqPowwXeZ6Qv1M75ZjxjDtE7G9jRNhm
	Vb9FsWzs4J7F91TuxzkVe6zvcrBveLwY6yuwXwoxB4Mfd3QaUbxm+jeN7PyGXHaq0d+VCwHjTOo
	0E7OVbr+I/J0+wriQovFPv4BeH8fBxMP8Kj8ttacMJNrL7aQnMZiEKXFcseaDayWqS/zU0jf/gu
	PIeHV15iCoFqCuNq1GTm/UDp2QkFxFTjDZxy3VBM4VpEtOMQsZmyDDiVYM8b7zR+9qlTGHC3sNX
	w/yK8BeJSBmvYWSLi+w+TFeFY3rziQGCWoUZu/KDPwIzRhFwZd2JuZw1e//eFlOusBsiyh/DZ4o
	Jp4+r8jnXPG8qsKIhu2IjFuI0hM+ySdHLeFcFrHJJPdGLOMpZqqCpz9f9SGT1mqzh8SYG34IXDz
	aH76tVL1wn6x/nA7IFoLWfHcAJrvLkXnw7lHQAco/E8Y2cqOua8TBs/uFqv+yrUxxXXKnd1VFNr
	ciYEBnvwJW1zkokVGUwEn3Ule97PfKUItSWi2KA=
X-Received: by 2002:a05:6000:4412:b0:4aa:5396:a7bc with SMTP id ffacd0b85a97d-4e33db0e440mr702392f8f.40.1796942257885;
        Thu, 10 Dec 2026 14:37:37 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:37 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 10 Dec 2026 23:36:18 +0100
Subject: [PATCH net-next v2 2/5] reset: simple: add HPE GXP support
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
Message-Id: <20261210-umac-v2-2-a046cb62323c@9elements.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=z+ipZzwI9Nb+alHlXPhhVdFpEyagvOXgw2vRpkMTCaA=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymlXsH9UNvzr9Wt5qDdgMLTuMo1sgC7F4lFU
 9Tbb7DoePSJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxsppQAKCRBimpLMgN6T
 y4z1D/4qzvL+nZhG4CbhG4Hrnb2mSIQky1qogwscjbxsycpS+Bo3+irqPM+FNE4JoA/Y8RNuB5h
 5AnFzfXEFCbqFqZG85ErMk1SF0DVMeQhXL21EgFUoNFmBwnz9m3GbmJxpZXW5duXc4GqatJkHqc
 2YHmCI57DRCMMaHipn9yR4w4EdZwAGXj6ReT78ZR0WEypH15QcZqgAWwdwoV3vwkuFwstFV0vGB
 NwFU5i+RPJ3ettbjV3QBbPza6La7P8Dg1uoinUWe9Ge44DnkNaDOazObz/1gTbYpU2stAeLdy5p
 KW08TE8B24Grri+HeFujh++9yreyJU1IeDr0J5gMhoYNG5QVE/0NFtmoJPwr6F/4VH+a9Duk6cX
 zB/shHRm6PYJ2JhQDPlyexRA/BJq9zTHHlCh5y4a8R8gN/VayZj4oLPmkBYnw9vLtkNEJD7p7ag
 7H4CSIbpeyQMegcTGp33CZc+vh+xhtE5cY1yBoCXrthljT0vOAXuocGU5b/4pLn66dl4eY7sBUP
 rljXbQHIqT0baCwOmFkNBi07TBy/xQqoKU6N2dkNBMKj9cDwSrzbXWdDdlN2BygiQSFCSeCtuW9
 gNWRw4fvC/cj02PWrALolNkwtPZ0XO1C6BwMb1lc6Tbap3apoprXq9c7NBaWvnxX72qZBKpvxDA
 /Eg8D3zVJjUAJTA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Reuse reset-simple driver for the HPE GXP reset controller.
It is used on the GXP SoCs for the UMAC controller resetting.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 drivers/reset/Kconfig        | 3 ++-
 drivers/reset/reset-simple.c | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c698a95f..fb20f52451fe 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -297,7 +297,7 @@ config RESET_SCMI
 
 config RESET_SIMPLE
 	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
-	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
+	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
 	depends on HAS_IOMEM
 	help
 	  This enables a simple reset controller driver for reset lines that
@@ -313,6 +313,7 @@ config RESET_SIMPLE
 	   - Allwinner SoCs
 	   - SiFive FU740 SoCs
 	   - Sophgo SoCs
+	   - HPE GXP SoCs
 
 config RESET_SKY1
 	bool "Cix Sky1 reset controller"
diff --git a/drivers/reset/reset-simple.c b/drivers/reset/reset-simple.c
index 85e3ac55cccf..d1d4c471b181 100644
--- a/drivers/reset/reset-simple.c
+++ b/drivers/reset/reset-simple.c
@@ -155,6 +155,7 @@ static const struct of_device_id reset_simple_dt_ids[] = {
 		.data = &reset_simple_active_low },
 	{ .compatible = "sophgo,sg2042-reset",
 		.data = &reset_simple_active_low },
+	{ .compatible = "hpe,gxp-reset" },
 	{ /* sentinel */ },
 };
 

-- 
2.56.0

