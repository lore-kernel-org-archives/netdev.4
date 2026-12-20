Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727439;
	b=3mLnhc+ab4zQay/dCmpFr2yrUHOXwlA/bWEFdddyufzMEUpFmmI/EeO3kQaaOQ7JQD+/
	 GmpNbvnY62yjR1+F36m14/ZrwdEbQPEpMaCym1iPcziI479GOc0dltOWBETBbp4WJhFax
	 u33pVCgJSRtTUSTCd8jycsN8mNf6g2ehFH3+pa4GcBqE3p+ZLRAnvPeEayRd+KFtQuhmi
	 U1yaICeCyJthuq6G1Zdl+xfxzpOrciN3lO8S33yS7UqVDPpzDkNKbZfIC9ws86ugT/IzP
	 8LcEJ+/sLfu5eHdyyUIcrZ/aeb4HbMhIixJ3M0c3bgp2EklUMjyytEJj4QrjiTXMOAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727439;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4NnWnpxrtm/d5xDKuCRcJyWUqPBXiygd6GTclOeFEtI=;
	b=YWJb+qRW+m+AZFFTdx+V9oezK54fg0D1fivxNYRVb9ci7ZcM/Wk3rX0IlRezeExKZgEG
	 Ly8aKd64Dh7LjKGTAaBmf/6DF6JYKeyZFFklYh7fQR+BADkV2Lrp4xuf0gRnMmgyuJCly
	 LOGMZb4nExaLdrHd4kkDBd66M9Ty+NsfWcMidQTlxhhxyWCjcztCreD+VvSI907O3KKh4
	 EC8LMVd5t8LJ1ajq7J1u/N46V00TzCD2zTKNN00pPnuj9Dr7t4FYUl30gL/RMNgjUenSu
	 uRtI2Zm79izOwhjC5XZPdiKLKJowtT3/GPpSEkRAw81LNlTr2ok1+ojC+/AgMhe3Pvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnYDBV98;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF346606A68D
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnYDBV98
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F215F1F000D9;
	Sun, 20 Dec 2026 00:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727439;
	bh=4NnWnpxrtm/d5xDKuCRcJyWUqPBXiygd6GTclOeFEtI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cnYDBV98dg/QxMZAJyAKvfpkeaLyT8l5rEjY0zhL4tYcOHJQR6IYcq8M5z/4w2bRn
	 EVawqxVU7XHGT3m0GXY19byVSFwrWlsEWiVLZ2rnMYnceL1tMOD671tubRg06HFHsJ
	 q0Yg2gUeOVpE0hZlw/3/QmM+7PxDkaYRO7O8rlW7Q7cVgZXsTMNVTC2LkYxTMo2OLT
	 v6XKZ6I2kxvRH2fvNv5aH05d3TXnzYiq5G1Sd7cSY44h0gqe3v7BufVEl/+NT+wTwS
	 8vNQlMpmK7rwIsxObMzy+/fLWY8wmY/GaNMS4oP+n9Zg7cxjekY1YmFVX6ePLrKMd7
	 bLlIflbCnGYmw==
Subject: Re: [PATCH net-next v12 13/14] net: ethernet: cortina: Release
 partial RX frames on stop
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:58 +0000
Message-ID: <179772743854.3147.6621818690511970547@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-13-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-13-5734fa072481@kernel.org>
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

- [Low] This commit fixes a reachable bug but has no Fixes: tag.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a high-
  severity bug in the same teardown function.

--

net: ethernet: cortina: Release partial RX frames on stop

