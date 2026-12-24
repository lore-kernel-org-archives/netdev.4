Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071905;
	b=3AWhZj7h41ojWHjQueUBGMVRq/ZSJktjWfHcHdTLyG8gXFCm1cQP08VMsqZpYclBSFoA
	 RxoDu7S7gzdXt0kN80YviAd39Roxel/kpM7jwpwB0KQ9HOAMPLfGlszce6vnoSoSnKEGj
	 UM8JWuFjKqhw8A72wpob9RSRc+r4DmNsoxXbLxsJl79zcNKMA/R17IGtTHVKPYiy+iEWS
	 evvYZF/b/NVs57cGYk916/45iqjprhfewh3EkrvwNA+FXcCGMdJjG3g25xYOTNa2OGWRs
	 2Pj0c6uIxikJnJlRgSMUGobcBogc/cfBfAUDTZLolF6yfvP2bsYgZcDw7QhcXQSkNLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071905;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bwi8zVHkgOOyv26KMNuoIxM7gJem0zQ0pn15tJ5T4JQ=;
	b=hWzUzAWOhPciLpvl2j+oiF2UHFxP0qfJmGzsHpPAhR0MytzMYX0TZBZ4x31i3tIH/ADI
	 ppYxmZEz7AR54g6Xi70CtOFwKmZpfXONuFyohCVv6ayuEFaPU1Oxa5ECz3oIvexfB3Ysg
	 tJVB+pkmUSc8p9j1iM5xkbjB7GVftwXPR2jHI9CVHbnMrrt3nTctNWDZQ+M+iF2JKLmaJ
	 BKzFmEmkc4gOKPFGwsLqxxEoYvqyZ799RX3OpkvMUdYAaIyCThZSLSKos441dxvaRcQ/O
	 7g2Z1ft8+CyplSHeWTLF3jZPZ/pnf9VeG54soll5m3nB0/97xMu5cwCUoEWi5xTAvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vsp5W4lA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D57606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vsp5W4lA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7421F000D9;
	Thu, 24 Dec 2026 00:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798071904;
	bh=bwi8zVHkgOOyv26KMNuoIxM7gJem0zQ0pn15tJ5T4JQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Vsp5W4lAMFjtjUecrjPEztaiMWHblcniZR0O/TvvGAXKJqdvAYREgFotbcb95ZNuU
	 oWOqGip9kniAIkBq+Nk/P6kG9TP8ymGC+k3Kn09nMEZPStYEdju9AHU4AbGhDs7gSj
	 gU+T+fjHzfWN8YvoDMxgvVW2dCxHcwLGl4HFqMQUwR+fJflDLUrrGeGRVrBnNjJ1uS
	 vsBdEkQdRo+bDnLWtykl8abKOmNk9vQf6CMQ4ZMk56HQg9163zlVH9J/0PMPHW3JU1
	 YdHNGa8o3qLK9bS/d/YdI0/UsYxhcxYFPFFIOr9Drffh+ISytr1YK/BnJzliRoyr1V
	 yuuYRWBW4UJBA==
Subject: Re: [PATCH net-next v20 3/4] net/sched: cap the accounted backlog
 before it can wrap
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 willemb@google.com, toke@toke.dk, victor@mojatatu.com,
 stephen@networkplumber.org, vinicius.gomes@intel.com, sashiko-bot@kernel.org
Date: Thu, 24 Dec 2026 00:25:03 +0000
Message-ID: <179807190355.179043.3107149508869859996@kernel.org>
In-Reply-To: <QDISC-BA27.v20.r0.20261220192157-3@mojatatu.com>
References: <QDISC-BA27.v20.r0.20261220192157-3@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 5 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net/sched: TCQ_F_CAN_BYPASS skips backlog guard allowing requeue
  wrap
- [Medium] qdisc_qstats_backlog_dec() and qstats_backlog_sub() now
  saturate at zero, which breaks the modular cancellation the commit…
- [Medium] net/sched: sfb_dump() lockless backlog overwrite can black-
  hole TX
- [Medium] net/sched: netem_enqueue() under-reserves and duplicates
  corrupt-split tails
- [Medium] net/sched: taprio_enqueue_segmented() counts NET_XMIT_CN drops
  as enqueued
- [Medium] net/sched: qdisc_backlog_reconcile() skips recursing through
  multiq children
- [Low] The commit message body leaves out several behaviour changes the
  patch makes.
