Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492224;
	b=gSnoFObQAytaxWmfhDp2fO3Ah/8uIWh56RAY4Li4Hq2M1TfILDMeDbERfoMukVqEHBJ7
	 j/b1n0qSd3j7ZBZEOTzhRGYvp9ICaIvGLUH00TAlylvRV5Erx70+6KKO6T9pgbKOrhNcc
	 P2JbxVzoHZ4lUGX6F5PYdxTvFe7RpfY5FSDX1OfOLJgA/3PMV5x19w4njcQvYNVAORWdp
	 zjgbr7N/taTbYW5WONn4JPFgmaCV2Z7ARP97YDYLt8t9RiOCDmFEV1mAfeUSFjJAhKMMf
	 Z+QNGpvvh7FnxdekfeRi6sW7wBJmi9flNiy2dCpoRBxhzoEgeovevLow21LQq6rN6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492224;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=24DI9fnVXLgX/E4gSfI7WyrbKsIewx4MPNXSsnH+orI=;
	b=gW1IKqjvgRfdFKdSWP7cpThU9iKwbCnAHUhzLrd/NksVlZG79X82Q7TeEYfgtFJ+n7KQ
	 jtYFRsBys3fhmnY8zz6qWZ3Ew/T3oGTR16SeDOS/wvyXy8QNoHjKfN5YC/HiHjxw/VdDO
	 KQDlC3ZYWOXxZeoRUI85KtjwVQnbYRrUr32frqsh1in66c/4axGq967kkCn3swfX6g+tB
	 OY0otPIIYCa81lVCwu8bYQrRCf9YN9o2bfNLbRqLe202RZT9Jq7WEn5P+xk+YMfZPTOl8
	 XkeejGPx5MAvvsuI4rvLitb2pU5w/GvRyZIiwjzuLSV8xAnTVqnt2q9IlThV0xIJ56w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/LOFoYO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB777606A68C
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 21:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/LOFoYO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6761F000D9;
	Mon, 28 Dec 2026 21:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492223;
	bh=24DI9fnVXLgX/E4gSfI7WyrbKsIewx4MPNXSsnH+orI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R/LOFoYOo8xdAsrDu4rG8DouX8G9gsU94cTv3cPbhgM5Z+2BM7w5R0Gtt4PS/vDF+
	 TOQJtHvlKLadILQ4Mbv6P1jZrtaPMT1PyMSIftZfw9O3l5vljRYzKqfiq4tUv7nZvC
	 nqM1CsBp9obhwnCUaYj4yf3Ctqo6sf47CJdsIqTtB2RmQyOVP2nayZ3L0rXWP9GUyY
	 MUxUjTAGEGPTxPRHt/CrlYRGm2etfmxuUnR7wqK5iVbUCG3fQWl+CusR8ZyLFqp0XV
	 wEb5ko1mlcq+SQLNNMGvSdkYaD4tqwjflpaIMCSbH6Uh3mCXAwj9gMiLOlN7TQnvYk
	 shVEECzPf/vLQ==
Subject: Re: [PATCH net v2 2/2] net/sched: fq_pie: stop the timer before the
 final reset
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mohitbhasi1998@gmail.com, vsaicharan1998@gmail.com,
 gautamramk@gmail.com, lesliemonis@gmail.com,
 syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com, tahiliani@nitk.edu.in,
 netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 21:10:22 +0000
Message-ID: <179849222233.2435140.13453493961110746866@kernel.org>
In-Reply-To: <20261224211010.1884104-2-omermetekaya0@gmail.com>
References: <20261224211010.1884104-2-omermetekaya0@gmail.com>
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

New issues:
- [High] The fix does not cover an fq_pie qdisc that is a child of a
  classful qdisc.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but sch_sfq
  has the same reset-before-timer-stop ordering, and there it can…
- [Low] This problem wasn't introduced by this patch, but the comment
  above qdisc_reset() (net/sched/sch_generic.c:1110) says it runs "Under…

--

net/sched: fq_pie: stop the timer before the final reset

This commit shuts down the fq_pie adaptation timer at the start of
fq_pie_reset() when the qdisc's last reference is gone. __qdisc_destroy()
calls ->reset() without the root lock, so the timer could otherwise run
during the reset and divide by avg_dq_rate while it is being cleared.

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

[Severity: High]
Does this check in fq_pie_reset() (net/sched/sch_fq_pie.c) cover an fq_pie
qdisc that is the child of a classful qdisc such as prio or tbf?

