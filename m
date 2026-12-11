Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981646;
	b=t//PM5Cc5hQ8qxM3DyWbto+91C7PTfZDVghs64Tm/h43eTM8yvdawb4wr0vDdss7drDz
	 0TRys3lY9/Ajksxex/FccQ+k1EKy0ISp4xGfTKYNExMIdheHuV97o9msDLZKFQCEaKfQU
	 Ixr9niJ/AwMn9h37Jc/ZMnOxQB8LwOKPEnwHS8hZDfo3R9YaZEUrkRqtekWaAlExcSRRr
	 4gKcbRHmICrw4ne1aAlxDW2kCql91SlszfLQH62DtMr6ZMOjkbJaIlGKsqfpBd8ZCdqQg
	 gXxT78cx+J4ur5lBz/3zR2zwKK9ba+4ySH0IMlbwMFYoZOGcIZLT5AfUG+LqQSz4MOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981646;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pcz37/vgjWdBAr4RhIaxg9EF3XJGi/MAJj/3jVIWSMM=;
	b=AGpzdysore5wzVl0YbXA692pEP9g4XvuCOO3ySdYuWZCf2a1XzDogRpcGeK6yySHckin
	 TSOLF+Qz88fogekSKCXhW+ySRA0RTQ7DGOwT0HapAJIgq608dFSmZnEJgvBD7WDbZPxq0
	 KwHt/46E6FFlc/YxttHSyBFOjgwK5+NIKkZAZb4poJzZSuLYIEG0e+sBcN6962v8Dnepe
	 leSSlvmH7gcADGzW2LIlw1sZ853Qv+vxRAG2oES86CqUzebUTcXnB6689RsixbJ2f33Qj
	 7OPj3bQsZ37ZPZkMX6nyum2dDYgz3JoJ3iSNHegzHyiypAAgMMKITGZbRLyOD18XzQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbsTBoEZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9010F606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbsTBoEZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F981F00A04;
	Fri, 11 Dec 2026 09:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981646;
	bh=pcz37/vgjWdBAr4RhIaxg9EF3XJGi/MAJj/3jVIWSMM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cbsTBoEZ+dF9lerQpgJ82TsRAyDtHED9daSpkHFiygVz0v3bBU7sbUGqSv9aDpZWP
	 DwJlsyMnZi8tn17niGhSkfVx4C6b4tpGtLho84vLInEWhX7qtn3F/n9AyJCp5//yeu
	 x2YRLowoEiAIfU8rYuwzmmVH/3VeLWsE8lI2Vw1ifD5vcT5Qp12Ik/l25Z54ZWxijk
	 48pM5snwsRo3V4p/rH3Tm+EsqhlZkm9J9gNllrTHRQPq53ptO0z18TWox4Zm3X2bEM
	 0eenpmAKNVELL40cQTO6RKYroARU+LJVkpo/XFGKnEFBCcuojTgHjPSksygP8hY5j3
	 pVzVbpsVVr5sg==
Subject: Re: [PATCH net 3/3] bnxt_en: Propagate MRU update errors in queue
 stop and start
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 09:34:05 +0000
Message-ID: <179698164533.3148.1760599610846519764@kernel.org>
In-Reply-To: <20261207093307.1598229-4-pavan.chebbi@broadcom.com>
References: <20261207093307.1598229-4-pavan.chebbi@broadcom.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In bnxt_set_vnic_mru_p5()
  (drivers/net/ethernet/broadcom/bnxt/bnxt.c), the new err_mru path runs…
- [Medium] bnxt_en: bnxt_queue_start() calls netif_close() without RTNL
  lock

--

bnxt_en: Propagate MRU update errors in queue stop and start

