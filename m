Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435764;
	b=0OnVxQaLLRK1dvk4Qj7X2+RJ1ZuDJ62LYjUUy+7TRVzqKAp5MO4FAP/IQpin3ZLKuT2q
	 pEeXjwB47L8v/cGMC2OdCcnd0sBFoUuzyAnEV/vBM/2s1Y2gZD20O9t2znCtp4786tKZr
	 B/RmNIN9y5jAj59RKjHCWzZmtVuCmskOj5/2ob8cddBRqVygWuy9EBJPXLfae/q0bWZmt
	 pgz3EebNdYZ84MHfQTOMD0bLFmEujw9rchWFhQ3/gzD1EXUWdsCbLTJddP3TNEj86OTr6
	 vyJKdooQj5Ou+N/TUDTcQVeyjcJDaAWBgh4AOxPDRs44whcTCjYemiRAVQR95GG0yJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435764;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jAlmjqs1aohIkXNoLqaOwmindfgXuXAzY35XzBM7cQM=;
	b=bzfaUl+fez7TS5eqemkzReKCMQg+0iiLhk8uhdkIfmidFIBNaVQjW9+LPZR+rFLEYurr
	 Tw4+v76fknH/pvQbnYQCre8+SSWnsU/FBIi7VQxb8s2QhDblY4F4udcKR3aiXKfWx8YhO
	 HCoxybV48TNZXv6cdc2X1Z5EyTE/HRpljkmQP7J5Pdmy6cOdN9YnsnKPVAIKgPJ0pMG/H
	 MEpr4bC/IN8EZadbW/eiO8KcXtUHRaqNaEf4u5YfzAkdJV2+gx6vcVc2pfZu11potE7zj
	 wv6DiSQc6ibLnz3VdqGIgCtxN7XYisEwmmGgquwQZha8Esh2IHXavO0C/MmP8QR7neg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Rxw/XuE7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9003606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rxw/XuE7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED45C1F01565;
	Wed, 16 Dec 2026 15:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435764;
	bh=jAlmjqs1aohIkXNoLqaOwmindfgXuXAzY35XzBM7cQM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Rxw/XuE7iFv/eSOZAoYHqO/hFf/4ULj4Es3q+ZUg/wBXnrY48wHrDeUjTCccoGBpo
	 vOVnR8If9ulXLYBwqALRsARAjcjSbrzPc8y79rozNQDhFPkFrSQulWQVbOqj2/mrBh
	 zvsd1LpzjMXOfL0MyDkFkg82KOe1XaJPJBiZTtxHdXyRTDug4tIAEz3gCUDF8S5WHg
	 1SeAX9xZDp8fa7JBjj3f+gLUVMEcx4x9n3X3e8yUiq20EPKLiO737RaUVgopX2apmR
	 cqNOiWjxs0GQTPfxrQYtXUqPPirb6n3K7FDuW+ls8XeIi0RjtOo5Bh5l/w/Hil+Adm
	 +R13d3FxcCIgg==
Subject: Re: [PATCH net RESEND 4/4] rxrpc: Fix release of the ID of a client
 conn displaced from its bundle
From: netdev-bot+sashiko@kernel.org
To: ihopenre@gmail.com
Cc: dhowells@redhat.com, marc.dionne@auristor.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, netdev@vger.kernel.org, linux-afs@lists.infradead.org
Date: Wed, 16 Dec 2026 15:42:43 +0000
Message-ID: <179743576352.3136.17457550061079970157@kernel.org>
In-Reply-To: <20261212174130.138-5-ihopenre@gmail.com>
References: <20261212174130.138-5-ihopenre@gmail.com>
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

Critical: 0 · High: 0 (2) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, a displaced client connection's ID is
  removed from local->conn_ids twice, and the second removal is not…

Pre-existing issues:
- [High] When a connection is displaced from its bundle, its
  bundle->active count is never given back, so non-exclusive bundles…
- [High] A displaced conn that still has active calls frees channel bits
  that now belong to its replacement.

--

rxrpc: Fix release of the ID of a client conn displaced from its bundle

This commit makes rxrpc_unbundle_conn() release the connection ID of a
client connection that rxrpc_add_conn_to_bundle() displaced from its
bundle slot. Before this, the ID was only released when the last ref on
the connection was put. That could happen after rxrpc_destroy_local(),
which triggers the leaked client conn BUG in
rxrpc_purge_client_connections().

