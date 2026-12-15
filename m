Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797300938;
	b=bKstSlY9qIEzScBzlyti2NRaPLuJ9jEZI5DrBg4CmkeY7y8g3J5BVzlT3RdJvx/IDG2I
	 yxwhB0GMlbGZgS1BWNk3qBt0hy7lk1cRYYMobpJ8oDoOQfqB48HpOrIBCfeZLvf7E4a+S
	 azxhUsWp1k2xjm23+Ralad2lzX7rU/u96tb6m2nVcLF0YDRahktsg0QTSW942jY2PrvA7
	 m3q+kC9aKFVv98a5i4vQlOSBLtrfkoJAgh3L13pEJ5JAtGc/0txHAdJNQlTBl0W+FOUtl
	 EV0HK6Hh9UQGSmyX9z3aAS3fVzS9KbqKGj0E+l2k7ExI7Qysy0om789DUPGyA+K6TmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bKsUcpZw+/WR9JQGHN5QJ/xFVXODRCHBZXWXZcx1APE=;
	b=1UjtDoe2fgtFtc1gfQFTDRTJrXLhVpRumdgIPdMQPCy3xri+jRUeNBQEeMWSzX++ZqNz
	 ml7OCm+HK+nbWvyIJWJuC/PH5IyyNNztH/ppeHE723nPjK/81vR1MxKNp13qIDDM+BJiI
	 h2Lm5giiK76IV+tyim+zESHxjKnLtp8nYPQ050NwO+53Qur2KUQjGOrVCey2wWqyGtI6B
	 9OrLs5uLVWgBTO5QPs4hsKuuYl+W/vvTnj9JMv+pRnlLn3hOGt6UlrfmLN8s+nGA7XKoD
	 4I1hsRWbUsBO5QbzGcM7hO3IIn4TMU/u+4DdZl3L8M6DIwKL1fMPzbJOg3y4JebWrjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYjRd1xc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBA7606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYjRd1xc
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68093fbb824so209050d50.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:15:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797300937; cv=none;
        d=google.com; s=arc-20260327;
        b=rN7457TO8Cqs0eeTG95KBTZIKA0rEa2Lms/DssHmw+Jy5Ok+vq1PQurQ1FYI8++vn0
         tPA8fehiJ2/Dgo/aZYSSzU8KTKqhbBaq814/eKLmvqroiDUAOArRWcXP3UkAIT6flVwO
         p8mgXGvoqXblNhIyhIF4Ps3TxlD2myZVBWWefGSVnj8yUml1SJ3CoQQDOrMhl+BmahzC
         GZYkXrMgeoDX2GaC7VrEooMuyIW8u/72xqxMqu41a1RjbuyQCytPpslu/Db3WdDzTk/i
         QBXpH+IBBiYRcVY3pPtXsUWjE/tqJ9FR6hil1AUSEEZgnA+VtR0S/TXrNnOw/flnnK8F
         JUXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bKsUcpZw+/WR9JQGHN5QJ/xFVXODRCHBZXWXZcx1APE=;
        fh=y52mQoEfH3QF05Qf5L8R53ESLT0Y/+MIlWmjgxy6+0I=;
        b=PCu38d8iyQHb9Yua32JxFvApV4mLKiBSHnQQ8qdnGQy6BRzUc+KRWcaq67v7Si8raX
         G2QPqNC4IIYQcSmoAf1Pdrqau6jbw+EfJhuiJ5djH3ab4s6Alq4CWHuSz6WHfDXFhK7x
         5eSk78rSMZdvDxJnfZIm6alUlBSMCk1tGcR2a4x8NbRGNT/sbNtp3gyHLNc1zoTwx5BG
         hHwRgyKIdZaitupFpJahUVMVm8h1tKwLy+iUmpywjX8meQbKNgZfmS2OhKvCjE/ulJf0
         fPhSI5WM2fXTMzA5rpL6FivwKztJzxi5WmgiwaJRrr906CT04W/GE+h7a/iiffmG4RtF
         pc+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300937; x=1797905737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bKsUcpZw+/WR9JQGHN5QJ/xFVXODRCHBZXWXZcx1APE=;
        b=hYjRd1xcCWDTmpkdOEMZzuJwlY6IaR4+IDT+G4Xi14riguIQCxSYVWvF442+5Gh5nk
         j0q4wt/QngIV8zzJXTi4B5gRMNS/Sc8G5Xz+TVpmQgf/BMT30EwAF6sssmh8yGRBjXRE
         ypO/lmvTv/AexDbh7TL+UPBgkzoy4vYgvTrG52iG7TxXhcjlLrb9ZbbB2BmK0mkQ+6y2
         Uq4c01F+T3yRJgJsNb2Dx6mIYFbawmSo2MbbRIb6O68WjJDCJPrYjrDSe3Gz0PGFUsjx
         iDOKWtKJfeEx4Wd6H19k2mo+u2IEBYCiN13q+WpOZqNPz9WvXpIz4ypRKs6ECgCUeeX+
         zoHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300937; x=1797905737;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKsUcpZw+/WR9JQGHN5QJ/xFVXODRCHBZXWXZcx1APE=;
        b=mTT8zO/UPQaermm9uvqgxWe4hXPw91SEgzIrvzrzHQtvFE7wUlybeeG/X26qqOrOPr
         M3NlI+vILXqaAxNcl12uwHGvT1HNOsqC3jqbOLjLM/kgRksxihNiLQaX6GrbwVsnpJtk
         Ym2lu2Shaln/O/1F9RvCP+GRO6xOUEg1q4T6jJjwa+DB1WAAQpF2XcEsvRAMPE6SX1a2
         w3ikMzjevJJZUCSXIlH+BqPgNucIFj8+p4iD+xZjDHLoDAsTx2rSD8vdHp0sSKgyGaRJ
         /OjnQHSvAuC1eH98P0y8PCj9RbhaOVWTt68jtmInFwQoP8aROzLerzzSuSR10P9qF0yr
         qWcA==
