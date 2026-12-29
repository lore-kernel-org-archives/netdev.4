Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548472;
	b=I4kReR2q/QtyRaXF76Sng/oBzBG0YaCnIGkdcASTVrf/YVBZXXqjI0YHKgOEEZZYHWCq
	 vuyo6l0CgHVIQRrS+m/is0kiXpZXrYXeCfd6KtkVnufx1RMTw45GWHmX7hqSaBQJRt5ey
	 3+ZnOd0ld5lBqKNxR+P1TfAxPijtkAaAtVGsb5PpVZ/jwzuCE1sgArzuEsU/Ndb7QwCb8
	 t64ChgGTpac47zR3Cyi6ZEuNh+2K405BsXqadr37rQOUNhpcU6tosbFvRHc2W5rzb9CFk
	 Ea9FOmo4f6lD6hJR1vQ0bYKViECDYz1HQgT1G81bmiWAGgsu+dlyubWhFAPCUIpQJXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548472;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fv4jWQmNrPEgzQKJ0YYjuMEfFQFTcM8fdI5Tls6wGrM=;
	b=2YEEG8WIM+j86fKmf2FGWVcLmInyWcEw6IbST/C+EttFRxoG6eQPR8urr31h1xM5dE3U
	 ks/6LjeyjrRlboarvrhlGpPMwFWvrtVDe6lihZxEEyh2smO4aJBtmZ2Iw1aMf53yN9c6f
	 pSYwa7ZqDKcd0U7d2Sz86fpdNtg1m68Nswna/PlgYAn4K8ypjwK2WmrDaAR2EMTg8xzL2
	 eVZnxLNTsiZGm4NEq0HR/2BMfZJBtF2FR5VpIhoSvMNzy08dJqGjdwu6qHmiUInJ8Llw/
	 6N12y2NKgFxybBxI+nKV6tsimnyqCwCoZq3VTKHMSU3wPA6pR7Ha0ohxL1Votw36OVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIg8AncZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3E1606A685
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIg8AncZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD4631F000D9;
	Tue, 29 Dec 2026 12:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548472;
	bh=fv4jWQmNrPEgzQKJ0YYjuMEfFQFTcM8fdI5Tls6wGrM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QIg8AncZPuu6k7cRHP/MFbuFh3MFqd5pLrJQdu2aMZsjYXwPSUez2pEOorJ8cKIfz
	 Km9fxoGeUw5ScvibQMZnFBuzt7y2vBZraCrJhDOSAkayJodP3r8yYMJ0/8IcMtSyXJ
	 W/y5cfZJ//Uc5F0vV9ZmREf2xoj2N8aG2O1iF3RDjUDK/cNmObH0VwL7LH7QSmDb07
	 +pwpv/LqpnswmxirjTzw0pMBRIhtR0VcxHmjn+tV6tG01I8Areba5cfb68hJfgEESS
	 R+/ifF8USxYn584/gf7gkJLKVQhIGAOXvU/Cx51VgJxuw9yWxEMiqnZGRtmE4ZC17R
	 owK4+NZOHuDdg==
Subject: Re: [PATCH net v2 5/8] net: mscc: ocelot: leave a LAG only for a port
 that offloads it
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 razor@blackwall.org, idosch@nvidia.com, netdev@vger.kernel.org,
 koral.ilgun@adtran.com
Date: Tue, 29 Dec 2026 12:47:51 +0000
Message-ID: <179854847126.2435140.5216480736776757627@kernel.org>
In-Reply-To: <20261227034553.633508-6-koralilgun@gmail.com>
References: <20261227034553.633508-6-koralilgun@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (2) · Medium: 0 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The new early returns in ocelot_netdevice_pre_lag_leave() and
  ocelot_netdevice_lag_leave() skip the only code that removes bridge…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ocelot_bridge_num_put() tests !ocelot_bridge_num_find(), and that…
- [High] This problem wasn't introduced by this patch, but
  ocelot_netdevice_bridge_leave() returns early when…
- [Medium] This problem wasn't introduced by this patch, but
  mscc_ocelot_probe() registers the port netdevs through…
- [Medium] This problem wasn't introduced by this patch, but while an
  ocelot port is in a software-fallback LAG under a bridge, its hardware…

