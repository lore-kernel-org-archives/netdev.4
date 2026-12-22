Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897631;
	b=qbu0kwAWo0/lcHI/XX5wGQ9tsVpY87TGNY5Hwiy1NPpwMSgnOm+PGtxedUdbQxEaKXYY
	 wSXfZbr8wVJHWwSn9VHT8IrFKKHgYi3HnoXQupDCgVJEYEWMhMqjvfPTFEDY6CkgAIzya
	 eB0KgPuoekwjI1xRofSaHiytAUTXzv9XYes+2trfYmVuDYieNW4eLUF2pRzwI1o3AwJhO
	 4klzW67iNn1QgQ4ahNUzoyET/RhYrNvRjCyxS3LrQhsS/qPLX0Bg7fskGMb6KCnDJL4Jl
	 E9U3y7XW8azDya1r7t4aA2xIRtBr75yJ8fuf1sWFUJ2UmxeWHVFNonJKSn5pce/rVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897631;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ikn8B/j4dK/xNOY5sPtae5OeJVlkDe23k4ygMkx2YNo=;
	b=V/s5AY8zzQCy+cItjiAaBbyQakBQN/tox6+yM1JctcsIX6cd1EadZVWAPIlENVzJDjIg
	 06xYXeVRXQgpHK3y1vvihLAta/PH+pPsUwunJBKNpxX9y7vYcr8EXd+gVI+r9U1jZof+Z
	 ZeVTiiRPXNDbFcTiySjLL3aIXCdXpSLfFoqKzscVrQTQUmkEibmjTSyr1zQ/dJsgj6wcC
	 xkSdAHC22YajgnWFzsmpdVfUfIwBrc3ajIJ25LZyEcWcniQnKrEMJgqzGlkhcZHxaJANn
	 DHnxrAv6dZ9Hd5XBpdMj8fmLawji4Morfcnb1/01QE77S4GSsK8tqdlpXwzmoEjuUkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGJhiSkC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB75606A68C
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGJhiSkC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F7331F000DA;
	Tue, 22 Dec 2026 00:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897631;
	bh=ikn8B/j4dK/xNOY5sPtae5OeJVlkDe23k4ygMkx2YNo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jGJhiSkC0vcr8MYq8Yn20ake2FjNZYgD4b9IKHuxlagCp+Z7X2baWKlT4qPm5AvnW
	 xYUXhd5WH1Zq3kZOaVgTBEBmvmFYsVnIQU7TXYhtlSq3cUSvvc1LkYo+AIuBfGtsXT
	 HR0QocfgtA58FdEfT3FmzfBhPLfm1O6sv4q9CYHHfnbkZko4hZ0BWY/4AwldfEpTUW
	 Dmb26BDycNQ3j837a7GBTv1/OdphHMKHYyAheu4WpkvVEBYv4QLGyLctorN9L7G1sx
	 ni5Sa61qMeRX0MtZ4+jmSmzaPgd1rzTbDDJ9Uiz/d4YT7UY3Dq1tZ8+/AkBnkrYtCJ
	 DZB8iBJ1vV2Xw==
Subject:
 Re: [PATCH net v2 2/2] nexthop: fix NULL deref during IPv6 nexthop replace
From: netdev-bot+sashiko@kernel.org
To: jiayuan.chen@linux.dev
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, kuniyu@google.com
Date: Tue, 22 Dec 2026 00:00:30 +0000
Message-ID: <179789763015.3133.7315477285536405280@kernel.org>
In-Reply-To: <20261220010018.162455-2-jiayuan.chen@linux.dev>
References: <20261220010018.162455-2-jiayuan.chen@linux.dev>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] nexthop: premature and redundant synchronize_net() in
  replace_nexthop()
- [Low] The new guard in replace_nexthop() (net/ipv4/nexthop.c:2624-2625)
  calls fib6_check_nexthop(old, NULL, NULL) and fib6_check_nexthop(new,…

--

nexthop: fix NULL deref during IPv6 nexthop replace

This commit adds a synchronize_net() call to replace_nexthop(). It runs
when the old nexthop can be used by IPv6 and the new one cannot. This
waits for an in-flight IPv6 route delete that has already unlinked the
route from f6i_list but still reads the nexthop for the delete
notification.

> diff --git a/net/ipv4/nexthop.c b/net/ipv4/nexthop.c
> index 42e55b5a755ee..829f5b4f7951f 100644
> --- a/net/ipv4/nexthop.c
> +++ b/net/ipv4/nexthop.c
> @@ -2617,6 +2617,14 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
>  			return err;
>  	}
>  
> +	/* An IPv6 route unlinked from f6i_list may still be in use, e.g. for
> +	 * the delete notification. Wait for it before 'old' can no longer be
> +	 * used by IPv6.
> +	 */
> +	if (!fib6_check_nexthop(old, NULL, NULL) &&
> +	    fib6_check_nexthop(new, NULL, NULL))
> +		synchronize_net();

