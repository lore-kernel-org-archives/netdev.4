Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743639;
	b=HUlp9ZBEeGlCArugFbdgcg8wP2OcSNJha95/dEdz6cZpGrD6Pkf8vfDi+jT+mSov8VMC
	 rb0xDDN8X0ZyaRIV0gkfpakzgOBFYxrGZ9vHB9toFrp1hRzxqpa3cF0Z4VaJo1iWd/Jrd
	 4PQ0KUai61TjK+D04ai3gTePQgX+Ebtn2/Wc8JYrpkCs98rntm77qxsBpv6F/4FFk/l0E
	 hP+FHMtCQlbu+47h5cmdSGqbHhFqr1Fv8QI5eUY9SvauK8w92ju2iYlh6ybxlX49ifnDX
	 tsrqs9sn6Be0XZGG+dkxszNDdQYXNzd0oZfEB3rH76SJ+e14Hw8C7Aud2vhxzne8+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743639;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S0LjPPnRiliSI+7uoAHSIIZoBrpWR13m3N+/pEubKAQ=;
	b=Yo22ubyIhLBf0kSOoTy3y7FPmw9eptsg32fPPD+jirg7b3uyCG5uHm3nOoJw8d/si3TT
	 zH/E3in9nxjFrpSVD5H2/Yr0ZsSmUa2jOnbcEBPeneBPruZX55IsXkdlRXDcM3P9BmEwd
	 k7bkAo6JXI3rQsfLA7AIQ2qRrMCcINczEjuxuoWeUi0P760TpmoRWgZIQ9GjwWJVhBa7d
	 Yd1X4V97VhcOVFswoUTZ7A1nPPfTduo8NimcQ9Sbc0aYauUYwMK7wfpXF+Qd28GuF6MxS
	 ourMlGHm7waj3hGY4lYA+qL35/AhJKOZQptHwhLgM4nXOBGAIW4hOcj8H73P6rbLVcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQ8rx9V+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D716606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQ8rx9V+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD1F21F000D9;
	Sun, 20 Dec 2026 05:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797743638;
	bh=S0LjPPnRiliSI+7uoAHSIIZoBrpWR13m3N+/pEubKAQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PQ8rx9V+dUUyldYhZ0D423R4HoyvDU6lUAYlM71ySb9S7GZ/WGYaK71dwpmwIa6/k
	 qDBHFu6ZHIfKNUw+EzGbQvXS3aBRiZ8jiwgFGgXHvaJTSm3UUKG0tOaxpZj2c2qfVF
	 oaoxPgUFn+BPyVa7LPftdhWIETmcuQT9quchm7au0isBHqUlGVrnPyNA5YHGnjfC2H
	 zHbuUh/3jRlPCmukRZmdr6QelyoCXa3RjDYH9/ykh9RMNaFWOV/fSjlhlrNPM26yEF
	 VQtzVZkzzd3OdYc3kH/sSpXqsKB8AnKaBVCKwkRpH+cPfMRGA1gmFiRaCr2bYq1l5Q
	 F8yiW/f+61qDQ==
Subject: Re: [PATCH net-next v2 1/2] ice: clear stale rate_node pointers in
 ice_tear_down_devlink_rate_tree()
From: netdev-bot+sashiko@kernel.org
To: przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, anthony.l.nguyen@intel.com, mschmidt@redhat.com,
 edumazet@kernel.org, horms@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch, jacob.e.keller@intel.com, poros@redhat.com
Date: Sun, 20 Dec 2026 05:13:57 +0000
Message-ID: <179774363739.3147.15571738535327453913@kernel.org>
In-Reply-To: <20261219043108.70389-2-przemyslaw.kitszel@intel.com>
References: <20261219043108.70389-2-przemyslaw.kitszel@intel.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (3) · Medium: 1 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ice_devlink_rate_clear_tx_topology()
  (drivers/net/ethernet/intel/ice/devlink/devlink.c:846-850) now takes…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the exported
  devlink-rate objects survive a PF reset while the ice_sched_node…
- [High] This problem wasn't introduced by this patch, but a user-
  initiated devlink rate delete can leave ice_sched_node::rate_node…
