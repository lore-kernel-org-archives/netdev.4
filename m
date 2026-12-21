Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797877815;
	b=neFjpN37wlXfkzF63PNu0jIUjKNdrxJKBP2gp7mXvB2kuTm/gixK8mp2Jzb059gmTvzn
	 GqcpOEc/j4H3u1CeMhPS0SAj6tNiy4TrZmlng3SsFix10bGqZdnA573h7rpXYCH+iGaPb
	 gsg7UeQqzR4zbFRUeNxWVRJAQpCo6zAyNzd51K8m36E8CctUg9m/zWwqnN5s7GKsW4ms+
	 tOAjuQA1l/91M8ViqGARhJk/nuYbOzkNlVDs/22weSgkvrVWC6UavbyDy2xJR4SvL+P+F
	 BEI89U+DsoYJc3Ca8Sy0tqP3s22a3mjJXXa7d/+ZR/Pg9qF/E2gZTyoLg9PpPQwLZLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0msLphpJTsKobrcWWqa0V+T74s00W2Ws6uy6Ov8o9WM=;
	b=15lQQq/4ss/srW0n5r5v/HoUxyjYAk1a8HO2ywwJ6xYGrJnKnepTSP/zA1ivi7QuLRRb
	 WBVuk3EXGCXpAPKnEytOKomfLowE7EkDyuKYKpCSIHneHFL32usijS847+YC8wXBBhLTQ
	 ndWT1xrnN9WCmCirAHm7eyWWsJtsiCInq77O9i+t4a3DlbdCBqpIGToYMkj8BDxHuFhmO
	 wgmVEGdJwwkkZmALs4CC1KudTJVl/hQYisVtJR6lx1F3xb6/zGhY4SCOnVArNI/qv/0Ix
	 d/V34z3Bve4kxvtEmUbOLRlUS/TSnVlPD68k0lgs6ppBmpyYHJTBJ4eQc9ESd9moBvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJbwtlFI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971B6606CB79
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 971B6606CB79
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJbwtlFI
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681f48a0295so78907d50.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:30:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797877814; cv=none;
        d=google.com; s=arc-20260327;
        b=lD3Gb5DtOm5NevT3sSjK2OGA6qhLl2IjXAF3s10fDheJ6M+CHr73UJYlZzUaJk8fTa
         XGbPWRVyCFCR2S2Ax1UqiE3zBYoSDTjHV2zqwZI2m1KpruQoRLTkZQAbnhODYWdBm3gu
         l6fHczf2efRO3Rj4N2DSTxuuZIOBL+XKOBwTpCUlMV0rfkJvuQTPVtM17bjx+qnxW6zN
         gnFh08Xeva3fJ5QZOssAT8K1wYiMnJg6for0VTBFO95luJdHefbxoGRY9Y39pzVYZ1Hu
         /mUaCAMvJx3ef8kdEBKZo0mAfJTdMdEym1tHSZnRIDlzWsZpA9iGTRswauJ54Tjt5uQp
         ZhPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0msLphpJTsKobrcWWqa0V+T74s00W2Ws6uy6Ov8o9WM=;
        fh=CXKBNm6LlSd9xbM8cpdawkm1wUrgwT1qxPLdZiESfhY=;
        b=dRdYpAzNhbs5mNXbXnXCo+GhVN40KGQtCGRkwzVPx1v65rWtmXsf/Uo4uGxTBkMk3P
         IUe1dHE8myfCtM8oTlM3mPxQJJOuckOGHkgqp1wSXexlIqy/G84waxwDmTmj8kxyNYUt
         jcm/zaoBgzQvkpfxTRLKr0cHedoAgmc+IoASTTOchvaje/ULyRZNiRJcMB4jg31/DrBz
         /RJoAwgmMgtgA4XchL+TKNWp4+bS/jKcFethJ6V/qUYAMr4YjzElG+/BvrKensQorQGk
         jSFTRlPBPxe5Q7FXOvmBbE/UfNNC/ddVbikoTVuH3V0cNXsbL4SyShApDAAxKWEH2P/V
         Cnsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877814; x=1798482614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0msLphpJTsKobrcWWqa0V+T74s00W2Ws6uy6Ov8o9WM=;
        b=AJbwtlFIV2n6icjtkpQvdsysgKqVEbav8R5CFFvx2N1PRcKG7QpJE5Is//5g1uiGZR
         iP3qz+nN5OnYKEKp7e2UfUBTwqH4HsaOwrwhn2Wq8YCAO0Ew6ofJczd42ZL5uF7e024A
         +Xw2/z+eZGmHks3XRSGmlCZvudcGpJuWquGHFM6aJUAA+SwpeIzHQGHtKuvSA3atPxx+
         7ucxZoMp/+TgptaJNjgebY+w4WWUOen6DxgDpKMOGnH+fvMV4kicz9nxW5o62xZhGsFY
         7WxE5d8pCmuXE8mGk5iRAjXn1QgJsgtiSF/WeQysT+e4VSQQ1JYrYYgF4Z0H8cd2XRee
         Sw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877814; x=1798482614;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0msLphpJTsKobrcWWqa0V+T74s00W2Ws6uy6Ov8o9WM=;
        b=1LPVrXFxjctiSRv63sn8mj1tJS3kyUqC3OktyMxKgyuf6gBqUFIcV8OI0S/DIIoB9x
         mKeuZWEGEmuPP3x0soy/vW4tan2wchPl3jL+LYhPum+7pw6TThw/l0OhFW+NiFiM4o+D
         zn3gCEV1SqEXMaILc0oK1kaFXyDoJVwSodsuEfYVkEoJjNhUDRbzLVLSuTnaCS6XpzlU
         qavCv/PDOK9eESIYtozyeuBIjiY0U9SefdWwhD7d5hfreQ5LpTmv9A0GpQIrpt6vR3Dh
         HzkOeEp83d7g8Or8iMGSPs4qYAGT9GagyVNRhxoUphMgahRY4Kde+UBReXkcq5+wHNK+
         TXlQ==
