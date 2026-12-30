Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602351;
	b=I8CoC/C1Efz47miuA+5C24/t0EgIBsDjli9/x5ybVxpr0fdknB5DRLR76KU0rnVGM/qV
	 Ude5LlStGG6nIfeI+Mq+8l/LTMZENnXAGIjW3X22LIZcn2Chh7rS0QPwdI6Q+B3umJTl5
	 h2tqiXd4i3vNvYTmyqI5F3EdCudXwIv4Dyuz4F+MMzvNOZfyPJyEMi/NNMVB1MeE1ciY4
	 9s6RrXtdYRoo4HVu5vrsTbbodB0PFSMnt8oF4GTZOzzprtuUwRwFGJzMcZhW+EhLuJFyC
	 GvDeRsd2M9BBMBBt7+Tehmsl5SnEoUadrvhNFOI/btXDudWy5l7K46lypbbUeYffgIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602351;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PYMe4ZIuWb3mJK2/PwKYwWA3jAEa4ZKl5PYKra3Saqk=;
	b=U+jFPVURLi8ysvSvwZWYqAYCVExp/Kf8Lm4EyQOwD7UHA/GGsGCgLf+jyMxNq3rkpC9Y
	 t484vhKCUWAN+cBEF3EUYr3dQVI8bfPgyuhIxNd42ONdEzbsjWqMDAUPdbIMjHnx0BfTd
	 3ff85CfN6yvXEvoHG+s7xiCJpRJ/KeRdTgYu/UgdCm9SyuGnwpMZH3uFaAZNYBTL7Jiu+
	 r5/Hwr/elAPVScG6Xlep2xNte6XO9CRyDwN6q8O09Fr4+JZf4zGg22AxLobEyr/cxMyqc
	 YH0e9piTQi7xAUC6y7Xah92p7m81xaGzMTP4GPj57ZKEhf8UnB2NzSDTdbw4yXp2Btw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDbC5rUb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0E1606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 03:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDbC5rUb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0251F000DA;
	Wed, 30 Dec 2026 03:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798602351;
	bh=PYMe4ZIuWb3mJK2/PwKYwWA3jAEa4ZKl5PYKra3Saqk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UDbC5rUbwXnBNow5dwxyf/NTwJdj3UbZeZeV9DCz6hCUsHPgG9xO0mnuk3ER2Wqga
	 L4JGrTh/WA4uAGSHaZqE9uogr/uHY/M6iJ8lAbFWLUA4f2NXX1iVNvth/q7JvROVsL
	 65CJLKyd6fD8toqewgPQGHdk/BL23suK4vpNA35DBZqLSsfA+m4QSqIhk9mKzfwBQg
	 XFp6jdQEhsm7UV/9sVPGAew3vkoJbIOegdOCqRP2RdxHo1yeKYRe2RHYWyN+EwsD1V
	 cKIfcMZt+istZpqSKNQzvZrokNwcxKCJGczrnYs9hsOXv6EAIfKkOJPC67MBQlCy3h
	 WXIKNF9OCRxzw==
Subject: Re: [PATCH net v3] tipc: reject message whose source address is local
 node's address in tipc_rcv()
From: netdev-bot+sashiko@kernel.org
To: tung.quang.nguyen@est.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com
Date: Wed, 30 Dec 2026 03:45:50 +0000
Message-ID: <179860235009.2435140.9124816377357532639@kernel.org>
In-Reply-To: <20261229024908.69105-1-tung.quang.nguyen@est.tech>
References: <20261229024908.69105-1-tung.quang.nguyen@est.tech>
X-sashiko-severity: Critical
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

Critical: 1 · High: 4 (1) · Medium: 4 (3) · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Critical] The new source checks in tipc_msg_validate_src_addr() and
  tipc_node_bc_rcv() compare only msg_orignode(hdr) ==…
- [High] The patch consumes sequenced link packets with a local source
  address but does not advance l->rcv_nxt.
- [High] In tipc_link_tnl_rcv(), a bundle dequeued from
  l->failover_deferdq whose inner message has an invalid source is freed…
