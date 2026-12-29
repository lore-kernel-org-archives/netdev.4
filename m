Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548478;
	b=JxyD2yyMPH3QiVngaLdkmT3abK0WHZTUJQADaXRroLIhuR1ibExluqCd+zRDnERr/i2B
	 T5DSEDDX6jPQHhuA3mbiOTFNtq/XBrareMu+SgxTTAefge46AbwpCaFVeYPiVnChghxlj
	 KYT+OXu4NxodMQLnyNFD6+BhNcjV+hzGKB4LBlZeu+VvYhFqZVA64BQSr6aKXTJLKT8t7
	 iUm20ATmxqioLtWVDcyZWC3IzDRb3b4CFg0ilyM/wV256Y8AJCPVKlGL49oudB6R3nmHR
	 33eYzmnEOGYpE0hWca+sbW38WMyOLdKb8ABSNIkTLpTlmhmy1nbw9g0QYYdVjMtSaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548478;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=myFZZIE/bHBDIzjgG7aRdq3OLljNtQb683BNfLeXaok=;
	b=cXCNUyRcCd/oGxrzUN4Dv/pDXqec+/uCpEa6fmCV4NudtjGw8D0aDzqPPXC7x4xOi9Dm
	 fZzULC789zt580F8witXZ5WjZ7Tpx1thmmb8C22lzjiXUvEqkYvEzMFVDaCUuY+NnV7cX
	 WZ9KbYwRCGHq8s5iwprQwtU9pcqIcQcjxgZSmel5Pb5hwuvG6Qwh04cUZQ359QwaBA9V6
	 6C5FQOkpzH1U2O1F7gYXMofHG+/bmAGoroM+W/PQOLiIlyMQWDHMGJjEsHZaZOZ6bZtne
	 6eHeYuoMGLsBxA1j67FVz/RpFRp2IPsf66o+nUZvJg+r5xTgW1FsQVVnKQ1/GzQeUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNcchINH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9D9606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNcchINH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875F61F000DB;
	Tue, 29 Dec 2026 12:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548478;
	bh=myFZZIE/bHBDIzjgG7aRdq3OLljNtQb683BNfLeXaok=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KNcchINHvWxVv5nIop2+iar0mdKBR6kS91c721cRwLTVuSUGGwYr6qae7YYg0eVRP
	 GHsaGYibJZZ9X6ZGRuBDYHeYmIhM1mWIuB/tqETlhCaktAhgHMWloGAKOz6ZgrOsrT
	 7zPrxpMebwpT/x5prtHFjeHrl6UMgigE+fRCR3khSjx2gpSZsGrRI/UaIJx7Etd8S8
	 PABKqvGl2+WT2sGvX8uag4e+1/Bpr9ZxgBu43bb3gid/Vy8489qnUAWiDgYS6U5S06
	 IBe+1U7dghGiSxgDVOdrq0Y4QGl08Fs9MLz0ej7oqKjQ2PJZd1hvCdO49DOsYOqq96
	 QwzTuRGnS70ZA==
Subject: Re: [PATCH net] net: mscc: ocelot: allow a VLAN filtering change on a
 port with a PVID
From: netdev-bot+sashiko@kernel.org
To: koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, netdev@vger.kernel.org, koral.ilgun@adtran.com
Date: Tue, 29 Dec 2026 12:47:57 +0000
Message-ID: <179854847708.2435140.10152569459945826519@kernel.org>
In-Reply-To: <20261227034717.634666-1-koralilgun@gmail.com>
References: <20261227034717.634666-1-koralilgun@gmail.com>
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

Critical: 0 · High: 2 (1) · Medium: 1 (3) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] ocelot_netdevice_bridge_leave() in
  drivers/net/ethernet/mscc/ocelot_net.c returns early when…
- [High] ocelot_vcap_block_remove_filter() in
  drivers/net/ethernet/mscc/ocelot_vcap.c frees the list entry that…
- [Medium] The patch makes a partly applied VLAN filtering change
  reachable on felix.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the changelog
  names it and leaves it in place.
- [Medium] This problem wasn't introduced by this patch, but
  ocelot_bridge_num_put() in drivers/net/ethernet/mscc/ocelot_net.c…
- [Medium] This problem wasn't introduced by this patch, but an ocelot
  switchdev port that leaves a VLAN-aware bridge stays a member of the…
- [Medium] This problem wasn't introduced by this patch, but vcap_cmd()
  in drivers/net/ethernet/mscc/ocelot_vcap.c discards the result of…
- [Low] This problem wasn't introduced by this patch, but
  tools/testing/selftests/drivers/net/ocelot/tc_flower_chains.sh does…

--

net: mscc: ocelot: allow a VLAN filtering change on a port with a PVID

ocelot_port_vlan_filtering() refuses a VLAN filtering change while a VCAP IS1
filter on the port replaces the VID, but it also counts the reclassify filter
that the driver itself adds for each VLAN-aware port with a PVID. This patch
restricts the check to filters added by tc, which have id.tc_offload set, so
that such a port can become VLAN-unaware.

> diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
> index 90d57eb6e4198..b8d20e12bfd87 100644
> --- a/drivers/net/ethernet/mscc/ocelot.c
> +++ b/drivers/net/ethernet/mscc/ocelot.c
> @@ -756,6 +756,7 @@ int ocelot_port_vlan_filtering(struct ocelot *ocelot, int port,
>  
>  	list_for_each_entry(filter, &block->rules, list) {
>  		if (filter->ingress_port_mask & BIT(port) &&
> +		    filter->id.tc_offload &&

[Severity: High]
Can this now lead to a read of a freed filter in
ocelot_vcap_block_remove_filter()?

With the new condition, vlan_filtering 0 on a port with a PVID gets past this
check and reaches the deletion of the driver's own reclassify rule:

ocelot_port_vlan_filtering(vlan_aware = false)
  ocelot_port_set_pvid()
    ocelot_update_vlan_reclassify_rule()
      ocelot_vcap_filter_del(ocelot, filter)
        ocelot_vcap_block_remove_filter(ocelot, block, filter)

The filter passed down is the list member itself, as returned by
ocelot_vcap_block_find_filter_by_id(). The loop frees it and then keeps using
it as the comparison key:

drivers/net/ethernet/mscc/ocelot_vcap.c:ocelot_vcap_block_remove_filter() {
    ...
	list_for_each_entry_safe(tmp, n, &block->rules, list) {
		if (ocelot_vcap_filter_equal(filter, tmp)) {
			ocelot_vcap_filter_del_aux_resources(ocelot, tmp);
			list_del(&tmp->list);
			kfree(tmp);
		}
	}

	block->count--;
}

On a bridge with two or more such ports, the first port's rule is followed by
the next port's rule, so the next iteration reads the freed filter->id.

If that memory was reused or zeroed, could the stale id also match and remove
a second rule? block->count is decremented only once, so
ocelot_vcap_filter_del() could then get NULL from
ocelot_vcap_block_find_filter_by_index() and pass it to vcap_entry_get().

The loop itself predates this patch and was already reachable by deleting a
PVID, but before the patch this command returned -EBUSY and did not get here.

Would a break after the kfree(), or a copy of the id taken before the loop,
be appropriate as part of this change?

[Severity: Medium]
Does this make a partly applied VLAN filtering change reachable on felix?

Take a bridge with vlan_filtering=1 and the default PVID, where swp0 has no
tc rule and swp1, visited later, has a tc action vlan modify rule. On
vlan_filtering 0:

swp0: ocelot_port_vlan_filtering() now succeeds. It adds the port to the
      reserved VID, clears VLAN_AWARE_ENA and VLAN_POP_CNT, programs the
      reserved PVID and deletes the reclassify rule.
swp1: ocelot_port_vlan_filtering() returns -EBUSY.

__switchdev_handle_port_attr_set() in net/switchdev/switchdev.c stops at the
first hard error and does not undo swp0. br_vlan_filter_toggle() in
net/bridge/br_vlan.c only restores its own option:

	br_opt_toggle(br, BROPT_VLAN_ENABLED, !val);

The command fails and the bridge reports vlan_filtering=1, while swp0 is
VLAN-unaware in hardware. Setting vlan_filtering to 1 again does not repair
swp0, because br_vlan_filter_toggle() returns early when the value is
unchanged.

Before the patch, swp0's own reclassify rule caused -EBUSY before any
register was written.

Could all ports of the bridge be checked for tc vlan modify rules before any
of them is programmed?

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but could
the selftest check the command that is being fixed here?

In tools/testing/selftests/drivers/net/ocelot/tc_flower_chains.sh, both
test_vlan_ingress_modify() and test_vlan_egress_modify() end with:

	ip link set br0 type bridge vlan_filtering 0

	log_test "..."

There is no check_err after the command, so RET depends only on the earlier
tcpdump grep. The script passes with or without the new
filter->id.tc_offload condition.

There is also no test that attempts the change while a tc vlan modify rule is
installed and expects it to fail.

For ocelot switchdev ports, checking the exit code would not be enough,
because ocelot_port_attr_set() drops the error.

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
vcap_cmd() in drivers/net/ethernet/mscc/ocelot_vcap.c report a timeout?

It returns void and discards the result of the poll:

	read_poll_timeout(vcap_read_update_ctrl, value,
			  (value & VCAP_CORE_UPDATE_CTRL_UPDATE_SHOT) == 0,
			  10, 100000, false, ocelot, vcap);

If a command times out, ocelot_vcap_filter_del() has already removed the
software rule and still returns 0.

If the command that timed out was the one invalidating the last entry, could
the switch keep the IS1 reclassify entry of a port that became VLAN-unaware,
while ocelot_port_vlan_filtering() reports success?

This comes from reading the code only. There is no evidence that the command
times out on working hardware.

>  		    filter->action.vid_replace_ena) {
>  			NL_SET_ERR_MSG_MOD(extack,
>  					   "Cannot change VLAN state with vlan modify rules active");

[Severity: High]
What happens when this -EBUSY is returned during a bridge leave? It is still
returned for a port with a tc action vlan modify rule, and
ocelot_single_vlan_aware_bridge() can also fail if two bridges are VLAN-aware.

ocelot_netdevice_bridge_leave() then skips the rest of its teardown:

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_netdevice_bridge_leave() {
    ...
	err = ocelot_switchdev_unsync(ocelot, port);
	if (err)
		return err;

	ocelot_port_bridge_leave(ocelot, port, bridge);
	ocelot_bridge_num_put(ocelot, bridge, bridge_num);
    ...
}

__netdev_upper_dev_unlink() in net/core/dev.c ignores the notifier result, so
the port leaves the bridge anyway while ocelot_port->bridge still points to
the old bridge net_device.

If that bridge is then deleted, does the next join on any port read freed
memory?

ocelot_port_bridge_join()
  ocelot_single_vlan_aware_bridge()
    br_vlan_enabled(ocelot_port->bridge)

The early return predates this patch, but the second scenario in the
changelog starts from this failed-leave state:

  "A port is in that state after a bridge leave at which a tc vlan modify
  rule made the VLAN filtering change fail."

If the old bridge was deleted in the meantime, the rejoin reads the stale
pointer before it reaches the check changed here.

Since the leave cannot be refused, should ocelot_netdevice_bridge_leave()
finish its teardown even when the VLAN state change fails?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but should
ocelot_port_attr_set() propagate this error? The changelog mentions that the
error is dropped, and the patch leaves that in place:

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_port_attr_set() {
    ...
	case SWITCHDEV_ATTR_ID_BRIDGE_VLAN_FILTERING:
		ocelot_port_vlan_filtering(ocelot, port, attr->u.vlan_filtering,
					   extack);
		break;
    ...
}

The result is not assigned to err, so the callback returns 0 and
br_vlan_filter_toggle() does not roll back. Two cases remain reachable after
the patch:

a) With a tc action vlan modify rule on the port, vlan_filtering 0 succeeds
   in the bridge while the port stays VLAN-aware in the switch.

b) With br0 already VLAN-aware, vlan_filtering 1 on a second bridge br1 with
   ocelot ports succeeds. The ports of br1 stay VLAN-unaware in hardware and
   forward without VLAN filtering.

After b), ocelot_single_vlan_aware_bridge() fails for every port. A later
leave from br1 then aborts in ocelot_netdevice_bridge_leave() and leaves a
stale ocelot_port->bridge pointer, which the next join dereferences if br1
was deleted.

