Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124856;
	b=172l7m7eN5mjKOTWEPsULQMSIvdapveKLcvGK8UqDvkq9xGnqA+nPo8O9R5WLau1lOUC
	 keKMXfTHDJLuMI0ia5Cn5KnWs6pOrYFJgur2qRpUXfEwHT6h2KNivCuN039u2lTJs19w9
	 w1L+65BvtUOQkxv/oG6kq0hCVWrlkxjfOaFGJckAKCU74XV/3HMygrilUCU1sBDevwOB2
	 kM1T5zbrR3AtwdwqaZ+Kz0SF1TjJonWYHX1oeZBWTCwgbooqWuFlL1mPST9eWpb+lKIlC
	 doiCUruw+g2Vk5VxCQR1tTNmtR9Xx9U5Aq8N8I3qDCGNstmFi5lIsIUDOOsCf/K8CgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124856;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KFusC1STNLDvAixCWYWNe99NLJ0UbmaQCq5THTQY7tA=;
	b=PfFmmbT+KPm3n9h+e9JmVtlNChXIBA/YufmZbEOWpMIjfhhIfeycsXFQNpvGO2YFZvL5
	 mdLRRQbL6HbZTyINrlP0DYIsv748s2Z54NepY8mOrO1OZCfTptYXJWe+kPSYPqd5UFtQE
	 HSMHusBt0JUd6x6m+DwD6x20x4LcTJQk5JZQc3AEqn1L6ATH1+gtf1gPoWjTqrtCKSmSt
	 jamsk/JzKsrDrdNjY3pCX+lSUngPCR/LeGosJUFdDLBLs5fyWSkAFPd2zmXSXQX1HeQrk
	 oH4cyH1QeOJAhj8PzXESmveZcnjNLxqsdDHk4Hvd5Uqzyox7jpr/Qigk/Ry6OP+yPsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0Td7l0x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F51606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0Td7l0x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55D21F01562;
	Sun, 13 Dec 2026 01:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124856;
	bh=KFusC1STNLDvAixCWYWNe99NLJ0UbmaQCq5THTQY7tA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I0Td7l0xnSO23piAB/Ag6zG56p8H5YcOnG5Cii2E+a7gM9LQv8ovrq0DLo3VdjJ3m
	 d7E5/j72r4bq6cdSl71K68O7J9FJq1xnExQRs315tjmxeVq7xatL+Z3BM5t4KOrTkO
	 EkbGYwRexGRqOsG4+zljmbN/r57wSiVGne8kRDKqnSUxgCKReY3O5EU+s6bbkmUyJ3
	 CbVPVjkjFZoR1KAIH5k6iO2PLlr+n6m3WFWOGTgw+5gCKpDfqH2cpkUUj5Ok/A9Rnq
	 geR+4WnITBG1NCYyfydZSolNawihrpx80W9MDDWTcelr+4NT2y/DdMzFqQM1IiZpFs
	 W1i2ai2oSwQlg==
Subject: Re: [PATCH net-next v8 02/15] ice: prepare RSS LUT config for runtime
 LUT changes
From: netdev-bot+sashiko@kernel.org
To: przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, anthony.l.nguyen@intel.com, aleksandr.loktionov@intel.com,
 mschmidt@redhat.com, edumazet@kernel.org, horms@kernel.org,
 davem@davemloft.net, jiri@resnulli.us, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, andrew+netdev@lunn.ch,
 jacob.e.keller@intel.com, jedrzej.jagielski@intel.com, anzaki@gmail.com,
 brett.creeley@amd.com, poros@redhat.com, donald.hunter@gmail.com,
 cratiu@nvidia.com
Date: Sun, 13 Dec 2026 01:20:54 +0000
Message-ID: <179712485425.3136.3132563936911599613@kernel.org>
In-Reply-To: <20261211215053.87951-3-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-3-przemyslaw.kitszel@intel.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says pf->rss_lut_lock protects "q_opt_rss
  of the VSI context" and is taken around VSI context writes that…
