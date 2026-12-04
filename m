Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796374268;
	b=kYKgIHytzj02Ej3jXK9osA+9i8DGzcUbzx7mB8kyjZ0e29H/zzVDhysmcYBhr5WtxA99
	 9dJH1Ozq9Zu2L52iki/xMZsL/n8dDOiskZC/VctLyL2w33k2qbrvEbicVtsZ/VVJ2+rzk
	 nEu0GLPx56UjxHefNiNJQcXHCEwPZMtJ7XibwXZylWAJ9Ypa6gORLQxQtiqq/8mcQbLWM
	 UvXjOAxpKXb4EIGsi6VuSJhQ7b/ohmKA1rRFlQyWtc6svu3hAdc7wSdIb9DZh87LDHpsa
	 xTyHGXw7RJhhruClYx9uBDLr9SaYRlaiQCgA7a+tfGlbwAZu6doBgKliPCmmOaClqtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
	b=AxGRUQn9Hwp/Nj05yUQvv1cB+BkoJ50CtEbQTmeBRo3l2pOmGQgt4fjWK3zaJz1tEmV2
	 xXrGt5XyEHD0Mr2YhNucYYy5OSTKOep/Np9B74EpEsNHNwKC6BJoFrX8NacoACWD8RxlY
	 GtovL30F3serOYfu7ucwYDepUdoNn+nA+689Nyk72eYMdEqy+3M2c8yszv69JWATVaCR/
	 ArsBHFDMse165D2R5clDDYL3de2JJxMoSNQOzJcxSXvOPqbyjpj6Z7h13iuvkH35bI7OF
	 CR5PcugD9ZMOH0g+kmKMUuq8hA6Ldy+3i++r6Cza0v4m8TmFZuM3oz1AHHdkDDHFC1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=cQcbmnFq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7130606A682
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 08:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7130606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=cQcbmnFq
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so64058066b.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 00:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796374266; cv=none;
        d=google.com; s=arc-20260327;
        b=r+cnp/92lIZBJ165pUGOflvODbAmUPY+GyqoVCJ04cVcUHd+o4erB/5M+oKNQtp+YW
         iXHtEsG8x3ZP1zx2X4V6dgAfKv5yC3iG1nSdGDowU65oUaBQWnFlG/6QJyGas5RGoVmA
         XagDcNtuUenLMgVSNOTAwlWTedzl3H4vN1DzsOfWLFGZ9rHd8minAZ7x60agfMcEHHJO
         pYDTXzYel8V+3+cuQXueMhO6XP/LbA4tXq/lobp33+FkEJvqoMuoceu2Z2A/Xi9CkZ/x
         yTMFSGla06H9Ovjy6nuljjSYy1Stg1drTjYwX5Q4mQv6Qb6BhKGHbHpVOPawDMBhLnYl
         rPkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        fh=NQnq+2e4ItwRNShmtOVBpelTBtWSFSFxfUZMBVOVjtw=;
        b=RDdVPcnu53GCwCrWe0asCX++xUMQ/4r1e88j0o6lzVSAdM8Faao0Dx4pqax1LyLGQE
         vN2vEuwJz13tipYsN0G/WHQpr5pF5o8PbqmVtBHz4RY7eHMRMioKaKXMIHtdjkSkKh3e
         y87oc3eakCeOKEbOM5YiOeunOFuWhkbrg8RZy/cB8ZyHVybJ1uxiE5ZdfFRviAPiS0Kr
         wft96R5fg7/T5AFHYR/OscfLDZIOZGyy7824zkihIV0DQdGuHMFwoRyWcBN8WLmkVaOd
         fwjWuqPXQFiBnf7Wgy1s8VreCGpP+NFZ7I2Xvm/6hZqAiVa5ZEtXneghz+ftDmsiqwc7
         bNqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796374266; x=1796979066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        b=cQcbmnFqeowuKp4rZm8BZ49As/f2p3LX1ewfeBFB6Q6366dqShCrh7FCpMgomiPwPD
         QsUq68UGg+I22SFZaRaC0K5URbdUWL7XI7rdcIcFBWvEqVllf9TmSN1CKd9l6/PUMWsE
         nY98d6IsbY4/Kgngp2qIMAbHbNDxjOgIgowJE+TBb1HagwZXUXM0H691Kz9SiL+GCA7R
         NpStPuEVKsaDmLccqeLRh3ptFMw2ZC52bdvmVNGAzfiNRuQMSIeNtXYmLhKsqiqEN6E9
         zMdGMMofPcPX/gXB5/9y3rJz+mQHudPuoUA/i2bGdtIe2VGij3cFgkm4tBZstf80XpvU
         AhLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374266; x=1796979066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        b=vgHn98nIxm5Ay7FWiUKmPaflAGUAJKdkU2dgGB5SigR9U1Rx1yKHTGJ8XrnVmm2nnz
         ZaTXJujXUXe+zxlkrDzHtrWx58H29yxsH33jo0uF0KdQ40HC3gUnI+UYqm7Mi0PPCM1X
         02+gCLyuc6lY03HMdwVJIQcoHKuDQo2qkyKFXsiwwndfA2iZIkMBXnUZA+QBoW3N2/6z
         OFiviWLK5flILhubPyBN//Gpo7q+rKLkw9oMNjBC+PUi0vWNIm5GY8Fpwt2d4selrUrg
         R70bJfWXFgP3dXr36zehx9mqYNAb3Mafx0xlt8el0fFn6mLI4E9juQDs9P9fx8bJ/Dfe
         2WkQ==
