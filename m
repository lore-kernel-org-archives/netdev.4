Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952992;
	b=RmQd6utTsxRcc6KF1AEoVbrpEB4M6pGU+eyRqY34JKJQZbCWb165QDwgjP7QSoMaPQ4S
	 wjhOC7/grHhKqAya6owY1cg05xzxsnNlDU9e+UScEcRzcRLoWSZVLZCqxXWAut5G6xczO
	 iKGzreEEWZf9QFe13FtNCviEaxir8VDwddfLgNF0yHoVlHm3tkbeAAlFtm/YjArp53w/a
	 uz/qkK4Y5bkGqreiJQgslhohb7QzVMJ5bc33hQ5UGTu4hQQ46VRYQcORY/4t4wrLj3iwU
	 h6a0Q38Ti5FWwfTFL8ebHVLJNAWfQg38YQJCvZ0LKSpM1/QcuZlzPX9bLrolSsFXPVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952992;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=urGr6Kfiw+Wi1iChNHLvmmnS3As91ydZogW8sL6SQQo=;
	b=HZqwRwMiKndgpDmpcg15FoF0ajALhRtDzDDjdV0tv9FqpCzDPREGbkc9ZMtQWL44wElz
	 bSlrjQvexwCMAsLBi0vSYfYN/yOABVaUPsSvz3FZIuHtXUWauqnR6GPdCRCnJm87srTtI
	 U1TFTLScN8m5TUey/FIQKqG8EuHjGku0vhhgrlxkfs3R+EQOjl0RVkfGV4Gs1VZ873zxX
	 8TYRL6izpEIUqssODzRIWnf2coaSIimsf9sDZhrK7AIm6a3rvMGcbM6tNkuPWIJO9rthW
	 xAt4ZEXHf7PhT7t8QLuMwTzHc9fVnvj4bTbHsd2rZ7YKB4qLPNj1Y1shegafKzdHI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaREHZgy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CB8606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaREHZgy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A07E1F0093B;
	Fri, 11 Dec 2026 01:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796952992;
	bh=urGr6Kfiw+Wi1iChNHLvmmnS3As91ydZogW8sL6SQQo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AaREHZgyukgFU2Ig5PaBhYqbC5aIlEFZbz3LYbDd6aDpavJ/nOgkclR4Ilzt5/I7t
	 E1CEz2i5WbrP6p6nUrrGzXX/Kc9m1HFmjksu7jtGgKPIRVKYU60wwt6IR1pAXYfxpC
	 qhmYjZJwAXmYqobMHNSsOQGx4t4jPdfGinfRjpJm6RWEb2d+P3c7v6Ue0sG+IL2I3n
	 oHiL7HACMn1P5EapNoKFL6AK0HBbXnGZydj5NMfVvl4s0jPG2SoqhPqz3Ig6McTFst
	 nL9stzShmkA2imFdfLfnsfUMHGK3Kb2NqoYm+/zVnV+avqI4fZ5PepUatxd2KQFwmw
	 CAX1CPJsN+0YQ==
Subject: Re: [PATCH net] net: mctp: propagate local route creation errors
From: netdev-bot+sashiko@kernel.org
To: rlaguswns901@gmail.com
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Fri, 11 Dec 2026 01:36:31 +0000
Message-ID: <179695299108.3148.2984185692272088350@kernel.org>
In-Reply-To: <20261210010713.56011-1-rlaguswns901@gmail.com>
References: <20261210010713.56011-1-rlaguswns901@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch makes mctp_rtm_newaddr() (net/mctp/device.c) return
  errors from mctp_route_add_local(), but it still counts -EEXIST as…
- [Medium] mctp: local route published before device address in
  mctp_rtm_newaddr()

--

net: mctp: propagate local route creation errors

This commit moves the mctp_route_add_local() call in mctp_rtm_newaddr()
so it runs before the new address is published. Errors other than
-EEXIST are now returned to the caller. Before this, a route allocation
failure still left the address in place with a success return.

> diff --git a/net/mctp/device.c b/net/mctp/device.c
> index 9f76ff092559a..c55ba5a3ee7b5 100644
> --- a/net/mctp/device.c
> +++ b/net/mctp/device.c
> @@ -229,6 +229,12 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	memcpy(tmp_addrs, mdev->addrs, mdev->num_addrs);
>  	tmp_addrs[mdev->num_addrs] = addr->s_addr;
>  
> +	rc = mctp_route_add_local(mdev, addr->s_addr);
> +	if (rc && rc != -EEXIST) {
> +		kfree(tmp_addrs);
> +		return rc;
> +	}
> +

