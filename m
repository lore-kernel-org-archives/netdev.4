Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229675;
	b=XpFEoGEZ5Yy1koIF2BGTnPrZfrs1iiJJaD4NxbpyUp78IfLAMo+oHoMPeQEMCXCCeaFO
	 JIP4S4CusOESI6cATez6tTrS+yerBC1e+ni2V0PQf2gacU2E/JZtM9VU8XNOx/qc4pRcX
	 pcBwdSLX3GhfDjqj+KYZwqdXFC7r00noJNHB3wH9YY+gHX7sicaOCHrLa9dVwdgOD40Kp
	 vlP9nBbXmPkZ/79sLCjEqWqrqFPlqev2rMNNrb+DgiW1fUAboH5Ib9e8hr8SXyvh+RdtI
	 piIH5gpEYmZThZGk25pch8idJsCLZ6xJhYHjzazOKe5JYdSM+JwrzxESh7xTQ9D//dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229675;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3MBzrEFfnf9Z3aUIQ7hnRKejd7CH6VdcQe4CrB9ufu8=;
	b=bpmorGqb73GLpLXuuLLUHg1KKxjPjc2iXmNQVskyeEgOm5MoKuhJ+MxlwyYMFtJW6Pwn
	 ZmSCX27FdZnikOFc6C8KLHpxZIuE7wAphd70rMvvh7X9BLdCOQJgR+8M1zVflNHCcgER7
	 5aaij0KdphBEE4plpD2lQhMyOeoX+o31X6cuBO0+xe1hemRIBz8D2/TFYiSFmiRHelPdT
	 vQ20qiDZWsp0z+TNwL7OXxBlWxhDb9VBaMi9X3Ftz3FazbXT/r8tX/xokyWt+c8BHIsCu
	 o0RzJkiXuFERUFpOY1h9hNCa2QKJrFp/S+//68fGse9tO7CXk3EGg0iwHtdaZ4R4zxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AM9ZJUz7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAAD606A32E
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AM9ZJUz7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B321F01569;
	Mon, 14 Dec 2026 06:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229674;
	bh=3MBzrEFfnf9Z3aUIQ7hnRKejd7CH6VdcQe4CrB9ufu8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AM9ZJUz73rAjD/thzALMsfVbY1zAcWDn141LSbIfH3dIffzMQ5AsxlfKvAbB1DXnW
	 xVIgxcW4xAAwCueGLFGqXNGy4EQ8GIwWe0JBIazLQxOmgnaQUrhY4ui/RDS+K2zov4
	 fAbgC3bGwzO+YQGFFNl6gDbaNKdn2d8IRVjcVdg4qOmdEjIxZ9fj/v7DR0QhK5rTlp
	 KvgTfP/l7GDNkQg9C98X0RbvOf/TLRR36aF+Rizzx1aVhnBIiT4mu2asmjetNLMjOA
	 3TY+gy7aUXX7nCVTJcVudQP/x9XkjyfERowgRgqX2ocqiODwCReemm6TWzBIAOAJIX
	 RXhbyT3ZImjTw==
Subject: Re: [PATCH net-next v17 3/4] net/sched: cap the accounted backlog
 before it can wrap
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 jiri@resnulli.us, stephen@networkplumber.org, vinicius.gomes@intel.com,
 toke@toke.dk, victor@mojatatu.com, bjorn@kernel.org, sashiko-bot@kernel.org
Date: Mon, 14 Dec 2026 06:27:53 +0000
Message-ID: <179722967324.3136.4908907727618162221@kernel.org>
In-Reply-To: <QDISC-BA27.v17.r0.20261210000809-3@mojatatu.com>
References: <QDISC-BA27.v17.r0.20261210000809-3@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The saturating add on the requeue path breaks byte conservation
  in sch->qstats.backlog.
- [High] net/sched: unoffload backlog wrap black-holes traffic after flag
  clear
- [Medium] The new data-path guard qdisc_backlog_overflow() and
  qdisc_ancestors_backlog_room() exempt offloaded qdiscs by reading…
- [Medium] net/sched: taprio_dequeue_from_txq() misses mirror_child guard
- [Low] When duplication is armed, netem_enqueue()
  (net/sched/sch_netem.c, finish_segs loop) now sets tc_depth = 1 on…
- [Low] The new comment above qdisc_flag_set()/qdisc_flag_clear() in
  include/net/sch_generic.h says TCQ_F_OFFLOADED and TCQ_F_NO_BACKLOG…
- [Low] taprio_reconcile_backlog() calls taprio_resync_backlog()
  unconditionally.
