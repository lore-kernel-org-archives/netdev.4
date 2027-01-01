Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797221;
	b=eOWQmdQQZAqJ8/iIZeZ+egpnP21z+CnMAixdJ9TbIUBpuwBO02JeHhOzh2K6lnm7anCo
	 fLJ59KvrMEz5ZN8eih88MkECuQN8L16OgvPuubTKkCjDEiB1fLd+Jkt4PD6qhBQZcvMBa
	 Lo1GePDrRf+PAUww75M+L7tyWr0Md3mZvkfF/Lcm5gIvndmfrvY7V5262r76AE/lxG0bZ
	 BTBfP3efuQo+HyoLWAAYbH43dNu0wlfGYag1fXUREhhxXGyva0RyHx1Y+Pugbi7pu60Kr
	 n3X/9hW0yER8+cof58w7KDunrH0HzOPacJkUQYhMJsAnM7hyeVEXD42muRZ16aQWbkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797221;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iLjYczrF0nwuz5Fwk0GiDOhP5PCLNMLhKm23adG0/AA=;
	b=abh9Eg7vYznOeldAXrzbnU0fe5nGz1G5wHEkKjcHSOdFjpj42BYYYkDaeSqFfw2Z82jR
	 +pkKJLpVEaJs1b5/nO3DEUd6x7xGOTPH4AY6hBoAEHwrS2xtjRNWnfwNGEKJHfCra1qAn
	 XbVgD325lHktzzwUAlW5JIk77lWrx6j5CG0DeAxZRJSJUi7SwUBAgrwSxdRdmoKHnjqQ3
	 xk8j73Kv6azBHxrX1StFhsQV9ZCiZbhPAB17bIOyLi4DsMpR9T54zr4QYRIoDtome5tzn
	 2tiefgqFslKabE7OR82Vx4ON/pJq8d9/fjhUPm9CaKCdTUXjKJBbZ9KqKYWktlMgW8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2kjYKIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59EC606A686
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 09:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2kjYKIl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA58D1F000CA;
	Fri,  1 Jan 2027 09:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797221;
	bh=iLjYczrF0nwuz5Fwk0GiDOhP5PCLNMLhKm23adG0/AA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I2kjYKIleTE2tlTb6759iVPYra16zcf37GFcDEa0/Co+9WQCRg8fj2e7ANPd+Kytg
	 YMCQkOd2HisaL1x0U8mF1YQ01bmR6JL9xPuBcwrWZKVr6u/+BBWFIYmZggrb47g3RP
	 /lZ5OaHlRHTxSmA/7KZFpBsN4eA7xrqIi6g2GjaZNIidsC0niMWv9Y29Y6dBY4N62b
	 yVOg1b6zdO1C4Ji8wGtZ/lk2c1g6hJOFp7l6QhMrmiyit2SFIC5jJsm6b34FDjhosx
	 pA1BrJnzQbh5dVFTZkkt0PH078CDZRJbkorpW9rXvP/W5onS08T/qKhLtPlZLqcYH3
	 cX4hrY5kb3sUg==
Subject: Re: [PATCH net v5 3/4] bnxt_en: Propagate MRU update errors in queue
 stop and start
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Fri, 01 Jan 2027 09:53:40 +0000
Message-ID: <179879722039.2435140.12797444048998810455@kernel.org>
In-Reply-To: <20261229095315.2367916-4-pavan.chebbi@broadcom.com>
References: <20261229095315.2367916-4-pavan.chebbi@broadcom.com>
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

Critical: 0 · High: 4 (1) · Medium: 2 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] When the clamp fails because BNXT_STATE_FW_FATAL_COND is set,
  bnxt_queue_stop() releases the queue without anything having stopped…
- [Low] The two error messages added to bnxt_set_vnic_mru_p5() print
  vnic->vnic_id.

Unanswered issues:
- [High] A failed clamp always queues BNXT_RESET_TASK_SP_EVENT, even when
  it failed because BNXT_STATE_FW_FATAL_COND is set and firmware…

Confirmed issues, not fixed yet:
- [Medium] At this commit, the second cancel_work_sync(&cpr->dim.work) in
  bnxt_queue_stop() can drop a DIM work item that is still pending, and…

Disputed issues:
- [High] A failed MRU restore while a memory provider is being removed
  can bring the provider-backed queue back to life just before its…
- [High] When the MRU clamp fails, bnxt_queue_stop() releases the queue
  anyway and relies on HWRM_RING_FREE to stop the hardware from posting…
