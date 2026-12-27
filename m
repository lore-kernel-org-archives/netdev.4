Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338258;
	b=y9fpmrvwkyB7Kd/e3jklMTZJFIJHNBdIaZDzG0t2eIjLqNmUuaMqQGop8FpbM/0qRlNy
	 hqxlV50Oc/++2DH/hQ+RVHRQdNmenJ7gB/wVnnUXXPAjtKnsJCUFGPq2e2GtslQT0bAsa
	 BON66PMGmmuUM5cxyVKeXj3QRG+YsQP6H1fNgJUwzlkVm2Qj9NRcE068GTVomCBRMrmvI
	 ie6+Ddm1doxzFFSDxctT4yzeYBh3XXjRRTPmt5H7ItMij10SfkeOO5sqbCTdT1mi4tUyV
	 rKQItpwSK8TpwjXagNydtiAx5dN0XsZo1N05CXgB2V8QroxpoUKO2ZrfWvz3ZnZpVWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338258;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=F1Twdx1HA35Nlnbk5gVLczMeQBwesu8YwMT8EbzxT9U=;
	b=ojrIHUGD4Ce03SWif/HFqoflYB/MGtNwes0S90AXtEF9O/9sn6FRBPPf0HDB5FfUKjlR
	 l9OgBS85DU0efNoVnGD9TjgRRNVG5MNQ8O99kcfXOvFYyKhDN4M8cczT95gEKf+V5smx5
	 jHmfgtTAJc4e9u1qeJXoIOubyG/uuMFD5FDxtjC9xzCttkotdBa9z7cvVoS2DbB8HHgVH
	 RpIitTJmPsdhGtP2yoj1/qlcvyKARI3etShih1QdynObkfHw8wuuS25mNC572OdG5JoHB
	 HyleOnfP3vUHAGlIfqbHJGTuqxyyPLHrHir7jDhyaT5mxe+lCy9TiKKtx4fcfHuwDDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckxB50+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379E0606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 02:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckxB50+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 374941F000D9;
	Sun, 27 Dec 2026 02:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338257;
	bh=F1Twdx1HA35Nlnbk5gVLczMeQBwesu8YwMT8EbzxT9U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ckxB50+SI/eaT76UvRDsD4np4RcRnUFG5yOWRhMlUUzHwYxYkVmHg+sosV1viN+D9
	 8knz6cYq1Y82VJS8AqGAN9cISe84MZ7Wu8vIzgEG8L3vU875hSpXeid4FlzrNW4QJx
	 sPW1YoFliwoPI26YWulS1sB9uILHPx/FEWb2zMSUfDGSyUJS2tH+OKf7heSETDKN4h
	 0Q3w4nlDWBC94B6WfLDmAbLgZEOAt2NsNQ/m3RW4iajAJPzwowWSCMyHxOJ+j7o1q0
	 aWN+iiedXnJBU06vo4Fi8XoqGqzSSTrx4Q3GxclctjaIoGi8vbEqdyFmwz9IaJBI+W
	 iXFBJV1Q4oI2Q==
Subject:
 Re: [PATCH net] tipc: prevent re-arming node timer after node deletion
From: netdev-bot+sashiko@kernel.org
To: zong.carry@gmail.com
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, david.lee@trailofbits.com
Date: Sun, 27 Dec 2026 02:24:16 +0000
Message-ID: <179833825677.179043.13011457247946333149@kernel.org>
In-Reply-To: <20261223021437.1864601-1-zong.carry@gmail.com>
References: <20261223021437.1864601-1-zong.carry@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The orphaned-timer use-after-free that this patch claims to
  close is still reachable through tipc_node_cleanup() in…
- [Low] The patch is tagged Cc: stable and the author has a KASAN
  reproducer, but the commit message says the fix was only compile-…
- [Low] The new kernel-doc for struct tipc_node in net/tipc/node.c says
  '@deleted: node has been deleted from node list', but the flag is set…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but with a UDP
  bearer an in-flight receiver can create a new tipc_node after…
