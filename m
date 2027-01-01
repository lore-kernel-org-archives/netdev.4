Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797219;
	b=ZRpYrChPbkS+01ttimidlEHLl2kzNJvWjBFrHOcD0pubygptgx1kXk3NyHglJO4kY30f
	 WNiVrFfFqrtyvXNtYKVgNoZr3ce2oSn0D2bjwuh6kzvutwX0N7BH57zn8qvTY9xpj4UPf
	 OmVZTtFE41FW7VjaMjNbgaJuN+slqpCXxqDV93Cs+UMvWK7ScNlok/2/xvQLeX6x7d3xP
	 y0Z70/h5bt2xEIjAUOyRP/nBg43q7EGm6yoZA3G0tyfAx3zBAbvxMA2Jn0FUeLqUFqRBH
	 9ueMCH5UJEWOP0qdXtumk+nHKTQsypUAyKvamKinXG8Rt19nE7mghGWX+UaHmr0frHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797219;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wmBi0xNU2Yi31f+QyVDI/i5ULyj6oVnAlsFkANxEEu4=;
	b=LPnsGXBxGa1Risy+vDzYRGZG6dq4ixAkeSEZ827sBFz/+ISMCwmhOxO45KWqkGN43nzN
	 xAzfAc2P9uNa/Pe8FznGWEINp4QZGDIeVCoJ2BUCEU9A+Dy2JCQs/SObxBXU/9JW/YrHt
	 YsZjvz1zku4jXF78M7/lYggrlriXZ8dnutj0SJGo3kAXrS+/kxaYcXUMJ8euLBgypIlZy
	 B8y5Bm/yVQkI2c5sMd2c8yN9x8oR3+cgLIXrhVU8NyvPvCCiQfGOCe/YBMr7Y02IxjFpw
	 xL+626AAwSzqmiLhUTbR3cUw0YA66HVWex35RH7cYEuxjw6iSpBvKc0Kfgc7VlAhbhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GG2brCMZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AEE606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 09:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GG2brCMZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10FE1F000C4;
	Fri,  1 Jan 2027 09:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797219;
	bh=wmBi0xNU2Yi31f+QyVDI/i5ULyj6oVnAlsFkANxEEu4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GG2brCMZf8qh1hLnKm/pkPR3r5Wqi7132FanM+gkD9ycTOetoXzjsckl26puhKgrb
	 6z7KcOOPg/uq3M1mycHpn4Phh15e0nXa1aQD8FdV9jvqNG+BRLCsOTh5Nzqg9cD5VM
	 fObpgL1sJL2L1kXz3HWZTDnHvEGk/dfQ3NJJx8fQGfBoJlAMr1u4yHybjdOvNCmY8O
	 5vMvNAejD4u6bN9hrBvgrlEhMpF/dIDvpj6TD43cfvuWRzMa2LJ2T4rbRTsFlJX/Ar
	 G8kzihn5t5hbWJqDnr2XZMXVX+ey+TiAHP4vSKl1x6ORIWpBBdRpeCrtDDGTbOYTN1
	 43l6YFQn1iS9g==
Subject: Re: [PATCH net v5 1/4] bnxt_en: Unwind queue start instead of closing
 the device
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Fri, 01 Jan 2027 09:53:38 +0000
Message-ID: <179879721821.2435140.4491006190208080732@kernel.org>
In-Reply-To: <20261229095315.2367916-2-pavan.chebbi@broadcom.com>
References: <20261229095315.2367916-2-pavan.chebbi@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 10 potential
issue(s) to consider.

Critical: 0 · High: 6 · Medium: 4 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] bnxt_queue_stop(), which the new unwind in bnxt_queue_start()
  relies on, discards the results of bnxt_hwrm_rx_ring_free() and…
- [Medium] The failed-saved-queue branch of bnxt_queue_start() sets
  in_reset and rx_next_cons = 0xffff so that NAPI will 'discard any…

Confirmed issues, not fixed yet:
- [High] bnxt_set_vnic_mru_p5() ignores the return value of
  bnxt_hwrm_vnic_update() and returns 0, so the new unwind in…

Disputed issues:
- [High] When the saved queue also fails to start, bnxt_queue_start()
  leaves that queue with fw_ring_id == INVALID_HW_RING_ID on an open…
- [High] If the replacement queue fails to start while an io_uring zcrx
  provider is being closed, the core restarts the saved queue, whose…