- [High] The rerouted-message exemption in tipc_msg_validate_src_addr()
  is also applied to messages received on the broadcast link, although…
- [Medium] The commit message and the comments in tipc_link_input() and
  tipc_link_tnl_rcv() say that a reassembled message with a local…
- [Medium] The commit message says discarded TUNNEL_PROTOCOL messages
  leave l->rcv_nxt, l->rcv_unacked and l->drop_point unchanged, and…
- [Medium] When a bundle recovered from a fragmented failover tunnel
  message contains an inner message with an invalid source,…
- [Medium] tipc: missing break after invalid_src in tipc_link_input()
  wastes allocations
- [Low] The new kernel-doc line for tipc_link_tnl_rcv() says
  '@invalid_src: source address of the skb is local node's address'.
- [Low] The comment in tipc_msg_validate_src_addr() misdescribes the
  exemption.
- [Low] tipc: link receive stats incremented before invalid_src drops
  packets

Confirmed issues, not fixed yet:
- [Low] The commit message understates the impact of the bug.

Disputed issues:
- [High] The new source check runs when a packet arrives, but
  NAME_DISTRIBUTOR messages are applied later from n->bc_entry.namedq by…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  tipc_link_input() ignores the return value of tipc_data_input() for…
- [Medium] This problem wasn't introduced by this patch, but
  tipc_link_input() treats a bundle extraction failure as normal…
- [Medium] This problem wasn't introduced by this patch, but when
  tipc_msg_extract() fails for a non-fragmented failover message,…
- [Medium] This problem wasn't introduced by this patch, but
  tipc_node_bc_rcv() and tipc_node_bc_sync_rcv() call…

--

tipc: reject message whose source address is local node's address in tipc_rcv()

This patch rejects messages received from remote nodes whose source address
is the local node's address. It adds checks in tipc_rcv() and
tipc_node_bc_rcv(), and also checks the inner messages of TUNNEL_PROTOCOL,
MSG_BUNDLER and MSG_FRAGMENTER packets at the link layer. Rerouted named
messages are exempt from the check.

> In the case of a WITHDRAWAL message, it can call kfree_rcu() on
> a publication that is still linked to a local socket through
> binding_sock.

[ ... ]

> - Discarding TUNNEL_PROTOCOL and MSG_BUNDLER messages from genuine
>   senders, along with their inner messages, at the link layer if any
>   inner message's source address belongs to the local node. This
>   prevents the outer messages from changing l->rcv_nxt, l->rcv_unacked,
>   or l->drop_point. The same exemption for genuine rerouted messages
>   also applies.

[Severity: Medium]
Is this accurate for fragmented tunnel messages?

tipc_link_tnl_prepare() fragments failover messages that do not fit the
tunnel MTU when the peer supports TIPC_TUNNEL_ENHANCED. If the reassembled
message has a local source address, tipc_link_tnl_rcv() in net/tipc/link.c
does this:

	if (!link_is_bc_rcvlink(l))
		return tipc_link_fsm_evt(l, LINK_FAILURE_EVT);

That resets the unicast tunnel link in the middle of the failover.
invalid_src also stays false on this path, so tipc_link_rcv() still
advances l->rcv_nxt.

The commit message only mentions a link reset for MSG_FRAGMENTER. Could it
describe the tunnel case as well?

[ ... ]

> Note that all the above checks are applied to message fields set by
> genuine senders, not to fields set by unprivileged senders crafting
> messages that TIPC receivers cannot handle.

[Severity: Low]
This isn't a code bug, but could the commit message state the impact and the
threat model more directly?

In tipc_update_nametbl() in net/tipc/name_distr.c, the WITHDRAWAL branch
calls kfree_rcu(p, rcu) while p->binding_sock can still be linked on
tsk->publications. tipc_sk_withdraw() later walks that list, so this is a
use-after-free that a remote peer can trigger. The text only says
"unexpected consequences".

The "genuine senders" wording is also unclear. named_prepare_buf() always
sets orignode to the sender's own address, so a correctly behaving peer would
not send a NAME_DISTRIBUTOR message carrying the receiver's address.

