Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051529;
	b=AVqSRwuKHFAhxGEDey2GbOVsT89nZ5GoIlcMiTANObRZAB3hqBr66PkZe3slASbPhTK/
	 7f+FD0AMZ0u0pAdbOTL86Rcz0tfIZ0z/OPRlPLbM2wOXudSpXgdNsfhtO1UwkVvgILKxM
	 UKIBJ6h5V55rDa/1eEQZ+/b7uyIh7UKa1DVo9HUH+H0T1uyJERye41q4OVhpOFfgAhNo2
	 q4Peq//i4ow5q06x10icqjMErHIANpR9jGJLPoIPtJdn5oHPGdrpCJNodLhcH3GatJA/R
	 52M17JHV6zrQh8krPkG/w6e4Vezm6bkT/Wh6fPZjgK0CoPOSrqHAS2dL83BVcVkzubw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QJuIM4ocqabfgekqzkZEeRijbLuxHahDuBe6GxDOe/I=;
	b=VG4pcB6vZh3QrARZ4SRGCK4QrW8xd9dydWiRbPMF7emZMfqRJP1jCCSF9H0nXiKH95Ca
	 HxOmhGIkMibJ1Tf+/UB8CmyX0IwqNM8LWh5nuYHo246GocRjHdjrIwEBORWOsxvTUQL2/
	 LK945HfosRx8U7NtlwrN8C6fFtID1nNuhRzKY0YvIHD3aZBBxt0WiS4k3BRF2WGxV+LWZ
	 bhEeU7FxKeSu6H+wWaMoD3hUNnO2/XVVHiovT+HWwGsHyAeR6JzrrR4i10FAHltXUazxK
	 TjiTQ9Fie0HVKISjQ2J9wWmnUKbeB6DYoYJ1C8AdZIBQD/Irh9FFnZ9dCRfTVjTqmzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EEkm8pi3;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB087606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 18:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB087606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EEkm8pi3
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso1147912a91.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 10:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1798051528; x=1798656328; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QJuIM4ocqabfgekqzkZEeRijbLuxHahDuBe6GxDOe/I=;
        b=EEkm8pi3WoNMIehFj6pHSn6H0hUokQVIXHvD4MkkiZdMjkKPQMnmaZWw+RuP+ZnAnp
         KtKlskuN5qbD2uxWEzrOM6QTwLh+T66Uhd7JY6vAS2dOfo8kTs3c+Abms8GZSpEk7aOn
         unM8QzUwTMH7VREm3Zj0htlVPYRd/V3G/tSnXppGX1kwh+y58fnTBkLxNpCc/BozuAOr
         JfdMjQxuTUVp1TX2+o5Uo72xXTi/cAEM2wtOOShKGpjiM+mzfWoNid/ZXdfyCndCBSqD
         eIzzozIg6xbm0XF5/mGzUITzLscGjpnWE5ruD2um/Eo2tSR3sAFwsho5frUriQeWcHoK
         0yiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051528; x=1798656328;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QJuIM4ocqabfgekqzkZEeRijbLuxHahDuBe6GxDOe/I=;
        b=jAqoNvAqfgCR4F4/92rnxQHi1r8tqEQytKn2ML9k5aDXEFNgLPpJGT27Rx4qDvrGhs
         FLYOwMh1ZxTs0WgcQ4jZkGIsF3MtfxW9hx0kF8XKG78Zu1l5JQZ5KZF+ovY0AvC15707
         3qnT3xM0tlQlD1I7ovLI3+CTa5PldpIkdjPba2ukwJQFlWz/gMVEjuO8nBqZ2jPOy6OR
         pNW/WRewcosGo7dqpv3s634GGkEvBIp6hmcdRwnN/Qoxl8e92Wk5fjuu78DopLi9o3Gu
         JngXyEZDWQi93M5QOF6hsP1ICJlXA4OM8omcVTM5vg8BfYqRJz5LUXxO6Y44imGua65/
         MjJQ==
X-Forwarded-Encrypted: i=1; AL+hErHT2ogalkkfGuIzCe4mg0vPxEwYGa62Eegp/MxMS4opFYMb3CQ5fYpcvKWxHGnL3+H4KxlZSBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4idjbAmZQF4wOby4cd11bnqX//OQpi0Shcw/tdA0tkqyIUYV6
	t1Z/H6rftKjsxWgJBRVzziB+1wpWjFAUQcY1p88DiPmTFA5IiMXTQtXQYvHvH2l429c=