- [High] When the new queue fails and the saved queue is restarted,
  bnxt_queue_start() refills the ring and resets rx_next_cons to 0, but…
- [High] The new recovery paths in bnxt_queue_start() re-enable NAPI with
  leftover TPA completions and a stale tpa_info->agg_count.
- [Medium] bnxt_tph_update() now breaks out of its loop on any
  netdev_rx_queue_restart() error.
- [Medium] In TPH mode, bnxt_queue_stop() frees the queue's RX completion
  ring and, with shared rings, its TX completion rings.
- [Medium] bnxt_en: deferred page_pool_destroy() leaves unmapped zcrx
  pool active

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  bnxt_queue_stop() cancels the DIM work before NAPI is disabled and…
- [Medium] This problem wasn't introduced by this patch, but
  bnxt_queue_mem_alloc() shallow-copies the live RX ring into the clone…
- [Medium] This problem wasn't introduced by this patch, but
  bnxt_tph_update() programs the new steering tag with…

--

bnxt_en: Unwind queue start instead of closing the device

This commit makes bnxt_queue_start() release the queue with
bnxt_queue_stop() and return an error on any failure, so that the core can
restart the saved queue. A restarted saved queue gets its ring refilled from
index 0, and if that restart also fails the driver keeps the ring memory and
schedules a reset. It also delays enabling direct page pool recycling until
the last VNIC update succeeds, and stops the TPH update at the first failed
restart.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index eea7a0f892b1a..f4d81e1c7c27d 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -14877,7 +14877,7 @@ static void bnxt_tph_update(struct bnxt *bp)
>  		if (err) {
>  			netdev_err(dev, "RX queue restart failed: err=%d\n",
>  				   err);
> -			continue;
> +			break;

[Severity: Medium]
Should this break apply to every netdev_rx_queue_restart() error in
bnxt_tph_update()?

The commit message justifies it for a queue that has no rings until the
scheduled reset runs. netdev_rx_queue_reconfig() also returns an error when:

  - an allocation fails before ndo_queue_stop() is called, for example
    -ENOMEM from bnxt_queue_mem_alloc()
  - the new queue fails to start but the saved queue is restarted
    successfully, as the original error is still returned

In both cases all queues have valid rings and no reset is pending from the
failed start, but every higher-numbered queue with a changed tag is now
skipped.

The event is only set again by bnxt_irq_affinity_notify(), and each scan
starts at ring 0. Can a low-numbered queue that keeps failing leave all later
queues with stale steering tags?

>  		}
>  
>  		irq->tag = tag;

[Severity: Medium]
This is a pre-existing issue, but can irq->tag get out of sync with the
hardware when the restart in bnxt_tph_update() fails?

The new tag is programmed before the restart is attempted:

		if (pcie_tph_set_st_entry(bp->pdev, irq->msix_nr, tag))
			continue;

If netdev_rx_queue_restart() then fails while the old queue is still running
or was restored, the hardware ST entry holds the new tag and irq->tag holds
the old one.

If affinity later moves back to the previous CPU, would the
irq->tag == tag check skip the write and leave the wrong tag in hardware?

[ ... ]

