Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743640;
	b=p6SB9pPLRLdyYrgw5FZrwc1Jb8inq9xjA5jn7raWWkLZw6W9lYX6unEhqXESVma3BOd/
	 mXREcn5CqM+9J+LwdAQRJUsG2FLfhhle2DTDpj36ErpMxH2dUELgk2+efaUv3Zf4e8H0p
	 LCt+sVkYI+WC10GqMW01S2ZbtPbsz7XTK1pE/lpRpJ1XDtHe3Kd0lt4quRE/9M7/w9Yrj
	 i+CU4h+V1xPj6DSVfoVvhEu0CL90hrrwhNh0rtJGAZQAsSc8BfR6dPi8/4/MOYDiRs+bS
	 R+agP/Bhu0yeXyoXfKOyw94i2bAC5fEgk+a94JokY71OxhTUWFllVJkvXvHALFXBKLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743640;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YnfPWx35U7mHjk8M07aZakYTN45NWc/Y0+SDefkFg0Y=;
	b=pg7qNaa432Q39RsDEH9RjtbKa8aPn6UAfwhnmiDoRdH1PwU/V77bkIJaSPMw5uhr2NvU
	 Vuz2FG7HtLXYNgnAhb5FJzJU//DIhTVy4VaV7Em+kCZNArSrJxPZQ+qROfHBgeQpkl4HZ
	 CvB+vKvrXggDjIAF8wf29YxDh6Hs+iRDAO0J50beuSCvZHdBOcO1B084pFfmf6T5pcYsZ
	 Lr4D94kEt1B1wJpSb2VS6ChscWPnV7tfUGrgFdp9b3Awl2dEd5TgjGq8QMYaP2ZvvNIQH
	 08fWtL8jtfDHs1RcJhw5EgKIXsQW5aYZjVrD7uuc8tu9gK/apYBPV/S1zFAQ8yvbk3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COUJmp73;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1A7606A338
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COUJmp73
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31BC61F000D9;
	Sun, 20 Dec 2026 05:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797743639;
	bh=YnfPWx35U7mHjk8M07aZakYTN45NWc/Y0+SDefkFg0Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=COUJmp73f8vHj2Hy6//s8e1/UZZVv16ZF25Rr1So7pOm8LteXvp8LwqgPFPe7g2qc
	 zDe7M2dk64SQdi69xjBHoXBOMBlrzD/4K4SchCNz1OdSZd7UTqvO2EC8fkzodHlYcr
	 cCqqi8FOwFr9ijoJTIP5q75OO2XzCFZBkx51D/wjZYFqt2Tl0sBp0yEvuk5WfIxJT5
	 wree43yiAzVlGFTutt+G3Oa79WpchDwKfnksuGd++aRsvg25q+I1bQ0UPQR58CIfYP
	 9OsV5dXnvUIlo08ddV33RmrTFdRlQ30TBh62E1dnx/JxEQGM634XOpgD9bJlkSOQIe
	 Th/ylyOvYeREQ==
Subject: Re: [PATCH net-next v2 2/2] ice: don't block on locks in
 ice_tear_down_devlink_rate_tree()
From: netdev-bot+sashiko@kernel.org
To: przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, anthony.l.nguyen@intel.com, mschmidt@redhat.com,
 edumazet@kernel.org, horms@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch, jacob.e.keller@intel.com, poros@redhat.com
Date: Sun, 20 Dec 2026 05:13:58 +0000
Message-ID: <179774363878.3147.2508699465556120148@kernel.org>
In-Reply-To: <20261219043108.70389-3-przemyslaw.kitszel@intel.com>
References: <20261219043108.70389-3-przemyslaw.kitszel@intel.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 6 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new -EAGAIN error path in ice_set_priv_flags()
  (drivers/net/ethernet/intel/ice/ice_ethtool.c) only does…
- [Medium] ice_tear_down_devlink_rate_tree() avoids the lock inversion
  with mutex_trylock(&pf->vfs.table_lock) and devl_trylock(devlink), and…
