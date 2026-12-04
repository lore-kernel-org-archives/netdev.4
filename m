Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383477;
	b=rWFXyaW9Rwf1ucf8/VYI1727s0sZIYy0UZcjH5h/vsRDsIwgsti5tuMqOgOBFi8f9vVr
	 pVKuTspbjN7E5hVj/0OfRlga1mubjDtcTzKqvX0WsjHHlC7ZuS9trN7Xz6nxZGUAtSpxx
	 trdRI8UGDRLXVB0EFUxHXIIHS283IUr0rU6VJRUoBvblSEk1xst8nuhSNHN8UXOcj+HGW
	 MpZ8UNoTNhYLUQeqeJvfeuhffq/9JyU1lE9Hs7ow47sZ6DOO3Qnd+WW+dEbbmgF5SpgW4
	 kkiAUWppNGiyS/YRNtt0NDwBe0S1EYM7oHJbfUSeZkUkLeKgfazWxBq/TgFDBZMIj2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
	b=Nlq98YudmAnVdL2bZwUeToE+1Z4HQ1eyzoygfMWMaLKTkIcCu0k+W/VSZGMg6UhHuUDA
	 BqOMCS3RIylIbPJ7y4e5i1D1doN8UVYYA8jOKhBnNHL/VJu9PTZo1njYfuBJUFNm04VzT
	 WpRy24GQq5ktf1qUui2EM3qjKxs9Q9I0iWtRNCyidwdomKxbMKTfQUziw2ciX2r7XJF+r
	 gT9HtEmgkeNNNElDukKnUm8O4ze3Wavm4ZHASKFyXAyU4YkqLxAYEocfBo6tCWQWXyZKM
	 he5dAsxfOCgFcPty6ShxnZGoUOftNnnRNaPKDaNk1QdhIQ2oxBI3SY946pmFi3X1YvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RfXM7xzK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9901E606A330
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 11:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9901E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RfXM7xzK
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a574bffso143732066b.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 03:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383475; cv=none;
        d=google.com; s=arc-20260327;
        b=aQnP+uXGexl4BhBLzbxJKn4Yfr95AU8Ib52V/ZOwiJ6xulWkq9/EsepMHJ95ESOKPr
         xEk258o2aqpbdfUmnvJDOFFV1M000HtyCzb5kG6axtsPjBNpxZwv1JLLfAX2E4BTQ+O8
         8UjA93tMi+U0GYO43RjuYWmYQxQ7Ns9c0GMJN+RqU4vPqSmXrD4peLIIYG/URSkrvgQO
         uw9KjgN2tN1j0d9aeZ071eV1AhEz6hVRu+Z4fzC1WpHhQLe9hZ84H/s804jjUVHU2UQn
         ld8lIwTr6YzxGhMEksk0nm02Cv4aK/5NGV5F0igVp8zergPBLb1U2rHWOa8yKUMT34hR
         xpMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        fh=l3BNJa9pmj25uUPu4/deSot7YON97C5OxZ4DKDCh8TA=;
        b=PkG4lWbeRybhww4+feV+s+aD3nme9V2D20OCKNVOIo1CmBdFFkZnKpT0JGEubXeTaN
         d1v0EuOqGoCVJv89d34UkO4KTP0x3GYSjD+HbUs8X0NghE1BSuduTqLXYfGBxOKItG6H
         GamdzHtvWKJged7U3EV04cL9jiflLp1zeRsbnXzM8yOvvMSt6lZ3CzOC8JBwrNmYSAzw
         tzblvxAuDWuMkZlbjdqq2se7pWcAtOk+wNGh1+5ePFnmYBPlT960FL3ngtlrMnbJi/sz
         wHdSv376cnnY1m06WDfvNeZ3Rdsh4S+B9H3SKZYu/E5SVZxCkc7xqA600fJGltNcMD8M
         IiAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796383475; x=1796988275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        b=RfXM7xzKf7R2kS7MtXZ7r3XndxG/iGCbklMmmuQdeZy6DCk8f7z2Ze3fPo2rMJm1Ww
         jEmxUS9aBNLKt2MA0sCj563On8jkGkYGoUAF+f8i7kRhtOsOrbAeakbEON8Uj1jtddWr
         kVwJLdRs5okIHrQS07SB8e9v7EBfbLPrUel7vLu1tQELkyWmG+TK8bo5+zmUEInTLokA
         ESTT2NCbfRhyFItQH7CX3rK89aIwToKdvLGpjW3oazxXZB/VyGdOprOW6vQcIIBRZpNT
         Oea/XwR72rD6r067pYZLF35O3TnKVNvcNNQJR4Am5DgDk0jPYExnLSOtDwlfMB7ndCsA
         mvzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383475; x=1796988275;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        b=bmz00ZsauPvxQM/YZ19YeqFVJZBCPYUlO9rkWrkX94PGoAbDAhhzwmMdMUdXwviGpq
         y0m3MOdraPINA4N1Z96nao+WQhRkkVwY+lVv2xcDvwH1Jr7djSQXAp4VAD86/QDqcDA9
         h7SwwUxplLB7okAaHfFacX/6ckGPzDE1fkKhq+yirtd6coHL0omhS42lsX5OZThoKsCQ
         quchySx8coROX4TScVOtMe6ImIG10w/c/x6CS6oP5Llfd1Evcf3bu2eMm0LvMKHYfzUe
         Joyvs3P6Si+m4LYuXdBdrA/vjuvqo6FD/JHtFMRBswV+y8KDy2J6Yhu56J5KskpfilvP
         Kshw==
