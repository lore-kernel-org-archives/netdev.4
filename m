Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797800561;
	b=KdJR8fIKIkBYVKiGsso8XqAHut7xz6t5wNAe8AHCzCzwIj1LJmT+nmFHzL+alJ9DbFB0
	 BsANw/fwxz+oOYMVN1Doc8V7hKntCF2LZz1QAsGjh+Tyro/dPB4Y1ROzzsZhLC4ntn8/5
	 vipLJWvYmPLgj6gBXl0dSHLU45pLF0bkkLEYkok4i1DFGulcY1mz9C6Y9iWwWgG5T/nGQ
	 7u5anpGtQ0lCtu0B+c6tc3VtEAwPnSuoIEdcZR9o2EOTfxsNwx6qytWKCy2YciV1w8c49
	 j1B9eMQOHQa6di3/M4fRVxYaTalfeTX7wGKJGPFOpfL+WUS5hAgzSR2ukAe/k/I8ySQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
	b=zZOomX+beBwL6ZmN+6A1Qc32I3YsJvYKPMJfUOR6XyZXu+POy7b8s8Ag0y5C/6/H0ayl
	 6XDJAYdU4d/w5kBL9T4JEdtOhvFdM9EJuTebfZ+KeQFVFvnUGiC9nOW6Nheug22yYTElu
	 uNZAGWTV1LRPsDMD81YGMqd9B1LWNHiCA9yDydRmjALNUUWsNfDsqlVpGTyKMdWTAisOG
	 LPod6h1R+GwB/V3ZA19GkpNdqWPPVkkBbuA+pAgpnfhwLzM2oc7XjRFc3y1wQVgjj+tzm
	 YnJJdPRhKdo2oRnbR/tY5ef4hNvSPp1iQ4BET/B/ryFy8iDvzx4US2YuhoGfiMY1Dng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZhhNIUP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F97606A334
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 21:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F97606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZhhNIUP
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1666221b3a.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 13:02:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797800561; cv=none;
        d=google.com; s=arc-20260327;
        b=pmWkN+Eb2Tpi11VrCYA6yKBT5cSpklWS0zuksqQN3yBqunL/a0FCj8DwQ7wJXFKWlo
         QN+ieNo9wBM5H91pK6WSslxRJf0G6HXbj7vWtmFkf92Jy5NrfoZ5icLubzs1QczDsoqD
         88PES2BT82FlgaEtvRaUgJYrMAKCusz4//qG28WpnsKY3elGzE2hCMpLB5k30D82sQDW
         USeNj4Kk0CErxPXWuXBkk5aaQf6eoNJE6hlL8sBw+McCyH3r0516EYFUPdNjLV+Nsnmz
         JtufzKt0cSuxTFILP9LMHXr3+nVIEMGnIuPBy+sb4saPB16MX5QCOASlCLbVYooffm4p
         dqSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        fh=4voyfAS3qz2kt/ZwI+GgZqy0DNNnYh2JLJWQdctWMAU=;
        b=REPRzdndLS7sBu2CNc8jYGW3bnwoN4OxiPQukDzNWBa1QI3P0ILOdKQaf/3C8Xbigk
         iZwm+9kgwPNqHv+klTI66vDf0GxkeewXytLZLLt2B5GfIJUhwi9NMMLJDErSUdHkohm1
         ewA5chJOwFQ/nIc+M0akdzQWDmqL7hWt8iTWjN9KdunD7+df5REQxqfFKhxzUckWiGHs
         yG+r7D1A1V0leEptyyxk8odOdvawTckswALZ2exgP4i1XUEFWL7w6x2YCegiM2I4khII
         KPcV6tJTvb4ucHoSdtukCzEnrFcTXW8s979+9XG1MsZnibqGmEcr/k6JW9EZ2JJBMc88
         RHUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797800561; x=1798405361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        b=0ZhhNIUPc1JLNaBovpUPR4Mtj32Pra4tHp/qPgHQf/AqkIgbTExJ0w1bF73q27wKMl
         1Px2hXrvEa5uT+ZufTVrxxa93FI5sHV+eySV6H9NwJ1zI8HYDxs9DB2W2ZguKw7XzVa1
         CUvQUARCHAVubdpvY6gs4yZHe8gWnuv1VL7O8Pk3btIj/1kfJo23DcZQz9kcdYnzA17f
         J8U4sVMJj+jtj6npmUrb33PGpjrrfjZiUtMAVyPeX8XQudlHGoRJkHvnrv95cXHnISNG
         JCxhHhZPImKB7sL6cz+BcnQWDGiRcMjBM8HsOX3+IVDvb1HYojvU6D8z/YlLHZouKQWe
         MLGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797800561; x=1798405361;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        b=IIxky/KBtiUlNUbGffAX7eEf1W68W7VjyKPV7JgyE44mbjH0dIKwGk37cfHdRog5o3
         wiybkxF/jj3qakTinf3eUGMaAFs1wEt1FuFpYicZfSzEuASO/kP1c82vEbAW85MsNMfE
         f4bcalHrpj11vzlJU6S+4R85OaI1mn6IaP2/jZWCryv8I950uoIumR9MaL0JLmvFJqZo
         sRhY65ndF9u7EsAUoSXqsa56/CZvSLuq637LfZAlEz2wjg2LvhdFoPjg9iGWeKSi2WFN
         z8jTrwWLEGE2LHIcV/ba3gHs7+eHIdNlF/+yr37dTEbrWn8YTx60MaTJ4kkS3IGeBkOG
         NamQ==
