Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775273;
	b=3mFpQwf0mmfDiBk/uQHTAyph/K7F1l2swLDQpeuw2hK6wbZQjHlr0Jf5DTgGC+kuXWEd
	 oMx7uVhBy78uVuQWd4x56KCLwnmB1cENg7xTY7Fg0LsfENGVZapg1KUVQ5Y3bmUkpBKKD
	 nhtq1lsi42KiEJnppiFDQU+yC3YjDIcpbBLoPQ2tvp+T3p5Og8fT05YqwTOPCNfa1ElKE
	 zUSXvSyIj4TwK9sYT0OTcrbQiwN2FUv5ahKDeEH6YPQO7H885bbtqAy9rrdYVCL7ELiFr
	 Po3rV5L3JubOTE+YuXP96OBiSZZCowgBN8onOp3WTekX3/rTxxUDFLlxFa0AoPSwGVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775273;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=56V9hcBLIM7IhdQu2tPvGUnuw+U6YMb1rsBdECgUgtk=;
	b=OhZiSe9vLrenNWlcU7XWeOEcfhPDIx7WsqrLbr67ttKZzQNosXbz+/xwF7KbpNLBTW9P
	 qoa5WSt0VlON+7c8STKmz1Kot8hH5lHDJw6LPNIfulFmYiCMav0uMXZbgfNVJKwismKN/
	 9hD3Agbelbxc7OlEIe0kFAW5jjHSsn/CjCZWuWHWN/+/qhjSRlz1uccIBI7v800J3gEkT
	 QVcLcjzQ4736uLdc3O9M3niID1+LWX0Bb+n1UaLLXiK78IEUca9dXJ8yiisfnE1XyO/6h
	 qI1ixdaX4eNpburwKDOj1TUkBjhyqEPSpgejvDKq4N3vYz46wxt8i8doFEdj2TzTDqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKVnp4wi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544D1606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 00:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKVnp4wi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 969FE1F0092B;
	Wed,  9 Dec 2026 00:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775273;
	bh=56V9hcBLIM7IhdQu2tPvGUnuw+U6YMb1rsBdECgUgtk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UKVnp4wiRshqsRh+B3tE+Af8x4eyP/lqWsuYl+35Gt4oGUqsu2hc6FCV50tAWsSUM
	 qdPPkEREtvfh+qe6VaCbAE0caTIKwkkRBjd0tH6XW0lWGzFswNEZnQmhzWeBlg0FL2
	 h9kp3R0FORCgItWZdrtf6oGwbMFfND1AIQSSBouk+6mOgp4na+6f6sKByLKT6YYp9e
	 LXCrfyJjZUgYAbv1c07wX+j6FmQKUXtjqDjLpHRAjwPeVNDWR4Y0bIaPkdqoYX5QWA
	 OTwpKkK5ZqDE8LHNC61UGL2ITMAQCdEJFawBe4VYIMko97olh1M1GbKkday6cHAakh
	 2RaMwqK4bKMbg==
Subject:
 Re: [PATCH net-next v2 1/4] net/sched: sch_cake: give the shaper timer slack
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: toke@toke.dk, netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, victor@mojatatu.com
Date: Wed, 09 Dec 2026 00:14:32 +0000
Message-ID: <179677527213.3148.10858623505389879874@kernel.org>
In-Reply-To: <20261205151156.2702805-2-julius@bairaktaris.de>
References: <20261205151156.2702805-2-julius@bairaktaris.de>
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

- [Medium] The slack cutoff in cake_configure_rates()
  (net/sched/sch_cake.c) uses the wrong packet length.
- [Medium] net/sched: cake_configure_rates() timer_slack unbounded by
  target/COBALT

--

net/sched: sch_cake: give the shaper timer slack

When the shaper holds back the next packet, this patch lets CAKE's
watchdog fire up to four packet times late, capped at 100 us, so that a
single wakeup sends several packets. Below the rate where one packet time
is longer than the cap, the timer is meant to stay exact.

> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index af8d820053962..425cab04142c8 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c

[ ... ]

> @@ -2638,6 +2645,19 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
>  
>  	qd->rate_ns   = qd->tins[ft].tin_rate_ns;
>  	qd->rate_shft = qd->tins[ft].tin_rate_shft;
> +
> +	/* Waking the shaper for every packet costs a timer interrupt and a
> +	 * softirq each. Let the timer fire up to four packet times late, so
> +	 * that it sends a few packets per wakeup; the shaper still meets its
> +	 * rate, since it catches up on what it owes. Capped at 100 us, so that
> +	 * a slow link, where four packet times are long, is held back by no
> +	 * more than that. Where one packet time is longer than the cap, a late
> +	 * wakeup would still send one packet only, so the timer stays exact.
> +	 */
> +	pkt_ns = ((u64)psched_mtu(qdisc_dev(sch)) * qd->rate_ns) >>
> +		 qd->rate_shft;
> +	qd->timer_slack = pkt_ns > 100 * NSEC_PER_USEC ? 0 :
> +			  min_t(u64, 4 * pkt_ns, 100 * NSEC_PER_USEC);

