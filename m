Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797220;
	b=x4jvEl/thvZD+HkYguIBgaL0mmwi5sGLUmneJIrYpdUPexGgrQjpvnpplTG6oI617XPT
	 36LJ5YS5B8d5HLIYZX/rpeqL+lS+qdtp/gIyVnHqCkRSXrvgnPXySeEiizvo0h9jYyqu+
	 vEz+N3sBvU2D559l4MP6JqCyzw9X5KUVqC6Nh/VuH1eWpGcqmcaS0ORweVVagIEiPtSOT
	 lfrGeHkZq1OReQYVCHa5bwWhjJ7w0bhPo1YjITdc/qzFvassfQWC34zzpeG/AG5LOer1J
	 lD5V5BdcR83/gWIqpCkNVQTfsyGCkS0Yzow+3R3mpT48gyNseXO8fuVl+hl+LR95KtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797220;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vvx99gibS2iLxy0RTvnmq5w030zjDMQYaj1R/S1/IEE=;
	b=vzCVzEHBizXAhMnUrlIxKr43YAqQINZpZGzlLhbLSu3yYd9aAp8YCh/MsYM057pJRkNG
	 4wlZbDYEIjPpRnxMYto92j9DRC1NGQWsdtPA3TekaDqmEPplYKCCShPGHVASX8LExhQpD
	 wQI+2GYk6aiyNvUn7fjeWKqTlc0QjxShMjIOv8eyjSwZ89cCxkb6VoDLe7biPmCkrqXMl
	 WSG9en54PZZM6NTslvozkuP1fISB+qV98qjwdyN3G0salZvTvalMXWIa0u0Igl0DQ4EVK
	 lmu0PDYrZn8VSolc3EtWjnnik5AmjfWxr3AXlcrYv6MbGAVwQKztbU45sdoHCo0EaPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ijf1kJIU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3EE606A689
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 09:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ijf1kJIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A031F000C4;
	Fri,  1 Jan 2027 09:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797220;
	bh=vvx99gibS2iLxy0RTvnmq5w030zjDMQYaj1R/S1/IEE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ijf1kJIUbychNeBh0PkFoABeCQhkYAUQ+JnWahPBJbPW4lrme2uXiwvu6nEfbhG6c
	 Ynp6bMOr5UjjVrFWk6G4EZYVMHlaYcIsuhGof+5yOmEjMSc2B5b8ITkSAkTCirdUJp
	 KMGGqnqFt57OKYIVk87TFrcsKSxElZqGXPamV4opbMHXZXVfqmoVv5brLGryJ13ogG
	 BM28+6axkLCCbeAsOLW3DY3PLnZ5Vmorn+RFJvaw/ImExQOtSCluzYNMqrTiFw2yUT
	 CdxfbFRK6ARdlPV30C+TDPSGnn5jfnK7W6EW2x9529FTVKP8J7AHPYIyvDk1sINjVM
	 BcI3fwNUVBHTA==
Subject: Re: [PATCH net v5 2/4] bnxt_en: Stop DMA if a ring free times out in
 queue stop
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Fri, 01 Jan 2027 09:53:39 +0000
Message-ID: <179879721930.2435140.949775676700239578@kernel.org>
In-Reply-To: <20261229095315.2367916-3-pavan.chebbi@broadcom.com>
References: <20261229095315.2367916-3-pavan.chebbi@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 2 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] After bnxt_queue_stop() stops DMA it returns 0, so
  netdev_rx_queue_reconfig() attempts to start the new queue and then…
- [Medium] bnxt_en: bnxt_fw_reset_task() re-enables DMA when
  BNXT_STATE_DMA_STOPPED

Pre-existing issues:
- [High] The new DMA-stop fallback in bnxt_queue_stop() and
  bnxt_tx_queue_stop() does nothing when BNXT_STATE_FW_FATAL_COND or…
- [High] bnxt_queue_stop() and bnxt_tx_queue_stop() stop DMA only when a
  ring free returns exactly -EBUSY.
- [Medium] This problem wasn't introduced by this patch, but
  bnxt_queue_stop() frees the RX and AGG rings with close_path=false.
- [Medium] This problem wasn't introduced by this patch, but at this
  revision bnxt_queue_stop() cancels the DIM work while NAPI is still…
- [Medium] This problem wasn't introduced by this patch, but at this
  revision bnxt_queue_stop() ignores the results of…

--

bnxt_en: Stop DMA if a ring free times out in queue stop

