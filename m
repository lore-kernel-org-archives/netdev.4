Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626041;
	b=WPi/Oecb0Ml/So9nr8i3ooTdoibvu8F3NoPJCnuLHcNxlT7pUk05t13Csar7kpymzH1u
	 lzSiTWiof5Q6VGyOsuTNdRCeXLEqTadY423QVyhnimuxvtHHzxazBp+Wv7JVdfRyvoyKM
	 4ptwgSH5kw0bF+v3OoDhweeP4iE4C8ahXBUQo3O8T/VDhuqhsUzCHv7bxpeUx08hZDDEQ
	 CkWqB4QZwB5CksQ1BMcInTD/EMBy0npxIzokXlzYOaCvEdMVi532i99F8kq+6v+vcQ+8p
	 voOr1gGG0fFtzlsr5zF3EHAKy0OiHY65ZhIkcwhsg0YzWTL4WM92gmU7/oIAfRV3l2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iGP/BtgyhGsqdizf6AjdE0Z11wAjXH0N+40uJpXaUHQ=;
	b=Phxwvi17qfLp7UzhV9e1NRQKilQZ54J9WW9LM64ZTLunHV4hLLsvPcDOU5w57rNFIZFT
	 ieDLp4HK24smiJrg3KYCVMr6DuqPKoFKKgkzH1YegZIIuy/eZ/yndFlUqbhm1+QR5Nb3G
	 yrAsvKnDY4YQ4c99JzqkvFo2QFSqczqn7dRGhtkzfthAsBFvcw6W/z93bZB9nII+oBm1v
	 9HIErZDA2RlYO+/XclV5Scdi8+95exftDspaEldbiQsGgWGPPoVfPDrFhPggAs8lJT7HL
	 tVIvO/walnuV/eIt8f83p5gnr1aN44qeAltZdlScFxYb9N3OLGk5Ldd6F0TEccxzo9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFuCiAsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7A5606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFuCiAsL
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so816288e0c.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 22:47:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796626039; cv=none;
        d=google.com; s=arc-20260327;
        b=eKEH0HLI5ALvy4i0o+5s+4ccQczoVN+BX81n3rtP7aABiFT4D/aRZNX6gk1L2GEynL
         3Kvjbuo7Nnx1wD90MHcLzYLT9zLiwC0wCHrQhAb6x892USFl7Ex+s7SLr07An9OLW2nO
         fsK6XvP7TnTf9dIebelMcxqCGCedeYACHFoZrALAOUgalPjzBgQGd4mf0vi6On6i1NaZ
         BPOzRsUvnC357G+PW17NTkvfhf4xAFO/598d4XJd+5T0Z6QZ2QdtgLa+vFbY+IANkI53
         AQLgpW/I8C+5bdO0eSuFehOrdKh2SjHWOcL2vS5f63fsjvn650bI2y8Zx1HpND6jUjYu
         7BcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iGP/BtgyhGsqdizf6AjdE0Z11wAjXH0N+40uJpXaUHQ=;
        fh=gIG3Bzt/R3Sk3P4ejI9khRkx+tJmYZlOmm9YzKy0P8g=;
        b=ocApqV9AEUErmDA1cFJ9AJmWPINaPRyJQgr5PpDZREnKaGtPcny4RP/8mJa8j09qIX
         N73C+xz3P2gUwBBVerKqGpGJiITMFtDEGHhZfpw8RJsLk9aHT/Ca+Mz7aqoT/i6xisWb
         XcLtehFbJxCF3laOibrfayVPUHVcyI/uZmsKiP19SLXtQmsJVYs47Eq9tHTcTi/I6n58
         6Pyv4raWoB3JV+PDZK520c9Z6XonJvwajSVnHHdnq804BeoeCikBOsKVPcXj0+6Xw9z1
         tWe1GOiLa9/BTFh1eKsVxO6STYcF5tBdff4Pcn/p/sNiLQR9CPCkD0jNW3EGEKNfW+4R
         JdDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626039; x=1797230839; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iGP/BtgyhGsqdizf6AjdE0Z11wAjXH0N+40uJpXaUHQ=;
        b=BFuCiAsLZ+XYhP/MmoWjuAX/JyIfs+O67Yx5Y+GRPNjZyyta2ItKRRtXiZFjSLI47o
         Yxf1wZzw28ICELPL5PUJoDJLUamjbWA46W46LRWRgOf2zrAHnQLAvupNBIK8FQVmp4+O
         QV8nnOJNvs+RBk9jgU7UQg/3CVX8ClUteO6cQWnMQ3DJQp7UIpon/CxAI8qaGZXchOtF
         gUSgTQiNf5oXfnKCAomscpvHUIVnCEZv04s7NM8A+3TmcrA2hXa71r+bBhfggdBj0Zjf
         mgkECXs9VIbZVLph6i+G/vAqPagjKJvmq52yNg7AVFGRZsvX6wRyyNt120M/NyJr3vgx
         EMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626039; x=1797230839;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iGP/BtgyhGsqdizf6AjdE0Z11wAjXH0N+40uJpXaUHQ=;
        b=1NJESBZD4zsW6dbw3L11Uf5rK5OvBq6BMs931FSwAKygBgphZyRpDkx1TGF6O2jd1y
         3JC2tZncxCgYN+ndWMc49nzTZZbVXCFJavVt0KLkOpCnypNMLsOpoyibGq0I5G2y8Q9q
         vu77PZCfzoc/tR6nCMLcjGv3OUuh9CGOzN9jgf/rVeLKp5IIOdgwQRFeoeBghNGwlV/Z
         /NXmWZ0zw3znq8m17CIOWkP+sXsWBOyPc3iYdehSYg7tpE50bynEIwCSCN2ojNlNsKb4
         nY8oNF+XUk010WTH42Z4Auy9jNbSwH9sli3rpAyWwB3mVhK1iwlxsPyGQAdFlCfdk10/
         OJUg==
