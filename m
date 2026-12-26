Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274350;
	b=bxxClWBqVrESc4zzrA6zdkVcKg1s0taqacyPS+newxyshJSx2WuF5BAfCuH9K+3s3dl1
	 rllP1XbJh/u8mzx5S8cizMBXIxEx8BofSwLDDMGaDqeV+AItpFLbdEEXzhTEgolBlHAjO
	 k5kVC1WFDVULSe6CWTuHSS8FTYWh14NC8Vvg0sCwxKtul9MaXJfTVVpGFy3Me1hQA4G5I
	 HPhivIk22hPFzfwi238h8s4MXvrJGQcrBQSYZMIbSe9VQ6pEMQaLXDpYinNq2jfPPaPVt
	 bFQuF56jZ7wicdakBpr2HDBGDfFkhXAKlvRgYsiYaZO+olDJuoAU1jNbLrg+xw+tsQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274350;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eyehgdmGWuXSWvSokw3i52PasPQK5wRwo5ihp+ujOQE=;
	b=0ANiiOB6bINUoZ1f5VcUug1vnmMANm/E83qGtJk+AgLd0IkbD8fvW/ChZHUK+AmayO36
	 arLV7V6LJ1xS5X1yV4P4vnM3ZMhyjLedGyYPkd6cQ1pS8iPR41Lt96iGnyx1MOFqFJQCZ
	 7gCvMcNsg8NY+zC+Ovt036QTzeClGwDac170EtVBf0qwYmfqIcyFWYuUcHE239NSO2Dpb
	 i1THWGqvxBsqtIzrA7FHWZ29DWXEjqMHFzhwsCGa5ozE3HuIonuokobMW0A/+g7+rBYDI
	 9EnsnQMabOfwD9CuxkOtjXuCIfmC6kikIuYEOy2nQrXRzYDI1ivYvoK9Yo574E+GnmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NExGM2c1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77B9606A327
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 08:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NExGM2c1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F011F000DA;
	Sat, 26 Dec 2026 08:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274350;
	bh=eyehgdmGWuXSWvSokw3i52PasPQK5wRwo5ihp+ujOQE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NExGM2c11CF9DMF6Cr74oKsn3M9gFLaaRpT7xuNRzTBSXrYDk7+iL7wf2XM3d7w6o
	 62y1v0TRQtBkOrYMOyLf3IoKH01okeNSCbNm1fdfZNuYCYp0rF1mBkLdqjo89uT4ES
	 9tnrkkwYVzwW1+kvoGiAxiuECAaffRNaTTg2cHIYN0+s2JcUu0BsB+MzKTdFmervli
	 rSH8QRtTmWzlcmcaY+nJe/CrRv6PdELwKpCpxzzgDVJlhAReN3WHuW84FwkNMxxDd0
	 Ng4DNap0TrtEPjKcmmu4DGhxPme7G2xFJGeSJI8frpfKFY1gSiNNtYZ2kjx9vl8Diy
	 e3NhFqQYv/4FA==
Subject: Re: [PATCH net v3 2/4] bnxt_en: Unwind queue start instead of closing
 the device
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Sat, 26 Dec 2026 08:39:09 +0000
Message-ID: <179827434952.179043.11786219984043868673@kernel.org>
In-Reply-To: <20261222081921.2190218-3-pavan.chebbi@broadcom.com>
References: <20261222081921.2190218-3-pavan.chebbi@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After the saved queue fails to restart, bnxt_queue_start()
  leaves bp->rx_ring[idx] with no hardware rings.
- [Medium] bnxt_en: bnxt_queue_start() arms NQ while TPH completion rings
  are freed
- [Medium] bnxt_en: deferring page_pool_destroy() in bnxt_queue_start()
  causes DMA UAF
- [Low] The new comment in bnxt_queue_mem_free() says 'A failed start
  zeroes the clone.

--

bnxt_en: Unwind queue start instead of closing the device

