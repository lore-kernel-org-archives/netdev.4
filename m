Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465926;
	b=U9E5X1RwXs3GRtkL/YBR3cvU7vG5Rfq+O2XrxnEpZ3iGxv4TBricpqlzeENb4wLe/S6t
	 66bW1I3IajQEQe3FlqBAr5kE17gfK3oxF4SdEgnc10fVWvo8slL2XrPjQfkRp8SrxKUkb
	 KSlvm9zKhoeFnKkIwPzwwTSX6BUH42tYMkNhzoZA3TLf9Vei2xZrNjkjQXZFZ0wXSUoWR
	 MiUu/H1ed3F4FQxLTDeKhqf5/3RUo9JZhvj7UvWcotJx7LKvw3FeKeZhJA2fkeF/1aS6P
	 2uhBQL5M0PSCC9epVaO3rVrC++AVfv6lABLLdMSe76nK6XFwDtZQWzFKG9J28Bcz+rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465926;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xosm/bNhzTkCk/hYMazG/DXf85ZEMi1LNho3h83R0aE=;
	b=1wn68Ik9F1778eM/4IwoQiVtqI2F3weJtDOC0euwRUxQ25FUZhmj30QsuKpZ45biI73f
	 0mo/EGczhXH0+IS/J1gTfBtfIKqxV+IbzJVSnHf5TG0kVIfLwJbrYsJt+EmwG0Ssk9/q5
	 rYWkIjpznJFepHjhSwUMzNGlQ6L8gfQfPKRC3H2153rTS7raz9hfXbPF+ofXWdBqz13VA
	 VqdVT8HsET7s2BxB84Mkdy2POPpU/j8u+1as50c0kY7v/ch+dyWqiRK9hYjCkmuvYie5/
	 m/ODboF/QbGegesgLSrJIqJG6avMOAARdoq5xr9/no+65Y4IcVzHjAjkbHA1u1UunhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xi36S8PZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC02C606A322;
	Thu, 17 Dec 2026 00:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xi36S8PZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9341F00936;
	Thu, 17 Dec 2026 00:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465926;
	bh=xosm/bNhzTkCk/hYMazG/DXf85ZEMi1LNho3h83R0aE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xi36S8PZNQ/kWERxbV4R7RuXEaOm3AWOBlZbwIbRfNf0cKvWwLDxWZcPsAhNM9x+p
	 EYSmZAodXOlHHhT6LLJtLdgn41dvBE1VJ9UNZjKZRoXjBHPdxii9KOWw/rgmPksATm
	 S71Ck0pjULUMLPbCWQOWmL6ST1BqA2CptW5HcdTmBBW/Nvy5nXIIwp9Q4B+8VIWbqO
	 1AQpa0Sdf67I80+6vX3FJpQEvJ5xD1l19V0m2IIC5MI3wa80prCX3grirRvkiNgWJ4
	 egUhzf/hjsGv3/LbKWZlnCO/mIK8iqCnEHb6kocYpM4JZnnvIzJ73pA2U0FqvClnSD
	 Nf4ilE+m18lHw==
Subject: Re: [PATCH net-next v21 12/15] net: homa: create homa_incoming.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:25 +0000
Message-ID: <179746592561.3147.17804677662641796129@kernel.org>
In-Reply-To: <20261215214635.67984-13-ouster@cs.stanford.edu>
References: <20261215214635.67984-13-ouster@cs.stanford.edu>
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

Thank you for your contribution! Sashiko AI review found 19 potential
issue(s) to consider.

Critical: 1 · High: 4 · Medium: 5 · Low: 9

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] homa_dispatch_pkts() finds client RPCs by id alone: rpc =
  homa_rpc_find_client(hsk, id) (homa_incoming.c:414).
- [High] In homa_data_pkt(), a client RPC moves to RPC_INCOMING (line
  506) before homa_message_in_init() runs (line 507), and nothing rolls…
- [High] homa_add_packet() accepts DATA packets with no payload.
- [High] Nothing limits remote-driven gap creation or retransmission: 1.
- [High] net: homa: homa_ack_pkt() terminates client RPCs without server-
  RPC check
- [Medium] homa_data_pkt() always ends with kfree_skb_reason(skb,
  drop_reason) (line 540).
- [Medium] Memory-ordering race between homa_wait_shared() and the
  reaper.
- [Medium] net: homa: concurrent homa_wait_private() copy race returns
  incomplete data
- [Medium] net: homa: homa_wait_private()/homa_wait_shared() clobber
  concurrent rpc->error
- [Medium] net: homa: missing address-family and IPV6_V6ONLY check in
  homa_dispatch_pkts()
- [Low] The version changelog ('Changesw for v21:' through 'Changes for
  v7') sits in the commit message body after Signed-off-by and above…
- [Low] Several lock annotations do not match the actual behaviour: -
  homa_resend_pkt(), homa_need_ack_pkt() and homa_ack_pkt() are declared…
- [Low] homa_message_in_init()'s kernel-doc says 'The msgin struct is
  assumed to be zeroes'.
- [Low] struct homa_message_in documents @packets as '(ordered by
  increasing offset)'.
- [Low] The comment on struct homa_rpc_unknown_hdr (homa_wire.h) says
  RPC_UNKNOWN is sent 'when it receives a packet for an RPC that is…
- [Low] homa_dispatch_pkts() reads hsk->dead_frags (lines 475-477) in
  softirq with plain loads and without hsk->main_lock.
- [Low] net: homa: homa_request_retrans() ignores RPC_DEAD after xmit
  lock drop
- [Low] net: homa: off-by-one offset check in homa_resend_pkt()
- [Low] net: homa: data race on hsk->shutdown under recv_lock vs
  main_lock

--

net: homa: create homa_incoming.c

This commit adds homa_incoming.c. It contains the top-level dispatcher for
incoming Homa packets, a handler for each packet type, and the code that
hands fully-received messages to waiting application threads.

> Signed-off-by: John Ousterhout <ouster@cs.stanford.edu>
>
> Changesw for v21:
> * Change handoff mechanism to hand off RPCs only at the end of a batch
>   (reduce RPC lock contention).
> * Detect invalid values in GRANT and RESEND packets.

[ ... ]

> * Handle wrapping of cutoff_version.

[Severity: Low]
This isn't a bug, but the per-version changelog sits after Signed-off-by and
above the "---" line. That means git am will keep it in the permanent
history. Should it move below the "---"?

Two of the v21 entries don't seem to match this patch or the rest of the
series. enum homa_packet_type has DATA, RESEND, RPC_UNKNOWN, BUSY, NEED_ACK
and ACK, but no GRANT type. I couldn't find cutoff_version anywhere in
net/homa either.

There's also a typo: "Changesw".

> diff --git a/net/homa/homa_incoming.c b/net/homa/homa_incoming.c
> new file mode 100644
> index 0000000000000..4cee894f51531
> --- /dev/null
> +++ b/net/homa/homa_incoming.c
> @@ -0,0 +1,928 @@

[ ... ]

> +/**
> + * homa_message_in_init() - Constructor for homa_message_in.
> + * @rpc:          RPC whose msgin structure should be initialized. The
> + *                msgin struct is assumed to be zeroes.
> + * @length:       Total number of bytes in message.
> + * Return:        Zero for successful initialization, or a negative errno
> + *                if rpc->msgin could not be initialized.
> + */
> +int homa_message_in_init(struct homa_rpc *rpc, int length)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	int err;
> +
> +	if (length == 0 || ((unsigned int)length) > HOMA_MAX_MESSAGE_LENGTH)
> +		return -EINVAL;

[Severity: Medium]
Can two threads race on the same private RPC here?
homa_interest_init_private() rejects a second waiter with -EINVAL
once rpc->private_interest is set. But this loop calls
homa_copy_to_user() before installing the interest, and it unlinks
the interest again before looping back to copy.

