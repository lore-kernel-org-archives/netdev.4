Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981645;
	b=3kS1bknoQEM334di0vBg/8h2TPf/gXtHwKU4mem39+JoBq1DSGrUQpLOmpMwhEDKQ9Kf
	 GKNFHXISWa+faZxBMvQclc6Dj7r3O02wMK9WK2/uLmomTPi6MaghMtsJMIF3zAg5cz7iH
	 IS1RU6pK2Ssw77sbXgjWw5lvqkO/+UEghO90T4PagYpDtkAOJ7SiCNTQ6D8iROYMmCNv+
	 Hu6MlacgNzSe99rWrLFsk0YJbiFNVURzkIHdX+QVYPN6SYDL9T0NuY9luQhEbSq6Mewv4
	 d9WPRkAh1fmCpBo5TNJ5QM2PH60f05w5/fhHNQV9acVPXhsDj3UTOYncwYNi5YfovpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981645;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WpHU+5zrniwoYzSo9iU/6pRUleNT8KZgnYMg9Qf+Y78=;
	b=Ls3DN+ziaHvrQvouvM2KiWqVYw6EU0MOdZa00DPXSs2/IZX1wH0QO+E19B1GpR59zCy8
	 +647TcOKr7oQoGVCjDE4bnqVWKXEf2XiO8hkDx5N+KwT5awi5m3bbg2gsFEh5qqfqpc/H
	 twpwHhOeeLS/hR5m9qD7A/QaKc2FarAuFnjG7EoCbaMkegT02L/CrrjxcsdExvg4Pp78X
	 7v6p2Um1G8b+pRYYFvLYe+eDZjWFP1PrinG6Yxcmg1vgJ+qpiheHzRjQ78rZrUAk5sTvY
	 YgnBrPXEFgzstkBM1vav/m3EmgMAlF3ughk8zRT9lMxJ7eaEajQ0az9IH1PgzvnButg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUuPycHM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70827606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUuPycHM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E6EF1F0093B;
	Fri, 11 Dec 2026 09:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981645;
	bh=WpHU+5zrniwoYzSo9iU/6pRUleNT8KZgnYMg9Qf+Y78=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LUuPycHMfqOR6Ay+7iQCr6SprblXhAcepL/+yYVSNY1iuf1Q6uGdTjrQZXBvmiXah
	 82NKMK/g48hE6zmteSLdrz9BcC2IF6bB1T8bpJE1EZxLlJefyqceyCRLCzLITJveIt
	 b4GdKf4ruzvTstrIT4uqbul5+tMOgdqkmhXS0kn7DfFxbza9jPzjt4k0qtPCdsjwI2
	 d073QXl5g+T+moPrqmMxVe9xcy2w7k3SAlptO69I5+riEaVx03pish3mSRGoiM+DZO
	 cMX1cb/S8xMmSIJ1ihq9zNpB+ubcrBsbcIvEwBrYTOnVIPikkJuCZzbOVBs9vzLxyh
	 LilhuL56iO9Rw==
Subject:
 Re: [PATCH net 2/3] bnxt_en: Unwind queue start when a VNIC update fails
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 09:34:04 +0000
Message-ID: <179698164416.3148.11607453727177260415@kernel.org>
In-Reply-To: <20261207093307.1598229-3-pavan.chebbi@broadcom.com>
References: <20261207093307.1598229-3-pavan.chebbi@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Restarting the saved queue, which this patch now uses as its
  recovery path, leaves the hardware RX ring and the driver's indices…
- [Medium] The patch adds a new route into netif_close() from
  bnxt_queue_start().
- [Low] The commit message describes only the VNIC-update failure.

--

bnxt_en: Unwind queue start when a VNIC update fails

When a VNIC MRU/RSS update fails at the end of bnxt_queue_start(), the
patch releases the new queue with bnxt_queue_stop() and returns the
error, so the core restarts the saved queue. If the saved queue itself
fails to start, the device is closed. Direct page pool recycling is now
enabled only after the last VNIC update succeeds.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 42a476540eeba..a4fd9ad54563a 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -16574,6 +16577,9 @@ static void bnxt_queue_mem_free(struct net_device *dev, void *qmem)
>  	struct bnxt *bp = netdev_priv(dev);
>  	struct bnxt_ring_struct *ring;
>  
> +	if (!rxr->page_pool)
> +		return;
> +
>  	bnxt_free_one_rx_ring_skbs(bp, rxr);
>  	bnxt_free_one_tpa_info(bp, rxr);
>  

[ ... ]

