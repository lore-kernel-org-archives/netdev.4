Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950703;
	b=178gPXjZBGJdXUoeob1K5fM73G5Y9oLHIdvMrptoKvXH64Kn4ip2NEo0bGyvOrtP9QfW
	 hN6XP6SEYLkbb7KsQu+KDS0jb6byDkvx58C/MKF6Aog4jtXP8zd1KmrP8qd568rr673CN
	 iBUX+KnhHUdjKMAqCcqgne0z8eXe/wSWBTvBRY5tVS/K/DWry30xYy1tdKHdnBcEVt9sq
	 GmOxxi7NxgVpUXTYqxxxbs1JC1r0HXTi4CDvkgQZTSAM7DxDT6livh5op9ar+csr/73eO
	 riIqtk1nkOm302GU4xttUY/X3sK/i8oHKG87HbP+ODbvRAJ5SLo05VfBmMvMCDBSpwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
	b=WLfbPNNgF87DteZez5VdCaQtEWMK3XN4n+EHtDfNnecycUycquvOG4w7AFrjxqISHpia
	 RisInFHu19RDaFM7174SqD4xoAn/+5xpGKStH9M+LYv1xiBIwcvM93bzZz6GqAENAhzmP
	 vGoGtGijhSu1pQf/WE5XiMUA2c5md6NT4cEIupcPuE0kzbHFg0pc4lg7yqbNLTD38DWEC
	 5Bntv0rh1Xga8GFRkSrIJkLnvMMQqSc2nQYNwIjTofZKtuDxTZCwhFp4XsmoTvqLVhE1F
	 mkcVzdRpSWZQnL42lkGsnWqzWMvfxC6F/WIFy3bVew60mLfgtrlXt1EtZtFsC7Fgjww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScgVIkZf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.139