> @@ -16728,6 +16734,7 @@ static int bnxt_queue_mem_alloc(struct net_device *dev,
>  	clone->rx_sw_agg_prod = 0;
>  	clone->rx_next_cons = 0;
>  	clone->need_head_pool = false;
> +	clone->saved_queue = false;

[Severity: Medium]
This isn't a bug introduced by this patch, but does bnxt_queue_mem_alloc()
clear the NAPI association of the page pools used by the running queue?

The clone is a shallow copy of the live ring, so it still points at the live
pools when bnxt_reset_rx_ring_struct() is called on it:

	rxr->page_pool->p.napi = NULL;
	rxr->page_pool = NULL;
	rxr->head_pool->p.napi = NULL;

If a later step such as bnxt_alloc_rx_page_pool() or bnxt_alloc_ring() fails,
netdev_rx_queue_reconfig() returns without stopping or restarting the queue.

Would the running queue then lose direct recycling until its next successful
restart or reopen?

[ ... ]

> @@ -16917,6 +16933,17 @@ static int bnxt_queue_start(struct net_device *dev,
>  	bnapi = rxr->bnapi;
>  	cpr = &bnapi->cp_ring;
>  
> +	/* The saved queue was stopped with its ring partly consumed, but the
> +	 * new hardware ring starts at index 0. Free its buffers and allocate
> +	 * new ones from index 0.
> +	 */
> +	if (clone->saved_queue) {
> +		bnxt_clear_one_rx_ring(bp, rxr);
> +		rc = bnxt_alloc_one_rx_ring(bp, idx);
> +		if (rc)
> +			goto err_reset;
> +	}

[Severity: High]
What happens here when the saved queue belongs to an io_uring zcrx provider
that is being closed?

If the replacement queue fails to start, the core restarts the saved queue,
and this branch in bnxt_queue_start() refills it from the zcrx page pool. The
restart succeeds, and netdev_rx_queue_reconfig() returns the original error.

io_uring/zcrx.c:io_close_queue() ignores that error and unmaps the areas:

		netif_mp_close_rxq(netdev, ifq->if_rxq, &p);

		scoped_guard(mutex, &ifq->pp_lock)
			io_zcrx_unmap_areas(ifq);

Does this leave the NIC running with posted descriptors that point at
unmapped DMA addresses?

__io_zcrx_unmap_area() also sets each niov DMA address to 0. Would later
refills through __bnxt_alloc_rx_netmem() then post address 0 to the hardware?

The missing check in io_close_queue() is older than this patch, but
previously this failure did not end with a live provider-backed ring.
net_devmem_unbind_dmabuf() keeps its mapping when the close fails.

[Severity: High]
Can completions left behind by the failed new ring be processed against the
saved queue's new buffers?

bnxt_queue_start() resets rx_next_cons to 0 and posts new buffers from index
0, but the RX completion ring is only cleared by bnxt_queue_stop() in TPH
mode:

	if (bp->tph_mode) {
		...
		bnxt_hwrm_cp_ring_free(bp, rxr->rx_cpr);
		bnxt_clear_one_cp_ring(bp, rxr->rx_cpr);
	}

Consider this sequence with TPH off:

  bnxt_queue_start(new)
    NAPI enabled, MRU raised on one VNIC, traffic arrives
    a later VNIC or RSS context update fails, goto err_release
  bnxt_queue_stop()
    napi_disable_locked(), entries can remain in the completion ring
  bnxt_queue_start(saved)
    rx_next_cons = 0, new buffers posted from index 0

__napi_poll() completes NAPI when a disable is pending even if the full budget
was used, so the ring is not guaranteed to be drained.

In bnxt_rx_pkt(), a stale L2 completion whose index matches rx_next_cons is
accepted. TPA_AGG and TPA_END entries are handled without any rx_next_cons
check. Can this pass buffers still posted to the hardware up the stack?

If the index does not match, bnxt_sched_reset_rxr() schedules a full reset on
P5+ chips, right after the rollback reported success.

[ ... ]

> @@ -16961,21 +16987,47 @@ static int bnxt_queue_start(struct net_device *dev,
>  
>  		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, idx);
>  		if (rc)
> -			return rc;
> +			goto err_release;

[Severity: High]
Can this unwind in bnxt_queue_start() ever see a failed HWRM_VNIC_UPDATE?

bnxt_set_vnic_mru_p5() drops the firmware status and returns 0:

	vnic->mru = mru;
	bnxt_hwrm_vnic_update(bp, vnic,
			      VNIC_UPDATE_REQ_ENABLES_MRU_VALID);

	return 0;

If raising the MRU fails, the start is reported as successful while the
hardware VNIC stays at MRU 0.

If the clamp fails in bnxt_queue_stop(), which is now also used for the
unwind, the VNIC can keep steering to a ring that is then freed.

This appears to be resolved later in the series by "bnxt_en: Propagate MRU
update errors in queue stop and start". Should that change come before this
one?

>  	}

[ ... ]

> +err_release:
> +	saved = clone->saved_queue;
> +	bnxt_queue_stop(dev, qmem, idx);

[Severity: High]
Is it safe for bnxt_queue_start() to release buffers after this call if
HWRM_RING_FREE timed out?

bnxt_queue_stop() ignores both ring free results:

	bnxt_hwrm_rx_ring_free(bp, rxr, false);
	bnxt_hwrm_rx_agg_ring_free(bp, rxr, false);

On -EBUSY the firmware may still own the ring. The full close path,
bnxt_hwrm_ring_free(), documents and handles this case.

Here the unwind goes on to free the posted buffers, or lets the core free the
ring memory, with bus mastering still enabled. Can the device then DMA into
freed or unmapped memory?

This appears to be resolved later in the series by "bnxt_en: Stop DMA if a
ring free times out in queue stop".

> +	if (!saved) {
> +		netdev_err(bp->dev, "queue %d: start failed rc: %d, released the new queue\n",
> +			   idx, rc);
> +		return rc;
> +	}
> +	/* The core has no queue left to restart. The ring memory stays with
> +	 * the driver, so clear the core's copy to have the reset free it
> +	 * once. Release the buffers now, as a memory provider may unmap them
> +	 * as soon as this returns, and discard any completion still pending
> +	 * for them. Enable NAPI again, as the reset disables it.
> +	 */
> +	memset(clone, 0, sizeof(*clone));
> +	bnxt_free_one_rx_ring_skbs(bp, rxr);
> +	bnapi->in_reset = true;
> +	rxr->rx_next_cons = 0xffff;

[Severity: Medium]
Can the page pool that stays on bp->rx_ring[idx] here still be used
after io_uring has unmapped its areas?

If both the new queue and the saved zcrx queue fail to start during
io_close_queue(), clearing the clone makes bnxt_queue_mem_free() return
early, so page_pool_destroy() is deferred to the scheduled reset.
bnxt_free_one_rx_ring_skbs() only recycles the aggregation buffers into
the pool. Nothing scrubs the pool, so pool->dma_sync can stay true.

io_close_queue() ignores the error and unmaps the areas while it still
holds the netdev lock, so the reset cannot run first:

		netif_mp_close_rxq(netdev, ifq->if_rxq, &p);

		scoped_guard(mutex, &ifq->pp_lock)
			io_zcrx_unmap_areas(ifq);

__io_zcrx_unmap_area() also sets every niov DMA address to 0. Until the
reset destroys the pool, two paths seem able to use those addresses:

  - An in-flight skb returns a net_iov to the pool, and
    page_pool_dma_sync_for_device() syncs DMA address 0 on platforms
    where dma_dev_need_sync() is true.

  - Another netdev_rx_queue_reconfig() on this queue gets the lock
    before the reset and falls back to the old memory.
    bnxt_alloc_one_rx_ring() then refills from this pool.
    io_zcrx_refill_slow() does not check area->is_mapped, so
    bnxt_alloc_rx_netmem() would write address 0 into the RX
    descriptors. If that start succeeds, the NIC can DMA to address 0,
    which is an IOMMU fault or, without an IOMMU, memory corruption.

The comment above says a memory provider may unmap the buffers as soon
as this returns, but only the posted buffers are released, not the pool
itself. Could the driver detach and destroy the page pools here and
leave only the ring memory for the reset, or should io_close_queue()
handle the failed close instead?

[Severity: Medium]
Does this discard all pending completions correctly on chips that emit
CMP_TYPE_RX_L2_V3_CMP?

With rx_next_cons set to 0xffff in bnxt_queue_start(), every L2 completion
takes the mismatch branch in bnxt_rx_pkt() and goes to bnxt_discard_rx().
That function counts aggregation entries for CMP_TYPE_RX_L2_CMP and pre-P5
TPA_END, but has no case for the V3 type:

	if (cmp_type == CMP_TYPE_RX_L2_CMP) {

For a V3 completion only the two header entries would be consumed. The
leftover aggregation entries are then passed to bnxt_rx_pkt(), which consumes
two entries at a time.

If the aggregation count is odd, can the parser lose alignment and treat the
second half of a later completion as the start of a new one?

The gap in bnxt_discard_rx() is older than this patch, but this path now
relies on it to discard ordinary valid completions.

[Severity: High]
Can pending TPA completions reach the BUG_ON() in bnxt_tpa_agg() once NAPI is
enabled again below?

bnxt_rx_pkt() calls bnxt_tpa_agg() before any in_reset or index check, and
the count is always incremented:

	BUG_ON(tpa_info->agg_count >= MAX_SKB_FRAGS);
	tpa_info->agg_arr[tpa_info->agg_count++] = *rx_agg;

With the state set here in bnxt_queue_start(), nothing seems to reset
agg_count:

  - bnxt_tpa_start() returns on the 0xffff mismatch before clearing it
  - bnxt_tpa_end() returns through bnxt_discard_rx() when in_reset is set
  - bnxt_free_one_rx_ring_skbs() clears agg_idx_bmap and the data pointers,
    but not agg_count

With TPA enabled, TPH off and a TPA backlog in the completion ring, would
entries from successive aggregations add up on the same tpa_info until the
BUG_ON() is hit?

The saved queue restart looks similar, as bnxt_clear_one_rx_ring() also keeps
agg_count from an aggregation interrupted by the stop.

> +	napi_enable_locked(&bnapi->napi);
> +	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);

[Severity: Medium]
In TPH mode, can enabling NAPI and arming the NQ here in bnxt_queue_start()
lead to a doorbell write for a completion ring that was already freed?

bnxt_queue_stop() has just freed the RX completion ring and, with shared
rings, the TX completion rings. bnxt_hwrm_cp_ring_free() leaves
cp_db.db_key64 in place, and bnxt_clear_one_cp_ring() does not clear
had_nqe_notify or had_work_done. The NQ is not drained either.

If an NQ entry is left over, the path would be:

  bnxt_poll_p5()
    __bnxt_poll_work()        sets had_work_done
    __bnxt_poll_cqs_done()    writes the doorbell from db_key64

I could not verify how the hardware reacts to this. If firmware has reused
the ring ID, could the write change the state of another completion ring?

The close path disables interrupts before freeing the completion rings.

> +	netdev_err(bp->dev, "queue %d: start failed rc: %d, scheduling reset\n",
> +		   idx, rc);
> +	bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT);
>  	return rc;

