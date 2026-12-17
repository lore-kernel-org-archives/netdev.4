Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465923;
	b=JppS8tVC/mV/1b0DZKHth9QQ1NucwzwduC5gCFbtPmBVjFz65hJFbYNCTFOQFzsAw3C2
	 epiDsBL+Ok+zjRe4HmaiVcxQoY+GHnpbALB7nNzha09WWy97uvjYu7VaCGuyLkZExrS1g
	 EfnzOLX2XkRMjZTjrJa9nLQGU9qURdB3PAhH/sWVGmb75w/QzlP9f4RAUBxKWZHIzbmgU
	 2yHKLYGFQfg0ThWsiQ7Gu1Ag44nV+XL+HTDnB2vEtT4SOQ1WJndHiSTjDnKbCKV61fckm
	 4/V5ZLe0vJ7LSxIbB72+Hk0ygkx0S/HuF7p5/+cC9lL8ndBxx3B+u7l1jjgJqcA9S4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465923;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aOS4au85R652AHmRbl9wt+a6jJQwRp1grPR3EGRQJic=;
	b=kZ1oa7M1pQEqzQGjaJJsT8BE50CegZzDYSjqmxk5/lCTF9CsyfGe8I7Lm8bLLtemhAmd
	 iPqznOA3ewv0v1kCFNlgjyaGLFfE3hvF4FwMml/4/gPLDyzKMLrYPgQYaOozJcG6GpHaV
	 UObHNuPzeV3rgtZ8I0I9npsc7K5qA7mnXjIHPG4+FWTWzEQ8orXuKI/Xft2/7W7K9vpaC
	 R4e5hZ8ICJUKZ2rVg3/lSyw3vZAYHuUOR4+Wf0uKRsgp41SadOqSuLDVav2VPxjJC60OW
	 Z1wTN5mSpiUPWGm6oowZHijJnEia8Pa7YiXwfBdVDsI61xqnOJbcmuQO80IDhIiuo8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpek5pcu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A9A606A321;
	Thu, 17 Dec 2026 00:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpek5pcu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F6301F01564;
	Thu, 17 Dec 2026 00:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465923;
	bh=aOS4au85R652AHmRbl9wt+a6jJQwRp1grPR3EGRQJic=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mpek5pcuLH/KoIakIaHyGKI2EgWPp7MkZH4byMt77jbP8+Afty9e3kDRdBOHqQdft
	 CHRpV18xW0DKQFaDR1H+U8V5se9gA4JGeqW/NRxnJ9P38t0vNwa+UvQ70/aiPJJvhN
	 RRL7LaSQza9Xp85nZu7NiSFsVKt9ioxwNFMYpEkR+v1a/aENzNuGwCuKthaWsDPDbc
	 U4zgqlwU90YT7XnD9NjvIuXAmmnBXMRflgfXI+rh7E1QhQSkbQ3KT4RS056EhyzaxQ
	 JHVqGFhqgzJ3Iv9hbgQxvuI28lGL3U0TQTbkUSEnbs7fwipubNNZCgnMBL/GI3lwCV
	 gC+WT/Q48Et6Q==
Subject:
 Re: [PATCH net-next v21 09/15] net: homa: create homa_rpc.h and homa_rpc.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:22 +0000
Message-ID: <179746592209.3147.3148584366996687554@kernel.org>
In-Reply-To: <20261215214635.67984-10-ouster@cs.stanford.edu>
References: <20261215214635.67984-10-ouster@cs.stanford.edu>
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

Thank you for your contribution! Sashiko AI review found 14 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 5 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Use-after-free in the error path of homa_rpc_alloc_server()
  (net/homa/homa_rpc.c:161-185).
- [High] Race between homa_rpc_end()/homa_rpc_reap() and
  homa_pool_wakeup_worker() that leads to use-after-free.
