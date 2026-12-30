Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798627091;
	b=sFePiCQFccYkaBffs2pJ7KAMzvDFVhcn82/yuLOoIC3uvNng/9YDwijOAqTfpZyz9RrS
	 i/8rrOQQYY+a3tJ1QaNA1LvsXYq1mHTkr715iK1Yd6uXQ4Vbnx2UXWaucrgsv75X1ok6l
	 dXCKlwWhXPPre7vGo8uZu4Hid0L6oJjZI1jmJI7VpcEHiF6/Kw4wadLGtd9NBQjMNZoz6
	 ZoSD+3HXG1upj9PVjLKxMSAWI7ov2Yeo+HkE3f/Xw02xOCchtwviRrk1BxQGRLcrCMxfE
	 +/74M3SOAjp4LWhTdZ8IezcfScixdJz4CyJQxt/5mmhnKMoCZz+v7Xny2LJD17Kd+ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uaMGGBMCeLMZ5wk1GK+j9bksbefPXbAjF4aDoy7YBWQ=;
	b=GAIO0jRXfRj4P/BCR0VctzSx4A3t6XfYDDbf2oKZ8gUKV0YskvetEPZmqR058Mm9JyQn
	 EFcjcutdWZ5jfrXsg1IrqLz/15ZIyF/axwyF6uV2FYUcpmTjpn5VYehZCU8H2rXdGrWdv
	 5HuvOwenGiME1FyAyusGXlBxZiGXHTJ9O7Wi4mvAHf4GVYuFK9tSxH4muGOPBqZnvBSgK
	 5Y9LJ6Fla0AJ+aLrzYB0SrPS12+JorAx9pma2bfEZ688R4VwkTPApBwayKgVjbSv6Zqyc
	 HiFJxACFs9/qMugpNcTG42MLJHDsEZigRC2303SKTFlLm9Hzo4a5iNsl67xas6iwntg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sC7yfP6Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E5B606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sC7yfP6Z
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56b64846dbso1267804066b.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:38:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798627089; cv=none;
        d=google.com; s=arc-20260327;
        b=HBdoT3Rqrfjy7hA5L7hQCAwY0Todme1p+f7LO9MiwTt1hKFNPHkzhe8vKgrZtgTaIt
         AHk6P393GLc44VzpmUk9cVfwwHnJwh7IultUUcSAa2e6EM8LrzJUlMJ4E5lX4KyHWx8E
         2IInbCiYnbK1Jr5ZyPLKVyWH7GPZ+W2hKfLKIX76Gd952vwD8yErgIJfL/1ymn5B1wEj
         Yq0BVk6Irka4R8qBPMV25VLm6S1iLJSmq5rJbZpyv8vH3xLIw6NuHcvn6fiB3RWnM4Lw
         6TqsJmsP7MSYh8gw5k+p93n+sxTPEcpW/pFd4N2Mp1yOHSgGkjEW2Mc5av64DVAjr9gd
         2qNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uaMGGBMCeLMZ5wk1GK+j9bksbefPXbAjF4aDoy7YBWQ=;
        fh=VTpG9fZ2gN3kytdNdc2q9X90MgGuZKXlT76kGNOl/QU=;
        b=XukeMCRzJ/Ujyp8/EWbCCQ5yS4BIa41O7XXtjIq2mhJjJMapIDZ+q8plyFtmXaTZCj
         5eFL4zqEEOYbHVnf0yNILymZPKdjXha6ePTXGbersgXmzbsyIXbQvSE/EJuhkJuiqINO
         6fonxnDaVZcTd0qTSeEiRicrEsQBEbApQk4BNADxdRkR+cD6Vb2gYkcw4REyx3uMVExs
         KPYfls0hhmEWcPOOxusRjGNz3FOX1wnceu0bMH+0/SkYn71fMlw903aYVV2iAu2iKOp3
         8LlYVmJDjiIjHXWWhT0yL70YvsI2nrTrWryjTuMC6tmGkEkm+f16+jpkGRBuy+yG8Tue
         vIHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627089; x=1799231889; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uaMGGBMCeLMZ5wk1GK+j9bksbefPXbAjF4aDoy7YBWQ=;
        b=sC7yfP6Z3iM/PE8JQFJ4wlhUqefUPualojOi75j6tt0fZrBCHnTxKKBU5kPXoObWO3
         bjI+Tybuy87cF8naiDgNQbScFsl7n5Rn9u1aeE1iGJ/9RiJbCrI08eGHKtauXiwSKFRM
         lveFp7KuOgwpRu7tghnDc7lBhzQEmY/LO7zr84Tp50zJ8/Itd2CBv041lOkDVMWi2WFB
         bh0KPtEZn60xmibgbop7mc1yG2OXMKOnCLirCB1Q+Pghh15wDYF/SY4D0+nh5PUtEejm
         8Mbr0EwGfmmzWeQlifuFHFFn21JGxusP5NvOsTAdci41xUFC6FmnF/7c3mV51csSZXM1
         pJiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627089; x=1799231889;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uaMGGBMCeLMZ5wk1GK+j9bksbefPXbAjF4aDoy7YBWQ=;
        b=vUwoJsXuvLAH10UJ9onnnJ+VAhhc8sv9tBbOrxFlHOshkuowHW4AAxgQUtxFS4q9hP
         HTkSWqH5qTjksL916w33e/n16YpNla275Yfz3FvENU0XLietoZvAcjRoXe82c81LXMJO
         gSsd/cz7t5O2LzImaS1ZNxIZ593BVy7FwFkxfTNWR0AdAMWkogQ76AL5DLaVZ1Wm4t8i
         Ipnlo4Yug7eAX5uwkjRE0gK0+ZzUFe/jOcmyJsA5iz89ENVrL9qley2lKtBOVIl/69Di
         886Gnq8wLEyYFUmcUjkvuwQNPuVPc/LmjT8kdaphvEJnAuFiyl1DImLKxF+AC/nWBRib
         KEzA==
