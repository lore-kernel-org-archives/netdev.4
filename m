Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466851;
	b=O9hqwT3QxnwAZr4SCczbgHJrWYLKl/qk3SgPTgCq/OXoA/7V+u5dvBufA97W0nHHNVea
	 nqDHJ+xOIfN5fY2eh/0E/IBW5zFwTJLwFVKGpPtIn7eWsn1aGM3osRJ57DclYMpy/SYUB
	 HBa8KcByQoOjmfcCh6vOEJC/oACduMJKLXsT9lzPOPZZhFk7T8rncb30XTPbVYzxGk3Pm
	 4ZYaUkmgVvnVKvQQtVNgT1qzV28bb3Jnmsl/fFQqHU189wOwa7XdaNwhGli6Z+VVWKSk3
	 VsHEEnP16HGOcPKqFcFfUN1hL0Nc+X7USr9BL8yHPbPF+XMZvtf8sCJgqg4852nwLLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466851;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3YKFSmOCgTRqHIP16wymFO9PkD0IQJ91mjiauZD11i0=;
	b=IWDFHkZptYVALG63OPmKCy6Xmho2rXIPQwyDKe3rLntBvhDpqjwMtaOCHnUHLuFQ0/29
	 7WtW9Vnyiye4NX+qlPqLa9BfzjckoGubl6Au78DTS06dzvXRPIsKePghnt82Q/GLEV6Zd
	 OZcJulA7R75de56kTOP8/rsIOJWl0P1ox34XYBnR65OYO9R7y/lO/im/OkdJBLxcZpzqn
	 +BlpQPmjdxGo9jHOXgUqu3lpe8fsDvBqUvC5m1GUionTEPy3Y6IWCAxS++l1dBg/rh7hr
	 QV9e/nKsjxa0/GV0kcj46xJ+b8YTcRqlXU2BCoKTzgXwIaHTUSeRPE0O8+OVKE690tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfGhs2Iu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F28606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfGhs2Iu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB251F00936;
	Thu, 17 Dec 2026 00:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466851;
	bh=3YKFSmOCgTRqHIP16wymFO9PkD0IQJ91mjiauZD11i0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZfGhs2IuYFF08Ngh++XHgXqkmlnddmUQWIC37rr86ymUpaASWPrHJCNxCDKJvbZGv
	 IS3ashpc8fGod3p6NcscgTe/mpAn6uEHkD0jyqTCqtk/2H3CpGJ+kRi0i9sD2XWiYx
	 gnq0erykfq/csMSL2dc7G9ArbgH7a4iH6J8eBR5Rww0kesCwD7vrQMWi2svrIu827l
	 A+c0kyWQkAwQB8x8B0Z+3UwyWG6nD4J6ErYtIlFnSz4VotRMIcYJ5Y5q7ErQllVx5i
	 dLI1PKPQeY5DKgz4w0PuU4fyoH7SJ95xYBw+nYi4dhSR6k0GQKOMzxOe8Ot36ftlfR
	 3RUeSEwJ0OD0w==
Subject: Re: [PATCH net v5] tls: avoid blocking sends from workqueue context
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, vakul.garg@nxp.com,
 jiayuan.chen@linux.dev, syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com,
 ncardwell@google.com, kuniyu@google.com
Date: Thu, 17 Dec 2026 00:20:49 +0000
Message-ID: <179746684995.3147.14077172351338125517@kernel.org>
In-Reply-To: <20261214-tls-close-nowait-v5-1-9c5a2faf9652@certik.com>
References: <20261214-tls-close-nowait-v5-1-9c5a2faf9652@certik.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch makes the same delayed work item, ctx->tx_work, run on
  two different workqueues, which can lead to a use-after-free or NULL…
- [Medium] The new forced close-time send, tcp_sendmsg_locked_force()
  through __tcp_sendmsg_locked(force=true), skips the…
