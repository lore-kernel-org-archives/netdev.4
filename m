Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548476;
	b=opTAexoqCQuzlg7Gi2uQwMmCrx34oGNmE19noPapS0aUsuECP+YhzTteVV6gCBIDayy4
	 JOoHFyYElLG9/U+SOaRIkTQYnzPiq+y1tG7xj4ftzMHi3Yl2Keptear/iROikT6k7XgJv
	 qJtTJiT7HKS18FlrpnIESeSGY3gc8V7TayoCQymJOBBmOlyT+C/H6LTkP0W5jG5I48bCh
	 jTCTRZtedoymrS4XQJ9Goj8vUYsE2U3kPB+L9FCM/T+OQeQfwR1NPxvwZZGYwlPhVfjDG
	 HnLvfu6NigaLHqyn2tjzgBPtFlX0wUbXpUvMfDq6i5coOXjkMPVjUuC2LGkfKC9upmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548476;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Yd9MMNGtQBIjVgmUcdkXtVIHslwyCzUIxyGSh7Q7hao=;
	b=I3n6JMVxrJuolVNmWcf4rvw9WcgekBaX/X59jFC8cBVECsTYfdswz6v1E0yIfke86VOB
	 2KJ8Ub9C43Vwwg9WHOShxKeYRpvT+GXVDe+puGyS8uX6QvBKKXlb2RQNRaZi6y/leYNAj
	 ceKqEf3zgCaAOy4ms2GYvjaJW6KWjC6UnMJDS1amAGqB2pB5QsQ+032mvjl+5z7I+YOMh
	 SQ8UQpD2nyJsVZuM4C65C+2dNga1gIBsMERotylWMnS7GLDnOSwHu4SuYjWQ8QB3sDLO4
	 4ZrXQfg8JA0v0UWfZmIfGW1dG/WSt8SFJTWguwcckkeQ8ws80eW/AY4jeswqG+1Xh9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4nm7TJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22B1606A687
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4nm7TJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C369E1F000DA;
	Tue, 29 Dec 2026 12:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548476;
	bh=Yd9MMNGtQBIjVgmUcdkXtVIHslwyCzUIxyGSh7Q7hao=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a4nm7TJs8/aeLf+F4JXpVQpR3k29aSYoSB22wJ8zpiXOR/mR8WvUaSzRoZOeeL/yP
	 p+Uw6lo00GUEilKgL2sZzYOtMN8fQf+s607xi+bvAO2PlZvaiLGJp9MV5HPCTF2BER
	 d4yU0+Ph9Pny0yLoavGl3t7Zh9jy9pMm/h2jnoegzscfAR8KUOVd8S1zkoDrweMtSt
	 F+4jfw6mJ64zFS3kMExHIUkfRkIy++mp4KHp7UchosToyLR4/2ITLcblwXaRRQo6ow
	 JWDpHB4Cc1cU6G4A5MSc4lrmFWpYRS7iudRZP1mSYQx32cbdYcUeUG/p4NB2Xr7zhF
	 AwQdQqPWWpSlQ==
Subject: Re: [PATCH net v2 8/8] net: mscc: ocelot: clear the bridge of a port
 whose bridge join fails
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 razor@blackwall.org, idosch@nvidia.com, netdev@vger.kernel.org,
 koral.ilgun@adtran.com
Date: Tue, 29 Dec 2026 12:47:55 +0000
Message-ID: <179854847537.2435140.5928360262227637208@kernel.org>
In-Reply-To: <20261227034553.633508-9-koralilgun@gmail.com>
References: <20261227034553.633508-9-koralilgun@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 (3) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] net: mscc: ocelot: premature fwd mask update in
  ocelot_port_bridge_join()
- [Low] The changelog understates the impact of the stale bridge pointer.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a failed
  bridge join of a LAG of felix ports still leaves stale bridge pointers.
- [Medium] This problem wasn't introduced by this patch, but the
  err_switchdev_sync path of ocelot_netdevice_bridge_join()…
- [Medium] This problem wasn't introduced by this patch, but when an
  ocelot switchdev port leaves a VLAN-aware bridge, its membership in…
- [Medium] This problem wasn't introduced by this patch, but the patch
  adds one more writer that can trigger it.
- [Low] This problem wasn't introduced by this patch, but
  ocelot_port->bridge is accessed without a consistent protocol.
