Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122392;
	b=Av+W/dbwSuZILS+Q5kXjJLxMvqic/Kph4/uduByTk6Lz52ZkqM7mR9cl9A0QPbs22FRl
	 xmxRODP5051r0iztLNhrBeunTkvjwU6GJ7Ab9vH5ppQWpJSHDb1t9Qmyv/zxeZRgdv3Jh
	 G5YNBWZB6KcQ94z5/7Ig/UcspBGiZVEpZhELkl1C2qWmJRHuz5AdfGwQ/Nilmf9LIdVpL
	 IKgCi/Pu3TelYqaYfxjA1IJL4P9Rx9i8BP+U3vLt5eRXOUQZYlZYrQEdkrCm7qwUGKcX4
	 +JQ/hP9rvMrcITR7cN+14MkE5xKCWmVihgQ9WqX291S2XsRV3wblp5xVRxGDfKsoWMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
	b=1wiSGlsqTfBSa3BNibGv/2qvJjDDBA673hWDGTvOfkQckw+vBBl+F1MHq0FKsjMYROdK
	 0cnbaCnBZlQmIIqstXU8KlgqXHFqAdSZqrxVbkE7GcK4C+qyI0FDtTV7AQSFjSWqAvA4z
	 cM4hSB8jNVhfCFtfDFDKE89jaUfEWBt/fesz2jMndOtEL+ZAMaNrP1XvdFXH7lVdh1eh2
	 I5Qu9WdyqO5NhsnYwyjg9rwy8GhTRFDiJrEVOb68dk3pqAEQtv+FKLuTkTh2Z3Fvml2yj
	 V/OCwdRGkDI4f3sbEW6Iykzb7f34dH7j6CpiKL5cejrdeWvlVAaoe1+PGdfrWY7o1Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK38D0wf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5881B606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 10:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5881B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK38D0wf
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so119506365e9.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 02:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122390; cv=none;
        d=google.com; s=arc-20260327;
        b=hYV/glpoJ0ZxAGJEegqxchVycSXsHDBu4pYJu1CMfnjNhP/pgBui4/raIi4z6Gg5vA
         Joy4Zr1tvujCUf3kOGXirTqM/tKjPwBULQQEwivNljF3/Iiw23YgeKEUAUwVieXDhmv3
         UfLBJ62RwViMmB4Bkf7kz49KRGOefR775BmdvbfA/EXZcwVIHpKpgYFK9MEYtHHhYD8F
         mFjx/8Ms1PRejvZznR00Q5U+vXGFX1zrjI+xBxrRfI7YFPEEuMhYeRgUmVnJuXHbN2DM
         Kix0i9ImKyLn4W17Eln6tY4W6R9X6+Xwk4e0YhfD9CfLQNfw7hvLYnlRf8IXg5UveRSj
         1w3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
        fh=99rJ0ze8CpPfr4Hs0BdmnDCVSiH/eYJWOZ8e3TGCHB8=;
        b=n523UuciqaS7waQnfc00L7IFNUOf7CpeTdNyrFooR8fAn09wcj8BHO0ZWUHtin12ct
         +Q0VVtfn4ms5EqZtAjaRNqXUkf8RPFtB7SPC33mBEdbCu34UYQV/BmUuccX5y4WBDMhL
         OnE1ZS2l9ACFUq7scFs4ysxfhrEFKkA9JaYw9G8XFIXwmSvZaJMjFj66Oa47cJ+AaHZs
         bmr/f4WCh/9b9kKefozK5Tqi+DyNgc8Xb7/JXR7VmVxyLky5UilbT0dJveqbAlM8ulPY
         hV5m0qys7ex3zTn+xvICrqzsGdLxePXF9MZfhOvdJ51pLv+B3zEfZu/wi+0DtMex+qCK
         kLXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122390; x=1796727190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
        b=WK38D0wfetUziDPaXdEgUNNx1qzMoLB/8gE0CUJYVHOGiYwglvuL/eV7IgsIWB8s+e
         KhdlPMP0MeZKzu2sohfej9Q5nngY2UOSGbI5AueaT1XCF4V7GTkh+9ECi3WMxNDv/Uln
         DKDM53BeQm0cuJEKA4T+DW2opsEtDNwToY5kiutX0EONBZBQcPKl+L4B8twUfxGpIzrD
         fWdiZMuny4VneKmphN/YZQFiecsogZazQqlwH5aKv68LDYKCoJjcFQpS6+oB5qGgp0Ww
         gcLDHX+n89jvTEEW9NUiG0qkccg5pm0lrpVy740xwSvVJ2uwI5LdMijrGfCDED6eB32x
         vb0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122390; x=1796727190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
        b=TWmQC8cqc/VnXdv7NWFuKyl5JITWvo2DcuDDIpIqPYmR/ry1rvFS9d81TGNQDbbfz0
         p6A1qSZ112rPmbvI7yeWBFpYOH8PJuI+/bGDsTVV/ivAa2VZ+0lUujgN/8EIa6UPyPWg
         6vkeNvQT2k5Xh5HTTNdYzPC0ibSthhc7U2SK9iBof4H3WB/W+A/0JTkn+eF3TqBuRDKP
         BWzb38bHPPJ5hxPXe1AusJXbODxsD2EagcRBX1TtpPHGYgJjyHsNdf2FuhBqHGg/qhuW
         CK/NH68gDzeYOsgz/XPcjGadoXuEYlNx9kpEoohuuylAx2Zp4AH5Loe4m4xPIrqgHtc4
         74ug==
