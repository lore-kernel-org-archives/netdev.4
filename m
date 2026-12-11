Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011246;
	b=TP5xHcT/Z294C7ig7DEGzPOTcQFBJxGUhbRMhvrX4MSfS50suKNitTJR8xFmbMzmVi72
	 46/c2RIDQYHtt5qRpzWlQ01vZLvcFieWF+igdmyxk/3qGsybCVGr5wuV6wSRLuEou+d/d
	 Ho2R4guW/km3ul9dNHI72kVYxQ5pTil1ROz7RDngMjuLP61T2OtbuTRwpoVFNHK2IdfCB
	 6c75XFs4GnWUOp6GH9pPZtsyfYxL4LGrttgb3t5TFPG4Q2VpjsJzMNGtrSrJU+bK4PPWM
	 ZA7h9DAa2eoRNp98murXmJPU5/r6xjZ6FBLLVpwFlmBwHMN7FV8fKzr+w8alU9KX0qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HGXmlTQv23sKAc+LTHTVORQPDSfQHYZBSMHvk8aHzc0=;
	b=oDRq9cirGuMJySML+acyEsrUtu5fOsxbxNXIVqtvnyBUGlwG1BxcheKON2Gk9kgreZ+N
	 gZgJbhS8vmqK74CdBVXWt2wZklh+j5rEJBJRp8hc8kpsmllobl66j2ABFDFUr8lVcmnRd
	 PSKNJvG7poTNkigx3EPEXhFNffagsbpAkiEqAu6iX181rnIyhMhZOCf80q8t9/r5W5Uwe
	 EPsd1ixwvrBgCqhWcVR7Zpo/YtaFBCWXsNRjF357CTjE9v7JVdAaZJHt/QLBRZoo04JMn
	 hN8b1t+i+1Hn9iAI9nhok66lDMtyVJYyfiYg48t9f48SmLGZj+JfUFzVqKfBN2BtctA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMJPctYo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C6A606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMJPctYo
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55410acdb0so183968366b.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:47:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797011245; cv=none;
        d=google.com; s=arc-20260327;
        b=B+UhsZJyznz46o4UUtFUQb8bmO4FKMJm0TEgDlUrsMDUicZ7VFWDxveLgG66FT7iWE
         Bgyg+NuuwypUjNdK68ORr3Hc1F/7hoc4kFHZJy6/MeSe7mio3No9I4BVRopCgtx79W3d
         YQTzL3t0xGpfnHXnBtB40GqdVA+xDVkysazEsdccCilcHUFvYVYQpIz+TYcUOze1avy6
         8G/42YLOIDW5+yJ3+PbtEtduObhzJcvGAWkeK0PbyPprsYXWmrGux/z0gra9Tl0Q5f9f
         aw3R6ZBfe/EiUKB25xPzvMfw8KLCRjNHopZ59NlkasLHVkqrVOME7iEP5pm3OucAFcNY
         0YDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HGXmlTQv23sKAc+LTHTVORQPDSfQHYZBSMHvk8aHzc0=;
        fh=TZQ3arl2k+1Oy4VFZOazNVb/U4+ZeaDAmqEOncsJeHo=;
        b=TTDUNM+EgaV43szeTVXj3nw1S5+IYV3qTn/RzpFIfNDPHslh14vOf0mML/PKjFZLvO
         6czT1o2OX13kYMXAixl7StWWZGOa3bC/KUrSk12cAIojUoGg1fSRIAvhMlLX5ZXxDc5D
         N4X0yidE9bhGv5qs0R0fZ/+4mL5bGTRADhHCVFz0zf/tCWesMupuEkJPGGeMsYOshhwe
         FxpzMZCote2RQuoKFW8CccbujEW9KI3EQatcBAuKrMxjsUAcfvwxWp0ppL9a6O/fUx+i
         OkbNhkoXS2kLSI+bwV7fg81sRwkToLXIOE4w5XaH5+Z9vszlhiSEaUdCPZuAxWHKrhou
         nNig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011245; x=1797616045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HGXmlTQv23sKAc+LTHTVORQPDSfQHYZBSMHvk8aHzc0=;
        b=KMJPctYoVkXRJmkBJainAfPX+SoklRUxgELo8L3IGffzNDSMIgxx6ZhhSzdR6H0Kmx
         0EiS1htDE5stqYTmozcChiNJXYijOBU39VGTYN0yHtS5i7+ubWh/ZU2SuL4d5eQEk59E
         5p8mRgCenSRqK/eprqYvpNfocELEWZnd4wuChB9vD8ou0DcAkrfYpMAjRxiEzd3clK7g
         5ZFIJHLDAedQJ3JPeVYV3o8dbtiCph4aFiysh/lLX7ciKPSVTdpBurt9TvV5Jel8aOR1
         t5EIxOHqL77NCUj6HtUbJ/Ruu1s9pFm1K6GXqP/48lPzE3vSpJKgpw5oJJHrb9LZ0X49
         dCcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011245; x=1797616045;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGXmlTQv23sKAc+LTHTVORQPDSfQHYZBSMHvk8aHzc0=;
        b=xeA+gWX6d2UDSmjbAraoCJUbWJFdB+XavZsXwi7tLZ0uaWrGaTSb/et317EMBl3oM0
         /+DMMho6DAE5cTXTOTwDP4NNtAnW1PXCI/k97nk7OwUBB/MbdrVJL5XmH1rw21DVIaA2
         xCPhtgtxS0SmElyZ19wJZ6Jr85UGZKjXHabutzy0JEtqTBPoEItpdh8PO+rqLp/pRKRZ
         UH7Im/Ddo7AFqGiquHpfdzjYXdyXeZ/H2WymNszO1/X7BBtCdKo7YMmHAPtWAY3BMM4o
         UYfJoJHPWcHhUcUyIdLrF9VMidrRHH09CloRZyT5MT/0brpfrMrBSYpJAPUqZjppx/XA
         CYfg==
