Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796625510;
	b=02kEDrlScxsgM8fSM2MrNon0sDS0XL1raGwWizeYHsXRG8Ln5sFRRaXhHzKGvsUdLNTH
	 s9eg73N2uigLR9UV7tZ8dKUJ/xkbM4vmH42wUxCeMIzbCyaZk0OPuA2U8B5leoSM8Av2z
	 5papfYGLGfDYeLvpUKHDG69oytNw90KNg5XDVXWn0FCL/n802mReS/xqxoPJO6wSGWieN
	 seUefkpCEgLL5TrPKLHcA2yuQ/POdRcUeHxCv+s6K1ZVe2SQrNSGeiUcft2IYwKy7ouG5
	 4shvcgeVwgksQBtrjHorNc201Xjvf62F/dYsjdpz2QRIOOzC5E2RZ88xhkZVr4ATzZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SGACfF1PHfpDtFkWj1sK6WmnNbLtVmsUVYzMUOHyJ4o=;
	b=YT4hixp2YWuOgkVxxSZF+pRzZK5lb4bxKGPCZzJdroQiHLls7QyNGLnfd7Laj0dl4MZY
	 GYZJEk5N+etC60dZ6jh4PCUmIYa4wqHnxiknB+q+AVG5rE0t5IESCcLQKf3mIj7sxcc+E
	 cI/YTI8D5+Z3E2ThmMa1augcQk3hLLntNGN1y/NQntx3rFRnG70dUAD8/sJ1amG2A/BN/
	 M58thN5VQ+ZO2QwzS4JuZgV+2dVEl9WjzPoxGBZ+xMcMw45m10UzryeoToXOGaYwNj8oi
	 PKKsXgdQRJF7BM3I2vSSK4HOpAFYsRPd95LJKnc+IkVf5iGfxNLsdDMuxmALPsJar9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgLFPqEp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA597606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA597606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgLFPqEp
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso3419216a12.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 22:38:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796625508; cv=none;
        d=google.com; s=arc-20260327;
        b=BY/z1xssW7Wrtz7yZ161d7Z/7f59NxemZOBX0tZjbPaNTlnqfB5I+a1qlfhmcuF97/
         qwn3T52Xwm7K8kL0c65jZIRy0DxNcHeE+vgmDkGq+IkLc0Ke5Q6NZxIRVRYnbMZ8gpaz
         IH84jyNqws+qaWjlkM85kvdBJO12c3JEcGzMCR/66jqOHJ6exIVYO+s5uQFl00qt7d0+
         lxCmj15o4IOFJV9+6Oe8uwdxAF3c4sPH1m3Q6/TL7dTkmrdCLLPXs/7jNSBwqN6WOwv3
         KlcjMBlEHo+coZyqHtBpopTM+MjwdyDwAc9zg2fYccu1LYfGv8OlFhoX5PiXlBq+HvtL
         WgXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SGACfF1PHfpDtFkWj1sK6WmnNbLtVmsUVYzMUOHyJ4o=;
        fh=QFe2UH2FYFHImSxVzUl12ObQ1VDiR8MqWKBgiri2Gi0=;
        b=B6J/zTbDvTaKx+NC/I3etIEF74ucATYALWJjWu7Qj2Blh5eqHrXGFVHyZWUMwiuNff
         07rzIT4LYaB8dWujMqhyh8F6thP+HlUNxPFXDsDxN3x6Al45B4RKkLTKXoMJZXdQJ96a
         17GTiE2+FIoZtBzU1dc3qAe+sW2HXl2Uz7u7tTYpF1c164W3bg2SBU6QCvk+xDpPJWN/
         7g/8+NxE4SyVD/xApCsVRa72pVxnoJCG/hqMJ4NwwLI2KlSHwWsH5BafsNS318XYtzlr
         Wn6db5GZT13S6mt6tGd57pqp5SWACZ9LKMrnARlBiUGobNEXrRNejYhYv5kY9X8oCsZ1
         g/7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625508; x=1797230308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SGACfF1PHfpDtFkWj1sK6WmnNbLtVmsUVYzMUOHyJ4o=;
        b=JgLFPqEp0V2Ze4Kbe37hrP5ZsNz5qF4mDO+G/LhF7kA1f6KOB1MPOmeJD4NNrwnz2P
         3pcoDTyQYQDIk7nw7JVBCdbC2U3qw3fJkSe2+E5tbhd5rtAtO6/7oiSQjqxDb4j5aePL
         L4JXuoPPE1RqptqR/eyac3PAgZrsH0vJolDNzWDLfLe/2KQ1f9J7qzm+cRMYf/AZePkP
         VR5SZFxrHOr6aszUwA2TaqULdHmhbp8UsQbTBFXiniwSXm+c5HhDA/yl7MJJ0T5NLzLh
         AHmYiT+v8NVH8gyUoHKToRtMd+Tbc/2jtuaY/eSmv/K8/sx3Ebly7xNhebvjyxb3IQfB
         QpdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625508; x=1797230308;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SGACfF1PHfpDtFkWj1sK6WmnNbLtVmsUVYzMUOHyJ4o=;
        b=d+4xzfyIp9yawxoHSDhWwH5wvil3Tz/uZw+u7Qno22JNrjSDypo6OfnO0Nj/hg3Y4X
         naqzph2Bkz7vF/VoptVoBG/uNwFa1QbWR/EeKdP90uHQvY10DCUVmOyl1RHrOhI4m7eP
         wixaIx32aMxStmcxaxm+IDVpRhGvhoNOO6xXcuKyVqCpTwLLP3bWPtVOYIQqfnvor0th
         QmaR2GiuS/7x8JTifNgAAXimtSxyNe2tNexUNRrncwKQV3T0yUKbamUo4OkE5yKuCTjE
         PAwsdlMYapYZBTQnxP4s30meHRNhdfzRyApOtZ+byZMnC0c+6bVDSqE8TbWOtfarLSWW
         hpZg==
