Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966206;
	b=0Njk2KbE+38A6T0bmoO6OG+gr9PkkR/ScFQJYxIyY59CJDUI06Bl7Usaa12mp0kdkNGw
	 UH1MZHLrfJAC6lvXnzvtRZGU4hrS7Ln8EWFyIOl/KKqG2TteiKjFN9ozEdpj3WvQU3HvL
	 i1Mg7tDqHbjfEK76nvDoIUWofYlqrTae2n+ad71B/R08CsYkR7eFvm9bFxX7lcx6XP9GO
	 n6nZPkinq7Y0bd80LXuvc/EKs2RxSECDbRgT9dczJDwXhZpCMjgzYEqHFt5W1FmzSOhlX
	 Q0lJV+G2E5gv4a6ZypRecGa010fQXWAoEP3nxAXMDRwQ/DNtFF4V/4Ywtf3waRA7+RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
	b=jp2R116hjuU3bZTfiavW5wSl7fjIYyw4YkJmv31yX8zFmTerNyKFtvuAFUcCpXv3pLnv
	 xYVRD6tR2G7N9ahtfx0cKS+job83KUf4QYhYokznoONgVG5kOdx8q4db0PwDHzt8AQWNS
	 u99McLS7JzOKbn++x3PQSyznGmVrIBKuGYKFRRz4e9783M9uQFyIzDVkiG8WuDKYZguG/
	 gDd85PfFuAbGcaemQkQsm9/pVeEBHcJTVkuw0zhG3rDQvLnCwk/WCuRFXOnu4C84goFr2
	 onYPQ7cK0ZHv+hqjrm9dldPJedxnajGha7/WPyhsr949lSbhmQeNM4xKB52MccfRexQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgHGHetM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8CF606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B8CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgHGHetM
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8dd58ed59so10809437b3.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797966204; cv=none;
        d=google.com; s=arc-20260327;
        b=RrnaQWXPc78kkpQnUE6b+fTvsRKC2Rv/j0TW126U4RDe6ucVLjBKeEUfZzSQXjBPmO
         rq6Z6VPIe/QnbaJVDkqxsft9WvG4qDS9W6RakRCv6i0n7EolZJOMmBsPfs/UDYAaBzts
         yHYBhc4zbu3peJTeGGP583pyY6Lg6DgYNQbAmwjwaIUiNMoRgTjno52kBYE3TMFHApWu
         6NsZIdUAtlDiMMY9zupo1p8yjsrH83UM7Y1bmqrMRLel8yO3hg3Mu42nCCA+DEcegB6B
         mPlr/Ei4/MPIQ5jUBlmxT+bFU8ZJoyCmDg+vmLGRsPr18InwjbRJj391bwpdAlf1PYTd
         SMYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
        fh=pmS5KgdFXajFAqkgwesaPphU1HmsdH0V92VS2by7qpk=;
        b=BIwJFLp70f/QhOKMIgzaT72ih8qe9P3k0Nuj6En6zWoqh+kAn4XIwO0rk9h0tK8S1N
         XUCamPuvWFCILlIXCC6aZgQbM89Z3Xp4GwImMe3Yx7G7Umj7Ml5K+2pb4aeyXIDuj9bK
         z2VLxw08C+ZPeXVGcbDfog3On0kQSbbhoufHkk5Z0ZOUa2ya7Jjpo06aWptHhUcXAd4T
         1aUOtySPmucanTuSUnG+ZBrO5QgaOeyf1ICurZCuX5YPkwDe8EYv/wLv1AERuXWK0Hav
         2VCBrqJw8qpLaBsBLRVdUj41OM4xXvjvmTTgq1s5JEfYhrRPScfU4k0aFC7zIrBcAhg+
         bR2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966204; x=1798571004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
        b=GgHGHetMn7cD4D35iEqGLtClBry5y05gusMHc6qM2b8lzgJALt3TJyDwCaFvIROWM2
         05vKJxukBGOz0AU5YL02tsMCK2BKgYwDw/FUnueCrYZoDzhkw7FHhJFI0ihQCq5X164d
         XBgtOqkpT6O9sMISQMBNqTeZw8FjkqOhSrcZQUOtiC18e9vQtsaI2FOH1uiq3sP2uT2O
         fKUcHMF8Wp0XVyEh5EFqoCBtLV9r+cG3UuvYPJBILz74LSWX5rr4RODZQ3DN8e6wVD1D
         8RNS1YelHMuwrrsgNheR+BrhiCB5UOOCzYiNO7Kd3gAE+jZN4ObJLaLymr4bfe+3KU1a
         OecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966204; x=1798571004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
        b=fFXA9Y2je9vRsEzLFCOcHvOokIxznClBEVcJZdYvN2lVa7NBr65T0unBzoTzFZN6V6
         1OfnLPEjG+1zSHVcCFqw4WB/wrJlMjd+3InmmBD7pPKRBkjYbA2EkoJJURiAw7rx24aG
         163X12amc343j2uAAdU565KADm3QOa0g6khJ+861DH7j8yKaLe2XHvQsULZGLD7rbtBw
         4cZgah5+yXwxiGOhvxnK2cmaOTyBJXPTlAzjPE2nNKU15YrNF6XWwEYoM2sjddo72INs
         aFMOMEGvImAXKSx1bvV5yW7rl76Wo5vCaEnCXJkbw3w0JU76unEoHhRYMupYCXon/Crs
         enIA==
