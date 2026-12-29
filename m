Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524274;
	b=OO0gURuS31EMiQSDGC8IXfCG88PHnmscucgNNP6wD30xoixb6ecEvuv8eEFiLyL6FpVa
	 U0eFBNcn1CjUkqH25d14Z/ljzh1EncJlytERNBxRfJUvAHPosXoJP+2Tkl+OtR69WTazF
	 tH/bH8/p+LqtMtG7yGA91CWdAE2t4CCC5i7zx6Cvmtnni8KPqKKtG3cAvwAjtoSPXyyLp
	 5wcLGAs2RUEx8AbS7TXu1aV+JXoRMMaUMfhl8sKL4NRpe6YFdVChlxEHLnnWGjDS8AhxA
	 P2Tnf6/9ktiO1n38iBgsR+z6J0o/rUhXTYsZwxjTpcVEPjAsswNADgCD2fwf7TRo7jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524274;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TpNFz+vDxWeEzI4CSQ8OJuyoQzaKhoa6WAL5/Pobpmo=;
	b=xDRhZqG5ykvBVd7To5fzX/2HPKk9eTUAEUJ7vRBGECDry/Ch5URh0tXZ+fW8R6RpRgbI
	 I3ia0ksH0oDeqeE4ySD3omrOpHAKUm7OsVuEcp5fxRmjODCo+bdIu7f3F8tQ7KDNCaErf
	 Bu4KzyOfUHLpvFH6ebXk6BuFbRbeSJfdnb6r/gyWirgOOwlHGyH3NLkUhhfPvE7dLybRk
	 15wdTGJ8U+oh6c+GsyDjPXvwxNkiMtbnmIt8V7CbKxj0jUwxQuKUAr67u3CPTExKseJsU
	 FzlLrWykjwPRAamFXz5tq4uWuEL8Tal6tAbAJKmGWXHplUl+fdNYM9FWriU9vAQYRPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHbAl52L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA28B606A689
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 06:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHbAl52L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D360F1F000DA;
	Tue, 29 Dec 2026 06:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798524274;
	bh=TpNFz+vDxWeEzI4CSQ8OJuyoQzaKhoa6WAL5/Pobpmo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YHbAl52LFRnWrg5j18JCk5S7lVNtCXDG17b5lpJW82jihcfMXUYDQHzYJhpGXfRkj
	 XRTeMKg+TLKzLQmYXAWqh1oMGfceyeQD3YLSJTPl9SjTJ0wnRKjShnrLcvtSArwfb2
	 cUwLiOlGkbn9xDa4I1c+DtuhtjIBcT7wEybV1kjia7BWRO6ZyoZ2l8VGN4T64zyxI0
	 fFQ+9yzjQVkHswhlps4/wiDVQ8af9AFWubjl1IZupRxx1ZFOX/BMKUz4hkvHu9I0ti
	 KbVgOaN1+77H/SJnzXL+H/2oFTun4I84/UqNSzbXXvFsn9n8Vuj0QV2bOa0WGBt2dC
	 4fGsrkr0QS2kg==
Subject: Re: [PATCH net v4 2/4] bnxt_en: Unwind queue start instead of closing
 the device
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Tue, 29 Dec 2026 06:04:33 +0000
Message-ID: <179852427339.2435140.2087743440232502059@kernel.org>
In-Reply-To: <20261225054647.2304552-3-pavan.chebbi@broadcom.com>
References: <20261225054647.2304552-3-pavan.chebbi@broadcom.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 1 · High: 5 · Medium: 4 (2) · Low: 3 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] In this patch, bnxt_set_vnic_mru_p5() ignores the return value
  of bnxt_hwrm_vnic_update() and returns 0.
- [High] After a double failure, bnxt_queue_start() re-enables NAPI with
  in_reset = true and rx_next_cons = 0xffff so that leftover completions…
