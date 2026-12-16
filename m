Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425092;
	b=3MGDY97FbiNk0Wulaqs7yCr9n9cIZrMT1FXJ4lfht+G+ZZ0JV3LWh98VQ00IniKBUpXl
	 EvcV3nQE0uLJg9Mm62tXEzzSBPxVsG3Wxz8xBMMn+oOUdrCpGY2QDbhV8I+seqwY6wZyZ
	 7YHcf7bd4vxAF6LRLP2h7beiIl2Lq6JgAumiH1ZGQXkl+gHOzvhF3TCJx1Nozf+KbNDkF
	 DQNuktHxZrAbfZPJNGB9h/fyKAdq1Q2wgsDqNaHG52qmml+uYHpiq/0z6bxv/ZgF0jlZi
	 1dc8QzvRjSQvDAUU5irjryJA5upFdSbwacl5umI7W0+GkAZLEhom3wmXGLuZM93iJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425092;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2ZtQbgwLHt4DfxewgTv9cYUKe7CIRntf+TOmqNaUERo=;
	b=Y8gcbBh05C1vC84qzBmMPahcICpJ154csu2zdKk56BZ0s643SLDy1jKn5+cuAXdSk7Z+
	 t0bVlcstKNyDtsneE493aMXhoPM9NDsguOkmHY5BuionMPBFEM702JvhkSUmqhZrDjUwC
	 1fY5ZaMB80BqtjPzJwchBJVb/z9TcShGUj7G8OMxlmXr6XXVNI/TmZJp5I6wzeEUEdf3w
	 wNksJy4dGROnJB27JuayJ7MWyNhwChJgVvB0H7cf8J5PhNUfo/dzJn+5NHtxZ2i57GtFa
	 g11OkDsqfelgoWKRLRHvlNjGcazum/ZE1rZn165xXS3vq+s4vrMve1lRPuQpvIvimwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRRV52ja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C98A606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRRV52ja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81E001F00936;
	Wed, 16 Dec 2026 12:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425092;
	bh=2ZtQbgwLHt4DfxewgTv9cYUKe7CIRntf+TOmqNaUERo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PRRV52jaumCa1HuMUWdC8pTVg14Dl5QU7B5PlsdlxaU+2zM69ZsUlcUID5HbCr6qp
	 dPVnjNbtlHgFPG6zY1/eDOtuUlJihRPMXO92FFpKMbJFrwJMw4updr04/Ah9ssPJcP
	 KB1irgOi/N6t9rotj8t6Zu2d8BNHQ73oFM1DkOBGO6U8GV4vsj3foumxODNcj6r/f8
	 xPQwWIFrjmWR++Y2+RZ+xfjI8sr9DTu0EAglWNG99esdI0/bzFPI8V2acny5SnGrwx
	 Rfe6/FORsXQsvCY28V40a65/SGM8Uudbs9xMPs8m8ruQmrSJwen7hS3W8NFu/nhJWT
	 P21BOgmrS2Gcg==
Subject: Re: [PATCH net 2/6] net: mscc: ocelot: walk all ports of a bridged
 LAG and pass on errors
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Wed, 16 Dec 2026 12:44:51 +0000
Message-ID: <179742509108.3136.5864907896040940346@kernel.org>
In-Reply-To: <20261213194301.3216915-3-koralilgun@gmail.com>
References: <20261213194301.3216915-3-koralilgun@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new predicate ocelot_netdevice_offloads_lag(lower, dev)
  (priv->port.bond == dev, ocelot_net.c:1554) does not do what the…
- [High] In the nested-LAG case, this patch adds a join-error path that
  leaves the earlier ports half-joined, with nothing that ever cleans…
- [High] The patch makes every port of a LAG run
  ocelot_netdevice_bridge_leave() when the LAG leaves a bridge.
- [Medium] ocelot: unrolled-back bridge join on later switchdev notifier
  failure

--

net: mscc: ocelot: walk all ports of a bridged LAG and pass on errors

