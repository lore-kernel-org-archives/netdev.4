Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879071;
	b=BC3O7oz067ObdGf7xPeM4nQaIdUWWqpi9D1aoZw7RjbZTdzy9+WBWbujFTZZq0glrqbn
	 oUNkI4+y3K2T+EtWdBv9kVZAW8pUyxU6D160lQIoz1woeN5qE+cVAlkNIsKRvfTsacOcb
	 CSN6DMRHB9k5dlb0o5A8/UKhX5AJBSoxYus0Wp840JBzJEZxnHBjIj8LJnIAyka+ieAj8
	 GQ8P0/KRbeQSykgZLgxQxAVcV6SO1JEyfNoQtbWGDKsqNW6J1CGq4W647Jg85+pZgbKgd
	 cI2MZEtWGCG1B4QImAHhlXTJdkE/vHA2jjBTe1OCjcd7k2BKlUtLkM0grNt0vpv2CNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879071;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Py2nKA4e5fQVnCBwqUcrX3BQTRr1WvsrTaaGnnZGF+4=;
	b=N+sG41DclQckJn/ygrEP5hD1bppIEI7OK8NTC8v8Q25pRJ+WL7An3R1q6iT1SYTD8n+u
	 QiPrwZAPBVf3GbqUHs3g7xbpTFKHGjRwQWSdlUvrtIvEo10qiBN4/yZ5F7/tHB6TezlST
	 2YWrbBz1+SnhO1wCEcL/+FWPitLdvXESHCZ7b5Jh3gO3F0fyK7Suf0Z5Sy1KfknDPoAnH
	 EjXvNnPkrkyb6n6hZP2IdC1ooQ846cvf4CKIuDezk7pLn4qCwGMm85d68a2vFnB+av6og
	 STU+ntRi4c9f9x/GMF9tAP3901iabVjHPFPDGdgI8GcMQIKZ5uEp6XwbFWr0M8a9v0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DO4yHSCk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F36606AB0C
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DO4yHSCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257871F000DB;
	Mon, 21 Dec 2026 18:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879070;
	bh=Py2nKA4e5fQVnCBwqUcrX3BQTRr1WvsrTaaGnnZGF+4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DO4yHSCkrrwQE0bSsEq03wic+uz7vZZeKJsxQQzuI1ZFHG7MuJivDbi+Y+D/5/YMd
	 /3P94kl/sMcqHz7SFzVOoRX9f2dWz1/VcFJq+nev67wUdIHTMRj2eIsWk/Tl60XQ04
	 vXyjy3RPjBq0DgTQTGxnfCr9iFYkPHjYEfJ7DjBbFtIAPsTgD/BifYHkG1imWCtGXv
	 EjE6eFghcwPBEAu3/4VgHZ9gfZRqEywvzN70/dl6rqr8WtKRf8eqHVrqxNBT1ZVyPc
	 Ib7ZE3CmKyeTmh4BUeN5X2+vZQvJ7iLuZVztAiTXSKXihs0cX5/Sap23TPeab7541i
	 bN7+2KKHxM4Dg==
Subject:
 Re: [PATCH net v4 1/4] net: core: wait for late dst device RCU readers
From: netdev-bot+sashiko@kernel.org
To: n0ps1edzz@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, idosch@nvidia.com, weiwan@google.com, kafai@fb.com,
 kuniyu@google.com, hangbin.liu@linux.dev
Date: Mon, 21 Dec 2026 18:51:09 +0000
Message-ID: <179787906965.3147.2493489764649505776@kernel.org>
In-Reply-To: <20261217174653.2155100-2-n0ps1edzz@gmail.com>
References: <20261217174653.2155100-2-n0ps1edzz@gmail.com>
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

Critical: 1 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] In netdev_run_todo() (net/core/dev.c), the patch removes the
  out-of-order progress of the teardown loop, and this deadlocks…