> diff --git a/net/tipc/link.c b/net/tipc/link.c
> index ce6739d6cbba6..44159b848334f 100644
> --- a/net/tipc/link.c
> +++ b/net/tipc/link.c
> @@ -1294,26 +1294,60 @@ static bool tipc_data_input(struct tipc_link *l, struct sk_buff *skb,

[ ... ]

> -		while (tipc_msg_extract(skb, &iskb, &pos))
> -			tipc_data_input(l, iskb, &tmpq);
> -		tipc_skb_queue_splice_tail(&tmpq, inputq);
> +		while (tipc_msg_extract(skb, &iskb, &pos)) {
> +			if (unlikely(*invalid_src)) {
> +				kfree_skb(iskb);
> +				continue;
> +			}
> +
> +			if (!tipc_msg_validate_src_addr(l->net, iskb)) {
> +				/* Drop all inner iskb */
> +				*invalid_src = true;
> +				kfree_skb(iskb);
> +				continue;
> +			}
> +			__skb_queue_tail(&innerq, iskb);
> +		}

[Severity: Medium]
Is there a reason to keep extracting after the first invalid inner
message in tipc_link_input()?

Once *invalid_src is true the whole bundle is going to be dropped, but
the continue sends the loop back to tipc_msg_extract(). For each
remaining inner message that does a GFP_ATOMIC tipc_buf_acquire(), a
copy and a tipc_msg_validate(), and the result is then freed straight
away at the top of the loop.

A bundle can carry many small messages, and all of this runs in softirq
context with a lock held: le->lock or the node write lock for unicast,
and tipc_bcast_lock() for broadcast. As l->rcv_nxt is not advanced for a
rejected bundle, each retransmission from the peer repeats the work.

Could the loop stop at the first invalid message instead?

	*invalid_src = true;
	kfree_skb(iskb);
	kfree_skb(skb);
	break;

The outer skb has to be freed explicitly in that case, because
tipc_msg_extract() only frees it when it returns false. The
unlikely(*invalid_src) check at the top of the loop could then go away.

[Severity: Medium]
This is a pre-existing issue, but can this loop in tipc_link_input() lose the
tail of a bundle when extraction fails?

tipc_msg_extract() returns false at the normal end of a bundle, and also when
the atomic allocation fails or an inner message does not validate:

net/tipc/msg.c:tipc_msg_extract() {
    ...
	*iskb = tipc_buf_acquire(imsz, GFP_ATOMIC);
	if (!*iskb)
		goto none;
    ...
}

In the failure case the loop ends with *invalid_src false. The messages
extracted so far are delivered, and tipc_link_rcv() acknowledges the whole
bundle, so the remaining inner messages are not recovered.

> +
> +		if (likely(!*invalid_src)) {
> +			while ((iskb = __skb_dequeue(&innerq)))
> +				tipc_data_input(l, iskb, &tmpq);

[Severity: High]
This is a pre-existing issue, but does tipc_link_input() leak iskb here when
the inner message is itself a container type?

The return value of tipc_data_input() is ignored, and for these users it
returns false without queueing or freeing the skb:

net/tipc/link.c:tipc_data_input() {
    ...
	case MSG_BUNDLER:
	case TUNNEL_PROTOCOL:
	case MSG_FRAGMENTER:
	case BCAST_PROTOCOL:
		return false;
    ...
}

tipc_msg_validate() does not check msg_user(), so a peer can place such a
message inside a MSG_BUNDLER. The link advances normally afterwards, so this
can be repeated until memory is exhausted.

The tipc_data_input(l, skb, inputq) call for the reassembled MSG_FRAGMENTER
message has the same problem. Since this loop is being rewritten, could the
return value be checked and the skb freed?

> +
> +			tipc_skb_queue_splice_tail(&tmpq, inputq);
> +		} else {
> +			__skb_queue_purge(&innerq);
> +		}
> +
>  		return 0;
>  	} else if (usr == MSG_FRAGMENTER) {
>  		l->stats.recv_fragments++;
>  		if (tipc_buf_append(reasm_skb, &skb)) {
>  			l->stats.recv_fragmented++;
> +			if (!tipc_msg_validate_src_addr(l->net, skb)) {
> +				kfree_skb(skb);
> +				if (link_is_bc_rcvlink(l))
> +					return 0;
> +
> +				/* All fragments have valid source address but
> +				 * the reassembled message does not have the
> +				 * valid one. It could be due to memory
> +				 * issue during reassembly, reset the link.
> +				 */
> +				return tipc_link_fsm_evt(l, LINK_FAILURE_EVT);
> +			}

[Severity: Medium]
Is a memory issue really the explanation for this case in tipc_link_input()?

Only the outer fragment headers are checked before reassembly.
tipc_buf_append() strips each of them:

	skb_pull(frag, msg_hdr_sz(msg));

The reassembled orignode is therefore the inner header carried in the first
fragment's payload, and this is the first time it is inspected. A local
address here means the peer supplied it. The same comment appears in
tipc_link_tnl_rcv(), and the commit message uses the same reasoning.

The same condition is also handled in three different ways:

- bundles and unfragmented tunnel messages set invalid_src and leave
  l->rcv_nxt unchanged
- unicast reassembled messages advance l->rcv_nxt and reset the link
- broadcast reassembled messages are dropped silently with l->rcv_nxt
  advanced

Could the rationale be corrected and the handling made consistent?

>  			tipc_data_input(l, skb, inputq);
>  		} else if (!*reasm_skb && !link_is_bc_rcvlink(l)) {
>  			pr_warn_ratelimited("Unable to build fragment list\n");
> @@ -1336,9 +1370,10 @@ static int tipc_link_input(struct tipc_link *l, struct sk_buff *skb,
>   * @l: tunnel link
>   * @skb: TUNNEL_PROTOCOL message
>   * @inputq: queue to put messages ready for delivery
> + * @invalid_src: source address of the skb is local node's address

[Severity: Low]
This isn't a bug, but does this line describe the parameter correctly?

In tipc_link_tnl_rcv(), *invalid_src is an output. It refers to the inner
tunnelled or bundled message, or to a deferred failover packet, and not to
@skb. It also decides whether rcv_nxt and drop_point advance, and it stays
false on the reassembly path that detects the same condition.

tipc_link_input() gained the same parameter with no documentation. It reads
*invalid_src before writing it, so the caller has to initialize it to false.

>   */
>  static int tipc_link_tnl_rcv(struct tipc_link *l, struct sk_buff *skb,
> -			     struct sk_buff_head *inputq)
> +			     struct sk_buff_head *inputq, bool *invalid_src)
>  {
>  	struct sk_buff **reasm_skb = &l->failover_reasm_skb;
>  	struct sk_buff **reasm_tnlmsg = &l->reasm_tnlmsg;
> @@ -1361,7 +1396,13 @@ static int tipc_link_tnl_rcv(struct tipc_link *l, struct sk_buff *skb,
>  					    skb_queue_len(fdefq));
>  			return 0;
>  		}

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens to the failover
sequence when tipc_msg_extract() fails just above in tipc_link_tnl_rcv()?

If tipc_buf_acquire() fails, or the inner message is malformed, this branch
logs a warning and returns 0. invalid_src is false and l->drop_point is
unchanged, so tipc_link_rcv() advances l->rcv_nxt and acknowledges the outer
packet.

If the lost inner packet was the one expected at l->drop_point, later inner
packets take this path and are not delivered:

	if (unlikely(seqno != l->drop_point)) {
		__tipc_skb_queue_sorted(fdefq, seqno, iskb);
		continue;
	}

> +
>  		kfree_skb(skb);
> +		if (!tipc_msg_validate_src_addr(l->net, iskb)) {
> +			*invalid_src = true;
> +			kfree_skb(iskb);
> +			return 0;
> +		}

[ ... ]

> @@ -1392,10 +1446,14 @@ static int tipc_link_tnl_rcv(struct tipc_link *l, struct sk_buff *skb,
>  			continue;
>  		}
>  
> -		l->drop_point++;
> +		*invalid_src = false;
>  		if (!tipc_data_input(l, iskb, inputq))
> -			rc |= tipc_link_input(l, iskb, inputq, reasm_skb);
> -		if (unlikely(rc))
> +			rc |= tipc_link_input(l, iskb, inputq, reasm_skb,
> +					      invalid_src);

[Severity: Medium]
Can a retransmission recover here if iskb is a bundle that was reassembled
from a fragmented failover tunnel message?

When the last fragment arrives, tipc_buf_append() has already cleared
l->reasm_tnlmsg:

	*headbuf = NULL;
	return 1;

If tipc_link_input() then finds an invalid inner source in the bundle,
tipc_link_rcv() withholds l->rcv_nxt++ for the last fragment only. The
earlier fragments were already acknowledged, so the peer resends just the
last one. That retry fails in tipc_buf_append():

	if (!head)
		goto err;

tipc_link_tnl_rcv() then sees *reasm_tnlmsg as NULL and raises
LINK_FAILURE_EVT. Does this reset the tunnel link in the middle of the
failover?

> +
> +		if (!*invalid_src)
> +			l->drop_point++;
> +		if (unlikely(rc || *invalid_src))
>  			break;
>  	} while ((iskb = __tipc_skb_dequeue(fdefq, l->drop_point)));

[Severity: High]
Can l->drop_point get stuck in tipc_link_tnl_rcv() when a bundle taken from
l->failover_deferdq is rejected?

The queue can hold bundles whose inner messages were never validated, because
tipc_link_tnl_prepare() moves the failed link's deferred queue into it:

	skb_queue_splice_init(&l->deferdq, fdefq);

A possible sequence is:

  a tunnel packet delivers inner packet A, l->drop_point++
  the loop dequeues bundle B and sets *invalid_src = false
  tipc_link_input() frees B and sets *invalid_src = true
  l->drop_point stays at B and the loop breaks
  tipc_link_rcv() skips l->rcv_nxt++ for the packet that carried A

B has been freed at this point. If B was gap-acked on the old link, or its
carrier packet was already acknowledged, nothing resends it. Every later
inner packet then has seqno != l->drop_point and is parked in
failover_deferdq, while its outer packet is acknowledged.

The flag also describes B here, although tipc_link_rcv() applies it to the
current outer packet, whose own inner message was valid and delivered.
Before this patch, drop_point was incremented before processing.

[ ... ]

> @@ -1806,16 +1865,23 @@ int tipc_link_rcv(struct tipc_link *l, struct sk_buff *skb,
>  		}
>  
>  		/* Deliver packet */
> -		l->rcv_nxt++;
>  		l->stats.recv_pkts++;
> +		invalid_src = false;

[Severity: Low]
This is a minor accounting issue, but should packets rejected for an
invalid source address be counted in the link receive statistics?

The patch moves l->rcv_nxt++ in tipc_link_rcv() under the !invalid_src
check, but l->stats.recv_pkts++ still runs before tipc_link_tnl_rcv() or
tipc_link_input() has looked at the inner messages. A rejected packet is
therefore counted as received, and counted again on every retransmission
while l->rcv_nxt stays where it is.

tipc_link_input() has the same ordering:

- recv_bundles and recv_bundled are updated before the inner messages
  are checked, even if the whole bundle is then purged
- recv_fragmented is incremented just before
  tipc_msg_validate_src_addr() rejects the reassembled message

If these counters are meant to cover accepted traffic only, could the
increments move after the source address check? If counting rejected
packets is intentional, could the changelog say so?

[ ... ]

> +		if (likely(!invalid_src)) {
> +			l->rcv_nxt++;

[Severity: High]
Does the receive direction of the link stall when l->rcv_nxt is not advanced
in tipc_link_rcv()?

The skb has already been freed when invalid_src is set, and the link is a
reliable in-order stream. Every later packet is then blocked behind this
sequence number.

If the packet arrived in order, the peer resends the same content and it is
rejected again, until link_retransmit_failure() takes the link down.

If a bundle arrived out of order, it may not be recoverable at all:

  tipc_link_rcv() queues the bundle on l->deferdq, inner headers unchecked
  __tipc_build_gap_ack_blks() reports it to the peer as received
  the peer's tipc_link_advance_transmq() unlinks and frees it
  the gap is filled and the bundle is dequeued
  tipc_link_input() rejects it and sets invalid_src

The peer no longer has the packet, so it cannot retransmit it and its
retransmit failure check does not fire. No reset is requested on this side
either, because tipc_link_input() returns 0.

The new check in tipc_rcv() has a similar effect. It drops sequenced messages
before the link layer accounts for them, which leaves a gap that identical
retransmissions cannot fill.

The commit message lists the unchanged l->rcv_nxt as a benefit. Would it be
better to drop the payload but still advance l->rcv_nxt, or to reset the link
explicitly?

> +
> +			if (unlikely(++l->rcv_unacked >= TIPC_MIN_LINK_WIN))
> +				rc |= tipc_link_build_state_msg(l, xmitq);
> +		}

[Severity: Medium]
This is a pre-existing issue, but can the l->rcv_unacked update in
tipc_link_rcv() race with the broadcast receive path?

For unicast, tipc_rcv() holds the node read lock plus le->lock here.
tipc_node_bc_rcv() and tipc_node_bc_sync_rcv() in net/tipc/node.c only hold
the node read lock:

	tipc_node_read_lock(n);
	tipc_link_build_state_msg(le->link, &xmitq);
	tipc_node_read_unlock(n);

The two paths can run concurrently on the same unicast link:

CPU0 tipc_node_bc_rcv()              CPU1 tipc_rcv()->tipc_link_rcv()
  reads l->rcv_nxt for the ack
                                       l->rcv_nxt++
                                       ++l->rcv_unacked
  l->rcv_unacked = 0

The packet counted on CPU1 is not covered by the ack that CPU0 sends.
Concurrent builders can also race on l->snd_nxt_state and the statistics.
Should these two callers take le->lock as well?

[ ... ]

> diff --git a/net/tipc/msg.c b/net/tipc/msg.c
> index b0d52609b03d3..d279763a85bcf 100644
> --- a/net/tipc/msg.c
> +++ b/net/tipc/msg.c
> @@ -866,3 +866,34 @@ void tipc_skb_reject(struct net *net, int err, struct sk_buff *skb,

[ ... ]

> +/**
> + * tipc_msg_validate_src_addr - check if the source address of the skb is not
> + *                              local node' address (except the rerouted one)

[ ... ]

> +bool tipc_msg_validate_src_addr(struct net *net, struct sk_buff *skb)
> +{
> +	struct tipc_msg *hdr = buf_msg(skb);
> +	u32 self = tipc_own_addr(net);
> +
> +	if (unlikely(msg_orignode(hdr) == self)) {

[Severity: Critical]
Can a remote message with orignode 0 still get past this comparison in
tipc_msg_validate_src_addr() and reach the use-after-free?

Other parts of TIPC treat address 0 as the local node or as a wildcard:

net/tipc/addr.h:in_own_node() {
	return addr == tipc_own_addr(net) || !addr;
}

net/tipc/name_table.c:tipc_service_remove_publ() {
    ...
		if (p->key != key || p->sk.ref != sk->ref ||
		    (node && node != p->sk.node))
			continue;
    ...
}

For a NAME_DISTRIBUTOR message of type WITHDRAWAL with a valid prevnode and
destnode, and orignode 0:

tipc_rcv()
  tipc_msg_validate_src_addr()    0 == self is false, returns true
  tipc_named_rcv()                node = msg_orignode(hdr), which is 0
    tipc_update_nametbl()
      tipc_nametbl_remove_publ()  can match a local publication
      tipc_node_unsubscribe()     returns early, in_own_node() is true
      kfree_rcu(p, rcu)

The publication is freed while binding_sock and binding_node are still
linked. tipc_sk_withdraw(), __tipc_nl_list_sk_publ() and named_distribute()
can later walk those lists and dereference it. The type, range, port and key
needed for the match are distributed to peers for cluster scope bindings.

A PUBLICATION with orignode 0 also still inserts a binding attributed to the
local node. tipc_node_bc_rcv() uses the same explicit comparison and lets
orignode 0 through as well.

The v3 notes mention replacing in_own_node() with the explicit comparison.
Is that what leaves this case open?

> +		/* A genuine rerouted message sent by tipc_msg_lookup_dest()
> +		 * is a named message with data and it does not have error
> +		 * bit set. It has rerouted bit set to 1.
> +		 */

[Severity: Low]
This isn't a bug, but could this comment in tipc_msg_validate_src_addr() be
made more precise?

tipc_msg_lookup_dest() only looks up a destination and rewrites header
fields, it does not send anything. The error code and the reroute count are
both 4-bit fields rather than single bits:

	return msg_bits(m, 1, 21, 0xf);

msg_isdata() classifies the message user and does not check for a payload, so
"with data" is not quite right either.

There is also a typo in the kernel-doc summary above: "local node' address".

> +		if (msg_isdata(hdr) && msg_named(hdr) && !msg_errcode(hdr) &&
> +		    msg_reroute_cnt(hdr) == 1)
> +			return true;

[Severity: High]
Should this exemption in tipc_msg_validate_src_addr() apply to messages
received on the broadcast link?

The commit message limits it to rerouted messages received through a unicast
link. This function has no link argument though, and tipc_link_input() also
calls it for inner messages when l is the broadcast receive link.

A peer could broadcast a MSG_BUNDLER or MSG_FRAGMENTER whose outer orignode is
its own address, which passes the check in tipc_node_bc_rcv(). The inner
message could carry the receiver's address as orignode, type TIPC_NAMED_MSG,
no error code and a reroute count of 1:

tipc_node_bc_rcv()
  tipc_bcast_rcv()
    tipc_link_rcv()
      tipc_link_input()
        tipc_msg_validate_src_addr()   returns true
  tipc_node_mcast_rcv()
    tipc_sk_mcast_rcv()

tipc_sk_mcast_rcv() in net/tipc/socket.c then widens the lookup:

	if (onode == self)
		ua.scope = TIPC_ANY_SCOPE;

Does this let a remote sender reach sockets bound with TIPC_NODE_SCOPE?

> +
> +		return false;
> +	}
> +
> +	return true;
> +}

