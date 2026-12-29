Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524273;
	b=cF8mKnQvHfXusHiBEgVE7LLoMamPZqijUhnvqk2asgZtld+BZADT7+lsHlPMqQsZ5sXt
	 OeF9iRrL22OaiFNZM0YyP3aomqtzK8/BbaFKozhtDBOtfVprSrgIuIN5xuMtutg9SbjPD
	 9KqNolwC+aokBhTEC7cgVILULBuLwXeZ3AqMP62UMMK1NrodRQNsfVsNSbntkEiW64clE
	 H4bRJHYKUAihkPEpd8cEKMdsIcEIyTbKpHq6XNGowlVcAtcxOYNjnG4LFWaIQ78gWL1Yq
	 Jgg3luU3olZ/ceSLinBaie7imeVF7VL0ZH9d7gdbf0RWphQcFdORPCGrYQ7YSndmTSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524273;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dxDHRRovs/uuUuBk5S15sdJH2sG6u4DmJAUDaCQ+AoA=;
	b=1buGlBbV4imEZ3d7CM5aQEAQ4qvIE6KcT+sYyA4eLrAgeQnYzXtl3dUSzCWGIyWCOM3H
	 oC2qlxTRIMmXmNZ6WgjX8gRZAQ1FIYXKWOUPBYM1IxiuwJWLR/aBYWFi3/1Ui6BNUnwfq
	 Bki3WoXM/sy80DfMUzufbV3qLngZhopqAJGotz9X+JJhXVR4oA3kSpa5hQAVQJMgZWqBB
	 cNNeTpNUFMmoXcc/28gxH1as10neSFyfvqBJAMb7e3PztgZBTVXyqhSjfuaLE8Rjd34v6
	 JuUQ9NtryffjY8yi1xCAF6tTSx5rQepiAwqYCZNmKB6u6jFBMD8RmywaxSLXwh1NsRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkOg9oFN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10C3606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 06:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkOg9oFN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB3D1F000D9;
	Tue, 29 Dec 2026 06:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798524273;
	bh=dxDHRRovs/uuUuBk5S15sdJH2sG6u4DmJAUDaCQ+AoA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WkOg9oFN9qTlmPaH0ooFjQNQw12v5zxLKGURVSzKFmlwRUNCDLF10CSi79rHa3WYg
	 3lgm4zZA+YIqLL/m9PZb5jndelw4KDuNLhu99uFeN5rxvGsr+pXhmm2J/TKQD+Pxwe
	 SiPlq8d0CqCE9DV07dp7fS13GgFtMmAY+P7xEhTWhjLOdiPdqeMGDACldB9y9NT+ZY
	 /Z4yMQnpO3BEHK1p3W1wCLkfk20m+lChfzfNPsvB3IDLty5l0zdhQ7AbIr3CLhdoTb
	 NBtgOov+bWnwXBjhYIizpnbDVVIAzygmzFGG+P6AO99eqFyhOkkD19jM7wvhx6NGr3
	 WJf4+XQOPRFJg==
Subject: Re: [PATCH net v4 1/4] bnxt_en: Stop DMA if a ring free times out in
 queue stop
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Tue, 29 Dec 2026 06:04:32 +0000
Message-ID: <179852427233.2435140.18349612548017427030@kernel.org>
In-Reply-To: <20261225054647.2304552-2-pavan.chebbi@broadcom.com>
References: <20261225054647.2304552-2-pavan.chebbi@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 4 · Medium: 0 (1) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] At the target commit only: after bnxt_queue_stop() stops DMA it
  still returns 0, so netdev_rx_queue_reconfig() calls…
- [High] The new checks in bnxt_queue_stop() and bnxt_tx_queue_stop() act
  only on -EBUSY.
- [High] At the target commit only: once DMA is stopped,
  bnxt_queue_start() always reaches err_reset and calls netif_close()…
- [Low] Two statements in the commit message do not match the code being
  patched.

Confirmed issues, not fixed yet:
- [High] The DMA stop added to bnxt_queue_stop() and bnxt_tx_queue_stop()
  does nothing when a firmware fatal condition or a pending firmware…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  bnxt_resume() calls pci_set_master() without checking…
- [Low] This problem wasn't introduced by this patch, but the comment in
  bnxt_queue_stop() says NAPI is disabled after freeing the rings…

--