[Severity: High]
What prevents another queue from being restarted between this return from
bnxt_queue_start() and the scheduled reset?

The commit message says that until the reset runs, "RX stays clamped on every
VNIC that steers to the queue", and that "restarting another queue would
program them into the VNICs". Only the loop in bnxt_tph_update() is changed
to avoid that.

A failed multi-queue devmem bind seems to reach the same state while the
netdev lock is still held, so the reset cannot run first:

  netdev_nl_bind_rx_doit()
    queue j is bound
    queue k fails both the new start and the saved restart
    err_unbind:
    net_devmem_unbind_dmabuf()
      netif_mp_close_rxq(j)
        bnxt_queue_start(j)
          bnxt_set_vnic_mru_p5()
            bnxt_hwrm_vnic_set_rss_p5()

bnxt_fill_hw_rss_tbl_p5() then copies the ring ID of queue k without checking
for INVALID_HW_RING_ID:

		ring_id = rxr->rx_ring_struct.fw_ring_id;
		*ring_tbl++ = cpu_to_le16(ring_id);

Does this raise the MRU on VNICs whose RSS table refers to a ring that does
not exist? Or, if firmware rejects the table, does the restart of the healthy
queue j fail as well?

A TPH update already waiting in bnxt_lock_sp() looks like a second path, as
it only rechecks BNXT_STATE_OPEN after taking the lock.

