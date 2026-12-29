Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548475;
	b=xYlQN/QykHPgR+oS1V52LykSuXWi4l5EBJRJw9TwbH2Tpu6NA2rAwdo1YYoy/JOCYTCz
	 OzWC+xdjJlphmiWN+MBSlayMlqR7KF12P1B249oTPBJA3XluqsCQqGTCx+tNtGjLua6bb
	 J1TVjglWahFXBQS7ae03edYlEao3AxS3sjHRjKFv/1xvAQjZC4gmAXSsxxvpfxRfg/Nrj
	 sdgRXFxMdPtIJwsy++QvbQ9ZXZJiFSU9sZYNW9eLvglnhcsNvEcbMkg62EeFjcce/FAXU
	 oJa303a8iVDUs/DbFjaDVOiXiopNyxPk6J8j+QxwZZRPQMOZ3V5tlwzVvKoW+K2SJ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548475;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6Q3NjPBQJAQFsuYixteI0Tn6BcZ+6lCIJiX9acNRASs=;
	b=4k/NIaAcbS6CIguwjX6LsuvY0SK6/CzqPo7aw407hMT9pG1iOMYlQOJoPSmpSqnQ58sN
	 Dic2kFzDvOO3o4lfpfrh/KH9BsquH6F8DPOhPSCp1x3u4GqHbOPkDSAhrH34lICYRcf3B
	 u1eHKkoFER9qw5X6esUXQ4KJnlbsVLxjNkAGunXAeLBmj5SUwNyBBKjMWHDRUMlUEoAJ7
	 cDegwAn7Yn2K0LY80iRzZtHTpmB1f+HvcQc4DGa6ioLuWxMn+930ebNrRYIz5mQSDhbQi
	 PRlcrJTroj3wSmVxD8GQtcnTgTMll8u3ruVyTFZeqHI6+gZgaFxfhQDZcE2w/uM9phQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaP8Tg1A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96140606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaP8Tg1A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72FAE1F000DA;
	Tue, 29 Dec 2026 12:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548475;
	bh=6Q3NjPBQJAQFsuYixteI0Tn6BcZ+6lCIJiX9acNRASs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CaP8Tg1AaB57nYgdA8kxg4TB7FSSLVs7szbhbazRLo9Nz8jx4JXU1+QPZwk3tlOx4
	 CwIwaKpf+DpB9mpv2SrNeDr/SWnrL1FeXknGutrd44rYTCS8blIVDafJNcaWngdS1i
	 wsQNnB0KnasUqGf43fOAPr4uyP83mxzlIQEfpUHM4v5R22AcIvhss62gvx7rXpRvrx
	 wQmrByRBEbxa1SLJ3SxQJJkP0LfCYT/430izG7lKxDwGY4dfATW754OUxK+UiWkTAP
	 m1oLVjjBmAKiDzDIjWUgZiRy3WXXuBZascmsiNl/x4xBdikNq6rZv6iiJWdt/5Daf4
	 f/9VnEzIlDP7w==
Subject: Re: [PATCH net v2 7/8] net: mscc: ocelot: free the number of a bridge
 that no port uses
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 razor@blackwall.org, idosch@nvidia.com, netdev@vger.kernel.org,
 koral.ilgun@adtran.com
Date: Tue, 29 Dec 2026 12:47:54 +0000
Message-ID: <179854847402.2435140.10714467270551892815@kernel.org>
In-Reply-To: <20261227034553.633508-8-koralilgun@gmail.com>
References: <20261227034553.633508-8-koralilgun@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 2 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] ocelot_bridge_num_put() now frees a bridge number as soon as
  the last ocelot port leaves, but nothing removes the hardware MAC…
- [Medium] net: ocelot: probe notifier race lets bridge leave clear
  active bit 0

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it affects the
  new test at this commit.
- [Medium] This problem wasn't introduced by this patch, but the patch
  makes it reachable for more bridge numbers.

--

net: mscc: ocelot: free the number of a bridge that no port uses

This commit corrects the test in ocelot_bridge_num_put() so that a bridge
number is freed when no ocelot port uses the bridge any more. The old test
treated the -1 return value of ocelot_bridge_num_find() as a bridge still in
use, and treated bridge number 0 as unused.

> diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
> index 10f6956ee6f22..e14c8f810cba5 100644
> --- a/drivers/net/ethernet/mscc/ocelot_net.c
> +++ b/drivers/net/ethernet/mscc/ocelot_net.c
> @@ -1370,7 +1370,7 @@ static void ocelot_bridge_num_put(struct ocelot *ocelot,
>  	/* Check if the bridge is still in use, otherwise it is time
>  	 * to clean it up so we can reuse this bridge_num later.
>  	 */
> -	if (!ocelot_bridge_num_find(ocelot, bridge_dev))
> +	if (ocelot_bridge_num_find(ocelot, bridge_dev) < 0)

[Severity: Medium]
Is there one more unmatched bridge leave that the three prerequisite
patches do not cover, where this test now frees bridge number 0 while
another bridge still uses it?

mscc_ocelot_probe() publishes the ports before it registers the
netdevice notifier:

drivers/net/ethernet/mscc/ocelot_vsc7514.c:mscc_ocelot_probe() {
    ...
	err = mscc_ocelot_init_ports(pdev, ports);
    ...
	register_netdevice_notifier(&ocelot_netdevice_nb);
    ...
}

mscc_ocelot_init_ports() reaches register_netdev() in
ocelot_probe_port(), so userspace can put a port in a bridge before the
notifier exists, for example udev or systemd-networkd reacting to
RTM_NEWLINK. register_netdevice_notifier() replays only NETDEV_REGISTER
and NETDEV_UP, not NETDEV_CHANGEUPPER, so the driver never sees that
join. The port keeps the values from alloc_etherdev():
ocelot_port->bridge is NULL and ocelot_port->bridge_num is 0.

For example:

- swp0 joins br0 in the probe window, and the driver misses the event.
- After probe, swp1 joins br1. ocelot_bridge_num_get() gives br1 the
  number 0 and sets bit 0 in ocelot->bridges.
- swp0 leaves br0. ocelot_netdevice_bridge_leave() does not check that
  ocelot_port->bridge is br0. It reads bridge_num 0 and calls
  ocelot_bridge_num_put(ocelot, br0, 0).
- ocelot_bridge_num_find() returns -1 for br0, so the new test clears
  bit 0, which br1 still owns.
- swp2 joins br2, which also gets number 0.

If br1 and br2 are both VLAN-unaware, they then share VID 4095 from
ocelot_vlan_unaware_pvid(), and the FDB isolation between them fails.
That is the same failure this patch fixes. The old test did not clear
the bit in this sequence, because !(-1) is false.

The window is narrow, and the sequence needs CAP_NET_ADMIN, but nothing
in the driver prevents it. The next patch in this series changes only
the error path of ocelot_port_bridge_join(), so it does not help here.

Should ocelot_netdevice_bridge_leave() return early when
ocelot_port->bridge != bridge? That would also cover any other leave
without a matching join. Or would it be better to register the notifier
before the ports, so that the join is not missed in the first place?
With only the early return, swp0 would still be in br0 without the
driver knowing about it.

[Severity: High]
This is a pre-existing issue, but can this test find a port whose bridge join
has just failed, and so keep the bridge number allocated?

ocelot_port_bridge_join() sets the bridge association first and does not undo
it when the last step fails:

drivers/net/ethernet/mscc/ocelot.c:ocelot_port_bridge_join() {
    ...
	ocelot_port->bridge = bridge;
	ocelot_port->bridge_num = bridge_num;
    ...
	return ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);
}

For a VLAN-unaware bridge, that call can return -ENOMEM from the allocation
in ocelot_vlan_member_add(), or an error from ocelot_vlant_set_mask().

ocelot_netdevice_bridge_join() then goes to err_join, which skips
ocelot_port_bridge_leave() and only calls ocelot_bridge_num_put():

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_netdevice_bridge_join() {
    ...
err_switchdev_offload:
	ocelot_port_bridge_leave(ocelot, port, bridge);
err_join:
	ocelot_bridge_num_put(ocelot, bridge, bridge_num);
	return err;
}

__netdev_upper_dev_link() rolls back only the adjacency after the failed
notification, so no bridge leave event repairs the port state.

If the bridge is deleted later, would these paths pass the stale
ocelot_port->bridge pointer to br_vlan_enabled() and read freed memory?

