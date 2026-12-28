Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798484507;
	b=PLy0ENbUl2CQdm4t6n5QeQZsLj9nOkxAWuaJzgaX6JXBvWv1+Ya1rExIhL0z7hPCdMtb
	 drXIjIEEZ1y4FJWyHQwTgpnsCtvPo6G+tAerQu3YYAq8uS5HAFOkgUi8zO7rQUPhJzYKX
	 jWem+XC3MHhGs8Q7qWJRSDbnH0uJ5fhJDm18FR3ltRr9p77FCYHaj8RRqi1xJ5BdNDnzy
	 SEpzY7yvIN//UPDNWdRCNLFFA2/9evy4Iy5KcxwmvXFFQ4p4vcDbBaQyPER9y/cut6/AB
	 de1rduGIcmdFudU2XR7oswaQxPyi3mobhkAxCtz32Tzos1Hc9LtG8AX9/pzkajfLo1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tY3e7QLwzSzReu47CetXEAwQnVEJiUckGpCcyjqaKaE=;
	b=kFYna98eNQQKhcox5RWFsljEKQknuXdkSXeqpgZdRMddKpZZ9V9MI/fwQkAwzPuPk8ON
	 x9O9Pw1Si+k0mCeNtuIltYwFwtQe3PELgwbgnu2lKSMM8ZNhWkxWRzL2PXdJtodZgag35
	 ipY1SJQmd+EMP8Nk+JT0uGyZpuG69w6UEFAeHgBYNlVJBVTumEzaDVDg1Uq52BFk5Y2DM
	 8fMdcrsTc8C2cr9yXeQKsptaK1EhtP4CfN7OYu1WeRCkRh285rAUah2bBjcBgaBvU8R7u
	 lAMHK2wt2wYxn+F+A9cwiKtuev/OTgfJ6R14/+FHm6fJOF6co4rcGmX1Hrnevs65+XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CbEq1G+z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF81606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CbEq1G+z
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd82ab7a80so267205e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:01:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798484505; cv=none;
        d=google.com; s=arc-20260327;
        b=T84nBV0JqWCiJtHRSU9Kkvz1pRnOUcvzDBtMHPY9vEdAhV0YcTVJsVrKuvOLw91T3K
         pg3gwSpOykrPhpyH/TTEqACrLRTtAy8BpHG8YfBVD1N6GUYrPGiT+JzAHyAXyHarUUVA
         UlvZTLOgIvoQCJhYIvSJJR4372kLaSIP1L/p2c31/GuT8GLvdl3HgqLTTmOtjwPkR+xz
         rTOFcM8ML+JEQg/PMIDWeUyfXaPj50zC+R9KkG4lwxhtewIaW3kXHfAroL/VBzn4Uwv1
         VT63sI3FrO7OvoP0jJs3543sRiu8xh2KK6OGR+js83ZMKUIJk/HnwVPOAt6bjoeXL1Zr
         YG4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tY3e7QLwzSzReu47CetXEAwQnVEJiUckGpCcyjqaKaE=;
        fh=+FdM3iBoEAvWcxTiC8Oq0SCpMChEqpt7LrGO5+WT8sY=;
        b=NzzFfHxeoLzsjhiA+SqRgdPFt3m2Z/R3RXh2fPsOeWU2Fr46xw7EHWbM6UdfpLYzet
         1ri+rit3pRP8SO7x5HbM0pfgKgc3tN7EEzkE3jXuyF5NB/z0CUqDOSPr2roT0W0Fbipd
         OzRNrRNXZiAF8n408u0sRUmZYI1cwkix5Nq3gFZejd4fbKpdVBL6yeZ/dIb1Mg0Ik2pk
         pNySNI4drmgxGWnd7uH0ZJM9I09UFGzctWkyN+P+482lBeffguZ3DQUQXYnqYwNi8XOd
         a7JO7RFqXU7QlQMA9gJXzh5CWItxuVqlz0bul2Bfe6CZJcJRKTA0eD2BvmIp2LltMHUu
         GjYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798484505; x=1799089305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tY3e7QLwzSzReu47CetXEAwQnVEJiUckGpCcyjqaKaE=;
        b=CbEq1G+zHmNZc5SUv+FFAuGHiSKMGhvNznAo62dHwly9HRbGQb44oeeczRUNzfGDOb
         6EENzkzhkVSmUWPtVpCBSUcYhiZilIuk1q8jWb1mnO6bqgFvrKTh9YxLBNJaU6OWlvL8
         EP0Yuh6ZT6kimLfDct2o9EoT3Fjtp4A+T3gyG+tNkDbEw/JNxtcBQ1pSt/XQQus+8ZVi
         RNJT21is+jcZ1DnPduyGbBeWMvXynuJanrx9/14bckn/y2OMP/54KkeXBB4W3MX52Wyo
         tCJYqukxeqOGCR9bse8V6xDv8RKL4XnUCPChMWHneXRP8MssRWPM153O671A5ld3vgHI
         RMBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484505; x=1799089305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY3e7QLwzSzReu47CetXEAwQnVEJiUckGpCcyjqaKaE=;
        b=tMpr2uekFNlMrL81KM2UIJLxNSIUA+gwRHr/sf/wt3S5Tvsb3LlFRUunpeyLEyTbB9
         zmg3H5rAxb3qDFNbBh+MXgco7J4LitTlTc0vT2RdSJeLN3lsUH4K0CQ3MyH2v7GIU5nQ
         aMKsi6YbAgJzuu7aCVBaoN+sw3WyalT2rQEOYwLvnkaguIfxhqQx6ba0rKfP/1XKodYm
         jYf5i7YiPYyrzA+NYKx/t+/fbxWkTXT8IOPQ0WpDM34j9mx2YZT9phENeCwYxUjxGVvM
         rizb5LeFxmzbLny/Et8UwcnS8C7UD50AUX/YvTwfFzjLzWn9TA+6+CKiT32OLwD8L3vp
         qL/g==