This patch makes bnxt_set_vnic_mru_p5() return the VNIC_UPDATE error and
restore the cached MRU when an update fails. It also replaces
bnxt_set_rss_ctx_vnic_mru() with bnxt_set_queue_vnics_mru(), which covers
the driver VNIC array as well. bnxt_queue_stop() still releases the queue
when clamping fails, but now logs the failure and schedules a reset.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index a4fd9ad54563a..ead8cac195ad4 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -11185,9 +11185,11 @@ static bool bnxt_vnic_has_rx_ring(struct bnxt *bp, struct bnxt_vnic_info *vnic,
>  static int bnxt_set_vnic_mru_p5(struct bnxt *bp, struct bnxt_vnic_info *vnic,
>  				u16 mru, int rxr_id)
>  {
> +	u16 old_mru = vnic->mru;
>  	int rc;

[ ... ]

>  	vnic->mru = mru;
> -	bnxt_hwrm_vnic_update(bp, vnic,
> -			      VNIC_UPDATE_REQ_ENABLES_MRU_VALID);
> +	rc = bnxt_hwrm_vnic_update(bp, vnic, VNIC_UPDATE_REQ_ENABLES_MRU_VALID);
> +	if (!rc)
> +		return 0;
>  
> -	return 0;
> +	netdev_err(bp->dev, "hwrm vnic %u set mru failure rc: %d\n",
> +		   vnic->vnic_id, rc);
> +err_mru:
> +	vnic->mru = old_mru;
> +	return rc;
>  }

[Severity: Medium]
With this change, a HWRM_VNIC_UPDATE failure while restarting the
saved queue (clone->saved_queue set) now goes to err_close, which
calls netif_close(dev). Is RTNL guaranteed to be held at this point?

netif_close() goes through netif_close_many() into
__dev_close_many(), which does ASSERT_RTNL(). It then runs the
NETDEV_GOING_DOWN and NETDEV_DOWN notifiers and
dev_deactivate_many(), walks dev->close_list, and sends
rtmsg_ifinfo(). All of that relies on RTNL for serialization.

The memory provider paths that reach bnxt_queue_start() through
netdev_rx_queue_reconfig() appear to hold only the instance lock:

  netdev_nl_bind_rx_doit() uses netdev_get_by_index_lock()
  netdev_nl_sock_priv_destroy() takes netdev_lock(dev) around
    net_devmem_unbind_dmabuf()
  io_zcrx_ifq_register() and io_close_queue() take netdev_lock()
    around netif_mp_open_rxq() and netif_mp_close_rxq()

If firmware fails the MRU restore during a devmem or io_uring zcrx
bind or unbind, the RTNL assertion fires. The device is also closed
without RTNL, so this can race with a concurrent close, unregister,
or notifier registration. That risks close_list corruption or
worse.

The err_reset path from the previous patch already has the same
problem for ring allocation failures. This patch adds VNIC_UPDATE
failures as a new, firmware-driven way into it.

Could the close be deferred to bnxt_sp_task(), which can take
rtnl_lock(), instead of calling netif_close() directly from
ndo_queue_start()? Or is there something that guarantees RTNL in
all of these callers that I am missing?

[Severity: Medium]
When the request is a clamp to 0, does restoring old_mru here reopen the
NAPI DIM gate?

bnxt_queue_stop() calls bnxt_set_queue_vnics_mru(bp, 0, idx). If
HWRM_VNIC_UPDATE fails for bp->vnic_info[0], vnic_info[0].mru goes back
to its old non-zero value. The NAPI poll paths read that field without a
lock and treat it as the "VNIC is disabled" signal:

bnxt_vnic_is_active() {
	struct bnxt_vnic_info *vnic = &bp->vnic_info[0];

	return vnic->fw_vnic_id != INVALID_HW_RING_ID && vnic->mru > 0;
}

bnxt_poll() and bnxt_poll_p5() call net_dim() only while that check
returns true:

	if ((bp->flags & BNXT_FLAG_DIM) && bnxt_vnic_is_active(bp)) {
		...
		net_dim(&cpr->dim, &dim_sample);

Before this patch, vnic->mru = 0 was set and never restored. The gate
therefore closed even when firmware rejected the update.

After a failed clamp, bnxt_queue_stop() still carries on with:

	/* Make sure NAPI sees that the VNIC is disabled */
	synchronize_net();
	...
	cancel_work_sync(&cpr->dim.work);
	bnxt_hwrm_rx_ring_free(bp, rxr, false);
	...
	napi_disable_locked(&bnapi->napi);

NAPI stays enabled until napi_disable_locked() and does run in that
window. HWRM_RING_FREE completions are handled in NAPI, and firmware may
still be steering packets to the ring because the clamp failed.

Can NAPI call net_dim() and queue a new cpr->dim.work after
cancel_work_sync() has already returned?

If it can, bnxt_dim_work()->bnxt_hwrm_set_ring_coal() sends
HWRM_RING_CMPL_RING_CFG_AGGINT_PARAMS with ring_id set to
bnxt_cp_ring_for_rx(bp, rxr). In tph_mode, bnxt_queue_stop() frees that
completion ring with bnxt_hwrm_cp_ring_free(), which sets fw_ring_id to
INVALID_HW_RING_ID. The command would then target a freed or invalid
ring, or race with the next bnxt_queue_start() reallocating it.

Nothing cancels the stray work until the scheduled reset reaches
bnxt_close_nic()->bnxt_disable_napi().

Should vnic->mru stay at 0 when a clamp fails, with old_mru restored only
when mru is non-zero?

[ ... ]

> @@ -16773,16 +16784,20 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	struct bnxt *bp = netdev_priv(dev);
>  	struct bnxt_rx_ring_info *rxr;
>  	struct bnxt_cp_ring_info *cpr;
> -	struct bnxt_vnic_info *vnic;
>  	struct bnxt_napi *bnapi;
> -	int i;
> -
> -	for (i = 0; i < bp->nr_vnics; i++) {
> -		vnic = &bp->vnic_info[i];
> +	int rc;
>  
> -		bnxt_set_vnic_mru_p5(bp, vnic, 0, idx);
> +	rc = bnxt_set_queue_vnics_mru(bp, 0, idx);
> +	if (rc) {
> +		/* Release the queue even so. A caller that is tearing down a
> +		 * memory provider unmaps its buffers as soon as this returns,
> +		 * so the ring must stop posting them. Firmware may still steer
> +		 * to the released ring, which the reset recovers.
> +		 */
> +		netdev_err(bp->dev, "queue %d: MRU clamp failed rc: %d, releasing anyway and scheduling reset\n",
> +			   idx, rc);
> +		bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT);
>  	}
> -	bnxt_set_rss_ctx_vnic_mru(bp, 0, idx);
>  	/* Make sure NAPI sees that the VNIC is disabled */
>  	synchronize_net();
>  	rxr = &bp->rx_ring[idx];

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207093307.1598229-1-pavan.chebbi%40broadcom.com