- [Low] The comment on qdisc_backlog_reconcile() and the commit message
  say that on offload teardown 'the driver's share leaves with the…
- [Low] In taprio_dequeue_from_txq(), the comment says setting
  q->mirror_child 'keeps a descendant's room check from resyncing'.

--

net/sched: cap the accounted backlog before it can wrap

This patch adds an enqueue-time ceiling, qdisc_backlog_overflow(), to
every built-in qdisc so the 32-bit qstats.backlog cannot wrap. It also
spreads a GSO parent's pkt_len over its segments in
validate_xmit_skb_list() so a requeue is exact, and caps bulk dequeue
chains. Finally, it rebuilds the backlog when an offload ends and makes
taprio mirror its children's backlog.

Closes: https://lore.kernel.org/netdev/20260818101130.16203-1-jhs@mojatatu.com/
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260818101130.16203-1-jhs@mojatatu.com
Link: https://lore.kernel.org/netdev/CANn89iLfMJV7ancKH1Gjzzm7ZUG-gKcrczkJjJEWN5sCuWd-ug@mail.gmail.com/
Link: https://lore.kernel.org/netdev/CANn89i+GOFH_8g+vSV0jUj0aBqLYVWuFOrHuDggZu9kPC_m6tQ@mail.gmail.com/
Link: https://lore.kernel.org/netdev/87a4oottcj.fsf@toke.dk/
Link: https://lore.kernel.org/netdev/87pkxks68f.fsf@toke.dk/
Link: https://lore.kernel.org/netdev/179231932946.3135.7497478990186385688@kernel.org/
Link: https://lore.kernel.org/netdev/179269577131.3135.3967915390403138015@kernel.org/

> diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
> index 1acaadb3e2cf0..566a4c7241b35 100644
> --- a/include/net/sch_generic.h
> +++ b/include/net/sch_generic.h

[ ... ]

> @@ -142,6 +143,27 @@ struct Qdisc {
>  	long privdata[] ____cacheline_aligned;
>  };
>  
> +/* Concurrent flag updates can lose a bit; use cmpxchg. */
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
This isn't a bug, but the commit message body leaves out several changes
the patch makes.

The first is these cmpxchg based qdisc_flag_set()/qdisc_flag_clear()
helpers. Flag writes are converted to them in qdisc_warn_nonwc(),
tc_new_tfilter(), codel_init(), __fifo_init(), cake_reconfigure() and
htb_init(). mq_init_common(), mqprio_init(), multiq_init(),
taprio_init() and taprio_graft() still use a plain |=. The only mention
is "fifo/cls_api use the flag helpers" in the v19 -> v20 changelog,
which is dropped when the patch is applied.

The second is drop reasons that tracing can see. qdisc_drop() sets no
reason, so these are new:

- netem_enqueue()'s linearize/checksum failure now reports
  QDISC_DROP_GENERIC.
- netem_enqueue()'s limit path tags each segment and skb2 with
  QDISC_DROP_OVERLIMIT.
- the finish_segs drop of skb2 is tagged QDISC_DROP_GENERIC.
- taprio_enqueue_segmented()'s max-SDU drops report
  QDISC_DROP_GENERIC.

The third is that taprio_init() now sets
TCQ_F_ONETXQUEUE | TCQ_F_NOPARENT on its default software mode children.
That stops child tree reductions from reaching taprio. Before this patch
only taprio_graft() and the full offload path set it.

Could the commit message describe these as well?

[ ... ]

