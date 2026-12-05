Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511137;
	b=ye/3cD1df8Q+Y45EkwDj0mh/FOO9TxFKV7bGtuXQgn4DHeTQnoCufN/W1Hyx/CrjXYcc
	 /hHxjI7yYQWY/pokFHLhE190eOSAGfEU7bzFpEPubTjPDJV0c0X78wCsOhhz8dkzUXUJn
	 dERVhZ2nvX/ftEQ2ouU4qgUzI1pt5ZXK7BxlMGj1TUhHjzc4J7xTJhYeCt1tcQaoU+O5x
	 z0rUkGmgA3wnCyb4NElUmpMDCHqxcMfJCj5H/16/e7nUKf3ieTC9D1wB7SqIJSo1oYeKs
	 sngyHiTieUZPRt4+FiTIkNJTcgoieb/4piLejAkxS/e1GP7D7FoexfxhkD51gfq3NQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
	b=Ur1jl2c7KcQk2YGGvvjE6fisv+hDA+4Uwwlan9aQbTb33iZ6Er8IKltNpZ4MW/jyceTa
	 tK31sVGYA3MH2MuOfVs30OSwawpsmz+xwKmrpfKxDApO+1KOaQVIkQkeYx651xH7Dwlmf
	 GpZsIYu93E91PdYvHNsoGItWmt9rIsttqv7lQuqClHMfps7NrGpU8n9lZ9U18SRCMpGri
	 HSt0Umbi6xbVbvxZElvCbpepEehGCoV9i0r19dgJP2jiV4LZnChlXgEaEXXhywbreJJm6
	 syjkNrQT8Le9oYmNbXAM+8I/zUdqe1TA7q9riD2pkRRybOG3p0gJNk4ZULxkFfeKYDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="KdQ9Rr/z";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF980606A336
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 22:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF980606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KdQ9Rr/z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so21531445e9.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 14:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796511135; x=1797115935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=KdQ9Rr/zWqYNgwTlYp7mTIKsq5Skn/8gHajlr+2IsER8O96bvECePU64cXKU24E2AF
         YrqrMl50/Dr5ySTivIR9thCx8o5tU+qbtO2q+IQnfbONsW7uh0JJGUDBmHM3VI/U2w5s
         OHbj7CQoKdLZWYnj7Fc2/+jekMnvsChqANSL+PRW6+/O/iEVYOtkSj1sS0V2yVuvNnVR
         Gm2ayY/4+N3c9De9TdupeI69KDWROoirdXjGp3+IZqLhPw/6jXH+z3NI/Gmo6QGfczb8
         iB8ddmLym0FDadwOBAGqYhYyiTPfqVfxUbxZZ3i5NRRLkiqwpKpZr8IqxNW6I+uIqIhT
         Rahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511135; x=1797115935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=ojUwoB4k5m/M/2//awRay0Xe7gBCO1arAS6XvH/7bl6dGvQM9rfW2ZYjEg4lFz97dR
         wify8D6qRQdiQnY+QcBBgk138m+9bjpdA/YhzA/xCHJiuxqIgpxg8zV8oN9KFJLoKv45
         gKrrofMI8eNJYfgImDEd03xzb6rnoMOocpmbqAQqUvId6W9CG2lpaIaxFCEmXly53d4w
         aAq3kciU9OSu7R5JJlv/muAp9kIbq0sHCLm3thf7hZ4hkFL/+CzNj1Yz5i7w5wWzdphr
         fULg/YJmwgmz0v/jRKnvswoAKz2uBZbqgDeZrSpGlguLrF7VXhTsLCxlTThYEToO/LtB
         TsTg==
X-Forwarded-Encrypted: i=1; AL+hErFoXXadUddSr9gOutW3oRlPoizVgNb5DjXO6SlAaLtREQlmQ0l7hd6o1rxiWbpMrJWqr2DduH4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RaJyWpVO+EG9d2EtOigz07uxR79pNtVO92ri2MAd+Bcy/IuSw
	zebKmH7RkMwhuxQJ+lGo2IGp4cdTFanvkxA3qrY7HgQTuY3QtExAKXJcShdI1HQXdQ==