X-Forwarded-Encrypted: i=1; AL+hErHirSnCyu3TOu/kflcCA32Zm6dSSgDog6uP3WJFmMnvrUk9A5I6fNfIMiR1PR/TZAkPn4pGbps=@vger.kernel.org
X-Gm-Message-State: APuU4Z8E/bic8HRs7qdPmuKB9UENy3+1H2gum9WVnDK9TiK6DIzSa7mO
	kwVErGiYQibYEg7XyNNm105WgJf3S3v/q4XGQcbvq+okdyLfQL5nO1NPNxQk1XiX22ZLndfPTmE
	NsJUo+1eWRBfZGIiS3HqLVPrg5RtBt3g=
X-Gm-Gg: AZFdTZcGY/4j2dsgSf1bXNe3huSgPgB34UXQ96yV4aCdCkWaqPTxcGPlxuvr5KLLArF
	IonLbJUINJBh9GcUR00S+Qb7+p57MAGtH0l66BvHRcXS+wXOa8Iz+87UYl7SKRXqXDXpUUgaawT
	4a+zPait+dppzOXv9hOTzrjH5rlXDGtagAisPuVBnWd5DOppiwWYkagbWAf7YZbnkPni7YvEg7G
	oC/az2spCeb5cVXwsdhbrd76DpVse92Sw9uHIJ1hcf0+MP0cwm6BTc9nS1EUrC1hdu9fZLcrHwh
	rXvM5U697SPofWLXu5fQP/rdexXGPSk6S2bUg8BOqKePAMfadZBy8N/vHGr4GuYmKorPps9Zmo7
	xNrdLlDVgXAfsKgtVFKLexPZpOhgsxRXu1aU1GUEzoLtkRNI8i2IAdJFOsrcCf9B3UW1veQnn8V
	jN2uUEl98qFI+yg3piYh8MrenrE1z7ZCXzcTo4k6DGz7RoTh27jTiXUGB3LA==
X-Received: by 2002:a05:600c:46d3:b0:4a3:12fb:1ee7 with SMTP id
 5b1f17b1804b1-4bb88812c9dmr757002055e9.25.1796122389574; Tue, 01 Dec 2026
 02:53:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002549.1908299-23-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <179548718931.3135.3714317987961155691@kernel.org>
In-Reply-To: <179548718931.3135.3714317987961155691@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 1 Dec 2026 10:52:43 +0000
X-Gm-Features: Aa3M54pe5-F1ayrzblB9romssHj8KHNhPNVFmc_O0CNd_IOAq0CbqIz8ZsegeiU
Message-ID: <CA+V-a8ugSnbPruPU-o-SuqzoCwBMWDSPVsshoqzUBrdXoCFEWA@mail.gmail.com>
Subject: Re: [PATCH net-next v5 22/24] net: dsa: rzn1-a5psw: Keep MAC TX
 enabled on RZ/T2H
To: netdev-bot+sashiko@kernel.org
Cc: clement.leger@linux.dev, andrew@lunn.ch, olteanv@gmail.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	hkallweit1@gmail.com, linux@armlinux.org.uk, horms@kernel.org, 
	p.zabel@pengutronix.de, geert+renesas@glider.be, magnus.damm@gmail.com, 
	f.fainelli@gmail.com, ralph.siemsen@linaro.org, 
	linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, prabhakar.csengg+renesas@gmail.com, 
	biju.das.jz@bp.renesas.com, fabrizio.castro.jz@renesas.com, 
	prabhakar.mahadev-lad.rj@bp.renesas.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 2:26=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] This patch's stated invariant for keep_mac_tx_enabled SoCs
