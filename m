Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559088;
	b=5S+9b1CFX7LNo12CIk+agpurc4Uv8KgF8aUxNgNHuQuBsJR69igm7EIjHx0fWbfltWSL
	 j5Wa7Z9ppbECvB2w+aHrZdDqen2pm7Oc/3xGnnXvNkrmH7N6qXgda3aLZ3Kdc4U9bT6Td
	 cuHS4MdVHsW+MF8iWG7ZSnbqjR8M0yH7EfnpdIiFW0B5vmh/o1hCA0Pld4YRPZAvsyuon
	 f/UqPd8hATP3/ZJ6uf63IrnEixUVKPaxYUzXfxevlOpJs7ysC02/N6XLZOCpzOXISTpfF
	 bd8upmNmF/Q5Ztuxc/cGUyRe8mPYEc4LdG1VlShBjSc0MkLbssBAWTHENZ8PJMq3Vow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=r5UsHj5DiNGIfYkPaKEF4YuJoDgX+xhZOZwc5aQq5D0=;
	b=Wdfq38l88fs4jqrX5o/gCLz9tn7iykiquSUfXzTnli+SiA4GqOyEg5Ust904DBcA0lLy
	 cd2xKCaqsbLCZtmIFioaojq4CU5X4GJL/9bmJ2HfRiTw35SPYbTbOOod4T+WULr9QFSOo
	 /ZYPwkvKxk5sCZu5TYxqyXx5PjMcDLYhjuy2pyw7sMveVSPyjl0WVHuqB/QwBtasPqeIc
	 dhvPYg7oY/3rVLV60aaNB/KunJDi4KhM8K3dZujk/O0RjKzDD5ldrssMyoeXw4m2YYdkI
	 himSr+dHq2XRie7hUVw6KrWn1kEK1o6gsBqPryUHLTJGaPaejzOZeZ5y2TEbHXRCC3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VAenTiVj;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B99606A33C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B99606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VAenTiVj
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so1269279a12.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797559083; x=1798163883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r5UsHj5DiNGIfYkPaKEF4YuJoDgX+xhZOZwc5aQq5D0=;
        b=VAenTiVjTiuCkU4ncInnUfnbkDkGpiqyiYXaoope1+EMETME3ukaGufVF9vUyr3UUU
         NU6q/G13Tt/Yh/sl3Wwh6whdn3TZG0Aw7SjAmEIwOm2AAq5OK1DOaHv5NrXEHFR9Y+Pa
         6fvKhtiezQmHQDOhq01On6T2AdFTbrMEqMwE1Sr01MidvejITdxnmCplBFqAWQ1ctYii
         kfRlEEjRkRUepkpulhe7W/N3+NmN6xis586bdVaDV3urcTzl8vE2bqB5QfJTTz2EDfdr
         KnFROHN0wU8PSX1qqDTcJObM24t6t5t//K8el797XUvQXJUqaknKE0zWX8O5imrNytHz
         tC1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559083; x=1798163883;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5UsHj5DiNGIfYkPaKEF4YuJoDgX+xhZOZwc5aQq5D0=;
        b=uhnNztyVWxn/PFShXrWMBFB5L2a/KYxBrzJ9PwW5//w4akUphFfArxUEubA3d7Knm3
         7dA5+0LGXfCBTgjDk5YEdaylEyplBptkeBJZG0O+IEPYZbI0srEXIvSsDkT7NCysRWXV
         Vt2RzvXaUtll4o1oG+RKDvM6K2QVmSc4cFu3NEwK5dSr1XaiRAgSwN3czTGk594p1IrH
         UlXcLFYkqqv1aCbqWi4m1WQP3lRut3PTb3ssbq7lgf1Ig8cytxjjBLA95fv1ztGnWiDe
         MFCvPsnNiL0WOMLZxgKBPO+utlURkIjqOUJW4SOG2t67qZNeEbeBtzzj+PLOA1IowCgz
         fyqA==
X-Forwarded-Encrypted: i=1; AL+hErHT6BNffpG+3QYR5ye+CGtlbSZp5OJCLBceXCdJ4Jf4yqxSwVyd8D6ZchOvMbwyqQES8z0oZk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsqP+yYWxefnDMMuK6GeVxH1eusCewnwcrGJu9ld9xdAnFCHJf
	C28/wFbao8R1aMnNGQ/C6Ao29zFcxD3JSWZ/PPiHSZ/RRby36kVnM5Bvcas0S9dfnbUkIwVaF8h
	9FO4nVg==
