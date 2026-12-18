Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590837;
	b=o4FuNjeSFf7fNg0XfFq1rPgUE+eGgCNXw0QtLXlE+AByCyFEr956gVmxD3wPyf/r1ENi
	 BczUNl7R/O/X2g3sEYP4nfgSODpFE4+2dMbY4R4gVmCVH4+JIlXD3o20LXomljjQZ3klV
	 Vp8MaO9+llmdfT1S4rq+xcGipBXhFkI9XL2xg9GRRtkjjG4c40oJcKp6Mx7o7EGXA6wAA
	 GP2Go8pLYVyrSFGxNnQ43o4BE4bCDW4kEJVuOXZIPeRx6Jjx43pQ+TQZe7P5OWtWjNJQC
	 lmZ6oxLmGvFefDvqBDFB1TJ3jAE9mKJtOFRxRBoAFaenT5wsX4WIKzgCXGYrBRAGHQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590837;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Lm63ySo6w2QRCjwjWoYcL612fGtdwaIhEeLMqPpM8jE=;
	b=vkHHYODnOVv1ickOVBVs/K3m+TMs6YqtayY7NTMAUtRuahHQiXqIsJh7vxBs8mZxjQrO
	 sUzXSNFZapbgRLQC5DwTrEP885GVtGfG6mm7XiwcQb1P1MiKsmDgnbNLUb/vo04r4IW/s
	 UvMb45yg9RaqtKwjIPuhg+q4dVVLymTA670Zhb/LukwOlOBYkppUlEX0m6Bp5/tOozaDk
	 KDoGUX5ISlbvqN3m/QzWFhkYRJYk1J8uF+fpStzhOh83zCptVZISLsuoWImiN/ODUoloR
	 lNvFALjrPBfo5QEpKZXujKLlR65SALVkVWY1U85vQ3r5BNF6gGb19fJb0xx9u4iBtrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lz/Oi8F1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C29606A337
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lz/Oi8F1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339A91F008B4;
	Fri, 18 Dec 2026 10:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590836;
	bh=Lm63ySo6w2QRCjwjWoYcL612fGtdwaIhEeLMqPpM8jE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Lz/Oi8F1qqdwd1ZBIT6ZAbCJxr5yN0b9pNHiCqMaR0rvTD/EmOomkmGMm8EfnI5AN
	 t5NRhVQxJAzoHcRpZGVfONvMZyRZVT8hLgcM1I7trLa4bI/jaV++xw7TdqalxHUYWt
	 LRoAllYtyAU77RSZn39vVjFmwByya7vyw0vByZr00la1gYjH9ywQQMo65UEHIpJpH3
	 SBrspnTuB+8stqYUUy9XXSvKfdenGsejvwOoYdnxhpxrUyWzrFrMcDbRII9xXvwiyO
	 JJ5AsgBUnSVQyUaOLI/qoMhZbtf2BtGJ6awkNahD6glxXEAO3mSlMtuXaU4j7qUADO
	 UJFxEdtXDfmhw==
Subject: Re: [PATCH net 2/2] ipv6: fix nexthop race in
 ip6_route_info_create_nh() prefsrc check
From: netdev-bot+sashiko@kernel.org
To: edumazet@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, dsahern@kernel.org, idosch@nvidia.com, horms@kernel.org,
 netdev@vger.kernel.org, kuniyu@google.com
Date: Fri, 18 Dec 2026 10:47:15 +0000
Message-ID: <179759083572.3147.12933387569820490085@kernel.org>
In-Reply-To: <20261216194412.603152-3-edumazet@kernel.org>
References: <20261216194412.603152-3-edumazet@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch adds a new failure path to ip6_route_info_create_nh()
  (net/ipv6/route.c) and reports it with the wrong error message.

--

ipv6: fix nexthop race in ip6_route_info_create_nh() prefsrc check

This patch moves the nexthop_fib6_nh() lookup and the ipv6_chk_addr()
call for RTA_PREFSRC into a single rcu_read_lock() section in
ip6_route_info_create_nh(). It also handles a NULL fib6_nh, which can
show up when the nexthop is concurrently replaced by one that IPv6
cannot use now that IPv6 route additions no longer hold RTNL.

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 824f73ef45253..9e51424224a5a 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c

[ ... ]

> @@ -3930,9 +3926,20 @@ static int ip6_route_info_create_nh(struct fib6_info *rt,
>  	}
>  
>  	if (!ipv6_addr_any(&cfg->fc_prefsrc)) {
> -		struct net_device *dev = fib6_nh->fib_nh_dev;
> +		struct fib6_nh *fib6_nh;
> +		bool ok;
> +
> +		/* Without RTNL, the nexthop can be replaced at any time:
> +		 * nexthop_fib6_nh() may return NULL, and the old nh_info
> +		 * is freed after an RCU grace period.
> +		 */
> +		rcu_read_lock();
> +		fib6_nh = rt->nh ? nexthop_fib6_nh(rt->nh) : rt->fib6_nh;
> +		ok = fib6_nh &&
> +		     ipv6_chk_addr(net, &cfg->fc_prefsrc, fib6_nh->fib_nh_dev, 0);
> +		rcu_read_unlock();
>  
> -		if (!ipv6_chk_addr(net, &cfg->fc_prefsrc, dev, 0)) {
> +		if (!ok) {
>  			NL_SET_ERR_MSG(extack, "Invalid source address");

[Severity: Low]
Should the NULL fib6_nh case get its own extack message here?

With RTA_NH_ID set, nexthop_fib6_nh() returns NULL if the nexthop was
replaced between fib6_check_nexthop() and this check by one IPv6 cannot
use, for example an IPv4 nexthop or a group whose first member is not
IPv6. That case is now folded into ok, so userspace sees "Invalid
source address", even when RTA_PREFSRC is valid for the nexthop it
configured.

When the same race is caught by another check, the message names the
actual cause. fib6_check_nexthop() in net/ipv4/nexthop.c reports:

    "IPv6 routes can not use an IPv4 nexthop"

and the v6_blocked check in fib6_add_rt2node_nh() in
net/ipv6/ip6_fib.c reports:

    NL_SET_ERR_MSG(extack, "Nexthop is being replaced by one IPv6 routes can not use");

So the error text for one race depends on which check catches it.
-EINVAL is still the right result. Could the !fib6_nh case set a
nexthop-specific message instead?

>  			err = -EINVAL;
>  			goto out_release;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216194412.603152-1-edumazet%40kernel.org
