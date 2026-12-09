Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799012;
	b=Y7LAEdR5YPN9V75GPUxf0KQ67K9CeWfH5DWxleo8cLchMEpwpoJVso9m0O3L2V1uMehT
	 +K6cHhVb4R/ZvoIwetPIrOmjWgcj/OurM7wV2Q8uAR0fkobkzA9wmJg0/NGwstyCx3Y+U
	 kQhIAwSIesroJO1OiXYRpz4y4UFVHctzxoR57KT9wAx2FjSPXu4c1wpS+KXKq0czI/14H
	 jHm57gU9tz7Jtth6y3SVEqQ888scB068TjeaESBxg9NA/MW982Cg5PUbCoVLzCeqKny26
	 rip1fM8lnyYiDvuo3zvBF8reyge8TmCL2iK8LBw+6RsSlV/C4zE97fJYkJ31VUtzVYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799012;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=61gAetUCiDQ9fMb/JBjccEVCmKWl01YJrCyrCQ13lvI=;
	b=SFvsBf+JHlN0FVWSgOi3lKdsrLS9gfXi87jrWr12Sm6Vm6pIaR+6UQS/yOP3Ua9fgy1s
	 ZEZ64csIsXrdGIh5nvQdinkxd3kXMKdHxkea8YMjx5lYhiXOVj7sc+HRLLkCZrbIDI6kB
	 3b5BQNPRTl/y7+f8o/bMSy8NDpxXFYqfQHJfmz+tNYZ5ZsoPxbZ34zMrbPutHtyJTe6kt
	 DwtgmjoyozhUTyO7/TaICQQKKu+HleFj58qLewFK0cfHORlZA0fh7F63y4H/ZP33zjPtx
	 tFqMgeIpp+86qhRxFOPN0Bhr6DAWfWOZCkpAsXgHDLEthgD6/HgFlSCnpJy4UreH3aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmTWQ8GX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65DA606A338
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmTWQ8GX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FE531F0092B;
	Wed,  9 Dec 2026 06:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799012;
	bh=61gAetUCiDQ9fMb/JBjccEVCmKWl01YJrCyrCQ13lvI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LmTWQ8GXrNbyqY1jt21+gIm27czEUBulFKXxdN1DxleKFmjrGUguSu680WMZZU9Vi
	 j2P0ElqJGnKFj6pVp9QkbE7r/H1yNF+TtGHP4AUhaEDnzRVz5ciwB4JSwnvN4B0DAs
	 FDXtkvGcg/PDfISCeN+J08XlrpfZmsrpMp4YKD8f9svZDLsRrDLD32tfCNU5vkWGCF
	 iwfduVxFpybu7oQ4s8i7XpViBBiDhHwZa8yqZU24WYUKHjAk7AByGzTFyk5zp3Ko/C
	 6yYu6IObdyGEyxTMNY8FEG3cNpJ3UBEzvt7LiXxsKiX//LIlkLzIQIKuCdi+BFA9kO
	 EXYpctwsz1RDg==
Subject: Re: [PATCH net-next v10 13/14] net: ethernet: cortina: Release
 partial RX frames on stop
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 06:50:11 +0000
Message-ID: <179679901165.3148.14652166346356274999@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-13-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-13-9edd2057429c@kernel.org>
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

- [Low] The commit fixes a real defect but carries no Fixes: tag.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the
  rx_coalesce_timer lifecycle in drivers/net/ethernet/cortina/gemini.c…

--

net: ethernet: cortina: Release partial RX frames on stop

When gmac_stop() runs, this patch frees any partially assembled RX frame
still held in napi->skb. A later reopen therefore does not get the stale
skb back from napi_get_frags(). The discarded frame is counted in
rx_dropped under the RX stats sequence counter, using the irqsave helpers.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 1089cd0a4b07b..dc6e36ebaddea 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -2269,12 +2269,19 @@ static int gmac_open(struct net_device *netdev)
>  static int gmac_stop(struct net_device *netdev)
>  {
>  	struct gemini_ethernet_port *port = netdev_priv(netdev);
> +	unsigned long flags;
>  
>  	hrtimer_cancel(&port->rx_coalesce_timer);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Is
rx_coalesce_timer ordered correctly against the port IRQ here?

gmac_stop() cancels the timer first. The port interrupts are only masked
later by gmac_enable_irq(netdev, 0), and the handler is only removed by
free_irq(). In between, a NAPI poll that is completing can re-enable the
RX IRQ. A latched DEFAULT_Q0_INT_BIT can then run gmac_irq():

drivers/net/ethernet/cortina/gemini.c:gmac_irq() {
    ...
		if (!port->rx_coalesce_nsecs) {
			napi_schedule(&port->napi);
		} else {
			ktime_t ktime;

			ktime = ktime_set(0, port->rx_coalesce_nsecs);
			hrtimer_start(&port->rx_coalesce_timer, ktime,
				      HRTIMER_MODE_REL);
		}
    ...
}

Can that leave the timer queued after gmac_stop() returns?

On the next open, gmac_open() unmasks the IRQ before it sets up the timer:

drivers/net/ethernet/cortina/gemini.c:gmac_open() {
    ...
	gmac_enable_irq(netdev, 1);
	gmac_enable_tx_rx(netdev);
	netif_tx_start_all_queues(netdev);

	hrtimer_setup(&port->rx_coalesce_timer, &gmac_coalesce_delay_expired, CLOCK_MONOTONIC,
		      HRTIMER_MODE_REL);
    ...
}

Two cases lead to the same problem. The timer may still be pending from
the previous session. Or a latched status bit may fire as soon as
gmac_enable_irq() returns. Either way, __hrtimer_setup() does
memset(timer, 0, sizeof(struct hrtimer)) on a timer that is still linked
in the per-CPU timerqueue.

Could that corrupt the hrtimer rbtree, or cause a hard lockup in the
expiry loop?

On the first open the timer is still zeroed netdev_priv memory. An RX IRQ
between gmac_enable_tx_rx() and hrtimer_setup() would then call
hrtimer_start() with timer->base == NULL. Also, if the timer is still
pending when the netdev is freed, it would fire on freed memory.

This path is only live with a non-zero rx_coalesce_nsecs. The default,
DEFAULT_RX_COALESCE_NSECS, is 0, so an admin has to run ethtool -C ethX
rx-usecs N first. gmac_set_coalesce() does not bound the value, so the
delay can reach about 4.29 seconds.

The ordering dates back to 4d5ae32f5e1e, and hrtimer_setup() came in with
f12185af60cb4b. It is still the same at the end of this series.

Would it work to call hrtimer_setup() once at probe time? Then gmac_stop()
could cancel the timer only after the port IRQ is masked or freed.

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
Should this patch carry a Fixes: tag?

The port->rx_skb = NULL line in gmac_stop() came from commit 06937db21ee3
("net: ethernet: cortina: Make RX SKB per-port"). That commit cleared the
per-port pointer but left the partial skb in napi->skb. napi_disable()
does not free napi->skb. After a down/up cycle,
gmac_skb_if_good_frame()->napi_get_frags() returns the stale skb.

06937db21ee3 itself carries Fixes: 4d5ae32f5e1e and is headed to stable
trees. Without a matching tag here, backporters may pick up the regression
without this follow-up. Something like:

Fixes: 06937db21ee3 ("net: ethernet: cortina: Make RX SKB per-port")

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c%40kernel.org
