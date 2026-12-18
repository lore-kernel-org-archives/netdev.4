Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592069;
	b=ab0Jxqh7LmrJVsXgtTk2uBC1OEKRebhvZg7VDsinVghWsyUWGaJG1kKIV3okQFZue9hw
	 8ov681dP/e8oRvj1woN6QGhFXjzRspvLcgJvnA+7EniwgJOiI9lGet8oVReV95TLhHeh9
	 OZuBmS3FoRmOLu7A7b6vr6Q39Wx2H01kkBA13x2aU85RmqegFi6sTAtBE1K+PNpKgsDGT
	 ZkUKTd+dekvtnZlJWLddjUFMKpvhByV4uclGIf++FvPQT4GPxhww7aPUirnF7YImW1WGl
	 CDugEvYaKXL85WXsopuT11GZ5bHm4d81keCPyhJkgfyKz+fy971DnW9h31y6vVjxRpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592069;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tmfY7aAJPIy1GantaB4dfrTgw18INgWBf4H5R1Y1i44=;
	b=UocGAgSvBRyYO6JO51pbj0huvzhoo8NOOYl0xsGCCOmPjyx/jerFsm3vTMKGIkpBagxf
	 Uh4bim37I7ZqnqaN1o+CMrtQHnZffcpPTpRNsII9UhbFs15iy8sQhDx1vA+VcKSG4xZ0G
	 CESR4jJVWgFzQkiALcAJfUS8cNtckhqunVkHN5aq3dmYZfQYqQCYczNQntXrq6OfV368O
	 xvw+ap2FUAmyWjZeMSV5Nm5Cah7oh+LOHP0yLhG6QkTRpAolO6wY6+cbbwxH2wlk182Ib
	 U8B6YkTBIm4joOA/XjxwjT61OisZJtHJEayGDZUhAiEXkEGAri7Cd+xf66xE/4bnh7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWGdyQWj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556E4606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWGdyQWj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD251F000E8
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592069;
	bh=tmfY7aAJPIy1GantaB4dfrTgw18INgWBf4H5R1Y1i44=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FWGdyQWjWGQ45qf9mDwy5ur/G97f+QAj/66Ze+guX1yRiOfbY8OaslZ63zcsZslAF
	 LE2cGtGZIfRBlffQg/RDtaZ1it6etr6g3FAeNSFX18ckO1TYJhKBLWLbkiwp5G49WQ
	 xo0Jqs+c4uFqT4m5tEudEwoSNpcPNspVqfS4+oig7fW0RYP1Wge4tEgGuDctKRcqP/
	 92/SKnT5lJMaKMud33t5mPP3JOeHhElPBv04Fsg+gJxRYmIyM9cRq60ZXgHuCpBVpt
	 82OyBmYysdCbhW6WEqmTngodIOd4kfBlxYGk25BXHIym97eILlUcHKFjOoZfS3OXw2
	 QNjmGJICCacYg==
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6df5e315bd1so1741483eaf.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:07:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHFFf44m9Yxti71gxXvgivNdguYoTVnmclW/ycNze+7L4g02beqRdBjsCa/bDaJZw3Ejpgt9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmma2X/nd3clGtWSJukvWXtONIVlypBrTG3z2fq7/RxP3jm8pq
	xGLdHAxh58gpddn7dwUB8rcqeMehgi34G7jknDcl2RhHlGkoggU6h+r3/wTfdwptdrn9siw0gjF
	8Af6fj6vrzRJxMWxbIZXMQZdUi5ETuyA=
X-Received: by 2002:a05:6820:8105:b0:723:bc03:53f7 with SMTP id
 006d021491bc7-72a2c17bf09mr1021011eaf.67.1797592068388; Fri, 18 Dec 2026
 03:07:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218024919.1313996-1-kuniyu@google.com>
In-Reply-To: <20261218024919.1313996-1-kuniyu@google.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Fri, 18 Dec 2026 12:07:36 +0100
X-Gmail-Original-Message-ID: <CAL4Wiio+gwG63vUCrv1gzQo9Kh=daf-UwAq5Kb+J0B4wh8XmPw@mail.gmail.com>
X-Gm-Features: Aa3M54qdc5zz9yxlgAHEFWtG-EKu3JBMYS5kxWJoVivXyx2x-W4D64Sf2FOMz-w
Message-ID: <CAL4Wiio+gwG63vUCrv1gzQo9Kh=daf-UwAq5Kb+J0B4wh8XmPw@mail.gmail.com>
Subject: Re: [PATCH v2 net-next 0/6] tcp: Sort listeners in lhash2 by score.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kalash Nainwal <kalash@nexthop.ai>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 18 d=C3=A9c. 2026 =C3=A0 03:49, Kuniyuki Iwashima <kuniyu@google.co=
m> a =C3=A9crit :
>
> It has been reported multiple times [0][1] that inet_lhash2_lookup()
> and inet6_lhash2_lookup() do not always select the best listener and
> the selection depends on listen() order.
>
> For example, if sk1 and sk2 below both enable SO_REUSEPORT and sk1
> calls listen() before sk2, sk2 is placed ahead of sk1 in the same
> lhash2 bucket:
>
>         addr            sk->sk_bound_dev_if
>   sk1 : 192.168.0.1:80                 eth1
>   sk2 : 192.168.0.1:80                    0
>
> Also, it has long been a problem that SO_REUSEPORT and
> SO_BINDTODEVICE / SO_BINDTOIFINDEX can be changed at any time
> even after bind() / listen() because such a change introduces
> inconsistent states.
>
> This series forbids such a change and then sorts listeners by
> score in lhash2.


