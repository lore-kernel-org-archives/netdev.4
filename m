Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798896308;
	b=Sxa7q+mz1E58IINTuBb3rgbknvyeYx/g4MqRXvQ2q+5OJ9/Fo2YIjRDHCs9u18A9JR+O
	 iKY6JJcPrQId5B6j2iUWzmhCKNWYnQAX3gggMgTIT6aF4CoEY2u0LuGjQ+Y0c1CprKWwD
	 hyAPmEJNqqZG6Pi4S12J+b7xaTdsRrJS1Jx7pG3qtQ6grshc7K54xu+nEcHsPguD3f9Jt
	 xmMS4/U2sHBrilCH+QdQPf6ijG3CmesJaRGWKhrNWUdvybLa/z4U9KhQmagoGcldOmTHK
	 MkOi4dISqrBr5niBtsyVEzeEHS0NL3jEJZmtRQ8pbzyeuqhorli9GmuIsSszzodxVzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
	b=cmUxyjs5KmLQdC7SUl8QhlsqFFIn9E9/19yP8mpJyXLNrjiuzh6/zbUA8TP6b1c3e/9r
	 rLzGUNWf/2rY0Rw9IOTARMMLFxjG+PjAnW0U+lARKUHYjVC7itY1taqw4CT44vuEhwcdr
	 S6vgXTHfIcYQiy/1zjBQtSXWDAwS1mGGfrS/74TbwW+Aewqo/cjxn6iTpzzKLSrSSioKa
	 5e0bdcL6iSYdL3K6lE0Qm0dvOX3LKOVFf1TcVP/JxMISCmrl2qYIGegyOWeGt2nGWxggW
	 k69P/+CsDDA72NlzO0bsBmdBJNm4WKnpDlqv0d5GetlBXBXyyR78d1QVFjFysKGmS0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gohyVKt5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D1A606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 13:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D1A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gohyVKt5
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-722d0f567c5so4771985eaf.3
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 05:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798896307; cv=none;
        d=google.com; s=arc-20260327;
        b=Owu7wNtTkfTkURRM/qIjORSisYhvJAikjumItLEhztnwQfsKuPEyxHZ6Nsjv0nd0RB
         3JqIkMfguwS29/Crw8zspbDRHxnZMlSeE1IivpOh2mmDO7ShUEBilzEtCC9/q7uVioeO
         9sO9rZxu6YJ6wyjNeuspkH4LVk+dPTDGVEzTbR2FgUg1N5TzilSegLKdmfnTaFlkMtd6
         ypG3cWTfO4qS2U2qIZEBQU2yNoLuc0pVFqJaYO0CBgceL9E1T9x7XC0ot7wydkRbA8n2
         5PkFXAARwYNEy/j/hdZN8tmMq8i89U2WIH5qBVtUEyCpNf99Q04JFrjyKptlTjTDBYCI
         ffUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
        fh=pwT0rTHE1IuwU7BtknwKRq0A07/rAJqBKrfwOncq2yk=;
        b=KVvypry2rxhHcgLaPpeN5Zx/mnwyjcKvSxFveMUcghvAYuKUnGWdX3pNmvdh4yj/GO
         pjgBgMT+DDyciAVnYtlknIwbcVe1lhmzrfQCcU1sLJjYJZ/dprnSpYe838cqeYstcBgl
         WdiFmepnphu9nkeVZbLpD68bq0qoUi8SqQR8V75H8F2mN+r+4Jg62dxdxe/L1YCb8Koo
         RXKMbt6iX1L77oeI+Geb1uQtWODBDO68FPdToQaxc6V6ixNJ+nDPHiOo1vTZ2gDJ1Mxg
         6TgxgNvF0CGOI++YCrTtmG/Yp9PaCqPcdZoUup1GjKecmnaS2J5ZsGhNxB+vFgDZ8gYK
         gIrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896307; x=1799501107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
        b=gohyVKt5Jz5TW5BslJk6ALU9w6KJSsPCGkA0ljQ1ct9UUVcgRoqy3QYIzTav6yQHHd
         g29RZXMgKZJ87rQLlDTyg8uBv0GNm71Aae8oS2n2eT8ZvAreFfpOW8/Cama9TfDuZshF
         fxbttu6eCDsKsepp9SWrc3gObu2C1rMRcZCdWbOSOmEFFY0Y++A9f+vpzdsb0wWQYzet
         F8gk0uIGf85oYTu8SFaXPcosEvweuVllrnsVGSseNv1uvCIo3ZAybqOJ/wwqbkXyNaC9
         bfihP81K0Bfpe+0EwA5EGVllnVMk2C4W0h3LwWNe7nso9WqvQnGAaEch2lc3T1CnBcsl
         xNMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896307; x=1799501107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
        b=Hbe6CcYbWtoSG5ofBFgx8PS+BOePtm2BFn3b9dTreuAfdJTZjh2rC3v5QHnaz6oRK2
         L/V99U3mA/65++IpPxMsVFIXKsPh2qw/E3MtSFNweUO4NDQ7X8mMQrFc6SNMDoJ+umcp
         3Zcxs+voVxA57qPAc5y6+AS6yFmiv0ot8q/2sCK/qiwiNLnp3T7heHXH/SZqwF6qDrgn
         07DVr39mOsbIbxrkTDrXtgLpz7YUtSuZeGiZ84cXPenGg/4pcAtsExn5WQ7DHcYLVs0O
         MXkqIPTQec9WSg8BgAmygWfrfEBfAE7dhtgjAZX9iJWroCshQQNAf/myn8TtKfN9ABY+
         oAbg==
