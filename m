Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435762;
	b=ezECiG9lgh2IOPqTRxrTnELJvO+skGbMy35EL44/+nNcoxARV1CUzYNHQc8i+SQmQb2k
	 6syur1f4z72WvheySaHvn3EEuu6OWqqR/uvumpGTlyy0JrULPXaLPaNd2CkkrV31q6Yae
	 YR2xD/YgT2/QQoHmBw3EDi/f/Xn86pqgvqEDYUPtG/o+ngkDZq2k7+6RccOrey99t22kz
	 wTrjRwAJRLg1RthZNNpniFoe+mIReK9WP7fFmMkCaKCJJEbIjSPtCUI93KLXVcRMUuiKy
	 BGlkqPTk6cVlOtb0MRYgt+fkGvbO3fw5pCGUFlNmxk32qfmLiByL+bqnq5XqQgzHLOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435762;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u8yzfDNBhKXp97rCXbl1JNvHuwSFFj/lJYSlVxJsQ7U=;
	b=S0MF7Y1pSt8h8Kl42xxApcN4DGw2y2MSA090VIbv65pT/l7zLdF+R63e/tJLa07+qW8r
	 QSX00how90lMfTtCsbh9kt1oMsnwO0Pxb3dtSb3rYJbZIfiI8TrPqHkD59GmXLKKXXXmO
	 N5rPviUQdrBlmfVoDS6c4BNOIVeOcF2jGLWa8ytqirPNjg59rHGgZ5GT6TTDStyLhpabv
	 EWvpbkOB+cEz1AhOQThKFMOgTyUJLlshydiOWDNcIFsq360hvW3bfC0A1xM33JSyVq1WM
	 cqop1Uv6QAJCzz2/f4/B3J2bPl2+1H0uvJC7PGKjsF55ciWiW1Ccv10DLE17xZAQiZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEXMMpNK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC45606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEXMMpNK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 772361F00936;
	Wed, 16 Dec 2026 15:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435762;
	bh=u8yzfDNBhKXp97rCXbl1JNvHuwSFFj/lJYSlVxJsQ7U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QEXMMpNKmifdt/TlPK14r786/Ij1jer95sZ8lNoq69E6L12Uj8fCY65oebxVt+qyI
	 TJzDUVjdwjRc1QgTS2SeXfAv0cWsa/b8oSRHfrKa7Ded5Xfp50Y7TdIAhOCAmhEIwd
	 aEvE8MCa//jzsYTOgZKAQSauO61Ewq9n8P+b2IrEFt1CQNN4rO0KPmX4PonTWikBIf
	 yfDiQvRQK1Rv9K4DR9chlF6CF4Y+j23JvLLQZgrn63Ij+NHeBTSI01ZTKX//NwDUeZ
	 emYRJTt8XPq6SAGuzbrZcK25i4Y2s7fZAxTG2xCf+pCDXvSmt+8oCBU198ndVG3mWM
	 2Eb42jOWlCOkQ==
Subject: Re: [PATCH net RESEND 2/4] rxrpc: Fix call not being disconnected
 after being aborted in recvmsg
From: netdev-bot+sashiko@kernel.org
To: ihopenre@gmail.com
Cc: dhowells@redhat.com, marc.dionne@auristor.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, netdev@vger.kernel.org, linux-afs@lists.infradead.org
Date: Wed, 16 Dec 2026 15:42:41 +0000
Message-ID: <179743576106.3136.16927504792194823390@kernel.org>
In-Reply-To: <20261212174130.138-3-ihopenre@gmail.com>
References: <20261212174130.138-3-ihopenre@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] rxrpc: aborting outside I/O thread in rxrpc_verify_data() races
  and breaks fix
- [Low] The commit message gets the pre-fix behaviour wrong.

--

rxrpc: Fix call not being disconnected after being aborted in recvmsg

When the security class rejects a received DATA packet, the call is
aborted from rxrpc_verify_data(). That function runs in recvmsg() or
rxrpc_kernel_recv_data() context, not in the I/O thread. This patch
makes rxrpc_verify_data() poke the call once it has been completed, so
that the I/O thread disconnects it.

> The completed call therefore stays attached to its connection channel
> until one of its timers happens to fire.  Closing the socket does not
> help as rxrpc_propose_abort() ignores calls that are already complete.

[Severity: Low]
Is this description of the behaviour before the fix accurate? From what
I can see, a timer firing doesn't disconnect a call that has already
completed.

rxrpc_call_timer_expired() only pokes the call if it isn't complete yet:

net/rxrpc/call_object.c:rxrpc_call_timer_expired() {
    ...
	if (!__rxrpc_call_is_complete(call)) {
		trace_rxrpc_timer_expired(call);
		rxrpc_poke_call(call, rxrpc_call_poke_timer);
	}
}