--

net: mscc: ocelot: leave a LAG only for a port that offloads it

This commit makes ocelot_netdevice_pre_lag_leave() and
ocelot_netdevice_lag_leave() return early when the bond of the port is not
the LAG that it leaves. A port in a software fallback LAG then no longer runs
an unbalanced bridge port unoffload, or a bridge leave for a bridge that it
never joined.

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> index cbfb99e839a37..ff839a93b7224 100644
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c
> @@ -1484,8 +1484,12 @@ static int ocelot_netdevice_lag_join(struct net_device *dev,
>  static void ocelot_netdevice_pre_lag_leave(struct net_device *dev,
>  					   struct net_device *bond)
>  {
> +	struct ocelot_port_private *priv = netdev_priv(dev);
>  	struct net_device *bridge_dev;
>  
> +	if (priv->port.bond != bond)
> +		return;
> +

[Severity: High]
Do this early return and the matching one in ocelot_netdevice_lag_leave()
also skip the only code that removes bridge state from a port leaving a
bridged software fallback LAG?

The port has a NULL bond, but the bridge's switchdev attributes and objects
still reach it. switchdev_handle_port_attr_set() and
switchdev_handle_port_obj_add() recurse from the bond to its ocelot lowers,
and ocelot_port_attr_set() and ocelot_port_obj_add() in ocelot_net.c filter
only on ctx:

	if (ctx && ctx != priv)
		return 0;

For example:

  - swp0 is in an active-backup bond0, so ocelot_port_lag_join() returns
    -EOPNOTSUPP and the bond of the port stays NULL
  - bond0 joins br0 with vlan_filtering=1, and swp0 gets VLAN awareness, the
    bridge PVID, VLAN membership and the VCAP IS1 reclassify rule
  - swp0 leaves bond0, and both functions return early

Before this patch, the leave was unbalanced but it did clean up the port:

ocelot_netdevice_pre_lag_leave()
  switchdev_bridge_port_unoffload()
    br_switchdev_port_unoffload()
      nbp_switchdev_unsync_objs()    <- deleted the VLANs and MDBs

ocelot_netdevice_lag_leave()
  ocelot_netdevice_bridge_leave()
    ocelot_switchdev_unsync()        <- reset VLAN filtering, port flags
                                        and STP state

With this patch, does swp0 become standalone while it keeps the VLAN
awareness, the bridge PVID, the VLAN and MDB entries, the IS1 rule, the last
STP state and any changed bridge port flags? bond0 stays a bridge port, so
the bridge sends no deletion for swp0.

Some effects that seem possible from reading the source:

  - ocelot_port_set_mac_address() programs the MAC address that bonding
    restores only in OCELOT_STANDALONE_PVID, while untagged frames are still
    classified to the old bridge PVID. If that address differs from the bond
    address, can unicast to the port fail to reach the host?

  - The next bridge join can fail with -EBUSY, because
    ocelot_port_vlan_filtering() in ocelot.c finds the leftover IS1 rule:

	if (filter->ingress_port_mask & BIT(port) &&
	    filter->action.vid_replace_ena) {
		...
		return -EBUSY;
	}

  - The stale port bits in ocelot->vlans keep the port a member of VLANs
    that a later bridge never configured on it.

The changelog says that skipping ocelot_port_lag_leave() "changes no switch
state", but it does not mention the skipped bridge cleanup.

Could the switchdev handlers ignore a port that does not offload the bridge
port, or could the leave path still undo this per-port state without touching
offload_count and bridge_num?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
ocelot_port_attr_set() and ocelot_port_obj_add() in ocelot_net.c program a
port that offloads neither the LAG nor the bridge?

When a port is in a non-hash LAG and the LAG joins a VLAN-aware bridge, both
handlers apply the STP state, VLAN filtering, bridge flags, VLANs and MDBs to
the port. The only filter is the ctx check quoted above, and normal bridge
notifications have a NULL ctx.

ocelot_port_vlan_filtering() then makes the port VLAN-aware with the bridge
PVID, while ocelot_apply_bridge_fwd_mask() still treats it as standalone
because its bridge pointer is NULL.

Would an offload check in these handlers keep the port in standalone mode for
the whole time that it is in the LAG? That would also make the new early
returns safe.

>  	bridge_dev = netdev_master_upper_dev_get(bond);
>  	if (!bridge_dev || !netif_is_bridge_master(bridge_dev))
>  		return;

[Severity: Medium]
This isn't a bug introduced by this patch, but can the direct bridge leave
path have the same imbalance for a port that is enslaved during probe?

mscc_ocelot_probe() in ocelot_vsc7514.c makes the ports visible before it
registers the notifier:

	err = mscc_ocelot_init_ports(pdev, ports);
	...
	register_netdevice_notifier(&ocelot_netdevice_nb);

If userspace adds swp0 directly to br0 in between, the driver misses
NETDEV_CHANGEUPPER and never runs ocelot_netdevice_bridge_join().
register_netdevice_notifier() replays only the registration and up events.

When swp0 later leaves br0, ocelot_netdevice_prechangeupper() unoffloads the
bridge port without checking that the port joined:

	if (netif_is_bridge_master(info->upper_dev) && !info->linking)
		ocelot_netdevice_pre_bridge_leave(dev, brport_dev);

Does this hit WARN_ON(!p->offload_count) in nbp_switchdev_del(), and does
ocelot_netdevice_changeupper() then run ocelot_netdevice_bridge_leave() for a
bridge that the port never joined?

The LAG variant of this window looks safe with this patch, because the bond
is NULL.

> @@ -1502,6 +1506,9 @@ static int ocelot_netdevice_lag_leave(struct net_device *dev,
>  	struct net_device *bridge_dev;
>  	int port = priv->port.index;
>  
> +	if (ocelot_port->bond != bond)
> +		return 0;
> +
>  	ocelot_port_lag_leave(ocelot, port, bond);
>  
>  	bridge_dev = netdev_master_upper_dev_get(bond);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but is the
test in ocelot_bridge_num_put() in ocelot_net.c correct for the leaves that
still reach it?

	if (!ocelot_bridge_num_find(ocelot, bridge_dev))
		clear_bit(bridge_num, &ocelot->bridges);

ocelot_bridge_num_find() in ocelot.c returns the bridge number, or -1 if no
port is in the bridge. The test is therefore true only while bridge number 0
is still in use, and unused numbers are never released.

For example, swp0 and swp1 are in VLAN-unaware br0 with number 0, and swp1
leaves:

ocelot_netdevice_bridge_leave()
  ocelot_bridge_num_put()
    ocelot_bridge_num_find()         <- finds swp0, returns 0
    clear_bit(0, &ocelot->bridges)   <- br0 is still active

Can the next VLAN-unaware bridge then also get number 0, so that
ocelot_vlan_unaware_pvid() returns the same reserved VID for both bridges and
FDB isolation between them is lost?

This appears to be fixed later in the series by the commit "net: mscc:
ocelot: free the number of a bridge that no port uses".

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but what
happens when ocelot_switchdev_unsync() fails in
ocelot_netdevice_bridge_leave() in ocelot_net.c?

	err = ocelot_switchdev_unsync(ocelot, port);
	if (err)
		return err;

	ocelot_port_bridge_leave(ocelot, port, bridge);
	ocelot_bridge_num_put(ocelot, bridge, bridge_num);

If a port of a VLAN-aware bridge has a tc vlan modify rule,
ocelot_port_vlan_filtering() returns -EBUSY and the last two calls are
skipped. An -ENOMEM from ocelot_vlan_member_add() has the same effect.

On the LAG path, ocelot_port_lag_leave() has already cleared the bond, and
ocelot_netdevice_changeupper() discards the return value of
ocelot_netdevice_lag_leave(). The unlink completes, but the port keeps its
bridge pointer, its bridge number and its place in the hardware forwarding
domain.

After the bridge is deleted, can ocelot_single_vlan_aware_bridge() in
ocelot.c read freed memory through the stale pointer?

	if (!ocelot_port || !ocelot_port->bridge ||
	    !br_vlan_enabled(ocelot_port->bridge))
		continue;

This appears to be fixed later in the series by the commit "net: mscc:
ocelot: leave the bridge if VLAN filtering stays on".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227034553.633508-1-koralilgun%40gmail.com
