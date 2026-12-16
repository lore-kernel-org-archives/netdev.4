Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415401;
	b=C5lcxJJZ347vHf4aya2i7LF8IoKwJGvSUjRxTPgy20SfVzD9B7B8HF7xYU2OvaIsYvbE
	 gge50n/dTYMbauRc/gRoiFX4XCUfwiR3OC3AkA96Wij9sYH5Q5wbL0nUB83cLV4iNYy8o
	 qRsr8Bh7Mi3Nm09SyFejFmXCsVaxxWIVqYRngKHtzr8lAIy0xoYQ8vp83sZoIvFSd5trA
	 0Up0HgjAO/Bh8ThufvhtZe0ozskOxYVFx3k9MUEXjJrMmUcftS+JwBlJEVNLqFOCJdoy+
	 5Co/bjD5MGjBjxHdiq7cjZE6WY0liyrabDq45ghC6iIfG62Cu/zv1dfoUyshVLoI7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415401;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MyVZFcqz0Zz9KgTPcoKLnSuLlOUBt+4uBzepjuZOsLw=;
	b=ya/Bm0usR3UPQf7r0+Yybhj+XmGJqzZJQrXG1MvU/+lKVdPk/C9BsdB6PTYiC4fwHzR1
	 T4WCX1xfnJG6Z6sk83ndW6QKt5AmEc+JbUZH6fjJUC6YJNkyh6b22tkdlrOwVWb+EWJQ/
	 GmIaUFN5hY9Xuac9WpuPxvInW7IpgY7bK3uDLkMKbeRQQ06QOgBZcTgWvxH7RosljXAIU
	 IAdpG1bpwRDzhS3eckv1wriMiiEJyc390wH8N86KA/0XEpJ3KhiuDA7G18C21KBkgEO97
	 ZsOVQng1vj+rbJa86SL11ID3dc5IGXIYoRKimRNfP1ZC2mTkR4aUxuJ51W2ykXWfiWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4IO29UL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86C1606A329
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4IO29UL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94CA71F01565;
	Wed, 16 Dec 2026 10:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415401;
	bh=MyVZFcqz0Zz9KgTPcoKLnSuLlOUBt+4uBzepjuZOsLw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A4IO29ULwm0K8przOEb0BL691irs/95YcSaQuRA1BNdWC30P1Zpq4A1bmRrs/WxhW
	 0blMV8eRzB1bFuTgcba8hM5bnh61fBnWn9byQW8TmNXq2BWXOLvVQrj0+x1vzQxU/m
	 LzsuDljn74m3SA5AebfzkTN8VPfePYdDqxunlSHfIv8cNpwIZyxSQDd0hhCtKxSX0A
	 XFn6pj0F9SYr7ZqqCJwFKzxB0+oyRpviclsCV18Z5dsehNXHnUXhF/4Ga7jPLWQEFj
	 hzCn0DwMuKwgvWEFmosh4i6u0ZLRJS5q3/WtZWFnnDf7lvQ5iiwYiCVxWXJ5W4Es/w
	 vdwQbKr3ciqkQ==
Subject:
 Re: [PATCH net-next v3 08/10] net: sparx5: track IPv4 and IPv6 FIB entries
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 10:03:20 +0000
Message-ID: <179741540011.3136.17134179689042328103@kernel.org>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-8-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-8-5f6325333bea@microchip.com>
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

- [Medium] In sparx5_rr_fib_event()
  (drivers/net/ethernet/microchip/sparx5/sparx5_router.c), a failed…
- [Low] In drivers/net/ethernet/microchip/sparx5/sparx5_router.c,
  sparx5_rr_fib_event() returns a bare NOTIFY_BAD when a GFP_ATOMIC…

--

net: sparx5: track IPv4 and IPv6 FIB entries