X-Forwarded-Encrypted: i=1; AL+hErEokJimTCQct+nXLE/G/DW9zXOhAhHG3lRRtRcGPfbS10SZTq4ksYUyFI+zYFxwXlWdyA708Cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uElI96/j1wLz5+9ojBveGr/LI91UIoTJu6JmiTM2E7jLuz14vCL
	OtEhMiZ3VrcumrP3EVL+5JslFz8RbC4ZGFnY0c0cvPJO95YttYxbcIn5eZYMPLV04FKOaoUN7/p
	csDQq75lIq9qaFlUe89DSAyqrQ+Lic/xYU+SKZy8M
X-Gm-Gg: AZFdTZeO1sVZcm54XmFtxCXEczYKSFWIKdA4tf4xZGETFloU7FTLg9l/NPx+qNYWNCb
	vtncxbci5z5fAkcmkRCb0XrEjTVIG+HjyF/WJjOvfRNPtyD4nRfUmWl0/RWdPmCuOqZqKLjkK3Z
	UyjMPyLRE6XkIc/BRTMnu6eKLFpQbICn1m8cptmHWTE5McsWt46rtIJIRGYV7ctrNL5rXfEzswk
	sBIVXJz1IY5Hdn+/5fPWdbvk5RHnIysMPCwOS0qJm+EVaYz5m971eoshEPA4KtAn8MNYemC6pdx
	Il1KlItLr+/M+Fyct+pKlhCofDFmNiqdcZvpydAa2huWZ78sxs5N1p88FE19VuBuOPYx2yjoKb/
	tkUW2ijgUUOCWrkLAInE2gvsBtHYMW+38j46+WNe1SqJpimJFPk+My0KOYhvVvXc/5s5j2lXzIS
	yWHGQ4Eg==
