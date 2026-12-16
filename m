Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419279;
	b=aYKlWebwHZGvBmz5w55YfdhLj1TXAt0QV9HZREGgCCjwGn+UKSPzZ2wvgEUgAeT2dIIG
	 OvMwPRyNkbrUkpd9zDW6pjpj0RPAVqk9EzwfQ1L0ieqPXEDdhOU3w2egV484cwNsLndIJ
	 pSyQKeiUB1kR51GM4r15HQIyawvqqzAtGg/BgfriSId7Gi3gO5fwL+DxILCu4fhlhLzBK
	 xVp1kAZz6tLBUdZMYPO87LfQiJ19MRJuOrppdbU0Xi63ByxmdrULzWw5JwSGKO0pv2EuM
	 292PWIFaXk+qXBBF34RQ7hlITFpvwzbp72YXHhvBHCuEuRlHHcuMeCl8/D7DRMhqO2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419279;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r7jPHooC8EH8GEvkNC9zfLBMmeAzM23AwbvGHL1sgDw=;
	b=2n8N7k1a9F9H9ACyKK7nV4UyAJ/scrKzJgrWDmpB+qbJVNmBoRvIntnMxeY+wsXd2PAf
	 0ioGHpPZPBtLmDTXyK6eW6yQykqSWNuStj54+RPUFj45oB+NivbhIqul/KNP7x3fWJn2o
	 bhdPUWnfchAloECJyQYwPN8CWorNzUHfmPAyGVSeEl1ViNveFzHw5YsyC2DRjRCLr+uKT
	 Rwgg4dwYrRmJ6ZFPrKc1dcrEioeVvcz3kkDe054tNc0mqXMvs9PYk/h/IyboZ6sZK0t6s
	 KoGZ2VI8/CsYOD3J5mcCmX7GC/A2sQQWewnyUE41T+9FTRE5G6bi2bi4GSNOy2i3uuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5i8iLOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2126606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5i8iLOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669911F01566
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419279;
	bh=r7jPHooC8EH8GEvkNC9zfLBMmeAzM23AwbvGHL1sgDw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=a5i8iLOw3EiY2DRJgQ4Qfbxyo4C19FdZ6Awm5H/AivYnOhcc4CfUHhm5oTqCenMNz
	 UZwFnP20peDXSSxDhD0yRb7PUD29CFM/wd3p+xWQou5o92RsDu/CGy6xF2ZuxmOlMA
	 hEYlWVSv+3t+1Cp3CwFSKErpfVdecP75b6e2euIPRkCus9FgnE9eoh7UvDKL52zrSU
	 +CxKLruNU/CuyWuSF4i2GVrbrAgatkXDKKbscjHRVpsfmDjuZAZ4yCY8LTQk9Y3U8Z
	 pxMcsBX24SKbsvnFeLaloCnEipVFY6Cg8vtKEClXtKxeng+fDaHRIGz2B6iT0pnIyV
	 02Wb1ptU0P5bw==
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-48e94879f02so690165fac.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:07:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH9BvzVdWtONaN9AwjG26sxkp++qNy3cOTldBZRwVbK4oGYgWFlGSk4vGNh4i+43nCeEBD4/u4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyOIpxS1Jv1FcOH9s346Fqil3y9jHEptbNIu4gZgGX1Qaj5ujn
	MQn6F8jdZ3AymFV23UXeGxslGD0SqQRWwJAyXf4fjXmdp5b9MamC3Y28xgLYbNhBoWz5LoyUfhJ
	EruRZbVKC4ZmTVQzfxOr2lOaHD/gCAaU=
X-Received: by 2002:a05:6871:c318:b0:4a6:9884:df32 with SMTP id
 586e51a60fabf-50926d3a57cmr1634649fac.30.1797419278717; Wed, 16 Dec 2026
 03:07:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com> <20261216072809.1914227-3-kuniyu@google.com>
