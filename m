Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558853;
	b=hDKia4EoycCE6PjWOzEMd5u1G6o3k6uO1pT1jlqE+4qvZKAQVRtg84t47wOWe0pb0Y81
	 TPCOW6UWtBBh7DWSlpIzsX/qpgH4ki53u5gwNkPyHuONDNKr2LFRbTDDWS8ePEnXNAG9z
	 tK3kszEsDsmoFiXGl6q/KEJHaLMElssnUZHj3rJpoZlGQUCb+8IFvfKw6UNFxQw5GP2VN
	 28qqjku7f+yHOXrKCnAGLJEq7ZxDlnXy4AKyuQtOpr+E+VCS7C0wFHo02NEUrgqqjP2ia
	 Vf/xW/1jM3/qzxdD4Wp617HvnHk5G2ELGhG3+BU4vsG9oAtjyfgp5gesE66cMhm8p5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=J1Q2bcxx+b19gASTvqS77IcoPRDYdrb+GCHiv1F2cpA=;
	b=5bdaCvGq7CD3xwOjc0kpVF3GgETapccrBiKiWoALQdp8ILeLJK2kSN2FBGMAuXd/T37P
	 nuAbY71Sfv8yTBb166Me1siQWnlYR3TimvYY7r0Termz243Woaw4JrO8BgtvTgV4oA5/m
	 5UHNjCY0oOdquDTONCzb0oxqz/n+lI4MVvcmCEAzPr0xgoWlRxjei9+DSiYuEpqJdgbJn
	 +FkRxHWCTWiSKgW0uLhw8EX3HiS/nohBsNu3C/u1ApWd8B01hQHQuGCn772BOUQELTtwL
	 X+xR5P9qq8jgDqEnkP5nhh2kDd9n7vE+oEvciGPlkV3bWxElNuc8tBdvdeWAkKUW5PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YdXQdFoo;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5D4606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YdXQdFoo
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso943662a12.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797558852; x=1798163652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J1Q2bcxx+b19gASTvqS77IcoPRDYdrb+GCHiv1F2cpA=;
        b=YdXQdFooTrmitI4r6rA+rc+MF+iQo5GzVesL0k7TDV2mVcG4qvwMoXR8bFsvw34UVK
         gnt9SzN3CzIlJTvglPie7my6VEveZawfXA4ThhojnXSai8Q8h6iZwVo8C2SW+E218674
         g/MXoiesbZFmO/LY06TBNvleHisZoarpUomQ4//DHU+ZNWaVtqfrZ8ePNvXw+58ptKGc
         NfzZLhtGTq6hFjuusHnPvwNefjWYHNEY751r+WJVscbsAOoyCzEYpIiM1esQeEjn5Cz7
         sjdV7XFn0EifakHXoyjO5oFPUCcNlS2wvE32VjO15IMvqGKWGany3xgTlLtGBlRmCa1u
         GYvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797558852; x=1798163652;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J1Q2bcxx+b19gASTvqS77IcoPRDYdrb+GCHiv1F2cpA=;
        b=z7TvBH3xuWRbBpXDuWVv7E67Uo3xinvaT0RixKVgkMnbjBdUNndurQ+XXxDbILXywg
         BCZjZbJVehQqSYHReikZkyKNgkcxVnVcFxpom/SUrqHeQBCzhAczCvRp7Sd3bGnjjOXp
         5oriAtP6p1osQQWklgC2C6KVW+o4uNj0qaLBGIGx6y0ENKyvlDPd+4IVGp4BdXpUu5Oh
         s6FIHBL3LPEiNghX7gvfExgOfVUWdEfte06/zftXwZZYYzJnhZ3nS3Cd0zwUhrDdH1LN
         CB5YYYDcVGtLyYUO7xG9T7y9/pZQIyyrhPt5rmGdy94gRQmFcV9d/edw4sAbo+UgFjxO
         PHcg==
X-Forwarded-Encrypted: i=1; AL+hErF2KkjEM0WG8Y82qC0NtDhdQCz5+B71avLk/Jtf3J+7x4IVDV9Jp/JwphwV+GvMwq+205w+ThI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4b3Vt4iiCiVgWAK5mOYgBxYUCZZAA8REUYtuJKobAgLn9S+lh
	nvj4QnG6/Dr+eaOE5yEoomPuPi5RBNWwq0sh1YrAr3HT3dx07R246raF6XCMP1MiRNHt7wlliUy
	Eic+E1Q==
X-Received: from pgam21.prod.google.com ([2002:a05:6a02:2b55:b0:ce1:ca72:eb9c])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:10c1:b0:423:9742:e3e1
 with SMTP id adf61e73a8af0-429e63c685amr4219715637.6.1797558851996; Thu, 17
 Dec 2026 17:54:11 -0800 (PST)
