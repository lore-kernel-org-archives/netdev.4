Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776062;
	b=pc8l7FndzCLDdg96k4QPG6b197Ge08LZwSSmnxSFfjRw3bqFGSyo4MWUyn5lkNocjOMU
	 8vI6KyYnL9kFIwQI11W1lVZrisr276Ymew8NGPlwpGQ1tl/3K96S13LgVDq1IiU4OgpyW
	 4FVtM7mCBaY9RAnprPvrtfGu08j/hTE2X8kF5ZN2nMNZybBa+zjcCjvDWxfWwBaa2x7uH
	 IX/z8tqepEiXkGyXuY2u4wAaQCbZCWn4VMNKXhhsWgjosjJs5PZo+/QLldaNrSAzh9ptr
	 tUi8mo/yN9GUDxEE0ImQdE9z57aGuO4TZ4/O0YWT6ou66lI91nANdcKsGAAsDeuqKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776062;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0cl1mpJMsY029Mvw0dJY3+9sFPyGDB6L/lMJaUCaVbM=;
	b=QtCuIHda8iW6hWg4cpTlo+IGBKJdt3VcvHn1O8hzM4qZbanbudzGDzoLVVX0V3rLaGON
	 RnaS0mtPfXKVrdzXv5gYEk7QVsA6JD4BnSVQB8tHnAYh6AWYRCtolGJS4oqTAAwh4jQjD
	 tbFtQJ6XHVjGg/jcf4J2BcjdRv1oYwVFbBI1vgCD0w6LqQXNTlyQSyfePx8f2uoT8hFoC
	 WjhH+VOuJQ/xsSvBEVbPlKtKKkLBnlsDLFYRV5GMTeaNNwROLhHFxJJxsIs1KOLlWfYae
	 sYN5WCEK4Cp57qIyxI+s07B0HwPiGeerWUEJXHqtwIaYkn/CGy34e60fzhwcJACQz9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+8J6rPx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC41C606A33F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 00:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+8J6rPx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6641F0092B;
	Wed,  9 Dec 2026 00:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776062;
	bh=0cl1mpJMsY029Mvw0dJY3+9sFPyGDB6L/lMJaUCaVbM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=d+8J6rPx4W9eW7A13xqAbio0gHhXpUrIS50xXYlfKeNa0TR6HLrO8Cbq17X4nh0A+
	 dRGHMgz1i75tVFGQ4xlnzjBDhK1Slya6bw6EYFngZgMD6HBNSoD7YJvazYuG+kFrth
	 Bgh6r9NPWd1Uv4GRvF45eIHVb2WjMfdHVae//czjp5IyMkXtq/OBzLUfFOn3DLKLAe
	 gSFdEQbRQW8x8oM2/E9r/nGZjVqlW8JU+tNQvYmEWf0rPy5K4ologxVAjHXR7qiby1
	 jnooG5GV9dOgYcPpaqJdvziVGBS48bhxYd8/3zjtMwrt/V+1xUHozbrtS5+pZFmpsd
	 Uw9B1zDywVG+w==
Subject:
 Re: [PATCH net-next 3/3] net: walk dev->mc under RCU in mc dump and dev_mcast
From: netdev-bot+sashiko@kernel.org
To: yuyanghuang@google.com
Cc: davem@davemloft.net, aleksandr.loktionov@intel.com, andrew+netdev@lunn.ch,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 sdf.kernel@gmail.com, willemb@google.com, netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 00:27:41 +0000
Message-ID: <179677606151.3148.10306343819741897300@kernel.org>
In-Reply-To: <20261206062639.1384561-4-yuyanghuang@google.com>
References: <20261206062639.1384561-4-yuyanghuang@google.com>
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

- [Medium] The patch removes the lock from dev_mc_dump_dev()
  (net/core/dev_addr_lists.c), and this lets an RTM_GETMULTICAST…
- [Low] The new lockless readers assume that a refcount of 0 or less
  means the entry is about to be unlinked.

--

net: walk dev->mc under RCU in mc dump and dev_mcast

This commit removes netif_addr_lock_bh() from the AF_PACKET
RTM_GETMULTICAST dump (dev_mc_dump_dev()) and from /proc/net/dev_mcast
(dev_mc_seq_show()). Both now walk dev->mc with list_for_each_entry_rcu().
They read refcount and global_use with READ_ONCE(), use ha->addr_len, and
skip entries whose refcount is <= 0.

> diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
> index 992e85a3acdca..745509c85267f 100644
> --- a/net/core/dev_addr_lists.c
> +++ b/net/core/dev_addr_lists.c

[ ... ]

