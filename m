Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124872;
	b=rHIiUF1NHQaNZp8Gc+VCHFn4bKZL8T/9muouvcFkWE/53hXUZUKlBtrX6F4LCEaXXB6K
	 WA+tTmDgiRxt/V5s6uNgdSwwNfJnCh7Ltiut5bO/u4PfDcM/CSV0jwsZazR5ZVd14Bcx1
	 x67RY24TYvWoJ8iE0gz22wLVtLea6jQsnH7bEAPR+I8OgkYBIrYoj7APIkz93phB2gEK3
	 PwuyFED/2xo5WGq7Z4Uk7rntQOZ46BUqKj0Q3DxCrp+hork/rdubiuBNQHNK9eFHf78Uo
	 Fd7l3uZ8gF81Wu/cDQ1YPO3iE1WV/fp6HLKwuPUQJhv+GuKitYOG9yJLODWJkXdDFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124872;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zHyyVxUsXijnc9GPfUKFGMWFWnRS4ADckZxO4ZIiXIg=;
	b=P4P0ssF50xN7K+i/UiHHF3llMWRdiRofmz0oaXZaP2jkLoFKFRvVXvRf1XGk6Raq3Bar
	 LWuSK7Xy+2Bou4lnjsGmtJVD2rK6ViGUdwYNKRf3hdwvA4iTRjeGCPmKJ111xamI+I0O7
	 R2XM6lkUgTTJZPKLAerVicmU4QaD1VVYTbMw9MSMex4g8omlZB5RixH9Cz3HO1bZqFdRA
	 +A2d5JG97aSl7WUaYlpwr0TLe5NwF84a5wqcUH3i2mergL4Ro76qjH3JgOIYdsZ6FFfoz
	 nSFiXeDoZvO5etpNoFsgibC1TyUDe1tWa9w8aMCKn//sejBLqlJef3sxMs8VZa2UZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5beCLDY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB39606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5beCLDY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AE511F00936;
	Sun, 13 Dec 2026 01:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124871;
	bh=zHyyVxUsXijnc9GPfUKFGMWFWnRS4ADckZxO4ZIiXIg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S5beCLDYcak0Ze4CZSsVKRxyw+M1EKrTp2V+h3CYSwH27JnPsprHIQpTXKiRnrXin
	 L4a6oiS60pz7y+DJeymYJidcaNP2Kodc4nit53pjbD2E2o6g6PSuLsPM+Ocg4h0+6H
	 uFvH6aR/E6rqbqv/8aYdELv3Gq8tS1HzqmLpl2qKbboDrt7sxjdb4rlHNDSxn7Nqaf
	 Xu7ardmSgIyFJG/zcIa6J5RErwDXPBB3O8mHl8GXeJ12+M8GjaMhSe7th+3KfNoJ0D
	 aQH1PB2Ht7llPUugpfdXu3ItTDhd4qyHFKdAY6xnFxNeo3LGVDrgG1PS4JQLQkk/M5
	 8JMSsYeR2mlDw==
Subject: Re: [PATCH net-next v8 15/15] ice: support up to 256 VF queues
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
Date: Sun, 13 Dec 2026 01:21:09 +0000
Message-ID: <179712486996.3136.11895146244345082246@kernel.org>
In-Reply-To: <20261211215053.87951-16-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-16-przemyslaw.kitszel@intel.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 5 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The VF devlink creation added by this patch introduces an ABBA
  deadlock between pf->vfs.table_lock and the PF devlink instance lock.
- [High] The commit message says: "When the MSI-X allocation for a VF
  fails, its vectors are skipped later on, so the registers of PF…
- [Medium] This feature patch quietly fixes an existing out-of-bounds
  bitmap write and invalid register writes, with no Fixes: tag and…
- [Medium] The new fallback in ice_vf_reconfig_vsi() undoes the queue cap
  that ice_change_rss_lut() applies when a VF's RSS LUT shrinks.
- [Medium] ice_vf_max_contig_qs() copies pf->avail_txqs/avail_rxqs under
  pf->avail_q_mutex, releases the mutex, and returns the longest free…
- [Medium] ice: latched num_req_qs breaks sriov_vf_msix_count queue
  updates
- [Medium] ice: VFLR after failed VF rebuild double-decfgs and updates
  missing HW VSI

--

ice: support up to 256 VF queues

