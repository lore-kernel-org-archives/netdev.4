Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272618;
	b=fhD07ZtL5fFfBvwfrAecroEVpKjrMpg42wBPL81CyRoGcM6gfByOlGu0Pm0I3kzUNUFa
	 3I7HHBMhik73h7YiwXz2KwEomv0exTHsFefWF2Q1qHE9kELRKYfcy7ti7kdNN9qYRrX0E
	 N0guB3/+j5KyH86RMPk0Yba9TrbF2jLVtmhNzP+tulTN9wV0xsoHargQ6dg5Nb7e+cw4F
	 VnV2EcchWwjASnpGyeBgZIr6GRgEUezECJmlP2vhr2oUu4peEY8wYvXFNcJYbmB6wJBkw
	 P0DeShrEYdjiOU01CAQw+CDBYPem0iiL2RGQFhfHTmSy075J9uZDo9mN03Itq9EkIvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4d/whmypn9sePM/WcbR5lXRuveSkmKJzad2pDCa8ZqE=;
	b=wFoMVNh+sakyLh4agjCOEotWK+qPZuPie8MZqNz2keCch0tdyjwd0aQ8RhDe7x2gRlWk
	 1ije0uPqxgXmC4S+NVawpaQ9idZhQVNM7j0tqObr2PR8t7MoKjLTOJSlIz/hYz6aixcp+
	 cz0RHnJEtOeYgHtoHvJNCsv49nrVlVTVCke/aXHun5kF/2T3cx4S221hpGTdeqYVyhf0L
	 iSvMBHJcI45VONeGr2bX+cpDhmrMlysVxA1OpuBGUAdw0Eo8Sld5YENDzEdLlm4hZ1MBw
	 JLKXRB+01mKDu61wMFVOVvMZbZM3k/n0PuouaZCGZ6MyiPQZhD8Fo0njQMPSNeMmPCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KBQ6mZtZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8B4606A324
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8B4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KBQ6mZtZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a018493d57so11295e9.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:23:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272616; cv=none;
        d=google.com; s=arc-20260327;
        b=GaMC41M90ChLDUw4/m+U5n0cC3UqTQfJgXRFaAYIeth5Zew0mnV7O63snyhthaJn4S
         DyHsz++YbH6hn3NDbM/E0Zav1uh7Avp3105EC7fAWdz6XM14cx4sbG97VUCKAy4WHUtt
         3nNsaDuamsCv/A39o0xdQUTa1No5xq9wuf6QSnFp56l3ufaDxQESBQzzrFGrYDirEoll
         ue+AZGLBkf11vPjgb/NUgfUwA0Ty6/DpqoIxF0x0Gp3+cYYAZbjevSfhO/6JygUWKSmb
         TGq0mvPPUy85FbSZ6Mnj5hvMyIZq6PlWCSYExn1Sp//nz2yUwRl05nrBI25VPTPKXTn5
         +hWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4d/whmypn9sePM/WcbR5lXRuveSkmKJzad2pDCa8ZqE=;
        fh=v3awoFwsOGbWioYlJbM2I1YavW5mlmgT7RZNf4+AkWE=;
        b=XVfpbTtKc6cLKY2oczz46p17I89jihVneqWkuSvwwgbgXzt2kOsicir0GeNqPK5uE1
         BPCVWMm9BduLlVfSuO43rZ9mVp2GNZWhbG49iBbEs6XqxTVVYWQWT+iDAeSV5ZVqgmGo
         Qwq1UWo6QeOA34V2Dd9Nc+yrLQ8xWYC12utmEp2ZOiPljr8ist4Q812kLVYRnhgEHvIw
         p67E3BiylGbYBmmV6LkdizAOOzHQVNB4xJektEgm727CPwhtldnwXcwqqzgmtZRSNDB3
         LtKST7vC55LmAs8FAPtVL+MRTqRFpyboE0+uqqXrPuoyiZn1M+rAhFS10MExqSNQUUgv
         yBag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272616; x=1797877416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4d/whmypn9sePM/WcbR5lXRuveSkmKJzad2pDCa8ZqE=;
        b=KBQ6mZtZWUu+3Uzx+EPJY9FozW84MWSZ5LY8sXuc06NYbXcuGn56oVDVa6v6NhiMAl
         OHbggBl4+srYuNzNn8i8oiDSw6zGOStMYiiY4zb5tSlAYKRHf4ShVKofvuEnCbUrMf/U
         L2yTswjUO430KlFJrJTWEe36WzMCsWky1Fqie4TWkC4WGEseAsH9wuqMOI+3ZoelboIU
         w4I1FHETdOT+EQ/n8LRCaiLk5Am78iEElBJ5x/uwb53lGRKSahu6lNEEFqKwx19/6n52
         oClLsN91v+UKBjl9jYI6szeB8zQ63DhHpcIoXC62bXPisSkfOJzK0PikZByzrgvXbRb0
         kyEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272616; x=1797877416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4d/whmypn9sePM/WcbR5lXRuveSkmKJzad2pDCa8ZqE=;
        b=WDdac15jkSDuDVB/YP15nh7lzBwGbMPaVWOOrWrOEe+PWpzIWhedYh246ZzKvMXq8C
         ICJmT+N+/V69Lpc8abIKduSra5pDsbg0JOwaJ9WbU5r2YJ1HnbJsoLUmV01GWYZQFkCb
         AVMZ6cEtlI0BMkImsUEbk4gX3+7VZMy+uMTHDeImAKTAtQZsSyY5IusaAgv45E0EJ+iu
         NZINpFzqPzprE3/JKIRlZbATBdBlN0mq1WR6/3MjsChETpPBvsP3mAE9zd3p/eDxFNfc
         UKkqtNbPQ7EcBz32ScFc8Fj6wDJDGzRQtufg0OeagP+wafcn4aquNfUXQHG8W21dRXz4
         skjA==
