Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508990;
	b=pQM4z2WRwDEb+bLIDOya7+tyH/rIXJNzw9ARuVYDfOvpOEQ6PaJO86JbgqCX3GI+tFFR
	 EBxG5wp5xL4z5dU/Lp/3hq8PBmP4sfdCmJFfV6+sr3jmvd2kSOKmj+iU027+1A8Mgqxnd
	 /eIHSxWQPFLrNlYQJQsvyeNCFbVRXmLSpE/4Kolzv2viTu8o5TkO1nZY3+r0+JBPrwpOG
	 kfYUhFwmKQF+2cvK93wPL8iUTA7FG96hqe3kf9NaHEDyMSWWGDD2XrI+WO33CvzB3Z8D7
	 CW1pcU/mRHuf3kG5+u3Xg0BKcDReKjvu/Ur3l4KsAkdmZTIdoEbpOLNXXn9VY83lkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508990;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XOwhQ9HxEKh8kCeWCHlbBmasVYx3giJU0MEzwnuCbpw=;
	b=jKk+oRFGZ5HbZENcW6gVfhjrVCLk8habJr8iMi/eB7taZIjYvaAehGwOqkf/GG+hF2qN
	 UhkWkbBm1b/aPj/6sO48bwUWcKLYWGlbukU6gCU5bKB8LhkN1wgT05wjv/fMJVAXQP8PE
	 kx9rwAknU/jq4yOO7VNCCybBoshksafBcLROkzWNqr0nI81dvzLM30Rijvk4RRyU74zz3
	 W6yZRJS8S5D+A+pWTPzc59tsKE2MTwbOshcQpRmbfvXA9htyJJsNEVF+OKKZ0FAPCPnH1
	 AuTislqhTlJTzh7+W8i/EgBxOnfuGSv3QhuyJFDZhwXrdmZHPjSc+mwMRgvS59BzgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcdZtiB4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F935606A32F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcdZtiB4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1CD1F01564;
	Thu, 17 Dec 2026 12:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508990;
	bh=XOwhQ9HxEKh8kCeWCHlbBmasVYx3giJU0MEzwnuCbpw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WcdZtiB4/9IBJPthLuTVvHJp4bbZzBIH9l0GEANel+Tq27rgc4tYCm4rhvkVQMgzi
	 YPkaaCaqSppzkVapokWYt/5EbQs0b/7z529PfnXBggoRcj8u0BJyBXQd3poCPZWwUj
	 LT/cmkYgQ7ZxQoGyMZOTEtmymXrIEpDNJ8oTMirIzbDUYeJatryuxDV9lINTnkBJrg
	 uUSoEIo0NATeCzsuoVWClILOpfhsA+HoptTO9P7rEezuu/Ajte0GAdzhSelMNuWSA2
	 Gio75kpFjJ1Xdw9AMWGoIr78pTX4+C43VzvC9kaCqQBxUlX7VHPf0JsqHoLbG6XQiF
	 qdHG8vvuqS0uA==
Subject: Re: [PATCH net-next v18 4/4] net/sched: cake: resolve the flow only
 after the split is admitted
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 willemb@google.com, toke@toke.dk, victor@mojatatu.com,
 stephen@networkplumber.org, vinicius.gomes@intel.com, sashiko-bot@kernel.org
Date: Thu, 17 Dec 2026 12:03:09 +0000
Message-ID: <179750898925.3147.14959159699950462915@kernel.org>
In-Reply-To: <QDISC-BA27.v18.r0.20261213053114-4@mojatatu.com>
References: <QDISC-BA27.v18.r0.20261213053114-4@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message's reproducer does not show the failure it
  claims to fix.
- [Low] The patch presents itself as a fix: it has a 'Conditions to
  recreate the bug' section, refuses a split, and says it stops a failed…
- [Low] The commit message says "The reconciliation's length is signed,
  so the segment-sum subtraction cannot be mistaken for growth." This…
- [Low] cake_enqueue() reserves `reserve = slen` against every ancestor
  ("one copy, see qdisc_ancestors_backlog_room()").
- [Low] The commit message says the refused split list "is deferred to
  free so the tail segment's sock_wfree() never runs under the qdisc…

--

net/sched: cake: resolve the flow only after the split is admitted

