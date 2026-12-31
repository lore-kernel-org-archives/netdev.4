Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759977;
	b=abB0KKd5nr8YBfPy/nC+3Oc1LkXwwxEsN7YqUH4oWdj1xzK0+N483KVR06z3gpAGNkMg
	 +QW00aw9wFBDLnXTTi6CLB9NaOQ8qx9VXsArH5rSVtWYyCi473GMJqB+eZWOCFmOPI3DV
	 lRj2V8DBjiJdBRd1BE7bVGw8n7+wNZUX0WuWElZSU2ZmPD56mu4E2saAfbiMtQfF1b9CH
	 41tWqFhySjukRNIL6ib5NUpizlvxZWLPFblnBDQiOwhjGj5W6tnnFxmxExPuqqvzdBnXa
	 yEL5V1lGsRcJdC6ZwgctxlDkAsniOw3omD+LO8/rNllLs5Cxdo4cGiji9RxJjnh8WGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759977;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gL8pfqMQeGaD8gqMqoMqy4WwJzRxKHZI1LrvVcUwr8g=;
	b=1HSmNfxVg5C43FKLfpbM2Yr6g572fOFwTcVXPzYAyayc0lP6OjErk5zQHia3Ui2RVg2d
	 Q3r8Rjg4u7GiF6KZ32IcByLq6JeUmFfnYgczUrovDYY8mqnKHojRUSEJNb+S4faHXWiGf
	 q0kSvF+23iYoPouC5MLxjoYgVEqq1IGu7X7MD9/PXcf3UfJFmiw4eSnwdkf9NcqJ1TZkc
	 yW6YvZ7AK004T2GUfNVoacHKroC3NP3pt2SzVZ6nLr7VDpf+QhELy5Kiiyz11SsN9mFPn
	 Ea4AF6giPyHT/C6ugBARV2cP200VVAE6GyTSFIHQr9kSYQd9jfpCTeneR2GC/v54i9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/eQcAeq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331F3606A31F;
	Thu, 31 Dec 2026 23:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/eQcAeq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2971F000CA;
	Thu, 31 Dec 2026 23:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798759976;
	bh=gL8pfqMQeGaD8gqMqoMqy4WwJzRxKHZI1LrvVcUwr8g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g/eQcAeqiooLDhevkXnbR2JVjZ8BDv5RVPfMJJ474X++mK7GGWRd9ArhVxHwvEJwK
	 t0xZF0zEBxSU3odFf+GPZzBVDmr76MqOHlh1KZN+Q6S8Zby/GWt93cRrCt/HJm0ZJ6
	 nJGzaWeBK56uChFVTKxdbdMjEhm3cDY4ynSmUCs5p7B/xh0CZQLAmTih8rf0LGhJGN
	 ZcG0oUXfMbmEZhbVJ/cfVYe7709CEifUuOlYBLPgOMPUehZ2IzGV2gcuLieGNx8vIM
	 7q6PlNGCmIJ5KFrCXVoCb+SK0hIkmM950PFx7G9qwYWjoIYuJFZLLn9732VefKcl7J
	 6PHVHHN0+7wiQ==
Subject: Re: [PATCH net] net: qrtr: bound transmit flow state per node
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
Date: Thu, 31 Dec 2026 23:32:55 +0000
Message-ID: <179875997574.2435140.10956700981101525581@kernel.org>
In-Reply-To: <20261229113122.3637381-1-shawnq1@163.com>
References: <20261229113122.3637381-1-shawnq1@163.com>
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

Critical: 0 · High: 1 (2) · Medium: 1 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch caps node->qrtr_tx_flow at QRTR_TX_FLOW_MAX_ENTRIES
  (1024), but no entry is removed or recycled while the node is alive.
- [Medium] The new cap QRTR_TX_FLOW_MAX_ENTRIES (1024) applies per struct
  qrtr_node, meaning per endpoint.
- [Low] The kernel-doc for qrtr_tx_wait() says confirm_rx is set when the
  low watermark is passed and that transmission pauses at the high…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but qrtr_tx_wait()
  and qrtr_tx_flow_failed() build the xarray key from a signed int…
- [High] This problem wasn't introduced by this patch, but an
  unprivileged user can sleep indefinitely in qrtr_tx_wait() while…
- [Medium] This problem wasn't introduced by this patch, but
  qrtr_tx_flow_failed() sets flow->tx_failed, which is part of the wait…

--

net: qrtr: bound transmit flow state per node

This commit limits the number of transmit flow objects kept per qrtr_node to
1024. Once the limit is reached, qrtr_tx_wait() falls back to setting
confirm_rx for new destinations instead of allocating a flow.

