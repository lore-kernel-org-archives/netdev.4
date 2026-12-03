Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796288594;
	b=FTjbvuvL99kFmeRFbEM6YoqkwRGIM2wREbFbvkA703wBVlKhWGp5bXw/WT8kheu38dON
	 xhkwcYu+IrDie757xn8b6FZb9b7pP4EyvKfXdM0WKTjE4BsXGDevfL98y4baJpLud6BSt
	 5WeZrsso7f/ZT+tZrpRBpeedgppdDtBrvYwPjaZFqyYgkb0GUzWecOQXjoeSXz8f4QqqQ
	 p8nrkGS5eNHwXH1G8gg60R0gh4vzx/PNRvJXfnIO3F9gaHQE0SaUs18DSb7iHR5wS5YCA
	 uTlKqjFmYTuboiepIGfc/jZ8LJZmJ2/LLB4K9ot1/n8hokZE7qf2y8VXxf8qKueu3tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LoVM/Opfc9YsI2JzTqY9ejcm16Pexwf8QC6X8PxqJH0=;
	b=oaJeKrXaApiTGtDbjquxDKtIZN1qaxxIjajvmJwuavMWKG0xWJ3yu2jTMKSIJqi2puMB
	 eFmyQkBFgHP4qiQukLE1JQZuTzo59Ip+WmuGokT/OkyjyudcXyWcO32oHNe4WBvrxygZd
	 okhrdl+hHdrUpUcI/8NOA6o5wwif2vPSoZCY+uojbRc4ppn9RIKBnNl4QVHMl5nPFlzE8
	 uHSrmSZtKwR/wiJN1MhvJQm5XtUfSW3tXu09TebnX3nUqJbhGKUaJakN4IHKRkmpLgCTD
	 ifddjVIEoornzy4lYOZCQEmMnpMHqyfEBN4+SSVVlDaKFOZUPotz6iBlS5DujQ7jSyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoJ2jJGe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE90D606A33A
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 09:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE90D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoJ2jJGe
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5981c4834so63915037b3.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 01:03:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796288593; cv=none;
        d=google.com; s=arc-20260327;
        b=nZr0aewBAVPiQ2iH9+dVZjJX12aKnLK8fCWQxI0nIoJi267mvGFhOYeUoQOEteNmaN
         8Jm9t4KzCfBWHpp5mHwt3Hzx2maliEnsXh7s/ILFjn3W7ddaLL6BUFcO1v5wNDRJIhg8
         ZKtMIfkxUhvaaA82mD++ThsQmRZjBUoa2ff8yrHADMVvWhqcqSZVvhB8x/m8rx3K0zTs
         oHQlWcboK0Fuqua2lm7+a6O6OTmjQ8XJWsAeBAY2jFEdlIJMOPN+xxHukhpuEe+QuOEL
         Es20Q5IZsk2YOoOuwn9UM+AZfUaR9y56K6T3Ow5ud3tSCe2THXhoPNgYObhCNUMiFRDP
         SpkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LoVM/Opfc9YsI2JzTqY9ejcm16Pexwf8QC6X8PxqJH0=;
        fh=59rfa0mkQcjJz6ax9VzLouzVGh4lhS11tFRIMxPJwfQ=;
        b=skInqoz34MZZ1qKKWNR8n/JPWElB17WGLmwcaw+FrRoa2STsfDe61ytU9Fg3i55Gq0
         pTAE2WnNAWCQtYbuUjigr/+t8n3zNrXe5ZYn5LvCn9gTs3+PGZrAqUk0z3BySQkAIvd+
         1BGM8y7zBQJV61JE2qd04RMmJjin/za227PBs29zNoU9vj6zytZEsmJsI7sHguaTxdSv
         jL8qVGAtEf1eQRFp5Zp80Sd67C0t6I1CoWJxsB5Xe7mMBYrOIDMI5qIVtsQ1gdGM/ODu
         2Zs6NZGqEKjPPZxn4SENnoDhSk7/gbzf2o8dBj/nOHK2AXRU5EdcJpxfI5ywktunWMQp
         J0Jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796288593; x=1796893393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LoVM/Opfc9YsI2JzTqY9ejcm16Pexwf8QC6X8PxqJH0=;
        b=OoJ2jJGeAzVBF0904FIuUt5vfKvKUkKiYgXbC2KBss8Ap6LXCcr+oPHcK1IuzDZHCF
         YB0KVo4QhU5yB2R34fCjz1ejkfVx/2yokKz0vHtJdlI6lLdBgF3bh74T4+mTjPtvjHu2
         WORSIWac1OqXXoKD3N8BZn5BVxSt6InWH2h934tpWkypEfBY+4a7++DWeV2+8qZDcnGR
         2K94BG3KGxXrrDdSAgcHh0votAykH96xtxYbip9BRGTxFBXobBe5q8+aBetab21AUoGs
         pVqrk6buqAJyz0uACufoUKypzNt7uQG0CFLno/55/ciJJ1fQhP+9TL27YD10S+LZZx33
         Il1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288593; x=1796893393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LoVM/Opfc9YsI2JzTqY9ejcm16Pexwf8QC6X8PxqJH0=;
        b=nNXWLG25L5G5NXHEpZD8XEJvZE3u3uATg/L3cFYsmW4Zde39TqP3dcsWcaM4qq+fc9
         am9VaSh6N4Q1CH4OxbgosKoypvQCfFTJiVuw9nJ9Z99K/NegDU/exrUlG8ZewxdxxNJj
         h5Y6KNY9Nd0su2r7nLr/ZQvQQPSdhR2hhGIIMohpz0G0BHBn5tNC2/x6cZz7uQT0e1Qk
         TlemfgvZSPb0zpibW7cStnjWU3iOWgOZTk5Nr+J8c/C1+dRgttIUwSyGGCUgjKuoKJLi
         P5HZcR8BZQxT/HAUQ3GIjBouB3cn+HPuP7x0+fcG9lxe+qswoU8AmA9DN2loLyF+5noS
         ga2Q==
