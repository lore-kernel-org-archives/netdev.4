Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274351;
	b=z+7JDETKs4e8prz4B7Jollg+tKUQFHq5FsXFiBHwvKQPLFgYkvXWeZ49AfKRJGS659kX
	 2YYI8LA7TqNxIa8Uvu50sHZ7LmGQ8P0P91GTU1PRLP0YZv9XFAgn6eawbYummxAOdkak5
	 MKTwe4QO3wFflGHhpTsiYc5ps/XfswCBHSmqrxKVqCBN9LqVEhBmgHHwqbalBBQw5GTRD
	 jV/KwhVXmvybmrIK1iQBGRv3j7q8toVoNOyiB8rLHnjTQyZfQ6dTQdHjBO56LYMvHTAFT
	 MyJ30PFXZMJfh/up7R7kPiubSAqew0a2R1IGyD4HnZDwJvRcFCfuwmxsIArY0Fb9/Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274351;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tg8akB7Y+anl69fFJNYbHlgM6Rl7Yg6JFwWhEz3cGNQ=;
	b=r+1bikPZXP2hoyG0Kl5dsn31ea59F0v0I99daRU6ojFqt03jUAcjSRjnFmvpFX95jwM2
	 8pWz/Te4v1CJHatSy0PJrhZiIu01PWJyVplOz1V6Xm45L/rS66kZbUJDRoCe2FjYaP/Vf
	 GD9pUiA7XV8AHDEaISVAq3yUhx8AZhezIs5DX0l1TBhG42SYC2GmYJJE9Pl+EUGAjIqER
	 F8LlKbJhm0yCA34CQ4X47c9nFq5jh506Ma9V5CZXHsMyJPjdBuLctxUz6JhOAqZ4ZEZka
	 LQEvBN/hZYYw8ZKnlP1CZNTCYJPgCaKj5Js/rQ0JiRiQLxpfrXREwEYMze3Nq5TDVzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8g5agRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9339606A338
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 08:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8g5agRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06C161F000D9;
	Sat, 26 Dec 2026 08:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274351;
	bh=tg8akB7Y+anl69fFJNYbHlgM6Rl7Yg6JFwWhEz3cGNQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C8g5agRpwbrCB805os9IqmQe9ZdI7v0bH40ruaOlvBJlzWwv+wfc4xvVT0uURji+y
	 Kj7fhcxrcTrmbYEaMviTi4VpI4kU5jNhJpSvmqPHREEizOYVir2LkxHwrbZnboiIxM
	 cd2RP1nqMwHqBxVCK3WPjtrLOz4Suv47bW7cnF+ZSD/Y+ICXQUW98v8QVHOIePygU4
	 WCbwSzGX+9lmK/tfLm5uXqR66BMzb0gPUeP2CqAgDYGPEYKQFZwyR7uo72ccNT+vTo
	 VVgzfjYHh0bIkKr6+eplcP4iqS9dL2ONVoC4Zi0CaPT/9Krh3AKoznsAHNydZZqNK0
	 7k9JG5hu68VgA==
Subject: Re: [PATCH net v3 3/4] bnxt_en: Propagate MRU update errors in queue
 stop and start
From: netdev-bot+sashiko@kernel.org
To: pavan.chebbi@broadcom.com
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com
Date: Sat, 26 Dec 2026 08:39:10 +0000
Message-ID: <179827435055.179043.2575475647011519218@kernel.org>
In-Reply-To: <20261222081921.2190218-4-pavan.chebbi@broadcom.com>
References: <20261222081921.2190218-4-pavan.chebbi@broadcom.com>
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

- [Low] The saved-queue failure unwind in bnxt_queue_start() turns NAPI
  back on after bnxt_queue_stop() has done its final DIM cancel.

--

bnxt_en: Propagate MRU update errors in queue stop and start

This commit makes bnxt_set_vnic_mru_p5() return VNIC_UPDATE errors and
restore the cached MRU on failure. It also merges the VNIC MRU
programming into bnxt_set_queue_vnics_mru(). Queue stop now logs and
schedules a reset when the clamp fails, queue start uses the unwind path
when an MRU update fails, and a second DIM work cancel is added after
NAPI is disabled.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 239db05c169c0..33622c924fa72 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c

[ ... ]

> @@ -16828,15 +16849,7 @@ static int bnxt_queue_start(struct net_device *dev,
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
>  	if (!rc) {
>  		bnxt_enable_rx_page_pool(rxr);
>  		return 0;

[ ... ]

> @@ -16913,6 +16930,11 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
>  	 * after seeing the completion.
>  	 */
>  	napi_disable_locked(&bnapi->napi);
> +	/* The first VNIC can stay active, either because its clamp failed or
> +	 * because the queue is not in its RSS table, so NAPI may have
> +	 * scheduled the DIM work after the first cancel.
> +	 */
> +	cancel_work_sync(&cpr->dim.work);

[Severity: Low]

Is this second cancel_work_sync() really the last one on the
bnxt_queue_start() unwind path?

Take the case where a new queue fails to start and the restart of the
saved queue also fails. bnxt_queue_start() then reaches err_release with
clone->saved_queue set. After bnxt_queue_stop() returns, the unwind
enables NAPI again:

drivers/net/ethernet/broadcom/bnxt/bnxt.c:bnxt_queue_start() {
    ...
err_release:
	saved = clone->saved_queue;
	bnxt_queue_stop(dev, qmem, idx);
    ...
	bnapi->in_reset = true;
	rxr->rx_next_cons = 0xffff;
	napi_enable_locked(&bnapi->napi);
	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
    ...
}

At poll_done, bnxt_poll_p5() decides whether to call net_dim() by
looking at VNIC 0 only:

	if (cpr_rx->cp_ring_type == BNXT_NQ_HDL_TYPE_RX &&
	    (bp->flags & BNXT_FLAG_DIM) && bnxt_vnic_is_active(bp)) {
		...
		net_dim(&cpr->dim, &dim_sample);

bnxt_vnic_is_active() checks vnic_info[0].fw_vnic_id and the cached
mru. It does not check bnapi->in_reset.

The commit message says vnic_info[0].mru can stay non-zero in two cases:
its clamp failed, or the queue is not in VNIC 0's RSS table. The second
case is the usual devmem/zcrx setup.

Could NAPI then queue bnxt_dim_work() again before the scheduled reset
reaches bnxt_hwrm_ring_free()->bnxt_cancel_dim()?

If the work runs first, bnxt_dim_work()->bnxt_hwrm_set_ring_coal() sends
HWRM_RING_CMPL_RING_CFG_AGGINT_PARAMS for the released queue. In TPH
mode, bnxt_queue_stop() has already freed rx_cpr through
bnxt_hwrm_cp_ring_free(). bnxt_cp_ring_for_rx() then returns
INVALID_HW_RING_ID, and firmware rejects the command with an HWRM error
in the log.

The effect seems limited to that one stray command, because the reset's
close path cancels the work before anything is freed. The unwind came
from the previous patch in this series ("bnxt_en: Unwind queue start
instead of closing the device"), and this patch now sends MRU update
failures through it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222081921.2190218-1-pavan.chebbi%40broadcom.com