> diff --git a/net/qrtr/af_qrtr.c b/net/qrtr/af_qrtr.c
> index 45cb8e8c36ca2..ce528c2e7b85a 100644
> --- a/net/qrtr/af_qrtr.c
> +++ b/net/qrtr/af_qrtr.c

[ ... ]

> @@ -158,6 +160,8 @@ struct qrtr_tx_flow {
>  
>  #define QRTR_TX_FLOW_HIGH	10
>  #define QRTR_TX_FLOW_LOW	5
> +/* Bound persistent state created for user-selected destination ports. */
> +#define QRTR_TX_FLOW_MAX_ENTRIES	1024

[Severity: Medium]
Is 1024 large enough for legitimate destinations behind a bridging endpoint?

QRTR_TX_FLOW_MAX_ENTRIES applies per struct qrtr_node, meaning per endpoint,
and one endpoint can carry several remote node ids. From
net/qrtr/af_qrtr.c:qrtr_endpoint_post():

	/* Remote node endpoint can bridge other distant nodes */
	...
	qrtr_node_assign(node, le32_to_cpu(pkt->server.node));

All of those remote nodes share one qrtr_tx_flow table. The name service
limits in net/qrtr/ns.c allow many more destinations than that:

	#define QRTR_NS_MAX_NODES   512
	#define QRTR_NS_MAX_SERVERS 256

Four fully populated bridged nodes would use up the cap, before counting
client ports or stale entries.

If a system sends data to more than 1024 distinct (node, port) pairs through
one endpoint, would the later destinations lose the QRTR_TX_FLOW_HIGH
backpressure in qrtr_tx_wait()? It isn't clear whether real deployments get
there. How was the value chosen relative to the name service limits?

>  
>  static int qrtr_local_enqueue(struct qrtr_node *node, struct sk_buff *skb,
>  			      int type, struct sockaddr_qrtr *from,
> @@ -277,6 +281,10 @@ static int qrtr_tx_wait(struct qrtr_node *node, int dest_node, int dest_port,
>  
>  	mutex_lock(&node->qrtr_tx_lock);
>  	flow = xa_load(&node->qrtr_tx_flow, key);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
the key used here differ from the one used in qrtr_tx_resume() for ports at
or above 0x80000000?

In net/qrtr/af_qrtr.c, qrtr_tx_wait() and qrtr_tx_flow_failed() both take
dest_port as a signed int:

	unsigned long key = (u64)dest_node << 32 | dest_port;

On 64-bit kernels a port such as 0x80000001 is sign-extended, so the node
half of the key becomes all ones. qrtr_tx_resume() builds the key from
unsigned values instead:

	u64 remote_node = le32_to_cpu(pkt->client.node);
	u32 remote_port = le32_to_cpu(pkt->client.port);
	...
	key = remote_node << 32 | remote_port;

The xa_load() in qrtr_tx_resume() would then miss the flow, and pending would
never be reset. Would the 11th data send to such a port, for example
QRTR_PORT_CTRL (0xfffffffe) on a remote node, then sleep in qrtr_tx_wait()
even though the peer replied?

It also looks like flows for the same high port on different bridged nodes
collapse into a single entry.

Would using u32 for dest_node and dest_port in qrtr_tx_wait() and
qrtr_tx_flow_failed() fix the unicast case?

> +	if (!flow && node->qrtr_tx_flow_count >= QRTR_TX_FLOW_MAX_ENTRIES) {
> +		mutex_unlock(&node->qrtr_tx_lock);
> +		return 1;
> +	}

[Severity: High]
Can a local user turn off transmit flow control for other senders by filling
this table?

In net/qrtr/af_qrtr.c, qrtr_tx_flow_count is only ever incremented in
qrtr_tx_wait(). Nothing erases entries from qrtr_tx_flow while the node is
alive. qrtr_tx_resume() resets pending but keeps the entry, closing the
sending socket doesn't release flows, and the only place they are freed is
__qrtr_node_release():

	xa_for_each(&node->qrtr_tx_flow, index, flow)
		kfree(flow);

An unprivileged sender could send one datagram to each of 1024 unused ports
on a remote node and then exit. After that, every new destination on that
node would take this early return, skipping both the pending accounting and
the wait:

	ret = wait_event_interruptible_locked_irq(flow->resume_tx,
						  flow->pending < QRTR_TX_FLOW_HIGH ||

Ordinary port churn could reach the same state over time.

The returned 1 only sets hdr->confirm_rx in qrtr_node_enqueue(). The
QRTR_TYPE_RESUME_TX replies it requests find no flow in qrtr_tx_resume() and
are discarded, so they don't throttle the sender.

A Linux receiver drops packets in qrtr_endpoint_post() once its receive
buffer is full:

	if (sock_queue_rcv_skb(&ipc->sk, skb)) {
		qrtr_port_put(ipc);
		goto err;
	}

Before this patch the fallback was only reached when an allocation failed,
and the next send could still create the flow. Is it intended to become a
persistent state that lasts until node teardown?

Could idle flows be reclaimed, or flow lifetime be tied to the port, with the
cap kept only as a backstop?

>  	if (!flow) {
>  		flow = kzalloc_obj(*flow);
>  		if (flow) {
> @@ -285,12 +293,14 @@ static int qrtr_tx_wait(struct qrtr_node *node, int dest_node, int dest_port,
>  					    GFP_KERNEL))) {
>  				kfree(flow);
>  				flow = NULL;
> +			} else {
> +				node->qrtr_tx_flow_count++;
>  			}
>  		}
>  	}
>  	mutex_unlock(&node->qrtr_tx_lock);
>  
> -	/* Set confirm_rx if we where unable to find and allocate a flow */
> +	/* Set confirm_rx if flow allocation failed or the table is full. */

[Severity: Low]
This isn't a runtime bug, but can the table be full at this point in
qrtr_tx_wait()? That case has already returned 1 above, so a NULL flow here
can only mean that kzalloc_obj() or xa_store() failed.

Should the kernel-doc for qrtr_tx_wait() in net/qrtr/af_qrtr.c be updated as
well? It still says:

 * QRTR_TYPE_RESUME_TX to reset the counter. If the high watermark is hit
 * further transmision should be paused.

A destination first used after the node holds QRTR_TX_FLOW_MAX_ENTRIES flows
is never counted and never paused, and every data packet sent to it carries
confirm_rx.

>  	if (!flow)
>  		return 1;
>  

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
the wait that follows here in qrtr_tx_wait() sleep indefinitely with the
global qrtr_node_lock held?

In net/qrtr/af_qrtr.c, the broadcast path holds that mutex across the
enqueue:

qrtr_sendmsg()
  qrtr_bcast_enqueue()
    mutex_lock(&qrtr_node_lock);
    qrtr_node_enqueue()
      qrtr_tx_wait()
        wait_event_interruptible_locked_irq(flow->resume_tx, ...)

An unprivileged socket that is not bound to the control port can send to
{QRTR_NODE_BCAST, QRTR_PORT_CTRL}. The type stays QRTR_TYPE_DATA, so flow
control applies.

The flow is keyed with the broadcast node id, but qrtr_node_enqueue() puts a
different node id in the header:

	if (to->sq_port == QRTR_PORT_CTRL) {
		hdr->dst_node_id = cpu_to_le32(READ_ONCE(node->nid));

On 64-bit kernels the peer's QRTR_TYPE_RESUME_TX then names node->nid, so
qrtr_tx_resume() doesn't find the broadcast flow and pending isn't cleared.

With at least one remote endpoint that has a node id assigned and hello_sent
set, would the 11th broadcast block with qrtr_node_lock held?

qrtr_node_lookup() takes the same mutex, so remote sends and resume-tx
replies would block behind it. Endpoint registration and closing any bound
qrtr socket would block too.

Changing dest_port to u32 doesn't appear to help here, because the node ids
still differ. Even with matching keys, a peer that never replies would leave
the mutex held. The new cap avoids the wait only if the table is already full
before the broadcast flow is created.

Could the broadcast path avoid sleeping for flow control under
qrtr_node_lock?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
qrtr_tx_flow_failed() in net/qrtr/af_qrtr.c wake flow->resume_tx after
setting tx_failed?

The wait in qrtr_tx_wait() includes flow->tx_failed in its condition, but
qrtr_tx_flow_failed() changes it without a wakeup:

	spin_lock_irq(&flow->resume_tx.lock);
	flow->tx_failed = 1;
	spin_unlock_irq(&flow->resume_tx.lock);

Can this sequence occur with several sockets sending to one destination?

sender A
  qrtr_tx_wait()
    pending reaches QRTR_TX_FLOW_LOW, returns confirm_rx = 1

other senders
  qrtr_tx_wait()
    pending reaches QRTR_TX_FLOW_HIGH

sender B
  qrtr_tx_wait()
    sleeps on flow->resume_tx

sender A
  qrtr_node_enqueue()
    skb_put_padto() or ep->xmit() fails
    qrtr_tx_flow_failed()
      flow->tx_failed = 1, no wakeup

The packet carrying confirm_rx was never sent, so no QRTR_TYPE_RESUME_TX
arrives to wake sender B. It would stay asleep until a signal, endpoint
removal, or a later new sender to the same destination, even though its wait
condition is already true.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229113122.3637381-1-shawnq1%40163.com