>  }
>  
>  static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  {
> +	struct bnxt_rx_ring_info *clone = qmem;

[ ... ]

> @@ -17029,6 +17081,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  
>  	memcpy(qmem, rxr, sizeof(*rxr));
>  	bnxt_init_rx_ring_struct(bp, qmem);
> +	clone->saved_queue = true;

[Severity: Medium]
This is a pre-existing issue, but can the DIM work be queued again after
bnxt_queue_stop() cancels it?

The cancel happens while NAPI is still enabled, and it is not repeated after
NAPI is disabled:

	cancel_work_sync(&cpr->dim.work);
	bnxt_hwrm_rx_ring_free(bp, rxr, false);
	...
	napi_disable_locked(&bnapi->napi);

bnxt_vnic_is_active() only checks vnic_info[0], which stays active if the
stopped queue is not in its RSS table. NAPI can then call net_dim() in this
window, and bnxt_dim_work() may run against completion rings that have been
freed.

If pending work is cancelled, does dim.state also stay at
DIM_APPLY_NEW_PROFILE, so that adaptive moderation stops on this queue?

Both parts appear to be resolved later in the series by "bnxt_en: Propagate
MRU update errors in queue stop and start" and "bnxt_en: Restart DIM after
cancelling its work".

>  
>  	return 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229095315.2367916-1-pavan.chebbi%40broadcom.com