X-Received: from pgbfq25.prod.google.com ([2002:a05:6a02:2999:b0:ce1:696b:2d75])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:6104:b0:40d:7d3f:dc3
 with SMTP id adf61e73a8af0-429e88a2e3emr3970841637.21.1797559083195; Thu, 17
 Dec 2026 17:58:03 -0800 (PST)
Date: Fri, 18 Dec 2026 10:58:02 +0900
In-Reply-To: <CAL4Wiio1j6aUZzxbN_Yh-WDisFR2+NTMxg_BvTVxdgLbPx1QTw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com> <20261216072809.1914227-6-kuniyu@google.com>
 <CAL4Wiio1j6aUZzxbN_Yh-WDisFR2+NTMxg_BvTVxdgLbPx1QTw@mail.gmail.com>
Message-ID: <aySTCIHU9MYobVod@google.com>
Subject: Re: [PATCH v1 net-next 5/6] tcp: Sort reuseport groups in lhash2.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, 
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, 
	Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
	Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Zqiang <qiang.zhang@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 12:49:05 +0100, Eric Dumazet wrote:
> Le mer. 16 d=C3=A9c. 2026 =C3=A0 08:28, Kuniyuki Iwashima <kuniyu@google.=
com> a =C3=A9crit :
> >
> > inet_lhash2_lookup() and inet6_lhash2_lookup() immediately return
> > a socket from a reuseport group once a matching SO_REUSEPORT listener
> > beats hiscore, without scanning the rest of the lhash2 bucket.
> >
> > Currently, inet_hash() only appends AF_INET6 SO_REUSEPORT listeners
> > to the tail of the bucket and prepends all other listeners to the
> > head.
> >
> > As a result, listener selection depends on listen() order and does
> > not always pick the highest-priority listener.
> >
> > For example, if sk1 and sk2 below both enable SO_REUSEPORT and sk1
> > calls listen() before sk2, sk2 is placed ahead of sk1 in the same
> > lhash2 bucket:
> >
> >         addr            sk->sk_bound_dev_if
> >   sk1 : 192.168.0.1:80                 eth1
> >   sk2 : 192.168.0.1:80                    0
> >
> > Then, packets to 192.168.0.1:80 arriving on eth1 match sk2 first
> > and immediately return from inet_lookup_reuseport(), even though
> > sk1 has a higher score.
> >
> > The same issue happens when a lower-score SO_REUSEPORT listener
> > is prepended ahead of a higher-score non-reuseport listener.
> >
> > Let's store a group score in struct sock_reuseport and sort
> > reuseport groups in lhash2.
> >
> > The order is non-reuseport to reuseport, and reuseport groups
> > are sorted by the score in the descending order.
> >
> > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> > ---
> > Cc: "Paul E. McKenney" <paulmck@kernel.org>
> > Cc: Frederic Weisbecker <frederic@kernel.org>
> > Cc: Neeraj Upadhyay <neeraj.upadhyay@kernel.org>
> > Cc: Joel Fernandes <joelagnelf@nvidia.com>
> > Cc: Josh Triplett <josh@joshtriplett.org>
> > Cc: Boqun Feng <boqun@kernel.org>
> > Cc: Uladzislau Rezki <urezki@gmail.com>
> > Cc: Steven Rostedt <rostedt@goodmis.org>
> > Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> > Cc: Lai Jiangshan <jiangshanlai@gmail.com>
> > Cc: Zqiang <qiang.zhang@linux.dev>
> > ---
> >  include/linux/rculist_nulls.h | 21 +++++++++++++++++++
> >  include/net/sock.h            |  6 ++++++
> >  include/net/sock_reuseport.h  |  5 +++--
> >  net/core/sock_reuseport.c     | 18 ++++++++++++++++
> >  net/ipv4/inet_hashtables.c    | 39 +++++++++++++++++++++++++++++------
> >  5 files changed, 81 insertions(+), 8 deletions(-)
> >
> > diff --git a/include/linux/rculist_nulls.h b/include/linux/rculist_null=
s.h
> > index a97c3bcb1656..89373063442b 100644
> > --- a/include/linux/rculist_nulls.h
> > +++ b/include/linux/rculist_nulls.h
> > @@ -152,6 +152,27 @@ static inline void hlist_nulls_add_tail_rcu(struct=
 hlist_nulls_node *n,
> >         }
> >  }
> >
> > +/**
> > + * hlist_nulls_add_before_rcu
> > + * @n: the element to add to the hash list, which must be private.
> > + * @next: hlist node to add it before, which must be non-NULL.
> > + *
> > + * Description:
> > + * Adds the specified element @n before the specified hlist_nulls_node=
 @next,
> > + * while permitting racing traversals.
> > + *
> > + * Same rules with hlist_nulls_add_head_rcu() and hlist_nulls_add_tail=
_rcu()
> > + * are applied.
> > + */
> > +static inline void hlist_nulls_add_before_rcu(struct hlist_nulls_node =
*n,
> > +                                             struct hlist_nulls_node *=
next)
> > +{
> > +       WRITE_ONCE(n->pprev, next->pprev);
> > +       WRITE_ONCE(n->next, next);
> > +       rcu_assign_pointer(hlist_nulls_pprev_rcu(n), n);
> > +       WRITE_ONCE(next->pprev, &n->next);
> > +}
> > +
> >  /* after that hlist_nulls_del will work */
> >  static inline void hlist_nulls_add_fake(struct hlist_nulls_node *n)
> >  {
> > diff --git a/include/net/sock.h b/include/net/sock.h
> > index cf1aa5750cb6..3ce20e517217 100644
> > --- a/include/net/sock.h
> > +++ b/include/net/sock.h
> > @@ -933,6 +933,12 @@ static inline void __sk_nulls_add_node_tail_rcu(st=
ruct sock *sk, struct hlist_nu
> >         hlist_nulls_add_tail_rcu(&sk->sk_nulls_node, list);
> >  }
> >
> > +static inline void __sk_nulls_add_node_before_rcu(struct sock *sk,
> > +                                                 struct hlist_nulls_no=
de *next)
> > +{
> > +       hlist_nulls_add_before_rcu(&sk->sk_nulls_node, next);
> > +}
> > +
> >  static inline void sk_nulls_add_node_rcu(struct sock *sk, struct hlist=
_nulls_head *list)
> >  {
> >         sock_hold(sk);
> > diff --git a/include/net/sock_reuseport.h b/include/net/sock_reuseport.=
h
> > index 5fe60bb1c47a..edcb9bcafcc8 100644
> > --- a/include/net/sock_reuseport.h
> > +++ b/include/net/sock_reuseport.h
> > @@ -23,8 +23,9 @@ struct sock_reuseport {
> >         unsigned int            synq_overflow_ts;
> >         /* ID stays the same even after the size of socks[] grows. */
> >         unsigned int            reuseport_id;
> > -       unsigned int            bind_inany:1;
> > -       unsigned int            has_conns:1;
> > +       unsigned short          bind_inany:1;
> > +       unsigned short          has_conns:1;
> > +       unsigned short          score;
> >         struct bpf_prog __rcu   *prog;          /* optional BPF sock se=
lector */
> >         struct sock             *socks[] __counted_by(max_socks);
> >  };
> > diff --git a/net/core/sock_reuseport.c b/net/core/sock_reuseport.c
> > index 7fe23859d871..382d465d534b 100644
> > --- a/net/core/sock_reuseport.c
> > +++ b/net/core/sock_reuseport.c
> > @@ -187,6 +187,19 @@ static struct sock_reuseport *__reuseport_alloc(un=
signed int max_socks)
> >         return reuse;
> >  }
> >
> > +static unsigned short reuseport_compute_score(struct sock *sk)
> > +{
> > +       unsigned short score =3D 0;
> > +
> > +       if (sk->sk_family =3D=3D AF_INET)
> > +               score |=3D REUSEPORT_SCORE_IPV4;
> > +
> > +       if (sk->sk_bound_dev_if)
> > +               score |=3D REUSEPORT_SCORE_IFINDEX;
> > +
> > +       return score;
> > +}
> > +
> >  int reuseport_alloc(struct sock *sk, bool bind_inany)
> >  {
> >         struct sock_reuseport *reuse;
> > @@ -215,6 +228,8 @@ int reuseport_alloc(struct sock *sk, bool bind_inan=
y)
> >                  */
> >                 if (bind_inany)
> >                         reuse->bind_inany =3D bind_inany;
> > +
> > +               reuse->score =3D reuseport_compute_score(sk);
> >                 goto out;
> >         }
> >
> > @@ -235,6 +250,7 @@ int reuseport_alloc(struct sock *sk, bool bind_inan=
y)
> >         reuse->bind_inany =3D bind_inany;
> >         reuse->socks[0] =3D sk;
> >         reuse->num_socks =3D 1;
> > +       reuse->score =3D reuseport_compute_score(sk);
> >         reuseport_get_incoming_cpu(sk, reuse);
> >         rcu_assign_pointer(sk->sk_reuseport_cb, reuse);
> >
> > @@ -280,6 +296,7 @@ static struct sock_reuseport *reuseport_grow(struct=
 sock_reuseport *reuse)
> >         more_reuse->bind_inany =3D reuse->bind_inany;
> >         more_reuse->has_conns =3D reuse->has_conns;
> >         more_reuse->incoming_cpu =3D reuse->incoming_cpu;
> > +       more_reuse->score =3D reuse->score;
> >
> >         memcpy(more_reuse->socks, reuse->socks,
> >                reuse->num_socks * sizeof(struct sock *));
> > @@ -400,6 +417,7 @@ static int reuseport_resurrect(struct sock *sk, str=
uct sock_reuseport *old_reuse
> >
> >                 reuse->reuseport_id =3D id;
> >                 reuse->bind_inany =3D bind_inany;
> > +               reuse->score =3D reuseport_compute_score(sk);
> >         } else {
> >                 /* Move sk from the old group to the new one if
> >                  * - all the other listeners in the old group were clos=
e()d or
> > diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
> > index 95b577224c6e..bcfd4b51ad4f 100644
> > --- a/net/ipv4/inet_hashtables.c
> > +++ b/net/ipv4/inet_hashtables.c
> > @@ -794,6 +794,32 @@ static int inet_reuseport_add_sock(struct sock *sk=
,
> >         return reuseport_alloc(sk, inet_rcv_saddr_any(sk));
> >  }
> >
> > +static void inet_reuseport_hash_sock(struct sock *sk,
> > +                                    struct inet_listen_hashbucket *ilb=
2)
> > +{
> > +       const struct hlist_nulls_node *node;
> > +       struct sock_reuseport *reuse;
> > +       unsigned short score;
> > +       struct sock *sk2;
> > +
> > +       reuse =3D rcu_dereference_protected(sk->sk_reuseport_cb, 1);
> > +       score =3D reuse->score;
> > +
> > +       sk_nulls_for_each_rcu(sk2, node, &ilb2->nulls_head) {
> > +               if (!sk2->sk_reuseport)
> > +                       continue;
> > +
> > +               reuse =3D rcu_dereference_protected(sk2->sk_reuseport_c=
b, 1);
> > +               if (reuse->score > score)
> > +                       continue;
>=20
> This relies on sk2->sk_reuseport implying a non NULL
> sk2->sk_reuseport_cb for every hashed listener.
>=20
> I went through the writers of sk_reuseport (sk_setsockopt(),
> sock_set_reuseport() from sunrpc, MPTCP, SMC) and this holds after
> patch 2, but a single future direct writer would turn this into a
> NULL deref under the bucket lock.
>=20
> Testing the pointer instead of the flag would be more robust, at no
> cost:
>=20
>                reuse =3D rcu_dereference_protected(sk2->sk_reuseport_cb, =
1);
>                if (!reuse || reuse->score > score)
>                        continue;

Makes sense, will use that.

Thanks !


>=20
>=20
> > +
> > +               __sk_nulls_add_node_before_rcu(sk, &sk2->sk_nulls_node)=
;
> > +               return;
> > +       }
> > +
> > +       __sk_nulls_add_node_tail_rcu(sk, &ilb2->nulls_head);
> > +}
> > +
> >  int inet_hash(struct sock *sk)
> >  {
> >         struct inet_hashinfo *hashinfo =3D tcp_get_hashinfo(sk);
> > @@ -829,13 +855,14 @@ int inet_hash(struct sock *sk)
> >                 err =3D inet_reuseport_add_sock(sk, ilb2);
> >                 if (err)
> >                         goto unlock;
> > -       }
> > -       sock_set_flag(sk, SOCK_RCU_FREE);
> > -       if (IS_ENABLED(CONFIG_IPV6) && sk->sk_reuseport &&
> > -               sk->sk_family =3D=3D AF_INET6)
> > -               __sk_nulls_add_node_tail_rcu(sk, &ilb2->nulls_head);
> > -       else
> > +
> > +               sock_set_flag(sk, SOCK_RCU_FREE);
> > +               inet_reuseport_hash_sock(sk, ilb2);
> > +       } else {
> > +               sock_set_flag(sk, SOCK_RCU_FREE);
> >                 __sk_nulls_add_node_rcu(sk, &ilb2->nulls_head);
> > +       }
> > +
> >         sock_prot_inuse_add(sock_net(sk), sk->sk_prot, 1);
> >  unlock:
> >         spin_unlock(&ilb2->lock);
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