X-Forwarded-Encrypted: i=1; AL+hErFXmkKUAdQUnjOkKerw7hXHPA92jJmITt3h78Q3NrHV3hMko7bFonj2rHHUk4Ha0VrBPF0AYh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmL4dssjzDpB8E+gFZRg/m93wwYHTmohazSQfrmqezdpmbDWgf
	xbKAid1CHVEVMGMPnMsonY31nWoJRE7bpFtQJ8aIhBRth1Y6CFkjTHip+xMF1zn2ir1lEIvo2SU
	AVLm8wPGrfRASTVOFi9UHklN2B6ETAoU=
X-Gm-Gg: AZFdTZf/9o2vrFTTkr/HAcrIZ/96n2IItsGqjRup5diT6InoW0m+eqgsv7gIdPtY/BO
	KUKGmZSKTfU33iPhvDP8pQWKZvuNoTtm+UuOV5Z2Do048c/LpVYrWhkABZPGDMcBJ/Tot/r7s8O
	NehPHwt7ym+wqJ8i8vceXGH9fM4F6Ieow+/voGVIrySpLr9mt+jvRQRgBJy2fobdIAvlCGQ3jA/
	ygohNGIbvDko6a21r2ALoleFpI5fUEZqd1leEYHOAXfRfZj308JPgNUV/ZntEfckayOqO9U21yv
	iDM9jsQ9Q/aY5OZoMx5rYO7Z/Ug+QNksl9UUHvv8XwxOArKbq/4uCKgu8Bljv+EAvBEh3KXBZpI
	E20hlCRNuXLXy2TnZlojLjY4QN3ZBVyp31t6xvWdJdTfda2LvBgG1Pc6tCxgPwIp+bg8BfoSmy2
	WG1PwtrlnLw77rWNTHNFfPp/sYMKwnGcncqcwQlp9/yCKaAOolYaArfGUWGg==
X-Received: by 2002:a05:6a00:22d6:b0:8f2:3b60:ff69 with SMTP id
 d2e1a72fcca58-8f246112f12mr3518646b3a.58.1797800560525; Sun, 20 Dec 2026
 13:02:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211171106.2775243-1-irogers@google.com> <179735577218.3136.8749780307737485830@kernel.org>
