Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485183;
	b=zbEHlvEVGxR9cT+HHMhwPTyP9GyvWJVd6VkE5Ps0nntvisU/owp9w1GM+IaAN9qNep+a
	 6vklbVmQtLtbynObtiMTT3VWptDUTBacDaFUNbib6yU0mg+QMlRKl6vOgPYNSmLKAeTQh
	 RCC38jet2sCWnJDRGGop+aHsvCulwYeDHKXmSGSi4Ud3UlWfalyUorQ2MQD0wkbQyIPyY
	 P5Zul0mxaa+UnvUXeiNo6185dfQ5Mp7IAegcrJlLZsIxzUWlEzCCmJi14iEyYugYdO/ft
	 eL2Fz8anOcA7HKDW0AGikrc8Dq5E94nh+kCxLmfTccPSBumOfEJS2wJbhGz22fAca8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485183;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uWaQYSmc5hroDyEe/a/obJeArmaKbPpjF5ph6V/tDsI=;
	b=dZBgfIaXhZtvZ7n3orwIDk5ITeVbBPVPyGz167seIgo+jNNnqYBpK+F+LWvbEb12hUiU
	 p+CRCzzsnWsjSLsh9dHwOd3u+xQO3rFe0TB/9IsM2K9ctflVrs06dcx+q0aCEqJOr+mqB
	 rWRNyf4pcw2omNKKmxua6hM4mR7PxZj1o7nJu+2UvVZrQfWUuptFNhcCgmAlczkJBT2jb
	 Ru/xOP85AwTcNJrdfhmj7grHTEkAGTuhqA6UvlQ7LG+pDs4W2mZ2ujzvz2kkKQifeIRF4
	 OHPQcL3xEWvy7M0+ojkJT7jZsvinkvVoUUxu2/ecs4IL7KxWUyQl16eJblbTc+s6fyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PwYNMFVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E76A606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PwYNMFVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500871F000D9;
	Mon, 28 Dec 2026 19:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485183;
	bh=uWaQYSmc5hroDyEe/a/obJeArmaKbPpjF5ph6V/tDsI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PwYNMFVqQW0DMn6Ey+YwVkqTF8NvjDTViiu6ffcwlpcmtaRyp3J54Uy6osT48JnaW
	 5An8BXcMMIUYISYvp2GPX1PaWcXcFPE/Hw2r6S9iGZS+zjkoL4Ir51qAV4qPV49vmG
	 mLJ92OgTtOCKNUYPQkWAJE1//Au+m2Nml8K2CqsATst9ErDuKR7/P/5eHe9zosvh9U
	 aplCHeR1BVoWa4XEWCDzBtKHF2lHyyuh0wXqQ3o35vTvS2UuIA++AD5jv1zl+AoqYT
	 9s82OrBWPUwCH4iRVpSrN1wz6KPXl8HfNN+R1VKccB7PJsnPlYZeJnoXRcOxna3dbz
	 TxY/YGjY+Kf/g==
Subject:
 Re: [PATCH net] rxrpc: Release client connection IDs once and under a lock
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: dhowells@redhat.com, marc.dionne@auristor.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, syzbot+6ec884d5767e64c7dfea@syzkaller.appspotmail.com,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 19:13:01 +0000
Message-ID: <179848518178.179043.5659633248438294120@kernel.org>
In-Reply-To: <20261224190110.1835982-1-omermetekaya0@gmail.com>
References: <20261224190110.1835982-1-omermetekaya0@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (4) · Medium: 1 (2) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] rxrpc_destroy_client_conn_ids() now takes local->conn_ids_lock
  before the leaked-connection check and calls BUG() with the lock still…
- [Low] The commit message describes the bug only as a client
  connection's own ID being released twice or without a lock.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but when
  rxrpc_add_conn_to_bundle() replaces a non-reusable connection in a…
- [High] This problem wasn't introduced by this patch, but when a call
  finishes on a connection that has already been replaced in its bundle…
