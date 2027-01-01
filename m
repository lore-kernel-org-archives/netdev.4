Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797222;
	b=S2A/TU62cVbj6NYepSd41GcKkj5fkBj1UzhREsRYkopRgeOzhMNtKOHw0Cr4p+Pv2i1f
	 xhKuOb22fkjmC8cTlHSq7yABbYnVEyfYrEsLGLQAkihh2ZCn+mcFQ0DPSy2w8inEMGjxD
	 cFGyrqIt0Bg6+mQtJsW0T1m37rc8d1t5ZrWsyGFtc78qTa3C/zQCSq9i6bUyaSXo3koS8
	 TyQ8YhDjndc2QdBWyF5+tVOonaebuv3xsxH3Uuy7N21pnrpCJXVMZWpPhDoUi8Nbjdc5B
	 ck23T0CGY0RcfnGuhjhEQPQ2GFkeGRwFD6ypmJLZu6cteu26YqLI3+imfrdfjyflXPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797222;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nWn9KDtaDOV6370eMAL9HBBLnDQhpMFnVcW6fFh2qIo=;
	b=UjhY6UW4HpX96eU4U74CEoa8KdCPRCyzBIoYGea9zRFzdBTNlHLcvg4Cyq/QzIFsYppn
	 TPP5+YbRKWDjo4kDf+77fTvx/LXF2DO8n8IKoy2KYUiOGsWiWXuMrBY9BY4r7pQiopxZ9
	 tyfKqe90K7ivjV8wUL8komdRja8ZkLCV2J9f2ETZdtoN+JNEq5kZ9BPiYvQJZMEmaEcwA
	 wioyiap/LIZhfb6o39Iry2CC+CakK2Eu6KN9P3PUVt2To96GaLuYNadMSy9lhdREUATdx
	 Su+xVaDKJEqpIkxSQTaEYO+5RbYbo40Cam44VV9QyvQlvADac9pFoic/6uJ4y97ZiIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P42LqrKL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2C2606A684
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 09:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P42LqrKL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E20731F000CA;
	Fri,  1 Jan 2027 09:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797222;
	bh=nWn9KDtaDOV6370eMAL9HBBLnDQhpMFnVcW6fFh2qIo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P42LqrKLDNKFweaCpLkXcc43HuFofOw3BRcUZv3mFORI/DH9EEiOrBlvUQWIcMQnd
	 X1GUbUS8iWNj6+Wwg+NH3bF4AhxpMWS8Vr1y308FfzKcpkr6z4/Hy3RSVWoDCMagL0
	 64vzXRfHK4GGqkDHhAPR7IVMPgdJaSIX9l2U66DpZVsQMArjNOM9HAOVeBdAnPgQuE
	 wrY+7PR6h4R40SeLIj/dyzsDlzD8oEC4g/Hs9scCM2NxSA6aIfR94cqdc6kClo992a
	 YigQyCJgFBJLEhSnF8uJXHglnILZLxQmfK+9je4673M4zhobZYvO5UqICgSFJw3R7D
	 y91pUhFHwtNsg==
Subject: Re: [PATCH net v5 4/4] bnxt_en: Restart DIM after cancelling its work
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Fri, 01 Jan 2027 09:53:41 +0000
Message-ID: <179879722152.2435140.11989946000991393250@kernel.org>
In-Reply-To: <20261229095315.2367916-5-pavan.chebbi@broadcom.com>
References: <20261229095315.2367916-5-pavan.chebbi@broadcom.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

Confirmed issues, not fixed yet:
- [Low] When bnxt_cancel_dim() or bnxt_queue_stop() drops a queued DIM
  work, the patch resets only dim.state.

Disputed issues:
- [Medium] bnxt_cancel_dim() cancels the DIM work once and then re-arms
  DIM (dim.state = DIM_START_MEASURE) while NAPI and interrupts are…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but on the
  firmware-fatal and PCI-frozen paths bnxt_cancel_dim() returns before…

--

bnxt_en: Restart DIM after cancelling its work

This commit sets dim.state back to DIM_START_MEASURE after
bnxt_cancel_dim() and bnxt_queue_stop() cancel the DIM work. A work that was
queued but dropped by cancel_work_sync() otherwise leaves the state at
DIM_APPLY_NEW_PROFILE, which freezes adaptive RX moderation on that ring.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index b3cbeb3080062..0e8cf05a39227 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -7658,6 +7658,7 @@ static void bnxt_cancel_dim(struct bnxt *bp)
>  		struct bnxt_napi *bnapi = rxr->bnapi;
>  
>  		cancel_work_sync(&bnapi->cp_ring.dim.work);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
bnxt_cancel_dim() skip this cancel_work_sync() on the firmware-fatal and
PCI-frozen paths, and leave the DIM work live while bp->bnapi is freed?

