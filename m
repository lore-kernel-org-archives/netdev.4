Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671319;
	b=GQB+kggLdHoyoYvqSUS1r6ehhlz19bAcF81oOBpeF/qEuOHoi9FKO04It+ZJ0rDU3480
	 lvg5WFjo9/4HA8db132syziVaFEhN+DwNOe6+OReM00taOv2YJF16akqAGz447iYWgIBU
	 PZ5hk3BDiNRcrfZ3KFbppcE7sf0+eXY/m03ayzoFz0aExOL1+wFxawnw2AJCpnzF+bUXQ
	 bGk5fMqHceqt7orUp16U2pK93lD0aiZmAjqIWWK7IGGsE7IKlhEc0rojSxQLXbhocXr10
	 hAvNdzy3AJgTKPSE5ca5MxQ+vcQlxEeGf8zQ0EEtoVWrR8/RvB6l5WBgFR8x5pyfaoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671319;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TaiDYHllrHuOR1Zf1IICliDCdnLIiTcmqnqQUIYVmnw=;
	b=tOQDEYkdtiHJ4iPflE8et88ZX2I+gdUBgdDCw6C2Smmatk1mCFLOmayeyGosqCrzjdNn
	 /Sh1q0FrLKKoAETBT6Bk7AoCSU64uUBWbz2XhRexJsJzdqiJTBusJAftNGhIMiCAu49YY
	 CeUD5ELaryZ4XWxwNUi4ZfMi1/Wr3meDpg8loTbApL5kcxEwoQwYEmzyRnWKiEoyD90I+
	 hcVOECujFvKtdDjYf/tPoF1xxUqRQSPIvC+5mnTenC+KZeoG8xL7ngKylZLiSPKiQiHKu
	 nxsUd0hDmCUzngNgM/l2wfKo2i4fNat+sRl/GUR3eaqPxwV8p0LKanLk9fV+Wg+R9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iejidjFa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B37606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 22:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iejidjFa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1A91F000DA;
	Wed, 30 Dec 2026 22:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798671319;
	bh=TaiDYHllrHuOR1Zf1IICliDCdnLIiTcmqnqQUIYVmnw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iejidjFarWLmJa8zmHSHouZr52ADJxGc7m3tZyOOhPbOxnt0jGi00BKvjG84RvS5X
	 +UNkxAsgu+MH6lrfrXmNXm86PJg9mMKV59aBh6c9NHp8Tj1yeiUw6mcxyfLDpTpEgu
	 GeM5mPvxuvfBIIXed47hDTkh8WjgACNPTJwmdYxz8iRF9A1fB7gFXoxTdmR86nAEMZ
	 NeK26i9Le3yEIx5T3EKNaweWCGPDZyqPG7ImBR4BkTBtogM6AQA1O2gj1EXLeCwMoA
	 WT0E2kVtvo0REr2sp5IDKX0X7wNFOnb2GJXv9/9iw1HfGfsFQnt2lIdrkT+QywERNq
	 B597BJYyj2IFA==
Subject: Re: [PATCH net v2 1/2] net: dsa: restore DSCP mappings from the
 remaining APP entries
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: o.rempel@pengutronix.de, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 tgraf@suug.ch, andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org
Date: Wed, 30 Dec 2026 22:55:17 +0000
Message-ID: <179867131793.2435140.5835598558744051922@kernel.org>
In-Reply-To: <20261228-dcb-app-mask-v2-1-77f6b3258096@kernel.org>
References: <20261228-dcb-app-mask-v2-1-77f6b3258096@kernel.org>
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

Critical: 0 · High: 0 (1) · Medium: 1 (4) · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] On ocelot/felix the DSCP-to-QoS table (ANA_DSCP_CFG) is shared
  by all ports, but felix never sets ds->dscp_prio_mapping_is_global.
- [Low] At this commit, dsa_user_dcbnl_update_dscp_prio() does not
  reliably program the highest remaining APP priority.
- [Low] The comments in ocelot_port_del_dscp_prio() and
  yt921x_dsa_port_del_dscp_prio() describe a calling convention that…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but on switches
  with dscp_prio_mapping_is_global (ksz, lan937x, yt921x),…
- [Medium] This problem wasn't introduced by this patch, but
  dsa_user_dcbnl_add_dscp_prio() copies the 16-bit app->protocol into a…