> @@ -991,13 +1053,30 @@ static inline void qdisc_bstats_update(struct Qdisc *sch,
>  
>  static inline void qstats_backlog_sub(struct Qdisc *sch, u32 val)
>  {
> -	WRITE_ONCE(sch->qstats.backlog, sch->qstats.backlog - val);
> +	u32 backlog = READ_ONCE(sch->qstats.backlog);
> +
> +	/* Saturate: an offload update can leave the counter short. */
> +	WRITE_ONCE(sch->qstats.backlog, backlog > val ? backlog - val : 0);
> +}
> +
> +/* Apply a signed net change: positive removes, negative grows.  Do not
> + * clamp a split's debt: the child may compensate before the parent books.
> + */
> +static inline void qdisc_qstats_backlog_apply(struct Qdisc *sch, s64 delta)
> +{
> +	u32 backlog = READ_ONCE(sch->qstats.backlog);
> +
> +	WRITE_ONCE(sch->qstats.backlog, (u32)(backlog - delta));
>  }
>  
>  static inline void qdisc_qstats_backlog_dec(struct Qdisc *sch,
>  					    const struct sk_buff *skb)
>  {
> -	qstats_backlog_sub(sch, qdisc_pkt_len(skb));
> +	u32 backlog = READ_ONCE(sch->qstats.backlog);
> +	u32 len = qdisc_pkt_len(skb);
> +
> +	/* An offload update can leave the counter short; saturate. */
> +	WRITE_ONCE(sch->qstats.backlog, backlog > len ? backlog - len : 0);
>  }

[Severity: Medium]
The commit message says "the tree reconciliation stays modular, so a
child that compensates before its parent has booked still cancels".

Can the clamp in qdisc_qstats_backlog_dec() and qstats_backlog_sub()
break that when a dequeue runs on a qdisc whose split is still in
flight?

Take this setup:

- root hfsc H
- a class with a real-time curve
- leaf tbf T with a small max_size
- below T, a netem N with duplicate and no delay

tbf_segment() books the segment sum on T only after its loop ends:

hfsc_enqueue()                    first = !T->q.qlen is true
  tbf_enqueue()
    tbf_segment()
      seg0 (1500) booked on N, nothing on T yet
      seg1 (100) -> netem_enqueue() duplicates it
        qdisc_tree_reduce_backlog(sch, 0, -(s64)prev_len)   T = 100
        rootq->enqueue(skb2, H)
          hfsc_enqueue()          T->q.qlen still 0, first is true
            clone booked on T                               T = 200
            cl->qdisc->ops->peek(T) -> qdisc_peek_dequeued()
              tbf_dequeue()
                qdisc_qstats_backlog_dec(T, seg0)  200 - 1500 -> 0
              seg0 re-booked                                T = 1500
        qdisc_tree_reduce_backlog(sch, 0, prev_len)         T = 1400
      qstats_backlog_add(sch, len)    len = 1600            T = 3000

T actually holds seg0 + clone + seg1 = 1700. With the previous modular
subtraction the same sequence ends at exactly 1700.

The extra 1300 bytes are never released, and they add up with each such
event. They show in tc -s. They also feed qdisc_backlog_overflow(),
qdisc_ancestors_backlog_room() for descendants, and red's qavg when red
is the parent.

qfq's peek in its enqueue path seems to open the same window.

[ ... ]

> diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> index 6e3ecd1782f6f..84a9c2b83fa14 100644
> --- a/net/sched/sch_api.c
> +++ b/net/sched/sch_api.c

[ ... ]

> +static int qdisc_backlog_sum_leaf(struct Qdisc *parent, unsigned long cl,
> +				  struct qdisc_walker *walker)
> +{
> +	struct qdisc_backlog_sum *sum =
> +		container_of(walker, struct qdisc_backlog_sum, walker);
> +	const struct Qdisc_class_ops *cops = parent->ops->cl_ops;
> +	struct Qdisc *leaf;
> +	u32 qlen, backlog;
> +
> +	leaf = cops->leaf(parent, cl);
> +	if (!leaf)
> +		return 0;
> +
> +	qdisc_qstats_qlen_backlog(leaf, &qlen, &backlog);
> +	sum->backlog += backlog;
> +	return 0;
> +}
> +
> +/* The driver's share leaves with the offload, and a later subtraction can
> + * wrap a counter the core already reset.  Rebuild the counter from what is
> + * still queued: packets parked on the requeue lists, the qdisc's own queue,
> + * and each child qdisc's backlog.  A child drop subtracts from this value

[Severity: Medium]
Can this read 0 for a child that still has packets queued below it?

qdisc_backlog_sum_leaf() takes each leaf's own counter. A multiq leaf
is TCQ_F_NO_BACKLOG: multiq_enqueue() only bumps its q.qlen, and the
bytes are counted in its own children. multiq_init() does not require
TC_H_ROOT, and prio, ets, tbf and red all accept it as a class leaf.

Consider such a parent leaving offload with packets under multiq.
qdisc_backlog_reconcile() rebuilds the parent's counter short by all
of those bytes, or to 0 if nothing else is queued.

The next drop in a multiq grandchild goes through
qdisc_tree_reduce_backlog(), which skips multiq and subtracts
modularly from the parent. That is the wrap to near U32_MAX that the
reconcile comment says must not happen. With the parent above
QDISC_MAX_BACKLOG, qdisc_backlog_overflow() then drops every packet
until the qdisc is reset.

Should the sum recurse through a TCQ_F_NO_BACKLOG leaf into its own
classes, or should classful parents refuse such a child the way
taprio_graft() now does?

[Severity: Low]
Is "The driver's share leaves with the offload" accurate when the
children are still TCQ_F_OFFLOADED?

qdisc_backlog_sum_leaf() adds each child's counter without checking the
child's offload state. Drivers such as mlxsw write hardware backlog
straight into each offloaded child's qstats in
mlxsw_sp_qdisc_update_stats():

    stats_ptr->qstats->backlog += mlxsw_sp_cells_bytes(mlxsw_sp, backlog);

tc_dump_qdisc_root() dumps the root before walking qdisc_hash. An
offloaded prio/ets root therefore reconciles first and copies its
children's hardware bytes into its own counter.

Each child later reconciles itself with a direct WRITE_ONCE() in
qdisc_backlog_reconcile(), not through qdisc_tree_reduce_backlog(). The
parent is never corrected and stays high until it is reset.

Before this patch the parent kept the whole driver share, so this is an
incomplete rebuild rather than a regression. It does contradict the
invariant described in the comment and the commit message.

[ ... ]

> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index cfabdc99f5754..5119d6920a472 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c

[ ... ]

> @@ -752,18 +849,28 @@ static struct sk_buff *taprio_dequeue_from_txq(struct Qdisc *sch, int txq,
>  	if (unlikely(child == &noop_qdisc))
>  		return NULL;
>  
> +	/* Mirror the child's net change (peek/dequeue can drop); the
> +	 * transaction mark keeps a descendant's room check from resyncing.
> +	 */
> +	backlog = READ_ONCE(child->qstats.backlog);
> +	qlen = qdisc_qlen(child);
> +	mirror_prev = q->mirror_child;
> +	q->mirror_child = child;

[Severity: Low]
Which descendant room check does this mark keep from resyncing?

qdisc_ancestors_backlog_room() is the check the tbf, dualpi2 and netem
splits run. It only reads READ_ONCE(p->qstats.backlog) up the parent
chain and never resyncs.

The only resync gated by mirror_child is in taprio_backlog_overflow(),
and only taprio_enqueue_one() calls it. During a dequeue that call is
reachable only through a root re-entry, for example a netem duplicate
from netem_dequeue()->qdisc_enqueue().

A descendant split during dequeue therefore sees the mirror unchanged,
and it may be stale-high. Could the comment describe what the mark
actually guards?

[ ... ]

> diff --git a/net/sched/sch_sfb.c b/net/sched/sch_sfb.c
> --- a/net/sched/sch_sfb.c
> +++ b/net/sched/sch_sfb.c
> @@ -327,6 +327,8 @@ static int sfb_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  		sfbhash = skb_get_hash_perturb(skb, &q->bins[slot].perturbation);
>  	}
>  
> +	if (unlikely(qdisc_backlog_overflow(sch, skb)))
> +		return qdisc_drop_overlimit(skb, sch, to_free);
>  
>  	if (!sfbhash)
>  		sfbhash = 1;

