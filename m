Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508989;
	b=qlPcAVsfRvOU1DQp1+JLEBjqaPSyR1/FdQeaTmNySmsHW28OxCBdKz0da62w9mP/r7WI
	 f6NpdWm8q2XXjuZpBDviudQPBwTJEV/MwT87gh+nvdqama1WXE6xGr9gfIhusMB6ff35a
	 c/EzV3vMxsJQMd2Z11Y8Nk34PsB9bG9hty/dskIgFYUkd9KvEq3Px44vhls4lWD/0Lh4q
	 jGqVFBnPahyPc3KAPtVUVxpugbW6jB6jUFyfEs+BxVMAuktuatNu/D+0N9ettMlgz99kt
	 6XEa4EF7ULgJ/GfsVBvTkO8mRz3WAe7wAVCCCo9u3qOpwcHC/ImdJDBUQrXmyNC7H9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508989;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pb5uWA0C7xltmM3OVS5pDgd23aX2ENg/HdUNCCC3IT8=;
	b=UNRaRhb7wk5oxpY9hKp0ndFPXctbq0k/yxvMN1tYjTyiZuP2StCO/HA4bw3mfPtfYP0h
	 ctYRqQc6Hrx9x9KVnNSe3M1//64AuMFVw5vGKYU8xz7i06NvXZzjKgt7u9Zl+VbeYyBU0
	 lbL1vXh3Tq7ppNTP9WWmy3Td+w1GPhELpYMn9FATyNYJaVCpeb44ozJTpjstymAE44w9H
	 YwlgAX8Uq3+x7acBa0AKh3x/NrrOdXQ5YzAfdChHaYPnlog1Bfr/FJFNLlQOW6HHcEnSH
	 Lq/lZvOMCJXo1LyhYj8tW78rblQCVWFjvfr9KhkxaafxcDaEYu/0kJ6dU8sQG8+zjmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNSk2bot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A02D606A331
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNSk2bot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5533D1F00936;
	Thu, 17 Dec 2026 12:03:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508989;
	bh=pb5uWA0C7xltmM3OVS5pDgd23aX2ENg/HdUNCCC3IT8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NNSk2botEYkxgvOeBsbaP3UWjJTwoFKSU/+GIowFcOCNYoLoIBQ8kCi16mC+noMas
	 PI1BGuMDIkWeDM09KK9sVQcaPCS4V8LMgdhA50ufWY9uvN5T9GgZjm6vAtNm2GSnR8
	 AGMEg/IdPcQ1KI8fNYWc6CLSqJ/eH1rYIuOqtA/Nsv00rQv9Y0LO6ElAqM04fC5lQg
	 HHWSrfMb/P/2FudwI/yGEjG5qjHpBuegTaKm53thkdHNGLvhdGms/3C7M/bhPzmUCt
	 jbgOVFavTcDEk3VYDPBl0fCgqMfiRm+iWH5ffxogPePqx0kT4i4VK+6tNJ9BO+vmZk
	 O7PS9sUYMZiSg==
Subject: Re: [PATCH net-next v18 3/4] net/sched: cap the accounted backlog
 before it can wrap
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 willemb@google.com, toke@toke.dk, victor@mojatatu.com,
 stephen@networkplumber.org, vinicius.gomes@intel.com, sashiko-bot@kernel.org
Date: Thu, 17 Dec 2026 12:03:07 +0000
Message-ID: <179750898785.3147.5840246176070017004@kernel.org>
In-Reply-To: <QDISC-BA27.v18.r0.20261213053114-3@mojatatu.com>
References: <QDISC-BA27.v18.r0.20261213053114-3@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 1 · High: 2 · Medium: 3 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] net/sched: dev_requeue_skb() wraps backlog after bulk
  dequeue refill
- [High] The per-segment pkt_len split in validate_xmit_skb_list()
  (net/core/dev.c) runs only under `if (skb != orig)`.
- [High] net/sched: unoffload backlog wrap black-holes traffic after flag
  clear
- [Medium] taprio_reconcile_backlog() never resyncs.
- [Medium] net/sched: netem_enqueue() duplicate GSO split can wrap
  ancestor backlog
- [Medium] net/sched: tbf_segment() under-reserves backlog with
  duplicating netem child