- [Medium] This problem wasn't introduced by this patch, but
  app->priority is never range-checked before it is used as a bit index.
- [Medium] This problem wasn't introduced by this patch, but
  ksz_port_del_dscp_prio() compares the return value of…
- [Medium] This problem wasn't introduced by this patch, but
  dsa_user_create() sets port->user without RTNL and then runs…
- [Low] This problem wasn't introduced by this patch, but
  dcb_ieee_setapp() and dcb_ieee_delapp() pass an on-stack struct…

--

net: dsa: restore DSCP mappings from the remaining APP entries

This commit adds a helper that programs the highest priority left in the
APP mask for a DSCP, or deletes the old mapping when the mask is empty. The
helper is used after deleting a DSCP APP entry and when rolling back failed
additions or deletions. The local APP table is now restored before the
hardware, and failures of the restoration attempt are reported.

> diff --git a/net/dsa/user.c b/net/dsa/user.c
> index 041f9060c8ef0..21d533c73bb3c 100644
> --- a/net/dsa/user.c
> +++ b/net/dsa/user.c
> @@ -2290,13 +2290,36 @@ static int dsa_user_dcbnl_ieee_global_dscp_setdel(struct net_device *dev,
>  	return err;
>  }
>  
> +/* Program the highest remaining APP priority, or remove the old mapping. */
> +static int dsa_user_dcbnl_update_dscp_prio(struct net_device *dev,
> +					   struct dcb_app *app, u8 old_prio)
> +{
> +	struct dsa_port *dp = dsa_user_to_port(dev);
> +	struct dsa_switch *ds = dp->ds;
> +	unsigned long mask = dcb_ieee_getapp_mask(dev, app);

[Severity: Low]
At this point in the series, can dsa_user_dcbnl_update_dscp_prio() program
a priority that is not the highest one remaining?

In this commit dcb_ieee_getapp_mask() still returns at most one bit, taken
from the first matching list entry:

net/dcb/dcbnl.c:dcb_ieee_getapp_mask() {
    ...
	itr = dcb_app_lookup(app, dev->ifindex, -1);
	if (itr)
		prio |= 1 << itr->app.priority;
    ...
}

dcb_app_add() inserts at the list head, so the first match is the most
recently added entry. With DSCP 5 priorities added in the order 5, 2, 7,
deleting 7 programs 2 although 5 remains.

The rollback in dsa_user_dcbnl_del_dscp_prio() also re-inserts the deleted
entry at the head, so it can leave the hardware at that priority instead of
a higher one.

The commit message mentions this limitation, and the later patch "net: dcb:
include all matching priorities in the APP mask" resolves it by
accumulating every matching entry.

> +
> +	if (mask) {
> +		if (!ds->ops->port_add_dscp_prio)
> +			return -EOPNOTSUPP;
> +
> +		return ds->ops->port_add_dscp_prio(ds, dp->index, app->protocol,
> +						 __fls(mask));

[Severity: Medium]
Can this overwrite a DSCP mapping that belongs to another port on felix?

The mask only covers the APP entries of the port being edited, but
ocelot_port_add_dscp_prio() writes a table shared by all ports:

drivers/net/ethernet/mscc/ocelot.c:ocelot_port_add_dscp_prio() {
    ...
	ocelot_write_rix(ocelot, val, ANA_DSCP_CFG, dscp);
    ...
}

Felix does not set ds->dscp_prio_mapping_is_global, so the APP entries are
not replicated between its ports.

For example:

  swp0 has DSCP 5 with priorities 3 and 4
  swp1 adds DSCP 5 priority 6, so ANA_DSCP_CFG[5] is 6
  swp0 deletes DSCP 5 priority 3

The last step now writes 4, although swp1 still reports 6. Before this
patch, dsa_user_dcbnl_del_dscp_prio() called port_del_dscp_prio() here, and
ocelot_port_del_dscp_prio() left the hardware alone:

	if (ANA_DSCP_CFG_QOS_DSCP_VAL_X(dscp_cfg) != prio)
		return 0;

There is a related case when the local mask becomes empty and the deleted
priority matches the hardware value. ocelot_port_del_dscp_prio() then
untrusts the DSCP for every port, even if a sibling port still has an APP
entry for it.

Should felix set dscp_prio_mapping_is_global, or should the helper take the
other ports into account for a shared table?

> +	}
> +
> +	if (!ds->ops->port_del_dscp_prio)
> +		return -EOPNOTSUPP;
> +
> +	return ds->ops->port_del_dscp_prio(ds, dp->index, app->protocol,
> +					 old_prio);

[Severity: Medium]
This is a pre-existing issue, but can ksz_port_del_dscp_prio() return
success here without having removed the mapping?

It compares the return value of ksz_port_get_dscp_prio() directly with prio:

drivers/net/dsa/microchip/ksz_dcb.c:ksz_port_del_dscp_prio() {
    ...
	if (ksz_port_get_dscp_prio(ds, port, dscp) != prio)
		return 0;
    ...
}

If ksz_read8() fails in ksz_port_get_dscp_prio(), the negative errno never
equals prio, so the function returns 0 without touching the hardware.

When the last APP entry for a DSCP is deleted, the entry is then removed on
all ports while the switch keeps the old mapping. In the rollback path of
dsa_user_dcbnl_add_dscp_prio(), the same swallowed error suppresses the new
"Failed to restore DSCP priority mapping" message although the hardware
still holds new_prio.

Could ksz_port_del_dscp_prio() check for a negative return value first?

[Severity: Low]
This isn't a runtime bug, but should the comments in
ocelot_port_del_dscp_prio() (drivers/net/ethernet/mscc/ocelot.c) and
yt921x_dsa_port_del_dscp_prio() (drivers/net/dsa/motorcomm/chip.c) be
updated along with this change?

Both justify their check for the current priority with this sequence:

	/* During a "dcb app replace" command, the new app table entry will be
	 * added first, then the old one will be deleted.

With this patch, port_del_dscp_prio() is only called when the APP mask is
empty, so that sequence no longer reaches these functions.

The meaning of the prio argument has changed as well. In the add rollback it
is new_prio, which need not be the priority that user space supplied.

> +}
> +
>  static int __maybe_unused
>  dsa_user_dcbnl_add_dscp_prio(struct net_device *dev, struct dcb_app *app)
>  {
>  	struct dsa_port *dp = dsa_user_to_port(dev);
>  	struct dsa_switch *ds = dp->ds;
>  	unsigned long mask, new_prio;
> -	int err, port = dp->index;
> +	int err, restore_err, port = dp->index;
>  	u8 dscp = app->protocol;

[Severity: Medium]
This isn't a bug introduced by this patch, but does the narrowing of
app->protocol to u8 let out-of-range values through the range check in
dsa_user_dcbnl_add_dscp_prio()?

The protocol field is a __u16, and the check that follows only sees the
truncated value:

	if (dscp >= 64) {

A protocol of 0x0105 therefore passes as DSCP 5. The APP table is keyed on
the full 16-bit value, while the hardware is programmed with the truncated
one.

dsa_user_dcbnl_update_dscp_prio() has the same mismatch. It looks up the
mask with the full protocol, then passes app->protocol to callbacks that
take a u8 dscp.

For example, with {protocol 5, prio 7} configured:

  add {protocol 0x0105, prio 7}
  delete {protocol 0x0105, prio 7}
    dcb_ieee_getapp_mask() returns 0 for 0x0105
    port_del_dscp_prio() is called for DSCP 5 priority 7

This clears the hardware mapping of the entry that is still configured.

Could the range check be done on app->protocol instead?

>  
>  	if (!ds->ops->port_add_dscp_prio)
> @@ -2316,23 +2339,26 @@ dsa_user_dcbnl_add_dscp_prio(struct net_device *dev, struct dcb_app *app)
>  	new_prio = __fls(mask);

[Severity: Medium]
This is a pre-existing issue, but can mask be zero when __fls(mask) is
evaluated in dsa_user_dcbnl_add_dscp_prio()?

dcbnl_app_table_setdel() forwards the user-supplied APP entry without
checking app->priority, and dcb_ieee_getapp_mask() uses it as a shift count
into a u8:

net/dcb/dcbnl.c:dcb_ieee_getapp_mask() {
	u8 prio = 0;
    ...
		prio |= 1 << itr->app.priority;
    ...
}

An entry with priority 8 or higher can contribute no bit to the mask. If it
is the only entry for that DSCP, this becomes __fls(0), which is undefined.
Sufficiently large priorities also make the shift itself undefined.

The new helper treats a zero mask as meaning that no entries remain, so it
can clear the hardware mapping while such an entry is still in the APP
table.

Would it make sense to reject out-of-range priorities before the entry is
added?

>  
>  	err = ds->ops->port_add_dscp_prio(ds, port, dscp, new_prio);

[ ... ]

>  	if (!ds->dscp_prio_mapping_is_global)
>  		return 0;
>  
>  	err = dsa_user_dcbnl_ieee_global_dscp_setdel(dev, app, false);

[Severity: High]
This isn't a bug introduced by this patch, but can
dsa_user_dcbnl_ieee_global_dscp_setdel() use a freed net_device on switches
that set dscp_prio_mapping_is_global (ksz, lan937x, yt921x)?

It reads other_dp->user for the sibling ports under RTNL and only checks it
for NULL before passing it to dcb_ieee_setapp() or dcb_ieee_delapp().

On the teardown side, dsa_user_destroy() in net/dsa/user.c drops RTNL before
the free, and dsa_port_teardown() in net/dsa/dsa.c clears the pointer only
after that:

CPU0 (switch unbind, port 0)       CPU1 (RTM_SETDCB on port 1)
dsa_user_destroy(user0)
  rtnl_lock()
  unregister_netdevice(user0)
  rtnl_unlock()
                                   rtnl_lock()
                                   user = other_dp->user
                                     (user0, not NULL)
  free_netdev(user0)
                                   setdel(user0, app)
                                     reads user0->ifindex
                                     reads user0->dcbnl_ops->getdcbx
dp->user = NULL

The error path in dsa_user_create() has the same ordering, also without
RTNL:

	free_netdev(user_dev);
	port->user = NULL;

If CPU1 runs after NETDEV_UNREGISTER but before the free, an add would
instead insert an APP entry for a dead ifindex after dcbnl_flush_dev() has
already run.

Should the pointer be cleared under RTNL before the device is freed?

[Severity: Medium]
This is a pre-existing issue, but can the same loop in
dsa_user_dcbnl_ieee_global_dscp_setdel() also see a sibling port that is not
registered yet?

dsa_user_create() publishes the pointer without RTNL, well before the
ifindex is assigned:

net/dsa/user.c:dsa_user_create() {
    ...
	port->user = user_dev;
    ...
	ret = dsa_user_phy_setup(user_dev);
    ...
	rtnl_lock();
    ...
	ret = register_netdevice(user_dev);
    ...
}

If a DSCP APP entry is changed on an already-registered sibling port in that
window, setdel() runs on a net_device whose ifindex is still 0.

An add then inserts an APP entry keyed to ifindex 0. That entry is never
flushed, and it can make a later identical add fail with -EEXIST during
another port's setup window.

A delete gets -ENOENT for the unregistered port, so the valid request on the
sibling port fails and is rolled back.

> -	if (err) {
> -		if (ds->ops->port_del_dscp_prio)
> -			ds->ops->port_del_dscp_prio(ds, port, dscp, new_prio);
> -		dcb_ieee_delapp(dev, app);
> -		return err;
> -	}
> +	if (!err)
> +		return 0;
>  
> -	return 0;
> +restore_app:
> +	/* Restore the APP table before choosing the hardware priority. */
> +	restore_err = dcb_ieee_delapp(dev, app);

[Severity: Low]
This isn't a bug introduced by this patch, but do dcb_ieee_delapp() and
dcb_ieee_setapp() pass an uninitialized event.dcbx to the DCB event
notifiers for DSA user ports?

Both functions in net/dcb/dcbnl.c only fill it in when the device implements
getdcbx:

	struct dcb_app_type event;
    ...
	if (dev->dcbnl_ops->getdcbx)
		event.dcbx = dev->dcbnl_ops->getdcbx(dev);

dsa_user_dcbnl_ops has no getdcbx callback, so every successful DSA APP add,
delete or rollback takes this path.

cxgb4_dcb_change_notify() in drivers/scsi/cxgbi/cxgb4i/cxgb4i.c then
branches on the value before it checks which device the event is for:

	if (iscsi_app->dcbx & DCB_CAP_DCBX_VER_IEEE) {

No functional effect was found for DSA events, but KMSAN could flag the
read. Could event be zero-initialized in both functions?

> +	if (!restore_err)
> +		restore_err = dsa_user_dcbnl_update_dscp_prio(dev, app, new_prio);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-dcb-app-mask-v2-0-77f6b3258096%40kernel.org