> @@ -1279,21 +1281,25 @@ static int dev_mc_dump_dev(struct net_device *dev, struct sk_buff *skb,
>  {
>  	struct netdev_hw_addr *ha;
>  	int addr_idx = 0;
> +	int refcount;
>  	int err = 0;
>  
> -	netif_addr_lock_bh(dev);
> -	netdev_for_each_mc_addr(ha, dev) {
> +	list_for_each_entry_rcu(ha, &dev->mc.list, list) {
> +		/* The last user is gone, the entry is about to be unlinked */
> +		refcount = READ_ONCE(ha->refcount);
> +		if (refcount <= 0)
> +			continue;
>  		if (addr_idx < *s_addr_idx) {
>  			addr_idx++;
>  			continue;
>  		}

[Severity: Medium]
Can this drop a live entry from a multi-skb dump without setting
NLM_F_DUMP_INTR?

On the writer side, __hw_addr_del_entry() makes the removal visible
before the generation counter changes:

	WRITE_ONCE(ha->refcount, ha->refcount - 1);
	if (ha->refcount)
		return 0;

	rb_erase(&ha->node, &list->tree);

	list_del_rcu(&ha->list);
	kfree_rcu(ha, rcu_head);
	__hw_addr_count_dec(list);

__hw_addr_count_dec()->__hw_addr_changed() then does an unordered
atomic_inc(&dev_mc_genid). __hw_addr_list_reconcile() uses the same
order.

Consider this sequence:

1. Round r stops on device D with -EMSGSIZE at live index k, so
   ctx->addr_idx = k and entry k is not emitted.

2. Round r+1 is the last round. dev_mc_dump() reads
   cb->seq = dev_mc_base_seq() and resumes on D.

3. A concurrent dev_mc_del() of entry j < k, which was already emitted,
   stores refcount 0.

4. dev_mc_dump_dev() skips j at the refcount <= 0 check. That check runs
   before the addr_idx < *s_addr_idx check, so the old entry k now counts
   as k-1, is treated as already sent, and is never emitted.

5. The final cb->seq = dev_mc_base_seq() in dev_mc_dump() runs before the
   writer's atomic_inc() is visible. The writer could have been
   interrupted by a hardirq or preempted under addr_list_lock on
   PREEMPT_RT, or weak ordering on arm64/POWER could delay it.
   nl_dump_check_consistent() from netlink_dump_done() then does not set
   NLM_F_DUMP_INTR.

User space would get a dump that looks consistent. It would still
contain the deleted entry j and would be missing the live entry k.

With netif_addr_lock_bh() held around the walk, a reader that saw the
changed list had taken the lock after the writer released it, and that
release came after the atomic_inc(). The end-of-round read in
dev_mc_dump() therefore always saw the bump.

The commit message says "Changes between rounds are still flagged with
NLM_F_DUMP_INTR through dev_mc_genid". Does that still hold for changes
made during the last round?

[ ... ]

> diff --git a/net/core/net-procfs.c b/net/core/net-procfs.c
> index 7dbfa6109f0b8..915beefa2a08a 100644
> --- a/net/core/net-procfs.c
> +++ b/net/core/net-procfs.c
> @@ -368,18 +368,21 @@ static int dev_mc_seq_show(struct seq_file *seq, void *v)
>  {
>  	struct netdev_hw_addr *ha;
>  	struct net_device *dev = v;
> +	int refcount;
>  
>  	if (v == SEQ_START_TOKEN)
>  		return 0;
>  
> -	netif_addr_lock_bh(dev);
> -	netdev_for_each_mc_addr(ha, dev) {
> +	/* dev_seq_start() holds rcu_read_lock() */
> +	list_for_each_entry_rcu(ha, &dev->mc.list, list) {
> +		refcount = READ_ONCE(ha->refcount);
> +		if (refcount <= 0)
> +			continue;

[Severity: Low]
The commit message says "An entry whose refcount reached 0 is about to
be unlinked". Is that true for every writer of ha->refcount on dev->mc?

In drivers/net/ethernet/intel/i40e/i40e_main.c, netdev_hw_addr_refcnt()
changes the refcount with plain stores. It holds only
vsi->mac_filter_hash_lock, not netif_addr_lock:

	netdev_hw_addr_list_for_each(ha, ha_list) {
		if (ether_addr_equal(ha->addr, f->macaddr)) {
			ha->refcount += delta;
			if (ha->refcount <= 0)
				ha->refcount = 1;
			break;
		}
	}

It is called from i40e_sync_vsi_filters(). With delta == -1 and
refcount == 1, it can briefly store 0 on an entry that stays linked,
then reset it to 1.

If the lockless READ_ONCE() here sees that transient 0,
dev_mc_seq_show() would leave a live entry out of /proc/net/dev_mcast.

dev_mc_dump_dev() has the same skip, and it runs before the resume index
check. In a resumed round the entry at the resume position would never
be emitted. A refcount change does not bump dev_mc_genid, so
NLM_F_DUMP_INTR would not be set.

Before this patch the racy value was printed as 0 users, but the entry
was not dropped. The i40e data race itself already existed against the
old locked readers, because i40e never takes the lock.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206062639.1384561-1-yuyanghuang%40google.com
