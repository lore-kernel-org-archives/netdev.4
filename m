Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465928;
	b=bAwrVlaH7cD0zKfW1ek+c5NYn6VjDGW5hDxv6lgVU1rkYZon/tu91q0OUOpTxmDYQtpt
	 9qQH6ErPt9Z9XVG1fYp7iAvOy6/IARc1KfIT8d/1zf53H0HR7UD+1+9jmoGDhDM8kxojP
	 U4oDSC450bxFxwqq5VE7SNKEeabkJabxiKcBsoAdAc7syaniFJOKSItZzlg4+c+0YaUGV
	 XAtpGL7CYH2CqXrsUgLLmgLbJCjXGZU5UbMeSnE/vU98RnIgNMriJ9iLQaQYzbXS/qDmW
	 pRjs8Sa1Bs1dUKIuEtJo+rK7b0uLqzL/GG1BQE3oUdXGsR/2U1xIDdRfXwtfXhapnFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465928;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5xoGA4JfRnI00vrlW72xZbteAg6aUxkcb94AqwQSxns=;
	b=R0CZRbvgPiIoXN8ArjjooNIV8NcB3wtUhMwjLV3VfWhz/qc5ourvi4nKgqJqXgKZdCLw
	 FcJ1j4jqUEluB7yJmPx1I7Hj281ZQQW8bBYOiygQ/kP0GNtMXwvP1oWZ1IIZzfZ/Uu37+
	 /TxNDyy1h13WZQsOZSRffCD7/4pBrf2pH14lUjbJXQ+ps7nZSreRwcBqQ/ulOEZHRP1TJ
	 jvol7eeEGRvN15RMGL0xDGwDqfoPFRenb4ruaCdgvEso7jMR5k2VVzpXUDrUD00JvcPqu
	 eZjEv+dZqv9DYSYGiXGwWoQtf7obtDiF38JF53BO1SezUc6k2tAr5KuRpuw687ZHd+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXm3kURj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34480606A337;
	Thu, 17 Dec 2026 00:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXm3kURj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44FC41F01564;
	Thu, 17 Dec 2026 00:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465927;
	bh=5xoGA4JfRnI00vrlW72xZbteAg6aUxkcb94AqwQSxns=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mXm3kURj4YWvQ4ev//5RngBlUuRsL6k/tBaNb0JoVc2nWlhVim1FswB0W2rWdbzNr
	 mWe5uRhZAuWKSIIwnJXh05IYJtUI8WU2GVWfJse2cSNDdDC+JIns7oWkCz5ckYlc0a
	 gXWVNgLBHXeNLTNbqozlqK9LAKIDRbu25PcBeYIznVNLURroY+zqdJs20yYQ2JhRBi
	 +h2gkymrNwOnJ4213666DyYZ8P7CL9yLCTPl9UovIPay+QomUhOXnr4mgG+sfVTJca
	 2pxTgHqWmpxAYAhQngts2vebjQO4Q7x1uAQHTfTV696Bx6zYyj6jiLLkwFaJPzRx+E
	 fUp+PLB/HvLNg==
Subject: Re: [PATCH net-next v21 13/15] net: homa: create homa_timer.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:26 +0000
Message-ID: <179746592686.3147.7269397997397660996@kernel.org>
In-Reply-To: <20261215214635.67984-14-ouster@cs.stanford.edu>
References: <20261215214635.67984-14-ouster@cs.stanford.edu>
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

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 6 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] homa_timer_check_rpc() can abort an RPC with -ETIMEDOUT even
  though its incoming message arrived in full.
- [High] A remote peer controls how much work and memory the periodic
  timer path spends per RPC.
- [Medium] homa_timer_check_ack() sends a NEED_ACK on every timer tick
  once timer_ticks - done_timer_ticks >= request_ack_ticks.
- [Medium] A server RPC in RPC_INCOMING with msgin.num_bpages == 0
  (waiting for buffer space) has silent_ticks reset to 0 on every timer…
