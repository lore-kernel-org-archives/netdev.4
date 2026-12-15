Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325264;
	b=L2/GfPgYQ50U76FvsOV+jzG7pC9IRiG7sviWMotE8Kdnrn+1kI4dl4u+7QEBJueSqfWG
	 i9dwSokpFcuzqSGn9hUpv9qb8gVfJ+Nnom2xoz2e/R7zktW7+ZloA9D/svuu2hJ9J11gb
	 NE+1VP+Pc7d14sRzrYd9/A8huDPq9siJF/634DKzfTfH3drV4FkiU2dnPzRryI655ZC7m
	 JuR6nvbW35oXAyOXaVPygk5zHOFlrNg9Sl/Eg/WCb++IUEkQ5bVmVHMfplFgq1p8lTWAk
	 8YgY14ZO7dC9nBlL1tNqu9CjWCPs3F5WVQTZPuH5R9kWtyCMVDuH32MxopnajZ2c58A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325264;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2lNPMOm/7zgX74x4fdalk+hg4OXlRr5Qxa5cxDPGmzE=;
	b=viPAyfYK34TbNhLdqha0Z8OwbKzVhDgHHXPZ/qhXnyE7pea+e+I70neAd6T+VFeD1q+m
	 jSoEZtO0QZEDPcU+5kL+pAVCxH1AECbPmizHeH5KyUjKMV7qRrdZPDLPIU3NALPxgX8az
	 641a1HsNaEHwpKkGGfHTb1EvRcm2DCPC03q4EAK4ksY85D9uAXQWh1K2YAkMWuSdqKA3a
	 XjBNj+9rhSOm3kdACR59zniXTS1h7dyT7ov1KZWlCb6I00Q0+Xcd6iY2YcU/DXCtEGnRu
	 0xyGtTXAEFyzjcoKeJMgk80E7IiF7gsTQSmZW8gX0wJK4w1pNpm/D3jbR+rHKgvHxRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGWxUGFb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549CE606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGWxUGFb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 712E21F01564;
	Tue, 15 Dec 2026 09:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325264;
	bh=2lNPMOm/7zgX74x4fdalk+hg4OXlRr5Qxa5cxDPGmzE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EGWxUGFbv6OpikrBK/FMMd5NUhzgB4/zjw43wI5Y0Vl7/t3TAHb4yxs1qjicN6WCq
	 6XBxAqynU4CdlO7do8T9h+p8EkLTanLL+0F0mEourqsrZxWkd7LvXgC/lvbpSKjThP
	 JXtBFJCzNLoRY8Eq1p+PJJ7pLJAOBGuycKkiPbe1EYaTHvc37mMlIlHYyLISGB82ij
	 yoRomoH8qIP4HZCT72LIPC2DpvX+r01+GrG6PQwwEZbek+OgxzjT8RbyPHPaE65m3f
	 YTLbEjn8AIgRYmcchGR3kDrx3hZYmQ2y/8LpVNtb1i8xnTHY2m81L6vgL6ULBSMSjw
	 6et3tZubbiqtA==
Subject: Re: [PATCH net-next v3 1/3] net: libwx: preserve queue stats across
 reconfiguration
