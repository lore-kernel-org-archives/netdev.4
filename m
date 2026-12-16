Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435763;
	b=Ytglz9h/6K3S+57K/5ExuHrLXs9wzcYC2cdvoVrLPUz8+bh9scXmhhjCXwBn2JHsWtG3
	 T+YI4S7jP7mYffQM9+I/aqXHOKhYtWbnZp9BIt7CnzlxZUnqFypdZ9Qh7P64y/S05sIRh
	 SivU1AkJZ/kytJvUB0nzgdx4pQwx6amrawI6PnaoAoFRGtgt2tLRLhX3AHrpIBOY4s3lI
	 k6rs9HCL8AG8/IfAnFdOy/MTdWdC8JUwoFuPuLc+jj9OX/B69rg1pa+QAu2toxFyqjpwU
	 +2VMjkg5xRnBC9m3qVnUHA9xjNR6ovunVhi3hF9tPGCYxWxArrC4nk/AcIb5yCuq9Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435763;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BvCrxv+JXBciDD6tS5lXhYLqqsnTtWqKMWSeTkpU1kw=;
	b=On2JBVuGb9toV89puDeqEw1CRBtMAlrHczgNNOtG+3ewitzjcBE2W/flEoSIYC41LOii
	 kX+zd/JhmyqgUCI0GS0oPK0K6ufHomhKHzl1fAVXpMgSDG7LZlK2cB22g1kFoQLbJCXt+
	 4SfGvb5C2T1jPsiXbJwjBoaC5Gyrc8uGeuTrFW56uyU7R4qdRNeZp2dagBbaGqT0v+iQ4
	 DdurI7N1Ol6kXkKqSqoI5DNqrlNAxcWGzer2Qp6xlmCYY8CL+z1xB05CWyFTfm8h9afGx
	 50nL3WasPEgKi+8bK6TAgOXhAUxnaAPTKdwuQ0IOEGrhJ8hXq9dKB3t3/PDItSVA/2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lY/A1vDW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F37606A329
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lY/A1vDW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2D01F01562;
	Wed, 16 Dec 2026 15:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435763;
	bh=BvCrxv+JXBciDD6tS5lXhYLqqsnTtWqKMWSeTkpU1kw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lY/A1vDW3dUGBzh8MUjH2lNF6LJfBSEYwnKy71OSzd7cf4vY7KbgffsG5ndWfM1On
	 yOBkYyIV7IVq3B5DYi/CcG0OUqrijxCySNqq22BFmA0Qikzoop2aZq8Pg6LXBhhoHa
	 BBSD4ZG6fknkvxTi/yW59D6vJs31o3/YVqXBF7FIHScPVGHPtXq2YI4RFNIXWTL9DM
	 WDTj+a/FX+ddBMUnBM5EbyEGa+MCXagFtzCT+ueixx96QeR08OxP6R/F7qAOQdXPpm
	 kRL+ZUrzaydzMHJQyLAG2oVGT3fXESkAQiVJcB68Ei0035SaVPdF/jGXXSwHLVd4VD
	 LqE2XH3FfInOw==
Subject: Re: [PATCH net RESEND 3/4] rxrpc: Fix leak of conn ref if a CHALLENGE
 is queued for an aborted conn
From: netdev-bot+sashiko@kernel.org
To: ihopenre@gmail.com
Cc: dhowells@redhat.com, marc.dionne@auristor.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, netdev@vger.kernel.org, linux-afs@lists.infradead.org
Date: Wed, 16 Dec 2026 15:42:42 +0000
Message-ID: <179743576219.3136.15520853548174417194@kernel.org>
In-Reply-To: <20261212174130.138-4-ihopenre@gmail.com>
References: <20261212174130.138-4-ihopenre@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: a CHALLENGE can still be queued for an
  aborted conn and leak its conn ref, because the new put is only…

Pre-existing issues:
- [Low] The comment in rxrpc_do_process_connection()
  (net/rxrpc/conn_event.c:397-398) is wrong.
- [Low] The validate_challenge implementations disagree on what to return
  after aborting the connection.

--

rxrpc: Fix leak of conn ref if a CHALLENGE is queued for an aborted conn

This patch changes rxrpc_process_event() to drop the conn ref taken by
rxrpc_post_challenge() when it finds a queued CHALLENGE on a connection
that has already been aborted. Without it, a peer can leak a no-security
client conn with a single CHALLENGE. That can later hit the BUG() in
rxrpc_destroy_client_conn_ids().

> diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
> index ba7dcf120bd63..2533227d8cfee 100644
> --- a/net/rxrpc/conn_event.c
> +++ b/net/rxrpc/conn_event.c
> @@ -272,8 +272,14 @@ static int rxrpc_process_event(struct rxrpc_connection *conn,
>  	bool secured = false;
>  	int ret;
>  
> -	if (conn->state == RXRPC_CONN_ABORTED)
> +	if (conn->state == RXRPC_CONN_ABORTED) {
> +		if (sp->hdr.type == RXRPC_PACKET_TYPE_CHALLENGE) {
> +			/* Drop the ref obtained by rxrpc_post_challenge(). */
> +			sp->chall.conn = NULL;
> +			rxrpc_put_connection(conn, rxrpc_conn_put_challenge_input);
> +		}

[Severity: High]
Does this put cover every way a CHALLENGE skb can be left holding
sp->chall.conn? The put only runs if rxrpc_process_event() sees the skb,
and that only happens if the conn work item gets past
__rxrpc_use_local():

net/rxrpc/conn_event.c:rxrpc_process_connection() {
    ...
	if (__rxrpc_use_local(conn->local, rxrpc_local_use_conn_work)) {
		rxrpc_do_process_connection(conn);
		rxrpc_unuse_local(conn->local, rxrpc_local_unuse_conn_work);
	}
}

__rxrpc_use_local() is atomic_fetch_add_unless(&local->active_users, 1, 0),
so it fails for good once active_users reaches 0. The work item then
returns, and the CHALLENGE skb stays on conn->rx_queue with the conn ref
still held.

The only other place that drains conn->rx_queue is
rxrpc_clean_up_connection(). It only runs after the refcount reaches zero,
and the queued skb holds one of those refs. The conn can then never be
freed.

There seem to be two ways to get here. The first is the last socket close
landing before the workqueue runs conn->processor:

  rxrpc_input_conn_packet()
    ->validate_challenge()
    rxrpc_post_challenge()          <- takes conn ref
      rxrpc_post_packet_to_conn()   <- queues skb and conn work
  last socket close
    rxrpc_unuse_local()             <- active_users == 0, kthread_stop()
  rxrpc_process_connection()
    __rxrpc_use_local() fails       <- skb and conn ref stranded

The second is active_users already being 0 while rxrpc_io_thread() is
still running. Its loop keeps going while local->rx_queue is non-empty and
only then checks should_stop. The UDP socket also stays open until
rxrpc_destroy_local(). A CHALLENGE handled in that window is posted the
same way, and the conn work then fails __rxrpc_use_local().

For RXRPC_SECURITY_NONE conns, none_validate_challenge() aborts the conn
and returns true. If a remote CHALLENGE arrives around the client's last
close, it still leaks a ref on an aborted conn, which is the case the
subject line describes. rxkad and RxGK CHALLENGEs that race with socket
close leak the same way.

The leaked conn keeps its refs on the local, peer, bundle and key. If it
still holds its ID, it can reach the same BUG() quoted in the commit
message:

  rxrpc_destroy_local()
    rxrpc_purge_client_connections()
      rxrpc_destroy_client_conn_ids()

The later patch "rxrpc: Fix release of the ID of a client conn displaced
from its bundle" releases the ID at unbundle time, but it doesn't touch
conn_event.c. The leaked conn stays on rxnet->conn_proc_list, so netns
teardown in rxrpc_destroy_all_connections() would hit:

	ASSERT(list_empty(&rxnet->conn_proc_list));

Otherwise it would wait forever in wait_var_event(&rxnet->nr_conns, ...).

Should sp->chall.conn also be dropped when a CHALLENGE skb leaves or is
stuck on conn->rx_queue without going through rxrpc_process_event()? Two
possible ways would be to drain the queue and drop CHALLENGE refs when
__rxrpc_use_local() fails, or to have the rx_queue purge release
sp->chall.conn.

>  		return -ECONNABORTED;
> +	}

[Severity: Low]
This isn't a bug introduced by this patch, but the comment on the loop in
rxrpc_do_process_connection() gets the ownership of these refs wrong:

	/* go through the conn-level event packets, releasing the ref on this
	 * connection that each one has when we've finished with it */
	while ((skb = skb_dequeue(&conn->rx_queue))) {
		rxrpc_see_skb(skb, rxrpc_skb_see_conn_work);
		rxrpc_process_event(conn, skb);
		rxrpc_free_skb(skb, rxrpc_skb_put_conn_work);
	}

RESPONSE packets are queued by rxrpc_post_packet_to_conn(), which only
takes an skb ref, so not every queued packet holds a conn ref. Only
CHALLENGE skbs carry one, in sp->chall.conn.

The loop itself doesn't drop any conn ref either. That happens inside
rxrpc_process_event(), including in the new branch above.

Could this comment be updated? As written, it hides the fact that skipping
this loop leaves the CHALLENGE refs behind.

[Severity: Low]
This is a pre-existing issue, but the validate_challenge implementations
return different values after an abort. rxkad_validate_challenge()
returns false after every rxrpc_abort_conn(), whereas:

net/rxrpc/insecure.c:none_validate_challenge() {
	rxrpc_abort_conn(conn, skb, RX_PROTOCOL_ERROR, -EPROTO,
			 rxrpc_eproto_rxnull_challenge);
	return true;
}

The only caller, rxrpc_input_conn_packet(), treats true as a signal to go
on to rxrpc_post_challenge():

		if (!conn->security->validate_challenge(conn, skb))
			return false;
		return rxrpc_post_challenge(conn, skb);

So for a no-security conn, the first CHALLENGE always takes a conn ref and
is queued to conn->rx_queue. That happens even though rxrpc_no_security
has neither .respond_to_challenge nor .challenge_to_recvmsg. If false were
returned, rxrpc_reject_packet() would quietly drop the packet.

The return true came from commit fd579a2ebbe4 ("rxrpc: Fix return from
none_validate_challenge()"). That commit says true "indicates the source
packet should simply be discarded", which no longer matches what the
caller does.

This patch keeps the queuing and absorbs the extra ref here. It relies on
RXRPC_CONN_ABORTED being terminal so that the NULL ->respond_to_challenge
is never called.

Should none_validate_challenge() return false instead? The put added here
would still be needed for rxkad and RxGK, where a peer ABORT can arrive
between the post and the work item running.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212174130.138-1-ihopenre%40gmail.com