This commit checks the results of the RX, AGG and TPH TX ring frees in the
queue stop path. If a free returns -EBUSY, it calls bnxt_stop_dma() before the
ring memory and buffers are released. Queue stop still returns 0 so that the
core attempts to restart the queue.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index f4d81e1c7c27d..1dcf3c75b0672 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -12002,7 +12002,8 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
>  		if (!bp->tph_mode)
>  			continue;
>  
> -		bnxt_hwrm_tx_ring_free(bp, txr, true);
> +		if (bnxt_hwrm_tx_ring_free(bp, txr, true) == -EBUSY)
> +			bnxt_stop_dma(bp);
>  	}
>  }
>  
> @@ -17034,7 +17035,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	struct bnxt_cp_ring_info *cpr;
>  	struct bnxt_vnic_info *vnic;
>  	struct bnxt_napi *bnapi;
> -	int i;
> +	int i, stuck = 0;
>  
>  	for (i = 0; i < bp->nr_vnics; i++) {
>  		vnic = &bp->vnic_info[i];

[Severity: Medium]
This is a pre-existing issue that was not introduced by this patch, but can a
failed MRU clamp go unnoticed here?

bnxt_queue_stop() in drivers/net/ethernet/broadcom/bnxt/bnxt.c drops both
results:

	bnxt_set_vnic_mru_p5(bp, vnic, 0, idx);
    ...
	bnxt_set_rss_ctx_vnic_mru(bp, 0, idx);

If either call fails, firmware may keep steering traffic to a ring that is
then freed, and this function neither logs the failure nor schedules a
recovery.

This appears to be addressed later in the series by "bnxt_en: Propagate MRU
update errors in queue stop and start", which checks the result, logs the
failure and schedules a reset.

> @@ -17048,8 +17049,12 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	bnapi = rxr->bnapi;
>  	cpr = &bnapi->cp_ring;
>  	cancel_work_sync(&cpr->dim.work);

[Severity: Medium]
This is a pre-existing issue that was not introduced by this patch, but can
the DIM work be scheduled again after this cancel in bnxt_queue_stop()?

NAPI is still enabled at this point, and there is no second cancel after
napi_disable_locked().

bnxt_set_vnic_mru_p5() leaves the MRU of VNIC 0 unchanged when the queue is
not in its RSS table:

	if (!bnxt_vnic_has_rx_ring(bp, vnic, rxr_id))
		return 0;

bnxt_vnic_is_active() only looks at VNIC 0, so bnxt_poll_p5() can still call
net_dim() for the queue being stopped.

Could bnxt_dim_work() then send a coalescing command while the completion ring
is being freed or reallocated?

This appears to be addressed later in the series. "bnxt_en: Propagate MRU
update errors in queue stop and start" adds a second cancel_work_sync() after
napi_disable_locked(), and "bnxt_en: Restart DIM after cancelling its work"
resets the DIM state.

> -	bnxt_hwrm_rx_ring_free(bp, rxr, false);
> -	bnxt_hwrm_rx_agg_ring_free(bp, rxr, false);
> +	if (bnxt_hwrm_rx_ring_free(bp, rxr, false) == -EBUSY)
> +		stuck++;
> +	if (bnxt_hwrm_rx_agg_ring_free(bp, rxr, false) == -EBUSY)
> +		stuck++;

[Severity: High]
This is a pre-existing issue that was not introduced by this patch, but do
these checks miss other errors that leave the ring allocated in firmware?

hwrm_ring_free_send_msg() can return -ENOMEM before HWRM_RING_FREE reaches the
firmware, either from hwrm_req_init() or from the token allocation in
__hwrm_send() in drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c:

	token = __hwrm_acquire_token(bp, dst);
	if (!token) {
		rc = -ENOMEM;
		goto exit;
	}

A firmware refusal is mapped to -EAGAIN in __hwrm_to_stderr():

	case HWRM_ERR_CODE_HOT_RESET_PROGRESS:
	case HWRM_ERR_CODE_BUSY:
		return -EAGAIN;

In these cases stuck stays 0 and DMA stays enabled. bnxt_hwrm_rx_ring_free()
and the AGG and TX helpers also set fw_ring_id to INVALID_HW_RING_ID
regardless of the result, so the free is not retried.

bnxt_queue_stop() then returns 0, and bnxt_queue_mem_free() releases the
RX/AGG ring memory and buffers.

The == -EBUSY check in bnxt_tx_queue_stop() has the same gap. With TPH,
bnxt_queue_stop() goes on to unmap the TX buffers through
bnxt_free_one_tx_ring_skbs().

Can the hardware ring still access that memory after it has been released?

[Severity: Medium]
This isn't a bug introduced by this patch, but is a successful RX/AGG ring
free enough to know that the last DMA has landed?

bnxt_queue_stop() passes close_path=false for both rings, so
bnxt_hwrm_rx_ring_free() and bnxt_hwrm_rx_agg_ring_free() do not request a
completion:

	close_path ? cmpl_ring_id :
	INVALID_HW_RING_ID);

__hwrm_send() then only polls the response buffer. A comment later in
bnxt_queue_stop() relies on the completion instead:

	/* Disable NAPI now after freeing the rings because HWRM_RING_FREE
	 * completion is handled in NAPI to guarantee no more DMA on that ring
	 * after seeing the completion.
	 */

Only the TX free in bnxt_tx_queue_stop() requests that completion.

The MRU is clamped to 0 and synchronize_net() runs before the frees, so
whether any DMA can still be in flight depends on device behaviour that isn't
visible in the source. Could this be clarified?

> +	if (stuck)
> +		bnxt_stop_dma(bp);

