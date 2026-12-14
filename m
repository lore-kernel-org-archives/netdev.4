Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241337;
	b=ODGothSL94xG5VsP6zB6khNxalPQOrPNPO7XkXqRrXQwSjpozj6KhLfHZkLyGGaNEYOh
	 0wOiNPs50GsmpsVAYKgGaDPfMJESLb+2bgMjvGKJP1pTPswC/yN4QzmJuPaoNMemAXv0K
	 61UtiGuiY9VGx+yeDEMJHzAWxpQnwnSmwz3+iGUk7dDqwCx//OU2hXW6UM6dPftm994Am
	 Zrr8ot39dCXfCSGMbDGZDlbXn2wxnOpGPGiy8YaCpFTECY90prnpNj10u1SA3jT20E6Wd
	 X7r4kq91XxH945PCffmD2IE2yRz8VVFzJO8qUV0mk261Ot97Kch6OWEErJ9Zr3gpKlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241337;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CeOL+OKyc1zsasIiOpZpD0wKI8o3TfWz775xN+PoowQ=;
	b=TtjWjwEfdvucE4at4NGrM35RT05BrHluRcXdNteN2OhDL9C5uZFPv/kJ7fLp9Stf1oVT
	 ZPxODGtnBafVBfQ8k7eTk+sXVcTfthhNel/7/GyyYivRlEFER7hNOEBEqf8QvkjohSQ9l
	 /ZwWh8Kdug7+/oY3yJ+2th4Kawj8Lb0vzRjQPyQep+7cYDgBlK89fQhgmFgdewT9uaZUB
	 0gjlDWklEItz3+LqytHmJWc+VcCSpQLoiQUDLZc7GsYqrhAhrUYJFX2eFJF+CIeF3BymL
	 I5B2V9nk5Hd0MNcl3OqI153q5Urrbg2rVLmc4ROwXAPgXyNKLWkhoqwCJj8oeVu3Ldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xoyrm83D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CD3606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xoyrm83D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3D051F00936;
	Mon, 14 Dec 2026 09:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241337;
	bh=CeOL+OKyc1zsasIiOpZpD0wKI8o3TfWz775xN+PoowQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xoyrm83DZqXFW5aN2DxEBC9jMshvuU/SxpXbaR9hZAFBHn9NTgEFw+MR6SQUOA/HF
	 W9nYIu/8viwHFqRdmZOjN4mYZU8BPmp5c/dF6Z7pBurpue8wNxUe9MJE1pS1qyhzSj
	 2LxT254XetMHl3T+5Ko+oMREWFVP3aZW1fhxQPPXvXflT0WVr19wx+x8QqzNCdFVVF
	 wVgmJ5fVKORaipmxIbaCmfjnhfqy5ncuHPkrMejpy9gSYF0HXhHVZEgVMS+MgpUW03
	 lf20Udw1pgfAwAXaDNR99xm5G0wFbJTRRoYfnBQkcqIbJYu7nG3idVftUE/Aa9NWe1
	 LJFnZGUvARiBA==
Subject: Re: [PATCH net-next 7/8 repost1] net/sched: taprio: commit per-TC
 max-sdu and fp only with the schedule
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, fejes@inf.elte.hu,
 vladimir.oltean@nxp.com, shawnq1@163.com, victor@mojatatu.com
Date: Mon, 14 Dec 2026 09:42:16 +0000
Message-ID: <179724133635.3136.1704584153445259954@kernel.org>
In-Reply-To: <SER-FAOP.v1.r1.20261210035509-7@mojatatu.com>
References: <SER-FAOP.v1.r1.20261210035509-7@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In full-offload mode, taprio_change() programs the NIC with
  the new per-TC queueMaxSDU and frame-preemption settings before the…
- [Low] The comment above taprio_update_queue_max_sdu() in
  net/sched/sch_taprio.c (lines 294-297) still says the function takes…

--

net/sched: taprio: commit per-TC max-sdu and fp only with the schedule

Before this patch, taprio_parse_tc_entries() wrote the parsed per-TC
max-sdu and fp values into the qdisc before taprio_change() had finished
validating the request. With this patch the parser fills caller-owned
arrays, and the arrays are passed to taprio_update_queue_max_sdu() and
taprio_enable_offload(). The values are committed to q->max_sdu[] and
q->fp[] only after the start time has been validated.

Link: https://lore.kernel.org/netdev/20261022144820.66976-1-shawnq1@163.com/

> diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> index 5a1dca9d5e9de..da1558965ae1e 100644
> --- a/net/sched/sch_taprio.c
> +++ b/net/sched/sch_taprio.c
> @@ -297,7 +297,8 @@ static int duration_to_length(struct taprio_sched *q, u64 duration)
>   */
>  static void taprio_update_queue_max_sdu(struct taprio_sched *q,
>  					struct sched_gate_list *sched,
> -					struct qdisc_size_table *stab)
> +					struct qdisc_size_table *stab,
> +					const u32 *user_max_sdu)
>  {
>  	struct net_device *dev = qdisc_dev(q->root);
>  	int num_tc = netdev_get_num_tc(dev);
> @@ -307,7 +308,7 @@ static void taprio_update_queue_max_sdu(struct taprio_sched *q,
>  	int tc;
>  
>  	for (tc = 0; tc < num_tc; tc++) {
> -		max_sdu_from_user = q->max_sdu[tc] ?: U32_MAX;
> +		max_sdu_from_user = user_max_sdu[tc] ?: U32_MAX;

[Severity: Low]
This isn't a bug, but the comment above taprio_update_queue_max_sdu()
still describes the old input:

/* Sets sched->max_sdu[] and sched->max_frm_len[] to the minimum between the
 * q->max_sdu[] requested by the user and the max_sdu dynamically determined by
 * the maximum open gate durations at the given link speed.
 */

The function now reads user_max_sdu[], and taprio_change() passes an
uncommitted stack copy there. Should the comment be updated to name the
new parameter?

[ ... ]

> @@ -1983,6 +1975,7 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
>  			 struct netlink_ext_ack *extack)
>  {
>  	struct qdisc_size_table *stab = rtnl_dereference(sch->stab);
> +	u32 max_sdu[TC_QOPT_MAX_QUEUE], fp[TC_QOPT_MAX_QUEUE];
>  	struct nlattr *tb[TCA_TAPRIO_ATTR_MAX + 1] = { };
>  	struct sched_gate_list *oper, *admin, *new_admin;
>  	struct taprio_sched *q = qdisc_priv(sch);

[ ... ]

> @@ -2088,10 +2086,10 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
>  	if (err < 0)
>  		goto free_sched;
>  
> -	taprio_update_queue_max_sdu(q, new_admin, stab);
> +	taprio_update_queue_max_sdu(q, new_admin, stab, max_sdu);
>  
>  	if (FULL_OFFLOAD_IS_ENABLED(q->flags))
> -		err = taprio_enable_offload(dev, q, new_admin, extack);
> +		err = taprio_enable_offload(dev, q, new_admin, max_sdu, fp, extack);
>  	else
>  		err = taprio_disable_offload(dev, q, extack);
>  	if (err)
> @@ -2127,6 +2125,11 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
>  	if (err)
>  		goto unlock;
>  
> +	for (i = 0; i < TC_QOPT_MAX_QUEUE; i++) {
> +		WRITE_ONCE(q->max_sdu[i], max_sdu[i]);
> +		WRITE_ONCE(q->fp[i], fp[i]);
> +	}
> +

[Severity: Medium]
In full-offload mode, can this leave q->fp[] and q->max_sdu[] out of sync
with what the device was just programmed with?

taprio_enable_offload() sends the local fp[] and max_sdu[] to the driver
through ndo_setup_tc(TC_SETUP_QDISC_TAPRIO), as
offload->mqprio.preemptible_tcs and offload->max_sdu[]. After that, the
checks below can still jump to unlock and skip this commit loop:

	if (tb[TCA_TAPRIO_ATTR_TXTIME_DELAY]) {
		if (!TXTIME_ASSIST_IS_ENABLED(q->flags)) {
			...
			err = -EINVAL;
			goto unlock;
		}
	...
	err = taprio_get_start_time(sch, new_admin, &start);
	if (err < 0) {
		...
		goto unlock;
	}

The txtime-delay check fails every time on a full-offload qdisc, because
full offload and txtime-assist are mutually exclusive. So a change on a
full-offload qdisc that carries TCA_TAPRIO_ATTR_TXTIME_DELAY along with
new TC entries reprograms the device and then returns -EINVAL. When that
happens, the hardware has the new preemptible TC mask and per-queue
max-sdu, while q->fp[] and q->max_sdu[] keep the old values.

taprio_dump_tc_entries() reports READ_ONCE(q->fp[tc]). User space would
then see a TC as express while the MAC is preempting it.

Before this patch, q->fp[] and q->max_sdu[] were written in
taprio_parse_tc_entries(), before the offload. In this failure case they
therefore matched the device.

The commit message says:

  "In full-offload mode the device is still programmed before the
  last two checks, so a rejection from either of them leaves the device
  running the new schedule; that rollback is tracked separately."

The missing hardware rollback is not new. The software and hardware split
of fp/max_sdu does come from moving the commit point, though.

Could the txtime-delay check move ahead of taprio_enable_offload(), since
it only validates configuration? Alternatively, could fp/max_sdu be
committed right after a successful offload?

>  	setup_txtime(q, new_admin, start);
>  
>  	if (TXTIME_ASSIST_IS_ENABLED(q->flags)) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v1.r1.20261210035509%40mojatatu.com
