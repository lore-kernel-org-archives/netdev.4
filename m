Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286286;
	b=S0RbXIFUlZcC4h+Gm1vI8HkxoTwvsKUvzB5XfEV9E4eRbgEYzlFNgR7ZNTOTryidDLpu
	 YMx4DJAjR1Qm7tw1wtB/Nn3m+6yVAIa0dEnioCvn/PCNfW9rV3KMj5PAR8nyFPKgUiUkH
	 v8h/51sN5/cvpfjam/hFBdri/l/QmLK1kOEpyy4BXBZOzN2kzXVMLK+gIvCGZMFoeHzs3
	 1hqtywYY0ikDFiBSOtQI6OPIpZcxftwucTaDUhTfYWPn5yALwfZixaT1XVnZpYtx95Z6g
	 5LmdOX3bur3/sSmZE8fvgBhjy5a9jv3W2D3xlJn9Z7Go6k+iUZWoMAs2NWZxhzCxgUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fkKx82lI1LEoLz9Pti0wMB5rXLpZnpMzKyW3D0z6hVM=;
	b=la/HkP45Hja2nlulOC/YSrjYxTi2uQ3auD63A/YRUcpABQnRMuKcDrJrEq9fHFfJDSzF
	 EEOuqtVaYcOaohs6xd7GN1rJw4Qp+JcaBglVUYTzzGfG5bLJlYVNxdaF6m5qE4AUitAn7
	 KqIgdonmzacyJ2BNyGskwFamx6j0nWtzXLFIZsrVCloqmJ4qiBQOZS+w+WHiIJfAzmYY+
	 HIR6WB5pC4QUqoBcCMGiXGVdVX+Qi6QBoWRh0xX9r0YrOz4D//yNb1PEhrvqQ4aE2FZSB
	 a5CrW6jRe/NiHSmfJuOKIFzcIxlGmmf/BAjj8ffpPt/kCjhUVHepGLBlrdWPncT2WtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzNjkVo7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A99606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 08:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzNjkVo7
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c513a854320so1293579466b.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 00:24:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286285; cv=none;
        d=google.com; s=arc-20260327;
        b=Ogv6BE13O09ZE7lGnsjbKlPKhtSP18HqaME2WISrtg0Vmigpu/3FRY4qks68W4qNoN
         Ojq6K0cezlIJEqhpCTfNN0aTT2DKQppZsL5uMM/PTv+HjlQj+2cruphnqaAMKQaQ3vFx
         p4V8ApV1bgbSAH6TjBQ3J0dVA3MPga5j8DBrSJYqT1JGSl1DRr/JDT/pIG3eY1EvAWeT
         5MnJz/zFRvCqWyo60lSFMSeZAoIX5lAp4CeSM9tonhtkiAA0M4R/4FMfTQ97SJbBKQyW
         4KwZABOrSyIEC5FA7Yifnq2VFQS3l/we+zoxH7QOlfGzfeIaAXuf+POWme6am5kgbfq0
         d3yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fkKx82lI1LEoLz9Pti0wMB5rXLpZnpMzKyW3D0z6hVM=;
        fh=4+Kz4WU+erTkSqvVO8F7dSYee6ey3pYh57C1bXxIY+Y=;
        b=HHFIba/eDRFYjZou7mkOt0SJC7bGBLjUe3rB79iYmndq6Oylp9F6BpwVJAwF+uQcMs
         m+Pr0UfZ95Yah6tkqmGVK5uzd1Fp1jVbRimrxE9lO65iTdFfYz7GBp4DPlv32+3ij2yO
         qY2NW8HeHGM4+tDJ0b+BS1oWW9CEQaehoY5VJe+cXZmm9l5pZXBnZhx/fnWLfMPlIOC0
         9+ZlF+uKbf8VStn6UZ41LWX8xNKyb/vkuCAYn5XAwFh1oqEE6cXckme49ueAhhNiNWeV
         ZGnttheJ400ggo4V7KtNsnwtRSCeolk3CJ2mdG2lJGz3qKKn5WD6IH74tnPMKHTdzBmC
         eQtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796286285; x=1796891085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fkKx82lI1LEoLz9Pti0wMB5rXLpZnpMzKyW3D0z6hVM=;
        b=bzNjkVo7grsOLHlLfi1JPK5GWTvPkTtcPp98UefjKEZmxCiI3cnJseV1jcRqOHlFzF
         3EFshiiQ0LQ5V2Znxe30TXt+ap+zZjVsGFGa/ShMw2ozR0lKvv4t2InyF2pCm48qZuYg
         cF2IFR6PKy0HwdyKU+HJNmAFGOwPL3lXYUKCfNkx97O4cuVxNOUaeGtP9vrM7kAH7Aul
         51SSnAHdM3cYDJSVap+WX4+uAzm1j5nPOMhqwW+2o/EaHzTByGSp7EWQcAEjAPWUdDM1
         U8d2EnbKVWSGm40h9mwgnhQmYMvRZp0PJ2Mc86Qn+7Fgj01HQCd+wDWglSBAn7fRIj5d
         TEjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286285; x=1796891085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkKx82lI1LEoLz9Pti0wMB5rXLpZnpMzKyW3D0z6hVM=;
        b=W6VS80X7JJgjlsEfx3ku1sJNSORgz9XgC1gzsOEi/CTyIKx5yBIbTUTl5ge2spjRyc
         xnMngjgHYETF2pNoYCplwKRo1TcnmlTqJuMrrtl5Xe2EDC7t64s1ZushhP9UnbHV0Jwr
         EnXT6Vt9x/OrUWRxU8a7PSQvk1q9UwUrWy4sLw00/apdDKr3yraeSnUVtP9CQofLSgp4
         W7veR+enR728p2PxLnU5tsA8EyVvzJih9DokSP7WXGE80WM1uDmtt3pPZ7Cuxv7AQI7W
         ODwdfk8bf0MOlJU+Fx/3ZvbNFWXET6rG7uYzodTsU2lWc1oliJ3vA10rmTBafSdGkz/I
         7aKw==