X-Forwarded-Encrypted: i=1; AL+hErFpzBqgrFGkBdaJlQQE+Qgt+hrZGP5jadrVsFdTqor72CwmGkpokV3kYSvRWmkmnJQ62wGH4U0=@vger.kernel.org
X-Gm-Message-State: AB4q+uECiTWJJyCupQcPwoQdFtT5GmkletznIecF0Rm1AsEW2Hc+wGG5
	VMk2ivCtzEie8EFTQ58W156SDan2AVZVDPOYJbM2dkq1dAflaz+ht2h5pipuoCP9kgXHX96TmBU
	gO515QS+3+Nwzqvz1JNERLkQ88l8TI20=
X-Gm-Gg: AZFdTZdGpJKXp8b8gSAC4GiAQc75l7/8/x+qDLSENrymAnlrW85dhgbobwYgk4oAxjB
	4stQtHeldKJaNA/RoKRPPOcYHWm82qOiRT5pChN8SEtSXe3ombs0Pi7mAdeZkZPm7lYV8koXOXE
	LICAIlMDJ0Jr8/J8VleFrwSkHuAdRngeL5eNGKwtxBdAUNiEDsvLvWz9/5ezhXUr1TFT4o5Zqps
	V2Ufjef8WDlcjhmYOf3KaGKT2Sn+NbsD+PelkeuMu8Vl5vXGIwBc442HdXZXlvqITUAkFCkJ/Ce
	0WsWhOTQV1XtC+Rx0dbCuHglVS7vI1jHvQBzVE6gCkpLMhiQ7N0/eNVWtBIrDE6kp+UJ8DRZpV+
	XFtHP4uM0igTGtn/ALUtspSvaiiC+m/xlQaeeOA2lpYAkKiNOd3QIXYRMiwclomxPAGt8DiyEbq
	UZLrQnuV07NfPo
X-Received: by 2002:a05:690e:138e:b0:680:abd7:d4ae with SMTP id
 956f58d0204a3-6820eb9e6e0mr1017911d50.94.1797966204077; Tue, 22 Dec 2026
 11:03:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111170528.495116-3-bestswngs@gmail.com> <20261115112058.GA3951124@shredder>
