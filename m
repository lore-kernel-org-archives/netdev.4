Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503042;
	b=Wmj1eBraXRjkfm0DsRip1d9eYIVeRfX5APPRKsQuvse0gp4QvWemG1U8M51U6cqvz1Ww
	 piGSx1v+1pSRjbk9AhJBybBRqXwfW4XeSx+AA+w1D/Lnj5YCfz2v+6io1YRkMohLpEKOB
	 Zgncc4j9Lf3NTEe6pgJYWgkbtu+UDlGOnwHNdmCRTCPjnaZ7MJOB3XmIcVUWFRKXUWnVl
	 lww1LgSPUNPdecOrN+LsJf5DDJqx2OOqprLxIX3cNonuC9ikYMZh7SyB+hDAQ6ZDwJQn1
	 0wDboY6xTjKx/X3qiMVyj5am7LZuosnV/MiYvp/XfiV5pCPINWZ/LVgR9dOom7OhqgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Bnjm0uVWvBpaHXN4AVZd50xJs9wUlwm2Wml3j0p1W+0=;
	b=26z6PSJyJS0uO4gUqx496gatdWA8zEtqfrwkMlPoW9SZ6gSZuUHJ2s/g9ZDJnP0eZc2o
	 +UtCSTIjthbrQ5I9IHsUxk/mcSSlkn7UhB10kzk+/091sVUXHY+cBia112k+/O01u5y0P
	 KuK2SY2dGjOH7IW+2iQ8RwFsawwzOdjGsNAgqxfFoQQiKMtAo+Ciz+RGFpBVoTdI+UORA
	 ym2Xz+4i0IA17S0QO5VBiEjSj8oaOIRmhJGlgJFHEb3R8EZhbBrAXOZkwqIk6WEUWDJNS
	 iaUzT+GqRWcUYZWCU1MpbZRwhwaNdZvzQ5o+u9oxtX8GMe6cVnov09ZqQ0VFu6QvZLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQvbc0Z0;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C356A606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C356A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQvbc0Z0
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5265975e9.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503040; x=1798107840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bnjm0uVWvBpaHXN4AVZd50xJs9wUlwm2Wml3j0p1W+0=;
        b=MQvbc0Z0c/NDNz621RcaA3wUNeAcFUdaLGe+gPYRASpl1EVhsOID5P0UsAQaP5W01T
         x+D8L32Y/rQHI45wPisAeXv1rwE2jIBmqpLcFZ7TmhdHqgGXBdzDoXzcV+4YHV3UaCeD
         FOO6V04Yscu6GmOODJgHgZEDHMJ/ujBUdHDDQH/H3IaOksh3vR6M3JMxIp8F2yxE7qKB
         gXwrIBqk2wd6pIrZJ1xI5pB8ApNLpWQxEmvNp5K+2nRi3arJkBMXrjAGWZUu146U9jmz
         J2bQK7aTbdhNqWdWwbzhKps3Vho/xIi4Q/PE0lOONHMW4h8BbU9A75Osybo0rytDRslD
         vahQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503040; x=1798107840;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bnjm0uVWvBpaHXN4AVZd50xJs9wUlwm2Wml3j0p1W+0=;
        b=kcWjDt+R2WWz0bPJ808ohVV5x2jPLhhJ+hcVmTlyCK5V0/06ABP2a1N127jbamUVsM
         Z14opIgzmrMejPkk/Cvq15iNPenJuLSdgGPOjun6tNgikNZ2kGCjGZr4l+xpZp8HnO3x
         U01euhVU1JOf8zJdLt1Ix8FIfknOU4ZrSsg6vkPaVTQtCPbVmr+zopBRN8BcDRrvX8ez
         mYZ0OYTa06CNp+fSYWm8mqNTffE4NZqkh3HISfAD2E2OtPATAd4FdGJrjK/fK02uvKKF
         EMrFLpy3B+0ZJxPb/MYZH2GrcWxZ+g7OYy2FgCoAwy8ut2eFheAajZnlFAZTWhs7vWSE
         RZvg==
X-Forwarded-Encrypted: i=1; AL+hErEtFYXihi2RmYQGz1KTlMO4WS+6AL4kYJVsqN7CotTZ+2zGSDnA0xhoWS6AP+d5yBXG1XLBezw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe2ocHMtaZMpFFyy4vWBOhpBDFPp38xbeE8jJTabXTvp/ReBca
	BIv1JykNzTB0Ypy0oHROnm+wg0UfLF0ts6UJJiDyGtm/CvF1IK2jUxSp
X-Gm-Gg: AZFdTZeGGtpJtIE77ligPwxIvFWVCOeoJfLXPXFRe3Elnftx47z2gaqcAZAV9TjFAXu
	f0Ft8JsUVQncx8YAbGLUbW+MeB1XkBk1GKuExYgnpt39eFf18VgOF0DzfQPjjiWYO3WB+NbQe84
	RizOyMVK5snn5LdbBvc7N56iHnuUipAauhLvGqYcYY51I1oo2Vfn0MendShxjdYUD01NnC0tSNa
	9s6zGNVo2Zqo+4WroCNebPJ+NrjRqiw3H3KmzqiiZviYSAXL2v0GrRvY2Uvt2BOFFeAqNcSDZyK
	WbiDptXOLJb9fN1bjBTp43kf6xL/z1qbidM4HZv7qmrcRV24WlTLHStuVHtLLG0JghT4zAsnSgv
	1CJ+9QOGdwVQWw3cfOTvgTSMxkQNkxbP9quoUs932NhiXCFFYsoJZntzgVWfQcyAgkqXePIQKGB
	jcpfT+1P7nifzFhZe3fbbLDMBZr/SK9ucq86TsnX343BjeQHbwrbNCSARccf7tpCHzRQHCMhCdX
	3lQI0zvQwxCQiqvE1WlFbEviTDacC1RykUFgRaE+Yfa5V0ODK24DuxbeLchu02YDc6AJrUjYmzM
	sHuSaw/c00V87lZOnZ4U5o2PcbQYBbLue+Ot7Dg0us25AkjN4RcKlASq1qiGWyb+JoWkeQ+8wWG
	T683YR2OCgT0=
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr24524345e9.6.1797503028085;
        Thu, 17 Dec 2026 02:23:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9994fdabsm41121705e9.0.2026.12.17.02.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:23:47 -0800 (PST)
