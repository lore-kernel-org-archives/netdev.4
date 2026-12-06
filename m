Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796586491;
	b=2PMwPWImBbrsaCbQxZHU/k0+Y6cYryWwkLbpcFDaTYmm+WuO4e0e/fDPq/x244t31qgR
	 iD+WeAfru1zfGiGWSSIJi/XRj7+iKkS9Agp53lLZwQoRhmSYMQdA11PUYrYr8L2kg3Dwr
	 6n4fd1g17D9jpQ8KDK8NYw218J0r3uPfAKuM6VyjjQ0Ym3dUVw5+hFQ74BflHmkOs6okF
	 MsHsw1uFI5ESFhQaizJOofLLkjvHMafPHbpbRn58CH90sN/CJpk5M8od3e+e6ELveftR5
	 8NJZb0+ihb1/+7DiU5wccp9uWISkJn3lSvu7quDfd0WceZTagq1BUafJOaBPDERrJlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aDZMk7N1DcsG020AqGecHP7lIK8JLz2r6g05Yn28MQo=;
	b=1D8HuiFcMjNlUrLIHLyLu46QT7Wj9aNffWNO9BlQAbu9odCI01tW04Z1odGpbIgSDRE6
	 gTieTpP4OyiMPzbTjW3MVeMGESkLWJOwDRbt7d4rytINOhAFdIhal+Ita9lgc8DTpjAZD
	 RyTe6mLc9kKNTRDm9RKipVHv7vS3/2NzHn/JOeTGrkJQMK0lSywgW+EKQgsDaQeckLFlN
	 u8jcyuSxssoQcnc4JicnPqv600/n/utTI1ra2YTZuBR93zSsa5MfgaLzQUuaLw/g/s1kN
	 Vj7TlG/tT35aSwyIAED7eu3PJJUeq66pJcbQepUJsvOqdStPFw37tgK/kaazWiosh9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dq0rQ1tI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299BF606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 19:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dq0rQ1tI
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db6d4054eso2421696d50.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 11:48:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796586490; cv=none;
        d=google.com; s=arc-20260327;
        b=haE+NV1eXUfg7MkzusP0xlGvJp0OVtDjqvy61U1yPqZ7cmX6P3EcDezclL1jEauAL9
         YZfa4DSy39fwBdnUHC/frl/jlDcbJ9GT6vhkaEyCJ0eVT2ZB7dNNaZSCv3BRBE7nSHJ8
         QrUKZeGT0qe1pAyTUvcMAfgNOMHs/Rt6eb4BzwaAzvbcikO6YeHLIrfzks0VCZmdBJXS
         pRp1uffp8pBD+9n11WVibc3RjLe6lQn2nV66S4NOmZwrMjKyGKoPbX4aDqSbCeJ/EB0s
         ExDmIuewJDc9vxwSDM8QM8FJQPweWCCxfrvKU10Et6DeQJpoz4OTg5SC8SYYt3007qWv
         Zh0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aDZMk7N1DcsG020AqGecHP7lIK8JLz2r6g05Yn28MQo=;
        fh=9/i+SbPdvh0MgjW2sL0fVlnm5IT4L+TqRfvc0yKwnDI=;
        b=DASWiYPa4eGZMLfeIWaTfPUSWkCk8kGn1iEqBoiF0afOQ9oeccfzCrBQ1q+7bYZjgp
         NFjfvkiFD3qasfqCQ81sNF/vjBZ9GgopepwUJU8lVt5aT7QDsMtDdFZFJ0Mp3iUX0D05
         1oZ1QO5gWcZb4XiFo8uMakb2VpHrH02m5B1avtBwXQJoGI5Vb7tHIu0KrL5PmGP0PEwD
         Nf0YAtQNMAiYoi44bvLJJM5b56XTHAuAv/aKHbjRj45mULhtR1FrQAsMS4OjClngbnLG
         sZOWb/i4QpouZrP1Q5GQaxUp5hUTWStRqqRfyvVmcpYUwrfiMKTKM0h0QqN50yQ8otUH
         DGNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796586490; x=1797191290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aDZMk7N1DcsG020AqGecHP7lIK8JLz2r6g05Yn28MQo=;
        b=dq0rQ1tIPbXPPcAVekB4umiOFdiMq0P3RZgir8dP++QwMiCrhXI2gJ4sjctXroUGZa
         N20+SvNp33UpWeXR1ukrKBNBH4ooLLREntFW+M1tGVk0XnuM+dadrVeW9QHihJlM34xt
         A7xqFTDPafa5qOJKuigoNtQ24BygLHwxGSkSwE/bDV+xKYrJPQGX4TVpcWfpWPIA5CDo
         MZALudDwVrR1jgjzWS3hD/2ZoxREABwy9x2No63r0R3/5GOjuBfVJe6RDYhas6RwFHFr
         BVg0EYerP5XXLjqLMnT470EcsYxKuUz0L/AwweHgfv9wQWgEjlXbyXzMmKp0ETHV/ApF
         TJkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796586490; x=1797191290;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDZMk7N1DcsG020AqGecHP7lIK8JLz2r6g05Yn28MQo=;
        b=QpnYs/DpLME9qk/eklFKp4WYpi0KYPfFhEsDhBJ02rhYPessR/dpPTQgt+oyBbhSqv
         Q0oMt/PJM53L6m4pteGgxfivG5pahoXqWTPq5u/tt1qlQ/vd3eHR+wvbKEe+JfN+ODnD
         Ni42Rc08zJzt+/1BuseuVC94YL9E461HW34kKUtt2bZvSMpRQwDcG5nAOP53sm3SnoBA
         UMrXjuJdmqd9uvHUwA/h/jfTNuOaGuNOYxgL0DQjRCnkR5cXWWlQm8qPnwvSaAkSKUYQ
         EyM6zyFcOWtemGH1lPuLDcPkp2jzeHGhMRiOvkdZsAKuCSYoNwEfjlMRCcuC6+m7ioB8
         j4UA==