The only place a call gets disconnected is the out: label of
rxrpc_input_call_event(). That code runs only when the I/O thread
processes the call, either because of a poke or because a packet
arrived for it:

net/rxrpc/call_event.c:rxrpc_input_call_event() {
    ...
out:
	if (__rxrpc_call_is_complete(call)) {
		timer_delete_sync(&call->timer);
		if (!test_bit(RXRPC_CALL_DISCONNECTED, &call->flags))
			rxrpc_disconnect_call(call);
    ...
}

rxrpc_send_abort_packet() and rxrpc_release_call() don't poke the call
either.

So before this patch, the call would seem to stay on its channel until
some unrelated I/O thread event touched it, not until a timer fired. If
the peer sends nothing more after the bad DATA packet, the call
apparently never gets disconnected. That would make the leaked client
conn and the BUG on endpoint destruction persistent and reliably
reachable.

The code change looks correct. Could the commit message say that the
call stays attached indefinitely, rather than until a timer fires?

[ ... ]

> diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
> --- a/net/rxrpc/recvmsg.c
> +++ b/net/rxrpc/recvmsg.c
> @@ -191,6 +191,11 @@ static int rxrpc_verify_data(struct rxrpc_call *call, struct sk_buff *skb)
>  	call->rx_dec_bsize = 0;
>  	call->rx_dec_offset = 0;
>  	call->rx_dec_len = 0;
> +	/* If the security class aborted the call, we did that outside of the
> +	 * I/O thread, so get the I/O thread to disconnect the call.
> +	 */
> +	if (rxrpc_call_is_complete(call))
> +		rxrpc_poke_call(call, rxrpc_call_poke_abort);
>  	return ret;
>  }
>  

[Severity: High]
This poke depends on rxrpc_call_is_complete() still being true at this
point. The abort it reacts to was done by rxrpc_abort_eproto() calling
rxrpc_abort_call() directly from recvmsg() or
rxrpc_kernel_recv_data() context. Nothing serialises that against
local->io_thread, so can the call state change under us here?

rxrpc_abort_call() goes through rxrpc_set_call_completion(). That does
an unlocked check of __rxrpc_call_state() and then plain stores to
call->abort_code, call->error, call->completion and call->_state. This
is only safe if the I/O thread is the only writer.

While recvmsg is verifying one DATA packet, the I/O thread can be
receiving the next one for the same call. If that packet has
RXRPC_LAST_PACKET set, rxrpc_input_data_one() ends up in
rxrpc_end_rx_phase():

net/rxrpc/input.c:rxrpc_end_rx_phase() {
    ...
	case RXRPC_CALL_SERVER_RECV_REQUEST:
		rxrpc_set_call_state(call, RXRPC_CALL_SERVER_ACK_REQUEST);
		call->expect_req_by = KTIME_MAX;
    ...
}

Suppose the I/O thread reads the state before recvmsg stores
RXRPC_CALL_COMPLETE. It then overwrites the completed state with
RXRPC_CALL_SERVER_ACK_REQUEST, the new rxrpc_call_is_complete() check
is false, and the poke is skipped. Even if the poke happened first,
rxrpc_input_call_event() would find an incomplete call at the out:
label and would not call rxrpc_disconnect_call(). Either way the
aborted call stays on its channel, which is the leak this patch is
meant to fix.

A client call in RXRPC_CALL_CLIENT_RECV_REPLY has a similar race. The
same last packet makes the I/O thread call rxrpc_call_completed()
while recvmsg calls rxrpc_set_call_completion() with
RXRPC_CALL_LOCALLY_ABORTED. Both sides can pass the COMPLETE check.
The completion fields can then be torn, or the call can be reported as
RXRPC_CALL_SUCCEEDED with error 0 even though the reply failed
verification. Presumably rxrpc_disconnect_client_call() would then
also schedule a final ACK for it.

For service calls, rxrpc_abort_call() also sends the ABORT through
rxrpc_send_abort_packet() from this context. That does an unlocked
read-modify-write of conn->tx_serial in rxrpc_get_next_serial() and
updates call->tx_backoff. Both race with the I/O thread transmitting
on the same connection, so serial numbers could be duplicated or
skipped.

Would it be better to fix this at the source and have the
verification failure path hand the abort to the I/O thread with
rxrpc_propose_abort(), as rxrpc_do_sendmsg(), rxrpc_kernel_abort_call()
and rxrpc_release_calls_on_socket() already do? That sets
call->send_abort and pokes the call. Completion, the ABORT packet and
the disconnect would then all happen in local->io_thread, and recvmsg
could still return -EPROTO to the caller. Or is there a reason the
abort has to complete synchronously here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212174130.138-1-ihopenre%40gmail.com