When gmac_stop() runs, this commit frees any partially assembled RX frame
still held in napi->skb. A later reopen then cannot get that stale skb
back from napi_get_frags(). The discarded frame is counted in rx_dropped
using the irqsave u64_stats update helpers.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index f3e61c901142b..308b873009fa0 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -2315,12 +2315,19 @@ static int gmac_open(struct net_device *netdev)
>  static int gmac_stop(struct net_device *netdev)
>  {
>  	struct gemini_ethernet_port *port = netdev_priv(netdev);
> +	unsigned long flags;
>  
>  	hrtimer_cancel(&port->rx_coalesce_timer);

[Severity: High]
This is a pre-existing issue and this patch did not introduce it. Can
rx_coalesce_timer be re-armed after this hrtimer_cancel()?

The RX interrupt is masked only later, by gmac_enable_irq(netdev, 0). The
handler is released only by free_irq(). An RX interrupt in that window
reaches this code in gmac_irq():

drivers/net/ethernet/cortina/gemini.c:gmac_irq() {
    ...
	if (val & (DEFAULT_Q0_INT_BIT << netdev->dev_id)) {
		gmac_enable_rx_irq(netdev, 0);

		if (!port->rx_coalesce_nsecs) {
			napi_schedule(&port->napi);
		} else {
			...
			hrtimer_start(&port->rx_coalesce_timer, ktime,
				      HRTIMER_MODE_REL);
		}
	}
    ...
}

The RX IRQ can still be enabled at this point in two ways:

  - NAPI is idle.
  - A poll that finishes inside napi_disable() re-enables it through
    napi_complete_done()->gmac_enable_rx_irq(dev, 1).

Clearing rd_enable also does not abort a frame that is already in
flight. Nothing cancels the timer a second time once the IRQ is quiet.

With a nonzero ethtool -C rx-usecs, the delay can be up to about 4.29
seconds. So the timer can still be queued after gmac_stop() returns.

If the interface is reopened before the timer expires, gmac_open() calls
hrtimer_setup(). __hrtimer_setup() then does memset(timer, 0, ...) on a
node that is still linked into the hrtimer base rbtree.

If the device is removed while the port is up,
gemini_port_remove()->unregister_netdevice()->gmac_stop() runs. Devres
then frees the devm_alloc_etherdev_mqs() private area, which holds the
queued hrtimer. When the timer fires, gmac_coalesce_delay_expired() would
dereference the freed port->napi.

gmac_open() seems to have the same problem in reverse order:

drivers/net/ethernet/cortina/gemini.c:gmac_open() {
    ...
	gmac_enable_irq(netdev, 1);
	gmac_enable_tx_rx(netdev);
	netif_tx_start_all_queues(netdev);

	hrtimer_setup(&port->rx_coalesce_timer, &gmac_coalesce_delay_expired, CLOCK_MONOTONIC,
		      HRTIMER_MODE_REL);
    ...
}

An RX interrupt between these calls can start a timer that is then
memset while it is queued. On the first open, it would instead call
hrtimer_start() on a timer that was never set up.

Would it work to set up the timer once, or before enabling IRQs? In
gmac_stop(), hrtimer_cancel() could then be called again after
gmac_enable_irq(netdev, 0) and free_irq().

>  	netif_tx_stop_all_queues(netdev);
>  	gmac_disable_tx_rx(netdev);
>  	gmac_stop_dma(port);
>  	napi_disable(&port->napi);
> +	if (port->rx_skb) {
> +		napi_free_frags(&port->napi);
> +		flags = u64_stats_update_begin_irqsave(&port->rx_stats_syncp);
> +		port->stats.rx_dropped++;
> +		u64_stats_update_end_irqrestore(&port->rx_stats_syncp, flags);
> +	}
>  	port->rx_skb = NULL;

[Severity: Low]
Should this commit carry a Fixes: tag?

Commit 06937db21ee3 ("net: ethernet: cortina: Make RX SKB per-port") added
the port->rx_skb = NULL line in gmac_stop(). It did not release the
partial skb held in napi->skb.

Before that commit, the function-static skb in gmac_rx() survived stop.
It was released by napi_free_frags() on the next SOF descriptor.

06937db21ee3 itself carries Fixes: 4d5ae32f5e1e, so it is a stable
candidate. Stable trees that took 06937db21ee3 may not pick up this
follow-up unless it has a tag such as:

Fixes: 06937db21ee3 ("net: ethernet: cortina: Make RX SKB per-port")

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481%40kernel.org