X-Gm-Gg: AZFdTZdx5x7IB+WY7g0VyE6LfISL9DegHH4Mz81l7GjcPb3oXGEmKZnUJuT0wyzQT+7
	oz9udHHOcdHrU/zfEqQ4uyEH8OeyZAdQQm2R86UjGz1GIIQK7rQFUvxuCRwvivPzC59iphiDE6h
	/dGy8TO1TlYQu8uxea2QTz+zZInNDiKBFG2BQsVjhY/nIP+6ndsF82NWPmkHSLZw6GxyAO4mW+8
	oba+/4sAsEw+mX1sZI+3CSFLqIEGknrLflIicr7ZVOeo61SAjq7Ho1JvGkfv0ioM0JvpyTnSghU
	rfgQ2XM8DNbfRn4yaRhmb9PugsXgUdyzarg3wnBABb9HXViwSuCqaeSxAXNssZYvRI18yaufyw9
	eDqiB7s7mAEsuGHSNDaVqL9w9wCqKNQxPGCFI+r+mRn+UPSJpdY7RrjPY2UWQTdkLbrUaYJW0ic
	7A1q4UFrrzbFUl0iV7ITOR8TLS8NyjCH0ROrUoQDuPxGIJ6FDRbkBqRTmayf0B38Ife8RdZ5s9k
	+V61pGFTlJP/fjKoNDJML1jm+JnhgFaUWx4wbo7AkFv76bRV7PnMUdR4rsWYAG1MelxFXFNESNj
	yHl+q+yqlTZw+2guQuTpeiZqrqXDd/k9JJpaXLPCFdmLFhzzDNl6t38X5zFD9CZX
X-Received: by 2002:a17:90b:5110:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3bbbb6b8c81mr5117132a91.48.1798051528140;
        Wed, 23 Dec 2026 10:45:28 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:5f::])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4264993fcsm10322050a12.28.2026.12.23.10.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:45:27 -0800 (PST)
Date: Wed, 23 Dec 2026 10:45:26 -0800
From: Joe Damato <joe@dama.to>
To: Pavan Chebbi <pavan.chebbi@broadcom.com>
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com, davem@davemloft.net,
	edumazet@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net v3 2/4] bnxt_en: Unwind queue start instead of
 closing the device
Message-ID: <aywWxlLo+WJ+ZyYa@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>, michael.chan@broadcom.com,
	kuba@kernel.org, andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com, davem@davemloft.net,
	edumazet@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com
References: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
 <20261222081921.2190218-3-pavan.chebbi@broadcom.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222081921.2190218-3-pavan.chebbi@broadcom.com>

On Tue, Dec 22, 2026 at 01:49:19PM +0530, Pavan Chebbi wrote:
> If a VNIC update fails at the end of bnxt_queue_start(), the function
> returns with the new RX ring allocated, NAPI enabled and the doorbell
> armed. The core then calls ndo_queue_start() again with the old queue
> memory, without a ndo_queue_stop() in between. The ring is allocated a
> second time, and napi_enable_locked() hits its BUG_ON() because NAPI is
> already enabled.
> 
> An earlier HWRM failure calls netif_close(), which needs RTNL.
> netdev_rx_queue_reconfig() holds only the netdev instance lock, so a
> caller that binds a memory provider, such as devmem bind or io_uring
> zcrx, hits the RTNL assertion in __dev_close_many().
> 
> Release the queue with bnxt_queue_stop() on any failure and return the
> error, so that the core restarts the saved queue. If the saved queue
> itself fails to start there is nothing left to restart. Keep the ring
> memory with the driver, clear the core's copy so that it is freed once,
> and schedule a reset. The reset closes and reopens the whole device.
> Until it runs, RX stays clamped on every VNIC that steers to the queue,
> and with shared rings its TX queue stays stopped.
> 
> Post the buffers of the saved queue again before restarting it. It was
> stopped with its ring partly consumed, while the new hardware ring
> starts at index 0, so the first completion would not match the
> expected index.
> 
> Enable direct page pool recycling only after the last VNIC update has
> succeeded, so that releasing a failed new queue does not disable
> recycling on a pool whose NAPI is running.
> 
> Stop the TPH update at the first failed restart. The queue may have no
> rings until the scheduled reset runs, and restarting another queue would
> program them into the VNICs.

a lot going on in one patch
 