X-Received: by 2002:a05:600c:4e87:b0:4bd:bb18:cb70 with SMTP id
 5b1f17b1804b1-4bdceae9100mr3755675e9.15.1798484504986; Mon, 28 Dec 2026
 11:01:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224000703.2418126-1-namangulati@google.com> <ayx2KeGPT8-v2IDT@fedora>
In-Reply-To: <ayx2KeGPT8-v2IDT@fedora>
From: Naman Gulati <namangulati@google.com>
Date: Mon, 28 Dec 2026 11:01:31 -0800
X-Gm-Features: Aa3M54rPuc9MyP2z073IRHse1uD03rGea7seuTdjqfIDJDono36Num_wHwAj5E4
Message-ID: <CAMP57yXk4-VOj8Pq1bbL=2s-9vKHtQmxWFNkq-1nQimdd4VcVw@mail.gmail.com>
Subject: Re: [PATCH net v4] veth: check NETIF_F_GRO in dev->features instead
 of wanted_features
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com, 
	Tianyi Gao <tianyi@cloudflare.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 5:32=E2=80=AFPM Hangbin Liu <hangbin.liu@linux.dev>=
 wrote:
>
> Hi Naman,
> On Thu, Dec 24, 2026 at 12:07:03AM +0000, Naman Gulati wrote:
> > veth_gro_requested() checks dev->wanted_features & NETIF_F_GRO instead
> > of dev->features & NETIF_F_GRO. It originally inspected wanted_features
> > in commit d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> > because attaching an XDP program used to force NETIF_F_GRO into
> > dev->features. Commit d7db7775ea2e ("net: veth: do not manipulate GRO
> > when using XDP") removed that manipulation, and per the documentation
> > dev->wanted_features should never be referenced in drivers.
>
> Since commit d7db7775ea2e removed this manipulation, should the Fixes tag
> point to this commit?

The bug itself was introduced in d3256efd8e8b ("veth: allow enabling
NAPI even without XDP"), which added veth_gro_requested() reading
dev->wanted_features; d7db7775ea2e didn't cause the bug, it just made
checking dev->features safe.

>
> Thanks
> Hangbin
>
> >
> > When userspace enables NETIF_F_GRO via ethtool on an IFF_UP veth device=
,
> > ethtool sets NETIF_F_GRO in dev->wanted_features before calling
> > __netdev_update_features() and leaves it set even if ndo_set_features
> > fails and the napi was never enabled, yet still causing
> > veth_gro_requested() to return true.
> >
> > Subsequent paths that use veth_gro_requested() to infer whether GRO NAP=
I
> > is active then operate on uninitialized or deleted NAPI state:
> >
> > - veth_close() calls veth_napi_del() -> napi_disable(&rq->xdp_napi) on
> >   a NAPI instance that was never added, so rq->xdp_napi.dev is NULL and
> >   napi_disable() dereferences NULL in netdev_lock().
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
> > Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> > Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
> > Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GA=
E@google.com/
> > Signed-off-by: Naman Gulati <namangulati@google.com>
> > Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
> > Tested-by: Tianyi Gao <tianyi@cloudflare.com>
> > ---
> > Changes in v4:
> > - Rebase onto latest net/main
> >
> > Changes in v3:
> > - Rebase onto latest net/main
> >
> > Changes in v2:
> > - Drop unnecessary double negation in veth_gro_enabled() (Willem)
> >
> > Note: Will attempt a follow-up cleanup on net-next to check rq->napi
> > directly for runtime NAPI state instead of inferring it from
> > NETIF_F_GRO.
> >
> > v3: https://lore.kernel.org/netdev/20261220002350.3441721-1-namangulati=
@google.com/
> > v2: https://lore.kernel.org/netdev/20261216174203.783953-1-namangulati@=
google.com/
> > v1: https://lore.kernel.org/netdev/20261210010619.2951903-1-namangulati=
@google.com/
> >
> >  drivers/net/veth.c | 20 ++++++++++----------
> >  1 file changed, 10 insertions(+), 10 deletions(-)
> >
> > diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> > index 482100bce2374..1e6120bded715 100644
> > --- a/drivers/net/veth.c
> > +++ b/drivers/net/veth.c
> > @@ -1179,9 +1179,9 @@ static void veth_napi_del(struct net_device *dev)
> >       veth_napi_del_range(dev, 0, dev->real_num_rx_queues);
> >  }
> >
> > -static bool veth_gro_requested(const struct net_device *dev)
> > +static bool veth_gro_enabled(const struct net_device *dev)
> >  {
> > -     return !!(dev->wanted_features & NETIF_F_GRO);
> > +     return dev->features & NETIF_F_GRO;
> >  }
> >
> >  static int veth_enable_xdp_range(struct net_device *dev, int start, in=
t end)
> > @@ -1231,7 +1231,7 @@ static void veth_disable_xdp_range(struct net_dev=
ice *dev, int start, int end)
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
> > @@ -1266,7 +1266,7 @@ static void veth_disable_xdp(struct net_device *d=
ev)
> >       for (i =3D 0; i < dev->real_num_rx_queues; i++)
> >               rcu_assign_pointer(priv->rq[i].xdp_prog, NULL);
> >
> > -     if (!netif_running(dev) || !veth_gro_requested(dev))
> > +     if (!netif_running(dev) || !veth_gro_enabled(dev))
> >               veth_napi_del(dev);
> >       else
> >               synchronize_net();
> > @@ -1284,7 +1284,7 @@ static void veth_disable_range_safe(struct net_de=
vice *dev, int start, int end)
> >       if (priv->_xdp_prog) {
> >               veth_napi_del_range(dev, start, end);
> >               veth_disable_xdp_range(dev, start, end);
> > -     } else if (veth_gro_requested(dev)) {
> > +     } else if (veth_gro_enabled(dev)) {
> >               veth_napi_del_range(dev, start, end);
> >       }
> >  }
> > @@ -1307,7 +1307,7 @@ static int veth_enable_range_safe(struct net_devi=
ce *dev, int start, int end)
> >                       veth_disable_xdp_range(dev, start, end);
> >                       return err;
> >               }
> > -     } else if (veth_gro_requested(dev)) {
> > +     } else if (veth_gro_enabled(dev)) {
> >               return veth_napi_enable_range(dev, start, end);
> >       }
> >       return 0;
> > @@ -1325,7 +1325,7 @@ static void veth_set_xdp_features(struct net_devi=
ce *dev)
> >                                    NETDEV_XDP_ACT_REDIRECT |
> >                                    NETDEV_XDP_ACT_RX_SG;
> >
> > -             if (priv_peer->_xdp_prog || veth_gro_requested(peer))
> > +             if (priv_peer->_xdp_prog || veth_gro_enabled(peer))
> >                       val |=3D NETDEV_XDP_ACT_NDO_XMIT |
> >                              NETDEV_XDP_ACT_NDO_XMIT_SG;
> >               xdp_set_features_flag(dev, val);
> > @@ -1428,7 +1428,7 @@ static int veth_open(struct net_device *dev)
> >               err =3D veth_enable_xdp(dev);
> >               if (err)
> >                       return err;
> > -     } else if (veth_gro_requested(dev)) {
> > +     } else if (veth_gro_enabled(dev)) {
> >               err =3D veth_napi_enable(dev);
> >               if (err)
> >                       return err;
> > @@ -1456,7 +1456,7 @@ static int veth_close(struct net_device *dev)
> >
> >       if (priv->_xdp_prog)
> >               veth_disable_xdp(dev);
> > -     else if (veth_gro_requested(dev))
> > +     else if (veth_gro_enabled(dev))
> >               veth_napi_del(dev);
> >
> >       return 0;
> > @@ -1656,7 +1656,7 @@ static int veth_xdp_set(struct net_device *dev, s=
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
> > base-commit: 3c6ab409dff7480e596f2d1e1e5e29bd583e2d26
> > --
> > 2.98.0.rc2.307.g244b56dba8-goog
> >
