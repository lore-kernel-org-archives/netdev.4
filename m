Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548470;
	b=qA1bx1H2/JChBvzafiaLAbjyWE0La5DjvTjf51BsKdSXxlPMevgJuK25Ef1LX2AzIQ1+
	 fzsApMhVqcRdRz7x56WZO5WTHiL6xiEB1aJFsuROzhOPuM7SIasMpAHepPi+fr52GDpay
	 6ybKdpuf6XacZH3+wDW0zTt6KnMZaS2HdF9huboLRI1GbRZDBYE5BizRPOBFkI1HsjhvP
	 8UxtKN3htt070GNslh8MqibRu3uDc6GWS9SJjWAOrQcAr6mJsyTaet07NiVhe2P2c6pTg
	 p36LpMpmwEsRV2vT/H0s3+FlxbitS66YiFzhyRm1WWJpEe3PI+Pmw+xsOsdUp/mKZMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548470;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ka+G7hxe1Q//TfV80MEyFffhAlAk/9T6amgS1wC/PG4=;
	b=QhWlkVADAtS7QMsqE7xZ6r+TpfuKJlEMipyheuE+DJ+rGQR08YVe795UGzt2FnT6/vNS
	 nGplFTQY3eKGOydldIgDQv5r4BZpwmN87oHR2KzMGyApWMnXFKesi/B+ox5EZT6VroT8f
	 jY+Hf9s913m1viKPmlo2MUm/DjgNTvZIGuR6xyRXcfQyMbHcJsImrNeAbNjQyFMTnc08m
	 AIn3f3BYCRQ6/XQ8C/ToFx902P+K60MaFyIb8AmDw8Y/YrAJqs6aPLjXqnom3yP4/1b52
	 jcp9dALk7eOvUgydF7SNCMvYh/PVbE1+5LwAez47HCO8OFyC/Zutsc+/uN7jjl6/ZQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9Q57rzI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E88606A684
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9Q57rzI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091101F000DA;
	Tue, 29 Dec 2026 12:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548469;
	bh=Ka+G7hxe1Q//TfV80MEyFffhAlAk/9T6amgS1wC/PG4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h9Q57rzI7xeF96M4ewufEimyyx2RWWEDhH2mo0+VRT7hbAJlVZv5VBG/OGubeaznb
	 v/0Cd3OYi3wzZoGEgX8j0cfrmK9YikWS8ejzFCtsQDXq3EVM7aPlqJU1DCZ77mYWGv
	 zFk829pvK3yMF6qPg37E5A7PqViG8AdicObVz8arXQ8KNYFHEi+2/njyOcqwkPKaKX
	 l8p+eDI3LqXcWp9eWirBHPVqEz8iJcsLua779RSWVxeP+V6ZMTOF/ANMN47HJXC3ZH
	 X5EXDVDvUdTSH+kCpaDMGik8S61kYAbHg0BbH01H/16PkPnnwH3texsQ6wK3yw/rtl
	 vZejpYBpvBhCA==
Subject: Re: [PATCH net v2 3/8] net: mscc: ocelot: walk all ports of a bridged
 LAG and pass on errors
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 razor@blackwall.org, idosch@nvidia.com, netdev@vger.kernel.org,
 koral.ilgun@adtran.com
Date: Tue, 29 Dec 2026 12:47:48 +0000
Message-ID: <179854846857.2435140.1659560961227250792@kernel.org>
In-Reply-To: <20261227034553.633508-4-koralilgun@gmail.com>
References: <20261227034553.633508-4-koralilgun@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 3 (1) · Medium: 0 (5) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] At this commit, ocelot_netdevice_lag_changeupper() and
  ocelot_netdevice_lag_prechangeupper() in…
- [High] At this commit, a LAG port whose ocelot_port_bridge_join() fails
  in ocelot_add_vlan_unaware_pvid() keeps ocelot_port->bridge,…

Confirmed issues, not fixed yet:
- [High] At this commit, ocelot_netdevice_bridge_leave() returns early
  when ocelot_switchdev_unsync() fails, before…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ocelot_port_mdb_add() in drivers/net/ethernet/mscc/ocelot.c frees the…
- [Medium] This problem wasn't introduced by this patch, but at this
  commit ocelot_netdevice_pre_lag_leave() unoffloads the LAG bridge port…
- [Medium] This problem wasn't introduced by this patch, but at this
  commit ocelot_bridge_num_put() tests '!ocelot_bridge_num_find()'.
- [Medium] This problem wasn't introduced by this patch, but at this
  commit ocelot_netdevice_lag_prechangeupper() calls…