- [High] This problem wasn't introduced by this patch, but a failed
  client ID allocation can leave local->conn_ids holding internal radix-…
- [High] This problem wasn't introduced by this patch, but if allocating
  a client connection or its ID fails, the call is left on…
- [Medium] This problem wasn't introduced by this patch, but
  rxrpc_kill_client_conn() decrements rxnet->nr_client_conns for every…
- [Medium] This problem wasn't introduced by this patch, but
  rxrpc_client_conn_reap_timeout() wakes the I/O thread only if the reap…
- [Low] This problem wasn't introduced by this patch, but several
  comments in conn_client.c describe a concurrency and teardown model…
- [Low] This problem wasn't introduced by this patch, but the comment in
  rxrpc_find_client_connection_rcu() says client connection IDs 'are…

--

rxrpc: Release client connection IDs once and under a lock

This commit adds a conn_ids_lock around changes to local->conn_ids and a
RXRPC_CONN_HAS_CLIENT_ID flag so that a client connection ID is removed only
once. It also moves the ID release in rxrpc_unbundle_conn() out of the bundle
slot check, so that every discarded connection has its ID released from the
I/O thread.

Closes: https://syzkaller.appspot.com/bug?extid=6ec884d5767e64c7dfea

> The last ref on a client connection can be put by a worker, which then
> calls idr_remove() on local->conn_ids while the I/O thread is changing or
> destroying the tree. The ID has usually been released already by
> rxrpc_unbundle_conn(), so this can also remove an ID that has since been
> given to another connection.

[Severity: Low]
This isn't a bug in the code, but could the commit message also mention
service connections?

Before this patch, rxrpc_clean_up_connection() in net/rxrpc/conn_object.c
passed every dead connection to rxrpc_kill_client_conn(), which ended in an
unconditional removal:

    idr_remove(&local->conn_ids, conn->proto.cid >> RXRPC_CIDSHIFT);

A service connection is never inserted in local->conn_ids, and its CID is
copied from the peer's packet in net/rxrpc/conn_service.c:

rxrpc_new_incoming_connection() {
    ...
	conn->proto.cid		= sp->hdr.cid & RXRPC_CIDMASK;
    ...
}

So reaping a service connection could remove the ID of an unrelated live
client connection on the same endpoint, with no ID reuse needed. The new
RXRPC_CONN_HAS_CLIENT_ID test fixes this as well.

Would it be worth saying so, since it shows that the old behaviour could be
influenced remotely and that a backport needs the flag as well as the lock?

> diff --git a/net/rxrpc/conn_client.c b/net/rxrpc/conn_client.c
> index 48519f0de1853..3bb4f0c1490d8 100644
> --- a/net/rxrpc/conn_client.c
> +++ b/net/rxrpc/conn_client.c
> @@ -45,7 +45,12 @@ static void rxrpc_activate_bundle(struct rxrpc_bundle *bundle)
>  static void rxrpc_put_client_connection_id(struct rxrpc_local *local,
>  					   struct rxrpc_connection *conn)
>  {
> +	if (!test_and_clear_bit(RXRPC_CONN_HAS_CLIENT_ID, &conn->flags))
> +		return;
> +
> +	spin_lock(&local->conn_ids_lock);
>  	idr_remove(&local->conn_ids, conn->proto.cid >> RXRPC_CIDSHIFT);
> +	spin_unlock(&local->conn_ids_lock);
>  }

[Severity: Medium]
This is a pre-existing issue, but should the nr_client_conns decrement in the
caller be limited to client connections too?

The ID release is now gated on RXRPC_CONN_HAS_CLIENT_ID, while the lines just
above it in net/rxrpc/conn_client.c still run for service connections:

rxrpc_kill_client_conn() {
    ...
	trace_rxrpc_client(conn, -1, rxrpc_client_cleanup);
	atomic_dec(&rxnet->nr_client_conns);

	rxrpc_put_client_connection_id(local, conn);
}

