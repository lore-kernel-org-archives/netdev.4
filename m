Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779097;
	b=FNW7wzuI/pI3UIJAjsCsthqLCs4aozTmVD3aWrgAlVdifg858j3Uv04eAOP8yHs/K1wu
	 dcrNqXyoUnNupGrEkBUEK+GRTFCtdwT1ZL4K8pd0PrlZA3wGAo5VxUKyaFEGY4a6AOMBs
	 akR5feRsRV/E1QT/d+RBEAvlP+SoQjUzaDJCi0QEeeJzBTrtx+RurZA2Y6DJBr46eSS3o
	 VWOilpqIqaZd3eaY3hi7SEIBIfrt7lpiugXAMWmmeGldKoFHCeKYjdAmH1dCxtjthQ1qL
	 Z3brsRNv/xsZGfpMelix3gubap+OD2R//tFDdUclMX8IkF1m6CT1ySdsInl7G4oKguA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779097;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0YUsg5UQjGlKImVGehgMiGoyAVAwulPBqrdvImKPZdM=;
	b=n5C//1AJlVfIjXq7UW/A+u7kzv4L2yaEXypBhlbqfQ1N/S9m4rwpsDfGxZKL/3HV+Wr4
	 IP0RZlK/IUQi6Tr4Cdv8SFqYSBB9g6alsFXUq10e+MV/Qzb5xk8DIkevIPAJ7bLoYWxBC
	 bh1RuxPsE5ta8FxKFRIjqyhyiF1nRbsc+jQt30BBHRoLlMOX5VBhqqf3NmTvGAQ0U9vQT
	 nqfx9jtrQ9HjWjGFShQSEZ85LAC+z85j4gDfJr17X986m4WVDc4JEM2V0+OP4i/XFckC4
	 8tkyqkj/Q1IYFEaPBDpBEN/PW8WgB9oPdCyQyjJW1azSzK9YZ6pAi4FF8N7zbh6MeRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PohIU2pR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D362606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 04:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PohIU2pR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C817B1F000C4;
	Fri,  1 Jan 2027 04:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779097;
	bh=0YUsg5UQjGlKImVGehgMiGoyAVAwulPBqrdvImKPZdM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PohIU2pRmnWeMSieCQzowR4RJk5NiuHdJSh1U53ogHFPIqLnQRqwSCey5Pjv93NcJ
	 k8QxEEWpLdstcshBRo0H0NEn3Tr68he5lrPP+ZP7pV7U37krD2XQHXDxPuy2i6ZA/C
	 o7jZazgqVTaNpW4Qkn6EZPs7cihUrjoGbx4hmXt494lH15Jq3hKR2EDxo3AIm7v3+R
	 h5dnchIW85bOBeZIvWxTT6ScPlO851witHBz8edIgINg7lD/hDuEo1t86yvAsCMqdK
	 Ln3idlL0b30CcpIhwsyfoZ9XVzJLjc7H1km3bvbK0BMIieVBy6bJq7+9Fj0gVDcpGb
	 12yRU1sP7FQqw==
Subject: Re: [BUG] rxrpc: RXRPC_UPGRADEABLE_SERVICE self-aborts upgraded calls
 with RX_PROTOCOL_ERROR (-5) on INITIAL_PING
From: netdev-bot+sashiko@kernel.org
To: troy@7el.us
Cc: dhowells@redhat.com, marc.dionne@auristor.com,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 04:51:36 +0000
Message-ID: <179877909636.2435140.9546362685989715808@kernel.org>
In-Reply-To: <azLndwON40GMvWAD@false>
References: <azLndwON40GMvWAD@false>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix has no effect on the failing path.
- [High] The rxrpc_eproto_reupgrade self-abort of the first upgraded call
  stays reachable without any INITIAL_PING.
- [Medium] Server applications are still told the pre-upgrade service ID
  for an upgraded call, contrary to…
- [Medium] Packet builders for one connection take the wire serviceId
  from two different sources, and the patch leaves that split in place.
- [Low] The commit message has no Signed-off-by: line, so the patch
  cannot be applied as submitted.
- [Low] Step 6 of the commit message says rxrpc_input_packet_on_conn()
  "aborts the connection" when the PING_RESPONSE carries the old service…
- [Low] The patch makes call->dest_srx.srx_service change value on a call
  that is already visible to lockless readers.

--

rxrpc: RXRPC_UPGRADEABLE_SERVICE self-aborts upgraded calls with RX_PROTOCOL_ERROR (-5) on INITIAL_PING

