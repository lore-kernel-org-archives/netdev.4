Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274349;
	b=09F/mHaL/do4EX54JBc2XSGoTzYtdOEjg9JHo15U3gk3tu8NlRZYNHBn7JAJLCmFe818
	 s+FLqKRAVPjahbdm2YWpNFERj3kEN1+9PZA6FWpJRcClmD1bDdNjvCaLbEnL5+IGDaCoA
	 hrb2Dy+eY2GlTdH+5t8DpkSwmEQPQeSGan5KqN+qsYpViaRNt8YX+MgJMNOr4hl7lQBqq
	 Lq7390sGDnAmbjkyXj/tlG/HIy/fMPi69gQ200LjUSpa0UT4wMaYYItezrciSjjGcwamf
	 NOQH3MfDn0tX94QDweJgtHNnwMwiwlWu4yfoV3EvZRukRkJE74QBZrXo8W9wJ3O3bbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274349;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iycxafx2JXbAfL5b+/wx/5Daqybhb2xf7j+lJBUcI0c=;
	b=f47wyqFou9HwQdUaf9nH9e/DIgWblev/G2QYF0HldLciFZImzZ1pT7n+XBxjVzgF7lbf
	 LUeHp7OHZpT0xw2PfO/Ym5AbSV1op85eUaL/ewHjMnASNsaqb0o4xas9SIcjqrgWVqfLb
	 eZpCCwy4Mn9zEvlzBBMV1HAAtG8mliHicw0bqP9aSgEk88ISVRbx3WdjEH68JoASmktYu
	 UuwAEA5SMjjZKe5Jn4y13fU7uB8EShy60wVIeRCaYP4GL30/NCxdT3pLO0cK8Df0U/WTW
	 ktVApGanDdjm/8HpWdTJa8AFFaKcJ0hkHwfQaBdIaeovairxabmplCAd3Qp4dYSi2kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmvyFIUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998D5606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 08:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmvyFIUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D482D1F000DA;
	Sat, 26 Dec 2026 08:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274349;
	bh=iycxafx2JXbAfL5b+/wx/5Daqybhb2xf7j+lJBUcI0c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LmvyFIUxrZFQAQOvxBuSiEVnOoO5woGncC69tMHVQKWdopn2vzxICgCrKf8iayHVQ
	 hvkPQkOkZcRwRmQiJ8yafA+1rJUf1XhPwvE3vCk1slKFaMQ+bO0Vx1Z19KU0s41D5J
	 /f7t4RH4WrP4j1Fu6Ko6xoei+xUk0zwIl9+k4TAE/fssxgbigHaGEbMi5fPDs9Yv/E
	 9M2UF4iALwUVnk4bOARmPhMX/uhErKiSIGkhv4Ln1rkWk3WLU3tPJUm565J7qK1pS7
	 8bzxWdIZ0A9vz5xIdo8HY9hKndc7Cx34vgHigR/VimrADCX1AZQJO3VYoTnDC45NcJ
	 P4Z26JUivk1Xg==
Subject: Re: [PATCH net v3 1/4] bnxt_en: Stop DMA if a ring free times out in
 queue stop
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Sat, 26 Dec 2026 08:39:08 +0000
Message-ID: <179827434838.179043.3391299294752796952@kernel.org>
In-Reply-To: <20261222081921.2190218-2-pavan.chebbi@broadcom.com>
References: <20261222081921.2190218-2-pavan.chebbi@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new queue-stop handling depends on bnxt_stop_dma() to
  quiesce DMA, but bnxt_stop_dma() returns early when…
- [Medium] bnxt_queue_stop() and bnxt_tx_queue_stop() now treat any
  -EBUSY from HWRM_RING_FREE as a permanently stuck ring and call…
- [Medium] bnxt_queue_stop() and bnxt_tx_queue_stop() stop DMA only when
  a ring-free helper returns exactly -EBUSY.
- [Low] bnxt_en: commit message misstates where TPH TX buffers are
  unmapped

--

bnxt_en: Stop DMA if a ring free times out in queue stop