The only increment is in rxrpc_alloc_client_connection(), so service
connections never contribute to the counter. They still reach the decrement
when they are reaped:

rxrpc_service_connection_reaper()
  -> rxrpc_put_connection()
    -> rxrpc_clean_up_connection()
      -> rxrpc_kill_client_conn()

Can a remote peer that opens service connections drive nr_client_conns below
zero this way?

rxrpc_discard_expired_client_conns() reads the counter into an unsigned int
and compares it with rxrpc_reap_client_connections. A negative value would
select the 2 second fast expiry instead of the normal 2 minutes. A count that
is too low but not negative would delay the fast expiry instead.

>  /*
> @@ -56,6 +61,7 @@ static void rxrpc_destroy_client_conn_ids(struct rxrpc_local *local)
>  	struct rxrpc_connection *conn;
>  	int id;
>  
> +	spin_lock(&local->conn_ids_lock);
>  	if (!idr_is_empty(&local->conn_ids)) {
>  		idr_for_each_entry(&local->conn_ids, conn, id) {
>  			pr_err("AF_RXRPC: Leaked client conn %p {%d}\n",

[Severity: Medium]
Is it intended that the BUG() in rxrpc_destroy_client_conn_ids()
(net/rxrpc/conn_client.c) now runs with local->conn_ids_lock held?

The BUG() sits just after this loop, before the new spin_unlock():

	spin_lock(&local->conn_ids_lock);
	if (!idr_is_empty(&local->conn_ids)) {
		...
		BUG();
	}

	idr_destroy(&local->conn_ids);
	spin_unlock(&local->conn_ids_lock);

If the check fires without panic_on_oops, the I/O thread exits and never
releases the lock. A connection still in the tree also still has
RXRPC_CONN_HAS_CLIENT_ID set.

If such a leaked connection later gets its final put, would that task spin
forever on conn_ids_lock in rxrpc_put_client_connection_id()? Before this
patch, the BUG() path held no lock.

Could the leak be recorded in a bool, with BUG_ON() called after
spin_unlock(), as rxrpc_destroy_all_connections() does?

> @@ -65,6 +71,7 @@ static void rxrpc_destroy_client_conn_ids(struct rxrpc_local *local)
>  	}
>  
>  	idr_destroy(&local->conn_ids);
> +	spin_unlock(&local->conn_ids_lock);
>  }

[Severity: High]
This is a pre-existing issue, but can rxrpc_destroy_client_conn_ids()
(net/rxrpc/conn_client.c) reach BUG() when no connection has leaked?

rxrpc_alloc_local() seeds the IDR cursor with a random 30-bit value, so the
first ID allocation usually needs several tree levels. In lib/radix-tree.c,
each new node is published as soon as it is allocated, and a later failure
returns without removing the earlier ones:

idr_get_free() {
    ...
			child = radix_tree_node_alloc(gfp, node, root, shift,
							offset, 0, 0);
			if (!child)
				return ERR_PTR(-ENOMEM);
			all_tag_set(child, IDR_FREE);
			rcu_assign_pointer(*slot, node_to_entry(child));
    ...
}

rxrpc_alloc_client_connection() allocates with GFP_ATOMIC | __GFP_NOWARN and
no idr_preload(), so this can fail part way under memory pressure.

If the endpoint is then torn down before another ID has been allocated and
removed along that path, xa_head is still set. idr_is_empty() returns false,
idr_for_each_entry() finds nothing, and BUG() runs in the I/O thread.

Would it be safer to base the check on whether idr_for_each_entry() actually
finds a connection?

[Severity: Low]
This is a pre-existing issue, but several comments in net/rxrpc/conn_client.c
no longer match the code. Could they be updated?

The comment on rxrpc_purge_client_connections() says:

 * Get rid of outstanding client connection preallocations when a local
 * endpoint is destroyed.

but it only calls rxrpc_destroy_client_conn_ids(), which calls BUG() if
anything is outstanding.

The comment on rxrpc_discard_expired_client_conns() says:

 * This may be called from conn setup or from a work item so cannot be
 * considered non-reentrant.

but its only caller is rxrpc_io_thread(), and it edits
local->idle_client_conns without a lock on that basis.

The file header says:

 * The caching state may only be changed if the cache lock is held.

but there is no cache lock in net/rxrpc/.

[ ... ]

> @@ -162,13 +169,16 @@ rxrpc_alloc_client_connection(struct rxrpc_bundle *bundle)
>  	if (!conn)
>  		return ERR_PTR(-ENOMEM);
>  
> +	spin_lock(&local->conn_ids_lock);
>  	id = idr_alloc_cyclic(&local->conn_ids, conn, 1, 0x40000000,
>  			      GFP_ATOMIC | __GFP_NOWARN);
> +	spin_unlock(&local->conn_ids_lock);

[Severity: Low]
This is a pre-existing issue, but is the comment about these IDs in
rxrpc_find_client_connection_rcu() (net/rxrpc/conn_object.c) accurate?

	/* Look up client connections by connection ID alone as their
	 * IDs are unique for this machine.
	 */
	conn = idr_find(&local->conn_ids, sp->hdr.cid >> RXRPC_CIDSHIFT);