This commit initializes call->dest_srx.srx_service from conn->service_id
instead of the incoming wire header in rxrpc_incoming_call(). The intent is
for the server's early ACK and PING packets to carry the upgraded service ID,
so that the client's PING_RESPONSE is no longer rejected with
rxrpc_eproto_reupgrade.

> 6. When the server receives the client's PING_RESPONSE ACK,
>    rxrpc_input_packet_on_conn() (net/rxrpc/io_thread.c:340-344) sees
>    sp->hdr.serviceId (0x0034) != conn->service_id (0x09c7) with
>    RXRPC_CONN_PROBING_FOR_UPGRADE unset, and aborts the connection with
>    RX_PROTOCOL_ERROR (-5, rxrpc_eproto_reupgrade):

[Severity: Low]
Is "aborts the connection" accurate here? The code appears to generate a
call-level abort when the PING_RESPONSE carries the old service ID:

rxrpc_input_packet_on_conn()
  rxrpc_protocol_error()
    rxrpc_direct_abort()
      skb->mark = RXRPC_SKB_MARK_REJECT_ABORT;

rxrpc_reject_packet() in net/rxrpc/output.c then keeps the non-zero
callNumber from the packet, and only clears it for the other mark:

	case RXRPC_SKB_MARK_REJECT_CONN_ABORT:
		whdr.callNumber	= 0;
		fallthrough;
	case RXRPC_SKB_MARK_REJECT_ABORT:

Could step 6 say that the call is aborted instead?

> Suggested Fix
> =============
> 
> Initialize call->dest_srx.srx_service from conn->service_id in
> rxrpc_incoming_call() (net/rxrpc/call_object.c):

[Severity: Low]
The commit message ends here without a Signed-off-by: line, so the patch
can't be applied as submitted. Could one be added?

There is also no Fixes: tag, although a reproducible, user-visible failure is
described. Would this one be right?

Fixes: 4722974d90e0 ("rxrpc: Implement service upgrade")

That commit introduced server-side upgrade, but please confirm that it is the
correct target.

The text reads as a bug report ending in "Suggested Fix" rather than as a
changelog. It lists where the problem was reproduced, but doesn't say whether
the patched kernel was tested. Could that be stated?

