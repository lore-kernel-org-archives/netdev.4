Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727566;
	b=D/J/gBFYO6RCFsmxpRoulutUQar/fVbzVRS3N+7FAS/xitWwefLOg08Novg3Xm3SPd3z
	 3Sa8BP31S1q+tx6OatpvKDPt270AT5CYKQLs+NNITuwCkaN69qJ8kIRuK+1O6sV/sEqVe
	 t3ljitoBaf/TYQ9nkOu330E9g+vXXfcpuVbyjDyv3VDomvicihoLUp35lsthr14fyApjD
	 DxY4fzhZfhZWKFylDQ97+m/7NXyaiK26Bi4HDmSrkYWXnbEiDhdKEJtJORDLP5mYHBfjV
	 lsaij0fRbtmGnC8+sFnm4LxI0mSokRAaOuvqzfoy38ilemvQxXhVJ3Bl5lBlzTxetHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727566;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MihTgL8EJ7xiJ8Rnk0bm5krWQtHP5SuiHWljmgmsOXY=;
	b=RF2hL8EgCiudCfvUBQDBrXwsRszVhisyFesgeN7xzu4zSVcRPsYb8uToeX121Ga356Mk
	 IYGZUnFHD2craqBHfepxULeddb/A26WXXtgQo7hMfecgev41lgL4AHdFeEmpi8Tfq0XQq
	 O0a9NdRPfg36Wzv16OJQlwMcdRoEC55clDGFwcf5kg7VSJhnsNqEHy95tp8IcVBoHwB8B
	 OE+4OTqygopAezCT4ugKuzqagx09YZQgYkqcII69xAK0f+Kaq4+JvtLvXIGgDu9PgAkup
	 /aNRWW53UjJJtVVd7fMTJ0CzH+TqT/NdRRkwuGfOynIytNpK6myNHK4DldHnevSUh0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3dwLmyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6190D606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3dwLmyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC141F000D9;
	Sun, 20 Dec 2026 00:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727566;
	bh=MihTgL8EJ7xiJ8Rnk0bm5krWQtHP5SuiHWljmgmsOXY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=G3dwLmyTWumCRRwlAq/RGIreiA/EWEVqp21mrwP8cqmG1rNE+RKD5su8nRLvAjPev
	 CpsxacF+KhqAW/ugCgIMlCQNh9rpF9bbSU7oGnCHscrqegt0nsQBP5naiVG/RgJn/1
	 WkyVGxIjQkLzIjoa4hRLsnlBQDwTRT4xLHVZva0euKBdGSH3lvjLWnnE6/2BEqXqh0
	 oFsb4GL16+BReccdj7RmfLxBtObc18YKHazw7KuNGZo4X6d16DRYHkA7wTVWHEIb0I
	 iFReR8RKBEV62zL6/dKOiLu707KBfPE/VYCHHPG5kKKChNa6taU6Lzt4oTSCFnIjHt
	 6YA2rzhx+xg5w==
Subject: Re: [PATCH net-next v19 3/4] net/sched: cap the accounted backlog
 before it can wrap
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 willemb@google.com, toke@toke.dk, victor@mojatatu.com,
 stephen@networkplumber.org, vinicius.gomes@intel.com, sashiko-bot@kernel.org
Date: Sun, 20 Dec 2026 00:46:04 +0000
Message-ID: <179772756497.3147.9051809729195527707@kernel.org>
In-Reply-To: <QDISC-BA27.v19.r0.20261217123841-3@mojatatu.com>
References: <QDISC-BA27.v19.r0.20261217123841-3@mojatatu.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 1 · High: 1 · Medium: 4 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] net/sched: single non-dodgy GSO skb wraps backlog in
  dev_requeue_skb()
- [High] For gred, the new qdisc_backlog_reconcile() runs inside
  qdisc_offload_dump_helper(), but gred applies the driver's backlog…
- [Medium] bfifo_enqueue() (net/sched/sch_fifo.c) and plug_enqueue()
  (net/sched/sch_plug.c) still book into sch->qstats.backlog but never…