X-Forwarded-Encrypted: i=1; AL+hErGjah/ytt+4EQXtsluW7joBOuiGudA2UbHQADMbogXhstWrKzDu/+l7rY1qS7eetaCLvNiHdHQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dTUeejx8xWOC26Ji71D2hIESIp3klgXITqik2JZn4VqAvKHD3
	eIkkZ3bYfjtJQViLG/3MWIOAWr1skOCnIzRI3jFzxokbvxyp/NX6JBPeFJ07vbn1UVV7+hpFl6j
	O8Quv0QczZV+T07twS5l7hK6bvwIzWaU=
X-Gm-Gg: AZFdTZf36EWAo/hU0BcEHcK5Qx2VtnImXSjEntA5UYPgBF6WAXzBh27YQ53HfNZSwU5
	ckEsYEopSPgnSxLuNfS1cxQAaCqaoB60AiuJ0Dt6syvd6GL20yyXBFV2nKh7Wo3l2ENPoKk3vSv
	ZY3HsI49zcL8mc4U1zRPtU2cA1VPMZg0D/Wgt6CU9HzVPZ7IyepwEYYLuacgkBciUtjJR3WGkBR
	UmFpB5h0kovpU7bE/AzoXVohRCsp9bYdCQUQwxwu+1q+mteCaXcFVxFBc5Ie7f96QjZSTlVl4ok
	ZU9L9decc3ZF4qmP5I2hMLIDjrJp3N4Ka5afSa5iDAGdkbyTsPFKX+QrDjOPW3b7EwlQ9q7B23N
	dJaiK7PObC8IxpeLBcASIas2TC4ee2uNKDdQrtjHi/9t3V4X6PDVkqBSf8HLu23fYsz1zEzSIQL
	dwl2bLmQuIlCc7U4K+HcwVt2WtAAPMbAbRng7WMb/UqUO3mINWZupSQN1BQubXRNHxYVDWsgqtk
	bNZTUDP2pEPEsKlBl90Nxx1hC5/IBNUh0vu1UFu
X-Received: by 2002:a05:690c:950c:b0:8b5:94b7:2c47 with SMTP id
 00721157ae682-8b594b77e98mr79775587b3.41.1796288592213; Thu, 03 Dec 2026
 01:03:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203074627.15461-1-zajec5@gmail.com>