- [Low] The new Qdisc_ops.reconcile_backlog comment says it is 'Called
  with the qdisc lock held', and taprio_resync_backlog() says 'Callers…

--

net/sched: cap the accounted backlog before it can wrap

This patch drops packets at enqueue in the built-in qdiscs once the 32-bit
sch->qstats.backlog can no longer represent the packet's accounted length.
It does this with a QDISC_MAX_BACKLOG ceiling, saturating writers, and an
ancestor-room check for GSO splits. taprio now mirrors its children's
backlog, and netem, hhf, skbprio and plug get related accounting changes.

Closes: https://lore.kernel.org/netdev/20260818101130.16203-1-jhs@mojatatu.com/
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260818101130.16203-1-jhs@mojatatu.com
Link: https://lore.kernel.org/netdev/CANn89iLfMJV7ancKH1Gjzzm7ZUG-gKcrczkJjJEWN5sCuWd-ug@mail.gmail.com/
Link: https://lore.kernel.org/netdev/CANn89i+GOFH_8g+vSV0jUj0aBqLYVWuFOrHuDggZu9kPC_m6tQ@mail.gmail.com/
Link: https://lore.kernel.org/netdev/87a4oottcj.fsf@toke.dk/
Link: https://lore.kernel.org/netdev/87pkxks68f.fsf@toke.dk/
Link: https://lore.kernel.org/netdev/179231932946.3135.7497478990186385688@kernel.org/
Link: https://lore.kernel.org/netdev/179269577131.3135.3967915390403138015@kernel.org/

> diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
> index 1acaadb3e2cf0..e53602d565416 100644
> --- a/include/net/sch_generic.h
> +++ b/include/net/sch_generic.h

[ ... ]