This patch lets a VF use up to 256 queues once it is given a global or
PF RSS LUT through a new per-VF devlink rss_lut resource. It hooks up
the virtchnl v2 queue opcodes and GET_MAX_RSS_QREGION, and raises the
REQUEST_QUEUES limit to what the LUT can address. VF resets triggered
by LUT changes are deferred to the service task. The patch also adds
guards against a negative first_vector_idx after a failed VF MSI-X
allocation.

> diff --git a/drivers/net/ethernet/intel/ice/ice_irq.c b/drivers/net/ethernet/intel/ice/ice_irq.c
> index cd59579568b7e..b2f5807f266fb 100644
> --- a/drivers/net/ethernet/intel/ice/ice_irq.c
> +++ b/drivers/net/ethernet/intel/ice/ice_irq.c
> @@ -269,8 +269,12 @@ int ice_virt_get_irqs(struct ice_pf *pf, u32 needed)
>   * @index: first index to be free
>   * @irqs: number of irqs to free
>   */
> -void ice_virt_free_irqs(struct ice_pf *pf, u32 index, u32 irqs)
> +void ice_virt_free_irqs(struct ice_pf *pf, int index, u32 irqs)
>  {
> +	/* nothing to free after a failed ice_virt_get_irqs() */
> +	if (index < 0)
> +		return;
> +
>  	bitmap_clear(pf->virt_irq_tracker.bm, index - pf->virt_irq_tracker.base,
>  		     irqs);
>  }

[Severity: Medium]
This guard looks like a fix for an existing out-of-bounds bitmap_clear(),
not part of the 256 queue feature. Before this patch,
ice_sriov_remap_vectors() already stored an unchecked result:

    tmp_vf->first_vector_idx =
        ice_virt_get_irqs(pf, tmp_vf->num_msix);

The unroll path of ice_sriov_set_msix_vec_count() could also return with
first_vector_idx < 0.

The next ice_virt_free_irqs() call, from ice_free_vfs(), the next remap,
or the next sriov_vf_msix_count write, then passed the negative index
through the u32 parameter. That made bitmap_clear() write outside
pf->virt_irq_tracker.bm.

The new v >= 0 and i >= 0 loop guards in ice_dis_vf_mappings() and
ice_free_vf_res() fix a related problem. They stop the GLINT_VECT2FUNC
and GLINT_DYN_CTL writes at negative indices that the existing code does
today.

Could these guards go into a separate patch with a Fixes: tag, so stable
kernels get them? Blame for the unchecked assignment points at
4d38cb44bd321c ("manage VFs MSI-X using resource tracking") and
a203163274a485. This feature patch can't be backported as it is.

> diff --git a/drivers/net/ethernet/intel/ice/ice_sriov.c b/drivers/net/ethernet/intel/ice/ice_sriov.c
> index 32113cb1430e3..8b57856261941 100644
> --- a/drivers/net/ethernet/intel/ice/ice_sriov.c
> +++ b/drivers/net/ethernet/intel/ice/ice_sriov.c

[ ... ]

> @@ -236,6 +242,9 @@ static void ice_ena_vf_msix_mappings(struct ice_vf *vf)
>  	struct ice_hw *hw;
>  	u32 reg;
>  
> +	if (vf->first_vector_idx < 0)
> +		return;
> +
>  	hw = &pf->hw;
>  	pf_based_first_msix = vf->first_vector_idx;
>  	pf_based_last_msix = (pf_based_first_msix + vf->num_msix) - 1;

[Severity: High]
The commit message says:

  When the MSI-X allocation for a VF fails, its vectors are skipped later
  on, so the registers of PF vectors are not touched.

Is ice_calc_vf_reg_idx() covered by this? The patch doesn't change it,
and it still does:

    q_vector->reg_idx = vf->first_vector_idx + q_vector->vf_reg_idx;

A VF can keep first_vector_idx = -ENOENT while it stays INIT, not DIS,
and still has its VSI. That happens after the unchecked assignment in
ice_sriov_remap_vectors(). It also happens in the unroll path of
ice_sriov_set_msix_vec_count() when the second ice_virt_get_irqs()
fails.

Any later VF reset rebuilds the q_vectors. That includes a VFLR,
VIRTCHNL_OP_RESET_VF, a deferred reset, or a REQUEST_QUEUES grant:

