Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524275;
	b=bB7QIlezP8ELn4Gm4lwZiMKImUO5rItfPnYLAxWbr86SR/UfQJmBdLUwwSrR9P0uBKcb
	 hYbimhZWZJt3gl0GEswN2MmHD/45lD24LSWn3Rnv5cbvuqDyIwTKX8NDjyo/RKB8nKrhV
	 DzYrE8db+ROSWbGXUaIwW9GXVosCiQ3MrTqDM/3sRrzDM8x/AbDoLCPDIrNjZAYj+T2SU
	 zYKQPRihKzIDxy3WdlImBZ0YU6Z53PBK0YGoXXkKYbpGU71sQ/7LhW7E8kh2qCrU8Q5Hc
	 KTzEOKuHmk7iPQt5+51mxRryqRwUXxejs8KRjgDyovvjQZnBkTZKDY/CsbJzGj/V6mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524275;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=p7CQMrnH1t0FRcz3HwPI0ja/Rq/kuuTY7ZpDhZ0rlZo=;
	b=0xdGx1bcLjUCp0h09tYFKk5bR+G+hm24pLMj06HbYXorTJ99oLd4kLqnp0YVg1zTGnld
	 PczwsdCUR+nsJp+7FoV923H0wdmnQjf+h47B52eupr8n+4lcMkPou4gR5MUuJL/wcfB5V
	 jfUwnGjjNri1pNMKC8abbE6pqo2i+EEqrE2/2NglnHTT8VSP314AA79cZBOh3aXrqdztq
	 j5++syewsTA/M3jwsTKvJqjorv6PjO52K/XS9fx3cS2G/QFWI1w17VXUr9ZSs/E0aEG5h
	 HFKLRIWzbTFzUQA1aTb1gFc0K+hxFgj+TJc+sCNwbmXUvyQ4I5lsrf82PUsZHejZ2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUhg3SlQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF945606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 06:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUhg3SlQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 197051F000D9;
	Tue, 29 Dec 2026 06:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798524275;
	bh=p7CQMrnH1t0FRcz3HwPI0ja/Rq/kuuTY7ZpDhZ0rlZo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TUhg3SlQhjborRO1TzkksktQxAyPmq0PrLjd/gEy+ZbYYRK5jln4Qhi6Gxs6LxVRk
	 rGFAy7njsTOpsRqcRzxR2//OPpIYawJbHl4AzbF1B0LxpaqAj8Y2yubmGbhctryJAC
	 l35DAQZLY+YLeP4fbBO9Jlo9evhRD/XznGZBAOebI/QY+BveDDczzHUZa8BhWgqOYG
	 RHJQ9Pmpl6dVarBVcvgCTKBrFZ56GTs/7pX879amrVH2EnDkPMWPRiPgy+wtStZlmJ
	 yPHLBzSayWRg9IFMNrsJaCxTeMONMtbxq905nU8RNpqIL8l5aiY5VCxo9dgRBFJmxK
	 Bo1jznylX2EQA==
Subject: Re: [PATCH net v4 3/4] bnxt_en: Propagate MRU update errors in queue
 stop and start
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Tue, 29 Dec 2026 06:04:34 +0000
Message-ID: <179852427461.2435140.11265935870371514301@kernel.org>
In-Reply-To: <20261225054647.2304552-4-pavan.chebbi@broadcom.com>
References: <20261225054647.2304552-4-pavan.chebbi@broadcom.com>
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

Critical: 0 · High: 2 · Medium: 3 (2) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] A transient VNIC_UPDATE failure while a memory provider is being
  removed can put the old provider-backed queue back into service after…
- [High] After a failed MRU clamp, bnxt_queue_stop() releases the queue
  on the stated basis that this stops the ring from posting the caller's…
- [Medium] The second cancel_work_sync(&cpr->dim.work) in
  bnxt_queue_stop() does not guarantee that DIM work can no longer be…
- [Medium] bnxt_set_queue_vnics_mru() returns at the first VNIC whose
  clamp fails, and bnxt_queue_stop() then frees the RX and AGG rings…
- [Low] The commit message says a failed clamp schedules "a reset that
  restores every VNIC", and the comment in bnxt_queue_stop() says the…
- [Low] The comment above synchronize_net() in bnxt_queue_stop(), "Make
  sure NAPI sees that the VNIC is disabled", no longer matches the code.

