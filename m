Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884515;
	b=dRjFUSfHFpbtNqgb+G61A+EUTW39iuRB/1lpWnK0pqwgDNOkOKXN63VfwRJ/lg2G6iVn
	 Y5oXiK1eoDjON1UJ9dxp4iWr/U5rRUw9pLPw7bDgyetkLQ9KLdmgwKbdeTp4He9XtQVHU
	 dM6DDP0O1pX5BYwg4oq18dzaMvyfemgjRg9ZOx4P1rcXO0ln1LAIm2CSFNWpuoRaruBvJ
	 NlO1bl46RUUtrrk/GOE8Dmpb2mzVqEyur+4Do57xjmcHzg/1VykGlG0kiYvqat38BhcYo
	 eC0NUo9bWZfM4VegD+dnKQ9DVJ0L+0ZeC1k33/RbxatnSLQzAGZfcEMb1mnKUC37EXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=q51yfgSMZOja+DGE8HU5ePnh7rcCRDeo0lpymY1kxxw=;
	b=CPNX1lSea1rHIthLQgO/D0NJCq8bl+14Wgcqji/R/U5UjJvOP3hylO2Hwl924dAIojl6
	 cdw9ueBdtQXKZotAwPsdeKxVGFErXqaJbMTGO60r9W8u2nwIJea+XO+4g/D7Dd4kiaGxb
	 hkqPtMn0Qn8FHEz1FoFCIu8M2zZfgObdXC2T4MlJ54No3wXQpSFRvhNdkkvXq0lAjgjQA
	 AW75VTpzeS1cnJIXC249xq+SGvYdkS3Ror4IjZbpj85UftGRcysXh7EENQ9zPr9XwGGLI
	 aav6ByQ2y3T5wRlUFz8kmK1KPiOCyyz4QiK6D7Yb+6felaYfHf7s9S0GAtMTBkvDV/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCrRNA9Y;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A61606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCrRNA9Y
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso3294301fa.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 22:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796884514; x=1797489314; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q51yfgSMZOja+DGE8HU5ePnh7rcCRDeo0lpymY1kxxw=;
        b=PCrRNA9YWN8MSEdYeJmQYfBMMvxMyVsZgyj9G7gaXFT6wlGE1maF0qzxhr0IQlfVwA
         pC4itPuuCe1CX9dlnegJKqM03X4FXxMaFAUyxYb3OFBJObeJxSA9U4JtF5dYA+JigVrL
         cfesgUwHFmMa7ciQ4ASNkmrrxjdjS3fYA1/3p7LEa5zqdoJ7FAvxuCCCZB/upP2a/L+c
         CNWrx+XMGLK5AQDpddrRJeY+Jdlslvm7pA+sVAMEKJHmOSqym4VSl/suW09ucRpwglzk
         HemmdzjWERJGf4KGoo34cO9HjfyYeXHFnHZxviBx0MFH8ZqIYKazmv8qqbMnCXbshg17
         /Fcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884514; x=1797489314;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q51yfgSMZOja+DGE8HU5ePnh7rcCRDeo0lpymY1kxxw=;
        b=VQgIW+Zd/B2QxGFLaxlZBsAlYQifE/bD5bEh+lJs2SZxFy1dSFUzuYu2pasJZGe7Bq
         LvfdgdWwbL3hNTWpMbDEOboL39qpd72+RbYRs+Jxi/U3KkPLq1EKD+RoohuINjnIIuw9
         Nq6DjlSdoC5CR0idIK7yYE7gtJUzhUktNtFRWQ0whRgIDcBHTEZ1kKLsHiXeGfdht7BB
         qQCQOHfE5UKI6vMl/YPKavxZdRv0+FYhn4OLL4oC4iS14eMTEOdn8RWyKFG8n97azJ81
         JpNXrtY3YxwwFBQdbXcZBdIlq3BdUls1x3Uzzhaao9Z7oDIA08VC8HppC2Hr/RlsMGtC
         rnWg==