Date: Fri, 18 Dec 2026 10:54:11 +0900
In-Reply-To: <CAL4WiipJ8s4vSxzjOg9LbN8wjVWH1g=vPHv3YwkgjXJkOChGyw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com> <20261216072809.1914227-3-kuniyu@google.com>
 <CAL4WiipJ8s4vSxzjOg9LbN8wjVWH1g=vPHv3YwkgjXJkOChGyw@mail.gmail.com>
Message-ID: <aySRX1KTdHAB5C_z@google.com>
Subject: Re: [PATCH v1 net-next 2/6] tcp: Forbid SO_REUSEPORT after bind() or
 with reuseport group.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 12:07:47 +0100, Eric Dumazet wrote:
> Le mer. 16 d=C3=A9c. 2026 =C3=A0 08:28, Kuniyuki Iwashima <kuniyu@google.=
com> a =C3=A9crit :
> >
> > SO_REUSEPORT can be toggled at any time even after bind() or
> > listen(), which causes various inconsistencies in TCP:
> >
> >   1. After bind(), inet_csk_get_port() caches sk->sk_reuseport
> >      in tb->fastreuseport and tb2->fastreuseport, and
> >      inet_bind_conflict() reads sk->sk_reuseport without lock_sock().
> >
> >      Flipping SO_REUSEPORT after bind() leaves the cache stale and
> >      races with concurrent bind() conflict checks.
> >
> >   2. After listen() or attaching a reuseport group, sk->sk_reuseport
> >      and sk->sk_reuseport_cb can diverge.
> >
> >      While inet_hash() and inet6?_lookup_reuseport() check
> >      sk->sk_reuseport, inet_unhash() checks sk->sk_reuseport_cb.
> >
> > In addition, the following patches will sort reuseport listeners
> > in lhash2 using sk->sk_reuseport_cb whenever sk->sk_reuseport is
> > set, which relies on the two staying in sync.
> >
> > Let's forbid flipping SO_REUSEPORT for TCP when sk->sk_num or
> > sk->sk_reuseport_cb is non-zero.
> >
> > In the following case, a socket can have sk->sk_reuseport_cb
> > even when it is not in bhash2:
> >
> >  * setsockopt(SO_REUSEPORT) -> bind() with port =3D=3D 0 -> listen()
> >    -> shutdown() with net.ipv4.tcp_mirate_req=3D1
>=20
> tcp_migrate_req

Oops, will fix it.

>=20
> >
> >  * setsockopt(SO_ATTACH_REUSEPORT_EBPF or _CBPF) before bind()
> >
> > Note that UDP/SCTP/SMC have the same problem and will need
> > similar fixes.
> >
> > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> > ---
> > not intended for stable fix since this is uAPI change.
> > ---
> >  net/core/sock.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/net/core/sock.c b/net/core/sock.c
> > index 3dbb240db536..1d5dfdb911a2 100644
> > --- a/net/core/sock.c
> > +++ b/net/core/sock.c
> > @@ -1299,6 +1299,9 @@ int sk_setsockopt(struct sock *sk, int level, int=
 optname,
> >         case SO_REUSEPORT:
> >                 if (valbool && !sk_is_inet(sk))
> >                         ret =3D -EOPNOTSUPP;
> > +               else if (sk_is_tcp(sk) && valbool ^ sk->sk_reuseport &&
> > +                        (sk->sk_num || rcu_access_pointer(sk->sk_reuse=
port_cb)))
> > +                       ret =3D -EBUSY;
> >                 else
> >                         sk->sk_reuseport =3D valbool;
> >                 break;
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
>=20
> This is much wider than listeners: sk->sk_num is set for every bound,
> connected or accepted TCP socket.
>=20
> Two things that work today and would start failing:
>=20
> 1) bind(); setsockopt(SO_REUSEPORT, 1); listen();
>=20
>    inet_hash() creates the reuseport group at listen() time, so this
>    sequence currently gives a working reuseport listener.
>=20
> 2) BPF sockops programs flipping SO_REUSEPORT on established sockets.
>    Patch 1 has to work around exactly this in setget_sockopt.c, which
>    suggests real programs could be doing the same.
>=20
> Applications usually treat a setsockopt() failure as fatal, so I am
> worried about regressions here.
>=20
> Can we narrow the condition, or at least spell out in the changelog
> why each of these cases must be rejected rather than tolerated ?

I think we can change the condition to

  sk->sk_state =3D=3D TCP_LISTEN || rcu_access_pointer(sk->sk_reuseport_cb)

then, fastreuse is still confused but it's only when turning
off SO_REUSEPORT, and

  (!valbool && sk->sk_num)

can fix it, but sk->sk_bound_dev_if also has the same problem for
fastreuse, so I'll defer it to another series and use the first
one in v2.

Thanks !
