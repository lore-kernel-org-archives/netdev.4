Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468083;
	b=FphY7u6jbmZ1Kqv7KI8WXsgZ40obA76x0Ja1HgTgDe25gCAsfJsQxacMdTwufVG2lKgs
	 qxAKyXeOcEuENY+HOldYB/fvjWhWwBPNC/s3LVU7MXPkZ6OMz8Q9qI/2kGvytTvT/VnGX
	 CviUDnzOQmrWuMCDekxNU+dSFV8PJ/vZJBDlsazuTg05YskwYnDYQVcvZDUybWhWyfMye
	 xtOg9syqmYUKusxLWRzfMduOeEAtQHTMThfSQ5SuuF7XzHhTLZNmkZDn3Yq2GmSrX4iYM
	 XVhDSvLt3utTx3MuLVtC83jhOXa82J4w4MJB5a0vlzOPlfnwISTw6+UA/6BAJ9Fn+xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ay2af84ulofPDDzlREAJ8MZzOVGuxtDLKWq4CSFxfrg=;
	b=4KYaNXg7II5yruatVsBV5YeAJfKSqNSHil4j8GJmAsgJu+C3mB2FLglEyTgzayXnzcBG
	 6rvh9dlWDIoFBOS/XvYZNNJSAG+rSaGQsdRlck/BrLKlGDFKNCP0jC3flBPEgZPC4sXbi
	 b136wBqNTgT93r0x8HlzTz8mEyt1hyb1+TLz5lBDNXM79+gJbaC2NLGQxnJeUgg3dSCVH
	 RNuq5Xq4pEJwSfNjBoGL2BKGdACkiACIh2inCtpBBDk6xDAH1q6oJcC3b0WLP/riVFfJ7
	 yXf6ncJ64EALorcyBHDUiZPNc688jwyK0AUPUeZeVVYumP/fsiN82FU4lg1KSQLTEfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="FGDs/I5o";
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7945E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7945E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FGDs/I5o
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55effa881b1so3832761cf.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797468081; x=1798072881; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ay2af84ulofPDDzlREAJ8MZzOVGuxtDLKWq4CSFxfrg=;
        b=FGDs/I5oXxMfJZZRTDVUqJKDBVDIH5rkSTBirFZF/Lc0kNytzC4pzXTjhHa157TPo+
         xQCXPJqPI8jcrsilHVNJ6G5N6Jh4oD6BGqjydLEehz/xZWru1EHHa/EYIgcqc5b+a0ne
         XyCWz4sbUjqsqzs7c6k9SyRBrsyf6DWwCsvEUa6S111lBxPOWwnCRBZ5eJ7oFlxChEBQ
         xud5YO/MEVRDDYB/WcCM6i7uI4Is9wynhGn+VAPon6+jM8D3GdNIbmk6H2B6DL7OgUdX
         flKXL4bzaCCdZ2nKp/jia+QIKFwXyidV14KF8hl+qLsgxF/NFIRvbApT8IXgdF1HrWEs
         Qr8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468081; x=1798072881;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ay2af84ulofPDDzlREAJ8MZzOVGuxtDLKWq4CSFxfrg=;
        b=EEcRk0UogwGrG3IFAW1QxIpFBUMIzp/y8Q6FvApyCeVaK7oOR1xfGG6HFzTlwESmun
         h9F7fPwu8lr4kkWbO0ZahR5qhOIFrOTM7th6kitVnqCUfB5geL+bGpvhFzw9AH9V8elU
         hIdEtjIFU9yBPh5PqzHI6fWbjvuS1GgZTo0ZrNjg8FJXdEZU5gN8h6aRKC95w75BOiFp
         AZG5L93tMmQIQrTGwf6+aDt9rDTVS8Mdw5SOulAcy/GjCnpCVJAYIOAg1K3W5Vl8kmhI
         6fq7U7BZyGeSdM7EAGuZ/4YXl09Mvw1Yo/Xx9/XLoMRIZqcE5drHqnq5ZOoJ/mFltq0r
         bWfw==