Consider two threads in one process calling recvmsg() for the same
private RPC id. Thread 1 is in homa_copy_to_user(): it dequeues the
last batch of skbs and drops the bucket lock to copy them. By then
homa_add_packet() has already taken bytes_remaining to 0, and
msgin.packets is now empty.

Thread 2 then takes the lock. Its homa_copy_to_user() finds nothing
to copy and returns 0, so the completion check here passes.
homa_recvmsg() hands the bpage_offsets to user space, sets
msgin.num_bpages to 0 and calls homa_rpc_end(). Thread 1 is still
copying into those buffers at that point.

User space can see a message whose tail hasn't been written yet.
Once the bpages go back to the pool, thread 1 may also write into
buffers already reused for another message. homa_pool_get_buffer()
also reads msgin.num_bpages without the lock and computes
num_bpages - 1, which underflows once thread 2 has zeroed it.

Everything stays inside the process's own buffer pool, so this
isn't kernel memory corruption, but the received data is silently
wrong. Should private waiters be serialized before
homa_copy_to_user()? Or should the RPC record that a copy is in
flight, so completion can't be declared until it finishes?

[Severity: Low]
Is "assumed to be zeroes" the real precondition? Both callers,
homa_rpc_alloc_client() and homa_rpc_alloc_server(), set msgin.length = -1
before calling this. struct homa_message_in also defines -1 as
uninitialized:

    @length: Payload size in bytes. -1 means this structure is
    uninitialized and therefore not in use.

The -EINVAL early return above leaves msgin untouched, which is only safe
because length is already -1. If a caller followed the comment literally,
msgin.length would stay 0. homa_rpc_reap() would then treat the zeroed
packets and gaps fields as initialized lists.

[ ... ]

> +enum skb_drop_reason homa_add_packet(struct homa_rpc *rpc, struct sk_buff *skb)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_data_hdr *h = (struct homa_data_hdr *)skb->data;
> +	struct homa_gap *gap, *dummy, *gap2;
> +	u32 start = ntohl(h->seg.offset);
> +	u32 length = homa_data_len(skb);
> +	enum skb_drop_reason reason = 0;
> +	u32 end = start + length;
> +
> +	if (start >= rpc->msgin.length ||
> +	    length > (rpc->msgin.length - start)) {
> +		reason = SKB_DROP_REASON_PKT_TOO_BIG;
> +		goto ignore;
> +	}
> +
> +	if (start == rpc->msgin.recv_end) {
> +		/* Common case: packet is sequential. */
> +		rpc->msgin.recv_end += length;
> +		goto keep;
> +	}

[Severity: High]
What happens with a DATA packet that carries no payload?
homa_make_header_avl() only requires the full homa_data_hdr, so
homa_data_len(skb) can be 0. A length of 0 also passes the bounds check
above.

If start == recv_end, recv_end doesn't move, but the skb is still queued on
msgin.packets with an extra reference. A zero-length packet is never treated
as a duplicate, so a peer can repeat this without limit.

If gap->start < start < gap->end, the "middle of the gap" path further down
calls homa_gap_alloc() and splits the gap without receiving any data. That
lets the gap count grow toward msgin.length.

The queued skbs are only freed on copy-out or reap, and the gaps only on
reap. I don't see rmem accounting or __GFP_ACCOUNT for either of them.

Each later packet then walks the growing gap list under the bucket lock in
softirq. homa_request_retrans() also sizes its GFP_ATOMIC allocation by the
gap count and sends one RESEND per gap.

Should zero-length DATA packets be rejected here?

