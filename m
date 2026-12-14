Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271776;
	b=ggvzV37wqbIIMBsWyIw9MM9UnJSmGEP/fi0R6kVsb63kFHkFtDNK6x3WW1dBkledJrlA
	 B/lukipMDgFoCXvswGH5Dm1I2+1u29RRAL5x76xE3dPbVLOQWTT2MXWmptoDk3QUtsrak
	 JmpXQc6wQ/6uzhPetqSWTFXE7aonQ5iy+wfwrk2jLusaR9CS48edHGSgIntA6hTemK9xE
	 vgVShSfu7VAQ/FlAOtXltXV2Io1Gq5zMUeDvR2cQkcAL3gQTOhqzGeVL/jhg8qHfYh0zM
	 /80ws1ceI54yycgY+Uf8/1vHTa2sWwwf7jCk3jTTl+bsb8PxlHQ24Af0KxMaXQ/HXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271776;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Dy+VcVGCF1vRQSDhVwsyOOr4MkhEnO6GBP+ubVR/voE=;
	b=ze+aMwVTrdaVb6WFNgolu+tBlLqep6GR7vt/4OJ0hrlq8Pn+12FHLRIttGVSlxGLn8xo
	 hNx55NH85J4ffiJMyvJqFcjB4yT2cePRPFx0C62kFUbzKZ5m8JwzGGeahQMgsYOayrdYk
	 HKfFBrj7HSfouZT+ekLu618owtqHaVI7s/fUCPVhBFy7hwcqP0cvDaGdSLRtJPvdBgj1q
	 m5OnLvt+iFJJdfbvGiDmxNfSRqdu+m2yMhsmDCHchIUvmRrRhbAvJ6zGGBpRdpmsQS5F+
	 TsnLYbLVmy+vsDazGwfgCofDyY9esLLcxpPf/nV500zTtbffQTmsGSEKalYL84iD2bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pu8zMIqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6ED4606A683
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pu8zMIqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0721F1F00936;
	Mon, 14 Dec 2026 18:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271775;
	bh=Dy+VcVGCF1vRQSDhVwsyOOr4MkhEnO6GBP+ubVR/voE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Pu8zMIqhU8fbjGmct11DEzQZ7ZTrNLG5mrt6nKkMhjFfL2YJ4wkwqjke8kyhSZNzU
	 zi6kbE/RkVKZmp0sYZR4OBm17V5aE+sRJNBOO4NfoxPKFhZxM1m9uCGPdPLghipVwk
	 Q/YrfuW2s+xY8FkY+hN/0gA/xvIZWxZUs3apZv/ZLkpp9SJqj8nK3ZFjEd9qsBfUef
	 ZAZwEf3cEBd7ucdpod7ptGOVU027EEFKlAmptoQLPwplOb3fE1OuRiK/X1gFIOExbH
	 I346XNfj2i8GZYbvtbo9rPVOw3O38Oge5PJLfX4djte1TED1rwpZ8JdkNt1ntVKuEE
	 fHklQ5ixJ1DMg==
Subject:
 Re: [PATCH net-next v2 08/10] net: sparx5: track IPv4 and IPv6 FIB entries
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 18:09:34 +0000
Message-ID: <179727177459.3136.8123136841479067953@kernel.org>
In-Reply-To: <20261210-sparx5-l3-fib-tracking-v2-8-a267d9b3606a@microchip.com>
References: <20261210-sparx5-l3-fib-tracking-v2-8-a267d9b3606a@microchip.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Each tracked FIB entry keeps a long-lived reference on the
  kernel route: fib_info_hold() in sparx5_rr_fib_entry_fib4_info_set(),…
- [Low] In sparx5_rr_fib_event()
  (drivers/net/ethernet/microchip/sparx5/sparx5_router.c), the new FIB…
- [Low] In struct sparx5_rr_fib_key
  (drivers/net/ethernet/microchip/sparx5/sparx5_router.c), the new tb_id…

--

net: sparx5: track IPv4 and IPv6 FIB entries

This patch registers a FIB notifier and keeps a software copy of every
route in the main and local tables, keyed by prefix, prefix length and
table. FIB events are deferred to the ordered router workqueue while a
reference on the fib_info or fib6_info is held. No LPM rule is programmed
yet.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> index 068bf8c71b78c..45d9c3afeb811 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c