- [Low] This problem wasn't introduced by this patch, but on -ETIMEDOUT
  the hardware VLAN table can disagree with the driver.

--

net: mscc: ocelot: clear the bridge of a port whose bridge join fails

This commit makes ocelot_port_bridge_join() clear the bridge and the bridge
number of the port, and apply the forwarding masks again, when
ocelot_add_vlan_unaware_pvid() fails for a VLAN-unaware bridge. Before, the
port kept the bridge pointer after the failed join, which could leave it in
the forwarding domain and lead to reads of a freed bridge.

> - ocelot holds no reference on the bridge. After the bridge is deleted,
>   ocelot_single_vlan_aware_bridge() reads freed memory in
>   br_vlan_enabled() at the next bridge join or VLAN filtering change of
>   an ocelot or felix port.

[Severity: Low]
This isn't a bug in the code, but is this description of the impact complete?

The transmit path also reads the stale pointer. In
drivers/net/ethernet/mscc/ocelot.c:ocelot_ifh_set_basic():

	ocelot_xmit_get_vlan_info(skb, ocelot_port->bridge, &vlan_tci,
				  &tag_type);

and in include/linux/dsa/ocelot.h:ocelot_xmit_get_vlan_info():

	if (!br || !br_vlan_enabled(br)) {

For an ocelot port, this is reached for every frame the host injects:

ocelot_port_xmit_inj()
  ocelot_port_inject_frame()
    ocelot_ifh_set_basic()
      ocelot_xmit_get_vlan_info()

The FDMA path gets there through ocelot_fdma_inject_frame().

So after a failed join and deletion of the bridge, ordinary traffic on the
port would read freed memory, with no further bridge or VLAN configuration.
The change does close this path, because it clears ocelot_port->bridge.

Could the transmit read be added to this bullet?

> diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
> index 90d57eb6e4198..19230d2b35f90 100644
> --- a/drivers/net/ethernet/mscc/ocelot.c
> +++ b/drivers/net/ethernet/mscc/ocelot.c
> @@ -2259,7 +2259,19 @@ int ocelot_port_bridge_join(struct ocelot *ocelot, int port,
>  	if (br_vlan_enabled(bridge))
>  		return 0;
>  
> -	return ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);
> +	err = ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);
> +	if (err) {
> +		mutex_lock(&ocelot->fwd_domain_lock);
> +
> +		ocelot_port->bridge = NULL;

[Severity: Medium]
The early publication of the bridge is pre-existing, but does rolling it
back here still leave a window in which the failing port is part of the
forwarding domain of the bridge?

ocelot_port_bridge_join() sets ocelot_port->bridge and bridge_num, calls
ocelot_apply_bridge_fwd_mask(ocelot, true) and drops fwd_domain_lock, all
before the call that can fail:

	ocelot_apply_bridge_fwd_mask(ocelot, true);

	mutex_unlock(&ocelot->fwd_domain_lock);
	...
	err = ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);

Until the rollback runs, PGID_SRC of the port already includes the
forwarding ports of the bridge. The port still classifies untagged
traffic to OCELOT_STANDALONE_PVID, and ocelot_vlan_init() makes all ports
members of that VID. So if the STP state of the port is forwarding, the
switch can forward frames from it into the bridge, although the join is
about to fail. The window lasts while the allocation in
ocelot_vlan_member_add() sleeps, or up to TABLE_UPDATE_TIMEOUT_US
(100 ms) when ocelot_vlant_wait_for_completion() times out.

Other code can also see the tentative membership in that window:

- ocelot_xtr_poll_frame() tests ocelot->ports[src_port]->bridge without
  a lock and sets skb->offload_fwd_mark on received frames.
- ocelot_phylink_mac_link_up() and ocelot_phylink_mac_link_down() can
  take fwd_domain_lock and act on the tentative membership.
- On VSC9959, vsc9959_cut_through_fwd() can change the cut-through
  configuration of the live bridge ports, and the rollback then has to
  change it back.

Could the VLAN-unaware PVID be added before the forwarding masks are
applied, within a single fwd_domain_lock section? The error path would
then not need to take the lock again or undo the masks.
ocelot_port_bridge_leave() and ocelot_port_setup_dsa_8021q_cpu() already
update the VLAN table with fwd_domain_lock held, so the lock should not
prevent this.

