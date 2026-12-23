Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986777;
	b=TsLvNBkhbA5lTIx1SOImP1lYqZqtA44sIbD4+WqFWsY6B7Nw4PeSeF/1qCO2yoHdHasf
	 IKcHc9Qlyj+ckPcjSXCcboJWk77TjXyDmNKE4rcfBSASvITPea43acsfEclvWxYFoGMWE
	 LtyQOgZsiQuyim2+f4nhDZSyL2Txa94mEREfXnzQtYvQHcKBX19tRNxu8kghqONJYo27w
	 7LS7KBHcZaROXjlwJs4O7Lci0JCOx3nsZFH/Lg8mRCcbOp1DRQdWhfhcIyAYn4GoP588h
	 xHdI+wm8693lmvNmbW+RYYo1f89aCuqewzJj/ZvQSuElm26ZXI3hnlRKKNySG2Z2yzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986777;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DmQStH3N8GiE6MX/s9ZddsOo/KdKfDY1XpVwzEh46xY=;
	b=ECMtWfLQ0+ZBlQ6Zgpj66Sg+dR84kphdOJvDVDjIv952XIOXxRuDWYIkz6OeVmcDfJR/
	 PlLRpA5YdHFEVcAexQStIvFwySMINyaKzskQvEtdkPciCDXYIbJIkfamCzpIP3/dPN0ex
	 Ar7utgMVf7zA1vz02zxLJFaxaw64LuDfZzzfPJR/IYnA1WtuvMAZ6e+OKOI6n98de8Jrm
	 oQ8moMUKUIIJfOS7YDZ15OtVUCD4j1HBOh4L6les5fCe6lhOPJBzzhGXmWJUg86YJNEO4
	 lb0DhAUurmZ5/lcf7wWxJHl1xlcLg5ziIhhder3ndMuLnRQreaDciMQva4CQJ1Ci+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZPFKK9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F00606A338
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZPFKK9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66FA11F000DA;
	Wed, 23 Dec 2026 00:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986777;
	bh=DmQStH3N8GiE6MX/s9ZddsOo/KdKfDY1XpVwzEh46xY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eZPFKK9sj/sBYAdG0vu8b5GjaIA1mXKSNvw6RZMebJoW9QGpAwiMX/0JU/kpLmLFt
	 KMQeiDPAdyVGZRRsIH3E7T3ToPsABxtHnAICPL3VxRol8BqUT4I/4k6ELZgQCvUwpL
	 qlKbsvQLFWeZddtGQP5p3On0UPHwZIZpGvjmhaFAsCVsmNs0XuMCfrf5wZrhMld0ZT
	 jH+90tWmtiGqcADROQi8JVHIPo1JtAoy2POU4gr0AWMk6Ym6IzzuDuCQAGjsZodG9v
	 bBRcpGN9W9oG2xrEvFb/BFo8+l5MbvME1exYUDEtI3eGIcfendbU2esv6LA6MSpo68
	 bjeO6M7l794VA==
Subject:
 Re: [PATCH net v5 4/4] ipv6: route: protect neighbour lookup device access
From: netdev-bot+sashiko@kernel.org
To: n0ps1edzz@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, dsahern@kernel.org,
 edumazet@kernel.org, hangbin.liu@linux.dev, idosch@nvidia.com,
 kuba@kernel.org, kuniyu@google.com, kafai@fb.com, pabeni@redhat.com,
 horms@kernel.org, weiwan@google.com, willemb@google.com
Date: Wed, 23 Dec 2026 00:46:15 +0000
Message-ID: <179798677597.179043.15061873893370789797@kernel.org>
In-Reply-To: <1797609006134.2d25b849f1ae.4.n0ps1edzz@gmail.com>
References: <1797609006134.2d25b849f1ae.4.n0ps1edzz@gmail.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: stack OOB crash in netdev_run_todo() on transient
  netdev_hold()
- [Medium] net: dst: missing smp_wmb() before netdev_ref_replace() in
  dst_dev_put()