ice_reset_vf()
  ice_vf_reconfig_vsi()
    ice_vsi_cfg()
      ice_vsi_alloc_q_vector()
        ice_calc_vf_reg_idx()

reg_idx is a u16, so v_idx 0 gets 0xFFFF. The next q_vectors get PF
vector 0 (the OICR vector), then 1, 2, and so on.

Once the VF maps its queues with CONFIG_IRQ_MAP or the newly hooked
MAP_QUEUE_VECTOR, DISABLE_QUEUES reaches
ice_vsi_stop_tx_ring()->ice_trigger_sw_intr(), which writes:

    wr32(hw, GLINT_DYN_CTL(q_vector->reg_idx),
         (ICE_ITR_NONE << GLINT_DYN_CTL_ITR_INDX_S) |
         GLINT_DYN_CTL_SWINT_TRIG_M |
         GLINT_DYN_CTL_INTENA_M);

Can a VF guest use this to trigger interrupts on PF vectors, or to write
past the end of the GLINT_DYN_CTL array?

With this early return, VPINT_ALLOC and VPINT_MBX_CTL are also never
programmed. ice_sriov_post_vsi_rebuild() still sets VFGEN_RSTAT to
VFACTIVE, and GET_VF_RESOURCES still reports max_vectors = vf->num_msix.
Doesn't that leave the VF's software state out of sync with its hardware
MSI-X mapping?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.c b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
> index 91ac16bc2a444..d03293256123e 100644
> --- a/drivers/net/ethernet/intel/ice/ice_vf_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.c

[ ... ]

