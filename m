Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798121645;
	b=zZBowmkFc038ZDEO1mp/A4fVDMY1epuoonMuY6LJq6y1oC5bSqi/t+wqr00Q6zYI7yaa
	 uabPMad8OOq5174NFO7gt22BRH0zjKSiOR00tE82dvIy6POGUTdVL+qdLiQnAwbaSeQSF
	 EgWAhejcvpt/v5jgaWyrXBBVpD+zQD8DozWE8whk+ma7pdlT6kIyNvun8rhAJxBmwHBkC
	 L9xnQi4eS/pWXlYvT0dY9aRQ406FXcEPOYYFvxmTA/z2fSAxMR/WPLTaNtL2tKho6EmOw
	 EWSU8EvaEPaJ4jaco3UGoH+6AhDDFUM+zUI67ymZfayHy330E184UmJPkhnF5c0QUEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=;
	b=sp+r+WxFJjwtiGninzr4OJvdEuRed/qLIQKjJxGqbMoF+7yXIpi/JBVJiDMzYSaUJGRh
	 fcRoIQr2KUbxoQjgxvUzg7bnHQKab64LEcqvbr1Zsi+/yWngm/uBMjCiymXNb5Ly0AaTd
	 hldcNPQiv7Y9BP5TkhG++FE+GuDN7ApVWjX6lwlDCjDIll+OYL+fs7Prd6IH4+vkBkTTu
	 jiwD7CPnvCOBsFCl5jUWHaWlpBPTkhQ+IZ4/nceDfdX4nehopLAetXKOWscn1paA7GPYk
	 ahKRbA/FyqoE3LoawXC61r3h5ZkcCxqipuZxOrrDXivqDChi7dkTRmHg/5S2eup/IjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6JXO8qp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.67
