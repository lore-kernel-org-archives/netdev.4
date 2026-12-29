Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548468;
	b=ylRQ2zjX0n0/qyNl2qzJEcQKJlVSnJDa0EKOz5jUALMgONXGY9woLh/plrE7z/RupPl3
	 qBsCNIIxYsEHInWuN0gGBTiQZruWVfBTpCQUsSjO5HNW8w4wlsJdvxItULD11darJ7QFr
	 ZnWCeINSRRYZ5wpMq2wFURMWK2Jk5AMU33PaT3Hv3jzrl0UsaZQ3tXAGpn49bk9F4EPTM
	 B6fdP0feDv993Wtov2L28eGbN/YqmKCyvM++hoNdoQ8mG4V8FgFG1UcuHaPTjpXGOWyL4
	 gt51ZfFvFmXiuIR6/b6k0aNiLXH8zSVPxPddaCWwn2T2tuT7VgxBwBrYfI/4LV6Q7yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548468;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Xs4evf+/QLTCMFexn03/osGUpG/wwfFF+tJfjUJkQIg=;
	b=ZGe4U3G70Wk7swiOIv6yqeWgxoxNOG2lzxwGsQGIA2fycB6YU27Rm9IEmiroeB2xlfUY
	 fSgqgDjjgYByLux7kdp+rXxTaYbJtQVuJ9ZNSvRhJF2yzG/+hw9TnobFPTslExHUzXd1K
	 7ToO/zaEP/iMojd7sTYuL33MhP/mAWyRJVUmtnjNvbELzrf+eFX1A5b4W3t6pk50j1J04
	 UuMI2Z5yxLIFdHMztQPmVA6vsE1HWws7DL5jfTZVKLbNaOquTAhsLu8WxKzLPZ9TOVACO
	 XvowoQ88d47Tc3PLR8w6Vp/ML5qU3oEr2+aKJJlI1ltwiu15UuWfNxlXJDx+E/XXbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8mrLYed;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AAE606A68A
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8mrLYed
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A567A1F000D9;
	Tue, 29 Dec 2026 12:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548468;
	bh=Xs4evf+/QLTCMFexn03/osGUpG/wwfFF+tJfjUJkQIg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R8mrLYedxJ1kLv3Z8InQ1h99r0qcummbeRtU6q8+HSp8WZPKPZcjtKyIxExqiBo2a
	 KyWR7QAPOkfsRovY+yzFIKPOY4kP8tBrH7nhsWzUpXFfscbpAiNofZhR3rGOH48n4Y
	 wmEN3MNwfttPnTYELJaaXRtZPMAgsJBV9bLppZ7O0H6CGvxP3mKoFUxDReS4c/4ob2
	 w/P7hsZ+gNSEPeAbvxksrhO8KMHprSDC68YSmJkAAkn8/tMxgCigRjQyuRN4yBlRdI
	 Ow4mHqJL5bccgezxbUAXD1ZtqtArEq2OJABVmvD3Q9ISaXdTSl96fFsXpKZCeRddWo
	 NDjJ81aIql3HQ==
Subject: Re: [PATCH net v2 2/8] net: mscc: ocelot: refuse to bridge a LAG with
 a port of another switch
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 razor@blackwall.org, idosch@nvidia.com, netdev@vger.kernel.org,
 koral.ilgun@adtran.com
Date: Tue, 29 Dec 2026 12:47:47 +0000
Message-ID: <179854846722.2435140.16556097477185300335@kernel.org>
In-Reply-To: <20261227034553.633508-3-koralilgun@gmail.com>
References: <20261227034553.633508-3-koralilgun@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The changelog and Fixes: tag misstate the history of the
  fault.
- [Medium] ocelot_netdevice_lag_spans_switches() refuses LAGs that cannot
  hit the conflict it guards against, because it looks up each lower's…
- [Low] The changelog gives a false reason for a gap in the new
  restriction.
- [Low] ocelot_netdevice_lag_spans_switches() declares 'struct
  netdev_phys_item_id ppid, lower_ppid;' without an initializer and…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the walks in
  ocelot_netdevice_lag_prechangeupper() and…
- [Medium] This problem wasn't introduced by this patch, but
  ocelot_netdevice_lag_prechangeupper() calls…

--

net: mscc: ocelot: refuse to bridge a LAG with a port of another switch