--

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -249,9 +249,16 @@ static struct neighbour *ip6_dst_neigh_lookup(const struct dst_entry *dst,
>  					      const void *daddr)
>  {
>  	const struct rt6_info *rt = dst_rt6_info(dst);
> +	struct net_device *dev;
> +	struct neighbour *n;
> +
> +	rcu_read_lock();
> +	dev = dst_dev_rcu(dst);
> +	n = __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6addr_any),
> +				   dev, skb, daddr);
> +	rcu_read_unlock();
>  
> -	return __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6addr_any),
> -				      dst_dev(dst), skb, daddr);
> +	return n;
>  }
>  
>  static void ip6_confirm_neigh(const struct dst_entry *dst, const void *daddr)
>
>
>

[Severity: High]
With this change, ip6_dst_neigh_lookup() can pass a device that is
already down to its last reference into __ip6_dst_neigh_lookup().
The only thing keeping that device alive is the synchronize_net()
added to netdev_run_todo() in patch 1. I think that interaction can
crash netdev_run_todo().

neigh_ifdown() has already flushed the neighbours of a device being
unregistered. So __ipv6_neigh_lookup() misses and we fall into
ipv6_neigh_create() -> ___neigh_create(). That calls
netdev_hold(dev, &n->dev_tracker, GFP_ATOMIC) before
ndisc_constructor() notices that in6_dev_get(dev) is NULL and fails.
neigh_release() then drops the reference again. So the refcount goes
1 -> 2 -> 1 inside the RCU section.

In netdev_run_todo(), netdev_wait_allrefs_any() returns once it sees
the refcount at 1. The returned dev is thrown away, though, and the
list_for_each_entry_safe() loop re-reads netdev_refcnt_read(dev).
Suppose the transient netdev_hold() lands between those two reads and
no other device on the list is at 1. Then nothing is moved to done.
After synchronize_net(), list_first_entry(&done, ...) runs on an
empty list. That yields a bogus net_device pointer computed from the
stack-allocated list head, and list_del(), dev_net() and
netdev_refcnt_read() then operate on stack memory.

This is reachable from ordinary interface or namespace teardown
racing with neighbour lookups. ipv4_dst_neigh_lookup() can produce
the same transient bump through ___neigh_create(), so it is not
specific to IPv6. But this patch is what makes the IPv6 reader rely
on that loop.

Which fix did you intend?

- netdev_run_todo() could go back to waiting when done is still
  empty.
- It could move the device returned by netdev_wait_allrefs_any()
  directly.
- Neighbour creation could be refused for a device in unregister
  before the reference is taken.

[Severity: Medium]
This hunk relies on the synchronize_net() that patch 1 of the series
added to netdev_run_todo(). A reader that loaded the old device via
dst_dev_rcu() is expected to have left its RCU section before the
device is freed. I don't think the writer side in dst_dev_put()
actually guarantees that.

dst_dev_put() does rcu_assign_pointer(dst->dev_rcu, blackhole_netdev)
and then netdev_ref_replace(). With CONFIG_PCPU_DEV_REFCNT=y and no
refcount tracker, that ends up as a relaxed this_cpu_dec() on
dev->pcpu_refcnt via __dev_put(). The release in rcu_assign_pointer()
only orders accesses that come before the store. It does not stop the
later decrement from becoming visible to other CPUs first. On arm64,
this_cpu_dec() is a plain ldadd or ldxr/stxr, so that reordering is
permitted.

That leaves a window:

- netdev_run_todo() observes netdev_refcnt_read(dev) == 1, moves dev
  to done and starts synchronize_net().
- Meanwhile, a CPU that enters rcu_read_lock() in
  ip6_dst_neigh_lookup() after the grace period began can still load
  the old dev from dst->dev_rcu.

The grace period is not required to wait for that reader. So dev can
be freed, or the refcount BUG_ON in netdev_run_todo() can fire, while
__ip6_dst_neigh_lookup() is still using it.

The window is very narrow, but this series is what makes
ip6_dst_neigh_lookup() depend on that protocol. Would an smp_wmb()
between the rcu_assign_pointer() and netdev_ref_replace() in
dst_dev_put() be the right fix? rt6_uncached_list_flush_dev() seems
to follow the same replace-then-put sequence, so it would presumably
need the same treatment. Or is there ordering elsewhere that I'm
missing?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/1797609006134.2d25b849f1ae.0.n0ps1edzz%40gmail.com