- [Low] In tls_sw_release_resources_tx() (net/tls/tls_sw.c:2351-2352),
  no_waiter is `current->flags & (PF_KTHREAD | PF_IO_WORKER |…
- [Low] Two pieces of text sit only below the first `---` separator, so
  git am will drop them: the note that the bug was found and the fix…
- [Low] tls: unreachable -EINTR/-ERESTARTSYS check under MSG_DONTWAIT in
  close flush

--

tls: avoid blocking sends from workqueue context

With this patch, tx_work_handler() always pushes TLS records with
MSG_DONTWAIT. When a nonblocking push gets -EAGAIN and the TCP queues are
empty, it rearms a retry one tick later. When close runs in a kthread, an
io_uring worker or an exiting task, it pushes pending records nonblocking
and then forces the rest into TCP through a new tcp_sendmsg_locked_force().
That function charges memory through sk_forced_mem_schedule().

Link: https://lore.kernel.org/netdev/20260227063231.168520-1-jiayuan.chen@linux.dev/

> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef..df4983311bc0c 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c

[ ... ]

> @@ -1043,6 +1041,13 @@ int tcp_wmem_schedule(struct sock *sk, int copy)
>  	return min(copy, sk->sk_forward_alloc);
>  }
>  
> +static int tcp_wmem_schedule_force(struct sock *sk, int copy, bool force)
> +{
> +	if (force)
> +		sk_forced_mem_schedule(sk, copy);
> +	return tcp_wmem_schedule(sk, copy);
> +}
> +

[ ... ]

> @@ -1253,12 +1259,13 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
>  
>  		trace_tcp_sendmsg_locked(sk, msg, skb, size_goal);
>  
> -		if (copy <= 0 || !tcp_skb_can_collapse_to(skb) ||
> +		if (copy <= 0 || (force && skb_zcopy_pure(skb)) ||
> +		    !tcp_skb_can_collapse_to(skb) ||
>  		    unlikely(skb_frags_readable(skb) != !binding)) {
>  			bool first_skb;
>  
>  new_segment:
> -			if (!sk_stream_memory_free(sk))
> +			if (!force && !sk_stream_memory_free(sk))
>  				goto wait_for_space;
>  
>  			if (unlikely(process_backlog >= 16)) {
> @@ -1268,7 +1275,7 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
>  			}
>  			first_skb = tcp_rtx_and_write_queues_empty(sk);
>  			skb = tcp_stream_alloc_skb(sk, sk->sk_allocation,
> -						   first_skb);
> +						   first_skb || force);
>  			if (!skb)
>  				goto wait_for_space;
>  

[Severity: Medium]

Is the forced charge here really bounded by the pending TLS data?

In force mode:

  - the sk_sndbuf check at new_segment is skipped
  - each new skb's truesize is force-charged through
    tcp_stream_alloc_skb()
  - each copied chunk is force-charged through tcp_wmem_schedule_force()

sk_forced_mem_schedule() charges the memcg with __GFP_NOFAIL and adds to
global TCP memory without checking any limit:

net/ipv4/tcp.c:sk_forced_mem_schedule() {
    ...
	if (mem_cgroup_sk_enabled(sk))
		mem_cgroup_sk_charge(sk, amt, gfp_memcg_charge() | __GFP_NOFAIL);
    ...
}

Each skb holds at most size_goal bytes. A peer that advertises a tiny MSS
or window can cut mss_now to a few dozen bytes (tcp_bound_to_half_wnd()).
The number of skbs, and with it the truesize charge, then grows as
pending bytes / size_goal. That can be many times the pending TLS data.

The commit message says:

    The extra forced charge
    is bounded by the pending TLS data and the skbs needed to hold it.

However, the peer controls how many skbs are needed.

An unprivileged user can reach this path through task exit, delayed_fput,
or SQPOLL/io-wq closes while the peer keeps its window closed. At close,
tcp_out_of_memory() compares only global memory and never looks at the
memcg:

net/ipv4/tcp.c:tcp_out_of_memory() {
	if (sk->sk_wmem_queued > SOCK_MIN_SNDBUF &&
	    sk_memory_allocated(sk) > sk_prot_mem_limits(sk, 2))
		return true;
	return false;
}

Can a container use this to push memory past memory.max? That memory
would stay charged to orphaned sockets for as long as TCP keeps them
alive.

[ ... ]

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 5f02d03a2d9c2..5fad077e8c1b3 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -476,6 +472,19 @@ int tls_tx_records(struct sock *sk, int flags)
>  	return rc;
>  }
>  
> +static void tls_sw_tx_records_retry(struct sock *sk,
> +				    struct tls_sw_context_tx *ctx,
> +				    int flags, int extra_flags)
> +{
> +	int ret = tls_tx_records(sk, flags, extra_flags, false);
> +
> +	if (ret != -EAGAIN || !tcp_rtx_and_write_queues_empty(sk))
> +		return;
> +
> +	set_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask);
> +	mod_delayed_work(system_wq, &ctx->tx_work.work, 1);

[Severity: High]

Should this use system_percpu_wq, like every other place that queues
ctx->tx_work?

tls_encrypt_done(), tls_sw_write_space() and the 10ms reschedule in
tx_work_handler() all call schedule_delayed_work(). That queues on
system_percpu_wq. In this tree, system_wq is a separate workqueue and is
marked deprecated:

kernel/workqueue.c:workqueue_init_early() {
    ...
	system_wq = alloc_workqueue("events", WQ_PERCPU | __WQ_DEPRECATED, 0);
	system_percpu_wq = alloc_workqueue("events", WQ_PERCPU, 0);
    ...
}

So the first retry will hit the pr_warn_once() about a deprecated
workqueue in __queue_work().

More importantly, the workqueue keeps work non-reentrant only within a
single workqueue:

kernel/workqueue.c:__queue_work() {
    ...
		if (worker && worker->current_pwq->wq == wq) {
			pwq = worker->current_pwq;
    ...
}

Can tx_work_handler() then run as two instances at the same time? For
example:

CPU1: instance B, queued on system_wq by tls_sw_tx_records_retry()
tx_work_handler()
    test_and_clear_bit(BIT_TX_SCHEDULED, ...)
    mutex_trylock(&tls_ctx->tx_lock)
    lock_sock(sk)          <- preempted, or waiting behind close

CPU2: ACK softirq or async crypto completion
tls_sw_write_space() / tls_encrypt_done()
    test_and_set_bit(BIT_TX_SCHEDULED, ...)  <- succeeds, B cleared it
    schedule_delayed_work()                  <- instance C, CPU2's pool

The work's last pool is now CPU2's pool. At close,
tls_sw_cancel_work_tx() calls disable_delayed_work_sync(), and
start_flush_work() waits only on that last pool:

kernel/workqueue.c:start_flush_work() {
    ...
	pool = get_work_pool(work);
    ...
}

So close does not wait for B. tls_sk_proto_close() then frees the sw tx
context with tls_sw_free_ctx_tx() and the tls_context with tls_ctx_free().
It does this without taking tx_lock.

If B is still waiting in lock_sock(), it calls tls_sw_tx_records_retry()
on the freed ctx, and tls_get_ctx(sk) in tls_tx_records() returns NULL.
If B is between release_sock() and mutex_unlock(), it unlocks a tx_lock
that has already been destroyed.

Before this patch every queuer used system_percpu_wq, so this case
could not happen. Would mod_delayed_work(system_percpu_wq, ...) here fix
both the reentrancy and the warning?

> +}
> +

[ ... ]

> @@ -2337,11 +2348,17 @@ void tls_sw_release_resources_tx(struct sock *sk)
>  	struct tls_context *tls_ctx = tls_get_ctx(sk);
>  	struct tls_sw_context_tx *ctx = tls_sw_ctx_tx(tls_ctx);
>  	struct tls_rec *rec, *tmp;
> +	bool no_waiter = current->flags &
> +		(PF_KTHREAD | PF_IO_WORKER | PF_POSTCOREDUMP | PF_EXITING);

[Severity: Low]

This mask does not check whether the task is actually exiting. Does that
make the change wider than the commit message describes?

The commit message gives this reason for PF_IO_WORKER:

    io_uring cancellation can drop it before PF_EXITING is set; its
    SQPOLL and io-wq threads have PF_IO_WORKER rather than PF_KTHREAD.

However, fput() from a task without PF_KTHREAD queues task_work on that
same task:

fs/file_table.c:fput() {
    ...
	if (likely(!in_interrupt() && !(task->flags & PF_KTHREAD))) {
    ...
}

So __fput() runs in the SQPOLL or io-wq thread for every IORING_OP_CLOSE
it performs, not only during exit. Every ordinary close of a kTLS socket
on an SQPOLL ring, or one punted to io-wq (for example with
IOSQE_ASYNC), now skips the SO_SNDTIMEO wait. It takes the MSG_DONTWAIT
push and then the tcp_sendmsg_locked_force() path. The same applies to
in-kernel kTLS users that release sockets from a kthread or kworker.

The same close issued inline from an ordinary task still blocks.

Could the changelog say that these contexts get the new close behaviour
for every close, not only during exit?

> +	int ret;
>  
>  	/* Wait for any pending async encryptions to complete */
>  	tls_encrypt_async_wait(ctx);
>  
> -	tls_tx_records(sk, -1);
> +	ret = tls_tx_records(sk, -1, no_waiter ? MSG_DONTWAIT : 0, false);
> +	if (no_waiter && (ret == -EAGAIN || ret == -EINTR ||
> +			  ret == -ERESTARTSYS))
> +		tls_tx_records(sk, -1, MSG_DONTWAIT, true);

[Severity: Low]
Can the -EINTR and -ERESTARTSYS cases here ever be hit?

When no_waiter is true, the first tls_tx_records() call always ORs
MSG_DONTWAIT into each record's tx_flags. tls_push_sg() passes that on
to tcp_sendmsg_locked(), where timeo becomes sock_sndtimeo(sk, true).
That is 0.

Both waits on that path check the timeout before they check for
signals:

  - sk_stream_wait_memory() takes the do_eagain exit on !*timeo_p
    before it tests signal_pending(current)
  - sk_stream_wait_connect() returns -EAGAIN on !*timeo_p before it
    calls sock_intr_errno()

The fastopen connect in tcp_sendmsg_fastopen() is not reachable
either. TLS is only installed on an established socket, and
tls_sw_sendmsg() rejects MSG_FASTOPEN, so rec->tx_flags cannot carry
it.

As far as I can see, the first call can only return -EAGAIN or a hard
error such as -EPIPE. tls_tx_records() already passes a hard error to
tls_err_abort().

If that is right, the two extra comparisons are left over from v4,
where a finite SO_SNDTIMEO could still wait and be interrupted. The
changelog also says the MSG_DONTWAIT push can stop with -EAGAIN,
-EINTR or -ERESTARTSYS. MSG_DONTWAIT no longer allows the last two.

Could the condition be reduced to ret == -EAGAIN, with the commit
message updated to match? Or is there a path into tcp_sendmsg_locked()
that still returns -EINTR here?

[ ... ]

>From the text below the --- line of the posting:

> A forced skb or page allocation failure can still leave accepted
> records outside TCP; no retry after close is implemented. Ordinary
> close errors outside the no-waiter contexts may also discard pending
> TLS records. An io_uring synchronous completion fput in an ordinary
> task can still wait in the TLS close flush, as any sleeping release
> can there; this patch does not change that path.
>
> This was found and the fix prepared with AI coding tools (OpenAI Codex
> agents, with review by Claude). I went over the analysis, the review
> and the patch before signing off.

[Severity: Low]

This isn't a bug, but the AI tool note and the list of remaining
limitations are below the --- separator. git am will drop them from the
committed changelog.

Documentation/process/generated-content.rst says "if a tool was used to
find a problem addressed by a change, that should be noted in the
changelog".

Could both paragraphs be moved above the --- line?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-tls-close-nowait-v5-1-9c5a2faf9652%40certik.com