> +
> +	if (start > rpc->msgin.recv_end) {
> +		/* Packet creates a new gap. */
> +		if (!homa_gap_alloc(&rpc->msgin.gaps,
> +				    rpc->msgin.recv_end, start)) {
> +			reason = SKB_DROP_REASON_NOMEM;
> +			goto ignore;
> +		}

[Severity: High]
Is there anything that limits how many gaps a remote peer can create? Every
out-of-order packet allocates a new GFP_ATOMIC homa_gap, bounded only by
msgin.length. With 1-byte packets at alternating offsets, that's about 500K
gaps for a 1 MB message.

The gap count then feeds homa_request_retrans():

    num_gaps = list_count_nodes(&rpc->msgin.gaps);
    resends = kzalloc_objs(*resends, num_gaps, GFP_ATOMIC);

sizeof(struct homa_resend_hdr) is 36 bytes, so above about 116K gaps the
request exceeds KMALLOC_MAX_SIZE. The large kmalloc path then asks for more
than MAX_PAGE_ORDER without __GFP_NOWARN, which hits the page allocator's
WARN_ON_ONCE_GFP.

Below that size, each call sends num_gaps RESEND packets.
homa_need_ack_pkt() calls homa_request_retrans() for every NEED_ACK on an
incomplete RPC, with no rate limit. One small NEED_ACK can therefore produce
up to ~100K RESENDs.

Homa has no handshake, so the server RPC can be created with a spoofed
source address. Those RESENDs can then be reflected at a third party.

homa_resend_pkt() has a similar amplification. A tiny RESEND with
length == -1 retransmits everything sent so far, also with no rate limit:

    if (length == -1) {
        end = tx_end;

Should there be limits on the gap count and on RESEND handling?

[ ... ]

> +ignore:
> +	return reason;
> +
> +keep:
> +	__skb_queue_tail(&rpc->msgin.packets, skb);
> +	skb_get(skb);
> +	rpc->msgin.bytes_remaining -= length;
> +	return 0;
> +}

[Severity: Low]
This isn't a bug, but struct homa_message_in documents @packets as "ordered
by increasing offset". Every accepted packet is appended here, including
packets that fill earlier gaps. After any reordering or retransmission the
queue won't be sorted.

homa_copy_to_user() reads each skb's own offset, so nothing relies on the
order today. Could the comment be updated?

[ ... ]

> +void homa_dispatch_pkts(struct sk_buff *skb)
> +{

[ ... ]

> +		if (!rpc) {
> +			if (!homa_is_client(id)) {
> +				/* We are the server for this RPC. */
> +				if (h->type == DATA) {
> +					/* Create a new RPC if one doesn't
> +					 * already exist.
> +					 */
> +					rpc = homa_rpc_alloc_server(hsk, &saddr,
> +								    (struct homa_data_hdr *)h);
> +					if (IS_ERR(rpc)) {
> +						rpc = NULL;
> +						goto discard;
> +					}
> +				} else {
> +					rpc = homa_rpc_find_server(hsk, &saddr,
> +								   id);
> +				}
> +			} else {
> +				rpc = homa_rpc_find_client(hsk, id);
> +			}

[Severity: High]
ACK packets only travel from client to server; homa_rpc_ack() uses
them to free completed server RPCs. When the id in the packet is a
client id, though, homa_dispatch_pkts() looks the RPC up with
homa_rpc_find_client() and passes it here. homa_ack_pkt() then calls
homa_rpc_end() on it without checking which side the RPC is on.

That ends a live client RPC without setting rpc->error or calling
homa_rpc_handoff(). homa_rpc_end() marks it RPC_DEAD and unlinks it
from active_rpcs and ready_links, so homa_timer() can never time it
out. A thread blocked in homa_wait_shared() for the response is
never woken. A later recvmsg() for a private RPC just fails with
-EINVAL because the id is gone.

The id-only lookup in homa_rpc_find_client() was raised above.
Together with that, a single small ACK from any host can end another
application's outstanding request.

Should homa_act_pkt() only end server RPCs, by checking
!homa_is_client(rpc->id)? Or should homa_dispatch_pkts() skip the
client lookup for ACK packets?

[Severity: Critical]
Should the client lookup also check where the packet came from? The server
paths pass saddr, but homa_rpc_find_client() matches on id only:

    hlist_for_each_entry(crpc, &bucket->rpcs, hash_links) {
        if (crpc->id == id)
            return crpc;
    }

Nothing compares saddr or sport against rpc->route->peer->addr and
rpc->dport.

Client ids are also easy to predict. homa_rpc_alloc_client() takes them from
one global counter:

    crpc->id = atomic64_fetch_add(2, &hsk->homa->next_outgoing_id);

Default client ports are also handed out in sequence.

Any host that can reach the client port, even without spoofing, then seems
able to do the following to another application's client RPC:

  DATA: homa_data_pkt() moves the RPC to RPC_INCOMING using the attacker's
  msg_length. homa_copy_to_user() then delivers the attacker's payload as
  the response.

  ACK: homa_ack_pkt() calls homa_rpc_end() unconditionally, even though
  real ACKs only travel from client to server.

  RPC_UNKNOWN or RESEND: the client retransmits its whole request.

  BUSY: silent_ticks is reset, so the RPC never times out.

> +			if (rpc)
> +				homa_rpc_hold(rpc);
> +		}
> +		if (unlikely(!rpc)) {
> +			if (h->type != NEED_ACK &&
> +			    h->type != ACK &&
> +			    h->type != RESEND)
> +				goto discard;
> +		}

[Severity: Low]
This isn't a bug, but the comment on struct homa_rpc_unknown_hdr in
homa_wire.h says RPC_UNKNOWN is sent "when it receives a packet for an RPC
that is unknown to it". Here, DATA, BUSY and RPC_UNKNOWN packets for unknown
RPCs are silently discarded, and homa_xmit_unknown() is only called from
homa_resend_pkt().

homa_rpc_unknown_pkt() also does nothing for a client RPC in RPC_INCOMING;
it only acts in RPC_OUTGOING. Should the wire documentation be updated to
match?

[ ... ]

> +	if (hsk->dead_frags > 0) {
> +		while (test_bit(HOMA_SOCK_NOSPACE, &hsk->flags) ||
> +		       hsk->dead_frags >= 2 * hsk->homa->dead_frags_limit) {

[Severity: Low]
hsk->dead_frags is read here in softirq with plain loads and without
hsk->main_lock. homa_rpc_end() and homa_rpc_reap() update it under main_lock
on other CPUs.

The value is only a reaping heuristic, but should these reads use
READ_ONCE() or data_race() so KCSAN doesn't report them?

[ ... ]

> +void homa_data_pkt(struct sk_buff *skb, struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	enum skb_drop_reason drop_reason = SKB_DROP_REASON_NOT_SPECIFIED;
> +	struct homa_data_hdr *h = (struct homa_data_hdr *)skb->data;
> +
> +	rpc->silent_ticks = 0;
> +
> +	if (rpc->state != RPC_INCOMING && homa_is_client(rpc->id)) {
> +		if (unlikely(rpc->state != RPC_OUTGOING))
> +			goto handle_ack;
> +		rpc->state = RPC_INCOMING;
> +		if (homa_message_in_init(rpc, ntohl(h->msg_length)) != 0) {
> +			drop_reason = SKB_DROP_REASON_NOMEM;
> +			goto handle_ack;
> +		}

[Severity: High]
What happens to a client RPC if homa_message_in_init() fails here? The state
has already moved to RPC_INCOMING, and nothing rolls it back.

A response with msg_length 0 or above HOMA_MAX_MESSAGE_LENGTH hits the
-EINVAL early return. That leaves the RPC in this state:

  msgin.length == -1
  num_bpages == 0
  bytes_remaining == 0
  msgin.packets and msgin.gaps never initialized

No rpc->error is set, and the drop is reported as NOMEM.

The RPC then seems unable to recover. Later DATA packets skip init because
the state is RPC_INCOMING. They get dropped at the num_bpages == 0 check, but
they still reset silent_ticks.

homa_timer_check_rpc() treats the RPC as waiting for buffer space and resets
silent_ticks every tick, so it never times out:

    if (rpc->state == RPC_INCOMING) {
        if (rpc->msgin.num_bpages == 0)
            /* Waiting for buffer space. */
            goto withholding;

homa_wait_private() and homa_wait_shared() never complete, so the
application blocks until a signal arrives.

When the server later sends NEED_ACK, homa_need_ack_pkt() checks:

    if (rpc && (rpc->state != RPC_INCOMING ||
            rpc->msgin.bytes_remaining)) {

Both conditions are false, so the client sends an ACK. The server then
discards its RPC even though the response was never received.

The -ENOMEM case (no buffer pool) leaves the RPC stuck the same way.

As written, the v21 note "Reject zero-length incoming messages" only covers
the server path through homa_rpc_alloc_server(). Should this path set
rpc->error and hand the RPC off, or end it?

[ ... ]

> +	drop_reason = homa_add_packet(rpc, skb);
> +
> +handle_ack:
> +	/* Handling acks releases the RPC lock, so the packet is queued
> +	 * first: a thread that copies from the RPC meanwhile will find it.
> +	 */
> +	if (h->ack.client_id) {
> +		const struct in6_addr saddr = skb_canonical_ipv6_saddr(skb);
> +
> +		homa_rpc_ack(rpc->hsk, rpc, &saddr, 1, &h->ack);
> +	}
> +	kfree_skb_reason(skb, drop_reason);
> +}

[Severity: Medium]
When homa_add_packet() queues the skb it returns 0 (SKB_NOT_DROPPED_YET), so
this becomes kfree_skb_reason(skb, 0).

If h->ack.client_id is set, homa_rpc_ack() drops the RPC lock. In that
window, a copier in homa_copy_to_user() can dequeue the skb and
consume_skb() it, which makes this call the final free.

__sk_skb_reason_drop() would then fire
DEBUG_NET_WARN_ON_ONCE(reason == SKB_NOT_DROPPED_YET) and trace a delivered
packet as a drop.

Should this use consume_skb() when drop_reason is 0?

[ ... ]

> +void homa_resend_pkt(struct sk_buff *skb, struct homa_rpc *rpc,
> +		     struct homa_sock *hsk)
> +	__must_hold(rpc->bucket->lock)

[Severity: Low]
This isn't a bug, but this annotation doesn't match the documented contract.
rpc may be NULL with no lock held, and homa_dispatch_pkts() does call it
that way. homa_need_ack_pkt() and homa_ack_pkt() have the same mismatch.

homa_wait_shared() has a similar issue with its annotation:

    __cond_acquires(nonnull, rpc->bucket->lock)

rpc is a local variable that isn't in scope at the declaration. "nonnull"
also claims the lock is held for any non-NULL return, but the function
returns ERR_PTR(-ESHUTDOWN), ERR_PTR(-EAGAIN) and errors from
homa_interest_wait() such as -EINTR without holding any lock.
homa_rpc_alloc_server() has the same ERR_PTR mismatch.

net/homa doesn't enable context analysis today, so nothing breaks yet.

[ ... ]

> +struct homa_rpc *homa_wait_shared(struct homa_sock *hsk, int nonblocking)
> +	__cond_acquires(nonnull, rpc->bucket->lock)
> +{

[ ... ]

> +		if (!list_empty(&hsk->ready_rpcs)) {
> +			rpc = list_first_entry(&hsk->ready_rpcs,
> +					       struct homa_rpc,
> +					       ready_links);
> +			homa_rpc_hold(rpc);
> +			list_del_init(&rpc->ready_links);

[Severity: Medium]
Is there enough ordering here against homa_rpc_end() and the reaper?
homa_rpc_hold() is a relaxed refcount_inc(), and nothing orders it before
the list_del_init() stores. homa_rpc_end() checks ready_links locklessly:

    if (!list_empty(&rpc->ready_links)) {
        homa_sock_recv_lock(rpc->hsk);

Consider this sequence:

CPU0 (homa_wait_shared)            CPU1 (homa_rpc_end, then reap)
homa_rpc_hold(rpc)
list_del_init(&rpc->ready_links)
                                   list_empty(&rpc->ready_links) is true,
                                   so recv_lock is skipped
                                   RPC moved to dead_rpcs under main_lock
                                   homa_rpc_reap():
                                     refcount_read(&rpc->refs) == 1
                                     kfree(rpc)
homa_rpc_lock_preempt(rpc)

On weakly ordered CPUs such as arm64, CPU1 can see the list_del_init()
without seeing the refcount increment. It could then free an RPC that
homa_wait_shared() is about to lock and pass to homa_copy_to_user().

The window is narrow. Would it make sense to always take recv_lock in
homa_rpc_end(), or to add smp_mb__after_atomic() after the hold?

[ ... ]

> @@ -0,0 +1,928 @@
> +// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
> +
> +/* This file contains functions that handle incoming Homa messages. */
> +
> +#include "homa_impl.h"
> +#include "homa_interest.h"
> +#include "homa_peer.h"
> +#include "homa_pool.h"
> +
> +/**
> + * homa_message_in_init() - Constructor for homa_message_in.
> + * @rpc:          RPC whose msgin structure should be initialized. The
> + *                msgin struct is assumed to be zeroes.
> + * @length:       Total number of bytes in message.
> + * Return:        Zero for successful initialization, or a negative errno
> + *                if rpc->msgin could not be initialized.
> + */
> +int homa_message_in_init(struct homa_rpc *rpc, int length)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	int err;
> +
> +	if (length == 0 || ((unsigned int)length) > HOMA_MAX_MESSAGE_LENGTH)
> +		return -EINVAL;
> +
> +	rpc->msgin.length = length;
> +	__skb_queue_head_init(&rpc->msgin.packets);
> +	INIT_LIST_HEAD(&rpc->msgin.gaps);
> +	rpc->msgin.bytes_remaining = length;
> +	err = homa_pool_alloc_msg(rpc);
> +	if (err != 0) {
> +		rpc->msgin.length = -1;
> +		return err;
> +	}
> +	return 0;
> +}
> +
> +/**
> + * homa_gap_alloc() - Allocate a new gap and add it to a gap list.
> + * @next:   Add the new gap just before this list element.
> + * @start:  Offset of first byte covered by the gap.
> + * @end:    Offset of byte just after the last one covered by the gap.
> + * Return:  Pointer to the new gap, or NULL if memory couldn't be allocated
> + *          for the gap object.
> + */
> +struct homa_gap *homa_gap_alloc(struct list_head *next, int start, int end)
> +{
> +	struct homa_gap *gap;
> +
> +	gap = kmalloc_obj(*gap, GFP_ATOMIC);
> +	if (!gap)
> +		return NULL;
> +	gap->start = start;
> +	gap->end = end;
> +	gap->time = homa_clock();
> +	list_add_tail(&gap->links, next);
> +	return gap;
> +}
> +
> +/**
> + * homa_request_retrans() - The function is invoked when data packets for an
> + * incoming message have not been received within a reasonable time window.
> + * It issues RESEND requests as appropriate and may modify the state of the RPC.
> + * @rpc:     RPC for which incoming data is delinquent; must be locked by
> + *           caller.
> + */
> +void homa_request_retrans(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_resend_hdr *resends;
> +	struct homa_resend_hdr resend;
> +	struct homa_gap *gap;
> +	int offset, length;
> +	int num_gaps, i;
> +
> +	/* See the comment "Homa Retransmission Strategy" at the beginning
> +	 * of homa_timer.c for a high-level description of Homa's retry
> +	 * mechanism.
> +	 */
> +
> +	if (rpc->msgin.length >= 0) {
> +		/* Issue RESENDS for any gaps in incoming data.  Must
> +		 * pre-allocate space for all of the packet headers so we
> +		 * don't have to release the RPC lock while iterating the
> +		 * gap list.
> +		 */
> +		num_gaps = list_count_nodes(&rpc->msgin.gaps);
> +		resends = kzalloc_objs(*resends, num_gaps, GFP_ATOMIC);
> +		if (!resends)
> +			return;
> +		i = 0;
> +		list_for_each_entry(gap, &rpc->msgin.gaps, links) {
> +			resends[i].offset = htonl(gap->start);
> +			resends[i].length = htonl(gap->end - gap->start);
> +			i++;
> +		}
> +		for (i = 0; i < num_gaps; i++)
> +			homa_xmit_control(RESEND, &resends[i],

[Severity: Low]
homa_xmit_control() drops and retakes the bucket lock around each
send. While the lock is released, another thread can call
homa_rpc_end() and move the RPC to RPC_DEAD. That can come from
homa_recvmsg(), an ACK or socket shutdown.

This loop never rechecks the state. It keeps sending the remaining
per-gap RESENDs. It then reads msgin.recv_end and msgin.length and
sends the trailing RESEND too, all for an RPC that has already been
ended. Callers hold a reference, so this isn't a use-after-free. The
peer still gets RESENDs that trigger needless retransmission or
RPC_UNKNOWN replies.

homa_resend_data() already checks for RPC_DEAD after every
homa_tx_skb_send(). Should this loop do the same after each
homa_xmit_control(), and skip the trailing RESEND when the RPC has
died?

> +					  sizeof(resends[i]), rpc);
> +		kfree(resends);
> +
> +		/* Issue a RESEND for any granted data after the last gap. */
> +		offset = rpc->msgin.recv_end;
> +		length = rpc->msgin.length - rpc->msgin.recv_end;
> +		if (length <= 0)
> +			return;
> +	} else {
> +		/* No data has been received for the RPC. Ask the sender to
> +		 * resend everything it has sent so far.
> +		 */
> +		offset = 0;
> +		length = -1;
> +	}
> +
> +	memset(&resend, 0, sizeof(resend));
> +	resend.offset = htonl(offset);
> +	resend.length = htonl(length);
> +	homa_xmit_control(RESEND, &resend, sizeof(resend), rpc);
> +}
> +
> +/**
> + * homa_add_packet() - Add an incoming packet to the contents of a
> + * partially received message.
> + * @rpc:   Add the packet to the msgin for this RPC.
> + * @skb:   The new packet. If the packet is linked into rpc then an additional
> + *         reference will be taken on it.
> + * Return: 0 if the packet was successfully linked into rpc, otherwise the
> + *         reason why the packet was not linked in.
> + */
> +enum skb_drop_reason homa_add_packet(struct homa_rpc *rpc, struct sk_buff *skb)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_data_hdr *h = (struct homa_data_hdr *)skb->data;
> +	struct homa_gap *gap, *dummy, *gap2;
> +	u32 start = ntohl(h->seg.offset);
> +	u32 length = homa_data_len(skb);
> +	enum skb_drop_reason reason = 0;
> +	u32 end = start + length;
> +
> +	if (start >= rpc->msgin.length ||
> +	    length > (rpc->msgin.length - start)) {
> +		reason = SKB_DROP_REASON_PKT_TOO_BIG;
> +		goto ignore;
> +	}
> +
> +	if (start == rpc->msgin.recv_end) {
> +		/* Common case: packet is sequential. */
> +		rpc->msgin.recv_end += length;
> +		goto keep;
> +	}
> +
> +	if (start > rpc->msgin.recv_end) {
> +		/* Packet creates a new gap. */
> +		if (!homa_gap_alloc(&rpc->msgin.gaps,
> +				    rpc->msgin.recv_end, start)) {
> +			reason = SKB_DROP_REASON_NOMEM;
> +			goto ignore;
> +		}
> +		rpc->msgin.recv_end = end;
> +		goto keep;
> +	}
> +
> +	/* Must now check to see if the packet fills in part or all of
> +	 * an existing gap.
> +	 */
> +	list_for_each_entry_safe(gap, dummy, &rpc->msgin.gaps, links) {
> +		/* Is packet at the start of this gap? */
> +		if (start <= gap->start) {
> +			if (end <= gap->start)
> +				break;
> +			if (start < gap->start) {
> +				reason = SKB_DROP_REASON_DUP_FRAG;
> +				goto ignore;
> +			}
> +			if (end > gap->end) {
> +				reason = SKB_DROP_REASON_DUP_FRAG;
> +				goto ignore;
> +			}
> +			gap->start = end;
> +			if (gap->start >= gap->end) {
> +				list_del(&gap->links);
> +				kfree(gap);
> +			}
> +			goto keep;
> +		}
> +
> +		/* Is packet at the end of this gap? BTW, at this point we know
> +		 * the packet can't cover the entire gap.
> +		 */
> +		if (end >= gap->end) {
> +			if (start >= gap->end)
> +				continue;
> +			if (end > gap->end) {
> +				reason = SKB_DROP_REASON_DUP_FRAG;
> +				goto ignore;
> +			}
> +			gap->end = start;
> +			goto keep;
> +		}
> +
> +		/* Packet is in the middle of the gap; must split the gap. */
> +		gap2 = homa_gap_alloc(&gap->links, gap->start, start);
> +		if (!gap2) {
> +			reason = SKB_DROP_REASON_NOMEM;
> +			goto ignore;
> +		}
> +		gap2->time = gap->time;
> +		gap->start = end;
> +		goto keep;
> +	}
> +	/* Packet doesn't overlap any gap, so it is a duplicate. */
> +	reason = SKB_DROP_REASON_DUP_FRAG;
> +
> +ignore:
> +	return reason;
> +
> +keep:
> +	__skb_queue_tail(&rpc->msgin.packets, skb);
> +	skb_get(skb);
> +	rpc->msgin.bytes_remaining -= length;
> +	return 0;
> +}
> +
> +/**
> + * homa_copy_to_user() - Copy as much data as possible from incoming
> + * packet buffers to buffers in user space.
> + * @rpc:     RPC for which data should be copied. Must be locked by caller.
> + * Return:   Zero for success or a negative errno if there is an error.
> + *           It is possible for the RPC to be freed while this function
> + *           executes (it releases and reacquires the RPC lock). If that
> + *           happens, -EINVAL will be returned and the state of @rpc
> + *           will be RPC_DEAD. Clears the RPC_PKTS_READY bit in @rpc->flags
> + *           if all available packets have been copied out.
> + */
> +int homa_copy_to_user(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +#define MAX_SKBS 20
> +	int n = 0;             /* Number of filled entries in skbs. */
> +	struct sk_buff *skbs[MAX_SKBS];
> +	int error = 0;
> +	int i;
> +
> +	/* Tricky note: we can't hold the RPC lock while we're actually
> +	 * copying to user space, because (a) it's illegal to hold a spinlock
> +	 * while copying to user space and (b) we'd like for homa_softirq
> +	 * to add more packets to the RPC while we're copying these out.
> +	 * So, collect a bunch of packets to copy, then release the lock,
> +	 * copy them, and reacquire the lock.
> +	 */
> +	while (true) {
> +		struct sk_buff *skb;
> +
> +		if (rpc->state == RPC_DEAD) {
> +			error = -EINVAL;
> +			break;
> +		}
> +
> +		skb = __skb_dequeue(&rpc->msgin.packets);
> +		if (skb) {
> +			skbs[n] = skb;
> +			n++;
> +			if (n < MAX_SKBS)
> +				continue;
> +		}
> +		if (n == 0) {
> +			clear_bit(RPC_PKTS_READY, &rpc->flags);
> +			break;
> +		}
> +
> +		/* At this point we've collected a batch of packets (or
> +		 * run out of packets); copy any available packets out to
> +		 * user space.
> +		 */
> +		homa_rpc_unlock(rpc);
> +
> +		/* Each iteration of this loop copies out one skb. */
> +		for (i = 0; i < n; i++) {
> +			struct homa_data_hdr *h = (struct homa_data_hdr *)
> +					skbs[i]->data;
> +			int pkt_length = homa_data_len(skbs[i]);
> +			u32 offset = ntohl(h->seg.offset);
> +			int buf_bytes, chunk_size;
> +			struct iov_iter iter;
> +			int copied = 0;
> +			char __user *dst;
> +
> +			/* Each iteration of this loop copies to one
> +			 * user buffer.
> +			 */
> +			while (copied < pkt_length) {
> +				chunk_size = pkt_length - copied;
> +				dst = homa_pool_get_buffer(rpc, offset + copied,
> +							   &buf_bytes);
> +				if (buf_bytes < chunk_size) {
> +					if (buf_bytes == 0) {
> +						/* skb has data beyond message
> +						 * end?
> +						 */
> +						break;
> +					}
> +					chunk_size = buf_bytes;
> +				}
> +				error = import_ubuf(READ, dst, chunk_size,
> +						    &iter);
> +				if (error)
> +					goto free_skbs;
> +				error = skb_copy_datagram_iter(skbs[i],
> +							       sizeof(*h) +
> +							       copied,  &iter,
> +							       chunk_size);
> +				if (error)
> +					goto free_skbs;
> +				copied += chunk_size;
> +			}
> +		}
> +
> +free_skbs:
> +		for (i = 0; i < n; i++)
> +			consume_skb(skbs[i]);
> +		n = 0;
> +		homa_rpc_lock_preempt(rpc);
> +		if (error)
> +			break;
> +	}
> +	return error;
> +}
> +
> +/**
> + * homa_dispatch_pkts() - Top-level function that processes a batch of packets,
> + * all related to the same RPC.
> + * @skb:       First packet in the batch, linked through skb->next. Caller
> + *             must ensure that packets are long enough to cover the
> + *             type-specific Homa header.
> + */
> +void homa_dispatch_pkts(struct sk_buff *skb)
> +{
> +	struct homa_common_hdr *h = (struct homa_common_hdr *)skb->data;
> +	const struct in6_addr saddr = skb_canonical_ipv6_saddr(skb);
> +	u64 id = homa_local_id(h->sender_id);
> +	int dport = ntohs(h->dport);
> +	struct homa_rpc *rpc = NULL;
> +	struct homa_sock *hsk;
> +	struct homa_net *hnet;
> +	struct sk_buff *next;
> +
> +	/* Find the appropriate socket.*/
> +	hnet = homa_net(dev_net(skb->dev));
> +	hsk = homa_sock_find(hnet, dport);

[Severity: Medium]
Should this check the packet's family against the socket?
homa_sock_find() matches only the port and the netns. Nothing here
compares skb_is_ipv6(skb) with hsk->sock.sk_family or looks at
ipv6_only_sock().

An AF_INET6 socket accepts IPv4 packets even when it is v6-only,
whether through IPV6_V6ONLY or net.ipv6.bindv6only=1 at creation.
homa_route_alloc() then routes them through its v4-mapped branch.

An IPv6 packet aimed at an AF_INET socket gets no
ICMPV6_PORT_UNREACH. For a client RPC it goes straight into the IPv4
RPC's handlers.

For a server, homa_rpc_alloc_server() reaches homa_route_get().
homa_route_key_init() builds a v4-mapped saddr, which is passed to
ip6_dst_lookup_flow() with an AF_INET sock. For normal IPv6 sources,
ip6_dst_lookup_tail() fails with -EAFNOSUPPORT, and that failure
overwrites hsk->error_msg.

A source of :: or a v4-mapped address gets past that check, though.
The RPC is then created on the AF_INET socket with ip_header_length
20. homa_recvmsg() and homa_rpc_get_info() then truncate the peer
address with ipv6_to_ipv4().

Should homa_dispatch_pkts() reject IPv6 packets on AF_INET sockets
and IPv4 packets on v6-only sockets? It could send port unreachable
as it already does when no socket is found.

> +	if (!hsk || (!homa_is_client(id) && !hsk->is_server)) {
> +		if (skb_is_ipv6(skb))
> +			icmp6_send(skb, ICMPV6_DEST_UNREACH,
> +				   ICMPV6_PORT_UNREACH, 0, NULL, IP6CB(skb));
> +		else
> +			icmp_send(skb, ICMP_DEST_UNREACH,
> +				  ICMP_PORT_UNREACH, 0);
> +		while (skb) {
> +			next = skb->next;
> +			kfree_skb(skb);
> +			skb = next;
> +		}
> +		if (hsk)
> +			sock_put(&hsk->sock);
> +		return;
> +	}
> +
> +	/* Each iteration through the following loop processes one packet. */
> +	for (; skb; skb = next) {
> +		h = (struct homa_common_hdr *)skb->data;
> +		next = skb->next;
> +
> +		/* Relinquish the RPC lock temporarily if it's needed
> +		 * elsewhere.
> +		 */
> +		if (rpc) {
> +			if (test_bit(APP_NEEDS_LOCK, &rpc->flags)) {
> +				homa_rpc_unlock(rpc);
> +
> +				/* This short spin is needed to ensure that the
> +				 * other thread gets the lock before this thread
> +				 * grabs it again below (the need for this
> +				 * was confirmed experimentally in 2/2025;
> +				 * without it, the handoff fails 20-25% of the
> +				 * time). Furthermore, the call to homa_spin
> +				 * seems to allow the other thread to acquire
> +				 * the lock more quickly.
> +				 */
> +				homa_spin(100);
> +				homa_rpc_lock(rpc);
> +			}
> +		}
> +
> +		/* If we don't already have an RPC, find it, lock it,
> +		 * and create a reference on it.
> +		 */
> +		if (!rpc) {
> +			if (!homa_is_client(id)) {
> +				/* We are the server for this RPC. */
> +				if (h->type == DATA) {
> +					/* Create a new RPC if one doesn't
> +					 * already exist.
> +					 */
> +					rpc = homa_rpc_alloc_server(hsk, &saddr,
> +								    (struct homa_data_hdr *)h);
> +					if (IS_ERR(rpc)) {
> +						rpc = NULL;
> +						goto discard;
> +					}
> +				} else {
> +					rpc = homa_rpc_find_server(hsk, &saddr,
> +								   id);
> +				}
> +			} else {
> +				rpc = homa_rpc_find_client(hsk, id);
> +			}
> +			if (rpc)
> +				homa_rpc_hold(rpc);
> +		}
> +		if (unlikely(!rpc)) {
> +			if (h->type != NEED_ACK &&
> +			    h->type != ACK &&
> +			    h->type != RESEND)
> +				goto discard;
> +		}
> +
> +		switch (h->type) {
> +		case DATA:
> +			homa_data_pkt(skb, rpc);
> +			break;
> +		case RESEND:
> +			homa_resend_pkt(skb, rpc, hsk);
> +			break;
> +		case RPC_UNKNOWN:
> +			homa_rpc_unknown_pkt(skb, rpc);
> +			break;
> +		case BUSY:
> +			homa_busy_pkt(skb, rpc);
> +			break;
> +		case NEED_ACK:
> +			homa_need_ack_pkt(skb, hsk, rpc);
> +			break;
> +		case ACK:
> +			homa_ack_pkt(skb, hsk, rpc);
> +			break;
> +		default:
> +			goto discard;
> +		}
> +		continue;
> +
> +discard:
> +		kfree_skb(skb);
> +	}
> +	if (rpc) {
> +		/* Hand off packets for copying to user space: do it only at
> +		 * the end of a batch to avoid contending for the RPC lock with
> +		 * the copying thread.
> +		 */
> +		if (skb_queue_len(&rpc->msgin.packets) != 0 &&
> +		    !test_bit(RPC_PKTS_READY, &rpc->flags)) {
> +			set_bit(RPC_PKTS_READY, &rpc->flags);
> +			homa_rpc_handoff(rpc);
> +		}
> +		homa_rpc_put(rpc);
> +		homa_rpc_unlock(rpc);
> +	}
> +
> +	/* We need to reap dead RPCs here under two conditions:
> +	 * 1. The socket has hit its limit on tx buffer space and threads are
> +	 *    blocked waiting for skbs to be released.
> +	 * 2. A large number of dead RPCs have accumulated, and it seems
> +	 *    that the reaper isn't keeping up when invoked only at
> +	 *    "convenient" times (see "RPC Reaping Strategy" in homa_rpc_reap
> +	 *    code for details).
> +	 */
> +	if (hsk->dead_frags > 0) {
> +		while (test_bit(HOMA_SOCK_NOSPACE, &hsk->flags) ||
> +		       hsk->dead_frags >= 2 * hsk->homa->dead_frags_limit) {
> +			int more;
> +
> +			more = homa_rpc_reap(hsk);
> +			if (!more)
> +				break;
> +		}
> +	}
> +	sock_put(&hsk->sock);
> +}
> +
> +/**
> + * homa_data_pkt() - Handler for incoming DATA packets
> + * @skb:     Incoming packet; size known to be large enough for the header.
> + *           This function now owns the packet.
> + * @rpc:     Information about the RPC corresponding to this packet.
> + *           Must be locked by the caller.
> + */
> +void homa_data_pkt(struct sk_buff *skb, struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	enum skb_drop_reason drop_reason = SKB_DROP_REASON_NOT_SPECIFIED;
> +	struct homa_data_hdr *h = (struct homa_data_hdr *)skb->data;
> +
> +	rpc->silent_ticks = 0;
> +
> +	if (rpc->state != RPC_INCOMING && homa_is_client(rpc->id)) {
> +		if (unlikely(rpc->state != RPC_OUTGOING))
> +			goto handle_ack;
> +		rpc->state = RPC_INCOMING;
> +		if (homa_message_in_init(rpc, ntohl(h->msg_length)) != 0) {
> +			drop_reason = SKB_DROP_REASON_NOMEM;
> +			goto handle_ack;
> +		}
> +	} else if (rpc->state != RPC_INCOMING) {
> +		/* Must be server; note that homa_rpc_alloc_server already
> +		 * initialized msgin and allocated buffers.
> +		 */
> +		if (unlikely(rpc->msgin.length >= 0))
> +			goto handle_ack;
> +	}
> +
> +	if (rpc->msgin.num_bpages == 0) {
> +		/* Drop packets that arrive when we can't allocate buffer
> +		 * space. If we keep them around, packet buffer usage can
> +		 * exceed available cache space, resulting in poor
> +		 * performance.
> +		 */
> +		drop_reason = SKB_DROP_REASON_NOMEM;
> +		goto handle_ack;
> +	}
> +
> +	drop_reason = homa_add_packet(rpc, skb);
> +
> +handle_ack:
> +	/* Handling acks releases the RPC lock, so the packet is queued
> +	 * first: a thread that copies from the RPC meanwhile will find it.
> +	 */
> +	if (h->ack.client_id) {
> +		const struct in6_addr saddr = skb_canonical_ipv6_saddr(skb);
> +
> +		homa_rpc_ack(rpc->hsk, rpc, &saddr, 1, &h->ack);
> +	}
> +	kfree_skb_reason(skb, drop_reason);
> +}
> +
> +/**
> + * homa_resend_pkt() - Handler for incoming RESEND packets
> + * @skb:     Incoming packet; size already verified large enough for header.
> + *           This function now owns the packet.
> + * @rpc:     Information about the RPC corresponding to this packet; must
> + *           be locked by caller, but may be NULL if there is no RPC matching
> + *           this packet
> + * @hsk:     Socket on which the packet was received.
> + */
> +void homa_resend_pkt(struct sk_buff *skb, struct homa_rpc *rpc,
> +		     struct homa_sock *hsk)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_resend_hdr *h = (struct homa_resend_hdr *)skb->data;
> +	int offset = ntohl(h->offset);
> +	int length = ntohl(h->length);
> +	struct homa_busy_hdr busy;
> +	int tx_end;
> +	int end;
> +
> +	/* See the comment "Homa Retransmission Strategy" at the beginning
> +	 * of homa_timer.c for info about the overall strategy for retrying
> +	 * after packet loss in Homa.
> +	 */
> +
> +	if (!rpc) {
> +		homa_xmit_unknown(skb, hsk);
> +		goto done;
> +	}
> +
> +	if (rpc->state == RPC_OUTGOING)
> +		/* A RESEND packet for an outgoing message is a sign of
> +		 * progress; a RESEND packet for an incoming message is not
> +		 * (if we are the server and the client sends RESEND, we can't
> +		 * reset silent_ticks since that could keep us from sending
> +		 * our own RESEND to retransmit lost packets).
> +		 */
> +		rpc->silent_ticks = 0;
> +
> +	tx_end = homa_rpc_tx_end(rpc);
> +	if (!homa_is_client(rpc->id) && !homa_rpc_msgout_complete(rpc)) {
> +		/* We are the server for this RPC and don't yet have a
> +		 * response message, so send BUSY to keep the client
> +		 * waiting.
> +		 */
> +		homa_xmit_control(BUSY, &busy, sizeof(busy), rpc);
> +		goto done;
> +	}
> +
> +	if (offset < 0 || offset > rpc->msgout.length)

[Severity: Low]
Is this check off by one? A RESEND with offset equal to
rpc->msgout.length passes it, but valid offsets run from 0 to
length - 1. homa_add_packet() rejects start >= msgin.length for the
same reason.

With offset == msgout.length, homa_resend_data() sends nothing,
because tx_end can't exceed msgout.length. The offset >= tx_end test
below then always fires, so we answer with a BUSY. That resets the
peer's silent_ticks for a request that covers no data.

A conforming peer never sends this, since homa_request_retrans()
returns when length - recv_end <= 0. It only matters for malformed
packets, but should this be offset >= rpc->msgout.length?

> +		goto done;
> +	if (length == -1) {
> +		/* The other side has not received any data for the
> +		 * message. Retransmit everything we previously sent.
> +		 */
> +		end = tx_end;
> +	} else if (length < 0) {
> +		goto done;
> +	} else if (length > rpc->msgout.length - offset) {
> +		end = rpc->msgout.length;
> +	} else {
> +		end = offset + length;
> +	}
> +
> +	/* This is now the "normal" case where we need to transmit packets
> +	 * that appear to have been lost. Don't retransmit data that
> +	 * we haven't even transmitted for the first time: we're not ready to
> +	 * send that data yet (we'll send a BUSY packet below if needed).
> +	 */
> +	homa_resend_data(rpc, offset, (end > tx_end) ? tx_end : end);
> +
> +	if (offset >= tx_end) {
> +		/* We have chosen not to transmit any of the requested data;
> +		 * send BUSY so the receiver knows we are alive.
> +		 */
> +		homa_xmit_control(BUSY, &busy, sizeof(busy), rpc);
> +		goto done;
> +	}
> +
> +done:
> +	consume_skb(skb);
> +}
> +
> +/**
> + * homa_rpc_unknown_pkt() - Handler for incoming RPC_UNKNOWN packets.
> + * @skb:     Incoming packet; size known to be large enough for the header.
> + *           This function now owns the packet.
> + * @rpc:     Information about the RPC corresponding to this packet. Must
> + *           be locked by caller.
> + */
> +void homa_rpc_unknown_pkt(struct sk_buff *skb, struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	if (homa_is_client(rpc->id)) {
> +		if (rpc->state == RPC_OUTGOING) {
> +			int tx_end = homa_rpc_tx_end(rpc);
> +
> +			/* It appears that everything we've already transmitted
> +			 * has been lost; retransmit it. See the comment
> +			 * "Homa Retransmission Strategy" at the beginning of
> +			 * homa_timer.c for more information on retransmission.
> +			 */
> +			homa_resend_data(rpc, 0, tx_end);
> +			goto done;
> +		}
> +	} else {
> +		homa_rpc_end(rpc);
> +	}
> +done:
> +	consume_skb(skb);
> +}
> +
> +/**
> + * homa_busy_pkt() - Handler for incoming RPC_BUSY packets.
> + * @skb:     Incoming packet; size known to be large enough for the header.
> + *           This function now owns the packet.
> + * @rpc:     Information about the RPC corresponding to this packet. Must
> + *           be locked by caller.
> + */
> +void homa_busy_pkt(struct sk_buff *skb, struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	/* Nothing to do here except clear silent_ticks. */
> +	rpc->silent_ticks = 0;
> +	consume_skb(skb);
> +}
> +
> +/**
> + * homa_need_ack_pkt() - Handler for incoming NEED_ACK packets
> + * @skb:     Incoming packet; size already verified large enough for header.
> + *           This function now owns the packet.
> + * @hsk:     Socket on which the packet was received.
> + * @rpc:     The RPC named in the packet header, or NULL if no such
> + *           RPC exists. The RPC must have been locked by the caller.
> + */
> +void homa_need_ack_pkt(struct sk_buff *skb, struct homa_sock *hsk,
> +		       struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_common_hdr *h = (struct homa_common_hdr *)skb->data;
> +	const struct in6_addr saddr = skb_canonical_ipv6_saddr(skb);
> +	u64 id = homa_local_id(h->sender_id);
> +	struct homa_route *route;
> +	struct homa_ack_hdr ack;
> +
> +	/* Don't ack if it's not safe for the peer to purge its state
> +	 * for this RPC (the RPC still exists and we haven't received
> +	 * the entire response), or if we can't find peer info.
> +	 */
> +	if (rpc && (rpc->state != RPC_INCOMING ||
> +		    rpc->msgin.bytes_remaining)) {
> +		homa_request_retrans(rpc);
> +		goto done;
> +	}
> +	route = homa_route_get(hsk, &saddr);
> +	if (IS_ERR(route))
> +		goto done;
> +
> +	/* Send an ACK for this RPC. At the same time, include all of the
> +	 * other acks available for the peer. Note: can't use rpc below,
> +	 * since it may be NULL.
> +	 */
> +	memset(&ack, 0, sizeof(ack));
> +	ack.common.type = ACK;
> +	ack.common.sport = h->dport;
> +	ack.common.dport = h->sport;
> +	ack.common.sender_id = cpu_to_be64(id);
> +	ack.num_acks = htons(homa_route_get_acks(route, HOMA_MAX_ACKS_PER_PKT,
> +						 ack.acks));
> +	if (rpc)
> +		homa_rpc_unlock(rpc);
> +	__homa_xmit_control(&ack, sizeof(ack), route, hsk);
> +	if (rpc)
> +		homa_rpc_lock(rpc);
> +	homa_route_release(route);
> +
> +done:
> +	consume_skb(skb);
> +}
> +
> +/**
> + * homa_ack_pkt() - Handler for incoming ACK packets
> + * @skb:     Incoming packet; size already verified large enough for header.
> + *           This function now owns the packet.
> + * @hsk:     Socket on which the packet was received.
> + * @rpc:     The RPC named in the packet header, or NULL if no such
> + *           RPC exists. The RPC must be locked by the caller.
> + */
> +void homa_ack_pkt(struct sk_buff *skb, struct homa_sock *hsk,
> +		  struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	const struct in6_addr saddr = skb_canonical_ipv6_saddr(skb);
> +	struct homa_ack_hdr *h = (struct homa_ack_hdr *)skb->data;
> +	int count;
> +
> +	if (rpc)
> +		homa_rpc_end(rpc);
> +
> +	count = ntohs(h->num_acks);
> +	if (count > HOMA_MAX_ACKS_PER_PKT)
> +		count = HOMA_MAX_ACKS_PER_PKT;
> +	if (count > 0)
> +		homa_rpc_ack(hsk, rpc, &saddr, count, h->acks);
> +	consume_skb(skb);
> +}
> +
> +/**
> + * homa_wait_private() - Waits until the response has been received for
> + * a specific RPC or the RPC has failed with an error.
> + * @rpc:          RPC to wait for; an error will be returned if the RPC is
> + *                not a client RPC or not private. Must be locked by caller.
> + * @nonblocking:  Nonzero means return immediately if @rpc not ready.
> + * Return:        0 means that @rpc is ready for attention: either its response
> + *                has been received or it has an unrecoverable error such as
> + *                ETIMEDOUT (in rpc->error). Nonzero means some other error
> + *                (such as EINTR or EINVAL) occurred before @rpc became ready
> + *                for attention; in this case the return value is a negative
> + *                errno.
> + */
> +int homa_wait_private(struct homa_rpc *rpc, int nonblocking)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_interest interest;
> +	int result;
> +
> +	if (!test_bit(RPC_PRIVATE, &rpc->flags))
> +		return -EINVAL;
> +
> +	/* Each iteration through this loop waits until rpc needs attention
> +	 * in some way (e.g. packets have arrived), then deals with that need
> +	 * (e.g. copy to user space). It may take many iterations until the
> +	 * RPC is ready for the application.
> +	 */
> +	while (1) {
> +		result = 0;
> +		if (!rpc->error)
> +			rpc->error = homa_copy_to_user(rpc);
> +		if (rpc->error)
> +			break;
> +		if (rpc->msgin.length >= 0 &&
> +		    rpc->msgin.bytes_remaining == 0 &&
> +		    skb_queue_len(&rpc->msgin.packets) == 0)
> +			break;
> +
> +		if (nonblocking) {
> +			result = -EAGAIN;
> +			break;
> +		}
> +
> +		result = homa_interest_init_private(&interest, rpc);
> +		if (result != 0)
> +			break;
> +
> +		homa_rpc_unlock(rpc);
> +		result = homa_interest_wait(&interest);
> +
> +		homa_rpc_lock_preempt(rpc);
> +		homa_interest_unlink_private(&interest);
> +		if (result != 0)
> +			break;
> +	}
> +
> +	return result;
> +}
> +
> +/**
> + * homa_wait_shared() - Wait for the completion of any non-private
> + * incoming message on a socket.
> + * @hsk:          Socket on which to wait. Must not be locked.
> + * @nonblocking:  Nonzero means return immediately if no RPC is ready.
> + *
> + * Return:    Pointer to an RPC with a complete incoming message or nonzero
> + *            error field, or a negative errno (usually -EINTR). If an RPC
> + *            is returned it will be locked and referenced; the caller
> + *            must release the lock and the reference.
> + */
> +struct homa_rpc *homa_wait_shared(struct homa_sock *hsk, int nonblocking)
> +	__cond_acquires(nonnull, rpc->bucket->lock)
> +{
> +	struct homa_interest interest;
> +	struct homa_rpc *rpc;
> +	int result;
> +
> +	/* Each iteration through this loop waits until an RPC needs attention
> +	 * in some way (e.g. packets have arrived), then deals with that need
> +	 * (e.g. copy to user space). It may take many iterations until an
> +	 * RPC is ready for the application.
> +	 */
> +	while (1) {
> +		homa_sock_recv_lock(hsk);
> +		if (hsk->shutdown) {

[Severity: Low]
This isn't a bug, but hsk->shutdown is documented as protected by
hsk->main_lock. homa_sock_shutdown() stores it with only main_lock
held, and drops main_lock before it takes recv_lock to wake waiters.
Here and in homa_rpc_handoff() it is read with only recv_lock held,
so the writer and the readers share no lock.

The flag only goes from false to true, and shutdown takes recv_lock
afterwards to wake everyone. I don't see a missed wakeup, but KCSAN
will still report the race.

Should these reads use READ_ONCE(), paired with a WRITE_ONCE() in
homa_sock_shutdown()? Or should the store also be done under
recv_lock?

> +			rpc = ERR_PTR(-ESHUTDOWN);
> +			homa_sock_recv_unlock(hsk);
> +			goto done;
> +		}
> +		if (!list_empty(&hsk->ready_rpcs)) {
> +			rpc = list_first_entry(&hsk->ready_rpcs,
> +					       struct homa_rpc,
> +					       ready_links);
> +			homa_rpc_hold(rpc);
> +			list_del_init(&rpc->ready_links);
> +			if (!list_empty(&hsk->ready_rpcs)) {
> +				/* There are still more RPCs available, so
> +				 * let Linux know.
> +				 */
> +				hsk->sock.sk_data_ready(&hsk->sock);
> +			}
> +			homa_sock_recv_unlock(hsk);
> +		} else if (nonblocking) {
> +			rpc = ERR_PTR(-EAGAIN);
> +			homa_sock_recv_unlock(hsk);
> +
> +			/* This is a good time to cleanup dead RPCS. */
> +			homa_rpc_reap(hsk);
> +			goto done;
> +		} else {
> +			homa_interest_init_shared(&interest, hsk);
> +			homa_sock_recv_unlock(hsk);
> +			result = homa_interest_wait(&interest);
> +
> +			if (result != 0) {
> +				rpc = ERR_PTR(result);
> +				goto done;
> +			}
> +
> +			rpc = interest.rpc;
> +			if (!rpc) {
> +				rpc = ERR_PTR(-ESHUTDOWN);
> +				goto done;
> +			}
> +		}
> +
> +		homa_rpc_lock_preempt(rpc);
> +		if (!rpc->error)
> +			rpc->error = homa_copy_to_user(rpc);
> +		if (rpc->error) {
> +			if (rpc->state != RPC_DEAD)
> +				break;
> +		} else if (rpc->msgin.bytes_remaining == 0 &&
> +		    skb_queue_len(&rpc->msgin.packets) == 0)
> +			break;
> +		homa_rpc_put(rpc);
> +		homa_rpc_unlock(rpc);
> +	}
> +
> +done:
> +	return rpc;
> +}
> +
> +/**
> + * homa_rpc_handoff() - This function is called when the input message for
> + * an RPC is ready for attention from a user thread. It notifies a waiting
> + * reader and/or queues the RPC, as appropriate.
> + * @rpc:                RPC to handoff; must be locked.
> + */
> +void homa_rpc_handoff(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_sock *hsk = rpc->hsk;
> +
> +	if (rpc->state == RPC_DEAD)
> +		return;
> +
> +	if (test_bit(RPC_PRIVATE, &rpc->flags)) {
> +		homa_interest_notify_private(rpc);
> +		return;
> +	}
> +
> +	/* Shared RPC; if there is a waiting thread, hand off the RPC;
> +	 * otherwise enqueue it.
> +	 */
> +	homa_sock_recv_lock(hsk);
> +	if (hsk->shutdown) {
> +		homa_sock_recv_unlock(hsk);
> +		return;
> +	}
> +	if (!list_empty(&hsk->interests)) {
> +		homa_rpc_hold(rpc);
> +		homa_interest_notify_shared(hsk, rpc);
> +	} else if (list_empty(&rpc->ready_links)) {
> +		list_add_tail(&rpc->ready_links, &hsk->ready_rpcs);
> +		hsk->sock.sk_data_ready(&hsk->sock);
> +	}
> +	homa_sock_recv_unlock(hsk);
> +}

[Severity: Medium]
Can this overwrite an abort error that arrives during the copy?
homa_copy_to_user() drops the bucket lock while it copies. In that
window homa_rpc_abort() can run on a client RPC, for example from an
ICMP error or a homa_timer() timeout. It takes the lock, sets
rpc->error and calls homa_rpc_handoff(), but it doesn't move the
state to RPC_DEAD.

When homa_copy_to_user() retakes the lock it only checks for
RPC_DEAD, so it keeps draining msgin.packets and returns 0. The
assignment here then stores 0 over the -ETIMEDOUT or -EHOSTUNREACH
that was just recorded. homa_wait_shared() has the same pattern.

The abort is then lost. If bytes_remaining is already 0, the waiter
returns success and the error is never reported. Otherwise it goes
back to sleep until some later abort. If num_bpages is 0,
homa_timer_check_rpc() treats the RPC as withholding and keeps
resetting silent_ticks. The RPC then never times out and the waiter
never wakes.

Would it work to keep the homa_copy_to_user() result in a local, and
store it only when it's nonzero and rpc->error is still 0? Should
homa_copy_to_user() also stop once rpc->error becomes nonzero?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