- [High] Without TPH, bnxt_queue_stop() neither frees nor clears the RX
  completion ring.
- [High] The new unwind in bnxt_queue_start() treats bnxt_queue_stop() as
  proof that the hardware rings are released, but bnxt_queue_stop()…
- [Medium] bnxt_tph_update() now breaks out of the loop on any
  netdev_rx_queue_restart() error.
- [Medium] The new saved-queue block in bnxt_queue_start() first frees
  every buffer the saved queue held.
- [Medium] bnxt_en: deferred page_pool_destroy() causes zcrx DMA use-
  after-unmap
- [Medium] bnxt_en: queue start error paths allow doorbell writes to
  freed CQ rings
- [Low] The commit message describes the old HWRM-failure path only as
  hitting the RTNL assertion in __dev_close_many().
- [Low] The new comment in bnxt_queue_start() says the driver will post
  the saved queue's buffers again from index 0.

Confirmed issues, not fixed yet:
- [Critical] The rollback enabled by this patch can leave a provider-
  backed queue live after an io_uring zcrx close.
- [High] When the saved queue also fails to start, bnxt_queue_start()
  leaves its RX ring with fw_ring_id == INVALID_HW_RING_ID until the…
- [Low] The new comment in bnxt_queue_mem_free() says "A failed start
  zeroes the clone" and that the driver keeps the ring memory.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  bnxt_queue_stop() cancels the DIM work only once, while NAPI is still…
- [Medium] This problem wasn't introduced by this patch, but
  bnxt_queue_mem_alloc() clears the running queue's page pool NAPI…
- [Low] This problem wasn't introduced by this patch, but
  bnxt_queue_stop() calls page_pool_disable_direct_recycling() before…
- [Low] This problem wasn't introduced by this patch, but
  bnxt_tph_update() writes the new steering tag to the PCIe ST table…

--

bnxt_en: Unwind queue start instead of closing the device

This commit makes bnxt_queue_start() release the queue with bnxt_queue_stop()
on any failure and return the error, instead of returning with NAPI enabled or
calling netif_close(). The core can then restart the saved queue, whose ring
is refilled from index 0. If the saved queue also fails to start, the driver
keeps the ring memory, releases the buffers and schedules a device reset.

> An earlier HWRM failure calls netif_close(), which needs RTNL.
> netdev_rx_queue_reconfig() holds only the netdev instance lock, so a
> caller that binds a memory provider, such as devmem bind or io_uring
> zcrx, hits the RTNL assertion in __dev_close_many().

[Severity: Low]
This isn't a bug in the code, but could this paragraph also mention the crash
that follows the assertion?

In the old err_reset path of bnxt_queue_start() in
drivers/net/ethernet/broadcom/bnxt/bnxt.c, the RTNL assertion only warns and
the close goes ahead:

netif_close()
  __dev_close_many()
    bnxt_close()
      bnxt_close_nic()
        __bnxt_close_nic()
          bnxt_free_mem()
            kfree(bp->rx_ring);
            bp->rx_ring = NULL;

netdev_rx_queue_reconfig() then calls ndo_queue_start() with old_mem, and
bnxt_queue_start() writes through &bp->rx_ring[idx] with no NULL check. This
also happens for callers that hold RTNL.

As written, the text describes only the assertion.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index e0a6fc5cf5e0c..291a4182247f4 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -14878,7 +14878,7 @@ static void bnxt_tph_update(struct bnxt *bp)
>  		if (err) {
>  			netdev_err(dev, "RX queue restart failed: err=%d\n",
>  				   err);
> -			continue;
> +			break;
>  		}

[Severity: Medium]
Can this break in bnxt_tph_update() leave the remaining rings with stale
steering tags when the failed queue is still healthy?

netdev_rx_queue_restart() also returns an error when nothing was stopped, for
example when the replacement memory can't be allocated:

net/core/netdev_rx_queue.c:netdev_rx_queue_reconfig() {
    ...
	err = qops->ndo_queue_mem_alloc(dev, qcfg_new, new_mem, rxq_idx);
	if (err)
		goto err_free_old_mem;
    ...
}

It returns an error as well when the saved queue was restored successfully.
In both cases no reset is scheduled, but the rings after this one with a
pending irq->new_tag are skipped.

bnxt_sp_task() has already cleared BNXT_TPH_UPDATE_SP_EVENT by then, so
nothing appears to retry them until another IRQ affinity change.

The commit message justifies stopping only for a queue left without rings.
Could the loop stop only in that case?

>  
>  		irq->tag = tag;

[Severity: Low]
This is a pre-existing issue, but can irq->tag get out of sync with the
steering tag table in bnxt_tph_update() when a restart fails?

The table is written before the restart result is known:

	if (pcie_tph_set_st_entry(bp->pdev, irq->msix_nr, tag))
		continue;

	err = netdev_rx_queue_restart(dev, irq->ring_nr);

If the restart fails and the saved queue is restored, the table holds the new
tag while irq->tag still holds the old one.

If the affinity later moves back to the previous CPU, wouldn't the
irq->tag == tag check skip the update and leave the wrong tag in the table?

[ ... ]

