Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797102478;
	b=mo40hW3grRrfHxu1l9Mv9cwqA4BYpR9R/04ZTMXnVUbGW8J3DNz+XprsabrIzn59/JlJ
	 7xX82QKE4uh/yB07o8Tjsc0pynGERLFhK4XYA24eeUUn7I0i/rlEkJ4YNPl1fmkO1EfFW
	 dr7XCgaNGlDZ7IStp8r0u1cbAbgn6R45IKgaKQOVrUUSlgMmb3gRR2Xb2cRWYKdnp4aQo
	 jeAOBpsocB5FwVh3v/jq3EJCKMn9UMSVIKYMeaez6ME12GAM/WXpSOCRmBGRBR0+X+uoa
	 ynZtsBLugXrC6ro/ufYAuoYTsXdwPeYjUCgX1kUucZJIOMFu6c22krIxC7JzLojDlaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TeNqCXIHVdGFOlt4Kf5SuIghtv9QNWeJQA0ydjElWv8=;
	b=SAULYuQGVVE/dT7/b7zNL3UAbmXuIIopE3XVS52kw5la2JlUGooZWK2Ojp2fT9vl30jN
	 j2MfD6MZVR6400REPBHi/o129ohLtoAngj9TRE/JmO21bwihSMBoE3yQ6xTAmDqOSnxOX
	 EhTMavTiMK/ABshqzjE3UfKqF3Sw1gWv5dlCoRbq4ZKESaxQhsxG5z1HBM+0ya+DeU/Ie
	 XAcFSti3ZkC9KelFJivt70YH0Eq26iO8einE4+bV9YN0XJdxgzCVn6by9PyGq2yWYzdnt
	 99Mj3XmhLwI1xMS6oL6RhsOEALl00B+3HT+PlSlpqOJBUPZH2LGu5tTCbXT5LNz/sQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utp4wBaA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2458606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 19:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2458606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utp4wBaA
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so2424588d50.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 11:07:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797102477; cv=none;
        d=google.com; s=arc-20260327;
        b=f1oJ3EWqShFVtI5djXgQV0gpXyY9w3gaJbL9jMGuCAubWdSPOyiTLW6AwHA4hXIiNm
         NakQS1gzAOgdEiosh6LG/E7Kd6TzwgUkK6EbCZxm3PGWZ/VL+KbJmZTbLY2aIFLYnj6O
         WWnHm6ML8CrH2+nPexwBbSD2War1z3TBqiYU1wOOQHSjclDN+LC5KDfd4Vcj3hp5/tsd
         kGrIb3uXYxyGbfgnuEp9hY6IHYMvwtB0VJNyBz+fVCwfM/uwPqhDX6/Wk460DusYgTAj
         o6wkxFRa9FM4mAOVV0RSrRx9Mk6tUuOtA87Dlnkrqp5f9CRDAR9bGfaXELOpaZB/7Tje
         lXkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TeNqCXIHVdGFOlt4Kf5SuIghtv9QNWeJQA0ydjElWv8=;
        fh=+FeMkRgY2CxpF/DtahIvavEcug5y/xtEIVr5a2bgpvQ=;
        b=rPe71wxYw4DiAQzvYQieJ7V2q1hbJyTBpVTM1tAq/a0rUQ/8cpT+j7VWKbBQuvoXLb
         y5sjzxt28sEyK1VHL4Y2PEfiIlacvKezO6gLPdbUYO5CJny585ef7xizfebjr0aECpYa
         hUXTOWMriJT9it7yrjr+fL5C0Kz7Ap4bfZl4PaLTG9X5rOrBPRkSquWdtDfFyv5byex1
         aq+MFpiX5PUl9QR7vCuthUXeR7iYl0YqPzGKgBUWvrxgLI4xPfI/5u6zZkePqZ04Gpzz
         kE4V56OKvLYFhB4miiTdp/9IvVJS69aRGS/jUJfqq2kE10tdmU5P4QmUeQOqz8KxWZCv
         qKmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102477; x=1797707277; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TeNqCXIHVdGFOlt4Kf5SuIghtv9QNWeJQA0ydjElWv8=;
        b=utp4wBaAxmbodkvFKm9WAKPSKycBqj9qCZD31r/0XwDJ51CKU9JD5x8W/ujBiL4yd1
         CJWe8UED+zME2ARDiYp+/2nMfy7AVvpR5dzKfyB/hZfLtU9YP5jMd+rrun26gfZESL9q
         rb83iz+5VCwjWdCFyUloc7KoCz3drZMwiixofW2cJMWBWpZ0z7U9noQqqkNDVtWp81q9
         rbVEPHIuwzUyH01jlJ813cnh/EeK+YfBRCNnizJ89uqMagUeH+rWv6R7Ey0EGQCSzY4U
         2Qa37HwemAKSFGySnyCVdfZaE4iitT9gxqrLhpSwmwPdE4Ozlocv+3RJz3PLJ1z2FutE
         axig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102477; x=1797707277;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TeNqCXIHVdGFOlt4Kf5SuIghtv9QNWeJQA0ydjElWv8=;
        b=Ds3/R9f5V/r7zm0XzKtN6FBRE7H2s/1UtGhoZvZe8Y9IqLVPrl/IHfKv0jghN82iVd
         x0FfIzJo5qmN/O/lqwMl1Gv1YCd0fPXslO6/aRWAsb2/QF7Lf2lR3cR8xzxlMkxpLAiY
         Tyx/+HSaEP2uKrdbCtIOgJyMsyoJCUfDvh/BHxF12T64nN4kAeZDGuzNNEhg56LmcNeU
         FImDtBiOgDVkXPqporilzFx37De6Csl6CMuJlB7+W4fMEHOTQnH0q8KCVjchuKD/pUJa
         GiIme0L8eaq7OnjMnlzkI6kuyzMKAfPiWuJrfwb0jeUqIkUkl6ela7CVEyS28btKFhOv
         /FOA==