One detail is that ocelot_vlan_unaware_pvid() looks up the bridge number
through ocelot_port->bridge, so for the first port of a bridge these
fields must be set before the call, or the VID must be derived from the
bridge_num argument. Only the second option also hides a failing join
from the lockless reader in ocelot_xtr_poll_frame(). Which one would you
prefer?

[Severity: Low]
This is a pre-existing issue, but can this plain store race with the plain
load of ocelot_port->bridge in ocelot_ifh_set_basic()?

The join, leave and new rollback paths in
drivers/net/ethernet/mscc/ocelot.c write the pointer under fwd_domain_lock.
The transmit path holds only inj_lock or the FDMA xmit_lock when it reads
it:

	ocelot_xmit_get_vlan_info(skb, ocelot_port->bridge, &vlan_tci,
				  &tag_type);

A transmit on the port that runs concurrently with this rollback looks like
a data race that KCSAN can report. No wrong result was found for this path,
since ocelot_xmit_get_vlan_info() takes the same branch for a NULL bridge
and for a VLAN-unaware one.

Would READ_ONCE()/WRITE_ONCE() or RCU accessors be appropriate here?

> +		ocelot_port->bridge_num = -1;

[Severity: Medium]
This isn't a bug introduced by this patch, but the patch adds one more
writer that can trigger it. Can ocelot_bridge_num_find() see the old bridge
together with the new bridge_num of -1?

drivers/net/ethernet/mscc/ocelot.c:ocelot_bridge_num_find() does two separate
loads:

	if (ocelot_port && ocelot_port->bridge == bridge)
		return ocelot_port->bridge_num;

ocelot_fdb_add() and ocelot_fdb_del() reach it through
ocelot_vlan_unaware_pvid() without fwd_domain_lock. For DSA they run from
dsa_user_switchdev_event_work() in net/dsa/user.c, which does not take RTNL.

If port 1 is in VLAN-unaware bridge br0 with FDB work pending, and the join
of port 0 to br0 fails:

CPU0 (join of port 0)                CPU1 (FDB work for port 1)
                                     ports[0]->bridge == br0 matches
ports[0]->bridge = NULL
ports[0]->bridge_num = -1
                                     returns ports[0]->bridge_num, -1

ocelot_vlan_unaware_pvid() then does:

	if (WARN_ON(bridge_num < 0))
		return 0;

so the warning fires and the FDB operation uses VID 0 instead of the VID of
the bridge. The same race exists with ocelot_port_bridge_leave() and with the
first stores in the join path.

ocelot_lag_fdb_add() and ocelot_lag_fdb_del() take fwd_domain_lock around
the same lookup. Should ocelot_fdb_add() and ocelot_fdb_del() do that too?

> +
> +		ocelot_apply_bridge_fwd_mask(ocelot, false);

[Severity: Low]
This is a pre-existing issue, but can the hardware VLAN table still list the
port as a member of the reserved VID of the bridge after an -ETIMEDOUT?

drivers/net/ethernet/mscc/ocelot.c:ocelot_vlant_set_mask() issues the write
command before it polls:

	ocelot_write(ocelot, ANA_TABLES_VLANACCESS_VLAN_PORT_MASK(mask) |
			     ANA_TABLES_VLANACCESS_CMD_WRITE,
		     ANA_TABLES_VLANACCESS);

	return ocelot_vlant_wait_for_completion(ocelot);

If the poll times out but the command still completes, the entry contains
BIT(port). Whether a timed-out command can still complete depends on the
hardware.

On that error, ocelot_vlan_member_add() leaves vlan->portmask unchanged or
frees the new entry, and does not write the old mask back.

The rollback here restores the PGID_SRC masks and the cut-through state, but
not the VLAN table entry. PGID_SRC still isolates the port while it stays
standalone. The -ENOMEM case is not affected, because it fails before any
register write.

Should the old mask be written back on this error, or the changelog
statement that the port is left standalone be qualified?

> +
> +		mutex_unlock(&ocelot->fwd_domain_lock);
> +	}

[Severity: High]
This isn't a bug introduced by this patch, but does a failed bridge join of a
LAG of felix ports still leave stale bridge pointers on the ports that joined
first?

This rollback resets only the port whose join failed. In
net/dsa/user.c:dsa_user_lag_changeupper(), the loop stops at the first
failing lower and does not undo the earlier ones:

	err = dsa_user_changeupper(lower, info);
	if (notifier_to_errno(err))
		break;

