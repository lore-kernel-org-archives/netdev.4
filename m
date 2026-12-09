Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775275;
	b=s5u9OmtNm8bxcU56b8r/OMmVqqVFXlPRu+SldMxdSPRVXKPviq1ubzdVCPVecAzFU5NO
	 uPn0w98Yy66hWLnhogIjYvJua+9wDtJs3Ct+7Oe7hAVoi58Iq76qT2m5Ra7A7F8sJHnA/
	 OSCDuXWa2dUqjioP8xGlWHH5X9FDLbUDpTGr7uh3g8Ph+7R9TLvc/0yfyg5EJxKievSgn
	 ZTFgWOVubco9xB/mGbsTKhcK5LbbXpwNCvP6obygB97dK4SlKyXk5vUlonLsKJaVBGDwE
	 MmW2KVvq9vpT/bzz1FjaWEcIwVXxq+QaQoHCPZaugD/kmhDwwtWfbtSpCdFrGFFnqHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775275;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=n8XG6kNR8BDkQarQs5cJ8YKw8phP9Ak3jnohS5/nDzU=;
	b=Pm2FlZDbCzjZmPbNKfwDgf2Kc+tSliRD7KyoQ/Wvsv6vSINuLO7t9w/4RygRRDMmiG7B
	 bsWjeqNE5q2TdorNefutrv5rmBLqCbRkmZi6BjutNJwUQoGnSfMrUaSsRdh/iTnCLszJ+
	 J4GBiasECA0urbU5r+lZfdiQHm/3qZk1y7zm9xodY14imjl68fO4zNkZh2MElgSeWVzL8
	 YW513qCTkmyhwAzc9XLpmXudfs+6IrvuJ5LLJqHifRlt/STAWVDWe32YtZ0F+cQeNPpqy
	 IR1PQ+Vj0Ii9IQkOkp9T0aMaTREl243eVwQQ38NIxY1sGx5TnRUtcpyvaOKItx+kK2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2kv3o1v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0554C606A33E
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 00:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2kv3o1v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57EC1F0092B;
	Wed,  9 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775274;
	bh=n8XG6kNR8BDkQarQs5cJ8YKw8phP9Ak3jnohS5/nDzU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=j2kv3o1vjLxCd0ERnNk+QAP/DrmT2DQC46hAW3aTmPCcg0GCW+53Z8gIr0UgbrVj7
	 j2L6houcu5OJorKJk7XvzgFBDEUx7Wt/Oz1QA1OWgNaSnKlPdJRiMBaO+K7uTbJazl
	 h3FPKbD3R/kqd5lGNNT34AAxjVSz2V/ByGoltVuEYlosv83xDmsxDa1orGdlSI1CWD
	 0qHvm/bC0J3nC5s4jiEadYz1pGWSGgTVbCWoXVCNoeasD9oUms+pK/mie/Ft9nebEE
	 URgKneNf2SJg/Kc6hK2T17wyMks80UOjdrXbUtI3FgCMtaKxh+5AnkMI66u2Cn+SF3
	 iaI4CV3s2uEVw==
Subject: Re: [PATCH net-next v2 3/4] net/sched: sch_cake: keep short GSO
 aggregates whole
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: toke@toke.dk, netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, victor@mojatatu.com
Date: Wed, 09 Dec 2026 00:14:33 +0000
Message-ID: <179677527336.3148.8456489810175951855@kernel.org>
In-Reply-To: <20261205151156.2702805-4-julius@bairaktaris.de>
References: <20261205151156.2702805-4-julius@bairaktaris.de>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net/sched: sch_cake: lazy split in cake_drop() triggers O(K)
  drop storm
- [Medium] The patch changes what split-gso does on every shaped CAKE
  instance, and the user has no way to get the old behaviour back.
- [Low] The commit body justifies the change with measurements that were
  not taken on the submitted code.
- [Low] net/sched: sch_cake: cake_split_head() omits buffer_max_used
  watermark update
- [Low] net/sched: sch_cake: cake_split_head() omits b->packets
  reconciliation