- [Medium] ice: ice_pf_dcb_cfg() calls rate tree teardown without RTNL on
  reload
- [Medium] ice: stale rate_tree_exported in legacy mode and unchecked
  mqprio teardown
- [Medium] ice: TOCTOU and data race on is_custom_tx_enabled and DCB
  flags
- [Medium] ice: ice_devlink_rate_clear_tx_topology() locks destroyed
  sched_lock
- [Low] The commit message and Fixes tag miss a second bug that this
  patch fixes: a self-deadlock during probe and devlink reload.
- [Low] ice: Fixes tag cites refactor fff292b47ac1 instead of
  80fe30a8c1f4

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ice_dcbnl_setapp() (drivers/net/ethernet/intel/ice/ice_dcb_nl.c),…

--

ice: don't block on locks in ice_tear_down_devlink_rate_tree()

This patch makes ice_tear_down_devlink_rate_tree() trylock
pf->vfs.table_lock and the devlink lock and return -EAGAIN on contention.
When no rate tree is exported, it now skips the teardown and takes no lock.
The error is passed back to dcbnl setapp and to the ethtool fw-lldp-agent
priv flag, and RTNL is now taken around the rate tree export and around the
teardown in the switchdev detach path.

> Return early, without taking any lock, when no tree is exported. Track
> that with a flag, written under both RTNL and the devlink lock, so it is
> stable under RTNL. Take RTNL for the export, so it is ordered against
> enabling DCB, which tears the tree down first. This way DCB configuration
> fails on contention only when there is a tree to tear down. It also covers
> ice_pf_dcb_cfg() with locked == false, called from probe or devlink reload,
> where the devlink lock is already held and RTNL is not. There, the old
> code hung on that lock whenever the FW LLDP agent had negotiated more
> than one TC.

[ ... ]

> Fixes: fff292b47ac1 ("ice: add VF representors one by one")

[Severity: Low]
Is fff292b47ac1 the right commit for the Fixes tag?

