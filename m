Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383161;
	b=2NH5Jn1pQShgGeoKRLBOH5CFVVaSS4lQZ8IzE1Zbg0dsOOqzdH8AAqbo5ADgAzeizv1g
	 w8vRo4+l+ZkvTgAZ9wKJKsrPoDY4b/eFMj4W9M9JefaO2fdLOW0Pwmjf7WWCh5u30y9aA
	 DWSrmh2OcY7mQlMv7BYu4On0swpuEThUCwSZj7xaPwjaV7E02lyowKKwwPATR3agD1bVp
	 Oll6VOznD2STax2Znk8IEuANyaCaNKC3jyQAu772FazvVuJdw0tylpX5O+WyG0PHQR9G9
	 K3hmgqVwinVdYhp4jhRLJDqO7TB1diY20i1fU4Lgqy8HKJtMmBSjpQ+UZ67olt+sS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=20F1z1gS5NPK52wv2giWoMsepuQuGv1naQWUj4eRRBU=;
	b=hfFhRIEnQHJ9YKrN2N0CoJffUYkz3rs3Pgrzfi2y5PgY3dNv3/nYQpzt6q+swSQqT5IF
	 o2WJVGuTn/EHSUTJpHTUxPM08EpVYV+0jvJCSUqGmkA9Ol/QWfGiaIj8yxLM5TAce9IU5
	 Zlu0VwpISurre3h+GD0rOblNvzZ+6zUbqkKRVjgzO+GcPWVeapWvn+DFiY15LtpnCWbT9
	 Z8m9rlbShnvNGWw3guCz/p2OFmwO4x9Y6ykGX0O2D7k1OQhi1pYNmhPz3zPtaNQ5p6Tup
	 3VdfttB0PiGfWlhim0zrUaQWzRZOF206TCw2Fb9h8gqBaF5i3nDRqJcvBIBLry+uSFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VFvt94Rc;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F6E606A331
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F6E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VFvt94Rc
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b03c45677so286536585a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797383159; x=1797987959; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=20F1z1gS5NPK52wv2giWoMsepuQuGv1naQWUj4eRRBU=;
        b=VFvt94RcPlgrox1G5crgFFpGS3cRxTPWuOplJ9WaS2WokI75mCjp2Y3GB3ArQ/P+fT
         3SxSfKLnGLefz2bR1njZQym/E0NDWQTt+esioji8YtS8f9q+Pis7IExkK/ulqm7m78nG
         dvo7lnXJo5tk8b+faHQV6UChgA8oXiTlxKtnITXpE7jY8bgdKDFM5SNOs37fI10DjApu
         CKFP2DrDVxS0g1AONMu3WI/Gpfbj8H5UjHZaN6Ko7Ukune6Ahi6c1Sv/Mz7hE0jPJGNf
         XK4BYvhkYR8vqn9p8rRJ6xhtE5nBeaENqeCRTGBJ/MrwiAmRAyAfPqftyBS2GsaVzCFw
         iG3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383159; x=1797987959;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=20F1z1gS5NPK52wv2giWoMsepuQuGv1naQWUj4eRRBU=;
        b=DAW7gwp0XJNE5moRbmdqiWzDvLDGOq/kUxjqhiAOXZ5jgFTtc3uaeU5NOyM9zu13IT
         hZnLuzicN/dRa/vd6Tlv8u1Bo0dNNOQoFH+MsZKFZLSBPcwe3NZA3hHMZctWckYCDlOc
         eFxN7Jkcr/P2qZujQaCkWg1Kgvn46zistQWlXQ9tpYxvAQfxgk0Frv+SIpJLkGH2X1Y9
         ztpfFI4XUrvxJrgYxowVTZ6r0Cnh+42WQJRtyjIePSpW1tkLErqpyMtcF9GxkkvzA+gP
         h6uPJmNjtBQkmxX6J2eG2eDNkhdixGgx0xHZFFz0lw1+wDzNA9KpqIr/DO7ARO18Xxba
         an/g==
X-Forwarded-Encrypted: i=1; AL+hErEJiElYAUHYyXLeE7n1IKqD6KePVRJ2U0RzIgyFmKpKacTdxa2nn2CqwShBLf8o4LFAh+pGCXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqbbywyGDM/eLhGQqhdEYa81idSDvp1QA2pcjrCNftgvezEKoX
	yDuhiKbctG4U1w7eT8zOJJZLGgF+2XxOEYhOWbPAezULVODcoKE1xj7ZCFT0up557yz7KCCTnji
	43Onhvu2lAQ==