This commit makes bnxt_queue_stop() and bnxt_tx_queue_stop() check
the result of the HWRM_RING_FREE helpers. When a helper returns
-EBUSY, they call bnxt_stop_dma() so bus mastering is disabled before
the queue's ring memory and buffers are released. Queue stop still
returns 0 so the core restarts the queue.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 5e8ce7cffe861..3bc9e9f778c8b 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -11932,7 +11932,8 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
>  		if (!bp->tph_mode)
>  			continue;
>  
> -		bnxt_hwrm_tx_ring_free(bp, txr, true);
> +		if (bnxt_hwrm_tx_ring_free(bp, txr, true) == -EBUSY)
> +			bnxt_stop_dma(bp);

[Severity: Low]
This isn't a bug, but is the commit message accurate about where the TX
buffers are unmapped? It says:

    The core then releases the queue's ring memory and buffers, and
    with TPH bnxt_tx_queue_stop() unmaps the TX buffers right away.

At this commit bnxt_tx_queue_stop() doesn't unmap or free any TX
buffers. It sets BNXT_DEV_STATE_CLOSING, stops the netdev TX queue and,
with TPH, calls bnxt_hwrm_tx_ring_free().

The unmapping is done later by bnxt_queue_stop() itself, which calls
bnxt_free_one_tx_ring_skbs() for each TX ring after
napi_disable_locked(). It looks like the description predates commit
6a892330932e9 ("bnxt_en: Return XDP_TX fragments when freeing a TX
ring").

The ordering argument still holds, since bnxt_stop_dma() is called
before that point. But the changelog justifies the fix by when the
buffers are unmapped, so naming the wrong function could mislead
someone reading or backporting this later.

Could the changelog say that bnxt_queue_stop() unmaps the TX buffers
after disabling NAPI?

[Severity: Medium]

Is -EBUSY the only result that means firmware may still own the ring?

hwrm_ring_free_send_msg() can fail before the request reaches firmware
at all. One example is __hwrm_req_init() failing to allocate from the
dma_pool:

	req_addr = dma_pool_alloc(bp->hwrm_dma_pool, GFP_KERNEL | __GFP_ZERO,
				  &dma_handle);
	if (!req_addr)
		return -ENOMEM;

Another is the kzalloc() in __hwrm_acquire_token() failing. If
firmware does reply with an error, __hwrm_to_stderr() turns it into
-EAGAIN (HWRM_ERR_CODE_BUSY, HWRM_ERR_CODE_HOT_RESET_PROGRESS),
-ENOMEM, -EINVAL or -EIO.

In each of these cases, bnxt_hwrm_tx_ring_free(),
bnxt_hwrm_rx_ring_free() and bnxt_hwrm_rx_agg_ring_free() still set
fw_ring_id to INVALID_HW_RING_ID and return the error. However,
bnxt_stop_dma() is never called.

With TPH, bnxt_queue_stop() then unmaps the TX buffers through
bnxt_free_one_tx_ring_skbs(). The RX/AGG rings and page_pool buffers
are released later. Bus mastering is still enabled throughout.

Should any result other than a successful free count as stuck here?
The close path in bnxt_hwrm_ring_free() has the same -EBUSY-only
check.

>  	}
>  }
>  

[ ... ]

> @@ -16844,8 +16845,12 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	bnapi = rxr->bnapi;
>  	cpr = &bnapi->cp_ring;
>  	cancel_work_sync(&cpr->dim.work);
> -	bnxt_hwrm_rx_ring_free(bp, rxr, false);
> -	bnxt_hwrm_rx_agg_ring_free(bp, rxr, false);
> +	if (bnxt_hwrm_rx_ring_free(bp, rxr, false) == -EBUSY)
> +		stuck++;
> +	if (bnxt_hwrm_rx_agg_ring_free(bp, rxr, false) == -EBUSY)
> +		stuck++;
> +	if (stuck)
> +		bnxt_stop_dma(bp);

[Severity: High]