This patch splits cake_hash() into two steps. cake_hash_keys() extracts
the keys and has no side effects. cake_hash_resolve() updates the
set-associative table and now runs only after admission.

It also moves GSO segmentation in cake_enqueue() ahead of flow
resolution. A split is now refused if its segment sum would push cake's
backlog or any ancestor's backlog past QDISC_MAX_BACKLOG. Each refused
segment is tagged QDISC_DROP_OVERLIMIT and deferred to to_free.

Link: https://lore.kernel.org/netdev/179231933068.3135.80340792633077986@kernel.org/
Link: https://lore.kernel.org/netdev/179269577270.3135.16072065138845192450@kernel.org/

> Link: https://lore.kernel.org/netdev/179231933068.3135.80340792633077986@kernel.org/
> Link: https://lore.kernel.org/netdev/179269577270.3135.16072065138845192450@kernel.org/
> Suggested-by: Toke Høiland-Jørgensen <toke@toke.dk>
> Reviewed-by: Victor Nogueira <victor@mojatatu.com>
> Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

[Severity: Low]
Should this patch carry a Fixes: tag?

The commit message has a "Conditions to recreate the bug" section. It
also says the patch stops a failed skb_gso_segment() from leaving cake's
set-associative table updated for a dropped packet. That behaviour comes
from cake's original split-gso code, where cake_hash() runs before
skb_gso_segment() can fail.

The previous patch in the series, "net/sched: cap the accounted backlog
before it can wrap", carries:

  Fixes: 175f9c1bba9b ("net_sched: Add size table for qdiscs")

It also says "tbf, dualpi2 and netem's corrupt split here; cake gets it
in the next patch". This patch depends on QDISC_MAX_BACKLOG and
qdisc_ancestors_backlog_room() from that patch.

If stable tooling picks the previous patch by its Fixes: tag but not
this one, would cake's split path be the only splitting qdisc left
without the ceiling check?

> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index 3c787007e7415..16568c5644878 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c

[ ... ]

> @@ -1787,12 +1813,52 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  	if (unlikely(qdisc_backlog_overflow(sch, skb)))
>  		return qdisc_drop_overlimit(skb, sch, to_free);
>  

[ ... ]

