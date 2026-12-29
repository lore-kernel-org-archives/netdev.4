Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524277;
	b=nh4cip+mzxvfhZBRsqNQCuYdxEGx1ulfZslUWPv6tADnh6TXVnC3x4bAymS3WhmmSw+L
	 wpH2HNS0OlCtwXObQT0750rGyveWF1gG1HS1Pg6Ra3nAc8AE/NdbZcCqDTOnj83dQcgup
	 smHa6grOOfj+jF80e2qcNKhjvCiI2f6BhOXYtXbmfdYVdv9df/tJ0K378hH/mSa9wAl4u
	 WDtefGinCtESsbS/jH4+ryyVTtVw+EkHVgYQ+PBjvpAEbwf0VM/iAFf0NtD0tAV0frw4X
	 4Z+Fv9zeQWLc6iunp2lgdTjZpU1+0CPvsn0+6FVJHTz4QVxog2UF5KkvtTDFk7zaAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524277;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=q48MVYgeQ/H36h2WTYVOXexlqa5zMdM8FCiWJGJNZ1w=;
	b=zdnnWyLSI3KM7+/eM2WdYStn/kZrae/XxM3hFT+UvrCYjtWCprCeN5H2bo8sTeUNWz3h
	 c/1r7Qpj16ymM96AmO0eQmn8ogAkQNRp70ZzS5Ho7AFzqqk4t7okD2TZqZQ8BRt/Fi0w2
	 jmIbzkLUIZChLEKu5HfIhH4va3suHTAmBej+EFpGSbxIqr4fjL55K4GUYzmplepb+MMob
	 KhhbOSBbDgPOzSlJOUCVca3h2Z6AW7mw6qtVzgCwv2pm/1vL9ZABuagr2q6hfukIh9X2Q
	 pWEfp5nqwDp8k2MSSuIEAdcC8a4bWIiy61Wzv2xJQcoSZpEwZZGkDWwIn5rF4yvO5aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/cBhbel";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC38606A686
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 06:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/cBhbel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5417C1F000DA;
	Tue, 29 Dec 2026 06:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798524276;
	bh=q48MVYgeQ/H36h2WTYVOXexlqa5zMdM8FCiWJGJNZ1w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R/cBhbel7g5grQxPCjiVT3nTNA48Cp15joxEkmPQMnqbYdKJYlqiv7q8b6xHWttZD
	 p/azBpaZfDeYst2lv4spX7E+AStFuC9JVS6Wq+KaCmxtVBg9eY2IwNaehz6UNHWCyu
	 3DvufhDDZFoRPojFZ6f+Mv9/78C9Y+CeIeyAHQg1fhr2OIYihqtqVbR9PxC3SBC/qM
	 k3KME1o/WHH2gAt6+WDkburlIAHg7V2XlE6qcMrNAG4Ce9GE6CBiTw9ZOY1gS3haSE
	 RZgx0SlpWcf/RMNxELVt1y7x7vjCRcvCrtKhhpKEusssbOzWgm+T/NH8zfp5SL/Rxe
	 yYO2Rhet1i4Hg==
Subject: Re: [PATCH net v4 4/4] bnxt_en: Restart DIM after cancelling its work
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Tue, 29 Dec 2026 06:04:35 +0000
Message-ID: <179852427587.2435140.13976488425485962147@kernel.org>
In-Reply-To: <20261225054647.2304552-5-pavan.chebbi@broadcom.com>
References: <20261225054647.2304552-5-pavan.chebbi@broadcom.com>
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

Critical: 0 (1) · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] bnxt_cancel_dim() writes dim.state = DIM_START_MEASURE while
  NAPI is still enabled.
- [Medium] bnxt_cancel_dim() and bnxt_queue_stop() restart DIM by
  resetting only dim.state.
- [Medium] In bnxt_queue_stop(), the final cancel_work_sync() and the new
  dim.state reset are not serialized against the tail of an outstanding…
- [Low] bnxt_en: Fixes trailer cites wrong commit fe96d717d38e

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the fatal
  firmware and PCI frozen teardown paths free the bnxt_napi memory…

--

bnxt_en: Restart DIM after cancelling its work

This commit sets dim.state back to DIM_START_MEASURE after the DIM work is
cancelled in bnxt_cancel_dim() and bnxt_queue_stop(). Without this, a work
that was queued but dropped by cancel_work_sync() leaves the state at
DIM_APPLY_NEW_PROFILE, and adaptive RX moderation stays frozen on that ring.