[ ... ]

> diff --git a/net/tipc/node.c b/net/tipc/node.c
> index d066fd95c2a35..d4fe1ab827306 100644
> --- a/net/tipc/node.c
> +++ b/net/tipc/node.c

[ ... ]

> @@ -2141,6 +2147,12 @@ void tipc_rcv(struct net *net, struct sk_buff *skb, struct tipc_bearer *b)
>  			return tipc_node_bc_rcv(net, skb, bearer_id);
>  	}
>  
> +	/* Discard messages whose source address belongs to local node
> +	 * and they are not rerouted messages
> +	 */
> +	if (!tipc_msg_validate_src_addr(net, skb))
> +		goto discard;

[Severity: High]
Is checking orignode only on arrival in tipc_rcv() enough for
NAME_DISTRIBUTOR messages?

They are applied later from n->bc_entry.namedq, and tipc_named_rcv() in
net/tipc/name_distr.c uses the address without checking it again:

	node = msg_orignode(hdr);

The local address can change in between. After the trial period,
tipc_disc_addr_trial_msg() only schedules the finalize work and already
accepts regular discovery, so a link can come up while tn->node_addr is
still 0:

  the peer sends a WITHDRAWAL with destnode 0 and orignode set to the
    pending trial address
  self is 0, so both checks in tipc_rcv() pass
  tipc_named_dequeue() leaves it queued until its named seqno is expected
  tipc_net_finalize() sets node_addr to the trial address, and
    tipc_named_reinit() updates the local publications to match
  the missing seqno arrives and the queued message is processed

At that point tipc_update_nametbl() can match a local publication,
tipc_node_unsubscribe() returns early, and kfree_rcu() runs with binding_sock
still linked. tipc_net_finalize_work() has to take rtnl_lock(), which can
lengthen the window.

Would it make sense to check orignode again in tipc_named_rcv() under
nametbl_lock?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229024908.69105-1-tung.quang.nguyen%40est.tech
