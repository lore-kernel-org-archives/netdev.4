Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818613;
	b=iY4HgokR/3WhuK22qBn1YzO8I3GEsMSenTvNad+JDb3/5JYB46TUX5EjZGwBkD7ImGyN
	 hXsBXD2KZR0/Je5U5llD77Z+8lpz2evIk/9rpBu27U0xBGJTyeGgVViiU8XJX8UvvAuQm
	 Mzh+aaTWBAuNLyUoVZeMYo8Cxm2cqcwVbqajYVKDTli30BgAT6sQtxCYZNL4rzCV6isrH
	 cmwl5B8y7YziGvHLT7JeNAikA6NY//71RWcl88F8h0wMDHXRC9Nzd0UFdRKbEthMfUDIO
	 cTLZ2XAOhVP0YaIimXy89lsUmZBAupr1yu306A91hs5sdL7icirxoUl91AWEt9e2E2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818613;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7Gqd82zFPv+z1nj3Pw2FXg1jpK6FoEDlLZDcH2/HaYk=;
	b=PBfHKpHp/rKIV5A10oG6dSVPy0aRtjLGtTbS7L191uDsF0cVLRZw4dLchP1Mpvu8VTUV
	 /DqpCyO10LUnry9VR7q/W7C3oKiEW3uHl2ydS1DXai/1USxh9odk/ZAUp9tRL3RW9e2/P
	 TSstEg7dOua021dN8YWIZfmEW7I8IKwIGu9Y9h4Mt6YkpUot6fgowXuyzU0XntODroXei
	 e+S5nCGz20IxGWNdfjG/lkU16gf+JxPGT7I32BY1BAWEmHxXzJ+t6kx+JU8UY+eSmueZq
	 3t2BtPw2uU3OXcYoCXuJY9TLNuwwn1B7Kd/2HkMmpONdvLr7l7W1AXS9T7xCZjPtGMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FChvz9st;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D23606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FChvz9st
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 844FF1F0092B;
	Wed,  9 Dec 2026 12:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818613;
	bh=7Gqd82zFPv+z1nj3Pw2FXg1jpK6FoEDlLZDcH2/HaYk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FChvz9stGYPp8zC5ylLZYcmUDcVGVMu9//jGtLaZ/zjcsf8M80xZytBJOEkkDzRuW
	 /fPt2Kn3bcoG3zJPY06wZAoRO3vBKQBiHXVlc6Ez93p4+jDbE67hD7wsSD60sbFkUo
	 RmQdmTHj7a00JJ0ufxZLj5Ry+Cm7MZC/CjXnijaRfuusff4qNunbVJ3C5k6ntdpoHo
	 LybJlbiQ4F1h7GYrBi4E6/oCr4Rd89ejYVwjm82Rc5RoMUfdHAG2JUS4fyjY0HxmXG
	 yKVcu6xWLQusVKTmonBMehZVscq+mA63GUecRBNITLxZcY43YHrivaSJyXYB4SkQp/
	 I8kzt8oveDi+Q==