bnxt_en: Stop DMA if a ring free times out in queue stop

This patch makes bnxt_queue_stop() and bnxt_tx_queue_stop() check the result
of the RX, AGG and TX ring frees. If a free returns -EBUSY, bnxt_stop_dma() is
called before the ring memory and buffers are released. Queue stop still
returns 0, and the device stays unusable until the driver is rebound.

> bnxt_queue_stop() frees the RX and AGG rings, and with TPH the TX ring,
> but ignores the result. When HWRM_RING_FREE gets no response, the
> helpers return -EBUSY and the firmware may still own the ring. The core
> then releases the queue's ring memory and buffers, and with TPH
> bnxt_tx_queue_stop() unmaps the TX buffers right away.
>
> Stop DMA in that case before the memory is released, as
> bnxt_hwrm_ring_free() does on close.

[Severity: Low]
This isn't a bug in the code, but do these two statements match the tree the
patch applies to?

bnxt_tx_queue_stop() no longer unmaps anything. Commit 6a892330932e
("bnxt_en: Return XDP_TX fragments when freeing a TX ring") moved
bnxt_free_one_tx_ring_skbs() into bnxt_queue_stop(), after
napi_disable_locked().

bnxt_hwrm_ring_free() does not stop DMA either. It counts the stuck rings and
returns -EIO, and DMA is stopped further up, for example in
__bnxt_close_nic():

	if (bnxt_shutdown_nic(bp, irq_re_init))
		bnxt_stop_dma(bp);

Could the message be updated to describe where the unmap and the DMA stop
actually happen?

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index eea7a0f892b1a..e0a6fc5cf5e0c 100644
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

[ ... ]

> @@ -16996,8 +16997,12 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	bnapi = rxr->bnapi;
>  	cpr = &bnapi->cp_ring;
>  	cancel_work_sync(&cpr->dim.work);
> -	bnxt_hwrm_rx_ring_free(bp, rxr, false);
> -	bnxt_hwrm_rx_agg_ring_free(bp, rxr, false);
> +	if (bnxt_hwrm_rx_ring_free(bp, rxr, false) == -EBUSY)
> +		stuck++;
> +	if (bnxt_hwrm_rx_agg_ring_free(bp, rxr, false) == -EBUSY)
> +		stuck++;

[Severity: High]
What happens when one of these ring frees fails with something other than
-EBUSY? The same question applies to the TX ring free in
bnxt_tx_queue_stop().

In some cases the request is never sent, so the hardware ring is still
active. hwrm_ring_free_send_msg() in bnxt.c returns the hwrm_req_init()
error directly, which is -ENOMEM if the request allocation fails:

	rc = hwrm_req_init(bp, req, HWRM_RING_FREE);
	if (rc)
		goto exit;

__hwrm_send() in bnxt_hwrm.c also returns -ENOMEM before submitting the
request if __hwrm_acquire_token() fails.

In other cases the firmware answers but refuses. __hwrm_to_stderr() maps
HWRM_ERR_CODE_BUSY and HWRM_ERR_CODE_HOT_RESET_PROGRESS to -EAGAIN, and
unknown errors to -EIO.

For all of these, bnxt_stop_dma() is not called and bnxt_queue_stop() returns
0. The ring free helpers also set fw_ring_id to INVALID_HW_RING_ID whatever
the result, so nothing retries the free later.

Can the device then still access the descriptor memory and buffers after
bnxt_queue_stop() unmaps the TX buffers, or after the core calls
ndo_queue_mem_free()?

> +	if (stuck)
> +		bnxt_stop_dma(bp);

[Severity: High]
Can this leave bus mastering enabled if a firmware fatal condition or a
pending firmware reset overlaps the queue stop? The call in
bnxt_tx_queue_stop() looks to have the same gap.

bnxt_stop_dma() returns early in both states:

	if (test_bit(BNXT_STATE_IN_FW_RESET, &bp->state) ||
	    test_bit(BNXT_STATE_FW_FATAL_COND, &bp->state))
		return;

This assumes the device has already been disabled. However,
bnxt_async_event_process() and bnxt_fw_exception() set
BNXT_STATE_FW_FATAL_COND without the netdev instance lock. The
pci_disable_device() call in bnxt_fw_fatal_close() needs that lock, which
queue stop is holding.

There seem to be three ways to get here.

