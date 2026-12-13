Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124862;
	b=vrwo3oJJLa7i9eduEbVuJS6IEAcdss0mPGFuzjNO7PlIuQRJGH8vytOS2g7K8APOhTik
	 BU0W0HUhFhFCqgn/m197TfGmxn5MTiAedugIrD99so1jJ5hr/8aAJBINsMPxmshwVSpQ6
	 mcnBHoPRKJUQfNbUpHGert6+mSL9Khcpbq7zOFS6XqsCRr+rPgvEzISlYGnkxPHyrLwaF
	 b2HcB6aI0Os5PHGctx0qhOynU+jwJiNxdEGZW6JIWnO1//fOhPkrnL1c17h2edkhrhZ5d
	 rQexc29h3PLrLTuX3TfwJLV8s/XIbLQBa69yprH4qLi6Xqpce0iPH0lXzkugCzBQZhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124862;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=q+Lc36mZ9k6Nwf9gr9nwVGB035cye+9SuuXaUBC9iAg=;
	b=b1faFqDeCjO7290/aksWVJJUsXameBUuyZcjtQfjUJHcdS9ErfpH0ogw5n9ivElfaN79
	 Q9rmOCpw3g48uI3c73peAYnaKfcgyazlpx/OFObkKBYz0SzCDa/NOeHrxXHVXoo2xVgXI
	 o2p7yMGRfW/px3dcKTSC9Z3c7cVQ0v3B89EN2Dd3zf26JaoIy6QG8FvLfrXucG7lsIKYj
	 Jw13RNzx2wnKwUrPSnbWcx+E/EMiQu52ap4XMgY/Bv61upHV0qqeFVKcKsRCgriDPvPuT
	 PXK5Ygn4V8aD1dFFT/0DSq/1pEH2OyCoNaMRKWh72cIsPWf8pjjRy4FjQuoSgdqCu3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgaiWWuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B6E606A325
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgaiWWuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9704D1F01567;
	Sun, 13 Dec 2026 01:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124862;
	bh=q+Lc36mZ9k6Nwf9gr9nwVGB035cye+9SuuXaUBC9iAg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kgaiWWuH53AMRpbTcfDJl9y3EdIfsCSsn88T6pH7MzLCAfwhfYxuO8nga7Jk76rj8
	 2AUveO9wwWZ5At2QubXlTyPopRSHDsWloCi1+w5uw+qRkzFrpmLY+nvKUllPHAUNx/
	 wM0VNNJAnrgjJGmiLEMfu65rEhZahXKKO6C0vcmDLIIeLqDNiDPkBb5YFNEHjkOEb/
	 4NouvzNxx4Xa7DzdAmzFRDYIav48Rnt1ki4aK7k3DXg/9lgYLBlYy+Op1AYoS9Bicw
	 40GXbuigxsKz1vyO178T0yJghq0Nu3cL2w1rdQMreflAZYLvqxpYjlTgsSicBFh1OK
	 gxbfVyN4z/sOg==
Subject: Re: [PATCH net-next v8 06/15] ice: bump to 256qs for VF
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
Date: Sun, 13 Dec 2026 01:21:00 +0000
Message-ID: <179712486011.3136.5813648794198857872@kernel.org>
In-Reply-To: <20261211215053.87951-7-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-7-przemyslaw.kitszel@intel.com>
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

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] If ice_vsi_get_qs() (drivers/net/ethernet/intel/ice/ice_lib.c)
  fails on the Rx queues after the Tx queues were already taken, the Tx…
- [Medium] In ice_sriov_set_msix_vec_count()
  (drivers/net/ethernet/intel/ice/ice_sriov.c), the VF is not marked…
- [Low] The commit body leaves out user-visible and design changes that
  appear only in the v8 changelog below the '---' line, which git-am…

Pre-existing issues:
- [High] Before this patch, struct ice_lag::q_home had rows of only 16
  entries (`u8 q_home[ICE_MAX_SRIOV_VFS][ICE_MAX_RSS_QS_PER_VF]`), but a…

--

ice: bump to 256qs for VF

This raises the ice VF queue limit to 256 by resizing the per-VF bitmaps
and arrays. For VFs, __ice_vsi_get_qs() now fails instead of cutting the
allocation down to 16 scattered queues, and LAG Tx queue moves are split
into two admin queue commands. The patch also allocates struct ice_lag with
kvzalloc_obj() and changes the ice_vc_cfg_qs_msg() rollback to disable
queues by their queue IDs.

> __ice_vsi_get_qs() falls back to scattered PF queues when no contiguous
> range is free, but takes at most 16 of them. Fail instead for a VF that
> doesn't fit in the scatter count, as a VF can now have more than 16
> queues and must get all of them. Other VSI types keep the cut.