- [High] At this commit, ice_tear_down_devlink_rate_tree() is called with
  RTNL held (ice_pf_dcb_cfg() from dcbnl at ice_dcb_lib.c:372,…
- [Medium] This problem wasn't introduced by this patch, but
  ice_tear_down_devlink_rate_tree() destroys only the VF rate leaves…
- [Medium] This problem wasn't introduced by this patch, but
  ice_devlink_rate_init_tx_topology() (devlink.c:818) dereferences…
- [Medium] This problem wasn't introduced by this patch, but
  ice_devlink_rate_node_new() allocates an ice_sched_node with…

--

ice: clear stale rate_node pointers in ice_tear_down_devlink_rate_tree()

The patch clears the ice_sched_node::rate_node pointers in
ice_tear_down_devlink_rate_tree() before devl_rate_nodes_destroy() frees
the devlink rate nodes. This fixes a use-after-free on a later re-export.

It also makes ice_devlink_rate_clear_tx_topology() skip the clearing when
the port is not ready. In ice_devlink_rate_node_del() and
ice_devlink_set_parent(), the extack check now comes before the pi->root
dereference.

> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> index 5a69f0f8a7bc4..ce411730ee8f6 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> @@ -705,6 +705,7 @@ void ice_tear_down_devlink_rate_tree(struct ice_pf *pf)
>  	}
>  	mutex_unlock(&pf->vfs.table_lock);
>  
> +	ice_devlink_rate_clear_tx_topology(ice_get_main_vsi(pf));
>  	devl_rate_nodes_destroy(devlink);
>  	devl_unlock(devlink);
>  }

[Severity: Medium]
This isn't a bug introduced by this patch, but are the SF rate leaves
meant to survive this teardown? The loop just above only destroys the VF
leaves:

	ice_for_each_vf(pf, bkt, vf) {
		if (vf->devlink_port.devlink_rate)
			devl_rate_leaf_destroy(&vf->devlink_port);
	}

For SF leaves, devl_rate_nodes_destroy() only calls the
rate_leaf_parent_set op with a NULL parent and sets devlink_rate->parent
to NULL. ice_devlink_set_parent() treats that call as a no-op.

On the next ice_devlink_rate_init_tx_topology(), ice_traverse_tx_tree()
skips any SF that already has a rate leaf:

		sf = pf->vsi[node->vsi_handle]->sf;
		if (!sf->devlink_port.devlink_rate)
			...
			devl_rate_leaf_create(&sf->devlink_port, node,
					      node->parent->rate_node);

After a DCB on/off cycle, does that leave the SF leaves without a parent
in the devlink rate view? Their VSI scheduler nodes are still under the
re-exported parents.

[Severity: High]
This is a pre-existing issue, but can this function deadlock against a
devlink reload? It is called with RTNL held from ice_pf_dcb_cfg() (dcbnl)
and from ice_setup_tc_mqprio_qdisc(). It then takes the devlink lock and
pf->vfs.table_lock:

	devl_lock(devlink);
	mutex_lock(&pf->vfs.table_lock);

Other ice paths take these locks in the opposite order.
ice_devlink_reinit_down() runs with the devlink lock already held by the
devlink core and then takes RTNL:

	/* No need to take devl_lock, it's already taken by devlink API */
	ice_unload(pf);
	rtnl_lock();

ice_eswitch_detach_vf() also calls devl_lock() before it reaches
rtnl_lock() through the switchdev disable path.

The next patch in this series, "ice: don't block on locks in
ice_tear_down_devlink_rate_tree()", fixes this. It switches to
mutex_trylock()/devl_trylock() and returns -EAGAIN.

> @@ -843,7 +844,9 @@ void ice_devlink_rate_clear_tx_topology(struct ice_vsi *vsi)
>  	struct ice_port_info *pi = vsi->port_info;
>  
>  	mutex_lock(&pi->sched_lock);
> -	ice_clear_rate_nodes(pi->root->children[0]);
> +	/* the Tx scheduler tree is gone during a reset */
> +	if (pi->port_state == ICE_SCHED_PORT_STATE_READY)
> +		ice_clear_rate_nodes(pi->root->children[0]);
>  	mutex_unlock(&pi->sched_lock);
>  }

[Severity: Medium]
Is pi->sched_lock still usable in the state this check is meant to
handle? While a reset is in flight or after a failed rebuild, the mutex
has already been destroyed:

ice_prepare_for_reset()
  ice_sched_clear_port()
	pi->port_state = ICE_SCHED_PORT_STATE_INIT;
	mutex_lock(&pi->sched_lock);
	ice_sched_clear_tx_topo(pi);
	mutex_unlock(&pi->sched_lock);
	mutex_destroy(&pi->sched_lock);

The failed-rebuild path, ice_sched_cleanup_all()->ice_sched_clear_port(),
ends in the same state.

Only a successful ice_sched_init_port() re-initializes the lock, and it
sets the state before mutex_init():

	pi->port_state = ICE_SCHED_PORT_STATE_READY;
	mutex_init(&pi->sched_lock);

A dcbnl set (for example ice_dcbnl_setets()) or mqprio channel mode can
reach ice_tear_down_devlink_rate_tree() in that window. It would then
lock and unlock a destroyed mutex, which trips the lock->magic check with
CONFIG_DEBUG_MUTEXES. If a rebuild runs at the same time, mutex_init()
can reset the lock while the dcbnl thread holds it.

The other Tx scheduler helpers that the commit message refers to, such as
ice_ena_vsi_txq(), check port_state before they touch sched_lock:

	if (!pi || pi->port_state != ICE_SCHED_PORT_STATE_READY)
		return -EIO;

