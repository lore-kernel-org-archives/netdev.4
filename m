Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628980;
	b=p5u7FVbxTAclFi2CgyOZ1w7cKARrgrg88X4FgcYTrhyTUSa6au+Iv/mITwGRvYlz/U17
	 IcpIXQJnBQ8EMACgISN0j6glGFqy9vgiBX4qSww9to+0GJ7jpCjGMVc2NB/hvECrind7k
	 Xld0sQx8rmLrmpoDJ/Vz3u45NFL8YEfn1AhqaNwey/p9e+RzqbD7h3DBK87droi6v6+sd
	 6asXWi7exaEc2ok9QxsD7y9Ng46DRmaQXFcV7jtYsmgkH1uojVq16m2OP23b1OjeTugon
	 0Z4KN9Q3KqoT3Boh9IeJTNCh/UOPDTxR/4qMNM7CSRU2Y/cZZviUiNGD1SgoWPyVldg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZOrnWLpvK/sf4lpP04sKPPsJ4fzrba03DctGKmU4bH4=;
	b=woE20iS8eM03nKBs7GEg3ZRFGOUNfy1z1rm6NFJzvsyW5F7xBTvaCVHzwls4ySff15t+
	 uIBA3IsGUgWn55ZprqaaIsU20/urYnBJ7HtugwcSv5NktTGr5uWr/XXkBFCDvMfiz+RuM
	 T6p04cSI6dkyC4Ef+8VCWSGDKBXHSGgXPixX1CuceAoIG1mgJf0Mxk9L7CGJFxMUmrsTX
	 /yUlVBl6XanEcN4OckrgGNqfawsFvjOoa8vpNZFIMRfv44CoGmJKiLH8vUx0UbkSQYE/F
	 MOejrHNEFUgleWuKueeUSdS1nFZ5EM3CZQbMFSobzQvYgZKULTg3Kngu0bn+W0V4ZrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKSdzmyd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E28606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKSdzmyd
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-847ac7ccd85so1571155a34.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 23:36:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796628979; cv=none;
        d=google.com; s=arc-20260327;
        b=PeJIcp8+ezy7uIZhTzOGys6ZAHLHQ/rvxr3pMWpmprWOfn3iLXx1sz5GupyO8j/WnU
         5g0Yvy43SbHxOKZAQ11s/ySZk9tqwCCMquKSsguX0OJQUoGD5Rexs/lutUa5sIcYE2yr
         x5gB2Tfcnb1abagXD3xGHWgcseCmkmnjb3KERGgWYUuuCVGilwGTKeZrOTX5CFwX5R1B
         oxlSq+q/a5W+AGFQEMGjCfhKF29hAm2Ol7UMMb48uwzDwYbz2kazfRlLzHS/Sgq7TxVK
         mwDMujV39ypXfHkYZLPK0XW+c/XSRAZooIiRa3NtsxEi/jAU5NpH1FejqMPCPwR8Y1fF
         erJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZOrnWLpvK/sf4lpP04sKPPsJ4fzrba03DctGKmU4bH4=;
        fh=vGbF0Yc0FOTj4JZDjs71Yf6YBrZX1BBlG8RnIzW35GA=;
        b=iqzKIRAhMmOno2myJSKeyFPQgFt4tNUNXhyX/nYDjdmLXhT0ZNthF6hXpB1gAyzoRN
         LC+CT8GXtXKbswH2A2wXBHVdTdLMPHL+nHbsKIW+swaWrkkwmic+YtJMZTSPXx87VXCN
         Vu3SSr0YfvyksAufM/5uzUrC0yuKNgc5HbA9I3+b1t2dVYjfC10WduY5VqfqrJT8SknO
         79CMpWQKzUxMyb1bgxa6ree7aEo9CGcR4HSG9YwAdR6P7z4gpTzl52HbwR1IOrb+ojUl
         N/2ZLWUJUzcwXXjj1PVa542h/x9VAHX0SaO1GDmDi4njHpa/guFWXmticrPshJndTJ0b
         +LfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628979; x=1797233779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZOrnWLpvK/sf4lpP04sKPPsJ4fzrba03DctGKmU4bH4=;
        b=HKSdzmydho0unwK2Huavj06tarJC8UivS5fzRmA4ozmIs9msuiKwgAsQlfmPiGdWUA
         89ctvK8YKnrk5UC1gyyatg0C2Lqem1P79fj2nzvQvCtE8jjBdrTIR28p3CW02CFak20y
         VCOIpfmsCvFumdE0PSc8O3EZdtyROhCehWVZVmhdnsHSDnPcJ/tRowJW20v7IEh/fQAm
         pjUKrV7LlUaAnSWHQbpdHY6lLgrBxF8ZD3dr6/gn9KyQXo0l5YrJ/2bZNV+tuK/tzpOR
         QeYVZ8AALkmz9IAG2DwTgSw+gQYZi0yeu5OX6gTBBw8yXxtC05EQ8sPs8+tSY59sQ2GE
         YsuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628979; x=1797233779;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZOrnWLpvK/sf4lpP04sKPPsJ4fzrba03DctGKmU4bH4=;
        b=YEB2dVzWNkZTEYwb3eu5vli/CtmdaYBYGegLNxbGy9c+R8QVt75qTKL7d346FyuVLA
         Ry36ZrhfynRSG0YajesGYUvccFx9YpOOC7yqiuJl+LLhxb/2ANPxSVsPHedmZRRWbCSR
         Z06m0kQa1y1o1RUHNqUOUuHV6jdmZQc39gWt964wMiF4fo5NfjSd2LMw4xIoqNdMQZ9D
         Wrsg3g8eia5npTQVexuzniVCzJr2cBybWidZqQgfSbCpmixk12R0kev7kXfwQXCFASDs
         z11ySPwhsaZOXBUDl3Gl8hBu6fjZjI5ihyhRCdY3RRYAcd6RccRyLj08jps/v9vmQxFQ
         Q7eQ==
