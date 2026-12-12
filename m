Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797051409;
	b=zCPB7cAGa2aGcOO13LVuuVLeV3IE3duKVJbC1Qkeqz7miq+TH6B+YdfyY2GPrKVtIvyA
	 o4Q6ylAadC5jpF8voWnh3hIJJypp7QNOOkd2yzddVe61+D4iZbikLq6WjfVMktCH3fm7I
	 7p4pdCz+yc0zT2dwcRPydwa7G6RfZHhO3pu8zgkqdK1t34bLgFrghY2atDCZrnSVWM+BG
	 M7iDc/EWvrD0NjAMaS63p8/bHR9WALOZIA9tO0ZzmVfygxUjp8MbODSJTxa9mGxERYGJN
	 p6pP3yzPDmeVYhUUEKmvuvVgxFzd4N1M2ZBcMpICUunMWIEu2sAHkvcHYjFGw8gdGYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
	b=Bdj6b3CE3Omo6rXWQn3fQrs+u6rvNzMVEFFmgvQPIjEoWI30nyVnDu14HARDPydtiOpv
	 9LWNC+nNvlbyKpf8TqBEmdVOQu+jICxB5j6Sam0hNiDwI8OBAg8iSILGgOaE8qtnLI2me
	 IcicVVuyCubfWnGC+QZ0XRckUbEc3aVTk2U8StRi7l+aoc4dQB03POqq/uqVElCR5NnDr
	 hi/qRVEAPObcY2ZoQONPOzbFN9R4k345bVk8SHX1yiFaUmDtn/I3zWvLNMNCmWvBhwt2L
	 8E5pi+0POOUCcQv9jEIW5d0NoY53wnzpdrPwSQVhN5zE2Z9SojZU8wnHyAPApSY/BAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCGtcQhw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AB1606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCGtcQhw
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe71bso215109a12.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 20:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797051407; cv=none;
        d=google.com; s=arc-20260327;
        b=ZTZMaDLyMuFHvPn8pOy+6h7X5XHjYO0Bv7QOp9wLDyfAPLPVVpdHzgBNEhSmYzxB6z
         uba/rvCHUEVQbBPnHTG5eKfgseO/2mM3OfHd00wGfv0AaYKk9/AfEUpu5AhFxdchtM56
         Fyj1mBzr6Gbq/JHi2ftpmuDtJda5rQOC/VPXu5Kt/2NRYbGQzyUWwg4QIoEJlhLPw1N9
         0dMJQvTWfk3qqX5vgclQPbY2pdumLrP9wigtNPbpjPPGZJhG//s+RdQh2GwsXxakNjDU
         S5sGzQ8o/0iubxPwep/zr0Q4l/h+4MJlrdoh6Ezae4HnYzAMG7BwpRJC20WqnbFJs9WT
         Jejg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        fh=tYlxQQ26HyCTD970k61jfKBKql/iQQQ/ugOefO1C+6I=;
        b=Wkuht1/God7myPNYUJE9HHczuhIt0adzreSqcvjC9Y5vwOayDH3sTenzoC/oUzmUfl
         2iB0Kwk60nm95n96nwEZ8/K52CVqa02BK/cOpaScJ1mc2Q0Dn44TxnY8OEK4obSYBiy6
         in+oL3TJQfmQ+XFpR2UTAEnG7JlCAUSLs9ojcnJSCYiZXl9DddB6JWEXlyShCDykLwPQ
         UV7GlV4/ZjQtci8oz7Iv0WCMgnmLrjseck66cSaXLCiSPlwe5j/uv3hyx5lUylR0uFGF
         q8S2eXbb5UKTDMXsTs1OwkstY37NQmxEO0G9hlaULWHdtAkK0aAAa/RS+3Z0BL3CBPqk
         wkhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051407; x=1797656207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        b=JCGtcQhwI2TulPSbadWFEW0yxcC1lrdQ5DvYKJTZLIy5rqloS6kD2Xlqb1+KzKoU/d
         kyH4IxegYArjoWVb44/iQVL+H5mQC76h31GGe1RKagtbvtwNAnFBZSPDuwlCB4E2m7LB
         qHaGv77S4/CseEr5AmwJMOQY0hPtyY5mDqvuj+vEJa/f9VQivJQ44673p7vH4Y024sOD
         AP4cHIlZvDvzrvFygb2e8dMTh9gbFwT9BsYOSpIFIEzOF5wODZSWLWRTGH67THmG9afJ
         TFy49eQH6sQOPXz5oGaUjZTGLxdt/MPiB7v4XWvTfAvCzBPin+04jgoMLXDLGvoqoNTt
         8NzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051407; x=1797656207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        b=ymeuYaqn7YkjiWtiAbNlbq7dcKaGwTGC2IRY7oA/kDvSA7qjgWvAtAlmLCiW2EvCGX
         0OQJN/n++05kUtB5NMryHB85MbcoMKfui91wIbkFlu8BA6OOHPmtA5LeskY00cjECv9g
         H+Ikp/b9TVExxURfOSjfjWaH3+g1toOyCdrdPcvKuX+TGQJURQWNPWTaX3eJ2TDldeKI
         m7AtPVvaDJIbut9HYx7ZpclkUCp9ME3q+4MBqD/HalIjraXKcg0qxkjFlDYEVQ0IeTqa
         309xIzKlbEPQT7NVwMKJ6EhwWYp7z9EsDxJv899FYk4LbwfSLUHzP9iE7C+5YCumzMa0
         bkKw==