With felix ports P0 and P1 in a LAG that is added to a bridge:

br_add_if()
  netdev_master_upper_dev_link()
    __netdev_upper_dev_link()
      dsa_user_lag_changeupper()
        P0: dsa_user_changeupper() succeeds
        P1: dsa_user_changeupper() fails, for example with -ETIMEDOUT from
            ocelot_vlant_set_mask()

dsa_port_bridge_join() in net/dsa/port.c rolls back P1 only. The rollback
label in __netdev_upper_dev_link() removes the link without an unlink event,
and br_add_if() jumps to err5, which skips netdev_upper_dev_unlink().

P0 then keeps dp->bridge and ocelot_port->bridge although the LAG is not in
the bridge. Once the bridge is deleted, ocelot_single_vlan_aware_bridge()
dereferences freed memory here:

	if (!ocelot_port || !ocelot_port->bridge ||
	    !br_vlan_enabled(ocelot_port->bridge))
		continue;

The felix transmit tagger would also get the freed device from
dsa_port_bridge_dev_get().

The ocelot switchdev driver handles this case with
ocelot_netdevice_lag_join_undo(). Does the DSA core need an equivalent in
dsa_user_lag_changeupper()?

> +
> +	return err;
>  }

[Severity: Medium]
This is a pre-existing issue on a different error path of the same join, but
does the err_switchdev_sync path of ocelot_netdevice_bridge_join() leave
bridge settings on a port that is now standalone?

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_switchdev_sync() changes the
port before the call that can fail:

	ocelot_inherit_brport_flags(ocelot, port, brport_dev);

	stp_state = br_port_get_stp_state(brport_dev);
	ocelot_bridge_stp_state_set(ocelot, port, stp_state);
	...
	return ocelot_port_vlan_filtering(ocelot, port,
					  br_vlan_enabled(bridge_dev),
					  extack);

The unwind only calls switchdev_bridge_port_unoffload(),
ocelot_port_bridge_leave() and ocelot_bridge_num_put(). It does not clear the
bridge port flags or reset the STP state, as ocelot_switchdev_unsync() does
on a normal leave.

One way to get there is when port A is in VLAN-aware bridge br0, and port B
joins a LAG that is already a forwarding port of VLAN-aware bridge br1. The
check in ocelot_port_bridge_join() passes, because the bridge of port B is
not set yet. ocelot_port_vlan_filtering() then sees two VLAN-aware bridges
and returns -EBUSY.

Port B becomes standalone, but hardware address learning can stay enabled,
and the inherited flood flags and STP state remain. If the failure comes from
ocelot_port_set_pvid() instead, ocelot_port->vlan_aware has already been set,
so the port also stays VLAN-aware.

Should this error path undo what ocelot_switchdev_sync() applied?

[Severity: Medium]
This isn't a bug introduced by this patch, but is the reserved PVID
membership ever removed when an ocelot switchdev port leaves a VLAN-aware
bridge?

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_switchdev_unsync() turns VLAN
filtering off while ocelot_port->bridge is still set:

	err = ocelot_port_vlan_filtering(ocelot, port, false, NULL);

so ocelot_port_vlan_filtering() in drivers/net/ethernet/mscc/ocelot.c adds
the port to the reserved VID of the bridge being left:

	else if (ocelot_port->bridge)
		err = ocelot_add_vlan_unaware_pvid(ocelot, port,
						   ocelot_port->bridge);

ocelot_port_bridge_leave() then skips the delete, because the bridge is still
VLAN-aware:

	if (!br_vlan_enabled(bridge))
		ocelot_del_vlan_unaware_pvid(ocelot, port, bridge);

The struct ocelot_bridge_vlan, or the bit of the port in its portmask, stays
on ocelot->vlans while the bridge number is released for reuse.

A later bridge that reuses the number would program a VLAN mask that includes
the departed port, although PGID_SRC still blocks forwarding between them.

ocelot_port_find_native_vlan() also does not skip the reserved VID range. If
the port later joins a VLAN-aware bridge with another number, can it return
this stale entry and program the wrong VID in REW_PORT_VLAN_CFG?

>  EXPORT_SYMBOL(ocelot_port_bridge_join);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227034553.633508-1-koralilgun%40gmail.com