- [Medium] The second cancel_work_sync() in bnxt_queue_stop() does not
  fully stop DIM work from being queued after queue stop.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but DIM work can
  outlive the bnxt_napi memory it is embedded in on the firmware-fatal…
- [Low] This problem wasn't introduced by this patch, but
  bnxt_vnic_is_active() still reads vnic->fw_vnic_id with a plain load…

--

bnxt_en: Propagate MRU update errors in queue stop and start

This commit makes bnxt_set_vnic_mru_p5() return VNIC_UPDATE errors and
restore the cached MRU when an update fails. Queue stop now logs a failed
clamp, schedules a reset and still releases the queue, while queue start
unwinds on a failed restore. It also cancels the DIM work a second time once
NAPI is disabled, and annotates the lockless accesses to the cached MRU.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 1dcf3c75b0672..b3cbeb3080062 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -3134,7 +3134,8 @@ static bool bnxt_vnic_is_active(struct bnxt *bp)
>  {
>  	struct bnxt_vnic_info *vnic = &bp->vnic_info[0];
>  
> -	return vnic->fw_vnic_id != INVALID_HW_RING_ID && vnic->mru > 0;
> +	return vnic->fw_vnic_id != INVALID_HW_RING_ID &&
> +	       READ_ONCE(vnic->mru) > 0;

[Severity: Low]
This isn't a bug introduced by this patch, but should the fw_vnic_id load in
bnxt_vnic_is_active() be annotated as well?

It is read here from NAPI without a lock. During close,
bnxt_hwrm_vnic_free_one() in bnxt.c writes it with a plain store before
__bnxt_close_nic() disables NAPI:

	vnic->fw_vnic_id = INVALID_HW_RING_ID;

Would READ_ONCE() here and WRITE_ONCE() on that store complete the
annotation?

>  }
>  
>  static irqreturn_t bnxt_msix(int irq, void *dev_instance)

[ ... ]

> @@ -11284,22 +11287,36 @@ static int bnxt_set_vnic_mru_p5(struct bnxt *bp, struct bnxt_vnic_info *vnic,
>  		}
>  		if (rxr_id == vnic->default_rx_ring) {
>  			rc = bnxt_hwrm_vnic_cfg(bp, vnic);
> -			if (rc)
> -				return rc;
> +			if (rc) {
> +				netdev_err(bp->dev, "hwrm vnic %u cfg failure rc: %d\n",
> +					   vnic->vnic_id, rc);
> +				goto err_mru;
> +			}
>  		}
>  	}
> -	vnic->mru = mru;
> -	bnxt_hwrm_vnic_update(bp, vnic,
> -			      VNIC_UPDATE_REQ_ENABLES_MRU_VALID);
> +	WRITE_ONCE(vnic->mru, mru);
> +	rc = bnxt_hwrm_vnic_update(bp, vnic, VNIC_UPDATE_REQ_ENABLES_MRU_VALID);
> +	if (!rc)
> +		return 0;
>  
> -	return 0;
> +	netdev_err(bp->dev, "hwrm vnic %u set mru failure rc: %d\n",
> +		   vnic->vnic_id, rc);

[Severity: Low]
Can the two new messages in bnxt_set_vnic_mru_p5() identify the VNIC when it
belongs to an ethtool RSS context?

bnxt_create_rxfh_context() in bnxt_ethtool.c gives every such VNIC the same
software ID:

	vnic->vnic_id = BNXT_VNIC_ID_INVALID;

That value is 0xffffffff, so a failed VNIC_CFG or VNIC_UPDATE on any RSS
context is logged as "hwrm vnic 4294967295 ...".

Would vnic->fw_vnic_id or the RSS context index be a better value to print?

> +err_mru:
> +	WRITE_ONCE(vnic->mru, old_mru);
> +	return rc;
>  }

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

[Severity: High]
Can returning a VNIC_UPDATE error from bnxt_queue_start() bring a
provider-backed queue back to life while its memory provider is being
removed?

The teardown path is:

io_close_queue()
  netif_mp_close_rxq()
    __netif_mp_close_rxq()
      memset(&rxq->mp_params, 0, sizeof(rxq->mp_params));
      netdev_rx_queue_reconfig()
        ndo_queue_stop(old_mem)     succeeds
        ndo_queue_start(new_mem)    VNIC_UPDATE fails, now returned
        ndo_queue_start(old_mem)    succeeds
  io_zcrx_unmap_areas()

The restart of old_mem takes the saved_queue path in bnxt_queue_start(). It
calls bnxt_clear_one_rx_ring() and bnxt_alloc_one_rx_ring(), which refill the
ring from a page pool that still belongs to the provider.