X-Gm-Message-State: AB4q+uEUPTL/NH+CH3mHS4tHo9CZAgFH7U8H/D6tBT6Aj8/py318YZek
	NgUSagqUkKgUFuyuCLlXaUF9uXUl6sTTO9px8ViyI5CdG1rWcPZrMoGDLkPsXh21dz14vAE6u/A
	qp7ILIjd6pkbJcf1e4CWnDmM4IBsDoqYWoA==
X-Gm-Gg: AZFdTZddB328ax8iNz0edPjmk4xdmy+8pDuWXmv1yxh3EkjWgutvRgzH5RMCETQycMo
	fUZfMAMsXPMbejtlULWGOED5ZwcgFaew2yTKhAslGlUdvJJaxgHOiCp88+BigUPCYNOghwqopMj
	q+wD/mHCfrPiYtQirUT3/9S7rQOzTrX5Oq50TZPBZGE6eTvT4vuHwFI5sjcp7mLi5+T26CZGRc/
	iCLEa7uDhnerlo4Z1ocedXulyfsMxDtMGvTN2C54xCFX+r2EFC/Y9hBx/CwxUOKIp4NGbRRClZp
	ExRopBeU1QS+m/4C0z/pIXqA+PEosnct0chc33jwkJxOjDTCSgRgTBw3JqKizZPx59vZqq3WISI
	7t39BiEXSbbw5xibO/3LO5C0f6XGVPoHwtXZzyJl6hakxF3Cne9ceYrGRQEXDFWQ7wFLBiacFka
	/dKw+jlUv8NwkP44D+5AbJFbHQ3qPwV+6epfTunZ1VTRluofS9xYIQ2gb27L+kiUccDo08Y3NMA
	fKOL5UPXurriiNLp2sYbAhGp3XrydgspnY3wPXoJigPcpGCDA4O4P/cq/j5mXhAm6yfoLEQdZqU
	5Q/BVe3zUlzsVQjSC3dIvPeEH2PqzE8=
X-Received: by 2002:a05:6402:4388:b0:6bc:5f9e:cf15 with SMTP id
 4fb4d7f45d1cf-6c16c7bced2mr2438238a12.32.1797051406589; Fri, 11 Dec 2026
 20:56:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
From: Rosen Penev <rosenp@gmail.com>
Date: Fri, 11 Dec 2026 20:56:35 -0800
X-Gm-Features: Aa3M54r6GDujDcDHBqe_VqUnSgwIbgzaKjFBpraGa4z1q3K--uLBLyj4kAzqcWI
Message-ID: <CAKxU2N8=etzj7qH1BpfvFTj3R7Ee+mPMMB0d+X3eVVLqxreVkQ@mail.gmail.com>
Subject: Re: [PATCH net] net: ucc_geth: init priv fields before register_netdev
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	stable@vger.kernel.org, kees@kernel.org, maxime.chevallier@bootlin.com, 
	horms@kernel.org, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:18=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.c=