> @@ -16729,6 +16735,7 @@ static int bnxt_queue_mem_alloc(struct net_device *dev,
>  	clone->rx_sw_agg_prod = 0;
>  	clone->rx_next_cons = 0;
>  	clone->need_head_pool = false;
> +	clone->saved_queue = false;
>  	clone->rx_page_size = qcfg->rx_page_size;
>  	clone->rx_agg_bmap = NULL;
>  	clone->rx_tpa = NULL;

[Severity: Medium]
This isn't a bug introduced by this patch, but can a failed
bnxt_queue_mem_alloc() leave direct page pool recycling disabled on the
running queue?

The function copies the live ring into the clone and then calls
bnxt_reset_rx_ring_struct(), which writes through the shared pool pointers:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_reset_rx_ring_struct() {
    ...
	rxr->page_pool->p.napi = NULL;
	rxr->page_pool = NULL;
	rxr->head_pool->p.napi = NULL;
	rxr->head_pool = NULL;
    ...
}

If bnxt_alloc_rx_page_pool() or a later allocation then fails,
netdev_rx_queue_reconfig() goes to err_free_old_mem without stopping or
starting the queue.

Nothing calls bnxt_enable_rx_page_pool() for the running queue after that, so
does it stay on the slower recycling path until the next restart or reopen?

> @@ -16810,6 +16817,12 @@ static void bnxt_queue_mem_free(struct net_device *dev, void *qmem)
>  	struct bnxt *bp = netdev_priv(dev);
>  	struct bnxt_ring_struct *ring;
>  
> +	/* A failed start zeroes the clone. Driver has kept that ring
> +	 * memory and the reset will free it.
> +	 */
> +	if (!rxr->page_pool)
> +		return;
> +

[Severity: Low]
This isn't a bug, but should this comment in bnxt_queue_mem_free() say "a
failed restart of the saved queue" instead of "a failed start"?

When a new queue fails to start, bnxt_queue_stop() copies the live ring state
back into the clone and bnxt_queue_start() returns before the memset():

	if (!saved) {
		...
		return rc;
	}

In that case page_pool is still set, and bnxt_queue_mem_free() must free the
memory.

[ ... ]

> @@ -16918,6 +16934,17 @@ static int bnxt_queue_start(struct net_device *dev,
>  	bnapi = rxr->bnapi;
>  	cpr = &bnapi->cp_ring;
>  
> +	/* The saved queue was stopped with its ring partly consumed, but the
> +	 * new hardware ring starts at index 0. Post its buffers again from
> +	 * index 0.
> +	 */

[Severity: Low]
This isn't a bug, but is "Post its buffers again" accurate for what
bnxt_queue_start() does here?

bnxt_clear_one_rx_ring() calls bnxt_free_one_rx_ring_skbs(), which returns the
saved buffers to their page pools. bnxt_alloc_one_rx_ring() then allocates new
ones.

Could the comment say that the buffers are freed and reallocated, so that it
is clear this step depends on memory allocation and can fail? The commit
message uses the same wording.

> +	if (clone->saved_queue) {
> +		bnxt_clear_one_rx_ring(bp, rxr);
> +		rc = bnxt_alloc_one_rx_ring(bp, idx);
> +		if (rc)
> +			goto err_reset;
> +	}

[Severity: Medium]
Can bnxt_queue_start() report the saved queue as healthy here when its ring is
short or empty?

bnxt_clear_one_rx_ring() has just freed every buffer the saved queue held. The
refill helpers bnxt_alloc_one_rx_ring_skb() and
bnxt_alloc_one_rx_ring_netmem() return void, and they only warn when they stop
early:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_alloc_one_rx_ring_skb() {
    ...
	netdev_warn(bp->dev, "init'ed rx ring %d with %d/%d skbs only\n",
		    ring_nr, i, bp->rx_ring_size);
	break;
    ...
}

bnxt_alloc_one_rx_ring() still returns 0 in that case. Only a TPA data
allocation failure returns an error.

If page pool allocation fails before any buffer is posted, there would be no
RX completions to make NAPI refill the ring, and no reset is scheduled. Should
the number of posted buffers be checked here?

A completely empty ring looks unlikely, since the freed buffers normally go
back to the same page pool. Before this patch, though, the saved queue kept
its buffers and this path didn't depend on allocation.

[Severity: High]
What happens to completions left behind by the failed new queue when the saved
queue is restarted here in bnxt_queue_start()?

Without TPH, bnxt_queue_stop() neither frees nor clears the RX completion
ring, because that is done only under this check:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_queue_stop() {
    ...
	if (bp->tph_mode) {
		...
		bnxt_hwrm_cp_ring_free(bp, rxr->rx_cpr);
		bnxt_clear_one_cp_ring(bp, rxr->rx_cpr);
	}
    ...
}

Suppose the new queue enables NAPI and one VNIC, and a later VNIC or RSS
context update fails while traffic is arriving. Any completions still pending
when NAPI is disabled are then processed against the refilled saved ring, with
rx_next_cons = 0.

bnxt_rx_pkt() compares only the index:

	cons = rxcmp->rx_cmp_opaque;
	if (unlikely(cons != rxr->rx_next_cons)) {

On a mismatch, bnxt_sched_reset_rxr() schedules a full device reset on P5+
chips, which defeats the rollback.

On a match, or for a stale TPA_END, can the driver pass up a buffer that the
hardware hasn't filled and still owns?

bnxt_clear_one_rx_ring() also leaves the old tpa_info->len, agg_count, agg_arr
and agg_id_tbl values in place. The double-failure path below discards pending
completions, but this path doesn't seem to.

[ ... ]

> @@ -16962,21 +16988,47 @@ static int bnxt_queue_start(struct net_device *dev,
>  
>  		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, idx);
>  		if (rc)
> -			return rc;
> +			goto err_release;
>  	}

[Severity: High]
Will this goto in bnxt_queue_start() be taken when the MRU update itself
fails?

At this commit bnxt_set_vnic_mru_p5() drops the firmware status:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_set_vnic_mru_p5() {
    ...
	vnic->mru = mru;
	bnxt_hwrm_vnic_update(bp, vnic,
			      VNIC_UPDATE_REQ_ENABLES_MRU_VALID);

	return 0;
}

If bnxt_hwrm_vnic_update() fails while restoring the MRU, the queue is
reported as started while RX stays dead on that VNIC.

If it fails while clamping the MRU to 0 in bnxt_queue_stop(), the rings are
freed under a VNIC that is still active.

This looks to be fixed by a later patch in the series, "bnxt_en: Propagate MRU
update errors in queue stop and start". Should that change come before this
one, or be folded into it?

> -	return bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
> +	rc = bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
> +	if (!rc) {
> +		bnxt_enable_rx_page_pool(rxr);
> +		return 0;
> +	}
> +	goto err_release;
>  
>  err_reset:
> -	netdev_err(bp->dev, "Unexpected HWRM error during queue start rc: %d\n",
> -		   rc);
>  	napi_enable_locked(&bnapi->napi);
>  	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
> -	netif_close(dev);
> +err_release:
> +	saved = clone->saved_queue;
> +	bnxt_queue_stop(dev, qmem, idx);

[Severity: Medium]
In TPH mode, can enabling NAPI and arming the NQ here in
bnxt_queue_start() cause a doorbell write for a completion ring that
has already been freed?

bnxt_queue_stop() has just freed rxr->rx_cpr and, with shared rings,
each txr->tx_cpr:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_queue_stop() {
    ...
		bnxt_hwrm_cp_ring_free(bp, rxr->rx_cpr);
		bnxt_clear_one_cp_ring(bp, rxr->rx_cpr);
    ...
}

Neither call touches cp_db.db_key64, which still holds the old ring
id, and nothing drains the NQ. If a CQ notification was still unread
when NAPI was disabled, the poll that follows would process it:

bnxt_poll_p5()
  __bnxt_poll_work()        sets cpr2->had_work_done = 1
  __bnxt_poll_cqs_done()
    bnxt_writeq()           uses the stale cpr2->cp_db.db_key64

__bnxt_poll_work() sets had_work_done even when the ring is empty, and
__bnxt_poll_cqs_done() doesn't check for INVALID_HW_RING_ID the way
bnxt_disable_int() does. Setting in_reset and rx_next_cons doesn't
help, because they only affect how RX completions are handled.

The doorbell would then arm a CQ id that this queue no longer owns.
Could firmware have given that id to another ring by then?

The err_reset label has a similar window. It enables NAPI and arms the
NQ before calling bnxt_queue_stop(), when some of the completion rings
may not have been allocated again yet. That ordering was there before
this patch.

Would it be better for __bnxt_poll_cqs_done() to skip rings with an
invalid fw_ring_id, or for bnxt_queue_stop() to drain the NQ before
NAPI is enabled again?

[Severity: High]
Is it safe for this unwind in bnxt_queue_start() to assume the hardware rings
are gone once bnxt_queue_stop() returns?

bnxt_queue_stop() stops DMA only for one error value:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_queue_stop() {
    ...
	if (bnxt_hwrm_rx_ring_free(bp, rxr, false) == -EBUSY)
		stuck++;
	if (bnxt_hwrm_rx_agg_ring_free(bp, rxr, false) == -EBUSY)
		stuck++;
	if (stuck)
		bnxt_stop_dma(bp);
    ...
}

hwrm_ring_free_send_msg() can also fail with a firmware error, or with -ENOMEM
from hwrm_req_init() before any command is sent. In those cases
bnxt_hwrm_rx_ring_free() still sets fw_ring_id to INVALID_HW_RING_ID, so the
ring can't be freed later.

The memory is then released by bnxt_queue_mem_free() for the new queue, or by
bnxt_free_one_rx_ring_skbs() below for the saved queue.

If the MRU clamp failed as well, which is plausible because it also uses
hwrm_req_init(), can the NIC still do DMA into that freed memory?

In TPH mode, bnxt_hwrm_cp_ring_free() also discards its error before the
completion ring is cleared.

The -EBUSY check in bnxt_queue_stop() predates this patch, but the new error
handling now relies on it.

> +	if (!saved) {
> +		netdev_err(bp->dev, "queue %d: start failed rc: %d, released the new queue\n",
> +			   idx, rc);
> +		return rc;
> +	}

[Severity: Critical]
Can this return in bnxt_queue_start() leave a provider-backed queue running
after an io_uring zcrx close?

If the replacement queue fails to start, the core restarts old_mem, whose page
pool is still the zcrx pool:

net/core/netdev_rx_queue.c:netdev_rx_queue_reconfig() {
    ...
	if (qops->ndo_queue_start(dev, qcfg_old, old_mem, rxq_idx)) {
    ...
}

bnxt_alloc_one_rx_ring() then posts that pool's niovs again and the VNIC MRU
is restored. When this succeeds, no reset is scheduled and the original error
is returned to the caller.

io_close_queue() ignores that error and unmaps the area anyway:

io_uring/zcrx.c:io_close_queue() {
    ...
	netif_mp_close_rxq(netdev, ifq->if_rxq, &p);

	scoped_guard(mutex, &ifq->pp_lock)
		io_zcrx_unmap_areas(ifq);
    ...
}

Would the NIC then keep doing DMA to IOVAs that have been unmapped and may be
reused by another mapping?

__io_zcrx_unmap_area() also sets each niov DMA address to 0, and
io_zcrx_refill_slow() doesn't check whether the area is mapped. Could later
refills write address 0 into the RX descriptors?

devmem checks the return value and skips the unmap. Before this patch, the
same failures ended in netif_close() or the BUG_ON() rather than in a live
restored queue.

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
> +	napi_enable_locked(&bnapi->napi);

[Severity: Medium]
Can the page pool kept alive here in bnxt_queue_start() still be used
after io_uring zcrx has unmapped its area?

Clearing the clone makes bnxt_queue_mem_free() return early, so
page_pool_destroy() is left to the reset. The comment says the buffers
are released now, but for the agg ring they only go back into the
pool's own caches:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_free_one_rx_agg_ring() {
    ...
		page_pool_recycle_direct_netmem(rxr->page_pool, netmem);
    ...
}

The cached netmems reach io_pp_zc_release_netmem() only when
page_pool_destroy() runs page_pool_scrub(), which is also what turns
off pool->dma_sync.

Meanwhile, io_close_queue() ignores the error and unmaps right away,
under the same netdev lock hold, so the reset can't run first:

io_uring/zcrx.c:io_close_queue() {
    ...
	netif_mp_close_rxq(netdev, ifq->if_rxq, &p);

	scoped_guard(mutex, &ifq->pp_lock)
		io_zcrx_unmap_areas(ifq);
    ...
}

__io_zcrx_unmap_area() sets every niov DMA address to 0. If the pool
has dma_sync enabled, would an skb or user buffer returned after that
end up in __dma_sync_single_for_device() with address 0?

The netdev lock is also dropped before the reset runs. If the queue is
reconfigured in that window and rolls back to old_mem, could
bnxt_alloc_one_rx_ring() refill from this pool and write address 0
into the RX aggregation descriptors?

This needs both starts to fail, so it is separate from the case where
the saved queue is restored successfully. Should the page pools be
destroyed here instead of being left to the reset, or is this better
handled in io_close_queue()?

[Severity: High]
Are leftover TPA_AGG completions discarded in this state in
bnxt_queue_start()?

bnxt_rx_pkt() calls bnxt_tpa_agg() before any in_reset or index check, and
that function has no such check of its own:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_tpa_agg() {
    ...
	BUG_ON(tpa_info->agg_count >= MAX_SKB_FRAGS);
	tpa_info->agg_arr[tpa_info->agg_count++] = *rx_agg;
}

Both places that reset agg_count are skipped here:

  - bnxt_tpa_start() returns early on the index mismatch forced by
    rx_next_cons = 0xffff
  - bnxt_tpa_end() returns early on in_reset

bnxt_free_one_rx_ring_skbs() doesn't clear agg_count either.

On a non-TPH system with TPA enabled, bnxt_queue_stop() leaves the RX
completion ring uncleared. If both starts fail with a TPA backlog pending, can
two aggregations that map to the same index push agg_count up to MAX_SKB_FRAGS
and hit the BUG_ON()?

> +	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
> +	netdev_err(bp->dev, "queue %d: start failed rc: %d, scheduling reset\n",
> +		   idx, rc);
> +	bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT);
>  	return rc;
>  }