X-Forwarded-Encrypted: i=1; AL+hErEyeX8BuQM+B3I04kyuxVGV2p4vtCVjxE2+03kgkfuNJAP9FEUV4qPFgu5nqfugd2SYGXsnNHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1oGcY6Lgcxuog4nXFhg5pldXIs4KhWDT8/yOd8in438+ya7Ri
	W06DTsoOEySfH/8TYNfKXdeNEdGEkNdZLqWL5pmLp8sW7TgPfeMnNA4UEazAG5KTtao4HyXc1Rx
	a3Wa9rJRDAnBKgjzfv/+n/gRd5wbyoxZq32hl1+vAxg==
X-Gm-Gg: AZFdTZfXlEJ0qn/Vt0DjjcsWrgpc1wWn2wE3NdjNl9MASqnghaxB37z74HqCEkCAOxQ
	D6fXBb7ybosfrZ20Wc8mQ/DYGFOCRTkZWuKaPO1MQoVm6C/rVJ+4mMTFcDn2YFFLw+ej/APThZd
	2GE3I2xMXZEDxGYft2Rmq0aZcR2+NFlxeoSZNBiBCoLM/bpDvfRN8zj45CQx0FknQXTYQaEEQRW
	ZJxDEJ1OXmV9+cwXOaI2+oH9p4nO1Y6TO/haX2iUWHM1shqznrryo2n6qN4yPm3D2zRncjY97z+
	QwMs4H5CW+T6Voyj894uOdxXNEPefkGwQkETKCir47VIQd8HMjgJH4xbe9KP5FH87H53GhhDYmP
	QQi+ICqdpS9Y4SmDysYgOgo5TZTBUnEVsjdCx2KhLqlZFjUUhneHCTD42EsdeBv4YwsbJ
X-Received: by 2002:a17:907:a88e:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c52621cb828mr104163466b.14.1796383474925; Fri, 04 Dec 2026
 03:24:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net> <20261204094552.62ffd53b@pumpkin>
In-Reply-To: <20261204094552.62ffd53b@pumpkin>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 15:24:24 +0400
X-Gm-Features: Aa3M54rSU9mht6NKRyu_MMROgD-Wwj-sxm4Y2kYV8PS8KFg79gCP5D5996zIUtw
Message-ID: <CAKTNdwEF6nYP5-TuzkMi2CP2eV5TXarZEnEW5SQ4Cc7u_p4ovQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
To: David Laight <david.laight.linux@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Ryan Leung <untilscour@protonmail.com>, 
	Ricardo Pardini <ricardo@pardini.net>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Fri, Dec 4, 2026 at 1:45=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 25 Nov 2026 23:36:40 +0400