On any failure, bnxt_queue_start() now calls bnxt_queue_stop() to release
the queue, and no longer calls netif_close(). If the saved queue itself
fails to restart, the driver keeps the ring memory, zeroes the core's copy
and schedules a full device reset. The patch also reposts the saved queue's
buffers from index 0, enables page pool direct recycling later, and stops
the TPH update loop at the first failed restart.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 3bc9e9f778c8b..239db05c169c0 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -16658,6 +16659,12 @@ static void bnxt_queue_mem_free(struct net_device *dev, void *qmem)
>  	struct bnxt *bp = netdev_priv(dev);
>  	struct bnxt_ring_struct *ring;
>  
> +	/* A failed start zeroes the clone. Driver has kept that ring
> +	 * memory and the reset will free it.
> +	 */

[Severity: Low]
Is this comment accurate for both failure paths?

bnxt_queue_start() zeroes qmem only when the saved queue fails to restart.
When the new queue fails (saved == false), err_release calls
bnxt_queue_stop(). That copies rxr back into qmem and sets saved_queue =
true. bnxt_queue_start() then returns rc with qmem fully populated.
ndo_queue_mem_free() later tears it down through the normal path, because
rxr->page_pool is non-NULL.

The code below is correct today. Could the comment say that only a failed
restart of the saved queue zeroes the clone?

> +	if (!rxr->page_pool)
> +		return;
> +
>  	bnxt_free_one_rx_ring_skbs(bp, rxr);
>  	bnxt_free_one_tpa_info(bp, rxr);
>  

[ ... ]

> @@ -16810,21 +16834,47 @@ static int bnxt_queue_start(struct net_device *dev,

[ ... ]

>  err_reset:
> -	netdev_err(bp->dev, "Unexpected HWRM error during queue start rc: %d\n",
> -		   rc);
>  	napi_enable_locked(&bnapi->napi);
>  	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
> -	netif_close(dev);
> +err_release:
> +	saved = clone->saved_queue;
> +	bnxt_queue_stop(dev, qmem, idx);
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
> +	napi_enable_locked(&bnapi->napi);
> +	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
> +	netdev_err(bp->dev, "queue %d: start failed rc: %d, scheduling reset\n",
> +		   idx, rc);
> +	bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT);
> +	return rc;

[Severity: Medium]
Is it safe to leave the page pool alive after this returns, if it
belongs to a memory provider?

Because the clone is zeroed, bnxt_queue_mem_free() returns early and
page_pool_destroy() is put off until the reset.
bnxt_free_one_rx_ring_skbs() takes the buffers off the ring, but for the
agg ring it only recycles them into the same pool through
page_pool_recycle_direct_netmem(). rxr->page_pool stays live and can
still hold the provider's net_iovs.

With io_uring zcrx, if both the new and the saved queue fail to start
during teardown:

io_close_queue()
  netif_mp_close_rxq()
    netdev_rx_queue_reconfig()
      bnxt_queue_start()       /* new queue fails */
      bnxt_queue_start()       /* saved queue fails, pool kept */
  io_zcrx_unmap_areas()        /* unmaps, sets niov DMA addrs to 0 */

All of this runs under the netdev instance lock, so the reset cannot
destroy the pool before the unmap. That seems to cause two problems.

First, pool->dma_sync is still true for kernel-readable zcrx areas,
since only page_pool_scrub() clears it. When io_zcrx_scrub() or a late
skb free returns a net_iov to the pool, page_pool_dma_sync_for_device()
can call __dma_sync_single_for_device() on DMA address 0 after the
unmap. This affects devices where dma_dev_need_sync() is true.

Second, another bind on this queue can take the netdev lock before the
reset does. bnxt_queue_stop() then saves the stale pool as part of the
old queue. If the new queue fails to start, the saved_queue branch in
bnxt_queue_start() calls bnxt_alloc_one_rx_ring(). Can that take
net_iovs with DMA address 0 from the pool and post them to the RX agg
ring? If that restart succeeds, the hardware could DMA to address 0.

The comment here says the buffers are released now because the provider
may unmap them as soon as this returns. Doesn't the same reasoning apply
to the pool itself?

Could the pool be destroyed here instead of in the reset? Other code
expects rxr->page_pool to be valid, for example bnxt_queue_mem_alloc()
reads rxr->page_pool->p.nid and bnxt_queue_stop() passes it to
page_pool_disable_direct_recycling(). Those paths, and the reset, would
have to handle a queue without a pool. How would you prefer to solve
this?

