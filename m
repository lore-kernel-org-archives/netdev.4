Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465922;
	b=5aU98ZbFwBfjphlDARSMCA97KiPiZd4Qa0paSogS007hcWqkXj3ndt4UzONmtBh6odd4
	 AVqlpcm+0XYEies/fF4ieLBqeNZMWEKIlNJ/m9u5+AIDCTy73B/yENVRQdvSdHZ04Sfek
	 bu2baEts3lAd75OZmpvKPLqywBYjKMgjHYsskOAEaBm+6jZ731Zj0W1J3I9l46rBJ0Gwy
	 kYK7qOGYNuoL9nFITBexa74KYbACvYfxMBiyxxURUu1RsIhHCjtwB1U2v/Zx8hcOECCU2
	 FkH/Eu6e/xc6p04KqHW3iuMwgJ4EC7j2ED2cFPTvMBVnc48fvarFY6RW/DnBXxfSlZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465922;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DPrIEa6Y+eZN14ZXSYsCawp+MgOf2of0bRvTrfEqwhw=;
	b=ZaCZmYj+AMl1Jq8U3JgSyhrLPKug9MBK6sySYrIijJhZ9RudBODbuhZtoI1f8NtREm9b
	 Vve4K1jYumrSJhpgPquSs1noigU6s1wG41I5XTNlkwWJgmdIr2OKtdfrJAF7CSm5Gq8Gd
	 qt+GsQL10ZPVgBwuw4K5i1zVc99tIfmNZ78E9GaeO4Wo9Npq+6WysDJwbvZeLp8Wg6cTy
	 OHSZLzvH909an/pAX7/i4Ut7+LCiOTnm3uAqYK6q0sky1WM0DN22r07ECaERsXgI85ZvQ
	 /enz7PUEoSdjTp52Ykh3KuIa935rpTqIxr2n/z6yTjuo+6+WwC9kpZBWHfWH39vQSSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mm+2oUcs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104B5606A327;
	Thu, 17 Dec 2026 00:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mm+2oUcs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55A551F00936;
	Thu, 17 Dec 2026 00:05:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465921;
	bh=DPrIEa6Y+eZN14ZXSYsCawp+MgOf2of0bRvTrfEqwhw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Mm+2oUcsO3oLCZAh9dTKD/L9CewG43bUxxnMIhY53sd0sbbQyF5r6uXnuPN0iwMgq
	 BrBo2Leq0SaGjq6FXny2GUMNjT3sO2kwqRzLDFz/SGT+eJIzXMDgvQkZpag4WKmICu
	 rs0gK6cA06/fhHJzea5kIyuMt0vkWN2TbVfnWswH4S3vnMZq9RHroSkKqRQvGNCv8Q
	 NwAP3dunijlR7kXgtqUkPp/sVd1//g8ISi8+qNySXWlItTYR61Q7duvlfrpxUg8cc7
	 0Z2WKqvsoiHnlWSqcFg4NjMXYICOZM0hJFXhr6Slgp1ZgC5tvFljH3JIfil6muOvxL
	 ynfFmX2UoJbrA==
Subject: Re: [PATCH net-next v21 08/15] net: homa: create homa_interest.h and
 homa_interest.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:20 +0000