X-Forwarded-Encrypted: i=1; AL+hErHm2bMc8M02sG7iMBEg6Rr0LgaoNhGcHVVjpIztAc2ILgvqwHKK5qhWJlI4qPnqblYo4ceXhw0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/p5SNunsh+0Y+ljus4hDR57NdouOfLMKEL+3mbsTaoJ4sqB/xI
	goUe/DxK5zZXJXa+skBCylpE+Yo8JYHI7GLErzQOlOg9EujFw2Tua5yWLmXVoRK1CkIbNeWip3W
	nur248Q8ad6G2NGFTdIeBttP69cql/Iw=
X-Gm-Gg: AZFdTZdLApiYIM0xMsqVv8VBdAMsXELU3+FTHcSchwQO8n4udWbWmx4mejMufvX7YCV
	KRIVMYpW+2n8i6fohrzdjlTGuKs3qaZAUx4ti3//aIIXo7faFvUhFpgDUIJDYOAB1A/ck5Bt+68
	fw4wiDDvxtWqzLZ7BiS7/do73iOo9n37UOHDkepKsyGPXyvFeAxrsIbJPL03sN6WPSnCflCHmzh
	f4CfpMzRct9Zwy5gGiTwac2bc8YM7itjY0D81vWWKwRyu4WJjn9eGsfopLVE1GAGkaElnHu0MAp
	xjAuioft0lxYhJp0U18zMt9Z+Lj0bSw/zvDlE1Vjj8LQRXZfUw74kGswVkKpS3M1BRg7gMWhmIQ
	r+c7Z3QyTDNfR+MEWpxawqDtSJKH3xgW5Efu3dOjzFoIgReII7eyOgce88qhhpO2Gp6BTz+oejz
	pdaFzTuRnva4/hUGM=
X-Received: by 2002:a05:6830:4423:b0:862:aa2b:eae4 with SMTP id
 46e09a7af769-863f89fe06bmr9269129a34.24.1796628979396; Sun, 06 Dec 2026
 23:36:19 -0800 (PST)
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
 <CADvTj4rXeAp7PZ7MLxkLCHU2vi9bKMqYBvh=qCf=R0jM3MnY-w@mail.gmail.com>