ocelot_switchdev_sync() and felix_vlan_filtering() both propagate the same
error. Could the result be assigned to err here as well?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
an ocelot switchdev port that leaves a VLAN-aware bridge stay a member of the
reserved VID?

ocelot_netdevice_bridge_leave() calls ocelot_switchdev_unsync() while
ocelot_port->bridge is still set, so ocelot_port_vlan_filtering(false) adds
the port to VID 4095 - bridge_num:

	else if (ocelot_port->bridge)
		err = ocelot_add_vlan_unaware_pvid(ocelot, port,
						   ocelot_port->bridge);

ocelot_port_bridge_leave() then skips the matching delete, because the bridge
is VLAN-aware:

	if (!br_vlan_enabled(bridge))
		ocelot_del_vlan_unaware_pvid(ocelot, port, bridge);

If the port later joins a VLAN-aware bridge with a different bridge number,
only the reserved VID of the new number is deleted.

The stale entry also has the port's untagged bit set, and
ocelot_port_find_native_vlan() does not skip reserved VIDs. When the port has
one untagged VLAN and some tagged VLANs, can it pick the stale VID and
program it into REW_PORT_VLAN_CFG_PORT_VID?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but is the
test in ocelot_bridge_num_put() inverted?

drivers/net/ethernet/mscc/ocelot_net.c:ocelot_bridge_num_put() {
    ...
	if (!ocelot_bridge_num_find(ocelot, bridge_dev))
		clear_bit(bridge_num, &ocelot->bridges);
}

ocelot_bridge_num_find() returns -1 when no port uses the bridge, and a
bridge number >= 0 when one does.

When the last port leaves, !(-1) is false, so the bit in ocelot->bridges is
never cleared and the number leaks.

When a port leaves bridge number 0 while other ports remain, !0 is true, so
number 0 is released while still in use. A new bridge can then get number 0
as well.

If both bridges are VLAN-unaware, ocelot_vlan_unaware_pvid() gives them the
same reserved VID 4095, and their FDB entries are no longer separated.

Should the condition be ocelot_bridge_num_find(ocelot, bridge_dev) < 0?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227034717.634666-1-koralilgun%40gmail.com