X-Forwarded-Encrypted: i=1; AL+hErGrB/L9HHtL/IDP+Pc8wN4ZgRh1MYcaoAyLO+bQWlS0h+YUEk8zVL+E+wEa6hsDqdQdzqWmfZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPJ5vRTQjI1+YZ7ffXHvdSkvWyWM6aMiyzyX0HPR4qVmgID/MB
	0D3YQ1VdZorrlY2L6oy7YvzQPH5Rq76ldAt2vYZn9m5kyWnzUDuUUprSwFBtJmTfphRlxEH3i3P
	LT65TqogJtG7KoSxdMr8Kyp1hycVL8sU=
X-Gm-Gg: AZFdTZehRMlTn/zgIfzmWdOTozniA8eE7WIzVz/+drKiCnAkYxhwl5KuQfLDnUuD3On
	f4jJ1Xf2JUZwGaHMjOa/q055cWgAcQ9wElcwMixyfnNwevFaTTKV/fy1ZHFKH64wY5QDBzaDlya
	HqTFI8/sV3V9Rx1GKv91QmnBrJvzmDtinG1gvxv5xalGpHW6uDcHrGsAKfmdrX1UP1gbv+A2Va9
	hqiMSea10xgj46bjqIQwypH57RfLfIh4FCxTRI4Hca/+FAQn6XE8VBbxmB5cAkfGrQ1c1A9csFs
	49nvnzfo9GstW/4yX/j2fU9GDUakwM1iFIty2+AFmnH/KUe8eoOuNmkdCVE/thOB6i3RSRucqYe
	Dl0gL0sYbSWQeFd/Z6BkYFN+/aUbI4AWOUFFYT1ocy/M3tFiqC5n8GPqhQU71oznIfMME95NY0V
	Lp0Ww4hKirtm+ffv2WbYCm/X9Zxx+ysUxASmGckPMFxbFdb2N34mHOwLZ735xJSsiDki4loGEil
	bcxfCDBMvO88vKz/SLIVPoGpPCK9yQ=
X-Received: by 2002:a05:6122:8b1c:b0:5f0:1429:3fd7 with SMTP id
 71dfb90a1353d-5f01cfc008amr7892368e0c.10.1796626039483; Sun, 06 Dec 2026
 22:47:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CANSCMJ1bvxY2vSBY7uR2LxnwdYDyPfF95fx-kAj-Tbb5c0ZpzA@mail.gmail.com>
In-Reply-To: <CANSCMJ1bvxY2vSBY7uR2LxnwdYDyPfF95fx-kAj-Tbb5c0ZpzA@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 6 Dec 2026 23:47:07 -0700
X-Gm-Features: Aa3M54pnjETaVtM1LXKB4enQQCXiECp6KU_-Lp4tA9D2mOfX7PfxT0w6PiwwSMQ
Message-ID: <CADvTj4rXeAp7PZ7MLxkLCHU2vi9bKMqYBvh=qCf=R0jM3MnY-w@mail.gmail.com>
Subject: Re: acx00: AC300 100BASE-TX link unreliable with one link partner,
 sensitive to cable and tuning values
To: Hashem Amireh <hoamireh@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
	hashem.linux.contrib.certainty482@passmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 8:39=E2=80=AFPM Hashem Amireh <hoamireh@gmail.com> w=
rote:
>
> Hi James,
>
> Thanks for the AC200/AC300 EPHY driver. I'm running it (v7.4-rc5,
> with your H616 PWM v12 series for the AC300 clock) on a BliKVM v4:
> H616 with the co-packaged AC300 on EMAC1, SID EPHY config 0x0506
> (AC300, calibration code 6, no low-calibration tuning).

Could you test v2 of the TX trim fix [0] on that same kernel and PWM
series? With your 0x0506 fuse, the driver adds 3 to the factory code
of 6 and writes 0x9. The TX trim field uses four-bit two's complement,
so 0x9 selects -7. V2 programs the factory value of +6 on the AC300.

> With one link partner, a T-Mobile TMO-G4AR gateway (connected
> directly), the 100BASE-TX link often comes up after autonegotiation
> and drops again 0.6-0.9 s later, over and over. No frames pass during
> a failed link-up, and the error counters stay at 0. 10BASE-T is fine.
> However, when connected via a TP-Link TL-SG105 switch, everything
> works.