X-Forwarded-Encrypted: i=1; AL+hErEzEoh9Vw7yRbEFOk7r4L0S6SacTMCUPI4zuBP8ad3tRo/oNiGhDptjJ9+b00hE/G4VOpKf/Qc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAZZMvprf7bkoVUqFMY/LlYeWyIv2Od8DztR7n0ikMtoEuefL5
	IMnGgRl+zjVq5LLWEoAFBQ0ggb98ZNWN7mN4WA9MRB/VhFxh9zNbqgYInjiSfHiZTqT32lhDeQ7
	ImVbA9XDPMQ==
X-Received: from qvgu11.prod.google.com ([2002:ad4:5aab:0:b0:91c:7696:d255])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:4c11:b0:55f:e4d8:5b33
 with SMTP id d75a77b69052e-5603dd15cf1mr81573781cf.40.1797468081262; Wed, 16
 Dec 2026 16:41:21 -0800 (PST)
Date: Wed, 16 Dec 2026 19:41:20 -0500
In-Reply-To: <20261210104933.232032-3-przemyslaw.kitszel@intel.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210104933.232032-1-przemyslaw.kitszel@intel.com> <20261210104933.232032-3-przemyslaw.kitszel@intel.com>
Message-ID: <willemb.23c48c57f7029@google.com>
Subject: Re: [net-next 2/2] ice: don't block on locks in ice_tear_down_devlink_rate_tree()
From: Willem de Bruijn <willemb@google.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org, pabeni@redhat.com, 
	willemb@google.com
Cc: andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com, davem@davemloft.net, 
	edumazet@kernel.org, horms@kernel.org, jacob.e.keller@intel.com, 
	kuba@kernel.org, poros@redhat.com, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Type: text/plain; charset="utf-8"

