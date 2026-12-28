Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492787;
	b=AF2GDICFVEmBr+7wD+3qcoSFF6iGzOfGfjZ+JaoXlP5OgOQI1AZzcjzTRqy73H9xwFos
	 OPO8weL45PlXW7Gxi80dG3l3uXl1pqc9sMdSeVj4tQ7ztgG1YYWVj4yZUWUr78bOQBoSi
	 GcqkRP7puIJlge6ZjURjCQKv86nfwpMYdxSCLChqVLoPrI79CjNRnOT070Aa+MUzjdXje
	 Qehfq6GtS1f1ONsJ6/MyPk+iUBKF5kfowHUTlICmu99hQ8bHk9/h+ZfJVzBlkiXhBNalx
	 xGSSJREH5X4giLualBVvaoClbutlrkMGYURWaDL2vRQbZ/rpa9VzG+K4kTBZYrmLpnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492787;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YA7GRpIVZGrtFtHFYqEj2qas/1S1Ytb1Ned9vndgru8=;
	b=rwoYvfU43RKiLADd9D0AeWBHXAWLxyQaFRUErhwHkZrn2k/3MvbGUN/rIicYMKZI+Bn4
	 a5Hh4DyAFBxh+6w4MvtxyNjrvKIvm/ytsP2x+2mvrJVhlNJhGiduDKMnF7JvDokkL/90O
	 LOL0tjKu2khnkPl8aakU+wf46PDvu8YN+LfcqFpm2EZ1llGSCHWIotXoYj8GyOg2E0cu7
	 1Bg5Gtamml/bbWbP5YQ6N/A4WvqjVAR4ZtfTMG5lXFWdAkPxfvDOaTq74Ze8X/jAQwjEb
	 eDa0/gqad3QUR8FnVyh2yinLszJEnKwpemaeEfJxbzDRxBm1WYNlHtiG633buneSUfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHhKi0ye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D04E606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHhKi0ye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3DB21F000D9;
	Mon, 28 Dec 2026 21:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492786;
	bh=YA7GRpIVZGrtFtHFYqEj2qas/1S1Ytb1Ned9vndgru8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aHhKi0yeb+kJdtmnJeuPLgSi3ydUO8ucnGIRMQJxomwhTbCz2h26ljR0aPqyBCbBp
	 wkVX5+4EaDKNjTX9JuWyj11eJIutm/+vhTR+j96BhEyKlwKI8TCUqlN8Rmbw7SAibn
	 g0B8mUa9EUcS1GsOuvTJchhTnqdrzR3rZBsexx/CXaMuGIYWIOKWEY6HMdoGyJNN8X
	 gCneJUfWMxGTX+QhDpufuXnw1FPUnM2ObaNHTjUQksXEP+m7NNl1ypuvhAP8ftp2I1
	 W+jjAi9LVGuChUgnjR/YZKMskztp6Cal58UYq7e314lSC9GSNmakTOtAJ4GYwnYhjL
	 QsyJX4nNKLEQA==
Subject: Re: [PATCH net 4/6] bonding: wait for RCU readers before freeing the
 old slave's SAs
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, razor@blackwall.org, leon@kernel.org, hangbin.liu@linux.dev,
 steffen.klassert@secunet.com, cratiu@nvidia.com, jianbol@nvidia.com,
 tariqt@nvidia.com, jarod@redhat.com, acassen@corp.free.fr, manbing3@gmail.com,
 pointerliu@126.com, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 21:19:45 +0000
Message-ID: <179849278524.2435140.9248000229580431121@kernel.org>
In-Reply-To: <20261225031758.2043429-4-sashal@kernel.org>
References: <20261225031758.2043429-4-sashal@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 (2) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] bond_ipsec_del_sa_all()
  (drivers/net/bonding/bond_main.c:633-644) treats XFRM_STATE_DEAD as…
- [Medium] bond_ipsec_del_sa_all()
  (drivers/net/bonding/bond_main.c:620-660) now deletes every SA first,…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the
  synchronize_net() in bond_ipsec_del_sa_all()…
- [High] This problem wasn't introduced by this patch, but at this commit
  bond_ipsec_add_sa_all() (drivers/net/bonding/bond_main.c:557-574)…
- [High] This problem wasn't introduced by this patch, but at this commit
  bond_ipsec_del_sa_all() (drivers/net/bonding/bond_main.c:614-644)…

--

bonding: wait for RCU readers before freeing the old slave's SAs

