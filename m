Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435761;
	b=wSAyDkImdT1FsGD2ufQRfH8PCwPIY78RbLYufMZwDScIdoA8WhZEvzv6+zW6bxoALlx/
	 dBSFMjq3zLF+MuCxZdIQCthdvt5ZxOI041cfm3ClfKcv+sR9m/UrjNtfMN0y4UuNkzB38
	 aznFvqcVj33dzqrm6tIjGN1tuo/GnRQBCg4pjj6gWZdvt18aAZRdgnzGl/IHkU7Pb2VfX
	 snCtv/GhHBdVUBLiKdhposPNZurQF3Um1A7zamjB20sKiRqoRIFavVPHfQZrwun+wbjUz
	 daDeSZl4Av1YfruLB+qJ+uFFd6gdZP8ihcyi1WokxYlZQjPmr1znVw9bt173u71hS0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435761;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nqXrzcmPvCBua9Gaj4g0zKv4KJZnt8Z3vUJpRQa/rm0=;
	b=EXydA0NGPhaJX0nZuQ5+zQPelbKgHAVza2cAfSVu8XdO5DPyN1NERJl6FIvVqybNlI/3
	 MGknXTEuYwl9PshY+PGCK1QDn9P/QFYkzZrPJylrAQe5WslnS8F8eARzLrsIemlSRg5zI
	 DSswHr69w5gbGto+8bYPb2lGE3pBpGc9mi0lDPpavReSFeVPZdIRhjueK+VVkkSXxTKV7
	 CSVGs4AuzXCEE81xy4pkXQtVW2x/ihVTIWifXaIAd46v/aCrmORSNJskD/wjOwLiCzZcR
	 jJ+y9vJ/vC63/J3bY4VgCB0Ebm3SvQOmU13Nl+6kqw2p2XN1PQaei6DTjJZuzMwbKrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDrZGvpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161B0606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDrZGvpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467A11F00936;
	Wed, 16 Dec 2026 15:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435760;
	bh=nqXrzcmPvCBua9Gaj4g0zKv4KJZnt8Z3vUJpRQa/rm0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nDrZGvpYJDpFoTnbRunGmOJeNyd0e8ewx0XvGlTgXM569QKUpMqRjumjPoJSpvAi4
	 mUqwRSAkZ/HMoMX2hYu66yaJWJV4U5sTyFlCam9WXCouQtRK6xfCHPiP42x5GLK6q1
	 g22+neROrpBUSqzv2MBWhG3FdtDUdBh6+0aHfd7nuMzl7cFdU9YFvTFar/VYD+uE+E
	 pIbNJzqsIWI8/xfj7ex5OwBvGNpK/KzpWPlKj9Dr5P2hltuV2mLOI7uASc6IWYhvEL
	 TnvFcmPiWCJ0dwcYvUJZPBrT1B/ABcUvbTzezyzqsiKfmfifn6TCaIKR5LF11ALK0M
	 h8DjcJuQFh2Fg==
Subject: Re: [PATCH net RESEND 1/4] rxrpc: Fix use-after-free of the socket in
 rxrpc_post_challenge()
From: netdev-bot+sashiko@kernel.org
To: ihopenre@gmail.com
Cc: dhowells@redhat.com, marc.dionne@auristor.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, netdev@vger.kernel.org, linux-afs@lists.infradead.org
Date: Wed, 16 Dec 2026 15:42:39 +0000
Message-ID: <179743575980.3136.15748004105731319323@kernel.org>
In-Reply-To: <20261212174130.138-2-ihopenre@gmail.com>
References: <20261212174130.138-2-ihopenre@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In rxrpc_post_challenge() (net/rxrpc/conn_event.c), the new
  RXRPC_CALL_RELEASED check handles a released call that is still on its…

--

rxrpc: Fix use-after-free of the socket in rxrpc_post_challenge()

This patch makes rxrpc_post_challenge() skip calls with
RXRPC_CALL_RELEASED set when it walks the connection's channels. This
stops it from dereferencing call->socket after the socket may have been
freed. rxrpc_notify_socket() already does the same check.

> diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
> index 611c790bc6d0c..ba7dcf120bd63 100644
> --- a/net/rxrpc/conn_event.c
> +++ b/net/rxrpc/conn_event.c
> @@ -451,6 +451,13 @@ static bool rxrpc_post_challenge(struct rxrpc_connection *conn,
>  	for (int i = 0; i < ARRAY_SIZE(conn->channels); i++) {
>  		if (conn->channels[i].call) {
>  			call = conn->channels[i].call;
> +			/* A released call may still be on its channel, but
> +			 * its socket may have been freed.
> +			 */
> +			if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
> +				call = NULL;
> +				continue;
> +			}

[Severity: Medium]
Should this branch still set respond = true?

As written, a released call that is still on its channel is handled like
an empty channel. If every call attached to the conn has been released,
respond stays false and rxrpc_post_challenge() takes the drop path:

	if (!respond) {
		rcu_read_unlock();
		rxrpc_put_connection(conn, rxrpc_conn_put_challenge_input);
		sp->chall.conn = NULL;
		return false;
	}

The false return goes back up through rxrpc_input_conn_packet() ->
rxrpc_input_packet_on_conn() -> rxrpc_input_packet() to rxrpc_io_thread(),
which calls rxrpc_reject_packet(). The skb mark is RXRPC_SKB_MARK_PACKET,
so rxrpc_reject_packet() returns at its default case. The CHALLENGE is
thrown away and nothing is sent back.

Before this patch, call->socket was never NULL for an attached call, so
this case always set respond = true. If the socket was alive and did not
have RXRPC_SOCK_MANAGE_RESPONSE set, the CHALLENGE went to
rxrpc_post_packet_to_conn() and the kernel answered it. If the flag was
set (as AFS does), the CHALLENGE was queued to the socket as an OOB
message.

The socket is not always freed in this window. Two examples:

  - rxrpc_kernel_shutdown_call() releases a call on a long-lived AFS
    socket.
  - rxrpc_recvmsg() releases a call that was aborted outside the I/O
    thread.

Can this leave later calls on the same connection stalled? A Linux
service conn sends a CHALLENGE only once, on the UNSECURED -> CHALLENGING
transition in rxrpc_new_incoming_call(), and never resends it:

	if (conn->state == RXRPC_CONN_SERVICE_UNSECURED) {
		conn->state = RXRPC_CONN_SERVICE_CHALLENGING;
		set_bit(RXRPC_CONN_EV_CHALLENGE, &call->conn->events);
		rxrpc_queue_conn(call->conn, rxrpc_conn_queue_challenge);
	}

A client conn in RXRPC_CONN_CLIENT_UNSECURED can still be reused (see
rxrpc_may_reuse_conn()). A later call on it then reaches a server conn
stuck in CHALLENGING, and rxrpc_incoming_call() does this:

	case RXRPC_CONN_SERVICE_CHALLENGING:
		__set_bit(RXRPC_CALL_CONN_CHALLENGING, &call->flags);
		break;

The server socket is then never notified, and the call waits until it
times out.

Before this patch, a CHALLENGE that arrived just after the call was
disconnected (empty channel) was already dropped this way. This change
makes that window wider. None of the later patches in this series seem
to touch rxrpc_post_challenge().

Would something like this fix the use-after-free and still let the
kernel answer the CHALLENGE through conn work, without reading
call->socket?

	if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
		respond = true;
		call = NULL;
		continue;
	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212174130.138-1-ihopenre%40gmail.com