> diff --git a/net/rxrpc/call_object.c b/net/rxrpc/call_object.c
> index 817ed9acb91e6..d2fa8daa53845 100644
> --- a/net/rxrpc/call_object.c
> +++ b/net/rxrpc/call_object.c
> @@ -450,7 +450,7 @@ void rxrpc_incoming_call(struct rxrpc_sock *rx,
>  
>  	rcu_assign_pointer(call->socket, rx);
>  	call->call_id		= sp->hdr.callNumber;
> -	call->dest_srx.srx_service = sp->hdr.serviceId;
> +	call->dest_srx.srx_service = conn->service_id;

[Severity: High]
Does the value stored here in rxrpc_incoming_call() survive until the first
ACK or PING is sent?

The DATA skb that created the call still has the old ID in sp->hdr.serviceId.
rxrpc_new_incoming_call() queues that same skb to the call right after this
function returns, and the I/O thread then processes it:

rxrpc_new_incoming_call()
  rxrpc_incoming_call()            <- srx_service = upgraded ID
  rxrpc_queue_rx_call_packet()

rxrpc_input_call_event()
  rxrpc_input_call_packet()        <- srx_service = old ID again
  rxrpc_send_initial_ping()

The overwrite is at the top of rxrpc_input_call_packet() in
net/rxrpc/input.c, with no check for a service call:

	if (sp->hdr.serviceId != call->dest_srx.srx_service)
		call->dest_srx.srx_service = sp->hdr.serviceId;

rxrpc_fill_out_ack() in net/rxrpc/output.c then builds both the requested ACK
and the initial ping from the reverted field:

	whdr->serviceId = htons(call->dest_srx.srx_service);

The client would still answer with the old ID, and
rxrpc_input_packet_on_conn() would still reject that PING_RESPONSE with
rxrpc_eproto_reupgrade.

Should the overwrite be limited to client calls, which still need it to learn
of the upgrade?

Using call->conn->service_id in the ACK and ABORT builders would be another
option, but that alone leaves the service ID reported by recvmsg() wrong.

[Severity: High]
Can the first upgraded call still abort itself without any initial ping being
involved?

Once rxrpc_new_incoming_connection() has upgraded conn->service_id,
rxrpc_input_packet_on_conn() in net/rxrpc/io_thread.c rejects every client
packet that still carries the original ID:

	if (sp->hdr.serviceId != conn->service_id) {
		int old_id;

		if (!test_bit(RXRPC_CONN_PROBING_FOR_UPGRADE, &conn->flags))
			return rxrpc_protocol_error(skb, rxrpc_eproto_reupgrade);

RXRPC_CONN_PROBING_FOR_UPGRADE is only set in rxrpc_activate_channels(), on
client connections, so a service connection always takes the reject path.

A client keeps using the original ID until it receives a packet showing the
upgrade. Two cases seem to reach this check:

  - a request spanning several DATA packets, where seq 2 is sent before any
    server ACK has been seen and isn't coalesced into a jumbo packet with
    seq 1

  - a retransmission of DATA seq 1 after the server's early ACKs were lost

Correcting the service ID in the server's ACKs can't help with either case,
because these packets are sent before the client sees such an ACK.

rxrpc_reject_packet() echoes the old service ID in the ABORT, so a client that
hasn't seen the upgrade accepts it and the call fails with -ECONNABORTED. The
ABORT is sent with securityIndex 0, so this applies to connections with
security index 0. On a secured connection the rejected packet is dropped and
has to be retransmitted.

Would it be better for the server side to accept conn->orig_service_id on an
upgraded service connection, at least until the client is seen using the new
ID? That would also cover the PING_RESPONSE case.

[Severity: Medium]
Is the upgraded service ID ever reported to the server application?

Documentation/networking/rxrpc.rst says that an upgrade "will be reflected in
msg_name obtained through recvmsg() when the request data is delivered to
userspace".

rxrpc_recvmsg() in net/rxrpc/recvmsg.c takes msg_name from the field being
changed here:

	memcpy(msg->msg_name, &call->dest_srx, len);

and rxrpc_kernel_recv_data() returns the same field to in-kernel users:

	*_service = call->dest_srx.srx_service;

For the first DATA packet of an upgraded connection,
rxrpc_input_call_packet() resets the field to the old ID before
rxrpc_input_data() queues the data for recvmsg(). A server dispatching on
srx_service would then treat the upgraded call as the old service, while its
DATA replies go out under the new ID.

The wrong msg_name was also reported before this patch, but the corrected
value doesn't last long enough to change that.

Could the next version check this behaviour, and could the changelog mention
that the field is visible to server applications? Changing only the ACK and
ABORT builders would leave this case broken.

[Severity: Medium]
Should the packet builders all take the service ID from the same place?

rxrpc_fill_out_ack() and rxrpc_send_abort_packet() in net/rxrpc/output.c use
the per-call copy:

	whdr->serviceId = htons(call->dest_srx.srx_service);
	pkt.whdr.serviceId = htons(call->dest_srx.srx_service);

while rxrpc_prepare_data_packet() uses the connection:

	whdr->serviceId = htons(call->conn->service_id);

This patch makes the two equal at call setup, but they diverge again once
rxrpc_input_call_packet() handles the first DATA packet.

If the server then sends a DATA reply, the client moves its conn->service_id
to the new ID. An ACK or ABORT sent before the server has processed a client
packet with the new ID still carries the old one, and the client's
rxrpc_input_packet_on_conn() rejects it:

	if (old_id != conn->orig_service_id &&
	    old_id != sp->hdr.serviceId)
		return rxrpc_protocol_error(skb, rxrpc_eproto_bad_upgrade);

That loses the ACK, or delays the client learning of the abort.

Would using call->conn->service_id in the ACK and ABORT builders keep these
consistent?

[Severity: Low]
Can this make the service ID visibly change on a call that lockless readers
can already see?

Preallocated service calls are added to rxnet->calls before they go live. On
an upgraded call, rxrpc_incoming_call() now stores the new ID, and
rxrpc_input_call_packet() writes the old ID back with a plain store while
processing the opening DATA packet. Before this patch the two values were
equal, so that second write didn't happen for the opening packet.

rxrpc_call_seq_show() in net/rxrpc/proc.c reads the field with a plain load
under rcu_read_lock() only, so a reader of /proc/net/rxrpc_calls could see the
upgraded ID and then the old one while conn->service_id is unchanged. KCSAN
might also report the access.

rxrpc_kernel_recv_data() and rxrpc_kernel_query_call_security() don't share a
lock with the writer either. That part predates this patch and matters for
later service ID changes.

Would limiting the packet-driven update in rxrpc_input_call_packet() to client
calls remove the new write?

>  	call->cid		= sp->hdr.cid;
>  	call->cong_tstamp	= skb->tstamp;
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/azLndwON40GMvWAD%40false