X-Forwarded-Encrypted: i=1; AL+hErE5e8AZsCRZZzQCJ5haGB2otKTqHnlXk2OZmWDTAlwQRvjD30ZAOAufYX+OTnSdNWHEfLwvcSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYoVQL+ZSltADzja/7EseNS1mtoHMaLoDH10YsL5PB2Hr1H5CZ
	PmcCjE4FxFX2T/yXasiQHdDkTFRitH09zJCO7N5T8HuzY7rfQ7J8KY8/HG1hbKZHuZv9n8C0f1I
	AkcFR+ZGsYzDp4h3Ae0DQ1NW/U+fzDG0=
X-Gm-Gg: AZFdTZco1IkPdyI5hD16oTgDAbGDKYWluO+P7sjukAaaDw5sjW9kRh8exQFfe+Yoqgs
	+GxFQ0gvM0EuYU1kRakD3jlF8hBzj5UOQ63OZlvB0d1wPDQLsdzx5FkUizITSrLxehAAyPNQuw1
	I84flk7jyWpDLCm6KB2+jnTv4E8e/veDEx3jh9Nio8jHz3Hi6x78gY2Q1rkoTPkZPCu77/dBLPx
	gDIh05E1si+SX5dhKrXveR4v8xGhXqesFnNXAUGTldAx78DjjrKG/tkEyplJQfXzaS4fBCyRybG
	vOZml0vSWwBId33/jDWJYTA3JKO+KrGaMpB7ZcR2q8/Y3s/f5MRx+VsCpab/MXysX6K24WMg7vK
	UDieBUzB0czgAqiAb87nbeDnlkq0BHk9tDuXksVHOW2Ba1+0/Un8av7veB2UKH9aJLovkhYkytF
	YBxRVKQFZ8y5Cp8frYoQqpSnF17KlstyOfxm+wZx6JACf6
X-Received: by 2002:a17:906:4785:b0:c55:cb9a:e7bd with SMTP id
 a640c23a62f3a-c55d114762amr240737366b.21.1797011244507; Fri, 11 Dec 2026
 09:47:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206140711.2753350-1-pawlik.dan@gmail.com>
 <9f39471b-8225-4baa-9916-102b9980eaa2@3e8.eu> <CALC2ApjD1HWftdySb0aR24VGH0QTRgrGd4R4j9Wk1G6_=MkbSw@mail.gmail.com>
In-Reply-To: <CALC2ApjD1HWftdySb0aR24VGH0QTRgrGd4R4j9Wk1G6_=MkbSw@mail.gmail.com>
From: Daniel Pawlik <pawlik.dan@gmail.com>
Date: Fri, 11 Dec 2026 18:47:12 +0100
X-Gm-Features: Aa3M54p7DepcbZz4KZaF8hlHdyCr_QdqXQs5sfRmUB77lcai1of4jqxUqANuYH8
Message-ID: <CALC2Aph1LyPQDQ+fW3bsZM_cqh4k--rpwxpsL_OfFyEDp9f=6w@mail.gmail.com>
Subject: Re: [PATCH net-next v7] net: sfp: probe RollBall bridge with one MDIO
 read before the PHY probe
To: Jan Hoffmann <jan@3e8.eu>
Cc: kabel@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, willemb@google.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, petr.wozniak@gmail.com, 
	maxime.chevallier@bootlin.com, olek2@wp.pl, szymon.datko@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jan,

A correction and an addition to my earlier answer, after looking at
this again:

- With -ENODEV, _phy_state_machine() returns early, before it
  re-queues the poll, so a polled PHY behind a RollBall bridge would
  stop being polled after a single timeout. With -EIO it would WARN
  and go to PHY_ERROR instead. My earlier reply only covered -EIO.

- 0xffff is also what the default mdio-i2c read returns when the I2C
  transfer fails, so RollBall reads follow the same convention as the
  rest of the driver.

So I would keep the check in sfp.c. Does that answer your question?

