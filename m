Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644895;
	b=OWvjGroJScF45/9TheFN+kVFfk7Lq5LqRjxZA1dPB4/MqZrriRWQKZJwfLa+i2LA6W6r
	 5Tyd87B+Y2Lcu7So2kHFjJXnFX3W662kmPcmAzgZ8sM8U/vlj5DRoxv3wcd0nrk3qeXQJ
	 DhGD8j1U50x/L3C+apexhC2LOqOP+nPbw8JkAHLLaz02MCThr96sn5pQBq2yppoS2UX94
	 fAO/x+2wh215+qsNOHu6/k6BKxxfEFQIQ/HW3/vGLrRXmmECt4s8YnemiXvPZkKgQKbsJ
	 5EQ4hDXyeN2BtKpLtQCcYCLDrjrhKin0g6SIF76Aw3TyT27udxFJUiztvxjpMokVrTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644895;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vxEyc6wmiGGI8fErf8h9GALiO/O+hImqXxsZeuA5BSU=;
	b=2+gSMmbA2t1yc1MEOpPMUbeWCnwDGu31sOMy8c/vpDSUmfq6bcJq4iJfEVZ0BvctvXWk
	 GicUs84I0G1YNmMG2vkoC1v366ouCU1gISm5+pdrSoiTuWNr9qrBYiZKtpd70KKpdAkZ8
	 IVSCpsfnQ8zrWhqOHTVFEJa36BvWVG9keao+ClM1l2+sW4ZEidnCcrp/Us8Re5/rhUPE3
	 YNWuySE37hegQgdHklPm3c/FgZfzKg0w1aJj6cgdgY9bxEmSD48bHKwEM0JNqO+dqfplS
	 IqnhM8HIm9O89FcC/M5/H2FL7Eh+U8TFdp09L2pyAjO61p0JkD++rQ2mhdzxgqFFnwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ns+znXn5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD60C606A691
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ns+znXn5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B783C1F000D9;
	Wed, 30 Dec 2026 15:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644895;
	bh=vxEyc6wmiGGI8fErf8h9GALiO/O+hImqXxsZeuA5BSU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ns+znXn5lnjFY+UFQNFA9MvB2rQjbT22SoGGoOs4xCKFyjDxDQCjZBaqUHcnvMQ8u
	 A6p///522nUE1zIe0ckgkoYTlxNuppfejxT7IanWO8RNc5gBGLIdp8K1WDqiSARx/R
	 gHfOY4USEZFKe4y4cTANtdfVSIhZF7tYoYzcjHfZmi/W8a4kKbleRyNSOASM5bR7So
	 PWZf1ardpwq+4woFUxsX6+bHpzGWYTcMdqTuo9gBgToiyyUtr0cognhPWsu/JLKj4e
	 Msj5sYspQ3+/s3/ZF6PFjM3FlQUtmdhYI6c0Uctt2ABHljUa4sy6u93/9vY/DGXz5Q
	 e5aYrdfRzXikQ==
Subject:
 Re: [PATCH net] sfc: initialize neighbour binders before publishing them
From: netdev-bot+sashiko@kernel.org
To: lee@jaeyeong.cc
Cc: netdev@vger.kernel.org, linux-net-drivers@amd.com, alex.austin@amd.com,
 andy.moreton@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 30 Dec 2026 15:34:54 +0000
Message-ID: <179864489426.2435140.4451057959316834662@kernel.org>
In-Reply-To: <20261227.bug5.30d2ff37f967a2b3@jaeyeong.cc>
References: <20261227.bug5.30d2ff37f967a2b3@jaeyeong.cc>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 (1) · High: 0 (2) · Medium: 3 (4) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] efx_bind_neigh() in
  drivers/net/ethernet/sfc/tc_encap_actions.c now performs the route and…
- [Medium] The post-publication copy in efx_bind_neigh()
  (drivers/net/ethernet/sfc/tc_encap_actions.c:203-208) sets…
- [Medium] efx_neigh_event() copies the neighbour's MAC and validity
  under n->lock (drivers/net/ethernet/sfc/tc_encap_actions.c:553-556),…