[Severity: Medium]
With bp->tph_mode set, can NAPI now poll completion rings that were just
freed?

bnxt_queue_stop() has already freed rxr->rx_cpr, and with shared rings
each txr->tx_cpr, through bnxt_hwrm_cp_ring_free() and
bnxt_clear_one_cp_ring(). Neither helper resets cp_db.db_key64, which
still encodes the freed ring ID. Nothing drains the NQEs already written
to cpr->nq_desc_ring either. bnxt_tx_queue_stop() requests a completion
on tx_cpr before NAPI is disabled, so a leftover notification seems
possible.

NAPI is then enabled and the NQ armed here, and both stay that way until
the reset runs. If bnxt_poll_p5() finds an NQ_CN_TYPE_CQ_NOTIFICATION
for one of the freed rings:

bnxt_poll_p5()
  __bnxt_poll_work()
    cpr->had_work_done = 1;    /* even with no valid completion */
  __bnxt_poll_cqs_done()
    bnxt_writeq(bp, db->db_key64 | ..., db->doorbell);

That writes a CQ doorbell for a ring ID that firmware has freed and may
have given to another ring.

The err_reset label has a shorter version of the same window. It enables
NAPI and arms the NQ even when bnxt_hwrm_cp_ring_alloc_p5() failed or
was never reached.

DIM looks exposed too. bnxt_vnic_is_active() only checks vnic_info[0],
which can stay active if this queue is not in its RSS table. In that
case net_dim() can schedule bnxt_dim_work(), and
bnxt_hwrm_set_ring_coal() sends HWRM_RING_CMPL_RING_CFG_AGGINT_PARAMS
with ring_id set to INVALID_HW_RING_ID.

NAPI is enabled here only because the reset will disable it again. Could
it stay disabled, with the reset path taught to cope with that? If not,
should the poll and DIM paths skip completion rings whose fw_ring_id is
INVALID_HW_RING_ID?

[Severity: Medium]
What happens if another queue is restarted before this reset runs?

At this point bp->rx_ring[idx] has no hardware rings.
bnxt_hwrm_rx_ring_free() and bnxt_hwrm_rx_agg_ring_free() have set
fw_ring_id to INVALID_HW_RING_ID, and in tph_mode the completion ring has
been freed too. The reset needs rtnl and the netdev instance lock, so it
cannot run while the caller still holds the netdev lock.

A restart of another queue Y in that window goes through:

bnxt_queue_start(Y)
  bnxt_set_vnic_mru_p5()
    bnxt_hwrm_vnic_set_rss_p5()
      bnxt_fill_hw_rss_tbl_p5()

bnxt_fill_hw_rss_tbl_p5() fills the indirection table with no validity
check:

    rxr = &bp->rx_ring[j];
    ring_id = rxr->rx_ring_struct.fw_ring_id;
    *ring_tbl++ = cpu_to_le16(ring_id);

Won't that program the dead queue's 0xffff ring ID into firmware?

If that succeeds, bnxt_set_vnic_mru_p5() also writes a non-zero MRU through
bnxt_hwrm_vnic_update(). That removes the clamp on vnic 0 and the other
VNICs that still steer to the dead queue.

If firmware rejects the table instead, starting the new Y fails. The core
then restarts the old Y, which makes the same call and fails the same way.
Y is then also left with no rings and a reset pending. Can this cascade
from queue to queue?

One caller that seems to hit this reliably is netdev_nl_bind_rx_doit(). It
binds several queues under one netdev_lock(). If the bind of queue N leaves
it dead, err_unbind calls net_devmem_unbind_dmabuf(), which restarts the
queues already bound. All of that runs under the same lock, before the
reset can run.

The commit message says:

    Until it runs, RX stays clamped on every VNIC that steers to the queue

and:

    Stop the TPH update at the first failed restart. The queue may have no
    rings until the scheduled reset runs, and restarting another queue would
    program them into the VNICs.

The continue -> break change only guards bnxt_tph_update(). Should
bnxt_queue_mem_alloc() or bnxt_queue_start() refuse or defer restarts while
a queue is in this state and the reset is still pending?

>  }
>  
>  static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222081921.2190218-1-pavan.chebbi%40broadcom.com
