Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548474;
	b=l8KxUja18zdolETAKVaTapb/le7gXxajTtEq+CYiOLYuTdO5fD65XuO1GW9jnk3EQP4L
	 ZJvLx8QBLMa9qtnQVWqEF/m8+nDScfq7V/GfSsueVuz+84/jHhHt8aJEcynC0F/SDVL9j
	 QaFbtYmFSuMhMLFmSH+ha4QhZbzzPBtOvU8hprBAd1gmzNtCaQtzNwGrmUDWfurgNpJlP
	 VGnyNfGZWW1F4eb1anBN/hy9plZr9xx9TTYw0UXzkOg0xH9gILPC4ZGuz0ANJeNA9CSxX
	 k4WHDDVeX8EUcqnhTV4HyzagyAIKLQbD4bgHdBQuuWqNs+8715d7cL7Ws35pErwnnJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548474;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aRJ7xope4ejTgzbZzu7TxJ+GtXCnIA/gnN455n4EbIQ=;
	b=5qgnwnjuNjyohft3E3IFx5c0avsCYOHZFTw8cVZe+cfvJOy9dvuMDmvVT+mUx97WNEHI
	 mgbYXWr8Wx06H6LhClOxuQvQdUkFPMe5wPWo3TLYzZpCR9OKfOhHqofAVNusm0DsVVLCq
	 l1E+r2Jzr3NxJHtF7GImLRtZl3wI9PGUjOBQdANmuH1xMr4qLoArzHpefKrZFK3oy5brj
	 l52uNXeMsSTSAOdSZOCr+39oJgMhCB7/g1DsKITQKvtfdlrNph1IjVgcX44k2fwWWjCxn
	 OITgEEMD3yII/pIY2116Zbvu0nuI3BGxwxmDhLBZZEkFmkmiHmDmrjiR5YhShfSnDKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OonRZPO/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6D4606A686
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OonRZPO/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7281F000D9;
	Tue, 29 Dec 2026 12:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548473;
	bh=aRJ7xope4ejTgzbZzu7TxJ+GtXCnIA/gnN455n4EbIQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OonRZPO/XREQ0zJ4lmPcs51rTasBxcgS7sgRHX14F+1FczBOQTij16BN8Kzn+f0o4
	 9Y/reAtjDb4LCSWvJrBmhryRwGUlzwhaTEP3yrDf2G+GUxWMd+hFNjuejPsN2JNqgy
	 KyU4Sx6X/e91pN2RRr1Dqd2QnNLGH0ds8A6MyiTDJAPiwcs69XZzf+HuVycpEhb9Er
	 XXMIeJm7YsBCd37D4i9xYdf/7TnG2ovBqGpw5YnJaswqZuyiKrlREKCmDLho8ZvCq3
	 Tzqw1Pw6OcYDG0JRVzCDePmEIMsCiqarj6zatlwUl9mjKYlJd04kLi9YUt3zpRG+/b
	 FabKVI3pTXcDg==
Subject: Re: [PATCH net v2 6/8] net: mscc: ocelot: leave the bridge if VLAN
 filtering stays on
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 razor@blackwall.org, idosch@nvidia.com, netdev@vger.kernel.org,
 koral.ilgun@adtran.com
Date: Tue, 29 Dec 2026 12:47:52 +0000
Message-ID: <179854847260.2435140.3180247528065085655@kernel.org>
In-Reply-To: <20261227034553.633508-7-koralilgun@gmail.com>
References: <20261227034553.633508-7-koralilgun@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 (6) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] When ocelot_port_vlan_filtering(ocelot, port, false, NULL)
  fails in ocelot_switchdev_unsync(), the patched…
- [Low] After this patch, ocelot_netdevice_bridge_leave()
  (drivers/net/ethernet/mscc/ocelot_net.c) is still declared int but…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ocelot_port_bridge_join() (drivers/net/ethernet/mscc/ocelot.c) stores…
- [Medium] This problem wasn't introduced by this patch, but
  ocelot_bridge_num_put() in drivers/net/ethernet/mscc/ocelot_net.c…
- [Medium] This problem wasn't introduced by this patch, but the
  err_switchdev_sync unwind in ocelot_netdevice_bridge_join()…
- [Medium] This problem wasn't introduced by this patch, but a port that
  leaves a VLAN-aware bridge keeps a stale untagged membership in the…
- [Medium] This problem wasn't introduced by this patch, but
  ocelot_port_vlan_filtering() (drivers/net/ethernet/mscc/ocelot.c)…