X-Gm-Message-State: APuU4Z8SH3s0S8eOALeIBvHA05ZzNZXMVCIuy9KXWlUSc9dp6p8GhS9t
	g/Y3djHBC/AbU0xNIlbiC1t1xTVErqLwFZC55gm+QJ57XbHb/0oA/fscOFZ4IBJ+7FGAAm1DXTk
	rz1xuMgbnjsC6iGhwFV5bAx9pHMJrr+Y=
X-Gm-Gg: AZFdTZfbv0NaL4uzaWGR5DmlRW4vaA6qR2Ona0AOBFu9+xIzxRv66egx0qwtmDwnask
	DFhUb0j8DoO4hk7jDzQtdHspzqJQCSjI12twijedAw8effTyYU4j0CsJJ8OT9nfdv7EvCiFpcoi
	99sXJjwZO6+tCqbiNnLN2Q+lRTB6Yf0jX03bshdG+BoANwTsKUtFlkxcuIU6wZz1Y/r3MyA5neu
	BrrkSj9O+SW42KldDMxnxqqIYwEut2WpHbnWN28ZbfWEB2V1Rt1fIBtkQ0r5I9jOkTscwa4aSjh
	PnF4IBurDVjeFiAbc9QXEE6DkQhrl5yLqiGfu01yqz0Ay0Tezj2qMcY9lA5PaFyzXXH2iC1cvts
	Z9e5kuE6LZkSRk6LGx72NE/4hZ3UMAJc6R7hK3gKArhFZ2SKc8qQb2IwibWrH9toZtUGhUM/OvZ
	HmVfYaUwYq7Rs7Dhx3tsX8l+Y=
X-Received: by 2002:a17:907:3ea6:b0:c51:bc1c:1b10 with SMTP id
 a640c23a62f3a-c51bc1c1ec1mr2061824666b.13.1796286284720; Thu, 03 Dec 2026
 00:24:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125165417.3422927-1-pawlik.dan@gmail.com>
In-Reply-To: <20261125165417.3422927-1-pawlik.dan@gmail.com>
From: Daniel Pawlik <pawlik.dan@gmail.com>
Date: Thu, 3 Dec 2026 09:24:33 +0100
X-Gm-Features: Aa3M54qIgjz5c4acoKkg5QcrDbzuW06bc9gnBlrIGnE-hDb7u1Ar6u2xFINFkaE
Message-ID: <CALC2ApiAXWpSJiYLLdno3FvOurCsvxOuS3s63EVstf0PdM_oyw@mail.gmail.com>
Subject: Re: [PATCH net-next v5] net: sfp: probe RollBall bridge with one MDIO
 read before the PHY probe
To: kabel@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com, 
	linux@armlinux.org.uk
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	petr.wozniak@gmail.com, maxime.chevallier@bootlin.com, olek2@wp.pl, 
	szymon.datko@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Replying to the AI review at
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125165417.3422927-=
1-pawlik.dan%40gmail.com

> Should this have a Fixes: tag?

No. The module never worked without the stall, so this is not a
regression; Andrew asked to drop the tag and target net-next during
the v2 review.

> Is this check stricter than what phylib does itself?

Yes, on purpose. It relies on the PMA/PMD identifier, which Clause 45
makes mandatory, being readable once the bridge is up. The RollBall
PHYs I know of (AQR113C, RTL8221B, 88X3310) expose it, and Andrew noted
on v4 that a real 0xffff upper ID would be a vendor bug. A transient
timeout only costs one of the 25 retry attempts. I can add a sentence
stating this assumption to the commit message if a v6 is wanted.