[Severity: Low]
This isn't a bug, but the commit body leaves out two changes. They appear
only in the v8 changelog below the --- line, and git-am drops that part.

First, ice_sriov_set_msix_vec_count() now returns -EINVAL when the
sriov_vf_msix_count queue count is above ICE_MAX_QS_PER_VF. That is a new
rejection on a sysfs interface.

Second, the patch adds NULL guards for vsi->txq_map, rxq_map and q_vectors
in these functions:

    ice_vsi_put_qs()
    ice_vsi_is_rx_queue_active()
    ice_ena_vf_q_mappings()
    ice_reset_interrupts()
    ice_dis_vf_qs()
    ice_vsi_free_q_vectors()

They are needed because a failed VF VSI rebuild can now leave the queue
maps freed while alloc_txq stays non-zero.

Could the commit message describe this new failure state and explain why
the checks were added?

> diff --git a/drivers/net/ethernet/intel/ice/ice_lag.h b/drivers/net/ethernet/intel/ice/ice_lag.h
> index 4bfffecbdc975..39f6a6cc844d8 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lag.h
> +++ b/drivers/net/ethernet/intel/ice/ice_lag.h
> @@ -52,7 +52,7 @@ struct ice_lag {
>  	u8 bond_lport_sec; /* lport values for secondary PF */
>  
>  	/* q_home keeps track of which interface the q is currently on */
> -	u8 q_home[ICE_MAX_SRIOV_VFS][ICE_MAX_QS_PER_VF_VCV1];
> +	u8 q_home[ICE_MAX_SRIOV_VFS][ICE_MAX_QS_PER_VF];

[Severity: High]
This isn't a bug introduced by this patch, but before it the q_home rows
had only 16 entries. A VF could already get more than 16 queues through
sriov_vf_msix_count. That value was limited only by the free PF queue
count, and ice_vsi_get_num_qs() uses num_req_qs ?: num_vf_qs.

ice_lag_aa_move_vf_qs() loops up to num_lan_q_entries[0]:

	for (int i = 0; i < num_q; i++) {
		...
		    lag->q_home[vf_id][i] == dest)
		...
		lag->q_home[vf_id][i] = dest;

For i >= 16, doesn't this write into the next VF's row? For the last VF,
it would write into sec_vf[].

A guest VF can configure a Tx queue id >= 16 with CONFIG_VSI_QUEUES,
because ice_vc_isvalid_q_id() only checks qid < alloc_txq. An
active-active LAG failover then writes out of bounds.

This patch fixes that as a side effect, but the commit message doesn't
mention it and there is no Fixes: tag. Stable kernels would keep the out
of bounds write. Could the q_home sizing, together with the
sriov_vf_msix_count cap, be split out as a fix for net with a Fixes: tag?

The ice_vc_cfg_qs_msg() rollback change looks similar. The old loop
disabled rings by message index i instead of qpair[i].rxq.queue_id. With
non-identity queue IDs it disabled the wrong queues, even with a single
message. Should that be a separate fix as well?

>  
>  	/* placeholder VSI for hanging VF queues from on secondary interface */
>  	struct ice_vsi *sec_vf[ICE_MAX_SRIOV_VFS];
> diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
> index f2730fa7bef1a..b9c480699b057 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lib.c

[ ... ]

> @@ -886,7 +887,8 @@ static int ice_vsi_get_qs(struct ice_vsi *vsi)
>  		.scatter_count = ICE_MAX_SCATTER_RXQS,
>  		.vsi_map = vsi->rxq_map,
>  		.vsi_map_offset = 0,
> -		.mapping_mode = ICE_VSI_MAP_CONTIG
> +		.mapping_mode = ICE_VSI_MAP_CONTIG,
> +		.no_cut = vsi->type == ICE_VSI_VF,
>  	};
>  	int ret;
>  
> @@ -915,6 +917,9 @@ static void ice_vsi_put_qs(struct ice_vsi *vsi)
>  	struct ice_pf *pf = vsi->back;
>  	int i;
>  
> +	if (!vsi->txq_map || !vsi->rxq_map)
> +		return;
> +

[Severity: Medium]
With .no_cut set for VF VSIs, can the Rx allocation now fail after the Tx
allocation has succeeded? Take a VF with alloc_rxq above
ICE_MAX_SCATTER_RXQS, where Tx has a free contiguous range and Rx does
not. ice_vsi_get_qs() then returns without releasing the Tx bits:

ice_vsi_get_qs() {
	ret = __ice_vsi_get_qs(&tx_qs_cfg);
	...
	ret = __ice_vsi_get_qs(&rx_qs_cfg);
	if (ret)
		return ret;
	...
}

