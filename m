Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550986;
	b=4xQia81U1KWm/lyvpH+aOdNr4o+eHL2bZKOafLhzYttRLMtpzo6eefUsxC8CVeesqP6u
	 bM7oTxzWleIRpq5cB9yP+PCxnAw3O3eDEhvj8g5t+WZw6stXvkhw6y2nwgNkeqZ/RWqeq
	 MbcN54GrhBvnNA2uKc3yzvIlqxbdm14sV9tN3zYGMP8OLpjL1mAPafELBeBn8yuvZzQLo
	 6Rz4eEMQoqzJ23+UkxofLt9tTy4sTg+f/fSE4XyvEBgJqL/E2WReHd6ah2AFDlvJ5mn6y
	 ip+6Q7wapUFGK5BHfx/CrpOKAIoaCeyXu5s50ZU5sS0mWg+TsTHiTxm4LK1TkRUm8Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550986;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rTCf01/3eRU495fLWVfJ7hnVN/yHEcZk8I0kMt8qFqs=;
	b=dafuWL53N6StXKXRXo1RmaErvBYp/467r3fGhw9el0rMRa/pk7F7DPH/bCOB3jdLUhP1
	 hXIpg8w3qA95wIT82jD+S+TtjubcLb6FHZ+jYTtUZqtS6T/CSxA9R1+8qkGCzRRA9GRuG
	 n8/VbwYW6SwvgHzFPdZzIuivVRCpklC7FE8u7+6mpwSa11T35uNj3hUISJcmBgLdbQTEC
	 xdNfkXHFhbgcn/KDAJdvB+8NqN+t7FJE10H6wZ+sKraS8hGdpDT5QbNOdrjmX1eJljt2z
	 NAPmNjFepIVhNjPtvUo2Y9Uh1iURlRfuFrabnXAQcpJn8mYhyflc1OC1Tf/lVEHLldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ1QT67N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF63606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ1QT67N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639571F000D9;
	Thu, 17 Dec 2026 23:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550985;
	bh=rTCf01/3eRU495fLWVfJ7hnVN/yHEcZk8I0kMt8qFqs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aQ1QT67NZG1TTkXEH0uQuHdYSN/gL4/aWeKyAhwclzgVmd50AQhn+qbuuEU2k7/9a
	 BPvuvzdIzXBHphAS7l7YjiQVDW8C2LzlV+KgEgRAPY/d9EfYbjYkgVArCmHcF1/0CB
	 i3FHyMoiOqEdhmhgGk1AfkCQgN3SQqXdTqae6Y0DbUBfyv9k30qKlmsxLZd5d9aP63
	 vpMAnHM2r5WohT6qGNCrd4Tglbw1SkL7CcnOJpse2uqZ3DJHWDbJqr91KmH2zv5ti1
	 8viLfB9GmnbDlOWwzwtiEJ+G0UL0TEC+7HbliexmYHK2bGT+AlOQhiiRTDDpqPSm2j
	 +kiYwiX/jCKUw==
Subject:
 Re: [PATCH net] net: dcb: include all matching priorities in the APP mask
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, tgraf@suug.ch,
 netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 23:43:04 +0000
Message-ID: <179755098493.3147.9154764164477663253@kernel.org>
In-Reply-To: <20261216-dcb-app-mask-v1-1-c362715a7c8e@kernel.org>
References: <20261216-dcb-app-mask-v1-1-c362715a7c8e@kernel.org>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch introduces a hardware/software QoS mismatch on the DSA
  DSCP replace path, and it does not fix the DSCP delete path that the…
- [Medium] The commit message describes a reproduction that cannot happen
  on the tree it is submitted against.
- [Low] The commit message frames this as a DSA fix, but
  dcb_ieee_getapp_mask() is an exported helper with several non-DSA…

--

net: dcb: include all matching priorities in the APP mask

This patch changes dcb_ieee_getapp_mask() so that it walks the whole APP
list. It ORs together the priorities of every entry that matches the
device, selector and protocol. Before, it returned only the first match
from dcb_app_lookup(). The commit message says this fixes the DSA DSCP APP
update and deletion paths on an RTL8366RB.

> On an RTL8366RB, replacing DSCP 5 with priority 7 and then adding
> priority 2 leaves both APP entries present but programs priority 2
> into the switch. Deleting another entry also fails to recover the
> highest remaining priority. This breaks the DSA DSCP APP update
> and deletion paths.

[ ... ]

> The failure was reproduced on DIR-685 hardware. The fix was built for
> ARM and verified on the updated DIR-685 image.

[Severity: Medium]
Can this reproduction happen on the tree this patch is submitted against?

drivers/net/dsa/realtek/rtl8366rb.c does not seem to wire up any DCB ops.
There is no port_add_dscp_prio, port_del_dscp_prio, port_set_default_prio
or apptrust op in rtl8366rb.c or rtl83xx.c. In that case
dsa_user_dcbnl_add_dscp_prio() returns early:

net/dsa/user.c:dsa_user_dcbnl_add_dscp_prio() {
    ...
	if (!ds->ops->port_add_dscp_prio)
		return -EOPNOTSUPP;
    ...
}

On mainline, the sequence described returns -EOPNOTSUPP for RTL8366RB
before the mask is ever read.

The reproduction and the testing seem to depend on driver support that is
not upstream yet. Could the commit message name the in-tree drivers that
are actually affected? These are felix/ocelot, ksz, yt921x, and the
default-prio path on rtl8365mb.

