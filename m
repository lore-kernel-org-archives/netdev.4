Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121434;
	b=tvAPyq5zPkb6J6vPHpBf9shlhXIW7i1L0X6erBOg0RL2hV2Z80Ippu1pwwep9ff6+eA6
	 YRVqTljMwB897XMI51D85HWgmedPofilYS7Xzcjz5vCVS41tcBW9BCsMHdcFE81BYc63m
	 Tp77eOcvVIVnZ7wiz96n5J9Wws1/hLFowohJSoaet7jxusl98pOeibB0H6eEoZ4kai00D
	 T5RosJkYFo8XEypl4aj7n28uQ3FHcNjb+IIKEA4fJah9u+yuMHj/0fC4CSjdzvh7ItOwo
	 S4k/ZiTQctkLagCazk1OXLQen6K4J3QC3KT33Y5VUzodm4d1v3danlmyBvT5z6JdEgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121434;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XtY6D6yrbbOcf3NKBiT2iolQaDxdxnV+1qcV76V6WlE=;
	b=ryhSltX2iyN1tvzbs2+C5l1CgkGAI5jk96HdwO/hK5WoLKNTsKcOgIwu3QtOLyk72qXT
	 K2xQC1XFf5fQg89GL6/8o8J1D0pE9mhsbXiCs7kNfcTdkRSwNRaC3rmTuqOr4KVvLmiku
	 Vlpq/2eYaapbGrWqUNESBsR24KWiP92rtJVG1ueXOfIcnoCNrk8m1Ad2jgdK4S84A8djg
	 KZsDLPx9eFacDExQIkaC+nC7v0YCGl0egUvZxNgM24qib+MZiVTz5GQktSoA6/gfMk6rP
	 R8yeGXpyClvh489Y+C7ywwv2k6ZD28y9Ea8pyRF7E5vrh4sJc8uaGROxk6SthixI/gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKKxQuWe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF922606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 10:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKKxQuWe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 700CF1F00893
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 10:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121434;
	bh=XtY6D6yrbbOcf3NKBiT2iolQaDxdxnV+1qcV76V6WlE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GKKxQuWeRk862/ttmv8GXjp4vjIrT4QUNHkxNWwLTaT9yuVMA2eiQttbefpab36Jd
	 WCGfouQwPHnTHM6oGdf/SUYbwQGxECG4twnsorF+CKIsoRmZj+biaoAiVWglWh935X
	 bQcwt8QvgIQRKOvSso/I01k8gxF4S0B2yIv97nCsx3Q++cYTztZnTOhtNagtJ9kca7
	 DTXWiLYx6X7IDe96Ixl4pvYhnk/ryelf7TiurITnrAZINPga7mGaMbdoYlwcSHZtBb
	 ULYJqdMDCcTJb2ruUggti8hGvPGa0iljFSHMkoVJu0HgJoneZk5AvG6mfoGd7+l1If
	 nFuJLoJmU9fdw==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso11071911e87.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 02:37:14 -0800 (PST)
X-Gm-Message-State: APuU4Z/NY452VL2pHFKc8Tbu6uHl2VvgEQ6ezASbdnoS+INl/d9Tt4yD
	0roAop3bvyxV2HuCftA3v2Yf9Z7xuaTwRLvox9wBXB2NRgLsWHHmebbNvybAOvN6HHnqCpRHNiQ
	oWdmkRtaOCstGmPFlED1dZHZYvbL8GEY=
X-Received: by 2002:a05:6512:2c0f:b0:5c3:5bd9:4b8a with SMTP id
 2adb3069b0e04-5c35bd950demr1690409e87.39.1796121433262; Tue, 01 Dec 2026
 02:37:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-gemini-ethernet-fixes-3-v9-0-298671d799d5@kernel.org>
In-Reply-To: <20261120-gemini-ethernet-fixes-3-v9-0-298671d799d5@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 11:37:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLmbBcmQzbZoUbAnMaxK9YS3=G0N4jb-z0zJO9GbtrFOow@mail.gmail.com>
X-Gm-Features: Aa3M54pGa5oVH3336nUubT3L_JCuFMe7FiMheER6MLF_ZVxvs5j43iIL7nBbrFw
Message-ID: <CAD++jLmbBcmQzbZoUbAnMaxK9YS3=G0N4jb-z0zJO9GbtrFOow@mail.gmail.com>
Subject: Re: [PATCH net-next v9 00/14] net: ethernet: cortina: Fix Gemini RX
 buffer management
To: Hans Ulli Kroll <ulli.kroll@googlemail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	Myeonghun Pak <mhun512@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I think I responded to all medium+ comments from Sashiko on this
patch series, mostly potential HW failure and things being fixed
in the split-off patch series to keep the 15 patches rule.

Maybe it is finally ready to go in.

Yours,
Linus Walleij