Andrew, I kept your Reviewed-by from v6 as noted in the changelog; the
only change is which read errors are retried. Please say if you would
rather look at it again.

Thanks,
Daniel

pon., 7 gru 2026 o 07:38 Daniel Pawlik <pawlik.dan@gmail.com> napisa=C5=82(=
a):
>
> Hi Jan,
>
> On Mon, Dec 7, 2026, Jan wrote:
> > With get_phy_c45_devs_in_pkg passing through -ENODEV, shouldn't it be
> > possible to fix this issue by simply changing i2c_mii_read_rollball to
> > return -EIO or -ENODEV on timeout instead of 0xffff?
>
> For the probe, yes: since f333eb1ccd33 get_phy_c45_ids() gives up after
> the first MMD returns -ENODEV and the MMD 0 read, so the probe would
> fail after two timed-out reads and be retried.
>
> I kept the change in sfp.c for two reasons:
>
> - i2c_mii_read_rollball() is also the read_c45 of the attached PHY.
>   Today a bridge timeout there returns 0xffff; as an error, phylib
>   would treat it as fatal (phy_error_precise() WARN, PHY in error
>   state until the link is restarted). The RollBall fixup comment also
>   documents the 0xffff behaviour while the module boots.
>
> - It depends on f333eb1ccd33. Without it the first DEVS2 read maps the
>   error to -EIO, and a genuine bridge that is still booting would end
>   up in SFP_S_FAIL, which is the regression that got 8fe125892f40
>   reverted.
>
> If Andrew, Russell or Marek prefer changing mdio-i2c instead, I can do
> that in v8 and test.
>
> Dan
>
> niedz., 6 gru 2026 o 20:25 Jan Hoffmann <jan@3e8.eu> napisa=C5=82(a):
> >
> > Hi Daniel,
> > > - Treat -EIO and -ENODEV from the read like 0xffff and retry, as
> > >    get_phy_c45_devs_in_pkg() does since commit f333eb1ccd33 ("net: ph=
y:
> > >    Map C45 probe read errors to -ENODEV during bus scan"); fail only =
on
> > >    other errors. Returning -EIO for every error, as v6 did, would mov=
e
> > >    the module to SFP_S_FAIL on a transient error (Sashiko AI review).
> >
> > With get_phy_c45_devs_in_pkg passing through -ENODEV, shouldn't it be
> > possible to fix this issue by simply changing i2c_mii_read_rollball to
> > return -EIO or -ENODEV on timeout instead of 0xffff?
> >
> > > ---
> > >   drivers/net/phy/sfp.c | 18 ++++++++++++++++++
> > >   1 file changed, 18 insertions(+)
> > >
> > > diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
> > > index 915156743701..0018e92d0663 100644
> > > --- a/drivers/net/phy/sfp.c
> > > +++ b/drivers/net/phy/sfp.c
> > > @@ -2249,6 +2249,7 @@ static int sfp_sm_add_mdio_bus(struct sfp *sfp)
> > >   static int sfp_sm_probe_for_phy(struct sfp *sfp)
> > >   {
> > >       int err =3D 0;
> > > +     int ret;
> > >
> > >       switch (sfp->mdio_protocol) {
> > >       case MDIO_I2C_NONE:
> > > @@ -2263,6 +2264,23 @@ static int sfp_sm_probe_for_phy(struct sfp *sf=
p)
> > >               break;
> > >
> > >       case MDIO_I2C_ROLLBALL:
> > > +             /* mdio-i2c reports a RollBall command timeout as 0xfff=
f, both
> > > +              * for a bridge that is still booting and for a module =
without
> > > +              * a bridge. Retry after one cheap read instead of a fu=
ll PHY
> > > +              * probe, which times out on every register under rtnl_=
lock.
> > > +              * Like get_phy_c45_devs_in_pkg(), treat -EIO and -ENOD=
EV as
> > > +              * nothing answering.
> > > +              */
> > > +             ret =3D mdiobus_c45_read(sfp->i2c_mii, SFP_PHY_ADDR_ROL=
LBALL,
> > > +                                    MDIO_MMD_PMAPMD, MII_PHYSID1);
> > > +             if (ret =3D=3D 0xffff || ret =3D=3D -EIO || ret =3D=3D =
-ENODEV)
> > > +                     return -ENODEV;
> > > +             if (ret < 0) {
> > > +                     dev_err(sfp->dev, "mdiobus read returned %pe\n"=
,
> > > +                             ERR_PTR(ret));
> > > +                     return -EIO;
> > > +             }
> > > +
> > >               err =3D sfp_sm_probe_phy(sfp, SFP_PHY_ADDR_ROLLBALL, tr=
ue);
> > >               break;
> >
> > As far as I can see, that would make this call to sfp_sm_probe_phy
> > return -ENODEV immediately on Rollball timeout, without having to add
> > the extra check above.
> >
> > >       }
> > > -- 2.56.1
> > >
> >
> > Thanks,
> > Jan