This commit refuses, in NETDEV_PRECHANGEUPPER and with -EOPNOTSUPP, to add a
LAG to a bridge when an ocelot port offloads the LAG and another lower of the
LAG reports the port parent ID of a different switch. It aims to avoid a stale
bridge pointer in the ocelot ports when the other driver fails its own bridge
join after ocelot has already joined.

> The fault cannot happen yet, because ocelot_netdevice_lag_changeupper()
> ends the walk with NOTIFY_STOP_MASK after the first port that joins, so
> the notifiers after ocelot do not see the event. They saw it until
> commit 41e66fa28fef ("net: mscc: ocelot: use a switch-case statement in
> ocelot_netdevice_event"), and "net: mscc: ocelot: walk all ports of a
> bridged LAG and pass on errors" removes the stop.

[Severity: Medium]
Is this history accurate, and is the Fixes: tag pointing at the right commit?
The text reads as if the fault was live until 41e66fa28fef, and the tag names
dc96ee3730fc from June 2018.

The described failure needs switchdev_bridge_port_offload() to return -EBUSY
from nbp_switchdev_add() in net/bridge/br_switchdev.c. That check came with
2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports
are offloaded") in July 2021:

  dc96ee3730fc  June 2018      bonding support added
  41e66fa28fef  February 2021  notifier chain stop introduced
  2f5dc00f7a3e  July 2021      -EBUSY check introduced

The chain stop was already in place when the -EBUSY check arrived, so was the
described use-after-free ever reachable in mainline?

It seems to become reachable only with "net: mscc: ocelot: walk all ports of a
bridged LAG and pass on errors" later in this series. If this patch is
backported alone, the only effect would be that
ocelot_netdevice_lag_prechangeupper() refuses a mixed LAG that can join a
bridge today.

Could the changelog describe this patch as a prerequisite for the later one,
and could the history and the Fixes: tag be corrected?

> A user sees that a LAG that ocelot offloads and that holds a port of
> another switch can no longer join a bridge.

[ ... ]

> because ocelot cannot tell. A port of another switch that joins the LAG
> after the LAG joined the bridge is not refused, because ocelot gets no
> event for it; if its driver then fails the bridge join, ocelot has
> nothing to undo.

[Severity: Low]
Is it correct that ocelot gets no event here? mscc_ocelot_probe() registers
ocelot_netdevice_nb with register_netdevice_notifier(), so
ocelot_netdevice_event() is called with NETDEV_PRECHANGEUPPER for the foreign
port too.

The event is dropped by the driver's own checks, because the device is neither
an ocelot port nor a LAG master:

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_netdevice_event() {
    ...
		if (ocelot_netdevice_dev_check(dev))
			return ocelot_netdevice_prechangeupper(dev, dev, info);

		if (netif_is_lag_master(dev))
			return ocelot_netdevice_lag_prechangeupper(dev, info);

		break;
    ...
}

This makes the restriction depend on configuration order. Building the mixed
LAG first and then bridging it is refused, while bridging the LAG first and
then adding a foreign port that does not offload it is accepted.

The other order is not mentioned either. An ocelot port that joins a bridged
LAG already holding a foreign port reaches the bridge join without the new
check:

  ocelot_netdevice_lag_join()
    ocelot_netdevice_bridge_join()

The conclusion that ocelot has nothing to undo appears to hold. Could the
changelog say that these events are deliberately ignored, explain why that is
safe, and cover both orders?

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> index 7d1b74ee9f717..7fb32fab9adeb 100644
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c

[ ... ]

> +static bool ocelot_netdevice_lag_spans_switches(struct net_device *dev)
> +{
> +	struct netdev_phys_item_id ppid, lower_ppid;

[Severity: Low]
Can netif_get_port_parent_id() read uninitialized stack bytes from lower_ppid
in ocelot_netdevice_lag_spans_switches()?

When a lower is itself a LAG with two or more ports, the recursive path in
net/core/dev.c compares the whole structure:

net/core/dev.c:netif_get_port_parent_id() {
    ...
		if (!first.id_len)
			first = *ppid;
		else if (memcmp(&first, ppid, sizeof(*ppid)))
			return -EOPNOTSUPP;
    ...
}

Some drivers write only id_len and the leading bytes of id[], for example
adin1110_port_get_port_parent_id():

	ppid->id_len = strnlen(priv->mii_bus_name, MAX_PHYS_ITEM_ID_LEN);
	memcpy(ppid->id, priv->mii_bus_name, ppid->id_len);

lan966x, rocker and dpaa2-switch fill the ID in a similar way.

The refusal decision is not affected, because first is copied from the same
buffer and the stale tail compares equal, but KMSAN could report the read.

Would it make sense to initialize both variables with = { }, as
netdev_port_same_parent_id() does for the same recursive call?

> +	struct net_device *lower, *port_dev = NULL;
> +	struct list_head *iter;

[ ... ]

> +	netdev_for_each_lower_dev(dev, lower, iter) {
> +		if (netif_get_port_parent_id(lower, &lower_ppid, true))
> +			continue;
> +
> +		if (!netdev_phys_item_id_same(&ppid, &lower_ppid))
> +			return true;
> +	}

[Severity: Medium]
Does the recursive lookup in ocelot_netdevice_lag_spans_switches() refuse LAGs
that cannot hit the -EBUSY conflict?

With recurse set to true, a software-only lower reports the parent ID of the
device below it. Consider bond0, offloaded by ocelot and holding swp0, whose
other lower is one of these:

  - a VLAN netdev on top of a port of another switch
  - an inner bond of ports of another switch

Both return the foreign ID, so the helper returns true and
ocelot_netdevice_lag_prechangeupper() fails the bridge join of bond0 with
-EOPNOTSUPP. The same configuration can join a bridge today.

The conflict in nbp_switchdev_add() does not seem possible in these cases.
br_switchdev_port_offload() looks only at the port netdev passed in by the
driver:

	err = netif_get_port_parent_id(dev, &ppid, false);

The in-tree switch drivers that walk a LAG also act only on direct lowers that
are their own ports, for example dsa_user_lag_changeupper():

		if (!dsa_user_dev_check(lower))
			continue;

Could the lookup for the lowers use recurse=false? That would match the
bridge's own check, and a nested LAG of ocelot ports would still cause no
refusal because it would have no parent ID.

> +
> +	return false;
> +}
> +
>  static int
>  ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
>  				    struct netdev_notifier_changeupper_info *info)
>  {

[ ... ]

>  	netdev_for_each_lower_dev(dev, lower, iter) {
>  		struct ocelot_port_private *priv = netdev_priv(lower);
>  		struct ocelot_port *ocelot_port = &priv->port;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
this walk read another driver's private data as struct ocelot_port_private?

Neither ocelot_netdevice_lag_prechangeupper() nor
ocelot_netdevice_lag_changeupper() calls ocelot_netdevice_dev_check() on the
lower before using netdev_priv(). For a foreign lower, the read of the bond
field may also be out of bounds.

Both walks then stop at the first lower that does not match:

		if (ocelot_port->bond != dev)
			return NOTIFY_OK;

For a LAG ordered as foreign lower, then ocelot port, the ocelot port misses
its bridge join or leave. If that port joined while the LAG was already
bridged, ocelot_netdevice_lag_join() has set its bridge pointer:

  LAG leaves the bridge
    ocelot_netdevice_lag_changeupper()
      returns at the foreign lower
      ocelot_netdevice_bridge_leave() is not called for the ocelot port

  bridge is deleted
    ocelot_port->bridge still points to the freed bridge

This appears to be fixed later in the series. "net: mscc: ocelot: walk all
ports of a bridged LAG and pass on errors" adds the type check, and "net:
mscc: ocelot: skip the lowers of a LAG that do not offload it" makes both
walks continue past such lowers.

[Severity: Medium]
This is also a pre-existing issue that this patch did not introduce, but are
the arguments swapped in the call that follows in this same loop of
ocelot_netdevice_lag_prechangeupper()?

		err = ocelot_netdevice_prechangeupper(dev, lower, info);

The callee takes the port first and the bridge port second, while here the
LAG is passed as the port and the physical port as the bridge port.

When an offloaded LAG leaves a bridge, the unoffload then names the physical
port:

  ocelot_netdevice_prechangeupper()
    ocelot_netdevice_pre_bridge_leave()
      switchdev_bridge_port_unoffload()
        br_switchdev_blocking_event()

The physical port is not a bridge port, so the bridge ignores the event:

net/bridge/br.c:br_switchdev_blocking_event() {
    ...
	p = br_port_get_rtnl(dev);
	if (!p)
		goto out;
    ...
}

Does this leave nbp_switchdev_del() uncalled for the LAG's bridge port, with
its hwdom kept busy until the bridge is deleted?

This also appears to be fixed later in the series, where "net: mscc: ocelot:
skip the lowers of a LAG that do not offload it" corrects the argument order.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227034553.633508-1-koralilgun%40gmail.com
