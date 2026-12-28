Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492222;
	b=EgNjs+zxf9icoRvJ2MeUD6Hn20zmY8yGV0iDdD5oSzbNPWjqMBwjyMFE/Oo855CYv1up
	 M3qV+lDOBW8WPXbJVDlJutfNeNwoHvCLZJkjMgAUX7SSBh6J9x+9nH3c5SKEE3ZB+mdhd
	 qzwIItMGG/0UkqmzxnvDNMajoHDJGU/aTlD2cJ/rjRNqghIRsK96XrdA77z6kYJetS6CK
	 OX/r+SrKJpRGJNZ7Vl4ngyNmuHa/poXM8HIgcGiOCiqDljuaGSDeaSXegZ0Uwoo718xD0
	 2jxJsP0k77fIuQ2sYhXTqlCAOW/ZtbtHTCwYdpXpTvXkF2EFp9JarqOdWuf9Ma/+/WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492222;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xUjW/oEiL02SJfQVS0IwBZJE8abWx7fJMvTmVOyaLeo=;
	b=H9knsEvC15IfIb6WqsBEMS23WMf80f3QTYLwOhxFgH7uh4ez8si4gG0TeBzue4FXGUl0
	 IN0Y5J9XbJoMzyQMr/W9l9Ug9DTD45wsqEhmhgJpv8qaZELecusUmNlLpcIJZ41y/oKRm
	 oqvfMcSq1CYyLwzgz6mSguhMMUvMa4kqgos5UBbx/bLOBxT8bPpoyD5oMQFRsG3a2hPiH
	 OegVMe9REpA0HDUma+cPGy/TmFSDWR9Ia4ejE6ZrLns+vRhrnqhw1vBv/cR4apSEiP8hb
	 19UFF1qIT7uF1PVnH8XqXYsmZd50uH0l+DoB2FoDlPGpoJ2+yEFmYP5MeFR6/3DJpyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cb5RF5g/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E90A606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cb5RF5g/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 611691F000D9;
	Mon, 28 Dec 2026 21:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492222;
	bh=xUjW/oEiL02SJfQVS0IwBZJE8abWx7fJMvTmVOyaLeo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cb5RF5g/R6XBKLdXH2WbMrL72MHWs0/4wthq3dnMSEAhygsh59u7gmwjnyeXVKvp+
	 Rxi3J8jw6x0MbcWSpxFZTdcf6uSYZGUdl7hO/TA/mK8jAJ8cPQkAzOnS6BYqK2qvHr
	 yGHKIx7iKlt+jzmjDsI/96VVFZ1bUpwvgJtKYDCGFxYqpzBdv72XcbHZlLqe33q/4H
	 zRgQTsUu11J1/Ychgb/ruBdoSJK45xeQU1oRJUYbcn99Jz91gZ+Qgw098Wt4PmNC2P
	 Aat2EetkE1GT5gbJXXB+7IzW6nt18RYAOYoW/qJhrCEbEnhpGoyUM89cUnQDhBzP3T
	 AnP4mubqNPRDg==
Subject:
 Re: [PATCH net v2 1/2] net/sched: pie: stop the timer before the final reset
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mohitbhasi1998@gmail.com, vsaicharan1998@gmail.com,
 gautamramk@gmail.com, lesliemonis@gmail.com,
 syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com, tahiliani@nitk.edu.in,
 netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 21:10:20 +0000
Message-ID: <179849222086.2435140.3288872831413578918@kernel.org>
In-Reply-To: <20261224211010.1884104-1-omermetekaya0@gmail.com>
References: <20261224211010.1884104-1-omermetekaya0@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The race this patch claims to close stays reachable when the PIE
  qdisc is a child of a classful qdisc.
