Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879072;
	b=wlgLhcvuhhlAmhOUs7bQILxdxyeTv10Gb0CgUT+Fql6aiYxhQFdO1SASCGp0B5ATkJW8
	 fw/6i4H3KqS6npED6LiYjrlc8o+y1Eg4biisqJ6dkf5+0gngkSXh1SFSLmpENnt6bv+Fo
	 WVb8nAU+jDGGyjgsiuHWtX8TpU/OxpSSPZLJ0m/iBgO1FFrfk94Yd51Md3dSSHUeRw50p
	 uWS4gg4N0Y1IB5t8Iwi9bAb9g3rj6nKxElnE0W46RnnQBQT92IR4kWxD0Xheyu37GNGEn
	 jjJfWabtA7xh6VQLntEAOxh+Ay+D+htcSGuOxCJCNGiVFztMz9LyS+JS5vt8AyL5Hig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879072;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=v0mEVETxOfpvGQ6gGYxy9uDa/16F/5UA0tdupi2aXc4=;
	b=zFOKO9QweE/QpuwQu6TmtlFZsqImhGBh4m2YEF+XPdqTrA+SKC32PcVRs+X9lILQ4Th9
	 xtQrrLnp17GiyWCpbeCEtN5Ikgfp01lFbcrBu+jStEXe/OKFY2LyXUxvBe+0+CECrJYhD
	 7dxamGb0Tt5oHu4O/HGNmu20oRF7lbxy0/7NMf4qiJOdARsuu165pDmaNR8AQ65Dbujh7
	 c79SNeBis2KLeZ7/Bgpa/U/muUmXSRyeMrgG0T4nC4M7jZ/AbNBDgijQo6gqD7YaUqlyO
	 6NObsLJFF6CndNrlGoSnRRlMSj0XvsHr1BXbynkZkPwhcWbBGMokjHuqz1AWN0taxSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlstrxyJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70972608A218
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlstrxyJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762F31F000D9;
	Mon, 21 Dec 2026 18:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879072;
	bh=v0mEVETxOfpvGQ6gGYxy9uDa/16F/5UA0tdupi2aXc4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DlstrxyJv2kVAS2Sc6+SwHlZZt44i7QcXuHnczt5GP18ovjjhvzO5vtjdl0wsZdSv
	 x7EYVLJKIEqf7nItpJVM2BTI7HXmOgDEIG1J0/KMNrTCQlYnfjT7syKYTtmtX//ORN
	 6UUjV3D738e3PRZASLZ9ejgRq8exOQSvjPSlAf2sOUgbr6oksI237dF1bs4yd9tupU
	 OAi3qt2f6LXCAXhUvmkRG+7CRVxBm2yid4uDA37dOzoeDFddnyPimq0eYJ0G0vpCrK
	 O4BSbeE72E8DRRDUkyM05siZtJmit9/nskAUYjDdQ00MVIdtbjlqNLYuPeDI3srDM6
	 uBmzfooWJcz0Q==
Subject:
 Re: [PATCH net v4 3/4] ipv6: route: protect confirm_neigh device access
From: netdev-bot+sashiko@kernel.org
To: n0ps1edzz@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, idosch@nvidia.com, weiwan@google.com, kafai@fb.com,
 kuniyu@google.com, hangbin.liu@linux.dev
Date: Mon, 21 Dec 2026 18:51:11 +0000
Message-ID: <179787907106.3147.12392722014942207605@kernel.org>
In-Reply-To: <20261217174653.2155100-4-n0ps1edzz@gmail.com>
References: <20261217174653.2155100-4-n0ps1edzz@gmail.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 1 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] net: deferring priv_destructor() in netdev_run_todo()
  deadlocks stacked devices
- [High] net: missing post-synchronize_net() refcnt recheck triggers
  BUG_ON in netdev_run_todo()
- [Low] Retained only because requires_validation=true.

--

ipv6: route: protect confirm_neigh device access

This patch changes ip6_confirm_neigh() to load the device with
dst_dev_rcu() under rcu_read_lock(). It holds RCU across every use of
the device. The goal is to close a use-after-free that shows up when
route teardown races with device deletion.

