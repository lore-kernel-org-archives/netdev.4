Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590836;
	b=j/fS2s/3YLwh1IwwRoQJ3skUPgJxrfTpntzBZV7bf/hhgyo8vHtrTBvTLK0yXHy7/Xi6
	 XJw6gDnQzVutYurCVun3/yRS/0Hq4VQFVtem/U5x55EAitdd89kUJHVX+bOh+TRh4GzBy
	 h/cJBckJNgilafT8S2XBBeQsHyRbXaIoXwSzOL6wb5WcbWD+KTJoQBagQJRYNFsssQBS2
	 UQ7fs/sKcRzLYJeDRcPAvtcjNrQUtYYPXWgVYZp5/ZHXx6oSVONnNriy/7J674vs33+xU
	 BTg2I4cQr+Bvae2CjgrUeLLuGrb2I8kGNdOBeRbwb5FHaPEXomfPHKvU/uljptsIbmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590836;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G/n9if9JH/3uBHHu8f1nqGrp9iv+P53XbL9IMFWGHKQ=;
	b=QYj9KrGNBPV0MCvTb8bos6FgHhP80OSv/5U6cLlXY5ZpGm35NlP3EUNdwohiLaRVFd14
	 IdOlVmYy24jGCqbw/2EQ93ljSfDUYVViFLb5Kar5r+JtffDypQk9fpQxMJEHExPRo+qKg
	 VYYiBhtCQUB8hlFTKJoq0avFNpCbbRz4IIRioSX0MQWQNl8FWi8jalsuHTvSni0mKjDxF
	 nDxw/e14JQIo4/e2A/1D9x9oHULizrYlhJ4cCEC8KYrynjADQL8EXc0nR9hi1W2tQaScO
	 ezrFXZYk8KwBbAeEavq17nmouosDVk5XCQqjm1HGGqesScNvwVdoqKAJBfRaLOsvLPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al+OmLb5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A17606A33C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=al+OmLb5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98531F000DD;
	Fri, 18 Dec 2026 10:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590835;
	bh=G/n9if9JH/3uBHHu8f1nqGrp9iv+P53XbL9IMFWGHKQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=al+OmLb5x/kaGzEZFZkMEdaFGvQRXthlFJU85OtFcsyDZi09kutzbUM6Ki63wqLVf
	 ROoWvJWulJD+mK5UOqG9aWD4bXOlVPck9UGqOgWz0NaN7/04GzykHm41lN9QWPPuzM
	 pJXxdXbNC94+HA4dnMLZVPcHWqys9w4cGYrpb8R3qSo5+jopoR+Z8OsH0jsBwjW8dQ
	 QUp48KaL015Z9wpOU3I5g0JtoGXCNY7ZCs8VMCTfEL3Xcv6PJu4JbPwvK/IkmwAnPq
	 lmW0guhKq1VuIDco4TaT2ZinAE/O4bAcrsS2vIJnD6k0AMRQ50/qP5WjjKnHHtKhyO
	 itfv+4i0fiOSg==
Subject: Re: [PATCH net 1/2] nexthop: fix race between nexthop replace and
 IPv6 route add
From: netdev-bot+sashiko@kernel.org
To: edumazet@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, dsahern@kernel.org, idosch@nvidia.com, horms@kernel.org,
 netdev@vger.kernel.org, kuniyu@google.com
Date: Fri, 18 Dec 2026 10:47:14 +0000
Message-ID: <179759083443.3147.6654530840482179250@kernel.org>
In-Reply-To: <20261216194412.603152-2-edumazet@kernel.org>
References: <20261216194412.603152-2-edumazet@kernel.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] nexthop: IPv4-to-IPv6 replace rollback races with
  fib6_add_rt2node_nh()