- [Low] The comment above qdisc_reset() (net/sched/sch_generic.c:1110)
  says "Under qdisc_lock(qdisc) and BH!", but the new code in…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the same
  defect (an unlocked final ->reset() with the qdisc's timer only…

--

net/sched: pie: stop the timer before the final reset

This commit shuts down the PIE adaptation timer at the start of pie_reset()
when the qdisc's last reference is gone. __qdisc_destroy() calls ->reset()
without the root lock, so the timer could otherwise run while avg_dq_rate and
the other PIE variables are being cleared.

> diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
> index 4da93eb500901..d2eb85efa3ae5 100644
> --- a/net/sched/sch_pie.c
> +++ b/net/sched/sch_pie.c
> @@ -536,6 +536,9 @@ static void pie_reset(struct Qdisc *sch)
>  {
>  	struct pie_sched_data *q = qdisc_priv(sch);
>  
> +	if (!refcount_read(&sch->refcnt))

[Severity: High]
Is this condition ever true when PIE is a child of a classful qdisc that is
being destroyed?

The check in pie_reset() looks only at the PIE qdisc's own refcount. When a
parent such as prio, tbf or htb (without offload) goes away, the parent resets
the child while still holding a reference to it:

__qdisc_destroy(parent)
  qdisc_reset(parent)                 <- root lock not held
    prio_reset()
      qdisc_reset(q->queues[prio])
        pie_reset()                   <- child refcnt is still non-zero
  ops->destroy(parent)
    prio_destroy()
      qdisc_put(q->queues[prio])      <- child refcnt reaches 0 here

In that case timer_shutdown_sync() is skipped and pie_vars_reset() clears the
variables while pie_timer() may be running. pie_timer() holds only
qdisc_lock(qdisc_root_sleeping(sch)), which the destroy-time reset does not
take.

Can this still hit the divide described in the commit message?

net/sched/sch_pie.c:pie_calculate_probability() {
    ...
		if (vars->avg_dq_rate > 0)
			qdelay = (backlog << PIE_SCALE) / vars->avg_dq_rate;
    ...
}

These are plain accesses, so if the compiler emits two loads, avg_dq_rate can
become zero between the check and the divide.

A possible trigger is a root prio or tbf qdisc with a PIE child, using
TCA_PIE_DQ_RATE_ESTIMATOR=1 and a short TCA_PIE_TUPDATE, with enough traffic
to make avg_dq_rate non-zero, followed by deleting or replacing the root
qdisc. qdisc_graft() calls dev_deactivate(dev, false) on that path, which
skips the locked reset, so avg_dq_rate can still be non-zero when the unlocked
reset runs.

Would it work to stop the timers in the whole hierarchy before the parent's
reset recurses, or to serialize the destroy-time reset with the lock that
pie_timer() takes? After dev_graft_qdisc() that lock belongs to the newly
grafted root, not the dying one.

Reading avg_dq_rate once into a local would avoid the divide by zero, but not
the other unsynchronized accesses to pie_vars.

The later patch in this series, "net/sched: fq_pie: stop the timer before the
final reset", uses the same refcnt check and appears to have the same gap.

> +		timer_shutdown_sync(&q->adapt_timer);

[Severity: Low]
This isn't a bug today, but should the locking comment above qdisc_reset() in
net/sched/sch_generic.c be updated along with this call?

/* Under qdisc_lock(qdisc) and BH! */

void qdisc_reset(struct Qdisc *qdisc)

timer_shutdown_sync() waits for a running pie_timer(), and pie_timer() spins
on the root lock:

	root_lock = qdisc_lock(qdisc_root_sleeping(sch));
	spin_lock(root_lock);

If a caller held that lock while resetting a PIE qdisc with refcnt 0, and the
callback was already running, wouldn't the two deadlock?

No current caller does this, because the refcnt 0 case comes from
__qdisc_destroy(), which does not take the lock. The comment was already
inaccurate for that path, but pie_reset() now depends on the exception.

Could the comment say that the final reset, with refcnt 0, runs without the
root lock, and that ->reset() may synchronously stop timers in that case?

> +
>  	qdisc_reset_queue(sch);

[Severity: Critical]
This is a pre-existing issue and was not introduced by this patch, but does
sfq_reset() in net/sched/sch_sfq.c have the same problem with a more serious
result?

On final teardown sfq_reset() drains the slots without the root lock:

	while ((skb = sfq_dequeue(sch)) != NULL)
		rtnl_kfree_skbs(skb, skb);

perturb_timer is only stopped later, in sfq_destroy(). If it expires during
the drain, no filters are attached and q->tail is still set,
sfq_perturbation() calls sfq_rehash() on the same slots, under a lock the
reset path does not hold.

Can this sequence corrupt memory?

CPU1
sfq_reset()
  sfq_dequeue()
    a = q->tail->next;
    slot = &q->slots[a];

CPU2
sfq_perturbation()
  sfq_rehash()
    empties the slot, so slot->skblist_next points at the slot itself

CPU1
    skb = slot_dequeue_head(slot);    <- returns the slot cast to an skb
  rtnl_kfree_skbs(skb, skb);          <- queues it for a deferred free

sfq_destroy() then frees q->slots before the deferred list is processed, so
the later free would touch freed memory and free something that is not an skb.

This needs an SFQ qdisc with a non-zero perturb period and packets still
queued when the root qdisc is deleted or replaced.

Some other qdiscs follow the same pattern:

- fq_pie: fq_pie_reset() is changed by the later patch in this series, with
  the same gap for classful parents.

- red: red_reset() races with red_adaptative_timer(), but the timer only reads
  the averages and adjusts max_P on a dying qdisc.

- dualpi2: dualpi2_reset() races with dualpi2_timer(), but the timer only
  reads timestamps and updates probability state on a dying qdisc.

The red and dualpi2 races look harmless in practice.

Would stopping the timers once in the core destroy path, before
__qdisc_destroy() calls qdisc_reset(), cover all of these?

>  	pie_vars_reset(&q->vars);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224211010.1884104-1-omermetekaya0%40gmail.com