Thanks for working on this.

  I applied the series on net-next (d3b2e59b37b1) and ran
  reuseport_priority under vng with selftests/net config + debug.config
  (KASAN, PROVE_LOCKING, PROVE_RCU): 18/18 pass, nothing in dmesg.
  With only the inet_hash() change of patch 5 reverted, 14 of the 18
  tests fail, so the test does cover the sorting.

  A few comments, none of them blocking.

Patch 2 (Forbid SO_REUSEPORT after listen() or with reuseport group)

  setsockopt(SO_REUSEPORT, 1) after listen() used to succeed, even if it
  was useless. It now returns -EBUSY, and an application doing this by
  mistake and treating the error as fatal would break. The same goes for
  a sock_ops program setting it from BPF_SOCK_OPS_TCP_LISTEN_CB.

  I think we can take the risk, but please spell it out in the changelog
  so that a bisection lands on something explicit.

Patch 4 (Define priority for reuseport attributes)

  Is REUSEPORT_SCORE_CPU still useful ?

  For a reuseport group we return on the first match, and
  reuseport_select_sock() deals with sk_incoming_cpu itself. Two
  non-reuseport listeners with otherwise identical attributes can not
  coexist because of the bind() conflict.

  If I am not missing a case, the bit could be removed in a follow-up.

  Nit: REUSEPORT_SCORE_* is also used for non-reuseport listeners, the
  name is a bit misleading.

Patch 5 (Sort reuseport groups in lhash2)

  One order dependency seems to remain: a group bound to a VRF master
  and a group bound to one of its slaves both match in
  inet_sk_bound_dev_eq() (dif and sdif) and get the same
  REUSEPORT_SCORE_IFINDEX. The last one to listen() wins.

  This is not a regression, but should the changelog mention it, or
  should the slave binding get a higher score ?

Nit: sock_set_flag(sk, SOCK_RCU_FREE) is now duplicated in both branches
    of inet_hash(), it could stay before the if ().

Patch 6 (selftest)

Could you add coverage for the new -EBUSY cases of patches 2 and 3
  (SO_REUSEPORT flip and SO_BINDTODEVICE/SO_BINDTOIFINDEX change on a
  listener, plus the same-value case still returning 0), and for a
  bucket mixing non-reuseport and reuseport listeners ?

Thanks.

>
> Link: https://lore.kernel.org/netdev/20250227123137.138778-1-dongml2@chin=
atelecom.cn/ #[0]
> Link: https://lore.kernel.org/netdev/20261120-tcp-l3mdev-exempt-ports-v1-=
0-ccc2a3a6cd09@nexthop.ai/ #[1]
>
>
> Changes:
>   v2:
>     * Patch 1: Limit change to after listen() instead of bind()
>     * Patch 2: Limit flipping only after listen() instead of bind()
>     * Patch 3: Mention sk_dst_reset() is skipped if ifindex is the same o=
ne
>                for other protocols
>     * Patch 4: Describe listener selection change
>     * Patch 5: Check !reuse instead of sk->sk_reuseport in
>                inet_reuseport_hash_sock()
>     * Patch 6: Update copyright s/2025/2026/
>
>   v1: https://lore.kernel.org/netdev/20261216072809.1914227-1-kuniyu@goog=
le.com/
>
>
> Kuniyuki Iwashima (6):
>   selftest: bpf: Don't flip SO_REUSEPORT for listener.
>   tcp: Forbid SO_REUSEPORT after listen() or with reuseport group.
>   tcp: Forbid SO_BINDTODEVICE and SO_BINDTOIFINDEX for SO_REUSEPORT
>     listener.
>   tcp: Define priority for reuseport attributes.
>   tcp: Sort reuseport groups in lhash2.
>   selftest: tcp: Add test for reuseport score.
>
>  include/linux/rculist_nulls.h                 |  21 +
>  include/net/sock.h                            |   6 +
>  include/net/sock_reuseport.h                  |  11 +-
>  net/core/sock.c                               |  11 +
>  net/core/sock_reuseport.c                     |  18 +
>  net/ipv4/inet_hashtables.c                    |  77 +++-
>  net/ipv6/inet6_hashtables.c                   |  37 +-
>  .../selftests/bpf/progs/setget_sockopt.c      |   3 +
>  tools/testing/selftests/net/.gitignore        |   1 +
>  tools/testing/selftests/net/Makefile          |   1 +
>  .../selftests/net/reuseport_priority.c        | 404 ++++++++++++++++++
>  11 files changed, 555 insertions(+), 35 deletions(-)
>  create mode 100644 tools/testing/selftests/net/reuseport_priority.c
>
> --
> 2.98.0.rc1.299.g237ac43ce3-goog
>