In-Reply-To: <179735577218.3136.8749780307737485830@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 16:02:29 -0500
X-Gm-Features: Aa3M54pLywqvPZ4C3PPIasFX0wfidWiJi482v8RnvipePq0f_QmP4Dq_EbjgDrg
Message-ID: <CADvbK_cXEga9xeAfqeatXwwKChsQpJ6ZZJw2BOKvT3YyKWc24w@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl handlers
To: netdev-bot+sashiko@kernel.org
Cc: irogers@google.com, marcelo.leitner@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, daniel@iogearbox.net, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	elkin@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:29=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] In net/sctp/sysctl.c, proc_sctp_do_auth() still parses
>   net.sctp.auth_enable with plain proc_dointvec() and no bounds, so it=E2=
=80=A6
>
> --
>
> sctp: Fix uninitialized new_value in custom sysctl handlers
>
> This patch fixes five SCTP sysctl handlers that pointed tbl.data at an
> uninitialized stack variable before calling proc_dointvec() on writes.
> rto_min and rto_max now use proc_dointvec_minmax(). The auth_enable,
> udp_port and probe_interval handlers now set new_value from the current
> setting and return early on reads, and the auth_enable and udp_port
> writes are serialized with sctp_sysctl_mutex.
>
> > diff --git a/net/sctp/sysctl.c b/net/sctp/sysctl.c
> > index 2b94c211427de..1d89cb786be90 100644
> > --- a/net/sctp/sysctl.c
> > +++ b/net/sctp/sysctl.c
>
> [ ... ]
>
> > @@ -492,30 +434,30 @@ static int proc_sctp_do_auth(const struct ctl_tab=
le *ctl, int write,
> >       struct ctl_table tbl;
> >       int new_value, ret;
> >
> > +     if (!write)
> > +             return proc_dointvec(ctl, write, buffer, lenp, ppos);
> > +
> >       memset(&tbl, 0, sizeof(struct ctl_table));
> >       tbl.maxlen =3D sizeof(unsigned int);
> > +     tbl.data =3D &new_value;
> >
> > -     if (write)
> > -             tbl.data =3D &new_value;
> > -     else
> > -             tbl.data =3D &net->sctp.auth_enable;
> > -
> > +     mutex_lock(&sctp_sysctl_mutex);
> > +     new_value =3D net->sctp.auth_enable;
> >       ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> > -     if (write && ret =3D=3D 0) {
> > +     if (ret =3D=3D 0 && new_value !=3D net->sctp.auth_enable) {
> >               struct sock *sk =3D net->sctp.ctl_sock;
> >
> > -             net->sctp.auth_enable =3D new_value;
> > +             WRITE_ONCE(net->sctp.auth_enable, new_value);
> >               /* Update the value in the control socket */
> >               lock_sock(sk);
> >               sctp_sk(sk)->ep->auth_enable =3D new_value;
> >               release_sock(sk);
> >       }
>
> [Severity: Medium]
> Since proc_sctp_do_auth() is being rewritten anyway, should the parsed
> value be limited to 0 or 1 here?
>
> proc_dointvec() accepts any int. The auth_enable entry in sctp_net_table
> has no extra1/extra2, so values such as 2, -1 or INT_MAX are stored
> unchanged in net->sctp.auth_enable. Documentation/networking/ip-sysctl.rs=
t
> describes auth_enable as a BOOLEAN that only takes 0 or 1.
>
This is a pre-existing issue.

We can improve it in a separate patch.

> The endpoint field is a 1-bit bitfield:
>
> include/net/sctp/structs.h:struct sctp_endpoint {
>     ...
>         __u8  ecn_enable:1,
>               auth_enable:1,
>     ...
> }
>
> So after "echo 2 > /proc/sys/net/sctp/auth_enable", the sysctl reads back
> as 2, but the control socket gets ep->auth_enable =3D 0.
>
> sctp_endpoint_init() copies the value into every new endpoint the same
> way, so sctp_auth_init() is skipped:
>
> net/sctp/endpointola.c:sctp_endpoint_init() {
>     ...
>         ep->auth_enable =3D net->sctp.auth_enable;
>         if (ep->auth_enable) {
>                 if (sctp_auth_init(ep, gfp))
>     ...
> }
>
> sctp_auth_chunk_verify() still checks the untruncated value:
>
>         if (!net->sctp.auth_enable || !asoc->peer.auth_capable)
>
> As a result, the netns-level and endpoint-level views of AUTH disagree.
> For comparison, sctp_setsockopt_auth_supported() normalises its input
> with !!params->assoc_value.
>
> The unbounded parse predates this patch. However, the commit message
> says the sysctls:
>
>     reject out-of-range and negative inputs
>
> Is that accurate for auth_enable? A write of -1 appears to succeed and
> read back as -1.
>
> Would parsing with proc_dointvec_minmax() and SYSCTL_ZERO/SYSCTL_ONE
> bounds on the temporary tbl, or storing !!new_value, fix this?
>
> >       mutex_unlock(&sctp_sysctl_mutex);
> >
> >       return ret;
> >  }
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261211171106.2775243-1-irogers%40google.com