In-Reply-To: <20261115112058.GA3951124@shredder>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 23 Dec 2026 03:02:47 +0800
X-Gm-Features: Aa3M54qb3cY0ZuFwiwzFGVL0qZ8OEGrJQ4V65J7l3axEg6G7Ms2qILnvRNm-mPc
Message-ID: <CANgPUi3ntQ=ni1kbr-krNw7C=UO2GxifQD1JwPYx1obfOybPnw@mail.gmail.com>
Subject: Re: [PATCH net] net: initialize ICMP error queue opt_stats
To: Ido Schimmel <idosch@idosch.org>
Cc: "David S . Miller" <davem@davemloft.net>, David Ahern <dsahern@kernel.org>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A . R . Silva" <gustavoars@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	bpf@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, 
	co+beaa1ed2d7aaec16@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 7:21=E2=80=AFPM Ido Schimmel <idosch@idosch.org> wr=
ote:
>
> On Wed, Nov 11, 2026 at 09:05:30AM -0800, Weiming Shi wrote:
> > ip_icmp_error() and ipv6_icmp_error() clone a received ICMP skb before
> > building its error queue entry.  skb_clone() preserves the complete con=
trol
> > buffer, while the IP receive paths initialize only the portion aliased =
by
> > sock_exterr_skb::header.  The two functions initialize ee, addr_offset,=
 and
