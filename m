Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986774;
	b=qf/NdT2hfrfxnjk3ddC7RkUEZvV2qoRnMnTnY+qQooIgF6FdQnpkmdonUWNtdyNn0Wwf
	 8Joclgd3zMdTxvmds5WdeLg80aQjltg6rZr5S7vacpwHQpRJCrZ92GSb1tMPvFq9op6lu
	 HHL7qY0VX8y5rw759u56xgbFf67wJXUXFR5oYBzvJb2I1H0nbDRz4ljV+VgONIM8QNWbD
	 czMocG/BJV0TmaM8SaYAx2hZmcjOrbaXoI/EIMoOjg5szrFrUDOTRZrp2OezwldksjEd6
	 8Iu33qZVQxgTKWjosBu0X+PVZHYfGoMuT3nFcRjFm+U9bQKuYiS8bI4UtHmTGj7BmWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986774;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rXx3XuCpoz2QxodzeRV3UeDQpPsc7YELNhh/IvwceGk=;
	b=kLPecXTEHyKpEhTlzCBUZS5NRqc99qbNjc6ZWkOvbqE41yK/LHgPoibzDNgUvZih85B0
	 9wRBVvQJCKPHxnoGBPN6YdPJhXIBrlYw/ox4yqbbwDoAymdqRyDl9DiJ/sAzsKv14aMDR
	 m9FpL1paXFYuVBkuNw8JIhDFMcTyHOlk3QDAIkaaU7ZR6Jd8GSabt/qq7Kdp+QpjanMS0
	 ncLsQsqP5BIR6/hagqtzyWD8AQ+3/cRo7hwI/F+8hrlx4GaUmMrFXSpGBE3U5YJqzmVF7
	 7AP2wpISmFBm4zQNr02KNuFpOq/ZOyCM6mVpaKehYv5ZEF4BqIajdJZF5ihWiZxcO4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iyIlMh/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB92F606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyIlMh/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BF2C1F000DB;
	Wed, 23 Dec 2026 00:46:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986774;
	bh=rXx3XuCpoz2QxodzeRV3UeDQpPsc7YELNhh/IvwceGk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iyIlMh/q+Mx2lLhYDjM194ICTw+CV/Sagp4dpMv4eVL9GEKYA2bPZ6iww6EPZXWc9
	 ni/wF+ofd9Fj/VUnmPSkq5j4LaOjiLVRHLWpLrIjthBAmBF+ThSeOg695bnKGCrvLL
	 uxeC/EpOssk6wpCCp4bQlmXTTMVLB/WS4UT6El4+6X8KX8/xxthb03HUyALaBofny5
	 rhjHSjyrS5wvG2qMM+DlIZKPMT6su9VB9zfUXT9zNApgOAYn/ynfJos5aN9qYpXdHZ
	 wE2kaIXqxrIxzpEqXe6sOXBfxnW/VbRW8ols/YZO3zWi2QXcJu38OukwD134s6fagb
	 l5NbP/rZLpYSA==
Subject:
 Re: [PATCH net v5 1/4] net: core: wait for late dst device RCU readers
From: netdev-bot+sashiko@kernel.org
To: n0ps1edzz@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, dsahern@kernel.org,
 edumazet@kernel.org, hangbin.liu@linux.dev, idosch@nvidia.com,
 kuba@kernel.org, kuniyu@google.com, kafai@fb.com, pabeni@redhat.com,
 horms@kernel.org, weiwan@google.com, willemb@google.com
Date: Wed, 23 Dec 2026 00:46:13 +0000
Message-ID: <179798677314.179043.15826187016196641308@kernel.org>
In-Reply-To: <1797609006134.2d25b849f1ae.1.n0ps1edzz@gmail.com>
References: <1797609006134.2d25b849f1ae.1.n0ps1edzz@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] netdev_run_todo() (net/core/dev.c) can dereference an empty
  list.
- [High] The fix leaves a crash path for the readers it is meant to
  protect.
- [High] net: missing write barrier before __dev_put() breaks
  synchronize_net()
- [Medium] The patch makes every device unregistration wait for an extra
  RCU grace period, and the commit message does not mention the cost.
- [Low] The IPv6 call chain in the commit message is wrong.

--

net: core: wait for late dst device RCU readers

This patch changes netdev_run_todo() to collect the devices whose refcount
has reached one into a local group. It then waits for an RCU grace period
with synchronize_net() and frees that group before waiting for the next
one. The goal is to close a window where dst_dev_rcu() readers could still
see a device that is about to be freed.

Link: https://lore.kernel.org/netdev/179550368695.3135.12579094604954175182@kernel.org/
Link: https://lore.kernel.org/netdev/20261125190113.GA421469@shredder/

> The IPv6 path, for example, can queue a callback after
> the initial rcu_barrier() through:
>
>   rt6_uncached_list_flush_dev(NULL)
>     ip6_dst_ifdown()
>       fib6_info_release()
>         call_rcu_hurry(fib6_info_destroy_rcu)