- [Medium] This problem wasn't introduced by this patch, but
  ocelot_port_attr_set() (drivers/net/ethernet/mscc/ocelot_net.c)…
- [Medium] This problem wasn't introduced by this patch, but
  ocelot_port_bridge_leave() (drivers/net/ethernet/mscc/ocelot.c)…
- [Low] This problem wasn't introduced by this patch, but on a bridge
  leave ocelot_switchdev_unsync() sets the STP state to…
- [Low] This problem wasn't introduced by this patch, but
  ocelot_ifh_set_basic() (drivers/net/ethernet/mscc/ocelot.c) reads…

--

net: mscc: ocelot: leave the bridge if VLAN filtering stays on

This commit makes ocelot_netdevice_bridge_leave() log a failure of
ocelot_port_vlan_filtering() and finish the leave instead of returning early.
The port flags, STP state, bridge pointer and bridge number are now reset on
that path, which closes a use-after-free read of the deleted bridge. The
changelog notes that the port stays VLAN-aware after such a leave.

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> index ff839a93b7224..10f6956ee6f22 100644
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c
> @@ -1339,14 +1339,12 @@ static int ocelot_switchdev_unsync(struct ocelot *ocelot, int port)
>  	int err;
>  
>  	err = ocelot_port_vlan_filtering(ocelot, port, false, NULL);

[Severity: Medium]
This is a pre-existing issue, but does a port that leaves a VLAN-aware bridge
keep a stale untagged membership in the reserved VID of that bridge?

ocelot_switchdev_unsync() makes this call while ocelot_port->bridge is still
set, so the reserved VID is added for the bridge being left:

drivers/net/ethernet/mscc/ocelot.c:ocelot_port_vlan_filtering() {
	...
	else if (ocelot_port->bridge)
		err = ocelot_add_vlan_unaware_pvid(ocelot, port,
						   ocelot_port->bridge);
	...
}

The matching delete is skipped, because the bridge is VLAN-aware:

drivers/net/ethernet/mscc/ocelot.c:ocelot_port_bridge_leave() {
	...
	if (!br_vlan_enabled(bridge))
		ocelot_del_vlan_unaware_pvid(ocelot, port, bridge);
	...
}

Suppose the port later joins a VLAN-aware bridge with a different bridge
number, and has one untagged VLAN and at least one tagged VLAN.
ocelot_port_num_untagged_vlans() skips reserved VIDs, but
ocelot_port_find_native_vlan() does not.

Can ocelot_port_find_native_vlan() then return the stale entry, so that the
real native VLAN leaves the port tagged?

[Severity: Medium]
This isn't a bug introduced by this patch, but should the -EBUSY check in
ocelot_port_vlan_filtering() exclude the driver's own reclassify filter?