X-Gm-Message-State: AB4q+uHEnv4Co2pWop3zTUQxFqD4b8aZjjDpg40jV8GTjGTpA2skjUXe
	WRjDTI9HT+NALNdblnIW5z4Gq//4svKrYVb9Ap7Z+ERfPvZT6cb+XSkTIphRUckJbp3KlJy/rdj
	mGNhQ45TlAMGS2TxnAi9ZsH16Gzp0efU=
X-Gm-Gg: AZFdTZdL2b+QciLMT6sSHMUAg9MjmSVxKNZUwjRpFjIOQUTvpn0ov0HQFv9LYB8nDlk
	6LErPxcqbsvVisprFyMFasV9WnswXwByeMFMvfUXDCg+ZX8kPuAgMCPfSKz5VsoaltHiKUAhjAH
	N84Ugwkd8O4UcignwLqBVg8tVEetK3sx8HkRbUcMkeiNeLjRKZfE1s0DykGhqTUO5kxpc6YXRMF
	xCOJzrDzOAuI3wi6BaKysStVozOAyd8xDCG8LfXqXEBPAyDCMZ9xYA0yp88SngzXTIHdJScg7bp
	Sg5YuY+8+bkaRaH2HRJnkDlxNqxcgIx8Z6iKnJkYFpPgdAw1cIruN+phFrw0GAL4G7bfc8YzSX0
	hgCdAldG5lsyaGnonl+btvKwdS29caeyJ9p6aJBjlhrh0TSyP663ZHRe7lCI4x16EUOFvWbdptw
	EeuJlLEknEDHKVWMsh4DxtjGFZ5S4=
X-Received: by 2002:a05:690e:4002:b0:67c:69f:b1db with SMTP id
 956f58d0204a3-67f6ec4cbfcmr4383018d50.18.1796586489755; Sun, 06 Dec 2026
 11:48:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201203114.1274260-3-jmulesa@gmail.com> <179638396294.3146.4583844668584020212@kernel.org>