- [Medium] net: homa: homa_timer_check_rpc() ignores rpc->error on active
  client RPCs
- [Medium] net: homa: missing release-acquire ordering on
  hsk->protect_count
- [Medium] net: homa: failed homa_message_in_init() hangs client RPCs in
  timer
- [Medium] net: homa: RPC_IN_SERVICE skips RCU yield in homa_timer()
- [Low] The 'Homa Retransmission Strategy' block comment and the inline
  comments in homa_timer_check_rpc() describe a GRANT mechanism that…
- [Low] The commit message says the file contains code that will 'declare
  peer nodes "dead"'.
- [Low] RESEND scheduling in homa_timer_check_rpc() now uses
  `(silent_ticks - resend_ticks) % resend_interval`, so struct…
- [Low] homa_timer() reads shared fields with no lock and no READ_ONCE.
- [Low] homa_timer() raises hsk->protect_count via homa_protect_rpcs()
  for the whole walk of hsk->active_rpcs.

--

net: homa: create homa_timer.c

This commit adds homa_timer.c. On each tick it scans every RPC in every
Homa socket, sends RESEND, NEED_ACK and BUSY packets, and aborts RPCs that
have been silent for too long. It also helps with RPC reaping and runs
garbage collection for the tx page pools and routes.

> This file contains code that wakes up periodically to check for
> missing data, initiate retransmissions, and declare peer nodes
> "dead".

[Severity: Low]
Is this description accurate? I couldn't find anything in homa_timer.c, or
elsewhere in net/homa, that declares a peer dead or aborts all RPCs to a
peer. The only timeout handling is per RPC:

timeout:
	homa_rpc_abort(rpc, -ETIMEDOUT);

Could the commit message be updated to match the code?

> diff --git a/net/homa/homa_timer.c b/net/homa/homa_timer.c
> new file mode 100644
> index 0000000000000..1b2f7b6eab31e
> --- /dev/null
> +++ b/net/homa/homa_timer.c
> @@ -0,0 +1,217 @@

[ ... ]

> + * GRANT packets can also be lost. The receiver's timer will eventually
> + * issue a RESEND for data beyond the last grant the sender received; when
> + * the sender receives a RESEND for data that it hasn't been granted, it
> + * assumes that a GRANT packet was lost and treats the RESEND as a grant.

[Severity: Low]
This isn't a bug, but does this paragraph describe a mechanism that exists
in this series? enum homa_packet_type in homa_wire.h has DATA, RESEND,
RPC_UNKNOWN, BUSY, NEED_ACK and ACK. There is no GRANT.