Link: https://lore.kernel.org/netdev/20261123133000.1.n0ps1edzz@gmail.com/

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 824f73ef45253..8e1d155d78b4b 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -257,16 +257,20 @@ static struct neighbour *ip6_dst_neigh_lookup(const struct dst_entry *dst,
>  static void ip6_confirm_neigh(const struct dst_entry *dst, const void *daddr)
>  {
>  	const struct rt6_info *rt = dst_rt6_info(dst);
> -	struct net_device *dev = dst_dev(dst);
> +	struct net_device *dev;
>  
> +	rcu_read_lock();
> +	dev = dst_dev_rcu(dst);

[Severity: High]
The same netdev_run_todo() rework in the earlier patch also seems to
open a window for the paranoia BUG_ON() to fire.

The synchronize_net() waits for dst_dev_rcu() readers, but some of
those readers turn the pointer into a real reference before they
leave the read-side section:

net/ipv6/mcast.c:ip6_mc_find_dev() {
	...
	rcu_read_lock();
	rt = rt6_lookup(net, group, NULL, 0, NULL, 0);
	if (rt) {
		dev = dst_dev_rcu(&rt->dst);
		dev_hold(dev);
		ip6_rt_put(rt);
	}
	rcu_read_unlock();
	...
}

ipv6_sock_ac_join() does the same with netdev_hold(dev, &dev_tracker,
GFP_ATOMIC).

Consider this ordering:

CPU1: ip6_mc_find_dev() loads dev with dst_dev_rcu().
CPU2: dst_dev_put() or rt6_uncached_list_flush_dev() swaps in
      blackhole_netdev and drops the route's reference on dev.
CPU2: netdev_run_todo() sees refcount 1 in netdev_wait_allrefs_any(),
      moves dev to done and calls synchronize_net().
CPU1: dev_hold(dev), then rcu_read_unlock().
CPU2: synchronize_net() returns and
      BUG_ON(netdev_refcnt_read(dev) != 1) fires.

The grace period does wait for CPU1, but CPU1 leaves its read-side
section holding a reference that lives until dev_put() in
__ipv6_sock_mc_join(), so the refcount is 2 when it is checked. A full
grace period between the wait and the check makes this much easier to
hit. Both paths are reachable from setsockopt() calls
(IPV6_ADD_MEMBERSHIP with ifindex 0, or an anycast join), including
inside a user namespace, so this looks like a user-triggerable panic.

Should netdev_run_todo() recheck netdev_refcnt_read() after
synchronize_net() and move any device that picked up a new reference
back onto list, rather than going straight to the BUG_ON()? That
recheck would probably fit naturally with the batching suggested for
the stacked device deadlock.

[Severity: Critical]
This patch depends on the synchronize_net() that the earlier patch in
this series adds to netdev_run_todo() to wait for dst_dev_rcu()
readers like this one. That rework looks like it can deadlock when a
stacked device is unregistered in the same batch as its lower device.

After the rework, netdev_run_todo() moves each device that reaches a
refcount of 1 from list to done. Only after list is empty does it
call synchronize_net() and then run dev->priv_destructor() on the
entries in done.

VLAN and macvlan devices drop their reference on the lower device
from priv_destructor:

net/8021q/vlan_dev.c:vlan_dev_free() {
	netdev_put(vlan->real_dev, &vlan->dev_tracker);
}

drivers/net/macvlan.c:macvlan_dev_free() {
	netdev_put(vlan->lowerdev, &vlan->dev_tracker);
}

The references are taken in vlan_dev_init() and macvlan_init().

Suppose a VLAN on top of a dummy device is unregistered together with
it, either by ip link del on the dummy device or by
default_device_exit_batch() when the netns goes away. The VLAN
reaches refcount 1 and is parked on done without running
vlan_dev_free(). The dummy device is still held by the VLAN, so
netdev_wait_allrefs_any() waits on it forever and keeps printing the
unregister_netdevice waiting message with a usage count of 2.

In the netns case cleanup_net() hangs while holding
pernet_ops_rwsem, which blocks netns creation and teardown for the
whole host. With CONFIG_USER_NS, an unprivileged user can set this up
by stacking a VLAN or macvlan on a dummy or veth device in its own
netns and then exiting.

Could the ready devices be handled in batches instead? For example,
splice the devices that are at refcount 1 onto a local list, run
synchronize_net() for that batch, and finish destroying them,
including priv_destructor(), before going back to wait on whatever is
left on list. Or did you have another way in mind to keep
priv_destructor() ordered before the wait on the lower device?

[Severity: Low]
The .neigh_lookup callback sits in the same ip6_dst_ops table, just
above this function. At this commit it still loads the device without
RCU:

net/ipv6/route.c:ip6_dst_neigh_lookup() {
	const struct rt6_info *rt = dst_rt6_info(dst);

	return __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6addr_any),
				      dst_dev(dst), skb, daddr);
}

__ip6_dst_neigh_lookup() then passes that device to
__ipv6_neigh_lookup(dev, daddr) and ipv6_neigh_create(dev, daddr).

Suppose dst_dev_put() or rt6_uncached_list_flush_dev() swaps
dst->dev_rcu to blackhole_netdev and drops the old device reference.
Could the device then be freed while ip6_dst_neigh_lookup() is still
using it, the same way as in ip6_confirm_neigh()? Some callers, such as
irdma_addr_resolve_neigh_ipv6(), reach dst_neigh_lookup() from process
context without holding RCU.

The next patch in the series, "ipv6: route: protect neighbour lookup
device access", seems to convert ip6_dst_neigh_lookup() to the same
rcu_read_lock()/dst_dev_rcu() pattern. It carries the same Fixes: tag
and Cc: stable, so the series as a whole looks fine.
ipv4_neigh_lookup() already follows this pattern.

If this patch were backported alone, the sibling callback would stay
open. Could the commit message say that ip6_dst_neigh_lookup() is
handled in the follow-up patch, or could the two changes be merged into
one patch?

>  	daddr = choose_neigh_daddr(rt6_nexthop(rt, &in6addr_any), NULL, daddr);
>  	if (!daddr)
> -		return;
> +		goto out;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217174653.2155100-1-n0ps1edzz%40gmail.com