io_close_queue() in io_uring/zcrx.c ignores the result of
netif_mp_close_rxq() and unmaps the areas right after:

	if (ifq->if_rxq != -1)
		netif_mp_close_rxq(netdev, ifq->if_rxq, &p);

	scoped_guard(mutex, &ifq->pp_lock)
		io_zcrx_unmap_areas(ifq);

If the first VNIC_UPDATE failure is transient (-ENOMEM or -EAGAIN, for
example) and the second start works, is the hardware ring then live on
buffers whose DMA mapping is gone? If the clamp in the unwind also succeeds,
no reset is scheduled to repair this.

Before this patch the VNIC_UPDATE error was discarded, so the replacement
queue with its ordinary page pool stayed in place. The commit message covers
buffers being unmapped after ndo_queue_stop(), but not this rollback.

>  	if (!rc) {
>  		bnxt_enable_rx_page_pool(rxr);
>  		return 0;
> @@ -17033,17 +17040,21 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)

[ ... ]

> +	rc = bnxt_set_queue_vnics_mru(bp, 0, idx);
> +	if (rc) {
> +		/* Release the queue even so. A caller that is tearing down a
> +		 * memory provider unmaps its buffers as soon as this returns,
> +		 * so the ring must stop posting them. Firmware may still steer
> +		 * to the released ring, which the reset tries to recover.
> +		 */

[Severity: High]
Is the ring guaranteed to have stopped posting buffers when the ring free
fails with something other than -EBUSY?

After a failed clamp, bnxt_queue_stop() relies on the ring free, but only
-EBUSY leads to bnxt_stop_dma():

	if (bnxt_hwrm_rx_ring_free(bp, rxr, false) == -EBUSY)
		stuck++;
	if (bnxt_hwrm_rx_agg_ring_free(bp, rxr, false) == -EBUSY)
		stuck++;
	if (stuck)
		bnxt_stop_dma(bp);

Other errors can also mean the ring was not freed. In bnxt_hwrm.c,
hwrm_req_init() and __hwrm_send() can return -ENOMEM before anything reaches
firmware, and BUSY or HOT_RESET_PROGRESS replies are mapped to -EAGAIN.

In those cases bnxt_queue_stop() still returns 0. bnxt_hwrm_rx_ring_free()
and bnxt_hwrm_rx_agg_ring_free() have also already dropped the ring ID, so
the ring cannot be freed by ID later:

	ring->fw_ring_id = INVALID_HW_RING_ID;

If memory pressure or busy firmware fails both the clamp and a ring free, can
the core free the ring memory and page pools while the hardware ring is live
and its VNICs are unclamped? The scheduled reset needs the netdev instance
lock held by the caller, so it cannot run before that happens.

The -EBUSY test itself comes from an earlier commit, "bnxt_en: Stop DMA if a
ring free times out in queue stop", but the release-anyway policy added here
depends on it.

[Severity: High]
What stops DMA in bnxt_queue_stop() when the clamp fails because
BNXT_STATE_FW_FATAL_COND is set?

In that state hwrm_ring_free_send_msg() reports success without sending
RING_FREE:

	if (BNXT_NO_FW_ACCESS(bp))
		return 0;

Both ring frees then return 0, stuck stays 0 and bnxt_stop_dma() is not
called.

If the bit is set while a RING_FREE is being polled, the free does return
-EBUSY, but bnxt_stop_dma() returns early:

	/* A firmware reset resets the device, and the fatal error path
	 * already disables it.
	 */
	if (test_bit(BNXT_STATE_IN_FW_RESET, &bp->state) ||
	    test_bit(BNXT_STATE_FW_FATAL_COND, &bp->state))
		return;

The fatal path disables the device in bnxt_fw_reset_close() ->
bnxt_fw_fatal_close(). That needs the instance lock held by the queue stop
caller, so it has not run yet.

Can the hardware rings still be active when the core frees the ring memory
and a memory provider unmaps its buffers?

> +		netdev_err(bp->dev, "queue %d: MRU clamp failed rc: %d, releasing anyway and scheduling reset\n",
> +			   idx, rc);
> +		bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT);

[Severity: High]
Could this reset event in bnxt_queue_stop() prevent firmware recovery when
the clamp failed because BNXT_STATE_FW_FATAL_COND is set and
BNXT_FW_RESET_NOTIFY_SP_EVENT is already pending?