When the parent is destroyed, the child is reset while it still holds its
reference, which the parent only drops later in ->destroy():

__qdisc_destroy(parent)
    qdisc_reset(parent)                 <- root lock not held
        prio_reset()
            qdisc_reset(q->queues[prio])
                fq_pie_reset()          <- child refcnt is still 1
    ops->destroy(parent)
        prio_destroy()
            qdisc_put(q->queues[prio])  <- child refcnt drops to 0 here

In that case refcount_read(&sch->refcnt) returns 1, timer_shutdown_sync() is
skipped, and fq_pie_reset() goes on to call pie_vars_reset() on every flow
with adapt_timer still armed. tbf_reset() and tbf_destroy() follow the same
order.

fq_pie_timer() takes only the root qdisc lock, which this reset path does not
hold. With dq_rate_estimator enabled, can it still be here on another CPU
while avg_dq_rate is being cleared?

net/sched/sch_pie.c:pie_calculate_probability() {
    ...
		if (vars->avg_dq_rate > 0)
			qdelay = (backlog << PIE_SCALE) / vars->avg_dq_rate;
    ...
}

These are plain accesses, so if the compiler emits two loads, a clear between
them gives a zero divisor. That looks like the race described in the commit
message, reached by deleting or replacing a prio or tbf root that has fq_pie
grafted under it.

An earlier locked reset does not seem to hide this either, since qdisc_graft()
calls dev_deactivate(dev, false), which skips resetting the queues.

Would it be better to serialize the final reset in __qdisc_destroy() against
the timers, so that resets propagated from a dying parent are covered too,
rather than testing only the child's own refcount?

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but could
the comment above qdisc_reset() in net/sched/sch_generic.c be updated?

It currently says:

/* Under qdisc_lock(qdisc) and BH! */

while __qdisc_destroy() calls qdisc_reset() with no lock held.

fq_pie_reset() now depends on that exception. When refcnt is 0,
timer_shutdown_sync() waits for fq_pie_timer(), and that callback takes the
root qdisc lock:

	root_lock = qdisc_lock(qdisc_root_sleeping(sch));
	spin_lock(root_lock);

There is no deadlock in the current code. If __qdisc_destroy() were later
changed to follow the comment and hold that root lock, could the final reset
deadlock here?

Could the comment describe both contexts, locked for a live reset and unlocked
for the final reset with refcnt == 0?

>  	INIT_LIST_HEAD(&q->new_flows);
>  	INIT_LIST_HEAD(&q->old_flows);
>  	for (idx = 0; idx < q->flows_cnt; idx++) {

[Severity: Critical]
This isn't a bug introduced by this patch, but can the same ordering, an
unlocked reset before the timer is stopped, corrupt memory in
net/sched/sch_sfq.c?

perturb_timer is only stopped in sfq_destroy(), after __qdisc_destroy() has
already called sfq_reset() without the root lock. If an sfq qdisc with a
non-zero perturb period, no filter and packets still queued is deleted or
replaced, can this happen?

CPU1                                CPU2
__qdisc_destroy()                   sfq_perturbation()
  qdisc_reset()                       spin_lock(root_lock)
    sfq_reset()                       sfq_rehash()
                                        empties a slot, q->tail still set
      sfq_dequeue()
        a = q->tail->next
        picks the emptied slot
                                        q->tail = NULL

For an empty slot, slot_dequeue_head() returns the slot itself cast to an skb,
and sfq_reset() then passes that pointer to rtnl_kfree_skbs().

sfq_dec() also underflows the u16 qlen from 0 to 0xffff:

	d = q->slots[x].qlen;
	WRITE_ONCE(q->slots[x].qlen, d - 1);

and sfq_link() uses that value as an index:

	q->dep[qlen].next = x;

Since dep[] has only SFQ_MAX_DEPTH + 1 (128) entries, does this write to
q->dep[65535], well past the end of the array?

Packets can still be queued at this point because commit 47e8dbb6e763
("net/sched: do not reset queues in graft operations") made qdisc_graft() use
dev_deactivate(dev, false), so the queue is not drained under the lock first.

red_reset() in net/sched/sch_red.c and dualpi2_reset() in
net/sched/sch_dualpi2.c have the same ordering, with their timers stopped only
in ->destroy(). The effects there appear limited to inconsistent AQM state.

The two commits here fix only pie and fq_pie. Would a common fix in the
__qdisc_destroy() path cover all of these qdiscs?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224211010.1884104-1-omermetekaya0%40gmail.com