This commit splits bond_ipsec_del_sa_all() into two passes. All SAs are
deleted from the old slave first, then synchronize_net() is called once, and
only then are the SAs freed. The device needed for the deferred free is
remembered in a new old_dev field in struct bond_ipsec.

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 4904e6cf6bbf9..b889f4b83d9f8 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c

[ ... ]

> @@ -637,10 +638,27 @@ static void bond_ipsec_del_sa_all(struct bonding *bond)
>  								    ipsec->xs);
>  		spin_unlock_bh(&ipsec->xs->lock);
>  
> -		if (real_dev->xfrmdev_ops->xdo_dev_state_free)
> -			real_dev->xfrmdev_ops->xdo_dev_state_free(real_dev,
> -								  ipsec->xs);
> +		if (real_dev->xfrmdev_ops->xdo_dev_state_free) {
> +			ipsec->old_dev = real_dev;

[Severity: High]
This is a pre-existing issue, but can real_dev be a different device here than
the one that holds the SA?

In bond_ipsec_del_sa_all(), real_dev comes from bond->curr_active_slave.
xs->xso.real_dev is only checked for being non-NULL and is not compared with
it.

bond_ipsec_add_sa() in drivers/net/bonding/bond_main.c programs the slave
before it takes ipsec_lock:

	err = real_dev->xfrmdev_ops->xdo_dev_state_add(real_dev, xs, extack);
	if (!err) {
		xs->xso.real_dev = real_dev;
		...
		mutex_lock(&bond->ipsec_lock);
		list_add(&ipsec->list, &bond->ipsec_list);

If a failover from slave A to slave B completes between the add and the
list_add(), the entry is listed with real_dev pointing to A while B is active.
The next failover then passes A's offload_handle to B's delete callback, and
old_dev records B for the free.

ixgbe_ipsec_del_sa() uses offload_handle as an index into its own table and
only checks that the slot is in use. Could this clear an unrelated SA on B
while A's entry stays programmed?

This appears to be resolved later in the series by "bonding: serialize adding
an SA with a failover".

> +			need_free = true;
> +		}

[Severity: High]
Can this mark an SA for freeing when the driver's delete callback has never
run for it?

The code just above in bond_ipsec_del_sa_all() takes XFRM_STATE_DEAD as proof
that the delete was already done:

		ipsec->xs->xso.real_dev = NULL;
		/* Don't double delete states killed by the user. */
		if (ipsec->xs->km.state != XFRM_STATE_DEAD)
			real_dev->xfrmdev_ops->xdo_dev_state_delete(real_dev,
								    ipsec->xs);

Two xfrm paths set XFRM_STATE_DEAD without holding x->lock and only call the
delete afterwards. One is the error path of xfrm_add_sa() in
net/xfrm/xfrm_user.c. The other is the success path of xfrm_state_update() in
net/xfrm/xfrm_state.c, which holds x1->lock but not x->lock:

		x->km.state = XFRM_STATE_DEAD;
		xfrm_dev_state_delete(x);

If a failover runs between those two statements:

CPU1
xfrm_add_sa()
  x->km.state = XFRM_STATE_DEAD;

CPU2
bond_ipsec_del_sa_all()
  xso.real_dev = NULL;
  state is XFRM_STATE_DEAD, xdo_dev_state_delete() is skipped
  synchronize_net();
  xdo_dev_state_free();

CPU1
  xfrm_dev_state_delete(x)
    bond_ipsec_del_sa()
      xso.real_dev is NULL, returns without calling the driver

On mlx5, only mlx5e_xfrm_del_state() removes the entry from ipsec->sadb, while
mlx5e_xfrm_free_state() ends in kfree(sa_entry). Would the freed sa_entry then
stay in the xarray, where mlx5e_ipsec_offload_handle_rx_skb() can still find
it?

The grace period doesn't help in this case because the entry was never
unpublished. The commit message describes the problem as "A packet that is
received during a failover can use a freed SA", and that seems to remain
reachable through this window.

The commit message of "bonding: serialize adding an SA with a failover" says
that closing the race with a delete called without x->lock needs a change in
net/xfrm, but no patch in the series appears to make that change.

This was found by reading the code and has not been reproduced.

>  	}
> +
> +	if (!need_free)
> +		goto out;
> +
> +	/* Wait for the drivers' RCU readers of the deleted SAs. */
> +	synchronize_net();

[Severity: Critical]
This isn't a bug introduced by this patch, but does this grace period cover
transmit packets that are already prepared for hardware ESP and waiting in the
old slave's qdisc?

esp_xmit() in net/ipv4/esp4_offload.c sets XFRM_XMIT before the packet reaches
the slave. The packet can then sit in the slave's qdisc outside any RCU
read-side section. Its secpath holds a reference on the xfrm_state, but not on
the driver's sa_entry.

