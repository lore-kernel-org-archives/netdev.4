Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274353;
	b=QnoBIJbcnJQx5eJJDovyw3xXZKo4LYlcLOR1+Nu/I8wQEFIBG8oXLWFySXAysEVugyx7
	 BDfyS/OYgwB53Q8qLHC1RKwbgt0eFHHaGb3h4d0Xub+g6kwcfqLgKWKG2QNj++4MWugCI
	 j8JNk6Cqw2xvxf413Jh01b/gwA/Qjpx+Mm+7j8xOWsrbkENeo2cucr51nVElg1YZk2Vmk
	 8VHuXkEh58wohvJahLI9OLNIVt/ES0TI8txVnklxjMVoY2F+6QOTwLppWqxzC3xudTszW
	 FSxwbyhZkNzGHlIJcgxm4BfvISxC0qjKJSVSQQI+Rf0JhRoD1I6RX2JCoPD2CZY2ZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274353;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=n6KJPA8ApzeHdNBZPsTXRokdq5BG+nTsRU7gHgpOvuU=;
	b=kZSvRmrO53CTdcLIltdwTlEoVKkBhOG4W/x8o0X73yGCGFmMuNzsrwoeWpEo7Q8qmj+W
	 uUoJAYnbc+Fyh1fv6jMA/tofbtoub7Yy/EZ6zniE5crwHoXAaAdaaHRcxxmvcKetuoYpn
	 EJHf7X8f9ZCA6RuQUCfOi0Z7Og4r6lZdlQw6+AQfqG3YVWtlmyYnx9ToQ+Jvq4Xciv1zR
	 V0AUkM6t+zK8597L3wbtGYkMk0d84cLvOd5jxCMCqKaT5DQz5VNYUcPPClVC/mLzB2nh/
	 5FIEPtYV7hsTM2ArEdwL+sTFo2GsDRU2et53HnbTvU8k9K7i2tej36pFwxZh6p1bMRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvfappE5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD7A606A324
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 08:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvfappE5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D661F000D9;
	Sat, 26 Dec 2026 08:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274352;
	bh=n6KJPA8ApzeHdNBZPsTXRokdq5BG+nTsRU7gHgpOvuU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TvfappE5CkFY9fB7EU9/ihN4650JPrpQ/pt3hrWHL2ZgDfROdwzXeHdZ0JRf2biHQ
	 oYSUQA7f94azQHKDT4O6GagilpHnTWGWgriD6Hk+s8C9trISiRoOZKiR3cEHI44DI4
	 yTa+J86KzTy1e7f8Fmii2b+QCwK2mBn1wDtajH03FPVkNK36TizCGy14u6AFGffNBf
	 +m6LqeG0kmADAJ3vcLJsTrU9/VV5sXjidtpM0Uk6nA7TJ61Hr6M4RUgp5zkOzj0jUK
	 Dbn3xXONWytqWfyaSWG5Z0OXE7Tk+xR4dhfZuwSnWgmhiHCYzAcUzOGzCvrRubySi1
	 c59zHWK4EDnOA==
Subject: Re: [PATCH net v3 4/4] bnxt_en: Restart DIM after cancelling its work
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Sat, 26 Dec 2026 08:39:11 +0000
Message-ID: <179827435172.179043.17158611425784252007@kernel.org>
In-Reply-To: <20261222081921.2190218-5-pavan.chebbi@broadcom.com>
References: <20261222081921.2190218-5-pavan.chebbi@broadcom.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch sets dim.state back to DIM_START_MEASURE after
  cancel_work_sync() may have dropped a queued bnxt_dim_work().
- [Low] bnxt_en: inaccurate Fixes trailer citing fe96d717d38e for
  bnxt_queue_stop()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it sits in the
  bnxt_cancel_dim() function the patch changes.

--

bnxt_en: Restart DIM after cancelling its work

This patch sets dim.state back to DIM_START_MEASURE after
cancel_work_sync() in bnxt_cancel_dim() and bnxt_queue_stop(). If a
queued bnxt_dim_work() is dropped before it starts, the state stays at
DIM_APPLY_NEW_PROFILE. Adaptive RX moderation on that ring then stays
frozen.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 33622c924fa72..4139467d2ead1 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -7674,6 +7674,7 @@ static void bnxt_cancel_dim(struct bnxt *bp)
>  		struct bnxt_napi *bnapi = rxr->bnapi;
>  
>  		cancel_work_sync(&bnapi->cp_ring.dim.work);
> +		bnapi->cp_ring.dim.state = DIM_START_MEASURE;
>  	}
>  }

[Severity: High]

This is a pre-existing issue and was not introduced by this patch. It is
in bnxt_cancel_dim(), though. On the fatal-close paths, can the DIM work
still run on freed bnapi memory?

bnxt_cancel_dim() returns early when NAPI is already disabled:

	if (!bp->bnapi || test_bit(BNXT_STATE_NAPI_DISABLED, &bp->state))
		return;

bnxt_fw_fatal_close() calls bnxt_disable_napi(). That sets
BNXT_STATE_NAPI_DISABLED and disables NAPI on every ring, but it does
not cancel the DIM work. Two callers then close the NIC:

bnxt_io_error_detected() (pci_channel_io_frozen)
    bnxt_fw_fatal_close(bp);
    __bnxt_close_nic(bp, true, true);

bnxt_fw_exception()->bnxt_force_fw_reset()->bnxt_fw_reset_close()
    bnxt_fw_fatal_close(bp);
    __bnxt_close_nic(bp, true, false);

In both cases this chain takes the early return, so cancel_work_sync()
never runs:

__bnxt_close_nic()->bnxt_shutdown_nic()->bnxt_hwrm_resource_free()->
bnxt_hwrm_ring_free()->bnxt_cancel_dim()

__bnxt_close_nic() then calls bnxt_del_napi() and
bnxt_free_mem(bp, true), which does:

	kfree(bp->bnapi);
	bp->bnapi = NULL;

The last NAPI poll before napi_disable can already have queued the work.
bnxt_poll() and bnxt_poll_p5() call net_dim() while
bnxt_vnic_is_active() is true. On the AER path BNXT_STATE_FW_FATAL_COND
is never set. On the fw_exception path it is checked only when a poll
starts, so a poll already running still reaches net_dim().

If the work then runs, bnxt_dim_work() reads and writes the freed bnapi:

	cpr->rx_ring_coal.coal_ticks = cur_moder.usec;
	cpr->rx_ring_coal.coal_bufs = cur_moder.pkts;

	bnxt_hwrm_set_ring_coal(bnapi->bp, bnapi);
	dim->state = DIM_START_MEASURE;

If the work is still pending, the workqueue keeps a pointer into the
freed allocation. A later bnxt_open() that reuses that memory would run
INIT_WORK() on a work item that may still be on the list.

This gap seems to date from 40452969a506 ("bnxt_en: Fix DIM shutdown"),
which moved the cancel out of bnxt_disable_napi() and into
bnxt_cancel_dim(). Should the fatal-close path also cancel the DIM work
before bnapi is freed?

[ ... ]

> @@ -16935,6 +16936,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	 * scheduled the DIM work after the first cancel.
>  	 */
>  	cancel_work_sync(&cpr->dim.work);
> +	cpr->dim.state = DIM_START_MEASURE;

[Severity: Low]
This isn't a bug in the code, but is the second Fixes: tag right?

  Fixes: 40452969a506 ("bnxt_en: Fix DIM shutdown")
  Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")

40452969a506 added bnxt_cancel_dim() and also added the
cancel_work_sync() call on the DIM work in bnxt_queue_stop(). Neither
place reset dim.state, so that commit already accounts for both of the
hunks here.

fe96d717d38e does not seem to have introduced the problem. In
bnxt_queue_stop() it pulled out the bnapi and cpr local variables around
the existing cancel_work_sync() call and added napi_disable(). A queued
bnxt_dim_work() could already be dropped there, leaving dim.state at
DIM_APPLY_NEW_PROFILE, before that change. The second cancel_work_sync()
after napi_disable_locked(), which this hunk follows, comes from the
previous patch in this series and not from fe96d717d38e.

The tag matters because stable maintainers and backport tooling use it
to decide which trees need the fix. Pointing at a later commit
misattributes the bnxt_queue_stop() part of the bug.

Could the fe96d717d38e tag be dropped, or is there a reason it is needed
that the commit message could explain?

For the close path that keeps bp->bnapi, the problem may also be older
than 40452969a506. 0bc0b97fca73 ("bnxt_en: cleanup DIM work on device
shutdown") first added cancel_work_sync() to bnxt_disable_napi(), also
without resetting dim.state. Would that be the better commit to cite for
the close and reopen case?

[Severity: Low]

The commit message says:

  A dropped work also leaves profile_ix one step ahead of the coalescing
  settings the ring is using, as only bnxt_dim_work() programs them. DIM
  applies the profile again the next time it moves the index.

Is DIM guaranteed to move the index again?

Suppose the dropped step reached an edge profile
(NET_DIM_PARAMS_NUM_PROFILES - 1 going right, or 0 going left). The next
net_dim_decision() can get DIM_ON_EDGE from net_dim_step() and call
dim_park_on_top() without changing profile_ix. dim_on_top() can park it
the same way.

Once DIM is parked, net_dim_decision() leaves parking only when the
stats change:

	case DIM_PARKING_ON_TOP:
		stats_res = net_dim_stats_compare(curr_stats,
						  &dim->prev_stats);
		if (stats_res != DIM_STATS_SAME)
			net_dim_exit_parking(dim);
		break;

Under steady traffic, DIM would stay parked on profile N while the
completion ring runs profile N-1. No further bnxt_dim_work() would be
queued.

Without tph_mode, bnxt_queue_start() does not reprogram the completion
ring, so the old setting stays. With tph_mode, the ring is reprogrammed
from the stale cpr->rx_ring_coal. The same lag applies to
bnxt_cancel_dim() on the close path.

When cancel_work_sync() returns true, could the driver apply the pending
profile itself? It could take net_dim_get_rx_moderation(dim->mode,
dim->profile_ix) and reprogram the ring, or it could roll profile_ix
back.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222081921.2190218-1-pavan.chebbi%40broadcom.com