> diff --git a/net/dcb/dcbnl.c b/net/dcb/dcbnl.c
> index 95250658ecc15..047e895af4bcc 100644
> --- a/net/dcb/dcbnl.c
> +++ b/net/dcb/dcbnl.c

[ ... ]

> @@ -2107,9 +2107,12 @@ u8 dcb_ieee_getapp_mask(struct net_device *dev, struct dcb_app *app)
>  	u8 prio = 0;
>  
>  	spin_lock_bh(&dcb_lock);
> -	itr = dcb_app_lookup(app, dev->ifindex, -1);
> -	if (itr)
> -		prio |= 1 << itr->app.priority;
> +	list_for_each_entry(itr, &dcb_app_list, list) {
> +		if (itr->app.selector == app->selector &&
> +		    itr->app.protocol == app->protocol &&
> +		    itr->ifindex == dev->ifindex)
> +			prio |= BIT(itr->app.priority);
> +	}

[Severity: High]
Does this leave the switch out of sync with the APP table when "dcb app
replace" moves a DSCP from a higher priority to a lower one?

dsa_user_dcbnl_add_dscp_prio() programs the highest bit of this mask:

net/dsa/user.c:dsa_user_dcbnl_add_dscp_prio() {
    ...
	mask = dcb_ieee_getapp_mask(dev, app);
	new_prio = __fls(mask);

	err = ds->ops->port_add_dscp_prio(ds, port, dscp, new_prio);
    ...
}

dsa_user_dcbnl_del_dscp_prio() never reads the mask. It passes the
deleted priority straight to the driver:

net/dsa/user.c:dsa_user_dcbnl_del_dscp_prio() {
    ...
	err = dcb_ieee_delapp(dev, app);
	if (err)
		return err;

	err = ds->ops->port_del_dscp_prio(ds, port, dscp, app->priority);
    ...
}

Start from APP {dscp 5 -> 7} with the hardware at 7, then run
"dcb app replace dev swpN dscp-prio 5:2". The add comes first and the
delete second, as the comment in ocelot_port_del_dscp_prio() describes:

1. Add 5:2. The mask is BIT(7) | BIT(2), __fls() gives 7, and the
   hardware stays at 7.
2. Delete 5:7. port_del_dscp_prio(5, 7) matches the hardware value, so
   the driver clears DSCP 5.

The drivers clear the mapping when the deleted priority matches:

drivers/net/ethernet/mscc/ocelot.c:ocelot_port_del_dscp_prio() {
    ...
	if (ANA_DSCP_CFG_QOS_DSCP_VAL_X(dscp_cfg) != prio)
		return 0;

	/* Untrust this DSCP value */
	ocelot_write_rix(ocelot, 0, ANA_DSCP_CFG, dscp);
    ...
}

In the same case, ksz_port_del_dscp_prio() resets the entry to BE and
yt921x_dsa_port_del_dscp_prio() resets it to BK.

In the end the software table says 5 -> 2, but the switch no longer maps
DSCP 5 to 2. On ocelot/felix, DSCP QoS may also be turned off for the
port.

Before this patch, step 1 programmed 2 (the head entry). Step 2 then did
nothing because 2 != 7.

The commit message says the deletion path is fixed too. But a plain
"dcb app del" of the highest of several priorities for one DSCP still
goes through dsa_user_dcbnl_del_dscp_prio(). It clears the hardware even
though lower entries remain.

The error rollback in dsa_user_dcbnl_add_dscp_prio() has the same
problem. It calls port_del_dscp_prio(..., new_prio) and then
dcb_ieee_delapp().

Should the DSCP delete path work like dsa_user_dcbnl_del_default_prio()?
That would mean recomputing the mask after dcb_ieee_delapp(),
reprogramming __fls() of the remaining mask with port_add_dscp_prio(),
and calling port_del_dscp_prio() only when no entry is left.

[Severity: Low]
This isn't a bug, but dcb_ieee_getapp_mask() is exported and also has
callers outside DSA. Their priority choice changes when one
selector/protocol pair has more than one priority.

These callers use ffs() on the mask. They used to get the most recently
added entry. Now they get the lowest configured priority:

drivers/scsi/fcoe/fcoe.c:fcoe_dcb_create() {
    ...
	up = dcb_ieee_getapp_mask(netdev, &app);
    ...
	fcoe_prio = ffs(up) ? ffs(up) - 1 : 0;
    ...
}

The same change affects:

- get_iscsi_dcb_priority() in cxgb4i and cxgbit_get_iscsi_dcb_priority()
- the fcoe.up and VF default UP handling in ixgbe_dcbnl_ieee_setapp(),
  ixgbe_dcbnl_ieee_delapp() and ixgbe_update_default_up()

For example, in ixgbe_dcbnl_ieee_setapp():

drivers/net/ethernet/intel/ixgbe/ixgbe_dcb_nl.c:ixgbe_dcbnl_ieee_setapp() {
    ...
		u8 app_mask = dcb_ieee_getapp_mask(dev, app);

		if (app_mask & BIT(adapter->fcoe.up))
			return 0;
    ...
}

Here, adding a new FCoE priority while the old one still exists no longer
moves fcoe.up.

The ixgbe code looks like it was written for bitmap semantics, so
bringing them back seems reasonable. The Fixes: target is from 2012, so
this will likely be picked up for stable. Could the commit message
mention the behaviour change for FCoE, iSCSI and ixgbe?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-dcb-app-mask-v1-1-c362715a7c8e%40kernel.org