Przemek Kitszel wrote:
> ice_tear_down_devlink_rate_tree() is called with RTNL held (dcbnl, mqprio),
> and then blocks on the PF devlink lock and pf->vfs.table_lock, both of which
> are taken the other way around elsewhere:
>  - ice_start_vfs() and ice_free_vfs() hold table_lock and call
>    ice_eswitch_{attach,detach}_vf(), which take the PF devlink lock and
>    register/unregister representor netdevs (so RTNL).
>  - ice_probe() holds the devlink lock across ice_load(), which registers
>    the netdev (so RTNL).
> 
> Lockdep reports a possible ABBA deadlock:
> 
>         CPU0                    CPU1
>         ----                    ----
>    lock(&pf->vfs.table_lock);
>                                 lock(&devlink->lock_key);
>                                 lock(&pf->vfs.table_lock);
>    lock(&devlink->lock_key);
> 
> Swapping the two locks would only fix this particular pair, as the RTNL
> inversion would remain. Instead, only try both locks and fail with -EAGAIN
> when either is contended, unlike the -EBUSY of an enabled custom Tx
> scheduler.
> 
> Return early, without taking any lock, when no tree is exported: always
> when switchdev is not running, and also after DCB got enabled, as the tree
> is not exported again then. The latter is checked by rate_node pointers of
> the Tx scheduler nodes, under the scheduler lock, unless the scheduler is
> not ready (during a reset). This way DCB and mqprio configuration fails on
> contention only when there is a tree to tear down. It also covers
> ice_pf_dcb_cfg() with locked == false, called from probe or devlink reload,
> where the devlink lock is already held and RTNL is not.
> 
> Propagate the error to the callers that can report it: dcbnl ops and
> mqprio. For that, stop ice_dcbnl_setapp() from folding all errors into
> ICE_DCB_NO_HW_CHG. ice_dcbnl_setapp() updates the app list, and may switch
> the FW to DSCP mode, before it calls ice_pf_dcb_cfg(). To fail before any
> change in the usual case, move the custom Tx scheduler check and the
> teardown into a helper, and call it from ice_dcbnl_setapp() first.
> ice_dcbnl_delapp() does not add TCs, so it has no tree to tear down.
> 
> ice_dcbnl_cee_set_all() returns a u8 status, not an errno, so it can't
> report -EAGAIN, but the desired config is kept and a retry applies it.
> DCB init, called from ethtool priv flags, already ignores ice_pf_dcb_cfg()
> failures.
> 
> Found during development, reproducer:
>   PF=ens801f7np7
>   BDF=$(basename $(readlink /sys/class/net/$PF/device))
>   ethtool --set-priv-flags $PF fw-lldp-agent off
>   devlink dev eswitch set pci/$BDF mode switchdev
>   echo 2 > /sys/class/net/$PF/device/sriov_numvfs
>   dcb ets set dev $PF tc-tsa all:ets tc-bw all:0 0:50 1:50 prio-tc all:0 4:1
> 
> Fixes: fff292b47ac1 ("ice: add VF representors one by one")
> Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> ---
>  .../net/ethernet/intel/ice/devlink/devlink.h  |  2 +-
>  drivers/net/ethernet/intel/ice/ice_dcb_lib.h  |  1 +
>  .../net/ethernet/intel/ice/devlink/devlink.c  | 47 +++++++++++++++++--
>  drivers/net/ethernet/intel/ice/ice_dcb_lib.c  | 27 +++++++++--
>  drivers/net/ethernet/intel/ice/ice_dcb_nl.c   | 18 ++++++-
>  drivers/net/ethernet/intel/ice/ice_main.c     |  4 +-
>  6 files changed, 86 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.h b/drivers/net/ethernet/intel/ice/devlink/devlink.h
> index 62af38d11fd9..66a3b14489df 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.h
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.h
> @@ -20,7 +20,7 @@ void ice_devlink_init_regions(struct ice_pf *pf);
>  void ice_devlink_destroy_regions(struct ice_pf *pf);
>  
>  int ice_devlink_rate_init_tx_topology(struct devlink *devlink, struct ice_vsi *vsi);
> -void ice_tear_down_devlink_rate_tree(struct ice_pf *pf);
> +int ice_tear_down_devlink_rate_tree(struct ice_pf *pf);
>  void ice_devlink_rate_clear_tx_topology(struct ice_vsi *vsi);
>  
>  #endif /* _ICE_DEVLINK_H_ */
> diff --git a/drivers/net/ethernet/intel/ice/ice_dcb_lib.h b/drivers/net/ethernet/intel/ice/ice_dcb_lib.h
> index da9ba814b4e8..dd00cb459212 100644
> --- a/drivers/net/ethernet/intel/ice/ice_dcb_lib.h
> +++ b/drivers/net/ethernet/intel/ice/ice_dcb_lib.h
> @@ -20,6 +20,7 @@ u8 ice_dcb_get_num_tc(struct ice_dcbx_cfg *dcbcfg);
>  void ice_vsi_set_dcb_tc_cfg(struct ice_vsi *vsi);
>  bool ice_is_pfc_causing_hung_q(struct ice_pf *pf, unsigned int txqueue);
>  u8 ice_dcb_get_tc(struct ice_vsi *vsi, int queue_index);
> +int ice_dcb_prep_multi_tc(struct ice_pf *pf);
>  int
>  ice_pf_dcb_cfg(struct ice_pf *pf, struct ice_dcbx_cfg *new_cfg, bool locked);
>  int ice_dcb_bwchk(struct ice_pf *pf, struct ice_dcbx_cfg *dcbcfg);
> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> index 80c79d167c95..9851e6140a94 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> @@ -683,31 +683,68 @@ static int ice_devlink_tx_sched_layers_validate(struct devlink *devlink, u32 id,
>  	return 0;
>  }
>  
> +static bool ice_devlink_rate_tree_is_exported(struct ice_port_info *pi)
> +{
> +	struct ice_sched_node *tc_node;
> +	bool exported = false;
> +
> +	if (pi->port_state != ICE_SCHED_PORT_STATE_READY)
> +		return false;
> +
> +	mutex_lock(&pi->sched_lock);
> +	tc_node = pi->root->children[0];
> +	for (int i = 0; i < tc_node->num_children; i++) {
> +		if (tc_node->children[i]->rate_node) {
> +			exported = true;
> +			break;
> +		}
> +	}
> +	mutex_unlock(&pi->sched_lock);
> +
> +	return exported;
> +}
> +
>  /**
>   * ice_tear_down_devlink_rate_tree - removes devlink-rate exported tree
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
> +	/* The tree is exported only when switchdev is running */
> +	if (!ice_is_switchdev_running(pf) ||
> +	    !ice_devlink_rate_tree_is_exported(pf->hw.port_info))
> +		return 0;
> +
> +	ASSERT_RTNL();
> +