In-Reply-To: <20261216072809.1914227-3-kuniyu@google.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 12:07:47 +0100
X-Gmail-Original-Message-ID: <CAL4WiipJ8s4vSxzjOg9LbN8wjVWH1g=vPHv3YwkgjXJkOChGyw@mail.gmail.com>
X-Gm-Features: Aa3M54pEYR1Ay9hMz3sUGXB8HaNQDkDTA23aC6-ISzuaJ8fki0yXAaDRX82eSi0
Message-ID: <CAL4WiipJ8s4vSxzjOg9LbN8wjVWH1g=vPHv3YwkgjXJkOChGyw@mail.gmail.com>
Subject: Re: [PATCH v1 net-next 2/6] tcp: Forbid SO_REUSEPORT after bind() or
 with reuseport group.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 16 d=C3=A9c. 2026 =C3=A0 08:28, Kuniyuki Iwashima <kuniyu@google.co=
m> a =C3=A9crit :
>
> SO_REUSEPORT can be toggled at any time even after bind() or
> listen(), which causes various inconsistencies in TCP:
>
>   1. After bind(), inet_csk_get_port() caches sk->sk_reuseport
>      in tb->fastreuseport and tb2->fastreuseport, and
>      inet_bind_conflict() reads sk->sk_reuseport without lock_sock().
>
>      Flipping SO_REUSEPORT after bind() leaves the cache stale and
>      races with concurrent bind() conflict checks.
>
>   2. After listen() or attaching a reuseport group, sk->sk_reuseport
>      and sk->sk_reuseport_cb can diverge.
>
>      While inet_hash() and inet6?_lookup_reuseport() check
>      sk->sk_reuseport, inet_unhash() checks sk->sk_reuseport_cb.
>
> In addition, the following patches will sort reuseport listeners
> in lhash2 using sk->sk_reuseport_cb whenever sk->sk_reuseport is
> set, which relies on the two staying in sync.
>
> Let's forbid flipping SO_REUSEPORT for TCP when sk->sk_num or
> sk->sk_reuseport_cb is non-zero.
>
> In the following case, a socket can have sk->sk_reuseport_cb
> even when it is not in bhash2:
>
>  * setsockopt(SO_REUSEPORT) -> bind() with port =3D=3D 0 -> listen()
>    -> shutdown() with net.ipv4.tcp_mirate_req=3D1

tcp_migrate_req

>
>  * setsockopt(SO_ATTACH_REUSEPORT_EBPF or _CBPF) before bind()
>
> Note that UDP/SCTP/SMC have the same problem and will need
> similar fixes.
>
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---
> not intended for stable fix since this is uAPI change.
> ---
>  net/core/sock.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/net/core/sock.c b/net/core/sock.c
> index 3dbb240db536..1d5dfdb911a2 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -1299,6 +1299,9 @@ int sk_setsockopt(struct sock *sk, int level, int o=
ptname,
>         case SO_REUSEPORT:
>                 if (valbool && !sk_is_inet(sk))
>                         ret =3D -EOPNOTSUPP;
> +               else if (sk_is_tcp(sk) && valbool ^ sk->sk_reuseport &&
> +                        (sk->sk_num || rcu_access_pointer(sk->sk_reusepo=
rt_cb)))
> +                       ret =3D -EBUSY;
>                 else
>                         sk->sk_reuseport =3D valbool;
>                 break;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog

This is much wider than listeners: sk->sk_num is set for every bound,
connected or accepted TCP socket.

Two things that work today and would start failing:

1) bind(); setsockopt(SO_REUSEPORT, 1); listen();

   inet_hash() creates the reuseport group at listen() time, so this
   sequence currently gives a working reuseport listener.

2) BPF sockops programs flipping SO_REUSEPORT on established sockets.
   Patch 1 has to work around exactly this in setget_sockopt.c, which
   suggests real programs could be doing the same.

Applications usually treat a setsockopt() failure as fatal, so I am
worried about regressions here.

Can we narrow the condition, or at least spell out in the changelog
why each of these cases must be rejected rather than tolerated ?