- [Medium] This problem wasn't introduced by this patch, but when a port
  leaves a VLAN-aware bridge, ocelot_switchdev_unsync() calls…
- [Medium] This problem wasn't introduced by this patch, but a rejected
  bridge join of a LAG with several ports can leave the MAC ageing…

--

net: mscc: ocelot: walk all ports of a bridged LAG and pass on errors

This commit makes ocelot_netdevice_lag_changeupper() continue past a port
that handled the event and return join errors unchanged. It adds
ocelot_netdevice_lag_join_undo() to roll back the ports that joined a bridge
before a later port failed. Both LAG walks now check that a lower is an ocelot
port offloading the LAG before reading its private data.

> - Each port unoffloads the LAG in ocelot_netdevice_pre_lag_leave() when
>   it leaves the LAG, so the second one hits WARN_ON(!p->offload_count)
>   in nbp_switchdev_del().

[Severity: Medium]
This is a pre-existing issue, but can the same warning still be reached when
the TX type of the LAG is not hash, for example an active-backup bond?

In that case ocelot_port_lag_join() returns -EOPNOTSUPP before it records the
bond, and ocelot_netdevice_lag_join() in
drivers/net/ethernet/mscc/ocelot_net.c reports success without a bridge join:

	err = ocelot_port_lag_join(ocelot, port, bond, info, extack);
	if (err == -EOPNOTSUPP)
		/* Offloading not supported, fall back to software LAG */
		return 0;

When such a port leaves the bond while the bond is in a bridge,
ocelot_netdevice_pre_lag_leave() doesn't check whether the port offloaded the
bond:

ocelot_netdevice_pre_lag_leave()
  ocelot_netdevice_pre_bridge_leave()
    switchdev_bridge_port_unoffload()
      ...
        nbp_switchdev_del()
          WARN_ON(!p->offload_count)

ocelot_netdevice_lag_leave() then also runs ocelot_netdevice_bridge_leave()
for a bridge the port never joined.

The later patch in this series "net: mscc: ocelot: leave a LAG only for a
port that offloads it" adds a bond check to both functions.

> A later port can now fail its join, for example with -ENOMEM from the
> GFP_ATOMIC MDB replay, and __netdev_upper_dev_link() then removes the
> link without an unlink event.

[Severity: High]
This isn't a bug introduced by this patch, but does the error path of
ocelot_port_mdb_add() leave a freed entry on the ocelot->multicast list?

drivers/net/ethernet/mscc/ocelot.c:ocelot_port_mdb_add() {
	...
		list_add_tail(&mc->list, &ocelot->multicast);
	...
	pgid = ocelot_mdb_get_pgid(ocelot, mc);
	if (IS_ERR(pgid)) {
		...
		devm_kfree(ocelot->dev, mc);
		return PTR_ERR(pgid);
	}
	...
}

Both a new and an existing entry are on the list at this point, and there is
no list_del() before the devm_kfree(). The next ocelot_multicast_get() walks
through the freed node, and the next list_add_tail() can write into it.

ocelot_mdb_get_pgid() can fail with -ENOMEM. It also returns -ENOSPC once L2
multicast entries (neither IPv4 nor IPv6) with enough distinct port masks have
used up the nonreserved multicast PGIDs.

There is a related question about ocelot_port_mdb_del(). It calls
ocelot_pgid_free(ocelot, mc->pgid) before getting the new PGID:

	pgid = ocelot_mdb_get_pgid(ocelot, mc);
	if (IS_ERR(pgid))
		return PTR_ERR(pgid);
	mc->pgid = pgid;

If ocelot_mdb_get_pgid() fails here, does mc->pgid keep pointing to a pgid
whose reference was already dropped?