> > port, but leave the final byte containing opt_stats and unused untouche=
d.
> > A TCX classifier can leave bpf_skb_data_end::data_end across that byte,
> > forging opt_stats and making __sock_recv_timestamp() pass skb->len byte=
s
> > from skb->data to put_cmsg().  For a non-linear ICMP skb, this reads be=
yond
> > its linear head.
> >
> > Initialize both bitfields in the two clone-based producers.  Do not cle=
ar
> > the whole sock_exterr_skb because the error receive paths consume the s=
aved
> > IP control-buffer header.
> >
> >   usercopy: Kernel memory exposure attempt detected from SLUB object
> >             'skbuff_small_head' (offset 72, size 59964)!
> >   kernel BUG at mm/usercopy.c:102!
> >   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> >   RIP: usercopy_abort (mm/usercopy.c:102)
> >   Call Trace:
> >    __check_heap_object (mm/slub.c:8146)
> >    __check_object_size (mm/usercopy.c:258)
> >    put_cmsg (net/core/scm.c:276)
> >    __sock_recv_timestamp (net/socket.c:1061)
> >    ip_recv_error (net/ipv4/ip_sockglue.c:550)
> >    udp_recvmsg (net/ipv4/udp.c:2034)
> >    inet_recvmsg (net/ipv4/af_inet.c:896)
> >    sock_recvmsg (net/socket.c:1159)
> >    ____sys_recvmsg (net/socket.c:2918)
> >    ___sys_recvmsg (net/socket.c:2961)
> >    __sys_recvmsg (net/socket.c:2993)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:94)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
> >   Kernel panic - not syncing: Fatal exception
> >
> > With HARDENED_USERCOPY enabled, the reproducer aborted the unpatched ke=
rnel
> > on its first packet.  With runtime usercopy checks disabled and KASAN l=
eft
> > in report mode, the same recvmsg() returned 59,964 control-message data
> > bytes sourced past a 704-byte skb head.  Beyond offset 1,024, 58,932 by=
tes
> > differed from the prefilled userspace marker, including 6,288 nonzero
> > bytes.  The patched build completed 2,000 packets under both configurat=
ions
> > without a forged SCM_TIMESTAMPING_OPT_STATS message or sanitizer report=
.
> > Networking selftests were not run.
> >
> > Fixes: 4ef1b2869447 ("tcp: mark skbs with SCM_TIMESTAMPING_OPT_STATS")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+beaa1ed2d7aaec16@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> >
> > ---
> >  net/ipv4/ip_sockglue.c | 2 ++
> >  net/ipv6/datagram.c    | 2 ++
> >  2 files changed, 4 insertions(+)
> >
> > diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c
> > index a55ef327ec93..3ab84a4c31e5 100644
> > --- a/net/ipv4/ip_sockglue.c
> > +++ b/net/ipv4/ip_sockglue.c
> > @@ -429,6 +429,8 @@ void ip_icmp_error(struct sock *sk, struct sk_buff =
*skb, int err,
> >       serr->addr_offset =3D (u8 *)&(((struct iphdr *)(icmp_hdr(skb) + 1=
))->daddr) -
> >                                  skb_network_header(skb);
> >       serr->port =3D port;
> > +     serr->opt_stats =3D 0;
> > +     serr->unused =3D 0;
> >
> >       if (skb_pull(skb, payload - skb->data)) {
> >               if (inet_test_bit(RECVERR_RFC4884, sk))
> > diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
> > index ca3605acb433..85f646f8d059 100644
> > --- a/net/ipv6/datagram.c
> > +++ b/net/ipv6/datagram.c
> > @@ -330,6 +330,8 @@ void ipv6_icmp_error(struct sock *sk, struct sk_buf=
f *skb, int err,
> >       serr->addr_offset =3D (u8 *)&(((struct ipv6hdr *)(icmph + 1))->da=
ddr) -
> >                                 skb_network_header(skb);
> >       serr->port =3D port;
> > +     serr->opt_stats =3D 0;
> > +     serr->unused =3D 0;
> >
> >       __skb_pull(skb, payload - skb->data);
>
> How about [1] instead?
>
> Allows us to avoid potential issues in the future.
>
> [1]
> diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c
> index e06c1f48ecad..096546727c3d 100644
> --- a/net/ipv4/ip_sockglue.c
> +++ b/net/ipv4/ip_sockglue.c
> @@ -419,13 +419,12 @@ void ip_icmp_error(struct sock *sk, struct sk_buff =
*skb, int err,
>                 return;
>
>         serr =3D SKB_EXT_ERR(skb);
> +       memset_after(serr, 0, header);
>         serr->ee.ee_errno =3D err;
>         serr->ee.ee_origin =3D SO_EE_ORIGIN_ICMP;
>         serr->ee.ee_type =3D icmp_hdr(skb)->type;
>         serr->ee.ee_code =3D icmp_hdr(skb)->code;
> -       serr->ee.ee_pad =3D 0;
>         serr->ee.ee_info =3D info;
> -       serr->ee.ee_data =3D 0;
>         serr->addr_offset =3D (u8 *)&(((struct iphdr *)(icmp_hdr(skb) + 1=
))->daddr) -
>                                    skb_network_header(skb);
>         serr->port =3D port;
> diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
> index ff7a7ffbf983..f932d5a0d618 100644
> --- a/net/ipv6/datagram.c
> +++ b/net/ipv6/datagram.c
> @@ -324,13 +324,12 @@ void ipv6_icmp_error(struct sock *sk, struct sk_buf=
f *skb, int err,
>         skb->protocol =3D htons(ETH_P_IPV6);
>
>         serr =3D SKB_EXT_ERR(skb);
> +       memset_after(serr, 0, header);
>         serr->ee.ee_errno =3D err;
>         serr->ee.ee_origin =3D SO_EE_ORIGIN_ICMP6;
>         serr->ee.ee_type =3D icmph->icmp6_type;
>         serr->ee.ee_code =3D icmph->icmp6_code;
> -       serr->ee.ee_pad =3D 0;
>         serr->ee.ee_info =3D info;
> -       serr->ee.ee_data =3D 0;
>         serr->addr_offset =3D (u8 *)&(((struct ipv6hdr *)(icmph + 1))->da=
ddr) -
>                                   skb_network_header(skb);
>         serr->port =3D port;
>

Hi Ido,

Sorry for the late reply. Using memset_after() looks good to me.
I will send a v2 shortly.

Thanks,
Weiming
