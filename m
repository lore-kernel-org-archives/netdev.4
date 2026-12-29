Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548471;
	b=alxt2L2QH8KQkhM6pa00hIJppy3/60j5+DtMxHvxLrGKIxhZKeXF1mcvgp30/ayHvyV0
	 rqTT6lJaxTs1tKoHfEJ0711DUn6RmCE6ZvD0CoMaUzIUeFsVFml9dWMtQTLaEYn8DvTCM
	 MxAFbjwFXQ6xCLWvyv3zRsC3/bLEkA3E5QxRea2LdQJuSyU06NAD1Ya24tQPI4xmPbfnx
	 RzX6iQ9cTRRlwhHpMFXD7+fhzxrZnrPAypjzg2CVWoUXvaVvLFR1pFcyH60AjUfKIPYlb
	 c6+QOtiEStyu3N2H9mWOrQMCit/ChqR2+yOVzbu1WQ0rQFpn+LrNuwB6KDRGs6Tx4Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548471;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SWqFmUyun7aB9YVMWrTYWtoxvfak3dx4Xyli+GD2Cpk=;
	b=iKqKcqm4LHzZyj8ZyIR1R6uMNjKjth6vN2AqZb/CvLsDIrsfOkgstk5Nh5meU3rObo5O
	 WaW12w93wmIjwUDucEEixjr07438bBeB22/cyWgxEiD8sE/3pHwbQ5S3inUzvNHpCZyGv
	 /y173sLnUEebohfB49ME1/wqW38GxVaO0tNtu4mRnYevE6h4ME0zA3aiStP5xDg8Ew2zd
	 uimObQrUPlRfkK59QIGPEQmxu3RATeuTgDoXWRtuIZihE6UOYvzsB1PVAjKIaPAL04aFR
	 ZUA61w9ZM3qBjzTgYRHMbN4fpasOXSlGo/BVkvR3U+RhzfSoP66ZaaVAfMoG8NMNCTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nap0XQRY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E072606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nap0XQRY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E7A1F000DA;
	Tue, 29 Dec 2026 12:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548471;
	bh=SWqFmUyun7aB9YVMWrTYWtoxvfak3dx4Xyli+GD2Cpk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nap0XQRY+cMf6UCPgxNZsBoa4X1EhSvEa6ZcOJPyRVRdTWcR4GmJCHsFKAtGX39fQ
	 +RWkFQUDQ1FDCjm/EW2I3h/CJtId/fKKhkQsc6OuDCJ61esIT/UQY2ZgwAKH25gaQQ
	 lXZVaw/gM8Xyg+jvwvlRc7WnYbf/mKtbHIKwWKQO7Frw9W2aSJMsfBXlAB8e8f390r
	 Cz99vHnLfhvllqExO2B9MbJW/6yVnNv69rwuZEYUMt7wdbQ8Fbmkpe/+RWfUJEtH3s
	 fDzo47V83IeeWAZc014mF/0ZmaUoD3o/LfVHvTFK8kaeJ9tx4ie9yIFDCqi3LaU6BW
	 31Zv7Y44nJ4zQ==
Subject: Re: [PATCH net v2 4/8] net: mscc: ocelot: skip the lowers of a LAG
 that do not offload it
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 razor@blackwall.org, idosch@nvidia.com, netdev@vger.kernel.org,
 koral.ilgun@adtran.com
Date: Tue, 29 Dec 2026 12:47:50 +0000
Message-ID: <179854847001.2435140.10070221997328921547@kernel.org>
In-Reply-To: <20261227034553.633508-5-koralilgun@gmail.com>
References: <20261227034553.633508-5-koralilgun@gmail.com>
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

Critical: 0 · High: 0 (4) · Medium: 2 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The new 'continue' in ocelot_netdevice_lag_changeupper() makes
  ocelot offload a bridged hash LAG whose first lower is a plain NIC,…
- [Medium] If the last ocelot port leaves a LAG that is still a bridge
  port, the LAG keeps its hwdom.

