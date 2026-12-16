Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421757;
	b=FsCczZ4hASjDuHnjPYE2Vykfuvb+1FlOAGyF9YpFg/EnEAbkvYNmYUgNcfRrbv0E/cXA
	 KH0O8xt5P+vFtLQ2SVRLId7QnXDc4dzf7MJh3SR4ayKfRZEuX/9RsLcWQ70lUCu3aGAK5
	 PIxCBMV3Fwq9W7KW3sSmag4sGGuRwhM0u1IxqLGz4Oqf6I81wwi8qmA1xNCeqCGYNBwRF
	 wJvGhAzpRPsE/w/6P/86BS7neujqi1U1eDmPJukiXxa7SVK75ROpBtvTcUFfEdi5QNSe+
	 MAZuzR6GWSIy+0qVxlZnYPptZkEk2cwWkA85Sqc/gaFWMcNCYiC8WZU6JfaFoXBoa8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421757;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FksZQhxAnSyFQGJQqBC6u3ZpoBSY76TjiArU0CR9YM4=;
	b=RLSDq7DDSUSmQWu0XTib0yyVZAD+/uSX66zvgGBoSX3+PU+di22B+91ZNaThFIHwqP3Z
	 mK0xEgeOOkcSBWikcTyF1IoASKhXlMvBHuwyClqKkh3rgJfVdSTjycD09yTHByxE2pVQ9
	 OORJUqP9LaV0bBuk9m3/Bi2LeswxzjVl7jBfRKyV/PVjFvZVhvMExm+4QGVTrpz6auLeX
	 +6HG95HWXg7aiNCwMyB2dH/ge/UFoPGTyjJX/9BMhlU6zFCS1rCrflK33rDK6dwpKHcxR
	 oSOyubuJZtOS7c6iXBHDHmpJ84xhyjz954V3+WAVDQpJecXZS0wV0ti5oWfTTzURO1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZFrdeSe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A508606A33A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZFrdeSe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDBBA1F01566
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421756;
	bh=FksZQhxAnSyFQGJQqBC6u3ZpoBSY76TjiArU0CR9YM4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PZFrdeSeT0jOfwOnAkBn7y3Cg9eXXj8KPbFu9emUqiNCkzXTsL26oPK4dXrg/+tvV
	 DTP2zGBwAXpbfaC1WsXFLph0T/QM4p3frD56rH/JU/JSAZ5CVQ1mHS7h3VoDE97niB
	 cYq6aG84QVX+gny0WuG+8L6BnRfo1ROzB1ZgxR4jEvDkklNgqTKI/zx8S3whPiYGKV
	 +RdLXfIBCp+GacLeLj1dqKgMSZWU6VmAaE6C8yMLccpeNnZrb5NRxzSBvmDotE34pu
	 2qQuMv22JCXYRUQVFKKPaenFkMBnxg9tHTGc5PtXOL6X1gwDItm1GHY1KbNHx/ViB5
	 ksx1RGT/wqwfg==
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4a85c656c58so1142102fac.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:49:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEu7jgpwwMZrqkivUfItyJNlHIiVaF2Ht0CTuxn8te/Lhl1IvcKFzhOaohpvE/k1LGfGD7Ee9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtbltEGMJpUTgBj92Lu/bTmPWvkfZA8kqd/87tb7CTTRDq+hTM
	6NPAYbtKxY/FozQRXoDAfo+1ODOwHSHg+3QEf+XUrcNHt/9HTqEYG18YlKDxnKfgKj3SEI3Gh+v
	h3fvvTT156beNTY5lmFx5mJzRbkUPC1A=
X-Received: by 2002:a05:6870:7022:b0:4fa:e630:9757 with SMTP id
 586e51a60fabf-508c44d8bf7mr2972846fac.51.1797421756245; Wed, 16 Dec 2026
 03:49:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com> <20261216072809.1914227-6-kuniyu@google.com>
