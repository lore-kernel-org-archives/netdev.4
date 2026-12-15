Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339665;
	b=rJxuJVukqjIfjt3t/eqZfZbcRoC1sAY0zmfR2S3UDRjj6pY/NKKw+tspxo7OeaAtasGY
	 y9j7vuB/ErTBcXO2KNMo2gLetVw/dQ06geyYp4zamjEP9dQdhW3IPjFrRnhfuvl/iYTzF
	 d+FZ8ynLbG+sT/R5pmonNCld9rd6OnFiGPs2jX5wo1PuCHFwzjQ+MJudvvTXQFKDYbb07
	 wQtWr22YnPn/qm+vSiSP94Lm+zUqFmhgEenIl/q7gdgzREwehpmrvTAAJaoz+OpTI5b8d
	 ESvlGLD61AGrAppyjPezMD2JdNWvb/sMc7/8jptvHbRRk9geA2Ue/CIuopAEdoTX4gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=oGOAAIcxBPVEyzn3VMzo7BzNzgs6h+l7BsR+Zh11FU8=;
	b=iJ/vDLkyuCjOfEqBnMdP9I+PkTxCCTD2k0ZRWakx6N8d/5JcuPNDVmd/fEvnuMtfT6Yy
	 l6om72GUYNauhy83+12Gbt2OCQt7CENptNZdrxnZzALXI/JAKOY6z54DOBEeTM1910a0a
	 xOL+82LpfjItmP1TL4q9tJZbF9n/bA+ARUXgmn20xYmKAH6whjj9L975OYLbCIHWnibY1
	 s7quowsnjg621aOtcnWKPbsGfBdPzJpOAlfbq7CvvP7eGCV9ofE7QWhGfKnzcoM6yOfDz
	 TVSHkg/CTj4RH3y01t5R+54QTZ37R4N++Pr1cd6alonB01OKrxSRbX2fjEdnwB6ccqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=OCQYtkJs;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C22F606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C22F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=OCQYtkJs
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso4661695e9.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797339662; x=1797944462; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oGOAAIcxBPVEyzn3VMzo7BzNzgs6h+l7BsR+Zh11FU8=;
        b=OCQYtkJsKBXWZT2NcXTE+Mm41TYNVL6iOb146sbLCdiwOC9uysB4zgP1zkttFEdXJH
         P8sttrmEECimLf3PeP1kifnFX2uz+B5fo+lQaxZF9AlD02PvZ+vzAmErWnBAZLVon2CP
         XtJoNyEcIUrRqAfu3dZ3pO7YC44m95HpcGYGWJhAE0K1HKIzClfxJ0gGFjkZyCsYib8t
         nYv20Fqhkf8f37iZcbVkFBIF+rcN9IS8niI1zQluhyu6mgEtD08eK53Q6ubNeUmHPJmb
         ZEkJ/pix2jx+CkFIKCzvIjf/LAfW6rzKiBzQkP2NKK4Awfdskm3FX29phuWBEZBsOPHK
         vcCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339662; x=1797944462;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGOAAIcxBPVEyzn3VMzo7BzNzgs6h+l7BsR+Zh11FU8=;
        b=YhTnNf9+ioo2H7JshPXgBP7bgKlbxk3LLpA1FhTAOSeCf36uDbSsgswXaOLGoMho2g
         1lGJZDkCv9pm1OTuqhaEh2/KiL9aRN+GP7qEbb+anDGcmnLME22v/iaB3ZPqK7oMaWqX
         2YMRHDvzTcxw5Vrei8+d2HZNbcCZN9kHXyYrsnuOR1CRiavha1uGrS8LhL2U5gucJji7
         7w+rghdanmjyZ/fVmECdYsZom+VDruLGfgCYSKb4Iam0UR3Pv+pxmCtyUGl2VlUX0J2L
         hlM02emAGXOcE3k3/2xtRr3A2wKdYhHqjrt8qE/um41y9bk6cwRa3GdeaNmvMrUQI5Kc
         dT4Q==
X-Forwarded-Encrypted: i=1; AL+hErEht7wdA2u97bolZPonJtxjLOJBBJyvLOZQefVb0a8113rKRPetez5/yUyrBDJxTia48z0kSCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFORUVkiwii6VUPbTTSompIorjXPaA7HIbquw9MQ62u04k3pj5w
	tALKVi9hZCKsw6USiY+p263T1DKfeSqFfZUMFRuk0rCIxkuZVqSwibpQsM4pFW/HaA==