Neither function is changed by the end of this series.

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> index 7fb32fab9adeb..563424fdc19c6 100644
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c
> @@ -1553,6 +1553,26 @@ static bool ocelot_netdevice_offloads_lag(const struct net_device *dev,
>  	return priv->port.bond == bond;
>  }
>  
> +/* The walk of ocelot_netdevice_lag_changeupper() ends at the first lower
> + * that is not an ocelot port whose bond is @dev, so each lower before
> + * @failed is such a port.
> + */
> +static void ocelot_netdevice_lag_join_undo(struct net_device *dev,
> +					   struct net_device *failed,
> +					   struct net_device *bridge)
> +{
> +	struct net_device *lower;
> +	struct list_head *iter;
> +
> +	netdev_for_each_lower_dev(dev, lower, iter) {
> +		if (lower == failed)
> +			return;

[Severity: High]
Is the failed port always clean when ocelot_netdevice_lag_join_undo() stops
here?

ocelot_port_bridge_join() in drivers/net/ethernet/mscc/ocelot.c sets the
bridge pointer, the bridge number and the forwarding masks before its last
step, which can fail:

	ocelot_port->bridge = bridge;
	ocelot_port->bridge_num = bridge_num;

	ocelot_apply_bridge_fwd_mask(ocelot, true);
	...
	return ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);

If the bridge is VLAN-unaware and ocelot_add_vlan_unaware_pvid() fails, for
example with -ENOMEM or a VLAN table timeout, ocelot_netdevice_bridge_join()
goes to err_join. That label skips ocelot_port_bridge_leave(), so all of this
state stays set.

With this patch the error reaches __netdev_upper_dev_link(), which removes the
link without an unlink event, so nothing cleans up the port afterwards.

Once the bridge is deleted, can ocelot_single_vlan_aware_bridge() then call
br_vlan_enabled(ocelot_port->bridge) on freed memory? The port can also stay
in the hardware forwarding domain of a bridge it is not in.

The later patch in this series "net: mscc: ocelot: clear the bridge of a port
whose bridge join fails" clears this state in ocelot_port_bridge_join().

> +
> +		ocelot_netdevice_pre_bridge_leave(lower, dev);
> +		ocelot_netdevice_bridge_leave(lower, dev, bridge);

[Severity: Medium]
This is a pre-existing issue, but the new undo now also reaches
ocelot_bridge_num_put() for each undone port. Is the test in that helper
inverted?

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_bridge_num_put() {
	...
	if (!ocelot_bridge_num_find(ocelot, bridge_dev))
		clear_bit(bridge_num, &ocelot->bridges);
}

ocelot_bridge_num_find() returns -1 when no port uses the bridge, and the
bridge number, possibly 0, when one does.

So the bit is never cleared when the last port leaves. When one of two ports
leaves bridge number 0, bit 0 is cleared while the number is still in use.

The next bridge then also gets number 0, and ocelot_vlan_unaware_pvid()
returns the same reserved VID for both. Can two VLAN-unaware bridges end up
sharing one FDB domain this way?

The later patch in this series "net: mscc: ocelot: free the number of a
bridge that no port uses" changes the test to "< 0".

[Severity: Medium]
This problem wasn't introduced by this patch, but does the leave sequence used
here leak the reserved VID membership when the bridge is VLAN-aware?

ocelot_switchdev_unsync() calls ocelot_port_vlan_filtering(false) while
ocelot_port->bridge is still set, which adds the port to the reserved VID:

	else if (ocelot_port->bridge)
		err = ocelot_add_vlan_unaware_pvid(ocelot, port,
						   ocelot_port->bridge);

ocelot_port_bridge_leave() then removes that membership only for a
VLAN-unaware bridge:

	if (!br_vlan_enabled(bridge))
		ocelot_del_vlan_unaware_pvid(ocelot, port, bridge);

If the port later joins a VLAN-aware bridge with a different number, only the
VID of the new number is removed, so the old ocelot_bridge_vlan entry stays.

ocelot_port_find_native_vlan() doesn't skip reserved VIDs, although
ocelot_port_num_untagged_vlans() does. Can the stale entry then be programmed
as the native VLAN, so that the real native VLAN leaves the port tagged?

This is still the case at the end of the series.

[Severity: Medium]
This is a pre-existing issue, but should a rejected LAG join also restore the
switch-wide ageing time?

ocelot_switchdev_sync() applies the ageing time of the new bridge for each
port that joins:

	ageing_time = br_get_ageing_time(bridge_dev);
	ocelot_port_attr_ageing_set(ocelot, port, ageing_time);

This ends up in ocelot_set_ageing_time(), which writes ANA_AUTOAGE, a register
shared by all ports of the switch.

If the switch already offloads br0, a LAG joins br1 with a different ageing
time, and a later port of the LAG fails its join, the undo runs the normal
leave. Neither ocelot_switchdev_unsync() nor ocelot_port_bridge_leave()
restores the previous value.

Does br0 then age its FDB entries with the period of br1 until the ageing time
is written again? This is still the case at the end of the series.

> +	}
> +}
> +
>  /* Treat CHANGEUPPER events on an offloaded LAG as individual CHANGEUPPER
>   * events for the lower physical ports of the LAG.
>   * If the LAG upper isn't offloaded, ignore its CHANGEUPPER events.
> @@ -1573,15 +1593,18 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
>  		return NOTIFY_DONE;
>  
>  	netdev_for_each_lower_dev(dev, lower, iter) {
> -		struct ocelot_port_private *priv = netdev_priv(lower);
> -		struct ocelot_port *ocelot_port = &priv->port;
> -
> -		if (ocelot_port->bond != dev)
> +		if (!ocelot_netdevice_offloads_lag(lower, dev))
>  			return NOTIFY_OK;

[Severity: High]
Should this be a continue, both here and in
ocelot_netdevice_lag_prechangeupper()?

With the return, ocelot ports listed after a lower that doesn't offload the
LAG are never visited. A hash LAG whose first lower is a plain NIC is one
example. ocelot_netdevice_lag_spans_switches() accepts it, because it skips
lowers without a port parent ID.

For such a LAG, the three problems listed in the changelog seem to remain
reachable:

- ocelot ports after the NIC don't join the bridge with the LAG, but
  ocelot_set_aggr_pgids() still selects them, so frames to the LAG are
  dropped.

- A skipped port that later leaves the LAG unoffloads a bridge port it never
  offloaded, which hits WARN_ON(!p->offload_count) in nbp_switchdev_del().

- If swp0 joins bond0 while bond0 is already in br0,
  ocelot_netdevice_lag_join() sets its bridge pointer. When bond0 leaves br0,
  the walk returns at the NIC and swp0 keeps the pointer. After br0 is
  deleted, ocelot_single_vlan_aware_bridge() reads freed memory.

The changelog does say that each walk still returns at the first lower that
fails the test, but it cites the follow-up patch only for the hwdom leak.

The later patch in this series "net: mscc: ocelot: skip the lowers of a LAG
that do not offload it" replaces both returns with continue and adds the
matching check to ocelot_netdevice_lag_join_undo().

>  
>  		err = ocelot_netdevice_changeupper(lower, dev, info);
> -		if (err)
> -			return notifier_from_errno(err);
> +		if (!info->linking || !notifier_to_errno(err))
> +			continue;

[Severity: High]
What happens to a port whose leave fails when the walk goes on here?

ocelot_netdevice_bridge_leave() returns before the bridge pointer is cleared:

	err = ocelot_switchdev_unsync(ocelot, port);
	if (err)
		return err;

	ocelot_port_bridge_leave(ocelot, port, bridge);
	ocelot_bridge_num_put(ocelot, bridge, bridge_num);

An example that fails every time:

- bond0 with swp0 and swp1 joins a VLAN-aware bridge
- an offloaded ingress tc flower "vlan modify" rule is added on swp1
- bond0 leaves the bridge

ocelot_port_vlan_filtering(false) then finds the filter with vid_replace_ena
set and returns -EBUSY, so ocelot_port->bridge of swp1 stays set.

After the bridge is deleted, can ocelot_single_vlan_aware_bridge() and, on
transmit, ocelot_xmit_get_vlan_info() read the freed bridge through this
pointer?

ocelot_netdevice_lag_join_undo() also ignores the return value of
ocelot_netdevice_bridge_leave(), and no unlink event follows in that case.

The later patch in this series "net: mscc: ocelot: leave the bridge if VLAN
filtering stays on" makes the leave log the error and always complete.

> +
> +		if (netif_is_bridge_master(info->upper_dev))
> +			ocelot_netdevice_lag_join_undo(dev, lower,
> +						       info->upper_dev);
> +
> +		return err;
>  	}
>  
>  	return NOTIFY_DONE;
> @@ -1654,10 +1677,7 @@ ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
>  	}
>  
>  	netdev_for_each_lower_dev(dev, lower, iter) {
> -		struct ocelot_port_private *priv = netdev_priv(lower);
> -		struct ocelot_port *ocelot_port = &priv->port;
> -
> -		if (ocelot_port->bond != dev)
> +		if (!ocelot_netdevice_offloads_lag(lower, dev))
>  			return NOTIFY_OK;
>  
>  		err = ocelot_netdevice_prechangeupper(dev, lower, info);

[Severity: Medium]
This is a pre-existing issue, but are the first two arguments swapped in this
call? The prototype takes the port first and the bridge port second:

static int
ocelot_netdevice_prechangeupper(struct net_device *dev,
				struct net_device *brport_dev,
				struct netdev_notifier_changeupper_info *info)

When a LAG leaves a bridge, the unoffload then names the lower port, which is
not a bridge port. br_port_get_rtnl() returns NULL in
br_switchdev_blocking_event() and the event is ignored.

The changelog mentions the resulting hwdom leak. Are the offload count and the
replayed VLAN and MDB objects of the LAG also left behind?

A remaining PVID can also keep the driver's own reclassify filter installed.
Can that make the following ocelot_netdevice_bridge_leave() fail with -EBUSY?

The later patch in this series "net: mscc: ocelot: skip the lowers of a LAG
that do not offload it" corrects the argument order.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227034553.633508-1-koralilgun%40gmail.com
