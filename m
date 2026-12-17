Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504895;
	b=4HQSAtsSZLyBdT2HMAmND1cNmKSY9nMr2ClTOroNelfseMXgRT+/Z0NvyN1DiBx1jp3X
	 AsQOOwVZewLZAoC89AhT+p4FGj28yj72l11ic0Xtli+bE0/GoPj6t0GmO//ECubxuZX1u
	 xF+toMFvHmRHHcl1BVMzcGoj1QcbL6tNxKWq23wZpSiWnHQFfugVmFuyRJ7TkX7KV2F+I
	 AXx3/TwRWppZId+rDmgJ34rN/A9ztZhXdQafzJbED1LytKJFFYP0Bh7i2g1bNBUf8/cH+
	 udbnitzkPdVaSCXoksuCMMwnH798ymV7/5OSzBa4rVcx++MDdDIsO+aBM856OquWBUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504895;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=A2DO0v00fPQvFus4JqScnoyQC4086GRvTFZEv83ObTA=;
	b=F5fRLGJLoQWpjw55JSkAMsrdRbptN5LnOMZnC0NfnmjgZ8slKlJOJavFgNO+zdaZg6G+
	 Tdae+pqxILJOoKBzlCnW10zWm1xW8LZ9c8zbbP6WTBTQB+UkonnDh4nzUrn+C0sJNgDAy
	 jgt1gbgniev8rcyrO8vYTVT5zBgh0d/rDNc0OWAq7aqFxP+SQm6iJ3baFQuvdM/u2BjtJ
	 i+4vLeOkxx/ENLE6q1et4W+XncWSkSDcYwCk3SbNAsNGHH0aEkXoko06VVeLEFBFJcUr7
	 Ntsmc0iy/hWx6/jFYDwejPADNDbVh0TpskN0WBhs3tVSD14U6O14PD9OxrQIzex+AYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTH3NHUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF97606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTH3NHUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69CCF1F00936;
	Thu, 17 Dec 2026 10:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504894;
	bh=A2DO0v00fPQvFus4JqScnoyQC4086GRvTFZEv83ObTA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nTH3NHUYaSY9aF3Hu3AQdbtxd9yVji1pGguIkX629JIte8rIdBF0y5GlCqFILV+h7
	 VLJaxbXoeyEf8//Pv4nICySMw9eRSdiH5xHgXewkLUioTbQQwcbb1JGZujzwyWjSfp
	 S2FU6A94Lhx5aP5hfYJiRDuvEyvzlEOZ2BzKXyJ9tw2XRwms1x/TIkllfOdwssq+zM
	 M0jtGcdBLVVu+b+uqGh0pK/jZiU/DBXzJv4v+ziRORiLqIjpGGUkIQqfyX6YD4dNVX
	 Ob9QH+raQhokhIGmiMIwhw3r90xOjtizVqwdYneJmm0t/q73GmylJ/V1dBtr8f18ON
	 d/8ZGSwStjpsg==
Subject: Re: [PATCH net v2] wireguard: device: wait for receive processing in
 wg_stop()
From: netdev-bot+sashiko@kernel.org
To: theodorlarionov@gmail.com
Cc: Jason@zx2c4.com, wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Thu, 17 Dec 2026 10:54:53 +0000
Message-ID: <179750489398.3147.3225768221679609280@kernel.org>
In-Reply-To: <20261215075220.973519-1-theodorlarionov@gmail.com>
References: <20261215075220.973519-1-theodorlarionov@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new NAPI quiesce in wg_stop()
  (drivers/net/wireguard/device.c:139-144, napi_disable(&peer->napi);…
- [Medium] wireguard: per-peer napi_disable()/enable() loop in wg_stop()
  stalls RTNL

Pre-existing issues:
- [Medium] In wg_stop(), the per-peer key/handshake clear and staged-
  packet purge (device.c:122-130) run before receive processing is…

--

wireguard: device: wait for receive processing in wg_stop()

This patch changes the order of operations in wg_stop(). It now closes the
sockets first and then waits for receive processing that is still in
flight: wg_receive() callers, the handshake receive workers, the crypt
workqueue, and each peer's NAPI poll. The aim is to keep update_rx_stats()
from writing to dev->tstats after netdev_run_todo() has freed it.

> diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
> index 67b07ee2d6600..69faedee80099 100644
> --- a/drivers/net/wireguard/device.c
> +++ b/drivers/net/wireguard/device.c

[ ... ]

> @@ -127,10 +128,20 @@ static int wg_stop(struct net_device *dev)
>  		wg_noise_reset_last_sent_handshake(&peer->last_sent_handshake);
>  	}
>  	mutex_unlock(&wg->device_update_lock);
> +	wg_socket_reinit(wg, NULL, NULL);
> +	synchronize_net();
>  	while ((skb = ptr_ring_consume(&wg->handshake_queue.ring)) != NULL)
>  		kfree_skb(skb);
> +	for_each_possible_cpu(cpu)
> +		cancel_work_sync(&per_cpu_ptr(wg->handshake_queue.worker, cpu)->work);

[Severity: Medium]
This isn't a bug introduced by this patch, but the per-peer clear loop at
the top of wg_stop() still runs before any of this quiescing:

	list_for_each_entry(peer, &wg->peer_list, peer_list) {
		wg_packet_purge_staged_packets(peer);
		wg_timers_stop(peer);
		wg_noise_handshake_clear(&peer->handshake);
		wg_noise_keypairs_clear(&peer->keypairs);
		...
	}