X-Gm-Gg: AZFdTZd2axeDc2L1ymHxVbkD/crlh4awXaPT1BV/xhFQnzKSLoti7whWeQ4+vlIawy7
	9w3trmucvsYrITGWzSA9RKS0xvmwsPTrCI0+s9YpxY5r+bRXOiRg2nzmWlqc7kuTYkisPWJvAh8
	dEnmu3cvu7PwmxM+Y1xVRxavt3wtxQwC69rUifp1Ek/poK3ep9sve9kWrj/thZG6uXxcMxG5OBT
	tM6bEiVhlhhb3Az4egWtMiGTOSpAyV8T5QhEnhmi7XIeA4wVNZfyE+HRrIIcoGT/XlAdI9XUXwI
	B+H6955fRuqt4mHR73O8OV9EqCcQFcYMbcoohx5wjciVUaH5/tdRfLg9vFHuaI5pgCt+E8BU/No
	HgnDiER0vgXXO4cH9JfnmNmuKKvVKLWPKKVJ8PB2t3XasP/4NMymOuWhPcP8GB6JllFtV2zm5zR
	1uXDYrIYZ3i8PTKsmCCudPFS8+JNGJ/pX8nSLnDkCT8DdniWWq7XyM0ZZgTntKuH8A9lOFvNQnO
	4PVyvWGgET55nl0rFbk4ZCONfnkhkpA1lTGGl0z6DeUEx1A+79VXyHg5cVa2+BxQG6mxjpPO21m
	jfzXzwXuEdzidsAQbZRiXGzksHkya5Zbjlo=
X-Received: by 2002:a05:600c:638d:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bd8c1bfa5emr36986915e9.24.1797339662243;
        Tue, 15 Dec 2026 05:01:02 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm51276425e9.1.2026.12.15.05.01.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:01:01 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 14:00:59 +0100
Message-Id: <DNLBQGVS6LZT.2LRN8A8RRKJE7@9elements.com>
Subject: Re: [PATCH net-next v2 2/5] reset: simple: add HPE GXP support
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261210-umac-v2-2-a046cb62323c@9elements.com>
 <179729471845.3136.9703786091899524899@kernel.org>
In-Reply-To: <179729471845.3136.9703786091899524899@kernel.org>

On Tue Dec 15, 2026 at 1:31 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The patch adds `ARCH_HPE_GXP` to the `default` line of
>   `RESET_SIMPLE` in drivers/reset/Kconfig (line 300).
>
> --
>
> reset: simple: add HPE GXP support
>
> This commit reuses the reset-simple driver for the HPE GXP reset
> controller, which the GXP SoCs use to reset the UMAC controller. It adds
> the hpe,gxp-reset compatible to reset_simple_dt_ids[] and adds
> ARCH_HPE_GXP to the RESET_SIMPLE default line.
>
>> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
>> index eda9c698a95f3..fb20f52451fec 100644
>> --- a/drivers/reset/Kconfig
>> +++ b/drivers/reset/Kconfig
>> @@ -297,7 +297,7 @@ config RESET_SCMI
>> =20
>>  config RESET_SIMPLE
>>  	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
>> -	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || =
ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI ||=
 ARC
>> +	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || =
ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) =
|| ARCH_SUNXI || ARC
>
> [Severity: Low]
> If ARCH_HPE_GXP is the only platform in the config, does this new default
> have any effect with only this patch applied?
>
> RESET_SIMPLE is inside the "if RESET_CONTROLLER" block, and
> RESET_CONTROLLER only defaults on when the architecture selects
> ARCH_HAS_RESET_CONTROLLER:
>
> drivers/reset/Kconfig:
>     menuconfig RESET_CONTROLLER
>     	bool "Reset Controller Support"
>     	default y if ARCH_HAS_RESET_CONTROLLER
>     ...
>     if RESET_CONTROLLER
>
> ARCH_HPE_GXP does not select ARCH_HAS_RESET_CONTROLLER or
> RESET_CONTROLLER:
>
> arch/arm/Kconfig.platforms:
>     config ARCH_HPE_GXP
>     	bool "HPE GXP SoC"
>     	depends on ARCH_MULTI_V7
>     	select ARM_VIC
>     	select GENERIC_IRQ_CHIP
>     	select CLKSRC_MMIO
>
> So on a GXP-only config, the RESET_SIMPLE default is never evaluated, and
> reset-simple is not built.
>
> The later patch in this series, "net: ethernet: add HPE GXP UMAC driver",
> appears to fix this. It adds GXP_UMAC with "select RESET_CONTROLLER".
> Once UMAC is enabled, the "if RESET_CONTROLLER" block becomes visible and
> this default turns on. The case that is still not covered is a GXP config
> without UMAC, and nothing in that config uses the reset controller.
> ARCH_ASPEED on the same default line already works the same way.

The above paragraph already answers the concern.

>
> Would it make sense to have ARCH_HPE_GXP select ARCH_HAS_RESET_CONTROLLER=
,
> so this default works with this patch alone?
>
> [ ... ]