Received: from mail-ej1-f67.google.com (mail-ej1-f67.google.com [209.85.218.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F670606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 14:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F670606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6JXO8qp
Received: by mail-ej1-f67.google.com with SMTP id a640c23a62f3a-c5588e01920so479526466b.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798121644; cv=none;
        d=google.com; s=arc-20260327;
        b=PYUnNEPpwGIDvCqQuEYKdwzaSluTLC1qItIJY9lZaJ+Ii2RlyjbXj1lQWfUR7DL7KB
         NXgL/1w1SMAlf53Nvk9dgvh59SDEJKly7zkmfKrEjM2YUsYhjGXwZWyOrdIOyfx3AhSD
         XjDsNYrsZiWmCEGP7YJAKfc2+QHZJ4N7Fkiu5KNJjzLliRKbjvUlrTcMuRwpXQHetIGP
         7sbUWNaYUuKw+veU0rZ9l8H04zmqobtnL8M23LtyewoSntjnOC2U5TFlB+v3G4N6CNE9
         kXX+MrrZYB9RGgfE8PDmAMHjGkIvDQvmNKVwRFsM4zAbyGzijem06hksMk7yFOT8SsW9
         rKgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=;
        fh=tg9Io4Gwf0mY3qxFv8GQ7oUkjojAC5r51xmi2v3zXkQ=;
        b=su8x50IbvE8uqlUsNiqHl+bmTVNs0bSJvlPBt4RRd/yzTGigV6hIgscOwdrk8764WD
         bdhxiEqkCiJh7LfEdn99paV2v3pWwK3tNBTpWZSA4Jsg+4ClaVY6hoRFg2l8N8z6A2d9
         Uc3+KE9tfGnnSmvJ0+DWTjutHFHoBaGKbfrCbh7T91NY3KSoSKhGN1pzviaAnfiV62QL
         5qe6mKF653i2ugbYHH5EgAtvLoW7eCjePrBrdDVNvLZbKgS1uIRwJflRwoPNprvBk4V6
         a3vN9BTVzWHfkSiwJetiFfSxAQRFi0bRj3b7opZ+X/Q77+y6iHCRbHMiCc8d21uZVZcr
         RfIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121644; x=1798726444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=;
        b=T6JXO8qpOa4axhElTdbh3UlxbGgg3yAELeBP1GeQKpDHgeCPBHtXi6T4dy+WgpeNm4
         PbYBBULHsg5phOEEc+JRxlrbvV7W/pAOgdqjbjsBmacbwIo80jJBtwcG2E4e95Za66LF
         cT9EExZTm5/F49R8qKFDDr+J6UtBPP1d4CD+MTNPYDhbI4/TZj+GMbDLawwYdlIk7PuJ
         bmgzFPs4BuD2Stny+pQQvSyNkv1j+mGHEXuCJLgswESde1olBeCcrD3r/9MXyxPA6jQa
         bvFSH/vxQKT4ea3bGheMtAJewpxSmpIfkLqZ/YRy/cC7asQc/KbV11/1fDNwf4rgnJhN
         b0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121644; x=1798726444;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=;
        b=Vhn5UGpjAxM7N1ToNkZg0GSFyFQMuYVZZqZxaf3dH5ecsLb+oI9rEKFxDK87saXaF3
         X2xNTfIN2cF+CPyiDf7g3pnpVqf/eWzwE9qyZqwrrKeh8G3K8YWc77TV0kpu8Q3ymfMk
         InjVuskFbQkSh97y/m3KgRV4vRKJu+ZsyGGdw8jeLqobRfLG8LGECwAhS/eTxruXaakL
         4W3zNmghF6S++blXQHpioa6OS0JXnFADDzoYBwmhcyWiKmV+BSYQXF1fHgYtzK9WZ97S
         rjHAR3V+J6nkx7AqwpaCXEUnHdMMJ14aKqzKqo+6gzsDANgQ9QIhZvOJFITw4qqECKxY
         se7g==
X-Forwarded-Encrypted: i=1; AL+hErF0ew92qd8ECUvUlmmF0mJm9yN+VbD9BKUb0/qR6MF11jc+zmBP7gswntdTdUbutJMLhLAlvpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXkcErpREl91BdEbG/2o9uyu8m2Oj1zH7C0zyGRXCPizPOSaYS
	uPfnKwPCd3v6yzAyDH3aaOSQMibVxiiGiW3bhn48laj59gmdcD7l7A8b7c7C3jF7HB4cMNIv6vz
	MTn0dn0YVXsW4vt98BjIXUAIXKISwTQM=
X-Gm-Gg: AZFdTZcW6+UcgvVCfDSIK+6litOYRx/UUQhuNa9F03oeplezNMuDGuZQID7dTw83XeP
	xoZ4aAMv664dMqmUZrZF1NEgjmsYxZUObzCyG7FkUQVXDXC+sZ/PmYHHIeHZHHM6w1Ld/5r1ADH
	IZSut3yhFAPuflcBHQrquKCe7ZQSTZV8krXAyKtOOnsKnaVT3dvSFRq/dh2M5gjMoyp9W0cDaR1
	OOQkZXBIZlqutzV1o7fqsAsJUGy0n4Ll+Ag1QINA9m1b3rQ/qfa3P2U/BZWrEzrJr3H2qKlAfXu
	cuUY7sDiL/GH65G4804pzOPTktVTImyFm/8d7zNmOxC/N5fuVoitJESn1q/f8WiE0s/CjenTZh2
	p5y7KctptD4xaTfg6jmKJLmAg9bEuahiAUK1BAGiy1317hUKbC/FzHZmqYQzoHzvfsh9zU17/FN
	dJsA4xfB5KtBwRX0iqEOjsEJ6ZTLu765vh
X-Received: by 2002:a17:907:d13:b0:c55:88ad:b5 with SMTP id
 a640c23a62f3a-c59e1320a44mr676231566b.19.1798121643506; Thu, 24 Dec 2026
 06:14:03 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com> <ay0l+bar8oBmrjYD@GRAPHRT>
In-Reply-To: <ay0l+bar8oBmrjYD@GRAPHRT>
From: Coia Prant <coiaprant@gmail.com>
Date: Thu, 24 Dec 2026 22:13:52 +0800
X-Gm-Features: Aa3M54rWcYEintMBkipw7kopDLlh4Q1hEWqkMtSGKX8EjLAWmRycR9NIDw0fSSk
Message-ID: <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
To: Marius Dinu <marius@psihoexpert.ro>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
	Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Marius Dinu <marius@psihoexpert.ro> =E4=BA=8E2026=E5=B9=B412=E6=9C=8824=E6=
=97=A5=E5=91=A8=E5=9B=9B 22:02=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, 2026-12-24 19.27.37 ++0800, Shawn Lin wrote:
> > PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> > DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> > enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> > PM_GENERIC_DOMAINS_OF.
> >
> > RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends=
 on
> > HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead=
 of
> > PSCI. All devices with power-domains then fail to attach to a domain an=
d
> > fail probe when CONFIG_MODULES=3Dn:
> >
> >   rockchip-rga ff920000.rga: ignoring dependency for device,
> >   assuming no driver
> >   ...
> >   panfrost ffa30000.gpu: ignoring dependency for device,
> >   assuming no driver
> >
> > Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
> > driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returni=
ng
> > -EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
> > dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
> > ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS require=
s.
> >
> > On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds th=
e
> > glue driver, but it no longer forces genpd on. If the XPCS device is ne=
ver
> > instantiated the driver simply never probes; if it is probed without ge=
npd,
> > dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.
> >
> > Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue=
 driver")
> > Reported-by: Marius Dinu <marius@psihoexpert.ro>
> > Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT=
/
> > Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> >
> > ---
> >
> > Changes in v2:
> > - Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instea=
d of
> >   adding a Kconfig dependency, a conditional select and an xpcs_rk_crea=
te()
> >   stub.
> >
> >  drivers/net/pcs/Kconfig | 1 -
> >  1 file changed, 1 deletion(-)
> >
> > diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> > index 108d47257bee..19ae5af2335a 100644
> > --- a/drivers/net/pcs/Kconfig
> > +++ b/drivers/net/pcs/Kconfig
> > @@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
> >       tristate "Rockchip XPCS controller support"
> >       depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
> >       select GENERIC_PHY
> > -     select PM_GENERIC_DOMAINS if PM
> >       help
> >         Support for XPCS controller on Rockchip RK356x SoC.
> >
> > --
> > 2.25.1
>
> Tested on RK3288 (Asus Tinkerboard S). This works too, but I don't agree =
with
> the dependecy. It forces RK3288 kernels to include a driver that will nev=
er
> be used.
>
> Marius

Thanks for testing on RK3288.

Agreed that RK3288 shouldn't build a driver it can never use. But for this
regression fix I'd like to keep the change minimal: just drop the select,
so we don't pull PM_GENERIC_DOMAINS into RK3288 configs.

The "don't build PCS_XPCS_ROCKCHIP on RK3288" part needs a conditional
select in DWMAC_ROCKCHIP plus a stub for xpcs_rk_create(), and that is a
separate net-next patch rather than something to fold into the fix.

- Coia
