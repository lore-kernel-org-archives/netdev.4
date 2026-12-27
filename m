Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798347345;
	b=RME4GIH6NamlUB4Pp/B5kke0BogWvrU1qyaNjPlfMjgdK0a5X1iIkIXRuDh0IUs33oGE
	 GVsg1JsSLqedCyNqgB+couB/j59Dr+Ddb3hdF4k/u0n//nTg2yrts+rt94sw9IPKueNPO
	 kMtuGc9MmVG7b0IeeF/U4BPhk2Fe9sXt5Q2mkSK7qF5a+A7ynlCfRA61njSmVPRC261jG
	 Y9+7y7C09C1Ve+SdP8kyDCicgrUJWCth1GCoph52AncBhfeDqJdUoj9CRCa0iwvqmXiNG
	 BOuLHj5fF1HWjdenIQrc5bzsyJ7Jhb6qO9k7wN8eucAD7PHpDwiB6vJyx1Ulxog4cZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798347345;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4VYxhEoyFxBLe+VdXb8U3xuBKvzJu3UMCy1bb2OtvBQ=;
	b=0UKF0Pd7KqzfxJEJdI+3Sa3fj2aWdcOfVkwzlS+1nBwWob2uyltRxB+6hNMX0qkuSPDR
	 MYutJD85sLyWyBTjnDe5kJCzpv2r+u0A1mv4MJEaSUkyEbbn3xvULsONg9WmZSGqkpj4S
	 UEWnVpi2vk3qfkzMDEXN2QOF732e8b/4zCIyrhuRPKJ+MmsXiA90pgx4fiAvmqT1j6bcU
	 h3i7Jp5OFsPiSE9SJI5q2Pdxl4VkOaOQh+rQwZnZ5Wpkcyfjfp/Eym7PxBt0rTo3abRRf
	 fc7m9/+RVNdsB8uu6laW4PB/sZlAOY2sI8aubPgUsQy3TTwi1kmygHFGPv7upyFWVOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRCUpMii;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4290F606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 04:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRCUpMii
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69331F000DA;
	Sun, 27 Dec 2026 04:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798347344;
	bh=4VYxhEoyFxBLe+VdXb8U3xuBKvzJu3UMCy1bb2OtvBQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FRCUpMiigqt6jHfYUdx5BsktFXnlaGvhM964NP3VxwmV1W2FAQT/BFdTN/uhc9WbR
	 44u/UFVyhuOS3/3PCRKlyJCtnpziNeBM6T6nUvhTXFVr6mzW5AL/aUadBZWUW+gptJ
	 M3b+csYbgxdGvXqkivZpEKp8oSw4gyvUqbinwyTJJWuaLmoYwjdPV6UMn86CuAancc
	 2hIGyLsbhGrpjXbp7o9jMowGgnD2a3vhfpr5mNDjMeud0CX5AocVaQhSdmRR3M8IVt
	 vPkSn4dnFQ66Kh8FDEQermOdf86aD9L3G8xzQat61S9AlvyEq9UYuCOSj0M8epTBad
	 J7C8t6X9fFN4A==
Subject: Re: [PATCH] net: stmmac: skip end-of-burst TX IC while the TX timer
 is pending
From: netdev-bot+sashiko@kernel.org
To: charjenkins@tesla.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, sashal@kernel.org,
 contact@c127.dev, bjorn@kernel.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Sun, 27 Dec 2026 04:55:43 +0000
Message-ID: <179834734345.179043.13836964269905101111@kernel.org>
In-Reply-To: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
References: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 5 (2) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new end-of-burst test in stmmac_xmit() and stmmac_tso_xmit()
  uses hrtimer_active(&tx_q->txtimer) to mean "TX work is outstanding…
- [Medium] The commit message's only safety argument, "a TX clean is
  guaranteed within tx-usecs, so the end-of-burst IC is not needed",…
- [Medium] With tx-usecs = 0 and tx-frames = N (N > 1), which
  __stmmac_set_coalesce() accepts, the patch does not restore tx-frames…
- [Medium] hrtimer_active() returns true while the timer callback is
  still executing, not only while the timer is queued.
- [Medium] The IC decision in stmmac_xmit() and stmmac_tso_xmit() checks
  only whether txtimer is active, not whether timer mitigation is still…
- [Medium] The patch skips the end-of-burst IC on the assumption that an
  active timer guarantees a TX clean, but another CPU can cancel that…
- [Low] The commit message says the end-of-burst IC is set only when the
  timer is idle.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  __stmmac_release() cancels the TX coalescing hrtimers before it…