Both inversions this patch avoids look older than the per-VF
representor rework. ice_tear_down_devlink_rate_tree() was added by
80fe30a8c1f4 ("ice: Prevent ADQ, DCB coexistence with Custom Tx
scheduler"). It already took devl_lock() and then pf->vfs.table_lock,
and was already called under RTNL from ice_pf_dcb_cfg() and
ice_setup_tc_mqprio_qdisc().

At that point ice_free_vfs() held table_lock and went through
ice_eswitch_release()->ice_eswitch_disable_switchdev()
->ice_repr_rem_from_all_vfs(). That path unregistered the representor
netdevs (so RTNL) and took devl_lock() for devl_rate_nodes_destroy().

fff292b47ac1 only moved representor attach and detach from bulk to
per-VF. Stable trees that have 80fe30a8c1f4 but not fff292b47ac1 carry
the same deadlock. With the current tag they would not get this fix.

Should the tag be Fixes: 80fe30a8c1f4 instead?

[Severity: Low]
Should this probe/reload hang get its own Fixes tag?

ice_probe() holds the devlink lock across ice_load():

    devl_lock(priv_to_devlink(pf));
    err = ice_load(pf);

Before this patch, the following chain took the same non-recursive mutex a
second time whenever the FW LLDP agent had negotiated more than one TC:

ice_load()->ice_init_features()->ice_init_pf_dcb(pf, false)
  ->ice_dcb_init_cfg()->ice_pf_dcb_cfg(locked=false)
  ->ice_tear_down_devlink_rate_tree()->devl_lock()

That is a self-deadlock, not the table_lock/devlink ABBA named in the
subject. It looks like it comes from 41cc4e53934c ("ice: Remove and readd
netdev during devlink reload"), which started holding devl_lock across
ice_load() in probe.

Would it make sense to add Fixes: 41cc4e53934c and mention the probe hang
in the subject or the first paragraph?

> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> index ce411730ee8f6..ad905a55f676d 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c

[ ... ]

> -void ice_tear_down_devlink_rate_tree(struct ice_pf *pf)
> +int ice_tear_down_devlink_rate_tree(struct ice_pf *pf)
>  {
>  	struct devlink *devlink;
>  	struct ice_vf *vf;
>  	unsigned int bkt;
>  
> +	if (!pf->eswitch.rate_tree_exported)
> +		return 0;
> +
> +	ASSERT_RTNL();
> +
>  	devlink = priv_to_devlink(pf);
>  
> -	devl_lock(devlink);
> -	mutex_lock(&pf->vfs.table_lock);
> +	/* Both locks are taken before RTNL elsewhere, so only try them here */
> +	if (!mutex_trylock(&pf->vfs.table_lock))
> +		return -EAGAIN;
> +	if (!devl_trylock(devlink)) {
> +		mutex_unlock(&pf->vfs.table_lock);
> +		return -EAGAIN;
> +	}

[Severity: Medium]
Is rate_tree_exported reliable enough for the mqprio path to keep
ignoring the return value?

The commit message says mqprio is rejected in switchdev mode, so it
never has a tree to tear down. ice_setup_tc_mqprio_qdisc() therefore
still calls ice_tear_down_devlink_rate_tree() and drops the result.
That assumes the flag is false whenever the PF is in legacy mode, which
does not seem to hold.

This assignment is unconditional. ice_devlink_rate_init_tx_topology()
always returns 0, and ice_traverse_tx_tree() does not stop on
devl_rate_node_create() failures. So the flag can be set with fewer or
no rate objects behind it.

The devlink core does not keep the flag in sync either.
devlink_rates_check() in devlink_nl_eswitch_set_doit() only refuses the
mode change while rate nodes exist. devlink_nl_rate_del_doit() unlinks
and frees a node even when ice_devlink_rate_node_del() fails.

Root nodes are removed without the driver doing anything. For other
nodes, ice_enable_custom_tx() can refuse without setting
is_custom_tx_enabled, for example while CEE setstate has DCB enabled.
With only SF representors, ice_eswitch_mode_set() does not object
either. So the PF can reach legacy mode with no rate nodes and
is_custom_tx_enabled clear, but with the flag still set. The
ice_eswitch_attach() error unwind is another way to get there.

In legacy mode, ice_setup_tc_mqprio_qdisc() then reaches the trylocks.
On contention the -EAGAIN is dropped and ADQ is configured anyway. Any
leaf rate objects and the rate_node pointers in the Tx scheduler tree
stay in place, and the flag stays set.

Should ice_setup_tc_mqprio_qdisc() propagate the error like the dcbnl
paths do? And should the flag only be set once the export actually
created something?

[Severity: Medium]
Can this still run into the devlink lock the caller already holds?

The commit message says the flag also covers ice_pf_dcb_cfg() with
locked == false, but that depends on rate_tree_exported being accurate.
It is only cleared in ice_tear_down_devlink_rate_tree() and
ice_eswitch_detach(). There seem to be ways back to legacy mode with it
still set:

 - With no VFs, add an SF port in switchdev mode, which makes
   ice_repr_set_tx_topology() set the flag, then switch the eswitch to
   legacy. ice_eswitch_mode_set() only checks ice_has_vfs() and calls
   xa_destroy(&pf->eswitch.reprs) without touching the flag.

 - ice_eswitch_attach() fails in ice_eswitch_setup_repr() or
   xa_insert() after repr->ops.add() has exported the tree. The unwind
   calls repr->ops.rem() and ice_eswitch_disable_switchdev(). Unlike
   ice_eswitch_detach(), neither destroys the rate nodes nor clears
   the flag.

A later devlink reload with driver_reinit then runs
ice_devlink_reinit_up() with the devlink lock held and without RTNL:

ice_load()->ice_init_features()->ice_init_pf_dcb(pf, false)
  ->ice_dcb_init_cfg()->ice_pf_dcb_cfg(locked=false)
  ->ice_dcb_prep_multi_tc()->ice_tear_down_devlink_rate_tree()

If the FW LLDP agent negotiated more than one TC, ASSERT_RTNL() fires.
devl_trylock() then fails every time, since the caller owns that lock.
The -EAGAIN makes ice_init_features() clear ICE_FLAG_DCB_CAPABLE and
ICE_FLAG_DCB_ENA, so the PF comes back from the reload without DCB.

The old hang is gone. But the case the commit message describes as
covered now ends in a WARN and lost DCB instead.

Should the flag be cleared wherever the exported tree goes away? That
would include the switch to legacy, the attach unwind and
ice_devlink_reinit_down(). And does the teardown make sense at all from
the locked == false callers, which already own the devlink lock?

[Severity: Medium]
Is trylock-and-fail the right way to fix this lock ordering?

While a rate tree is exported, any DCB change that enables more than one TC
now fails if something unrelated holds the devlink instance lock or
pf->vfs.table_lock. Examples are devlink dev flash, health recover or dump,
or a VF table operation. Nothing retries or defers the teardown.

ice_dcbnl_cee_set_all() throws the error away:

    err = ice_pf_dcb_cfg(pf, new_cfg, true);

    mutex_unlock(&pf->tc_mutex);
    return (err != ICE_DCB_HW_CHG_RST) ? ICE_DCB_NO_HW_CHG : err;

So the CEE commit is dropped and only a dev_err is logged. The IEEE dcbnl
ops return the errno truncated to a u8 status.

The networking driver guidelines say that using mutex_trylock() to avoid a
lock ordering problem, and skipping the work when it fails, means the
locking design needs another look. The accepted case is a work item that
reschedules itself when the trylock fails.

Could the teardown be deferred to such a work item, or the lock ordering be
fixed instead?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_dcb_nl.c b/drivers/net/ethernet/intel/ice/ice_dcb_nl.c
> index bb5cc0a2ba69b..c0e4a55beecf7 100644
> --- a/drivers/net/ethernet/intel/ice/ice_dcb_nl.c
> +++ b/drivers/net/ethernet/intel/ice/ice_dcb_nl.c

[ ... ]

> @@ -849,7 +865,7 @@ static int ice_dcbnl_setapp(struct net_device *netdev, struct dcb_app *app)
>  	/* return of zero indicates new cfg applied */
>  	if (ret == ICE_DCB_HW_CHG_RST)
>  		ice_dcbnl_devreset(netdev);
> -	else
> +	else if (ret > 0)
>  		ret = ICE_DCB_NO_HW_CHG;

[Severity: High]
This isn't a bug introduced by this patch, but since ice_dcbnl_setapp() is
being changed: can the append just above this hunk overflow
new_cfg->app[]?

    new_cfg->dscp_map[app->protocol] = app->priority;
    new_cfg->app[new_cfg->numapps++] = new_app;

numapps is never checked against ICE_DCBX_MAX_APPS (64). The only
duplicate check is the per-DSCP dscp_mapped bit, which still allows 64
distinct DSCP entries.

new_cfg is qos_cfg.desired_dcbx_cfg, which can already hold non-DSCP
entries. ice_dcbnl_setstate() copies local_dcbx_cfg into it, and
ice_dcb_sw_dflt_cfg() gives local_dcbx_cfg an FCoE entry:

    dcbcfg->numapps = 1;
    dcbcfg->app[0].selector = ICE_APP_SEL_ETHTYPE;

In FW CEE mode, ice_get_ieee_or_cee_dcb_cfg() parses up to 64 apps from
the FW MIB into desired_dcbx_cfg. Turning fw-lldp-agent off only resets
local_dcbx_cfg, so those entries stay.

With N entries already present, adding mappings for all 64 DSCP values
writes app[64] through app[63+N]. Those writes land in the fields that
follow app[] in struct ice_dcbx_cfg, and for larger N in the following
remote_dcbx_cfg:

    struct ice_dcb_app_priority_table app[ICE_DCBX_MAX_APPS];
    /* when DSCP mapping defined by user set its bit to 1 */
    DECLARE_BITMAP(dscp_mapped, DSCP_MAX);

With N=1, the extra entry lands in padding on 64-bit, but on 32-bit it
overwrites dscp_mapped[0].

numapps also stays above 64 afterwards. ice_dcbnl_find_app(), the shift
loop in ice_dcbnl_delapp() and the DSCP app flush loop then read past the
array.

Should ice_dcbnl_setapp() reject the request once numapps reaches
ICE_DCBX_MAX_APPS?

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
> index 8f13b7607c9ff..553428fc0e9c6 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c

[ ... ]

> @@ -1808,6 +1809,13 @@ static int ice_set_priv_flags(struct net_device *netdev, u32 flags)
>  				goto ethtool_exit;
>  			}
>  
> +			if (!pf->hw.port_info->is_custom_tx_enabled)
> +				ret = ice_tear_down_devlink_rate_tree(pf);
> +			if (ret) {
> +				clear_bit(ICE_FLAG_FW_LLDP_AGENT, pf->flags);
> +				goto ethtool_exit;
> +			}

[Severity: Medium]
Can is_custom_tx_enabled change between this check and the teardown?

ice_enable_custom_tx() runs from the devlink-rate callbacks under the
devlink instance lock, without RTNL. It checks ice_is_dcb_active() and
then sets pi->is_custom_tx_enabled. ice_dcb_prep_multi_tc() reads the
bit under RTNL only. ice_tear_down_devlink_rate_tree() does not look at
it again after devl_trylock() succeeds:

CPU0 (dcbnl, RTNL)               CPU1 (devlink rate op, devl_lock)
is_custom_tx_enabled == 0
                                 ice_enable_custom_tx()
                                   ice_is_dcb_active() == false
                                   is_custom_tx_enabled = 1
                                 reconfigures the Tx scheduler
                                 devl_unlock()
devl_trylock() succeeds
destroys the rate tree
set_bit(ICE_FLAG_DCB_ENA)

The devlink objects for a live custom scheduler configuration are then
dropped, and multi-TC DCB is applied on top of it. That is exactly the
combination the -EBUSY check is meant to prevent.

The window was there before in ice_pf_dcb_cfg(). But the patch moves it
into a shared helper and adds the same unlocked check to the
fw-lldp-agent path in ice_set_priv_flags(), which relies on it to keep
the tree.

In ice_set_priv_flags(), the assign_bit() loop has also already set
ICE_FLAG_FW_LLDP_AGENT when the teardown is tried. A concurrent
devlink-rate op can then see DCB as active and fail with -EBUSY, while
the ethtool op itself fails with -EAGAIN and clears the bit again.

is_custom_tx_enabled is a bitfield in struct ice_port_info. It is
written under the devlink lock and read under RTNL, so the two sides
share no lock at all.

Would rechecking is_custom_tx_enabled inside
ice_tear_down_devlink_rate_tree() after devl_trylock() be enough?
ICE_FLAG_DCB_ENA is only set after the devlink lock is dropped, so it
seems ice_enable_custom_tx() could still slip in between. Should the
DCB side mark itself active while holding the devlink lock?

[Severity: Medium]
Does this error path leave the other requested private flags applied?

By this point, the assign_bit() loop has already copied every requested
flag into pf->flags. This path reverts only ICE_FLAG_FW_LLDP_AGENT. The
goto then skips the later checks that revert ICE_FLAG_VF_TRUE_PROMISC_ENA
and ICE_FLAG_VF_VLAN_PRUNING:

    if (test_bit(ICE_FLAG_VF_VLAN_PRUNING, change_flags) &&
        ice_has_vfs(pf)) {
        ...
        change_bit(ICE_FLAG_VF_VLAN_PRUNING, pf->flags);
        ret = -EOPNOTSUPP;
    }

For example, this command in switchdev mode with VF representors:

    ethtool --set-priv-flags $PF fw-lldp-agent on vf-vlan-pruning on

If table_lock or the devlink lock is contended, it returns -EAGAIN. It
still leaves vf-vlan-pruning set, even though that change is normally
rejected while VFs are active. On retry, the bit already matches the
request, so it is not in change_flags and the guard never runs.

The DSCP early exit just above has the same shape. This patch adds a new
way to reach it that depends on lock contention.

Would restoring the other changed bits on this error path work better?

[ ... ]

> @@ -688,26 +688,41 @@ static int ice_devlink_tx_sched_layers_validate(struct devlink *devlink, u32 id,
>   * @pf: pf struct
>   *
>   * This function tears down tree exported during VF's creation.
> + *
> + * Return: 0 on success or when no tree is exported, -EAGAIN if a lock could
> + * not be taken.
>   */
> -void ice_tear_down_devlink_rate_tree(struct ice_pf *pf)
> +int ice_tear_down_devlink_rate_tree(struct ice_pf *pf)
>  {
>  	struct devlink *devlink;
>  	struct ice_vf *vf;
>  	unsigned int bkt;
>  
> +	if (!pf->eswitch.rate_tree_exported)
> +		return 0;
> +
> +	ASSERT_RTNL();
> +
>  	devlink = priv_to_devlink(pf);
>  
> -	devl_lock(devlink);
> -	mutex_lock(&pf->vfs.table_lock);
> +	/* Both locks are taken before RTNL elsewhere, so only try them here */
> +	if (!mutex_trylock(&pf->vfs.table_lock))
> +		return -EAGAIN;
> +	if (!devl_trylock(devlink)) {
> +		mutex_unlock(&pf->vfs.table_lock);
> +		return -EAGAIN;
> +	}
>  	ice_for_each_vf(pf, bkt, vf) {
>  		if (vf->devlink_port.devlink_rate)
>  			devl_rate_leaf_destroy(&vf->devlink_port);
>  	}
> -	mutex_unlock(&pf->vfs.table_lock);
> -
>  	ice_devlink_rate_clear_tx_topology(ice_get_main_vsi(pf));
>  	devl_rate_nodes_destroy(devlink);
> +	pf->eswitch.rate_tree_exported = false;
>  	devl_unlock(devlink);
> +	mutex_unlock(&pf->vfs.table_lock);
> +
> +	return 0;
>  }
>  
>  /**

[Severity: Medium]
Can this end up locking a destroyed pi->sched_lock?

With v2 the flag survives a reset, so a tree left behind by a reset
still gets torn down. That means ice_tear_down_devlink_rate_tree() now
reaches ice_devlink_rate_clear_tx_topology() while a PF reset is in
flight, or after a failed one.

ice_devlink_rate_clear_tx_topology() takes pi->sched_lock first and
only then checks pi->port_state against ICE_SCHED_PORT_STATE_READY. In
the state the check is meant to catch, the mutex may already be gone:

 - ice_prepare_for_reset() calls ice_sched_clear_port().
 - A failed ice_rebuild() calls ice_sched_cleanup_all().
 - ice_sched_clear_port() sets the port state to INIT and finishes with
   mutex_destroy(&pi->sched_lock).

Locking it afterwards trips DEBUG_LOCKS_WARN_ON() with
CONFIG_DEBUG_MUTEXES. During a rebuild it can also race with the
mutex_init() in ice_sched_init_port().

Other scheduler helpers such as ice_ena_vsi_txq() check port_state
before touching sched_lock. Should ice_devlink_rate_clear_tx_topology()
do the same? Or should the teardown refuse to run while a reset is in
progress?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219043108.70389-1-przemyslaw.kitszel%40intel.com
