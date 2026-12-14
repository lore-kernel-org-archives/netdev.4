Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272641;
	b=RG29b6QQ0do6q4ldngDxklYgaF2UR5GNbczevC0gX7HNkZiojhG/6eFJcg4Eo90f7qzP
	 yXKgn6Vh7ZYBu5Jz+JQLbn3LAdgiO7gQfKLywr4FMx0r5XgA0SHz/SLvJJXrXCkt4Z/D5
	 9lvRYiHNng/zENTkgtU8CJO3FZc5XTVoNocgnF7qQH46UfYs2fhbwZ3kDJSGsFbPmbYvm
	 czMw4mudX0BZ7Y/OCyiaPldKMAowDw7ZUB+3abnQHmexeF7jc+8RGp9P4OAcoWiYyAubV
	 B3Ffy+1iQdiOGG19RNHrNYmY6BDzOcilDmzRfOAlpCS3zayX4muGEvfHpGuav+hjCRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nTxOM1bWQ+7KrYMjkMJghBnLcTw3pKi6YZCCIN9L8G0=;
	b=loy9dVfDXix7dB9L839OhiLRNnbPEF1DKossqdjXpxIPxgNt4ixnqwqlOpUCOQw05Jed
	 WbpWN37vsEFfM0pvtO5nEHz2C8jIv1+44RC9N2L5ynRgk0yeB0vHFqYR3dBIp4bwCmwhA
	 kfYQ4LSaEpY2qQua3L0TuqKdBaSfeJL2OOHjVRfVJRs+QwuhBc2Ue9hD2miQwrxK+6XC1
	 lU1HRnNWqeWp0LFXPxse/1xoSqAZmgy2+aTml4M19xkdxmldnT2A4qa9JXr6FITcxqtLE
	 RHjgfExnGI15bi5fc1qNBktxBxFh45Wq8maZbsn7s/dTqQV9ojIlPDzYC0WsjwYRhqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6NuWnXi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62476606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6NuWnXi
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91e7fc8265aso43298276d6.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:24:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272640; cv=none;
        d=google.com; s=arc-20260327;
        b=gyO39tcX7GEDMYFDwZ7J44VnonMcv2/11ojDSVOtepod9Z+Z1NuwkL23N/un0okOQB
         75x5Ve5EYYPatUSB2gDrZ2d1u594SHkFRZTryhl7wm4Wm+Afv1Yve0uwqfw0/5xO/70S
         9cFJrp2fodnj55aDgWVhc7v9wDIcLZsEF0x2Fq+fjVQp95cfXgqGZhb7KPIlhF1kyyS/
         hkhQnGMJIVwXhnlRf55xEEC8G5AkjN7vEvER1b/EfXwgKoqinEWIZFxeBfdVDrYl9cow
         vIGfyNxDiWTZasvu/4D0ACg44VHqZZiIaS+/KWKRjiwK7gC84OuiG6tWtin1kgglG4Mt
         CDXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nTxOM1bWQ+7KrYMjkMJghBnLcTw3pKi6YZCCIN9L8G0=;
        fh=mQQx3Px+Kq/cnrw41Yf9L1tL+AtCraVEtzkDReAM/RY=;
        b=TRna5v6/OdDqlQKszkp6z9ndj7IphJneNq3ygc5LbcLobIAcmhutj8GVtvuo89KW3z
         uK0iYQWlQLcwaH+EWSBRyiCMH4f9+XbPIxKrPX9wFnqGQL3FYZGRqmvCesHPM+jh0PJW
         V1TloHaUIvGp4DY+crKOhJ0Z/yclJJX62QKXkULgocspVkRNWVIF45gZUFLIaY3yU2rT
         yMgfY2/sr0DoVuYjsdXKPG7U1Vd4v6vnxqpHM1hWDsKMlDpHHcVuErhM1Z4RSrN7xX2u
         j59DoHCkVzdhWGW8Rb4VWuBVrsLR6lRZwx6zDAWLUM3Er/p17YTRWMmLkHOR/7YBe6QJ
         bmEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272640; x=1797877440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nTxOM1bWQ+7KrYMjkMJghBnLcTw3pKi6YZCCIN9L8G0=;
        b=d6NuWnXijGzlXwFAMm463HfMfq8SjX1IYsUGVrULlaMJiaioDODS53+qwp3WxGLlK0
         B9/g943VlKzQhT66myaFqsMbDZBiCEyALa9McjzlFJgOL/KT/Hdz3m1VZ1IFLfQORpnl
         0R+kmjgba/yed5J0RcjeFm2K0Mttfrezi/MQ3V+bOGpThmSOnjIWNz/u3l9MV92y3BTl
         sfVdFZhOIhrhvudzzVNolJrYcYBGludCtej66f3kXJwEiebe9zb5NksyRheGxSBxXcT/
         z5BPysKlK3y33GIjiKeW2OWLLB8zgLN7wg5/6yt32n3/3U4Dd3rTkU4RuA8MMp0vB3+g
         qrng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272640; x=1797877440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTxOM1bWQ+7KrYMjkMJghBnLcTw3pKi6YZCCIN9L8G0=;
        b=ArF2ghcBquo5TAfTMWVGPCrtQsk/iu8ofnQUtmolpYGJvx7TiOCYjUW6n0FJ+uHIop
         heWsxwmvj9JqLEsYgcwp35eHZoCOddnmCh65+r+MKXQcsnLjuBGhWcLMDRmuPSm9EV0B
         Jl60tzVlNKRv0k5IPco21ooQkIc6pm6m3v7qR5kx6B7T1pbICjmrB50diQAGlxCirp1c
         PvGBMeAVkAgdMJfl8sCVhXAQrleJ/1Pbr9FakhUZNiVdcBz99w7aOqsdeo/p2I8Vh7AM
         x20QleXBCKH6IhVViiiIJNvEeF21iJ6W6N1emPc/qi5Sd6kM7kCttQhpt2wwK+Q8Inii
         MNGg==
