Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995793;
	b=pjc5eSslEbhgY/lKwCMrQSpCRzgCplUYUGwbWg9/i89ZgI2x5QEtyrPlvhGpKmi/Rl+a
	 TNRpeRzbo73Z8VqVYGeHUlvSYl8wJtRRSWTZmfmYutkE6VsjGe/b2GL3dnlB+6f7LHpuz
	 QpvVRmhHxCkdCJaQ835IPBR4CxLAfaTJpLq1cACt90CKNOQgwY4lt7qNI+qHV2Sdu14Gi
	 TisDpmfph/SZIRwHoDLQpLCdTfsd2CYeBjVvfU8e4MMw+ZZEkLYkmenlgrmuquz1ryKaZ
	 yEYzJSTqCCt4AmfpJAhHtrCKuHYnZub9co1J8iAgPbZMwruzK1BoKBt0Zkszi5LxO6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995793;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bMX6X5x+EK0ovyDdy330INH3uw/YjXbfxQ2jj5v45bM=;
	b=oN83ByARdplCV54KE3MV+U4CxnmOX/T7QnOb50hDomQGoEnQk80zeHsuCBGGo5pPbkE5
	 g7o0WH+ND+//rmJAKmn8WMAUTqpyebV02xKOJV39PzjWeIyR+qg+cPLPsAgg/jdtEELnT
	 nLJa2YcWTX3KcDVL/6qi6L1yETN5D3nM7oufFI6wVwlImdCREP7pyCvWywhRI7unbsje6
	 JIhVEBGZQ9395KmQkcSwQYXlCrqsxznopUjMR4Xj5ISuhVVUnXPQXeiycLWENH8bJedrp
	 PLhQwJgS6VT5zrE5QeoFF7gjpUgOwZJP/dLD+5F+8zh2ZOWMRyN7utn8Ki9QW2WykzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkvjcMqH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB1F606A339
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkvjcMqH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6143F1F00A18
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995793;
	bh=bMX6X5x+EK0ovyDdy330INH3uw/YjXbfxQ2jj5v45bM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MkvjcMqH/Q87kLYRxVQW2T4VZd4pX5PuSSwBPXb/eowHKSAQEnRNHUcYDEOOJsilQ
	 5S/0PmEJf6SNDHrJGEVvC6MsrJ7TstehNzuy9TcZzSkkhnUp78GGgVO/cXZTFMKB5M
	 IW8A6kt6uuMiA6VoLgGlDBfNKQ8UlMgVljWuOxfib34JuLjzVSYf+XFU2EASHsc5Sb
	 SujkKOafsHlYUfRIgz3EM+hnkafdwClM3zBObaV6nXkaF2Fk/AHIffrPzdHa4QhaRR
	 Zi/tPh2n62+3amYc2YS4qvPa4tCv8EXS16/s31ZMt+lDxe1zxPmO09n1WXc1f3hUlU
	 3zYXJADl5QGeA==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b03e9a2e78so7837291fa.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 05:29:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEoc5Y6QlzJuBkr3h82dHU/61wace8PYvhOhqDMnJ+aPkkB/XM+M0GTJ1oK1uK6GqYB7IZb9ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQngyz/qwVH+ZJrmhBy67BTECovvyJr8JKMo9EkOzYWwpfF+Z1
	f7nsTA24bsChnF2QJUO6tXlkSDUVieQIwHsXnPnJEhW2MsQBVcqYcn5zHOEwKHfxHXP2EYYhRsp
	9fG0rYxG+jWfChWERqYQneVuVklBdy48=
X-Received: by 2002:a05:6512:6d5:b0:5c3:9f96:93b5 with SMTP id
 2adb3069b0e04-5c505525756mr662185e87.49.1796995792124; Fri, 11 Dec 2026
 05:29:52 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com> <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
In-Reply-To: <20261210-lan9303-leds-feature-v1-3-9919377d2b93@bootlin.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:29:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLn7SW3LkAnn1_QdQz-hO+zU+OtGKKKUnzLLdAL8=fh_kQ@mail.gmail.com>
X-Gm-Features: Aa3M54o1fIdRk3Wx4vsE7g1ZHbaPTMWtl1DsSoIZ6tqEkqkcsgJ9xmSf5_csPCE
Message-ID: <CAD++jLn7SW3LkAnn1_QdQz-hO+zU+OtGKKKUnzLLdAL8=fh_kQ@mail.gmail.com>
Subject: Re: [PATCH net-next 3/4] net: dsa: lan9303: add LED support
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com, 
	Maxime Chevalier <maxime.chevallier@bootlin.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Pascal Eberhard <pascal.eberhard@se.com>, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

thanks for your patch!

On Thu, Dec 10, 2026 at 5:55=E2=80=AFPM Paul Louvel <paul.louvel@bootlin.co=
m> wrote:

>  struct lan9303;
> +struct lan9303_led;
> +struct lan9303_led_variant;
> +
> +enum lan9303_chip_kind {
> +       LAN9303_KIND_UNKNOWN,
> +       LAN9303_KIND_9303,
> +       LAN9303_KIND_9354,
> +};

This naming is really a big confusion for my head, can you use
the infix _TYPE_ or _VARIANT_ instead of _KIND_? I think
"kind" in anglo-saxon denotes something non-technical.

The word "kind" in german also means "child" and while I'm not even
german this still confuses me, like "was it someones germlish
version of child chip?"

Yours,
Linus Walleij