[Severity: High]
What prevents another queue from being restarted between this
bnxt_queue_sp_work() call in bnxt_queue_start() and the reset?

The commit message says that until the reset runs, "RX stays clamped on every
VNIC that steers to the queue". The dead queue's fw_ring_id is now
INVALID_HW_RING_ID, and bnxt_fill_hw_rss_tbl_p5() copies it without a check:

	ring_id = rxr->rx_ring_struct.fw_ring_id;
	*ring_tbl++ = cpu_to_le16(ring_id);

If any other queue sharing a VNIC is restarted, bnxt_set_vnic_mru_p5() writes
that table and then raises the VNIC MRU again.

The new break in bnxt_tph_update() covers only failures seen in that loop. A
multi-queue devmem bind seems to get here without a race, when queue N fails
both its new start and its saved start:

netdev_nl_bind_rx_doit()
  err_unbind:
  net_devmem_unbind_dmabuf()
    netif_mp_close_rxq()          for each queue already bound
      netdev_rx_queue_reconfig()
        bnxt_queue_start()
          bnxt_set_vnic_mru_p5()  mru != 0

This all runs under the same netdev lock hold, so the reset can't run first.

Depending on how firmware treats a 0xffff ring id, would this either steer
traffic to a ring that doesn't exist, or fail both starts of a healthy queue
and take it down too?

