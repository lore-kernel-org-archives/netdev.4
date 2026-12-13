Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142930;
	b=j5QTQK4CtGKJEumiJF9AbudS8OqyoxstYnqFA05hC1rSj3BNzd1rLU+0uCPIq5ymHTjA
	 bW3XgS/a5lJdf+POugficTSEpXrODN6R47kE0SgBqyGI9BMukfIM+ExDNW8HCao4Cb/8b
	 zlEkOQEHDHwo1IWFXHhdS1WaQ3VsGpbtgw/qIhRvgEzTIia88YvnbFdhFc9cxoC2E7/nQ
	 L3UVPbRdQZXkaEdxbV25jNfJDRIz04lNCJWBPZxUPz9mYPuBwR+mTpPOM0gjcx5iEXtJH
	 ayHctOSBfSZWvuzCyuzGDPRnV6Ay0S3Lv86v09+N2T4v6EB6xXgcnHBPZYXV9gfggGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142930;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rYSqH6Qavi29rq2ADdUAR8pKe8jf3zcG9e61uEp2E/A=;
	b=S5AsrLydNVzJaZK1lA5MivYZ3fx48h1pHXp43P1xZ8PAWTCVnOpTEBnX/Cge+Unp67dS
	 AU5X92zA20JmutdIop43nMHkR1S1jWUyOQArTP1sHb+S1B7wJzc4gzWyKqjXZwxdWDWHn
	 xfZ2orb4QWJnitxduYV3nPhby7tAGT3bVxaNjebj6o0SeYv8yuwbdktYST9jsEZI9UfgJ
	 5iXfo429SCRCpLBEz7gPXi2drsPBHrpCMlAFgCEOHa+XX8b0PSr3t3VpUMEaaBvvQ5wGq
	 DhPSbaMymL1HQw2r/3Wk0b0253aDzFnl/XoKEzv0htQSutOjBT9cHSmIL6mM5fsP9qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Up55ML8e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A527606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 06:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Up55ML8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01291F00936;
	Sun, 13 Dec 2026 06:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797142930;
	bh=rYSqH6Qavi29rq2ADdUAR8pKe8jf3zcG9e61uEp2E/A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Up55ML8eOQ/sAExaj1/tUaQdtD/1ovY+H+i0phrVQ60BXbu+GMkNa620rbXuwUdfb
	 Q/piJ8F7FOoqo/aten90F1osqNO4/IaekBJpAYqYZ85TjHEUKqZvIwllr59RKjBcl4
	 xEWh2Ddp1itVQaKlezKrEJd+7KxvwIFfXlbb8DeQQdzMUVAb9C4W8/kBpDLJQeh4wy
	 akLqmkCQs2U2K1yu7FLkdoRgL3/Vf9PEb6rliPBKYKKcqPqvZgIp/ZStpGEo80LVD9
	 B3p4a42MbY7um6HkCxmB9P8iP44AsIMdUfBgFhdk//MS2UObLCfWzfoonRb3x/GTiV
	 huTvWJJD6fZcA==
Subject:
 Re: [PATCH] rxrpc: Return -EAGAIN when rxrpc_wait_to_be_connected() times out
From: netdev-bot+sashiko@kernel.org
To: linma@zju.edu.cn
Cc: dhowells@redhat.com, marc.dionne@auristor.com, netdev@vger.kernel.org,
 linux-afs@lists.infradead.org, kuba@kernel.org
Date: Sun, 13 Dec 2026 06:22:09 +0000
Message-ID: <179714292937.3136.15719913679070552400@kernel.org>
In-Reply-To: <20261209034727.3119489-1-linma@zju.edu.cn>
References: <20261209034727.3119489-1-linma@zju.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch adds a new -EAGAIN return on the first non-blocking
  send of a new client call, and the retry that -EAGAIN invites does not…
- [High] The fix is incomplete for the 'timed-out sends' case it claims
  to fix.
- [Medium] rxrpc: rxrpc_wait_to_be_connected() checks signal_pending()
  before !*timeo
- [Low] The commit message describes the old behaviour wrongly.

--

rxrpc: Return -EAGAIN when rxrpc_wait_to_be_connected() times out

This patch adds an early exit to rxrpc_wait_to_be_connected(). When *timeo
is zero, the function now returns -EAGAIN. This covers MSG_DONTWAIT sends
and sends whose SO_SNDTIMEO has expired, which no longer wait for the call
to leave RXRPC_CALL_CLIENT_AWAIT_CONN.

> When rxrpc_send_data() is invoked with MSG_DONTWAIT or after
> SO_SNDTIMEO expires, *timeo is 0, so schedule_timeout(0) returns
> immediately with the task back in TASK_RUNNING and the loop spins
> without yielding or exiting.

[Severity: Low]
Is this description of the old behaviour accurate?

rxrpc_wait_to_be_connected() sets TASK_INTERRUPTIBLE or
TASK_UNINTERRUPTIBLE at the top of every pass. schedule_timeout() only
special-cases MAX_SCHEDULE_TIMEOUT and negative values. With a timeout of
0 it still does:

kernel/time/sleep_timeout.c:schedule_timeout() {
    ...
	expire = timeout + jiffies;
	...
	add_timer(&timer.timer);
	schedule();
    ...
}

So the task sleeps until process_timeout() fires on the next tick, or
until call->waitq is woken.

It looks like the old loop woke once per jiffy rather than spinning. The
visible problem was that a MSG_DONTWAIT or timed-out send had no time
limit. It held call->user_mutex until the call left
RXRPC_CALL_CLIENT_AWAIT_CONN or a signal arrived.