> @@ -271,7 +272,15 @@ static int ice_vf_reconfig_vsi(struct ice_vf *vf)
>  	ice_vsi_decfg(vsi);
>  	ice_fltr_remove_all(vsi);
>  
> +	prev_qs = vf->num_vf_qs;
>  	err = ice_vsi_cfg(vsi);
> +	if (err && vf->num_req_qs && vf->num_req_qs != prev_qs) {
> +		dev_warn(ice_pf_to_dev(pf), "VF %u got no room for %u queues, keeping %u\n",
> +			 vf->vf_id, vf->num_req_qs, prev_qs);
> +		vf->num_req_qs = 0;
> +		vf->num_vf_qs = prev_qs;
> +		err = ice_vsi_cfg(vsi);
> +	}
>  	if (err) {

[Severity: Medium]
Does a VFLR actually recover the VF after this?

When ice_vf_rebuild_vsi() fails here, ice_vsi_rebuild() has already
run ice_vsi_decfg() on the VF VSI. If ice_vsi_cfg_def() is what failed,
the VSI is also gone from firmware. Either ice_vsi_init() never got to
ice_add_vsi(), or the unroll after it deleted the VSI again and cleared
hw->vsi_ctx[vsi->idx].

With ICE_VF_STATE_DIS cleared, the next VFLR or VIRTCHNL_OP_RESET_VF
goes through ice_reset_vf() into ice_vf_reconfig_vsi(), which:

- runs ice_vsi_decfg() a second time on the deconfigured VSI. That
  decrements vsi->agg_node->num_vsis once more, without a matching
  increment. The failed rebuild may also have freed vsi->txq_map and
  vsi->rxq_map, as ice_vf_max_contig_qs() in this patch expects. Does
  ice_vsi_put_qs() then walk those NULL maps while alloc_txq is still
  set?

- hard-codes vsi->flags = ICE_VSI_FLAG_NO_INIT, so ice_vsi_init() calls
  ice_update_vsi() instead of ice_add_vsi(). With a cleared vsi_ctx
  that fails with -EINVAL. With the stale context it sends an update
  for the pre-reset HW vsi_num. Firmware may have given that number to
  another VSI rebuilt after the reset.

When that fails, ice_reset_vf() returns -EFAULT with ICE_VF_STATE_DIS
set again. The VF is as stuck as before, but only after touching state
it shouldn't have.

Should this path add the VSI back with ICE_VSI_FLAG_INIT when it is not
present in firmware? For example, it could check ice_is_vsi_valid() or
ICE_VF_STATE_INIT and go through ice_vf_rebuild_vsi(). Or is it safer
to keep the VF disabled until it is recreated?

[Severity: Medium]
Can this fallback undo the queue cap that ice_change_rss_lut() applies
when the RSS LUT of a VF shrinks?

When a VF goes from a global or PF LUT back to its VSI LUT,
ice_change_rss_lut() sets vf->num_req_qs to 16 and schedules a reset.
Here prev_qs holds the old count, for example 64.

The first ice_vsi_cfg() can fail for a transient reason, such as an
allocation failure, an AQ error, or a queue range taken by another VSI.
Then 16 != 64, so the fallback sets num_req_qs = 0 and
num_vf_qs = 64.

If the retry succeeds, the VF has 64 queues while vsi->rss_lut_type is
ICE_LUT_VSI. ice_vc_get_vf_res_msg() then withholds
VIRTCHNL_VF_LARGE_NUM_QPAIRS but still reports
num_queue_pairs = vsi->num_txq = 64. Because num_req_qs is now 0, every
later reset keeps the 64 queues.

Should the fallback apply only when num_req_qs > prev_qs, or check
prev_qs against ice_lut_type_to_qs_num(vsi->rss_lut_type)?

[ ... ]

> @@ -1088,6 +1120,54 @@ void ice_dis_vf_qs(struct ice_vf *vf)
>  	ice_set_vf_state_qs_dis(vf);
>  }
>  
[ ... ]
> +int ice_vf_max_contig_qs(struct ice_vf *vf, struct ice_vsi *vsi)
> +{
[ ... ]
> +	scoped_guard(mutex, &pf->avail_q_mutex) {
> +		bitmap_copy(txqs, pf->avail_txqs, pf->max_pf_txqs);
> +		bitmap_copy(rxqs, pf->avail_rxqs, pf->max_pf_rxqs);
> +	}

[Severity: Medium]
ice_vf_max_contig_qs() works on a copy of the free queue bitmaps and
drops avail_q_mutex before it returns. Does anything reserve that range
until ice_vsi_get_qs() actually takes the queues?

The callers hold only their own vf->cfg_lock. A REQUEST_QUEUES for one
VF, a sriov_vf_msix_count write for another VF, and an ethtool -L on the
PF under rtnl could all pass the check against the same free range. One
of the allocations then fails.

In ice_sriov_set_msix_vec_count(), the VF has already released its
queues and vectors by then. If another VSI took the range, the unroll
call can fail too:

    ice_vsi_rebuild(vsi, ICE_VSI_FLAG_NO_INIT);

It runs with prev_queues, its return value is ignored, and
ice_ena_vf_mappings() still runs. Can that leave the VF VSI without
valid queue mappings?

The old ice_get_avail_txq_count() check had the same window. Still, the
commit message says a request "is granted only when the VF fits in one
free range", and that sriov_vf_msix_count "fails with -ENOSPC when the
VF would not fit". Is that only best-effort when these paths run
concurrently?

[ ... ]

> @@ -1454,3 +1534,60 @@ void ice_vf_update_mac_lldp_num(struct ice_vf *vf, struct ice_vsi *vsi,
>  	if (was_ena != is_ena)
>  		ice_vsi_cfg_sw_lldp(vsi, false, is_ena);
>  }
> +
> +void ice_init_vf_devlink(struct ice_vf *vf)
> +{
> +	struct devlink *pf_devlink = priv_to_devlink(vf->pf);
> +	static const struct devlink_ops noop = {};
> +	struct devlink *devlink;
> +	int err;
> +
> +	lockdep_assert_held(&vf->pf->vfs.table_lock);
[ ... ]
> +	scoped_guard(devl, pf_devlink)
> +		err = devl_nested_devlink_set(pf_devlink, devlink);
> +	if (err)
> +		goto err_free;

[Severity: High]
Can this deadlock against ice_tear_down_devlink_rate_tree()?

ice_start_vfs() calls ice_init_vf_devlink() with pf->vfs.table_lock
held, because ice_ena_vfs() takes it. The PF devlink lock is then taken
here, so the order is table_lock -> PF devl.

ice_tear_down_devlink_rate_tree() in devlink/devlink.c takes them in
the opposite order:

    devl_lock(devlink);
    mutex_lock(&pf->vfs.table_lock);

It is reached from ice_pf_dcb_cfg() when the new DCB config has more
than one TC (dcbnl setets, setpfc, setapp and cee_set_all, all under
rtnl). It is also reached from ice_setup_tc_mqprio_qdisc().

A sriov_numvfs write holds only the device_lock of the PF pdev, so
nothing serializes it against those paths:

CPU0 (sriov_numvfs write)
ice_ena_vfs()
  mutex_lock(&pf->vfs.table_lock)
  ice_start_vfs()
    ice_init_vf_devlink()
      devl_lock(pf_devlink)            <- waits for CPU1

CPU1 (dcbnl setets, rtnl held)
ice_pf_dcb_cfg()
  ice_tear_down_devlink_rate_tree()
    devl_lock(devlink)
    mutex_lock(&pf->vfs.table_lock)    <- waits for CPU0

CPU1 holds rtnl while it waits. CPU0 holds table_lock, which also blocks
ice_process_vflr_event() in the service task.

Before this patch, only ice_eswitch_attach_vf() in switchdev mode took
table_lock -> PF devl. With this patch it happens on every VF creation.

[ ... ]

> @@ -950,33 +975,53 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
>  	/* add 1 MSI-X for OICR */
>  	msix_vec_count += 1;
>  
> -	if (queues > min(ice_get_avail_txq_count(pf),
> -			 ice_get_avail_rxq_count(pf)))
> -		return -EINVAL;
> -
>  	if (msix_vec_count < ICE_MIN_INTR_PER_VF)
>  		return -EINVAL;
>  
>  	vf = ice_get_vf_by_dev(pf, vf_dev);
>  	if (!vf)
>  		return -ENOENT;
>  
>  	mutex_lock(&vf->cfg_lock);
>  
> +	if (!ice_vf_is_ready(vf) || ice_is_reset_in_progress(pf->state)) {
> +		mutex_unlock(&vf->cfg_lock);
> +		ice_put_vf(vf);
> +		return -EBUSY;
> +	}
> +
>  	vsi = ice_get_vf_vsi(vf);
>  	if (!vsi) {
>  		mutex_unlock(&vf->cfg_lock);
>  		ice_put_vf(vf);
>  		return -ENOENT;
>  	}
> +	queues = min(queues, ice_lut_type_to_qs_num(vsi->rss_lut_type));
>  
>  	/* No need to rebuild if we're setting to the same value */
>  	if (msix_vec_count == vf->num_msix) {
>  		mutex_unlock(&vf->cfg_lock);
>  		ice_put_vf(vf);
>  		return 0;
>  	}
>  
> +	max_qs = ice_vf_max_contig_qs(vf, vsi);
> +	if (max_qs < 0) {
> +		mutex_unlock(&vf->cfg_lock);
> +		ice_put_vf(vf);
> +		return max_qs;
> +	}
> +
> +	need_qs = queues;
> +	if (vf->num_req_qs)
> +		need_qs = vf->num_req_qs;
> +	/* VSI rebuild takes one free range for all queues of the VF */
> +	if (need_qs > max_qs) {
> +		mutex_unlock(&vf->cfg_lock);
> +		ice_put_vf(vf);
> +		return -ENOSPC;
> +	}
> +
>  	prev_msix = vf->num_msix;
>  	prev_queues = vf->num_vf_qs;
>  

[Severity: Medium]
Once ice_change_rss_lut() or ice_rebuild_rss_luts() caps a VF, does
vf->num_req_qs ever go back to 0?

Take a VF that never sent REQUEST_QUEUES, so num_req_qs is 0, and that
got 32 queues through sriov_vf_msix_count while it had a global LUT.
Moving it back to the VSI LUT through devlink, or a PF reset that drops
the LUT, sets vf->num_req_qs = 16. That is a request the VF never
made. Only the fallback in ice_vf_reconfig_vsi() clears num_req_qs. A
successful VSI rebuild leaves it as it is.

After that, sriov_vf_msix_count can no longer set the queue count. The
range check here looks at the stale num_req_qs rather than at queues.
The new vf->num_vf_qs = queues is then overwritten inside
ice_vsi_rebuild(), since ice_vsi_set_num_qs() does:

    if (vf->num_req_qs)
        vf->num_vf_qs = vf->num_req_qs;

Suppose the admin gives the VF a 512 entry LUT again and writes 64 to
sriov_vf_msix_count. The vector count changes, but the VF still gets
16 queues. A later write that asks for fewer queues is also pulled
back up to 16.

When num_req_qs is 0, should the LUT shrink paths cap vf->num_vf_qs
instead of making up a request? Or should
ice_sriov_set_msix_vec_count() drop vf->num_req_qs when the admin sets
an explicit count?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211215053.87951-1-przemyslaw.kitszel%40intel.com