- [High] net: BUG_ON panic in netdev_run_todo() after synchronize_net()
- [Medium] netdev_run_todo() now defers net_unreg_done() for every device
  until all devices in the todo batch have reached refcnt==1 and one…

--

net: core: wait for late dst device RCU readers

This commit changes netdev_run_todo() to first collect every device that
reaches refcnt 1 onto a done list. It then calls synchronize_net() once
for the whole batch, and only after that frees the devices. This closes a
use-after-free where RCU readers could still be using a dst->dev pointer
whose last reference was dropped after the initial rcu_barrier().

Link: https://lore.kernel.org/netdev/179550368695.3135.12579094604954175182@kernel.org/
Link: https://lore.kernel.org/netdev/20261125190113.GA421469@shredder/

> diff --git a/net/core/dev.c b/net/core/dev.c
> index fc8b79d604ce5..4bae07d8bafde 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c

[ ... ]

> @@ -12060,13 +12061,19 @@ void netdev_run_todo(void)
>  		rt6_uncached_list_flush_dev(NULL);
>  	}
>  
> -	cnt = 0;
>  	while (!list_empty(&list)) {
> -		struct net *net;
> -
>  		dev = netdev_wait_allrefs_any(&list);
> +		list_move_tail(&dev->todo_list, &done);
> +	}

[Severity: Critical]
Can this loop wait forever when a device in the batch holds a reference
on another device in the same batch?

Before this patch, each device returned by netdev_wait_allrefs_any() was
torn down in the same iteration. priv_destructor(), free_netdev(),
kobject_put() and net_unreg_done() all ran right away.

Now the loop only moves ready devices to done. No destructor runs until
every device on list has reached refcnt 1.

Some stacked devices drop their lower device reference only from
priv_destructor. For VLAN:

net/8021q/vlan_dev.c:vlan_dev_init() {
    ...
	/* Get vlan's reference to real_dev */
	netdev_hold(real_dev, &vlan->dev_tracker, GFP_KERNEL);
    ...
}

net/8021q/vlan_dev.c:vlan_dev_free() {
    ...
	/* Get rid of the vlan's reference to real_dev */
	netdev_put(vlan->real_dev, &vlan->dev_tracker);
}

vlan_setup() installs vlan_dev_free() as priv_destructor.
vlan_dev_uninit() does not drop this reference. macvlan does the same
thing: macvlan_dev_free() is its priv_destructor and the only place the
lowerdev reference is dropped.

When the lower device is unregistered, vlan_device_event() handles
NETDEV_UNREGISTER by calling unregister_vlan_dev() and then
unregister_netdevice_many() under the same RTNL hold. So the VLAN and
real_dev end up in the same net_todo_list snapshot.

The VLAN then reaches refcnt 1 and moves to done, but vlan_dev_free()
never runs. real_dev stays at refcnt 2. netdev_wait_allrefs_any() can
only return when it finds a device at refcnt 1:

	list_for_each_entry(dev, list, todo_list)
		if (netdev_refcnt_read(dev) == 1)
			return dev;

Wouldn't this spin forever, printing "unregister_netdevice: waiting for
<dev> to become free. Usage count = 2"?

If so, rtnl_unlock() would never return for the caller. dev_unreg_count
and net->dev_unreg_pending would also never be decremented, so
cleanup_net() (via default_device_exit_batch()) and
rtnl_lock_unregistering() waiters would hang too.

This seems reachable with plain ip link del on a veth or NIC that has
VLAN or macvlan uppers, or by dismantling a netns that contains such a
stack. CAP_NET_ADMIN in a user namespace is enough for this.

The commit message presents the change as avoiding one grace period per
device. It does not mention that freeing no longer happens out of order.

Could the out-of-order progress be kept instead? On each pass, gather the
devices currently at refcnt 1, run one synchronize_net(), tear that
subset down (including priv_destructor), then resume waiting on the rest.