homa_resend_pkt() also seems to do the opposite of treating a RESEND as a
grant. It caps retransmission at tx_end and replies with BUSY:

	homa_resend_data(rpc, offset, (end > tx_end) ? tx_end : end);

	if (offset >= tx_end) {
		...
		homa_xmit_control(BUSY, &busy, sizeof(busy), rpc);

Two comments in homa_timer_check_rpc() have the same problem:

- The "withholding grants" comment. That label is only reached when
  msgin.num_bpages == 0, which means the RPC is waiting for buffer space.
- The "granted bytes that we haven't transmitted" comment. It sits on a
  plain tx_end < msgout.length check.

Other files point to this comment as the description of the retransmission
design. Could these comments be updated?

[ ... ]

> +void homa_timer_check_ack(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa *homa = rpc->hsk->homa;
> +
> +	if (rpc->done_timer_ticks == 0) {
> +		rpc->done_timer_ticks = homa->timer_ticks;
> +	} else if (homa->timer_ticks - rpc->done_timer_ticks >=
> +		   homa->request_ack_ticks) {
> +		struct homa_need_ack_hdr h;
> +
> +		homa_xmit_control(NEED_ACK, &h, sizeof(h), rpc);
> +	}
> +}

[Severity: Medium]
Once timer_ticks - done_timer_ticks reaches request_ack_ticks, will this
send a NEED_ACK on every tick? done_timer_ticks is set only once and never
moved forward, and nothing spaces the sends by resend_interval.

A server RPC whose response is fully transmitted stays on this path until
silent_ticks reaches timeout_ticks. With the defaults (request_ack_ticks =
2, timeout_ticks = 100), that is about 98 NEED_ACKs per RPC whenever the
client doesn't ack.

On the client, homa_need_ack_pkt() answers each NEED_ACK for an incomplete
RPC with homa_request_retrans():

	if (rpc && (rpc->state != RPC_INCOMING ||
		    rpc->msgin.bytes_remaining)) {
		homa_request_retrans(rpc);

That means one burst of RESENDs per tick. The burst ignores resend_interval,
which struct homa documents as the minimum number of ticks between RESENDs
for the same RPC. It also ignores the num_bpages == 0 withholding logic.

After packet loss, can this turn into a retransmit storm? Also, if a request
comes from a spoofed source and the server application answers it, the
server would send about 98 NEED_ACKs to the victim.

> +void homa_timer_check_rpc(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa *homa = rpc->hsk->homa;
> +	int tx_end = homa_rpc_tx_end(rpc);
> +
> +	/* Check for conditions under which it isn't a problem if we haven't
> +	 * heard from the peer.
> +	 */
> +	if (rpc->state == RPC_INCOMING) {
> +		if (rpc->msgin.num_bpages == 0)
> +			/* Waiting for buffer space. */
> +			goto withholding;

[Severity: Medium]
Does this treat every RPC_INCOMING RPC with no bpages as waiting for
buffer space, even when it isn't queued for buffers at all?

homa_data_pkt() sets rpc->state = RPC_INCOMING on a client RPC before
it calls homa_message_in_init(), and that call can fail:

- With -EINVAL, if msg_length in the DATA packet is 0 or larger than
  HOMA_MAX_MESSAGE_LENGTH. Any peer can send that.
- With -ENOMEM, if the socket has no receive buffer pool.
  homa_sendmsg() doesn't require SO_HOMA_RECVBUF, so an application
  can send a request without one.

Either way the RPC is left in RPC_INCOMING with msgin.length == -1 and
msgin.num_bpages == 0, and it is never put on pool->waiting_for_bufs.
Later DATA packets skip homa_message_in_init() because the state is
already RPC_INCOMING, and the num_bpages == 0 check drops them.

This function then goes to withholding and not_waiting on every tick,
so silent_ticks is reset to 0 and the RPC never times out. The
application's request hangs until the socket is shut down.

In the -ENOMEM case, homa_message_in_init() has already set
msgin.bytes_remaining to the message length before it resets
msgin.length, so the client also sends a BUSY every resend_interval
ticks forever. That keeps the server's RPC from timing out as well.

Should this check also require msgin.length >= 0, or that the RPC is
actually waiting for buffers? Or should homa_data_pkt() abort the RPC
when homa_message_in_init() fails rather than leave it in
RPC_INCOMING?

[Severity: High]
What happens to an RPC_INCOMING RPC whose message has fully arrived
(msgin.bytes_remaining == 0) but hasn't been read by the application yet?

A server RPC only moves to RPC_IN_SERVICE in homa_recvmsg(), and a client
RPC is only ended after recvmsg. So such an RPC falls through to:

	if (rpc->silent_ticks >= homa->timeout_ticks)
		goto timeout;

Nothing seems to reset silent_ticks in that window:

- The peer has nothing left to send, so no DATA arrives.
- homa_resend_pkt() only resets silent_ticks for RPC_OUTGOING.
- homa_need_ack_pkt() just ACKs a complete client RPC.
- homa_request_retrans() sends nothing, because there are no gaps and
  msgin.length - recv_end == 0.

After timeout_ticks (about 100 ms with the defaults),
homa_rpc_abort(rpc, -ETIMEDOUT) runs.

On a client, rpc->error is set, and homa_wait_shared() and
homa_wait_private() then skip the copy:

	if (!rpc->error)
		rpc->error = homa_copy_to_user(rpc);

The application gets ETIMEDOUT for a response that actually arrived.

On a server, homa_rpc_end() throws away a complete, unread request. The
client's next RESEND gets RPC_UNKNOWN, so it retransmits the whole request.
That request can be dropped again if the server stays backlogged.

All it takes is an application that waits more than about 100 ms to call
recvmsg; no packet loss is needed. Should a fully received message in
RPC_INCOMING be exempt from the timeout here?

[ ... ]

> +	if (rpc->silent_ticks >= homa->timeout_ticks)
> +		goto timeout;
> +
> +	if (rpc->silent_ticks >= homa->resend_ticks &&
> +	    ((rpc->silent_ticks - homa->resend_ticks) %
> +	     homa->resend_interval) == 0)
> +		homa_request_retrans(rpc);

[Severity: Medium]
What happens on later ticks to a client RPC that has already failed?

homa_rpc_abort() doesn't end a client RPC. It only sets rpc->error and
calls homa_rpc_handoff(). The RPC stays on hsk->active_rpcs in
RPC_OUTGOING or RPC_INCOMING until homa_recvmsg() picks up the error
and calls homa_rpc_end().

Neither homa_timer() nor homa_timer_check_rpc() looks at rpc->error,
so in the meantime:

- silent_ticks keeps growing, and homa_request_retrans() keeps sending
  RESENDs for an RPC that has already failed.

- If the RPC was aborted earlier by homa_abort_rpcs(), for example
  after an ICMP unreachable in homa_err_handler_v4()/v6(), the timeout
  path overwrites that error with -ETIMEDOUT. The application then
  sees the wrong errno.

- Once silent_ticks reaches timeout_ticks, every following tick calls
  homa_rpc_abort(rpc, -ETIMEDOUT) again, and so homa_rpc_handoff()
  again. If ready_links is empty because a thread has already taken
  the RPC but hasn't locked it yet, the handoff wakes another waiter
  on hsk->interests with an extra reference, or puts the RPC back on
  hsk->ready_rpcs and calls sk_data_ready().

Nothing gets freed early, since homa_wait_shared() checks for
RPC_DEAD, but these are wasted wakeups and wasted packets. Should
homa_timer_check_rpc() skip client RPCs that already have rpc->error
set, or should homa_rpc_abort() leave an existing error alone?

[Severity: High]
Can a remote peer control how much work this does per RPC?

homa_add_packet() creates a new gap for every out-of-order DATA packet, and
the payload can be 0 bytes. A sender, possibly with a spoofed source, can
create up to about msgin.length gaps on a single server RPC and then go
silent.

>From then on, homa_request_retrans() runs at resend_ticks and again every
resend_interval until timeout_ticks. That is about 19 rounds with the
defaults. Each call does:

	num_gaps = list_count_nodes(&rpc->msgin.gaps);
	resends = kzalloc_objs(*resends, num_gaps, GFP_ATOMIC);
	...
	for (i = 0; i < num_gaps; i++)
		homa_xmit_control(RESEND, &resends[i],
				  sizeof(resends[i]), rpc);

With more than roughly 100k gaps, the allocation exceeds MAX_PAGE_ORDER.
There is no __GFP_NOWARN, so the page allocator's WARN_ON_ONCE_GFP() fires,
which panics with panic_on_warn. Smaller gap counts still mean high-order
GFP_ATOMIC allocations.

The loop then sends num_gaps RESENDs to the claimed source in a tight loop.
Each send does a route validation and an unlock/relock in
homa_xmit_control(). It never yields, and homa_timer() holds
rcu_read_lock() around the call.

The rpc_count throttle in homa_timer() counts RPCs, not packets. One such
RPC can keep the timer kthread busy and delay RESENDs and timeouts for every
Homa socket. For a spoofed victim, this is roughly 19x reflection of RESEND
packets.

Gap creation and homa_request_retrans() come from another patch in this
series, but this patch adds the periodic trigger. homa_need_ack_pkt() also
reaches the same homa_request_retrans() for every incoming NEED_ACK, with
no pacing.

Should the number of gaps per RPC, or the number of RESENDs per timer pass,
be bounded?

[Severity: Low]
This isn't a bug, but now that RESEND pacing is based on
(silent_ticks - resend_ticks) % resend_interval, is
struct homa_rpc::resend_timer_ticks still used?

It's written only at allocation in homa_rpc.c and is never read or updated.
homa_rpc.h still documents it as "Value of homa->timer_ticks the last time
we sent a RESEND for this RPC".

> +	return;
> +
> +withholding:
> +	/* We're not expecting packets from the peer because we are withholding
> +	 * grants. Send occasional BUSY packets so it doesn't time out (only
> +	 * clients need to do this: servers get RESENDs).
> +	 */
> +	if (homa_is_client(rpc->id) && rpc->msgin.bytes_remaining > 0 &&
> +	    homa->timer_ticks % homa->resend_interval == 0) {
> +		struct homa_busy_hdr busy;
> +
> +		homa_xmit_control(BUSY, &busy, sizeof(busy), rpc);
> +	}
> +
> +not_waiting:
> +	rpc->silent_ticks = 0;
> +	return;

[Severity: Medium]
For a server RPC in RPC_INCOMING with msgin.num_bpages == 0, this path
skips the BUSY send and then clears silent_ticks on every tick. How does the
server notice a client crash in this state?

The comment says "servers get RESENDs", but nothing uses the absence of
RESENDs to detect a dead client. homa_resend_pkt() leaves silent_ticks
alone for incoming messages, and the timer resets it every tick anyway.

If the client crashes while the server's buffer pool is exhausted, the
server RPC is kept until buffers free up. Each new request id, including
ones from spoofed sources, adds another RPC that can't time out.

The v21 changelog says the refactor will "detect client crashes while a
server waits for grants". Was this state meant to be covered too?

[ ... ]

> +void homa_timer(struct homa *homa)
> +{

[ ... ]

> +	homa->timer_ticks++;
> +
> +	/* Scan all existing RPCs in all sockets. */
> +	for (hsk = homa_socktab_start_scan(homa->socktab, &scan);
> +			hsk; hsk = homa_socktab_next(&scan)) {
> +		while (hsk->dead_frags > homa->dead_frags_limit)

[ ... ]

> +		if (list_empty(&hsk->active_rpcs) || hsk->shutdown)
> +			continue;

[Severity: Low]
Are these unannotated data races?

- hsk->dead_frags is a u64 that homa_rpc_end() and homa_rpc_reap() write
  under hsk->main_lock. It is read here without the lock or READ_ONCE().
- hsk->shutdown is written by homa_sock_shutdown() under main_lock and is
  read here the same way.
- homa->timer_ticks is updated with a plain increment, while
  homa_rpc_alloc_client() and homa_rpc_alloc_server() read it from other
  contexts.

On 32-bit kernels the dead_frags read can tear. The functional impact looks
small, because homa_rpc_reap() and homa_protect_rpcs() recheck under
main_lock. KCSAN will still report these, though. Would READ_ONCE() and
WRITE_ONCE() annotations be appropriate here?

> +		if (!homa_protect_rpcs(hsk))
> +			continue;
> +		rcu_read_lock();
> +		list_for_each_entry_rcu(rpc, &hsk->active_rpcs, active_links) {

[ ... ]

> +			rpc_count++;
> +			if (rpc_count >= 10) {
> +				/* Give other kernel threads a chance to run
> +				 * on this core.
> +				 */
> +				rcu_read_unlock();
> +				schedule();
> +				rcu_read_lock();
> +				rpc_count = 0;
> +			}

[Severity: Low]
This yield happens while hsk->protect_count is still raised by
homa_protect_rpcs(). While protect_count is nonzero, homa_rpc_reap()
returns 0 immediately for this socket. Meanwhile homa_sock_destroy()
busy-waits on reaping:

	while (!list_empty(&hsk->dead_rpcs)) {
		if (!homa_rpc_reap(hsk)) {
			if (homa_clock() > warn_time)
				WARN_ONCE(true, "%s: reap seems hung",

Suppose a higher-priority task closing the socket keeps the descheduled
timer kthread off the CPU. Can the closer then spin on a guard held by a
task that can't run, and hit the "reap seems hung" WARN after 5 seconds?

Dead-RPC memory charged to sk_wmem_alloc would also stay around longer in
that case.

[ ... ]

> @@ -0,0 +1,217 @@
> +// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
> +
> +/* This file handles timing-related functions for Homa, such as retries
> + * and timeouts.
> + */
> +
> +/* Homa Retransmission Strategy:
> + *
> + * (This documentation is referenced in several other places in the Homa code)
> + *
> + * As a general rule, retransmission of lost packets is receiver-driven in
> + * Homa: the receiver notices that it has not received expected message
> + * data within an expected time window, so it issues RESEND packets to
> + * request retransmission. However, there are some situations where the
> + * receiver may not even be aware that data is incoming (for example, if
> + * all of the initial packets of a request message are lost); these
> + * situations require special handling.
> + *
> + * The bullet points below walk through the life of an RPC, showing how
> + * packet loss at each point is handled.
> + *
> + * 1. All of the DATA packets for a request are lost, so the server has no
> + *    knowledge of the RPC: the client sends a RESEND packet for the
> + *    response; the server returns an RPC_UNKNOWN packet; then the client
> + *    retransmits the request data it has already sent.
> + * 2. Some DATA packets for a request are lost, but the server has received
> + *    at least one DATA packet: the server's homa_timer notices an excessive
> + *    delay in the arrival of data and sends RESEND packet(s) to request
> + *    retransmission.
> + * 3. All of the DATA packets for a response are lost: the client sends a
> + *    RESEND packet for the response; the server then retransmits the
> + *    response data it has already sent.
> + * 4. Some DATA packets for a response are lost, but the client has received
> + *    at least one DATA packet: the client's homa_timer notices an excessive
> + *    delay in the arrival of data and sends RESEND packet(s) to request
> + *    retransmission.
> + *
> + * To the client, cases 1 and 3 are initially indistinguishable and are
> + * handled the same way, by issuing a RESEND for the entire response.
> + *
> + * GRANT packets can also be lost. The receiver's timer will eventually
> + * issue a RESEND for data beyond the last grant the sender received; when
> + * the sender receives a RESEND for data that it hasn't been granted, it
> + * assumes that a GRANT packet was lost and treats the RESEND as a grant.
> + *
> + * There are some situations where a RESEND packet is sent but the
> + * recipient has not yet transmitted the "missing" packets (intentionally).
> + * For example, if the server application takes a long time to generate a
> + * response message, the client may issue a RESEND (this appears like cases 1
> + * and 3). Another example is if the sender of a message has not sent
> + * packets because it has been using its uplink bandwidth for higher priority
> + * messages. In cases like this, when a RESEND packet arrives the recipient
> + * returns a BUSY packet to indicate that it cannot (or has chosen not to)
> + * send the desired packets. When a recipient receives a BUSY packet it resets
> + * its timeout mechanism (it will eventually issue additional RESENDs if the
> + * desired packets do not arrive, but it will wait longer before doing so).
> + *
> + * A client that isn't granting a response (e.g. because it is giving
> + * priority to other messages) sends occasional BUSY packets so the server
> + * knows it is still alive; the server times out the RPC if they stop.
> + */
> +
> +#include "homa_impl.h"
> +#include "homa_peer.h"
> +#include "homa_rpc.h"
> +#include "homa_tx_pool.h"
> +
> +/**
> + * homa_timer_check_ack() - See if the ack for a server RPC is overdue;
> + * if so, send a NEED_ACK packet for it.
> + * @rpc:     RPC to check; must be a server RPC whose response has been
> + *           fully transmitted.
> + */
> +void homa_timer_check_ack(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa *homa = rpc->hsk->homa;
> +
> +	if (rpc->done_timer_ticks == 0) {
> +		rpc->done_timer_ticks = homa->timer_ticks;
> +	} else if (homa->timer_ticks - rpc->done_timer_ticks >=
> +		   homa->request_ack_ticks) {
> +		struct homa_need_ack_hdr h;
> +
> +		homa_xmit_control(NEED_ACK, &h, sizeof(h), rpc);
> +	}
> +}
> +
> +/**
> + * homa_timer_check_rpc() -  Invoked for each RPC during each timer pass; does
> + * most of the work of checking for time-related actions such as sending
> + * resends, aborting RPCs for which there is no response, and sending
> + * requests for acks. It is separate from homa_timer because homa_timer
> + * got too long and deeply indented.
> + * @rpc:     RPC to check; must be locked by the caller.
> + */
> +void homa_timer_check_rpc(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa *homa = rpc->hsk->homa;
> +	int tx_end = homa_rpc_tx_end(rpc);
> +
> +	/* Check for conditions under which it isn't a problem if we haven't
> +	 * heard from the peer.
> +	 */
> +	if (rpc->state == RPC_INCOMING) {
> +		if (rpc->msgin.num_bpages == 0)
> +			/* Waiting for buffer space. */
> +			goto withholding;
> +	} else if (rpc->state == RPC_OUTGOING) {
> +		if (tx_end < rpc->msgout.length)
> +			/* There are granted bytes that we haven't transmitted,
> +			 * so no need to be concerned; the ball is in our court.
> +			 */
> +			goto not_waiting;
> +		if (!homa_is_client(rpc->id)) {
> +			if (rpc->silent_ticks >= homa->timeout_ticks)
> +				goto timeout;
> +			homa_timer_check_ack(rpc);
> +			return;
> +		}
> +	} else {
> +		/* We're waiting for the server application to generate a
> +		 * response, so nothing to do here.
> +		 */
> +		goto not_waiting;
> +	}
> +
> +	if (rpc->silent_ticks >= homa->timeout_ticks)
> +		goto timeout;
> +
> +	if (rpc->silent_ticks >= homa->resend_ticks &&
> +	    ((rpc->silent_ticks - homa->resend_ticks) %
> +	     homa->resend_interval) == 0)
> +		homa_request_retrans(rpc);
> +	return;
> +
> +withholding:
> +	/* We're not expecting packets from the peer because we are withholding
> +	 * grants. Send occasional BUSY packets so it doesn't time out (only
> +	 * clients need to do this: servers get RESENDs).
> +	 */
> +	if (homa_is_client(rpc->id) && rpc->msgin.bytes_remaining > 0 &&
> +	    homa->timer_ticks % homa->resend_interval == 0) {
> +		struct homa_busy_hdr busy;
> +
> +		homa_xmit_control(BUSY, &busy, sizeof(busy), rpc);
> +	}
> +
> +not_waiting:
> +	rpc->silent_ticks = 0;
> +	return;
> +
> +timeout:
> +	homa_rpc_abort(rpc, -ETIMEDOUT);
> +}
> +
> +/**
> + * homa_timer() - This function is invoked at regular intervals ("ticks")
> + * to implement retries and aborts for Homa.
> + * @homa:    Overall data about the Homa protocol implementation.
> + */
> +void homa_timer(struct homa *homa)
> +{
> +	struct homa_socktab_scan scan;
> +	struct homa_sock *hsk;
> +	struct homa_rpc *rpc;
> +	int rpc_count = 0;
> +
> +	homa->timer_ticks++;
> +
> +	/* Scan all existing RPCs in all sockets. */
> +	for (hsk = homa_socktab_start_scan(homa->socktab, &scan);
> +			hsk; hsk = homa_socktab_next(&scan)) {
> +		while (hsk->dead_frags > homa->dead_frags_limit)
> +			/* If we get here, it means that Homa isn't keeping
> +			 * up with RPC reaping, so we'll help out.  See
> +			 * "RPC Reaping Strategy" in homa_rpc_reap code for
> +			 * details.
> +			 */
> +			if (homa_rpc_reap(hsk) == 0)
> +				break;
> +
> +		if (list_empty(&hsk->active_rpcs) || hsk->shutdown)
> +			continue;
> +
> +		if (!homa_protect_rpcs(hsk))
> +			continue;
> +		rcu_read_lock();
> +		list_for_each_entry_rcu(rpc, &hsk->active_rpcs, active_links) {
> +			homa_rpc_lock(rpc);
> +			if (rpc->state == RPC_IN_SERVICE) {
> +				rpc->silent_ticks = 0;
> +				homa_rpc_unlock(rpc);
> +				continue;
> +			}
> +			rpc->silent_ticks++;
> +			homa_timer_check_rpc(rpc);
> +			homa_rpc_unlock(rpc);
> +			rpc_count++;
> +			if (rpc_count >= 10) {
> +				/* Give other kernel threads a chance to run
> +				 * on this core.
> +				 */
> +				rcu_read_unlock();
> +				schedule();
> +				rcu_read_lock();
> +				rpc_count = 0;
> +			}
> +		}
> +		rcu_read_unlock();
> +		homa_unprotect_rpcs(hsk);
> +	}
> +	homa_socktab_end_scan(&scan);
> +	homa_tx_pool_gc(homa);
> +	homa_route_gc(homa->peertab);
> +}

[Severity: Medium]
The RPC_IN_SERVICE case does continue before rpc_count++, so these
RPCs never count toward the yield below. A server RPC stays on
hsk->active_rpcs in RPC_IN_SERVICE for as long as the application
takes to produce the response.

On a busy server with thousands of requests in service, homa_timer()
can walk the whole list inside one rcu_read_lock() section, taking
and dropping a bucket lock for each RPC, without ever reaching
schedule(). That happens on every tick in the timer kthread. On
PREEMPT_NONE and PREEMPT_VOLUNTARY kernels this can cause long
scheduling latencies or soft lockups, and it holds up RCU grace
periods for the whole walk.

Should the in-service case also bump rpc_count, or should the yield
check run for every RPC visited?

[Severity: Medium]
homa_rpc_reap() frees dead RPCs with a plain kfree(rpc), not
kfree_rcu() and not after synchronize_rcu(). So the rcu_read_lock()
around this loop doesn't keep RPC memory alive by itself;
hsk->protect_count is what does.

Is protect_count ordered strongly enough for that job?
homa_unprotect_rpcs() does a bare atomic_dec() outside hsk->main_lock.
Documentation/atomic_t.txt says non-value-returning RMW operations
are unordered; on arm64 with LSE it is a plain stadd. On the other
side, homa_rpc_reap() checks the count with a plain atomic_read().

So the accesses this scan makes to RPCs aren't ordered before the
decrement that lets the reaper go ahead. On weakly ordered
architectures the reaper could see protect_count == 0, clear
rpc->state, release rpc->route and kfree() the RPC while a load from
the scan is still outstanding.

In homa_timer() itself the window is small: the RPC lock and the
dependency on the loop-exit check give some ordering. The other
homa_protect_rpcs() users look more exposed. homa_abort_rpcs() reads
rpc->route->peer->addr and rpc->dport without the RPC lock, and
homa_abort_sock_rpcs() reads rpc->id the same way.

Should homa_unprotect_rpcs() use release ordering, for example
smp_mb__before_atomic() before the atomic_dec(), paired with
atomic_read_acquire() in homa_rpc_reap()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
