Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418391;
	b=bXRK+KCz2pgcf/X/3k7YjAgZ4Zlo/D9zcl5LyxHnKuKQY+TCO3wotNd0qXwdxpZvtq+S
	 rprHzf6CFac1WLGWW9RkRaLG6sj2B9ej/a3c3PuXGI79shNwLSutUQGdFi12LpP+IwZhf
	 D0hlm9uz+gpT12gEj8FkzVjp1tmOaro05+7FHdks2VpgQJ71pGTfwBsqH/2v7l1e0YOGQ
	 ABeGrHCiVH0OnY3UTB2offdIjziIuCAgslOzK0zn26gHaph4u0LTFkYS3h0xbe/BJLErw
	 a9+1L3oZxCZl3LkI7qgUCyf88QSTi3+jY2L4ZkPGAhTASJ4P3rf7PZZq2cq+nqRkg7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418391;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zZciAWNvJSFwKTVY33KNqjoYWLxjMJd8HYiRG89mzbs=;
	b=XRcIUVU6DV1ES1sL3+DxaHYbIqsrzpLnq1PsSSQEJIVmruvq6BFCeaFIE3/p0kn1R4tB
	 fkEX19d4VSj2uPC+9aArtYRUM3IK/dzNZP0Zf2MO0dV4MhtA14fK6MJ0FuKja0WA2doT7
	 KuldBUDnZjqNASO8Al03Dizx8F0GEB+HCtPQgiPSmqc/HvClORQU1zf6Hw0snPYpoi1eB
	 arl93ImrPlfDQ7O3yGRqb9Oc0kKBLYGZT1lKufIcQwPcp/hAANhB51Y+t3f1hjemOgjlH
	 zlNd1YsKJLRxTp0l6kG+thhPpECfWDmWn8zNieaL+JbL5NBtTYwm2DW5nMvZpooQZZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I27GBpVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DA8606A32E
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I27GBpVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD351F00936;
	Wed, 16 Dec 2026 10:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418390;
	bh=zZciAWNvJSFwKTVY33KNqjoYWLxjMJd8HYiRG89mzbs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I27GBpVlqEFy5RNW36I4pVIN//acP0GVdZz+n0a/9mpZdjXgZymwhoMlLUmnPDuyD
	 xBObcoUvskRkkUrT3FMvXw7eR+fc0sRFw1Nu+TdaeRqxw+1S7G27S8BamjC7CqdFRs
	 buQlXQsDwkzbGq6pIVCfQZ/5hDQORADRjTW9VEhkSMStYt2Mb5oUrXbTmi/xtPMTW6
	 nSVefKVGiwaiss24o3ZevEGZdtFAAm9gfSTpJKI2Mi3wdJaJqfZDAdPjeIzUmncjMR
	 zsJluojp84PzYJUo8FQx/D32GGbt/z4o7+3LfMvTDN44pqnVV85vZgAyV/yna1kpSb
	 uJFSOs1zCoXrw==
Subject: Re: [PATCH net-next v2 4/8] net/sched: sch_fq: validate a change
 before committing it
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, vladimir.oltean@nxp.com,
 fejes@inf.elte.hu, shawnq1@163.com, victor@mojatatu.com
Date: Wed, 16 Dec 2026 10:53:09 +0000
Message-ID: <179741838940.3136.10487746632641846287@kernel.org>
In-Reply-To: <SER-FAOP.v2.r0.20261215052557-4@mojatatu.com>
References: <SER-FAOP.v2.r0.20261215052557-4@mojatatu.com>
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

- [Low] The patch rewrites the TCA_FQ_BUCKETS_LOG and TCA_FQ_RATE_ENABLE
  range checks in fq_change() (net/sched/sch_fq.c) as early-return tests.

--

net/sched: sch_fq: validate a change before committing it

This patch reworks fq_change() so that it validates every attribute
first, then resizes the flow table, and only then commits the new values
under the tree lock. Before this change, a request with valid limits and
an invalid bucket-log value returned -EINVAL after the limits had already
been stored.

Link: https://lore.kernel.org/netdev/20261022144802.65536-1-shawnq1@163.com/

> diff --git a/net/sched/sch_fq.c b/net/sched/sch_fq.c
> index a282812c192ee..f30d56e7455a9 100644
> --- a/net/sched/sch_fq.c
> +++ b/net/sched/sch_fq.c

[ ... ]

> @@ -1122,41 +1124,75 @@ static int fq_change(struct Qdisc *sch, struct nlattr *opt,
>  	if (err < 0)
>  		return err;
>  
> -	sch_tree_lock(sch);
> -
>  	fq_log = q->fq_trees_log;
>  
> +	/* Validate every attribute before committing any of them. */
>  	if (tb[TCA_FQ_BUCKETS_LOG]) {
>  		u32 nval = nla_get_u32(tb[TCA_FQ_BUCKETS_LOG]);
>  
> -		if (nval >= 1 && nval <= ilog2(256*1024))
> -			fq_log = nval;
> -		else
> -			err = -EINVAL;
> +		if (nval < 1 || nval > ilog2(256 * 1024)) {
> +			NL_SET_ERR_MSG_MOD(extack, "BUCKETS_LOG outside [1..ilog2(256K)]");
> +			return -EINVAL;
> +		}
> +		fq_log = nval;
>  	}
> +	if (tb[TCA_FQ_RATE_ENABLE]) {
> +		u32 enable = nla_get_u32(tb[TCA_FQ_RATE_ENABLE]);
> +
> +		if (enable > 1) {
> +			NL_SET_ERR_MSG_MOD(extack, "RATE_ENABLE must be 0 or 1");
> +			return -EINVAL;
> +		}
> +	}

[Severity: Low]
This isn't a bug, but could the two new extack messages in fq_change()
identify the attribute that was rejected? Right now they are plain text
only. Neither uses NL_SET_BAD_ATTR() or NL_SET_ERR_MSG_ATTR(), so the ack
does not tell userspace which attribute failed.

Something like this would cost nothing:

	NL_SET_ERR_MSG_ATTR(extack, tb[TCA_FQ_BUCKETS_LOG], "...");

The range checks themselves are still open coded, and that part
predates this patch. fq_policy declares both attributes as unbounded
u32:

	[TCA_FQ_RATE_ENABLE]		= { .type = NLA_U32 },
	[TCA_FQ_BUCKETS_LOG]		= { .type = NLA_U32 },

Documentation/netlink/specs/tc.yaml also lists rate-enable and
buckets-log in fq-attrs as plain u32 with no checks. So the declared
contract is [0..U32_MAX], while fq_change() enforces [1..18] for
buckets-log and [0..1] for rate-enable.

Moving these limits into fq_policy with NLA_POLICY_RANGE() or
NLA_POLICY_MAX() would change the errno from -EINVAL to -ERANGE. It
would also keep the policy error message from reaching userspace,
because fq_change() passes a NULL extack to
nla_parse_nested_deprecated(). Keeping the open-coded checks in a
Fixes: tagged patch seems reasonable.

Would it still be worth attaching the attribute to the new messages?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v2.r0.20261215052557%40mojatatu.com