ice_vsi_cfg_def() then jumps past ice_vsi_put_qs():

	ret = ice_vsi_get_qs(vsi);
	if (ret) {
		...
		goto unroll_vsi_alloc_stat;
	}
	...
unroll_get_qs:
	ice_vsi_put_qs(vsi);
unroll_vsi_alloc_stat:
	ice_vsi_free_stats(vsi);
unroll_vsi_alloc:
	ice_vsi_free_arrays(vsi);

ice_vsi_free_arrays() frees vsi->txq_map and sets it to NULL. With the
new guard above, a later ice_vsi_decfg()->ice_vsi_put_qs() returns early
too.

Does this leak the Tx queue bits in pf->avail_txqs until the driver is
reloaded?

Before this patch the scatter fallback almost always succeeded. Here the
leak is reachable by writing more than 16 queues to sriov_vf_msix_count
when Tx has a free contiguous range and Rx does not. That can happen
because XDP rings take only Tx queues and the PF can use different Rx and
Tx counts.

Each retry leaks again. That makes later allocations more likely to fail,
including the fallback rebuild in ice_sriov_set_msix_vec_count().

The later "ice: support up to 256 VF queues" commit adds an
ice_vf_max_contig_qs() pre-check. That check drops avail_q_mutex before
ice_vsi_rebuild(), though. A concurrent allocation, such as a
sriov_vf_msix_count write for another VF, could still hit this leak.

Would it make sense to release the Tx queues in ice_vsi_get_qs() when the
Rx allocation fails?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_sriov.c b/drivers/net/ethernet/intel/ice/ice_sriov.c
> index 0ede0d3b6c87a..32113cb1430e3 100644
> --- a/drivers/net/ethernet/intel/ice/ice_sriov.c
> +++ b/drivers/net/ethernet/intel/ice/ice_sriov.c
> @@ -282,6 +282,8 @@ static void ice_ena_vf_q_mappings(struct ice_vf *vf, u16 max_txq, u16 max_rxq)
>  
>  	if (WARN_ON(!vsi))
>  		return;
> +	if (!vsi->txq_map || !vsi->rxq_map)
> +		return;

[Severity: Medium]
If both rebuilds in ice_sriov_set_msix_vec_count() fail, what stops the
VF from using a half torn down VSI?

ice_vsi_cfg_def() unwinds through ice_vsi_free_arrays(). After that,
q_vectors, tx_rings, rx_rings, txq_map and rxq_map are NULL, while
alloc_txq, alloc_rxq and num_txq keep their old values.

The unroll path ignores the rebuild result:

ice_sriov_set_msix_vec_count() {
	...
	if (needs_rebuild) {
		vsi->req_txq = prev_queues;
		vsi->req_rxq = prev_queues;

		ice_vsi_rebuild(vsi, ICE_VSI_FLAG_NO_INIT);
	}

	ice_ena_vf_mappings(vf);
	...
}

This new guard then skips the queue mappings without reporting an error.
ICE_VF_STATE_DIS is never set, unlike in ice_reset_vf().

When iavf binds, VERSION and GET_VF_RESOURCES set ICE_VF_STATE_ACTIVE
without a reset in between. CONFIG_VSI_QUEUES then reaches
ice_vc_cfg_qs_msg(), which checks q_idx only against the stale
alloc_txq:

		if (q_idx >= vsi->alloc_txq || q_idx >= vsi->alloc_rxq) {
			goto error_param;
		}
		...
			vsi->tx_rings[q_idx]->dma = qpi->txq.dma_ring_addr;

Can this dereference the NULL vsi->tx_rings? ENABLE_QUEUES ->
ice_vsi_ctrl_one_rx_ring() seems to have the same problem with
vsi->rxq_map[rxq_idx].

Before this patch, the same double failure crashed immediately in
ice_ena_vf_q_mappings() on vsi->txq_map[0]. Now the crash is deferred to
the virtchnl handlers.

The second failure looks plausible when prev_queues is above 16. The
scatter fallback is then forbidden, and the Tx queues leaked by the first
attempt can occupy the previous range.

Could ICE_VF_STATE_DIS be set when the fallback rebuild fails? Another
option is to zero alloc_txq, alloc_rxq, num_txq and num_rxq when the
arrays are freed.

>  
>  	/* set regardless of mapping mode */
>  	wr32(hw, VPLAN_TXQ_MAPENA(vf->vf_id), VPLAN_TXQ_MAPENA_TX_ENA_M);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211215053.87951-1-przemyslaw.kitszel%40intel.com