X-Forwarded-Encrypted: i=1; AL+hErHKZ41YeC2R5Gbo6bthqjNdoxbWie8bd50Z4tx18zB+9QQ4U1kF3ismn/P9C5jFbtL6CCg49mM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI/oI+cmidjoLaRlvkg3+Dux4D3Gq1HDbeGkInaiFSIKP+a0yJ
	bWmp6sPUogFiRFkaK5J4FfuhDTZ3csGPUxtw6ee0nYLEHPI87Hig3yQERpWCW6jwf6/VkSscsTS
	a5n9CVAliOysvucqT50+LBZ6+Cw5DcPw=
X-Gm-Gg: AZFdTZe6iUqfBQpO/bxsWACsqM4Bb0xEPFm/XyaSMWOvmV2ulPmMn3xhK9kjKdKAxrY
	V2zTKTeXhfj+SMxzq1iNxmq6mAdRUcuwnXcAmwSa75RGjNkhrAO8mkFZtfDy0HIlP2U55RbmxqK
	SGl9LZykkvVn01RKKgyjCMhYIr4wAhYmc8oXxXfiknKJgc/TQ6xZztsJXqaLObs3IMU1pWAvYdx
	qKfL3KkVTR2ahkS5Jvux48JY3PMzPORuPvyZ60q5I2/XyXW/eNzzhF2XdDTuSYgOgVNd4nWuqRJ
	es59SaubTCYJumeWUq+bKtNjvfFSJY01tFgpatl2KoJw0c6MbkSJ8mbvdR/F5l0jsL472bZ+JW9
	YCpBbvlsrx+xr+M4kRcQ4KHmHQUzH3+fS5MVR+v7WbgunWL7lXvfrFo+I1wtIdNiW3CIlFIDbAr
	MHrRQg08gTpixry3+q
X-Received: by 2002:a17:907:d0b:b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c59ea8266bdmr1565050966b.21.1798627088875; Wed, 30 Dec 2026
 02:38:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com> <e03b873f-22d9-457a-95e5-c7e09f14b21d@yahoo.com>
In-Reply-To: <e03b873f-22d9-457a-95e5-c7e09f14b21d@yahoo.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Wed, 30 Dec 2026 07:37:56 -0300
X-Gm-Features: Aa3M54qA8B4ip1pX31zQFoK9JfNhEQgsBKyoq3xIig6yu52r6aB588L83jhJzDc
Message-ID: <CAJq09z5uP1NaP9GWmha06Xkpg0r_kOjt5oU9NCRtMq=yv45ebw@mail.gmail.com>
Subject: Re: [PATCH net-next v25 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

> Move the external interface force-mode configuration behind struct
> rtl8365mb_family_info, so that family D can provide its own versions
> without is_d() checks in the shared code.

Versions? I think it should be singular here.

> +static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
> +                                           bool link, int speed, int duplex,
> +                                           bool tx_pause, bool rx_pause);
> +

I believe rtl8365mb_family_c will have multiple function pointers.
Instead of forward declaring all of them, forward declare only
rtl8365mb_family_c and put rtl8365mb_family_c down the code, after all
functions just like other structs that reference functions (for
example, *_ops).

>  static const struct rtl8365mb_family_info rtl8365mb_family_c = {
>         .family = RTL8365MB_FAMILY_C,
>         .jam_table = rtl8365mb_c_init_jam,
>         .jam_size = ARRAY_SIZE(rtl8365mb_c_init_jam),
> +       .ext_config_forcemode = rtl8365mb_c_ext_config_forcemode,
>  };
>
>  /**
> @@ -1649,9 +1654,9 @@ static const struct phylink_pcs_ops rtl8365mb_pcs_ops = {
>         .pcs_link_up = rtl8365mb_pcs_link_up,
>  };
>
> -static int rtl8365mb_ext_config_forcemode(struct realtek_priv *priv, int port,
> -                                         bool link, int speed, int duplex,
> -                                         bool tx_pause, bool rx_pause)

Keep this function as a wrapper (as you did in patches 8 and 13). Be
consistent in your designs.

> +static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
> +                                           bool link, int speed, int duplex,
> +                                           bool tx_pause, bool rx_pause)
>  {

Best regards,

Luiz