Received: from mail-ej2-f11.google.com (mail-ej2-f11.google.com [74.125.228.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0589B606A6BC
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0589B606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScgVIkZf
Received: by mail-ej2-f11.google.com with SMTP id a640c23a62f3a-c56bd47dbf6so30014466b.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:45:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950700; cv=none;
        d=google.com; s=arc-20260327;
        b=Nz2t6SV6+MYLQGhCibIgpbipAouDbn3mj1QRtcZre1KTbi57jDYw0aPbuwu6hUuAuP
         Ry+oKxYWY8Lsw4CaX/GMkpEPMz7/L8m1GciZzyeHTrjTJhdoG9xk0+0N0GTJ1+XguOeA
         DBmsJMAfg5qFM6yaaZnUPWfIji/skHrIE8mo6/koP6FOYsxWjagFrorDweQvtTaV/jqc
         a8GBR9MW4+vbbKNVbkvwLThi7QEWdPeh6rVNEwJHvPc43kbgjJ1qc3OqV9awbdlRAaDH
         ocHCz+ZJP3/0U5/GDEIW11pv4hISNf/4jWAG8WfcmWUc8uRjXytXKbdu0rmcjQ4G+fOi
         M97Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        fh=Ljs3moPSl/YD/lURjFRbxfbhzF/w+o1rR+U/MKpSYMs=;
        b=ifYSU4Oj1n97/YHCTSHRBLqpNnBnVHUJYZeDyfhsJN1g+Tyj7OUiLksYibbKxQggKK
         YTmz7O00Arx0Fc+q12AaY/HisqMRM3AWYtxMVbsjFw7VfieMZ3HRjpnbwwI4K73QuDLw
         ksmUkQFCwV4Hd9irW3vWvGGjspUvUVFgeXZ0kL16e/nwjWQiVly/s+AxC4yZWHIoAugT
         FYjTfcybhRVPZCqYrmgbe5iOvkas5GTn9nEmwEtCKd8MJHg8aWiqgsxzxE8ifh90Ruwf
         Yfa6Zt1mcZIegweD4vb/SjBqk7/tZ8riWcu5xDKSt6SRaLaRL6uVnsRhAlHw3beqKFYv
         /hMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950700; x=1798555500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        b=ScgVIkZfBumgb8qF55enQTFTudzr9XfxzMNF9HL2H1eCD2kgtHDSSks3C66LMTcqHc
         kj4/pTSvhVTQcud9O4zXs1ho8NF7rq/zIY+RGNvoyD7YtSANMtwgQSMsbLMmFo3Ekw63
         4/StMW3sqhegPsosBd0gsgsdIyEdoZ88toZhfuih/oAsP4sKnau+TdxrjqvL11v+8Z+p
         HlZtWOGBwMjjGjdrq2ii5mH5gDhpcP/4KfK5ZoOwdNZeeMYvnfZ5EJ6LVS+qp6KggY97
         jNFiSqSHUeovPGAlTjbTGygY7EOEM44rpY3Y9Arkfd+3UDysHh94+c1a06UiZNh3UI+N
         AbUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950700; x=1798555500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        b=PKlTagtsVxBXyEesMXahUEeGiz3yH6DMSTcpc0NUmZUug1VD68stqoLUQY4N9RwJoz
         fhHUpA90T1kaZjCBSaN1JGVfAelz4L7T7ksgQrFSrNOd7ZnwsncxLhsIU9aOvy2lzSrd
         i6lPOegPgZ+05QNzvREmhrloThID5pWUb3/mYvV6vKs6CaTayC+uTLU0mtMmyv/xPynX
         Ac2PbbNJXkSSntZoS3ldh4zQ6FzVdBUwjxegUMHuhYSc8/HmTnACotHM2HEwlISYoUgr
         e2l22A7l+n4lwQfF+CBb8lb9tC4ZeKBxtOrM4EVSYrdT2ToqpNozeAdNHLsJDULTaxlp
         qVHw==
X-Forwarded-Encrypted: i=1; AL+hErFcRZtE0kc7TkzItR/6uXwXPcjKrGpABHsPfKnFQIZ2WzS3AvMhydxBz0PAKIAh9WQ8B1gtnwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFStPM98AoTI+mbZHvH/v2VQIxMVcZCYZZFrKuQ7a9gyGXfuUyN
	xY2ixFceK7jQRSTksDLBJDFu5u6OiNGpEQkerVnRhu3J7/gC8LPZ1XJTcK6kqBFgCdDlIhR1HT0
	TOdxt4XH8ZmB1MdFX/upRAdMUoojqIAs=
X-Gm-Gg: AZFdTZe1p1/bARFcOOmDrMXKgGmqgCNvwf5y9RPGH4iP53JoX85hn6l/5PJPxsL2kHG
	wkNKmcUNWmnFqT+zHmMQpdqs87DOkqmbQ1zAJXzQkVaSs4/enZ+3z47l7mUtemSeFvCqdZuVB23
	0MNUw10a/pomKH2wAyt8IfzQXItLjBf5jvpgJi57TFC2nuuJAde0zh/1zF2NPCgNUDia3cUIjgZ
	Y5dQgwpWuIDukDwdpGYVkzDhI69Az+zapCOeyZEV1+C7p5JeBjwbQc8eAMDZ9nNHmzwdiOxvha/
	3crE9nsj/0BynyD8As0aKDlSaEndU9RA3lQKX55KY9EJD44i4ozC+sjBIUv4QBDNJGvBNeoZUxJ
	6i/JvEIqXnJZ6SJGxdRFKJFNACWAWsBviJ1LJxcKLfS8Si2qqprERxqNPdcm8ul1WHIEkRq8RXX
	uLziTzfbrCGU0ah5pArXSgM44WJlScgWck
X-Received: by 2002:a17:907:3fa7:b0:c56:9574:13f8 with SMTP id
 a640c23a62f3a-c59ea948dcbmr159876866b.47.1797950699861; Tue, 22 Dec 2026
 06:44:59 -0800 (PST)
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
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
In-Reply-To: <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Tue, 22 Dec 2026 22:44:49 +0800
X-Gm-Features: Aa3M54qRFPr0nUsyaVXim-MmbMSRT-obn911G1n--ahouJ-1ewfMGe7u9T_vrI8
Message-ID: <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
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
=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:32=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat Oct 17, 2026 at 7:43 AM CEST, Coia Prant wrote:
> > On some hardware using the DesignWare XPCS IP (e.g., RK3568 MAC side
> > SGMII), the PCS does not automatically restart auto-negotiation when th=
e
> > link goes down and comes back up. Without an explicit ANRESTART, the li=
nk
> > stays down forever.
> >
> > Add BMCR_ANRESTART in two places:
> > 1. In xpcs_config_aneg_c37_sgmii(), when starting AN, set ANRESTART
> >    alongside ANENABLE to initiate a fresh negotiation.
> > 2. In xpcs_get_state_c37_sgmii(), when link is down and AN completion i=
s
> >    detected, clear the interrupt and trigger ANRESTART to restart the
> >    negotiation process. Propagate the return value of the restart so
> >    errors are not silently ignored.
> >
> > The restart cannot go through the .pcs_an_restart op: phylink only
> > calls it for 802.3z interfaces, and SGMII is not one. Changing hardware
> > state from pcs_get_state() is already done elsewhere in this driver
> > (xpcs_get_state_c73() calls xpcs_soft_reset() and xpcs_do_config()),
> > so the same pattern is used here.
> >
> > The latch is cleared before issuing the restart, not after: clearing it
> > afterwards would discard a freshly latched ANCMPLT from the new
> > negotiation. If an MDIO access fails at this point, it indicates an
> > unrecoverable hardware condition until reset.
> >
> > Also clear DW_VR_MII_AN_INTR_STS in xpcs_config_aneg_c37_sgmii() before
> > starting AN, matching what xpcs_config_aneg_c37_1000basex() already doe=
s.
> > On the non-inband path the function now returns the result of that writ=
e
> > instead of the DIG_CTRL1 modify.
> >
> > Update the comment in xpcs_config_aneg_c37_sgmii() to note that althoug=
h
> > the DesignWare databook says AN restart is not needed for MAC side SGMI=
I,
> > some implementations (e.g. Rockchip RK3568) require it to recover the
> > link after a disconnect.
> >
> > This is not a fix for an existing mainline platform: the affected
> > platform (RK3568 XPCS) is introduced later in the same series.
> >
> > Tested-by: Jiawen Wu <jiawenwu@trustnetic.com>
> > Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Coia Prant <coiaprant@gmail.com>
> > ---
>
> Hi Coia,
>
> this patch, now commit e42329945d16 in v7.4, seems to break link
> detection on Intel mGbE (dwmac-intel) with an SGMII PHY behind the
> XPCS.
>
> My hardware reports the device with:
>
>   intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link mode
>
> Symptom: with the cable plugged in at boot, the interface never comes
> up. The PHY reports link, but the XPCS doesn't, so phylink keeps the
> link down. Unplugging and replugging the cable brings the link up.
> v7.3 works fine, reverting e42329945d16 on top of v7.4 fixes it.
>
> My understanding of what happens:
>
> 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
>    sets BMCR_ANRESTART when phylink_start() configures the PCS. Before,
>    if the PHY's copper link was already up (e.g. from firmware), the
>    result of the last SGMII AN stayed in that register and the XPCS
>    reported link up. Now it is cleared, and the PHY apparently doesn't
>    send a new SGMII config word with link up unless its copper link
>    changes. So the XPCS reports link down until the cable is replugged.
>
> 2. xpcs_get_state_c37_sgmii() now restarts AN on every poll that sees
>    link down with ANCMPLT latched. phylink_resolve() calls
>    pcs_get_state() twice in a row when the link is down, and a link-up
>    result can land between the read and the clear, so it can be
>    cleared before it is ever seen.
>
> The commit message says the DesignWare databook doesn't require an AN
> restart for MAC-side SGMII and that this is an RK3568 quirk. Since the
> change applies to every XPCS user, would you be OK with making it
> opt-in? For example, a flag set by xpcs_rk_create() (like
> xpcs_config_eee_mult_fact()) that gates both the INTR_STS clear in
> config_aneg and the ANRESTART calls.
>
> #regzbot introduced: e42329945d16
>
> Thanks,
> Florian
>

Hi Florian,

Agreed =E2=80=94 thanks for the report and the analysis.

What's odd is that Rockchip's original vendor code configures the XPCS
inside `dwmac-rk` without needing polling or an `ANRESTART` at all.
Once it's wired through the PCS subsystem, though, link recovery after
a disconnect seems to need it, so the root cause still needs more
digging.

In the meantime, gating this behind a quirk flag.

Are you planning to send a patch for this? If not, I can put one
together and submit it soon to fix the regression.

- Coia
