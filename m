Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229676;
	b=wq6M/gAAMu7M6BB8W591qUrOJmx+kgeXNbxuMLx0mKKkTegpEcvWzVq8afyml1dhT0+b
	 1QrEabQHLbMlVwBuocWOC5I1mP0kHMhVhVb/hfjHgqnVlSHRsH7eKyA0Bo9npinONudZM
	 2bOoArmWmcvOZSGvAo6RyXRqPqCNCar8jZLRRV+w+NzqDUNkxQCbqIGN2v+jcxV9sHm+8
	 JbsBLeMjWdXa0julWRXwUlpFKOBvcwdNS9EBSnPfYzybDcFdKVC7yq8oKdrxDdxTMxIBl
	 4UnhNSNE84TwZ1U26VJ7aIiGjS6n+dDUNRJI4fpDRDI1eWfjg07kIXbycdTXAnS6+pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229676;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=z/g3MgvLaXiFbgNn7c069VganudTcNzPgMOHcWLC7NU=;
	b=G4K9Jx4eA3Eqz4/vO7T0532r5WcixfOFFReTVGeEwkgAyWgYWgUML9btLbI9Ap/+Herq
	 8Xc5TYrNOF/PNqaK6wzq7RhZu1F97iO3gqan9ZTVHF5S9104y4iIbhVwCdYkkP5QVM6+F
	 0we7mvxC7vpfdXR6kMsp0OXYpKlmxQRS8Gp/AhPVimhUAOIBIwJ+zzBP3Zvw7azVz0ofO
	 qf5lkj3anbxf9ulhsu2VUb/e+C1MLmvX8gg8jhWorMdTKVQmsxFEX9iJr2ctbj+4QTENd
	 3OE45ePhbJHTWyWij0nT9uhiyn6ZK0JgYMeB8jLfqwJA0WMm2OcYDssTC26TQ23Zksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0q2xNtt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E179606A33B
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0q2xNtt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA7D1F00936;
	Mon, 14 Dec 2026 06:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229676;
	bh=z/g3MgvLaXiFbgNn7c069VganudTcNzPgMOHcWLC7NU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=o0q2xNttFM9IbRzGYxrAr2V5Qy0/f1fS8iLff56N4moWVxpCNKhmtIAeJXxxpSInZ
	 1zzhZLELyVszzVwS+pnRLy9+QdahTYkyoQnpD5BZJ6Uiy01lfS81S31t9agueVb18N
	 +bWLQcJMFpnzEZ8HV62rUQ/kxcOZTGmdXrzHefccc9fvGLi+2fLjCK3ghjBHdqqjAB
	 mE14XePe/J+VQHf1jj6418HGZwO0SzIXUTwHXQ7ei0PnC49WyJdufAiijUL8gFCbs8
	 44WJLPSV6+jvLdlNjWERxqsw6/EwKNhMnm/ZDm/fOWlCdW975eOYd7Zra7argne6lP
	 kU913nXs6nhHg==
Subject: Re: [PATCH net-next v17 4/4] net/sched: cake: resolve the flow only
 after the split is admitted
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 jiri@resnulli.us, stephen@networkplumber.org, vinicius.gomes@intel.com,
 toke@toke.dk, victor@mojatatu.com, bjorn@kernel.org, sashiko-bot@kernel.org
Date: Mon, 14 Dec 2026 06:27:54 +0000
Message-ID: <179722967485.3136.10181528787450072505@kernel.org>
In-Reply-To: <QDISC-BA27.v17.r0.20261210000809-4@mojatatu.com>
References: <QDISC-BA27.v17.r0.20261210000809-4@mojatatu.com>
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

- [Low] In net/sched/sch_cake.c, cake_enqueue(), this patch adds cake's
  split-GSO admission check: `reserve = 2 * max(slen, len)` tested…
- [Low] The commit message's "Conditions to recreate the bug" section
  does not reproduce a bug, and the prose does not fully describe the…

--

net/sched: cake: resolve the flow only after the split is admitted

This commit splits cake_hash() into cake_hash_keys(), which has no side
effects, and cake_hash_resolve(). GSO segmentation now runs before the
set-associative table is updated.

It also refuses a split-GSO list when a reservation of
2 * max(segment sum, original length) would push cake's own backlog past
U32_MAX or an ancestor past QDISC_MAX_BACKLOG. A refused list is dropped
via qdisc_drop_all(), with every segment tagged QDISC_DROP_OVERLIMIT.

Link: https://lore.kernel.org/netdev/179231933068.3135.80340792633077986@kernel.org/
Link: https://lore.kernel.org/netdev/179269577270.3135.16072065138845192450@kernel.org/

> The Fix: 3/4 bounds cake at enqueue, but a split can still grow the
> ancestors by the headers replicated per segment without passing their
> enqueue guard, so refuse such a split here.