In-Reply-To: <20261216072809.1914227-6-kuniyu@google.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 12:49:05 +0100
X-Gmail-Original-Message-ID: <CAL4Wiio1j6aUZzxbN_Yh-WDisFR2+NTMxg_BvTVxdgLbPx1QTw@mail.gmail.com>
X-Gm-Features: Aa3M54rkgzqMKWJ_ZhAS9RURDow63PvtlJWv6Shu3taQNQw62FsviI4JlQvWaJM
Message-ID: <CAL4Wiio1j6aUZzxbN_Yh-WDisFR2+NTMxg_BvTVxdgLbPx1QTw@mail.gmail.com>
Subject: Re: [PATCH v1 net-next 5/6] tcp: Sort reuseport groups in lhash2.
To: Kuniyuki Iwashima <kuniyu@google.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 16 d=C3=A9c. 2026 =C3=A0 08:28, Kuniyuki Iwashima <kuniyu@google.co=
m> a =C3=A9crit :
>
> inet_lhash2_lookup() and inet6_lhash2_lookup() immediately return
> a socket from a reuseport group once a matching SO_REUSEPORT listener
> beats hiscore, without scanning the rest of the lhash2 bucket.
>
> Currently, inet_hash() only appends AF_INET6 SO_REUSEPORT listeners
> to the tail of the bucket and prepends all other listeners to the
> head.
>
> As a result, listener selection depends on listen() order and does
> not always pick the highest-priority listener.
>
> For example, if sk1 and sk2 below both enable SO_REUSEPORT and sk1
> calls listen() before sk2, sk2 is placed ahead of sk1 in the same
> lhash2 bucket:
>
>         addr            sk->sk_bound_dev_if
>   sk1 : 192.168.0.1:80                 eth1
>   sk2 : 192.168.0.1:80                    0
>
> Then, packets to 192.168.0.1:80 arriving on eth1 match sk2 first
> and immediately return from inet_lookup_reuseport(), even though
> sk1 has a higher score.
>
> The same issue happens when a lower-score SO_REUSEPORT listener
> is prepended ahead of a higher-score non-reuseport listener.
>
> Let's store a group score in struct sock_reuseport and sort
> reuseport groups in lhash2.
>
> The order is non-reuseport to reuseport, and reuseport groups
> are sorted by the score in the descending order.
>
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---
> Cc: "Paul E. McKenney" <paulmck@kernel.org>
> Cc: Frederic Weisbecker <frederic@kernel.org>
> Cc: Neeraj Upadhyay <neeraj.upadhyay@kernel.org>
> Cc: Joel Fernandes <joelagnelf@nvidia.com>
> Cc: Josh Triplett <josh@joshtriplett.org>
> Cc: Boqun Feng <boqun@kernel.org>
> Cc: Uladzislau Rezki <urezki@gmail.com>
> Cc: Steven Rostedt <rostedt@goodmis.org>
> Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: Lai Jiangshan <jiangshanlai@gmail.com>
> Cc: Zqiang <qiang.zhang@linux.dev>
> ---
>  include/linux/rculist_nulls.h | 21 +++++++++++++++++++
>  include/net/sock.h            |  6 ++++++
>  include/net/sock_reuseport.h  |  5 +++--
>  net/core/sock_reuseport.c     | 18 ++++++++++++++++
>  net/ipv4/inet_hashtables.c    | 39 +++++++++++++++++++++++++++++------
>  5 files changed, 81 insertions(+), 8 deletions(-)
>
> diff --git a/include/linux/rculist_nulls.h b/include/linux/rculist_nulls.=
h
> index a97c3bcb1656..89373063442b 100644
> --- a/include/linux/rculist_nulls.h
> +++ b/include/linux/rculist_nulls.h
> @@ -152,6 +152,27 @@ static inline void hlist_nulls_add_tail_rcu(struct h=
list_nulls_node *n,
>         }
>  }
>
> +/**
> + * hlist_nulls_add_before_rcu
> + * @n: the element to add to the hash list, which must be private.
> + * @next: hlist node to add it before, which must be non-NULL.
> + *
> + * Description:
> + * Adds the specified element @n before the specified hlist_nulls_node @=
next,
> + * while permitting racing traversals.
> + *
> + * Same rules with hlist_nulls_add_head_rcu() and hlist_nulls_add_tail_r=
cu()
> + * are applied.
> + */
> +static inline void hlist_nulls_add_before_rcu(struct hlist_nulls_node *n=
,
> +                                             struct hlist_nulls_node *ne=
xt)
> +{
> +       WRITE_ONCE(n->pprev, next->pprev);
> +       WRITE_ONCE(n->next, next);
> +       rcu_assign_pointer(hlist_nulls_pprev_rcu(n), n);
> +       WRITE_ONCE(next->pprev, &n->next);
> +}
> +
>  /* after that hlist_nulls_del will work */
>  static inline void hlist_nulls_add_fake(struct hlist_nulls_node *n)
>  {
> diff --git a/include/net/sock.h b/include/net/sock.h
> index cf1aa5750cb6..3ce20e517217 100644
> --- a/include/net/sock.h
> +++ b/include/net/sock.h
> @@ -933,6 +933,12 @@ static inline void __sk_nulls_add_node_tail_rcu(stru=
ct sock *sk, struct hlist_nu
>         hlist_nulls_add_tail_rcu(&sk->sk_nulls_node, list);
>  }
>
> +static inline void __sk_nulls_add_node_before_rcu(struct sock *sk,
> +                                                 struct hlist_nulls_node=
 *next)
> +{
> +       hlist_nulls_add_before_rcu(&sk->sk_nulls_node, next);
> +}
> +
>  static inline void sk_nulls_add_node_rcu(struct sock *sk, struct hlist_n=
ulls_head *list)
>  {
>         sock_hold(sk);
> diff --git a/include/net/sock_reuseport.h b/include/net/sock_reuseport.h
> index 5fe60bb1c47a..edcb9bcafcc8 100644
> --- a/include/net/sock_reuseport.h
> +++ b/include/net/sock_reuseport.h
> @@ -23,8 +23,9 @@ struct sock_reuseport {
>         unsigned int            synq_overflow_ts;
>         /* ID stays the same even after the size of socks[] grows. */
>         unsigned int            reuseport_id;
> -       unsigned int            bind_inany:1;
> -       unsigned int            has_conns:1;
> +       unsigned short          bind_inany:1;
> +       unsigned short          has_conns:1;
> +       unsigned short          score;
>         struct bpf_prog __rcu   *prog;          /* optional BPF sock sele=
ctor */
>         struct sock             *socks[] __counted_by(max_socks);
>  };
> diff --git a/net/core/sock_reuseport.c b/net/core/sock_reuseport.c
> index 7fe23859d871..382d465d534b 100644
> --- a/net/core/sock_reuseport.c
> +++ b/net/core/sock_reuseport.c
> @@ -187,6 +187,19 @@ static struct sock_reuseport *__reuseport_alloc(unsi=
gned int max_socks)
>         return reuse;
>  }
>
> +static unsigned short reuseport_compute_score(struct sock *sk)
> +{
> +       unsigned short score =3D 0;
> +
> +       if (sk->sk_family =3D=3D AF_INET)
> +               score |=3D REUSEPORT_SCORE_IPV4;
> +
> +       if (sk->sk_bound_dev_if)
> +               score |=3D REUSEPORT_SCORE_IFINDEX;
> +
> +       return score;
> +}
> +
>  int reuseport_alloc(struct sock *sk, bool bind_inany)
>  {
>         struct sock_reuseport *reuse;
> @@ -215,6 +228,8 @@ int reuseport_alloc(struct sock *sk, bool bind_inany)
>                  */
>                 if (bind_inany)
>                         reuse->bind_inany =3D bind_inany;
> +
> +               reuse->score =3D reuseport_compute_score(sk);
>                 goto out;
>         }
>
> @@ -235,6 +250,7 @@ int reuseport_alloc(struct sock *sk, bool bind_inany)
>         reuse->bind_inany =3D bind_inany;
>         reuse->socks[0] =3D sk;
>         reuse->num_socks =3D 1;
> +       reuse->score =3D reuseport_compute_score(sk);
>         reuseport_get_incoming_cpu(sk, reuse);
>         rcu_assign_pointer(sk->sk_reuseport_cb, reuse);
>
> @@ -280,6 +296,7 @@ static struct sock_reuseport *reuseport_grow(struct s=
ock_reuseport *reuse)
>         more_reuse->bind_inany =3D reuse->bind_inany;
>         more_reuse->has_conns =3D reuse->has_conns;
>         more_reuse->incoming_cpu =3D reuse->incoming_cpu;
> +       more_reuse->score =3D reuse->score;
>
>         memcpy(more_reuse->socks, reuse->socks,
>                reuse->num_socks * sizeof(struct sock *));
> @@ -400,6 +417,7 @@ static int reuseport_resurrect(struct sock *sk, struc=
t sock_reuseport *old_reuse
>
>                 reuse->reuseport_id =3D id;
>                 reuse->bind_inany =3D bind_inany;
> +               reuse->score =3D reuseport_compute_score(sk);
>         } else {
>                 /* Move sk from the old group to the new one if
>                  * - all the other listeners in the old group were close(=
)d or
> diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
> index 95b577224c6e..bcfd4b51ad4f 100644
> --- a/net/ipv4/inet_hashtables.c
> +++ b/net/ipv4/inet_hashtables.c
> @@ -794,6 +794,32 @@ static int inet_reuseport_add_sock(struct sock *sk,
>         return reuseport_alloc(sk, inet_rcv_saddr_any(sk));
>  }
>
> +static void inet_reuseport_hash_sock(struct sock *sk,
> +                                    struct inet_listen_hashbucket *ilb2)
> +{
> +       const struct hlist_nulls_node *node;
> +       struct sock_reuseport *reuse;
> +       unsigned short score;
> +       struct sock *sk2;
> +
> +       reuse =3D rcu_dereference_protected(sk->sk_reuseport_cb, 1);
> +       score =3D reuse->score;
> +
> +       sk_nulls_for_each_rcu(sk2, node, &ilb2->nulls_head) {
> +               if (!sk2->sk_reuseport)
> +                       continue;
> +
> +               reuse =3D rcu_dereference_protected(sk2->sk_reuseport_cb,=
 1);
> +               if (reuse->score > score)
> +                       continue;

This relies on sk2->sk_reuseport implying a non NULL
sk2->sk_reuseport_cb for every hashed listener.

I went through the writers of sk_reuseport (sk_setsockopt(),
sock_set_reuseport() from sunrpc, MPTCP, SMC) and this holds after
patch 2, but a single future direct writer would turn this into a
NULL deref under the bucket lock.

Testing the pointer instead of the flag would be more robust, at no
cost:

               reuse =3D rcu_dereference_protected(sk2->sk_reuseport_cb, 1)=
;
               if (!reuse || reuse->score > score)
                       continue;


> +
> +               __sk_nulls_add_node_before_rcu(sk, &sk2->sk_nulls_node);
> +               return;
> +       }
> +
> +       __sk_nulls_add_node_tail_rcu(sk, &ilb2->nulls_head);
> +}
> +
>  int inet_hash(struct sock *sk)
>  {
>         struct inet_hashinfo *hashinfo =3D tcp_get_hashinfo(sk);
> @@ -829,13 +855,14 @@ int inet_hash(struct sock *sk)
>                 err =3D inet_reuseport_add_sock(sk, ilb2);
>                 if (err)
>                         goto unlock;
> -       }
> -       sock_set_flag(sk, SOCK_RCU_FREE);
> -       if (IS_ENABLED(CONFIG_IPV6) && sk->sk_reuseport &&
> -               sk->sk_family =3D=3D AF_INET6)
> -               __sk_nulls_add_node_tail_rcu(sk, &ilb2->nulls_head);
> -       else
> +
> +               sock_set_flag(sk, SOCK_RCU_FREE);
> +               inet_reuseport_hash_sock(sk, ilb2);
> +       } else {
> +               sock_set_flag(sk, SOCK_RCU_FREE);
>                 __sk_nulls_add_node_rcu(sk, &ilb2->nulls_head);
> +       }
> +
>         sock_prot_inuse_add(sock_net(sk), sk->sk_prot, 1);
>  unlock:
>         spin_unlock(&ilb2->lock);
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