drivers/net/ethernet/mscc/ocelot.c:ocelot_port_vlan_filtering() {
	...
	list_for_each_entry(filter, &block->rules, list) {
		if (filter->ingress_port_mask & BIT(port) &&
		    filter->action.vid_replace_ena) {
	...
}

ocelot_update_vlan_reclassify_rule() installs a filter with
action.vid_replace_ena = true and id.tc_offload = false for each VLAN-aware
port with a PVID, and the loop matches it as well.

With ports that have a PVID, "ip link set br0 type bridge vlan_filtering 0"
is then refused by the driver, and the error text names vlan modify rules
even if none were configured.

The kernel-doc of ocelot_update_vlan_reclassify_rule() says the rule needs to
be deleted if the port becomes VLAN-unaware, but the transition is refused
before that deletion can run.

The changelog mentions a separate patch for this, "net: mscc: ocelot: allow a
VLAN filtering change on a port with a PVID". The function is unchanged at the
end of this series.

[Severity: Medium]
This is a pre-existing issue, but should ocelot_port_attr_set() in
drivers/net/ethernet/mscc/ocelot_net.c propagate the error of this same
function?

	case SWITCHDEV_ATTR_ID_BRIDGE_VLAN_FILTERING:
		ocelot_port_vlan_filtering(ocelot, port, attr->u.vlan_filtering,
					   extack);
		break;

The return value is dropped and err stays 0, so br_vlan_filter_toggle() keeps
a vlan_filtering change that the driver rejected.

For example, take ocelot ports in a VLAN-aware br0 and a VLAN-unaware br1.
Enabling vlan_filtering on br1 reports success although the driver returned
-EBUSY.

Two VLAN-aware bridges then exist. Would later leaves fail in
ocelot_single_vlan_aware_bridge(), and reach the new error path here, without
any tc rule on the port?

> -	if (err)
> -		return err;
>  
>  	ocelot_clear_brport_flags(ocelot, port);

[Severity: Medium]
This isn't a bug introduced by this patch, but is the same reset missing from
the error path of ocelot_netdevice_bridge_join()?

ocelot_switchdev_sync() writes the inherited bridge port flags and the STP
state before it calls ocelot_port_vlan_filtering(), which can fail. The unwind
does not restore them:

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_netdevice_bridge_join() {
	...
err_switchdev_sync:
	switchdev_bridge_port_unoffload(brport_dev, priv,
					&ocelot_switchdev_nb,
					&ocelot_switchdev_blocking_nb);
err_switchdev_offload:
	ocelot_port_bridge_leave(ocelot, port, bridge);
	...
}

It never calls ocelot_clear_brport_flags(), never sets the STP state to
forwarding, and never resets vlan_aware.

For example, a port joins a LAG that is already a forwarding, learning port of
a second VLAN-aware bridge. ocelot_port_bridge_join() passes its check because
it runs before the new bridge pointer is stored, and then
ocelot_port_vlan_filtering() returns -EBUSY.

Does the port end up standalone with hardware address learning still enabled?

>  
>  	ocelot_bridge_stp_state_set(ocelot, port, BR_STATE_FORWARDING);

[Severity: Low]
This is a pre-existing issue, but can a port that STP was blocking forward in
the old bridge for a short time here?

ocelot_port->bridge still points to the old bridge at this point, so
ocelot_bridge_stp_state_set()->ocelot_apply_bridge_fwd_mask() programs the
port into the PGID_SRC masks of that bridge:

drivers/net/ethernet/mscc/ocelot.c:ocelot_get_bridge_fwd_mask() {
	...
		if (ocelot_port->stp_state == BR_STATE_FORWARDING &&
		    ocelot_port->bridge == bridge)
			mask |= BIT(port);
	...
}

The bridge pointer is cleared only later, in a separate fwd_domain_lock
section in ocelot_port_bridge_leave().

A successful leave already used this order, and the failed leave now uses it
too. Would clearing the bridge pointer before setting the forwarding state
avoid a brief L2 loop on, for example, "ip link set swpX nomaster" for a
blocked port?

>  
> -	return 0;
> +	return err;
>  }

[ ... ]

> @@ -1441,7 +1439,8 @@ static int ocelot_netdevice_bridge_leave(struct net_device *dev,
>  
>  	err = ocelot_switchdev_unsync(ocelot, port);
>  	if (err)
> -		return err;
> +		netdev_err(dev, "Failed to disable VLAN filtering: %pe\n",
> +			   ERR_PTR(err));

[Severity: Medium]
Does this leave a standalone port with VLAN-aware settings that nothing resets
later?

If a tc "vlan modify" rule exists on the port, ocelot_port_vlan_filtering()
returns -EBUSY before it clears ocelot_port->vlan_aware and
ANA_PORT_VLAN_CFG. ocelot_port_bridge_leave() then clears the bridge pointer
and programs the port from the stale flag.

On egress, ocelot_port_manage_port_tag() selects this mode for a port without
untagged VLANs:

	tag_cfg = OCELOT_PORT_TAG_TRUNK;

The enum documents it as "all VLANs are egress-tagged", while
ocelot_xmit_get_vlan_info() injects VID 0 for a port without a bridge and
relies on VID 0 being stripped. Host frames probably leave with a VID 0 tag,
although this was not checked on hardware.

On ingress, ocelot_port_set_pvid() is called with a NULL pvid_vlan and sets
the drop bits for priority-tagged and 802.1ad-tagged frames:

	if (!pvid_vlan && ocelot_port->vlan_aware)
		val = ANA_PORT_DROP_CFG_DROP_PRIO_S_TAGGED_ENA |
		      ANA_PORT_DROP_CFG_DROP_PRIO_C_TAGGED_ENA |
		      ANA_PORT_DROP_CFG_DROP_S_TAGGED_ENA;

Nothing retries the reset when the tc rule is deleted. A later join to a
bridge with a default PVID, which is the default bridge configuration, also
fails:

ocelot_netdevice_bridge_join()
  switchdev_bridge_port_offload()
    replays the PVID VLAN, and ocelot_update_vlan_reclassify_rule() adds the
    driver's own vid_replace_ena filter
  ocelot_switchdev_sync()
    ocelot_port_vlan_filtering()
      returns -EBUSY because of that filter

The unwind leaves vlan_aware set, so each retry fails the same way.

The changelog describes this state and points to the separate patch "net: mscc:
ocelot: allow a VLAN filtering change on a port with a PVID" for the rejoin
failure, but that patch is not in this series.

Could the leave force the standalone VLAN configuration, or could a port
without a bridge be treated as VLAN-unaware when the tag mode and drop bits
are chosen? Alternatively, could the recovery patch be included before this
one?

[Severity: Low]
This isn't a bug, but with this return gone, ocelot_netdevice_bridge_leave()
returns 0 on every path while it is still declared int.

ocelot_netdevice_changeupper() still assigns the result to err and passes it
to notifier_from_errno(). ocelot_netdevice_lag_leave() still propagates it,
although its only caller ignores the value.

Could both functions become void?

>  
>  	ocelot_port_bridge_leave(ocelot, port, bridge);

[Severity: Medium]
This isn't a bug introduced by this patch, but ocelot_port_bridge_leave() in
drivers/net/ethernet/mscc/ocelot.c ignores the result of
ocelot_del_vlan_unaware_pvid().

If the VLAN table access times out during a leave from a VLAN-unaware bridge,
the software membership is not updated:

drivers/net/ethernet/mscc/ocelot.c:ocelot_vlan_member_del() {
	...
	err = ocelot_vlant_set_mask(ocelot, vid, portmask);
	if (err)
		return err;

	vlan->portmask = portmask;
	...
}

The port then keeps its untagged membership in the reserved VID of the old
bridge.

If it later joins a VLAN-aware bridge with a different number and mixes one
untagged VLAN with tagged VLANs, can ocelot_port_find_native_vlan() pick this
entry instead of the configured native VLAN?

[Severity: High]
This is a pre-existing issue, but can the bridge pointer also go stale when a
join fails, because that path never gets to ocelot_port_bridge_leave()?

drivers/net/ethernet/mscc/ocelot.c:ocelot_port_bridge_join() {
	...
	ocelot_port->bridge = bridge;
	ocelot_port->bridge_num = bridge_num;
	...
	return ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);
}

If ocelot_add_vlan_unaware_pvid() fails with -ENOMEM or -ETIMEDOUT, the
pointer and number are not undone. ocelot_netdevice_bridge_join() then takes
the label that skips the leave:

err_join:
	ocelot_bridge_num_put(ocelot, bridge, bridge_num);
	return err;

After the bridge is deleted, would ocelot_single_vlan_aware_bridge() and
ocelot_xmit_get_vlan_info() read the freed net_device?

The last patch of this series, "net: mscc: ocelot: clear the bridge of a port
whose bridge join fails", fixes this.

[Severity: Low]
This is a pre-existing issue, but is the lockless read of ocelot_port->bridge
on the transmit path an unannotated data race with this call?

drivers/net/ethernet/mscc/ocelot.c:ocelot_ifh_set_basic() {
	...
	ocelot_xmit_get_vlan_info(skb, ocelot_port->bridge, &vlan_tci,
				  &tag_type);
	...
}

ocelot_port_bridge_join() and ocelot_port_bridge_leave() write the pointer
with plain stores under fwd_domain_lock. The transmit path does not take that
lock, and RTNL does not exclude transmission.

No concrete use-after-free was found here, since the pointer is read once and
the leave clears it before the bridge device is freed. A frame sent during a
join or leave may be built from the old or the new bridge state.

Would READ_ONCE()/WRITE_ONCE() or RCU accessors be appropriate to document the
lockless access?

>  	ocelot_bridge_num_put(ocelot, bridge, bridge_num);

[Severity: Medium]
This isn't a bug introduced by this patch, but is the test in
ocelot_bridge_num_put() inverted for the unused case?

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_bridge_num_put() {
	...
	if (!ocelot_bridge_num_find(ocelot, bridge_dev))
		clear_bit(bridge_num, &ocelot->bridges);
}

ocelot_bridge_num_find() returns -1 for a bridge that no port uses, and a
number >= 0 for a bridge in use.

When the last port leaves a bridge, the number is therefore never released.
When a port leaves bridge number 0 while another port is still a member, bit 0
is cleared too early.

Can two VLAN-unaware bridges then get the same bridge_num, and so the same
reserved VID from ocelot_vlan_unaware_pvid(), and share one FDB domain?

A later patch in this series, "net: mscc: ocelot: free the number of a bridge
that no port uses", fixes this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227034553.633508-1-koralilgun%40gmail.com