- [Medium] This problem wasn't introduced by this patch, but
  tipc_node_check_dest() in net/tipc/node.c can leak a tipc_node…

--

tipc: prevent re-arming node timer after node deletion

This commit adds a deleted flag to struct tipc_node, set under the node write
lock when a node is removed, and makes tipc_node_check_dest() bail out when
the flag is set. It also switches tipc_node_delete() to timer_shutdown_sync().
The goal is to avoid an orphaned node timer firing after the network namespace
has been freed.

> Compile-tested on v7.4-rc5+ (d14d00a5fea1) with CONFIG_TIPC=y, KASAN,
> and W=1 -Werror; the fix itself was not runtime-tested against the
> reproducer or kernel selftests.
>
> Fixes: b34040227be7 ("tipc: add peer removal functionality")
> Cc: stable@vger.kernel.org

[Severity: Low]
This isn't a code defect, but could the existing reproducer be run against
this patch with KASAN and kmemleak enabled before it is merged or backported?

The patch changes tipc_node_check_dest(), tipc_node_cleanup() and
tipc_node_delete() in net/tipc/node.c and is tagged for stable, but there is
no runtime evidence yet that it stops the reported splat.

As described, the reproducer exercises TIPC_NL_PEER_REMOVE, so it might not
hit the tipc_node_cleanup() path discussed below.