Can bnxt_stop_dma() return without stopping DMA in the very case this
is meant to cover? It returns early when BNXT_STATE_FW_FATAL_COND is
set:

static void bnxt_stop_dma(struct bnxt *bp)
{
	/* A firmware reset resets the device, and the fatal error path
	 * already disables it.
	 */
	if (test_bit(BNXT_STATE_IN_FW_RESET, &bp->state) ||
	    test_bit(BNXT_STATE_FW_FATAL_COND, &bp->state))
		return;
	...
}

FW_FATAL_COND is set without holding any lock. bnxt_fw_exception()
sets it before calling bnxt_lock_sp(), and the RESET_NOTIFY handling
in bnxt_async_event_process() sets it from NAPI.

The device is only disabled later, in
bnxt_fw_reset_close()->bnxt_fw_fatal_close(), once netdev_lock has
been taken. The queue restart holds netdev_lock for the whole
stop/start/mem_free sequence.

In __hwrm_send(), the wait loops exit with the default rc of -EBUSY
as soon as FW_FATAL_COND is seen:

	if (test_bit(BNXT_STATE_FW_FATAL_COND, &bp->state))
		goto exit;

So a fatal firmware error detected while HWRM_RING_FREE is pending
looks like this:

netdev_rx_queue_restart()  [netdev_lock held]
  bnxt_queue_stop()
    bnxt_hwrm_rx_ring_free()
      __hwrm_send() sees FW_FATAL_COND, returns -EBUSY
    bnxt_stop_dma()
      FW_FATAL_COND is set, returns before pci_clear_master()
  ring memory, page_pool and TPH TX buffers are released
[netdev_unlock]

bnxt_fw_exception()
  bnxt_lock_sp()
  bnxt_force_fw_reset()
    bnxt_fw_reset_close()->bnxt_fw_fatal_close()
      device disabled

Can the device still DMA into the freed or unmapped memory during that
window? The comment in bnxt_fw_reset_close() says that in the fatal
state, bus master has to be disabled "to prevent any potential bad
DMAs before freeing kernel memory".

If FW_FATAL_COND is already set before the ring free,
hwrm_ring_free_send_msg() returns 0 through BNXT_NO_FW_ACCESS. Nothing
stops DMA in that case either.

Would it work better to stop DMA unconditionally on this path, or to
run the fatal quiesce before the memory is released?

[Severity: Medium]

Could this turn a recoverable firmware reset into a permanent failure?

__hwrm_send() returns the same default -EBUSY for a real response
timeout and for an abort from hwrm_wait_must_abort(). The abort
happens when the health register reports unhealthy firmware:

	*fw_status = bnxt_fw_health_readl(bp, BNXT_FW_HEALTH_REG);
	return *fw_status && !BNXT_FW_IS_HEALTHY(*fw_status);

The IN_FW_RESET check in bnxt_stop_dma() is supposed to skip firmware
resets. But bnxt_fw_reset() and bnxt_force_fw_reset() only set
BNXT_STATE_IN_FW_RESET after bnxt_rtnl_lock_sp()/bnxt_lock_sp() takes
netdev_lock, and the queue restart holds that lock. For a non-fatal
RESET_NOTIFY or a firmware activation, FW_FATAL_COND is not set
either.

This means a firmware reset that overlaps a queue restart can reach
bnxt_stop_dma(). That sets BNXT_STATE_DMA_STOPPED, and nothing ever
clears it.

Later, the reset task turns bus mastering back on in
bnxt_fw_reset_task():

	pci_set_master(bp->pdev);

The reopen still fails in bnxt_open() and bnxt_open_nic():

	rc = bnxt_check_dma_stopped(bp);
	if (rc)
		return rc;

The function then stays down until the driver is rebound. The chip
reset would have removed firmware ownership of the rings anyway. Is
that the intended outcome?

>  	page_pool_disable_direct_recycling(rxr->page_pool);
>  	if (bnxt_separate_head_pool(rxr))
>  		page_pool_disable_direct_recycling(rxr->head_pool);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222081921.2190218-1-pavan.chebbi%40broadcom.com
