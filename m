Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409157;
	b=w0QWFHsvXxupBigJYw6NjQZDOfi73B/wsPBcIS1rZbFVTSbOJvqAfQMLtklDPEvTZ7q0
	 +S9/PvmAbuWalXGHndyvayIANV8QTox9w1pL/h/07Drw3OAvUIns//SP2WZzv813tGJkU
	 hsylxoI7DaZWIGWBZZlrZvHoj3yuz7+MYVBLB83lvJvLMeb0UAY3zSRmkwd+bZSu1+suN
	 P3ILHbLO9FcJ8uud3v98+GzmYBw8eSrcR5v9p72efrGoIEDe0nyRu/qao9SQ07XIWAHmG
	 3HcT61EhCOU7kJLGGf0TkHZsZPn70Q3ZrpeFMwUuibnf0np5c2tVFHg2jjSraRYNJXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409157;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lv1r2DdLzZSEy64DdiY3AwbwkTDWmSQbWd/b+cdEm2A=;
	b=SCADprCEU/UGAc9JeDYETxWu/G0NgJJPk/5Byw2KUt68RohO+w59pDBrQhVDnruJeUh4
	 wyjjxgSJVNM8Woiue207gEqdpiS2Foz8C4DXA0zt5mVktkxGtrAr1QCl8cg0hiySGBK0o
	 TD/Ea77s/hz2L4ewdKyK8COCL7x6ZEOpW6VfvXXe4OD0oOaXgH2fRZd3wizIjw0Gv4ULL
	 XL0ug7n0XGzyBR+zGUeNqfO9vqBQPcCMfHI27yQ6Pmh2/OkYGS0qEtwS9HdXscCpr4nEZ
	 IKAUPhIuktDXbZWUlcLIkUmrqsrfbAOERTDZa2XFSbkxpcCMhcwU47fmzgIIdS6Ys6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUxHjjym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503EA606A686
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUxHjjym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D76BD1F0157F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409156;
	bh=lv1r2DdLzZSEy64DdiY3AwbwkTDWmSQbWd/b+cdEm2A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CUxHjjymM//q609hHZvJcpwtV3W/7/9AL6up7aZcxfUbh+yEjYf/ByQhHbD2wQ0Nr
	 qypn92kP4GyAUC5pr85XhHwRpsWSM6WGZavemuxdxr3x+oxYHp1J3rzAjWTSOaXqrf
	 SM8VJtzw79YwSk+stPY6GwACSxfi9fX8u2oFVMItU7g9V9FyCg1lvk/+aAopv5JHAT
	 Rjb/Klf3+lzaATyKcR2YMLhVyv3r66EtGk+qkCPby99pD3CWjA5TU0M3ePcKGfLnop
	 Wbsk/Q5zTGzUavd8VoGO/vsJSgVR/zRr6AMj1QwaB9OVlzlMaIKbRwLD9vLzGk2yKC
	 yz2bpYB1/WGZA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so1296198e87.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:19:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFN2EOJaYJlVUfKBAoIc6t34XIdI0yZH1JZ7PxljU++UaeO/OWK6gZ6w/+gcfXM8hV5HaeOTWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFE1fUux1L+z9hEb+Dkowxkcqrcg52iTtLxPfsmTjBCsAaDaev
	59sKWE13SvMbbvQdIYXj+bKrDU2N4zI3C8eJoE6j/dZTF3gATbHOBAz/BSDdgqcvdvWnUvHgn4b
	SJSQUoGBhCAgMjoGHWIsIMVVbnqgbgjg=
X-Received: by 2002:a05:6512:3e16:b0:5c5:93e:ec9e with SMTP id
 2adb3069b0e04-5c54dd3e1f7mr429419e87.63.1797409155523; Wed, 16 Dec 2026
 00:19:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213174812.54542-1-adilov@disroot.org> <20261213174812.54542-3-adilov@disroot.org>
In-Reply-To: <20261213174812.54542-3-adilov@disroot.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:19:02 +0100
X-Gmail-Original-Message-ID: <CAD++jLnOAKZ4mk+RDXfDjDbZNvhVeOufY53vt48adRA7Q779DA@mail.gmail.com>
X-Gm-Features: Aa3M54qig7zBqXWNYT4Dsj_zB0fLPSdYaW0LB-PoXMSp7ccMQt3TviOEI5ceU1g
Message-ID: <CAD++jLnOAKZ4mk+RDXfDjDbZNvhVeOufY53vt48adRA7Q779DA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 net-next 2/6] net: dsa: realtek: add new mmio
 interface for drivers
To: Rustam Adilov <adilov@disroot.org>
Cc: Luiz Angelo Daros de Luca <luizluca@gmail.com>, =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rustam,

thanks for your patch!

On Sun, Dec 13, 2026 at 6:48=E2=80=AFPM Rustam Adilov <adilov@disroot.org> =
wrote:

> Add a new interface driver for MMIO connected realtek switches.
> That is platform driver just like realtek-smi but uses the syscon
> to get its regmap.
>
> Signed-off-by: Rustam Adilov <adilov@disroot.org>

It's really a syscon connection in Linux terms.

The fact that the syscon is actually MMIO-mapped is an
implementation detail so keep it out of these files.

>  drivers/net/dsa/realtek/realtek-mmio.c | 84 ++++++++++++++++++++++++++
>  drivers/net/dsa/realtek/realtek-mmio.h | 29 +++++++++

Rename these to realtek-syscon.*

> +config NET_DSA_REALTEK_MMIO

NET_DSA_REALTEK_SYSCON

> +       bool "Realtek MMIO interface support"
> +       depends on MFD_SYSCON
> +       help
> +         Select to enable support for registering switches connected
> +         through MMIO.

through a syscon.

> +realtek_dsa-$(CONFIG_NET_DSA_REALTEK_MMIO)     +=3D realtek-mmio.o

Dito.

> +#include "realtek.h"
> +#include "realtek-mmio.h"

Dito.

> +/**
> + * realtek_mmio_probe() - Probe a platform device for an MMIO-connected =
switch
> + * @pdev: platform_device to probe on.
> + *
> + * This function should be used as the .probe in a platform_driver. Afte=
r
> + * calling the common probe function for both interfaces, it calls a com=
mon
> + * function to register the DSA switch.
> + *
> + * Context: Can sleep. Takes and releases priv->map_lock.
> + * Return: Returns 0 on success, a negative error on failure.
> + */
> +int realtek_mmio_probe(struct platform_device *pdev)

realtek_syscon_probe() etc.

Also look into Sashiko's ramblings.

Other than that it looks fine!

Yours,
Linus Walleij