X-Forwarded-Encrypted: i=1; AL+hErHbyylSvw3GHosvX6suHq2xNhWwMm2ht6sHLtMR/bU8/QXYIiMIcTroFBwmYuNSEkettmD+4Vg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Coh7PkacUifyMdcuoYs7u9aeHcXqTjKcTTK6sbd89GJ3KcVN9
	a/pTIbEfhjWiEUKN8XjhSmbvcyrEF4NFLiqZHMFXmo3hkGswccPpU5ilG8ntr0KMUtslyu3qTmg
	wKJSaqQDAK4N2HpqWzi9V/1CHBwa8dOhBks4LLjHZPblU1S2nnYAFNdbq
X-Gm-Gg: AZFdTZdtafVWr8yD1DdWyu9N9JIy1JRGNnj0w0yKBR/nhsmAWonO+DE/+droOLW5HD9
	4f5CruMYABlPhhJBDf245fHPWzXWardMzt/UGjWpL30svTGuHepOPW0SZ7V5ktKaebj0rSpUDZV
	fJKivO6mnls9xBI+oqclQNxmHZJ2nJX+JJXDIlQmpnlgFinwiSdbPsnrVnn+fyWIE0uPmfSj55W
	0Uk7JWaAEYlKxyghqAsn9vGhlCMdyiJO+Hr2nx3PvBYrnvgdxEh6ttOk0ISEF6o59XtVjsG44Lm
	+I20aAd/aOQHKceE/gs9gqynw6GI4UqcjbOzprdWFKquXPz/4vpcD3kCXXYCfmXZZVohjrf71yn
	Es4MS3zPGx2pVl9hADXL24QJOXHN+tIqyiq8aE4rdtJzhw74rF6GRTLf2n6tpKnibnVdwyCZL98
	dcm5YQal7Vp2hvBw==