cancel_work_sync() lets a handshake worker that is already running finish.
If that worker is handling a MESSAGE_HANDSHAKE_INITIATION, it can install a
new keypair after the clear:

wg_receive_handshake_packet()
  wg_packet_send_handshake_response()
    wg_noise_handshake_begin_session()
      add_new_keypair()

wg_noise_handshake_begin_session() only checks peer->is_dead, not
netif_running(). A handshake response can also install a keypair and queue
a keepalive into staged_packet_queue.

__LINK_STATE_START is already cleared at this point, so mod_peer_timer()
won't arm timer_zero_key_material for these keys.

Can the device then stay down while holding live session keys, and reuse
them on the next up? Would it make sense to move the clear loop after the
sockets are closed and the workers are cancelled?

The same window existed before this patch, and it was wider then, because
the handshake workers weren't waited for at all.

>  	atomic_set(&wg->handshake_queue_len, 0);
> -	wg_socket_reinit(wg, NULL, NULL);
> +	flush_workqueue(wg->packet_crypt_wq);
> +	mutex_lock(&wg->device_update_lock);
> +	list_for_each_entry(peer, &wg->peer_list, peer_list) {
> +		napi_disable(&peer->napi);
> +		napi_enable(&peer->napi);

[Severity: Medium]
This second walk over wg->peer_list calls napi_disable() and then
napi_enable() on every peer, one peer at a time. It does this while
holding rtnl_lock and wg->device_update_lock. How does that scale on
a hub with many peers? MAX_PEERS_PER_DEVICE is 1U << 20, and VPN
concentrators with thousands of peers are common.

Each peer adds several costs:

- napi_disable() and napi_enable() each take and drop
  netdev_lock(dev) on their own, so there are 2P lock cycles.
- napi_disable_locked() calls napi_hash_del(). That takes the
  system-wide napi_hash_lock with spin_lock_irqsave(), even though
  wg_peer_create() sets NAPI_STATE_NO_BUSY_POLL.
- If a peer's poll is still scheduled, napi_disable_locked() sleeps
  in usleep_range(20, 200) until the poll finishes. That is likely
  here, because flush_workqueue(wg->packet_crypt_wq) has just let
  the decrypt workers queue packets to the peers.

The waits run serially, peer by peer. An ifdown or a netns teardown
can therefore hold RTNL for a time that grows linearly with the
peer count.

On device deletion the work is repeated. wg_destruct() calls
wg_peer_remove_all(), and peer_remove_after_dead() calls
napi_disable() on every peer again, right after wg_stop() has
re-enabled them.

Could the netdev lock be taken once around the loop, using
napi_disable_locked() and napi_enable_locked() inside it? Separately,
would it help to disable all peers in one pass and re-enable them in
a second pass? Then the polls drain in parallel, and the total wait
is roughly the longest single poll instead of the sum of all of
them.

[Severity: Medium]
Can this leave decrypted skbs stranded in peer->rx_queue?

When flush_workqueue(wg->packet_crypt_wq) returns, the decrypt workers have
pushed all their packets into peer->rx_queue. That queue can hold up to
MAX_QUEUED_PACKETS (1024) entries, and the NAPI weight is 64.

wg_packet_rx_poll() stops at budget and relies on the core to poll again:

drivers/net/wireguard/receive.c:wg_packet_rx_poll() {
    ...
		if (++work_done >= budget)
			break;
	}

	if (work_done < budget)
		napi_complete_done(napi, work_done);
    ...
}

Once napi_disable() has set NAPI_STATE_DISABLE, __napi_poll() completes the
NAPI instead of polling it again:

net/core/dev.c:__napi_poll() {
    ...
	if (unlikely(napi_disable_pending(n))) {
		napi_complete(n);
		return work;
	}
    ...
}

napi_schedule_prep() refuses new schedules while DISABLE is set. After
napi_enable(), the sockets are already NULL, so
wg_queue_enqueue_per_peer_rx() won't call napi_schedule() again. Nothing
polls the remaining entries.

Each queued skb holds a peer reference and a keypair reference. Only the
wg_packet_rx_poll() loop drops them:

next:
		wg_noise_keypair_put(keypair, false);
		wg_peer_put(peer);

When the device is deleted, the path is
wg_destruct()->wg_peer_remove_all()->peer_remove_after_dead(). There,
napi_disable() returns at once because the NAPI is idle. Then
netif_napi_del() and the final wg_peer_put() run, and nothing drains
rx_queue.

Does the peer kref then never reach zero? If so, the wg_peer, its
noise_keypairs, and up to 1024 skbs per peer would leak. rcu_release()
would never wipe the preshared key and session keys, and wg_destruct()'s
rcu_barrier() can't free the peer. Removing a peer while the device is down
looks like it would leak in the same way.

If the device is brought up again instead, the stale packets are delivered
once new traffic schedules the NAPI.

Before this patch, the NAPI kept polling after ndo_stop until rx_queue was
empty, so ifdown and destroy couldn't hit this.

Could rx_queue be drained while the NAPI is disabled, dropping each skb's
keypair and peer references, before napi_enable() is called? For live peer
removal, peer_remove_after_dead() has the same pattern: it flushes the
workqueues and calls napi_disable() without draining rx_queue.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215075220.973519-1-theodorlarionov%40gmail.com