- [Low] efx_bind_neigh() writes neigh->ha and neigh->n_valid under
  neigh->lock (drivers/net/ethernet/sfc/tc_encap_actions.c:204-207),…
- [Low] The comment "New entry.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  neigh->work is never cancelled or flushed before the binder is freed…
- [High] This problem wasn't introduced by this patch, but
  efx_neigh_event() can free a binder from inside an atomic notifier.
- [High] This problem wasn't introduced by this patch, but
  efx_bind_neigh() uses the existing binder `old` without RCU protection.
- [Medium] This problem wasn't introduced by this patch, but
  efx_bind_neigh() reuses an existing binder based only on the network…
- [Medium] This problem wasn't introduced by this patch, but binders are
  keyed by the tunnel destination…
- [Medium] This problem wasn't introduced by this patch, but
  efx_bind_neigh() can attach a new encap action to a binder that…
- [Medium] This problem wasn't introduced by this patch, but
  efx_tc_update_encap() treats an encap entry as ready even when the…

--

sfc: initialize neighbour binders before publishing them

This commit moves the route and neighbour lookups and the binder field
initialization in efx_bind_neigh() ahead of the insertion into neigh_ht, so
that a neighbour notification cannot find a partially initialized binder.
After publication, the neighbour's address and validity are copied with both
the neighbour lock and the binder lock held. The error paths now release the
temporary binder's references directly.

> diff --git a/drivers/net/ethernet/sfc/tc_encap_actions.c b/drivers/net/ethernet/sfc/tc_encap_actions.c
> index 152c4639ecc6f..daadeece00087 100644
> --- a/drivers/net/ethernet/sfc/tc_encap_actions.c
> +++ b/drivers/net/ethernet/sfc/tc_encap_actions.c

[ ... ]

> @@ -127,10 +128,67 @@ static int efx_bind_neigh(struct efx_nic *efx,
>  	neigh->dst_ip = flow4.daddr;
>  	neigh->dst_ip6 = flow6.daddr;
>  

[ ... ]

> +		rt = ip_route_output_key(net, &flow4);
> +		if (IS_ERR_OR_NULL(rt)) {
> +			rc = PTR_ERR_OR_ZERO(rt);
> +			if (!rc)
> +				rc = -EIO;
> +			NL_SET_ERR_MSG_MOD(extack, "Failed to lookup route for encap");
> +			goto out_put_net;
> +		}

[Severity: Medium]
Can this reject an offload that was accepted before the patch?

The route and neighbour lookups in efx_bind_neigh()
(drivers/net/ethernet/sfc/tc_encap_actions.c) now run on every call, before
rhashtable_lookup_get_insert_fast() checks neigh_ht for an existing binder.
Previously, when a binder for the same net and destination address existed,
the function took a reference on it and did no lookup at all.

For example, suppose an encap to remote D is already offloaded and the route
to D is temporarily withdrawn. A new rule for D with a different VNI or UDP
port misses encap_ht but would match the existing binder:

efx_tc_flower_replace()
  efx_tc_flower_create_encap_md()
    efx_bind_neigh()
      ip_route_output_key() fails
      goto out_put_net

The rule now fails to offload, where before it was accepted on its fallback
action and upgraded later by efx_neigh_update(). The IPv6 lookup and the
NULL return from dst_neigh_lookup() behave the same way.

When an existing binder is found, the new egdev, ttl and neighbour are all
discarded. Could neigh_ht be checked for an existing binder first, keeping
the recheck at insertion time? The commit message doesn't mention this
change in behaviour.

> +		neigh->egdev = rt->dst.dev;
> +		netdev_hold(neigh->egdev, &neigh->dev_tracker,
> +			    GFP_KERNEL_ACCOUNT);
> +		neigh->ttl = ip4_dst_hoplimit(&rt->dst);
> +		n = dst_neigh_lookup(&rt->dst, &flow4.daddr);

[Severity: Medium]
This is a pre-existing issue, but do neighbour events reach the binder when
the tunnel destination is behind a gateway?

efx_bind_neigh() keys the binder by the tunnel destination (neigh->dst_ip and
neigh->dst_ip6 above). For a route with a gateway, dst_neigh_lookup() returns
the gateway's neighbour instead.

efx_neigh_event() in the same file then looks up the binder by the
neighbour's own address:

	memcpy(&keys.dst_ip, n->primary_key, n->tbl->key_len);

That is the gateway address, so the lookup misses and the event is ignored.

If the gateway was unresolved at bind time, does the rule stay on its
fallback action after resolution? And if the gateway's MAC changes later,
does the hardware keep using the old one?

> +		ip_rt_put(rt);
> +	}

