Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243249;
	b=JAvGhT54vZ0LNGwrOgIBNXnegtHg89A8TL17JkYLd8wgL3+/4qgsCw4F2QADctzRX3Mm
	 h2vGQ8lmfZnfGXfVZbeJGPK0M56rqsiif1YWTtfKMp8sLL8m0ocMv2b+j+ataHmhuwopo
	 fd1nds7xM+MWnMB7+VMGOBBfZjM3nyq9oMYzKe6M+ZUNgAtchgAUseUvawPIxF1wUY5Qa
	 M/ut9gy/ogV11PsukJ1PKtit+3KGfKhBBD4q6YxqAODnos5RHNfnBpvx6NSPEEOk+zn0E
	 BxgtcXZX+lhA8BNzYQUvcIUEhMjMsBOyfEGLj2IeLyBr0qjCEHtsmj8b+rQKFHowLmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243249;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DZN+iwVhbD2r4AxDseaDwDUnIdVN3OlYc9lU2xUAdX0=;
	b=JpVPYDl6oyTjNal1R+LMlVHqhF0IMgAf6yT+zbBdRv7i1gj0ftZQQTqs9mkFFtw0hWgY
	 sOKKS0MfUzrDhD9YcU44bE5hqvmpA1uXnCZMXXah7CjWxE263Ru0bSaB0hkQnwM4QmugR
	 kGPmZ2subtw3AQryJJcKjmrmAleVzqiI0Q/rvcdZVj02K3ddCuixCHsWo49vYdGo7Z4H8
	 x9eIyOmQPGx7bCRyk6MgSQior3yJM8XRXe9h1M1qJJb7dpNSNZtHW+Kj8qZKwnUqT8Qbt
	 ltMO7GqLoSgBKabKjga9pvBJ0kDeFpJQa+R9xOS7zPWusnDDERGQnxsumJoxyaD/nJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7llCxsr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A25606A32F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7llCxsr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D03861F01565;
	Mon, 14 Dec 2026 10:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243249;
	bh=DZN+iwVhbD2r4AxDseaDwDUnIdVN3OlYc9lU2xUAdX0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=V7llCxsr3pedMYKKOl5Ircdb7YlfLMPMAOa1EL8rn6FA8lhXM8/GwdXSnC3joJruk
	 gDWXO9lZ0fMSSlEUDndQ/yFEVoUNKP5cxNu/kqtzd1fjeo0BNR45Ymp+X2oOh7wrDx
	 YYwxLH9BUyx/pQHNxHc8tzY1Clv8i/J9Qa97ahHZPA1RaFd7TynpOUeF87S8GwbQQ6
	 7YHZLtFtSb1I1ly60LrbSgnI7lUHLOeeBskgf2+bPhNaBUiDRJqB5UwgLNXA8CtlgW
	 jUyCi1cr4RcUGiCjZO3w7lD+Xb2/P8m2Y1mCru6fA/o5WDOztPNpPqfZdYiTEGCsS9
	 yu7461/KXvGiw==
Subject: Re: [PATCH net v4] tls: avoid blocking sends from workqueue context
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, vakul.garg@nxp.com,
 jiayuan.chen@linux.dev, syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com,
 security@kernel.org, ncardwell@google.com, kuniyu@google.com
Date: Mon, 14 Dec 2026 10:14:08 +0000
Message-ID: <179724324837.3136.4812108476157352183@kernel.org>
In-Reply-To: <20261210-tls-close-flush-v4-1-839fc34b4bda@certik.com>
References: <20261210-tls-close-flush-v4-1-839fc34b4bda@certik.com>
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

Critical: 0 · High: 3 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The worker and exit/kthread close paths are made non-blocking
  only when sk_sndtimeo is exactly MAX_SCHEDULE_TIMEOUT.
- [High] tls: exiting check in tls_sw_release_resources_tx() misses
  io_uring workers
- [High] tls: TOCTOU race on sk_sndtimeo lets tx_work_handler() sleep
  forever
- [Medium] In tx_work_handler() (infinite timeout, the default) and in
  tls_sw_release_resources_tx() (both the exiting non-blocking flush and…
- [Low] The comment above sk_forced_mem_schedule() in net/ipv4/tcp.c
  still limits forced charging to FIN packets and, in general, to "one…

--

tls: avoid blocking sends from workqueue context

When the socket send timeout is infinite, this patch makes
tx_work_handler() push TLS records with MSG_DONTWAIT. If the push gets
-EAGAIN with empty TCP queues, the work is requeued one tick later. On
close from an exiting task or a kthread, pending records are first
flushed without waiting, then handed to TCP through a new
tcp_sendmsg_locked_force() that force-charges socket memory.

Link: https://lore.kernel.org/netdev/20260227063231.168520-1-jiayuan.chen@linux.dev/

> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef..30539ec248306 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c

[ ... ]

> @@ -1253,12 +1261,13 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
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
> @@ -1268,7 +1277,7 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
>  			}
>  			first_skb = tcp_rtx_and_write_queues_empty(sk);
>  			skb = tcp_stream_alloc_skb(sk, sk->sk_allocation,
> -						   first_skb);
> +						   first_skb || force);
>  			if (!skb)
>  				goto wait_for_space;
>  