Date: Thu, 17 Dec 2026 10:23:42 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: David Yang <mmyangfl@gmail.com>, netdev@vger.kernel.org, Vikas Gupta
 <vikas.gupta@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Jian Shen <shenjian15@huawei.com>, Jijie Shao
 <shaojijie@huawei.com>, Rahul Gupta <rahul-rg.gupta@broadcom.com>, Bhargava
 Marreddy <bhargava.marreddy@broadcom.com>, Ajit Kumar Khaparde
 <ajit.khaparde@broadcom.com>, Nikolay Aleksandrov <razor@blackwall.org>,
 Jason Xing <kerneljasonxing@gmail.com>
Subject: Re: [PATCH net v2 1/2] bng_en: Linearize TX SKB if the fragments
 exceed the max
Message-ID: <20261217102342.319175f0@pumpkin>
In-Reply-To: <CAL4WiioKT-UONyxQ_656JQnUvwYOhBpu6BuBhz__Vf625z80KQ@mail.gmail.com>
References: <20261216201304.3185090-1-mmyangfl@gmail.com>
	<20261216201304.3185090-2-mmyangfl@gmail.com>
	<CAL4WiioKT-UONyxQ_656JQnUvwYOhBpu6BuBhz__Vf625z80KQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 21:33:09 +0100
Eric Dumazet <edumazet@kernel.org> wrote:

> Le mer. 16 d=C3=A9c. 2026 =C3=A0 21:13, David Yang <mmyangfl@gmail.com> a=
 =C3=A9crit :
> >
> > ndo_features_check is not called for every skb that reaches
> > ndo_start_xmit, and skbs produced by software GSO segmentation are not
> > checked again. An skb with more than TX_MAX_FRAGS fragments gets its BD
> > count silently truncated modulo 32, so the chip consumes fewer
> > descriptors than the driver recorded and the completion accounting
> > diverges.
> >
> > Mirror commit b91e82129400 ("bnxt_en: Linearize TX SKB if the fragments
> > exceed the max"): If skb_shinfo(skb)->nr_frags exceeds what the chip can
> > support, linearize the SKB and warn once to let the user know. Drop the
> > SG check in ndo_features_check() as xmit will take care of it. =20
>=20
> Why ?
>=20
> Check in ndo_features_check() will avoid a big kmalloc() and use GSO inst=
ead.
>=20
> Big kmalloc() can fail under memory pressure.

Aren't skb with a lot of fragments likely to have a large number of small
ones?
In that case it ought to be possible to merge some of them to reduce
the total fragment count instead of linearizing the entire skb.

There is also the associated issue that allocating iommu entries is likely
to be a lot more expensive that a data copy for short fragments.
I've no idea where the cutoff is for modern Linux systems, but a colleague
came up with a figure of 1k a very long time ago.
The iommu cost used to be ignored because x86 didn't have one, but that
isn't true any more.

David

>=20
>=20
> >
> > Fixes: bd5ad9c052c8 ("bng_en: Add TX support")
> > Signed-off-by: David Yang <mmyangfl@gmail.com>
> > ---
> >  drivers/net/ethernet/broadcom/bnge/bnge_txrx.c | 13 +++++++++----
> >  1 file changed, 9 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c b/drivers/n=
et/ethernet/broadcom/bnge/bnge_txrx.c
> > index 472b02cc43b3..a97039b5507d 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
> > @@ -1479,6 +1479,15 @@ netdev_tx_t bnge_start_xmit(struct sk_buff *skb,=
 struct net_device *dev)
> >         txr =3D &bn->tx_ring[bn->tx_ring_map[i]];
> >         prod =3D txr->tx_prod;
> >
> > +#if (MAX_SKB_FRAGS > TX_MAX_FRAGS)
> > +       if (skb_shinfo(skb)->nr_frags > TX_MAX_FRAGS) {
> > +               netdev_warn_once(dev, "SKB has too many (%d) fragments,=
 max supported is %d.  SKB will be linearized.\n",
> > +                                skb_shinfo(skb)->nr_frags, TX_MAX_FRAG=
S);
> > +               if (skb_linearize(skb))
> > +                       goto tx_free;
> > +       }
> > +#endif
> > +
> >         free_size =3D bnge_tx_avail(bn, txr);
> >         if (unlikely(free_size < skb_shinfo(skb)->nr_frags + 2)) {
> >                 /* We must have raced with NAPI cleanup */
> > @@ -1651,10 +1660,6 @@ netdev_features_t bnge_features_check(struct sk_=
buff *skb,
> >         u32 len;
> >
> >         features =3D vlan_features_check(skb, features);
> > -#if (MAX_SKB_FRAGS > TX_MAX_FRAGS)
> > -       if (skb_shinfo(skb)->nr_frags > TX_MAX_FRAGS)
> > -               features &=3D ~NETIF_F_SG;
> > -#endif =20
>=20
> Please keep this part.
>=20
> pw-bot: cr
>=20
> >
> >         if (skb_is_gso(skb))
> >                 len =3D bnge_get_gso_hdr_len(skb) + skb_shinfo(skb)->gs=
o_size;
> > --
> > 2.53.0
> > =20
>=20