In-Reply-To: <179638396294.3146.4583844668584020212@kernel.org>
From: John-Michael Mulesa <jmulesa@gmail.com>
Date: Sun, 6 Dec 2026 14:47:58 -0500
X-Gm-Features: Aa3M54rO8MiAVkZ4_rILmFnQeyKmqWbjgdalAyCUgz_3MTW3HD69dPCotre7Flw
Message-ID: <CAHTGGXO8izdiWFihdHv_dpXN5=UAh+ACc5vPkO073qqAWJec-A@mail.gmail.com>
Subject: Re: [PATCH net-next 2/2] net: phy: realtek: add support for the
 RTL8251B 5Gbps PHY
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com, 
	linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, markus.stockhausen@gmx.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> [Severity: Medium]
> This entry moves config_aneg and read_status to Clause 45. Does restartin=
g
> autoneg still go over Clause 22 on this PHY?

Yes. The PHY reports devices-in-package 0xc000008b, so bit 0 is set and
phy_restart_aneg() takes the genphy_restart_aneg() path. On an
SR-S5G3008, "ethtool -r lan7" fails with "Cannot restart
autonegotiation: I/O error" and the MDIO bus logs "access failed". The
link stays up.

The EEE case behaves as described. After an "eee on" that failed with
-EIO, MMD 7 register 60 read 0x0006 while ethtool reported EEE disabled.

In v2 I'll clear the Clause 22 present bit in a probe callback for this
entry, so phylib restarts autoneg through MMD 7. rtl822x_c45_config_aneg()
already restarts autoneg that way. If a change in phylib is preferred
instead, I can do that.

> [Severity: Medium]
> Does this entry need to program or track the host-side SerDes mode?

On the SR-S5G3008 the PHYs connect to the RTL9303 over USXGMII
(10G-SXGMII), which carries every speed. phydev->interface doesn't change
with the link speed, and there is no rate matching. The link came up at
5G, 2.5G and 1G (the last two forced with ethtool) and passed ping
traffic at each speed.

I don't have documentation for an RTL8251B SerDes option register, so
the entry leaves the host interface as the straps set it, like the
RTL8224 entry. The v2 changelog will say so.

> [Severity: Low]
> This isn't a bug, but could the changelog say how the new entry was teste=
d
> on the SR-S5G3008?

v2 will add this.

pw-bot: cr