- [High] Client-side RPC lookup does not check the peer.
- [Medium] homa_rpc_ack() (net/homa/homa_rpc.c:217-233) decides whether
  to drop the socket reference by comparing pointers (`if (hsk2 != hsk)…
- [Medium] homa_rpc_alloc_server() and homa_rpc_find_server() use
  different lookup keys for the same table.
- [Medium] Remote senders can make homa_rpc_alloc_server() create an
  unbounded number of server RPCs.
- [Medium] net: homa: global next_outgoing_id leaks cross-netns RPC
  activity
- [Medium] homa: homa_rpc_get_info() sets HOMA_RPC_RX_READY when msgin
  uninitialized
- [Low] The kernel-doc for struct homa_rpc::active_links
  (net/homa/homa_rpc.h:370-372) says "The next field will be…
- [Low] The kernel-doc in net/homa/homa_rpc.h states locking and
  lifecycle rules using symbols that do not exist anywhere in net/homa,…
- [Low] The kernel-doc of homa_abort_sock_rpcs()
  (net/homa/homa_rpc.c:542) says '@error: Zero means that the aborted…
- [Low] The __cond_acquires(nonnull, ...) annotations on
  homa_rpc_alloc_client() (line 24), homa_rpc_alloc_server() (line 105),…
- [Low] homa_unprotect_rpcs() (net/homa/homa_rpc.h:527) ends a protection
  window with a plain atomic_dec(&hsk->protect_count).
- [Low] homa: homa_rpc_ack() and homa_rpc_alloc_server() mishandle zero
  RPC IDs

--

net: homa: create homa_rpc.h and homa_rpc.c

This commit adds homa_rpc.h and homa_rpc.c. They define struct homa_rpc
and the functions that allocate, look up, lock, end, abort and reap Homa
RPCs. Each RPC is a request from a client to a server, followed by a
response from the server.

> diff --git a/net/homa/homa_rpc.c b/net/homa/homa_rpc.c
> new file mode 100644
> index 0000000000000..20f8e4a5777c2
> --- /dev/null
> +++ b/net/homa/homa_rpc.c

[ ... ]

> +struct homa_rpc *homa_rpc_alloc_client(struct homa_sock *hsk,
> +				       const union sockaddr_in_union *dest)
> +	__cond_acquires(nonnull, crpc->bucket->lock)

[Severity: Low]
Will this annotation build when context analysis is enabled? crpc is a
local variable declared in the function body. It is not in scope in the
declarator, which is where __cond_acquires() expands to
try_acquire_capability(...) when WARN_CONTEXT_ANALYSIS is defined
(CONFIG_WARN_CONTEXT_ANALYSIS_ALL or a per-directory opt-in).

The same pattern appears with srpc in homa_rpc_alloc_server() and
homa_rpc_find_server(), and with crpc in homa_rpc_find_client(). The only
other in-tree user, lock_task_sighand(), names a parameter.

The nonnull semantics also look wrong for the two alloc functions. They
return ERR_PTR(-ENOMEM), ERR_PTR(-ESHUTDOWN) and so on without holding the
bucket lock. Those values are non-NULL, so would the analysis treat those
returns as holding the lock?

[ ... ]

> +	/* Initialize fields that don't require hsk->main_lock. */
> +	srpc = homa_sock_kzalloc(hsk, sizeof(*srpc));
> +	if (!srpc) {
> +		err = -ENOMEM;
> +		goto error;
> +	}

[Severity: Medium]
Is there any limit on how many server RPCs a remote sender can create
here? Each DATA packet with a new (sender_id, sport, source address) tuple
allocates a struct homa_rpc with GFP_ATOMIC, a route and peer through
homa_route_get(), and receive buffer state.

homa_message_in_init() only rejects a length of 0 or a length above
HOMA_MAX_MESSAGE_LENGTH. homa_pool_alloc_msg() returns 0 even when the
pool is exhausted:

net/homa/homa_pool.c:homa_pool_alloc_msg() {
    ...
	if (pages_needed > 0 &&
	    homa_pool_get_pages(rpc, pages_needed, pages) != 0)
		return 0;
    ...
}

So a full buffer pool doesn't stop RPC creation either. I couldn't find a
per-socket or per-peer limit on active server RPCs anywhere in the series.
The homa_timer timeout only reclaims RPCs that stay silent, so a sender
that keeps sending periodic packets can keep them alive.

Could unauthenticated DATA packets reaching homa_dispatch_pkts() ->
homa_rpc_alloc_server() exhaust kernel memory on a host with a bound Homa
server socket?

[ ... ]

> +	err = homa_message_in_init(srpc, ntohl(h->msg_length));
> +	if (err != 0)
> +		goto error;
> +
> +	/* Initialize fields that require socket to be locked. */
> +	homa_sock_lock(hsk);
> +	if (hsk->shutdown) {
> +		homa_sock_unlock(hsk);
> +		err = -ESHUTDOWN;
> +		goto error;
> +	}
> +	hlist_add_head(&srpc->hash_links, &bucket->rpcs);
> +	list_add_tail_rcu(&srpc->active_links, &hsk->active_rpcs);
> +	homa_sock_unlock(hsk);
> +	return srpc;
> +
> +error:
> +	if (srpc) {
> +		homa_pool_unlink(srpc);
> +		homa_pool_release(srpc);
> +		if (srpc->route)
> +			homa_route_release(srpc->route);
> +	}
> +	homa_bucket_unlock(bucket, id);
> +	kfree(srpc);

[Severity: High]
Can this kfree() free srpc while homa_pool_wakeup_worker() still holds a
reference to it?

When buffer space is short, homa_message_in_init() ->
homa_pool_alloc_msg() -> homa_pool_get_pages() puts srpc on
pool->waiting_for_bufs and still returns 0:

	if (num_free < num_pages) {
		homa_pool_enqueue(pool, rpc);
		homa_pool_unlock(pool);
		return -1;
	}

If hsk->shutdown is then set, the code jumps to the error label. Suppose
bpages were freed at the same time, so homa_pool_check_waiting() queued
the worker. The worker on another CPU may already have done this:

homa_pool_wakeup_worker()
    list_del_init(&rpc->buf_links);
    homa_rpc_hold(rpc);
    homa_pool_unlock(pool);
    homa_rpc_lock(rpc);   <- spins on the bucket lock held here

homa_pool_unlink(srpc) then sees an empty buf_links and returns. srpc is
freed without checking srpc->refs and without being marked RPC_DEAD.

When the worker gets the lock, it reads rpc->state from freed memory. The
state is not RPC_DEAD, so the worker calls homa_pool_alloc_msg() on the
freed object, then homa_rpc_unlock() and homa_rpc_put(). The bpages
allocated there also look like they would never go back to the pool.

The worker's comment expects its reference to keep the RPC alive:

		/* Take a reference to keep the RPC alive after we release
		 * the pool lock (the RPCs presence on the waiting list has
		 * been keeping it alive, but once we release the pool lock
		 * homa_pool_unlink can complete and the RPC can be freed).
		 */

The error path here ignores that reference.

[ ... ]

> +		server_port = ntohs(ack->server_port);
> +		id = homa_local_id(ack->client_id);
> +		if (hsk->port != server_port) {
> +			/* Without RCU, sockets other than hsk can be deleted
> +			 * out from under us.
> +			 */
> +			hsk2 = homa_sock_find(hsk->hnet, server_port);
> +			if (!hsk2)
> +				continue;
> +		} else {
> +			hsk2 = hsk;
> +		}
> +		rpc2 = homa_rpc_find_server(hsk2, saddr, id);
> +		if (rpc2) {
> +			homa_rpc_end(rpc2);
> +			homa_rpc_unlock(rpc2); /* Locked by homa_rpc_find_server. */
> +		}
> +		if (hsk2 != hsk)
> +			sock_put(&hsk2->sock);

[Severity: Low]
Should this skip entries whose client_id is zero? struct homa_ack in
homa_wire.h documents a zero client_id as an invalid ack.
homa_data_pkt() filters those out before calling homa_rpc_ack(), but
homa_ack_pkt() passes h->acks from the incoming ACK packet straight
through. This loop has no check of its own.

For a zero client_id, homa_local_id(0) gives 1. Each such entry then
costs the following:

- a homa_sock_find() when server_port differs from hsk->port
- a bucket lock
- a lookup of server RPC id 1 from saddr

If that RPC exists, homa_rpc_end() kills it.

Server RPC 1 can exist because nothing rejects sender_id == 0 on the
way in. Neither homa_dispatch_pkts() nor homa_rpc_alloc_server() checks
it, so a DATA packet with sender_id 0 creates server RPC 1. Conforming
clients never use id 0, since next_outgoing_id starts at 2.

The lookups are keyed on saddr, so a peer can only affect its own RPCs
and the impact is small. Still, would it make sense to reject
sender_id == 0 before creating a server RPC? And to skip zero
client_id entries in homa_rpc_ack() itself, so every caller gets the
same handling?

[Severity: Medium]
Can this leak the socket reference taken by homa_sock_find()?

hsk->port is read here without any lock. A concurrent rebind through
homa_sock_bind() -> homa_sock_link() can change it:

net/homa/homa_sock.c:homa_sock_link() {
    ...
	hlist_add_head_rcu(&slink->links,
			   &socktab->buckets[homa_socktab_bucket(hsk->hnet,
								 port)]);
	hsk->port = port;
    ...
}

If the rebind to server_port lands between the hsk->port check and the
lookup, homa_sock_find() can return hsk itself with an extra reference.
Then hsk2 == hsk, sock_put() is skipped, and sk_refcnt never reaches
zero. That pins the socket and its buffer pool.

Would it be safer to record whether homa_sock_find() was called than to
compare the pointers?

[ ... ]

> +	homa_sock_lock(rpc->hsk);
> +	__hlist_del(&rpc->hash_links);
> +	list_del_rcu(&rpc->active_links);
> +	list_add_tail(&rpc->dead_links, &rpc->hsk->dead_rpcs);
> +	homa_pool_unlink(rpc);

[Severity: High]
Is there a window where the RPC becomes reapable while
homa_pool_wakeup_worker() holds a pointer to it but no reference?

Holding only the pool lock, the worker removes the RPC from the list
before it takes the reference:

net/homa/homa_pool.c:homa_pool_wakeup_worker() {
    ...
		list_del_init(&rpc->buf_links);
		...
		homa_rpc_hold(rpc);
		homa_pool_unlock(pool);
    ...
}

homa_pool_unlink() checks buf_links without taking the pool lock:

net/homa/homa_pool.h:homa_pool_unlink() {
    ...
	if (list_empty(&rpc->buf_links))
		return;
    ...
}

So homa_rpc_end() can see an empty buf_links, return without
synchronizing with the worker, and put the RPC on dead_rpcs.

homa_rpc_reap() on a third CPU can then succeed in homa_rpc_try_lock()
and read refcount_read(&rpc->refs) == 1. That happens either because the
worker hasn't reached homa_rpc_hold() yet, or because the increment isn't
yet visible to a CPU that never takes the pool lock. The reaper calls
kfree() on the RPC, and the worker then runs homa_rpc_hold(),
homa_rpc_lock() and homa_rpc_put() on freed memory.

The comment in homa_pool_unlink() covers additions to waiting_for_bufs,
not the worker's removal. The comment in homa_rpc_reap() says the
refcount can be read safely while holding the RPC lock, which assumes
every reference is taken under that lock. Doesn't the pool worker break
that assumption?

[ ... ]

> +/**
> + * homa_abort_sock_rpcs() - Abort all outgoing (client-side) RPCs on a given
> + * socket.
> + * @hsk:         Socket whose RPCs should be aborted.
> + * @error:       Zero means that the aborted RPCs should be freed immediately.

[ ... ]

> +		if (error)
> +			homa_rpc_abort(rpc, error);
> +		else
> +			homa_rpc_end(rpc);

[Severity: Low]
Is the @error description accurate? When error == 0 this calls
homa_rpc_end(), which only unlinks the RPC and moves it to
hsk->dead_rpcs. The freeing happens later, in homa_rpc_reap().

[ ... ]

> +struct homa_rpc *homa_rpc_find_client(struct homa_sock *hsk, u64 id)
> +	__cond_acquires(nonnull, crpc->bucket->lock)
> +{
> +	struct homa_rpc_bucket *bucket = homa_client_rpc_bucket(hsk, id);
> +	struct homa_rpc *crpc;
> +
> +	homa_bucket_lock(bucket, id);
> +	hlist_for_each_entry(crpc, &bucket->rpcs, hash_links) {
> +		if (crpc->id == id)
> +			return crpc;
> +	}

[Severity: High]
Should this lookup also check the packet's source against the RPC's peer?
It compares only the id, never crpc->route->peer->addr or crpc->dport.
For client RPCs, the callers in homa_dispatch_pkts() and
homa_rpc_find_from_skb() don't check the source address either; saddr is
only used for server lookups.

Client ids are easy to predict. They come from a host-wide sequential
counter that starts at 2:

	crpc->id = atomic64_fetch_add(2, &hsk->homa->next_outgoing_id);

Client ports also come from the sequential default port range.

Could any host that can reach the client send DATA, BUSY, RPC_UNKNOWN or
RESEND packets with a guessed sender_id to the client's port, without
spoofing its IP address? Homa would treat them as coming from the RPC's
real server. That would allow injecting response data into the
application's receive buffers or disturbing retransmission state.

> +	homa_bucket_unlock(bucket, id);
> +	return NULL;
> +}

[ ... ]

> +	homa_bucket_lock(bucket, id);
> +	hlist_for_each_entry(srpc, &bucket->rpcs, hash_links) {
> +		if (srpc->id == id && ipv6_addr_equal(&srpc->route->peer->addr,
> +						      saddr))
> +			return srpc;
> +	}

[Severity: Medium]
This key doesn't match the duplicate check in homa_rpc_alloc_server(),
which also compares the port:

		if (srpc->id == id &&
		    srpc->dport == ntohs(h->common.sport) &&
		    ipv6_addr_equal(&srpc->route->peer->addr, source)) {

A DATA packet with an existing id and source address but a different
sport creates a second RPC. hlist_add_head() puts it at the front of the
same bucket, so from then on homa_rpc_find_server() always returns the
newer RPC.

Callers include the non-DATA dispatch in homa_dispatch_pkts(),
homa_rpc_ack(), and the response path in homa_sendmsg(). Could acks or
resends meant for the older RPC end or modify the newer one? Could the
application's response to the older request go to the wrong client port?

No malicious peer is needed for this. A client that reboots and reuses
low ids (next_outgoing_id restarts at 2) could trigger it.

[ ... ]

> diff --git a/net/homa/homa_rpc.h b/net/homa/homa_rpc.h
> new file mode 100644
> index 0000000000000..9d2aa854a075a
> --- /dev/null
> +++ b/net/homa/homa_rpc.h

[ ... ]

> +	/**
> +	 * @active: True means this message counts against
> +	 * homa->max_active_sched_tx. Modify only with homa->tx_lock held;
> +	 * access with READ_ONCE and WRITE_ONCE.
> +	 */
> +	bool active;

[Severity: Low]
This isn't a bug, but neither homa->max_active_sched_tx nor homa->tx_lock
exists in struct homa anywhere in the series. Other comments in this
header have the same problem:

- tx_inactive_links refers to homa->tx_inactive_rpcs and homa->tx_lock
- the RPC_GRANT_MANAGED description refers to homa_grant_check_rpc
- dport is described as "Port number on @peer", but struct homa_rpc has
  no peer field (the peer is route->peer)

Could these comments be updated to match the current code?

[ ... ]

> +	/**
> +	 * @active_links: For linking this object into @hsk->active_rpcs.
> +	 * The next field will be LIST_POISON1 if this RPC hasn't yet been
> +	 * linked into @hsk->active_rpcs. Access with RCU.
> +	 */
> +	struct list_head active_links;

[Severity: Low]
Is this description accurate? Both allocators return zeroed memory:
kzalloc_obj() in homa_rpc_alloc_client() and homa_sock_kzalloc() in
homa_rpc_alloc_server(). So active_links.next is NULL until
list_add_tail_rcu() runs.

After homa_rpc_end() calls list_del_rcu(), only ->prev is poisoned (with
LIST_POISON2), and ->next still points to the old successor. Nothing in
net/homa sets or checks LIST_POISON1.

[ ... ]

> +static inline void homa_unprotect_rpcs(struct homa_sock *hsk)
> +{
> +	atomic_dec(&hsk->protect_count);
> +}

[Severity: Low]
Does this decrement need release ordering? atomic_dec() is unordered.
homa_rpc_reap() tests the count with a plain atomic_read() and then frees
RPCs directly with kfree(), not through RCU:

	if (atomic_read(&hsk->protect_count)) {
		homa_sock_unlock(hsk);
		return 0;
	}

The scanners (homa_abort_rpcs(), homa_abort_sock_rpcs(),
homa_sock_shutdown()) read rpc->id, rpc->dport,
READ_ONCE(rpc->route)->peer->addr and active_links.next without the RPC
lock.

On weakly ordered CPUs, what guarantees that those reads complete before
the reaper sees the decrement? Control dependencies probably hide this in
practice, but the kernel memory model doesn't guarantee it.
atomic_dec_return_release() or smp_mb__before_atomic(), paired with
acquire on the read side, would make the ordering explicit.

[ ... ]

> @@ -0,0 +1,737 @@
> +// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
> +
> +/* This file contains functions for managing homa_rpc structs. */
> +
> +#include "homa_impl.h"
> +#include "homa_interest.h"
> +#include "homa_peer.h"
> +#include "homa_pool.h"
> +#include "homa_tx_pool.h"
> +
> +/**
> + * homa_rpc_alloc_client() - Allocate and initialize a client RPC (one that
> + * is used to issue an outgoing request). Doesn't send any packets. Invoked
> + * with no locks held.
> + * @hsk:      Socket to which the RPC belongs.
> + * @dest:     Address of host (ip and port) to which the RPC will be sent.
> + *
> + * Return:    A pointer to the newly allocated object, or a negative
> + *            errno if an error occurred. The RPC will be locked; the
> + *            caller must eventually unlock it. Sets hsk->error_msg on errors.
> + */
> +struct homa_rpc *homa_rpc_alloc_client(struct homa_sock *hsk,
> +				       const union sockaddr_in_union *dest)
> +	__cond_acquires(nonnull, crpc->bucket->lock)
> +{
> +	struct in6_addr dest_addr_as_ipv6 = canonical_ipv6_addr(dest);
> +	struct homa_rpc_bucket *bucket;
> +	struct homa_rpc *crpc;
> +	int err;
> +
> +	crpc = kzalloc_obj(*crpc, GFP_KERNEL_ACCOUNT);
> +	if (unlikely(!crpc)) {
> +		homa_sock_set_msg(hsk, "couldn't allocate memory for client RPC");
> +		return ERR_PTR(-ENOMEM);
> +	}
> +
> +	/* Initialize fields that don't require hsk->main_lock. */
> +	crpc->hsk = hsk;
> +	crpc->id = atomic64_fetch_add(2, &hsk->homa->next_outgoing_id);
> +	bucket = homa_client_rpc_bucket(hsk, crpc->id);
> +	crpc->bucket = bucket;
> +	crpc->state = RPC_OUTGOING;
> +	refcount_set(&crpc->refs, 1);
> +	crpc->route = homa_route_get(hsk, &dest_addr_as_ipv6);
> +	if (IS_ERR(crpc->route)) {
> +		err = PTR_ERR(crpc->route);
> +		crpc->route = NULL;
> +		goto error;
> +	}
> +	crpc->dport = ntohs(dest->in6.sin6_port);
> +	crpc->msgin.length = -1;
> +	crpc->msgout.length = -1;
> +	INIT_LIST_HEAD(&crpc->ready_links);
> +	INIT_LIST_HEAD(&crpc->buf_links);
> +	INIT_LIST_HEAD(&crpc->tx_inactive_links);
> +	INIT_LIST_HEAD(&crpc->dead_links);
> +	crpc->resend_timer_ticks = hsk->homa->timer_ticks;
> +	crpc->magic = HOMA_RPC_MAGIC;
> +	crpc->start_time = homa_clock();
> +
> +	/* Initialize fields that require locking. This allows the most
> +	 * expensive work, such as copying in the message from user space,
> +	 * to be performed without holding locks. Also, can't hold spin
> +	 * locks while doing things that could block, such as memory allocation.
> +	 */
> +	homa_bucket_lock(bucket, crpc->id);
> +	homa_sock_lock(hsk);
> +	if (hsk->shutdown) {
> +		homa_sock_unlock(hsk);
> +		homa_rpc_unlock(crpc);
> +		homa_sock_set_msg(hsk, "socket has been shut down");
> +		err = -ESHUTDOWN;
> +		goto error;
> +	}
> +	hlist_add_head(&crpc->hash_links, &bucket->rpcs);
> +	rcu_read_lock();
> +	list_add_tail_rcu(&crpc->active_links, &hsk->active_rpcs);
> +	rcu_read_unlock();
> +	homa_sock_unlock(hsk);
> +
> +	return crpc;
> +
> +error:
> +	if (crpc->route)
> +		homa_route_release(crpc->route);
> +	kfree(crpc);
> +	return ERR_PTR(err);
> +}
> +
> +/**
> + * homa_rpc_alloc_server() - Allocate and initialize a server RPC (one that is
> + * used to manage an incoming request).
> + * @hsk:      Socket that owns this RPC.
> + * @source:   IP address (network byte order) of the RPC's client.
> + * @h:        Header for the first data packet received for this RPC; used
> + *            to initialize the RPC.
> + *
> + * Return:  A pointer to a new RPC, which is locked, or a negative errno
> + *          if an error occurred. If there is already an RPC corresponding
> + *          to h, then it is returned instead of creating a new RPC.
> + */
> +struct homa_rpc *homa_rpc_alloc_server(struct homa_sock *hsk,
> +				       const struct in6_addr *source,
> +				       struct homa_data_hdr *h)
> +	__cond_acquires(nonnull, srpc->bucket->lock)
> +{
> +	u64 id = homa_local_id(h->common.sender_id);
> +	struct homa_rpc_bucket *bucket;
> +	struct homa_rpc *srpc = NULL;
> +	int err;
> +
> +	if (!homa_pool_exists(hsk->buffer_pool))
> +		return ERR_PTR(-ENOMEM);
> +
> +	/* Lock the bucket, and make sure no-one else has already created
> +	 * the desired RPC.
> +	 */
> +	bucket = homa_server_rpc_bucket(hsk, id);
> +	homa_bucket_lock(bucket, id);
> +	hlist_for_each_entry(srpc, &bucket->rpcs, hash_links) {
> +		if (srpc->id == id &&
> +		    srpc->dport == ntohs(h->common.sport) &&
> +		    ipv6_addr_equal(&srpc->route->peer->addr, source)) {
> +			/* RPC already exists; just return it instead
> +			 * of creating a new RPC.
> +			 */
> +			return srpc;
> +		}
> +	}
> +
> +	/* Initialize fields that don't require hsk->main_lock. */
> +	srpc = homa_sock_kzalloc(hsk, sizeof(*srpc));
> +	if (!srpc) {
> +		err = -ENOMEM;
> +		goto error;
> +	}
> +
> +	/* Must be initialized before any errors can occur in this function. */
> +	INIT_LIST_HEAD(&srpc->buf_links);
> +	INIT_LIST_HEAD(&srpc->tx_inactive_links);
> +
> +	srpc->hsk = hsk;
> +	srpc->bucket = bucket;
> +	srpc->state = RPC_INCOMING;
> +	refcount_set(&srpc->refs, 1);
> +	srpc->route = homa_route_get(hsk, source);
> +	if (IS_ERR(srpc->route)) {
> +		err = PTR_ERR(srpc->route);
> +		srpc->route = NULL;
> +		goto error;
> +	}
> +	srpc->dport = ntohs(h->common.sport);
> +	srpc->id = id;
> +	srpc->msgin.length = -1;
> +	srpc->msgout.length = -1;
> +	INIT_LIST_HEAD(&srpc->ready_links);
> +	INIT_LIST_HEAD(&srpc->dead_links);
> +	srpc->resend_timer_ticks = hsk->homa->timer_ticks;
> +	srpc->magic = HOMA_RPC_MAGIC;
> +	srpc->start_time = homa_clock();
> +	err = homa_message_in_init(srpc, ntohl(h->msg_length));
> +	if (err != 0)
> +		goto error;
> +
> +	/* Initialize fields that require socket to be locked. */
> +	homa_sock_lock(hsk);
> +	if (hsk->shutdown) {
> +		homa_sock_unlock(hsk);
> +		err = -ESHUTDOWN;
> +		goto error;
> +	}
> +	hlist_add_head(&srpc->hash_links, &bucket->rpcs);
> +	list_add_tail_rcu(&srpc->active_links, &hsk->active_rpcs);
> +	homa_sock_unlock(hsk);
> +	return srpc;
> +
> +error:
> +	if (srpc) {
> +		homa_pool_unlink(srpc);
> +		homa_pool_release(srpc);
> +		if (srpc->route)
> +			homa_route_release(srpc->route);
> +	}
> +	homa_bucket_unlock(bucket, id);
> +	kfree(srpc);
> +	return ERR_PTR(err);
> +}
> +
> +/**
> + * homa_rpc_ack() - Handle one or more acknowledgments for RPCs.
> + * @hsk:      Socket on which the ack(s) were received. Can sometimes be used
> + *            to avoid a socket lookup.
> + * @rpc:      RPC for which caller holds lock (NULL if none).
> + * @saddr:    Source address from which the ack was received (the client
> + *            node for the RPC)
> + * @num_acks: Number of acknowledgments in @acks
> + * @acks:     Information about one or more RPCs from @saddr that may now be
> + *            deleted safely.
> + */
> +void homa_rpc_ack(struct homa_sock *hsk, struct homa_rpc *rpc,
> +		  const struct in6_addr *saddr, int num_acks,
> +		  struct homa_ack *acks)
> +{
> +	struct homa_sock *hsk2;
> +	struct homa_rpc *rpc2;
> +	u16 server_port;
> +	u64 id;
> +	int i;
> +
> +	if (rpc)
> +		homa_rpc_unlock(rpc);
> +	for (i = 0; i < num_acks; i++) {
> +		struct homa_ack *ack = &acks[i];
> +
> +		server_port = ntohs(ack->server_port);
> +		id = homa_local_id(ack->client_id);
> +		if (hsk->port != server_port) {
> +			/* Without RCU, sockets other than hsk can be deleted
> +			 * out from under us.
> +			 */
> +			hsk2 = homa_sock_find(hsk->hnet, server_port);
> +			if (!hsk2)
> +				continue;
> +		} else {
> +			hsk2 = hsk;
> +		}
> +		rpc2 = homa_rpc_find_server(hsk2, saddr, id);
> +		if (rpc2) {
> +			homa_rpc_end(rpc2);
> +			homa_rpc_unlock(rpc2); /* Locked by homa_rpc_find_server. */
> +		}
> +		if (hsk2 != hsk)
> +			sock_put(&hsk2->sock);
> +	}
> +	if (rpc)
> +		homa_rpc_lock(rpc);
> +}
> +
> +/**
> + * homa_rpc_end() - Stop all activity on an RPC and begin the process of
> + * releasing its resources; this process will continue in the background
> + * until homa_rpc_reap eventually completes it.
> + * @rpc:  Structure to clean up, or NULL. Must be locked. Its socket must
> + *        not be locked. The RPC may still be used after this function returns
> + *        (there are many places where the RPC lock is temporarily released,
> + *        and it would add too much complexity to put checks for death
> + *        every time the lock is reacquired). However, any code that could
> + *        make the RPC visible again must check rpc->state; if the RPC is
> + *        dead then that code must no-op itself.
> + */
> +void homa_rpc_end(struct homa_rpc *rpc)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	/* The goal for this function is to make the RPC inaccessible,
> +	 * so that no other code will ever access it again. However, don't
> +	 * actually release resources or tear down the internal structure
> +	 * of the RPC; leave that to homa_rpc_reap, which runs later. There
> +	 * are two reasons for this. First, releasing resources may be
> +	 * expensive, so we don't want to keep the caller waiting; homa_rpc_reap
> +	 * will run in situations where there is time to spare. Second, there
> +	 * may be other code that currently has pointers to this RPC but
> +	 * temporarily released the lock (e.g. to copy data to/from user space).
> +	 * It isn't safe to clean up until that code has finished its work and
> +	 * released any pointers to the RPC (homa_rpc_reap will ensure that
> +	 * this has happened). So, this function should only make changes
> +	 * needed to make the RPC inaccessible.
> +	 */
> +	if (!rpc || rpc->state == RPC_DEAD)
> +		return;
> +	rpc->state = RPC_DEAD;
> +	rpc->error = -EINVAL;
> +
> +	/* Unlink from all lists, so no-one will ever find this RPC again.
> +	 * Must unlink from ready_rpcs before linking into dead_rpcs, so
> +	 * the reaper can't free an RPC that homa_wait_shared might still
> +	 * find. RPCs are added to ready_rpcs only with the RPC locked, so
> +	 * if ready_links is empty now it will stay empty.
> +	 */
> +	if (!list_empty(&rpc->ready_links)) {
> +		homa_sock_recv_lock(rpc->hsk);
> +		list_del_init(&rpc->ready_links);
> +		homa_sock_recv_unlock(rpc->hsk);
> +	}
> +	homa_sock_lock(rpc->hsk);
> +	__hlist_del(&rpc->hash_links);
> +	list_del_rcu(&rpc->active_links);
> +	list_add_tail(&rpc->dead_links, &rpc->hsk->dead_rpcs);
> +	homa_pool_unlink(rpc);
> +	homa_interest_notify_private(rpc);
> +
> +	rpc->hsk->dead_frags += rpc->msgout.num_frags + 1;
> +	if (rpc->hsk->dead_frags > rpc->hsk->homa->max_dead_frags)
> +		/* This update isn't thread-safe; it's just a
> +		 * statistic so it's OK if updates occasionally get
> +		 * missed.
> +		 */
> +		rpc->hsk->homa->max_dead_frags = rpc->hsk->dead_frags;
> +
> +	homa_sock_unlock(rpc->hsk);
> +}
> +
> +/**
> + * homa_rpc_abort() - Terminate an RPC.
> + * @rpc:     RPC to be terminated.  Must be locked by caller.
> + * @error:   A negative errno value indicating the error that caused the abort.
> + *           If this is a client RPC, the error will be returned to the
> + *           application; if it's a server RPC, the error is ignored and
> + *           we just free the RPC.
> + */
> +void homa_rpc_abort(struct homa_rpc *rpc, int error)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	if (!homa_is_client(rpc->id)) {
> +		homa_rpc_end(rpc);
> +		return;
> +	}
> +	rpc->error = error;
> +	homa_rpc_handoff(rpc);
> +}
> +
> +/**
> + * homa_abort_rpcs() - Abort all RPCs to/from a particular peer.
> + * @hnet:    Network namespace; only RPCs in this namespace are aborted.
> + * @addr:    Address (network order) of the destination whose RPCs are
> + *           to be aborted.
> + * @port:    If nonzero, then RPCs will only be aborted if they were
> + *	     targeted at this server port.
> + * @error:   Negative errno value indicating the reason for the abort.
> + */
> +void homa_abort_rpcs(struct homa_net *hnet, const struct in6_addr *addr,
> +		     int port, int error)
> +{
> +	struct homa_socktab_scan scan;
> +	struct homa_sock *hsk;
> +	struct homa_rpc *rpc;
> +
> +	for (hsk = homa_socktab_start_scan(hnet->homa->socktab, &scan); hsk;
> +	     hsk = homa_socktab_next(&scan)) {
> +		if (hsk->hnet != hnet)
> +			continue;
> +
> +		/* Skip the (expensive) lock acquisition if there's no
> +		 * work to do.
> +		 */
> +		if (list_empty(&hsk->active_rpcs))
> +			continue;
> +		if (!homa_protect_rpcs(hsk))
> +			continue;
> +		rcu_read_lock();
> +		list_for_each_entry_rcu(rpc, &hsk->active_rpcs, active_links) {
> +			if (!ipv6_addr_equal(&READ_ONCE(rpc->route)->peer->addr,
> +					     addr))
> +				continue;
> +			if (port && rpc->dport != port)
> +				continue;
> +			homa_rpc_lock(rpc);
> +			if (rpc->state != RPC_DEAD)
> +				homa_rpc_abort(rpc, error);
> +			homa_rpc_unlock(rpc);
> +		}
> +		rcu_read_unlock();
> +		homa_unprotect_rpcs(hsk);
> +	}
> +	homa_socktab_end_scan(&scan);
> +}
> +
> +/**
> + * homa_rpc_reap() - Invoked to release resources associated with dead
> + * RPCs for a given socket. Each call will do a small amount of work; there
> + * may still be unreaped RPCs on return.
> + * @hsk:      Homa socket that may contain dead RPCs. Must not be locked by the
> + *            caller; this function will lock and release.
> + *
> + * Return: A return value of 0 means that we ran out of work to do; calling
> + *         again may not do any work (there could be unreaped RPCs, but if so,
> + *         they cannot currently be reaped).  A value greater than zero means
> + *         there is still more reaping work to be done.
> + */
> +int homa_rpc_reap(struct homa_sock *hsk)
> +{
> +	/* RPC Reaping Strategy:
> +	 *
> +	 * (Note: there are references to this comment elsewhere in the
> +	 * Homa code)
> +	 *
> +	 * This function is separate from homa_rpc_end for two reasons.
> +	 * First, there may be outstanding references to an RPC when
> +	 * homa_rpc_end is invoked; the storage for the RPC cannot be
> +	 * freed until all of those references have been released.
> +	 * Second, reaping an RPC is potentially expensive (if it owns a
> +	 * lot of buffer memory) and homa_rpc_end could be invoked in
> +	 * homa_softirq when there are short messages waiting to be processed.
> +	 * Taking time to reap a long RPC could result in delays for
> +	 * subsequent short RPCs. This second reason is less important
> +	 * now than it used to be (in earlier versions of Homa skbs for both
> +	 * inbound and outbound messages were retained until the RPC was
> +	 * reaped, and freeing the skbs was relatively expensive; now no
> +	 * skbs are retained; there are only pages of tx message memory to
> +	 * return to homa_tx_pool).
> +	 *
> +	 * Thus Homa doesn't reap immediately in homa_rpc_end. Instead, dead
> +	 * RPCs are queued up and reaping occurs in this function, which is
> +	 * invoked later. The challenge is to do this so that (a) we don't allow
> +	 * large numbers of dead RPCs to accumulate and (b) we minimize the
> +	 * impact of reaping on latency of unrelated messages.
> +	 *
> +	 * The primary place where homa_rpc_reap is invoked is when threads
> +	 * are waiting for incoming messages. The thread has nothing else to
> +	 * do (it may even be polling for input), so reaping can be performed
> +	 * with no latency impact on the application.  However, if a machine
> +	 * is overloaded then it may never wait, so this mechanism isn't always
> +	 * sufficient.
> +	 *
> +	 * Homa now reaps in two other places, if reaping while waiting for
> +	 * messages isn't adequate:
> +	 * 1. If too many dead RPCs accumulate, then homa_timer will call
> +	 *    homa_rpc_reap.
> +	 * 2. If the timer thread cannot keep up with all the reaping to be
> +	 *    done then as a last resort homa_dispatch_pkts will reap in small
> +	 *    increments (a few sk_buffs or RPCs) for every incoming batch
> +	 *    of packets. This is undesirable because it will impact Homa's
> +	 *    latency.
> +	 *
> +	 * During the introduction of homa_pools for managing input
> +	 * buffers, freeing of packets for incoming messages was moved to
> +	 * homa_copy_to_user under the assumption that this code wouldn't be
> +	 * on the critical path. However, there is evidence that with
> +	 * fast networks (e.g. 100 Gbps) copying to user space is the
> +	 * bottleneck for incoming messages, and packet freeing takes about
> +	 * 20-25% of the total time in homa_copy_to_user. So, it may eventually
> +	 * be desirable to move packet freeing out of homa_copy_to_user.
> +	 */
> +#define BATCH_MAX_RPCS 5
> +#define BATCH_MAX_FRAGS 30
> +	struct homa_rpc *rpcs[BATCH_MAX_RPCS];
> +	int checked_all_rpcs;
> +	int total_dead_frags;
> +	struct homa_rpc *rpc;
> +	struct homa_rpc *tmp;
> +	int i, num_rpcs;
> +
> +	/* Each iteration through the following loop will reap
> +	 * up to BATCH_MAX_RPCS RPCs.
> +	 */
> +	checked_all_rpcs = list_empty(&hsk->dead_rpcs);
> +	if (checked_all_rpcs)
> +		return 0;
> +	num_rpcs = 0;
> +	total_dead_frags = 0;
> +
> +	homa_sock_lock(hsk);
> +	if (atomic_read(&hsk->protect_count)) {
> +		homa_sock_unlock(hsk);
> +		return 0;
> +	}
> +
> +	/* Collect freeable RPCs. */
> +	list_for_each_entry_safe(rpc, tmp, &hsk->dead_rpcs, dead_links) {
> +		int refs;
> +
> +		if (num_rpcs >= BATCH_MAX_RPCS ||
> +		    total_dead_frags >= BATCH_MAX_FRAGS)
> +			goto release;
> +
> +		/* Make sure that all outstanding uses of the RPC have
> +		 * completed. We can read the reference count safely
> +		 * only when we're holding the lock. Note: it isn't
> +		 * safe to block while locking the RPC here, since we
> +		 * hold hsk->main_lock.
> +		 */
> +		if (homa_rpc_try_lock(rpc)) {
> +			refs = refcount_read(&rpc->refs);
> +			homa_rpc_unlock(rpc);
> +		} else {
> +			refs = 2;
> +		}
> +		if (refs > 1)
> +			continue;
> +
> +		rpcs[num_rpcs] = rpc;
> +		num_rpcs++;
> +		list_del(&rpc->dead_links);
> +		hsk->dead_frags -= (rpc->msgout.num_frags + 1);
> +		total_dead_frags += rpc->msgout.num_frags;
> +	}
> +	checked_all_rpcs = true;
> +
> +	/* Free all of the collected resources; release hsk->main_lock
> +	 * while doing this.
> +	 */
> +release:
> +	homa_sock_unlock(hsk);
> +	for (i = 0; i < num_rpcs; i++) {
> +		rpc = rpcs[i];
> +
> +		/* Free any unconsumed input packets and gaps (there
> +		 * shouldn't usually be any of either).
> +		 */
> +		if (rpc->msgin.length >= 0) {
> +			struct sk_buff *skb;
> +
> +			for (skb = __skb_dequeue(&rpc->msgin.packets); skb;
> +			     skb = __skb_dequeue(&rpc->msgin.packets))
> +				consume_skb(skb);
> +			while (1) {
> +				struct homa_gap *gap;
> +
> +				gap = list_first_entry_or_null(&rpc->msgin.gaps,
> +							       struct homa_gap,
> +							       links);
> +				if (!gap)
> +					break;
> +				list_del(&gap->links);
> +				kfree(gap);
> +			}
> +		}
> +
> +		if (rpc->route) {
> +			homa_route_release(rpc->route);
> +			rpc->route = NULL;
> +		}
> +		homa_pool_release(rpc);
> +		homa_tx_pool_free(hsk->homa, rpc->msgout.frag_nid,
> +				  rpc->msgout.num_frags, rpc->msgout.frags);
> +		WARN_ON(refcount_sub_and_test(rpc->msgout.frag_bytes,
> +					      &hsk->sock.sk_wmem_alloc));
> +		if (rpc->msgout.frags != &rpc->msgout.frag)
> +			kvfree(rpc->msgout.frags);
> +		rpc->state = 0;
> +		rpc->magic = 0;
> +		kfree(rpc);
> +	}
> +	if (num_rpcs > 0)
> +		hsk->sock.sk_write_space(&hsk->sock);
> +	return !checked_all_rpcs;
> +}
> +
> +/**
> + * homa_abort_sock_rpcs() - Abort all outgoing (client-side) RPCs on a given
> + * socket.
> + * @hsk:         Socket whose RPCs should be aborted.
> + * @error:       Zero means that the aborted RPCs should be freed immediately.
> + *               A nonzero value means that the RPCs should be marked
> + *               complete, so that they can be returned to the application;
> + *               this value (a negative errno) will be returned from
> + *               recvmsg.
> + */
> +void homa_abort_sock_rpcs(struct homa_sock *hsk, int error)
> +{
> +	struct homa_rpc *rpc;
> +
> +	if (list_empty(&hsk->active_rpcs))
> +		return;
> +	if (!homa_protect_rpcs(hsk))
> +		return;
> +	rcu_read_lock();
> +	list_for_each_entry_rcu(rpc, &hsk->active_rpcs, active_links) {
> +		if (!homa_is_client(rpc->id))
> +			continue;
> +		homa_rpc_lock(rpc);
> +		if (rpc->state == RPC_DEAD) {
> +			homa_rpc_unlock(rpc);
> +			continue;
> +		}
> +		if (error)
> +			homa_rpc_abort(rpc, error);
> +		else
> +			homa_rpc_end(rpc);
> +		homa_rpc_unlock(rpc);
> +	}
> +	rcu_read_unlock();
> +	homa_unprotect_rpcs(hsk);
> +}
> +
> +/**
> + * homa_rpc_find_client() - Locate client-side information about the RPC that
> + * a packet belongs to, if there is any. Thread-safe without socket lock.
> + * @hsk:      Socket via which packet was received.
> + * @id:       Unique identifier for the RPC.
> + *
> + * Return:    A pointer to the homa_rpc for this id, or NULL if none.
> + *            The RPC will be locked; the caller must eventually unlock it
> + *            by invoking homa_rpc_unlock.
> + */
> +struct homa_rpc *homa_rpc_find_client(struct homa_sock *hsk, u64 id)
> +	__cond_acquires(nonnull, crpc->bucket->lock)
> +{
> +	struct homa_rpc_bucket *bucket = homa_client_rpc_bucket(hsk, id);
> +	struct homa_rpc *crpc;
> +
> +	homa_bucket_lock(bucket, id);
> +	hlist_for_each_entry(crpc, &bucket->rpcs, hash_links) {
> +		if (crpc->id == id)
> +			return crpc;
> +	}
> +	homa_bucket_unlock(bucket, id);
> +	return NULL;
> +}
> +
> +/**
> + * homa_rpc_find_server() - Locate server-side information about the RPC that
> + * a packet belongs to, if there is any. Thread-safe without socket lock.
> + * @hsk:      Socket via which packet was received.
> + * @saddr:    Address from which the packet was sent.
> + * @id:       Unique identifier for the RPC (must have server bit set).
> + *
> + * Return:    A pointer to the homa_rpc matching the arguments, or NULL
> + *            if none. The RPC will be locked; the caller must eventually
> + *            unlock it by invoking homa_rpc_unlock.
> + */
> +struct homa_rpc *homa_rpc_find_server(struct homa_sock *hsk,
> +				      const struct in6_addr *saddr, u64 id)
> +	__cond_acquires(nonnull, srpc->bucket->lock)
> +{
> +	struct homa_rpc_bucket *bucket = homa_server_rpc_bucket(hsk, id);
> +	struct homa_rpc *srpc;
> +
> +	homa_bucket_lock(bucket, id);
> +	hlist_for_each_entry(srpc, &bucket->rpcs, hash_links) {
> +		if (srpc->id == id && ipv6_addr_equal(&srpc->route->peer->addr,
> +						      saddr))
> +			return srpc;
> +	}
> +	homa_bucket_unlock(bucket, id);
> +	return NULL;
> +}
> +
> +/**
> + * homa_rpc_find_from_skb() - Given an skb for a Homa packet, find the homa_rpc
> + * associated with the packet and lock it.
> + * @skb:        Packet buffer; must contain a Homa packet that is "fully
> + *              populated" (e.g. the dev field and IP header are initialized).
> + * @incoming:   True means this is an incoming packet, false means outgoing.
> + * Return:      Pointer an RPC that has been locked; the caller is responsible
> + *              for unlocking it. If no RPC could be found, NULL is returned.
> + */
> +struct homa_rpc *homa_rpc_find_from_skb(struct sk_buff *skb, bool incoming)
> +{
> +	struct homa_common_hdr *h;
> +	struct homa_sock *hsk;
> +	struct homa_net *hnet;
> +	struct homa_rpc *rpc;
> +	int port;
> +	u64 id;
> +
> +	/* Find the appropriate socket.*/
> +	h = (struct homa_common_hdr *)skb_transport_header(skb);
> +	id = be64_to_cpu(h->sender_id);
> +	if (incoming) {
> +		port = ntohs(h->dport);
> +		id ^= 1;
> +	} else {
> +		port = ntohs(h->sport);
> +	}
> +	hnet = homa_net(dev_net(skb->dev));
> +	hsk = homa_sock_find(hnet, port);
> +	if (!hsk)
> +		return NULL;
> +
> +	/* Look up the RPC (client and server RPCs are handled differently) */
> +	if (homa_is_client(id)) {
> +		rpc = homa_rpc_find_client(hsk, id);
> +	} else {
> +		if (skb_is_ipv6(skb)) {
> +			struct in6_addr *addr;
> +
> +			addr = (incoming) ? &ipv6_hdr(skb)->saddr :
> +					&ipv6_hdr(skb)->daddr;
> +			rpc = homa_rpc_find_server(hsk, addr, id);
> +		} else {
> +			struct in6_addr addr;
> +
> +			if (incoming)
> +				ipv6_addr_set_v4mapped(ip_hdr(skb)->saddr,
> +						       &addr);
> +			else
> +				ipv6_addr_set_v4mapped(ip_hdr(skb)->daddr,
> +						       &addr);
> +			rpc = homa_rpc_find_server(hsk, &addr, id);
> +		}
> +	}
> +	sock_put(&hsk->sock);
> +	return rpc;
> +}
> +
> +/**
> + * homa_rpc_get_info() - Extract information from an RPC for returning to
> + * an application via the HOMAIOCINFO ioctl.
> + * @rpc:   RPC for which information is desired.
> + * @info:  Structure in which to store the information.
> + */
> +void homa_rpc_get_info(struct homa_rpc *rpc, struct homa_rpc_info *info)
> +	__must_hold(rpc->bucket->lock)
> +{
> +	struct homa_gap *gap;
> +
> +	memset(info, 0, sizeof(*info));
> +	info->id = rpc->id;
> +	if (rpc->hsk->inet.sk.sk_family == AF_INET6) {
> +		info->peer.in6.sin6_family = AF_INET6;
> +		info->peer.in6.sin6_addr = rpc->route->peer->addr;
> +		info->peer.in6.sin6_port = htons(rpc->dport);
> +	} else {
> +		info->peer.in6.sin6_family = AF_INET;
> +		info->peer.in4.sin_addr.s_addr = ipv6_to_ipv4(rpc->route->peer->addr);
> +		info->peer.in4.sin_port = htons(rpc->dport);
> +	}
> +	info->completion_cookie = rpc->completion_cookie;
> +	if (rpc->msgout.length >= 0) {
> +		info->tx_length = rpc->msgout.length;
> +		info->tx_sent = rpc->msgout.next_xmit_offset;
> +		info->tx_granted = rpc->msgout.length;
> +	} else {
> +		info->tx_length = -1;
> +	}
> +	if (rpc->msgin.length >= 0) {
> +		info->rx_length = rpc->msgin.length;
> +		info->rx_remaining = rpc->msgin.bytes_remaining;
> +		list_for_each_entry(gap, &rpc->msgin.gaps, links) {
> +			info->rx_gaps++;
> +			info->rx_gap_bytes += gap->end - gap->start;
> +		}
> +		info->rx_granted = rpc->msgin.length;
> +		if (skb_queue_len(&rpc->msgin.packets) > 0)
> +			info->flags |= HOMA_RPC_RX_COPY;
> +	} else {
> +		info->rx_length = -1;
> +	}
> +	if (!list_empty(&rpc->buf_links))
> +		info->flags |= HOMA_RPC_BUF_STALL;
> +	if (!list_empty(&rpc->ready_links) &&
> +	    rpc->msgin.bytes_remaining == 0 &&
> +	    skb_queue_len(&rpc->msgin.packets) == 0)
> +		info->flags |= HOMA_RPC_RX_READY;
> +	if (test_bit(RPC_PRIVATE, &rpc->flags))
> +		info->flags |= HOMA_RPC_PRIVATE;
> +}

[Severity: Medium]
Can this report HOMA_RPC_RX_READY for a client RPC that never received
anything? The rx fields above are guarded by rpc->msgin.length >= 0,
but this test reads msgin outside that guard.

homa_rpc_alloc_client() returns a zeroed RPC with msgin.length set to
-1. That leaves msgin.bytes_remaining at 0 and msgin.packets empty.
Suppose a shared (non-private) client RPC is aborted before any
response packet arrives. homa_rpc_abort() sets rpc->error, and
homa_rpc_handoff() puts the RPC on hsk->ready_rpcs. HOMAIOCINFO then
returns rx_length == -1 together with HOMA_RPC_RX_READY.

The UAPI comment in homa.h defines HOMA_RPC_RX_READY as the incoming
message being complete and queued for recvmsg. That isn't true here.
An RPC aborted after a partial response has bytes_remaining > 0 and
doesn't get the flag. So the result depends only on whether a packet
happened to arrive.

Should this test move inside the msgin.length >= 0 block? If the flag
is instead meant to cover any RPC waiting for recvmsg, including failed
ones, should the UAPI description and the bytes_remaining check be
changed to match?

[Severity: Medium]
Is it intended that next_outgoing_id lives in the global struct homa
rather than in struct homa_net? Every client RPC on the host, in every
network namespace, draws its id from this one counter.

An unprivileged user inside its own user and network namespace can
open a Homa socket, issue two client RPCs and read the ids back through
homa_sendmsg_args.id_out, or through HOMAIOCINFO, where
homa_rpc_get_info() copies rpc->id into info->id. The difference
between two consecutive ids is the exact number of client RPCs started
by every other user and namespace on the machine in between. One
namespace can therefore monitor RPC activity in all the others.

It also lets any namespace predict upcoming ids for the whole host,
which makes the id-only matching in homa_rpc_find_client() easier to
exploit.

struct homa_net already holds per-namespace state such as
prev_default_port and num_routes. Could next_outgoing_id move there,
or start from a random value per socket or per namespace? Does anything
depend on ids being unique across namespaces on the same machine, for
example two namespaces that share a source address?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