ocelot_port_bridge_join()
  ocelot_single_vlan_aware_bridge()
    br_vlan_enabled(ocelot_port->bridge)

ocelot_ifh_set_basic()
  ocelot_xmit_get_vlan_info()
    br_vlan_enabled(br)

The next patch in this series, "net: mscc: ocelot: clear the bridge of a port
whose bridge join fails", adds the missing rollback, so this appears to be
resolved by the end of the series.

>  		clear_bit(bridge_num, &ocelot->bridges);

[Severity: Medium]
Can the next VLAN-unaware bridge inherit stale MAC table entries when the
number is freed here?

The reserved VID depends only on the bridge number:

drivers/net/ethernet/mscc/ocelot.c:ocelot_vlan_unaware_pvid() {
    ...
	return VLAN_N_VID - bridge_num - 1;
}

ocelot_bridge_num_get() takes the lowest free number, so a number that was
just released is reused at once. The leave path does not seem to remove the
MAC table entries for that VID:

ocelot_netdevice_bridge_leave()
  ocelot_switchdev_unsync()
  ocelot_port_bridge_leave()
  ocelot_bridge_num_put()

For example:

- br0 has number 0 and stays up.
- br1 has number 1 (VID 4094) with swp2 and swp3, and host X is learned on
  swp2.
- swp2 and swp3 leave br1.
- swp4 and swp5 join br2, which now also gets number 1 and VID 4094.
- Host X has moved behind swp5.

A frame from swp4 to X then matches the old entry for swp2. The forwarding
mask of swp4 does not include swp2, so the switch drops the frame instead of
flooding it. This lasts until the entry ages out or X sends a frame that is
learned on swp5.

Entries that ocelot_port_fdb_add() installs with VID 0 are ENTRYTYPE_LOCKED
and never age out. After the leave, ocelot_port->bridge is NULL, so
ocelot_fdb_del() with VID 0 no longer resolves to the reserved VID and misses
them.

The changelog describes this same symptom:

  "For a frame in one bridge to an address that the other bridge learned, the
  MAC table gives a port of the other bridge as the destination."

The patch stops this for bridges that exist at the same time, but it looks
still reachable for bridges that use the same number one after the other.

Should the entries for the reserved VID be removed before the number is
released? ocelot_mact_flush() removes only dynamic entries, so the locked
entries would need an explicit forget.

[Severity: Medium]
This isn't a bug introduced by this patch, but can a number be freed here
while a departed port is still a member of its reserved VID? The patch makes
this reachable for more bridge numbers.

When a port leaves a VLAN-aware bridge, ocelot_netdevice_bridge_leave() first
calls ocelot_switchdev_unsync(), which disables VLAN filtering while
ocelot_port->bridge is still set. That adds the port to the reserved VID:

drivers/net/ethernet/mscc/ocelot.c:ocelot_port_vlan_filtering() {
    ...
	else if (ocelot_port->bridge)
		err = ocelot_add_vlan_unaware_pvid(ocelot, port,
						   ocelot_port->bridge);
    ...
}

ocelot_port_bridge_leave() then skips the removal, because the bridge itself
is still VLAN-aware:

drivers/net/ethernet/mscc/ocelot.c:ocelot_port_bridge_leave() {
    ...
	if (!br_vlan_enabled(bridge))
		ocelot_del_vlan_unaware_pvid(ocelot, port, bridge);

	ocelot_port->bridge = NULL;
    ...
}

Suppose a VLAN-unaware bridge later gets that number, and the departed port
joins a VLAN-aware bridge with a different number. ocelot_vlan_member_add()
ORs new ports into the existing portmask, so the stale member stays.

Would a frame received on the departed port with a tag equal to that VID then
pass the VLAN membership check, and have its source MAC learned in the FDB
domain of the other bridge? Unicast frames in that bridge to the learned MAC
would resolve to a port outside the forwarding mask and be dropped.

Separately, ocelot_port_find_native_vlan() does not skip the reserved range,
unlike ocelot_port_num_untagged_vlans(). Can it pick the stale entry as the
native VLAN, so that the real native VLAN leaves the port tagged?

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227034553.633508-1-koralilgun%40gmail.com