- [Medium] In netem_enqueue()'s finish_segs loop, the new code sets `if
  (q->duplicate && !segs->tc_depth) segs->tc_depth = 1;` on every re-…
- [Medium] The comment on qdisc_backlog_reconcile() and the commit
  message ('reconciles the counter on that transition under the qdisc…
- [Medium] qdisc_offload_dump_helper() changes TCQ_F_OFFLOADED with
  qdisc_flag_clear()/qdisc_flag_set() (cmpxchg) outside sch_tree_lock().

--

net/sched: cap the accounted backlog before it can wrap

This patch adds a QDISC_MAX_BACKLOG ceiling that most qdiscs check at
enqueue. The ceiling stops the 32-bit sch->qstats.backlog from wrapping
when a size table or a large GSO aggregate inflates qdisc_pkt_len(). It
also spreads the parent's accounted length over GSO segments in
validate_xmit_skb_list() and caps bulk dequeue chains at QDISC_BULK_MAX.
Finally, it reconciles the counter when an offloaded qdisc falls back to
software.

Closes: https://lore.kernel.org/netdev/20260818101130.16203-1-jhs@mojatatu.com/
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260818101130.16203-1-jhs@mojatatu.com
Link: https://lore.kernel.org/netdev/CANn89iLfMJV7ancKH1Gjzzm7ZUG-gKcrczkJjJEWN5sCuWd-ug@mail.gmail.com/
Link: https://lore.kernel.org/netdev/CANn89i+GOFH_8g+vSV0jUj0aBqLYVWuFOrHuDggZu9kPC_m6tQ@mail.gmail.com/
Link: https://lore.kernel.org/netdev/87a4oottcj.fsf@toke.dk/
Link: https://lore.kernel.org/netdev/87pkxks68f.fsf@toke.dk/
Link: https://lore.kernel.org/netdev/179231932946.3135.7497478990186385688@kernel.org/
Link: https://lore.kernel.org/netdev/179269577131.3135.3967915390403138015@kernel.org/

> diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> index f36c41224bccf..b64d86f379763 100644
> --- a/net/sched/sch_api.c
> +++ b/net/sched/sch_api.c

[ ... ]

> @@ -877,30 +877,109 @@ void qdisc_tree_reduce_backlog(struct Qdisc *sch, int n, int len)

[ ... ]

> +/* The driver's share leaves with the offload; a later subtraction can wrap
> + * a counter the core already reset.  Reset to zero on the transition: the
> + * saturating decrements leave the count short only by queued bytes and exact
> + * once the queue drains.
> + */
> +static void qdisc_backlog_reconcile(struct Qdisc *sch)
> +{
> +	if (!qdisc_qlen_lockless(sch) &&
> +	    skb_queue_empty_lockless(&sch->gso_skb) &&
> +	    skb_queue_empty_lockless(&sch->skb_bad_txq))
> +		WRITE_ONCE(sch->qstats.backlog, 0);
> +	else if (READ_ONCE(sch->qstats.backlog) > QDISC_MAX_BACKLOG)
> +		WRITE_ONCE(sch->qstats.backlog, 0);
> +}

[Severity: Medium]
The comment above, and the commit message, both say the counter is reset
to zero on the transition. The commit message puts it as "reconciles the
counter on that transition under the qdisc tree lock: zero, because the
saturating decrements leave it low only by the bytes already queued and
exact once the queue drains".

If the software queue is non-empty and the counter is at or below
QDISC_MAX_BACKLOG, neither branch runs. The counter is left as it is,
including any hardware bytes a driver added while the qdisc was
offloaded.

Take an offloaded red/prio/ets/tbf/fifo whose driver has added hardware
backlog. Turning off hw-tc-offload while software packets are queued
takes the !tc_can_offload() path in qdisc_offload_dump_helper(), and the
driver is never asked to remove its share. The saturating decrements then
remove only the software bytes.

Is the counter really exact once the queue drains in that case? Later
dumps see was_offloaded == false, so nothing reconciles it again, and
qstats.backlog stays inflated until the qdisc is reset.

>  int qdisc_offload_dump_helper(struct Qdisc *sch, enum tc_setup_type type,
>  			      void *type_data)
>  {
> +	bool was_offloaded = READ_ONCE(sch->flags) & TCQ_F_OFFLOADED;
>  	struct net_device *dev = qdisc_dev(sch);
>  	int err;
>  
> -	sch->flags &= ~TCQ_F_OFFLOADED;
> -	if (!tc_can_offload(dev) || !dev->netdev_ops->ndo_setup_tc)
> +	if (!tc_can_offload(dev) || !dev->netdev_ops->ndo_setup_tc) {
> +		qdisc_flag_clear(sch, TCQ_F_OFFLOADED);
> +		if (was_offloaded) {
> +			sch_tree_lock(sch);
> +			qdisc_backlog_reconcile(sch);
> +			sch_tree_unlock(sch);
> +		}
>  		return 0;
> +	}

[Severity: Medium]
Here, and in the ndo_setup_tc() failure branch below, the flag is cleared
with qdisc_flag_clear() outside sch_tree_lock(). The lock is only taken
afterwards for qdisc_backlog_reconcile().

Enqueue runs under the root lock and reads both the flag and the counter
in qdisc_backlog_overflow():

	if (unlikely(READ_ONCE(sch->flags) & TCQ_F_OFFLOADED))
		return false;

	backlog = READ_ONCE(sch->qstats.backlog);

Between qdisc_flag_clear() and sch_tree_lock(), can an enqueue on
another CPU see the qdisc as not offloaded while qstats.backlog still
holds driver-owned bytes?

One example is a red offload whose driver wrote a wrapped -B_hw delta
into &sch->qstats inside ndo_setup_tc() after the core had reset the
counter. In that window the guard would see backlog >= QDISC_MAX_BACKLOG
and drop packets as overlimit until the reconcile runs.

The comment "a clear before it lets a concurrent enqueue treat an
offloaded counter as core-owned" seems to cover only the ndo_setup_tc()
window. Would doing the flag transition and the reconcile in a single
sch_tree_lock() section close this one too?

>  
>  	err = dev->netdev_ops->ndo_setup_tc(dev, type, type_data);
> +
> +	/* Publish once after the call: a clear before it lets a concurrent
> +	 * enqueue treat an offloaded counter as core-owned.
> +	 */
> +	if (!err) {
> +		qdisc_flag_set(sch, TCQ_F_OFFLOADED);
> +	} else {
> +		qdisc_flag_clear(sch, TCQ_F_OFFLOADED);
> +		if (was_offloaded) {
> +			sch_tree_lock(sch);
> +			qdisc_backlog_reconcile(sch);
> +			sch_tree_unlock(sch);
> +		}
> +	}

[Severity: High]
Does this reconcile run too early for gred? gred_offload_dump_stats()
passes in a separate hw_stats buffer. It applies the driver's backlog
delta only after this helper returns, and it does so even on failure:

net/sched/sch_gred.c:gred_offload_dump_stats() {
	ret = qdisc_offload_dump_helper(sch, TC_SETUP_QDISC_GRED, hw_stats);
	/* Even if driver returns failure adjust the stats - in case offload
	 * ended but driver still wants to adjust the values.
	 */
	sch_tree_lock(sch);
	for (i = 0; i < MAX_DPs; i++) {
		...
		qstats_backlog_add(sch, hw_stats->stats.qstats[i].backlog);
		...
}

The nfp ABM driver hits this. nfp_abm_qdisc_offload_stop() zeros the
band backlog_bytes. nfp_abm_gred_stats() then reports new - old = -B_hw
as a wrapped u32 and returns -EOPNOTSUPP.

With this patch the sequence becomes:

qdisc_offload_dump_helper()
    ndo_setup_tc() returns -EOPNOTSUPP
    qdisc_flag_clear(sch, TCQ_F_OFFLOADED)
    qdisc_backlog_reconcile()             /* queue empty: backlog = 0 */
gred_offload_dump_stats()
    qstats_backlog_add(sch, (u32)-B_hw)   /* backlog = 2^32 - B_hw */

Before this patch the delta cancelled the hardware share modulo 2^32.
Now the counter ends up just below U32_MAX with TCQ_F_OFFLOADED clear.
The new check in gred_enqueue() then sees backlog >= QDISC_MAX_BACKLOG
and drops every packet. In WRED mode, gred_backlog() also feeds this
value to the AQM.

The saturating decrements can't bring a high counter back down, and
later dumps have was_offloaded == false, so it is never reconciled
again.

Wouldn't this black-hole software TX through the gred qdisc until it is
reset or replaced? That looks like the "the guard then refuses every
enqueue" failure the v19 changelog says is fixed.

[ ... ]

> diff --git a/net/sched/sch_fifo.c b/net/sched/sch_fifo.c
> index 1b6388d50967f..dacff351b631c 100644
> --- a/net/sched/sch_fifo.c
> +++ b/net/sched/sch_fifo.c
> @@ -29,6 +29,9 @@ static int bfifo_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  static int pfifo_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  			 struct sk_buff **to_free)
>  {
> +	if (unlikely(qdisc_backlog_overflow(sch, skb)))
> +		return qdisc_drop_overlimit(skb, sch, to_free);
> +
>  	if (likely(sch->q.qlen < READ_ONCE(sch->limit)))
>  		return qdisc_enqueue_tail(skb, sch);
>  

[Severity: Medium]
pfifo_enqueue() and pfifo_tail_enqueue() get the ceiling, but
bfifo_enqueue() just above them does not:

net/sched/sch_fifo.c:bfifo_enqueue() {
	if (likely((u64)sch->qstats.backlog + qdisc_pkt_len(skb) <=
		   READ_ONCE(sch->limit)))
		return qdisc_enqueue_tail(skb, sch);
	...
}

plug_enqueue() has the same gap. This patch edits its limit test but
does not add a qdisc_backlog_overflow() call:

	if (likely((u64)sch->qstats.backlog + qdisc_pkt_len(skb) <=
		   q->limit)) {

Both limits are user-supplied u32 values with no bound. __fifo_init()
takes ctl->limit, and plug_init()/plug_change(TCQ_PLUG_LIMIT) take
ctl->limit/msg->limit. Either can be above QDISC_MAX_BACKLOG.

The commit message relies on "QDISC_MAX_BACKLOG keeps that reserve below
U32_MAX on top of the enqueue headroom" to leave dev_requeue_skb()
unguarded. Does that hold for a root bfifo or plug whose limit is close
to U32_MAX?

In that setup, sch_direct_xmit() drops the root lock and other CPUs fill
the queue up to the limit. If the driver then returns busy,
dev_requeue_skb() re-books the chain through qdisc_qstats_backlog_inc()
-> qstats_backlog_add(). That is a plain add, so the u32 counter can
wrap. Until the queue drains, the qdisc could then admit about another
4 GiB past its limit, and tc -s would show a wrong backlog.

Should bfifo_enqueue() and plug_enqueue() also check
qdisc_backlog_overflow(), or should their limits be capped at
QDISC_MAX_BACKLOG?

[ ... ]

> diff --git a/net/sched/sch_netem.c b/net/sched/sch_netem.c
> index 1dc2924890eb5..6cc459fd14542 100644
> --- a/net/sched/sch_netem.c
> +++ b/net/sched/sch_netem.c

[ ... ]

> @@ -656,6 +734,11 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  		while (segs) {
>  			skb2 = segs->next;
>  			skb_mark_not_on_list(segs);
> +			/* Mark only re-entering segments; tc_depth is
> +			 * shared with act_mirred.
> +			 */
> +			if (q->duplicate && !segs->tc_depth)
> +				segs->tc_depth = 1;
>  			qdisc_skb_cb(segs)->pkt_len = segs->len;
>  			last_len = segs->len;
>  			rc = qdisc_enqueue(segs, sch, to_free);

[Severity: Medium]
This marks the tail segments whenever duplication is configured, not
only when this packet was actually picked for duplication (skb2 set).

For a corrupted GSO packet that was not duplicated, the re-entering
segments now always fail the duplication test at the top of
netem_enqueue():

	if (q->duplicate && skb->tc_depth == 0 &&
	    q->duplicate >= get_crandom(&q->dup_cor, &q->prng)) {

so they get no clones at all. That differs from the commit message ("a
corrupt-split GSO under duplication yields the split plus exactly one
clone"). It also differs from the old behaviour, where each re-entering
segment could be duplicated on its own. Should the mark depend on
whether this packet was duplicated?

There is a second effect. skb->tc_depth is also the act_mirred recursion
budget: tcf_mirred_act() drops at skb->tc_depth >= MIRRED_DEFER_LIMIT,
and tcf_mirred_forward() increments it on each ingress redirect. Nothing
resets it, so the original (non-duplicate) segments now leave netem with
one less mirred redirect hop.

Is that intended? Neither effect is mentioned in the commit message.

[ ... ]

> diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
> --- a/include/net/sch_generic.h
> +++ b/include/net/sch_generic.h
> @@ -915,6 +939,36 @@ static inline unsigned int qdisc_pkt_len(const struct sk_buff *skb)
>  	return qdisc_skb_cb(skb)->pkt_len;
>  }
>  
> +#define QDISC_PKT_LEN_MAX	BIT(20)	/* 1 MiB */
> +
> +/* Keep the unguarded bulk requeue chain out of the room below U32_MAX. */
> +#define QDISC_BULK_MAX		(2 * QDISC_PKT_LEN_MAX)
> +
> +/* Headroom below U32_MAX for a bulk chain plus the largest packet twice
> + * over (a netem child books its clone before the original).
> + */
> +#define QDISC_MAX_BACKLOG	(U32_MAX - 2 * QDISC_PKT_LEN_MAX - \
> +				 QDISC_BULK_MAX)
> +
> +/* Would this packet wrap sch->qstats.backlog?  GSO can exceed
> + * QDISC_PKT_LEN_MAX; an offloaded counter is not core-owned.
> + */
> +static inline bool qdisc_backlog_overflow(const struct Qdisc *sch,
> +					  const struct sk_buff *skb)
> +{
> +	u32 len = qdisc_pkt_len(skb);
> +	u32 backlog;
> +
> +	if (unlikely(READ_ONCE(sch->flags) & TCQ_F_OFFLOADED))
> +		return false;
> +
> +	backlog = READ_ONCE(sch->qstats.backlog);
> +	if (likely(len <= QDISC_PKT_LEN_MAX))
> +		return backlog >= QDISC_MAX_BACKLOG;
> +	/* Account for a netem clone booked in the same enqueue. */
> +	return (u64)backlog + 2 * (u64)len > U32_MAX - QDISC_BULK_MAX;
> +}
> +
>  static inline unsigned int qdisc_pkt_segs(const struct sk_buff *skb)
>  {
>  	u32 pkt_segs = qdisc_skb_cb(skb)->pkt_segs;

[Severity: Critical]
The ceiling arithmetic assumes no single packet is accounted above
QDISC_PKT_LEN_MAX, but this branch explicitly admits one. Is the
unguarded requeue still bounded when the head of a bulk chain is
itself bigger than the reserve below U32_MAX?

qdisc_pkt_len_segs_init() only enforces QDISC_PKT_LEN_MAX for
SKB_GSO_DODGY packets. For a locally generated TCP GSO skb it adds
(gso_segs - 1) * hdr_len unconditionally. A large gso_max_size (veth,
ifb, vxlan, geneve, BIG TCP), a small MSS, and IPv6 extension headers
set with IPV6_DSTOPTS/IPV6_HOPOPTS can therefore produce a pkt_len of
several MiB. Even at the legacy 64 KiB GSO size, an 88 byte MSS with
about 4 KiB of headers per segment gives roughly 3.15 MiB. All of
this is reachable from an unprivileged user namespace.

On a mostly empty qdisc, (u64)backlog + 2 * len stays below
U32_MAX - QDISC_BULK_MAX, so such a packet P is admitted.

The QDISC_BULK_MAX checks in try_bulk_dequeue_skb() and
try_bulk_dequeue_skb_slow() only stop further nskb from being
appended. The head skb that dequeue_skb() already took off is never
bounded. That gives this sequence:

sch_direct_xmit()
    P dequeued, backlog -= pkt_len(P)
    root lock dropped
        other CPUs enqueue up to QDISC_MAX_BACKLOG - 1, plus one
        last 1 MiB packet: backlog = U32_MAX - 3 MiB - 1
    validate_xmit_skb_list()   /* segments share pkt_len(P) */
    dev_hard_start_xmit() returns NETDEV_TX_BUSY
    root lock retaken
    dev_requeue_skb()
        qdisc_qstats_backlog_inc() for each segment
        /* adds > 3 MiB, backlog wraps to a small value */

The same thing happens when the txq is frozen or stopped, or when
xfrm sets again. Once qstats.backlog has wrapped low,
qdisc_backlog_overflow() admits several more MiB while gigabytes are
still queued. That is exactly the state the commit message sets out
to prevent:

- the AQM reads a small backlog;
- fq_codel's per-flow q->backlogs[] can wrap, so fq_codel_drop()
  picks an empty flow and dereferences the NULL returned by
  dequeue_head();
- the saturating decrements plus the modular
  qdisc_qstats_backlog_apply() can later leave the counter stuck
  above QDISC_MAX_BACKLOG, so the qdisc refuses everything.

The QDISC_MAX_BACKLOG comment says the headroom covers "the largest
packet twice over", but the largest packet here is not
QDISC_PKT_LEN_MAX. Which fix did you have in mind?

- qdisc_backlog_overflow() refuses anything the requeue reserve
  cannot hold;
- qdisc_pkt_len_segs_init() applies the QDISC_PKT_LEN_MAX bound to
  non-dodgy GSO as well;
- the head of the chain gets its own check before dev_requeue_skb()
  re-books it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v19.r0.20261217123841%40mojatatu.com