On Fri, Dec 4, 2026 at 6:32=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch fixes the configure-autoneg path but not the
>   restart-autoneg path.
> - [Medium] The new RTL8251B entry in realtek_drvs[] neither programs nor
>   tracks the PHY's host-side SerDes mode.
> - [Low] The changelog says an AI assistant drafted the code and the
>   changelog, but it never says the new driver entry was tested on=E2=80=
=A6
>
> --
>
> net: phy: realtek: add support for the RTL8251B 5Gbps PHY
>
> This adds a Clause 45 phy_driver entry for the mass production RTL8251B
> (PHY ID 0x001cc86a). It matches on the C45 device ID and reuses the
> RTL8224 helpers for features, autoneg configuration, link status, suspend
> and resume.
>
> > The code and this changelog were drafted with the help of an AI coding
> > assistant (Claude, claude-opus-5-5).
>
> [Severity: Low]
> This isn't a bug, but could the changelog say how the new entry was teste=
d
> on the SR-S5G3008?
>
> The changelog describes the failure before the patch. It doesn't say
> whether the link then came up at 5G/2.5G/1G with the correct speed read
> from PHYSR.
>
> Documentation/process/generated-content.rst suggests saying how the
> submission was tested. For longer sessions it also suggests a summary of
> the prompts and of the kind of help the assistant gave.
>
> > diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/r=
ealtek/realtek_main.c
> > index ece327d3cfc37..1a91b62a845a2 100644
> > --- a/drivers/net/phy/realtek/realtek_main.c
> > +++ b/drivers/net/phy/realtek/realtek_main.c
>
> [ ... ]
>
> > @@ -3409,6 +3416,14 @@ static struct phy_driver realtek_drvs[] =3D {
> >               .resume         =3D rtlgen_resume,
> >               .read_page      =3D rtl821x_read_page,
> >               .write_page     =3D rtl821x_write_page,
> > +     }, {
> > +             .match_phy_device =3D rtl8251b_c45_match_phy_device,
> > +             .name           =3D "RTL8251B 5Gbps PHY",
> > +             .get_features   =3D rtl822x_c45_get_features,
> > +             .config_aneg    =3D rtl822x_c45_config_aneg,
>
> [Severity: Medium]
> This entry moves config_aneg and read_status to Clause 45. Does restartin=
g
> autoneg still go over Clause 22 on this PHY?
>
> There is no driver hook for restarting autoneg, so phy_restart_aneg()
> chooses the access method itself:
>
> drivers/net/phy/phy.c:phy_restart_aneg() {
>         ...
>         if (phydev->is_c45 && !(phydev->c45_ids.devices_in_package & BIT(=
0)))
>                 ret =3D genphy_c45_restart_aneg(phydev);
>         else
>                 ret =3D genphy_restart_aneg(phydev);
>         ...
> }
>
> The commit message says devices-in-package bit 0 is set on the RTL8251B.
> That means this takes the genphy_restart_aneg() branch, which does a
> read-modify-write of MII_BMCR over Clause 22. The commit message says tha=
t
> kind of access fails on the RTL9303 MDIO buses.
>
> Two user-reachable paths end up here:
>
> ethtool -r:
>   phy_ethtool_nway_reset() or phylink_ethtool_nway_reset()
>     phy_restart_aneg()
>       genphy_restart_aneg()
>
> ethtool --set-eee:
>   phy_ethtool_set_eee()
>     genphy_c45_ethtool_set_eee()
>       genphy_c45_an_config_eee_aneg()   <- writes MMD 7 over C45
>       phy_restart_aneg()                <- fails over C22
>
> In the EEE case, the new advertisement is already in MMD 7 when
> phy_restart_aneg() fails. After that, phy_ethtool_set_eee() restores
> phydev->eee_cfg to old_cfg.
>
> Wouldn't the PHY then keep advertising the new EEE modes, without
> renegotiating, while phydev->eee_cfg holds the old configuration?
>
> Normal link bring-up through the state machine doesn't call
> phy_restart_aneg(), so this shouldn't put the PHY in the error state. The
> problem is that ethtool -r and EEE changes would fail on this board.
>
> > +             .read_status    =3D rtl822x_c45_read_status,
>
> [Severity: Medium]
> Does this entry need to program or track the host-side SerDes mode?
>
> These helpers come from the RTL8224, which has a fixed USXGMII-QXGMII hos=
t
> interface. This entry has no config_init, inband_caps/config_inband or
> get_rate_matching. Also, rtl822x_c45_read_status() only decodes PHYSR for
> the copper speed and never updates phydev->interface.
>
> The RTL8221B entries in the same driver handle a configurable SerDes in
> three places:
>
>   - rtl822xb_config_init() calls rtl822x_set_serdes_option_mode(), which
>     sets the SerDes option, possible_interfaces and rate_matching.
>   - rtl822xb_get_rate_matching() reports the rate matching mode.
>   - The read_status callback follows the SerDes mode:
>
> static int rtl822xb_c45_read_status(struct phy_device *phydev)
> {
>         ...
>         ret =3D rtl822x_c45_read_status(phydev);
>         if (ret < 0)
>                 return ret;
>
>         rtl822xb_update_interface(phydev);
>         ...
> }
>
> Straps or the bootloader might set the RTL8251B SerDes to switch modes
> with link speed. In that case phydev->interface would stay at the DT
> phy-mode. The MAC/PCS would not be reconfigured when the link comes up at
> 2.5G/1G/100M.
>
> The SerDes might instead be set up for pause-based rate adaptation. Then
> phylink would assume RATE_MATCH_NONE and configure the MAC for the copper
> speed.
>
> Is the SerDes mode on this PHY known to be fixed? Or does this entry rely
> on strap or firmware state being set up a certain way?
>
> > +             .suspend        =3D genphy_c45_pma_suspend,
> > +             .resume         =3D rtlgen_c45_resume,
> >       }, {
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201203114.1274260-1-jmulesa%40gmail.com
