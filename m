Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951822;
	b=YnjFGPhWfOgN7goc92cylqrXXXwoI7vTlcHtObbL42lWPRdFhDKwlbaERczNHYXRkXeG
	 RDlqWeRdt2w41wsVKEW73ACR9z3veNPPc3tWycX6VxnqjvPHxl2CSuPvQrYNRkQ4fqfoS
	 iaOWSgJcd86JxptsT7F6MstUcu18RpQnXdbCDY2Z8HnWEt1f+O7VDC7CQhOSapxscUZzG
	 IWSJTcSnCSMMPFLgotbZO5EdNg2RWnbIwNAtJipid61Pgz+q5b/ckZ9/3FZy32ievAT3Z
	 4vRLbSBQioPyvgk1BVODj0rlvDm15+pNJe1FMja1SZEYrZPI2OQ1zvfNtJFp9NMRJFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
	b=ELFpC5qCUymQiq3doRCCJcVGhD/F0yMeX/f9CcAMimORjvDDsAiNcCxLYCEq3W+Ag+R0
	 HNeGR7DRAX/5jWrtGldgo0qXF1A8KA7mNbUahibcWC7IPGDIgeTigDpoDtV3I0PsJsGQ4
	 hWzzRDFplzbI+ojd8hoTDz3t6e+OUTj6aCmU5NeNCRjT0u/mkl3VXlwi6ZrDimQTATIYE
	 3t4VZ7MrCjqQnHpFRbLCwUQauw/3qdCi927YfuO5AncDJOpU6J0bdPaQe/mW2hrocedCS
	 3NpnYl+f8bzdvQR2JJLI+NY6PSDPpl2opEkePvPSdiGrD/Z3fHi/oY8RN3q5pMt9QfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hly5NPbh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.131