This commit registers a FIB notifier and keeps a software copy of every
route in the main and local tables. Each entry is keyed by prefix, prefix
length and table, and holds references to the kernel fib_info or to the
fib6_info siblings. FIB events are moved out of atomic context onto the
ordered router workqueue, and no LPM rules are programmed yet.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> index 068bf8c71b78c..06c6ff7830dd0 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c

[ ... ]

> @@ -487,6 +1078,72 @@ static int sparx5_rr_inetaddr_event_handle(struct sparx5 *sparx5,
>  	return NOTIFY_DONE;
>  }
>  
> +/* Handle fib events. Called in atomic context, with rcu_read_lock(). */
> +static int sparx5_rr_fib_event(struct notifier_block *nb, unsigned long event,
> +			       void *ptr)
> +{

[ ... ]

> +	router = container_of(nb, struct sparx5_router, fib_nb);
> +
> +	fib_work = kzalloc_obj(*fib_work, GFP_ATOMIC);
> +	if (!fib_work)
> +		return NOTIFY_BAD;

[Severity: Low]
What errno does userspace get when this GFP_ATOMIC allocation fails?

call_fib_notifiers() passes the result through notifier_to_errno().
NOTIFY_BAD is NOTIFY_STOP_MASK | 0x0002. Once the mask is stripped, the
result is NOTIFY_OK - 2, which is -EPERM.

fib_table_insert() and fib6_add_rt2node() reject and undo the route on any
non-zero notifier result. So "ip route add" would fail with "Operation not
permitted" and no extack message, rather than -ENOMEM.

The allocation also runs before any filtering.
sparx5_rr_fib_info_should_track() and sparx5_rr_fib_info_should_ignore()
only run later in the work item. Routes the driver never tracks can be
vetoed too, such as routes in other tables or IPv6 multicast and
link-local routes.

The same path runs during the initial dump in register_fib_notifier().
fib_net_dump() returns the error directly and nothing retries it, so a
temporary allocation failure would make sparx5_rr_router_init() fail with
-EPERM.

The err_free_work path behaves the same way when sparx5_rr_fib6_work_init()
fails to allocate rt_arr.

Would it be better to return notifier_from_errno(-ENOMEM) here? Could the
table and ignore filtering also run before the allocation?

[Severity: Medium]
What happens to the tracked entry if this allocation fails for a
FIB_EVENT_ENTRY_DEL event? The same question applies to the rt_arr
allocation in sparx5_rr_fib6_work_init().

No work is queued, so sparx5_rr_fib4_del() and sparx5_rr_fib6_del() never
run. The core ignores notifier errors on delete:

net/ipv4/fib_trie.c:fib_notify_alias_delete() {
    ...
	call_fib_entry_notifiers(net, fib_event, key, KEYLENGTH - slen,
				 fa_to_notify, extack);
    ...
}

fib6_del_route() also ignores the return value of
call_fib6_entry_notifiers(). The kernel removes the route anyway.

The sparx5_rr_fib_entry then stays in fib_ht and fib_list. It keeps the
reference taken in sparx5_rr_fib_entry_fib4_info_set() or
sparx5_rr_fib_entry_fib6_info_add(). Only a later REPLACE for the same key,
a dump flush, or sparx5_rr_router_deinit() releases that reference.

Can this leak the fib_info and pin the egress netdev? fib_check_nh*() takes
netdev_hold() on the nexthop device. The matching netdev_put() in
fib_nh_common_release() only runs after fib_clntref drops to zero.

Every main and local route is tracked, whatever its egress device. Suppose
a DEL is lost during a device teardown flush. Could unregister_netdevice()
then keep waiting for that device to become free until the sparx5 router
is torn down?

NOTIFY_BAD also sets NOTIFY_STOP_MASK, so FIB notifiers registered after
this one would not see the DEL either.

In the later patches of the series, the stale entry would also keep an LPM
trap rule programmed in hardware. This code is unchanged at the end of the
series.

> +
> +	fib_work->sparx5 = router->sparx5;
> +	fib_work->event = event;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea%40microchip.com