X-Forwarded-Encrypted: i=1; AL+hErF+VnYKgk6dpx/UF0izNkghcU31MCnP57zkvfBJ+X2NhjA+ifCaZ7sGBW4Oo8ShlHhUOyMzil4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jj7CHVEldMw5+OAWlQUOVo6g2pMbWA6LUqXmW5Jl5lkOMDvZl
	nFBAzqiQsCDZlhn4cv1EuTG+ovDRt72e4YdUBIernNewdN88MbP1e6wedh87oKPYB4PFnMjGzQS
	Dl1jp1Ka7OhWTmb9KsSezMutl4+6CvPJYkUWU09YPAw==
X-Gm-Gg: AZFdTZd/ccwzYjCPZcza+dzXv6ZknYSaQQVSGEvEehaSeYKjNj02BtJDSUYl0gpGuRQ
	LTFabWMWYCspAWOoNBJw0kQcBmelyr6zjrXoYH06gWM8Et+xaC7m1W0Loc+sA0COapGPtfqdMMp
	/mKmWvtgC7NvfgiCvlJwmySNrc5p1E8Dlj/xAC8h/PTflGP7v4ZsKI7bQ8pqN5OalbUkKzIbHLY
	7dK5uFdx5/odOKN/Jb7ObAEblvy+zm2RG8K3Njc3bWPGeh5+MzgmAhI5r2dYOzh1V8P0Xi3dSz1
	v8AfXEZw8eYdWsvKM/wxDjgx/us8GhuvqulFbCzu2QPmKaol6sGEHAGnaD/Sv/HOqLXQpNlQr8g
	ESLouauRERNba6BtjqLbLAbbwnxLyxzmF4TyNWr2JGLe2b8qVXIm9Oui3kANmZy8je0kV
X-Received: by 2002:a17:906:ef03:b0:c50:8d2b:4392 with SMTP id
 a640c23a62f3a-c5262545a9amr69143466b.49.1796374266289; Fri, 04 Dec 2026
 00:51:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net> <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
In-Reply-To: <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 12:50:55 +0400
X-Gm-Features: Aa3M54pq9MU_5KFOQ-ycMbeFi0xwsWRAg_XJjyhO_j3aum571I_S39E8Sr4sE5U
Message-ID: <CAKTNdwELt+WfahUyM9sc6CsAdynvC+wfVWciS877e=d5HQcGaQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/5] net: Derive stable MAC addresses from a unique
 device ID
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Ryan Leung <untilscour@protonmail.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ricardo,

On Fri, Dec 4, 2026 at 6:18=E2=80=AFAM Ricardo Pardini <ricardo@pardini.net=
> wrote:
>
> On 25/11/2026 20:36, Alexey Charkov wrote:
> > Rockchip SoCs are shipped with a unique CPU ID in their internal OTP
> > memory, and Rockchip bootloaders use it to give boards which have no
> > dedicated storage for a MAC address a stable one anyway: they hash the =
CPU
> > ID and patch the resulting addresses into the device tree they hand ove=
r.
> >
> > Kernels started without that fixup, e.g. straight from the SPL in Falco=
n
> > mode or by any other loader which does not implement Rockchip's derivat=
ion,
> > fall back to random MAC addresses which change on every boot.
> >
> > Derive the addresses in of_get_mac_address() instead, as the last resor=
t
> > after any stored address, from a "unique-id" NVMEM cell referenced by
> > the Ethernet controller, so that a Linux image can use the same stable
> > addresses regardless of the boot flow.
> > [...]
> Hi Alexey,
>
> I tested the whole series on v7.4-rc5 on a Seeed reComputer RK3576 Dev Ki=
t
> (both GMACs, ethernet0/1; DT for the board is submitted with an upcoming
> v2).
>
> With U-Boot (mainline v2026.07) the fixed-up local-mac-address still wins=
,
> as intended. Without u-boot proper, it gives both GMACs exactly the
> addresses U-Boot would assign, and both links come up. Thus:
>
> Tested-by: Ricardo Pardini <ricardo@pardini.net> # Seeed reComputer RK357=
6 Dev Kit

Brilliant, thanks a lot for testing and reporting back!

> I also carried the approach over to RK3588 and RK356x, and it fits them
> well:
>
> - the RK3588 OTP cells move into a fixed layout without trouble, the same
>   as your RK3576 patch; RK356x already had one
> - the "rockchip,cpuid" compatible goes onto the RK3588 (id@7) and RK356x
>   (id@a) CPU ID cells as is
> - the GMAC "unique-id" references apply the same way. On a Mekotronics
>   R58X-Pro (RK3588, gmac0 + gmac1) both GMACs got exactly U-Boot's
>   addresses, and so did the single GMAC (gmac1) on a Mixtile Edge 2 (RK35=
68)
> - it also works for PCIe NICs: on a Mixtile Blade 3 (RK3588, not submitte=
d yet),
>   the two RTL8125B behind the PCIe switch get ethernet0/1 aliases and a
>   "unique-id" reference each, and r8169 picks the derived addresses up
>   through of_get_mac_address() with no driver changes.
>
> So all in all, the approach works and carries over nicely to RK356x/88. I
> can send the RK3588 and RK356x DT patches once this lands, unless you'd
> rather carry them, just let me know

I believe it would be better if you send them directly, given that you
have the hardware for tests, while I don't :)

Best regards,
Alexey