X-Forwarded-Encrypted: i=1; AL+hErGBAuMVPpqbirTDFY2xW3KjpoT96yaA1v1YUhwWt2bN5yuVnup05bFy4aOFsU7VNdDYMp8ywpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa70xy4M7GZcPDgijeZLMxqGUfl5aaFpry2y3+ojgOsMJkmJ5s
	7f9evWA5SzuT7DSEGbbaBKv39YhxWbPnBNTnsRo74ZBVmzQeKLr8RG6FT987eD8IAlCdISRg/Lr
	WCemK1FvxOKyjWQ3lZSYU3WNXoBBKKVo=
X-Gm-Gg: AZFdTZf1tskE3vYpghYyH5GbVAOzBtu7zuR7bjOynZwRXVVQAX5NbO1wbrHiqCMsUpO
	u/FlWG0PtDPg8tXd7726sqbeYY/oQvGfRSx5HWoOxGAfOCM19M++0YT/K8hny92RdN/Mo/8KlM2
	/tvN91xfLsNfK3Ssu5mdpzdRVyJI0ZTG/tKLAumNHjvoVh9+0NVlA72XgvhXtUxI85qZ6sh95gb
	4Hua0ho5Ne8Xf4tIt3ttXq+q+L/IoxJJjAUzGtgFAySCnIBm/yIDINVG3Rt0D8BTSf0UVlJujQk
	R6D8wqFgdiMtVB9PyHmKkp92YV7ng4HnSwKLZwK5OgqI9ZOoDlA22CEbe1YJ4Rj1qm9DHESXm28
	EdCVOLAQCepYSiWZLuVPFnL8RG4wTgiaqnuvbUv4zmxL8DJJqaDCHx5/L/Pv1ehqBfjojzE/EYh
	9624h5eZ4z/S++3n0+i3VpK6Q=
X-Received: by 2002:a05:6402:11cd:b0:6b8:6d68:23dd with SMTP id
 4fb4d7f45d1cf-6bcc04e62dcmr4414951a12.3.1796625508003; Sun, 06 Dec 2026
 22:38:28 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206140711.2753350-1-pawlik.dan@gmail.com> <9f39471b-8225-4baa-9916-102b9980eaa2@3e8.eu>
In-Reply-To: <9f39471b-8225-4baa-9916-102b9980eaa2@3e8.eu>
From: Daniel Pawlik <pawlik.dan@gmail.com>
Date: Mon, 7 Dec 2026 07:38:16 +0100
X-Gm-Features: Aa3M54obcK9Zepe2nztIeAmwtF5HUdYg4S92hZXbsplZAXg4DtMRQw6zjbqxsSE
Message-ID: <CALC2ApjD1HWftdySb0aR24VGH0QTRgrGd4R4j9Wk1G6_=MkbSw@mail.gmail.com>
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