This and the previous LLM review is largely unfiltered, can be wrong.
PTAL.

Bypassing `mutex_trylock(&pf->vfs.table_lock)` / `devl_trylock(devlink)`
via the lockless `ice_devlink_rate_tree_is_exported()` pre-check opens
two correctness bugs:

1. Race with first representor attach breaking DCB / devlink-rate mutual
   exclusion: in `ice_eswitch_attach()`, `ice_eswitch_enable_switchdev()`
   sets `pf->eswitch.is_running = true`, then `ice_repr_add_{vf,sf}()`
   calls `register_netdev()` (acquiring and releasing RTNL), and then
   runs sleeping AQ setup (`ice_drop_vf_tx_lldp`, `ice_eswitch_cfg_vsi`)
   followed by `ice_repr_set_tx_topology()` while holding `devl_lock`
   (and `table_lock` for VF) without RTNL.

   If a DCB call (`ice_dcbnl_setets()` or `ice_dcbnl_setapp()`) runs
   after `register_netdev()` released RTNL and before
   `ice_devlink_rate_init_tx_topology()` populates `rate_node`,
   `ice_is_switchdev_running(pf)` is true,
   `ice_devlink_rate_tree_is_exported()` returns false, and
   `ice_tear_down_devlink_rate_tree()` returns 0 without ever trying
   `devl_lock` (which the attach thread currently holds). If the attach
   thread has already checked `ice_is_dcb_active(pf)` before
   `ice_pf_dcb_cfg()` sets `ICE_FLAG_DCB_ENA` (or while
   `ice_dcbnl_setapp()` is running `ice_aq_set_pfc_mode()`), both paths
   proceed and the rate tree is exported on top of active multi-TC DCB.

2. Skipped teardown during (and in SF-only setups, after) a reset: when
   `pi->port_state != ICE_SCHED_PORT_STATE_READY`,
   `ice_devlink_rate_tree_is_exported()` returns false even though
   `devlink->rate_list` still holds the exported nodes and VF leaves, so
   `ice_tear_down_devlink_rate_tree()` returns 0 and `ice_pf_dcb_cfg()`
   enables DCB without tearing down the devlink rate tree.