X-Forwarded-Encrypted: i=1; AL+hErFt4axbW0ul42Zriqz+Gg0GfQJdrOof7TTFcU7j+VyVQIySMCXifFwDBC3nPPK4aKYx8LT1jg4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWS7JiYYpEhyjvmYFXSkdfmhVMmiKpLNjstc6Lw82lo+xay648
	yBOtqNvm/kczn9bmar/TqigKBwT4QVDZCZ1Jpz1x7KcQPQjPXER3rlaYaJCBKgaCCj7so4PgLm4
	wGJSzEEBJWqSguAWBP3DqNkbXfoKDrnM=
X-Gm-Gg: AZFdTZdlY6uY/ymlw9Sv/fFPs4/8C2K/H2KDxQDzyYswGy4ICEdK4GVWMNAD++rTVGt
	yxx8g2kHDhmG51SEcHQy3JDCvTiWen+NLCKb0p47v8l27gtGiMkyh8tVOruqV9XpJi0ZRhuttOy
	zwRZ81GXfANrCkaJWkZXNkOxfpkgPGQGSYGWjv2mIcRbKk1EY1B6blUHNnscAY1wVYgRe8w0mX+
	HoYImswAShZoaRvprl2VTII4w0I6dYKNb6r6JJ8zOlXsjoOSFhA5JW3ATdyxnrgVaOPWBVa9dAN
	/fl8BtIBv+iIM/mCjxaIceIbtTWTaJWM0DxkMhAofdpMjZhkEYKfp3qGIgDc8BEvpjKtfVmV7eO
	3Vnn91gVeJ7s8AMatCq2Wba4zEg0gUUQIs1g=
X-Received: by 2002:a05:690e:1247:b0:680:9545:f190 with SMTP id
 956f58d0204a3-6809545f68amr118103d50.35.1797300936670; Mon, 14 Dec 2026
 18:15:36 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pm-xfrm-core-objects-candidate-0050-v4-3c6b8c5369a802e9be0e-0@gmail.com>
 <pm-xfrm-core-objects-candidate-0050-v4-3c6b8c5369a802e9be0e-2@gmail.com> <721c120e-1c68-43e0-946d-df7e9fbed822@nvidia.com>
In-Reply-To: <721c120e-1c68-43e0-946d-df7e9fbed822@nvidia.com>
From: Cen Zhang <zzzccc427@gmail.com>
Date: Tue, 15 Dec 2026 10:15:25 +0800
X-Gm-Features: Aa3M54qn8gF-pw4oE_Y3LDyvWtGq7RDbY1UW3N9FbvbsO-Xi0lrQgcLARtVqWgo
Message-ID: <CAFRLqsX9Zxkt_hAAU1vJ-dTicb9YdjAkFk0HCB6VaRsOX77oYA@mail.gmail.com>
Subject: Re: [PATCH ipsec v2 2/2] xfrm: use cached offload ifindex when
 migrating an SA
To: Jianbo Liu <jianbol@nvidia.com>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	antony.antony@secunet.com, baijiaju1990@gmail.com, jjzuming@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jianbo,

Thanks for the update and for offering to help!

I have been tied up with other things recently, so I would really
appreciate it if you could send a standalone v3 of this patch with
Antony's cleanup suggestion. Please feel free to carry my
Signed-off-by and make any minor adjustments as needed.

Best regards,
Cen Zhang