- [Low] qdisc_backlog_overflow(), tbf_segment() and
  qdisc_ancestors_backlog_room() now read TCQ_F_OFFLOADED locklessly on…
- [Low] netem_enqueue() now sets `segs->tc_depth = 1` on every tail
  segment of a corrupt-split GSO packet whenever q->duplicate is non-…
- [Low] taprio_graft() rejects any child with TCQ_F_NO_BACKLOG (for
  example multiq) with -EOPNOTSUPP ('taprio cannot mirror a pass-through…
- [Low] The commit message does not mention that the patch adds new
  shared flag APIs, qdisc_flag_set()/qdisc_flag_clear() (cmpxchg on…
- [Low] BASELINE: NOT CONFIRMED (retained only because
  requires_validation=true).
- [Low] net/sched: incomplete Qdisc->flags atomic conversion and unmarked
  read

--

net/sched: cap the accounted backlog before it can wrap

This patch adds a QDISC_MAX_BACKLOG ceiling and a qdisc_backlog_overflow()
enqueue guard to the built-in qdiscs. The goal is that the 32-bit
qstats.backlog cannot wrap when a size table or BIG TCP inflates
qdisc_pkt_len().

validate_xmit_skb_list() now spreads a GSO parent's accounted length over
its segments, so that dev_requeue_skb() re-books exactly what was dequeued.
The patch also adds an ancestor room check for qdiscs that split GSO
packets, and changes taprio to mirror its children's backlog.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260818101130.16203-1-jhs@mojatatu.com
Link: https://lore.kernel.org/netdev/CANn89iLfMJV7ancKH1Gjzzm7ZUG-gKcrczkJjJEWN5sCuWd-ug@mail.gmail.com/
Link: https://lore.kernel.org/netdev/CANn89i+GOFH_8g+vSV0jUj0aBqLYVWuFOrHuDggZu9kPC_m6tQ@mail.gmail.com/
Link: https://lore.kernel.org/netdev/87a4oottcj.fsf@toke.dk/
Link: https://lore.kernel.org/netdev/87pkxks68f.fsf@toke.dk/
Link: https://lore.kernel.org/netdev/179231932946.3135.7497478990186385688@kernel.org/
Link: https://lore.kernel.org/netdev/179269577131.3135.3967915390403138015@kernel.org/

> What else changes, all of it a consequence of the same bound:

[Severity: Low]
This isn't a bug, but the patch carries several changes besides the ceiling
under a single Fixes: tag:

  - the taprio mirror rework
  - the pkt_len split in validate_xmit_skb_list()
  - the saturating helpers
  - the plug, hhf, skbprio and netem changes

Most of these are listed in this section. The plug_enqueue() change is
self-consistent, since qdisc_enqueue_tail() books qdisc_pkt_len().

Would it be worth splitting some of these into separate patches?

> diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
> index 1acaadb3e2cf0..5d444e9f6d0af 100644
> --- a/include/net/sch_generic.h
> +++ b/include/net/sch_generic.h

[ ... ]

> @@ -142,6 +143,29 @@ struct Qdisc {
>  	long privdata[] ____cacheline_aligned;
>  };
>  
> +/* Concurrent writers (a dump, a parent's dequeue) can lose a flag bit, so
> + * these two go through a compare-and-swap.
> + */
> +static inline void qdisc_flag_set(struct Qdisc *q, unsigned int flag)
> +{
> +	unsigned int old, new;
> +
> +	do {
> +		old = READ_ONCE(q->flags);
> +		new = old | flag;
> +	} while (cmpxchg(&q->flags, old, new) != old);
> +}

[Severity: Low]
The conversion to qdisc_flag_set() and qdisc_flag_clear() looks
incomplete.

The test right above this line is still a plain read of
qdisc->flags. It runs from a parent's dequeue in softirq under the
root lock. Meanwhile qdisc_offload_dump_helper() now does two cmpxchg
writes to the same word, under RTNL only.

Several live writers also still do plain read-modify-writes on
sch->flags:

  - __fifo_init() is ->change() for pfifo, bfifo and
    pfifo_head_drop. It sets or clears TCQ_F_CAN_BYPASS under RTNL,
    without the qdisc lock.
  - tc_new_tfilter() clears TCQ_F_CAN_BYPASS on a live qdisc.
  - cake_reconfigure() is reached from cake_enqueue() under the qdisc
    lock. It clears TCQ_F_CAN_BYPASS without RTNL.

Any of these racing with qdisc_warn_nonwc() can still drop
TCQ_F_WARN_NONWC, so the once-only warning can fire again. KCSAN will
also report them against the new READ_ONCE(sch->flags) readers in
qdisc_backlog_overflow() and qdisc_ancestors_backlog_room().

TCQ_F_OFFLOADED itself does not look like it can be lost.
__fifo_init() and tc_new_tfilter() run under RTNL for the offloadable
qdiscs, so they serialize with the dump helper.

The comment above qdisc_flag_set() says a concurrent writer can lose
a flag bit. Should the remaining writers go through the helpers too,
with a READ_ONCE() for the test in qdisc_warn_nonwc()? Or is the
intent only to protect TCQ_F_OFFLOADED? In that case, could the
comment say so?

[Severity: Low]
This isn't a bug, but the commit message does not mention any of the
following:

  - the new qdisc_flag_set() and qdisc_flag_clear() helpers
  - the conversion of qdisc_warn_nonwc() and qdisc_offload_dump_helper()
    to those helpers
  - the move of QDISC_PKT_LEN_MAX from pkt_sched.h to sch_generic.h

The cmpxchg closes a lost-update race between a dump toggling
TCQ_F_OFFLOADED and a parent's dequeue setting TCQ_F_WARN_NONWC on the
child. That race only matters now that the enqueue guard reads
TCQ_F_OFFLOADED.

The only related sentence in the commit message is:

  "htb_init() reaches the same state through htb_offload(), so it needs no
  second setter."

htb_init() still does a plain write:

	sch->flags |= TCQ_F_OFFLOADED;

This is safe only because it runs before the qdisc is visible.

Could the commit message describe the new helpers and the race they close?

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> index 9d08c3a33600e..0adb07e71c5fd 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -4288,11 +4288,35 @@ static struct sk_buff *validate_xmit_skb(struct sk_buff *skb, struct net_device

[ ... ]

>  struct sk_buff *validate_xmit_skb_list(struct sk_buff *skb, struct net_device *dev, bool *again)
>  {
>  	struct sk_buff *next, *head = NULL, *tail;
>  
>  	for (; skb != NULL; skb = next) {
> +		unsigned int pkt_len = qdisc_pkt_len(skb);
> +		struct sk_buff *orig = skb;
> +
>  		next = skb->next;
>  		skb_mark_not_on_list(skb);
>  
> @@ -4303,6 +4327,9 @@ struct sk_buff *validate_xmit_skb_list(struct sk_buff *skb, struct net_device *d
>  		if (IS_ERR_OR_NULL(skb))
>  			continue;
>  
> +		if (skb != orig)
> +			qdisc_split_pkt_len(skb, pkt_len);
> +

[Severity: High]
Does this test skip the split for fraglist GSO lists?

For SKB_GSO_FRAGLIST, skb_segment_list() uses the original skb as the head
of the list it returns:

net/core/skbuff.c:skb_segment_list() {
    ...
    skb_get(skb);

    return skb;
}

validate_xmit_skb() then does consume_skb(skb); skb = segs;, so the pointer
it hands back equals orig and qdisc_split_pkt_len() is not called.

Each frag_list member was built with __copy_skb_header(nskb, skb), which
does:

    memcpy(new->cb, old->cb, sizeof(old->cb));

So the head and every member still carry the parent's full
qdisc_pkt_len().

If the driver then returns NETDEV_TX_BUSY or the txq is stopped,
dev_requeue_skb() calls qdisc_qstats_backlog_inc() once per member, through
the modular qstats_backlog_add(). That books N times the parent length after
the dequeue removed it once. The commit message says this goes away:

  "a requeue then re-books exactly what the dequeue removed."

The new comment in dev_requeue_skb() ("Each segment carries its share")
would not hold for these lists either.

Take a stab that inflates pkt_len to QDISC_PKT_LEN_MAX, with the root
counter near QDISC_MAX_BACKLOG. The extra (N-1) MiB is then larger than the
2 * QDISC_PKT_LEN_MAX headroom.

Can the u32 root backlog wrap low on this requeue, and then stay
understated through the saturating qdisc_qstats_backlog_dec()?

One way to reach this is forwarded rx-gro-list traffic that leaves through
a device without NETIF_F_GSO_FRAGLIST, behind an egress that applies
backpressure. The tun IFF_BACKPRESSURE setup in the reproducer is one
example.

There is also a more speculative variant. orig is compared after
validate_xmit_skb() may already have freed it; for example, the TLS SW
fallback replaces the skb. A newly allocated head could then reuse orig's
address and take the same skip.

Would it work to drop the identity test and always call
qdisc_split_pkt_len(), which already returns early when nseg < 2? Testing
skb->next instead might also work.

> diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> index f36c41224bccf..c68be2729e980 100644
> --- a/net/sched/sch_api.c
> +++ b/net/sched/sch_api.c

[ ... ]

> @@ -877,20 +877,75 @@ void qdisc_tree_reduce_backlog(struct Qdisc *qdisc, int n, int len)

[ ... ]

>  int qdisc_offload_dump_helper(struct Qdisc *sch, enum tc_setup_type type,
>  			      void *type_data)
>  {
>  	struct net_device *dev = qdisc_dev(sch);
>  	int err;
>  
> -	sch->flags &= ~TCQ_F_OFFLOADED;
> +	qdisc_flag_clear(sch, TCQ_F_OFFLOADED);
>  	if (!tc_can_offload(dev) || !dev->netdev_ops->ndo_setup_tc)
>  		return 0;
>  
> @@ -899,7 +954,7 @@ int qdisc_offload_dump_helper(struct Qdisc *sch, enum tc_setup_type type,
>  		return 0;
>  
>  	if (!err)
> -		sch->flags |= TCQ_F_OFFLOADED;
> +		qdisc_flag_set(sch, TCQ_F_OFFLOADED);
>  
>  	return err;
>  }

[Severity: High]
Can this test permanently black-hole a qdisc that was offloaded and
then fell back to software?

On mlxsw (prio, ets, red, tbf) and nfp (red, gred), the stats dump
adds hardware occupancy into sch->qstats.backlog. The driver keeps the
same amount as a baseline.

A link flap goes through dev_deactivate() and qdisc_reset(). That
zeroes q.qlen and qstats.backlog, but the driver baseline stays.

Now suppose the offload stops while the kernel qdisc stays attached.
One way is a tc qdisc change whose parameters the hardware rejects;
prio_tune(), ets_qdisc_change(), __red_change(), tbf_change() and
gred_change() all ignore that error. The driver then subtracts its
baseline from the zeroed counter without saturating:

  - mlxsw_sp_qdisc_leaf_unoffload() and
    __mlxsw_sp_qdisc_ets_unoffload() do qstats->backlog -= backlog.
  - After nfp_abm_qdisc_offload_stop(), nfp_abm_red_stats() and
    nfp_abm_gred_stats() apply 0 minus the previous backlog.

The counter becomes U32_MAX - B + 1. That is above QDISC_MAX_BACKLOG
for any baseline B up to 2 MiB.

That dump returns -EOPNOTSUPP, so qdisc_offload_dump_helper() leaves
TCQ_F_OFFLOADED clear.

>From then on, every enqueue in prio_enqueue(), ets_qdisc_enqueue(),
red_enqueue(), tbf_enqueue() and gred_enqueue() sees the flag clear
and the counter at or above the ceiling. Each packet is dropped as
overlimit. With q.qlen at zero nothing dequeues, so the counter never
comes back down. This includes ARP, LACP and other CPU-originated
control traffic on the port, until the qdisc is replaced.

Before this patch, a driver-wrapped counter only showed up as wrong
statistics.

What is the intended handling? Some options:

  - resync or clear the counter in the core when TCQ_F_OFFLOADED goes
    away
  - have the guard not trust the counter when q.qlen is zero
  - expect those drivers to saturate their unoffload subtraction

[Severity: Low]
qdisc_backlog_overflow(), tbf_segment() and qdisc_ancestors_backlog_room()
now read TCQ_F_OFFLOADED locklessly on the enqueue path. Here the flag is
cleared for the whole ndo_setup_tc() call and set again only afterwards.

This helper is reached from the red, tbf, prio, ets, fifo, gred and mq dump
and stats callbacks. Those hold RTNL (tc_dump_qdisc() does ASSERT_RTNL()),
but not the qdisc lock the enqueue holds.

Can an enqueue on another CPU see the transient clear and apply the ceiling
to a counter that holds hardware bytes?

Drivers such as mlxsw write that counter directly, in
mlxsw_sp_qdisc_update_stats():

	stats_ptr->qstats->backlog += mlxsw_sp_cells_bytes(mlxsw_sp, backlog);

The cmpxchg helpers make each bit update atomic, but readers can still see
the state between the clear and the set. Before this patch, the data path
never acted on this flag.

Would publishing the final flag value with a single store avoid the window?
Keying the exemption on a separate, stable latch is another option.

[ ... ]

> diff --git a/net/sched/sch_netem.c b/net/sched/sch_netem.c
> index 1dc2924890eb5..ca4ecccaa9d9a 100644
> --- a/net/sched/sch_netem.c
> +++ b/net/sched/sch_netem.c

[ ... ]

> @@ -656,6 +735,11 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  		while (segs) {
>  			skb2 = segs->next;
>  			skb_mark_not_on_list(segs);
> +			/* Only a re-entering segment is marked; tc_depth is
> +			 * shared with act_mirred's budget.
> +			 */
> +			if (q->duplicate && !segs->tc_depth)
> +				segs->tc_depth = 1;
>  			qdisc_skb_cb(segs)->pkt_len = segs->len;
>  			last_len = segs->len;
>  			rc = qdisc_enqueue(segs, sch, to_free);

[Severity: Low]
Does this mark stay on the tail segments after they leave netem?

It is set whenever q->duplicate is non-zero, including for packets that
were never duplicated. skb->tc_depth is a 2-bit field that nothing in the
tree resets.

act_mirred uses the same field as its redirect budget in
net/sched/act_mirred.c:

	skb->tc_depth >= MIRRED_DEFER_LIMIT)) {

So the marked tail segments lose one redirect-to-ingress hop. A later
netem's skb->tc_depth == 0 gate also never duplicates them, while the first
segment of the same packet stays eligible.

The comment covers the act_mirred sharing. Is the effect on downstream netem
instances intended as well?

[ ... ]

> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 5a1dca9d5e9de..773d489878184 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c

[ ... ]

> @@ -585,10 +589,113 @@ static bool taprio_skb_exceeds_queue_max_sdu(struct Qdisc *sch,

[ ... ]

> +/* Resync only when the guard would refuse; the queue count can shrink. */
> +static void taprio_reconcile_backlog(struct Qdisc *sch)
> +{
> +	struct taprio_sched *q = qdisc_priv(sch);
> +
> +	/* Called from qdisc_ancestors_backlog_room() under the root lock before
> +	 * it refuses a descendant's growth on a mirror a child's control plane
> +	 * may have moved.  A mirror transaction in flight already holds a
> +	 * snapshot; resyncing would publish its delta twice.
> +	 */
> +	if (q->mirror_child)
> +		return;
> +	taprio_resync_backlog(sch);
> +}

[Severity: Medium]
Can the resync here ever run?

The only caller is qdisc_ancestors_backlog_room(). That is reached from
netem_enqueue(), tbf_segment() and dualpi2_qdisc_enqueue(), and from cake
later in the series.

Below a software or txtime-assist taprio, those enqueue paths only run
inside a mirror transaction:

taprio_enqueue_one()
    q->mirror_child = child;
    qdisc_enqueue(skb, child, to_free);

taprio_dequeue_from_txq()
    q->mirror_child = child;
    child->ops->peek(child) / qdisc_dequeue_peeked(child)

taprio_peek() is a WARN_ONCE() stub that returns NULL, so no child peek
happens outside a transaction. In full offload, taprio_resync_backlog()
returns early anyway.

So q->mirror_child is always non-NULL here, and the early return is always
taken. The commit message says the mirror is:

  "resynced at dump, at graft, before the guard refuses, and before a
  descendant's split reservation is refused."

taprio children carry TCQ_F_NOPARENT, and taprio_init() now sets it too. A
child's ->change() or purge reduce therefore stops at the child, and the
mirror can be stale high.

If the mirror sits within slen of QDISC_MAX_BACKLOG,
taprio_backlog_overflow() does not resync, because it only does so at
>= QDISC_MAX_BACKLOG.

Would every descendant split or netem duplicate then be refused as overlimit
until a dump or graft resyncs the mirror?

[ ... ]

> @@ -2359,6 +2500,15 @@ static int taprio_graft(struct Qdisc *sch, unsigned long cl,
>  	if (!new)
>  		new = &noop_qdisc;
>  
> +	/* A pass-through child books nothing, so its subtree would vanish from
> +	 * the mirror and an unmirrored requeue could wrap this counter.
> +	 */
> +	if (new != &noop_qdisc && (new->flags & TCQ_F_NO_BACKLOG)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "taprio cannot mirror a pass-through qdisc");
> +		return -EOPNOTSUPP;
> +	}
> +

[Severity: Low]
Should this refusal apply only in the software and txtime-assist modes?

In full offload, the children are attached directly to the netdev TX
queues, the mirror never runs, and taprio_resync_backlog() returns early.

Before this patch, a pass-through child such as multiq could be grafted
under a full-offload taprio class. Now that graft fails with -EOPNOTSUPP.

[ ... ]

> diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
> --- a/net/sched/sch_generic.c
> +++ b/net/sched/sch_generic.c
> @@ -216,6 +216,9 @@ static inline void dev_requeue_skb(struct sk_buff *skb, struct Qdisc *q)
>  			qdisc_qstats_cpu_qlen_inc(q);
>  		} else {
>  			q->qstats.requeues++;
> +			/* Each segment carries its share, so re-booking the
> +			 * list adds exactly what the dequeue removed.
> +			 */
>  			qdisc_qstats_backlog_inc(q, skb);
>  			qdisc_qlen_inc(q);
>  		}

[Severity: Medium]
Is one copy of slen enough when the tbf child is a duplicating netem?

tbf_segment() reserves slen on itself and its ancestors. It then
hands every segment to q->qdisc with tc_depth still zero. It books
len on tbf only after the loop, through qstats_backlog_add() and
qdisc_tree_reduce_backlog().

If q->qdisc is netem with duplicate set, each segment can be cloned
and re-enqueued at the root. The clone is already a single segment
that fits q->max_size. So in tbf_enqueue() it takes the direct path,
not tbf_segment().

There, qdisc_backlog_overflow() on tbf and on every ancestor admits
it all the way up to QDISC_MAX_BACKLOG. The clones use up the headroom
the reservation set aside for the segments, and the deferred booking
of len then lands on top.

Start from QDISC_MAX_BACKLOG - slen. tbf and its ancestors can end up
near QDISC_MAX_BACKLOG + slen. That wraps the u32 counter once slen
exceeds 2 * QDISC_PKT_LEN_MAX, for example with a BIG TCP or
tunnelled GSO packet.

The v18 changelog moved from two reserved copies to one, on the basis
that a duplicate reaches the same check. For tbf, the duplicate never
goes through tbf_segment(), so it never sees the reservation.

Should tbf book each segment as it is accepted, so a re-entering clone
sees it? Or should the reservation cover a duplicate again when the
child can duplicate?

[Severity: Critical]
Can this requeue still wrap q->qstats.backlog, even when every
segment carries its share?

sch_direct_xmit() drops the root lock before validate_xmit_skb_list()
and dev_hard_start_xmit(). The batch it holds came from dequeue_skb().
try_bulk_dequeue_skb() budgets that batch by nskb->len, not by
qdisc_pkt_len().

Take a size table that inflates every packet to QDISC_PKT_LEN_MAX. One
batch can then remove up to 65 MiB of accounted length from the
counter. Even when qdisc_may_bulk() is false,
try_bulk_dequeue_skb_slow() can take nine packets, which is 9 MiB.
Both are well past the 2 * QDISC_PKT_LEN_MAX headroom above
QDISC_MAX_BACKLOG.

While the lock is dropped, qdisc_backlog_overflow() on another CPU
sees the lowered counter. It admits new packets until the counter is
back at QDISC_MAX_BACKLOG.

If the driver then returns NETDEV_TX_BUSY, or the txq is frozen, this
loop adds the whole batch back through the unsaturated
qdisc_qstats_backlog_inc(). The u32 counter wraps to a few MiB while
more than 4 GiB is still queued.

After that the guard admits more packets:

  - In fq_codel, a per-flow q->backlogs[] entry can wrap to zero.
    fq_codel_drop() then picks an empty flow and dereferences the NULL
    returned by dequeue_head().
  - In cake, b->backlogs[] wraps the same way. cake_drop() then picks
    an empty flow without lowering q->buffer_used, and cake_enqueue()
    spins in its drop loop.

There is also a later effect. Once the low counter saturates at zero
in qdisc_qstats_backlog_dec() with packets still queued, a modular
qdisc_qstats_backlog_apply() can push it back above the ceiling.

The setup is the same one as the reproducer in the commit message:
tun with IFF_BACKPRESSURE, a size table and two sending threads. It
needs no GSO and is reachable from an unprivileged user namespace.

How is the headroom meant to cover bytes that are out of the counter
only because the root lock was dropped? Two directions would be:

  - bound the bulk dequeue by accounted length
  - keep the in-flight batch counted until the transmit result is
    known

I am not sure which fits better with the exact requeue accounting
this patch relies on.

[ ... ]

> @@ -567,8 +625,27 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  		struct Qdisc *rootq = qdisc_root_bh(sch);
>  
>  		skb2->tc_depth++; /* prevent duplicating a dup... */
> -		rootq->enqueue(skb2, rootq, to_free);
> -		skb2 = NULL;
> +		/* The clone re-enters before this packet is booked, so
> +		 * pre-book it; undo below if the ancestor has no room.
> +		 */
> +		if (unlikely(!qdisc_ancestors_backlog_room(sch, prev_len))) {
> +			netem_mark_overlimit(skb2);
> +			__qdisc_drop(skb2, to_free);
> +			qdisc_qstats_overlimit(sch);
> +			skb2 = NULL;
> +		} else {
> +			/* The enqueue guard above bounds this counter, so the
> +			 * pre-book fits; undo it once the clone is in.
> +			 */
> +			qstats_backlog_add(sch, prev_len);
> +			qdisc_qlen_inc(sch);
> +			qdisc_tree_reduce_backlog(sch, 0, -(s64)prev_len);
> +			rootq->enqueue(skb2, rootq, to_free);
> +			qdisc_tree_reduce_backlog(sch, 0, prev_len);
> +			qstats_backlog_sub(sch, prev_len);
> +			qdisc_qlen_dec(sch);
> +			skb2 = NULL;
> +		}
>  	}
>  
>  	qdisc_qstats_backlog_inc(sch, skb);

[Severity: Medium]
Does the duplicate path leave room for both corrupt splits?

Take q->corrupt and q->duplicate both set, with skb GSO. skb2 is
cloned from the unsegmented packet before netem_segment() runs.
netem_split_over_ceiling() then checks the ancestors for one copy of
the segment sum, slen.

Before rootq->enqueue(skb2), only prev_len is pre-booked here and on
the ancestors. With a size table that shrinks the accounted length,
prev_len can be as small as one byte.

skb2 re-enters at the root and comes back to netem_enqueue(). It can
take the corrupt branch again. Its own netem_split_over_ceiling()
check then passes against the room the outer packet already reserved,
and it books its slen on the ancestors.

When control returns, the pre-book is undone. The outer segments are
enqueued at finish_segs and pushed up through
qdisc_tree_reduce_backlog(), with no further room check.

So the ancestors grow by about 2 * slen against a reservation of
slen. Consider a classful ancestor whose sibling class already holds
backlog near the ceiling. Once slen - prev_len exceeds
2 * QDISC_PKT_LEN_MAX, its u32 qstats.backlog wraps. Any AQM that
reads that counter then sees a small backlog.

The commit message says a duplicate reaches the same check. But when
skb2 reaches it, the outer split's slen is not visible on any counter.

Would it be correct to pre-book the outer split's segment sum instead
of prev_len while skb2 is in flight? Or should both copies be
reserved when skb2 is itself GSO?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v18.r0.20261213053114%40mojatatu.com