Pre-existing issues:
- [High] At this commit, an ocelot port in a LAG it does not offload
  (non-hash tx_type, so port.bond stays NULL) is skipped by the LAG…
- [High] At this commit, ocelot_netdevice_bridge_leave() returns early
  when ocelot_switchdev_unsync() fails, for example with -EBUSY while a…
- [High] At this commit, ocelot_port_bridge_join() sets
  ocelot_port->bridge and bridge_num and programs the PGID_SRC masks…
- [High] This problem wasn't introduced by this patch, but
  ocelot_port_mdb_add() frees the ocelot_multicast entry with…
- [Medium] At this commit, ocelot_bridge_num_put() tests
  '!ocelot_bridge_num_find()', but the helper returns -1 when no port…
- [Medium] This problem wasn't introduced by this patch, but a port that
  leaves a VLAN-aware bridge stays a member of the bridge's reserved VID…

--

net: mscc: ocelot: skip the lowers of a LAG that do not offload it

This commit makes the LAG changeupper, prechangeupper and join-undo walks
skip a lower that does not offload the LAG, instead of ending the walk at that
lower. It also corrects the argument order in the prechangeupper walk, so that
the unoffload names the LAG as the bridge port and the lower as the port.

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> index 563424fdc19c6..cbfb99e839a37 100644
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c

[ ... ]

> @@ -1568,6 +1567,9 @@ static void ocelot_netdevice_lag_join_undo(struct net_device *dev,
>  		if (lower == failed)
>  			return;

[Severity: High]
This is a pre-existing issue, but does the failed port always undo its own
partial bridge join before ocelot_netdevice_lag_join_undo() stops at it?

In drivers/net/ethernet/mscc/ocelot.c, ocelot_port_bridge_join() sets the
bridge pointer and programs the forwarding masks before its last step, which
can fail:

	ocelot_port->bridge = bridge;
	ocelot_port->bridge_num = bridge_num;

	ocelot_apply_bridge_fwd_mask(ocelot, true);
	...
	return ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);

For a VLAN-unaware bridge, that step can return -ENOMEM or a VLAN table access
timeout. The err_join path of ocelot_netdevice_bridge_join() then only calls
ocelot_bridge_num_put().

Can the port then stay in the hardware forwarding domain of a bridge it did
not join, and keep a bridge pointer that is read after the bridge is deleted?

This looks to be resolved later in the series by "net: mscc: ocelot: clear the
bridge of a port whose bridge join fails".

>  
> +		if (!ocelot_netdevice_offloads_lag(lower, dev))
> +			continue;
> +
>  		ocelot_netdevice_pre_bridge_leave(lower, dev);
>  		ocelot_netdevice_bridge_leave(lower, dev, bridge);

[Severity: High]
This isn't a bug introduced by this patch, but can
ocelot_netdevice_bridge_leave() in drivers/net/ethernet/mscc/ocelot_net.c
leave the port with a stale bridge pointer?

	err = ocelot_switchdev_unsync(ocelot, port);
	if (err)
		return err;

	ocelot_port_bridge_leave(ocelot, port, bridge);
	ocelot_bridge_num_put(ocelot, bridge, bridge_num);

ocelot_switchdev_unsync() calls ocelot_port_vlan_filtering(), which returns
-EBUSY while a tc VLAN-modify rule (vid_replace_ena) exists on the port.
ocelot_port_bridge_leave() is then skipped, so the port keeps
ocelot_port->bridge, its bridge number and its place in the forwarding domain.

Once the bridge is deleted, would the TX path and
ocelot_single_vlan_aware_bridge() read the freed bridge net_device?

This looks to be resolved later in the series by "net: mscc: ocelot: leave the
bridge if VLAN filtering stays on".

[Severity: Medium]
This is a pre-existing issue, but is the test in ocelot_bridge_num_put() in
drivers/net/ethernet/mscc/ocelot_net.c inverted for most bridge numbers?

	if (!ocelot_bridge_num_find(ocelot, bridge_dev))
		clear_bit(bridge_num, &ocelot->bridges);

ocelot_bridge_num_find() returns -1 when no port uses the bridge, and the
bridge number otherwise.