[ ... ]

> +	refcount_set(&neigh->ref, 1);
> +	INIT_LIST_HEAD(&neigh->users);
> +	rwlock_init(&neigh->lock);
> +	INIT_WORK(&neigh->work, efx_neigh_update);

[Severity: Critical]
This isn't a bug introduced by this patch, but can neigh->work still be
queued or running when the binder is freed at driver teardown?

efx_neigh_event() takes a binder reference and calls
schedule_work(&neigh->work). There doesn't appear to be a cancel_work_sync()
or flush_work() for this work item anywhere in drivers/net/ethernet/sfc.

On removal:

ef100_pci_remove()
  ef100_remove_netdev()
    dev_close()                      <- can flush neighbours, queueing work
    unregister_netevent_notifier()   <- doesn't wait for queued work
  efx_fini_struct_tc()
    mutex_lock(&efx->tc->mutex)
    efx_tc_fini_encap_actions()
      rhashtable_free_and_destroy(&efx->tc->neigh_ht, efx_neigh_free, NULL)
    mutex_unlock(&efx->tc->mutex)
    mutex_destroy(&efx->tc->mutex)
    kfree(efx->tc)

efx_neigh_free() in tc_encap_actions.c only warns about a nonzero refcount
before calling kfree():

	WARN_ON(refcount_read(&neigh->ref));
	WARN_ON(!list_empty(&neigh->users));
	put_net_track(neigh->net, &neigh->ns_tracker);
	netdev_put(neigh->egdev, &neigh->dev_tracker);
	kfree(neigh);

If efx_neigh_update() is still queued at that point, does it run from a freed
work_struct? If it is already blocked on efx->tc->mutex, that mutex is
destroyed and freed underneath it.

Could the work be drained after the notifier is unregistered and before
efx_fini_struct_tc() takes efx->tc->mutex? Flushing inside efx_neigh_free()
would deadlock, since the mutex is held there and the worker needs it.

[Severity: High]
This is a pre-existing issue, but can efx_neigh_event() end up calling
synchronize_rcu() from inside an atomic notifier?

When schedule_work() returns false, efx_neigh_event() in tc_encap_actions.c
drops the reference it just took and may free the binder:

	if (!schedule_work(&neigh->work))
		/* failed to schedule, release the ref we just took */
		if (refcount_dec_and_test(&neigh->ref))
			efx_free_neigh(neigh);

efx_free_neigh() calls synchronize_rcu(). efx_neigh_event() has dropped its
own rcu_read_lock() by then, but call_netevent_notifiers() uses
atomic_notifier_call_chain(), which holds an outer one around each callback.

The last reference could be dropped here as follows:

- work is pending with one reference, and the last encap user is released
- a second event takes another reference, and schedule_work() returns false
- the worker runs on another CPU and drops its reference
- refcount_dec_and_test() in the event path reaches zero

With preemptible RCU, would the task then wait for a grace period that its
own read-side section is blocking? From the neighbour timer softirq, or under
tbl->lock in the flush and garbage collection paths, this would be sleeping
in atomic context.

This free also runs without efx->tc->mutex. Could the final free be deferred
to process context?

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens to encap->n_valid
when the firmware update done by this work item fails?

efx_neigh_update() calls efx_tc_update_encap() in tc_encap_actions.c, where
efx_gen_encap_header() sets encap->n_valid before the firmware is told:

	rc = efx_mae_update_encap_md(efx, encap);
	if (rc) {
		netif_err(efx, drv, efx->net_dev,
			  "Failed to update encap hdr %08x rc %d\n",
			  encap->fw_id, rc);
		return;
	}