rxrpc_alloc_local() gives each rxrpc_local its own IDR and its own randomly
seeded cursor, so two endpoints can hold the same ID. The lookup is correct
because it searches local->conn_ids.

Should the comment say that the IDs are unique within the local endpoint?

>  	if (id < 0) {
>  		kfree(conn);
>  		return ERR_PTR(id);
>  	}

[Severity: High]
This is a pre-existing issue, but what completes or retries the call when
rxrpc_alloc_client_connection() (net/rxrpc/conn_client.c) returns an error,
either here or for the connection allocation above?

The caller stores the error in a field that nothing reads:

rxrpc_add_conn_to_bundle() {
    ...
	conn = rxrpc_alloc_client_connection(bundle);
	if (IS_ERR(conn)) {
		bundle->alloc_error = PTR_ERR(conn);
		return false;
	}
    ...
}

By then rxrpc_connect_client_calls() has already moved the call to
bundle->waiting_calls, and it just skips activation:

		list_move_tail(&call->wait_link, &bundle->waiting_calls);
		...
		if (rxrpc_bundle_has_space(bundle))
			rxrpc_activate_channels(bundle);

rxrpc_io_thread() only calls rxrpc_connect_client_calls() again when
local->new_client_calls is non-empty. The call timer is not running either,
as it is started in rxrpc_activate_one_channel().

The sender waits in rxrpc_wait_to_be_connected() (net/rxrpc/sendmsg.c), whose
loop does not exit when the timeout reaches zero:

		*timeo = schedule_timeout(*timeo);

Can the sender block here until another call happens to use the same bundle?
An exclusive call has a bundle of its own, so no other call would come along.
With RXRPC_UNINTERRUPTIBLE, a signal would not end the wait either.

Could the waiting call be completed with bundle->alloc_error, or a retry be
scheduled?

[ ... ]