> +	if (qdisc_pkt_segs(skb) > 1 &&
> +	    q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
> +		netdev_features_t features = netif_skb_features(skb);
> +		struct sk_buff *nskb, *seg;
> +
> +		segs = skb_gso_segment(skb, features & ~NETIF_F_GSO_MASK);
> +		if (IS_ERR_OR_NULL(segs))
> +			return qdisc_drop_reason(skb, sch, to_free,
> +						 QDISC_DROP_GENERIC);
> +
> +		/* we never use the original skb after splitting */
> +		consume_skb(skb);
> +		skb = NULL;
> +
> +		/* The split books the segment sum; one copy, see
> +		 * qdisc_ancestors_backlog_room().
> +		 */
> +		skb_list_walk_safe(segs, seg, nskb)
> +			slen += seg->len;
> +
> +		reserve = slen;
> +		if (unlikely((u64)sch->qstats.backlog + reserve >
> +			     QDISC_MAX_BACKLOG ||

[Severity: Medium]
Does the reproducer in the commit message trigger the failure this check
is meant to prevent?

The message says a split "can still grow the ancestors by the headers
replicated per segment without passing their enqueue guard". But the
reproducer attaches cake as root:

  tc qdisc add dev tun0 root handle 1: stab overhead 1048468 \
      cake split-gso memlimit 512Mb

With cake at root, qdisc_ancestors_backlog_room() has no ancestor to
walk. The message also calls the ancestor half "a defensive bound, not a
proven one".

Without this patch, the reproducer leaves cake's own backlog at
QDISC_MAX_BACKLOG + 813 (4094 * 1048560 + 66316 = 4292870956).
include/net/sch_generic.h defines:

  #define QDISC_MAX_BACKLOG	(U32_MAX - 2 * QDISC_PKT_LEN_MAX)

So that value is still about 2 MiB below the wrap point. The next
enqueue is then refused by qdisc_backlog_overflow():

	if (likely(len <= QDISC_PKT_LEN_MAX))
		return backlog >= QDISC_MAX_BACKLOG;

The unsplit path may overshoot by up to QDISC_PKT_LEN_MAX. In this same
setup, the GSO packet left unsplit would book its stab-clamped len of
1048576 bytes. That passes QDISC_MAX_BACKLOG by about 983 KB. The split
form, which books only 66316 bytes, is now refused.

What goes wrong in the reproduced state that this patch fixes? Could the
commit message describe the actual failure? Or could it explain why
cake_enqueue() should refuse a split whose unsplit form would be
admitted?

> +			     !qdisc_ancestors_backlog_room(sch, reserve))) {

[Severity: Low]
Is the "one copy" reservation accurate when cake is a child of netem?

The kernel-doc of qdisc_ancestors_backlog_room() in net/sched/sch_api.c
makes two claims. First, the original packet is not booked on the
ancestors yet. Second, the reduce's len cancels the booking the parent
makes after the split returns.

netem_dequeue() breaks both. It hands its child a packet that is already
counted in netem's qlen and backlog. After a successful enqueue it books
nothing:

	err = qdisc_enqueue(skb, q->qdisc, &to_free);
	kfree_skb_list(to_free);
	if (err != NET_XMIT_SUCCESS) {
		if (net_xmit_drop_count(err))
			qdisc_qstats_drop(sch);
		netem_unbook_cn(sch, pkt_len);
	}

With cake as the child, the reduce moves netem's backlog from B to
B - len + slen, a net growth of slen - len. But
qdisc_ancestors_backlog_room(sch, slen) still tests B + slen against
QDISC_MAX_BACKLOG.

When B + slen > QDISC_MAX_BACKLOG >= B - len + slen, would cake drop the
whole GSO burst with QDISC_DROP_OVERLIMIT even though netem had room?

With a size table, len can be much larger than slen (1048576 vs 66316 in
the reproducer). So the split could be refused even when netem's backlog
would shrink.

> +			qdisc_qstats_overlimit(sch);
> +			/* __skb_gso_segment() leaves SKB_GSO_CB over
> +			 * tc_skb_cb.drop_reason; tag every segment.
> +			 */
> +			skb_list_walk_safe(segs, seg, nskb)
> +				tcf_set_qdisc_drop_reason(seg,
> +							  QDISC_DROP_OVERLIMIT);
> +
> +			return qdisc_drop_all(segs, sch, to_free);
> +		}
> +	}

[Severity: Low]
The commit message says:

  The list is deferred to free so the tail segment's sock_wfree() never
  runs under the qdisc lock.

Does that hold when cake is netem's child? netem_dequeue() runs under
the root qdisc lock. It frees the child's to_free list right away with
the kfree_skb_list(to_free) call quoted above.

In that case the refused segments are freed under the qdisc lock,
including the one that carries the socket destructor. Plain
kfree_skb_list() also does not report the QDISC_DROP_OVERLIMIT reason
just set on every segment.

The netem behaviour predates this patch and affects every child drop.
Could the commit message drop the "never" claim, or mention this
configuration?

[ ... ]

> @@ -1851,10 +1911,10 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  		WRITE_ONCE(b->tin_backlog, b->tin_backlog + slen);
>  		WRITE_ONCE(b->backlogs[idx], b->backlogs[idx] + slen);
>  
> -		qdisc_tree_reduce_backlog(sch, 1-numsegs, len-slen);
> -		consume_skb(skb);
> +		qdisc_tree_reduce_backlog(sch, 1 - numsegs,
> +					  (s64)len - (s64)slen);

[Severity: Low]
The commit message says:

  The reconciliation's length is signed, so the segment-sum subtraction
  cannot be mistaken for growth.

Is this accurate? Before this patch, len was an int and slen an unsigned
int. So len - slen was unsigned and zero-extended to a large positive
s64.

The only consumer, qdisc_qstats_backlog_apply(), applies the delta
modulo 2^32:

	WRITE_ONCE(sch->qstats.backlog, (u32)(backlog - delta));

So the old and new expressions give the same backlog, and the (s64)
casts don't change behaviour.

Also, when slen > len the reduce really is growth. The risk with the old
unsigned form was that it could be read as a huge removal, not that it
could be mistaken for growth.

Could the sentence be reworded or dropped?

Separately, the body uses series-relative wording such as "The Fix: 3/4"
and "Found by our review of an earlier revision of this series". That
won't mean much once the patch is merged.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v18.r0.20261213053114%40mojatatu.com