>  
>  static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  {
> +	struct bnxt_rx_ring_info *clone = qmem;
>  	struct bnxt *bp = netdev_priv(dev);
>  	struct bnxt_rx_ring_info *rxr;
>  	struct bnxt_tx_ring_info *txr;

[Severity: Medium]
This is a pre-existing issue, but can the DIM work be scheduled again after
bnxt_queue_stop() cancels it?

The only cancel happens while NAPI is still enabled:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_queue_stop() {
    ...
	cancel_work_sync(&cpr->dim.work);
    ...
	napi_disable_locked(&bnapi->napi);
    ...
}

If the queue isn't in the first VNIC's RSS table, that VNIC stays active and
bnxt_poll_p5() can call net_dim() between the two calls. The work could then
race with completion ring teardown and restart.

Cancelling a queued work item also leaves dim.state at DIM_APPLY_NEW_PROFILE,
because only bnxt_dim_work() sets it back to DIM_START_MEASURE. Does that
freeze adaptive coalescing on the queue?

Both parts look to be fixed later in the series, by "bnxt_en: Propagate MRU
update errors in queue stop and start" and "bnxt_en: Restart DIM after
cancelling its work".

[Severity: Low]
This is a pre-existing issue, but is it intentional that bnxt_queue_stop()
calls page_pool_disable_direct_recycling() before napi_disable_locked()?

That order looks like it could trigger the WARN_ON() checks in
napi_assert_will_not_race(). They don't appear reachable on the current paths,
because page_pool_disable_direct_recycling() returns first:

net/core/page_pool.c:page_pool_disable_direct_recycling() {
    ...
	if (!pool->p.napi)
		return;

	napi_assert_will_not_race(pool->p.napi);
    ...
}

For the core caller, bnxt_queue_mem_alloc() has already cleared p.napi on the
live pools through bnxt_reset_rx_ring_struct(). For the new unwind in
bnxt_queue_start(), bnxt_enable_rx_page_pool() hasn't run yet.

So there is no functional problem today, only an unusual call order. Would it
be worth moving the calls after napi_disable_locked()?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225054647.2304552-1-pavan.chebbi%40broadcom.com