- [Low] ice_vsi_cfg_def() (ice_lib.c:2450-2453) applies the default RSS
  LUT type and size only when vsi->flags has ICE_VSI_FLAG_INIT.
- [Low] The ice_cfg_rdma_fltr() change fixes a real, user-visible bug,
  but it is folded into a 'prepare' patch with no Fixes: tag.
- [Low] In this patch, ice_set_rss_vsi_ctx() still derives the VSI-
  context Q_OPT LUT selector from vsi->type instead of vsi->rss_lut_type…
- [Low] ice_get_rxfh() re-reads vsi->rss_table_size for its copy loops
  after scoped_guard(rss_lut_lock) has ended.
- [Low] The patch adds scoped_guard(mutex, &pf->rss_lut_lock) blocks to
  functions that still clean up with goto labels, which…

--

ice: prepare RSS LUT config for runtime LUT changes

This commit adds pf->rss_lut_lock to protect the RSS LUT config of a VSI.
It sets the default RSS LUT type and size only on VSI init, and caps the
RSS queue count to what the LUT type can address. It also makes
ice_cfg_rdma_fltr() build the Q_OPT section from vsi->info instead of the
cached VSI context.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
> index 8f13b7607c9ff..a4d23c8d9df99 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
> @@ -3645,11 +3645,13 @@ ice_get_rxfh(struct net_device *netdev, struct ethtool_rxfh_param *rxfh)
>  	if (!rxfh->indir)
>  		return 0;
>  
> -	lut = kzalloc(vsi->rss_table_size, GFP_KERNEL);
> -	if (!lut)
> -		return -ENOMEM;
> +	scoped_guard(mutex, &pf->rss_lut_lock) {
> +		lut = kzalloc(vsi->rss_table_size, GFP_KERNEL);
> +		if (!lut)
> +			return -ENOMEM;
>  
> -	err = ice_get_rss(vsi, rxfh->key, lut, vsi->rss_table_size);
> +		err = ice_get_rss(vsi, rxfh->key, lut, vsi->rss_table_size);
> +	}

[Severity: Low]
The lut buffer is sized from vsi->rss_table_size under rss_lut_lock. After
the guard ends, ice_get_rxfh() reads vsi->rss_table_size again for the copy
loops:

	for (i = 0; i < vsi->rss_table_size; i++)
		rxfh->indir[i] = lut[i];

The ethtool core sizes the rxfh->indir buffer from
ice_get_rxfh_indir_size() without this lock. ice_set_rxfh() also loops up
to the current rss_table_size over that indir buffer.

If the LUT size could change between those reads, would lut[] and
rxfh->indir[] be overrun?

Later in the series, ice_rss_lut_pf_size_set() takes rtnl_lock() around
ice_rss_lut_set(), and ethtool get/set_rxfh run under rtnl. So rtnl, not
rss_lut_lock, seems to be what serializes the size here. Could
rss_table_size be read once under the lock? Or could a comment say that
rtnl protects these loops?

>  	if (err)
>  		goto out;

[Severity: Low]
This isn't a bug, but include/linux/cleanup.h says goto-based cleanup and
guard()/scoped_guard() should not be mixed in the same function. Here lut
is allocated inside the scoped_guard() with an early return, and then
freed through goto out -> kfree(lut).

The same mix shows up in three other places:

- ice_vsi_cfg_rss_lut_key() uses goto ice_vsi_cfg_rss_exit.
- In ice_set_channels(), goto adev_unlock jumps over the new
  scoped_guard(), and adev_mutex is locked by hand.
- ice_vsi_cfg_def() gains two scoped_guard() blocks next to its goto
  unroll_* chain.