Should the port_state check come before mutex_lock() here too? The
follow-up patch "ice: don't block on locks in
ice_tear_down_devlink_rate_tree()" does not change this function.

[Severity: Medium]
This isn't a bug introduced by this patch, but the counterpart function
ice_devlink_rate_init_tx_topology() still dereferences pi->root without
a port_state check, and before taking sched_lock:

	tc_node = pi->root->children[0];
	mutex_lock(&pi->sched_lock);

This function now treats pi->root as possibly gone. Could a repr add,
through ice_repr_set_tx_topology() from ice_eswitch_attach_vf() or SF
attach, also find pi->root NULL during a reset?

The VF path inside ice_reset_all_vfs() runs after a successful rebuild.
It is not clear that SF attach can overlap a reset, so this may only be
an inconsistency between the two functions.

> @@ -999,11 +1002,14 @@ static int ice_devlink_rate_node_del(struct devlink_rate *rate_node, void *priv,
>  	struct ice_sched_node *node, *tc_node;
>  	struct ice_port_info *pi;
>  
> +	if (!extack)
> +		return 0;
> +
>  	pi = ice_get_pi_from_dev_rate(rate_node);
>  	tc_node = pi->root->children[0];
>  	node = priv;
>  

[Severity: High]
This is a pre-existing issue, but the new check only covers calls with
no extack. For a user request, both ice_devlink_rate_node_del() and
ice_devlink_set_parent() still do this:

	tc_node = pi->root->children[0];

Can pi->root be NULL here during a reset, or after a failed one?

There is a related question: do the exported devlink rate objects outlive
a PF reset while the ice_sched_node objects in their priv are freed? The
reset path frees every scheduler node:

ice_prepare_for_reset()
  ice_sched_clear_port()
    ice_sched_clear_tx_topo()
      ice_free_sched_node(pi, pi->root)

Nothing on the reset path calls devl_rate_nodes_destroy().
ice_eswitch_detach() only calls it when the last repr goes away, and
ice_reset_all_vfs() detaches and re-attaches one VF at a time. With two
or more reprs, the old devlink_rate->priv pointers keep pointing at freed
nodes. The same happens with only SF reprs, because ice_reset_all_vfs()
returns early when there are no VFs.

A later "devlink port function rate set" of tx_max, tx_share,
tx_priority or tx_weight would then reach, for example:

ice_devlink_rate_node_tx_max_set()
  ice_set_object_tx_max(pi, node, ...)

That writes into the freed node. A user-initiated
ice_devlink_rate_node_del() would also read node->num_children from the
freed node and could call ice_free_sched_node() on it.

> -	if (!rate_node->parent || !node || tc_node == node || !extack)
> +	if (!rate_node->parent || !node || tc_node == node)
>  		return 0;

[Severity: High]
This isn't a bug introduced by this patch, but can a user-initiated
delete leave node->rate_node pointing at freed memory? That is the same
state this patch fixes for DCB teardown.

devlink_nl_rate_del_doit() frees the devlink_rate whatever the driver
returns:

	err = devlink->ops->rate_node_del(rate_node, rate_node->priv,
					  info->extack);
	if (rate_node->parent)
		refcount_dec(&rate_node->parent->refcnt);
	list_del(&rate_node->list);
	kfree(rate_node->name);
	kfree(rate_node);

ice_devlink_rate_node_del() returns 0 here for root-level exported nodes.
It returns -EINVAL further down when the scheduler node still has
children:

	if (node->num_children)
		return -EINVAL;

In both cases the scheduler node is kept and node->rate_node is not
cleared.

Exported queue-group nodes only have scheduler leaf children, which are
not exported. Their devlink refcnt is therefore 1 and the core allows the
delete. Their ancestors can then be deleted from the bottom up in the
same way.

If the VF leaves are first moved to a user-created node, the original
VSI parent can be deleted like this. ice_sched_get_free_vsi_parent()
picks the first VSI parent with free capacity, so a later SF add can land
under that parent. ice_traverse_tx_tree() then does:

			devl_rate_leaf_create(&sf->devlink_port, node,
					      node->parent->rate_node);

Would that call refcount_inc() on the freed devlink_rate? Would
devlink_rate_notify() then read parent->name from freed memory?

[Severity: Medium]
This is a pre-existing issue, but does this early return leak the
ice_sched_node allocated in ice_devlink_rate_node_new()?

	node = devm_kzalloc_obj(ice_hw_to_dev(pi->hw), *node);
	...
	*priv = node;

If a rate node is added and then deleted before it gets a parent,
!rate_node->parent is true and nothing calls devm_kfree(). The core then
frees the devlink_rate, which held the only reference. Each add/del
cycle would leak one devm allocation until the PF is unbound.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219043108.70389-1-przemyslaw.kitszel%40intel.com
