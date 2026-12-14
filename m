Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235827;
	b=QKJ3FCNRIBIGN9u3rbE3+ntggggNL0l/OYkNMIxTXHcTT+/MVhqBvvNfSKt8n/89tQlf
	 FBagy8Tj5Q4qF38IJqbqRr9Kdlc7AD+ERAFUQFFDTwEBzcIgavBJdQj9tnf6CkWSJIaKO
	 wsN9c42kjftee+F1xcXbSnJSOwymM4wbOdV0glkVc/TjWDR0JHZtOMsdgy7Gqz8kAsTO/
	 mX7Lq+duI8rKO5rs9GYgcZkLPKTFU+JaO49/2K3wlTbsf/04Jpy6q+GhOMH5vODzu1ymL
	 d+DB3nv8H2AQ5/eYzCC93HcZ5L1VEEwQpJ6xGNMEBF+UhXkb32RoSJqkxocmfVcbjcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235827;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tFdjDIpDaBx71fMCZ/SmXeY4ThfcdF5kXAPvaihtXdw=;
	b=ElLelMWWyMrtDjpLCrLVI1HIDLhDTtwppm8Eog5UciT/ksWRPm/BU1q0HFSN4fcEuo0H
	 jorLi2vbLjAVAS0Y8DR5ltRACqJrMkJBAcTGWnB54cE2cjDKM/0nKEHPtZjMJaYYSnTJv
	 mm5SyAofGKTJwFCTaK7OeVytL8NCoVe0NLSgsrJO/eiwMCKDs+19HxDiUzzQF4RQnhaOg
	 dmjW50/4f0dEobNdfh1YpzDzzzTzhrYnU3XJ0UEbS5ZA1e+PJNol/5vGex5S5B+pC4GaZ
	 LhZDFMsCoozuzk1BuQ/G6xSgwqP8OdAyQH2aZFhTWGaDIzEz0E4V/wWUY3z5lppdUaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsQVxUQz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C787606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsQVxUQz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB3F71F00936;
	Mon, 14 Dec 2026 08:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235827;
	bh=tFdjDIpDaBx71fMCZ/SmXeY4ThfcdF5kXAPvaihtXdw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lsQVxUQztbRN4848Bl12DFR2L2EpjNhqB1fe9MCNIkub19IJlJ3nMObqe7TdYSVHs
	 2VN+6dIg5tX8iiXP0TRjXW+k0POKdC3GlxtUoGaJPQBPbN40FIq+t15YimWBVKqoUI
	 cFSFaZPI9+S5uBgn547bFZYk6pRbzZMjYuy1q2i8QM/ULq+rC5tTNKgFQ+jBIpu6/T
	 eUHTR0LWGFip3bTbuXj6GL8hI/Fha9S+lGFO5qNqGjlX4p6Gmt7ip88Ew87tci/e0D
	 Q9xLiroiji4VgkngFl3HsjUEdADlVspNb7f7TTbVEK0oXNl7y8fkmun8Gqf3pUqAvG
	 w19yIhaxPuc+w==
Subject: Re: [PATCH v4 1/4] net: thunderbolt: Fix race condition when the link
 is torn down
From: netdev-bot+sashiko@kernel.org
To: westeri@kernel.org
Cc: netdev@vger.kernel.org, YehezkelShB@gmail.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, Sanath.S@amd.com, Basavaraj.Natikar@amd.com
Date: Mon, 14 Dec 2026 08:10:26 +0000
Message-ID: <179723582631.3136.11927279188437214472@kernel.org>
In-Reply-To: <20261210073029.202930-2-westeri@kernel.org>
References: <20261210073029.202930-2-westeri@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch turns login_work, connected_work and disconnect_work
  into counted disable/enable pairs, but tbnet_suspend() and…
- [Medium] The new accept_login gate in tbnet_handle_packet() is checked
  once, without any lock, before the handler acts on a login.
- [Low] The commit message leaves out two changes the fix depends on.
- [Low] The new kernel-doc for struct tbnet::accept_login says only
  "Remote login requests are acknowledged", but the code uses the field…