> Fixes: 5ac066b7b062 ("bnxt_en: Fix queue start to update vnic RSS table")
> Fixes: 5dacc94c6fe6 ("bnxt_en: Update MRU and RSS table of RSS contexts on queue reset")
> Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
> Fixes: 325eb217e41f ("bnxt_en: bring back rtnl_lock() in the bnxt_open() path")
> Fixes: b6197b386677 ("Reapply "bnxt_en: bring back rtnl_lock() in the bnxt_open() path"")
> Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
> ---
>  drivers/net/ethernet/broadcom/bnxt/bnxt.c | 65 ++++++++++++++++++++---
>  drivers/net/ethernet/broadcom/bnxt/bnxt.h |  2 +
>  2 files changed, 60 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 3bc9e9f778c8..239db05c169c 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -14768,7 +14768,7 @@ static void bnxt_tph_update(struct bnxt *bp)
>  		if (err) {
>  			netdev_err(dev, "RX queue restart failed: err=%d\n",
>  				   err);
> -			continue;
> +			break;
>  		}
>  
>  		irq->tag = tag;
> @@ -16577,6 +16577,7 @@ static int bnxt_queue_mem_alloc(struct net_device *dev,
>  	clone->rx_sw_agg_prod = 0;
>  	clone->rx_next_cons = 0;
>  	clone->need_head_pool = false;
> +	clone->saved_queue = false;
>  	clone->rx_page_size = qcfg->rx_page_size;
>  	clone->rx_agg_bmap = NULL;
>  	clone->rx_tpa = NULL;
> @@ -16658,6 +16659,12 @@ static void bnxt_queue_mem_free(struct net_device *dev, void *qmem)
>  	struct bnxt *bp = netdev_priv(dev);
>  	struct bnxt_ring_struct *ring;
>  
> +	/* A failed start zeroes the clone. Driver has kept that ring
> +	 * memory and the reset will free it.
> +	 */
> +	if (!rxr->page_pool)
> +		return;
> +
>  	bnxt_free_one_rx_ring_skbs(bp, rxr);
>  	bnxt_free_one_tpa_info(bp, rxr);
>  
> @@ -16735,6 +16742,8 @@ static void bnxt_copy_rx_ring(struct bnxt *bp,
>  	dst->rx_agg_bmap = src->rx_agg_bmap;
>  }
>  
> +static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx);
> +
>  static int bnxt_queue_start(struct net_device *dev,
>  			    struct netdev_queue_config *qcfg,
>  			    void *qmem, int idx)
> @@ -16744,6 +16753,7 @@ static int bnxt_queue_start(struct net_device *dev,
>  	struct bnxt_cp_ring_info *cpr;
>  	struct bnxt_vnic_info *vnic;
>  	struct bnxt_napi *bnapi;
> +	bool saved;
>  	int i, rc;
>  	u16 mru;
>  
> @@ -16766,6 +16776,21 @@ static int bnxt_queue_start(struct net_device *dev,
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

i looked at bnxt_rx_ring_reset (as the comment above mentioned it). got me
wondering if it's worth refactoring the repeated logic above and in
bnxt_rx_ring_reset into its own helper instead of repeating it?

>  	/* All rings have been reserved and previously allocated.
>  	 * Reallocating with the same parameters should never fail.
>  	 */
> @@ -16800,7 +16825,6 @@ static int bnxt_queue_start(struct net_device *dev,
>  			goto err_reset;
>  	}
>  
> -	bnxt_enable_rx_page_pool(rxr);
>  	napi_enable_locked(&bnapi->napi);
>  	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
>  
> @@ -16810,21 +16834,47 @@ static int bnxt_queue_start(struct net_device *dev,
>  
>  		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, idx);
>  		if (rc)
> -			return rc;
> +			goto err_release;
>  	}
> -	return bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
> +	rc = bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
> +	if (!rc) {
> +		bnxt_enable_rx_page_pool(rxr);
> +		return 0;
> +	}
> +	goto err_release;
>  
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

seems like bnxt_queue_mem_alloc also zeros out the clone. idk. maybe it
doesn't matter, but it feels like reducing the duplicated code might be good.

> +	bnxt_free_one_rx_ring_skbs(bp, rxr);
> +	bnapi->in_reset = true;
> +	rxr->rx_next_cons = 0xffff;
> +	napi_enable_locked(&bnapi->napi);
> +	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
> +	netdev_err(bp->dev, "queue %d: start failed rc: %d, scheduling reset\n",
> +		   idx, rc);
> +	bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT);
>  	return rc;
>  }

[...]

spent a bunch of time reading this. it's fairly dense (for me) so i probably
missed something (other than the repeated code nits above), so i suppose:

Acked-by: Joe Damato <joe@dama.to>