X-Forwarded-Encrypted: i=1; AL+hErFri7nkY82Hg65DQcFXWpX4JSc82WPyreeCW/57ARssQEXjdmpLh1+wqlEEAnnRwsGMJoJxIwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsfcGNDUmLTq8iauUU/E69it9ATuFMXjEqxni/dZne7mtqQDDp
	yCVOym0RMISUCaQdiQ1/fCg7sNWfF0ywL1RoYX1S/ilGsNSWnniQY0MerBm6Hfdyc3x3FpO6ET2
	bWe/4ExEIEo6ag2P72x4HkCkKIXt9VBU=
X-Gm-Gg: AZFdTZf73QaIOLfJNd7O4oSuDcTjgeN3oi+Ecr6F4w86DSQzkx9RE35omQTLwVDglvB
	9mKliUAqAjPVC0rznKMbDbg1ltsXLbH5EtdjkFZGOoPezPgDoyJ9ZjeRtyubjMl9M+bDnIS97Lu
	4uFexYrrMOXrRplHhIs+a0ygRxnD5P6hZUsuIkU0R3JQTBcevKcMSdbIShERL37JTMz7gP03L7u
	hFQ7bS2aieY39w3tdTXZv1De/K/42PupTIx1POX/mUrzprSJJUWMMz4uv0P9HkkEaKvPD+JvZ4y
	zs7DgR9EmdWDAct9wF9LKGPAkB/UYKgByg03MgedLGDscwUtSYx6vKet4/VD4Yy3jBDgKq3lqxu
	xj0vU2fBQRprw8SfD5nTUSoA521NOqyTeLhqVeIaCigG+gyuseu2zhOabDCAWUdRaEQM=
