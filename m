Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456390;
	b=1DACNSfDIkcX8maTQqc/FP94EoGUmkpz5i+C5LC3JPupSym0OHVSFGalbuD7idudBjVW
	 Wuna6GvZaq3/qP3YV113q+0lwrJeh07/VSOb+BhXA70ZIHWTuE2Fd5+yIhEXAMQEtzV5K
	 pBDVbSLnE2AY8ZAOAB4fUqSh3OJhVCjkw8Pwi5I2U2h3uELAugbqmcUMG5TFiPUd+484r
	 0C+d9k2rF6cOPuLNjT10718WFdhqqEh+J7R4TDazmM3clkWD88S7dTi/b9qr8LYDK9AcH
	 1SL1R2jfb3kBIZCe5rNJR4o347r8RqaJg817KHeJsBmN6XBjrKrBs5YlcboCprCN3JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456390;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aO6B3EwjVu4e7pMRQjdsW9xdOiAIRrfLPDKFdrZJlzU=;
	b=qtM1QLc4Bw8NFJSnLauoJn8FikE5Y01Dmv9gXRWPFp3qg1Wyqw/Wz/AcTUaWLxJG8GEW
	 o/y3r3DFinpHRqPqv1P91e8KnDHFESy0kXYli51TOSeEfrAzXEjwYk/NiqVIs0LtykMF/
	 M1qHEIlWYMEnSO45ltdugsSmE0NhPQW78yA87KwhzsV0S6bBKrhpC8GuBgXtnzTnzBoMS
	 XizYKnNeodFoyz1eoU3WDERFFSj/xegYACL/GngsHBR6f45ZBXWO9JWbCU5T6tjLRnI3F
	 hcycjQC805fm0M7z4axmW7ZSXk+yYG1vauBtbA4z8y9SxLxC5nojbfWEO5XqugKAYOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMadk+Md;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFD7606A32D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMadk+Md
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96DEE1F00936
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456390;
	bh=aO6B3EwjVu4e7pMRQjdsW9xdOiAIRrfLPDKFdrZJlzU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KMadk+MdGZ2S61gcG12eUt5rXk9YVV3hrlGN4E1FYjsXUkPgb7wr+qZyfAqy8EEe2
	 Mm/VXYHLS3BfA/1nk0YkdUjnBLOjoVKbUOK1LepODbcR3exkRb3HJgmXG7k9u3EARC
	 cS7+dqhWN4LUPXq9y22PUbVru+mH5LvoOX6TOme66Ng8B/hz0/EklRBINBPfjPgR78
	 Xqi47I7pILHh+zQRxmJwxd0NH9De5meNPrma5U1OAQkLJdE3VYaN4M5BifnCkUMoH/
	 6saNeSncM9L9kNToAqsM7hOQYx/79xuL9gTzqXfjxP4vG/DLcNQcGW2P5bu5uQMp9u
	 cuuKH/lcCbTaQ==
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-53ec2cc397aso53816b6e.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:26:30 -0800 (PST)
X-Gm-Message-State: AB4q+uHIXzZY9d8vSCsm0EG44vmf4N2u0ZhxEk+yG2MdxNWq9s+5h78U
	hvx+bMWKlPdivll7VWYR0IQEoJcYJAgZt87nAkhk4ZJWBKZgIz/TPFGobJADfm4/bHnbkqUCVqZ
	4c+YRsk4eushQBswxGwKPCbCeBkHFq2Q=
X-Received: by 2002:a05:6808:1922:b0:57f:86d1:6b3e with SMTP id
 5614622812f47-582425e1888mr2996189b6e.26.1797456389977; Wed, 16 Dec 2026
 13:26:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216201304.3185090-1-mmyangfl@gmail.com> <20261216201304.3185090-2-mmyangfl@gmail.com>
 <CAL4WiioKT-UONyxQ_656JQnUvwYOhBpu6BuBhz__Vf625z80KQ@mail.gmail.com> <CAAXyoMPL1Rg+z3C5n84j+p-b1Av+u78hv84HBw4Box2EZ+nX4Q@mail.gmail.com>
In-Reply-To: <CAAXyoMPL1Rg+z3C5n84j+p-b1Av+u78hv84HBw4Box2EZ+nX4Q@mail.gmail.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 22:26:18 +0100
X-Gmail-Original-Message-ID: <CAL4WiiqT6_xbyyu7yrwWfuUv5zdpjPYr7MSJufi3qorU_srNDg@mail.gmail.com>
X-Gm-Features: Aa3M54qi0RaZXMi-12wOiUIKhR2dvqrq_l0uSk_gZ_vctvi937Pd3E-X9HNln1k
Message-ID: <CAL4WiiqT6_xbyyu7yrwWfuUv5zdpjPYr7MSJufi3qorU_srNDg@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] bng_en: Linearize TX SKB if the fragments
 exceed the max
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Vikas Gupta <vikas.gupta@broadcom.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jian Shen <shenjian15@huawei.com>, 
	Jijie Shao <shaojijie@huawei.com>, Rahul Gupta <rahul-rg.gupta@broadcom.com>, 
	Bhargava Marreddy <bhargava.marreddy@broadcom.com>, 
	Ajit Kumar Khaparde <ajit.khaparde@broadcom.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Jason Xing <kerneljasonxing@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 16 d=C3=A9c. 2026 =C3=A0 22:19, David Yang <mmyangfl@gmail.com> a =
=C3=A9crit :
>
> On Thu, Dec 17, 2026 at 4:33=E2=80=AFAM Eric Dumazet <edumazet@kernel.org=
> wrote:
> >
> > Le mer. 16 d=C3=A9c. 2026 =C3=A0 21:13, David Yang <mmyangfl@gmail.com>=
 a =C3=A9crit :
> > >
> > > ndo_features_check is not called for every skb that reaches
> > > ndo_start_xmit, and skbs produced by software GSO segmentation are no=
t
> > > checked again. An skb with more than TX_MAX_FRAGS fragments gets its =
BD
> > > count silently truncated modulo 32, so the chip consumes fewer
> > > descriptors than the driver recorded and the completion accounting
> > > diverges.
> > >
> > > Mirror commit b91e82129400 ("bnxt_en: Linearize TX SKB if the fragmen=
ts
> > > exceed the max"): If skb_shinfo(skb)->nr_frags exceeds what the chip =
can
> > > support, linearize the SKB and warn once to let the user know. Drop t=
he
> > > SG check in ndo_features_check() as xmit will take care of it.
> >
> > Why ?
> >
> > Check in ndo_features_check() will avoid a big kmalloc() and use GSO in=
stead.
> >
> > Big kmalloc() can fail under memory pressure.
>
> I think your claim only holds for `features &=3D ~NETIF_F_GSO_MASK;`,
> not NETIF_F_SG.

Exactly, make sure to change bnge_features_check() accordingly.

#if (MAX_SKB_FRAGS > TX_MAX_FRAGS)
       if (skb_shinfo(skb)->nr_frags > TX_MAX_FRAGS)
               features &=3D ~NETIF_F_GSO_MASK;
#endif