X-Received: by 2002:a05:600c:34c6:b0:4a1:fb0b:1c9c with SMTP id
 5b1f17b1804b1-4bd8aed1993mr8305e9.10.1797272615585; Mon, 14 Dec 2026 10:23:35
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210010619.2951903-1-namangulati@google.com> <willemb.287ec29690adc@google.com>
In-Reply-To: <willemb.287ec29690adc@google.com>
From: Naman Gulati <namangulati@google.com>
Date: Mon, 14 Dec 2026 10:23:22 -0800
X-Gm-Features: Aa3M54pCvhXwKC_bonbogaYn91oEleUfAoGOLdiVPnKbfrS36ixYMHiKPoIYIzc
Message-ID: <CAMP57yWXydRMGrbr3iACjOK6B+By0_GVcJR1Dv9z_dchWsEf4g@mail.gmail.com>
Subject: Re: [PATCH net] veth: check NETIF_F_GRO in dev->features instead of wanted_features
To: Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 8:02=E2=80=AFPM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> Naman Gulati wrote:
> > veth_gro_requested() checks dev->wanted_features & NETIF_F_GRO instead
> > of dev->features & NETIF_F_GRO. It originally inspected wanted_features
> > in commit d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> > because attaching an XDP program used to force NETIF_F_GRO into
> > dev->features. Commit d7db7775ea2e ("net: veth: do not manipulate GRO
> > when using XDP") removed that manipulation, and per the documentation
> > dev->wanted_features should never be referenced in drivers.
> >
> > When userspace enables NETIF_F_GRO via ethtool on an IFF_UP veth device=
,
> > ethtool sets NETIF_F_GRO in dev->wanted_features before calling
> > __netdev_update_features() and leaves it set even if ndo_set_features
> > fails and the napi was never enabled, yet still causing
> > veth_gro_requested() to return true.
>
> This part is correct: the user requested the feature, so it should stay
> in wanted_features.
>
> This driver has a weird history of (ab)using wanted_features to learn
> whether the feature was set or arrived at with XDP.
>
> > Subsequent paths that use veth_gro_requested() to infer whether GRO NAP=
I
> > is active then operate on uninitialized or deleted NAPI state:
>
> This is the issue, and indeed renaming to veth_gro_enabled() and testing
> dev->features is correct.
>
> > - veth_close() calls veth_napi_del() -> napi_disable(&rq->xdp_napi) on
> >   a NAPI instance that was never enabled. On error rollback,
> >   netif_napi_del() leaves NAPI_STATE_SCHED | NAPI_STATE_NPSVC set, so
> >   napi_disable_locked() loops forever in usleep_range() while holding
> >   rtnl_lock() and netdev_lock().
> >
> > - veth_enable_xdp() sees napi_already_on =3D=3D true, skips NAPI setup,=
 and
> >   publishes an uninitialized rq->napi pointer.
> >
> > - veth_disable_xdp(), veth_enable_range_safe(),
> >   veth_disable_range_safe(), and veth_set_xdp_features() similarly
> >   become inconsistent with the active NAPI state.
> >
> > Check dev->features & NETIF_F_GRO instead and rename
> > veth_gro_requested() to veth_gro_enabled() for clarity.
> >
> > To properly guard the code against future bugs, will attempt a broader
> > follow-up cleanup on net-next in veth to not infer napi registration by
> > NETIF_F_GRO alone.
>
> How much broader a change is needed?
>
> Can it just use
>
> while running: rtnl_dereference(rq->napi)
>
> to enable: priv->_xdp_prog || veth_gro_enabled(dev)
>
> (also, move such statements below the ---)
>

Yes that's exactly the change I was thinking of making. Figured that
can go separately on net-next.

> > Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> > Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
> > Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GA=
E@google.com/
> > Signed-off-by: Naman Gulati <namangulati@google.com>
> > ---
> >  drivers/net/veth.c | 20 ++++++++++----------
> >  1 file changed, 10 insertions(+), 10 deletions(-)
> >
> > diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> > index faa837acea7b7..5e6260e66fda6 100644
> > --- a/drivers/net/veth.c
> > +++ b/drivers/net/veth.c
> > @@ -1124,9 +1124,9 @@ static void veth_napi_del(struct net_device *dev)
> >       veth_napi_del_range(dev, 0, dev->real_num_rx_queues);
> >  }
> >
> > -static bool veth_gro_requested(const struct net_device *dev)
> > +static bool veth_gro_enabled(const struct net_device *dev)
> >  {
> > -     return !!(dev->wanted_features & NETIF_F_GRO);
> > +     return !!(dev->features & NETIF_F_GRO);
>
> nit: the double negation is not needed

Will fix and respin.

>
> >  }
> >
> >  static int veth_enable_xdp_range(struct net_device *dev, int start, in=
t end,
> > @@ -1190,7 +1190,7 @@ static void veth_disable_xdp_range(struct net_dev=
ice *dev, int start, int end,
> >
> >  static int veth_enable_xdp(struct net_device *dev)
> >  {
> > -     bool napi_already_on =3D veth_gro_requested(dev) && (dev->flags &=
 IFF_UP);
> > +     bool napi_already_on =3D veth_gro_enabled(dev) && (dev->flags & I=
FF_UP);
> >       struct veth_priv *priv =3D netdev_priv(dev);
> >       int err, i;
> >
> > @@ -1224,7 +1224,7 @@ static void veth_disable_xdp(struct net_device *d=
ev)
> >       for (i =3D 0; i < dev->real_num_rx_queues; i++)
> >               rcu_assign_pointer(priv->rq[i].xdp_prog, NULL);
> >
> > -     if (!netif_running(dev) || !veth_gro_requested(dev))
> > +     if (!netif_running(dev) || !veth_gro_enabled(dev))
> >               veth_napi_del(dev);
> >
> >       veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
> > @@ -1268,7 +1268,7 @@ static void veth_disable_range_safe(struct net_de=
vice *dev, int start, int end)
> >       if (priv->_xdp_prog) {
> >               veth_napi_del_range(dev, start, end);
> >               veth_disable_xdp_range(dev, start, end, false);
> > -     } else if (veth_gro_requested(dev)) {
> > +     } else if (veth_gro_enabled(dev)) {
> >               veth_napi_del_range(dev, start, end);
> >       }
> >  }
> > @@ -1295,7 +1295,7 @@ static int veth_enable_range_safe(struct net_devi=
ce *dev, int start, int end)
> >                       veth_disable_xdp_range(dev, start, end, true);
> >                       return err;
> >               }
> > -     } else if (veth_gro_requested(dev)) {
> > +     } else if (veth_gro_enabled(dev)) {
> >               return veth_napi_enable_range(dev, start, end);
> >       }
> >       return 0;
> > @@ -1313,7 +1313,7 @@ static void veth_set_xdp_features(struct net_devi=
ce *dev)
> >                                    NETDEV_XDP_ACT_REDIRECT |
> >                                    NETDEV_XDP_ACT_RX_SG;
> >
> > -             if (priv_peer->_xdp_prog || veth_gro_requested(peer))
> > +             if (priv_peer->_xdp_prog || veth_gro_enabled(peer))
> >                       val |=3D NETDEV_XDP_ACT_NDO_XMIT |
> >                              NETDEV_XDP_ACT_NDO_XMIT_SG;
> >               xdp_set_features_flag(dev, val);
> > @@ -1416,7 +1416,7 @@ static int veth_open(struct net_device *dev)
> >               err =3D veth_enable_xdp(dev);
> >               if (err)
> >                       return err;
> > -     } else if (veth_gro_requested(dev)) {
> > +     } else if (veth_gro_enabled(dev)) {
> >               err =3D veth_napi_enable(dev);
> >               if (err)
> >                       return err;
> > @@ -1444,7 +1444,7 @@ static int veth_close(struct net_device *dev)
> >
> >       if (priv->_xdp_prog)
> >               veth_disable_xdp(dev);
> > -     else if (veth_gro_requested(dev))
> > +     else if (veth_gro_enabled(dev))
> >               veth_napi_del(dev);
> >
> >       return 0;
> > @@ -1644,7 +1644,7 @@ static int veth_xdp_set(struct net_device *dev, s=
truct bpf_prog *prog,
> >
> >       if (old_prog) {
> >               if (!prog) {
> > -                     if (peer && !veth_gro_requested(dev))
> > +                     if (peer && !veth_gro_enabled(dev))
> >                               xdp_features_clear_redirect_target(peer);
> >
> >                       if (dev->flags & IFF_UP)
> >
> > base-commit: 39938b43216c6b673630304413616042d6cced3f
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
>
>