X-Forwarded-Encrypted: i=1; AL+hErEb10lcmJpLupNX/Gu46jqjGxmJrVHczjCNFMFlpZUSG2oXWYBTS0xiFSr4VXRJS3sBDnwM3jE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5DIzpZEBExK/GRV4lkqadZ66Tc70QruOqLkP4QM4JyUIcscyx
	Uk3Cv3vdbnXk0CmNGpTWGtbDVCwelXyf76ws9zVr8lkGTmJrwF42bcEc6SA6djMUU4c/7c3tZiX
	OXDtv26t9FNk/PWroKQ2M+8fIUCrnEXo=
X-Gm-Gg: AZFdTZcIsKyEeMm1fKNDNLmTSMAcV69ZhoQOd8D3cUdwbi7TzjP7SR2gRuSE1NHlm3b
	rZAw29EXELRAc2aEmj1m5Cr/ulqJiQaTXm42uKeCbQ5WTAAhbuyILgVLfeRGFGXQFYiFFgz4qcG
	QxLCl0BGrKoRPWmrIig8Yym1zsSmtjXsPatoKmKIRlXqiFwcA22b9yy4/B8YXct+LzYL5tUfKqA
	TSacE+z5RZUHKNQevY7QYD5mJuMHOM6hqATSYDZWf70LeQCvK9fQ176TXiHN9wxMO7EBHDM1AAH
	nG/f5nqIDEMU/Uz9yGdIB18tnRSxZn+nDAgBLJCLZv8xapw1ZpE+x0W7QuOAXDmWM80hsXdPKv4
	Q2KoyovVKsZgxIw91+2GBUPyiv1aijeolpOoK34sRd99s/43F/LRkl7Ukwcibk8n813rxJMd5Fi
	YOpxC869+tvCFg2w==
X-Received: by 2002:a05:690e:4850:b0:67d:a3f0:7d94 with SMTP id
 956f58d0204a3-681d9722494mr1446343d50.4.1797877814434; Mon, 21 Dec 2026
 10:30:14 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220132659.75794-4-bestswngs@gmail.com> <20261220163328.GC473753@shredder>
In-Reply-To: <20261220163328.GC473753@shredder>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 22 Dec 2026 02:29:38 +0800
X-Gm-Features: Aa3M54qiI4goEJGHWdql6qxH6aAjzK5MgpSoUGnwuSxV_xzMlqS3PHclTN7qSsk
Message-ID: <CANgPUi278xsDW=CaPGgeEz=NM4RaDumfg8XLCOr0Ft9SWFy7SQ@mail.gmail.com>
Subject: Re: [PATCH net] net: neighbour: reject invalid skb network offset
 before __skb_pull()
To: Ido Schimmel <idosch@nvidia.com>
Cc: razor@blackwall.org, daniel@iogearbox.net, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, 
	co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:33=E2=80=AFAM Ido Schimmel <idosch@nvidia.com> w=