[Severity: Medium]
Does sfb_dump() need the same treatment as taprio_dump() now that
sfb_enqueue() enforces the ceiling?

sfb_dump() still copies READ_ONCE(q->qdisc->qstats.backlog) over
sch->qstats.backlog. It runs from tc_fill_qdisc() under RTNL only,
without the qdisc tree lock.

Before this patch that copy only affected what tc -s showed. Now
sfb_enqueue() refuses packets through qdisc_backlog_overflow() on that
counter, and qdisc_tree_reduce_backlog() applies child drops to it
modularly. A short value written here can therefore become a wrapped
one:

- With a multiq child (TCQ_F_NO_BACKLOG), the child's counter stays 0
  while sfb books the grandchildren's bytes, so a tc qdisc show zeroes
  sfb's counter. The next grandchild drop skips multiq in
  qdisc_tree_reduce_backlog() and subtracts from sfb's 0. That leaves
  it near U32_MAX, above QDISC_MAX_BACKLOG.
- With an ordinary child, the copy can race an sfb_enqueue() that
  books both counters after the read, and it ignores packets parked on
  sfb's own gso_skb and skb_bad_txq. Either leaves sfb short and open
  to the same wrap on the next child drop.
- With an offloaded child, the copy imports the driver's hardware
  bytes into a counter sfb's guard treats as core-owned, and can trip
  the ceiling on its own.