[Severity: Low]
Is this call chain accurate? rt6_uncached_list_flush_dev() in
net/ipv6/route.c replaces dst.dev_rcu inline and calls fib6_info_release()
directly:

net/ipv6/route.c:rt6_uncached_list_flush_dev() {
	...
			if (release_fib) {
				from = unrcu_pointer(xchg(&rt->from, NULL));
				fib6_info_release(from);
			}
	...
}

ip6_dst_ifdown() is only reached as dst->ops->ifdown from dst_dev_put(), so
it is not part of this path. The conclusion still holds, because a
fib6_info_destroy_rcu callback can still be queued after the first
rcu_barrier().

The chain supports two of the Fixes: tags and a stable backport. Could the
ip6_dst_ifdown() step be dropped from it?

> diff --git a/net/core/dev.c b/net/core/dev.c
> index fc8b79d604ce5..88cca3728b53d 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c

[ ... ]

> @@ -12061,10 +12062,26 @@ void netdev_run_todo(void)
>  	}
>  
>  	cnt = 0;
> -	while (!list_empty(&list)) {
> +	while (!list_empty(&list) || !list_empty(&done)) {
>  		struct net *net;
>  
> -		dev = netdev_wait_allrefs_any(&list);
> +		if (list_empty(&done)) {
> +			dev = netdev_wait_allrefs_any(&list);
> +			list_for_each_entry_safe(dev, tmp, &list, todo_list)
> +				if (netdev_refcnt_read(dev) == 1)
> +					list_move_tail(&dev->todo_list, &done);

[Severity: High]
Does this grace period cover every reader on weakly ordered
architectures? The code treats refcnt == 1 as proof that dst->dev_rcu
has already been switched to blackhole_netdev. The writers do not
order those two stores.

dst_dev_put() in net/core/dst.c does:

	rcu_assign_pointer(dst->dev_rcu, blackhole_netdev);
	netdev_ref_replace(dev, blackhole_netdev, &dst->dev_tracker,
			   GFP_ATOMIC);

rt_flush_dev() and rt6_uncached_list_flush_dev() follow the same
pattern. rcu_assign_pointer() is a store-release. It orders earlier
accesses before the pointer store, but it does not order the pointer
store before later ones.

With CONFIG_PCPU_DEV_REFCNT=y, the SMP default, netdev_ref_replace()
ends in __dev_put() -> this_cpu_dec(). On arm64 that is a relaxed
per-CPU RMW with no barrier. netdev_refcnt_read() then sums the
per-CPU counters with plain loads. The !CONFIG_PCPU_DEV_REFCNT path
uses refcount_dec(), which provides release ordering, so the problem
looks specific to the per-CPU counter.

A possible sequence:

CPU 1 (writer)
  rcu_assign_pointer(dst->dev_rcu, blackhole_netdev)  <- store A
  __dev_put(dev)                                       <- store B

CPU 0 (netdev_run_todo)
  netdev_refcnt_read(dev) == 1    <- sees store B, not store A
  moves dev to @done
  synchronize_net()               <- grace period starts

CPU 2 (reader holding a dst reference, e.g. sk_dst_cache)
  rcu_read_lock()                 <- new section, after GP start
  dev = dst_dev_rcu(dst)          <- store A not visible yet,
                                     loads the old device

CPU 0
  synchronize_net() returns
  frees dev

CPU 2
  uses dev                        <- use-after-free

Store A is not ordered before the start of the grace period, so
synchronize_net() does not have to wait for the reader's section. On
these architectures the window this patch is meant to close would
stay open.

xfrm_dst_ifdown() in net/xfrm/xfrm_policy.c looks weaker still. It
switches dst->dev to blackhole_netdev with a plain store and then
calls dev_put(dev).

Would an smp_wmb() between the dev_rcu update and the reference drop
be enough here? That would apply to dst_dev_put(), rt_flush_dev(),
rt6_uncached_list_flush_dev() and xfrm_dst_ifdown(), paired with
READ_ONCE() in netdev_refcnt_read(). Or is there another ordering
guarantee this relies on that I am missing?

[Severity: High]
The list_for_each_entry_safe() iterator overwrites the device returned by
netdev_wait_allrefs_any() straight away. @done is filled only from a
second netdev_refcnt_read() pass.

What happens if the refcount of the device that netdev_wait_allrefs_any()
just saw at 1 changes before this second read, and no other device in
@list reads 1?

That can happen in the race this patch targets. A reader that holds a dst
reference (for example from sk_dst_cache) loads the old dst->dev_rcu and
then takes a device reference. get_netdev_for_sock() in
net/tls/tls_device.c does this:

net/tls/tls_device.c:get_netdev_for_sock() {
	rcu_read_lock();
	dst = __sk_dst_get(sk);
	dev = dst ? dst_dev_rcu(dst) : NULL;
	if (likely(dev)) {
		lowest_dev = netdev_sk_get_lowest_dev(dev, sk);
		dev_hold(lowest_dev);
	}
	...
}

The smc_pnet.c helpers do the same. ___neigh_create() in
net/core/neighbour.c can also briefly raise the refcount of a stale device
through netdev_hold().

In that case @done stays empty, and after synchronize_net() the code does:

	dev = list_first_entry(&done, struct net_device, todo_list);
	list_del(&dev->todo_list);
	net = dev_net(dev);

Wouldn't dev then be a fake net_device computed from the on-stack done
head? That pointer would then go to list_del(), dev_net(),
netdev_refcnt_read(), netdev_name_node_free(), priv_destructor,
free_netdev() and kobject_put().

After list_del() on that entry, done.next is LIST_POISON1, so the
!list_empty(&done) loop condition would also be broken.

Would it work to always move the device returned by
netdev_wait_allrefs_any() into @done? Alternatively, the loop could
continue when @done is still empty after the scan.

> +
> +			/* dst_dev_put(), rt_flush_dev(NULL) and
> +			 * rt6_uncached_list_flush_dev(NULL) can replace dst->dev_rcu
> +			 * and release the device reference without a grace period.
> +			 * Wait for dst_dev_rcu() users before freeing this group.
> +			 * Free the group before waiting again because upper-device
> +			 * destructors can release references to devices left in @list.
> +			 */
> +			synchronize_net();

[Severity: High]
A full RCU grace period now separates the refcnt == 1 selection above from
the existing check further down in netdev_run_todo():

	/* paranoia */
	BUG_ON(netdev_refcnt_read(dev) != 1);

The refcount is not checked again after synchronize_net().

Can a dst_dev_rcu() reader that keeps a long-lived reference trigger this
BUG_ON()? Several readers call dev_hold() or netdev_hold() on the loaded
device inside their RCU section and keep the reference after
rcu_read_unlock(). get_netdev_for_sock() in net/tls/tls_device.c is one,
and ip6_mc_find_dev() in net/ipv6/mcast.c is another:

net/ipv6/mcast.c:ip6_mc_find_dev() {
	...
	dev = dst_dev_rcu(&rt->dst);
	dev_hold(dev);
	ip6_rt_put(rt);
	...
}

ipv6_sock_ac_join() in net/ipv6/anycast.c and the smc_pnet.c helpers
follow the same pattern.

A possible sequence:

reader
  rcu_read_lock()
  dev = dst_dev_rcu(dst)          <- old device

writer
  dst_dev_put() (or rt_flush_dev(NULL) / rt6_uncached_list_flush_dev(NULL))
    rcu_assign_pointer(dst->dev_rcu, blackhole_netdev)
    netdev_ref_replace(...)       <- device refcnt drops to 1

netdev_run_todo()
  moves device to @done
  synchronize_net()

reader
  dev_hold(dev)                   <- refcnt 2
  rcu_read_unlock()               <- synchronize_net() can return

netdev_run_todo()
  BUG_ON(netdev_refcnt_read(dev) != 1)

Suppose the reader still holds the reference at that point, for example
while sleeping in __ipv6_sock_mc_join(), TLS offload setup or an smc pnet
lookup. Wouldn't this panic?

Before this patch, only a few instructions separated the refcnt == 1
check from the BUG_ON(). Now that gap is a grace period plus the
destructor time of earlier devices in the group.

Should the refcounts be checked again after synchronize_net(), with
devices that are no longer at 1 moved back to @list?

[Severity: Medium]
This synchronize_net() runs after __rtnl_unlock(). Unless
from_cleanup_net() is true or another thread happens to hold RTNL, it
takes the non-expedited path:

net/core/dev.c:synchronize_net() {
	might_sleep();
	if (from_cleanup_net() || rtnl_is_locked())
		synchronize_rcu_expedited();
	else
		synchronize_rcu();
}

The wait is unconditional. It runs even when no dst ever referenced the
device, and it repeats once per group of devices that reach refcnt == 1
together.

With stacked devices, an upper device's destructor can drop the last
reference on a lower device. That costs one extra grace period per
stacking level. Before the patch, netdev_wait_allrefs_any() returned those
lower devices immediately.

Is this extra latency acceptable for ordinary ip link del, veth and
container teardown, and module unload? The change is tagged for stable,
and two of the Fixes: targets (ca6854799069 and f12d2907992d) were changes
to reduce unregistration cost.

Could the commit message mention this cost?

> +		}
> +
> +		dev = list_first_entry(&done, struct net_device, todo_list);
>  		list_del(&dev->todo_list);
>  		net = dev_net(dev);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/1797609006134.2d25b849f1ae.0.n0ps1edzz%40gmail.com