[ ... ]

> @@ -36,6 +71,27 @@ struct sparx5_rr_router_leg {
>  	bool vlan_present;
>  };
>  
> +struct sparx5_iaddr {
> +	union {
> +		__be32 ipv4;
> +		struct in6_addr ipv6;
> +	};
> +	enum sparx5_rr_l3_version version;
> +};
> +
> +struct sparx5_rr_fib_key {
> +	struct sparx5_iaddr addr;
> +	u32 prefix_len;
> +	u32 tb_id; /* Routing table type: RT_TABLE_* */

[Severity: Low]
This isn't a bug, but is "Routing table type" the right description for
this field?

sparx5_rr_to_fib4_key() and sparx5_rr_to_fib6_key() fill it from
fen_info->tb_id and rt->fib6_table->tb6_id. sparx5_rr_fib_info_should_track()
compares it with RT_TABLE_MAIN and RT_TABLE_LOCAL, which are table
identifiers. It can also hold any user table number.

Elsewhere in the driver, "type" means the RTN_* route type from
fib_entry_notifier_info::type, which later patches map to enum
sparx5_rr_fib_type. Would something like "Routing table id" be clearer?
The comment is still unchanged at the end of the series.

> +};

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
Can this allocation failure block route inserts that the driver would
discard anyway?

NOTIFY_BAD is returned before any filtering is done. The
sparx5_rr_fib_info_should_track() and sparx5_rr_fib_info_should_ignore()
checks only run later, in the work item. The FIB core turns NOTIFY_BAD
into an errno and aborts the insert:

net/ipv4/fib_trie.c:fib_table_insert() {
    ...
		err = call_fib_entry_notifiers(net, fib_event, key, plen,
					       new_fa, extack);
		if (err)
			goto out_remove_new_fa;
    ...
}

fib6_add_rt2node() does the same with call_fib6_entry_notifiers(). A
GFP_ATOMIC failure here, or of the rt_arr allocation in
sparx5_rr_fib6_work_init() (via the err_free_work path), can therefore
make "ip route add" fail with -EPERM. That includes routes in user
tables such as "table 100", and IPv6 multicast, link-local and
source-specific routes.

If the same failure happens during the initial dump,
register_fib_notifier() fails. sparx5_rr_router_init() then fails as
well, so even the router legs that were offloaded before this patch are
lost.

The commit message describes the patch as software tracking only and
doesn't mention this. Could the table id and the IPv6 ignore conditions
be checked in the notifier before allocating, so that only routes the
driver actually tracks can be refused? mlxsw and prestera use the same
allocate-then-NOTIFY_BAD pattern. The difference here is that routes the
driver ignores can be refused too.

[Severity: Medium]
What happens if this allocation, or the rt_arr allocation in
sparx5_rr_fib6_work_init(), fails for a FIB_EVENT_ENTRY_DEL?

No work is queued, and the FIB core ignores the notifier result on
delete. fib_notify_alias_delete() and fib6_del_route() do not check the
return value of call_fib_entry_notifiers() or
call_fib6_entry_notifiers(). The kernel removes the route, but the
tracked entry keeps the reference taken in
sparx5_rr_fib_entry_fib4_info_set():

	fib_info_hold(fen4_info->fi);

or the per-sibling fib6_info_hold() in
sparx5_rr_fib_entry_fib6_info_add().

Does this leak the fib_info and keep its nexthop netdev pinned? The
netdev_put() in fib_nh_common_release() only runs from
free_fib_info_rcu(), after fib_clntref reaches zero. IPv6 behaves the
same way through fib6_info_destroy_rcu().

Every route in main and local is tracked, whatever its egress device.
Suppose the DEL came from fib_table_flush() while, for example, a veth
or a tunnel device was being unregistered. Could unregister_netdevice()
then print "waiting for <dev> to become free" until a REPLACE arrives
for the same prefix or the sparx5 router is torn down?

Nothing in the driver seems to resync or revalidate entries after a
dropped DEL. In the final state of the series, the stale entry also
keeps its trap LPM rule installed.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a%40microchip.com