X-Received: from qvar24-n2.prod.google.com ([2002:a0c:f158:0:20b0:924:1d57:fffe])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a7c4:20b0:949:7069:3fab
 with SMTP id af79cd13be357-94d810dddfemr53112885a.83.1797383159417; Tue, 15
 Dec 2026 17:05:59 -0800 (PST)
Date: Tue, 15 Dec 2026 20:05:58 -0500
In-Reply-To: <20261210-sched-ematch-v2b-v2-1-af06986984dd@certik.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210-sched-ematch-v2b-v2-1-af06986984dd@certik.com>
Message-ID: <willemb.340f3511bb19e@google.com>
Subject: Re: [PATCH net v2] net/sched: bound ematch container evaluation
From: Willem de Bruijn <willemb@google.com>
To: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>, netdev@vger.kernel.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org
Content-Type: text/plain; charset="utf-8"

Dickson Wu via B4 Relay wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> Several AND containers can point to the same later match sequence.
> The ematch walker bounds nesting depth, but it visits that shared
> sequence again after each container. A small filter tree can
> therefore take exponential work to classify one packet.
> 
> An unprivileged user in a user and network namespace can create such
> a tree through rtnetlink, and every packet that reaches the filter
> then keeps its CPU busy in classification. A per-packet visit budget
> can instead make an accepted shared tree silently return no match.
> 
> Container references point only forward. Compute a conservative
> worst-case visit count in a reverse pass during tree validation and
> reject trees above the larger of 4096 visits or twice the tree size
> plus the ematch stack limit. Report the rejection through extack.
> Also reject trees whose nesting exceeds the configured stack depth,
> and return no match if a runtime stack overflow still occurs.
> 
> A reproducer is available on request.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>
> ---
> Changes in v2:
> - Replace the per-packet budget with a configuration-time visit bound,
>   addressing Sashiko's valid shared-tree case.
> - Propagate extack to report rejected trees at configuration time.
> - Reject excess nesting and return no match on runtime stack overflow,
>   addressing Sashiko's pre-existing Low finding.
> - v1: https://lore.kernel.org/r/20261205-sched-ematch-v1-1-24c0efb35d6d@certik.com
> 
> Tested: W=1 x86_64 and i386 builds of ematch.o, cls_basic.o,
> cls_cgroup.o and cls_flow.o completed without warnings on base and
> v2. Strict checkpatch passed. In KVM, the original 94-node tree
> stalled classification on base; v2 rejected it with EINVAL and an
> evaluation-limit extack. A valid shared tree installed and matched a
> packet on both kernels (rcnt=1, rhit=1). Normal-depth trees installed
> on both; excess depth and a smaller over-limit tree were rejected with
> extack on v2. Matched basic, cgroup and flow tdc: 144/144 passed on
> each kernel. All non-stalled guest runs shut down in KVM.
> 
> This was found and the fix prepared with AI coding tools (OpenAI Codex
> agents, with review by Claude). I went over the analysis, the review
> and the patch before signing off.
> 
>  include/net/pkt_cls.h  |  5 +++--
>  net/sched/cls_basic.c  |  3 ++-
>  net/sched/cls_cgroup.c |  3 ++-
>  net/sched/cls_flow.c   |  3 ++-
>  net/sched/ematch.c     | 60 ++++++++++++++++++++++++++++++++++++++++++++++++--
>  5 files changed, 67 insertions(+), 7 deletions(-)
> 
> diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
> index 9382405b2ba..80031911b01 100644
> --- a/include/net/pkt_cls.h
> +++ b/include/net/pkt_cls.h
> @@ -494,7 +494,7 @@ struct tcf_ematch_ops {
>  int tcf_em_register(struct tcf_ematch_ops *);
>  void tcf_em_unregister(struct tcf_ematch_ops *);
>  int tcf_em_tree_validate(struct tcf_proto *, struct nlattr *,
> -			 struct tcf_ematch_tree *);
> +			 struct tcf_ematch_tree *, struct netlink_ext_ack *);
>  void tcf_em_tree_destroy(struct tcf_ematch_tree *);
>  int tcf_em_tree_dump(struct sk_buff *, struct tcf_ematch_tree *, int);
>  int __tcf_em_tree_match(struct sk_buff *, struct tcf_ematch_tree *,
> @@ -531,7 +531,8 @@ static inline int tcf_em_tree_match(struct sk_buff *skb,
>  struct tcf_ematch_tree {
>  };
>  
> -#define tcf_em_tree_validate(tp, tb, t) ((void)(t), 0)
> +#define tcf_em_tree_validate(tp, tb, t, extack) \
> +	((void)(tp), (void)(tb), (void)(t), (void)(extack), 0)
>  #define tcf_em_tree_destroy(t) do { (void)(t); } while(0)
>  #define tcf_em_tree_dump(skb, t, tlv) (0)
>  #define tcf_em_tree_match(skb, t, info) ((void)(info), 1)
> diff --git a/net/sched/cls_basic.c b/net/sched/cls_basic.c
> index ba859110faa..f9965a3c6f7 100644
> --- a/net/sched/cls_basic.c
> +++ b/net/sched/cls_basic.c
> @@ -156,7 +156,8 @@ static int basic_set_parms(struct net *net, struct tcf_proto *tp,
>  	if (err < 0)
>  		return err;
>  
> -	err = tcf_em_tree_validate(tp, tb[TCA_BASIC_EMATCHES], &f->ematches);
> +	err = tcf_em_tree_validate(tp, tb[TCA_BASIC_EMATCHES], &f->ematches,
> +				   extack);
>  	if (err < 0)
>  		return err;
>  
> diff --git a/net/sched/cls_cgroup.c b/net/sched/cls_cgroup.c
> index 28701d3916b..d536fa9899f 100644
> --- a/net/sched/cls_cgroup.c
> +++ b/net/sched/cls_cgroup.c
> @@ -115,7 +115,8 @@ static int cls_cgroup_change(struct net *net, struct sk_buff *in_skb,
>  	if (err < 0)
>  		goto errout;
>  
> -	err = tcf_em_tree_validate(tp, tb[TCA_CGROUP_EMATCHES], &new->ematches);
> +	err = tcf_em_tree_validate(tp, tb[TCA_CGROUP_EMATCHES], &new->ematches,
> +				   extack);
>  	if (err < 0)
>  		goto errout;
>  
> diff --git a/net/sched/cls_flow.c b/net/sched/cls_flow.c
> index 2ef44970663..3ef1241f2e8 100644
> --- a/net/sched/cls_flow.c
> +++ b/net/sched/cls_flow.c
> @@ -442,7 +442,8 @@ static int flow_change(struct net *net, struct sk_buff *in_skb,
>  	if (!fnew)
>  		return -ENOBUFS;
>  
> -	err = tcf_em_tree_validate(tp, tb[TCA_FLOW_EMATCHES], &fnew->ematches);
> +	err = tcf_em_tree_validate(tp, tb[TCA_FLOW_EMATCHES], &fnew->ematches,
> +				   extack);
>  	if (err < 0)
>  		goto err1;
>  
> diff --git a/net/sched/ematch.c b/net/sched/ematch.c
> index a8e06cf053c..29e2395627d 100644
> --- a/net/sched/ematch.c
> +++ b/net/sched/ematch.c
> @@ -286,6 +286,56 @@ static const struct nla_policy em_policy[TCA_EMATCH_TREE_MAX + 1] = {
>  	[TCA_EMATCH_TREE_LIST]	= { .type = NLA_NESTED },
>  };
>  
> +struct ematch_cost {
> +	u32 visits;
> +	u32 depth;
> +};
> +
> +static int tcf_em_tree_check_cost(struct tcf_ematch_tree *tree,
> +				  struct netlink_ext_ack *extack)
> +{
> +	unsigned int limit = max(4096U, 2U * tree->hdr.nmatches +
> +						CONFIG_NET_EMATCH_STACK);
> +	struct ematch_cost *cost;
> +	int idx, err = 0;
> +
> +	if (!tree->hdr.nmatches)
> +		return 0;
> +
> +	cost = kcalloc(tree->hdr.nmatches, sizeof(*cost), GFP_KERNEL);
> +	if (!cost)
> +		return -ENOMEM;
> +

Thanks for v2. But this became quite complex. A bit more than needed.

    The kcalloc() array and struct ematch_cost are unnecessary. Because
    tcf_em_validate() already guarantees strictly forward container jumps
    (idx < em->data < nmatches), walking the tree directly without
    short-circuiting on a local u16 stack[CONFIG_NET_EMATCH_STACK] enforces
    the exact same visit and nesting bounds with no dynamic allocation, no
    -ENOMEM path, and at most `limit` loop iterations (even on exponential
    DAGs).

    Something like (totally untested draft):

        while (idx < tree->hdr.nmatches) {
            struct tcf_ematch *em;

            if (++visits > limit) {
                NL_SET_ERR_MSG_MOD(extack,
                           "Ematch tree exceeds evaluation limit");
                return -EINVAL;
            }

            em = tcf_em_get_match(tree, idx);
            if (tcf_em_is_container(em)) {
                if (stackp >= CONFIG_NET_EMATCH_STACK) {
                    NL_SET_ERR_MSG_MOD(extack,
                               "Ematch tree exceeds nesting limit");
                    return -EINVAL;
                }
                stack[stackp++] = idx;
                idx = em->data;
                continue;
            }

            while (tcf_em_last_match(em) || idx + 1 >= tree->hdr.nmatches) {
                if (!stackp)
                    return 0;
                idx = stack[--stackp];
                em = tcf_em_get_match(tree, idx);
            }
            idx++;
        }

Can you respin to avoid the dynamic alloc?



> +	for (idx = tree->hdr.nmatches - 1; idx >= 0; idx--) {
> +		struct tcf_ematch *em = tcf_em_get_match(tree, idx);
> +		u32 visits = 1;
> +		u32 depth = 0;
> +
> +		if (tcf_em_is_container(em)) {
> +			struct ematch_cost *child = &cost[em->data];
> +
> +			visits += child->visits;
> +			depth = child->depth + 1;
> +		}
> +		if (!tcf_em_last_match(em) && idx + 1 < tree->hdr.nmatches) {
> +			visits += cost[idx + 1].visits;
> +			depth = max(depth, cost[idx + 1].depth);
> +		}
> +		cost[idx].visits = min(visits, limit + 1);
> +		cost[idx].depth = min_t(u32, depth, CONFIG_NET_EMATCH_STACK + 1);
> +	}
> +
> +	if (cost[0].visits > limit) {
> +		NL_SET_ERR_MSG_MOD(extack, "Ematch tree exceeds evaluation limit");
> +		err = -EINVAL;
> +	} else if (cost[0].depth > CONFIG_NET_EMATCH_STACK) {
> +		NL_SET_ERR_MSG_MOD(extack, "Ematch tree exceeds nesting limit");
> +		err = -EINVAL;
> +	}
> +	kfree(cost);
> +	return err;
> +}
> +
>  /**
>   * tcf_em_tree_validate - validate ematch config TLV and build ematch tree
>   *
> @@ -293,6 +343,7 @@ static const struct nla_policy em_policy[TCA_EMATCH_TREE_MAX + 1] = {
>   * @nla: ematch tree configuration TLV
>   * @tree: destination ematch tree variable to store the resulting
>   *        ematch tree.
> + * @extack: netlink extended ACK for reporting errors
>   *
>   * This function validates the given configuration TLV @nla and builds an
>   * ematch tree in @tree. The resulting tree must later be copied into
> @@ -303,7 +354,8 @@ static const struct nla_policy em_policy[TCA_EMATCH_TREE_MAX + 1] = {
>   * Returns a negative error code if the configuration TLV contains errors.
>   */
>  int tcf_em_tree_validate(struct tcf_proto *tp, struct nlattr *nla,
> -			 struct tcf_ematch_tree *tree)
> +			 struct tcf_ematch_tree *tree,
> +			 struct netlink_ext_ack *extack)
>  {
>  	int idx, list_len, matches_len, err;
>  	struct nlattr *tb[TCA_EMATCH_TREE_MAX + 1];
> @@ -378,6 +430,10 @@ int tcf_em_tree_validate(struct tcf_proto *tp, struct nlattr *nla,
>  		goto errout_abort;
>  	}
>  
> +	err = tcf_em_tree_check_cost(tree, extack);
> +	if (err)
> +		goto errout_abort;
> +
>  	err = 0;
>  errout:
>  	return err;
> @@ -548,6 +604,6 @@ int __tcf_em_tree_match(struct sk_buff *skb, struct tcf_ematch_tree *tree,
>  
>  stack_overflow:
>  	net_warn_ratelimited("tc ematch: local stack overflow, increase NET_EMATCH_STACK\n");
> -	return -1;
> +	return 0;
>  }
>  EXPORT_SYMBOL(__tcf_em_tree_match);
> -- 
> 2.43.0
> 