> +
> +	if (!list_empty(&done))
> +		synchronize_net();
> +
> +	cnt = 0;
> +	list_for_each_entry_safe(dev, tmp, &done, todo_list) {
> +		struct net *net = dev_net(dev);
> +
>  		list_del(&dev->todo_list);
> -		net = dev_net(dev);
>  
>  		/* paranoia */
>  		BUG_ON(netdev_refcnt_read(dev) != 1);

[Severity: High]
Can the BUG_ON() a few lines below fire once synchronize_net()
returns?

The grace period waits for readers that loaded the old dst->dev
before rt_flush_dev(NULL), rt6_uncached_list_flush_dev(NULL) or a late
dst_dev_put() swapped it to blackhole_netdev. Some of those readers do
more than dereference the pointer. They take a counted reference
inside the RCU section and keep it after rcu_read_unlock(). For TLS:

net/tls/tls_device.c:get_netdev_for_sock() {
    ...
	rcu_read_lock();
	dst = __sk_dst_get(sk);
	dev = dst ? dst_dev_rcu(dst) : NULL;
	if (likely(dev)) {
		lowest_dev = netdev_sk_get_lowest_dev(dev, sk);
		dev_hold(lowest_dev);
	}
	rcu_read_unlock();
    ...
}

smc_pnet_find_roce_resource(), smc_pnet_find_ism_resource(),
ip6_mc_find_dev() and __ipv6_sock_ac_join() follow the same pattern.
ip_output() hands skb_dst_dev_rcu() to NF_INET_POST_ROUTING, and
nf_queue_entry_get_refs() then calls dev_hold() on state->out and keeps
it for as long as the packet sits in an NFQUEUE.

The sequence would be:

CPU1 enters rcu_read_lock() and loads dev with dst_dev_rcu() just
before the swap drops the dst's reference. On CPU0,
netdev_wait_allrefs_any() sees refcnt 1, dev moves to done, and
synchronize_net() starts waiting. CPU1 calls dev_hold(dev), which is
unconditional, so refcnt goes from 1 to 2. CPU1 then calls
rcu_read_unlock(). synchronize_net() returns and
BUG_ON(netdev_refcnt_read(dev) != 1) panics the host.

Before this patch the same race mostly ended in the use-after-free the
commit message describes, with only a tiny window for the BUG_ON().
Now the window is a full grace period and the outcome is a guaranteed
BUG(). setsockopt(SOL_TLS), SMC socket setup and IPv6 multicast joins
are open to unprivileged users. Racing them against ip link del or
netns teardown with CAP_NET_ADMIN in a user namespace looks reachable.

Should the refcount be rechecked after synchronize_net(), with any
device that picked up a new reference moved back onto list to wait
again? Or should these readers be prevented from taking a fresh
reference on a device that is already NETREG_UNREGISTERED?

[Severity: Medium]
A related question about the net_unreg_done(net) call further down in
this loop. It now runs only after every device in the batch has drained
and synchronize_net() has returned. Before, it ran as soon as that
device's own references dropped.

net_unreg_done() is the only place net->dev_unreg_pending is decremented
and netdev_unregistering_wq is woken.

A todo batch can hold devices from several netns. For example, deleting
veth1 in init_net also queues its peer in netns A.
default_device_exit_batch() runs from cleanup_net() with pernet_ops_rwsem
held, and it blocks in:

	wait_event(netdev_unregistering_wq, !netns_dev_unreg_pending(net_list));

Does this make netns A's teardown wait for the slowest device in another
context's batch, which may belong to a different netns? A slow or leaked
reference on an unrelated device would then also stall other netns
teardowns and block pernet_ops_rwsem writers.

It could deadlock if some device in the batch can only drop its last
reference through state that a gated pernet exit handler tears down. No
concrete reference chain for that case has been identified.

The per-pass freeing suggested above would remove this coupling as well.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217174653.2155100-1-n0ps1edzz%40gmail.com