On failure n_valid keeps the new state, while the firmware still holds the
old header. If the entry was allocated before the neighbour resolved, that
header has an all-zero destination MAC.

A later rule sharing the encap then passes efx_tc_check_ready() in
efx_tc_flower_replace() and is installed with the encap action. Should
n_valid be cleared when the update fails?

Earlier in efx_tc_update_encap(), a failure to move a live rule to its
fallback is only logged:

	rc = efx_mae_update_rule(efx, fallback->fw_id,
				 rule->fw_id);
	if (rc)
		netif_err(efx, drv, efx->net_dev,
			  "Failed to update (f) rule %08x rc %d\n",
			  rule->fw_id, rc);

Is it safe to go on and rewrite the header while the hardware may still be
using it for that rule?

> +	neigh->efx = efx;
> +	neigh->used = jiffies;
> +
>  	old = rhashtable_lookup_get_insert_fast(&efx->tc->neigh_ht,
>  						&neigh->linkage,
>  						efx_neigh_ht_params);
>  	if (old) {
> +		neigh_release(n);
> +		netdev_put(neigh->egdev, &neigh->dev_tracker);
>  		/* don't need our new entry */
>  		put_net_track(neigh->net, &neigh->ns_tracker);
>  		kfree(neigh);
> @@ -142,65 +200,12 @@ static int efx_bind_neigh(struct efx_nic *efx,
>  		neigh = old;

[Severity: High]
This is a pre-existing issue, but can old be freed before efx_bind_neigh()
takes its reference?

rhashtable_lookup_get_insert_fast() returns old after leaving its internal
RCU read-side section, and the reference is only taken later:

	if (!refcount_inc_not_zero(&old->ref))
		return -EAGAIN;

efx->tc->mutex serializes this against frees from efx_neigh_update() and
efx_release_neigh(). The failed schedule_work() path in efx_neigh_event()
can call efx_free_neigh() without that mutex.

If the bind task is preempted between the lookup and the refcount operation,
it isn't an RCU reader, so the grace period in efx_free_neigh() doesn't wait
for it. Would refcount_inc_not_zero(), and then list_add_tail(), touch freed
memory?

With preemptible RCU, that free path would block in synchronize_rcu() inside
the notifier before reaching kfree(), as described above. The use after free
needs a preemptible kernel without CONFIG_PREEMPT_RCU, or a fix that defers
the free without taking the mutex.

The added neigh_release() and netdev_put() calls lengthen the window
slightly. Could rcu_read_lock() be held across the lookup and
refcount_inc_not_zero(), or could every final free hold the mutex?

[Severity: Medium]
This isn't a bug introduced by this patch, but is old always the right binder
for the route that was just resolved?

efx_neigh_ht_params covers only net, dst_ip and dst_ip6:

	.key_len	= offsetof(struct efx_neigh_binder, ha),

The route lookup in efx_bind_neigh() also uses the source address, DSCP and
UDP destination port. With policy routing on those fields, two encaps to the
same destination can resolve to different egress devices.

The second encap still gets the first binder, and its own route result is
dropped without comparing it to old->egdev.
efx_tc_flower_create_encap_md() then picks the port from the old binder:

	to_efv = efx_tc_flower_lookup_efv(efx, encap->neigh->egdev);

Can the second rule be sent out of the wrong port, or be accepted even though
its real route leaves the switch?

[Severity: Medium]
This is a pre-existing issue, but should efx_bind_neigh() also check
old->dying before reusing the binder?

efx_tc_unregister_egdev() in tc_encap_actions.c sets neigh->dying and removes
all the users. If the binder's work is still pending, the reference held for
that work keeps the binder in neigh_ht.

A new rule for the same net and destination that takes efx->tc->mutex before
the worker runs would then attach to the dying binder. efx_neigh_event()
ignores it from then on:

	if (!neigh || neigh->dying)
		/* We're not interested in this neighbour */
		goto done;

Does the new encap then never receive neighbour updates? The new reference
also keeps the departing egdev held, which could stall its unregistration
until the rule is removed.

Could this path return -EAGAIN for a dying binder, or could
efx_tc_unregister_egdev() remove it from the hashtable?

>  	} else {
>  		/* New entry.  We need to initiate a lookup */

[Severity: Low]
This isn't a bug, but the comment no longer matches this branch of
efx_bind_neigh() in tc_encap_actions.c. The route and neighbour lookups now
run before insertion on every call, including when an existing binder is
found.

Could it describe the copy of the neighbour's address and validity after
publication instead?

[ ... ]

>  		read_lock_bh(&n->lock);
> +		write_lock_bh(&neigh->lock);
>  		ether_addr_copy(neigh->ha, n->ha);
>  		neigh->n_valid = n->nud_state & NUD_VALID;
> +		write_unlock_bh(&neigh->lock);
>  		read_unlock_bh(&n->lock);

[Severity: Medium]
Should this copy in efx_bind_neigh() (tc_encap_actions.c) also check n->dead?
efx_neigh_event() does:

	n_valid = (n->nud_state & NUD_VALID) && !n->dead;

The neighbour can be flushed or garbage collected after dst_neigh_lookup()
returns it and before this copy. neigh_flush_one() leaves a still-referenced
entry dead in NUD_NOARP, and neigh_periodic_work() can leave one dead in
NUD_STALE. Both states are part of NUD_VALID.

If the death notification arrives before insertion, it finds no binder and is
lost. If it arrives between insertion and this copy, efx_neigh_event() stores
n_valid = false and the copy overwrites it with true.

In both cases, is the binder marked valid with a dead neighbour's MAC, which
efx_gen_encap_header() then puts in the hardware encap header?

The missing check predates this patch, but the block is rewritten here and
the commit message says:

    This preserves
    synchronization with notifications that arrive after publication.

That doesn't seem to hold for a death notification. Adding the n->dead check
would fix the false valid state. The dead case would also need a fresh lookup
or -EAGAIN, since __neigh_event_send() can't resolve a dead entry.

[Severity: Medium]
Can a delayed notifier overwrite the state copied here with an older
snapshot? The race is in efx_neigh_event() in tc_encap_actions.c, which this
patch doesn't modify, but it affects the same commit message statement about
notifications that arrive after publication.

efx_neigh_event() copies the MAC and validity into local variables under
n->lock, drops that lock, and later writes them under neigh->lock:

	read_lock_bh(&n->lock); /* Get a consistent view */
	memcpy(ha, n->ha, ETH_ALEN);
	n_valid = (n->nud_state & NUD_VALID) && !n->dead;
	read_unlock_bh(&n->lock);
	...
	neigh->n_valid = n_valid;
	memcpy(neigh->ha, ha, ETH_ALEN);

Consider this sequence:

CPU1                                 CPU2
efx_neigh_event()
  snapshot S1 under n->lock
                                     neighbour changes to S2
                                     efx_neigh_event() for S2
                                       finds no binder
                                     efx_bind_neigh()
                                       inserts the binder, copies S2
  finds the binder
  S1 differs, so writes S1
  schedule_work()

Does the hardware then get the old MAC or validity until the neighbour next
changes? Two concurrent notifiers on an already published binder look able to
reorder the same way.

Would it work for efx_neigh_event() to read n and update the binder with
n->lock and neigh->lock nested in the same order as here?

[ ... ]

>  		if (!neigh->n_valid)
>  			/* Prod ARP to find us a neighbour */
>  			neigh_event_send(n, NULL);

[Severity: Low]
Is this read of neigh->n_valid in efx_bind_neigh() (tc_encap_actions.c) meant
to be outside neigh->lock? The binder is already published, so
efx_neigh_event() can write the field at the same time under the lock.

The kernel-doc for struct efx_neigh_binder in tc_encap_actions.h says:

 * @lock: protects @ha and @n_valid

The unlocked read was there before, and the outcome looks benign either way,
but KCSAN could report it. Could the validity be saved in a local variable
inside the locked section and tested here instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227.bug5.30d2ff37f967a2b3%40jaeyeong.cc