X-Forwarded-Encrypted: i=1; AL+hErGZ0jojYX8tRER78QV+BwAfHtt54esdZITUi/TQHdtnvcXahsnYH1jyrMxE1QWx593HqE+QAwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwOBWOuz+qIo+7FX+EqgNxhTkWyAdT/13Mfz21zipZpp1js0Eh
	AbrfGF/+Kv40pyqiXAq5bWgrsauMs0Xun7qZct9WBR0zWBt79ZQwt7siqqPrkIdKDwdbxzL7MCl
	Cc85PzY2Cad2GiZrKIwnQ5zVPv4pAtDI=
X-Gm-Gg: AZFdTZd68ixnoabnqXNg4BweZSWLHfZP4wT4QWVockqNEIadyEuY6IUXUWwBVTv5Dae
	tPoFjZWvs6W9W85UDzPk0Mid0UApQE603SFY3/zpgdo3bIT6iRZLzsDFIMcX8yfdAi5ZNpXPKml
	I9/XY1C6Do8RYWmg72zwh1LP3qdA7GHTOaPN8ZX0Q8oZWDxIJlQoDZEsvPNL5UosyQ3Nr3QZkOU
	tKyHss5C+1efOZfl01c2Q8BGt1WM4gWFK3RQ4Hyweq9+0dru9PPClPaIgdwQzqxeBq2c5PeE2qq
	NsUPx9OdbU5f9ZezvoDCXl25fGLnVTkcwxVxDW99DaLKHCRd9mv9GZoM/zDDJLM1VOyWtyssf75
	TE2ZCLShUW9TapT5/spSTcs8SzivdinWXTHVoEMULjIr3xk8FVkYebHv8X1m8Cdry4g55IGql2w
	==
X-Received: by 2002:a05:690e:1306:b0:67d:ba39:f922 with SMTP id
 956f58d0204a3-68067ea9a14mr426031d50.105.1797102476928; Sat, 12 Dec 2026
 11:07:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com> <09cd394f-d932-4abd-9a07-9308da24a283@yahoo.com>
In-Reply-To: <09cd394f-d932-4abd-9a07-9308da24a283@yahoo.com>
From: Gustavo Foletto Mora <gusfmora@gmail.com>
Date: Sat, 12 Dec 2026 16:07:45 -0300
X-Gm-Features: Aa3M54oVdQ83Pf7RU5McfLgcnxTKRabhnWaHGaHN3aE5WbqIkoCp3AAarkLdNS0
Message-ID: <CAK+kzgxo+JOek+W7RAyprDLQBCe-z4tOcBLqi+zN+xJi53f0Qg@mail.gmail.com>
Subject: Re: [PATCH net-next v23 07/15] net: dsa: realtek: rtl8365mb: add VLAN
 4k/IVL for family D
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	alvin.sipraga@analog.com, kuncy7@gmail.com, fabianotassotti@gmail.com, 
	gabonpivovich@gmail.com, contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 12:31, Mieczyslaw Nalewaj <namiltd@yahoo.com> wrote:
> The hardware structure of 4K VLAN table entries has changed between
> silicon families. [...]

Tested on a TP-Link EX511 v2 (RTL8367S-VB, CPU port 6 over SGMII at 1G
to an IPQ5018), with v23 applied to OpenWrt's 6.18.44, loopback cables
between user ports and hosts in network namespaces on the board. All 68
tests passed.

With VLAN filtering on, hosts are learned with their VID (IVL); with it
off, with VID 0 (SVL). Live vlan_filtering toggles in both directions
took 30-50 ms, and the LUT read back right after each toggle had no row
left under the old key. A VLAN emptied while filtering was learned
without a VID once filtering was off. The error paths were not
exercised.

Full results:
https://github.com/gusfm/ex511-hwtest/blob/177154d89735290a69ec615484020fe3bb603f98/results/v23/results.md

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