rote:
>
> On Sun, Dec 20, 2026 at 05:27:02AM -0800, Weiming Shi wrote:
> > neigh_resolve_output() and neigh_connected_output() pass
> > skb_network_offset(skb), a signed int, directly to __skb_pull(), which
> > takes an unsigned int length. When LL_RESERVED_SPACE(dev) exceeds
> > U16_MAX (for example on a netkit device created with
> > IFLA_NETKIT_HEADROOM =3D 65535 under userns CAP_NET_ADMIN),
> > skb_reset_network_header() truncates the 16-bit skb->network_header
> > offset, leaving skb_network_offset(skb) negative (-65536). __skb_pull()
> > converts that to 0xffff0000 and moves skb->data ~4 GiB past skb->head
> > before dev_hard_header() writes the link-layer header out of bounds:
>
> It's a known problem:
>
> https://lore.kernel.org/netdev/20260804115240.GA1035024@shredder/
>
> IP tunnels were fixed by commit 6b222adeb934 ("net: cap advertised IP
> tunnel headroom") and netkit is what remains. Please limit
> IFLA_NETKIT_{HEAD,TAIL}ROOM in the netkit policy instead of adding
> checks to the data path. Daniel / Nik can probably come up with
> reasonable limits.
>
> The fix should then have:
>
> Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}roo=
m")
>
> >
> >   BUG: unable to handle page fault for address: ffffed1040930001
> >   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> >   RIP: 0010:eth_header (net/ethernet/eth.c:86)
> >   Call Trace:
> >    neigh_resolve_output (net/core/neighbour.c:1632)
> >    ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:=
236)
> >    ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
> >    ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4=
/ip_output.c:1536)
> >    udp_send_skb (net/ipv4/udp.c:1212)
> >    udp_sendmsg (net/ipv4/udp.c:1494)
> >    __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
> >    __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall=
_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   Kernel panic - not syncing: Fatal exception
> >
> > Validate that skb_network_header(skb) lies within the linear data regio=
n
> > before pulling in neigh_resolve_output() and neigh_connected_output(),
> > dropping malformed skbs with -EINVAL and SKB_DROP_REASON_NEIGH_HH_FILLF=
AIL
> > (device paths that allow oversized headroom need their own fixes). Foun=
d
> > with LLM-assisted review, reproduced on an unmodified kernel in QEMU, a=
nd
> > tested against IPv4/IPv6 reproducers and tools/testing/selftests/net
> > neighbour and FIB selftests.
> >
> > Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct sk=
buff")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
> >  net/core/neighbour.c | 18 ++++++++++++++++++
> >  1 file changed, 18 insertions(+)
> >
> > diff --git a/net/core/neighbour.c b/net/core/neighbour.c
> > index ae2db3912454..fe6e485f709c 100644
> > --- a/net/core/neighbour.c
> > +++ b/net/core/neighbour.c
> > @@ -1614,10 +1614,22 @@ static void neigh_hh_init(struct neighbour *n)
> >
> >  /* Slow and careful. */
> >
> > +static bool neigh_network_offset_valid(const struct sk_buff *skb)
> > +{
> > +     const unsigned char *nh =3D skb_network_header(skb);
> > +
> > +     return skb->data >=3D skb->head && nh >=3D skb->data &&
> > +            nh <=3D skb_end_pointer(skb) && skb->len >=3D skb->data_le=
n &&
> > +            (size_t)(nh - skb->data) <=3D skb_headlen(skb);
> > +}
> > +
> >  int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
> >  {
> >       int rc =3D 0;
> >
> > +     if (unlikely(!neigh_network_offset_valid(skb)))
> > +             goto out_kfree_skb;
> > +
> >       if (!neigh_event_send(neigh, skb)) {
> >               int err;
> >               struct net_device *dev =3D neigh->dev;
> > @@ -1627,6 +1639,8 @@ int neigh_resolve_output(struct neighbour *neigh,=
 struct sk_buff *skb)
> >                       neigh_hh_init(neigh);
> >
> >               do {
> > +                     if (unlikely(!neigh_network_offset_valid(skb)))
> > +                             goto out_kfree_skb;
> >                       __skb_pull(skb, skb_network_offset(skb));
> >                       seq =3D read_seqbegin(&neigh->ha_lock);
> >                       err =3D dev_hard_header(skb, dev, ntohs(skb->prot=
ocol),
> > @@ -1655,6 +1669,10 @@ int neigh_connected_output(struct neighbour *nei=
gh, struct sk_buff *skb)
> >       int err;
> >
> >       do {
> > +             if (unlikely(!neigh_network_offset_valid(skb))) {
> > +                     err =3D -EINVAL;
> > +                     break;
> > +             }
> >               __skb_pull(skb, skb_network_offset(skb));
> >               seq =3D read_seqbegin(&neigh->ha_lock);
> >               err =3D dev_hard_header(skb, dev, ntohs(skb->protocol),
> >
> > base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
> > --
> > 2.56.1
> >

Thanks Ido, I'll move the fix to netkit_policy in v2.

Daniel, Nik, does capping IFLA_NETKIT_{HEAD,TAIL}ROOM at 1024 (or 512 to
match IP tunnels) sound reasonable to you?

Thanks