Confirmed issues, not fixed yet:
- [Medium] In this patch, the second cancel_work_sync(&cpr->dim.work) in
  bnxt_queue_stop() can drop DIM work that is queued but has not run,…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  bnxt_queue_stop() adds another instance of it.
- [Medium] This problem wasn't introduced by this patch, but without TPH
  bnxt_queue_stop() does not drain or clear the RX completion ring…

--

bnxt_en: Propagate MRU update errors in queue stop and start

This commit returns VNIC_UPDATE errors from bnxt_set_vnic_mru_p5() and
restores the cached MRU when an update fails. Queue start unwinds on such an
error, while queue stop logs it, schedules a reset and still releases the
queue. It also cancels the DIM work a second time once NAPI is disabled, and
annotates the lockless accesses to the cached MRU.

> Stop at the first failed update, when
> clamping as well as when restoring. A failed clamp schedules a reset
> that restores every VNIC, and if firmware has stopped responding, each
> further VNIC would wait for its own command timeout.

[Severity: Low]
Is it accurate that the reset restores every VNIC when firmware has stopped
responding? The new comment in bnxt_queue_stop() makes a similar statement
("which the reset recovers").

In that case the HWRM_RING_FREE commands that follow the failed clamp also
time out with -EBUSY, so this code runs:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_queue_stop() {
	...
	if (stuck)
		bnxt_stop_dma(bp);
	...
}

bnxt_stop_dma() sets BNXT_STATE_DMA_STOPPED, unless a firmware reset or fatal
condition is already flagged. The scheduled reset then closes the NIC and
cannot reopen it:

bnxt_reset_task()
  bnxt_open_nic()
    bnxt_check_dma_stopped()   returns -ENODEV

No VNIC is restored and the driver has to be rebound.