X-Forwarded-Encrypted: i=1; AL+hErH2idPBcO7wwgUr79TQjm+KQzfYPcdX+B7E6AfKOYcnECnBfRuYdZPyqyD2CoQiInI7L6nuusw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGwRqVQiOrCx8wCMnOnpDxSa9UezwkJQ96NsOZUrZKB40soFDy
	qaW4j2vclZxHZeGHLuRIKnmTcCjzj/pfJV2ytkDZOPlyMwRoXO4jEba3
X-Gm-Gg: AZFdTZfVJl0Q07aaJtKyEQeVI2oi+4SkFs9d4RPwgFRut3ffxyUgG9GHwYw3BJT6tAE
	j1QKwXq12LTk1AV93SD7jdmiSQPNZGiJAxI+kLj598ADoPUyJhqj/AL7zHEBZzzOdCkfax/IS75
	iSzYQlcjFch8RqWH3zWm310i5qNlrWL3AyiT5Y10UcgOgbKkq5h/pfl/AjhoEbnS8R7wj7foG13
	djjQ+DRDBVWsVRTITP/FywYwVBcyFQq9Sdx3Oa8e5F5s1x5UtIKh3VhjEvTYvto1jZS3QTcWGFS
	XhbbhtVenGhT6jxHq9ilQ2OvHTADKbPtoVDrBwp4vUiMpt9DwJCztLnMujBPB/EUL5BDEDFcSL1
	FLWN4oZD0hJyvaBdNGMpbmg99T5mOH51OodJtJASmMaRszWZCEAZ5OlwzvEq8aBZC+FCh0EzEW9
	7cV1QXNcVR+2VT+yAOnuL2q1Y47JJSo4jk7eehPTE+EFYgR3wIz7D2nfSxgE1lkRH6Zm7kHK9uo
	X6HagHx8F0ngGuffoBlWsRXr77Xc0TmKuZ3H7hlRlcvm0NoW0w+joNTtc0Prz8eg2W4fbXx7sNE
	B1PbdBRoqNsg7z3Gq3cT3g+9p5qPYHC6g6GUL9qrobn9h2mHZj3J6uOC
X-Received: by 2002:a05:6512:b94:b0:5c3:a00e:fa01 with SMTP id 2adb3069b0e04-5c3b4bbda55mr1218544e87.26.1796884513666;
        Wed, 09 Dec 2026 22:35:13 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45963a9sm1022084e87.18.2026.12.09.22.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:35:13 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v8 2/3] net: mdio: Add Cortina CS7542 bus controller
In-Reply-To: <09627779-b27f-40e1-b93a-6092d267e3ab@lunn.ch>
References: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
 <20261209-b4-cs7542-mdio-v8-2-d94db449281a@gmail.com>
 <09627779-b27f-40e1-b93a-6092d267e3ab@lunn.ch>
Date: Thu, 10 Dec 2026 09:34:42 +0300
Message-ID: <179688448284.4.1254801188100378527@gmail.com>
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
Content-Type: text/plain; charset="utf-8"; format="fixed"

Hi Andrew,

> Can there legitimately be a late completion?

I brought pending back after a test that deliberately slowed MDC. It
changed the divider from 75 to 65535 after the driver had calculated
its 10 ms timeout. The frame finished about 56 ms later.

I retested v8 on the Almond+ with the firmware divider of 32 and no
clock-frequency property. APB was 150 MHz, giving an MDC of 2.34375 MHz
and a driver timeout of 10 ms. With the LAN link up at 1 Gbit/s, I made
10,000 alternating Clause 22 reads of PHY 0 registers 2 and 3. All
returned the expected IDs (0x004d and 0xd036). I timed each read after
taking the MDIO bus lock. The minimum was 32.7 us, the average
35.9 us and the maximum 1.259 ms. None timed out.

I haven't seen a late completion with the divider and timeout matched.
I don't have a normal hardware case that justifies keeping pending.

Thanks,
Fil