None of these gotos skip an unlock today. Could these functions be fully
converted, or keep plain mutex_lock()/mutex_unlock()?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_idc.c b/drivers/net/ethernet/intel/ice/ice_idc.c
> index 102d63c3018b1..3827d7b490aa3 100644
> --- a/drivers/net/ethernet/intel/ice/ice_idc.c
> +++ b/drivers/net/ethernet/intel/ice/ice_idc.c
> @@ -207,15 +207,21 @@ int ice_rdma_update_vsi_filter(struct iidc_rdma_core_dev_info *cdev,
>  	if (!vsi)
>  		return -EINVAL;
>  
> -	status = ice_cfg_rdma_fltr(&pf->hw, vsi->idx, enable);
> -	if (status) {
> -		dev_err(ice_pf_to_dev(pf), "Failed to  %sable RDMA filtering\n",
> -			enable ? "en" : "dis");
> -	} else {
> -		if (enable)
> -			vsi->info.q_opt_flags |= ICE_AQ_VSI_Q_OPT_PE_FLTR_EN;
> -		else
> -			vsi->info.q_opt_flags &= ~ICE_AQ_VSI_Q_OPT_PE_FLTR_EN;
> +	scoped_guard(mutex, &pf->rss_lut_lock) {
> +		status = ice_cfg_rdma_fltr(&pf->hw, vsi->idx, &vsi->info,
> +					   enable);

[Severity: Medium]
The commit message says rss_lut_lock is taken "around VSI context writes
that include q_opt_rss". Do some writers of vsi->info still run without
it?

ice_vsi_update_local_lb() and ice_vsi_update_security() in ice_lib.c copy
all of vsi->info into a local ctx, send the admin queue update, and then
write the whole struct back:

drivers/net/ethernet/intel/ice/ice_lib.c:ice_vsi_update_local_lb() {
	struct ice_vsi_ctx ctx = {
		.info	= vsi->info,
	};
	...
	if (ice_update_vsi(&vsi->back->hw, vsi->idx, &ctx, NULL))
		return -ENODEV;

	vsi->info = ctx.info;
}

ice_eswitch_setup_env() calls ice_vsi_update_local_lb(uplink_vsi, true)
on the PF VSI. This path holds only devl_lock:

ice_ena_vfs()
  ice_eswitch_attach_vf()
    ice_eswitch_enable_switchdev()
      ice_eswitch_setup_env()
        ice_vsi_update_local_lb()

At the same time, ice_set_rss_hfunc() (under rtnl and rss_lut_lock) can
update vsi->info.q_opt_rss. ice_rdma_update_vsi_filter() can also update
vsi->info.q_opt_flags. If either runs during the admin queue round trip in
ice_vsi_update_local_lb(), the write-back restores the old values.

ice_cfg_rdma_fltr() now builds the hardware Q_OPT section from vsi->info.
Could the next RDMA filter toggle then write a stale hash function to
hardware? That is the symptom this patch is fixing. In the same way, a
later ice_set_rss_hfunc() could drop PE_FLTR_EN from q_opt_flags.

Both writers are still unchanged at the end of the series. Should they
take rss_lut_lock too, or write back only the sections they changed?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
> index 910951a179502..d44566890ce14 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lib.c

[ ... ]

> @@ -2401,6 +2447,11 @@ static int ice_vsi_cfg_def(struct ice_vsi *vsi)
>  
>  	vsi->vsw = pf->first_sw;
>  
> +	if (vsi->flags & ICE_VSI_FLAG_INIT) {
> +		scoped_guard(mutex, &pf->rss_lut_lock)
> +			ice_vsi_set_dflt_rss_lut_type(vsi);
> +	}
> +

[Severity: Low]
The commit message says:

  Set the default RSS LUT type and size of a VSI only on its init, so
  a VSI rebuild will keep a LUT changed via devlink.

Does this hold for reset rebuilds? The reset paths pass ICE_VSI_FLAG_INIT
as well:

ice_vsi_rebuild_by_type()
	err = ice_vsi_rebuild(vsi, ICE_VSI_FLAG_INIT);

ice_vf_rebuild_vsi()
	if (ice_vsi_rebuild(vsi, ICE_VSI_FLAG_INIT)) {

The ADQ rebuild does the same. So rss_table_size and rss_lut_type go back
to their defaults on PF, core and global resets. vsi->rss_lut_user is a
devm buffer, so it survives the rebuild.

Suppose a devlink change had shrunk the LUT. With the larger restored
rss_table_size, ice_vsi_cfg_rss_lut_key(), ice_vsi_manage_rss_lut() and
ice_set_rxfh() would access rss_lut_user past its end.

Later patches in the series handle this. ice_vsi_cfg_def() frees
rss_lut_user when the size changes. Also, "ice: represent RSS LUTs as
devlink resources" notes that the PF LUT is given back after each reset.

Could the commit message here say that the LUT is kept only across
ICE_VSI_FLAG_NO_INIT rebuilds?

[ ... ]

> @@ -2426,7 +2477,8 @@ static int ice_vsi_cfg_def(struct ice_vsi *vsi)
>  	ice_vsi_set_tc_cfg(vsi);
>  
>  	/* create the VSI */
> -	ret = ice_vsi_init(vsi, vsi->flags);
> +	scoped_guard(mutex, &pf->rss_lut_lock)
> +		ret = ice_vsi_init(vsi, vsi->flags);

[Severity: Low]
ice_vsi_init() fills the Q_OPT section through ice_set_rss_vsi_ctx(),
which still picks the LUT selector from vsi->type:

ice_set_rss_vsi_ctx() {
	switch (vsi->type) {
	case ICE_VSI_CHNL:
	case ICE_VSI_PF:
		lut_type = ICE_AQ_VSI_Q_OPT_RSS_LUT_PF;
	...
}

Once rss_lut_type can change at runtime, would a rebuild point the
hardware at a different LUT than the one ice_set_rss_lut() programs from
vsi->rss_lut_type?

Nothing breaks in this patch, because rss_lut_type always matches the
vsi->type default. Later in the series, "ice: add Global RSS LUT alloc
and free, set LUT type in VSI ctx" switches this to rss_lut_type and
global_lut_id.

>  	if (ret)
>  		goto unroll_get_qs;

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_switch.c b/drivers/net/ethernet/intel/ice/ice_switch.c
> index d873eda9af826..70eed3bcc404b 100644
> --- a/drivers/net/ethernet/intel/ice/ice_switch.c
> +++ b/drivers/net/ethernet/intel/ice/ice_switch.c

[ ... ]

> @@ -1850,9 +1852,10 @@ ice_cfg_rdma_fltr(struct ice_hw *hw, u16 vsi_handle, bool enable)
>  	if (!ctx)
>  		return -ENOMEM;
>  
> -	ctx->info.q_opt_rss = cached_ctx->info.q_opt_rss;
> -	ctx->info.q_opt_tc = cached_ctx->info.q_opt_tc;
> -	ctx->info.q_opt_flags = cached_ctx->info.q_opt_flags;
> +	/* not from the cached ctx, that misses later RSS changes */
> +	ctx->info.q_opt_rss = info->q_opt_rss;
> +	ctx->info.q_opt_tc = info->q_opt_tc;
> +	ctx->info.q_opt_flags = info->q_opt_flags;

[Severity: Low]
This looks like a fix for a user-visible bug in its own right.
ice_set_rss_hfunc() updates only vsi->info.q_opt_rss, and ice_update_vsi()
never refreshes the cached hw->vsi_ctx[] copy. So loading irdma after
setting symmetric-xor with ethtool -X reverts the hardware to plain
Toeplitz, while ethtool still reports symmetric-xor.

Could this be split out into its own patch with a tag like:

Fixes: 352e9bf23813 ("ice: enable symmetric-xor RSS for Toeplitz hash function")

so it can go to net and stable without the new mutex and LUT capping
changes?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211215053.87951-1-przemyslaw.kitszel%40intel.com