Subject: Re: [PATCH net] net/sched: bound ematch container evaluation
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Wed, 09 Dec 2026 12:16:52 +0000
Message-ID: <179681861203.3148.7771572794929424914@kernel.org>
In-Reply-To: <20261205-sched-ematch-v1-1-24c0efb35d6d@certik.com>
References: <20261205-sched-ematch-v1-1-24c0efb35d6d@certik.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new per-packet budget in __tcf_em_tree_match()
  (net/sched/ematch.c:509) is `2 * tree->hdr.nmatches +…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but
  __tcf_em_tree_match() now has two abort paths with opposite meanings…

--

net/sched: bound ematch container evaluation

This patch adds a per-packet budget to __tcf_em_tree_match(). The
budget is 2 * nmatches + CONFIG_NET_EMATCH_STACK visited matches. It
stops trees where several containers point at the same later sequence
from causing exponential classification work. When the budget runs out,
the walker logs a ratelimited warning and returns 0 (no match).

> diff --git a/net/sched/ematch.c b/net/sched/ematch.c
> index a8e06cf053c9a..92e568c8e6c26 100644
> --- a/net/sched/ematch.c
> +++ b/net/sched/ematch.c
> @@ -506,9 +506,12 @@ int __tcf_em_tree_match(struct sk_buff *skb, struct tcf_ematch_tree *tree,
>  	int stackp = 0, match_idx = 0, res = 0;
>  	struct tcf_ematch *cur_match;
>  	int stack[CONFIG_NET_EMATCH_STACK];
> +	unsigned int budget = 2 * tree->hdr.nmatches + CONFIG_NET_EMATCH_STACK;
>  
>  proceed:
>  	while (match_idx < tree->hdr.nmatches) {
> +		if (unlikely(!budget--))
> +			goto match_limit;
>  		cur_match = tcf_em_get_match(tree, match_idx);
>  
>  		if (tcf_em_is_container(cur_match)) {

[Severity: Medium]
Could this budget make trees that are valid, cheap to evaluate and
working today start to misclassify?

The budget grows only with the size of the match array.
tcf_em_validate() rejects only container refs that are out of range or
that point backwards:

net/sched/ematch.c:tcf_em_validate() {
    ...
		if (ref >= tree_hdr->nmatches)
			goto errout;
    ...
		if (ref <= idx)
			goto errout;
    ...
}

That means several containers can share one forward sequence.
RTM_NEWTFILTER accepts such a tree, and tcf_em_tree_dump() reports it
back unchanged.

For example, take 10 AND containers (indices 0..9) that all point at
one 10-leaf AND/END sequence at index 10. That gives nmatches = 20 and
a budget of 72. A packet that satisfies every leaf needs at least
K * (L + 1) = 110 visits. It hits match_limit and gets 0 back.

Callers read that 0 as no match:

net/sched/cls_basic.c:basic_classify()
		if (!tcf_em_tree_match(skb, &f->ematches, NULL))
			continue;

cls_cgroup_classify() and flow_classify() do the same, so the filter's
classid and actions are skipped.

The while loop breaks on tcf_em_early_end(). Packets that short-circuit
early still get the right answer, but packets that walk the full path
are cut off. For an AND-shared tree, those are exactly the packets that
should match.

The only sign of this is a global "tc ematch: match limit exceeded"
message. It names no filter, block or prio, unlike the reclassify loop
warning in tcf_classify().

The commit message says:

    A tree without shared or overlapping substructures remains
    within the budget.

It doesn't mention that shared trees which are accepted today will now
misclassify silently.

Container refs only point forward. Could tcf_em_tree_validate() instead
compute the worst-case visit count in O(N) and reject trees over a
limit with -EINVAL? The result would then be deterministic and reported
at configuration time.

> @@ -546,6 +549,10 @@ int __tcf_em_tree_match(struct sk_buff *skb, struct tcf_ematch_tree *tree,
>  
>  	return res;
>  
> +match_limit:
> +	net_warn_ratelimited("tc ematch: match limit exceeded\n");
> +	return 0;
> +
>  stack_overflow:
>  	net_warn_ratelimited("tc ematch: local stack overflow, increase NET_EMATCH_STACK\n");
>  	return -1;

[Severity: Low]
This is a pre-existing issue, not one introduced by this patch. The new
match_limit path and the existing stack_overflow path now mean opposite
things to callers.

stack_overflow returns -1. The documented return values of
tcf_em_tree_match() in include/net/pkt_cls.h are only 1 and 0. All
callers test !tcf_em_tree_match(), so -1 is treated as a match:

net/sched/cls_cgroup.c:cls_cgroup_classify()
	if (!tcf_em_tree_match(skb, &head->ematches, NULL))
		return -1;

	res->classid = classid;

tcf_em_tree_validate() doesn't check nesting depth. A tree nested
deeper than CONFIG_NET_EMATCH_STACK can be installed, and packets that
reach that depth are reported as matching.

The new match_limit path returns 0 in the same kind of situation.
Should the two abort paths return the same result?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-sched-ematch-v1-1-24c0efb35d6d%40certik.com