> diff --git a/net/rxrpc/conn_client.c b/net/rxrpc/conn_client.c
> index 48519f0de1853..afdc148058ece 100644
> --- a/net/rxrpc/conn_client.c
> +++ b/net/rxrpc/conn_client.c
> @@ -692,6 +692,13 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
>  		rxrpc_put_client_connection_id(bundle->local, conn);
>  		rxrpc_deactivate_bundle(bundle);
>  		rxrpc_put_connection(conn, rxrpc_conn_put_unbundle);
> +	} else {
> +		/* The conn was displaced from the bundle by
> +		 * rxrpc_add_conn_to_bundle(), but still has its ID.  Release
> +		 * that now rather than when the last ref is put as a dead call
> +		 * may hold a ref beyond the destruction of the local endpoint.
> +		 */
> +		rxrpc_put_client_connection_id(bundle->local, conn);

[Severity: Medium]
Does this end up removing the displaced conn's ID from local->conn_ids
twice?

The new comment says the ID is released now rather than when the last ref
is put. The last-put path still releases it, though:

rxrpc_put_connection()
  rxrpc_clean_up_connection()
    rxrpc_kill_client_conn()
      rxrpc_put_client_connection_id(local, conn);

rxrpc_put_client_connection_id() removes by index only. It does not check
who owns the entry:

	idr_remove(&local->conn_ids, conn->proto.cid >> RXRPC_CIDSHIFT);

The commit message says a completed call can hold the conn ref for an
unbounded time. Suppose idr_alloc_cyclic() in
rxrpc_alloc_client_connection() gives the same index to a new connection
during that time. Would the later idr_remove() from
rxrpc_kill_client_conn() then unmap that new, live connection?

If so, rxrpc_find_client_connection_rcu() would miss the new conn's
incoming packets. The index would also look free while the new conn still
uses that CID, so a third conn could be given the same CID.

The in-slot branch above already releases the ID twice in the same way.
This patch adds a second case for displaced conns. Hitting it needs the
cyclic allocator to wrap (about 2^30 allocations) while the old call is
still held.

Could the release be made idempotent? For example, a flag on the conn
could record that the ID is gone, or the entry could be removed only if
idr_find() still returns this conn.

[Severity: High]
This isn't a bug introduced by this patch, but is the displaced conn's
share of bundle->active ever dropped?

Each conn placed in a slot calls rxrpc_activate_bundle() in
rxrpc_add_conn_to_bundle(). When that function displaces old, it clears
the slot and puts the slot ref, but it does not call
rxrpc_deactivate_bundle():

	old = bundle->conns[slot];
	if (old) {
		bundle->conns[slot] = NULL;
		bundle->conn_ids[slot] = 0;
		trace_rxrpc_client(old, -1, rxrpc_client_replace);
		rxrpc_put_connection(old, rxrpc_conn_put_noreuse);
	}
	...
	rxrpc_activate_bundle(bundle);

The in-slot branch of rxrpc_unbundle_conn() does deactivate. The new else
branch is the displaced conn's final unbundle, and it only releases the
ID. rxrpc_destroy_call() drops only the per-call activation. The
activation also leaks if rxrpc_alloc_client_connection() fails after old
was displaced.

If that's right, bundle->active can never reach zero. The
atomic_dec_and_lock() in rxrpc_deactivate_bundle() then never succeeds:

	if (atomic_dec_and_lock(&bundle->active, &local->client_bundles_lock)) {
		if (!bundle->exclusive) {
			_debug("erase bundle");
			rb_erase(&bundle->local_node, &local->client_bundles);
			need_put = true;

Would this leak the non-exclusive bundle along with its key ref and peer
ref? The peer holds a ref on the rxrpc_local, so the local would leak
too, and "Leaked peer" errors would show up at netns exit.

The aborted-conn case in the commit message seems to hit this even with
the patch applied. Should the else branch also call
rxrpc_deactivate_bundle(), or should rxrpc_add_conn_to_bundle() do it when
it displaces old?

[Severity: High]
This is also a pre-existing issue and was not introduced by this patch.
Since the patch adds handling for displaced conns, though: can a displaced
conn that still has active calls free channel bits that now belong to its
replacement?

rxrpc_add_conn_to_bundle() displaces bundle->conns[slot] without checking
whether old still has active channels. It gives the new conn the same
bundle_shift and sets those bits in bundle->avail_chans. The displaced
conn keeps its bundle_shift.

Later, one of the displaced conn's calls disconnects. may_reuse is false
because RXRPC_CONN_DONT_REUSE is set, so rxrpc_disconnect_client_call()
runs:

	chan->call = NULL;
	set_bit(conn->bundle_shift + channel, &conn->bundle->avail_chans);
	conn->act_chans	&= ~(1 << channel);

If the replacement conn's channel at that index is busy, its bit is now
wrongly marked free. rxrpc_activate_channels() then resolves
conn = bundle->conns[slot], which is the replacement. Next,
rxrpc_activate_one_channel() overwrites chan->call and chan->call_id
without checking whether the channel is in use.

Would that silently take over the running call? The server would see a
higher callNumber on that CID and treat the old call as finished. The old
call's in-flight packets would go through chan->call to the new call. When
the old call disconnects, it would hit WARN_ON(chan->call != call).

This looks reachable in two ways. A remote server can abort the conn, or
the ID-distance check in rxrpc_may_reuse_conn() can fail once enough newer
conns exist. Creating AF_RXRPC sockets needs no capability.

Should rxrpc_disconnect_client_call() skip the set_bit() when
bundle->conns[conn->bundle_shift / RXRPC_MAXCALLS] is no longer this conn?

>  	}
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212174130.138-1-ihopenre%40gmail.com