Could the changelog describe that instead of a busy loop?

> diff --git a/net/rxrpc/sendmsg.c b/net/rxrpc/sendmsg.c
> index 312be27ca75b5..bdde532d87481 100644
> --- a/net/rxrpc/sendmsg.c
> +++ b/net/rxrpc/sendmsg.c
> @@ -75,6 +75,10 @@ static int rxrpc_wait_to_be_connected(struct rxrpc_call *call, long *timeo)
>  			ret = sock_intr_errno(*timeo);
>  			break;
>  		}
> +		if (!*timeo) {
> +			ret = -EAGAIN;
> +			break;
> +		}

[Severity: Medium]
Should the !*timeo test come before the signal_pending() test?

As placed, a MSG_DONTWAIT send, or one whose SO_SNDTIMEO has run out,
still takes the signal branch first if current has a signal pending.
rxrpc_do_sendmsg() creates userspace client calls as
RXRPC_INTERRUPTIBLE by default, so that branch is live. It returns
sock_intr_errno(*timeo), and with *timeo == 0 that is -EINTR rather
than -EAGAIN.

The result is that the same non-blocking sendmsg() returns -EAGAIN or
-EINTR depending on whether a signal happens to be pending at that
moment. A non-blocking caller does not expect -EINTR from an operation
that never slept.

The usual socket wait helpers test the timeout first. For example,
sk_stream_wait_connect() does:

	if (!*timeo_p)
		return -EAGAIN;
	if (signal_pending(tsk))
		return sock_intr_errno(*timeo_p);

rxrpc_send_data() itself also tests MSG_DONTWAIT at wait_for_space
before it calls rxrpc_wait_for_tx_window().

Would it be better to move the new check above the signal_pending()
test, so that non-blocking and timed-out sends consistently get
-EAGAIN?

[Severity: High]
Can userspace retry successfully after getting this -EAGAIN?

For a new user_call_ID, rxrpc_do_sendmsg() has already created the call
through rxrpc_new_client_call_for_sendmsg() before rxrpc_send_data() gets
here. The call is already in rx->calls. Its tx_total_len,
interruptibility, exclusive and upgrade settings have already been copied
from the cmsgs.

rxrpc_connect_call() only queues the call on local->new_client_calls for
the I/O thread. So with MSG_DONTWAIT, the call is nearly always still in
RXRPC_CALL_CLIENT_AWAIT_CONN at this point, and the new check fires.
Before this patch, the path slept one tick at a time until the call
connected, then queued the data.

A retry of the same sendmsg() finds the existing call through
rxrpc_find_call_by_user_ID() and then reaches this in rxrpc_do_sendmsg():

	switch (rxrpc_call_state(call)) {
	case RXRPC_CALL_CLIENT_AWAIT_CONN:
	case RXRPC_CALL_SERVER_RECV_REQUEST:
		if (p.command == RXRPC_CMD_SEND_ABORT)
			break;
		fallthrough;
	...
		ret = -EBUSY;

If the call has connected by then and the retry repeats RXRPC_TX_LENGTH,
it gets -EINVAL instead:

		if (p.call.tx_total_len != -1) {
			ret = -EINVAL;
			if (call->tx_total_len != -1 ||
			    call->tx_pending ||
			    call->tx_top != 0)
				goto out_put_unlock;

RXRPC_EXCLUSIVE_CALL and RXRPC_UPGRADE_SERVICE on the retry are also
silently ignored. rxrpc_poll() sets EPOLLOUT from sk_wmem_alloc only, so
no readiness event tells userspace that the call has connected.

Suppose userspace takes -EAGAIN to mean nothing happened and moves to a
new user ID. Doesn't the half-set-up call then keep its user ID and call
slot until it is aborted, times out, or the socket is closed?

Would it be better to not return -EAGAIN once the call has been created
and configured? Another option is to let the retry path accept SEND_DATA
on a call still in AWAIT_CONN. The commit message also doesn't mention
this change to MSG_DONTWAIT behaviour.

>  		*timeo = schedule_timeout(*timeo);
>  	}
>  

[Severity: High]
Does this fully cover the timed-out send case? The commit message says
that timed-out sends after SO_SNDTIMEO expires will "return as expected".
However, only rxrpc_wait_to_be_connected() gets the !*timeo check.

rxrpc_send_data() passes the same timeo to rxrpc_wait_for_tx_window(), and
the only check before that is for MSG_DONTWAIT:

wait_for_space:
	ret = -EAGAIN;
	if (msg->msg_flags & MSG_DONTWAIT)
		goto maybe_error;
	mutex_unlock(&call->user_mutex);

	ret = rxrpc_wait_for_tx_window(rx, call, &timeo,
				       msg->msg_flags & MSG_WAITALL);

Both rxrpc_wait_for_tx_window_intr() and
rxrpc_wait_for_tx_window_nonintr() loop with no exit once the timeout has
expired:

		trace_rxrpc_txqueue(call, rxrpc_txqueue_wait);
		*timeo = schedule_timeout(*timeo);

Take a finite SO_SNDTIMEO and a send that fills the 256-slot Tx window to
a peer that is slow to ACK. Won't sendmsg() keep waiting one tick at a
time until space appears or the call completes? Only the intr variant
also stops on a signal.

Should these Tx window waits get the same check, so that all the waits in
rxrpc_send_data() handle an expired timeo the same way?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209034727.3119489-1-linma%40zju.edu.cn