[Severity: Medium]
Moving the route creation ahead of the addrs update seems to open a
window where the new RTN_LOCAL route is visible but the device has no
address yet. Is that intended?

mctp_route_add_local() calls mctp_route_add(), which runs list_add_rcu()
on net->mctp.routes straight away. Lockless readers can see the route
from that point on. mdev->num_addrs and mdev->addrs are only updated
later, under mdev->addrs_lock.

Before this patch the order was the other way round, so any reader that
found the local route also found the backing address.

When this is the first EID on the device (mdev->num_addrs == 0), a
concurrent mctp_sendmsg() to that EID can race with it, since it does
not hold RTNL:

mctp_sendmsg()
  mctp_route_lookup()
    matches the new RTN_LOCAL route
    mctp_dev_saddr(rt->dev) sees num_addrs == 0, returns MCTP_ADDR_NULL
    depth == 0, so the NULL saddr is not rejected
    mctp_dst_from_route() sets dst->saddr = 0
  mctp_local_output()
    mctp_alloc_local_tag(..., dst->saddr, ...) -> key->local_addr = 0
    hdr->src = 0
    mctp_dst_input()

The looped-back message then carries source EID 0, which causes three
problems:

- Sockets bound to a specific peer will not match it in
  mctp_lookup_bind_details().
- A wildcard listener sees a source of 0 and cannot reply to it.
- A reply sent to the real EID fails mctp_key_match() against
  key->local_addr == 0, so the tag key lingers until the expiry timer
  fires.

The window is narrow and needs CAP_NET_ADMIN plus a concurrent sender.
Still, this ordering is new with this patch.

Could the route be allocated up front, so -ENOMEM can still be returned
before anything is published, and only linked into net->mctp.routes
after the address has been added under mdev->addrs_lock? That would
likely mean splitting mctp_route_add_local() into separate alloc and
insert steps. A failure at insert time would then need to unwind the
address again. How would you prefer to handle that?

[Severity: Medium]
Is it safe to count -EEXIST as success here? It seems to assume that
-EEXIST means a usable local route for this EID already exists.

mctp_route_add() returns -EEXIST whenever mctp_rt_compare_exact() finds
a match. That comparison ignores rt->type and rt->dev:

net/mctp/route.c:mctp_rt_compare_exact() {
	...
	return mctp_route_netid(rt1) == mctp_route_netid(rt2) &&
		rt1->min == rt2->min &&
		rt1->max == rt2->max;
}

The memchr() check earlier in mctp_rtm_newaddr() already rejects
addresses that this mdev has. So when -EEXIST shows up here, the
matching route belongs to something else.

Take an admin who has added an RTN_UNICAST route for exactly EID X with
RTM_NEWROUTE (dst X, dst_len 0). A later RTM_NEWADDR for X on any device
in that net would go through this path:

mctp_rtm_newaddr()
  mctp_route_add_local()
    mctp_route_add()
      mctp_rt_compare_exact() matches the unicast route
      return -EEXIST

X is then added to mdev->addrs and the call returns 0, but no RTN_LOCAL
route is created. Would packets to the host's own EID then resolve to
the unicast route and get forwarded out a link instead of delivered
locally? That looks like the case the commit message describes:

  "RTM_NEWADDR can report success and leave an EID without a local
  route"

A second case involves two devices, A and B, in the same net. A already
has X and owns the local route for it. RTM_NEWADDR for X on B passes the
per-device memchr() check, gets -EEXIST and adds X to B with no local
route of its own.

A later RTM_DELADDR for X on B calls mctp_route_remove_local(). That
match does not check rt->dev:

net/mctp/route.c:mctp_route_remove() {
	...
		if (mctp_route_netid(rt) == netid &&
		    rt->min == daddr_start && rt->max == daddr_end &&
		    rt->type == type) {
			list_del_rcu(&rt->list);
			...
			mctp_route_release(rt);
	...
}

Can this free A's local route while A still lists X in its addrs?
Incoming packets to X on A would then fail the route lookup in
mctp_pkttype_receive() and be dropped. A later RTM_DELADDR on A would
get -ENOENT, which mctp_rtm_deladdr() ignores.

Would it make sense to fail RTM_NEWADDR when the colliding route is not
an RTN_LOCAL route for this mdev, rather than accepting every -EEXIST?
Route removal may also need to check ownership.

>  	/* Lock to write */
>  	spin_lock_irqsave(&mdev->addrs_lock, flags);
>  	mdev->num_addrs++;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210010713.56011-1-rlaguswns901%40gmail.com