From: netdev-bot+sashiko@kernel.org
To: mengyuanlou@net-swift.com
Cc: netdev@vger.kernel.org, jiawenwu@trustnetic.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, duanqiangwen@net-swift.com, linglingzhang@net-swift.com
Date: Tue, 15 Dec 2026 09:01:02 +0000
Message-ID: <179732526299.3136.11960039212298395613@kernel.org>
In-Reply-To: <20261211081129.31638-2-mengyuanlou@net-swift.com>
References: <20261211081129.31638-2-mengyuanlou@net-swift.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit says it fixes 32-bit torn reads of the error
  counters ("rx_stats and tx_stats ... summed by wx_update_stats() with…
- [Medium] net: libwx: torn 64-bit stats from struct copy in
  wx_ring_get_rx/tx_stats()
- [Low] The commit message leaves out the Fixes: tag on purpose.

--

net: libwx: preserve queue stats across reconfiguration

When queue vectors are freed, this commit keeps the per-ring packet, byte
and error counters in new qstats_base_* accumulators. The aggregate
statistics therefore survive ethtool -L, resets and resume. It also
initializes the per-ring u64_stats seqcounts, now split into napi_syncp
and xmit_syncp, moves the ring error counters under them, and adds a tx
stop counter.

> No Fixes: tag is added on purpose: the initialization cannot be
> separated from the per-queue readers this series adds, so the lockdep
> and torn-read fixes are not queued for stable.

[Severity: Low]
Is this reason accurate?

At the baseline, nothing in drivers/net/ethernet/wangxun/ calls
u64_stats_init() on wx_ring::syncp. The rings come zeroed from
kzalloc_flex() in wx_alloc_q_vector().

The readers in wx_get_ethtool_stats() and wx_get_stats64() already call
u64_stats_fetch_begin() on that syncp.

It looks like the lockdep problem could be fixed on its own by calling
u64_stats_init(&ring->syncp) in wx_alloc_q_vector(). That fix would not
need the napi_syncp/xmit_syncp split, the qstats_base_* accumulators, the
stop counter or the per-queue readers added later in the series.

The seqcount has been uninitialized since it was added:

  3c47e8ae113a ("net: libwx: Support to receive packets in NAPI")

Could the initialization be split out and sent to net with a Fixes: tag
for 3c47e8ae113a? Stable kernels that carry that commit would then get the
fix too.

> diff --git a/drivers/net/ethernet/wangxun/libwx/wx_hw.c b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
> index 8385d2ee56c93..ee2a6ad8b801a 100644
> --- a/drivers/net/ethernet/wangxun/libwx/wx_hw.c
> +++ b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
> @@ -2920,13 +2920,13 @@ void wx_update_stats(struct wx *wx)

[ ... ]

>  	u32 i;
>  
> -	if (test_bit(WX_STATE_DOWN, wx->state) ||
> -	    test_bit(WX_STATE_RESETTING, wx->state))
> -		return;
> -
>  	spin_lock(&wx->hw_stats_lock);
> +	update_hw_stats = !test_bit(WX_STATE_DOWN, wx->state) &&
> +			  !test_bit(WX_STATE_RESETTING, wx->state);

[ ... ]

> @@ -2934,48 +2934,55 @@ void wx_update_stats(struct wx *wx)

[ ... ]

> +	wx->non_eop_descs =
> +		wx->qstats_base_rx_stats.non_eop_descs + non_eop_descs;
> +	wx->alloc_rx_buff_failed =
> +		wx->qstats_base_rx_stats.alloc_rx_buff_failed +
> +		alloc_rx_buff_failed;
> +	wx->hw_csum_rx_error =
> +		wx->qstats_base_rx_stats.csum_err + hw_csum_rx_error;
> +	wx->hw_csum_rx_good =
> +		wx->qstats_base_rx_stats.csum_unnecessary_cnt + hw_csum_rx_good;
> +
> +	/* The ring counters are folded into this value when they are freed,
> +	 * so keep it current even while RSC is turned off and no ring can
> +	 * add to it.
> +	 */
> +	wx->rsc_count = wx->qstats_base_rx_stats.rsc_count + rsc_count;
> +	wx->rsc_flush = wx->qstats_base_rx_stats.rsc_flush + rsc_flush;

[ ... ]

>  	rcu_read_unlock();
> -	wx->restart_queue = restart_queue;
> -	wx->tx_busy = tx_busy;
> +	wx->restart_queue = wx->qstats_base_tx_stats.wake + restart_queue;
> +	wx->tx_busy = wx->qstats_base_tx_stats.tx_busy + tx_busy;

[Severity: Medium]
The commit message says a 32-bit reader could see torn error counters, and
that these counters are now protected. Does that protection reach the
values that ethtool -S actually returns?

These aggregates are written under hw_stats_lock here. However,
wx_get_ethtool_stats() reads them after wx_update_stats() has dropped the
lock, with plain loads and no seqcount:

drivers/net/ethernet/wangxun/libwx/wx_ethtool.c:wx_get_ethtool_stats() {
	wx_update_stats(wx);

	for (i = 0; i < WX_GLOBAL_STATS_LEN; i++) {
		p = (char *)wx + wx_gstrings_stats[i].stat_offset;
		data[i] = (wx_gstrings_stats[i].sizeof_stat ==
			   sizeof(u64)) ? *(u64 *)p : *(u32 *)p;
	}
	...
	if (test_bit(WX_FLAG_RSC_CAPABLE, wx->flags)) {
		for (k = 0; k < WX_RSC_STATS_LEN; k++) {
			p = (char *)wx + wx_gstrings_rsc_stats[k].stat_offset;
			data[i++] = *(u64 *)p;
		}
	}
	...
}

Other wx_update_stats() callers can rewrite these fields at the same
time: wx->tx_busy, wx->non_eop_descs, wx->restart_queue,
wx->hw_csum_rx_good, wx->hw_csum_rx_error, wx->alloc_rx_buff_failed,
wx->rsc_count and wx->rsc_flush. Examples are ngbe_service_task() and
txgbe_service_task() from the workqueue, and wx_get_stats64() from
ndo_get_stats64.

On 32-bit, each of these u64 stores is done as two 32-bit stores. If one
of these counters carries into its high word during a concurrent update,
can ethtool -S still return a torn value?

The unlocked read in wx_get_ethtool_stats() was already there before this
patch. With the early return removed, though, the stores now also happen
while the device is DOWN or RESETTING. The commit message names exactly
that state as where ethtool -S shows the retained values.

The new hw_stats_lock comment in wx_type.h also says "Readers hold it
while they pair the live rings with the retained values", but this reader
does not take the lock.

[ ... ]

> diff --git a/drivers/net/ethernet/wangxun/libwx/wx_type.h b/drivers/net/ethernet/wangxun/libwx/wx_type.h
> --- a/drivers/net/ethernet/wangxun/libwx/wx_type.h
> +++ b/drivers/net/ethernet/wangxun/libwx/wx_type.h
> @@ -1114,13 +1128,65 @@ struct wx_ring {
>  	};
>  
>  	struct wx_queue_stats stats;
> -	struct u64_stats_sync syncp;
> +	/* Guards the counters updated from NAPI: stats and rx_stats on an RX
> +	 * ring, stats and tx_stats.restart_queue_napi on a TX ring.
> +	 */
> +	struct u64_stats_sync napi_syncp;
> +	/* Guards the counters updated from the xmit path on a TX ring:
> +	 * tx_stats.restart_queue, tx_stats.stop_queue and tx_stats.tx_busy.
> +	 * Keep it separate from napi_syncp so that the two producers never
> +	 * hold the same seqcount odd at the same time.
> +	 */
> +	struct u64_stats_sync xmit_syncp;
>  	union {
>  		struct wx_tx_queue_stats tx_stats;
>  		struct wx_rx_queue_stats rx_stats;
>  	};
>  } ____cacheline_internodealigned_in_smp;
>  
> +struct wx_rx_ring_stats {
> +	struct wx_queue_stats queue;
> +	struct wx_rx_queue_stats rx;
> +};
> +
> +struct wx_tx_ring_stats {
> +	struct wx_queue_stats queue;
> +	struct wx_tx_retained_stats tx;
> +};
> +
> +static inline void wx_ring_get_rx_stats(struct wx_ring *ring,
> +					struct wx_rx_ring_stats *stats)
> +{
> +	unsigned int start;
> +
> +	do {
> +		start = u64_stats_fetch_begin(&ring->napi_syncp);
> +		stats->queue = ring->stats;
> +		stats->rx = ring->rx_stats;
> +	} while (u64_stats_fetch_retry(&ring->napi_syncp, start));
> +}
> +
> +static inline void wx_ring_get_tx_stats(struct wx_ring *ring,
> +					struct wx_tx_ring_stats *stats)
> +{
> +	u64 restart_queue_napi;
> +	unsigned int start;
> +
> +	do {
> +		start = u64_stats_fetch_begin(&ring->napi_syncp);
> +		stats->queue = ring->stats;
> +		restart_queue_napi = ring->tx_stats.restart_queue_napi;
> +	} while (u64_stats_fetch_retry(&ring->napi_syncp, start));
> +
> +	do {
> +		start = u64_stats_fetch_begin(&ring->xmit_syncp);
> +		stats->tx.stop = ring->tx_stats.stop_queue;
> +		stats->tx.wake = ring->tx_stats.restart_queue +
> +				 restart_queue_napi;
> +		stats->tx.tx_busy = ring->tx_stats.tx_busy;
> +	} while (u64_stats_fetch_retry(&ring->xmit_syncp, start));
> +}
> +
>  struct wx_q_vector {
>  	struct wx *wx;
>  	int cpu;        /* CPU for DCA */

[Severity: Medium]
On 64-bit kernels u64_stats_fetch_begin() and u64_stats_fetch_retry()
compile to nothing. This loop then relies on every u64 in the snapshot
being read with a single load. Do the struct assignments here
guarantee that?

ring->stats, ring->rx_stats and ring->tx_stats are plain u64 fields in
struct wx_queue_stats, struct wx_rx_queue_stats and struct
wx_tx_queue_stats. Their writers are wx_clean_rx_irq(),
wx_clean_tx_irq(), wx_maybe_stop_tx() and wx_xmit_frame_ring(). They
update the fields with ordinary += and ++ while another CPU can be
running this reader.

The old readers loaded ring->stats.packets and ring->stats.bytes one
field at a time. Here, stats->queue = ring->stats and stats->rx =
ring->rx_stats copy 16 and 48 bytes as a block. The compiler is free
to lower such a copy to memcpy(). On x86-64 that can end up as rep
movsb, which gives no single-copy atomicity per u64.

A counter that is updated in the middle of the copy could then be
returned with a mix of old and new bytes. That torn value would reach
wx_get_stats64(), wx_update_stats() and wx_get_ethtool_stats(), and
any later caller of these helpers. The plain accesses are also data
races that KCSAN will report.

wx_ring_get_tx_stats() has the same issue. It copies stats->queue =
ring->stats as a block, and it reads ring->tx_stats.stop_queue,
restart_queue, restart_queue_napi and tx_busy without any marking.

Would it make sense to convert the ring counters to u64_stats_t and
use u64_stats_add(), u64_stats_inc() and u64_stats_read(), or
u64_stats_copy() for the block copy? Or, at least, to read each field
with READ_ONCE() instead of assigning whole structs?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211081129.31638-1-mengyuanlou%40net-swift.com