Message-ID: <179746592091.3147.142171640660349673@kernel.org>
In-Reply-To: <20261215214635.67984-9-ouster@cs.stanford.edu>
References: <20261215214635.67984-9-ouster@cs.stanford.edu>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In homa_interest_wait() (net/homa/homa_interest.c), the spin at
  the end has no bound and never yields: `while…
- [High] net: homa: missing acquire barrier in homa_interest_wait()
  handoff loop
- [Medium] homa_interest_wait() turns every interrupted wait into a hard
  -EINTR (`if (ready == 0) result = -EINTR;`).
- [Low] struct homa_interest::blocked (net/homa/homa_interest.h) is
  written but never read.
- [Low] Some comments on homa_interest_wait() are stale or imprecise.
- [Low] Claimed refcount ambiguity: the @rpc doc says 'If non-NULL, a
  reference has been taken on the RPC', but homa_interest_init_private()…
- [Low] Claimed lifetime gap for private interests:
  homa_interest_notify_private() could write to or wake an interest…
- [Low] net: homa: interest->blocked set before wait check in
  homa_interest_wait()
- [Low] net: homa: unconditional schedule() in homa_interest_wait() reap
  loop

--

net: homa: create homa_interest.h and homa_interest.c

This commit adds struct homa_interest, which application threads use to
wait for incoming Homa messages. It also adds helpers to initialize
shared and private interests, to wait on an interest, and to hand a
ready RPC off to a waiting thread.

> diff --git a/net/homa/homa_interest.c b/net/homa/homa_interest.c
> new file mode 100644
> index 0000000000000..cebac4e854957
> --- /dev/null
> +++ b/net/homa/homa_interest.c
> @@ -0,0 +1,192 @@

[ ... ]

> +/**
> + * homa_interest_wait() - Wait for an interest to have an actionable RPC,
> + * or for an error to occur.
> + * @interest:     Interest to wait for; must previously have been initialized
> + *                and linked to a socket or RPC. On return, the interest
> + *                will have been unlinked if it is shared and its ready flag
> + *                is set; otherwise it may still be linked.
> + *
> + * Return: 0 for success (the ready flag is set in the interest), or -EINTR
> + * if the thread received an interrupt. When this function returns, the
> + * interest will no longer be linked to a socket (if it ever was).
> + */
> +int homa_interest_wait(struct homa_interest *interest)
> +{
> +	struct homa_sock *hsk = interest->hsk;
> +	int result = 0;
> +	int iteration;
> +	int wait_err;
> +
> +	interest->blocked = 0;
> +
> +	/* This loop iterates in order to poll and/or reap dead RPCS. */

[Severity: Low]
This isn't a bug, but some of the comments in homa_interest_wait() don't
match the code.

The loop comment mentions polling, but the loop doesn't poll. It only
repeats while homa_rpc_reap() returns nonzero.

The @interest description says a shared interest that isn't ready "may
still be linked". As far as I can tell, a shared interest is always
unlinked on return. homa_interest_notify_shared() calls list_del_init()
before setting HOMA_INTEREST_READY, and the check_err path always calls
list_del_init() under recv_lock.

The Return section also states the same post-condition again in
different words ("no longer be linked to a socket").

Could these comments be updated so the contract is stated once and
matches the code?

> +	for (iteration = 0; ; iteration++) {
> +		if (iteration != 0)
> +			/* Give NAPI/SoftIRQ tasks a chance to run. */
> +			schedule();
> +
> +		if (atomic_read_acquire(&interest->state) & HOMA_INTEREST_READY)
> +			goto done;
> +
> +		if (signal_pending(current)) {
> +			wait_err = -ERESTARTSYS;
> +			goto check_err;
> +		}

[Severity: Low]
net: homa: unconditional schedule() in homa_interest_wait() reap loop

Consequence and blast radius: Avoidable scheduler overhead (unconditional __schedule_loop(SM_NONE), runqueue lock acquisition, and task selection even when !need_resched()) on every batch of 5 dead RPCs or 30 frags reaped inside homa_interest_wait(). Actor, privilege, and threat-model boundary: Unprivileged userspace receiving on a Homa socket when dead RPCs accumulate; minor performance and API-usage defect with no crash or functional failure. Likelihood, preconditions, and confidence: High confidence; triggers whenever homa_rpc_reap(hsk) returns non-zero (more than BATCH_MAX_RPCS=5 RPCs or BATCH_MAX_FRAGS=30 frags queued on hsk->dead_rpcs), amortized across each reap batch.

1. In homa_interest_wait() (net/homa/homa_interest.c:88-106), whenever homa_rpc_reap(hsk) returns non-zero and the loop continues to iteration != 0, line 91 unconditionally calls schedule() while current is in TASK_RUNNING state.
2. Unlike cond_resched(), schedule() (kernel/sched/core.c:7510-7522) does not check should_resched(0) and unconditionally runs __schedule_loop(SM_NONE) even when no other task or ksoftirqd thread needs the CPU. Meanwhile, softirqs already get a chance to run on spin_unlock_bh() inside homa_rpc_reap(), and ksoftirqd sets TIF_NEED_RESCHED when runnable.
3. The sibling dead-RPC reaping loop in homa_sock_destroy() (net/homa/homa_sock.c:441-447) already uses cond_resched(), which avoids unnecessary runqueue lock acquisitions when !need_resched() while yielding promptly when a reschedule is actually needed.

[ ... ]

> +	interest->blocked = 1;

[Severity: Low]
net: homa: interest->blocked set before wait check in homa_interest_wait()

Consequence and blast radius: interest->blocked is misreported as 1 when HOMA_INTEREST_READY becomes true or a signal arrives during homa_rpc_reap(hsk) so wait_event_interruptible_exclusive() returns immediately without blocking; furthermore, inspecting the complete series at 30d783bb305850743675846e52c4d25bdbd7eef0 shows interest->blocked is a write-only field never read anywhere in net/homa/, so there is no current runtime impact beyond inaccurate state tracking and dead code. Actor, privilege, and threat-model boundary: Internal state tracking only; no security boundary impact. Likelihood, preconditions, and confidence: High confidence; confirmed directly in homa_interest.c and homa_interest.h.

1. struct homa_interest::blocked (net/homa/homa_interest.h:47-50) documents that zero means a handoff was received without the thread needing to block and nonzero means the thread blocked.
2. In homa_interest_wait() (net/homa/homa_interest.c:101-111), when homa_rpc_reap(hsk) returns 0, the loop breaks immediately without rechecking HOMA_INTEREST_READY or signal_pending(current), and line 108 unconditionally sets interest->blocked = 1 before calling wait_event_interruptible_exclusive().
3. If HOMA_INTEREST_READY became set during homa_rpc_reap(hsk) (or before wait_event_interruptible_exclusive() evaluates its condition), the macro returns 0 immediately without sleeping, leaving interest->blocked == 1 contrary to its documented contract. Since interest->blocked has no readers anywhere in net/homa/ at the end of the series, it can either be removed as dead code or only set when the thread actually has to wait.

[Severity: Low]
This isn't a bug, but is anything supposed to read interest->blocked?

homa_interest_init_shared(), homa_interest_init_private() and
homa_interest_wait() all write it. Nothing in net/homa/ reads it, even
at the end of the series.

Could the field, its stores and the @blocked kernel-doc in
homa_interest.h be removed?

> +	wait_err = wait_event_interruptible_exclusive(interest->wait_queue,
> +						      atomic_read_acquire(&interest->state) &
> +						      HOMA_INTEREST_READY);
> +
> +check_err:
> +	if (wait_err == -ERESTARTSYS) {
> +		int ready;
> +

[ ... ]

> +		homa_sock_recv_lock(hsk);
> +		list_del_init(&interest->links);
> +		ready = atomic_read_acquire(&interest->state) &
> +			HOMA_INTEREST_READY;
> +		homa_sock_recv_unlock(hsk);
> +		if (ready == 0)
> +			result = -EINTR;

[Severity: Medium]
Should this return -ERESTARTSYS instead of -EINTR?

Both paths into check_err produce -ERESTARTSYS: the signal_pending()
check in the reap loop and wait_event_interruptible_exclusive().
Converting that to -EINTR here means the syscall can't be restarted.

homa_wait_private() and homa_wait_shared() pass the value up unchanged,
and homa_recvmsg() returns it to userspace.

As a result, a blocking recvmsg() on a Homa socket fails with EINTR when
a signal with an SA_RESTART handler arrives.

signal_pending() and wait_event_interruptible() also return true when
only TIF_NOTIFY_SIGNAL is set, for example by io_uring task_work. In
that case recvmsg() can fail with EINTR even though no signal was
delivered.

Other sockets use sock_intr_errno(), which returns -ERESTARTSYS for
waits without a timeout. That lets the kernel restart or resume the
call transparently.

Since this behaviour becomes user-visible once merged, would it make
sense to do the same here?

> +	}
> +
> +done:
> +	/* Make sure that the handing off thread has completely finished
> +	 * accessing the interest, so that it's safe for our caller to
> +	 * reuse the interest's memory.
> +	 */
> +	while (atomic_read(&interest->state) & HOMA_INTEREST_HANDOFF_ACTIVE)
> +		cpu_relax();

[Severity: High]
net: homa: missing acquire barrier in homa_interest_wait() handoff loop

Consequence and blast radius: Broken release-acquire synchronization on weakly ordered architectures (ARM64, POWER, RISC-V), permitting speculative loads from reused stack memory of struct homa_interest after homa_wait_shared() returns or loops to race with concurrent writes to interest->wait_queue.lock inside wake_up() (data race, KCSAN violation, and corrupted stack reads). Actor, privilege, and threat-model boundary: Reachable on a hot receive path by an unprivileged local user calling recvmsg() on a Homa socket racing with incoming packets (SoftIRQ) or socket shutdown; rated High rather than Critical because the race requires a narrow reordering window on weakly ordered CPUs rather than producing a deterministic crash or exploit. Likelihood, preconditions, and confidence: High confidence; confirmed directly in the memory-ordering protocol of homa_interest.c and caller homa_wait_shared().

1. Both homa_interest_notify_shared() (net/homa/homa_interest.c:188-191) and homa_interest_notify_private() (lines 156-161) finish accessing interest->wait_queue inside wake_up(&interest->wait_queue) and then clear HOMA_INTEREST_HANDOFF_ACTIVE via atomic_set_release(&interest->state, HOMA_INTEREST_READY).
2. In homa_interest_wait(), wait_event_interruptible_exclusive() uses autoremove_wake_function(), which unlinks the wait entry via list_del_init_careful() before wake_up() releases interest->wait_queue.lock. The woken thread therefore bypasses interest->wait_queue.lock in finish_wait() (kernel/sched/wait.c:388) and relies solely on the HOMA_INTEREST_HANDOFF_ACTIVE check at net/homa/homa_interest.c:140-141 before returning to homa_wait_shared(), where the stack-allocated struct homa_interest is immediately popped or reinitialized without reacquiring hsk->recv_lock.
3. Although earlier reads at lines 93, 110, and 128 use atomic_read_acquire(&interest->state), line 140 uses plain relaxed atomic_read(&interest->state) with cpu_relax() (which is not a data memory barrier on ARM64). Under the Linux Kernel Memory Model, a relaxed atomic_read() does not synchronize-with atomic_set_release(), and a loop control dependency does not order subsequent reads from reused stack slots after wake_up()'s writes to interest->wait_queue.
4. Line 140 should use atomic_cond_read_acquire(&interest->state, !(VAL & HOMA_INTEREST_HANDOFF_ACTIVE)) (or atomic_read_acquire()) to properly pair with atomic_set_release().

[Severity: High]
Can this loop spin forever on PREEMPT_RT?

Only the thread doing the handoff clears HOMA_INTEREST_HANDOFF_ACTIVE.
homa_interest_notify_shared() and homa_interest_notify_private() both
do this:

	atomic_set_release(&interest->state,
			   HOMA_INTEREST_READY | HOMA_INTEREST_HANDOFF_ACTIVE);
	wake_up(&interest->wait_queue);
	atomic_set_release(&interest->state, HOMA_INTEREST_READY);

They do it while holding hsk->recv_lock or rpc->bucket->lock. Both
locks are taken with spin_lock_bh().

On PREEMPT_RT, spin_lock_bh() doesn't disable preemption, and
rt_spin_lock() disables migration.

Suppose the woken waiter has higher priority and is placed on the
notifier's CPU. An example is a SCHED_FIFO app thread pinned to the NIC
IRQ CPU:

notifier (softirq, threaded NAPI, or close())
homa_rpc_handoff() or homa_sock_shutdown()
  homa_interest_notify_shared()
    state = READY | HANDOFF_ACTIVE
    wake_up()
      try_to_wake_up()
        preempted by the higher priority waiter

waiter, same CPU
homa_interest_wait()
  sees READY, jumps to done:
  while (state & HANDOFF_ACTIVE)
      cpu_relax();

The notifier is migrate-disabled, so it can't run on another CPU to do
the second atomic_set_release().

If the notifier is an RT thread, such as a threaded IRQ at a lower FIFO
priority, RT throttling doesn't help and the livelock seems permanent.

While this goes on, the notifier still holds recv_lock or
bucket->lock. That blocks every other user of that socket or bucket.

If the notifier is SCHED_OTHER, the stall lasts until the fair server
or a tick lets it run.

On kernels without PREEMPT_RT, disabling BH prevents this preemption,
so the spin is bounded. Homa's Kconfig doesn't exclude PREEMPT_RT, and
this code is unchanged at the end of the series.

Could the notifier be made non-preemptible between the two stores?
Alternatively, could the spin be replaced with a sleeping handshake,
such as a reference or a completion?

> +	return result;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