> A dropped work also leaves profile_ix one step ahead of the coalescing
> settings the ring is using, as only bnxt_dim_work() programs them. DIM
> applies the profile again the next time it moves the index.

[Severity: Medium]
Is this description accurate? In drivers/net/ethernet/broadcom/bnxt/bnxt.c,
bnxt_cancel_dim() and bnxt_queue_stop() now reset dim.state but keep
dim.profile_ix and dim.tune_state, so DIM can restart from a profile that the
RX completion ring is not programmed with.

On a close and reopen that keeps the interrupts, bnxt_dim_work() is not the
only code that programs these settings. bnxt_init_cp_rings() resets the
per-ring values:

	cpr->rx_ring_coal.coal_ticks = bp->rx_coal.coal_ticks;
	cpr->rx_ring_coal.coal_bufs = bp->rx_coal.coal_bufs;

and bnxt_init_chip()->bnxt_hwrm_set_coal() then programs the static
bp->rx_coal values into every RX completion ring. The retained bnapi still has
the old profile_ix, so the two can differ by more than one step, even when no
work was dropped.

The next index move also programs the new index, not the profile that was
skipped.

Can DIM also park without moving the index at all? For example:

  - DIM is going right and steps profile_ix from 3 to 4
  - the queued work is dropped by cancel_work_sync()
  - the next sample compares as DIM_STATS_BETTER
  - net_dim_step() returns DIM_ON_EDGE and DIM parks on top
  - net_dim_decision() sees an unchanged profile_ix and returns false

No work is queued in that case, so DIM would treat profile 4 as active while
the ring still runs profile 3, until the traffic statistics change
significantly.

Would it make sense to program the ring from profile_ix when the queue or NIC
restarts with DIM enabled, or to reset the whole DIM tuning state to match the
programmed values? Could the commit message also be corrected for the reopen
path?

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index d7bd136366a9d..02e6893627f95 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -7658,6 +7658,7 @@ static void bnxt_cancel_dim(struct bnxt *bp)
>  		struct bnxt_napi *bnapi = rxr->bnapi;
>  
>  		cancel_work_sync(&bnapi->cp_ring.dim.work);

[Severity: Critical]
This isn't a bug introduced by this patch, but can the fatal firmware and PCI
frozen teardown paths free the bnxt_napi memory while dim.work is still queued
or running?

bnxt_cancel_dim() in drivers/net/ethernet/broadcom/bnxt/bnxt.c returns before
reaching this loop if NAPI has already been disabled:

	if (!bp->bnapi || test_bit(BNXT_STATE_NAPI_DISABLED, &bp->state))
		return;

bnxt_fw_fatal_close() disables NAPI first, and bnxt_disable_napi() sets that
bit without cancelling the DIM work:

bnxt_io_error_detected() or bnxt_fw_reset_close()
  bnxt_fw_fatal_close()
    bnxt_disable_napi()		sets BNXT_STATE_NAPI_DISABLED
  __bnxt_close_nic()		irq_re_init is true
    bnxt_shutdown_nic()
      bnxt_cancel_dim()		returns early, nothing is cancelled
    bnxt_free_mem()		frees bp->rx_ring and bp->bnapi

If bnxt_dim_work() is waiting for a firmware response in
bnxt_hwrm_set_ring_coal() when this happens, does it then write to the freed
bnapi when it finishes?

	bnxt_hwrm_set_ring_coal(bnapi->bp, bnapi);
	dim->state = DIM_START_MEASURE;

Commit 40452969a506 ("bnxt_en: Fix DIM shutdown") removed the
cancel_work_sync() that bnxt_disable_napi() used to do.

Could the DIM work be cancelled in bnxt_fw_fatal_close() after
bnxt_disable_napi(), or could the cancel be restored in bnxt_disable_napi()
for the rings that have an rx_ring?

> +		bnapi->cp_ring.dim.state = DIM_START_MEASURE;

[Severity: High]
Is NAPI always prevented from calling net_dim() when bnxt_cancel_dim() in
drivers/net/ethernet/broadcom/bnxt/bnxt.c does this store? NAPI is still
enabled here, and the commit message relies on the VNIC being freed already.