Once wrapped, every packet is dropped with QDISC_DROP_OVERLIMIT until
another dump rewrites the counter or the qdisc is reset.

Should sfb_dump() stop overwriting the counter, or rebuild it under
sch_tree_lock() from the child plus the parked skbs, the way
taprio_resync_backlog() does? Are there other ->dump() callbacks that
copy a child's counter over the parent's?

[ ... ]

> @@ -915,6 +939,44 @@ static inline unsigned int qdisc_pkt_len(const struct sk_buff *skb)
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
> +	/* Offloaded and per-CPU-stats qdiscs do not book this counter. */
> +	if (unlikely(READ_ONCE(sch->flags) &
> +		     (TCQ_F_OFFLOADED | TCQ_F_CPUSTATS)))
> +		return false;
> +
> +	/* An unguarded requeue can add one chain back; keep every admitted
> +	 * packet within the requeue-chain reserve.
> +	 */
> +	if (unlikely(len > QDISC_BULK_MAX))
> +		return true;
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

[Severity: High]
The length cap here and the ceiling below it only run from a qdisc's
->enqueue(). Can a packet reach dev_requeue_skb() without passing
through either?

For locked qdiscs with TCQ_F_CAN_BYPASS (fq_codel, codel, pfifo and
bfifo), __dev_xmit_skb() hands an skb straight to sch_direct_xmit()
when the qdisc is empty and not running. That skb never sees
qdisc_backlog_overflow(), so a trusted GSO packet whose qdisc_pkt_len()
is far above QDISC_BULK_MAX gets through. IPv6 with extension headers
and a small MSS reaches a few MiB, and BIG TCP goes further:

    CPU0                              CPU1
    __dev_xmit_skb() bypass
      sch_direct_xmit()
        spin_unlock(root_lock)
        validate_xmit_skb_list()      fq_codel_enqueue() fills the
                                      backlog up to the ceiling
        NETDEV_TX_BUSY or stopped txq
        dev_requeue_skb()
          qdisc_qstats_backlog_inc() for each segment

qdisc_split_pkt_len() spreads the length over the segments, but they
still add up to the parent's full qdisc_pkt_len(). The requeue then
books more than the QDISC_BULK_MAX reserve that QDISC_MAX_BACKLOG
leaves, and the counter wraps.

With fq_codel that brings back the empty-flow NULL dereference in
fq_codel_drop() this patch is meant to close. The reproducer setup in
the commit message (unshare -Urn, tun with IFF_BACKPRESSURE) plus
IPV6_HOPOPTS looks sufficient to get there.

Should the bypass path run the same test before taking the shortcut,
or should dev_requeue_skb() refuse to book past the ceiling?

[ ... ]

> diff --git a/net/sched/sch_netem.c b/net/sched/sch_netem.c
> --- a/net/sched/sch_netem.c
> +++ b/net/sched/sch_netem.c
> @@ -526,6 +558,25 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  			segs = skb->next;
>  			skb_mark_not_on_list(skb);
>  			qdisc_skb_cb(skb)->pkt_len = skb->len;
> +
> +			if (unlikely(netem_split_over_ceiling(sch, skb, segs,
> +							      !!skb2))) {
> +				enum qdisc_drop_reason reason =
> +					QDISC_DROP_OVERLIMIT;
> +
> +				if (skb2) {
> +					netem_mark_overlimit(skb2);
> +					__qdisc_drop(skb2, to_free);
> +				}
> +				qdisc_qstats_overlimit(sch);
> +				/* Count one drop for the packet, not one
> +				 * per segment.
> +				 */
> +				skb->next = segs;
> +				for (seg = skb; seg; seg = seg->next)
> +					tcf_set_qdisc_drop_reason(seg, reason);
> +				return qdisc_drop_all(skb, sch, to_free);
> +			}
>  		}
>  
>  		skb = skb_unclone_full(skb, GFP_ATOMIC);

[Severity: Medium]
netem_split_over_ceiling() reserves two copies of the segment sum only
when skb2 exists, that is when the outer GSO skb won the duplicate
draw. Is one copy enough when it lost?