> diff --git a/net/tipc/node.c b/net/tipc/node.c
> index d066fd95c2a35..11f36781bd82b 100644
> --- a/net/tipc/node.c
> +++ b/net/tipc/node.c
> @@ -92,6 +92,7 @@ struct tipc_bclink_entry {
>   * @action_flags: bit mask of different types of node actions
>   * @state: connectivity state vs peer node
>   * @preliminary: a preliminary node or not
> + * @deleted: node has been deleted from node list

[Severity: Low]
This isn't a runtime bug, but does this description of @deleted in struct
tipc_node match how the flag is used?

tipc_nl_peer_rm() and tipc_node_delete() both set the flag and release the
node lock while the node is still on tn->node_list and tn->node_htable:

net/tipc/node.c:tipc_node_delete() {
	...
	node->deleted = true;
	tipc_node_write_unlock_fast(node);
	tipc_node_delete_from_list(node);
	...
}

Would something like "node is being, or has been, deleted; no links may be
added and @timer must not be re-armed (protected by @lock)" be closer to the
actual meaning?

>   * @failover_sent: failover sent or not
>   * @sync_point: sequence number where synch/failover is finished
>   * @list: links to adjacent nodes in sorted list of cluster's nodes

[ ... ]

> @@ -636,9 +638,12 @@ static void tipc_node_delete_from_list(struct tipc_node *node)
>  static void tipc_node_delete(struct tipc_node *node)
>  {
>  	trace_tipc_node_delete(node, true, " ");
> +	tipc_node_write_lock(node);
> +	node->deleted = true;
> +	tipc_node_write_unlock_fast(node);
>  	tipc_node_delete_from_list(node);
>  
> -	timer_delete_sync(&node->timer);
> +	timer_shutdown_sync(&node->timer);
>  	tipc_node_put(node);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can the
single tipc_node_put() for the timer here leave a struct tipc_node reference
behind?

tipc_node_check_dest() in net/tipc/node.c accounts for the timer reference
like this:

	if (!mod_timer(&n->timer, intv))
		tipc_node_get(n);

mod_timer() also returns 0 while tipc_node_timeout() is running, because the
timer has already been detached, yet the timer's existing reference is still
held at that point.

If this happens on a live node with link_cnt going from 0 to 1, and
tipc_node_cleanup() returns false because delete_at has not passed or the
node_list_lock trylock failed, the callback finishes with:

	mod_timer(&n->timer, jiffies + msecs_to_jiffies(n->keepalive_intv));

The return value is ignored, so one timer now holds two references.

tipc_node_delete() and the self-cleanup path each drop only one of them. Does
that leak the node, along with bc_entry.link and crypto_rx?

The new deleted flag doesn't change this, since the node is still live when
the extra reference is taken.

>  }
>  
> @@ -773,7 +778,9 @@ static bool tipc_node_cleanup(struct tipc_node *peer)
>  
>  	tipc_node_write_lock(peer);
>  
> -	if (!node_is_up(peer) && time_after(jiffies, peer->delete_at)) {
> +	if (!peer->deleted && !node_is_up(peer) &&
> +	    time_after(jiffies, peer->delete_at)) {
> +		peer->deleted = true;
>  		tipc_node_clear_links(peer);
>  		tipc_node_delete_from_list(peer);
>  		deleted = true;

[Severity: High]
Can the orphaned timer use-after-free still be reached through
tipc_node_cleanup() in net/tipc/node.c?

The new check in tipc_node_check_dest() covers the case where the node is
deleted first. What happens if tipc_node_check_dest() takes the node lock
first, while tipc_node_timeout() is already running on another CPU?

Take a listed node with link_cnt == 0 that is past delete_at, for example
after its bearer was disabled:

CPU0
expire_timers()
  detach_timer()
  tipc_node_timeout()

CPU1
tipc_node_check_dest()
  tipc_node_write_lock(n)
  n->deleted is false
  link created, link_cnt goes from 0 to 1
  mod_timer() returns 0 and queues the timer
  tipc_node_get(n)
  tipc_node_write_unlock(n)

CPU0
  tipc_node_cleanup()
    peer->deleted = true
    links cleared, node unlinked
    returns true
  tipc_node_put(n)

The timer queued by CPU1 is still pending. When it expires, the new
!peer->deleted test makes tipc_node_cleanup() return false, which
tipc_node_timeout() treats the same as a live node:

	if (!node_is_up(n) && tipc_node_cleanup(n)) {
		/*Removing the reference of Timer*/
		tipc_node_put(n);
		return;
	}

It then falls through to the unconditional mod_timer() at the end of the
function, and does so again on every later expiry.

tipc_node_stop() only walks tn->node_list, so it never shuts this timer down.
After the namespace is freed, wouldn't tipc_node_cleanup() dereference the
stale peer->net in net_generic(), as in the splat in the commit message, and
then call spin_trylock_bh() on freed memory?

One possible fix is to call the non-sync timer_shutdown() when
tipc_node_cleanup() deletes the node, and drop the extra timer reference if a
pending timer was removed. timer_shutdown_sync() can't be used there because
this runs from the timer's own callback.

> @@ -1198,6 +1205,8 @@ void tipc_node_check_dest(struct net *net, u32 addr,
>  		return;
>  
>  	tipc_node_write_lock(n);
> +	if (unlikely(n->deleted))
> +		goto exit;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can an
in-flight UDP bearer receiver create a new tipc_node after tipc_node_stop()
has finished walking the node list?

tipc_udp_disable() in net/tipc/udp_media.c defers the socket release and the
synchronize_net() to a work item:

	INIT_WORK(&ub->work, cleanup_bearer);
	schedule_work(&ub->work);

tipc_net_stop() in net/tipc/net.c then moves straight on to the node list:

	tipc_bearer_stop(net);
	tipc_node_stop(net);

That seems to allow this sequence during namespace teardown:

CPU0
tipc_udp_recv()
  test_bit(0, &b->up) passes
  tipc_rcv()
    tipc_disc_rcv()

CPU1
tipc_net_stop()
  tipc_bearer_stop()
    clears b->up, schedules cleanup_bearer()
  tipc_node_stop()
    deletes all listed nodes

CPU0
      tipc_node_check_dest()
        tipc_node_create()
          allocates a node, arms n->timer, adds it to tn->node_list

The fresh node has deleted == false, so the check added here doesn't apply,
and nothing walks the node list again. Does the timer then fire in
tipc_node_timeout() after struct tipc_net has been freed?

Waiting for UDP receivers before tipc_node_stop(), or having
tipc_node_create() refuse new nodes once the namespace is stopping, would
close this.

>  
>  	le = &n->links[b->identity];
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223021437.1864601-1-zong.carry%40gmail.com