In-Reply-To: <CADvTj4rXeAp7PZ7MLxkLCHU2vi9bKMqYBvh=qCf=R0jM3MnY-w@mail.gmail.com>
From: Hashem Amireh <hoamireh@gmail.com>
Date: Mon, 7 Dec 2026 02:36:08 -0500
X-Gm-Features: Aa3M54qQRezYlISwmwkd4L_bPvK9qgxS7BbOjk8fhiBqWwnp8FoXx7Ebn96ryLA
Message-ID: <CANSCMJ1o=fAikn1XNhkqZ4qS_72enP3RM8FqOmzV0LRwXi9FzQ@mail.gmail.com>
Subject: Re: acx00: AC300 100BASE-TX link unreliable with one link partner,
 sensitive to cable and tuning values
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
	hashem.linux.contrib.certainty482@passmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Could you test v2 of the TX trim fix [0] on that same kernel and PWM
> series?

v2 fixes it. Same v7.4-rc5 kernel and PWM v12 series, v2 applied, auto
MDI/MDI-X, the driver's own tuning values, neither local property and
no manual register writes. BliKVM directly to the TMO-G4AR, 10
autonegotiation restarts per cable:

- Short, thin cable: 10/10 links stayed up for 10 s and passed a ping,
  with no failed link-ups. Before v2, no setting I tried on this cable
  held more than about 1 link-up in 20.
- Long cable: 10/10, no failed link-ups.

The link came up 1.5-2.9 s after each restart. I also rebooted three
times on each cable. The link came up once per boot and stayed up,
except on one long-cable boot, where it dropped once 7.2 s after
link-up and came back 1 s later, stable after that. That doesn't look
like the earlier 0.6-0.9 s drops, and it didn't happen again.

> A readback of bits 15:12 of AC300 package control register 0x06
> would also confirm whether the programmed trim is 0x6.

Register 0x06 reads 0x6800 with v2 (trim 0x6), and 0x9800 on the
kernel without it (0x9). There was no TX trim warning at probe.

Nothing failed, so there's no flapping log to send,

So everything in my first mail (MDI-X, 0x00bc, 0x708b, the cables)
was measured at trim -7. With the factory trim, the driver's defaults
work on this link.

Thanks for tracking this down!

If there are future patches you would like me to test I'd be happy to

best
Hashem

On Mon, Dec 7, 2026 at 1:47=E2=80=AFAM James Hilliard <james.hilliard1@gmai=
l.com> wrote:
>
> On Sun, Dec 6, 2026 at 8:39=E2=80=AFPM Hashem Amireh <hoamireh@gmail.com>=
 wrote:
> >
> > Hi James,
> >
> > Thanks for the AC200/AC300 EPHY driver. I'm running it (v7.4-rc5,
> > with your H616 PWM v12 series for the AC300 clock) on a BliKVM v4:
> > H616 with the co-packaged AC300 on EMAC1, SID EPHY config 0x0506
> > (AC300, calibration code 6, no low-calibration tuning).
>
> Could you test v2 of the TX trim fix [0] on that same kernel and PWM
> series? With your 0x0506 fuse, the driver adds 3 to the factory code
> of 6 and writes 0x9. The TX trim field uses four-bit two's complement,
> so 0x9 selects -7. V2 programs the factory value of +6 on the AC300.
>
> > With one link partner, a T-Mobile TMO-G4AR gateway (connected
> > directly), the 100BASE-TX link often comes up after autonegotiation
> > and drops again 0.6-0.9 s later, over and over. No frames pass during
> > a failed link-up, and the error counters stay at 0. 10BASE-T is fine.
> > However, when connected via a TP-Link TL-SG105 switch, everything
> > works.
>
> Viktor Lazarev saw similar behavior on an H618 Orange Pi Zero 2W with
> the same 0x0506 fuse. On the vendor kernel, changing only the TX trim,
> he counted nine link drops in 15 seconds with an ASIX AX88179 at 0x9
> and none at 0x6. A Realtek adapter held link at every setting. His
> measurements are quoted in my netdev reply [1].
>
> On my H616 AC300, I measured 69.6 mV between the outer 100BASE-TX
> idle levels at 0x9 versus 115.2 mV at 0x6 on the same transformer
> lead. That's about 40% less swing, but my Intel I211 held link at
> both settings. So the working switch doesn't rule out weak TX on the
> BliKVM. Testing v2 against the gateway would tell us whether correcting
> the trim is enough in your case.
>
> > I counted, per setting, the share of link-ups that held, over 10
> > autonegotiation restarts, with the other registers at their reset
> > values unless listed. "Long" is the original cable to the gateway;
> > "short" is a short, thin patch cable, which is also the one the
> > switch runs used:
> >
> > - Driver values (auto MDI/MDI-X, page 8 reg 0x18 =3D 0x00bc,
> >   page 6 reg 0x14 =3D 0x708b): long never settled (*), short never
> >   held, switch 1.00.
> > - Reset values, MDI-X: long and short never held, switch 1.00.
> > - Reset values, MDI: long 0.91 and 1.00 (two runs), short 0.03,
> >   switch 1.00.
> > - MDI + page 8 reg 0x18 =3D 0x00bc: long never settled (*),
> >   switch 1.00.
> > - MDI + page 6 reg 0x14 =3D 0x708b: long 0.20, short 0.02,
> >   switch 1.00.
> > - Driver values but MDI and page 8 reg 0x18 =3D 0x0007: long 0.25 and
> >   0.57 (two runs), short 0.03, switch 1.00.
> > - The same plus page 6 reg 0x14 =3D 0x7088: long 0.92 and 1.00 (two
> >   runs), short 0.05, switch 1.00.
> >
> > (*) From earlier 10 s watches, before I counted restarts.
> >
> > On page 6 reg 0x14 it's bit 1 that matters: on the long cable 0x7089
> > held 0.86 and 0x708a 0.30.
> >
> > So with this gateway the link is marginal: MDI-X never works, the
> > driver's 0x00bc and 0x708b make it worse, and on the long cable the
> > reset values in MDI make it reliable. But on the short, thin cable
> > nothing helps, while the switch works on that same cable with every
> > setting.
> >
> > The gateway itself looks fine. An Intel I219-V (e1000e) on the same
> > short cable to the gateway held 10/10 link-ups advertising only
> > 100baseT/Full, in each of auto, forced MDI and forced MDI-X, with no
> > failed link-ups, no errors and no ping loss (and 10/10 at
> > 1000BASE-T). So the AC300 seems to be the weaker end, though I only
> > have the one board and don't know the gateway's PHY.
> >
> > A few questions:
> >
> > 1. Do you know of AC300 receive-side sensitivity (the page 6 reg
> >    0x13/0x14 equalizer values, page 8 reg 0x18) to the cable or the
> >    link partner? Where do 0x00bc and 0x708b come from, and do you
> >    know what they buy on the AC300?
>
> Both values came from the vendor's PHY setup. The vendor labels page 6
> reg 0x13 as RX tuning, page 6 reg 0x14 (0x708b) as TX tuning, and
> page 8 reg 0x18 (0x00bc) as TX/RX tuning. Those labels don't say what
> bit 1 of reg 0x14 controls, and I don't have measurements showing what
> either value buys on the AC300.
>
> > 2. Have you seen MDI-X trouble on your boards?
> > 3. The driver currently always sets auto MDI/MDI-X and ignores
> >    phydev->mdix_ctrl. Would you take a patch for net-next that
> >    supports the ethtool MDI/MDI-X setting, so that a user with a picky
> >    partner can force MDI? A device-tree property would be the
> >    alternative; I carry x-powers,force-mdi and
> >    x-powers,keep-afe-control locally for now.
>
> I haven't isolated a fault specific to MDI-X on my boards.
>
> > I have the register dumps, logs and test scripts if they would help,
> > and I'm happy to test patches.
>
> Could you repeat the 10 autonegotiation restarts on each cable with
> the BliKVM connected directly to the TMO-G4AR? Please use v2 with
> auto MDI/MDI-X, neither local property, and no manual register writes.
> For each cable, how many of the 10 links stay up for at least 10
> seconds and pass a ping?
>
> If it still flaps, a link log from one failed run would help. A
> readback of bits 15:12 of AC300 package control register 0x06 would
> also confirm whether the programmed trim is 0x6.
>
> [0] https://lore.kernel.org/all/20261206-submit-acx00-ephy-tx-trim-v1-v2-=
1-d2c799a52f2b@gmail.com/
> [1] https://lore.kernel.org/all/CADvTj4rJV+EVRpbk87+NhViFiOYTOw6J3J-PXUSs=
79k4FGr-kg@mail.gmail.com/
>
> >
> > Thanks,
> > Hashem Amireh