n> wrote:
>
> ucc_geth_probe() publishes the netdevice with devm_register_netdev(),
> which releases RTNL before returning, and only afterwards assigns
> ugeth->ug_info, ugeth->dev, ugeth->ndev and ugeth->node.  ugeth comes
> from devm_alloc_etherdev(), whose private area is zero-initialized, so
> between the registration and the assignments ugeth->ug_info is NULL
> while the device is globally visible and usable by name.
>
> During that window an ethtool rings read (ETHTOOL_GRINGPARAM over
> SIOCETHTOOL, or ETHTOOL_MSG_RINGS_GET over netlink; neither requires
> CAP_NET_ADMIN) reaches uec_get_ringparam(), which dereferences
> ug_info->bdRingLenRx[0] with ug_info =3D=3D NULL:
>
>   BUG: KASAN: null-ptr-deref in uec_get_ringparam+0x72/0xe0 [ucc_geth_dri=
ver]
>   Read of size 2 at addr 00000000000001a8 by task trigger/77
>   CPU: 1 UID: 0 PID: 77 Comm: trigger
>   Call Trace:
>    <TASK>
>    kasan_report+0x96/0xd0
>    uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
>    dev_ethtool_locked+0x735/0x3a30
>    dev_ethtool+0x5c6/0x710
>    dev_ioctl+0x1a5/0x7a0
>    sock_do_ioctl+0x147/0x190
>    sock_ioctl+0x2f6/0x410
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>   </TASK>
>
> The crash happens while the trigger holds RTNL, so networking
> configuration also hangs afterwards.  The ndo_open path cannot reach
> the uninitialized fields before the MAC is written, because
> eth_validate_addr() rejects the all-zero address; after
> of_get_ethdev_address() writes the MAC only a few instructions remain
> before the assignments.
>
> Fix this by moving the four assignments before devm_register_netdev().
> All right-hand sides (ug_info, device, dev, np) are already available
> at that point, and no failure or remove path depends on the fields
> staying NULL until after registration.
>
> Found by a static analysis of probe() ordering in network drivers.
>
> Fixes: ce973b141dfa ("[PATCH] Freescale QE UCC gigabit ethernet driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Reviewed-by: Rosen Penev <rosenp@gmail.com>
> ---
> Tested on the shared x86 forensic kernel (Linux v7.3, KASAN + LOCKDEP).  =
The
> window is only a few instructions wide, so a kprobe module (included with=
 the
> private reproducer) delays the return of register_netdev() by 1500 ms to
> widen it, and the device is a synthetic platform_device whose OF node mat=
ches
> the driver, built out-of-tree with a compat shim for the PPC big-endian
> accessors; the driver sources were byte-identical copies of v7.3
> (ucc_geth.c 4a56c99477e4..., ucc_geth_ethtool.c c69d4aa1aa83...,
> ucc_geth.h 5fe120ab851d..., each identical to master b83b037f934e).  Befo=
re
> the patch, 3 out of 3 runs hit "BUG: KASAN: null-ptr-deref in
> uec_get_ringparam [ucc_geth_driver]"; after the patch, the same trigger
> produced no crash over 10000 ETHTOOL_GRINGPARAM rounds in the same widene=
d
> window.  A further unpatched run in which the trigger dropped to uid/gid
> 65534 immediately before the ioctl hit the same report, with UID: 65534
> in the KASAN header (the ioctl itself needs no CAP_NET_ADMIN).
> Also builds clean on PPC32 (v7.3, four builds, no new warnings).
> On current master the patch was verified with git am and checkpatch only.
>
> A reproducer for this issue can be provided privately on request.
>  drivers/net/ethernet/freescale/ucc_geth.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/net/ethernet/freescale/ucc_geth.c b/drivers/net/ethe=
rnet/freescale/ucc_geth.c
> index 7af4b5e3f38e..0e4427b30c95 100644
> --- a/drivers/net/ethernet/freescale/ucc_geth.c
> +++ b/drivers/net/ethernet/freescale/ucc_geth.c
> @@ -3580,6 +3580,11 @@ static int ucc_geth_probe(struct platform_device* =
ofdev)
>
>         ugeth->phylink =3D phylink;
>
> +       ugeth->ug_info =3D ug_info;
> +       ugeth->dev =3D device;
> +       ugeth->ndev =3D dev;
> +       ugeth->node =3D np;
> +
>         err =3D devm_register_netdev(&ofdev->dev, dev);
>         if (err) {
>                 if (netif_msg_probe(ugeth))
> @@ -3592,11 +3597,6 @@ static int ucc_geth_probe(struct platform_device* =
ofdev)
>         if (err =3D=3D -EPROBE_DEFER)
>                 goto err_destroy_phylink;
>
> -       ugeth->ug_info =3D ug_info;
> -       ugeth->dev =3D device;
> -       ugeth->ndev =3D dev;
> -       ugeth->node =3D np;
> -
>         return 0;
>
>  err_destroy_phylink:
> --
> 2.43.0
>
