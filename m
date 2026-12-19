Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670202;
	b=chUEab2ka5jeHVmZxK5YRtHFIA/6VpreCcE0LxZCBRHH6Vlizf5sN9OqkKwbY1UxokAS
	 0QsHsy7f/0O4HwGiGUfTRnzWt5HBOLtcT28I/OtdUBjCShBEl3GbyUw8NNq8H5mCr6t9M
	 o9ZV0qgBXSQ7r7y9NCoHR6su+MHSEKWSOPZyMBOHX3jO1pfRrVXtLNT1qBBOA04plNxo8
	 Ci048fk0I+cHkzc/o0Hue+PUCPpOJauPpj1bctniOpM8ULBd+u8OUBGzPYPp+Nc9UflaS
	 pkdMkkPBAYJfVrnfsxVlsWzsBm+S8tytfcpOrNG1qMs7iX5Rbxu4okPGaSxY4a6AWxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670202;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vaYsWZ3H6yEg2tcPDw/Ku96okxUT4M05436Rf7i3bU0=;
	b=GjLolBy+k946MN7i2v0rQtIJIlMlfPZisnwnKptp/C0h6TUtvK2cHrQ8211MUV0fzxhO
	 ZfQ/7jVfeGeKJ7Ge3MPbmZEqfNSlunx2NPDslfLq2x8fLVNLAc540Xr8v+j063I8Lad+0
	 Lr4zchKhXewf9gJEi6s5N8AwUk/GOuipEEaOBMAdt0Py5wbN5n/vLfGb3xfzeP9TcGrHD
	 xTg0n7T0/qc/7MvTIBSEsQTmwHXgJj69Jb++LyfZnk+CYlNB/BcTatIe6NMW3UjtqfRiV
	 Dm0mLKwHuoFtqvU+9WvQ2/FmeYR0Dn9CN5/TkL1J4AXdUStTeVv99Sssa/7CefpDxgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADfRZKR4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1511606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADfRZKR4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D93D31F000DB;
	Sat, 19 Dec 2026 08:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670202;
	bh=vaYsWZ3H6yEg2tcPDw/Ku96okxUT4M05436Rf7i3bU0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ADfRZKR4ceHBGeq9PlboDii4ySF2DU5IXHDWuXSb5l+L++HV1Gh4NSPuX11PqJU7H
	 /HhEd0zkuJzDqeuUjiyCo8imjPr/l2H8HkUHniCQ0mDxJ70/pq/J22v5Dz2roCluwv
	 hhrFmQLsfxnnPNwTsE+7SvaPFC8p5R0wOcFU3Xc3sc4I3S/C5rpa37YlQAXkZDXtvu
	 hh3Zrumvr5hz3yaYS/O6eav1aJaib/z9L4um46Tw+2iGzhIR5+fgdzVei/xt/+iwEr
	 pBcBU65trtNXWdURqpBeAQdiRVT/VWpCCSGwdd/PF4pywGAlGbj2sYQ1YtY5upDGN7
	 grUSiNv+4/h4Q==
Subject: Re: [PATCH net v2 1/2] bnxt_en: Unwind queue start instead of closing
 the device
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Sat, 19 Dec 2026 08:50:01 +0000
Message-ID: <179767020141.3147.14466049034881164767@kernel.org>
In-Reply-To: <20261215083039.1804054-2-pavan.chebbi@broadcom.com>
References: <20261215083039.1804054-2-pavan.chebbi@broadcom.com>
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

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch adds a new error policy: release the new queue,
  return an error and let the core restart the saved queue.
- [Medium] bnxt_en: deferred reset retains zcrx page_pool past
  io_zcrx_unmap_areas()
- [Medium] bnxt_en: subsequent queue restarts program INVALID_HW_RING_ID
  into RSS tables

--

bnxt_en: Unwind queue start instead of closing the device