X-Gm-Gg: AZFdTZcMJczG4RiMYJ6VsZUuAxZc44O5lFtHNGWBGipuRUQfltZjnvRAC/gvjrsXYec
	Q/p6IyqKVzRdHlOePhFpeXcbtMkLyvAZ3uyQM/BYJA929/ugM9ad/I0jWZuqLzSstABMWEM11wQ
	/N/6m2bQYCeW/gH/LiQILL6U1aSI5/y+Dh6h4laSkwlcpbCA80kVfJSG7zqAE+/4mgEdIHRwIrn
	T1Ztr7VC3wkI5c4fnEj6gE0sjcn143XPCWvItf+1TfdoTjOgfuMuJ7iP2F7ilMMrRZ8C3hc8/ZV
	oxbV+UXkI3CuvUFzUleX5wzXmM4zCd1MK7wa+K2rYVFG6uM1TxuT82dtS3Hoz/h4aq5G9TOlFk7
	kA7SoTJEhLLFLuerm1iWhjgeLYrsw1sKPgUxu0vzZ1uOF4HHrADZZujjCw3WFGeCF4mgMqCXV1H
	VRP9tKNlMxAe0ofERue9YuBisuWqSmNgmFvR6XurYnf7mLPT49i4zAzStyHfcSLPYr5AAnkQA+m
	zZDdOydLcukid6k6v52A92YnA/HRTkeyW+SnUqJGy9KObgMyiWqJ28M3tdO5dwJR9kntIbxF819
	X3wCeMPWhW++n11I0RY2GT2ANgPS+xIFlqhKAoRH3ClMQiVULkh1usWMrnBltVTcY5PTJ2H3
X-Received: by 2002:a05:600c:8b42:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bbeb8acb65mr118782685e9.16.1796511135300;
        Sat, 05 Dec 2026 14:52:15 -0800 (PST)
Received: from [127.0.0.2] (5073F89B.static.ziggozakelijk.nl. [80.115.248.155])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm163082845e9.2.2026.12.05.14.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:52:14 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Sat, 05 Dec 2026 23:51:39 +0100
Subject: [PATCH net-next 2/5] reset: simple: add HPE GXP support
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
Message-Id: <20261205-umac-v1-2-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
In-Reply-To: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=z+ipZzwI9Nb+alHlXPhhVdFpEyagvOXgw2vRpkMTCaA=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrFJWXVLNY8W9cTm4GHob/zqTv5efmKFlTAGF9U
 eXNfkyiwwKJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxSVlwAKCRBimpLMgN6T
 y5CUD/9exWPCWdtIea0CxLjgKG4nmFNxGeV1+DkPkiFMiTP8dGPrOyMhSUUiO7AM65aIUtulPz8
 I07VqpkcEBAeSCz43yziHezj47zI5JVfgPMqi6619OiBHKoXjZcG8VSgzWHjKD6CR8MI5MnsI5R
 BCi1tD2UxoEIiiJIb9Q2XcBmlEIyPYn3gqUjWLfKiJvacb+33xdrZEqnMRW/OedlWAD+c4xwXHI
 VZBa0mR1UFG3CZTsy9kbS5Z+clIw61063GEvK08NzDSZe/wtCRXsedg50MVoboUtNNPuvFD+PYY
 yrFVVZgI1/slNE5JERLz22KPu/6i7fYJT1qSnTLiUVRzYs4HEqkd8A9ZmvuvdvCtEhe+a7l4ecM
 0a8XQJu5cImBgQcU1x4HzZ9sYcgCZFG48xV92umAHwKBSckK8HSubY1wgqa/yC15diVT86YNa/y
 gBOtBK/L+/jXPD/Z0quTNMVc7ORJiu0cUeScAeAsSr9H89o8kMztAHJotqcAtMMHqSafnxF8hg/
 ekk4XFv/Ds5vtP14Fmulg0xAWgegOZRYVwlMrLyoKaauOIlmGl4pnQxNcinKWhNhXN2REeC3soi
 SshCw+QB+v39Nou2hT7iKf2O1HjdacF94Bcuzl/thBjC+4Kgf4pl+gvR/tOg6oqjeFt6xw0HDZh
 sCWxq3lcMQ5HXaQ==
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