If you only skip locking when `!ice_is_switchdev_running(pf)` (which
already covers probe and devlink reload, since `ice_devlink_reload_down()`
rejects switchdev mode) or `test_bit(ICE_FLAG_DCB_ENA, pf->flags)` (once
DCB is already active and no new export can happen), then an in-progress
representor attach past `register_netdev()` holds `devl_lock` and
cleanly causes `-EAGAIN` instead of racing, and reset-time teardown is
not bypassed. (An exported-tree check can still be done *under*
`devl_lock` if needed, or skipped once `ice_devlink_set_parent()` and
`ice_devlink_rate_node_del()` safely handle `extack == NULL` with
`pi->root == NULL`.)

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
>  	devl_unlock(devlink);
> +	mutex_unlock(&pf->vfs.table_lock);
> +
> +	return 0;
>  }
>  
>  /**
> diff --git a/drivers/net/ethernet/intel/ice/ice_dcb_lib.c b/drivers/net/ethernet/intel/ice/ice_dcb_lib.c
> index 0bc6dd375687..47003cda5693 100644
> --- a/drivers/net/ethernet/intel/ice/ice_dcb_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_dcb_lib.c
> @@ -341,6 +341,23 @@ int ice_dcb_bwchk(struct ice_pf *pf, struct ice_dcbx_cfg *dcbcfg)
>  	return 0;
>  }
>  
> +/**
> + * ice_dcb_prep_multi_tc - prepare the Tx scheduler for more than one TC
> + * @pf: pointer to the PF struct
> + *
> + * Return: 0 on success, -EBUSY if the Tx scheduler is customized via
> + * devlink-rate, -EAGAIN if its devlink-rate export could not be torn down.
> + */
> +int ice_dcb_prep_multi_tc(struct ice_pf *pf)
> +{
> +	if (pf->hw.port_info->is_custom_tx_enabled) {
> +		dev_err(ice_pf_to_dev(pf), "Custom Tx scheduler feature enabled, can't configure DCB\n");
> +		return -EBUSY;
> +	}
> +
> +	return ice_tear_down_devlink_rate_tree(pf);
> +}
> +
>  /**
>   * ice_pf_dcb_cfg - Apply new DCB configuration
>   * @pf: pointer to the PF struct
> @@ -364,12 +381,12 @@ int ice_pf_dcb_cfg(struct ice_pf *pf, struct ice_dcbx_cfg *new_cfg, bool locked)
>  
>  	/* Enable DCB tagging only when more than one TC */
>  	if (ice_dcb_get_num_tc(new_cfg) > 1) {
> +		int err;
> +
>  		dev_dbg(dev, "DCB tagging enabled (num TC > 1)\n");
> -		if (pf->hw.port_info->is_custom_tx_enabled) {
> -			dev_err(dev, "Custom Tx scheduler feature enabled, can't configure DCB\n");
> -			return -EBUSY;
> -		}
> -		ice_tear_down_devlink_rate_tree(pf);
> +		err = ice_dcb_prep_multi_tc(pf);
> +		if (err)
> +			return err;
>  
>  		set_bit(ICE_FLAG_DCB_ENA, pf->flags);
>  	} else {
> diff --git a/drivers/net/ethernet/intel/ice/ice_dcb_nl.c b/drivers/net/ethernet/intel/ice/ice_dcb_nl.c
> index bb5cc0a2ba69..c0e4a55beecf 100644
> --- a/drivers/net/ethernet/intel/ice/ice_dcb_nl.c
> +++ b/drivers/net/ethernet/intel/ice/ice_dcb_nl.c
> @@ -735,6 +735,7 @@ static int ice_dcbnl_setapp(struct net_device *netdev, struct dcb_app *app)
>  	struct ice_pf *pf = ice_netdev_to_pf(netdev);
>  	struct ice_dcb_app_priority_table new_app;
>  	struct ice_dcbx_cfg *old_cfg, *new_cfg;
> +	int tc_to_prep;
>  	u8 max_tc;
>  	int ret;
>  
> @@ -792,6 +793,21 @@ static int ice_dcbnl_setapp(struct net_device *netdev, struct dcb_app *app)
>  		goto setapp_out;
>  	}
>  
> +	/* fail before any HW change; DSCP mode enables max_tc TCs */
> +	if (old_cfg->pfc_mode == ICE_QOS_MODE_VLAN)
> +		tc_to_prep = max_tc;
> +	else
> +		tc_to_prep = ice_dcb_get_num_tc(new_cfg);
> +
> +	if (tc_to_prep > 1) {
> +		ret = ice_dcb_prep_multi_tc(pf);
> +		if (ret) {
> +			clear_bit(app->protocol, new_cfg->dscp_mapped);
> +			dcb_ieee_delapp(netdev, app);
> +			goto setapp_out;
> +		}
> +	}
> +
>  	new_app.selector = app->selector;
>  	new_app.prot_id = app->protocol;
>  	new_app.priority = app->priority;
> @@ -849,7 +865,7 @@ static int ice_dcbnl_setapp(struct net_device *netdev, struct dcb_app *app)
>  	/* return of zero indicates new cfg applied */
>  	if (ret == ICE_DCB_HW_CHG_RST)
>  		ice_dcbnl_devreset(netdev);
> -	else
> +	else if (ret > 0)
>  		ret = ICE_DCB_NO_HW_CHG;
>  
>  setapp_out:
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index e49edf97f5d3..437d5099de48 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -9186,7 +9186,9 @@ static int ice_setup_tc_mqprio_qdisc(struct net_device *netdev, void *type_data)
>  			dev_err(dev, "Custom Tx scheduler feature enabled, can't configure ADQ\n");
>  			return -EBUSY;
>  		}
> -		ice_tear_down_devlink_rate_tree(pf);
> +		ret = ice_tear_down_devlink_rate_tree(pf);
> +		if (ret)
> +			return ret;
>  
>  		ret = ice_validate_mqprio_qopt(vsi, mqprio_qopt);
>  		if (ret) {
> -- 
> 2.54.0
> 