X-Forwarded-Encrypted: i=1; AL+hErGI8XmIhnwPRvpDfWRZ2rnml+B5q4FWpB7qL0MjWTbR0llxBaXqChsbiIx7VvUReEyZizPdzMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6AC8HuVopw1hhD1fvBgKG6sVhkaMAxP4tBIVCz5rrKeKZ2ZFC
	HUkDvVZQb1JOold4s7lz24DXgAkcPBMXekNqprlZw+0pNvrCtmt0ilqA0NH+4G1PwuIFoXFjWgW
	MeQGXDwu5+dY7uYftAe/0GzfTSATWsZc=
X-Gm-Gg: AZFdTZfRUqVVfTlczPGMYx6c15Q3Gpi+k/9FdNWHCaxAgDVsKP0jL53VvSrJUB3X4gU
	QWWAHQOUz25GDiLXN+6WVv8lvK6iPav6GQBaG3Mj54fgzd7uWK5GPIYeSsYdfpiFv7wpp2Zbfy3
	Wqr5WhTWWY2mpUl1oNwSAXFjDjJPTvEAFTyHSxImQjIG4ueR4JaE091pBxOakfCUbIBPKW1iq4f
	PHLV33g7WJjYCojuKf/oajNHuyW8WEaFqjcow/e4JrOX+BHYwUtcQl7TjXMN61VjLzeJhKPvPa4
	1o8Str9YkR9yTlFtuEOhbfUJZcHs3nkDR4PxoTUjsvZwd1koK3MR+cU+PVYecAeOVvw75UyRaKi
	wI2wvXWgvYvcd3Af25N2G4AA2d3NVU9Aujf5UabaFlcNXCzXmpG1WUn3DJHLNI+y6Wlup8n3I0e
	E5jhusSxfQWQ5zEyoAhPxPyw5fjoG4N8jcRZ6kGRIUhIImovgwFu9/yOvKWDE7RaZ8zmA5rCA=
X-Received: by 2002:a05:6820:a182:b0:71d:fe7a:623a with SMTP id
 006d021491bc7-73ac667b8f5mr23824359eaf.57.1798896306720; Sat, 02 Jan 2027
 05:25:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
 <20270101032431.31469-2-kerneljasonxing@gmail.com> <sashiko-outbox-295150@kernel.org>
In-Reply-To: <sashiko-outbox-295150@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sat, 2 Jan 2027 21:24:29 +0800
X-Gm-Features: Aa3M54oNI4f7AAvPGNrP3MWR6HHf236wc-5v3mBC-BrGzOBPCRc-lsPdK2_EgXI
Message-ID: <CAL+tcoAz_fCTyi7Q6F85KVDGSc3jzY6N9kGxNaahOZdhBXnLgQ@mail.gmail.com>
Subject: Re: [PATCH net 1/4] net: store RX hardware cycle timestamps in skb_shared_info
To: sashiko-reviews@lists.linux.dev, Willem de Bruijn <willemb@google.com>, 
	David Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, 
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, jacob.e.keller@intel.com, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, dima.ruinskiy@intel.com, 
	Kuniyuki Iwashima <kuniyu@google.com>, Richard Cochran <richardcochran@gmail.com>, 
	Gerhard Engleder <gerhard@engleder-embedded.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev <netdev@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

+ maintainers && netdev ML