Viktor Lazarev saw similar behavior on an H618 Orange Pi Zero 2W with
the same 0x0506 fuse. On the vendor kernel, changing only the TX trim,
he counted nine link drops in 15 seconds with an ASIX AX88179 at 0x9
and none at 0x6. A Realtek adapter held link at every setting. His
measurements are quoted in my netdev reply [1].

On my H616 AC300, I measured 69.6 mV between the outer 100BASE-TX
idle levels at 0x9 versus 115.2 mV at 0x6 on the same transformer
lead. That's about 40% less swing, but my Intel I211 held link at
both settings. So the working switch doesn't rule out weak TX on the
BliKVM. Testing v2 against the gateway would tell us whether correcting
the trim is enough in your case.

> I counted, per setting, the share of link-ups that held, over 10
> autonegotiation restarts, with the other registers at their reset
> values unless listed. "Long" is the original cable to the gateway;
> "short" is a short, thin patch cable, which is also the one the
> switch runs used:
>
> - Driver values (auto MDI/MDI-X, page 8 reg 0x18 =3D 0x00bc,
>   page 6 reg 0x14 =3D 0x708b): long never settled (*), short never
>   held, switch 1.00.
> - Reset values, MDI-X: long and short never held, switch 1.00.
> - Reset values, MDI: long 0.91 and 1.00 (two runs), short 0.03,
>   switch 1.00.
> - MDI + page 8 reg 0x18 =3D 0x00bc: long never settled (*),
>   switch 1.00.
> - MDI + page 6 reg 0x14 =3D 0x708b: long 0.20, short 0.02,
>   switch 1.00.
> - Driver values but MDI and page 8 reg 0x18 =3D 0x0007: long 0.25 and
>   0.57 (two runs), short 0.03, switch 1.00.
> - The same plus page 6 reg 0x14 =3D 0x7088: long 0.92 and 1.00 (two
>   runs), short 0.05, switch 1.00.
>
> (*) From earlier 10 s watches, before I counted restarts.
>
> On page 6 reg 0x14 it's bit 1 that matters: on the long cable 0x7089
> held 0.86 and 0x708a 0.30.
>
> So with this gateway the link is marginal: MDI-X never works, the
> driver's 0x00bc and 0x708b make it worse, and on the long cable the
> reset values in MDI make it reliable. But on the short, thin cable
> nothing helps, while the switch works on that same cable with every
> setting.
>
> The gateway itself looks fine. An Intel I219-V (e1000e) on the same
> short cable to the gateway held 10/10 link-ups advertising only
> 100baseT/Full, in each of auto, forced MDI and forced MDI-X, with no
> failed link-ups, no errors and no ping loss (and 10/10 at
> 1000BASE-T). So the AC300 seems to be the weaker end, though I only
> have the one board and don't know the gateway's PHY.
>
> A few questions:
>
> 1. Do you know of AC300 receive-side sensitivity (the page 6 reg
>    0x13/0x14 equalizer values, page 8 reg 0x18) to the cable or the
>    link partner? Where do 0x00bc and 0x708b come from, and do you
>    know what they buy on the AC300?

Both values came from the vendor's PHY setup. The vendor labels page 6
reg 0x13 as RX tuning, page 6 reg 0x14 (0x708b) as TX tuning, and
page 8 reg 0x18 (0x00bc) as TX/RX tuning. Those labels don't say what
bit 1 of reg 0x14 controls, and I don't have measurements showing what
either value buys on the AC300.

> 2. Have you seen MDI-X trouble on your boards?
> 3. The driver currently always sets auto MDI/MDI-X and ignores
>    phydev->mdix_ctrl. Would you take a patch for net-next that
>    supports the ethtool MDI/MDI-X setting, so that a user with a picky
>    partner can force MDI? A device-tree property would be the
>    alternative; I carry x-powers,force-mdi and
>    x-powers,keep-afe-control locally for now.

I haven't isolated a fault specific to MDI-X on my boards.

> I have the register dumps, logs and test scripts if they would help,
> and I'm happy to test patches.

Could you repeat the 10 autonegotiation restarts on each cable with
the BliKVM connected directly to the TMO-G4AR? Please use v2 with
auto MDI/MDI-X, neither local property, and no manual register writes.
For each cable, how many of the 10 links stay up for at least 10
seconds and pass a ping?

If it still flaps, a link log from one failed run would help. A
readback of bits 15:12 of AC300 package control register 0x06 would
also confirm whether the programmed trim is 0x6.

[0] https://lore.kernel.org/all/20261206-submit-acx00-ephy-tx-trim-v1-v2-1-=
d2c799a52f2b@gmail.com/
[1] https://lore.kernel.org/all/CADvTj4rJV+EVRpbk87+NhViFiOYTOw6J3J-PXUSs79=
k4FGr-kg@mail.gmail.com/

>
> Thanks,
> Hashem Amireh