bnxt_sp_task() handles the ordinary reset first:

	if (test_and_clear_bit(BNXT_RESET_TASK_SP_EVENT, &bp->sp_event))
		bnxt_reset(bp, false);
	...
	if (test_and_clear_bit(BNXT_FW_RESET_NOTIFY_SP_EVENT, &bp->sp_event)) {

If the reset bit is set before bnxt_sp_task() reaches that first check:

bnxt_reset()
  bnxt_close_nic()    frees memory without the pci_disable_device() that
                      bnxt_fw_fatal_close() does first
  bnxt_open_nic()     fails, as HWRM commands other than FUNC_RESET and
                      VER_GET return -EBUSY
    netif_close()

BNXT_STATE_OPEN is then clear, so the pending bnxt_fw_reset() does nothing:

	if (test_bit(BNXT_STATE_OPEN, &bp->state) &&
	    !test_bit(BNXT_STATE_IN_FW_RESET, &bp->state)) {

Does the NIC then stay down with its recovery skipped? Would it help to skip
the ordinary reset here when BNXT_NO_FW_ACCESS() is true?

>  	}
> -	bnxt_set_rss_ctx_vnic_mru(bp, 0, idx);
> -	/* Make sure NAPI sees that the VNIC is disabled */
> +	/* Make sure NAPI sees the MRU set above */
>  	synchronize_net();
>  	rxr = &bp->rx_ring[idx];
>  	bnapi = rxr->bnapi;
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
Does this second cancel in bnxt_queue_stop() leave DIM frozen on the ring if
it drops work that is still pending?

net_dim() in lib/dim/net_dim.c sets the state before scheduling the work, and
does nothing on later calls while in that state:

	dim->state = DIM_APPLY_NEW_PROFILE;

At this commit only bnxt_dim_work() in bnxt_dim.c restores
DIM_START_MEASURE, and it never runs if the pending work is cancelled here.
Adaptive RX coalescing would then stay stuck after the queue restarts.

This is resolved later in the series by "bnxt_en: Restart DIM after
cancelling its work", which sets dim.state = DIM_START_MEASURE after this
cancel and also in bnxt_cancel_dim(). Could that reset be folded into this
patch?

[Severity: Medium]
Can the DIM work still be scheduled after this final cancel in
bnxt_queue_stop()?

bnxt_poll_p5() completes NAPI before it reaches net_dim():

		if (napi_complete_done(napi, work_done))
			BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
					  cpr->cp_raw_cons);
		goto poll_done;
	...
poll_done:
	...
	net_dim(&cpr->dim, &dim_sample);

napi_disable_locked() in net/core/dev.c waits for the SCHED and NPSVC bits,
not for the poll function to return. If the first VNIC stays active, this
order looks possible:

CPU0                                  CPU1
bnxt_poll_p5()
  napi_complete_done()
                                      bnxt_queue_stop()
                                        napi_disable_locked()
                                        cancel_work_sync()
  net_dim()
    schedule_work()

In TPH mode bnxt_queue_stop() goes on to free the RX completion ring, so the
late bnxt_dim_work() would send a coalescing command with a stale or invalid
ring ID.

Would a synchronize_net() between napi_disable_locked() and this cancel close
the window?

[Severity: High]
This is a pre-existing issue, but can DIM work also outlive the bnxt_napi
memory it is embedded in on the firmware-fatal and PCI-frozen close paths?

bnxt_fw_fatal_close() in bnxt.c calls bnxt_disable_napi(), which sets
BNXT_STATE_NAPI_DISABLED without cancelling dim.work. The later cancel is
then skipped in bnxt_cancel_dim():

	if (!bp->bnapi || test_bit(BNXT_STATE_NAPI_DISABLED, &bp->state))
		return;

The sequence would be:

bnxt_fw_reset_close() or bnxt_io_error_detected()
  bnxt_fw_fatal_close()
    bnxt_disable_napi()
  __bnxt_close_nic(bp, true, ...)
    bnxt_cancel_dim()         returns early
    bnxt_free_mem(bp, true)
      kfree(bp->bnapi)

If net_dim() scheduled the work before NAPI was disabled and it is still
pending or running, would bnxt_dim_work() read freed memory and then write to
it here?

	dim->state = DIM_START_MEASURE;

The last patch in the series edits bnxt_cancel_dim() but keeps the early
return, so this looks unchanged at the end of the series.

>  
>  	if (bp->tph_mode) {
>  		/* With the NAPI disabled, nothing else uses the TX rings

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229095315.2367916-1-pavan.chebbi%40broadcom.com