> @@ -142,6 +143,31 @@ struct Qdisc {
>  	long privdata[] ____cacheline_aligned;
>  };
>  
> +/* flags is read and written from different contexts (a dump, a parent's
> + * dequeue); a plain read-modify-write can lose a bit to an interleaved
> + * writer, so TCQ_F_OFFLOADED and TCQ_F_NO_BACKLOG go through a
> + * compare-and-swap.
> + */
> +static inline void qdisc_flag_set(struct Qdisc *q, unsigned int flag)
> +{

[Severity: Low]
This isn't a bug, but the comment says TCQ_F_OFFLOADED and
TCQ_F_NO_BACKLOG go through a compare-and-swap. Several writers of those
bits still do a plain read-modify-write:

htb_init():
    sch->flags |= TCQ_F_OFFLOADED;

mq_init_common() and mqprio_init():
    sch->flags |= TCQ_F_MQROOT | TCQ_F_NO_BACKLOG;

multiq_init():
    sch->flags |= TCQ_F_NO_BACKLOG;

These run in ->init before the qdisc is published, so nothing breaks
today. A CAS also only protects against other CAS writers.

Could the comment be reworded so it does not overstate the guarantee?

[ ... ]

> @@ -321,6 +347,13 @@ struct Qdisc_ops {
>  	int			(*init)(struct Qdisc *sch, struct nlattr *arg,
>  					struct netlink_ext_ack *extack);
>  	void			(*reset)(struct Qdisc *);
> +	/* Rebuild qstats.backlog/q.qlen from the queues -- a mirror parent
> +	 * that samples its children's counters.  Called with the qdisc
> +	 * lock held, before a backlog-room refusal is final: a child's
> +	 * ->change()/->reset() can move the mirrored value with no callback
> +	 * into the parent.
> +	 */
> +	void			(*reconcile_backlog)(struct Qdisc *sch);

[Severity: Low]
Does the call site match this locking contract?
taprio_resync_backlog() also says "Callers hold qdisc_lock(sch)".

qdisc_ancestors_backlog_room() calls p->ops->reconcile_backlog(p) on any
ancestor that is not flagged TCQ_F_OFFLOADED or TCQ_F_NO_BACKLOG. At that
point it holds only rcu_read_lock() and the caller's own root lock.

In full-offload taprio, each child is grafted directly onto a txq. The
child's enqueue therefore runs under the child's lock, not taprio's.
taprio is not marked TCQ_F_OFFLOADED, so the walk can still reach it.

This is latent today: taprio's counter stays 0 in full-offload mode, and
taprio_resync_backlog() returns early under FULL_OFFLOAD_IS_ENABLED().

Should the comment describe the lock the caller actually holds?

>  	void			(*destroy)(struct Qdisc *);

[ ... ]

> @@ -1011,6 +1086,19 @@ static inline void qstats_backlog_add(struct Qdisc *sch, u32 val)
>  	WRITE_ONCE(sch->qstats.backlog, sch->qstats.backlog + val);
>  }
>  
> +/* The enqueue guard bounds what one enqueue may book, but a requeue adds a
> + * whole GSO segment list at once.  Saturate that path so the counter can
> + * never wrap; a saturated value still blocks further enqueues until the
> + * counter drains below the ceiling.
> + */
> +static inline void qstats_backlog_add_saturating(struct Qdisc *sch, u32 val)
> +{
> +	u32 backlog = READ_ONCE(sch->qstats.backlog);
> +
> +	WRITE_ONCE(sch->qstats.backlog,
> +		   backlog > U32_MAX - val ? U32_MAX : backlog + val);
> +}

[Severity: High]
Does clamping here break byte conservation in sch->qstats.backlog?

When the txq stops partway through a software-segmented GSO list,
dev_hard_start_xmit() returns the remaining segments with NETDEV_TX_BUSY.
sch_direct_xmit() then passes them to dev_requeue_skb().

Each segment inherits qdisc_skb_cb()->pkt_len = L from the original skb,
because __copy_skb_header() copies cb. So the requeue adds back M * L for
a packet whose dequeue removed L only once.

Before this patch the add and the subtract were both modular, so they
cancelled exactly. Now dev_requeue_skb() clamps at U32_MAX through this
helper. dequeue_skb() still subtracts the full L for each gso_skb segment
through qdisc_qstats_backlog_dec().

With the backlog B near the ceiling, the counter ends at U32_MAX - M * L
instead of B - L. For L = 1 MiB (stab clamped to QDISC_PKT_LEN_MAX) and
M = 44, that is a permanent under-count of about 42 MiB.

qdisc_backlog_overflow() only looks at the stored counter, so it then
admits that much extra real backlog. In fq_codel, can that let the u32
q->backlogs[] wrap again?

Take two flows, limit 4095 and 1 MiB accounted packets. The packet that
wraps flow 1's backlogs[] to 0 also triggers fq_codel_drop(). Every
backlogs[] entry is then 0, so idx stays 0 and flow 0 is empty:

fq_codel_drop()
    skb = dequeue_head(flow);
    len += qdisc_pkt_len(skb);

Wouldn't this dereference NULL?

The reproducer in the commit message looks sufficient to stop the queue
mid-list: a tun device with IFF_BACKPRESSURE, a stab, and CAP_NET_ADMIN in
a user namespace.

The comment above covers the time the segments are parked, but not the
drift left behind once they drain. The commit message does not mention
this trade-off either.

[ ... ]

> diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> index f36c41224bccf..265edfb46634c 100644
> --- a/net/sched/sch_api.c
> +++ b/net/sched/sch_api.c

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
> @@ -899,7 +953,7 @@ int qdisc_offload_dump_helper(struct Qdisc *sch, enum tc_setup_type type,
>  		return 0;
>  
>  	if (!err)
> -		sch->flags |= TCQ_F_OFFLOADED;
> +		qdisc_flag_set(sch, TCQ_F_OFFLOADED);
>  
>  	return err;
>  }

[Severity: High]
Can this guard drop all software traffic for good on an
offload-capable qdisc whose hardware accounting has stopped?

mlxsw (prio, ets, red, tbf) and nfp (red, gred) add hardware queue
occupancy B into sch->qstats.backlog from their stats callbacks. They
remember it in driver state: mlxsw_sp_qdisc->stats_base.backlog for
mlxsw, prev_stats.backlog_bytes for nfp.

On a link flap, dev_deactivate() reaches qdisc_reset() through
dev_reset_queue() and zeroes sch->qstats.backlog. The driver's saved
copy is not touched.

Offload can then stop while the qdisc stays, for example through a
tc qdisc change the hardware cannot do:

- mlxsw_sp_qdisc_change() goes to unoffload.
  mlxsw_sp_qdisc_leaf_unoffload() or __mlxsw_sp_qdisc_ets_unoffload()
  then does qstats->backlog -= backlog on a counter that is now 0.
- nfp_abm_qdisc_offload_stop() zeroes stats.backlog_bytes but keeps
  prev_stats.backlog_bytes. The next nfp_abm_red_stats() or
  gred_offload_dump_stats() applies 0 - B and returns -EOPNOTSUPP.

Either way sch->qstats.backlog becomes U32_MAX - B + 1. That is at
or above QDISC_MAX_BACKLOG for any B up to 2 MiB.
qdisc_offload_dump_helper() then leaves TCQ_F_OFFLOADED clear,
because ndo_setup_tc() returned -EOPNOTSUPP.

>From then on, prio_enqueue(), ets_qdisc_enqueue(), tbf_enqueue(),
red_enqueue() and gred_enqueue() all see a non-offloaded qdisc with
a full counter. They drop every packet as QDISC_DROP_OVERLIMIT.

q.qlen is 0, so nothing dequeues and the counter never drains. The
port black-holes CPU-originated traffic such as ARP, LACP and routing
protocols until the qdisc is reset or replaced.

Before this patch these qdiscs did not gate admission on
sch->qstats.backlog. The same driver wrap only showed up as a bogus
number in tc -s. Unlike the ->dump window in
qdisc_offload_dump_helper(), this needs no race.

The commit message defers the driver writes to a separate change.
It does not cover the counter left behind once the exemption goes
away.

Should the core resync or discard the hardware-derived backlog when
TCQ_F_OFFLOADED drops? Or should the guard stay out of these qdiscs
until the drivers stop doing raw arithmetic on the counter?

[Severity: Medium]
Can this clear/set window defeat the new offload exemption?

qdisc_offload_dump_helper() runs from ->dump under RTNL only. TCQ_F_OFFLOADED
stays clear for the whole ndo_setup_tc() call. Meanwhile
qdisc_backlog_overflow() and qdisc_ancestors_backlog_room() read the flag
locklessly on the data path:

    if (unlikely(READ_ONCE(sch->flags) & TCQ_F_OFFLOADED))
        return false;

During that window the driver writes hardware bytes into
sch->qstats.backlog. For example, in mlxsw_sp_qdisc_update_stats():

    stats_ptr->qstats->backlog += mlxsw_sp_cells_bytes(mlxsw_sp, backlog);

So an enqueue on another CPU sees a non-offloaded qdisc and checks a
counter that holds hardware bytes against QDISC_MAX_BACKLOG.

That counter could end up near U32_MAX in two ways:
- qdisc_reset() zeroes it while the driver's stats_base.backlog persists,
  and the next negative delta wraps it.
- The new saturating decrement no longer cancels against the driver's
  raw arithmetic.

If it does, would every software-path enqueue be dropped as overlimit
during each tc -s qdisc show?

The commit message says the exemption is coarse and that driver writes
are a separate change. It does not cover the exemption being off during
exactly the window in which the driver writes. I could not confirm the
wrap end to end, so this part may be speculative.

[ ... ]

> diff --git a/net/sched/sch_netem.c b/net/sched/sch_netem.c
> index 1dc2924890eb5..f68de7be2d564 100644
> --- a/net/sched/sch_netem.c
> +++ b/net/sched/sch_netem.c

[ ... ]

> @@ -656,6 +738,13 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  		while (segs) {
>  			skb2 = segs->next;
>  			skb_mark_not_on_list(segs);
> +			/* Only a re-entering segment has to be marked a
> +			 * duplicate, and tc_depth is shared with
> +			 * act_mirred's recursion budget, so spend just one
> +			 * and only when duplication is armed.
> +			 */
> +			if (q->duplicate && !segs->tc_depth)
> +				segs->tc_depth = 1;

[Severity: Low]
These tail segments are original traffic, not duplicates. Nothing clears
tc_depth later: only sch_netem.c and act_mirred.c touch it. So the mark
leaves the qdisc with the packet.

Doesn't that cost these segments one level of act_mirred's recursion
budget? tcf_mirred_act() refuses at skb->tc_depth >= MIRRED_DEFER_LIMIT,
and tcf_mirred_forward() increments tc_depth on ingress redirects.

It also stops any later netem with duplication, for example on a veth
peer after forwarding, from duplicating these segments. The head segment
of the same packet is not marked, so its segments behave differently.

The commit message only says the tail segments "can no longer be
duplicated again". Could it also mention the mirred budget and the
downstream effect?

>  			qdisc_skb_cb(segs)->pkt_len = segs->len;
>  			last_len = segs->len;
>  			rc = qdisc_enqueue(segs, sch, to_free);

[ ... ]

> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 5a1dca9d5e9de..eda9669c44225 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c

[ ... ]

> +/* Resync only when the guard would refuse; the queue count can shrink. */
> +static void taprio_reconcile_backlog(struct Qdisc *sch)
> +{
> +	/* qdisc_ancestors_backlog_room() calls this from the enqueue path
> +	 * with the root lock held, before refusing a descendant's growth on
> +	 * a mirror that a child's control plane may have moved.
> +	 */
> +	taprio_resync_backlog(sch);
> +}
> +
> +static bool taprio_backlog_overflow(struct Qdisc *sch,
> +				    const struct sk_buff *skb)
> +{
> +	struct taprio_sched *q = qdisc_priv(sch);
> +
> +	if (!qdisc_backlog_overflow(sch, skb))
> +		return false;
> +
> +	if (!q->mirror_child)
> +		taprio_resync_backlog(sch);
> +	return qdisc_backlog_overflow(sch, skb);
> +}

[Severity: Low]
Should taprio_reconcile_backlog() also skip the resync while
q->mirror_child is set, as taprio_backlog_overflow() does?

In software mode, consider a netem duplicate inside child A's subtree:

taprio_enqueue_one()
    snapshot A's backlog and qlen
    qdisc_enqueue(skb, A)
        netem_enqueue()
            qstats_backlog_add_saturating(sch, prev_len)
            qdisc_tree_reduce_backlog(sch, 0, -prev_len)
                (stops at A, TCQ_F_NOPARENT)
            rootq->enqueue(skb2, ...)
                (rootq is taprio; the clone is split by tbf,
                 dualpi2 or netem corrupt)
                qdisc_ancestors_backlog_room()
                    taprio_reconcile_backlog()
                        rebuilds from A, which already has +prev_len
    taprio_mirror_child(sch, A, backlog, qlen)
        adds A's full delta since the snapshot on top

This leaves taprio's backlog high by prev_len and its qlen high by 1. It
stays that way until the next dump, graft or top-level resync.

In the meantime, a nested re-entry (mirror_child is set, so there is no
resync) could wrongly refuse a duplicate clone that has room.

[ ... ]

> @@ -752,18 +873,26 @@ static struct sk_buff *taprio_dequeue_from_txq(struct Qdisc *sch, int txq,
>  	if (unlikely(child == &noop_qdisc))
>  		return NULL;
>  
> +	/* Mirror the child's net change, not just the skb handed up: it can
> +	 * drop inside peek() and dequeue(), and cannot correct us itself.
> +	 */
> +	backlog = READ_ONCE(child->qstats.backlog);
> +	qlen = qdisc_qlen(child);
> +
>  	if (TXTIME_ASSIST_IS_ENABLED(q->flags))
>  		goto skip_peek_checks;
>  
>  	skb = child->ops->peek(child);
>  	if (!skb)
> -		return NULL;
> +		goto out;
>  
>  	prio = skb->priority;
>  	tc = netdev_get_prio_tc_map(dev, prio);
>  
> -	if (!(gate_mask & BIT(tc)))
> -		return NULL;
> +	if (!(gate_mask & BIT(tc))) {
> +		skb = NULL;
> +		goto out;
> +	}
>  
>  	len = qdisc_pkt_len(skb);
>  	guard = ktime_add_ns(taprio_get_time(q), length_to_duration(q, len));

[Severity: Medium]
Should taprio_dequeue_from_txq() set q->mirror_child around the
child's peek and dequeue, as taprio_enqueue_one() does around
qdisc_enqueue()?

It snapshots child->qstats.backlog and qdisc_qlen(child) and applies
the net change at out:, but q->mirror_child stays NULL in between.
A child's dequeue can re-enter taprio's own enqueue.

Take software or txtime-assist taprio with netem1 on a txq and a
duplicating netem2 grafted under netem1. Start from one packet of
length L:

taprio_dequeue_from_txq()
    snapshot netem1 at (L, 1)
    netem_dequeue(netem1)
        qdisc_enqueue(skb, netem2)
            netem_enqueue(netem2)
                pre-book L, netem1 now (2L, 1)
                rootq->enqueue(skb2, taprio)
                    taprio_enqueue_one(skb2, taprio, netem1)
                        mirror_child != netem1, snapshot (2L, 1)
                        netem1 now (3L, 2)
                        taprio_mirror_child(), taprio now (2L, 2)
                undo pre-book, netem1 now (2L, 2)
        dequeue skb from netem2, netem1 now (L, 1)
    taprio_mirror_child(sch, netem1, L, 1) adds nothing

taprio is left at (2L, 2) with only skb2 queued. Once skb2 drains
it stays at (L, 1).

Every duplicated packet leaks pkt_len and one qlen into taprio's
mirror until the next dump or graft resync. The mirror creeps toward
QDISC_MAX_BACKLOG, and the reported qlen and backlog are wrong in
the meantime.

The same re-entry also reaches taprio_backlog_overflow() with
mirror_child NULL. Near the ceiling it can then call
taprio_resync_backlog() in the middle of the dequeue. The outer
taprio_mirror_child() then adds its delta on top of the rebuilt
value.

Would saving and restoring q->mirror_child in
taprio_dequeue_from_txq() close both cases, or does the dequeue side
need a different scheme?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v17.r0.20261210000809%40mojatatu.com