In-Reply-To: <20261203074627.15461-1-zajec5@gmail.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Thu, 3 Dec 2026 10:03:01 +0100
X-Gm-Features: Aa3M54oc_3fazFL0_dBwYXDpJroO1cC7IsA18k4XDajHS2GXa5UdNdtAjFAXic4
Message-ID: <CAOiHx==hH+-zPbyPLHcJNSq+RNgCWQfHbZChB2ehowwOeLCQow@mail.gmail.com>
Subject: Re: [PATCH net-next V5] net: dsa: b53: prefer CPU port 8 when available
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	netdev@vger.kernel.org, Rosen Penev <rosenp@gmail.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:46=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@gmai=
l.com> wrote:
>
> From: Rafa=C5=82 Mi=C5=82ecki <rafal@milecki.pl>
>
> Port 8 allows using all switch features as in opposite to ports 5 and 7.
>
> Signed-off-by: Rafa=C5=82 Mi=C5=82ecki <rafal@milecki.pl>
> ---
> V5: Prefer port 8 for all devices except BCM5325/5365 (not just Northstar=
)
> V4: Add check for NULL pointer
>
>  drivers/net/dsa/b53/b53_common.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
>
> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_c=
ommon.c
> index ee2d27732c0c..da78185fec11 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -758,6 +758,34 @@ void b53_disable_port(struct dsa_switch *ds, int por=
t)
>  }
>  EXPORT_SYMBOL(b53_disable_port);
>
> +static struct dsa_port *b53_preferred_default_local_cpu_port(struct dsa_=
switch *ds)
> +{
> +       struct b53_device *dev =3D ds->priv;
> +       struct dsa_port *cpu_dp;
> +
> +       /* BCM5325/5365 only have CPU port 5 (port 8 is an alias) */
> +       if (is5325(dev) || is5365(dev))
> +               return NULL;
> +
> +       /*
> +        * Most devices have 3 CPU ports: 5 (IMP1), 7, 8 (IMP0). They are

This comment only makes sense for embedded switches in NSP and
similar; external switch chips have only two CPU ports (IMP0 and
IMP1).

> +        * connected to separated Ethernet controllers. This design allow=
s e.g.
> +        * dual IMP setups where WAN traffic goes to port 5 and LAN traff=
ic goes
> +        * to port 8.
> +        *
> +        * Port 8 (IMP0) is the fully featured CPU port. Ports 5 and 7 su=
pport
> +        * Broadcom header but don't support features that relay on trapp=
ing to

relay -> rely

> +        * CPU (e.g. EAP, STP).
> +        *
> +        * Prefer CPU port 8 if available.
> +        */
> +       cpu_dp =3D dsa_to_port(ds, B53_CPU_PORT);
> +       if (cpu_dp && dsa_port_is_cpu(cpu_dp))
> +               return cpu_dp;
> +
> +       return NULL;

Is this enough to make sure that everything works as expected even if
both CPU ports (5 and 8) are defined and we enable dual IMP mode? I'm
thinking about the WAN_PORT_SEL register, where the bootloader may
have configured one as wan, which AFAIU would send its (non-trapped)
traffic to IMP1 as well as isolate it from the other ports, so I
wonder what happens if you bridge it.

> +}
> +
>  void b53_brcm_hdr_setup(struct dsa_switch *ds, int port)
>  {
>         struct b53_device *dev =3D ds->priv;
> @@ -2903,6 +2931,7 @@ static const struct dsa_switch_ops b53_switch_ops =
=3D {
>         .port_setup             =3D b53_setup_port,
>         .port_enable            =3D b53_enable_port,
>         .port_disable           =3D b53_disable_port,
> +       .preferred_default_local_cpu_port =3D b53_preferred_default_local=
_cpu_port,

More a random thought than a request for change, I wonder if we also
should explicitly initialize .port_change_conduit to NULL along with a
comment that secondary CPU ports aren't supported, so it's obvious
this wasn't just forgotten.

I first considered a stub that just returns -EOPNOTSUPP, but that
would make dsa do a lot of work before calling .port_change_conduit
(and then undo it again) instead of failing directly.

Best regards,
Jonas