When the last port leaves, the result is -1 and the number is never freed.
When one port leaves bridge number 0 while another port still uses it, the
result is 0 and the number is freed too early.

Could two VLAN-unaware bridges then get the same number, share a reserved VID
and lose FDB isolation?

This looks to be resolved later in the series by "net: mscc: ocelot: free the
number of a bridge that no port uses".

[Severity: Medium]
This problem wasn't introduced by this patch, but does a port that leaves a
VLAN-aware bridge stay a member of the reserved VID of that bridge?

ocelot_switchdev_unsync() disables VLAN filtering while the port still has its
bridge pointer, so ocelot_port_vlan_filtering() in
drivers/net/ethernet/mscc/ocelot.c adds the port to the reserved VID:

	else if (ocelot_port->bridge)
		err = ocelot_add_vlan_unaware_pvid(ocelot, port,
						   ocelot_port->bridge);

ocelot_port_bridge_leave() then removes that membership only for a
VLAN-unaware bridge:

	if (!br_vlan_enabled(bridge))
		ocelot_del_vlan_unaware_pvid(ocelot, port, bridge);

With vlan_filtering=1, the entry stays in ocelot->vlans and in the hardware
VLAN table. The PGID_SRC masks still isolate the port, so this does not open
forwarding between bridges.

However, ocelot_port_find_native_vlan() does not skip reserved VIDs. If the
port later joins a VLAN-aware bridge with a different bridge number, can the
stale entry be picked as the native VLAN and the wrong VID be written to
REW_PORT_VLAN_CFG?