[Severity: Low]

This isn't a bug, but the comment above sk_forced_mem_schedule() still
describes a narrower contract than the one this new caller relies on:

net/ipv4/tcp.c:
/* We allow to exceed memory limits for FIN packets to expedite
 * connection tear down and (memory) recovery.
 ...
 * In general, we want to allow one skb per socket to avoid hangs
 * with edge trigger epoll()
 */

With force set, __tcp_sendmsg_locked() skips the sk_stream_memory_free()
gate. It force-charges every new skb here and every payload chunk through
tcp_wmem_schedule_force(). It also starts a new skb whenever the tail is
pure zero-copy. As the commit message says, the forced overcharge grows
with the pending TLS tx_list.

Could that comment be updated to cover the tcp_sendmsg_locked_force()
case?

[ ... ]

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 5f02d03a2d9c2..b8579dc321fe1 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -2337,11 +2337,20 @@ void tls_sw_release_resources_tx(struct sock *sk)
>  	struct tls_context *tls_ctx = tls_get_ctx(sk);
>  	struct tls_sw_context_tx *ctx = tls_sw_ctx_tx(tls_ctx);
>  	struct tls_rec *rec, *tmp;
> +	bool exiting = current->flags &
> +		(PF_KTHREAD | PF_POSTCOREDUMP | PF_EXITING);
> +	int ret;
>  
>  	/* Wait for any pending async encryptions to complete */
>  	tls_encrypt_async_wait(ctx);
>  
> -	tls_tx_records(sk, -1);
> +	if (exiting && sock_sndtimeo(sk, false) == MAX_SCHEDULE_TIMEOUT)
> +		ret = tls_tx_records(sk, MSG_DONTWAIT, false);
> +	else
> +		ret = tls_tx_records(sk, -1, false);
> +	if (exiting && (ret == -EAGAIN || ret == -EINTR ||
> +			ret == -ERESTARTSYS))
> +		tls_tx_records(sk, MSG_DONTWAIT, true);

[Severity: High]
Does this exiting test cover io_uring's own threads? io_sq_thread and
the io-wq workers are created by create_io_thread(), so copy_process()
clears PF_KTHREAD and sets PF_USER_WORKER | PF_IO_WORKER instead.
Because PF_KTHREAD is clear, __fput_deferred() queues ____fput() on
the worker's own task_work rather than on delayed_fput.

io_sq_thread() runs that task_work at the end of its loop. It still
holds sqd->lock at that point and has not yet called do_exit():

io_uring/sqpoll.c:io_sq_thread() {
    ...
	io_uring_cancel_generic(true, sqd);
    ...
	io_run_task_work();
	mutex_unlock(&sqd->lock);
    ...
	do_exit(0);
}

Here none of PF_KTHREAD, PF_POSTCOREDUMP or PF_EXITING is set. If the
thread is stopping on SIGKILL, get_signal() has already dequeued it,
so signal_pending() can also be false.

Suppose that ____fput() drops the last reference to a kTLS socket that
has an infinite timeout, and the peer window is closed. Then exiting
is false here, and tls_tx_records(sk, -1, false) sleeps in
sk_stream_wait_memory(). io_sq_thread_stop() only calls
wake_up_process(), and that does not make sk_stream_wait_memory()
return. Every later io_sq_thread_park(), io_sq_thread_stop() or
io_sq_thread_finish() then blocks uninterruptibly in
mutex_lock(&sqd->lock), including ring teardown. The same ____fput()
can also run from the main io_sq_thread() loop or from an io-wq
worker, and that thread hangs the same way.

Should the mask also include PF_IO_WORKER (or PF_USER_WORKER)? Or is
there a better test for a context where no user task is waiting in
close()?

Separately, an ordinary close() still only gets the forced handoff
when exiting is set. tls_tx_records(sk, -1, false) can stop there
with -EINTR or -ERESTARTSYS. It can also return -EAGAIN when a record
was saved with MSG_DONTWAIT. In those cases the loops below free
encrypted records that sendmsg() already reported as sent, right
before tcp_close() sends the FIN. That predates this patch, but is it
meant to stay that way for the non-exiting case?

[Severity: Medium]

Does passing bare MSG_DONTWAIT here drop the per-record flags? In
tls_tx_records(), any flags value other than -1 replaces rec->tx_flags.
That covers the partially sent head record and every ready record:

net/tls/tls_sw.c:tls_tx_records() {
    ...
		if (flags == -1)
			tx_flags = rec->tx_flags;
		else
			tx_flags = flags;
    ...
}

tls_push_record() saves the user's msg_flags in rec->tx_flags, and
tls_sw_sendmsg() accepts MSG_MORE, MSG_EOR and MSG_NOSIGNAL. Records
flushed by either call here would lose all three:

- MSG_EOR: TCP_SKB_CB(skb)->eor is not set, so later data can be
  collapsed into the skb.