- [Medium] This problem wasn't introduced by this patch, but the tx-
  frames threshold is defined in packets by the ethtool uAPI while…
- [Medium] This problem wasn't introduced by this patch, but with tx-
  usecs = 0 the driver can stop its TX queue in the middle of a burst…
- [Low] This problem wasn't introduced by this patch, but the comment
  above the TX mitigation block in stmmac_xmit() is inaccurate.
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  for stmmac_tx_timer() says the handler directly invokes…

--

net: stmmac: skip end-of-burst TX IC while the TX timer is pending

This commit stops setting the IC bit on the last frame of an xmit burst when
the TX coalescing timer is already active and the TX NAPI is not scheduled.
The aim is to restore tx-frames coalescing for traffic sent one frame per
xmit, which lost it after d21a374995df. It also adds a small helper,
stmmac_tx_napi(), to select the NAPI instance for a TX queue.

> If the TX coalescing timer is already pending, a TX clean is guaranteed
> within tx-usecs, so the end-of-burst IC is not needed.

[Severity: Medium]
Is a TX clean of the new frame really guaranteed within tx-usecs?

In drivers/net/ethernet/stmicro/stmmac/stmmac_main.c, stmmac_tx_timer() only
schedules NAPI, and the resulting stmmac_tx_clean() stops at the first
descriptor the DMA still owns:

	if (unlikely(status & tx_dma_own))
		break;

If a frame without an IC is queued shortly before the pending timer fires and
has not finished transmitting, it is not reclaimed by that poll.
stmmac_napi_poll_tx() then arms the timer again for a full period:

	if (pending_packets)
		stmmac_tx_timer_arm(priv, chan);

stmmac_napi_poll_rxtx() does the same for queues with an XSK pool.

Without later traffic, completion of that frame can take close to twice
tx-usecs (about 10 ms with the default 5000 us), and longer if transmission is
held up. Could the message state the real bound, or could the code be changed
to meet the stated one?

> Only set it when the
> timer is idle. A frame sent after an idle period will complete immediately.

[Severity: Low]
This isn't a runtime bug, but does this sentence match the code? Both
stmmac_xmit() and stmmac_tso_xmit() also set the IC when the timer is pending
and the TX NAPI is scheduled:

	(!hrtimer_active(&tx_q->txtimer) ||
	 napi_is_scheduled(stmmac_tx_napi(priv, tx_q)))

The second condition appears to be needed because stmmac_tx_timer_arm(),
called at the end of the same xmit, cancels the timer when NAPI is scheduled.
A frame sent without an IC at that point could lose its fallback.

Could this dependency be described in the commit message or in a code comment?

One-frame xmits issued while NAPI is scheduled also still raise an IC each.
The measurements showing that coalescing is only partly restored (6.18 pkts/ic
against 24.41 originally) are below the --- line, so they won't be kept in the
git history. Could they be moved into the commit message?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 296ada1990f90..2b6c91dae3b71 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -3372,18 +3372,24 @@ static int stmmac_init_dma_engine(struct stmmac_priv *priv)

[ ... ]