Received: from mail-ej2-f3.google.com (mail-ej2-f3.google.com [74.125.228.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E70606A33E
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E70606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hly5NPbh
Received: by mail-ej2-f3.google.com with SMTP id a640c23a62f3a-c59ebf5c906so32788566b.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:03:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951821; cv=none;
        d=google.com; s=arc-20260327;
        b=bDdA/VZ19DZHxxDQr8VuXzTyfoKomapoEuk2CoWgq45BY2I9fQSunyzYfBQ0Z5g/ON
         zc1GAcE/xtX9KfdZf5/wDy698rrK4B/ujFFHeeEkIMXcbJ62MZcUgGRHk6PN/6ShcNsk
         j+uP2Vr4yOIXwzFzCkV8AoQ7CoAcRV5iHqEGQD1MiN1XHM0nxLyKFR7mdXPs1hotzwp6
         tI4Kh7aPKCrv+64jf1CXJMfuMRnj9X7XuKU2tGTE0+75MvUTDQc+Xzl3GMckRprVFVsi
         5nD+KppQoldXlSWMMtvFBuITCIHDEf8GNLU/5omlySW5F2uBsXbUrKl4f6HXbfCZjqcs
         vUTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        fh=tUeKLzM00zj2F4r0yWJqLfKQ56YJ5nUaUH+PM+OvQNM=;
        b=TUjSqi2gMWJ9whyVxKZghH9GpaJU+NUP31FlFMlHGI5+XqVzfsXSu5TRTSn6SEf7zl
         4fgb11gcPV2+tB7JoUPBeNxqStG8HX2rEkqXzc5//D3xTMe0XPMmErqPpMjl46elJF4P
         iTeJofx04dgWN4oUvciKsONMkKDSEXbnJJrDK/HSFxTGecjZMjL4pXGbmLO8TJDN42OQ
         8MZIEcf+dQEG7UrllpJTKu7Pks2g5JS397VkVceYB10Jmxd+oA1XqTfu2H67F5UlHgkg
         s3UC602E7t1H9egoqXelA9fc7SrE5Ktl63r0aS7+NLTksmpWZaebzbkpWigq2Iqa62VT
         K9kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951821; x=1798556621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        b=hly5NPbhhXkv10G2NNqozQqrS5gTvPDR8bacwLgR4NiymZyIfL40Hur6aYnmE3fVrj
         8Jq//ZSdh+/9iaAlis0HDbYPb/uFJK+7lKhGxsljGuRNGn4V5VoHQBUt/p/PufnhPe1F
         AAsJI83bzsE53N1L3c9NXEK9Dp1hIEY/wR/R+1+4Cs6EewN03k0uDnxjzXgF+HC9GVFb
         6TeeeUibxj0MMH7czdHo+s+34oL080TiKAVEj8TtC6cdaHZIkqFvd52fFovkDJXeq309
         jizcYvRFUMjYKsmfdf+pGwybYes9iDmDyklxbxkio7j2R/AR/IAZbzVPVWEAl3woOYPe
         ZepQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951821; x=1798556621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        b=QgVTpFVOAiUh4DbxsxUiIc4l3Sn/NwCPR2zOVM6Ki3L4+twOFgt4NGIjJ9CQs1bNHo
         8qTmbtpwnr+1VDFvdNdBjrEfnXiRgyNtde6VEkzRcCEB8NdRRezCzmKLG6xgRFnWl4FM
         0vl97wLNcwxAwRBzOK+6GqSfyNjzqC7MBIPk6Mdib6QNx1uDpcltnz3eKExQnk4P62CS
         NtIo3y3t5+tYn84MC+172R39igaipd8ZRD3cEcRi4tdTYcvJX8GQN32wfvwEAGl0Jmwm
         hdiIWkgsrPS/Q+ocB4OtqQk840+Z62u7ES7f5J7K6LQyaUvgvulaJ0kIUaHObKoRilek
         br7A==
X-Forwarded-Encrypted: i=1; AL+hErGYpPTv4iJ+EAxNrxMXNhw+6FMXQ6b3N+ye3FZtrR8ruSNO/0bnOtytpDjMEI9I3jptCTOX5+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtexdF/+AvVjnTB/wbvy0rW7TU9uHum94rRiNbClSAKy5RC95y
	d3LnngL4FitPBTUUfh6ZNEVYMcMt0M5t9Bi6gGDfMz6p55/8fEO7DIk1xjXh2l88/DJYBtg1bET
	Fmda3ZBErtmAr5b+d2u6MdrZmHQFYpRU=
X-Gm-Gg: AZFdTZdf3IY8651m+dIJU5ahy+zSHMpsPApK0Anw5WNIwBCOQd2k4TZo7k+qOrbDHmd
	IBlyh0irbHcrK+ZOMqtDN4cPxix0DlNRjKnHxB7DcfB0xEgMPF5Gb7YC0sEBLmACKukycbl73G3
	T9LIMXQYMIPqKXBupy4qiWd3qvzZZFufk1c3ArogNXhrG21BGWKAikaJUQG76siP+pBafximxi3
	74+NPHj03kPmyF1tiKqYy+7583+/+pV42laRN5ojZFokWzpN081LCBKBGQcJbI/J9Bk/nxr27u3
	hGbcr9lYgZBdcQAFctA4tPiLzt3ZdYGyosNpR6ZT6U9F8cCNDKdYXhH+JN6l3KDuvvqtW6q2NTa
	Nmo2hTLO5Vpt8sNPR+NrEmsVSHx9+pVqwL+wIq377cBURV201ypHWsjRoM8pzkW03qJkNuZ+Y6E
	WilvEBZx+6xXsXeZaLTW7BH9cJqCeoU97k
X-Received: by 2002:a17:907:3f83:b0:c52:5592:14c1 with SMTP id
 a640c23a62f3a-c59ea94be52mr165467266b.46.1797951820379; Tue, 22 Dec 2026
 07:03:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261017054406.1828061-1-coiaprant@gmail.com> <20261017054406.1828061-2-coiaprant@gmail.com>
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com> <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
 <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
In-Reply-To: <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Tue, 22 Dec 2026 23:03:29 +0800
X-Gm-Features: Aa3M54oVocGVQC0cDBTpyKIlEYfC6-A4rAXfVPgm4_GpeZWklu0_WAaqNci1lbg
Message-ID: <CALj3r0iXG=v8m=tg8pHKsEuJ9DrfhEcPBbh6RCM=oA7iChFZOA@mail.gmail.com>
Subject: Re: [PATCH net-next v12 1/6] net: pcs: xpcs: add ANRESTART support
 for SGMII link recovery
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	David Wu <david.wu@rock-chips.com>, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Andreas Ziegler <ziegler.andreas@siemens.com>, 
	Felix Moessbauer <felix.moessbauer@siemens.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Florian Bezdeka <florian.bezdeka@siemens.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:52=E5=86=99=E9=81=93=EF=BC=9A
>
> On Tue Dec 22, 2026 at 3:44 PM CET, Coia Prant wrote:
> > Florian Bezdeka <florian.bezdeka@siemens.com> =E4=BA=8E2026=E5=B9=B412=
=E6=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:32=E5=86=99=E9=81=93=EF=BC=9A
> >>
> >> On Sat Oct 17, 2026 at 7:43 AM CEST, Coia Prant wrote:
> >> > On some hardware using the DesignWare XPCS IP (e.g., RK3568 MAC side
> >> > SGMII), the PCS does not automatically restart auto-negotiation when=
 the
> >> > link goes down and comes back up. Without an explicit ANRESTART, the=
 link
> >> > stays down forever.
> >> >
> >> > Add BMCR_ANRESTART in two places:
> >> > 1. In xpcs_config_aneg_c37_sgmii(), when starting AN, set ANRESTART
> >> >    alongside ANENABLE to initiate a fresh negotiation.
> >> > 2. In xpcs_get_state_c37_sgmii(), when link is down and AN completio=
n is
> >> >    detected, clear the interrupt and trigger ANRESTART to restart th=
e
> >> >    negotiation process. Propagate the return value of the restart so
> >> >    errors are not silently ignored.
> >> >
> >> > The restart cannot go through the .pcs_an_restart op: phylink only
> >> > calls it for 802.3z interfaces, and SGMII is not one. Changing hardw=
are
> >> > state from pcs_get_state() is already done elsewhere in this driver
> >> > (xpcs_get_state_c73() calls xpcs_soft_reset() and xpcs_do_config()),
> >> > so the same pattern is used here.
> >> >
> >> > The latch is cleared before issuing the restart, not after: clearing=
 it
> >> > afterwards would discard a freshly latched ANCMPLT from the new
> >> > negotiation. If an MDIO access fails at this point, it indicates an
> >> > unrecoverable hardware condition until reset.
> >> >
> >> > Also clear DW_VR_MII_AN_INTR_STS in xpcs_config_aneg_c37_sgmii() bef=
ore
> >> > starting AN, matching what xpcs_config_aneg_c37_1000basex() already =
does.
> >> > On the non-inband path the function now returns the result of that w=
rite
> >> > instead of the DIG_CTRL1 modify.
> >> >
> >> > Update the comment in xpcs_config_aneg_c37_sgmii() to note that alth=
ough
> >> > the DesignWare databook says AN restart is not needed for MAC side S=
GMII,
> >> > some implementations (e.g. Rockchip RK3568) require it to recover th=
e
> >> > link after a disconnect.
> >> >
> >> > This is not a fix for an existing mainline platform: the affected
> >> > platform (RK3568 XPCS) is introduced later in the same series.
> >> >
> >> > Tested-by: Jiawen Wu <jiawenwu@trustnetic.com>
> >> > Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> >> > Signed-off-by: Coia Prant <coiaprant@gmail.com>
> >> > ---
> >>
> >> Hi Coia,
> >>
> >> this patch, now commit e42329945d16 in v7.4, seems to break link
> >> detection on Intel mGbE (dwmac-intel) with an SGMII PHY behind the
> >> XPCS.
> >>
> >> My hardware reports the device with:
> >>
> >>   intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link m=
ode
> >>
> >> Symptom: with the cable plugged in at boot, the interface never comes
> >> up. The PHY reports link, but the XPCS doesn't, so phylink keeps the
> >> link down. Unplugging and replugging the cable brings the link up.
> >> v7.3 works fine, reverting e42329945d16 on top of v7.4 fixes it.
> >>
> >> My understanding of what happens:
> >>
> >> 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
> >>    sets BMCR_ANRESTART when phylink_start() configures the PCS. Before=
,
> >>    if the PHY's copper link was already up (e.g. from firmware), the
> >>    result of the last SGMII AN stayed in that register and the XPCS
> >>    reported link up. Now it is cleared, and the PHY apparently doesn't
> >>    send a new SGMII config word with link up unless its copper link
> >>    changes. So the XPCS reports link down until the cable is replugged=
.
> >>
> >> 2. xpcs_get_state_c37_sgmii() now restarts AN on every poll that sees
> >>    link down with ANCMPLT latched. phylink_resolve() calls
> >>    pcs_get_state() twice in a row when the link is down, and a link-up
> >>    result can land between the read and the clear, so it can be
> >>    cleared before it is ever seen.
> >>
> >> The commit message says the DesignWare databook doesn't require an AN
> >> restart for MAC-side SGMII and that this is an RK3568 quirk. Since the
> >> change applies to every XPCS user, would you be OK with making it
> >> opt-in? For example, a flag set by xpcs_rk_create() (like
> >> xpcs_config_eee_mult_fact()) that gates both the INTR_STS clear in
> >> config_aneg and the ANRESTART calls.
> >>
> >> #regzbot introduced: e42329945d16
> >>
> >> Thanks,
> >> Florian
> >>
> >
> > Hi Florian,
> >
> > Agreed =E2=80=94 thanks for the report and the analysis.
> >
> > What's odd is that Rockchip's original vendor code configures the XPCS
> > inside `dwmac-rk` without needing polling or an `ANRESTART` at all.
> > Once it's wired through the PCS subsystem, though, link recovery after
> > a disconnect seems to need it, so the root cause still needs more
> > digging.
> >
> > In the meantime, gating this behind a quirk flag.
> >
> > Are you planning to send a patch for this? If not, I can put one
> > together and submit it soon to fix the regression.
> >
>
> I think you are much deeper into the code than I am. I would highly
> appreciate if you would take over. I can happily offer review and
> testing on my setup.
>
> Thanks for the super fast reply!
>
> Florian

No problem =E2=80=94 you're being too modest!

I'll first look into whether this can be resolved at the root level in
`linux-next`. If there's no progress within a few days, I'll submit a
workaround with quirk flag.

Thanks for offering to review and test,
Coia