If the failover leaves the old slave up, for example on an active_slave change
or a switch back to a recovered primary, bond_ipsec_del_sa_all() waits here and
then calls mlx5e_xfrm_free_state(). That does kfree(sa_entry) and leaves
x->xso.offload_handle pointing to it.

When the packet is dequeued, validate_xmit_xfrm() in net/xfrm/xfrm_device.c
returns it unchanged:

	if (!xo || (xo->flags & XFRM_XMIT))
		return skb;

mlx5e_ipsec_handle_tx_skb() then only checks that offload_handle is non-zero
before doing:

	sa_entry = (struct mlx5e_ipsec_sa_entry *)x->xso.offload_handle;
	sa_entry->set_iv_op(skb, x, xo);

Can this call set_iv_op() through a freed sa_entry? The window seems to last
until bond_ipsec_add_sa_all() stores a new handle, and to stay open if there is
no new slave or the add fails.

Drivers with index-type handles look affected in a related way. Once
bond_ipsec_add_sa_all() has stored the new slave's handle, ixgbe_ipsec_tx() on
the old slave uses it as an index into its own tx_tbl[]. Could it pick an
unrelated SA if that slot is in use?

The same delete, wait and free sequence appears to remain at the end of the
series. This was found by reading the code and has not been reproduced.

[Severity: High]
This is a pre-existing issue, but should the delete in bond_ipsec_add_sa_all()
also be followed by a grace period before the matching free?

At this commit, bond_ipsec_add_sa_all() in drivers/net/bonding/bond_main.c
still adds a dead state to the new slave and then deletes it again:

		if (ipsec->xs->km.state == XFRM_STATE_DEAD &&
		    real_dev->xfrmdev_ops->xdo_dev_state_delete)
			real_dev->xfrmdev_ops->xdo_dev_state_delete(real_dev,
								    ipsec->xs);
		ipsec->xs->xso.real_dev = real_dev;

If the user deletes the SA during the failover, xfrm_state_gc_task() may
already have passed its synchronize_rcu():

xfrm_state_gc_task()
  synchronize_rcu();
  xfrm_state_gc_destroy()
    xfrm_dev_state_free()
      bond_ipsec_free_sa()
        mutex_lock(&bond->ipsec_lock);    <- blocked by the failover

Once bond_ipsec_add_sa_all() drops ipsec_lock, bond_ipsec_free_sa() sees the
new real_dev and calls xdo_dev_state_free() right after the delete.

Can a reader in mlx5e_ipsec_offload_handle_rx_skb() that loaded sa_entry
between the add and the delete then use freed memory?

The commit message mentions this case, and it appears to be closed at the end
of the series by "bonding: don't offload dead xfrm states to the new slave".

> +
> +	list_for_each_entry(ipsec, &bond->ipsec_list, list) {
> +		real_dev = ipsec->old_dev;
> +		if (!real_dev)
> +			continue;
> +
> +		ipsec->old_dev = NULL;
> +		real_dev->xfrmdev_ops->xdo_dev_state_free(real_dev, ipsec->xs);

[Severity: Medium]
With all deletes now done before the first free, can inbound ESP packets be
lost on mlx5 for longer during an administrative failover?

mlx5e_xfrm_del_state() only erases the software entry:

	old = xa_erase_bh(&ipsec->sadb, sa_entry->ipsec_obj_id);

The hardware decrypt rule is removed later, in mlx5e_xfrm_free_state():

	mlx5e_accel_ipsec_fs_del_rule(sa_entry);

So in bond_ipsec_del_sa_all() every inbound SA of the old slave stays armed in
hardware without a sadb entry. This lasts for the synchronize_net() plus the
teardown of all SAs freed before it in this loop.

If active_slave is changed while the old slave is up and receiving, the NIC
still decrypts matching packets. mlx5e_ipsec_offload_handle_rx_skb() then
misses in the sadb and calls secpath_reset(), so the packet reaches the stack
without CRYPTO_DONE, where software ESP is expected to reject it.

Before this patch the gap was limited to each SA's own teardown. Now it seems
to grow with the number of offloaded SAs, and the order is the same at the end
of the series. The duration was not measured on hardware, and with few SAs the
effect should be small.

Unpublishing before the grace period is needed, so the order itself isn't
wrong, but could the commit message mention this cost?

> +	}
> +out:
>  	mutex_unlock(&bond->ipsec_lock);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225031758.2043429-1-sashal%40kernel.org