On any failure, bnxt_queue_start() now releases the new queue with
bnxt_queue_stop() and returns the error, so the core restarts the saved
queue. Before this change, the driver either called netif_close() or
left the new queue running. When the saved queue is restarted, its
buffers are posted again from index 0. If that restart also fails, a
reset is scheduled.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index a69c8eb940636..dbab1cae72bc9 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -16745,6 +16755,21 @@ static int bnxt_queue_start(struct net_device *dev,
>  	bnapi = rxr->bnapi;
>  	cpr = &bnapi->cp_ring;
>  
> +	/* The saved queue was stopped with its ring partly consumed, but the
> +	 * new hardware ring starts at index 0. Post its buffers again from
> +	 * index 0, as bnxt_rx_ring_reset() does.
> +	 */
> +	if (clone->saved_queue) {
> +		bnxt_free_one_rx_ring_skbs(bp, rxr);
> +		rxr->rx_prod = 0;
> +		rxr->rx_agg_prod = 0;
> +		rxr->rx_sw_agg_prod = 0;
> +		rxr->rx_next_cons = 0;
> +		rc = bnxt_alloc_one_rx_ring(bp, idx);
> +		if (rc)
> +			goto err_reset;
> +	}
> +

[Severity: Medium]
When the restart of the saved queue also fails, this branch leaves
the old page pool, and the netmems still posted on its rings,
installed in bp->rx_ring[idx]. bnxt_queue_mem_free() then returns
early on the zeroed copy, so the pool is only released when the reset
task runs. Is that safe when the caller is tearing down a memory
provider?

Consider io_uring zcrx teardown:

io_close_queue()
  netdev_lock(netdev)
  netif_mp_close_rxq()
    __netif_mp_close_rxq()
      netdev_rx_queue_reconfig()
        bnxt_queue_start(new_mem)    /* fails */
        bnxt_queue_start(old_mem)    /* fails again */
          memset(clone, 0, ...)
          bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT)
        bnxt_queue_mem_free(old_mem) /* page_pool NULL, returns */
  io_zcrx_unmap_areas(ifq)
  netdev_unlock(netdev)

io_close_queue() still holds the instance lock, so the reset cannot
run before io_zcrx_unmap_areas(). __io_zcrx_unmap_area() clears
area->is_mapped, sets every niov DMA address to 0 with
net_mp_niov_set_dma_addr() and unmaps the sgtable or dmabuf. At that
point bp->rx_ring[idx].page_pool still points at the zcrx pool and
the AGG ring still holds its niovs.

When the reset runs, bnxt_close_nic() reaches
bnxt_free_one_rx_agg_ring(), which returns those niovs through
page_pool_recycle_direct_netmem(). For a kern_readable area,
io_pp_zc_init() leaves pool->dma_sync set, so
__page_pool_dma_sync_for_device() syncs DMA address 0 whenever
dma_dev_need_sync() is true.

It gets worse if another reconfiguration of queue idx gets in after
netdev_unlock() but before the reset task takes the locks. Since
rxq->mp_params is already cleared, the core treats it as a plain
queue. However, bnxt_queue_stop() saves the retained zcrx pool into
old_mem. If the new queue fails to start again, the saved_queue
branch calls bnxt_alloc_one_rx_ring() on that pool.
io_pp_zc_alloc_netmems() hands out niovs from the unmapped area
without checking area->is_mapped, and bnxt writes rx_bd_haddr = 0
into the RX AGG descriptors. The NIC would then DMA to address 0 or
take an IOMMU fault.

The follow-up "bnxt_en: Propagate MRU update errors in queue stop and
start" does not change this.

Could the double failure branch release the provider netmems and
destroy the pool before returning, so that nothing references the
provider once netif_mp_close_rxq() returns? Or should the driver
refuse further starts of this queue until the reset has run?

[ ... ]