If hwrm_req_init() fails, for example because dma_pool_alloc() returns NULL in
__hwrm_req_init(), bnxt_hwrm_vnic_free_one() returns without invalidating
fw_vnic_id:

	if (hwrm_req_init(bp, req, HWRM_VNIC_FREE))
		return;
	...
	vnic->fw_vnic_id = INVALID_HW_RING_ID;

The close continues, and vnic->mru is not cleared either, so
bnxt_vnic_is_active() stays true. Packets can still arrive until the RX rings
are freed, since the VNIC free request was never sent.

In that case bnxt_poll() or bnxt_poll_p5() can run net_dim() concurrently with
this store, or after it.

Before this patch, a dropped work left the state at DIM_APPLY_NEW_PROFILE,
where net_dim() does nothing. With the state set back to DIM_START_MEASURE,
can net_dim() measure again and queue the work after the only cancel on the
close path?

bnxt_disable_napi() runs later and does not cancel the work. After that:

  - with irq_re_init set, bnxt_free_mem() frees the bnapi block that embeds
    the work
  - with irq_re_init clear, bnxt_enable_napi() calls INIT_WORK() on a work
    that may still be pending

bnxt_queue_stop() handles a VNIC that stays active by cancelling again and
writing the state only after napi_disable_locked().

Could the close path do the same after bnxt_disable_napi(), or could
fw_vnic_id be invalidated even when hwrm_req_init() fails?

>  	}
>  }
>  
> @@ -17083,6 +17084,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	 * scheduled the DIM work after the first cancel.
>  	 */
>  	cancel_work_sync(&cpr->dim.work);
> +	cpr->dim.state = DIM_START_MEASURE;

[Severity: Low]
This isn't a runtime problem, but is the second Fixes: tag in the commit
message correct?

	Fixes: 40452969a506 ("bnxt_en: Fix DIM shutdown")
	Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")

Commit fe96d717d38e doesn't appear to introduce the stuck
DIM_APPLY_NEW_PROFILE state in bnxt_queue_stop(). It added a local cpr
pointer for a cancel_work_sync() call on dim.work that was already
there, and added napi_disable().

That cancel_work_sync() call came from commit 40452969a506, which also
added bnxt_cancel_dim(). Neither place reset dim.state, so the first
Fixes: tag already covers both hunks of this patch. The second cancel in
bnxt_queue_stop(), which this store follows, was only added by the
previous patch in this series.

The freeze across a close and reopen that keeps the interrupts looks
older still. Commit 0bc0b97fca73 ("bnxt_en: cleanup DIM work on device
shutdown") added cancel_work_sync() to bnxt_disable_napi() without
resetting dim.state, and bnxt_enable_napi() didn't reset it either.

Stable maintainers use these tags to decide how far back a fix has to
go, so a wrong one can misdirect the backports.

Could the fe96d717d38e tag be dropped? And should 0bc0b97fca73 be cited
instead, if the close and reopen case is meant to be fixed in trees that
don't have 40452969a506?

[Severity: Medium]
Can the tail of a NAPI poll still reach net_dim() after this cancel and store
in bnxt_queue_stop(), in drivers/net/ethernet/broadcom/bnxt/bnxt.c?

bnxt_poll_p5() releases NAPI ownership first and calls net_dim() afterwards:

	if (napi_complete_done(napi, work_done))
		BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
				  cpr->cp_raw_cons);
	goto poll_done;

bnxt_poll() has the same ordering. napi_disable_locked() waits for the
ownership bits to clear, not for the poll function to return, as described in
Documentation/networking/napi.rst.

If the first VNIC stays active, because the queue is not in its RSS table or
because the MRU clamp failed, is this sequence possible?

CPU0
bnxt_poll_p5()
  napi_complete_done()
  (delayed before net_dim())

CPU1
bnxt_queue_stop()
  napi_disable_locked()
  cancel_work_sync()
  cpr->dim.state = DIM_START_MEASURE;

CPU0
  net_dim()
    overwrites dim.state and may queue dim.work

The earlier synchronize_net() in bnxt_queue_stop() does not cover a poll that
started after it.

In TPH mode the RX completion ring is freed right after this store, so the
late work could then send a coalescing command for a freed ring.

Would it help to call synchronize_net() after napi_disable_locked() and before
the final cancel, or to do the DIM processing before napi_complete_done()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225054647.2304552-1-pavan.chebbi%40broadcom.com