[Severity: Medium]
Does this synchronize_net() run too early, and sometimes once too
often?

It runs before replace_nexthop_grp() and replace_nexthop_single() do
their own validation. Those functions can still reject a replace with
-EINVAL in several cases:

- old->is_group and new->is_group differ
- the group types differ
- the number of resilient buckets differs
- the FDB status changes while the nexthop is in a group

The replace notifiers can also veto it. In all of these cases 'old' is
left untouched, but the caller has already waited for a grace period.

That wait is not cheap here. rtm_new_nexthop() holds rtnl_net_lock(),
which takes rtnl_lock(), so synchronize_net() always picks
synchronize_rcu_expedited():

net/core/dev.c:synchronize_net() {
	might_sleep();
	if (from_cleanup_net() || rtnl_is_locked())
		synchronize_rcu_expedited();
	else
		synchronize_rcu();
}

So every rejected request of this kind sends IPIs to all CPUs while
holding RTNL. RTM_NEWNEXTHOP only needs CAP_NET_ADMIN in the netns. A
user inside a user namespace can therefore repeat an invalid replace in
a loop and cause host-wide expedited grace periods and RTNL contention.
One example is replacing an IPv6 nexthop with a group that has an IPv4
member.

For groups, replace_nexthop_grp() already waits after it publishes the
new group:

net/ipv4/nexthop.c:replace_nexthop_grp() {
    ...
	rcu_assign_pointer(old->nh_grp, newg);

	/* Make sure concurrent readers are not using 'oldg' anymore. */
	synchronize_net();
    ...
}

So replacing an IPv6-only group with one that has an IPv4 or fdb member
now waits twice under RTNL.

For a single nexthop, replace_nexthop_single() used to swap
old->nh_info with rcu_assign_pointer() and free the old info through
call_rcu(). There was no synchronous wait at all. Now every IPv6 to
IPv4 or fdb replace blocks on an expedited grace period, even if 'old'
was never used by an IPv6 route. Batched replaces pay this once per
nexthop.

Could the wait be moved into replace_nexthop_single() and
replace_nexthop_grp()? It could go after the checks and notifiers, just
before the new nh_info or nh_grp is published. For groups, is there a
way to avoid two back-to-back grace periods on the same replace?

[Severity: Low]
Will this emit false netlink_extack trace events on replaces that
succeed?

fib6_check_nexthop() reports its failures through NL_SET_ERR_MSG():

net/ipv4/nexthop.c:fib6_check_nexthop() {
    ...
	if (is_fdb_nh) {
		NL_SET_ERR_MSG(extack, "Route cannot point to a fdb nexthop");
		return -EINVAL;
	}
    ...
no_v4_nh:
	NL_SET_ERR_MSG(extack, "IPv6 routes can not use an IPv4 nexthop");
	return -EINVAL;
}

NL_SET_ERR_MSG() calls the tracepoint before it checks for a NULL extack:

include/linux/netlink.h:
#define NL_SET_ERR_MSG(extack, msg) do {		\
	...
	do_trace_netlink_extack(__msg);			\
							\
	if (__extack)					\
		__extack->_msg = __msg;			\
} while (0)

The first call fails whenever 'old' is IPv4. The second call fails
whenever a replace goes from IPv6 to IPv4 or to an fdb nexthop. In both
cases the replace can still succeed, yet anyone tracing
netlink:netlink_extack sees "IPv6 routes can not use an IPv4 nexthop"
or "Route cannot point to a fdb nexthop".

Before this patch, fib6_check_nexthop() was only reached through
fib6_check_nh_list() when old->f6i_list was non-empty. So plain IPv4
nexthop replaces never hit this tracepoint.

Would it be better to test nhi->family, nhg->has_v4 and fdb_nh
directly, or to use a helper that does not go through
NL_SET_ERR_MSG(), so these false error events are avoided?

> +
>  	if (old->is_group)
>  		err = replace_nexthop_grp(net, old, new, cfg, extack);
>  	else

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220010018.162455-1-jiayuan.chen%40linux.dev