If the fatal bit is set during the ring free, __hwrm_send() gives up with
-EBUSY because of the same bit that makes bnxt_stop_dma() return early:

	if (test_bit(BNXT_STATE_FW_FATAL_COND, &bp->state))
		goto exit;

If the fatal bit is set just before the ring free, hwrm_ring_free_send_msg()
reports success without sending anything, so the -EBUSY checks do not fire:

	if (BNXT_NO_FW_ACCESS(bp))
		return 0;

If BNXT_STATE_IN_FW_RESET is set while the reset waits in
BNXT_FW_RESET_STATE_POLL_VF, the device is still open and ring frees are
still sent. A ring free timeout then does not stop DMA. If the VFs never
unregister, bnxt_fw_reset_task() clears the bit and goes to ulp_start without
closing or resetting the device.

In each case bnxt_queue_stop() returns 0. Can the core then free the ring
memory and buffers while the device can still write to them?

[Severity: High]
With only this patch applied, does stopping DMA here and still returning 0
lead to a NULL pointer dereference in bnxt_queue_start()?

Once BNXT_STATE_DMA_STOPPED is set, BNXT_NO_FW_ACCESS() is true, so
bnxt_hwrm_rx_ring_alloc() always fails in the restart that follows:

netdev_rx_queue_reconfig()
  bnxt_queue_stop(old_mem)            stops DMA, returns 0
  bnxt_queue_start(new_mem)
    bnxt_hwrm_rx_ring_alloc()         fails
    netif_close()
      bnxt_free_mem()                 sets bp->rx_ring to NULL
  bnxt_queue_start(old_mem)
    rxr = &bp->rx_ring[idx]           NULL base
    rxr->rx_prod = clone->rx_prod     write through it

If execution got past that, ndo_queue_mem_free(new_mem) would also free page
pools and rings that the close had already freed.

This is resolved later in the series by "bnxt_en: Unwind queue start instead
of closing the device". Could that patch come before this one, so the problem
is not exposed at this commit during bisection?

[Severity: High]
On the same restart path, is netif_close() reached without RTNL at this
commit?

After DMA is stopped, bnxt_queue_start() always reaches err_reset and calls
netif_close(dev). __dev_close_many() in net/core/dev.c has an ASSERT_RTNL(),
but some callers hold only the netdev instance lock:

bnxt_tph_update()
  bnxt_lock_sp()                      instance lock only
  netdev_rx_queue_restart()
    bnxt_queue_start()
      netif_close()
        __dev_close_many()
          ASSERT_RTNL()

netdev_nl_bind_rx_doit() also reaches the queue restart without RTNL. Besides
the assertion splat, can the close then race with users that rely on RTNL?

This is also resolved later in the series by "bnxt_en: Unwind queue start
instead of closing the device", which removes the netif_close() call.

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can a
suspend/resume cycle turn DMA back on after bnxt_stop_dma() has run?

bnxt_resume() in bnxt.c does not check BNXT_STATE_DMA_STOPPED before enabling
bus mastering, and this happens before bnxt_hwrm_func_reset():

	rc = pci_enable_device(bp->pdev);
	...
	pci_set_master(bp->pdev);

If the device kept its ring state across suspend, a ring that the firmware
never freed could DMA into released memory in that window. Nothing in the
driver shows whether that state survives pci_disable_device() and the power
transition.

Should bnxt_resume() check BNXT_STATE_DMA_STOPPED before calling
pci_set_master()?

>  	page_pool_disable_direct_recycling(rxr->page_pool);
>  	if (bnxt_separate_head_pool(rxr))
>  		page_pool_disable_direct_recycling(rxr->head_pool);

[Severity: Low]
This isn't a bug introduced by this patch, but is the existing comment a
little further down in bnxt_queue_stop() accurate for all of the rings?

	/* Disable NAPI now after freeing the rings because HWRM_RING_FREE
	 * completion is handled in NAPI to guarantee no more DMA on that ring
	 * after seeing the completion.
	 */

That holds for the TX ring free, which passes close_path = true. The RX and
AGG ring frees pass false, so bnxt_hwrm_rx_ring_free() and
bnxt_hwrm_rx_agg_ring_free() use INVALID_HW_RING_ID as the completion ring,
and __hwrm_send() polls the response buffer instead.

Could the comment be limited to the TX ring?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225054647.2304552-1-pavan.chebbi%40broadcom.com
