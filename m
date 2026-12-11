Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796957714;
	b=OA/Rw6ti9euZyPoKnKqgK0Hd06tefdbFa9zOAkg+ZPgpVuJVaUoP18EHpE4IflLYuK8D
	 WbJuaF+Wkfe/D6przGdkdbGHJtc+qx9sbwk2dFjnWD6/rMWMY86jPdfRxHSCHUMYZ6YTF
	 hYXAxPVlwzyt1BtiI686XCbt3+LOUnqR8fBr6IgsBAD2MNm3anEXvtHdY2Ik8DGVZ7PNa
	 jYfItKpRLSe3/BHJanshWRC1IUZlIGWkueXXLlvMYuCMB4v+Spn6+m7yA3pdm2qwXPQc7
	 oXhx8khDvbB4LLCaM5uoofcpVId/pOqXdaKKeu/mXzJGI0n/gjWVE01JtQHBqao+l4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I9yhns4Lo4OXCEH/I5is0Cir+dd2jNye/QrPen9Ziic=;
	b=P/tYrU7wZcaXWI6nwGBbV6coRL2JcYe6NPklXxR/5k3DqLeUQYQMqf3H22ACICyqzOZq
	 PqipaUkpZxuaztqK04WVvRlwkKAokh6pOvEGwL72dyzPvwKiCAjxAU/O/GrPgn/P6fqYO
	 owbb6v9Q5VLkeYT/YIsZpquqc8GDB3AaVmYqGvSjGCeyOCClf5s8K3+YQartRmJduJsBU
	 Ny0Kgl898DS7W833pYjz9+glYBq7ZSytO6InRLKVtiPeCAxbW3qODsPyfB7+aPk2x+b2/
	 fBDZmanfzKlJoluVCbvwz72sVU1j/dDyTQtxPfn1/dEZMlEh/oMcqeEtYfTVhBLaa3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdZEpKZB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1844606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1844606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdZEpKZB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4aa5833c263so248077f8f.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796957712; cv=none;
        d=google.com; s=arc-20260327;
        b=PfzY4otufrUQ3FDLb8QQzyUaYZukBces2bMn2BzmArioU2oS/QIklRLdcIMH5+QR96
         book4yTZqPNDfUh1KK9yzKQYMVMMP7ejGky6le3t2+ETZAZFbEzLXve9RIvLPIxyjfAi
         gGNml9htnVbvRGdkPOSPKstMMNAcVLGDjhgeVb6gmj3ZVix6fRq0FcofNpnUrqsEcGpR
         s2D1Aopw7CQmZyN8T2I2CYot7hBIET+l8YWnsj+MbaD2HMbn4cmYoAlRgRT/9hTVFsW5
         iLPM5/3Mu44/KRt9/LbU3id1uy9D3DyhT5HVdkOgsil5rlfRUcjbHfhWi4q/p/7eNQhS
         UNww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I9yhns4Lo4OXCEH/I5is0Cir+dd2jNye/QrPen9Ziic=;
        fh=OfZ7+lC4dAd0RWyUeXfCymfDSl56C6gqonadVmvfcH8=;
        b=XvnwelSIW91zF8eB1H/ewYUC5TKRMqS2UquCHUWOrvJKD39bmn4WiRVPf7QCUdsItI
         VCYK6zg+6YQbLXyavIoJCrdFyVcnhyb7MK6Cl+YBqsttN6MdHUPUuKwaRDLzqhz2yw2q
         jdc4EQAjn5P+eEXbDUTWP7lvGzM5pfRrHyBSEieDcA3tEHlXuIMJj63raRUg+acQD0RE
         ok+nFAjFqMnZJJNR3uX+ZdujNXKzkb4T52Ivp3l2OuK7e4jeEop8pMOE3yKJMgbnGasf
         aRS14KKSI2xeBHJOpEb9/8EjQJ113Nf0rW24ZLPlo2DGAb6zzQJ7f2s0N6W2gnym7PJM
         w36A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957712; x=1797562512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I9yhns4Lo4OXCEH/I5is0Cir+dd2jNye/QrPen9Ziic=;
        b=fdZEpKZBr6PaKS+cn16MqVHg2fVryZmDNarKcrKOoi0W6yNoD2ncF7JWjDU5qpLwm3
         +uYqj4atM2fZt8MvsE6jM+BREa6482v+NlKd3kP6Z0OENujTxhHPrmmFQNxK3Dbeqcu5
         JAruPNYXnHZf0DTwzizFOvcP2D0ub3TZ9+y9lYx3ul2fwCIUiNhBeNVRJqyKADORw3pO
         oO0unEnhJwXq5vLOSgLjFlkFsyDXqLJeiVA3XcAW/3CNi/qS4bJzRBfLGGkk6wdYKcc7
         eTly33avbYjp9yWyeSRNKNJcsCkcG6NXxQ2KbbVmYBcRLsB09JCnNgLy6blNQOHeycjt
         +0Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957712; x=1797562512;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9yhns4Lo4OXCEH/I5is0Cir+dd2jNye/QrPen9Ziic=;
        b=iKoJurIXKBxoYxfT2afh2s11Wv6A/sQFaaBdFwHhQGEWnHWVEBkMvg7XN1CPS0kVVM
         KcfnCEKegLm4F4zUeJvl/wO7aT2C3XzTlou4O6DXHEneifyZGJvfMAgmadrtzmUsNvrL
         rohKpRQLaDBLZB/W7u0/dicHrgvVSEbZZmFNZ13Iez+yTby8pX4m5DBbKl/w2M0G6PD/
         e6Pu/b8ynJ4ur7tpDeUAPmjLOdGHBLr6u5WGqK+x50D0CUrpvBrQnNlLV9nCvP5knDym
         Kdytg1+A9hOqS9p03pFWXd6fUZVuw005Sm6V406O/J+JmzEuwqKrxP/VWKPZujT/y0BX
         oBvg==
