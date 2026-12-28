Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482089;
	b=MMEYghzxqQIZwPKWlS7ghjdhUKxYNIDk4KZW4jrSGS4QasyPCix2aFDI4hTrgkF3f+2d
	 izq/BbOS2IiYPkij0iW5XN8ba7WovxcUqOGRBwyQrMly3ucklGR1QEEctwr1awgg6iADw
	 6yj1iEQR1Q56uRS+AXpAWPX0Fw1nB0aN8Gbw6jBUQnXt/R1/s5C69+Y5k4LEMUkg2Ka+0
	 29qsdlsa/3CaqCPTNSspVAuwZiGzdY3SG97neuH4OeakoNFNrw1mR3zdRjzXUvBqVAVME
	 ksxqeV4GXyJQgOrNTXuXxfPXjWJP7Oy4HsiBMeL7SVPwgXpaMX+5pBW+NBAXJMNOzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482089;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5SmmmXEFNqMIhEH5vpZBmgvyZVq6jlcFxkZTF0hTBn0=;
	b=Ybs+PNMJfU54C+Sq0iLNlQw/gnZ7fnlVNGXdWUZc2Q6NziJImEe469VOM1AATYeAVcfv
	 JYdKcW7toJZDlo3c/HuF1B1jqMmtpxDUHAM5n7DDvd2NyWfuBGJP85YTO55l865py7yHJ
	 hhFUJzRgGWG/OvLZbPHFL1uMLVfa2980XaLpxZqTmBjUL4QGWDfwkt48LR89L5TnRv/4Q
	 8UaKXy6ygezTWqGGvA/PEhdwSP+jWrolQ15X8VFhAUjA7R3tplJRXJOpyGPr7fEU3M0/N
	 8Qj7mIkF7/aAiu8raoxnJKoYRkfYXXVI1hVigOfNhvmIh6IV+NNEhjLgj1Q5ugYX6uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6tiZys7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735C4606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 18:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6tiZys7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A2811F000D9;
	Mon, 28 Dec 2026 18:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482089;
	bh=5SmmmXEFNqMIhEH5vpZBmgvyZVq6jlcFxkZTF0hTBn0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S6tiZys77oO4unWt74oGvYlID+CaGhh9QAIGk0HDybXuEEgC5CEXO5uuwlspWFG7r
	 EieMtrGz7kgGvdoa5KtPt0o5dTIulz8h+OBt8BOFPZGhJg+QBfCQeefOXimJhpQ7OV
	 l9XCSMxZmzPGU7eO6Q+IoK34WzDd0zyg2vzmSQ2G60M2wX9W68Wwk4RhgVPdH6v3N3
	 YxmEc7JxQXGbVRVQZtBRaEosO+oV1cpnWxfaPUVBk06Lu4f4IJZ31i1UqUFEc6XLSk
	 aFPizE67+yATRWjyham/k0nPkCH0lEbEmLXhumLdrrHQFk3BWmtmBtWNxTCcc2tMZy
	 CIZLez+l19XLA==
Subject:
 Re: [PATCH net] net/sched: pie, fq_pie: stop the timer before the final reset
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mysuryan@cisco.com, vijaynsu@cisco.com,
 lesliemonis@gmail.com, tahiliani@nitk.edu.in, vsaicharan1998@gmail.com,
 mohitbhasi1998@gmail.com,
 syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 18:21:27 +0000
Message-ID: <179848208771.179043.10829927428406129110@kernel.org>
In-Reply-To: <20261224181829.1824527-1-omermetekaya0@gmail.com>
References: <20261224181829.1824527-1-omermetekaya0@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 · Medium: 0 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but sch_sfq
  has the same unlocked reset versus timer race, with worse consequences.