X-Received: by 2002:ad4:5d49:0:b0:921:d99b:d94a with SMTP id
 6a1803df08f44-923f5eabcc0mr160553156d6.44.1797272640225; Mon, 14 Dec 2026
 10:24:00 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206174843.34371-1-tomasz.figa@gmail.com> <179683144895.3148.8337214551887910303@kernel.org>
 <CA+Ln22GxG6gxNxsegcyLwFXXFyzWTaJFqoVDcmnPvuKB3h+JDw@mail.gmail.com>
 <da3b02cc-ef08-4c7e-a4e6-75bbf002a8b0@redhat.com> <CA+Ln22ExRobLnTF9o+WySWzwUwfWmSTPSP+umDYPw=mmVvdwzg@mail.gmail.com>
In-Reply-To: <CA+Ln22ExRobLnTF9o+WySWzwUwfWmSTPSP+umDYPw=mmVvdwzg@mail.gmail.com>
From: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>
Date: Mon, 14 Dec 2026 19:23:46 +0100
X-Gm-Features: Aa3M54rRmFj_AYPHfrfUdvBvuZA9OLXJKNJz9d8BovjW-hkz717segl9OreX4bQ
Message-ID: <CA+_ehUx6_GWt9Sva8ZacqY+wUyPSjpo6moPnrk3JxH1JDrZw5Q@mail.gmail.com>
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
To: Tomasz Figa <tomasz.figa@gmail.com>
Cc: Paolo Abeni <pabeni@redhat.com>, netdev-bot+sashiko@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, andrew@lunn.ch, 
	olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Il giorno lun 14 dic 2026 alle ore 17:42 Tomasz Figa
<tomasz.figa@gmail.com> ha scritto:
>
> 2026=E5=B9=B412=E6=9C=8814=E6=97=A5(=E6=9C=88) 21:04 Paolo Abeni <pabeni@=
redhat.com>:
> >
> > On 12/13/26 07:15, Tomasz Figa wrote:
> > > 2026=E5=B9=B412=E6=9C=8810=E6=97=A5(=E6=9C=A8) 0:50 <netdev-bot+sashi=
ko@kernel.org>:
> > >>
> > >> Thank you for your contribution! Sashiko AI review found 2 potential
> > >> issue(s) to consider.
> > >>
> > >> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> > >>
> > >> If you believe none of the issues are legitimate, please reply to ea=
ch
> > >> issue of Medium severity or higher and explain why the AI is wrong.
> > >> If any of them are legitimate and you plan to respin, please let pat=
chwork
> > >> know by including "pw-bot: cr" as a separate line at the end of your=
 reply
> > >> (one such reply per series is enough).
> > >>
> > >> - [Medium] The new macro BIT(2 + (_i) * 2) has no port range limit.
> > >> - [Low] The patch fixes a long-standing, user-visible bug, but the c=
ommit
> > >>    message has no Fixes: tag and no stable Cc.
> > >>
> > >> --
> > >>
> > >> net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
> > >>
> > >> This patch turns QCA8K_REG_EEE_CTRL_LPI_EN() from a bit index into a
> > >> BIT() mask, because qca8k_set_mac_eee() uses the result directly as =
a
> > >> mask. It also moves the fixed offset of 2 out of the argument expres=
sion
> > >> to address a checkpatch warning.
> > >>
> > >>> diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8=
k.h
> > >>> index 9563388930325..c33871f63cb28 100644
> > >>> --- a/drivers/net/dsa/qca/qca8k.h
> > >>> +++ b/drivers/net/dsa/qca/qca8k.h
> > >>> @@ -174,7 +174,7 @@
> > >>>
> > >>>   /* EEE control registers */
> > >>>   #define QCA8K_REG_EEE_CTRL                           0x100
> > >>> -#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       ((_i =
+ 1) * 2)
> > >>> +#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       BIT(2=
 + (_i) * 2)