> @@ -16663,6 +16671,10 @@ static int bnxt_queue_start(struct net_device *dev,
>  	int i, rc;
>  	u16 mru;
>  
> +	/* The core can retry after a failed start closed the device. */
> +	if (!netif_running(dev))
> +		return -ENETDOWN;
> +
>  	rxr = &bp->rx_ring[idx];
>  	clone = qmem;
>  

[Severity: Low]
This isn't a bug, but should the commit message mention that this guard
also fixes the existing err_reset path? So do the page_pool check in
bnxt_queue_mem_free() above and the memset(clone, 0, sizeof(*clone))
before netif_close() further down.

Before this patch, err_reset called netif_close() when
bnxt_hwrm_rx_ring_alloc(), the CP or AGG ring alloc, or
bnxt_tx_queue_start() failed. bnxt_close()->bnxt_free_mem() then does:

	kfree(bp->rx_ring);
	bp->rx_ring = NULL;

After that, netdev_rx_queue_reconfig() calls ndo_queue_start(old_mem),
which dereferences &bp->rx_ring[idx]. It then calls
ndo_queue_mem_free(new_mem) on page pools and ring pages that
netif_close() had already freed.

That NULL dereference and double free date back to the commits that added
the err_reset/netif_close() path, such as fe96d717d38e ("bnxt_en: Extend
queue stop/start for TX rings") and 325eb217e41f / b6197b386677 ("bnxt_en:
bring back rtnl_lock() in the bnxt_open() path"). Neither is in the
Fixes: tags.

The commit message also says:

    so the ring is allocated and NAPI is enabled a second time.

Doesn't this understate the original bug? napi_enable_locked() has
BUG_ON(!test_bit(NAPI_STATE_SCHED, &val)), so the second start would hit
a BUG, not just enable NAPI again.

[ ... ]

> @@ -16724,21 +16735,41 @@ static int bnxt_queue_start(struct net_device *dev,
>  
>  		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, idx);
>  		if (rc)
> -			return rc;
> +			goto err_unwind;
> +	}
> +	rc = bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
> +	if (!rc) {
> +		bnxt_enable_rx_page_pool(rxr);
> +		return 0;
>  	}
> -	return bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
>  
> -err_reset:
> -	netdev_err(bp->dev, "Unexpected HWRM error during queue start rc: %d\n",
> +err_unwind:
> +	/* The saved queue cannot be unwound again, so close the device. */
> +	if (clone->saved_queue)
> +		goto err_close;

[Severity: Medium]
Can this reach netif_close() without RTNL held?

ndo_queue_start is not always called under RTNL.
netdev_nl_bind_rx_doit() takes only the instance lock through
netdev_get_by_index_lock(). The io_uring zcrx register and close paths
reach netif_mp_open_rxq() and netif_mp_close_rxq() with only the netdev
instance lock as well.

netif_close()->netif_close_many()->__dev_close_many() starts with
ASSERT_RTNL(). It then runs the NETDEV_GOING_DOWN/NETDEV_DOWN notifiers
and rtmsg_ifinfo(), all of which assume RTNL is held.

Before this patch, a VNIC failure only returned rc. This adds a new way
into netif_close():

netdev_nl_bind_rx_doit()
  ...
  netdev_rx_queue_reconfig()
    ndo_queue_start(new_mem)   VNIC update fails, err_unwind
    ndo_queue_stop(new_mem)    via bnxt_queue_stop()
    ndo_queue_start(old_mem)   VNIC update fails, saved_queue is true
      netif_close(dev)

The earlier patch in this series, which takes RTNL in bnxt_tph_update(),
says other callers of the queue restart path hold only the instance lock.
The older err_reset->netif_close() path has the same gap. Would
scheduling a reset with bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT)
avoid closing the device from queue ops here?

> +
> +	bnxt_queue_stop(dev, qmem, idx);
> +	netdev_err(bp->dev, "Queue start failed rc: %d, released the new queue\n",
>  		   rc);
> +	return rc;

[Severity: High]
After this returns the error, the core restarts the saved queue with
ndo_queue_start(qcfg_old, old_mem). Will the restarted hardware ring and
the driver's indices match?

bnxt_queue_stop() filled old_mem with memcpy(qmem, rxr, sizeof(*rxr))
from the live ring. Its rx_prod, rx_agg_prod, rx_sw_agg_prod and
rx_next_cons are therefore mid-ring values. bnxt_queue_start() copies
them back:

	rxr->rx_prod = clone->rx_prod;
	rxr->rx_agg_prod = clone->rx_agg_prod;
	rxr->rx_sw_agg_prod = clone->rx_sw_agg_prod;
	rxr->rx_next_cons = clone->rx_next_cons;

It then allocates new hardware RX and AGG rings with HWRM_RING_ALLOC,
which has no starting index field. Finally it rings the doorbells with
the stale producer values.

Elsewhere the driver zeroes these indices whenever a ring starts fresh:
in bnxt_queue_mem_alloc(), bnxt_clear_ring_indices() and
bnxt_rx_ring_reset(). bnxt_tx_queue_start() does the same for TX.

bnxt_init_rxbd_pages() sets rxbd->rx_bd_opaque = prod, so the first
completion from the new ring carries opaque 0. bnxt_rx_pkt() would then
see cons != rxr->rx_next_cons and schedule a ring reset.

Two worse outcomes also seem possible.

With the default 511 entries in 512 slots, a saved rx_next_cons of 1
gives rx_prod & mask == 0. The hardware then sees an empty ring, and RX
on the queue stalls with no completion to trigger a reset.

With a smaller ring (for example ethtool -G rx 200, mask 255), the posted
window [rx_next_cons, rx_prod) may not wrap. In that case the hardware
first consumes slots 0..rx_next_cons-1. Those descriptors still hold DMA
addresses of buffers that were already passed to the stack or recycled
through the page pool.

Before this patch, the saved queue restart never got this far. Now it is
the intended recovery path. Should the indices be reset when the saved
queue is restarted?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207093307.1598229-1-pavan.chebbi%40broadcom.com