X-Forwarded-Encrypted: i=1; AL+hErGf+grYMQPlNVRbiF2XkAVosTNRQaeMT6QIpyvcC5szoiPh8zN0MCZ1JkDwa5cEMMnyqrw7viw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNieoQJtDLEqFDQDoFRyxOJ5euMbr96WVjx6UxkIT0DnhXG1RJ
	8T929Y5FXQkzWqoE3ki3SSzTWa1dFyUkxbd8o5MGOppeFGzG9Kpo9jdWm4REoCTKo3shy7OAJLE
	hn2ZJWzDk/sBekkPgawYtNhszkkEvscI0ofumXus=
X-Gm-Gg: AZFdTZfpaDAdUxxHvNIkrHMSLGnsU9/05T9G1jKHC5xaO3djfF/mAinphZSRcUTD5E+
	LCmZ/QnI8YlFDFofyDR9vVesg9ems6Gp1SdXP92yavUexu98jLJEi3OYG0yDxV9fCIkivUX7YWZ
	ntjHoatvpFEjpme0L/iFYfnaF7yaQINFvB1zx44dLgrXIvcy87KSYgmDEVDqG7TIqrG9J3WlHwe
	WLYw2TFzscRvLSwOG7/FFEzQIn36VYERIDLyn7FE0GS8jbrfp4rs0CDa0zgb6Qlgz1EVUrQiTm6
	QvdJpfZzZSkLH+nFR7Qg+cySJUk/AJyE/zpNWeZ3K78VMiquzzZktpKlyQumpR2AmesmTzBS7vb
	OfOFO5R6i6PqvPHn2GThJ0i1g1IxM/sFuQFWHkd0H08F/CY+GaBJz9+NEVyZ1AJ56hzWs
X-Received: by 2002:a5d:5f45:0:b0:4b7:66fb:b098 with SMTP id
 ffacd0b85a97d-4e33e2bf257mr1734109f8f.20.1796957712043; Thu, 10 Dec 2026
 18:55:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207220307.67956-1-ahacigu.linux@gmail.com>
 <2f95fbad-7e3e-4cf8-bd78-ceb875fd6991@linux.dev> <CALjTKD==c-GhweNqvHvGvOYt3d_OOMNozLp8er6G8GKTEK5ZJQ@mail.gmail.com>
 <5b7be7a0-2975-40dd-9610-40680778e94c@linux.dev>