> > >>
> > >> [Severity: Low]
> > >> Should this patch have a Fixes: tag and go to net?
> > >>
> > >> The old definition has not changed since the driver was first added:
> > >>
> > >> Fixes: 6b93fb46480a ("net-next: dsa: add new driver for qca8xxx fami=
ly")
> > >>
> > >> qca8k_set_mac_eee() uses the macro value directly as a mask:
> > >>
> > >>          u32 lpi_en =3D QCA8K_REG_EEE_CTRL_LPI_EN(port);
> > >>          ...
> > >>          if (eee->eee_enabled)
> > >>                  reg |=3D lpi_en;
> > >>          else
> > >>                  reg &=3D ~lpi_en;
> > >>
> > >> With the old macro, port 1 gives 0x4, port 2 gives 0x6, and so on. N=
one
> > >> of these masks reach the per-port bits BIT(4)..BIT(12). So ethtool
> > >> --set-eee has never set the real per-port LPI bits on any kernel tha=
t has
> > >> this driver.
> > >>
> > >> Without a Fixes: tag, stable trees may not pick up the fix.
> > >
> > > Fair enough, happy to resend with a Fixes: tag if needed.
> >
> > Since this was broken from day-1, the patch basically enables a feature=
 and
> > is IMHO net-next material. Tag not needed.
>
> That works for me too.
>
> >
> > >>
> > >> [Severity: Medium]
> > >> What happens with this macro for port 0 and port 6?
> > >>
> > >> The macro has no range limit. Port 0 maps to BIT(2) of QCA8K_REG_EEE=
_CTRL
> > >> and port 6 maps to BIT(14). Ports 0 and 6 are MAC-only CPU/SerDes po=
rts
> > >> with no internal PHY.
> > >>
> > >> The vendor layout appears to define per-PHY-port LPI bits only for p=
orts
> > >> 1-5 (bits 4, 6, 8, 10 and 12). Nothing in the tree documents BIT(2) =
or
> > >> BIT(14) as LPI enables.
> > >>
> > >> These ports can reach this path. qca8k_switch_ops sets:
> > >>
> > >>          .support_eee            =3D dsa_supports_eee,
> > >>          .set_mac_eee            =3D qca8k_set_mac_eee,
> > >>
> > >> dsa_supports_eee() returns true for every port. qca8k_phylink_mac_op=
s
> > >> does not implement mac_enable_tx_lpi, so the only thing
> > >> dsa_user_set_eee() checks before calling set_mac_eee is whether the =
port
> > >> has a phydev:
> > >>
> > >> net/dsa/user.c:dsa_user_set_eee() {
> > >>          ...
> > >>          if (!phylink_mac_implements_lpi(ds->phylink_mac_ops)) {
> > >>                  /* Port's PHY and MAC both need to be EEE capable *=
/
> > >>                  if (!dev->phydev)
> > >>                          return -ENODEV;
> > >>                  ...
> > >>                  ret =3D ds->ops->set_mac_eee(ds, dp->index, e);
> > >>          ...
> > >> }
> > >>
> > >> Take a user port on port 6 (or port 0) that has an external SGMII/RG=
MII
> > >
> > > Given that those are CPU ports, is that even possible?
> > >
> > > In any case, I think that should be a separate patch adding a bound
> > > check to qca8k_set_mac_eee(), if really necessary.
> > I agree that should be a separate patch.
>
> If I'm reading the code correctly, port 0 is always a CPU port, but
> port 6 could indeed be paired with an external PHY. Do you want me to
> send a follow-up patch to address that? I wouldn't be able to test it
> because both are CPU ports on my device.
>
> Given that the QCA8K_REG_EEE_CTRL register seems to actually configure
> the internal PHY behavior, I suppose the right implementation would be
> to:
>  - implement .support_eee() to return dsa_port_is_user()
>  - change .set_mac_eee() to bail out without an error for ports 0 and >=
=3D 6.
>
> Although it would be good if someone more familiar with this switch
> than I could comment.
>

It's more of a testing thing... The thing is described as supported on 8337
documentation but I have never seen any device doing that.

On my ipq806x devices, port6 was always a CPU port. On ipq40xx it's
absent and on ipq807x and new it seems used back as CPU port.

I'm not even sure the port gets correctly configured as PHY mode
