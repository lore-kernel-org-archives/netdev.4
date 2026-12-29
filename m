Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548467;
	b=XFgTCofald49Ee1Wm8pSyV/A+tBPpeNVJM+QLpRHBT6F9SzHd32DRILqvN1WBZ1Qsnsj
	 im9hi0lDKuOfyAWkBM4J6R94rNDu+tTBoC7WInzgKmM9iGC67rAkn3Ah2mPazHmCeVfS1
	 I+VlfTF8K5ej5XBcvZqSAvSXV245nAvb5A0OJWmvLFRHeIPl23EktE7M12LNSIG3Pa6So
	 yCj0HutkKdjsv1rOsaVCChZAU6hC9u0cgwnFS/JV54ecEBz3T1VyZG1eahxD1SzYhZr6a
	 CEeacZCGBU87jTuk+hHLOhxTILrSQPmaUXWEnMfqwbzDVf68CMDa222mzBEVmsSsOBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548467;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iSdaSmMTaiYig9DLGsKYpkW0rNp7Xbp6/Gk1E4RbVhE=;
	b=P4n8YjclsozaGCd4KZ9hCVQ1IPkE/8L9rGdlHRalUMeUrW2kwZRbZA+LfWXD7VPDAb6L
	 YuO6n792J365P6YASY/aSVjn3px3t28ALb1rhnL4p+IIAJMnby6KVHEZCFT/NXesKiC8z
	 bpD0OOsv3laYY8SCSdlqyZSvtYdvbyoAv0/0ipAAv1TJnQagb8wOsCKs5df66h+1MKGks
	 7XXBJucWbMlEYEU1vVemsgFojhIdYK58O3ZDK+sCFjVvGvuz3z917/yTH3Yg5xVScqg9D
	 eCmcAzM4+dGcS+5+A2zlB4Fdmx3O/295OaEP1Gm7MH/mdE5V2GTGNBcrbt7N/li3E0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Umsxic+b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338CC606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Umsxic+b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F39B1F000D9;
	Tue, 29 Dec 2026 12:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548467;
	bh=iSdaSmMTaiYig9DLGsKYpkW0rNp7Xbp6/Gk1E4RbVhE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Umsxic+bg0vljwNDMwqAMMZajMHsddO+jHwFXS7tM5jK7bngzZ7Mk17+MKkxxrp0C
	 HaCxcgJG91nc1aINd4iBB7C8TtKUVrXnQtuz5ot4LZKi0M8ZxvNAd+AQPKiVd+OEIv
	 U2b6ZTg/6UPvGhJD3rJc0TkDkzpQyDDGjMJoMMG4dmqDqaz0jE7HRzeEbM6KYEX+aq
	 T9TC86hXp9ORrtizEU0QctiaAPSkDklOsW2Ui5QsTUJ7xw4l9qMLnyLvLzn7VElja9
	 2hsgleVxQQGNl8o6ZEfYBv3AKvr5RMTh/kZLl4Y1ofbbQDKv3+WX1wjmXH1Q7th8MX
	 QnFSctmR79LIQ==
Subject: Re: [PATCH net v2 1/8] net: mscc: ocelot: do not offload the link of
 a LAG to another LAG
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 razor@blackwall.org, idosch@nvidia.com, netdev@vger.kernel.org,
 koral.ilgun@adtran.com
Date: Tue, 29 Dec 2026 12:47:45 +0000
Message-ID: <179854846584.2435140.3128044912941757611@kernel.org>
In-Reply-To: <20261227034553.633508-2-koralilgun@gmail.com>
References: <20261227034553.633508-2-koralilgun@gmail.com>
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

Critical: 0 · High: 0 (2) · Medium: 3 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The changelog says that for a LAG of ocelot ports inside
  another LAG 'the bridge forwards in software', but the switch does not…
- [Medium] The patch says a LAG above the inner LAG, and a bridge above
  that, 'work in software', but the switchdev handlers still program…
- [Medium] The changelog claim that 'the outer LAG and a bridge above it
  work in software' does not hold when the outer LAG also has a directly…

Pre-existing issues:
- [High] ocelot_netdevice_lag_changeupper() (ocelot_net.c:1569-1571)
  treats the notifier code returned by ocelot_netdevice_changeupper() as…
- [High] Both LAG walks, ocelot_netdevice_lag_changeupper()
  (ocelot_net.c:1563-1567) and ocelot_netdevice_lag_prechangeupper()…
- [Medium] ocelot_netdevice_lag_prechangeupper() (ocelot_net.c:1609)
  calls ocelot_netdevice_prechangeupper(dev, lower, info), but the…

--

net: mscc: ocelot: do not offload the link of a LAG to another LAG

