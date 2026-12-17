Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528248;
	b=kH3qEh8kPjwelDzssD1qL0/wwj7TnEY6S7I18BeNZZ0h6/YD1cVV0RgY+2guhU6MK+rF
	 u8Od2waOZq9rydleUGcPMT0qavUN81Nw9qjpvJ5LwkkfvyZgE08tTouKBGjIWVL5CovlR
	 8XCNdebYABSG4aJXeZ+yVklhfDsYd060MkiLwkgkGDTGU3ybG4Ue6DaWGOyrUjkobgJYP
	 z9BKlP3J2mOVdqqhbhDlx6wDtufoKYyBnwyFdMnZlkaJumC5zSn3nFaWo6tedoDum2v0b
	 pR8MiRE+AZ+dplLvBZ5yYP7Oyh4Nh2RnEb/HH2fV3on6VxC4Sh22a7j6aHlashurs/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0sgdjBcT+EqupV2bUwwNYOfC/vuMDTwwmj4o2nytR2E=;
	b=m0TOMAGxVF2NmXyuoai8Jwjm8604CRh2ME2vdDw/WpsEkWRTHnEy1NdK1aFsuePg9IOy
	 1z97yPJrhJzTmJUof/NZZ1m6g2aeWASQGPQSkCcVa3tx2AToiWG8Win2z74tinKk3qh9l
	 /m9+ARrSYznu/wXwkR7k28MwCw9zE10WiOBJNKtkH3MSGmSQHfaa63Gh2BEYcOJKAzVRC
	 PvQta31pKdNPOBDKZ2fXldZMeNfmDp6VoNuiwcZk5lX1qnRbZNdmvvGgJkj4veK4t9BCz
	 5pSvrAsavdtGyLGj16sdePkdqV2d37uzui2NsMFbGn7V9NzlRCxCIqjCYO5QoJkeg+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=L6gIvCA4;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58B1606A33F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D58B1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=L6gIvCA4
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd999df950so8274235e9.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528245; x=1798133045; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0sgdjBcT+EqupV2bUwwNYOfC/vuMDTwwmj4o2nytR2E=;
        b=L6gIvCA4XhCDTGuMB2k71pxepcBGY6I5k+0FumIh5hFiHQQ3xYLH2yDjU7Q5R16JZZ
         hEK2qjFnrHvq7XOdC2NSzEHBr+SaG508IzlMgtmxIRJDWgm4RqDJ1YXeOCyCE4BzWw1/
         CKJqxnUyPO+avHFJJsRi5bYv/BYMGrEbQyuZa9FVw1HXWpnQnwjDSfOrSynUctq1FCHn
         /RZyzLJJUfDKOvZYY4dyhKng6sRPasKzP4c0ruIJY96MRa1jk7Qc/zE+gqSj3Ea/aho5
         Q2edcw3YRkJUT2ZQgpUZD4BeGW3yAFJEW4UNQ04sC4LFfSbe7JL7v8Ilda72sSHifCi7
         j2wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528245; x=1798133045;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sgdjBcT+EqupV2bUwwNYOfC/vuMDTwwmj4o2nytR2E=;
        b=oXUVtLWj8HHd6NmpCfzx8PyeeH5gASJ5MncBznOqWSb4UdXAYaKnqsyu9NVxRoRGeR
         Q/CkaDt3gv7I1GonKnQ51YRteyVHvnbx5oSRlrylTeWI9vw6r3kNQYbMObkWtC1J3S+Z
         bCY0cy4QQqY8qUr9RliAXwwp68jN1/oS4aN9o0odyI9WfXlxUpJP0XxUC4A/bTdvMuvL
         7ykKJTyhf++OX90S3D8RDrDCATJUJ35+eBHeNiowMM5y22tC1T0aPP/hIcN1ExEz34O1
         hWljBbphfSbi5shR/H57ln+7h/QUrbn5m2WVVvhiAPGsnupagUfIK8GMACCyXGUUQ0e5
         gv4A==
X-Forwarded-Encrypted: i=1; AL+hErFR1VXJ4cZkPSdMbTnYFss2xdCoTb0mrHR3rdcx08fl3u5xnmNTdWpPmdrBVc+74ri/3ZEkHPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu9ZZFidbeYxnmuWjqjFU2j8tj/6TlOBxG/FK3N4N+RSBUlSxp
	lu8y2O8KFOjUu32wKZXy1z/AlVGrv7IhCYXbvyIh2PFnQ+Xv9TI66oFhHXl7DS21IQ==