- [Low] This problem wasn't introduced by this patch, but the locking
  comment above qdisc_reset() (net/sched/sch_generic.c:1110) says `Under…

--

net/sched: pie, fq_pie: stop the timer before the final reset

This commit shuts down the pie and fq_pie adaptation timers at the start of
->reset() when the qdisc refcount is zero. The aim is to keep the timer from
running, and dividing by avg_dq_rate, while the final unlocked reset in
__qdisc_destroy() clears the same state.

Closes: https://syzkaller.appspot.com/bug?extid=35aa3f316d1a1d6b905e

> diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
> index 7b588ef6585c0..fcda33fb0044e 100644
> --- a/net/sched/sch_fq_pie.c
> +++ b/net/sched/sch_fq_pie.c
> @@ -545,6 +545,9 @@ static void fq_pie_reset(struct Qdisc *sch)
>  	struct fq_pie_sched_data *q = qdisc_priv(sch);
>  	u32 idx;
>  
> +	if (!refcount_read(&sch->refcnt))
> +		timer_shutdown_sync(&q->adapt_timer);
> +
>  	INIT_LIST_HEAD(&q->new_flows);
>  	INIT_LIST_HEAD(&q->old_flows);
>  	for (idx = 0; idx < q->flows_cnt; idx++) {
> diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
> index 4da93eb500901..d2eb85efa3ae5 100644
> --- a/net/sched/sch_pie.c
> +++ b/net/sched/sch_pie.c
> @@ -536,6 +536,9 @@ static void pie_reset(struct Qdisc *sch)
>  {
>  	struct pie_sched_data *q = qdisc_priv(sch);
>  
> +	if (!refcount_read(&sch->refcnt))
> +		timer_shutdown_sync(&q->adapt_timer);
> +

[Severity: High]
Does this guard in pie_reset(), and the same one in fq_pie_reset(), cover a
pie or fq_pie qdisc that is a child of a classful qdisc?

When the parent is destroyed, its ->reset() resets the children while the
parent still holds a reference to each of them. With a root prio:

__qdisc_destroy(prio)
   qdisc_reset(prio)                 <- no root lock held
      prio_reset()
         qdisc_reset(q->queues[prio])
            pie_reset()              <- child refcnt is still 1
   ops->destroy(prio)
      prio_destroy()
         qdisc_put(q->queues[prio])  <- child refcnt drops to 0 here

In the first pie_reset() call the refcount is non-zero, so
timer_shutdown_sync() is skipped and pie_vars_reset() runs with the timer
still armed. The shutdown only happens on the second reset, from the
qdisc_put() in prio_destroy().

pie_timer() takes qdisc_lock(qdisc_root_sleeping(sch)), which the destroy
path does not hold. Can avg_dq_rate then be cleared between the check and the
divide in pie_calculate_probability()?

net/sched/sch_pie.c:pie_calculate_probability() {
    ...
		if (vars->avg_dq_rate > 0)
			qdelay = (backlog << PIE_SCALE) / vars->avg_dq_rate;
    ...
}

These are plain reads, so nothing prevents the compiler from loading
avg_dq_rate twice.

The triggering case would be a root prio or tbf with a pie or fq_pie child
that has dq_rate_estimator enabled and a non-zero avg_dq_rate, followed by
"tc qdisc del dev X root" or a root replace.

qdisc_graft() calls dev_deactivate(dev, false) on that path, so no earlier
locked reset clears avg_dq_rate. Other parents that call qdisc_reset() on
their children include htb, hfsc, drr, qfq, ets, multiq, red, sfb, netem, cbs
and taprio.

Could the fix avoid depending on the child's own refcount?

An unconditional timer_shutdown_sync() in ->reset() would not work, because
dev_reset_queue() and the qdisc_purge_queue() callers invoke ->reset() under
the lock the timer takes.

Holding the lock used by the timer around the destroy-time qdisc_reset()
would cover the whole tree. It would deadlock with the timer_shutdown_sync()
added here, though, so it would have to replace this change rather than
extend it.

[Severity: Critical]
This is a pre-existing issue and was not introduced by this patch, but does
sfq_reset() in net/sched/sch_sfq.c have the same unlocked reset versus timer
race?

__qdisc_destroy() calls sfq_reset() without the root lock, and perturb_timer
is only stopped later in sfq_destroy():

net/sched/sch_sfq.c:sfq_reset() {
    ...
	while ((skb = sfq_dequeue(sch)) != NULL)
		rtnl_kfree_skbs(skb, skb);
}

If sfq_perturbation() fires during that loop, it calls sfq_rehash(), which
dequeues and requeues every skb on the same slot lists. The lock it takes is
not held by the destroy path.

Can this sequence corrupt the slot lists?

CPU0                                 CPU1
sfq_reset()
  sfq_dequeue()
    selects a slot from q->tail
                                     sfq_perturbation()
                                       sfq_rehash()
                                         empties that slot
    slot_dequeue_head(slot)
      returns slot->skblist_next,
      which now points to the slot
  rtnl_kfree_skbs(skb, skb)

slot_dequeue_head() has no empty-slot check, so the slot itself would be
queued for freeing as an skb. sfq_destroy() then frees q->slots before the
deferred free runs.

In another interleaving, both CPUs could dequeue the same skb, with CPU0
queueing it for freeing while CPU1 links it back into a slot.

The triggering case would be an sfq qdisc with a non-zero perturb period, no
filter attached and packets still queued, destroyed by deleting or replacing
the root qdisc.

Packets can still be queued at that point because qdisc_graft() calls
dev_deactivate(dev, false), which has skipped the queue reset since commit
47e8dbb6e763 ("net/sched: do not reset queues in graft operations").

Would a fix at the __qdisc_destroy() level cover sfq as well?

[Severity: Low]
This isn't a bug introduced by this patch, but should the locking comment
above qdisc_reset() in net/sched/sch_generic.c be updated?

/* Under qdisc_lock(qdisc) and BH! */

void qdisc_reset(struct Qdisc *qdisc)

__qdisc_destroy() calls qdisc_reset() without that lock, and the new
timer_shutdown_sync() calls in pie_reset() and fq_pie_reset() now depend on
the lock not being held when refcnt is 0.

If a future caller followed the comment and held the lock for a final reset,
could timer_shutdown_sync() wait for pie_timer() or fq_pie_timer() while that
handler waits for the same lock?

No caller in the current tree appears to do this. Could the comment describe
the unlocked destroy-time call?

>  	qdisc_reset_queue(sch);
>  	pie_vars_reset(&q->vars);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224181829.1824527-1-omermetekaya0%40gmail.com