>  	}
> @@ -1594,7 +1596,7 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
>  
>  	netdev_for_each_lower_dev(dev, lower, iter) {
>  		if (!ocelot_netdevice_offloads_lag(lower, dev))
> -			return NOTIFY_OK;
> +			continue;

[Severity: High]
This is a pre-existing issue, but should the LAG leave handlers in
drivers/net/ethernet/mscc/ocelot_net.c skip the same ports as this walk?

For a LAG with a non-hash tx_type, such as an active-backup bond,
ocelot_port_lag_join() returns -EOPNOTSUPP before it sets port->bond. The port
is skipped here and never joins the bridge of the LAG.

If that port is then removed from the still-bridged LAG with
"ip link set swp0 nomaster", both leave handlers only test whether the bond
has a bridge master:

ocelot_netdevice_pre_lag_leave()
  ocelot_netdevice_pre_bridge_leave()
    switchdev_bridge_port_unoffload()

ocelot_netdevice_lag_leave()
  ocelot_netdevice_bridge_leave()

Can this hit WARN_ON(!p->offload_count) in nbp_switchdev_del(), or drop an
offload count that another driver holds on the LAG?

Can the bridge leave also hit WARN_ON(bridge_num < 0) in
ocelot_vlan_unaware_pvid(), or reach clear_bit(-1, &ocelot->bridges) in
ocelot_bridge_num_put()?

This looks to be resolved later in the series by "net: mscc: ocelot: leave a
LAG only for a port that offloads it".

[Severity: Medium]
Can this continue in ocelot_netdevice_lag_changeupper() lose bridged broadcast
traffic toward a LAG that also has a plain NIC as a lower?

Take a balance-xor or 802.3ad bond0 with lowers {plain NIC, swp1}, bridged
with swp0. The NIC has no port parent ID, so
ocelot_netdevice_lag_spans_switches() does not refuse the link.

Before this patch the walk returned at the NIC, bond0 kept hwdom 0, and the
bridge could forward to it in software. Now swp1 joins the bridge and bond0
gets the hwdom of swp0.

If swp1 then loses link, or 802.3ad selects the aggregator of the NIC,
lag_tx_active becomes false for swp1. ocelot_set_aggr_pgids() in
drivers/net/ethernet/mscc/ocelot.c then adds no port back:

	ac &= ~bond_mask;
	...
	if (num_active_ports)
		ac |= BIT(aggr_idx[i % num_active_ports]);

The hardware has no egress port for the LAG, but ocelot_xtr_poll_frame() still
sets offload_fwd_mark on frames from swp0. nbp_switchdev_allowed_egress() in
net/bridge/br_switchdev.c then rejects bond0:

	return !test_bit(p->hwdom, &cb->fwd_hwdoms) &&
		(!skb->offload_fwd_mark || cb->src_hwdom != p->hwdom);

Are broadcast and unknown L2 multicast frames from swp0 then dropped although
the NIC link still works?

The same happened before when an ocelot port was the first lower, but this
patch extends it to the order where the NIC comes first. The changelog does
not mention this case.

>  
>  		err = ocelot_netdevice_changeupper(lower, dev, info);

[Severity: High]
This problem wasn't introduced by this patch, but can ocelot_port_mdb_add() in
drivers/net/ethernet/mscc/ocelot.c leave a freed entry on ocelot->multicast?

A new entry is linked before the PGID allocation, and the error path frees it
without a list_del():

	list_add_tail(&mc->list, &ocelot->multicast);
	...
	pgid = ocelot_mdb_get_pgid(ocelot, mc);
	if (IS_ERR(pgid)) {
		...
		devm_kfree(ocelot->dev, mc);
		return PTR_ERR(pgid);
	}

An entry that was already on the list takes the same path.
ocelot_mdb_get_pgid() can return -ENOMEM, or -ENOSPC once L2 multicast entries
with distinct port sets have used all the nonreserved PGIDs.

Would the next MDB add or delete then read freed memory when
ocelot_multicast_get() walks the list?

	if (ether_addr_equal(mc->addr, addr) && mc->vid == vid)

This is reachable with "bridge mdb add", and through the MDB replay when a
port joins a LAG that is already bridged and has MDB entries.
ocelot_migrate_mc() has the same error path.

>  		if (!info->linking || !notifier_to_errno(err))
> @@ -1678,9 +1680,9 @@ ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
>  
>  	netdev_for_each_lower_dev(dev, lower, iter) {
>  		if (!ocelot_netdevice_offloads_lag(lower, dev))
> -			return NOTIFY_OK;
> +			continue;
>  
> -		err = ocelot_netdevice_prechangeupper(dev, lower, info);
> +		err = ocelot_netdevice_prechangeupper(lower, dev, info);

[Severity: Medium]
Is the hwdom of the LAG still leaked if the last ocelot port leaves the LAG
before the LAG leaves the bridge?

With bond0 {plain NIC, swp1} bridged with swp0, "ip link set swp1 nomaster"
goes through:

ocelot_netdevice_pre_lag_leave()
  ocelot_netdevice_pre_bridge_leave()
    switchdev_bridge_port_unoffload()
      nbp_switchdev_del()
        nbp_switchdev_hwdom_put()

offload_count drops to 0, but bond0 is still a bridge port, so
nbp_switchdev_hwdom_put() in net/bridge/br_switchdev.c finds bond0 itself on
the list and returns before clear_bit():

	/* leaving is no longer in the port list. */
	list_for_each_entry(p, &br->port_list, list) {
		if (p->hwdom == leaving->hwdom)
			return;
	}

When bond0 later leaves the bridge, no lower has bond0 as its bond, so this
loop in ocelot_netdevice_lag_prechangeupper() unoffloads nothing. If no other
port of the bridge has that hwdom, does it stay busy until the bridge is
deleted?

In the meantime bond0 holds only the NIC but keeps the hwdom of swp0. Does
nbp_switchdev_allowed_egress() then reject marked frames from swp0 that the
bridge should forward to bond0 in software?

The assumption in nbp_switchdev_hwdom_put() predates this patch and already
affects a LAG of only ocelot ports. A LAG whose first lower is a plain NIC
kept hwdom 0 before, and the continue in ocelot_netdevice_lag_changeupper()
now exposes it to this path.

The changelog says "the bridge frees the hwdom of a LAG of ocelot ports that
leaves it". Could it mention that this does not cover a LAG whose ocelot ports
left first?

>  		if (err)
>  			return err;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227034553.633508-1-koralilgun%40gmail.com