X-Gm-Gg: AZFdTZdO4mNkoR3Zh/RLC73WFNJfB+D8puqVZRshV6y7Lmx72VxCLprHj7m/mojBX85
	WiCi+l90WRrd2ZZAk1FF5QKwMCvwvdNtbftCkGTklnm033M1gPXyIJNB5IdTtqdVVYeez2G1XBB
	D/gbORbI3nbfFYlp0nxT1uIDk9SNVNOSYEkt9vdzkt54w/jry0aR8+y5lPQiBCl45Xj0kmMj3Hq
	O0APuUzG23dJmtm5IewUq+hNDIP96br7ow/h8NmVGaXY15AgDfqnllDLOrFXFviYNoAbb4EfEJO
	r4kduavnJZ/JdFdz9GQUvdZqGhqkDWQF8frueMx68NWMD1XG9jrFTgTVcCjTglHI/3DlTIpEO6Y
	qiuIRKXKGxdKOlG7FEtDS3c3YEuagkYGX8PG23sx6CZzHSWlN8BWCroIiB1/5tIuJR+zk/jOaCV
	p7S149qg/tthyL/zj2qT9c0Iu+/DKQIDjLUSsuhR7Ee+Yad5/Hnf3fTyb7FtJoIOCuATM5lbB+a
	mHkXdUMSvZZmx3HhsmOZ03iVSGHExedr6CjbXeM/eLx1mVrEVqMvoEWkBtvm3WCVxlFQuD4aK3R
	72XfHMIf2JQ0qRU+6NxZIHT+D40gpZu2V/ge1ytCK8fzPCjcvrhwc9FcLiBq
X-Received: by 2002:a05:600c:3f14:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bd9e0ec4a3mr50956305e9.34.1797528245265;
        Thu, 17 Dec 2026 09:24:05 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:05 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:37 +0100
Subject: [PATCH net-next v4 2/6] reset: simple: add HPE GXP support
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
Message-Id: <20261217-umac-v4-2-5b09ed224277@9elements.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=AUvyXBcZ8lTnQTKZZ0Cuj+br0zAke3frg/4LHAHs/kU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqmOY/oamF47u/VluKzm8jfJAUWXQoWf1BzV
 xK3hMEkbEGJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQapgAKCRBimpLMgN6T
 y6i7D/wKQeMbG9Mq+nZi55EatxbeBLDu+58iboBh174SJ9vycIvj7fQ2RUJxtULW8pPisQTegRg
 Mhm3EBcXBa3TWCNfMKgex5Bk+HpnxPmSSSoacJJvVrEK2Qj1OXBcee169L8uBO1D1uvU/abWnPA
 /BdKSxlVZpOEEOA0GqKUUNpDDM/jkO8LnQ4RgYVgN6p+5phqJINcIkjTvmuOKIXdYhl9v6LNYos
 Cn+siOB7NwGfhuyP2AjeJ048f3wLkSm17JEBn3p0Sbhxcf7tUR3xsl9jTi1o1M7zCnt0FLxEoej
 rB7uZNfhzAoyCicx0YMGdRGu4AleZnbYYi84vF+zSDlSSHYP3GT0tps2huxRD4s6hmuCy7DuVMk
 o9dl7mcGAB7O+d+9HrGeLyC/jaEgFddSoBN3Ob9P//vaxY34fgc+uFSqDeohAba2Lj2ER2wWSN1
 l5s35WJNnLUaIUVvliDhp9l+s+8RAuL7gViwQe72hpoUXPGYw8gCxP9EkVSYx5pMg7CgJnY5TBJ
 wScstr/l/cayVxYwXVXLMj9Mk6YhxtCcRZw+OQf8WSxxHR8HEMkMxFi5CCMa1NXy3fq/43gcUTi
 5oJsge+c0VssNIJWk8kyVBkUTtR42ATXvupMpI8Uqt9jCpxAKiggOG8WP1G441A1lkx0zC5HJIJ
 LeIrXq0VS/a0jTw==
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
2.56.1