> Alexey Charkov <alchark@flipper.net> wrote:
>
> > Bootloaders on several platforms derive a stable MAC address from an
> > identifier unique to the chip, such as a SoC serial number in OTP
> > memory, so that boards without dedicated storage for an address still
> > get a persistent one. They patch the result into the device tree they
> > pass on, which leaves kernels started any other way, e.g. straight from
> > the SPL in Falcon mode, with a random address changing on every boot.
> >
> > Derive the address in of_get_mac_address() instead, as the last resort
> > after any stored one, from a "unique-id" NVMEM cell. Doing it here
> > rather than in individual drivers lets any controller with a device tre=
e
> > node use it, including PCIe ones. Pick the derivation by the compatible
> > of the referenced cell, as the algorithms differ between vendors, and
> > index the addresses by the device's "ethernetN" alias, which is how the
> > bootloaders assign them to interfaces.
> >
> > Start with Rockchip, whose bootloaders hash the CPU ID as a lowercase
> > hex string with SHA-256 and XOR the index into the last octet. Follow
> > U-Boot's rockchip_setup_macaddr() exactly, so that both yield the same
> > addresses.
> >
> > Suggested-by: Andrew Lunn <andrew@lunn.ch>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
> > ---
> >  net/core/of_net.c | 105 ++++++++++++++++++++++++++++++++++++++++++++++=
++++++--
> >  1 file changed, 103 insertions(+), 2 deletions(-)
> >
> > diff --git a/net/core/of_net.c b/net/core/of_net.c
> > index 93ea425b9248..1f9858d2d444 100644
> > --- a/net/core/of_net.c
> > +++ b/net/core/of_net.c
> > @@ -4,7 +4,9 @@
> >   *
> >   * Initially copied out of arch/powerpc/kernel/prom_parse.c
> >   */
> > +#include <crypto/sha2.h>
> >  #include <linux/etherdevice.h>
> > +#include <linux/hex.h>
> >  #include <linux/kernel.h>
> >  #include <linux/of_net.h>
> >  #include <linux/of_platform.h>
> > @@ -97,6 +99,99 @@ int of_get_mac_address_nvmem(struct device_node *np,=
 u8 *addr)
> >  }
> >  EXPORT_SYMBOL(of_get_mac_address_nvmem);
> >
> > +#define ROCKCHIP_CPUID_LEN   16
> > +
> > +/*
> > + * Rockchip bootloaders hash the CPU ID as a lowercase hex string with=
 SHA-256
> > + * and XOR the index into the last octet, see rockchip_setup_macaddr()=
 in
> > + * U-Boot's arch/arm/mach-rockchip/board.c.
> > + */
> > +static int of_mac_from_rockchip_cpuid(const u8 *id, size_t len, int in=
dex,
> > +                                   u8 *addr)
> > +{
> > +     char hex[ROCKCHIP_CPUID_LEN * 2];
> > +     u8 digest[SHA256_DIGEST_SIZE];
> > +
> > +     if (len !=3D ROCKCHIP_CPUID_LEN || index > U8_MAX)
> > +             return -EINVAL;
> > +
> > +     bin2hex(hex, id, ROCKCHIP_CPUID_LEN);
> > +     sha256(hex, sizeof(hex), digest);
>
> If you are going to use sha256() (or pretty much and other hash
> function for that matter) you might just as well hash the ascii string.
> sha256() does seem a little excessive, jhash() would do even though it
> only returns 32 bits.
>
> > +
> > +     memcpy(addr, digest, ETH_ALEN);
> > +     addr[0] &=3D 0xfe;        /* clear the multicast bit */
> > +     addr[0] |=3D 0x02;        /* set the locally administered bit */
> > +     addr[5] ^=3D index;
>
> That doesn't look that good to me.
> Setting the 'locally administered' bit doesn't really help with uniquenes=
s.
> There certainly used to be plenty of physical ethernet cards that had
> 'locally administered' MAC addresses burnt into their EEPROMs.
>
> It would be better to use the same OUI (first 24 bits) that Linux uses
> for 'random' MAC addresses - just with a random number that is fixed
> for the specific hardware.
>
> IIRC 'locally administered' addresses mostly exist for DecNet where the
> MAC address was set by the local network administrator and was used to
> allocate a 32bit value that identified the machine (cf an IP address).

I'm following the existing derivation used by Rockchip algorithms
already implemented in bootloaders both upstream [1] and downstream
[2], so I'd rather not deviate from that logic to ensure we arrive at
the same MAC addresses from the same CPUID.

[1] https://elixir.bootlin.com/u-boot/v2026.10/source/arch/arm/mach-rockchi=
p/board.c#L326-L364
[2] https://github.com/rockchip-linux/u-boot/blob/1c535d65b8509f388d09e49fb=
6961f49fda35a1d/board/rockchip/evb_rk3399/evb-rk3399.c#L77-L108

Best regards,
Alexey