[Severity: Medium]
Should timer_slack be independent of the configured target and rtt?

The four packet times and the 100 us cap are computed without looking
at b->cparams.target or b->cparams.mtu_time. Those are the values
COBALT compares the sojourn time against. On egress, cake_dequeue()
calls cobalt_should_drop() with bulk_flows set to 0, so a packet is
over target once its sojourn exceeds both p->target and
4 * p->mtu_time. cake_set_rate() sets mtu_time to one MTU time and
target to max(1.5 * mtu_time, target_ns).

The default internet preset (target 5 ms) is not affected. The
datacentre preset (rtt 100 us, target 5 us) and the lan preset (rtt
1 ms, target 50 us) are. Above about 364 Mbit/s, timer_slack is larger
than 3 * pkt_ns. A packet that waits one packet time and then the full
slack has therefore been queued longer than 4 * mtu_time.

Take datacentre at 1 Gbit/s as an example:

  pkt_ns              about 12.1 us
  timer_slack         about 48.4 us
  4 * mtu_time        about 48.4 us
  target              about 18.2 us
  interval            about 113 us

When cake_enqueue() splits a GSO skb, cobalt_set_enqueue_time() gives
all its segments the same enqueue time. Suppose the burst arrives just
before time_next_packet. The watchdog can now fire up to 48 us late,
and every segment is then dequeued with a sojourn above both
thresholds. Before this patch the first segment left within a few us.

So a single flow sending at the shaped rate can push COBALT into its
dropping state on every burst, even when the queue drains between
bursts. Once that lasts for interval, COBALT starts CE marking or
dropping with QDISC_DROP_CONGESTED, although there is no standing
queue. Lan at 500 Mbit/s behaves the same way: pkt_ns is about 24 us,
the slack about 97 us and the target 50 us.

cake_mq makes the gap wider. When cake_dequeue() divides the rate
across active queues, it calls cake_configure_rates(sch, new_rate,
true). That passes mtu = 0 to cake_set_rate(), which returns early, so
cparams.target and cparams.mtu_time keep their full-link values. The
new code still recomputes timer_slack from the divided rate.

For example, take four active queues on a 1 Gbit/s lan setup. Each
queue runs at 250 Mbit/s and gets 100 us of slack. Meanwhile
4 * mtu_time stays at about 48 us and the target at 50 us.

Would it make sense to bound timer_slack by the cparams of
tins[ft]? One option is to keep it below cparams.target and below
3 * mtu_time. Another is to leave the timer exact when the target is
that small. I'm not sure which bound you would prefer, but the slack
alone should not be able to push an uncongested flow past the AQM
threshold.

[Severity: Medium]
Should pkt_ns be computed from the overhead-adjusted length, not the raw
psched_mtu()?

The shaper charges each packet its adjusted_len, not the device MTU:

net/sched/sch_cake.c:cake_advance_shaper() {
	u32 len = get_cobalt_cb(skb)->adjusted_len;
    ...
		u64 global_dur = (len * q->rate_ns) >> q->rate_shft;
    ...
}

adjusted_len comes from cake_overhead()->cake_calc_overhead(), which adds
rate_overhead, MPU and ATM/PTM framing:

net/sched/sch_cake.c:cake_calc_overhead() {
    ...
	len = max((s32)len + q->rate_overhead, (s32)q->rate_mpu);

	if (q->atm_mode == CAKE_ATM_ATM) {
		len += 47;
		len /= 48;
		len *= 53;
	} else if (q->atm_mode == CAKE_ATM_PTM) {
    ...
}

With the 'conservative' keyword (ATM, overhead 48), a 1514 byte frame is
charged as 1749 bytes. The cutoff where one charged packet takes longer
than 100 us is then about 140 Mbit/s, not about 121 Mbit/s.

At 130 Mbit/s, pkt_ns works out to about 93 us, so timer_slack is set to
100 us. One charged packet takes about 107 us, though.

Each late wakeup then sends one packet and moves time_next_packet past the
wakeup time. cake_dequeue() re-arms the watchdog with the same slack. The
result is one packet per wakeup, each up to 100 us late, inside that rate
band.

That is the behaviour the comment says is avoided, and the v2 changelog
says it was fixed. The PTM and Ethernet keywords give narrower bands,
around 121 to 124 Mbit/s.

The same applies to this part of the commit message:

    Below about 121 Mbit/s one packet time
    is longer than the cap, so a late wakeup would still send one packet
    and only add delay: there the timer stays exact.

Would it be better to compute pkt_ns from the MTU after overhead and
framing, using the same calculation as cake_calc_overhead()? The other
option would be to make the comment and commit message less absolute.

>  }
>  
>  static void cake_reconfigure(struct Qdisc *sch)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205151156.2702805-1-julius%40bairaktaris.de