>   (RZ/T2H, RZ/N2H; the next patch, "net: dsa: rzn1-a5psw: Add support=E2=
=80=A6
>
> --
>
> net: dsa: rzn1-a5psw: Keep MAC TX enabled on RZ/T2H
>
> On SoCs with keep_mac_tx_enabled set, this patch stops clearing
> CMD_CFG.TX_ENA and gates port transmission through PORT_ENA.TXENA
> instead. The TXENA bit is computed from both the STP/admin state and
> the link state. CMD_CFG.SW_RESET is no longer written during setup, and
> the probe path pulses the switch reset line instead.
>
> > diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.=
c
> > index 751d03b0bde4c..86d5b9d52f8db 100644
> > --- a/drivers/net/dsa/rzn1_a5psw.c
> > +++ b/drivers/net/dsa/rzn1_a5psw.c
>
> [ ... ]
>
> > @@ -996,9 +1037,22 @@ static int a5psw_setup(struct dsa_switch *ds)
> >       dsa_switch_for_each_port(dp, ds) {
> >               port =3D dp->index;
> >
> > -             /* Reset the port */
> > -             a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port),
> > -                              A5PSW_CMD_CFG_SW_RESET);
> > +             /* Gate TX on link state only for user ports */
> > +             if (!a5psw->of_data->keep_mac_tx_enabled || !dsa_port_is_=
user(dp))
> > +                     a5psw->link_up |=3D BIT(port);
> > +
> > +             /*
> > +              * Writing CMD_CFG =3D SW_RESET also writes TX_ENA as 0, =
which
> > +              * must never happen on some SoCs. Their switch is reset =
through
> > +              * its reset line in probe, so the statistics are already
> > +              * cleared; only disable the MAC receive path.
> > +              */
> > +             if (a5psw->of_data->keep_mac_tx_enabled)
> > +                     a5psw_reg_rmw(a5psw, A5PSW_CMD_CFG(port),
> > +                                   A5PSW_CMD_CFG_RX_ENA, 0);
>
> [Severity: Medium]
> Where does TX_ENA actually get set on these SoCs before the first link-up=
?
>
> The new reset pulse in a5psw_probe() puts every CMD_CFG register back to
> its hardware reset value:
>
>         ret =3D reset_control_reset(reset);
>
> This branch then clears only RX_ENA. TX_ENA keeps whatever value the
> reset default gives it.
>
> The only code that writes TX_ENA=3D1 is the full register write in
> a5psw_phylink_mac_link_up():
>
>         a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(dp->index), cmd_cfg);
>
> Unused ports never get there. User ports get there only after their
> first PHY link-up, and the CPU port only after its fixed-link comes up.
>
> If the RZ/T2H / RZ/N2H reset value of TX_ENA is 0, would unused ports
> keep TX_ENA=3D0 permanently, and user ports keep it at 0 until their firs=
t
> link-up? That would contradict the invariant this patch is meant to
> enforce. The old SW_RESET path in this same loop wrote TX_ENA=3D0
> explicitly, so the register does accept 0 there.
>
> The following patch in the series ("net: dsa: rzn1-a5psw: Add support
> for RZ/T2H Ethernet switch") sets .keep_mac_tx_enabled =3D true in
> rzt2h_of_data, and this behaviour is still present at the end of the
> series.
>
> Would something like this set the bit regardless of the reset default?
>
>         a5psw_reg_rmw(a5psw, A5PSW_CMD_CFG(port),
>                       A5PSW_CMD_CFG_RX_ENA | A5PSW_CMD_CFG_TX_ENA,
>                       A5PSW_CMD_CFG_TX_ENA);
>
On the RZ/T2H and RZ/N2H, COMMAND_CONFIG_Pn.TX_ENA resets to 1 (HW
manual section 29.3.6.2), and probe now pulses the switch reset line
before setup, so TX_ENA is already set on all ports, including unused
ones, before the first link-up. The SW_RESET path wrote TX_ENA=3D0 only
because it overwrote the whole register; that is what this patch
removes.

That said, setting TX_ENA explicitly is cheap and makes the invariant
independent of the reset value, so I'll update the RMW in
a5psw_setup() to clear RX_ENA and set TX_ENA.

Cheers,
Prabhakar

> > +             else
> > +                     a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port),
> > +                                      A5PSW_CMD_CFG_SW_RESET);
> >
> >               /* Enable only CPU port */
> >               a5psw_port_enable_set(a5psw, port, dsa_port_is_cpu(dp));
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261120002549.1908299-1-prabhakar.mahadev-lad.rj%40bp.renesas.com