Pre-existing issues:
- [High] On the peer-LOGOUT (disconnect_work) and suspend paths,
  tbnet_tear_down() frees the Tx frame pages while tbnet_start_xmit()…
- [High] A peer can send another TBIP_LOGIN while the link is already up
  and overwrite net->remote_transmit_path, which teardown later trusts.

--

net: thunderbolt: Fix race condition when the link is torn down

With this patch, login_work, connected_work and disconnect_work stay
disabled through disable_work()/enable_work() whenever the driver is not
accepting ThunderboltIP logins. A new accept_login flag gates remote LOGIN
and LOGOUT handling. tbnet_tear_down() now uses the carrier state to decide
whether to tear down the rings and paths.

> Fix this by keeping the works disabled whenever we are not accepting
> logins.

[Severity: Low]
This isn't a bug, but the commit message leaves out a few changes that the
fix depends on.

tbnet_tear_down() no longer uses login_sent && login_received to decide
whether to disable the DMA paths, stop and free the rings, and release the
Rx HopID. It now uses netif_carrier_ok(), read under connection_lock.

That change also fixes a second case. With the old check, a pending
connected_work that got cancelled could lead to tb_ring_stop() on rings
that were never started. It could also call tb_xdomain_release_in_hopid()
on a HopID that only tbnet_connected_work() ever allocates.

The new check also depends on the netif_carrier_off() added to
tbnet_probe() before register_netdev(). The carrier is on after
alloc_etherdev(), and tbnet_shutdown() calls tbnet_tear_down() on
interfaces that were never opened. Without the probe change, connected
would be true and net->tx_ring.ring->hop would be a NULL dereference.

Also, a peer LOGOUT now queues disconnect_work only while accept_login is
set.

Since this is tagged for stable (v6.10+), could the commit message mention
the new teardown criterion and the dependency on the probe-time
netif_carrier_off()? A backport could otherwise drop the probe hunk.