- [Low] net/sched: sch_cake: speculative cake_overhead() mutates length
  stats

--

net/sched: sch_cake: keep short GSO aggregates whole

With split-gso, this patch keeps TCP and UDP GSO aggregates whole at
enqueue when their wire time is at most 1/8 of the tin's COBALT target. At
dequeue, or under the memory limit, an aggregate is split into its segments
when COBALT may act on it. SCTP aggregates and qdiscs with no rate are
still split as before.

> On a Xiaomi AX3600 (IPQ8074, OpenWrt's 6.18 kernel), a TCP download
> shaped at 320 Mbit/s took 10.5 % and 9.9 % fewer cycles per received
> packet than with every aggregate split (69505 against 77660 and 62298
> against 69153, one run each on two test images, so only the ratio
> counts), with the probe's p99.9 delay rise at 1.8 and 4.3 ms against 3.0
> and 3.2 ms.

[Severity: Low]
Were these numbers measured on the code being submitted here? The v2
changelog below the "---" says "the router numbers, measured with v1,
moved here from the cover".

The same applies to the aggregate counts used to justify the dequeue
test:

> in one 12 s download on the router, 16329 of
> 133705 aggregates left whole with that test and 69969 of 130425 without
> it.

According to the changelog, v1 differs from this version in the
buffer_used truesize accounting, the avg_window_bytes handling, the parent
drop notification, the gso_whole marking, the SCTP (GSO_BY_FRAGS) handling
and the no-rate case. Each figure also comes from a single run.

The changelog will not end up in git history. Could the commit message
either say that these figures come from v1, or be updated with numbers
measured on this version?

> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index 403e939236081..020863c65a5cb 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c

[ ... ]

> +#define CAKE_GSO_WHOLE_SHIFT	3
> +
> +/* the time @adjlen bytes take at the slower of the tin's and the global rate */
> +static u64 cake_wire_ns(const struct cake_sched_data *q,
> +			const struct cake_tin_data *b, u32 adjlen)
> +{
> +	return max(((u64)adjlen * q->rate_ns) >> q->rate_shft,
> +		   ((u64)adjlen * b->tin_rate_ns) >> b->tin_rate_shft);
> +}
> +
> +static bool cake_gso_keep_whole(const struct cake_sched_data *q,
> +				const struct cake_tin_data *b, u32 adjlen)
> +{
> +	if (!q->rate_ns)
> +		return false;
> +
> +	return cake_wire_ns(q, b, adjlen) <=
> +	       b->cparams.target >> CAKE_GSO_WHOLE_SHIFT;
> +}

[ ... ]

> @@ -1814,7 +2012,16 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  	if (unlikely(len > b->max_skblen))
>  		WRITE_ONCE(b->max_skblen, len);
>  
> -	if (qdisc_pkt_segs(skb) > 1 && q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
> +	/* no rate: nothing to bound; SCTP (GSO_BY_FRAGS) is split as before */
> +	if (qdisc_pkt_segs(skb) > 1 &&
> +	    q->config->rate_flags & CAKE_FLAG_SPLIT_GSO && q->rate_ns &&
> +	    skb_shinfo(skb)->gso_size != GSO_BY_FRAGS) {
> +		adjlen = cake_overhead(q, skb);
> +		whole = cake_gso_keep_whole(q, b, adjlen);
> +	}

[Severity: Low]
cake_overhead() is not free of side effects. It feeds q->avg_netoff
through cake_ewma(), and cake_calc_overhead() updates q->max_netlen,
q->min_netlen, q->max_adjlen and q->min_adjlen.

This call now runs for every non-SCTP GSO aggregate on a shaped qdisc
with split-gso, only to decide whether the aggregate is kept whole.
When it is not kept whole, one of two things happens:

- the aggregate is segmented and cake_overhead() runs again on every
  segment, so avg_netoff takes one extra sample per aggregate;
- skb_gso_segment() fails and the aggregate is dropped after its
  lengths have already gone into the min/max watermarks.

Before this patch, split-gso only called cake_overhead() on segments
that were actually queued.

Only the statistics that cake_dump_stats() reports are affected.
Shaping is not, since adjlen is discarded when whole is false.

Could the decision use a computation that leaves the statistics
alone? Or could the stats update wait until it is known which skb is
queued?

[Severity: Medium]
Does this change what split-gso does on every shaped CAKE instance, with
no way to get the old behaviour back?

split-gso is on by default:

net/sched/sch_cake.c:cake_config_init() {
    ...
	q->rate_flags |= CAKE_FLAG_SPLIT_GSO;
    ...
}

Before this patch, split-gso split every GSO aggregate at enqueue. A
packet of another flow or tin then waited behind at most one MTU.

After it, any TCP or UDP aggregate whose wire time is at most
target >> CAKE_GSO_WHOLE_SHIFT stays whole. With the default 5 ms target
that is 625 us, roughly 25 kB at 320 Mbit/s. One MTU at that rate takes
about 38 us.

The threshold is a fixed constant. No netlink attribute brings back
per-MTU splitting or tunes the threshold. The only other choice is
no-split-gso, which turns splitting off entirely.

Would it be better to make this opt-in, or to keep the old meaning of
split-gso and add a separate mode for this?

The commit message does not cover a related effect on DRR++. A new or
sparse flow gets its deficit in cake_enqueue():

	WRITE_ONCE(flow->deficit, cake_get_flow_quantum(b, flow, q->config->flow_mode));

That value is bounded by b->flow_quantum, which cake_set_rate() caps at
1514:

	WRITE_ONCE(b->flow_quantum,
		   max(min(rate >> 12, 1514ULL), 300ULL));

Before this change, a new flow could dequeue one MTU at sparse priority
before it was demoted. Now a newly started flow, for example one sending
an IW10 TCP burst, can dequeue a whole aggregate of up to target/8 worth
of bytes while it is still on new_flows.

Can that make other sparse flows in the same tin wait behind it?

The commit message says:

    and the rate and the shares between flows and hosts are unchanged.

Given the short-term sparse-flow effect above, is that only true over the
long term? It may also help to mention there that split-gso changes
meaning and that there is no opt-out.

[ ... ]

> @@ -1591,6 +1774,18 @@ static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free)
>  
>  	b = &q->tins[tin];
>  	flow = &b->flows[idx];
> +	/* drop one segment, as with split packets, not the whole aggregate */
> +	if (flow->head && get_cobalt_cb(flow->head)->gso_whole) {
> +		u32 backlog = sch->qstats.backlog;
> +		int added = cake_split_head(q, sch, b, idx, false, to_free,
> +					    NULL);
> +
> +		/* else the aggregate is dropped below */
> +		if (added > 0) {
> +			*grown += added;
> +			*grown_bytes += (s64)sch->qstats.backlog - backlog;
> +		}
> +	}
>  	skb = dequeue_head(flow);
>  	if (unlikely(!skb)) {
>  		/* heap has gone wrong, rebuild it next time */

[Severity: High]
Can this split make the memory-limit loop in cake_enqueue() do much
more work than it did before?

cake_split_head() replaces the aggregate's truesize in buffer_used with
the sum of its segments' truesizes. skb_segment() allocates a new skb
with its own head for every segment, so segsize is normally larger
than truesize. For a local TCP TSO or UDP GSO sender it also does:

	if (head_skb->destructor == sock_wfree) {
		swap(tail->truesize, head_skb->truesize);
		...
	}

So the last segment carries the whole original truesize on top of
the others.

cake_drop() then dequeues and drops only the first segment. With N
segments of about s bytes of truesize each, buffer_used rises by
roughly (N - 2) * s on that call instead of falling. The
while (q->buffer_used > q->buffer_limit) loop is further from its end
after the call than before it.

The dropped segment lowers that flow's backlog and cake_drop()
re-heapifies. With several bulk flows at comparable backlogs, the
next call can pick another flow whose head is still a whole
aggregate and split that one too. In the worst case the head of every
active flow is segmented within one cake_enqueue() call. That means:

- GFP_ATOMIC allocations for all of them under the qdisc lock with
  BHs disabled;
- every dropped segment held on to_free until the loop ends;
- cobalt_queue_full() called for each of those flows;
- far more segments dropped than were needed to get back under
  buffer_limit.

Before this patch, split-gso charged the segments at enqueue. Every
cake_drop() call lowered buffer_used and none of them segmented
anything.

The v2 changelog deals with segments that carry less truesize than
the aggregate. Was the opposite case, which is the common one for
skb_segment() output, tested with many flows against a small memory
limit?

Would it work to charge a whole aggregate at enqueue with an
estimate of what its segments will carry, so that the split cannot
grow buffer_used? Or to drop the whole aggregate in cake_drop() as
no-split-gso does?

[ ... ]

> @@ -1566,7 +1567,189 @@ static int cake_advance_shaper(struct cake_sched_data *q,
>  	return len;
>  }
>  
> -static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free)
> +/* A GSO aggregate may stay whole in a flow queue while the time its bytes
> + * need on the wire is small against the tin's target. Splitting it costs a
> + * segmentation, a queue operation and a shaper step per segment, and hands
> + * the device single frames. The aggregate is charged to the shaper and to the
> + * flow's deficit with the overhead of every segment it carries, so the rate
> + * and the shares between flows are those of the split packets. What changes
> + * is the grain: the flow's bytes leave in one step, at most 1/8 of the AQM
> + * target ahead of where the shaper would have spread them. Without a rate
> + * there is no wire time to bound, so those aggregates are split.
> + */
> +#define CAKE_GSO_WHOLE_SHIFT	3
> +
> +/* the time @adjlen bytes take at the slower of the tin's and the global rate */
> +static u64 cake_wire_ns(const struct cake_sched_data *q,
> +			const struct cake_tin_data *b, u32 adjlen)
> +{
> +	return max(((u64)adjlen * q->rate_ns) >> q->rate_shft,
> +		   ((u64)adjlen * b->tin_rate_ns) >> b->tin_rate_shft);
> +}
> +
> +static bool cake_gso_keep_whole(const struct cake_sched_data *q,
> +				const struct cake_tin_data *b, u32 adjlen)
> +{
> +	if (!q->rate_ns)
> +		return false;
> +
> +	return cake_wire_ns(q, b, adjlen) <=
> +	       b->cparams.target >> CAKE_GSO_WHOLE_SHIFT;
> +}
> +
> +/* Whether the whole aggregate @skb at the head of @flow may leave as one
> + * packet now: it is still short at the current rate, and COBALT would have
> + * nothing to signal for any of its segments if they left back to back. That
> + * holds with no BLUE probability, outside the dropping state, and when even
> + * its last byte, sent behind all the others, leaves within the target: no
> + * segment is then over the target, so none enters the dropping state, and a
> + * drop schedule still decaying from an earlier one (a non-zero count) decays
> + * with the time alone. With other flows in the tin the segments would leave
> + * later than back to back, and a signal that one of them would have started
> + * lands on the flow's next packet instead.
> + */
> +static bool cake_gso_dequeue_whole(const struct cake_sched_data *q,
> +				   const struct cake_tin_data *b,
> +				   const struct cake_flow *flow, ktime_t now,
> +				   const struct sk_buff *skb)
> +{
> +	const struct cobalt_vars *vars = &flow->cvars;
> +	u32 adjlen = get_cobalt_cb(skb)->adjusted_len;
> +	u64 sojourn;
> +
> +	if (vars->p_drop || vars->dropping ||
> +	    !cake_gso_keep_whole(q, b, adjlen))
> +		return false;
> +
> +	sojourn = ktime_to_ns(ktime_sub(now, cobalt_get_enqueue_time(skb)));
> +	return sojourn + cake_wire_ns(q, b, adjlen) <= b->cparams.target;
> +}
> +
> +/* Replace the aggregate at the head of flow @idx by its segments, so that the
> + * queue is what splitting at enqueue would have left: each segment with its
> + * own length and overhead, the enqueue time of the aggregate, and the backlog,
> + * memory and byte counts of the segments. The autorate window keeps the length
> + * the aggregate was counted with when it arrived. The tin's packet count
> + * already holds every segment, since only an aggregate queued whole under
> + * split-gso is split here. @notify tells the parents about the change;
> + * cake_drop() passes false and adds the growth to the counts its caller
> + * reports apart from the drops, and its @to_free, where cake_dequeue() passes
> + * NULL.
> + *
> + * Returns the number of packets added to the queue, or -1 when the aggregate
> + * could not be split: it is then left at the head, charged its current
> + * truesize and counted as one packet, for the caller to drop through its own
> + * drop path, with the reason in @reason when that is not NULL. That happens
> + * when the segmentation fails, since a frame list that fails half way has lost
> + * the segments it had cut, and when the segments would account more than the
> + * backlog can hold: they are counted by their own length, which a size table
> + * can make larger than the length the aggregate was queued with.
> + *
> + * The aggregate leaves the queue before it is segmented: skb_segment_list()
> + * returns the aggregate itself as the first segment and links the others
> + * through its next pointer, so the packet behind it is kept here, and the
> + * memory it was charged at enqueue too, which the segmentation may change.
> + */
> +static int cake_split_head(struct cake_sched_data *q, struct Qdisc *sch,
> +			   struct cake_tin_data *b, u32 idx, bool notify,
> +			   struct sk_buff **to_free,
> +			   enum qdisc_drop_reason *reason)
> +{
> +	struct cake_flow *flow = &b->flows[idx];
> +	struct sk_buff *skb = flow->head, *next = skb->next;
> +	struct sk_buff *segs, *seg, *nskb, *last = NULL;
> +	netdev_features_t features = netif_skb_features(skb);
> +	ktime_t enqueue_time = cobalt_get_enqueue_time(skb);
> +	unsigned int truesize = skb->truesize, segsize = 0;
> +	u32 len = qdisc_pkt_len(skb), numsegs = 0;
> +	u16 queued = qdisc_pkt_segs(skb);
> +	enum qdisc_drop_reason why;
> +	u64 slen = 0;
> +	s64 dlen;
> +
> +	skb_mark_not_on_list(skb);
> +	segs = skb_gso_segment(skb, features & ~NETIF_F_GSO_MASK);
> +	if (IS_ERR_OR_NULL(segs)) {
> +		why = QDISC_DROP_GENERIC;
> +		goto unsplit;
> +	}
> +
> +	skb_list_walk_safe(segs, seg, nskb) {
> +		numsegs++;
> +		slen += seg->len;
> +		segsize += seg->truesize;
> +		last = seg;
> +	}
> +
> +	if (unlikely((u64)READ_ONCE(sch->qstats.backlog) + slen >
> +		     (u64)U32_MAX + len)) {
> +		qdisc_qstats_overlimit(sch);
> +		why = QDISC_DROP_OVERLIMIT;
> +		/* @skb stays, as the first segment of a frame list */
> +		skb_list_walk_safe(segs, seg, nskb) {
> +			if (seg == skb)
> +				continue;
> +			skb_mark_not_on_list(seg);
> +			if (to_free) {
> +				tcf_set_qdisc_drop_reason(seg, why);
> +				__qdisc_drop(seg, to_free);
> +			} else {
> +				qdisc_dequeue_drop(sch, seg, why);
> +			}
> +		}
> +		/* the reference skb_segment_list() took on it */
> +		if (segs == skb)
> +			consume_skb(skb);
> +		goto unsplit;
> +	}
> +
> +	skb_list_walk_safe(segs, seg, nskb) {
> +		qdisc_skb_cb(seg)->pkt_len = seg->len;
> +		qdisc_skb_cb(seg)->pkt_segs = 1;
> +		cobalt_set_enqueue_time(seg, enqueue_time);
> +		get_cobalt_cb(seg)->adjusted_len = cake_overhead(q, seg);
> +		get_cobalt_cb(seg)->gso_whole = false;
> +	}
> +
> +	/* the list ends at the packet behind the aggregate */
> +	last->next = next;
> +	WRITE_ONCE(flow->head, segs);
> +	if (flow->tail == skb)
> +		flow->tail = last;
> +
> +	dlen = (s64)slen - len;
> +	WRITE_ONCE(sch->q.qlen, sch->q.qlen + numsegs - 1);
> +	qstats_backlog_add(sch, dlen);
> +	WRITE_ONCE(b->backlogs[idx], b->backlogs[idx] + dlen);
> +	WRITE_ONCE(b->tin_backlog, b->tin_backlog + dlen);
> +	WRITE_ONCE(b->bytes, b->bytes + dlen);
> +	/* the segments can carry less truesize than the aggregate */
> +	q->buffer_used -= truesize;
> +	q->buffer_used += segsize;
> +	if (q->overflow_timeout)
> +		cake_heapify_up(q, b->overflow_idx[idx]);
> +	if (notify)
> +		qdisc_tree_reduce_backlog(sch, 1 - numsegs, -dlen);
> +
> +	/* the aggregate, or the reference skb_segment_list() took on it */
> +	consume_skb(skb);
> +	return numsegs - 1;
> +
> +unsplit:
> +	/* the drop paths uncharge the skb's own truesize */
> +	q->buffer_used -= truesize;
> +	q->buffer_used += skb->truesize;
> +	/* the tin counted each segment; one skb is dropped in their place */
> +	WRITE_ONCE(b->packets, b->packets - (queued - 1));
> +	skb->next = next;
> +	if (reason)
> +		*reason = why;
> +	return -1;
> +}
> +
> +/* @grown, @grown_bytes: what splitting an aggregate added to the queue */
> +static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free,
> +			      unsigned int *grown, s64 *grown_bytes)
>  {
>  	struct cake_sched_data *q = qdisc_priv(sch);
>  	ktime_t now = ktime_get();

[Severity: Low]
Does the success path also need to correct b->packets?

When cake_enqueue() keeps an aggregate whole, it adds
qdisc_pkt_segs(skb) to b->packets. The unsplit path below takes
queued - 1 back off. On success, sch->q.qlen grows by numsegs - 1
but b->packets stays at queued. That is only right when
skb_gso_segment() returns exactly qdisc_pkt_segs(skb) segments.

Before this patch, split-gso added one to b->packets for each segment
skb_gso_segment() actually produced, so the two could not disagree.

pkt_segs comes from qdisc_pkt_len_segs_init() and does not always
match what segmentation yields. For example:

- a UFO (SKB_GSO_UDP) aggregate built by virtio_net_hdr_to_skb() from
  AF_PACKET or tun. Here pkt_segs is derived from a transport offset
  taken from csum_start, while udp4_ufo_fragment() and
  udp6_ufo_fragment() segment from the real IP header length;
- a TC egress BPF program calling bpf_skb_adjust_room() without
  BPF_F_ADJ_ROOM_FIXED_GSO, which lowers gso_size after
  qdisc_pkt_len_segs_init() has run.

Each such aggregate then leaves the tin's packet count, reported as
TCA_CAKE_TIN_STATS_SENT_PACKETS, permanently off by
numsegs - queued.

Would adding

	WRITE_ONCE(b->packets, b->packets + numsegs - queued);

to the success path keep it in line with what splitting at enqueue
reported?

[Severity: Low]
Should cake_split_head() also update buffer_max_used here?

cake_enqueue() is the only place that raises the buffer_max_used
high-water mark, and it does so before its memory-limit loop.

The split here moves buffer_used from the aggregate's truesize to
segsize, and for skb_segment() output segsize is normally the larger
of the two. That new peak is never recorded:

- from cake_drop(), the split runs after cake_enqueue() has already
  compared buffer_used against buffer_max_used;
- from cake_dequeue(), nothing compares it at all.

The memory_used value that cake_dump_stats() reports through
TCA_CAKE_STATS_MEMORY_USED can then stay below the real peak. That is
the number users go by when they size the memory limit.

Could the u64_stats update in cake_enqueue() move into a small helper
that is also called after buffer_used changes here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205151156.2702805-1-julius%40bairaktaris.de