Could the commit message and the comment describe the reset as best-effort
recovery instead?

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 291a4182247f4..d7bd136366a9d 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> -static int bnxt_set_rss_ctx_vnic_mru(struct bnxt *bp, u16 mru, int rxr_id)
> +static int bnxt_set_queue_vnics_mru(struct bnxt *bp, u16 mru, int rxr_id)
>  {
>  	struct ethtool_rxfh_context *ctx;
>  	unsigned long context;
> -	int rc;
> +	int i, rc;
> +
> +	for (i = 0; i < bp->nr_vnics; i++) {
> +		rc = bnxt_set_vnic_mru_p5(bp, &bp->vnic_info[i], mru, rxr_id);
> +		if (rc)
> +			return rc;
> +	}

[Severity: Medium]
Can this early return leave more VNICs than necessary pointing at a ring that
is about to be freed?

If the clamp of vnic_info[0] fails, bnxt_set_queue_vnics_mru() in bnxt.c skips
the ntuple VNIC and all the RSS context VNICs. A failure on one RSS context
likewise skips the later ones. bnxt_queue_stop() then frees the RX and
aggregation rings anyway, while the skipped VNICs keep their full MRU and RSS
tables that still reference the queue.

Before this patch bnxt_set_vnic_mru_p5() returned 0 for every clamp, so both
loops always finished.

The commit message explains the early stop by the cost of one command timeout
per VNIC when firmware is unresponsive. When firmware answers a single
VNIC_UPDATE with an error, __hwrm_send() returns promptly, so that cost does
not apply.

Would it work to record the first error and continue when clamping, and stop
early only on -EBUSY? The unwind in bnxt_queue_start() goes through the same
function via bnxt_queue_stop().

[ ... ]

> @@ -16982,15 +16997,7 @@ static int bnxt_queue_start(struct net_device *dev,
>  	napi_enable_locked(&bnapi->napi);
>  	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
>  
> -	mru = bp->dev->mtu + VLAN_ETH_HLEN;
> -	for (i = 0; i < bp->nr_vnics; i++) {
> -		vnic = &bp->vnic_info[i];
> -
> -		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, idx);
> -		if (rc)
> -			goto err_release;
> -	}
> -	rc = bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
> +	rc = bnxt_set_queue_vnics_mru(bp, dev->mtu + VLAN_ETH_HLEN, idx);
>  	if (!rc) {
>  		bnxt_enable_rx_page_pool(rxr);
>  		return 0;

[Severity: High]
Can returning the VNIC_UPDATE error here put a provider-backed queue back into
service while its memory provider is being removed?

__netif_mp_close_rxq() in net/core/netdev_rx_queue.c clears the provider
configuration and then reconfigures the queue:

	memset(&rxq->mp_params, 0, sizeof(rxq->mp_params));
	netdev_queue_config(dev, rxq_idx, &qcfg[1]);

	err = netdev_rx_queue_reconfig(dev, rxq_idx, &qcfg[0], &qcfg[1]);

Suppose the clamp succeeds, one VNIC_UPDATE fails while restoring the MRU for
the replacement queue, and the retry on the old queue succeeds:

netdev_rx_queue_reconfig()
  ndo_queue_stop(old_mem)      succeeds
  ndo_queue_start(new_mem)     fails in bnxt_set_queue_vnics_mru()
  ndo_queue_start(old_mem)     succeeds

In the last step bnxt_queue_start() reinstates the saved page_pool and
head_pool and refills the ring through bnxt_alloc_one_rx_ring(). Nothing there
checks that the provider is still attached, and no reset is scheduled because
the start succeeded.

io_close_queue() in io_uring/zcrx.c ignores the result and unmaps the areas:

	if (ifq->if_rxq != -1)
		netif_mp_close_rxq(netdev, ifq->if_rxq, &p);

	scoped_guard(mutex, &ifq->pp_lock)
		io_zcrx_unmap_areas(ifq);

Does the NIC then keep doing DMA to buffers whose mappings are gone, with
recycled buffers posted using a DMA address of 0?

Before this patch the VNIC_UPDATE status was discarded, so for this error the
replacement queue stayed in place and the provider was detached.

> @@ -17033,16 +17040,20 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	struct bnxt_rx_ring_info *rxr;
>  	struct bnxt_tx_ring_info *txr;
>  	struct bnxt_cp_ring_info *cpr;
> -	struct bnxt_vnic_info *vnic;
>  	struct bnxt_napi *bnapi;
> -	int i, stuck = 0;
> +	int i, rc, stuck = 0;
>  
> -	for (i = 0; i < bp->nr_vnics; i++) {
> -		vnic = &bp->vnic_info[i];
> -
> -		bnxt_set_vnic_mru_p5(bp, vnic, 0, idx);
> +	rc = bnxt_set_queue_vnics_mru(bp, 0, idx);
> +	if (rc) {
> +		/* Release the queue even so. A caller that is tearing down a
> +		 * memory provider unmaps its buffers as soon as this returns,
> +		 * so the ring must stop posting them. Firmware may still steer
> +		 * to the released ring, which the reset recovers.
> +		 */

[Severity: High]
What happens if the ring free that follows a failed clamp fails with something
other than -EBUSY?

Releasing the queue anyway relies on the ring frees having worked, but only
one error value is acted on:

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

These helpers can also return -EAGAIN (firmware busy or hot reset in
progress), -ENOMEM (the command was never sent) or -EIO. bnxt_stop_dma() is
then skipped and bnxt_queue_stop() returns 0, so the caller frees or unmaps
the ring memory and buffers.

In the -ENOMEM case the ring is still allocated in firmware. For the error
replies, the driver code does not show whether firmware left the ring active.

If the ring is still active, can the unclamped VNIC steer packets into the
released memory?

The helpers also set ring->fw_ring_id to INVALID_HW_RING_ID whatever the
result, so the later reset does not retry the free.

Ignoring these ring free errors predates this patch, but the new release path
depends on them. Should bnxt_stop_dma() be called for any ring free error that
does not prove the ring is gone, at least when the clamp also failed?

> +		netdev_err(bp->dev, "queue %d: MRU clamp failed rc: %d, releasing anyway and scheduling reset\n",
> +			   idx, rc);
> +		bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT);
>  	}

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but this
adds another instance of it. Can the reset queued here prevent automatic
firmware recovery?

bnxt_queue_stop() in bnxt.c queues BNXT_RESET_TASK_SP_EVENT after any clamp
failure. That includes the case where BNXT_STATE_FW_FATAL_COND is set and
__hwrm_send() returns -EBUSY without sending the command.

bnxt_sp_task() handles this event before BNXT_FW_RESET_NOTIFY_SP_EVENT and
BNXT_FW_EXCEPTION_SP_EVENT. If both kinds are pending in one run:

bnxt_sp_task()
  bnxt_reset()
    closes the NIC
    bnxt_open_nic() fails, firmware access is still blocked
      netif_close()
  bnxt_fw_reset()
    BNXT_STATE_OPEN is clear, so nothing is done

bnxt_force_fw_reset() has the same BNXT_STATE_OPEN check, so the device would
stay down.

bnxt_tx_timeout() already queues the same event without checking for a fatal
condition, and so does the failure path in bnxt_queue_start().

> -	bnxt_set_rss_ctx_vnic_mru(bp, 0, idx);
>  	/* Make sure NAPI sees that the VNIC is disabled */
>  	synchronize_net();

[Severity: Low]
This isn't a runtime bug, but does this comment in bnxt_queue_stop() in bnxt.c
still match the code?

When VNIC_UPDATE fails, bnxt_set_vnic_mru_p5() now restores the old non-zero
MRU:

err_mru:
	WRITE_ONCE(vnic->mru, old_mru);

bnxt_vnic_is_active() then keeps returning true after synchronize_net(). The
VNIC also stays active when the queue is not in its RSS table and the clamp is
skipped.

The new comment above the second cancel_work_sync() describes these same
exceptions, so the two comments contradict each other. Could this one say that
NAPI observes any MRU change made above?

>  	rxr = &bp->rx_ring[idx];
> @@ -17067,6 +17078,11 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	 * after seeing the completion.
>  	 */
>  	napi_disable_locked(&bnapi->napi);
> +	/* The first VNIC can stay active, either because its clamp failed or
> +	 * because the queue is not in its RSS table, so NAPI may have
> +	 * scheduled the DIM work after the first cancel.
> +	 */
> +	cancel_work_sync(&cpr->dim.work);

[Severity: Medium]
Is it possible for the DIM work to be scheduled after this second cancel in
bnxt_queue_stop()?

bnxt_poll_p5() releases NAPI ownership before it runs the DIM code:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_poll_p5() {
	...
			if (napi_complete_done(napi, work_done))
				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
						  cpr->cp_raw_cons);
			goto poll_done;
	...
poll_done:
	...
		net_dim(&cpr->dim, &dim_sample);
	...
}

napi_disable_locked() waits for ownership to be released, not for the poll
method to return, as described in Documentation/networking/napi.rst. With
VNIC 0 still active:

CPU1                                CPU0
bnxt_poll_p5()
  napi_complete_done()
                                    bnxt_queue_stop()
                                      napi_disable_locked()
                                      cancel_work_sync()
  net_dim()
    schedule_work()

With tph_mode, bnxt_queue_stop() goes on to free and clear the RX completion
ring. Could bnxt_dim_work() then send a coalescing command for a freed or
invalid ring ID?

Would calling net_dim() before napi_complete_done(), or adding a
synchronize_net() between the NAPI disable and this cancel, close the window?

[Severity: Medium]
Can this cancel also leave adaptive RX coalescing frozen on the queue after it
is restarted?

net_dim() in lib/dim/net_dim.c sets dim->state to DIM_APPLY_NEW_PROFILE before
it schedules the work, and makes no progress while in that state. At this
commit, only bnxt_dim_work() in bnxt_dim.c moves it back:

	dim->state = DIM_START_MEASURE;

If the cancel in bnxt_queue_stop() drops work that is queued but has not run,
cpr->dim.state stays at DIM_APPLY_NEW_PROFILE.

This appears to be fixed later in the series by "bnxt_en: Restart DIM after
cancelling its work", which sets cpr->dim.state to DIM_START_MEASURE right
after this cancel and also resets it in bnxt_cancel_dim().

Should that reset be part of this patch, so the state is correct at this
commit as well?

>  
>  	if (bp->tph_mode) {
>  		/* With the NAPI disabled, nothing else uses the TX rings

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
stale RX completions survive a queue restart when tph_mode is not set?

bnxt_queue_stop() in bnxt.c only clears the RX completion ring inside this
branch:

		bnxt_hwrm_cp_ring_free(bp, rxr->rx_cpr);
		bnxt_clear_one_cp_ring(bp, rxr->rx_cpr);

The ring frees pass close_path as false, so they use INVALID_HW_RING_ID and
the driver polls for the firmware response. They do not wait for a completion
on the RX completion ring, and napi_disable_locked() does not guarantee that
pending descriptors were consumed.

bnxt_queue_start() then installs rx_next_cons from the new queue, starting at
0, and NAPI is enabled again with the old entries still in the ring.

bnxt_rx_pkt() discards most leftovers and schedules a ring reset:

	if (unlikely(cons != rxr->rx_next_cons)) {

If a leftover index happens to match the expected one, could a buffer that the
hardware has not filled be passed up?

A failed clamp makes leftovers more likely, since traffic continues until the
ring is freed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225054647.2304552-1-pavan.chebbi%40broadcom.com