This commit makes ocelot_netdevice_lag_changeupper() decode the per-port
notifier value with notifier_to_errno(), so that the loop visits every
port of an offloaded LAG. It also skips ocelot ports whose bond is a
different LAG instead of returning at them. It adds
ocelot_netdevice_lag_join_undo() to roll back the earlier ports when a
later port fails to join a bridge.

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> index cfb2d62baee08..85339fafd0e1d 100644
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c
> @@ -1541,6 +1541,38 @@ static int ocelot_netdevice_changeupper(struct net_device *dev,
>  	return notifier_from_errno(err);
>  }
>  
> +static bool ocelot_netdevice_offloads_lag(const struct net_device *dev,
> +					  const struct net_device *bond)
> +{
> +	const struct ocelot_port_private *priv;
> +
> +	if (!ocelot_netdevice_dev_check(dev))
> +		return false;
> +
> +	priv = netdev_priv(dev);
> +
> +	return priv->port.bond == bond;

[Severity: High]

Does this predicate pick the right ports in a nested LAG?

The ports of one inner LAG can end up with different bonds. Say swp0
joins inner, then inner joins outer, then swp1 joins inner:

  swp0: ocelot_netdevice_lag_join(swp0, outer)  -> bond = outer
  swp1: ocelot_netdevice_lag_join(swp1, inner)  -> bond = inner
        (netdev_master_upper_dev_get(inner) is outer, not a bridge,
         so it returns 0 without a bridge join)

When inner later leaves outer, ocelot_netdevice_lag_changeupper(inner)
skips swp0 because its bond is outer. So swp0 never leaves outer and stays
aggregated with it in hardware. swp1 is processed, though:

  ocelot_netdevice_lag_changeupper(inner)
    ocelot_netdevice_changeupper(swp1, inner, info)
      ocelot_netdevice_lag_leave(swp1, outer)
        ocelot_port_lag_leave(ocelot, port, outer)
          ocelot->ports[port]->bond = NULL;

swp1 is still a slave of inner, but it loses its inner LAG offload. Before
this patch the loop returned at swp0 and left swp1 alone. The offloaded
test added later in the series only skips the bridge leave. So
ocelot_port_lag_leave(swp1, outer) still runs at the end of the series.

There is a second case, a bridged outer LAG. Now that the loop visits
every port, each port of an inner LAG that joins a bridged outer LAG runs
ocelot_netdevice_bridge_join(port, outer, br) from
ocelot_netdevice_lag_join(). Before, only the first port did. Is there a
path that runs the matching bridge leave for these ports?

- When outer leaves the bridge, or the bridge is deleted,
  ocelot_netdevice_lag_changeupper(outer) walks only the direct lowers of
  outer. inner is not an ocelot device, so it is skipped.

- When inner leaves outer, this predicate skips the ports whose bond is
  outer.

- When a port leaves inner, ocelot_netdevice_lag_leave(port, inner) finds
  that the master of inner is outer, not a bridge. It returns without a
  bridge leave.

Each such port then keeps ocelot_port->bridge after the bridge is freed.
TX on the port reaches:

  ocelot_ifh_set_basic()
    ocelot_xmit_get_vlan_info(skb, ocelot_port->bridge, &vlan_tci, ...)
      br_vlan_enabled() / br_vlan_get_proto()

ocelot_single_vlan_aware_bridge() also reads the pointer at the next
bridge join or VLAN filtering change of any ocelot port:

	if (!ocelot_port || !ocelot_port->bridge ||
	    !br_vlan_enabled(ocelot_port->bridge))

Until then, these ports stay in the hardware forwarding domain of the
bridge, although they are not bridge ports in software.

The commit message says a port that joined the bridge in
ocelot_netdevice_lag_join() no longer keeps its bridge pointer. Does that
hold for nested LAGs? The first port could already hit this before the
patch, and now every port of the inner LAG can.

> +}
> +
> +static void ocelot_netdevice_lag_join_undo(struct net_device *dev,
> +					   struct net_device *failed,
> +					   struct net_device *bridge)
> +{
> +	struct net_device *lower;
> +	struct list_head *iter;
> +
> +	netdev_for_each_lower_dev(dev, lower, iter) {
> +		if (lower == failed)
> +			break;
> +
> +		if (!ocelot_netdevice_offloads_lag(lower, dev))
> +			continue;
> +
> +		ocelot_netdevice_pre_bridge_leave(lower, dev);
> +		ocelot_netdevice_bridge_leave(lower, dev, bridge);

[Severity: High]

What happens to a port when ocelot_netdevice_bridge_leave() fails here?
The same question applies to the unlink path in
ocelot_netdevice_lag_changeupper(), where the !info->linking continue
drops the per-port leave error.

ocelot_netdevice_bridge_leave() returns early on an unsync error:

	err = ocelot_switchdev_unsync(ocelot, port);
	if (err)
		return err;

	ocelot_port_bridge_leave(ocelot, port, bridge);
	ocelot_bridge_num_put(ocelot, bridge, bridge_num);

So ocelot_port->bridge, bridge_num and the forwarding domain membership
all stay.

A user can trigger this failure deterministically.
ocelot_switchdev_unsync() calls ocelot_port_vlan_filtering(ocelot, port,
false, NULL), and that returns -EBUSY when the port has a VCAP IS1 vlan
modify rule:

	if (filter->ingress_port_mask & BIT(port) &&
	    filter->action.vid_replace_ena) {
		...
		return -EBUSY;
	}

For example, with bond0 = {swp0, swp1} in a VLAN-aware br0:

  tc filter add dev swp1 ingress ... flower ... action vlan modify id X
  ip link set bond0 nomaster
  ip link del br0

The leave of swp1 fails with -EBUSY, the error is ignored, and
__netdev_upper_dev_unlink() ignores the notifier result anyway. swp1
keeps bridge = br0. After br0 is freed, TX on swp1 goes through
ocelot_ifh_set_basic()->ocelot_xmit_get_vlan_info(skb,
ocelot_port->bridge, ...). ocelot_single_vlan_aware_bridge() also
dereferences the pointer. The bridge_num bit of swp1 is never released
either.

The undo has the same gap. If the leave of an earlier port fails here,
for example on a VLAN table timeout, that port keeps br0 after
br_add_if() has freed the bridge port of the LAG.

This root cause in ocelot_netdevice_bridge_leave() also affects single
port leaves, and it existed before this patch. But this commit aims to
close the stale bridge pointer use-after-free for LAG ports, and the new
code depends on bridge_leave succeeding. Should
ocelot_netdevice_bridge_leave() clear the bridge state of the port even
when the unsync fails? Nothing later in the series changes
ocelot_netdevice_bridge_leave() or these call sites.

> +	}
> +}
> +
>  /* Treat CHANGEUPPER events on an offloaded LAG as individual CHANGEUPPER
>   * events for the lower physical ports of the LAG.
>   * If the LAG upper isn't offloaded, ignore its CHANGEUPPER events.
> @@ -1556,18 +1588,18 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
>  	int err = NOTIFY_DONE;
>  
>  	netdev_for_each_lower_dev(dev, lower, iter) {
> -		struct ocelot_port_private *priv;
> +		if (!ocelot_netdevice_offloads_lag(lower, dev))
> +			continue;
>  
> -		if (!ocelot_netdevice_dev_check(lower))
> +		err = ocelot_netdevice_changeupper(lower, dev, info);
> +		if (!info->linking || !notifier_to_errno(err))
>  			continue;
>  
> -		priv = netdev_priv(lower);
> -		if (priv->port.bond != dev)
> -			return NOTIFY_OK;
> +		if (netif_is_bridge_master(info->upper_dev))
> +			ocelot_netdevice_lag_join_undo(dev, lower,
> +						       info->upper_dev);
>  
> -		err = ocelot_netdevice_changeupper(lower, dev, info);
> -		if (err)
> -			return notifier_from_errno(err);
> +		return err;

[Severity: Medium]
A successful join no longer returns a value with NOTIFY_STOP_MASK set.
So the CHANGEUPPER event of the LAG now goes on to the notifiers that
are registered after ocelot_netdevice_nb. What happens to the ocelot
ports when one of those later notifiers fails the join?

Take a LAG that holds an ocelot port and a port of another switchdev
driver, for example a DSA user port that offloads the LAG, and let it
join br0:

  ocelot_netdevice_lag_changeupper(bond0, info)
    ocelot_netdevice_changeupper(swp0, bond0, info)
      ocelot_netdevice_bridge_join(swp0, bond0, br0, extack)
        -> swp0 bridge = br0, bridge_num taken
        switchdev_bridge_port_offload(bond0, ...)
          nbp_switchdev_add()  -> p->ppid = ocelot,
                                  offload_count = 1, hwdom taken
  returns NOTIFY_DONE

  next notifier, e.g. dsa_user_lag_changeupper(bond0, info)
    dsa_port_bridge_join()
      switchdev_bridge_port_offload(bond0, ...)
        nbp_switchdev_add()  -> ppid differs, -EBUSY

__netdev_upper_dev_link() then removes the bond0->br0 link without an
unlink event. br_add_if() frees the bridge port at err5 without calling
nbp_switchdev_del(). ocelot is never told that the join it committed
has been undone. ocelot_netdevice_lag_join_undo() does not help here,
because the failure happens outside the ocelot loop.

So swp0 keeps ocelot_port->bridge = br0, its bridge_num and its place
in the forwarding domain, although bond0 is not a port of br0 in
software. br->busy_hwdoms also keeps the hwdom bit of the freed bridge
port. After ip link del br0, ocelot_single_vlan_aware_bridge() reads
the freed bridge in br_vlan_enabled() at the next bridge join or VLAN
filtering change of an ocelot port. ocelot_xmit_get_vlan_info() reads
it on TX from swp0.

Before this patch, the stop mask kept the other driver from seeing the
event at all. That was broken too, but the join could not fail after
ocelot had committed its state. The commit message lists the later
notifiers seeing each CHANGEUPPER event of the LAG as a user visible
change. It names -EBUSY for a LAG that another switch already offloads,
but only for the case where ocelot is the later notifier.

Nothing later in the series seems to cover this. Should ocelot reject,
in NETDEV_PRECHANGEUPPER, a bridge join of a LAG that has lowers
offloaded by another switchdev driver? Or is there some other way for
ocelot to learn that a later notifier failed the join, so that it can
run the bridge leave for its ports?

[Severity: High]

When info->upper_dev is a LAG rather than a bridge, what cleans up the
ports that joined before the failing one?

Take an inner LAG {swp0, swp1}, both with bond == inner, that joins an
outer LAG which is a port of br0. For swp0:

  ocelot_netdevice_changeupper(swp0, inner, info)
    ocelot_netdevice_lag_join(swp0, outer, ...)
      ocelot_port_lag_join()                  -> swp0 bond = outer
      ocelot_netdevice_bridge_join(swp0, outer, br0, extack)
                                              -> swp0 bridge = br0,
                                                 bridge_num,
                                                 offload of outer

The join of swp1 can then fail in several ways: -ENOMEM from the
GFP_ATOMIC MDB replay, -ETIMEDOUT from the VLAN table, or a deterministic
-EBUSY from ocelot_port_vlan_filtering() when swp1 has a vlan modify
rule. In that case, the rollback in ocelot_netdevice_lag_join() for swp1
calls ocelot_port_lag_leave(ocelot, port, bond) with bond == outer. That
sets the bond of swp1 to NULL instead of restoring inner.

The loop then returns the error without an undo for swp0.
__netdev_upper_dev_link() removes the inner->outer link and sends no
unlink event. In software, swp0 is now a slave of a standalone inner. In
hardware, it is still aggregated as part of outer and still in the
forwarding domain of br0.

Can anything later clear that state?

- Events on outer walk only its direct lowers.

- ocelot_netdevice_lag_leave(swp0, inner) finds no bridge master for
  inner.

- ocelot_netdevice_pre_lag_leave() never unoffloads outer.

After ip link del br0, swp0->bridge dangles. ocelot_xmit_get_vlan_info()
reads it on TX, and so does ocelot_single_vlan_aware_bridge(). The
offload_count and hwdom of the outer bridge port also leak.

Before this patch, the loop stopped after the first port with a success
value and the link stayed, so this half-joined state could not be reached
this way.

The commit message says "no undo runs" for a LAG upper and points to the
cover letter for the nested LAG limits. Does that cover the stale bridge
pointer, and the forwarding between swp0 and br0, that result?

>  	}
>  
>  	return NOTIFY_DONE;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213194301.3216915-1-koralilgun%40gmail.com