With q->duplicate below 100% and a missed draw, skb2 is NULL and dup
stays false. The finish_segs loop then leaves tc_depth at 0 on every
tail segment. Each one re-enters netem_enqueue() through
qdisc_enqueue() and gets its own duplicate draw.

A clone that wins goes through rootq->enqueue() and is booked on every
ancestor right away. The original segments only reach the ancestors
at the closing qdisc_tree_reduce_backlog(sch, -(nb - 1), ...).

The per-clone qdisc_ancestors_backlog_room(sch, prev_len) check sees
only that segment's length, not the originals still waiting to be
booked. The clones can bring an ancestor up to QDISC_MAX_BACKLOG, and
the closing reduce then adds about slen on top. Take a parent size
table that maps the GSO skb to a tiny prev_len, together with a BIG
TCP split larger than the 4 MiB headroom. That wraps the ancestor's
counter past U32_MAX.

The commit message says a corrupt split under duplication yields the
split plus exactly one clone. The v19 -> v20 notes say the tail is
marked only when a clone was emitted, so tail duplication without one
looks intended. If so, should the reserve be 2 * slen whenever
q->duplicate is set? Or should the tail segments always be marked?

[ ... ]

> @@ -620,29 +712,31 @@ static int taprio_enqueue_segmented(struct sk_buff *skb, struct Qdisc *sch,
>  		return qdisc_drop(skb, sch, to_free);
>  
>  	skb_list_walk_safe(segs, segs, nskb) {
> +		unsigned int seg_len = segs->len;
> +
>  		skb_mark_not_on_list(segs);
> -		qdisc_skb_cb(segs)->pkt_len = segs->len;
> +		qdisc_skb_cb(segs)->pkt_len = seg_len;
>  		qdisc_skb_cb(segs)->pkt_segs = 1;
> -		slen += segs->len;
>  
>  		/* FIXME: we should be segmenting to a smaller size
>  		 * rather than dropping these
>  		 */
>  		if (taprio_skb_exceeds_queue_max_sdu(sch, segs))
> -			ret = qdisc_drop(segs, sch, to_free);
> +			ret = qdisc_drop_reason(segs, sch, to_free,
> +						QDISC_DROP_GENERIC);
>  		else
>  			ret = taprio_enqueue_one(segs, sch, child, to_free);
>  
> -		if (ret != NET_XMIT_SUCCESS) {
> -			if (net_xmit_drop_count(ret))
> -				qdisc_qstats_drop(sch);
> -		} else {
> +		/* SDU drops count taprio's; child drops count the child's. */
> +		if (ret == NET_XMIT_SUCCESS || ret == NET_XMIT_CN) {
> +			slen += seg_len;
>  			numsegs++;
>  		}
>  	}
>  
>  	if (numsegs > 1)
> -		qdisc_tree_reduce_backlog(sch, 1 - numsegs, len - slen);
> +		qdisc_tree_reduce_backlog(sch, 1 - numsegs,
> +					  (s64)len - (s64)slen);
>  	consume_skb(skb);
>  
>  	return numsegs > 0 ? NET_XMIT_SUCCESS : NET_XMIT_DROP;

[Severity: Medium]
NET_XMIT_CN does not always mean the segment was queued. Should these
segments be counted as enqueued?

red_enqueue(), gred_enqueue(), choke_enqueue(), sfb_enqueue() and
fq_pie_qdisc_enqueue() all drop the incoming skb and return
NET_XMIT_CN. With one of them as the child of software or
txtime-assist taprio, the child can drop every segment that
taprio_enqueue_segmented() hands over. numsegs still ends up nonzero
and the function returns NET_XMIT_SUCCESS. Before this patch that case
returned NET_XMIT_DROP.

The sender loses the drop and congestion signal it gets from
taprio_enqueue_one(), which passes the child's code through. Some
children queue the new segment and evict an older one on CN
(pfifo_tail, fq_codel, sfq). For those, folding CN into SUCCESS also
hides the congestion notice.

taprio is always the root (taprio_init() requires TC_H_ROOT), so the
qdisc_tree_reduce_backlog() call below is a no-op and slen/numsegs
only feed the return value. The mirror already tracks the child's real
qlen through taprio_mirror_child().

Would it be better to return NET_XMIT_CN when any segment got it, or
to decide success from the child's qlen change instead of from the
return code?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v20.r0.20261220192157%40mojatatu.com