> diff --git a/drivers/net/thunderbolt/main.c b/drivers/net/thunderbolt/main.c
> index cf51b9c39f4ee..7cda0f70a1f87 100644
> --- a/drivers/net/thunderbolt/main.c
> +++ b/drivers/net/thunderbolt/main.c
> @@ -164,6 +164,7 @@ struct tbnet_ring {
>   * @remote_transmit_path: HopID the other end is using to send packets to us
>   * @connection_lock: Lock serializing access to @login_sent,
>   *		     @login_received and @transmit_path.
> + * @accept_login: Remote login requests are acknowledged

[Severity: Low]
This isn't a bug, but is this description complete? accept_login is also
a one-shot latch on the TBIP_LOGOUT path in tbnet_handle_packet():

    if (READ_ONCE(net->accept_login)) {
        WRITE_ONCE(net->accept_login, false);
        queue_work(system_long_wq, &net->disconnect_work);
    }

start_login() and tbnet_disconnect_work() set it only after re-enabling
the works. In practice it tracks whether the connection works are armed.

It also sits right after @connection_lock, but every access to it is
lockless through READ_ONCE()/WRITE_ONCE(). Could the kernel-doc say what
the flag means and how it is synchronized?

[ ... ]

> @@ -368,15 +367,23 @@ static void tbnet_free_buffers(struct tbnet_ring *ring)
>  
>  static void tbnet_tear_down(struct tbnet *net, bool send_logout)
>  {
> -	netif_carrier_off(net->dev);
> -	netif_stop_queue(net->dev);
> +	bool connected;
> +	int ret;
>  
> -	stop_login(net);
> +	/* The works stay disabled until we accept logins again */
> +	WRITE_ONCE(net->accept_login, false);
> +	disable_delayed_work_sync(&net->login_work);
> +	disable_work_sync(&net->connected_work);
>  
>  	mutex_lock(&net->connection_lock);
>  
> +	connected = netif_carrier_ok(net->dev);
> +
> +	netif_carrier_off(net->dev);
> +	netif_stop_queue(net->dev);

[Severity: High]
This is a pre-existing issue, but can tbnet_start_xmit() still use the Tx
frames while tbnet_tear_down() frees them on the disconnect_work and
suspend paths?

netif_stop_queue() only sets a bit. Later in the connected block,
tb_ring_stop(net->tx_ring.ring) runs ring_work(). ring_work() cancels
every in-flight Tx frame and calls tbnet_tx_callback() for each one:

drivers/net/thunderbolt/main.c:tbnet_tx_callback() {
    ...
	net->tx_ring.prod++;

	if (tbnet_available_buffers(&net->tx_ring) >= TBNET_RING_SIZE / 2)
		netif_wake_queue(net->dev);
}

That wakes the queue again before tbnet_free_buffers(&net->tx_ring) runs.
Carrier-off goes through linkwatch as a non-urgent event, so the qdisc is
still active at this point.

A concurrent tbnet_start_xmit()->tbnet_get_tx_buffer() could then run:

	index = ring->cons++ & (TBNET_RING_SIZE - 1);
	tf = &ring->frames[index];
	...
	dma_sync_single_for_cpu(dma_dev, tf->frame.buffer_phy, ...

That would sync a buffer that is being unmapped. The memcpy() that
follows could write into a page already passed to __free_pages(), or use
a tf->page that is already NULL.

The cons++ can also race with tbnet_free_buffers() resetting cons and prod
to 0. That can leave cons > prod, so tbnet_available_buffers() returns a
huge value.

The ndo_stop path is fine because dev_deactivate_many() runs first.
However, a peer TBIP_LOGOUT triggers disconnect_work, and
netif_device_detach() on suspend does not prevent the wake either.

The NAPI side is handled by the napi_disable() before tb_ring_stop(),
added in "net: thunderbolt: Stop queueing Rx buffers if allocation fails".
The Tx side still seems open at the end of the series. Is something like
netif_tx_disable() needed before the Tx ring is stopped?

[ ... ]

> @@ -385,7 +392,9 @@ static void tbnet_tear_down(struct tbnet *net, bool send_logout)
>  			if (ret != -ETIMEDOUT)
>  				break;
>  		}
> +	}
>  
> +	if (connected) {
>  		/* Tear the paths down before stopping the rings.  This mirrors
>  		 * tbnet_connected_work(), which enables the paths last so the
>  		 * Rx ring is primed before packets can arrive.  Stopping a

[Severity: High]
This isn't a bug introduced by this patch, but can the
net->remote_transmit_path used in this block differ from the HopID that
was actually allocated?

While the link is up, both netif_running() and accept_login are true. A
second TBIP_LOGIN from the peer therefore reaches this code in
tbnet_handle_packet():

	mutex_lock(&net->connection_lock);
	net->login_received = true;
	net->remote_transmit_path = pkg->transmit_path;

The queued tbnet_connected_work() returns early on netif_carrier_ok().
Nothing re-syncs the new value with the HopID from
tb_xdomain_alloc_in_hopid() or the tunnel from tb_xdomain_enable_paths().

On the next teardown, this block passes the peer-chosen value to
tb_xdomain_disable_paths() and tb_xdomain_release_in_hopid().

Under the software CM, __tb_disconnect_xdomain_paths() matches tunnels by
exact path through tb_tunnel_match_dma(). The real Rx tunnel would then
stay active while the Rx ring is stopped and its buffers are freed.

The HopID that was really allocated would leak, so later
tb_xdomain_alloc_in_hopid() calls for it would fail.

ida_free() on an id this driver never allocated would either hit:

	WARN(1, "ida_free called for id=%d which is not allocated.\n", id);

or release a HopID owned by another service on the same XDomain.

There is also a smaller race. tbnet_connected_work() reads
net->remote_transmit_path without connection_lock across the alloc, the
compare and enable_paths, and the handler can rewrite it in the meantime.

Should the LOGIN handler ignore or validate transmit_path changes while
the link is up? The new accept_login gate doesn't cover this, because it
is open whenever the link is connected.

[ ... ]

> @@ -451,7 +460,7 @@ static int tbnet_handle_packet(const void *buf, size_t size, void *data)
>  	switch (pkg->hdr.type) {
>  	case TBIP_LOGIN:
>  		netdev_dbg(net->dev, "remote login request received\n");
> -		if (!netif_running(net->dev))
> +		if (!netif_running(net->dev) || !READ_ONCE(net->accept_login))
>  			break;
>  
>  		ret = tbnet_login_response(net, route, sequence,

[Severity: Medium]
Is this check enough to stop logins from being accepted during teardown?
accept_login is read once without connection_lock. It isn't checked again
before the handler ACKs the peer and updates its state:

	ret = tbnet_login_response(net, route, sequence, ...);
	if (!ret) {
		...
		mutex_lock(&net->connection_lock);
		net->login_received = true;
		net->remote_transmit_path = pkg->transmit_path;

tbnet_tear_down() clears accept_login before it takes connection_lock.
tb_xdomain_handle_request() drops xdomain_lock before it calls the
handler. So this ordering seems possible:

CPU1 (tbnet_handle_packet)          CPU2 (tbnet_tear_down)
READ_ONCE(accept_login) == true
                                    WRITE_ONCE(accept_login, false)
                                    disable works
                                    mutex_lock(connection_lock)
                                    login_received == false, no LOGOUT
                                    reset state, mutex_unlock()
tbnet_login_response()
mutex_lock(connection_lock)
login_received = true

The peer then believes its login succeeded, and no LOGOUT is ever sent.

After our open or resume, start_login() resets only our side. The peer
won't requeue its login_work because its login_sent is true. Our
login_received never becomes true, so the handshake can stall.

The connected_work crash stays fixed, because the works are disabled
independently of the flag.

Could tbnet_tear_down() clear accept_login under connection_lock, and the
LOGIN handler check it again under the lock before updating state? Another
option is to decide whether to ACK while holding the lock.

[ ... ]

> @@ -1454,9 +1479,9 @@ static int tbnet_suspend(struct device *dev)
>  	struct tb_service *svc = tb_to_service(dev);
>  	struct tbnet *net = tb_service_get_drvdata(svc);
>  
> -	stop_login(net);
>  	if (netif_running(net->dev)) {
>  		netif_device_detach(net->dev);
> +		disable_work_sync(&net->disconnect_work);
>  		tbnet_tear_down(net, true);
>  	}
>  

[Severity: Medium]
Can the work disable counts get out of balance across suspend and resume?
The disable here and the start_login() in tbnet_resume() each depend on
their own netif_running() check:

drivers/net/thunderbolt/main.c:tbnet_resume() {
    ...
	if (netif_running(net->dev)) {
		netif_device_attach(net->dev);
		start_login(net);
	}
    ...
}

After probe, each work has a disable count of 1. tbnet_open()->
start_login() brings it to 0. tbnet_stop() and tbnet_suspend() each raise
it by one.

Suppose the device is running at suspend and gets closed before resume.
One example is a kernel-side dev_close() from netns cleanup, which
netif_device_detach() doesn't block. tbnet_stop() then takes the counts
from 1 to 2. Resume sees !netif_running() and skips start_login(), and
the next tbnet_open() only brings the counts back to 1.

>From then on, queue_delayed_work(&net->login_work, ...) and every
queue_work() are silent no-ops. The interface can never complete a
ThunderboltIP login until the service is re-probed.

The opposite case: the device is down at suspend and opened before
resume. start_login() takes the counts from 1 to 0, and resume then calls
start_login() again. That would hit the "workqueue: work disable count
underflowed" WARN_ONCE in work_offqd_enable().

The old start_login()/stop_login() only queued and cancelled work, so
they could safely run more than once. Should suspend record whether it
actually disabled the works, and resume use that record instead of a
fresh netif_running() check?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210073029.202930-1-westeri%40kernel.org