Jianbo Liu <jianbol@nvidia.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8814=E6=97=
=A5=E5=91=A8=E4=B8=80 09:39=E5=86=99=E9=81=93=EF=BC=9A
>
>
>
> On 10/31/2026 11:28 AM, Cen Zhang wrote:
> > An xfrm_state reference keeps its offload record alive, but does not
> > prevent xfrm_dev_state_free() from clearing xso.dev and dropping the
> > device reference. xfrm_do_migrate_state() checks xso.dev before
> > xso_to_xuo() dereferences it to obtain the offload ifindex.
> >
> > With XFRM offload and migration enabled, XFRM_MSG_MIGRATE_STATE inherit=
s
> > the old SA's offload configuration if the request omits
> > XFRMA_OFFLOAD_DEV and does not set XFRM_MIGRATE_STATE_CLEAR_OFFLOAD.
> > Device unregister can flush that SA between the check and the read.
> > The supplied report used a scheduling probe to delay migration in this
> > interval while in-tree netdevsim was removed through sysfs.
> >
> >      Migration (xfrm_cfg_mutex)       Device unregister (RTNL)
> >      xfrm_state_lookup(): hold x
> >      test x->xso.dev !=3D NULL
> >                                      xfrm_dev_state_flush()
> >                                        xfrm_state_delete(x)
> >                                        xfrm_dev_state_free(x)
> >                                          xso->dev =3D NULL
> >                                          netdev_put(dev)
> >      xso_to_xuo(&x->xso, &xuo)
> >        xso->dev->ifindex: NULL deref
> >
> > The netlink configuration mutex does not serialize with the notifier,
> > and migration takes the state lock only after this read. The result is
> > a NULL pointer dereference even though migration still holds the SA.
> >
> > Use the ifindex cached in the offload record at attachment, as state
> > dumps already do. The SA reference protects this snapshot throughout
> > the read, so serialization no longer depends on the device lifetime.
> > Annotate the binding check with READ_ONCE() to match the concurrent
> > WRITE_ONCE() in xfrm_dev_state_free().
> >
> > Oops report as below:
> >
> >      Oops: general protection fault, probably for non-canonical address
> >      0xdffffc000000001c: 0000 [#1] SMP KASAN NOPTI
> >      KASAN: null-ptr-deref in range [0x00000000000000e0-0x0000000000000=
0e7]
> >      RIP: 0010:xfrm_do_migrate_state+0x1f06/0x2c50
> >      Call Trace:
> >       <TASK>
> >       xfrm_user_rcv_msg+0x3b3/0xc20
> >       netlink_rcv_skb+0x133/0x390
> >       xfrm_netlink_rcv+0x76/0x90
> >       netlink_unicast+0x504/0x840
> >       netlink_sendmsg+0x7f7/0xcf0
> >       __sys_sendto+0x425/0x470
> >       __x64_sys_sendto+0xe5/0x1c0
> >       do_syscall_64+0x115/0x6a0
> >       entry_SYSCALL_64_after_hwframe+0x77/0x7f
> >       </TASK>
> >
> > Fixes: a9d155ea9b44 ("xfrm: add XFRM_MSG_MIGRATE_STATE for single SA mi=
gration")
> > Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
> > ---
> > Assisted-by: LLM
> >
> >   net/xfrm/xfrm_user.c | 4 ++--
> >   1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
> > index 781d4ec565aa..1cea24380797 100644
> > --- a/net/xfrm/xfrm_user.c
> > +++ b/net/xfrm/xfrm_user.c
> > @@ -1240,7 +1240,7 @@ static void xso_to_xuo_ifindex(const struct xfrm_=
dev_offload *xso, int ifindex,
> >   static void xso_to_xuo(const struct xfrm_dev_offload *xso,
> >                      struct xfrm_user_offload *xuo)
> >   {
> > -     xso_to_xuo_ifindex(xso, xso->dev->ifindex, xuo);
> > +     xso_to_xuo_ifindex(xso, READ_ONCE(xso->ifindex), xuo);
> >   }
> >   #endif
> >
> > @@ -3462,7 +3462,7 @@ static int xfrm_do_migrate_state(struct sk_buff *=
skb, struct nlmsghdr *nlh,
> >       } else {
> >               bool inherit_offload =3D !(um->flags & XFRM_MIGRATE_STATE=
_CLEAR_OFFLOAD);
> >
> > -             if (inherit_offload && x->xso.dev) {
> > +             if (inherit_offload && READ_ONCE(x->xso.dev)) {
> >                       xso_to_xuo(&x->xso, &xuo);
> >                       m.xuo =3D &xuo;
> >               }
> >
>
> Hi Cen,
>
> Patch 1/2 of this series is now covered by commit bb65a0da99bf ("xfrm:
> Serialize offload stats updates with x->lock"), while this patch 2/2 is
> still needed.
>
> Do you plan to send a standalone v3 for this patch with Antony's cleanup
> suggestion? I can also help resend it if needed.
>
> Thanks,
> Jianbo