- MSG_MORE: the corking hint is dropped.
- MSG_NOSIGNAL: on -EPIPE, sk_stream_error() may send SIGPIPE to
  current.

The worker below has the same problem. With the default infinite timeout
it now calls tls_tx_records(sk, MSG_DONTWAIT, false) instead of passing
-1, which kept rec->tx_flags.

tls_device_write_space() does its background push with MSG_NOSIGNAL
alongside MSG_DONTWAIT. Would OR-ing MSG_DONTWAIT into rec->tx_flags
inside tls_tx_records() avoid blocking and still keep these flags?

[ ... ]

> @@ -2441,10 +2450,20 @@ static void tx_work_handler(struct work_struct *work)
>  		return;
>  
>  	if (mutex_trylock(&tls_ctx->tx_lock)) {
> +		bool retry;
> +		int flags = -1;
> +		int ret;
> +
>  		lock_sock(sk);
> -		tls_tx_records(sk, -1);
> +		if (sock_sndtimeo(sk, false) == MAX_SCHEDULE_TIMEOUT)
> +			flags = MSG_DONTWAIT;
> +		ret = tls_tx_records(sk, flags, false);

[Severity: High]
There is also a race on sk->sk_sndtimeo here. sk_setsockopt() handles
SO_SNDTIMEO_OLD and SO_SNDTIMEO_NEW before it takes
sockopt_lock_sock(), and sock_set_timeout() stores the value with
WRITE_ONCE(). Holding tls_ctx->tx_lock and lock_sock() in the worker
does not stop another thread from changing it.

This check reads the timeout once. Every tcp_sendmsg_locked() call
made through tls_push_sg() then reads it again:

net/ipv4/tcp.c:__tcp_sendmsg_locked() {
    ...
	timeo = sock_sndtimeo(sk, flags & MSG_DONTWAIT);
    ...
}

A second thread can first set a short finite SO_SNDTIMEO. Then flags
stays -1 here, and the records go out with their saved blocking
tx_flags. The thread can then set the timeout back to zero, which
means infinite. If that lands before tcp_sendmsg_locked() reads the
value, the worker gets timeo == MAX_SCHEDULE_TIMEOUT without
MSG_DONTWAIT. Any chunk or record in the same tls_tx_records() pass
can hit this. With the peer window closed, the worker sleeps in
sk_stream_wait_memory() while holding tx_lock. A later close() then
waits uninterruptibly in disable_delayed_work_sync(), called from
tls_sw_cancel_work_tx().

The user controls both threads and can keep toggling across many
chunks and records, so the race does not look hard to win. This is
separate from the large finite timeout question. Even an exact
MAX_SCHEDULE_TIMEOUT check here does not hold for the TCP calls that
follow.

Could the worker avoid relying on a value it reads only once? For
example, it could always push with MSG_DONTWAIT added to the saved
per-record flags.

[Severity: High]

Can an unprivileged user still leave the worker stuck by setting a huge
finite SO_SNDTIMEO?

sock_set_timeout() only stores MAX_SCHEDULE_TIMEOUT when tv_sec is at
least MAX_SCHEDULE_TIMEOUT / HZ - 1:

net/core/sock.c:sock_set_timeout() {
    ...
	val = MAX_SCHEDULE_TIMEOUT;
	if ((tv.tv_sec || tv.tv_usec) &&
	    (tv.tv_sec < (MAX_SCHEDULE_TIMEOUT / HZ - 1)))
		val = tv.tv_sec * HZ + DIV_ROUND_UP((unsigned long)tv.tv_usec,
						    USEC_PER_SEC / HZ);
    ...
}

With tv_sec = 1e9 (about 31 years), the equality test above fails and
flags stays -1. The worker then sends each record with its saved
blocking rec->tx_flags. If the peer keeps its window closed, it sleeps
in sk_stream_wait_memory() inside tcp_sendmsg_locked() while holding
tls_ctx->tx_lock.

close() would then wait uninterruptibly for that worker:

tls_sk_proto_close()
  tls_sw_cancel_work_tx()
    disable_delayed_work_sync(&ctx->tx_work.work)

tls_sw_release_resources_tx() uses the same equality test. An exiting
task or a delayed_fput kworker with a large finite timeout therefore
takes the tls_tx_records(sk, -1, false) branch and blocks there.

The forced handoff only runs once that first flush returns -EAGAIN,
-EINTR or -ERESTARTSYS. That would not happen within the chosen timeout.
An exiting task gets no further signals, and a stuck delayed_fput worker
holds up later delayed fputs. These look like the same hangs the commit
message says are fixed.

Separately, tls_push_sg() calls tcp_sendmsg_locked() again after any
partial progress, and each call starts a new full timeout. Could a peer
that trickles ACKs stretch even a moderate timeout this way?

Would it work better to never block in the worker and exiting contexts,
or to cap the wait at a kernel-defined limit, instead of checking for
MAX_SCHEDULE_TIMEOUT?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-tls-close-flush-v4-1-839fc34b4bda%40certik.com