> @@ -16787,21 +16811,42 @@ static int bnxt_queue_start(struct net_device *dev,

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

[Severity: Medium]
After this branch returns, bnxt_queue_stop() has freed the HW RX and
AGG rings, and the RX completion ring under bp->tph_mode. That leaves
bp->rx_ring[idx].rx_ring_struct.fw_ring_id at INVALID_HW_RING_ID,
and recovery is left to BNXT_RESET_TASK_SP_EVENT. What stops other
queue restarts from running before that reset?

bnxt_tph_update() runs from bnxt_sp_task() with netdev_lock(bp->dev)
held, on the same work item that services the reset event. When
netdev_rx_queue_restart() fails, it logs the error and continues
with the next ring. The reset therefore cannot run until the loop has
worked through every remaining ring.

For each of those restarts, bnxt_set_vnic_mru_p5() calls
bnxt_hwrm_vnic_set_rss_p5() and bnxt_fill_hw_rss_tbl_p5(). These
copy rxr->rx_ring_struct.fw_ring_id and bnxt_cp_ring_for_rx() of
every ring into vnic->rss_table, including 0xffff for the failed
ring, and send HWRM_VNIC_RSS_CFG.

If firmware accepts that table, bnxt_set_vnic_mru_p5() restores a
non-zero MRU and calls bnxt_hwrm_vnic_update(). The shared VNIC is
then unclamped while its RSS table steers to a ring with no HW ring
behind it. That contradicts the commit message, which says RX stays
clamped on every VNIC that steers to the queue until the reset runs.
If firmware rejects the table, every later restart fails on both the
new and the saved queue. Each remaining ring then lands in this
double failure branch in turn.

The same applies to a netdev_rx_queue_reconfig() or RSS update from
another caller that gets in before the reset task takes RTNL and the
instance lock.

The follow-up "bnxt_en: Propagate MRU update errors in queue stop and
start" only checks vnic->fw_vnic_id against INVALID_HW_RING_ID. It
leaves bnxt_tph_update() and bnxt_fill_hw_rss_tbl_p5() as they are.

Would it make sense to mark the device as needing a reset, so that
further queue starts and RSS updates bail out until it has run? The
alternative would be to keep rings without a HW ring out of the RSS
table.

[Severity: High]
Can this path restart a queue that a memory provider still backs, just
before the provider's buffers are DMA-unmapped?

Consider io_uring zcrx close or devmem unbind:

io_close_queue()
  netif_mp_close_rxq()
    __netif_mp_close_rxq()
      memset(&rxq->mp_params, 0, sizeof(rxq->mp_params));
      netdev_rx_queue_reconfig()
        ndo_queue_mem_alloc(new_mem)    /* plain page pool */
        bnxt_queue_stop(old_mem)        /* saved_queue = true */
        bnxt_queue_start(new_mem)       /* an HWRM step fails */
          err_release:
            bnxt_queue_stop(new_mem);
            return rc;
        err_start_queue:
          ndo_queue_start(old_mem)

When ndo_queue_start(old_mem) runs, clone->saved_queue is set. The new
saved_queue branch near the top of bnxt_queue_start() then calls
bnxt_alloc_one_rx_ring(), which posts fresh buffers from rxr->page_pool.
That pool is still the old one, with the zcrx or devmem provider
attached.

The rest of bnxt_queue_start() then:

- allocates the HW RX and AGG rings again,
- writes the doorbells,
- enables NAPI,
- restores the VNIC MRU.

At that point the queue is live and receiving into provider niovs.

Back in __netif_mp_close_rxq(), the only reaction to the failure is a
warning:

	WARN_ON(err && err != -ENETDOWN);

io_close_queue() then unmaps the areas whatever the result was:

		if (ifq->if_rxq != -1)
			netif_mp_close_rxq(netdev, ifq->if_rxq, &p);

		scoped_guard(mutex, &ifq->pp_lock)
			io_zcrx_unmap_areas(ifq);

Wouldn't the NIC keep writing received packet data into IOVAs that were
just unmapped? Later NAPI refills from the same pool would also post
dma_addr == 0. Because rxq->mp_params was already cleared, the core no
longer records that a provider is in use on this queue.

Before this patch, the restart could not quietly re-arm the provider
queue:

- after a VNIC failure the new queue stayed running, and the restart
  hit the BUG_ON() in napi_enable_locked();
- an HWRM failure called netif_close().

The follow-up commit "bnxt_en: Propagate MRU update errors in queue stop
and start" does not appear to fix this. It says a provider teardown
caller "unmaps its buffers as soon as ndo_queue_stop() returns and does
not check the result". The restore path still re-posts provider buffers
for that same caller.

One option is for the driver, or the core, to refuse to re-arm a saved
queue whose page pool has a memory provider that rxq->mp_params no
longer records. The queue would stay stopped with a reset scheduled,
as the double failure branch already does. Would that work?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215083039.1804054-1-pavan.chebbi%40broadcom.com