On Mon, Dec 7, 2026, Jan wrote:
> With get_phy_c45_devs_in_pkg passing through -ENODEV, shouldn't it be
> possible to fix this issue by simply changing i2c_mii_read_rollball to
> return -EIO or -ENODEV on timeout instead of 0xffff?

For the probe, yes: since f333eb1ccd33 get_phy_c45_ids() gives up after
the first MMD returns -ENODEV and the MMD 0 read, so the probe would
fail after two timed-out reads and be retried.

I kept the change in sfp.c for two reasons:

- i2c_mii_read_rollball() is also the read_c45 of the attached PHY.
  Today a bridge timeout there returns 0xffff; as an error, phylib
  would treat it as fatal (phy_error_precise() WARN, PHY in error
  state until the link is restarted). The RollBall fixup comment also
  documents the 0xffff behaviour while the module boots.

- It depends on f333eb1ccd33. Without it the first DEVS2 read maps the
  error to -EIO, and a genuine bridge that is still booting would end
  up in SFP_S_FAIL, which is the regression that got 8fe125892f40
  reverted.

If Andrew, Russell or Marek prefer changing mdio-i2c instead, I can do
that in v8 and test.

Dan

niedz., 6 gru 2026 o 20:25 Jan Hoffmann <jan@3e8.eu> napisa=C5=82(a):
>
> Hi Daniel,
> > - Treat -EIO and -ENODEV from the read like 0xffff and retry, as
> >    get_phy_c45_devs_in_pkg() does since commit f333eb1ccd33 ("net: phy:
> >    Map C45 probe read errors to -ENODEV during bus scan"); fail only on
> >    other errors. Returning -EIO for every error, as v6 did, would move
> >    the module to SFP_S_FAIL on a transient error (Sashiko AI review).
>
> With get_phy_c45_devs_in_pkg passing through -ENODEV, shouldn't it be
> possible to fix this issue by simply changing i2c_mii_read_rollball to
> return -EIO or -ENODEV on timeout instead of 0xffff?
>
> > ---
> >   drivers/net/phy/sfp.c | 18 ++++++++++++++++++
> >   1 file changed, 18 insertions(+)
> >
> > diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
> > index 915156743701..0018e92d0663 100644
> > --- a/drivers/net/phy/sfp.c
> > +++ b/drivers/net/phy/sfp.c
> > @@ -2249,6 +2249,7 @@ static int sfp_sm_add_mdio_bus(struct sfp *sfp)
> >   static int sfp_sm_probe_for_phy(struct sfp *sfp)
> >   {
> >       int err =3D 0;
> > +     int ret;
> >
> >       switch (sfp->mdio_protocol) {
> >       case MDIO_I2C_NONE:
> > @@ -2263,6 +2264,23 @@ static int sfp_sm_probe_for_phy(struct sfp *sfp)
> >               break;
> >
> >       case MDIO_I2C_ROLLBALL:
> > +             /* mdio-i2c reports a RollBall command timeout as 0xffff,=
 both
> > +              * for a bridge that is still booting and for a module wi=
thout
> > +              * a bridge. Retry after one cheap read instead of a full=
 PHY
> > +              * probe, which times out on every register under rtnl_lo=
ck.
> > +              * Like get_phy_c45_devs_in_pkg(), treat -EIO and -ENODEV=
 as
> > +              * nothing answering.
> > +              */
> > +             ret =3D mdiobus_c45_read(sfp->i2c_mii, SFP_PHY_ADDR_ROLLB=
ALL,
> > +                                    MDIO_MMD_PMAPMD, MII_PHYSID1);
> > +             if (ret =3D=3D 0xffff || ret =3D=3D -EIO || ret =3D=3D -E=
NODEV)
> > +                     return -ENODEV;
> > +             if (ret < 0) {
> > +                     dev_err(sfp->dev, "mdiobus read returned %pe\n",
> > +                             ERR_PTR(ret));
> > +                     return -EIO;
> > +             }
> > +
> >               err =3D sfp_sm_probe_phy(sfp, SFP_PHY_ADDR_ROLLBALL, true=
);
> >               break;
>
> As far as I can see, that would make this call to sfp_sm_probe_phy
> return -ENODEV immediately on Rollball timeout, without having to add
> the extra check above.
>
> >       }
> > -- 2.56.1
> >
>
> Thanks,
> Jan