>  static void stmmac_tx_timer_arm(struct stmmac_priv *priv, u32 queue)
>  {
>  	struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[queue];
>  	u32 tx_coal_timer = priv->tx_coal_timer[queue];
> -	struct stmmac_channel *ch;
>  	struct napi_struct *napi;
>  
>  	if (!tx_coal_timer)
>  		return;
>  
> -	ch = &priv->channel[queue];
> -	napi = tx_q->xsk_pool ? &ch->rxtx_napi : &ch->tx_napi;
> +	napi = stmmac_tx_napi(priv, tx_q);
>  
>  	/* Arm timer only if napi is not already scheduled.
>  	 * Try to cancel any timer if napi is scheduled, timer will be armed

[Severity: High]
This is a pre-existing issue, but can an in-flight xmit arm txtimer here after
__stmmac_release() has already cancelled it?

__stmmac_release() cancels the timers before it stops the transmit path:

	stmmac_disable_all_queues(priv);

	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)
		hrtimer_cancel(&priv->dma_conf.tx_queue[chan].txtimer);

	netif_tx_disable(dev);

An xmit that has already passed the !napi_is_scheduled() check in
stmmac_tx_timer_arm() can call hrtimer_start() after hrtimer_cancel() has
returned.

When the interface is running and either the old or the new MTU is above 1500,
stmmac_change_mtu() reopens it straight away:

stmmac_change_mtu()
  __stmmac_release()
  __stmmac_open()
    memcpy(&priv->dma_conf, dma_conf, sizeof(*dma_conf));

Would that memcpy() overwrite the embedded txtimer while it is still linked in
the hrtimer queue, corrupting the queue or leading to a call through a NULL
callback pointer?

stmmac_xdp_release() calls netif_tx_disable() before disabling NAPI and
cancelling the timers. Could __stmmac_release() use the same order?

[Severity: Low]
This isn't a bug introduced by this patch, but the kernel-doc for
stmmac_tx_timer(), just below this function, says:

 * This is the timer handler to directly invoke the stmmac_tx_clean.

The handler only disables the DMA TX interrupt and calls __napi_schedule(). It
never calls stmmac_tx_clean() itself. Could the description be updated?

[ ... ]

> @@ -5014,7 +5022,9 @@ static netdev_tx_t stmmac_xmit(struct sk_buff *skb, struct net_device *dev)
>  		set_ic = true;
>  	else if (!tx_coal)
>  		set_ic = false;
> -	else if (!netdev_xmit_more())
> +	else if (!netdev_xmit_more() &&
> +		 (!hrtimer_active(&tx_q->txtimer) ||
> +		  napi_is_scheduled(stmmac_tx_napi(priv, tx_q))))
>  		set_ic = true;

[Severity: High]
Does this bring back the stall that d21a374995df fixed? The check treats an
active txtimer as a sign that TX work is outstanding, but the timer stays
armed after the ring has been fully cleaned.

stmmac_tx_timer_arm() starts the timer after every xmit that finds it idle,
including frames that already carry an IC. stmmac_napi_poll_tx() doesn't touch
the timer when the clean drains the ring:

	if (pending_packets)
		stmmac_tx_timer_arm(priv, chan);

With the default tx-usecs=5000 and tx-frames=25, can this happen?

  burst A: ring empty, timer idle, IC set, 5 ms timer started
  IC interrupt: stmmac_tx_clean() reclaims everything, timer stays queued
  burst B: hrtimer_active() is true, NAPI is not scheduled, and only a few
           descriptors are queued, so set_ic = false

Burst B's skbs are then held until burst A's timer expires, even though the
ring was empty when they were queued. A TSQ-limited sender can't queue more in
the meantime, so it gets about one prompt completion per timer period.

d21a374995df reported BBR capped at 5.24 Mbit/s against 207 Mbit/s for CUBIC
when completions waited for this timer. The same condition is used in
stmmac_tso_xmit().

Should the IC decision depend on whether earlier descriptors are still
outstanding, or should the timer be cancelled when stmmac_tx_clean() empties
the ring?

[Severity: Medium]
Can a frame end up with no IC, no timer and no scheduled NAPI if this runs
while stmmac_tx_timer() is still executing? hrtimer_active() also returns true
for a running callback:

	if (timer->is_queued || READ_ONCE(base->running) == timer)
		return true;

With threaded NAPI, for example:

CPU1
stmmac_tx_timer()
  __napi_schedule(napi);      <- callback has not returned yet

CPU2
NAPI kthread
  stmmac_tx_clean()           <- nothing pending
  napi_complete_done()

CPU0
stmmac_xmit()
  hrtimer_active() is true, napi_is_scheduled() is false, set_ic = false
  stmmac_tx_timer_arm()
    hrtimer_active() is still true, hrtimer_start() is skipped

CPU1
  return HRTIMER_NORESTART;

The skb then stays on the ring until another xmit on that queue. If BQL has
stopped the queue, recovery would need the TX watchdog.

stmmac_tso_xmit() has the same check. The test in stmmac_tx_timer_arm() is
older, but the unconditional end-of-burst IC covered this case until now.

The commit message says "already pending", which corresponds to
hrtimer_is_queued() rather than hrtimer_active(). Was that the intended test?

[Severity: Medium]
What prevents another CPU from cancelling the timer after this check has
relied on it? stmmac_tx_timer_arm() tests NAPI and then cancels, with no lock
of its own:

	if (unlikely(!napi_is_scheduled(napi))) {
		...
	} else {
		hrtimer_try_to_cancel(&tx_q->txtimer);
	}

It is called without the TX queue lock from the end of stmmac_napi_poll_tx()
and stmmac_napi_poll_rxtx(), and from stmmac_finalize_xdp_rx().

Taking the XDP_TX case, with txtimer still queued from an earlier frame:

CPU1
stmmac_finalize_xdp_rx()
  stmmac_tx_timer_arm()
    napi_is_scheduled() is true, takes the else branch

CPU2
stmmac_napi_poll_tx()
  napi_complete_done()        <- ring already cleaned

CPU0
stmmac_xmit()
  timer active, NAPI not scheduled, set_ic = false
  stmmac_tx_timer_arm()       <- timer active, nothing to do

CPU1
    hrtimer_try_to_cancel()   <- removes the timer

Is CPU0's frame then left with no IC, no armed timer and no scheduled NAPI?
Before this patch it carried its own IC, so the late cancel was harmless.
stmmac_tso_xmit() is affected in the same way.

Could the arm/cancel decision be serialized with xmit, for example under the
TX queue lock, or could these callers avoid cancelling?

[Severity: Medium]
Should this also check that priv->tx_coal_timer[queue] is non-zero before
skipping the IC?

__stmmac_set_coalesce() in stmmac_ethtool.c accepts tx-usecs 0 with a non-zero
tx-frames on a live interface. It only stores the new values and leaves a
pending txtimer alone. Until that timer expires, this check still skips the IC
in stmmac_xmit() and stmmac_tso_xmit().

If the old timer then fires while the DMA still owns the last descriptor:

stmmac_napi_poll_tx()
  stmmac_tx_clean()           <- stops on tx_dma_own, pending_packets = true
  stmmac_tx_timer_arm()
    if (!tx_coal_timer)
        return;

The hardware later completes the descriptor with no TX interrupt requested and
no timer to reclaim it. Does the skb then stay on the ring until later
traffic, or until the TX watchdog fires if BQL has stopped the queue?

Could __stmmac_set_coalesce() also flush timer-dependent work when it disables
the timer?

[Severity: Medium]
Is tx-frames coalescing still ineffective when tx-usecs is 0? For example,
__stmmac_set_coalesce() accepts:

	ethtool -C <dev> tx-usecs 0 tx-frames 64

In that mode stmmac_tx_timer_arm() returns early, so txtimer is never armed.
Once any old timer has expired, !hrtimer_active() is always true, and the
condition reduces to the previous !netdev_xmit_more() test in both
stmmac_xmit() and stmmac_tso_xmit(). Traffic sent one frame per xmit still
gets an IC on every frame.

The struct ethtool_coalesce documentation describes this setting as
coalescing by frame count only:

	(max_frames > 0 && completed_frames >= max_frames)

If the early IC is deliberate, because no timer exists to complete a trailing
partial batch, could a comment or the commit message say so?

[Severity: Low]
This is a pre-existing issue, but the comment above this block in
stmmac_xmit() doesn't match the code:

	/* According to the coalesce parameter the IC bit for the latest
	 * segment is reset and the timer re-started to clean the tx status.

The code sets the IC on the latest segment when the timer is idle or NAPI is
scheduled, and stmmac_tx_timer_arm() never re-starts a timer that is already
active. The new condition relies on the pending timer keeping its original
expiry. Could the comment be updated along with this change?

>  	else if (tx_packets > tx_coal)
>  		set_ic = true;

[Severity: Medium]
This isn't a bug introduced by this patch, but is tx_coal being compared
against the wrong unit here? The ethtool uAPI defines tx_max_coalesced_frames
in packets, and __stmmac_set_coalesce() stores that value unmodified in
tx_coal_frames.

stmmac_xmit() counts descriptors instead:

	tx_packets = CIRC_CNT(entry + 1, first_tx, priv->dma_conf.dma_tx_size);
	tx_q->tx_count_frames += tx_packets;

stmmac_tso_xmit() does the same with tx_q->cur_tx. A packet with a head and
one fragment counts as two, so with tx-frames set to 2 a single such packet
reaches the threshold on its own.

[Severity: Medium]
This is a pre-existing issue, but can the TX queue be stopped in the middle of
a burst with no completion interrupt requested when tx-usecs is 0?

Both stmmac_xmit() and stmmac_tso_xmit() choose the IC first and only then
check for ring space:

	if (unlikely(stmmac_tx_avail(priv, queue) <= (MAX_SKB_FRAGS + 1))) {
		...
		netif_tx_stop_queue(netdev_get_tx_queue(priv->dev, queue));
	}

If that stops the queue while netdev_xmit_more() is true and the tx-frames
threshold has not been reached, dev_hard_start_xmit() ends the burst early:

	if (netif_tx_queue_stopped(txq) && skb) {
		rc = NETDEV_TX_BUSY;
		break;
	}

For example, take an empty 64-entry TX ring with a zero frame counter,
tx-usecs 0, tx-frames 64 and MAX_SKB_FRAGS of 17. A list of more than 45
single-descriptor skbs stops the queue after the 45th, with no IC set on any
of them.

stmmac_tx_timer_arm() returns early because tx_coal_timer is 0. Does the queue
then stay stopped until the TX watchdog resets the adapter?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-stmmac_burst-v1-1-c247e3500dd2%40tesla.com