> @@ -682,6 +692,8 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
>  	if (conn->flags & RXRPC_CONN_FINAL_ACK_MASK)
>  		rxrpc_process_delayed_final_acks(conn, true);
>  
> +	rxrpc_put_client_connection_id(bundle->local, conn);
> +
>  	bindex = conn->bundle_shift / RXRPC_MAXCALLS;
>  	if (bundle->conns[bindex] == conn) {
>  		_debug("clear slot %u", bindex);
> @@ -689,7 +701,6 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
>  		bundle->conn_ids[bindex] = 0;
>  		for (i = 0; i < RXRPC_MAXCALLS; i++)
>  			clear_bit(conn->bundle_shift + i, &bundle->avail_chans);
> -		rxrpc_put_client_connection_id(bundle->local, conn);
>  		rxrpc_deactivate_bundle(bundle);

[Severity: High]
This is a pre-existing issue, but does the bundle leak when a connection has
been replaced in its slot?

The ID release now covers replaced connections, but in rxrpc_unbundle_conn()
(net/rxrpc/conn_client.c) the rxrpc_deactivate_bundle() call is still inside
the slot check.

rxrpc_add_conn_to_bundle() drops the old connection from the slot without a
deactivate, then takes another active count for the new one:

	old = bundle->conns[slot];
	if (old) {
		bundle->conns[slot] = NULL;
		...
		rxrpc_put_connection(old, rxrpc_conn_put_noreuse);
	}
	...
	rxrpc_activate_bundle(bundle);

When the old connection is later discarded from the idle list, the slot no
longer matches, so its active count is never dropped.

For a non-exclusive bundle, bundle->active then never reaches zero. The
bundle stays in local->client_bundles, along with its peer and key
references, and the peer in turn pins the rxrpc_local.

It looks like a server can trigger this by sending a connection-level abort,
which sets RXRPC_CONN_DONT_REUSE while the connection is still in its slot.
The next call on that bundle then does the replacement.

Should rxrpc_add_conn_to_bundle() drop the old connection's active count when
it replaces it?

>  		rxrpc_put_connection(conn, rxrpc_conn_put_unbundle);
>  	}

[Severity: High]
This is a pre-existing issue, but does rxrpc_disconnect_client_call()
(net/rxrpc/conn_client.c) need the same slot ownership check that
rxrpc_unbundle_conn() has here?

It returns the channel to the bundle without checking that the connection
still occupies its slot:

	/* Deactivate the channel. */
	chan->call = NULL;
	set_bit(conn->bundle_shift + channel, &conn->bundle->avail_chans);

Can this sequence occur?

  call A runs on channel 0 of conn C1 in slot 0
  C1 becomes non-reusable while A is still active
  call B arrives, C2 replaces C1 in slot 0, B takes C2 channel 0
  A completes on C1 and sets bit 0 in avail_chans again
  call C arrives and rxrpc_activate_channels() picks bit 0 on C2

rxrpc_activate_one_channel() would then overwrite the channel while B is
still using it:

	chan->call_id		= call_id;
	chan->call_debug_id	= call->debug_id;
	chan->call		= call;

Packets for B would be queued to C, and B would later hit
WARN_ON(chan->call != call) in rxrpc_disconnect_client_call() and return
without completing its disconnection.

C1 can become non-reusable under a long-running call when
rxrpc_may_reuse_conn() finds its ID too far from the IDR cursor.

> diff --git a/net/rxrpc/local_object.c b/net/rxrpc/local_object.c
> index 169f9dfdaa77f..5a7acd595e119 100644
> --- a/net/rxrpc/local_object.c
> +++ b/net/rxrpc/local_object.c
> @@ -140,6 +140,7 @@ static struct rxrpc_local *rxrpc_alloc_local(struct net *net,
>  		memcpy(&local->srx, srx, sizeof(*srx));
>  		local->srx.srx_service = 0;
>  		idr_init(&local->conn_ids);
> +		spin_lock_init(&local->conn_ids_lock);

[Severity: Medium]
This is a pre-existing issue, but is the test in
rxrpc_client_conn_reap_timeout() (net/rxrpc/local_object.c) inverted?

	if (!local->kill_all_client_conns &&
	    test_and_set_bit(RXRPC_CLIENT_CONN_REAP_TIMER, &local->client_conn_flags))
		rxrpc_wake_up_io_thread(local);

test_and_set_bit() returns the old value, and rxrpc_io_thread() clears the
bit each time it handles a reap. On a normal timer expiry the old value is 0,
so the flag gets set but the I/O thread is not woken.

On a quiet endpoint, would idle client connections and their IDs then be held
until a packet, a new call or endpoint shutdown wakes the thread?

Should this be !test_and_set_bit(...)?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224190110.1835982-1-omermetekaya0%40gmail.com