bnxt_cancel_dim() returns early when NAPI is already disabled:

	if (!bp->bnapi || test_bit(BNXT_STATE_NAPI_DISABLED, &bp->state))
		return;

bnxt_fw_reset_close(), when the firmware fatal condition is set, and
bnxt_io_error_detected(), when the channel is frozen, both disable NAPI
before the close:

bnxt_fw_fatal_close()
  bnxt_disable_napi()            <- sets BNXT_STATE_NAPI_DISABLED
__bnxt_close_nic(bp, true, ...)
  bnxt_hwrm_ring_free()
    bnxt_cancel_dim()            <- returns early, no cancel
  bnxt_free_mem()
    kfree(bp->bnapi)

If NAPI queued bnxt_dim_work() just before it was disabled, could the work
still be pending or running at the kfree()? The work_struct is embedded in
that allocation, and bnxt_dim_work() in bnxt_dim.c writes to it after
issuing a firmware command:

	bnxt_hwrm_set_ring_coal(bnapi->bp, bnapi);
	dim->state = DIM_START_MEASURE;

Commit 40452969a506 removed the cancel_work_sync() that bnxt_disable_napi()
used to do after disabling NAPI, which had covered this path.

Would cancelling the DIM work in bnxt_disable_napi() after NAPI is disabled,
in addition to the cancel here, close this?

> +		bnapi->cp_ring.dim.state = DIM_START_MEASURE;

[Severity: Medium]
Can NAPI queue the DIM work again after this assignment in
bnxt_cancel_dim()? NAPI and interrupts are still enabled at this point in
the close path.

The commit message says:

    In bnxt_cancel_dim() the VNIC is already freed and synchronize_net() has
    run, so NAPI no longer calls net_dim()

Does that hold if hwrm_req_init() fails in bnxt_hwrm_vnic_free_one()?

	if (hwrm_req_init(bp, req, HWRM_VNIC_FREE))
		return;
	...
	vnic->fw_vnic_id = INVALID_HW_RING_ID;

In that case fw_vnic_id stays valid and the teardown continues, so
bnxt_vnic_is_active() can remain true and NAPI can keep calling net_dim().

Before this patch, a dropped work left the state at DIM_APPLY_NEW_PROFILE,
which happened to block a requeue. With the state set back here, that block
is gone. If no work was pending at the cancel, the late requeue was already
possible.

__bnxt_close_nic() calls bnxt_disable_napi() later but does not cancel the
work again. Could the work then be pending when bnxt_free_mem() frees bnapi,
or when bnxt_enable_napi() runs INIT_WORK() on it after a close that keeps
the interrupts?

bnxt_queue_stop() handles the equivalent case with a second cancel after
NAPI is disabled, followed by the state reset. Should the close path do the
same, or should bnxt_hwrm_vnic_free_one() invalidate fw_vnic_id even when
the request cannot be allocated?

>  	}
>  }
>  
> @@ -17083,6 +17084,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	 * scheduled the DIM work after the first cancel.
>  	 */
>  	cancel_work_sync(&cpr->dim.work);
> +	cpr->dim.state = DIM_START_MEASURE;

[Severity: Low]
Should the rest of the DIM tuning state be reset along with dim.state, both
here in bnxt_queue_stop() and in bnxt_cancel_dim()?

When a queued work is dropped, profile_ix, tune_state, steps_left,
steps_right and prev_stats still describe a step that was never programmed.
The next net_dim_decision() in lib/dim/net_dim.c then credits its
measurement to a profile the ring is not using.

The commit message says:

    The ring catches up the next time DIM moves to a new profile and
    bnxt_dim_work() programs it.

Can DIM park on the unapplied profile first? For example:

  - DIM steps right to profile 3, so steps_right is 3
  - a worse result turns it left, giving profile_ix = 2 and steps_left = 1,
    and the work is queued
  - bnxt_queue_stop() drops the work, so the ring still runs profile 3
  - the first comparison after the restart is better, so there is no turn

net_dim_decision() then takes this path:

		if (dim_on_top(dim)) {
			dim_park_on_top(dim);
			break;
		}
	...
	return dim->profile_ix != prev_ix;

It returns false, so net_dim() does not schedule the work. DIM then stays
parked, with the ring on the old coalescing settings, until a measured rate
changes by more than 10%.

Would resetting profile_ix, tune_state, the step counters and prev_stats
together with dim.state make the first measurement after the restart step
and program a profile?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229095315.2367916-1-pavan.chebbi%40broadcom.com