Also, the reporter of the rev B module tested this version: it works,
with the expected ~30 s fallback instead of ~9 minutes:
https://github.com/openwrt/openwrt/pull/22910#issuecomment-7192738906

Dan


=C5=9Br., 25 lis 2026 o 17:54 Daniel Pawlik <pawlik.dan@gmail.com> napisa=
=C5=82(a):
>
> Modules without a RollBall I2C-to-MDIO bridge time out on every RollBall
> command, but the quirks for such modules force MDIO_I2C_ROLLBALL. The
> PHY probe then retries 25 times at ~21 seconds per attempt, i.e. for
> over nine minutes, before the module links up without a PHY. Each
> attempt runs from sfp_timeout() with rtnl_lock held, so for the whole
> window every rtnl user on the system stalls in ~21 second chunks,
> including the state machines of other SFP cages: in one test, pulling a
> module from another cage was only processed after the current attempt
> ended, triggering a WARN from phy_error_precise().
>
> mdio-i2c reports a RollBall command timeout as 0xffff, both for a
> bridge that is still booting and for a module without a bridge. Do one
> cheap MDIO read of the PHY ID before the full PHY probe and return
> -ENODEV on 0xffff: the existing 25 x 1 s retry loop still protects
> slow-booting genuine bridges, but a failed attempt costs one read
> instead of a full probe timing out on every register.
>
> The ID register is used because phylib ignores a C45 MMD whose ID reads
> all-ones when matching drivers, so a PHY failing this check could not
> bind a driver through that MMD anyway.
>
> The trade-off is a shorter window for a bridge that stays completely
> silent: the retry loop now gives up after about 45 seconds instead of
> the ~9 minutes the slow probe accidentally provided. The RollBall
> fixup allows modules to block PHY access for up to 25 seconds after
> insertion, so this should be sufficient.
>
> Tested on a Banana Pi BPI-R4 with a bridge-less "OEM SFP-10G-T" rev A
> module and a genuine rev 02 module with an AQR113C: the rev A module
> links up at 10G 57 s after boot instead of over nine minutes, and the
> rev 02 module attaches its PHY as before.
>
> Suggested-by: Marek Beh=C3=BAn <kabel@kernel.org>
> Signed-off-by: Daniel Pawlik <pawlik.dan@gmail.com>
> Link: https://lore.kernel.org/netdev/20260624084814.20972-1-petr.wozniak@=
gmail.com/
>
> ---
>
> Replaces the revision-quirk approach of v4 with the generic check
> suggested by Marek Beh=C3=BAn, using the PHY ID register per his and Andr=
ew
> Lunn's review. This also drops the sfp_strlen() move from v4, making
> this a single patch.
>
> v4: https://lore.kernel.org/netdev/20261121091235.1447291-1-pawlik.dan@gm=
ail.com/
> v3: https://lore.kernel.org/netdev/20261120063756.3677554-1-pawlik.dan@gm=
ail.com/
> v2: https://lore.kernel.org/netdev/20261118221450.1764790-1-pawlik.dan@gm=
ail.com/
> v1: https://lore.kernel.org/netdev/20261116093605.294365-1-pawlik.dan@gma=
il.com/
> ---
>  drivers/net/phy/sfp.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
> index 915156743701..9582dd21aee8 100644
> --- a/drivers/net/phy/sfp.c
> +++ b/drivers/net/phy/sfp.c
> @@ -2249,6 +2249,7 @@ static int sfp_sm_add_mdio_bus(struct sfp *sfp)
>  static int sfp_sm_probe_for_phy(struct sfp *sfp)
>  {
>         int err =3D 0;
> +       int ret;
>
>         switch (sfp->mdio_protocol) {
>         case MDIO_I2C_NONE:
> @@ -2263,6 +2264,16 @@ static int sfp_sm_probe_for_phy(struct sfp *sfp)
>                 break;
>
>         case MDIO_I2C_ROLLBALL:
> +               /* mdio-i2c reports a RollBall command timeout as 0xffff,=
 both
> +                * for a bridge that is still booting and for a module wi=
thout
> +                * a bridge. Retry after one cheap read instead of a full=
 PHY
> +                * probe, which times out on every register under rtnl_lo=
ck.
> +                */
> +               ret =3D mdiobus_c45_read(sfp->i2c_mii, SFP_PHY_ADDR_ROLLB=
ALL,
> +                                      MDIO_MMD_PMAPMD, MII_PHYSID1);
> +               if (ret =3D=3D 0xffff)
> +                       return -ENODEV;
> +
>                 err =3D sfp_sm_probe_phy(sfp, SFP_PHY_ADDR_ROLLBALL, true=
);
>                 break;
>         }
> --
> 2.56.1
>


--=20
Z powa=C5=BCaniem,
Daniel Pawlik