[ ... ]

> Link: https://lore.kernel.org/netdev/179231933068.3135.80340792633077986@kernel.org/
> Link: https://lore.kernel.org/netdev/179269577270.3135.16072065138845192450@kernel.org/
> Reviewed-by: Victor Nogueira <victor@mojatatu.com>
> Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

[Severity: Low]
"The Fix: 3/4" won't mean anything once the series is merged. Could it
name the patch this one completes instead, "net/sched: cap the accounted
backlog before it can wrap"?

That earlier patch has Fixes: 175f9c1bba9b and says:

  "The ancestor-room check covers a split whose segments would grow an
  ancestor past the room: tbf, dualpi2 and netem's corrupt split here;
  cake gets it in the next patch."

This commit has no Fixes: tag and no stable marker. Tooling that selects
by Fixes: would take the earlier patch and skip this one.

The earlier patch's cake hunk only adds qdisc_backlog_overflow() before
cake_select_tin(). So in such a backport, cake would be the only
split-GSO qdisc in the series without the ancestor-room reservation.

The backport would also keep the old behaviour where cake_hash() updates
the set-associative tags, host tags and way_* counters before a failed
skb_gso_segment().

Would it make sense to add the same Fixes: tag as the earlier patch so
the two are backported together?

> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index c555d51fd4ce1..6c96f19a2adc7 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c

[ ... ]

> @@ -1790,12 +1816,51 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  					 QDISC_DROP_OVERLIMIT);
>  	}
>  
> -	/* choose flow to insert into */
> +	/* Select the tin and extract the keys before segmenting:
> +	 * skb_gso_segment() rewrites encapsulated headers, which
> +	 * changes the keys.
> +	 */
>  	b = cake_select_tin(sch, skb);
> -	idx = cake_hash(b, skb, q->config->flow_mode, flow_override,
> -			host_override) + 1;
> +	cake_hash_keys(skb, flow_mode, flow_override, host_override, &keys);
> +
> +	if (qdisc_pkt_segs(skb) > 1 &&
> +	    q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
> +		netdev_features_t features = netif_skb_features(skb);
> +		struct sk_buff *nskb, *seg;
> +
> +		segs = skb_gso_segment(skb, features & ~NETIF_F_GSO_MASK);
> +		if (IS_ERR_OR_NULL(segs))
> +			return qdisc_drop_reason(skb, sch, to_free,
> +						 QDISC_DROP_GENERIC);

[ ... ]

> +		skb_list_walk_safe(segs, seg, nskb)
> +			slen += seg->len;
> +
> +		reserve = 2 * max_t(u64, slen, len);
> +		if (unlikely((u64)sch->qstats.backlog + reserve > U32_MAX ||
> +			     !qdisc_ancestors_backlog_room(sch, reserve))) {

[Severity: Low]
Does the "Conditions to recreate the bug" section show any difference
between the old and new kernels? Using the message's own numbers:

  QDISC_MAX_BACKLOG = U32_MAX - 2 * BIT(20) = 4292870143
  backlog after 4094 frames = 4094 * 1048560 = 4292804640
  reserve = 2 * max(66316, 1048576) = 2097152
  4292804640 + 2097152 = 4294901792 <= U32_MAX

That means the UDP_SEGMENT send is admitted both before and after this
patch. The message itself says "A refusal needs a segment sum above
1081327 bytes" and calls the clause "a defensive bound, not a proven
one".

The recipe also attaches cake as root. qdisc_ancestors_backlog_room()
then returns true right away because the parent is TC_H_ROOT. Only the
sch->qstats.backlog + reserve > U32_MAX clause is reachable that way,
and the prose only explains the change in terms of ancestors.

The prose also implies that only a split which would grow an ancestor
is refused:

  "A split an ancestor cannot absorb is refused, because
  qdisc_tree_reduce_backlog() would grow it without its enqueue guard
  seeing the sum."

The check above actually refuses whenever ancestor backlog +
2 * max(slen, len) exceeds QDISC_MAX_BACKLOG. That includes the common
case where slen < len. Each segment's pkt_len is set to seg->len with no
stab overhead, so qdisc_tree_reduce_backlog() with
(s64)len - (s64)slen shrinks the ancestors.

Take an ancestor whose backlog is in
[QDISC_MAX_BACKLOG - 2 * len, QDISC_MAX_BACKLOG). It has already
admitted the GSO skb through its own guard. Cake then drops the whole
segment list via qdisc_drop_all(), although the unsplit packet would
have been accepted and the reconciliation would have lowered that
ancestor's backlog.

Could the commit message describe this conservative refusal? Could the
recipe either be changed to one that actually reaches the refusal, or
be marked as illustrative only?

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

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v17.r0.20261210000809%40mojatatu.com