On Sat, Jan 2, 2027 at 11:26=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] net: sock_recv_timestamp() drops RX cycle timestamps when
>   hwtstamp is zero
> - [Low] net: napi_reuse_skb() leaves SKBTX_HW_TSTAMP_NETDEV and hwcycles
>   stale
> --
>
> commit 68a1ea553b53c354021a53bcfbaf048a2b39fb0a
> Author: Jason Xing <kerneljasonxing@gmail.com>
>
> net: store RX hardware cycle timestamps in skb_shared_info
>
> This commit stores RX free-running hardware cycle timestamps in
> skb_shared_info->hwcycles (unioned with tskey) and updates get_timestamp(=
)
> to read them via skb_hwtstamp_cycles() instead of netdev_get_tstamp().
>
> > diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> > index 4ad79de78f03b..93c3759afdb57 100644
> > --- a/include/linux/skbuff.h
> > +++ b/include/linux/skbuff.h
> [ ... ]
> > @@ -1819,6 +1822,15 @@ static inline struct skb_shared_hwtstamps *skb_h=
wtstamps(struct sk_buff *skb)
> >       return &skb_shinfo(skb)->hwtstamps;
> >  }
> >
> > +static inline void skb_hwtstamp_cycles_set(struct sk_buff *skb,
> > +                                        ktime_t hwcycles)
> > +{
> > +     struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> > +
> > +     shinfo->hwcycles =3D (u32)ktime_to_ns(hwcycles);
> > +     shinfo->tx_flags |=3D SKBTX_HW_TSTAMP_NETDEV;
> > +}
>
> [Severity: Low]
> Does napi_reuse_skb() leave SKBTX_HW_TSTAMP_NETDEV and shinfo->hwcycles
> stale on recycled GRO skbs?
>
> In net/core/gro.c, napi_reuse_skb() clears shinfo->hwtstamps.hwtstamp but
> leaves shinfo->tx_flags and shinfo->hwcycles untouched.  A recycled skb
> reused by a napi_gro_frags() driver for an untimestamped packet then stil=
l
> has SKBTX_HW_TSTAMP_NETDEV set, fabricating a stale cycle timestamp.

My take on this is that if we really need to touch this, this belongs
to the net-next material which should be working like [1], because:
1. it's the pre-existing behavior.
2. igc/tsnep drivers so far don't call napi_reuse_skb().

[1]:
commit d0d3e9c2867b32c9c70e39e74b9425871cf0042a
Author: Eric Dumazet <edumazet@kernel.org>
Date:   Wed Oct 15 06:32:21 2025 +0000

    net: gro: clear skb_shinfo(skb)->hwtstamps in napi_reuse_skb()

I will try it after net-next opens.

>
> [ ... ]
>
> > diff --git a/net/socket.c b/net/socket.c
> > index 2f2c89abd23df..7c4856c1b029d 100644
> > --- a/net/socket.c
> > +++ b/net/socket.c
> > @@ -888,6 +888,17 @@ static bool skb_is_swtx_tstamp(const struct sk_buf=
f *skb, int false_tstamp)
> >       return skb->tstamp && !false_tstamp && skb_is_err_queue(skb);
> >  }
> >
> > +static ktime_t skb_hwtstamp_cycles(const struct sk_buff *skb, bool cyc=
les)
> > +{
> > +     const struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> > +
> > +     /* ptp_vclock_cc masks cycles to 32 bits; BIT_ULL(32) keeps 0 val=
id. */
> > +     if (cycles && (shinfo->tx_flags & SKBTX_HW_TSTAMP_NETDEV))
> > +             return ns_to_ktime(BIT_ULL(32) | shinfo->hwcycles);
> > +
> > +     return shinfo->hwtstamps.hwtstamp;
> > +}
>
> [Severity: Low]
> Can sock_recv_timestamp() drop valid RX cycle timestamps when
> hwtstamps->hwtstamp is 0?

I don't think we can see a valid hwtstamp that is actually zero.
Drivers only set it to zero during initialization or reset phases.

Thanks,
Jason

>
> Previously, netdev_data shared a union with hwtstamps->hwtstamp, so
> SKBTX_HW_TSTAMP_NETDEV implied a non-zero hwtstamps->hwtstamp.  Now that
> hwcycles is stored separately, sock_recv_timestamp() still gates
> __sock_recv_timestamp() on hwtstamps->hwtstamp alone:
>
> include/net/sock.h:sock_recv_timestamp() {
>         ...
>         if (sock_flag(sk, SOCK_RCVTSTAMP) ||
>             (tsflags & SOF_TIMESTAMPING_RX_SOFTWARE) ||
>             (kt && tsflags & SOF_TIMESTAMPING_SOFTWARE) ||
>             (hwtstamps->hwtstamp &&
>              (tsflags & SOF_TIMESTAMPING_RAW_HARDWARE)))
>                 __sock_recv_timestamp(msg, sk, skb);
>         ...
> }
>
> When a socket enables SOF_TIMESTAMPING_BIND_PHC with
> SOF_TIMESTAMPING_RAW_HARDWARE and no software timestamping, a packet whos=
e
> adjustable PHC timestamp is 0 skips __sock_recv_timestamp() and silently
> drops its vclock timestamp even though SKBTX_HW_TSTAMP_NETDEV is set.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101032431.31=
469-1-kerneljasonxing@gmail.com?part=3D1