This patch makes ocelot_netdevice_lag_changeupper() and
ocelot_netdevice_lag_prechangeupper() return NOTIFY_DONE when the upper of a
LAG is itself a LAG. The ports keep the inner LAG as their bond, and the
outer LAG and any bridge above it are meant to work in software. This avoids
leaving ports with a stale bridge pointer or the wrong bond.

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> index 65f9dee62dc5b..7d1b74ee9f717 100644
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c
> @@ -1545,6 +1545,8 @@ static int ocelot_netdevice_changeupper(struct net_device *dev,
>   * If the LAG upper isn't offloaded, ignore its CHANGEUPPER events.
>   * In case the LAG joined a bridge, notify that we are offloading it and can do
>   * forwarding in hardware towards it.
> + * A LAG upper of the LAG is not offloaded: the ports keep this LAG as their
> + * bond, and the LAG upper works in software.

[Severity: Medium]
Is this comment accurate for switchdev attributes and objects? The handlers
in ocelot_net.c still seem to program the state of a bridge above the outer
LAG into the ports of the inner LAG.

ocelot_port_attr_set() and ocelot_port_obj_add() only filter on the context:

	if (ctx && ctx != priv)
		return 0;

ctx is NULL for ordinary bridge notifications, and neither function checks
that the port offloads the originating bridge port. The switchdev helpers,
such as __switchdev_handle_port_attr_set() in net/switchdev/switchdev.c,
recurse through nested LAG lowers.

For example, with bond0{swp0,swp1} -> bond1 -> br0 and vlan_filtering=1:

nbp_vlan_init()
  switchdev_port_attr_set(bond1, BRIDGE_VLAN_FILTERING)
    __switchdev_handle_port_attr_set()    bond1 -> bond0 -> swp0, swp1
      ocelot_port_attr_set()
        ocelot_port_vlan_filtering()
          ocelot_port->vlan_aware = vlan_aware;

swp0 and swp1 become VLAN-aware and members of the bridge VLANs while
ocelot_port->bridge is NULL.

Can this lead to the following?

- ocelot_vlan_prepare() fails a VLAN add with -EBUSY because of hardware
  limits, on a bridge port that is meant to be software only.

- MDB entries are installed with front port masks that point at ports
  outside the forwarding domain.

- When bond1 leaves br0, the VLANs are deleted but VLAN filtering is not
  reset, because ocelot_switchdev_unsync() is only called from
  ocelot_netdevice_bridge_leave(). The ports stay vlan_aware with no PVID,
  and ocelot_port_set_pvid() makes them drop priority-tagged and S-tagged
  frames.

- When bond0 leaves bond1 while bond1 is still bridged, the new check
  returns NOTIFY_DONE. swp0 and swp1 then keep vlan_aware, the PVID, the
  VLAN membership and the MDB bits, since later deletions sent to bond1 no
  longer reach them.

The switchdev recursion predates this patch, but should these handlers also
ignore bridge ports that the port does not offload?

>   */
>  static int
>  ocelot_netdevice_lag_changeupper(struct net_device *dev,
> @@ -1554,6 +1556,9 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
>  	struct list_head *iter;
>  	int err = NOTIFY_DONE;
>  
> +	if (netif_is_lag_master(info->upper_dev))
> +		return NOTIFY_DONE;
> +

[Severity: Medium]
The changelog says that for a bridge above the outer LAG "the bridge forwards
in software". Do the unicast frames that need forwarding reach the CPU with
this early return in ocelot_netdevice_lag_changeupper()?

The ports of the inner LAG now keep ocelot_port->bridge == NULL, so
ocelot_apply_bridge_fwd_mask() in ocelot.c takes the standalone branch:

	mask = ocelot_port_assigned_dsa_8021q_cpu_mask(ocelot,
						       port);

That mask has no front ports, which leaves the CPU port module as the only
possible destination. ocelot_init() adds the CPU port bit to PGID_MC and
PGID_BC, but not to PGID_UC. The only switchdev driver writer of PGID_UC,
ocelot_port_set_ucast_flood(), changes front port bits only:

	ocelot_rmw_rix(ocelot, val, BIT(port), ANA_PGID_PGID, PGID_UC);

ocelot_set_rx_mode() also documents that promiscuous mode is not handled.

Consider an outer hash LAG bridged with another port, and a LAG of ocelot
ports enslaved to the outer LAG. A host behind the inner LAG sends unicast to
a host behind the other bridge port. The destination address is not
whitelisted towards PGID_CPU, so the frame floods to PGID_UC, is masked by
PGID_SRC, and appears to be dropped before the software bridge sees it.

In the other direction, an ocelot port offloading the same bridge would flood
unknown unicast only to offloaded front ports, not to the CPU.

Broadcast such as ARP would still work, so the link could look healthy while
unicast between the hosts is lost. Before this patch, a port that joined an
already bridged outer LAG through ocelot_netdevice_lag_join() was in the
hardware forwarding domain.

The hardware reset value of PGID_UC was not checked here. Is the CPU bit set
there at reset, or is something else needed for software forwarding to work?

[Severity: Medium]
What happens when the outer LAG also has a directly attached ocelot port? The
changelog says "the outer LAG and a bridge above it work in software", but
this return in ocelot_netdevice_lag_changeupper() does not withdraw an
existing offload of the outer LAG.

For example, with bond1 in hash mode:

br0
  swp2
  bond1
    swp3
    bond0{swp0,swp1}

swp3 still runs ocelot_netdevice_lag_join() and
ocelot_netdevice_bridge_join(), which calls switchdev_bridge_port_offload()
for bond1. bond1 is then in the same hardware domain as swp2.

ocelot_xtr_poll_frame() sets offload_fwd_mark on frames received on swp2, so
nbp_switchdev_allowed_egress() in net/bridge/br_switchdev.c suppresses
software egress to bond1:

	return !test_bit(p->hwdom, &cb->fwd_hwdoms) &&
		(!skb->offload_fwd_mark || cb->src_hwdom != p->hwdom);

The hardware LAG for bond1 contains only swp3, so bond0 is not used for that
traffic.

If swp3 loses link or is disabled for TX, ocelot_set_aggr_pgids() finds no
active port for bond1. Is traffic from swp2 to bond1 then lost although bond0
is still up? Before this patch, a port of bond0 could become a member of the
hardware LAG of bond1 and take over.

>  	netdev_for_each_lower_dev(dev, lower, iter) {
>  		struct ocelot_port_private *priv = netdev_priv(lower);
>  		struct ocelot_port *ocelot_port = &priv->port;

[Severity: High]
This is a pre-existing issue that was not introduced by this patch, but does
the rest of this loop in ocelot_netdevice_lag_changeupper() stop after the
first port?

	err = ocelot_netdevice_changeupper(lower, dev, info);
	if (err)
		return notifier_from_errno(err);

ocelot_netdevice_changeupper() already returns notifier_from_errno(err), so
success is NOTIFY_OK, which is 1, and the walk returns after one port. A real
error is encoded twice, and notifier_to_errno() then reads the result as 0.

When an ordinary LAG of ocelot ports joins a bridge, only its first port is
programmed. When the LAG leaves the bridge, only the first port runs the
bridge leave.

A port that joined the LAG while it was already bridged got its own bridge
pointer through ocelot_netdevice_lag_join(). If it is not the first port, can
it keep a dangling ocelot_port->bridge, which
ocelot_single_vlan_aware_bridge() and ocelot_ifh_set_basic() in ocelot.c read
after the bridge is freed?

This appears to be resolved later in the same series by "net: mscc: ocelot:
walk all ports of a bridged LAG and pass on errors".

[Severity: High]
This isn't a bug introduced by this patch, but is it safe to treat every
lower as an ocelot port here? Both ocelot_netdevice_lag_changeupper() and
ocelot_netdevice_lag_prechangeupper() in ocelot_net.c cast
netdev_priv(lower) without calling ocelot_netdevice_dev_check(), then do:

	if (ocelot_port->bond != dev)
		return NOTIFY_OK;

The notifier is registered globally, so for any LAG in the system whose upper
is not a LAG, this reads the private data of another driver, possibly out of
bounds.

The return also ends the whole walk at the first lower that does not match.
If a foreign lower or a nested LAG comes first in the list, the ocelot ports
after it miss the bridge join or leave.

For example, bond1 has the lowers bond0 and swp2, and swp2 joined while bond1
was bridged. When bond1 leaves br0, the walk stops at bond0. Does swp2 then
keep a stale ocelot_port->bridge after the bridge is freed?

This appears to be resolved later in the same series by "net: mscc: ocelot:
walk all ports of a bridged LAG and pass on errors" and "net: mscc: ocelot:
skip the lowers of a LAG that do not offload it".

> @@ -1591,6 +1596,9 @@ ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
>  	struct list_head *iter;
>  	int err = NOTIFY_DONE;
>  
> +	if (netif_is_lag_master(info->upper_dev))
> +		return NOTIFY_DONE;
> +
>  	netdev_for_each_lower_dev(dev, lower, iter) {
>  		struct ocelot_port_private *priv = netdev_priv(lower);
>  		struct ocelot_port *ocelot_port = &priv->port;

[Severity: Medium]
This is a pre-existing issue that was not introduced by this patch, but are
the first two arguments swapped in the call further down in this loop in
ocelot_netdevice_lag_prechangeupper()?

	err = ocelot_netdevice_prechangeupper(dev, lower, info);

The callee takes the port device first and the bridge port device second. The
matching call in ocelot_netdevice_lag_changeupper() passes (lower, dev, info).

When an offloaded LAG bond0 with the port swp0 leaves br0:

ocelot_netdevice_prechangeupper(bond0, swp0, info)
  ocelot_netdevice_pre_bridge_leave(bond0, swp0)
    switchdev_bridge_port_unoffload(swp0, <private data of bond0>, ...)
      br_switchdev_blocking_event()
        br_port_get_rtnl(swp0) returns NULL, event ignored

The bridge port of the LAG is then never unoffloaded. Can this leak its
hardware domain until the bridge is deleted, so that repeated joins and
leaves on one bridge end with -EBUSY from nbp_switchdev_hwdom_set()?

This appears to be resolved later in the same series by "net: mscc: ocelot:
skip the lowers of a LAG that do not offload it".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227034553.633508-1-koralilgun%40gmail.com