- [Low] fib6_check_nh_list() in net/ipv4/nexthop.c sets old->v6_blocked =
  true as soon as the new definition is unsuitable for IPv6 (v6_ok ==…

--

nexthop: fix race between nexthop replace and IPv6 route add

This commit fixes a race where an IPv6 route added without RTNL could be
linked to a nexthop while that nexthop is being replaced by one that IPv6
cannot use. fib6_check_nh_list() now sets a new nh->v6_blocked flag under
nh->lock when no IPv6 route uses the nexthop and the new definition is not
usable by IPv6. fib6_add_rt2node_nh() refuses to link routes to blocked
nexthops and checks the nexthop again under nh->lock.

> diff --git a/net/ipv4/nexthop.c b/net/ipv4/nexthop.c
> index 42e55b5a755ee..3297231dafe2c 100644
> --- a/net/ipv4/nexthop.c
> +++ b/net/ipv4/nexthop.c
> @@ -1603,24 +1603,38 @@ EXPORT_SYMBOL_GPL(fib6_check_nexthop);
>  static int fib6_check_nh_list(struct nexthop *old, struct nexthop *new,
>  			      struct netlink_ext_ack *extack)
>  {
> +	bool v6_ok = !fib6_check_nexthop(new, NULL, NULL);
>  	struct fib6_info *f6i;
>  	int err = 0;
>  
> -	if (list_empty(&old->f6i_list))
> -		return 0;
> -
>  	spin_lock_bh(&old->lock);
> +	if (list_empty(&old->f6i_list)) {
> +		/* IPv6 routes are added without RTNL. If @new can not
> +		 * be used by IPv6, prevent fib6_add() from linking a
> +		 * route to @old until replace_nexthop() completes.
> +		 */
> +		old->v6_blocked = !v6_ok;
> +		goto unlock;
> +	}

[Severity: High]
This only blocks @old when @new cannot be used by IPv6. Is the
opposite direction covered? That is, an IPv4 nexthop that is a group
member is replaced by an IPv6 one, and the replace is then rolled
back.

Take old as an AF_INET nexthop with an empty f6i_list that is used by
at least one group, and new as a plain AF_INET6 nexthop.
replace_nexthop_single() allows the family change, because it only
checks the FDB status. In this case v6_ok is true, so
old->v6_blocked stays false. The same is true for the group parents.

replace_nexthop_single() then publishes newi before it notifies the
groups:

	rcu_assign_pointer(old->nh_info, newi);
	rcu_assign_pointer(new->nh_info, oldi);

It then calls replace_nexthop_single_notify() for each entry of
old->grp_list. When nexthop notifiers are registered, these calls can
sleep and can fail. A failure can come from a driver veto (mlxsw,
netdevsim) or from -ENOMEM in nh_notifier_info_init().

Meanwhile, an RTNL-less RTM_NEWROUTE that uses old->id sees an
AF_INET6 nh_info in ip6_route_info_create_nh(). In
fib6_add_rt2node_nh() it finds dead and v6_blocked both false, and
fib6_check_nexthop() succeeds. The route is inserted into the FIB and
linked on old->f6i_list.

If a notifier then fails, err_notify does:

	rcu_assign_pointer(new->nh_info, newi);
	rcu_assign_pointer(old->nh_info, oldi);

old is now AF_INET again, but an IPv6 route is still attached to it.
Neither the rollback path nor the out: label in replace_nexthop()
looks at old->f6i_list again.

This appears to be the same state the patch is meant to prevent.
nexthop_fib6_nh() returns NULL for that route, so
rt6_fill_node_nexthop() and fib6_info_nh_dev() would dereference
NULL. nexthop_path_fib6_result() would also return the fib_nh as if
it were a fib6_nh.

Before 169fd62799e8, RTNL kept route adds out of this window.

Would it be enough to also set v6_blocked when the current definition
of @old cannot be used by IPv6? Then the flag would cover both the
commit and the rollback. An IPv6 route add on such a nexthop already
fails before the replace starts, so blocking it during the replace
should not change what user space sees.

The second patch in the series only changes net/ipv6/route.c, so the
rest of the series does not seem to address this either.

[Severity: Low]
The flag is set here, before replace_nexthop() has finished validating
the replace. If the replace is rejected later, can concurrent IPv6 route
adds still fail?

After fib6_check_nh_list(old, ...) returns, replace_nexthop() still runs
several checks that can reject the request:

  - the "Blackhole nexthop can not be a member of a group with more than
    one path" check
  - fib_check_nh_list() and fib6_check_nh_list() on the group parents
  - the "Can not replace a nexthop with a nexthop group" and FDB status
    checks in replace_nexthop_single()
  - the type and bucket checks in replace_nexthop_grp()
  - NEXTHOP_EVENT_REPLACE notifier vetoes, which can sleep

Until the out: label calls fib6_unblock_nh(), a concurrent RTM_NEWROUTE
that uses this nexthop, or a group containing it, would hit this check in
fib6_add_rt2node_nh():

	if (rt->nh->v6_blocked) {
		NL_SET_ERR_MSG(extack, "Nexthop is being replaced by one IPv6 routes can not use");
		err = -EINVAL;
		goto unlock;
	}

The route add then fails with -EINVAL. This happens even though the
replace is rejected and the nexthop stays valid for IPv6 the whole time.
When RTNL serialized these operations, that route add would have
succeeded.

The error is transient, and the out: path always clears the flag, so no
state is left inconsistent.

Could the flag be set only after the checks that do not involve
notifiers, to narrow the window? The notifier vetoes in
replace_nexthop_single() and replace_nexthop_grp() would still fall
inside it.

The later patch in this series, "ipv6: fix nexthop race in
ip6_route_info_create_nh() prefsrc check", only touches net/ipv6/route.c.
So this behaviour seems unchanged at the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216194412.603152-1-edumazet%40kernel.org