[Severity: Medium]
Can bnxt_fw_reset_task() turn bus mastering back on after this?

The existing callers of bnxt_stop_dma() run with BNXT_STATE_OPEN clear,
which keeps the firmware reset path from starting. The new calls here
and in bnxt_tx_queue_stop() run with BNXT_STATE_OPEN still set and
bp->timer still active, and the ring free has just timed out, so the
health check may well be about to declare the firmware dead:

bnxt_queue_stop()
  bnxt_stop_dma()
    sets BNXT_STATE_DMA_STOPPED, calls pci_clear_master()

bnxt_fw_health_check()
  queues BNXT_FW_EXCEPTION_SP_EVENT

bnxt_sp_task()
  bnxt_devlink_health_fw_report()
    bnxt_fw_exception()
      <waits for netdev_rx_queue_reconfig() to drop the netdev lock>
      bnxt_force_fw_reset()
        sees BNXT_STATE_OPEN, closes the NIC and schedules
        bnxt_fw_reset_task()

If this gets in before a reset from the failed queue restart has closed
the NIC, bnxt_fw_reset_task() reaches BNXT_FW_RESET_STATE_ENABLE_DEV and
does this without looking at BNXT_STATE_DMA_STOPPED:

	pci_set_master(bp->pdev);

A non-primary function skips bnxt_reset_all(), and on the primary it can
fail, so the stuck rings may still be live in hardware at that point.
Their memory was already freed, or unmapped in the TPH TX case, so the
device could then corrupt memory or trigger IOMMU faults.

bnxt_fw_reset_abort() doesn't call pci_clear_master() either, so bus
mastering stays enabled if bnxt_hwrm_poll() times out or if bnxt_open()
fails because DMA was stopped. That also doesn't match the commit
message, which says the device stays unusable until the driver is
rebound.

Should bnxt_fw_reset_task() skip pci_set_master() when
BNXT_STATE_DMA_STOPPED is set, or should the firmware reset not be
started at all in that state? Is there a case where a completed firmware
reset is meant to make the device usable again here?

[Severity: High]
This is a pre-existing issue that was not introduced by this patch, but can
bnxt_stop_dma() return here without stopping DMA?

It returns before pci_clear_master() if either of these bits is set:

	if (test_bit(BNXT_STATE_IN_FW_RESET, &bp->state) ||
	    test_bit(BNXT_STATE_FW_FATAL_COND, &bp->state))
		return;

This assumes the reset or fatal error path deals with the device. In queue
stop that may not have happened yet, because the path that disables the device
needs the netdev instance lock. netdev_rx_queue_reconfig() in
net/core/netdev_rx_queue.c runs with that lock held until after
ndo_queue_mem_free().

For example, if a fatal event arrives while the ring free is pending:

netdev_rx_queue_reconfig()
  bnxt_queue_stop()
    bnxt_hwrm_rx_ring_free()
      __hwrm_send()
        <bnxt_async_event_process() or bnxt_fw_exception() sets
         BNXT_STATE_FW_FATAL_COND>
        sees the bit and returns -EBUSY
    bnxt_stop_dma()
      sees the same bit and returns early
  ndo_queue_mem_free()

If BNXT_STATE_FW_FATAL_COND was already set before the ring free, the -EBUSY
checks don't fire at all, because hwrm_ring_free_send_msg() has:

	if (BNXT_NO_FW_ACCESS(bp))
		return 0;

The BNXT_STATE_IN_FW_RESET case looks reachable while bnxt_fw_reset() is in
BNXT_FW_RESET_STATE_POLL_VF. The locks are dropped there with the NIC still
open, and bnxt_fw_reset_task() can later abandon the reset if the polling
times out.

The bnxt_stop_dma() call in bnxt_tx_queue_stop() is affected in the same way,
and with TPH the TX buffers are unmapped shortly afterwards.

Can the device still DMA to or from the RX, AGG or TX memory after it has been
freed or unmapped in these cases?

[Severity: Medium]
Does stopping DMA here and still returning 0 always lead to the WARN in
netdev_rx_queue_reconfig()?

bnxt_stop_dma() sets BNXT_STATE_DMA_STOPPED, which is part of
BNXT_NO_FW_ACCESS(), so this step in bnxt_queue_start() fails for both the new
queue and the old one:

	rc = bnxt_hwrm_rx_ring_alloc(bp, rxr);
	if (rc)
		goto err_reset;

The core then reaches:

	if (qops->ndo_queue_start(dev, qcfg_old, old_mem, rxq_idx)) {
		WARN(1,
		     "Failed to restart old queue in error path. RX queue %d may be unhealthy.",
		     rxq_idx);

The commit message explains why queue stop returns 0 and says that the device
stays unusable until the driver is rebound, so this may well be intended.

Could the commit message also mention the WARN, given that it would panic a
system running with panic_on_warn?

>  	page_pool_disable_direct_recycling(rxr->page_pool);
>  	if (bnxt_separate_head_pool(rxr))
>  		page_pool_disable_direct_recycling(rxr->head_pool);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229095315.2367916-1-pavan.chebbi%40broadcom.com