In-Reply-To: <5b7be7a0-2975-40dd-9610-40680778e94c@linux.dev>
From: Altan Hacigumus <ahacigu.linux@gmail.com>
Date: Thu, 10 Dec 2026 20:54:59 -0600
X-Gm-Features: Aa3M54pKV7ZE8d0SAQA87jm2DG8cYAzwG8TV4qNatAiFzk7f2LXjD9Ju8SKj0W0
Message-ID: <CALjTKD=9bRQqk12mFERBzf=LY44AZPu_R9BtNKtzwDd4eENcDg@mail.gmail.com>
Subject: Re: [PATCH net] udp: avoid creating duplicate reuseport groups
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: Simon Horman <horms@kernel.org>, Fred Chen <fred.cc@alibaba-inc.com>, 
	Cambda Zhu <cambda@linux.alibaba.com>, Philo Lu <lulie@linux.alibaba.com>, 
	Yubing Qiu <yubing.qiuyubing@alibaba-inc.com>, netdev@vger.kernel.org, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:20=E2=80=AFPM Xuanqiang Luo <xuanqiang.luo@linux.=
dev> wrote:
>
> On 2026/12/11 at 9:49 Altan Hacigumus wrote:
> > On Tue, Dec 8, 2026 at 12:46=E2=80=AFAM Xuanqiang Luo <xuanqiang.luo@li=
nux.dev> wrote:
> >>
> >> On 2026/12/8 at 7:03 Altan Hacigumus wrote:
> >>> When a UDP socket bound to a specific address connects,
> >>> udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
> >>> reuseport group. The socket remains in the port hash chain, though.
> >>>
> >>> When another socket binds to the same address and port,
> >>> udp_reuseport_add_sock() may find the detached socket first and creat=
e
> >>> a new group instead of joining the existing one. Depending on the has=
h
> >>> chain order, this can leave the new socket as the only receiver, whil=
e
> >>> the existing group receives no traffic.
> >>>
> >>> Prefer a matching socket that already belongs to a reuseport group. I=
f
> >>> there is none, fall back to the first matching socket, as before. IPv=
6
> >>> sockets share this code and are fixed as well.
> >>>
> >>> The lookup during bind() may now continue past connected sockets to
> >>> find an existing group. The receive path is unchanged.
> >>>
> >>> Found in a KVM test bed without error injection. After four SO_REUSEP=
ORT
> >>> sockets joined a group, a fifth socket was bound and connected, then =
a
> >>> sixth socket was bound. The sixth one received all 4000 datagrams, wh=
ile
> >>> the original four received none. With the fix, traffic across the
> >>> original four sockets and the last (sixth) are balanced.
> >>>
> >>> Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket=
")
> >>> Signed-off-by: Altan Hacigumus <ahacigu.linux@gmail.com>
> >>> ---
> >>>    net/ipv4/udp.c | 17 ++++++++++++++---
> >>>    1 file changed, 14 insertions(+), 3 deletions(-)
> >>>
> >>> diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> >>> index d784faf939c3..e93a71a87799 100644
> >>> --- a/net/ipv4/udp.c
> >>> +++ b/net/ipv4/udp.c
> >>> @@ -216,9 +216,9 @@ static int udp_lib_lport_inuse2(struct net *net, =
__u16 num,
> >>>
> >>>    static int udp_reuseport_add_sock(struct sock *sk, struct udp_hslo=
t *hslot)
> >>>    {
> >>> +     struct sock *sk2, *match =3D NULL;
> >>>        struct net *net =3D sock_net(sk);
> >>>        kuid_t uid =3D sk_uid(sk);
> >>> -     struct sock *sk2;
> >>>
> >>>        sk_for_each(sk2, &hslot->head) {
> >>>                if (net_eq(sock_net(sk2), net) &&
> >>> @@ -229,11 +229,22 @@ static int udp_reuseport_add_sock(struct sock *=
sk, struct udp_hslot *hslot)
> >>>                    (sk2->sk_bound_dev_if =3D=3D sk->sk_bound_dev_if) =
&&
> >>>                    sk2->sk_reuseport && uid_eq(uid, sk_uid(sk2)) &&
> >>>                    inet_rcv_saddr_equal(sk, sk2, false)) {
> >>> -                     return reuseport_add_sock(sk, sk2,
> >>> -                                               inet_rcv_saddr_any(sk=
));
> >>> +                     /* Connected sockets have left their reuseport =
group.
> >>> +                      * Prefer an existing group over creating a sec=
ond one.
> >>> +                      */
> >>> +                     if (rcu_access_pointer(sk2->sk_reuseport_cb)) {
> >>> +                             match =3D sk2;
> >>> +                             break;
> >>> +                     }
> >>> +
> >>> +                     if (!match)
> >>> +                             match =3D sk2;
> >>
> >> I wonder what happens if the only matching socket on hslot->head is a
> >> connected one that udp_lib_hash4() already detached (udp_hashed4(sk2)
> >> is true and sk2->sk_reuseport_cb is NULL).
> >>
> >> With this fallback, reuseport_add_sock() calls reuseport_alloc(match, =
...)
> >> and puts that connected socket back into a new reuseport group (with
> >> has_conns =3D=3D 0).
> >>
> >> Maybe I'm missing something, but shouldn't we skip udp_hashed4(sk2)
> >> here instead? Unconnected sockets that enabled SO_REUSEPORT after
> >> bind() would still hit the fallback.
> >>
> >
> > udp_hashed4() instead of the sk_reuseport_cb check would break the
> > socket that connected and then disconnected. It has no group and is not
> > in the 4-tuple hash, so a new socket starts a second group around it an=
d
> > the existing group starves.
>
> Right, I meant keeping the sk_reuseport_cb check and only gating the
> fallback on !udp_hashed4(sk2):
>
>      if (rcu_access_pointer(sk2->sk_reuseport_cb)) {
>          match =3D sk2;
>          break;
>      }
>
>      if (!match && !udp_hashed4(sk2))
>          match =3D sk2;
>
> That still prefers an existing group over a disconnected socket, while
> keeping the fallback for unconnected sockets without sk_reuseport_cb.
>
> > A lone connected socket (edge case) still gets a group - same as before
> > this patch, and every unconnected socket gets traffic, also after it
> > disconnects.
>
> Putting a connected socket back into a new reuseport group (with
> has_conns =3D=3D 0) has a couple of issues:
>
> - With SO_ATTACH_REUSEPORT_{C,E}BPF, run_bpf_filter() does not skip
>    TCP_ESTABLISHED sockets, and udp[46]_lib_lookup2() skips rescoring
>    when !reuseport_has_conns(sk), so datagrams from unrelated peers can
>    be delivered to the connected socket.
>
> - Even without BPF, receiving a packet on that connected socket updates
>    sk_incoming_cpu via sk_incoming_cpu_update() (from -1 to >=3D 0) witho=
ut
>    updating reuse->incoming_cpu. When the socket closes,
>    reuseport_put_incoming_cpu() underflows reuse->incoming_cpu to 65535,
>    forcing the group onto the linear scan path permanently.
>
> Also, a disconnected socket is not re-attached to an existing group in
> the multi-socket case anyway. Skipping udp_hashed4(sk2) in the fallback
> keeps connected sockets detached, matching udp_lib_hash4().

That was tested. Skipping udp_hashed4() sockets in the fallback does
not work either.  A lone connected socket is then left out of the group
the next sockets start, and once it disconnects it is a socket without
a group next to a group again.  On IPv6, it then takes all the traffic
and the group gets none, on IPv4 it gets none itself.

The sequence works today, the check would break it. The multi-socket
case has this after a disconnect already, right - but that is the
disconnect path and not this lookup.

Neither of the two issues comes from this patch. Without it a lone
connected socket is put into a new group the same way.
