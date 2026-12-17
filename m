Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495742;
	b=nDEwPMXm3aYo1xYZR5QBUyrM/9YdkCAU1991ura2sxARQn9NYcV7bALCFrQ7zLf30XOJ
	 ByYgbHyVAv3NS8vTmfqp67A7D5R2LFS42PG5UQmQ4iF0oPrZYsSyg3s2UJS9Z2X4uIza9
	 EOh8DhOJcIl9bj7a8Yt5KeW2+lpmedi6TUKllVdq8o1OEUZ64R8pLPg+KLYspv8MeuAhA
	 4sitGnsllTIQIAQ9ziC2NE2MtXY/CjLS3Y8tLXhWJj2wBryaA4av7f2DDXRgyaHGIUm5v
	 skjEGs1UoU5eCF6AUIrx5cS9un/kXtEoltlRjM8M/oYVP8+8A+zLjTdVFoWcJ/qAgJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495742;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=unLDdkb0vFTbUBmxa69LTtehJfNBrflpTYTF8dCN53s=;
	b=Qf5PfWrU06H6+xMKigT95PnCEKx5GomKVo6xxl1I6PO0PnwDsoHLKK0EpJTo52PB40Jc
	 +RkcR02eev40zOMcOojhtxSglTcPF5z1Qi1dtbg27zIg9yy73TTpSE15mTICtbro/bWO4
	 8DleBTUTVPmLwQb/rlK6kWssdHVSfV2y/6usTmpWn/uHNDVVGtFypaRD/8aWsSrwVIgCJ
	 Fc0CUr/nS3CqL9CAu0Ic4xW+uo8ncMFuYxdd3/7pXYxM4TZ9ztXXe2wJW/mciBT3QB7WW
	 hFEZhXMYHntRlyfAE0i89o9ZVadUhzJwRiIcx3LRjLASwEi3tf7Izyzv7guxCqT7pgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVGVOnqX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADC7606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVGVOnqX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 482CC1F01567
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797495742;
	bh=unLDdkb0vFTbUBmxa69LTtehJfNBrflpTYTF8dCN53s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SVGVOnqXMFkqiyPReWWIO5SAdtIrkQRjtABhNAVVPGI6Idv2iJ5jF+kw8kh0ZAgAW
	 We8TGQrs9f6DTV4LR3iLCnPJMXt3L2d8dF50bwETkahMFXosCMgtS/oINdlVqos3yR
	 X6ogpBbm361CDhIGpOhqjg+7yWARM88PESYSjmOjDMuIXsrekVR8lEeXG3MOnKaI+L
	 la0osPI4YP2kpoosEFfratPfML+vd2ZP/Vu7CBUwpBwJDGnYbkW+p0Z+T3l1/xFQh5
	 3HifL5kckmz6+2PX8o2UUSjG2pU0Vx6x8piTQjopQ/VDucux13oA8LqlZepq4JK/9R
	 Uc6hwVDdILGdw==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso273643e87.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:22:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFuquhRdUEfA1wxqFW4pwufHOnOd19z3PKls4kjR3wSuyoOdljwmY7TRuMw1xb/pz0mHIHvMuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrdoTCAW/6fTq1Z5NPYHs1nuxR13fKOJ+JZ/JnGCI2OokwQnbE
	Xojq0MnDMURxDfLtXObtgvcGODK3VfGRymYPzf+mtxEF02Nq9a/udVTSmFBC5ya9Mlizgivmq1H
	2n7++zzEo0ahJaOEGm9WMMBcXsudUJH8=
X-Received: by 2002:a05:6512:b9b:b0:5bf:b93d:a85b with SMTP id
 2adb3069b0e04-5c55ae8dfe2mr319870e87.25.1797495741073; Thu, 17 Dec 2026
 00:22:21 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216194412.603152-1-edumazet@kernel.org> <20261217081216.GA2361615@shredder>
In-Reply-To: <20261217081216.GA2361615@shredder>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 09:22:06 +0100
X-Gmail-Original-Message-ID: <CAL4Wiiqpe5ud2ZeOVbSzzG+FeKWDsvgEbPKGs=6n_ginnqofaw@mail.gmail.com>
X-Gm-Features: Aa3M54o6X6W6OBUK33sq_bl1lw-Ym-sqp28A0tgE_QvMX11USKMvxySVi5CX4iA
Message-ID: <CAL4Wiiqpe5ud2ZeOVbSzzG+FeKWDsvgEbPKGs=6n_ginnqofaw@mail.gmail.com>
Subject: Re: [PATCH net 0/2] ipv6: fix races between route add and nexthop replace
To: Ido Schimmel <idosch@nvidia.com>
Cc: jiayuan.chen@linux.dev, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, David Ahern <dsahern@kernel.org>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 17 d=C3=A9c. 2026 =C3=A0 09:12, Ido Schimmel <idosch@nvidia.com> a =
=C3=A9crit :
>
> + Jiayuan
>
> On Wed, Dec 16, 2026 at 08:44:10PM +0100, Eric Dumazet wrote:
> > Since IPv6 route additions no longer hold RTNL, a nexthop can be
> > replaced while an IPv6 route using it is being added. If the new
> > nexthop is IPv4, the route can end up linked to it, and the first
> > attempt to dump or notify the route dereferences a NULL fib6_nh.
> >
> > Patch 1 fixes the race between the nexthop checks and the route
> > insertion, as reported by Manas. The reproducer runs as an unprivileged
> > user in a new user and network namespace.
> >
> > Patch 2 fixes the RTA_PREFSRC validation in ip6_route_info_create_nh(),
> > which can also see a NULL fib6_nh, and used the fib6_nh after
> > rcu_read_unlock(). This one was found by an AI coding assistant while
> > working on the first issue, and was not triggered.
> >
> > Patch 2 relies on patch 1 to reject routes using a nexthop that
> > became unsuitable for IPv6.
> >
> > Eric Dumazet (2):
> >   nexthop: fix race between nexthop replace and IPv6 route add
> >   ipv6: fix nexthop race in ip6_route_info_create_nh() prefsrc check
> >
> >  include/net/nexthop.h |  3 ++-
> >  net/ipv4/nexthop.c    | 43 +++++++++++++++++++++++++++++++++----------
> >  net/ipv6/ip6_fib.c    | 24 ++++++++++++++++++++----
> >  net/ipv6/route.c      | 19 +++++++++++++------
> >  4 files changed, 68 insertions(+), 21 deletions(-)
>
> Eric, thanks for the fixes. There are already patches from Jiayuan for
> these problems (and also RTM_DELROUTE racing with RTM_NEWNEXTHOP):
>
> https://lore.kernel.org/netdev/20261215074219.196856-1-jiayuan.chen@linux=
.dev/
>
> My preference is to reinstate RTNL for IPv6 RTM_NEWROUTE when it carries
> a nexthop ID. Both IPv4 and the nexthop code run under RTNL, yet we keep
> making the nexthop code more complex for the sole benefit of IPv6:
>

Ah, sure, this works.

> https://lore.kernel.org/netdev/20261216163112.GA2149125@shredder/
>
> I tested [a] + [b] from my reply above against the reproducer from
> Manas. It crashes net/main within a second, but with [a] + [b] it
> completes all 30000 iterations without issues.

Thanks!
