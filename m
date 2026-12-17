Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503848;
	b=auwBFgbiPjAeXvAnJAzsIkGAYpJAOI2xdOmbTXj74nsxrctUq/swEj4e+TVzeLD45Hda
	 rnOA8UkWX40byBkRlxjp0g0TRJX8ruV8cP/e6Nf7NRBadiDgRtxXIsshOLgM34LgeKj6t
	 h3j4Kyv22584q5vkYWRUxanK6tUpSaMqNm3AzTL748Ir8sq1s4GukaaqkVmy4dsTd5wKE
	 enZeO685rvknp9ONPjfx8cyHi4EGU3UkP5Dz+vqOv559Hbztd6WpLbaz4pdFrYBhPuBts
	 xhVKU/DQH5YC78dE00HP+i+RGOD3YYgzzk0KNb9TT3SwPfd2fMc9sS+9eESYC2o0XUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0BDnHPw3MzJ0aJ4WCIfEUDaDes4iXlCnoXViP15m0E4=;
	b=YMnqaqbWNs4pbQy8SOam0siRe5DSbgZwgqX3QzXh11ZhG83OE9arURr1mVhkkS3p6spe
	 iSdphBxayA3BFQjY49XzIl8t5PI+Ysm93SBzjTJb21YbHJc8kyAva3mwYqFNndSgRyHWK
	 7oPulR5rux/bVhw1Dyc0iqGB1zangBPDdWO7uJJkMVP+fDizANpd6HVr2D1p4epON/3tu
	 On2qYznWo2uKdMBaPKDG6Bjpru7VZDlgONLxJ7T38uf6H1TGTp0gRr057/tDV+cG32tag
	 ZIXnf8Xlo/adot0+mzBLZCPPjJKxIAczbGzqUI7YJturzRPtxC6OKaod/DI7gHwq5ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Iqr7Lkh9;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080AF606A337
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080AF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Iqr7Lkh9
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5602618c178so7202951cf.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797503846; x=1798108646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0BDnHPw3MzJ0aJ4WCIfEUDaDes4iXlCnoXViP15m0E4=;
        b=Iqr7Lkh9L9T9cA9Usxr/fZ++NPvQOkNuVzkBA6C19nYTXuWXaknsoHg6XPPeLURypY
         OYFKg1NU2uhx138i3jw/vE4pjDnFwwJqHTMWAjc9aYvWcOA0853lFDJ40u6UOFAa4K7x
         hApPtRgPCNWlSqpSdUm/yLmT0FuEO57XVqO80=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503846; x=1798108646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0BDnHPw3MzJ0aJ4WCIfEUDaDes4iXlCnoXViP15m0E4=;
        b=DTjh1xDma37LwZuyZIFz4B+StIgQluz4lKa37GFQw3WAucUqixRlbDGk1R2yRpIrMR
         3DTVdeSiKqjRISemdi8NwbEcFSofN0IRd5NZXInye7Z/FnbjUJapzUcDs0xm3jbuR+S+
         TXr+O+yRlui6o1AjpeP1jsi9fpGm7A6mAMKzY4lcFN7syAnAGVRp1vy4reDPdfRhXFXf
         NEtGEpXFtxtZNDykWZXfgEiCQV8uPbEbJsqxrq5NmtTp0rcYFgqU84Xzr6mr+7m18+Wn
         iCoCEBb+BNAmMoOqLznf7fWPzlVuqrbyxbDSE+G73WX7HAZ6FvlkWl2fTaw2OdrBNq9f
         WvCA==
X-Gm-Message-State: AB4q+uHE2VRSbHJ4UM6xSyYxAF4t7cKQjUy+5qxZvxa/idh0/2Q5/Tfr
	sehxZHasRyJTBdfRwM90hGp5dLqUBPyUreVpLwE94n8uvjMBOgVfJ5doQhuNxkYTREPTTbD034T
	k0TtXUw==
X-Gm-Gg: AZFdTZemSC0FGgq222dtTaniAQ9ncN53rMh8f9n6UqquTWh9z3P9KZgNpuTbnf4bnLz
	JNkP8w09oVGZvuK4LDcBZqS2CFoXuTghkW8UyINnQyLyji1IYvB0nHFqD58nDV26P1fdw5wKkVI
	Y0mjp/9crde0GNBR+Qr21r+YHltaYg0I139lk7docnMy+WQftTmbMGj6tFU5d/uuu+PfNO/kzIw
	Jzez5x17Ct1iXRPP2A5S2RjK13+nGBcGA9aidwQnaluE3ZQmYKZUqKDnHuWqAu/ZmGf5IDNueVh
	bU30tcHbuW4WWkxOxO/WtixCG7zqpVMhGC8dSwnP+04nHA8CrE2Wo2ASqKsqw8/FrNoas+7p55k
	mtu02Jg3MCWWel60/Nm91qDaPJlMYzOxsxhd6XF5scfYsZfUpTOdpaKGJq3D+nmEbrFHLU5VUhl
	L0l1xCtvET0TylEnFXUcgKqpcBhrZoq8h55eHK2riQJzOjCSsGojXH5TyCJN/OQBxoo8F7Bjxrj
	UjNPZW3F+cUULdsjPsqqVFGhyVrImbSJScYUUhF1j2DezuVzXZtfgf11x/afyfVh4WwnLftQK5J
	iUiCSMH09TSVPEU4ieynGJ+rTWQ95AZ2ndSJ3fwhDmpGp/VdyG8K6wE4YTvwl+3u3W7i95toQTx
	AxOzpBrnmKnH1JAL9uVZuXuydpC54d6G8B6u8Axh95ARFY7V2DphUnEqZxBoLThlz5MYttwhWrb
	u718P0HalJMV7vp+IjqIzHHdJZTHmr1Ml3fSfZMF0Jk8YR9XLStuf6QH+ACeVvT/SMrgeveIxpt
	3VTPhi0htSM
X-Received: by 2002:a05:622b:1c9:10b0:55c:cff6:5683 with SMTP id d75a77b69052e-560508e3d7emr14789821cf.1.1797503845913;
        Thu, 17 Dec 2026 02:37:25 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92443d00f62sm24374816d6.28.2026.12.17.02.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:37:25 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [RFC PATCH net-next v2 1/2] netdevsim: model a transmit ring and its completions
Date: Thu, 17 Dec 2026 05:36:58 -0500
Message-ID: <netdevsim_tx_ring_model.v2.r0.20261217053601-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <netdevsim_tx_ring_model.v2.r0.20261217053601@mojatatu.com>
References: <netdevsim_tx_ring_model.v2.r0.20261217053601@mojatatu.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The issue:

netdevsim accepts a transmit ring size through ethtool -G and stores it,
but the value has no effect: the transmit path has no ring, so the
stop/wake and NETDEV_TX_BUSY paths cannot be exercised by a test.  The
only backpressure today is the peer's RX ring, which stops this device's
TX queue and is drained by an internal timer, so a test can neither hold a
stop, choose where it lands, nor drive a completion.

The Fix:

Model the ring from the size ethtool already accepts.  A frame handed to
ndo_start_xmit consumes a slot and the queue stops when the slots run out;
the rare case where the ring filled between the queue check and the call
returns NETDEV_TX_BUSY with the skb untouched.  A completion frees slots
and wakes the queue, and a resize quiesces the queues before it
reallocates.

The knobs:

Three per-port debugfs files sit beside the existing fault knobs: tx_hold
turns the slots into backpressure, tx_complete writes a completion, and
tx_busy forces the busy return so the requeue path can be driven on its
own.

Some context:

A ring is only sized by an ethtool -G that changes the transmit value,
and its slots only hold the queue while tx_hold is set, so the default
behaviour is unchanged.

With the hold on, a test can hold a transmit queue stopped, land the stop
mid-list under a GSO segmentation, and complete exactly as many slots as
it chooses, which would also let the existing taprio and ETS offload
emulation put a data path under its control plane.

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v1 -> v2:
 - Free the ring after unregister_netdevice(), and after a grace period on the
   resize path: the peer's receive poll reads the peer's ring under RCU.
 - Hold slots only while the new tx_hold knob is set, so a ring sized by a
   plain ethtool -G cannot park traffic; closing the knob returns the parked
   slots and restarts the queues the reset emptied.
 - Wake every queue that can make progress when tx_busy is cleared, and do
   not wake one the busy knob stopped (the resize wake now uses the same
   helper).
 - Make a resize with an unchanged tx_pending a no-op.
 - Bound qid by num_tx_queues instead of remapping it to queue 0.
 - Reset the counters under the tx lock on open and start the queues there.
 - Do not wake, from the peer receive poll, a queue the peer's own ring
   stopped.
 - Append the new struct members instead of moving the existing ones.

 drivers/net/netdevsim/ethtool.c   |  48 +++++-
 drivers/net/netdevsim/netdev.c    | 233 +++++++++++++++++++++++++++++-
 drivers/net/netdevsim/netdevsim.h |  17 +++
 3 files changed, 296 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netdevsim/ethtool.c b/drivers/net/netdevsim/ethtool.c
index e0c4c96209c4..ad3e7011c785 100644
--- a/drivers/net/netdevsim/ethtool.c
+++ b/drivers/net/netdevsim/ethtool.c
@@ -84,11 +84,54 @@ static int nsim_set_ringparam(struct net_device *dev,
 			      struct netlink_ext_ack *extack)
 {
 	struct netdevsim *ns = netdev_priv(dev);
+	u32 tx_pending = ring->tx_pending;
+	struct nsim_tx_ring *tx_ring;
+	struct nsim_tx_ring *old;
+	unsigned int i;
 
 	ns->ethtool.ring.rx_pending = ring->rx_pending;
 	ns->ethtool.ring.rx_jumbo_pending = ring->rx_jumbo_pending;
 	ns->ethtool.ring.rx_mini_pending = ring->rx_mini_pending;
-	ns->ethtool.ring.tx_pending = ring->tx_pending;
+
+	/* The netlink set path pre-fills the request, so an -G that touches
+	 * only the receive side arrives with the current tx value; keep the
+	 * slot counts for it.
+	 */
+	if (tx_pending == ns->ethtool.ring.tx_pending)
+		return 0;
+
+	/* A resize discards the outstanding slot count only: the frames were
+	 * forwarded or freed in nsim_start_xmit(), and the wake lets the qdisc
+	 * dequeue what it still holds.
+	 */
+	tx_ring = NULL;
+	if (tx_pending) {
+		tx_ring = kvcalloc(dev->num_tx_queues, sizeof(*tx_ring),
+				   GFP_KERNEL);
+		if (!tx_ring)
+			return -ENOMEM;
+		for (i = 0; i < dev->num_tx_queues; i++)
+			tx_ring[i].size = tx_pending;
+	}
+
+	if (netif_running(dev))
+		netif_tx_disable(dev);
+
+	/* Publish under the locks the readers take; the peer poll reads under
+	 * RCU alone, so the grace period before kvfree() is part of the same
+	 * promise.
+	 */
+	old = ns->tx_ring;
+	netif_tx_lock_bh(dev);
+	ns->tx_ring = tx_ring;
+	netif_tx_unlock_bh(dev);
+	synchronize_net();
+	kvfree(old);
+
+	if (netif_running(dev))
+		nsim_tx_wake_ready(ns);
+
+	ns->ethtool.ring.tx_pending = tx_pending;
 	return 0;
 }
 
@@ -292,6 +335,9 @@ static void nsim_ethtool_ring_init(struct netdevsim *ns)
 	ns->ethtool.ring.rx_max_pending = 4096;
 	ns->ethtool.ring.rx_jumbo_max_pending = 4096;
 	ns->ethtool.ring.rx_mini_max_pending = 4096;
+	/* tx_pending keeps its long-standing readout; it sizes the modelled
+	 * ring, and slots are only held while the tx_hold knob is set.
+	 */
 	ns->ethtool.ring.tx_pending = 512;
 	ns->ethtool.ring.tx_max_pending = 4096;
 }
diff --git a/drivers/net/netdevsim/netdev.c b/drivers/net/netdevsim/netdev.c
index 9fe3d58030af..fc77b139f388 100644
--- a/drivers/net/netdevsim/netdev.c
+++ b/drivers/net/netdevsim/netdev.c
@@ -37,9 +37,15 @@ MODULE_IMPORT_NS("NETDEV_INTERNAL");
 
 #define NSIM_RING_SIZE		256
 
+static u32 nsim_tx_avail(const struct nsim_tx_ring *ring)
+{
+	return ring->size - (ring->prod - ring->cons);
+}
+
 static void nsim_start_peer_tx_queue(struct net_device *dev, struct nsim_rq *rq)
 {
 	struct netdevsim *ns = netdev_priv(dev);
+	const struct nsim_tx_ring *ring;
 	struct net_device *peer_dev;
 	struct netdevsim *peer_ns;
 	struct netdev_queue *txq;
@@ -60,6 +66,14 @@ static void nsim_start_peer_tx_queue(struct net_device *dev, struct nsim_rq *rq)
 	if (!netif_tx_queue_stopped(txq))
 		goto out;
 
+	/* Waking a queue its own ring stopped only churns a busy return. */
+	if (READ_ONCE(peer_ns->tx_busy))
+		goto out;
+	ring = READ_ONCE(peer_ns->tx_ring);
+	if (ring && READ_ONCE(peer_ns->tx_hold) &&
+	    !nsim_tx_avail(&ring[idx]))
+		goto out;
+
 	netif_tx_wake_queue(txq);
 out:
 	rcu_read_unlock();
@@ -121,18 +135,77 @@ static int nsim_forward_skb(struct net_device *tx_dev,
 	return nsim_napi_rx(tx_dev, rx_dev, rq, skb);
 }
 
+/* Wake the queues that can make progress: not held, or a free slot. */
+void nsim_tx_wake_ready(struct netdevsim *ns)
+{
+	struct net_device *dev = ns->netdev;
+	unsigned int i;
+	bool hold;
+
+	hold = READ_ONCE(ns->tx_hold) != 0;
+	/* The busy knob stops queues itself; a wake there only bounces off
+	 * the busy return and shows up as a spurious requeue.
+	 */
+	if (READ_ONCE(ns->tx_busy))
+		return;
+
+	netif_tx_lock_bh(dev);
+	for (i = 0; i < dev->num_tx_queues; i++) {
+		struct netdev_queue *txq = netdev_get_tx_queue(dev, i);
+		const struct nsim_tx_ring *ring = ns->tx_ring;
+
+		if (!ring || !hold || nsim_tx_avail(&ring[i]))
+			netif_tx_wake_queue(txq);
+	}
+	netif_tx_unlock_bh(dev);
+}
+
+static void nsim_tx_ring_put(struct netdevsim *ns, unsigned int qid)
+{
+	struct nsim_tx_ring *ring = &ns->tx_ring[qid];
+
+	ring->prod++;
+	netif_txq_maybe_stop(netdev_get_tx_queue(ns->netdev, qid),
+			     nsim_tx_avail(ring), 1, 1);
+}
+
 static netdev_tx_t nsim_start_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	struct netdevsim *ns = netdev_priv(dev);
+	struct nsim_tx_ring *ring = NULL;
 	struct skb_ext *psp_ext = NULL;
 	struct net_device *peer_dev;
 	unsigned int len = skb->len;
 	struct netdevsim *peer_ns;
 	struct netdev_config *cfg;
+	struct netdev_queue *txq;
 	struct nsim_rq *rq;
+	unsigned int qid;
 	int rxq;
 	int dr;
 
+	/* Bound by num_tx_queues so the locked queue and the slot agree. */
+	qid = skb_get_queue_mapping(skb);
+	if (unlikely(qid >= dev->num_tx_queues))
+		qid = 0;
+	txq = netdev_get_tx_queue(dev, qid);
+
+	/* Emulate a driver that only finds the ring full here. */
+	if (unlikely(READ_ONCE(ns->tx_busy))) {
+		netif_tx_stop_queue(txq);
+		return NETDEV_TX_BUSY;
+	}
+
+	/* Slots only hold the queue while the hold knob is set. */
+	if (unlikely(ns->tx_ring) && READ_ONCE(ns->tx_hold)) {
+		ring = &ns->tx_ring[qid];
+		if (unlikely(!nsim_tx_avail(ring))) {
+			/* Filled since the queue check, maybe by a wake. */
+			netif_tx_stop_queue(txq);
+			return NETDEV_TX_BUSY;
+		}
+	}
+
 	rcu_read_lock();
 	if (!skb_frags_readable(skb) ||
 	    (skb_shinfo(skb)->nr_frags &&
@@ -180,7 +253,7 @@ static netdev_tx_t nsim_start_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	rcu_read_unlock();
 	dev_dstats_tx_add(dev, len);
-	return NETDEV_TX_OK;
+	goto out;
 
 out_drop_any:
 	dr = SKB_DROP_REASON_NOT_SPECIFIED;
@@ -189,6 +262,12 @@ static netdev_tx_t nsim_start_xmit(struct sk_buff *skb, struct net_device *dev)
 out_drop_cnt:
 	rcu_read_unlock();
 	dev_dstats_tx_dropped(dev);
+out:
+	/* Charged even when the frame is dropped below: prod - cons counts
+	 * consumed slots, not frames still in the ring.
+	 */
+	if (ring)
+		nsim_tx_ring_put(ns, qid);
 	return NETDEV_TX_OK;
 }
 
@@ -525,6 +604,7 @@ static int nsim_open(struct net_device *dev)
 {
 	struct netdevsim *ns = netdev_priv(dev);
 	struct netdevsim *peer;
+	unsigned int i;
 	int err;
 
 	netdev_assert_locked(dev);
@@ -535,6 +615,20 @@ static int nsim_open(struct net_device *dev)
 
 	nsim_enable_napi(ns);
 
+	/* The completion path walks these under the TX lock, and nothing in
+	 * the core clears a driver's stop: reset and start here, or a parked
+	 * queue stays stopped across a down/up cycle.
+	 */
+	if (ns->tx_ring) {
+		netif_tx_lock_bh(dev);
+		for (i = 0; i < dev->num_tx_queues; i++) {
+			ns->tx_ring[i].prod = 0;
+			ns->tx_ring[i].cons = 0;
+		}
+		netif_tx_unlock_bh(dev);
+	}
+
+	netif_tx_start_all_queues(dev);
 	peer = rtnl_dereference(ns->peer);
 	if (peer && netif_running(peer->netdev)) {
 		netif_carrier_on(dev);
@@ -885,6 +979,118 @@ static const struct netdev_queue_mgmt_ops nsim_queue_mgmt_ops = {
 	.ndo_queue_stop		= nsim_queue_stop,
 };
 
+/* A write completes up to that many slots on every queue, not that many
+ * slots in total.
+ */
+static ssize_t
+nsim_tx_complete_write(struct file *file, const char __user *data,
+		       size_t count, loff_t *ppos)
+{
+	struct netdevsim *ns = file->private_data;
+	struct net_device *dev = ns->netdev;
+	unsigned int pkts, i;
+	char buf[32];
+
+	if (count >= sizeof(buf))
+		return -EINVAL;
+	if (copy_from_user(buf, data, count))
+		return -EFAULT;
+	buf[count] = '\0';
+
+	if (kstrtouint(buf, 0, &pkts))
+		return -EINVAL;
+
+	/* Same lock as the transmit path: no stop/wake gap, and no resize
+	 * can free the ring under the walk.
+	 */
+	netif_tx_lock_bh(dev);
+	if (!ns->tx_ring) {
+		netif_tx_unlock_bh(dev);
+		return -EINVAL;
+	}
+	for (i = 0; i < dev->num_tx_queues; i++) {
+		struct netdev_queue *txq = netdev_get_tx_queue(dev, i);
+		struct nsim_tx_ring *ring = &ns->tx_ring[i];
+		u32 done = min_t(u32, pkts, ring->prod - ring->cons);
+
+		ring->cons += done;
+		if (!READ_ONCE(ns->tx_busy) && nsim_tx_avail(ring) &&
+		    netif_tx_queue_stopped(txq))
+			netif_tx_wake_queue(txq);
+	}
+	netif_tx_unlock_bh(dev);
+
+	return count;
+}
+
+static const struct file_operations nsim_tx_complete_fops = {
+	.open = simple_open,
+	.write = nsim_tx_complete_write,
+	.owner = THIS_MODULE,
+};
+
+static int nsim_tx_busy_get(void *data, u64 *val)
+{
+	struct netdevsim *ns = data;
+
+	*val = READ_ONCE(ns->tx_busy);
+	return 0;
+}
+
+static int nsim_tx_busy_set(void *data, u64 val)
+{
+	struct netdevsim *ns = data;
+
+	WRITE_ONCE(ns->tx_busy, (u32)val);
+	/* The busy return left the queues stopped; nothing else wakes them. */
+	if (!val)
+		nsim_tx_wake_ready(ns);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(nsim_tx_busy_fops, nsim_tx_busy_get,
+			 nsim_tx_busy_set, "%llu\n");
+
+static int nsim_tx_hold_get(void *data, u64 *val)
+{
+	struct netdevsim *ns = data;
+
+	*val = READ_ONCE(ns->tx_hold);
+	return 0;
+}
+
+static int nsim_tx_hold_set(void *data, u64 val)
+{
+	struct netdevsim *ns = data;
+	struct net_device *dev = ns->netdev;
+	unsigned int i;
+
+	WRITE_ONCE(ns->tx_hold, (u32)val);
+	if (val) {
+		/* Start from an empty ring so the hold is deterministic. */
+		netif_tx_lock_bh(dev);
+		for (i = 0; ns->tx_ring && i < dev->num_tx_queues; i++) {
+			ns->tx_ring[i].prod = 0;
+			ns->tx_ring[i].cons = 0;
+		}
+		netif_tx_unlock_bh(dev);
+		/* The reset may have emptied a ring whose queue is stopped. */
+		nsim_tx_wake_ready(ns);
+		return 0;
+	}
+
+	/* Releasing the hold gives the parked slots back. */
+	netif_tx_lock_bh(dev);
+	for (i = 0; ns->tx_ring && i < dev->num_tx_queues; i++)
+		ns->tx_ring[i].cons = ns->tx_ring[i].prod;
+	netif_tx_unlock_bh(dev);
+	nsim_tx_wake_ready(ns);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(nsim_tx_hold_fops, nsim_tx_hold_get,
+			 nsim_tx_hold_set, "%llu\n");
+
 static ssize_t
 nsim_qreset_write(struct file *file, const char __user *data,
 		  size_t count, loff_t *ppos)
@@ -1127,6 +1333,12 @@ static int nsim_init_netdevsim(struct netdevsim *ns)
 		RCU_INIT_POINTER(peer->peer, NULL);
 	RCU_INIT_POINTER(ns->peer, NULL);
 	unregister_netdevice(ns->netdev);
+	/* A concurrent ethtool -G can have sized a ring after the netdev was
+	 * registered and before this failure was seen; once unregistered no
+	 * transmit can reach it.
+	 */
+	kvfree(ns->tx_ring);
+	ns->tx_ring = NULL;
 err_teardown:
 	nsim_tls_teardown(ns);
 	nsim_ipsec_teardown(ns);
@@ -1196,6 +1408,15 @@ struct netdevsim *nsim_create(struct nsim_dev *nsim_dev,
 	ns->qr_dfs = debugfs_create_file("queue_reset", 0200,
 					 nsim_dev_port->ddir, ns,
 					 &nsim_qreset_fops);
+	ns->tx_busy_dfs = debugfs_create_file("tx_busy", 0600,
+					      nsim_dev_port->ddir, ns,
+					      &nsim_tx_busy_fops);
+	ns->tx_complete_dfs = debugfs_create_file("tx_complete", 0200,
+						  nsim_dev_port->ddir, ns,
+						  &nsim_tx_complete_fops);
+	ns->tx_hold_dfs = debugfs_create_file("tx_hold", 0600,
+					      nsim_dev_port->ddir, ns,
+					      &nsim_tx_hold_fops);
 	ns->vlan_dfs = debugfs_create_file("vlan", 0400, nsim_dev_port->ddir,
 					   ns, &nsim_vlan_fops);
 	return ns;
@@ -1215,6 +1436,9 @@ void nsim_destroy(struct netdevsim *ns)
 	debugfs_remove(ns->vlan_dfs);
 	debugfs_remove(ns->qr_dfs);
 	debugfs_remove(ns->pp_dfs);
+	debugfs_remove(ns->tx_hold_dfs);
+	debugfs_remove(ns->tx_complete_dfs);
+	debugfs_remove(ns->tx_busy_dfs);
 	nsim_ethtool_fini(ns);
 
 	if (ns->nb.notifier_call)
@@ -1241,6 +1465,13 @@ void nsim_destroy(struct netdevsim *ns)
 	if (nsim_dev_port_is_pf(ns->nsim_dev_port))
 		nsim_exit_netdevsim(ns);
 
+	/* Only once unregister_netdevice() has run its deactivate can no
+	 * transmit or completion reach the ring any more, so the array is
+	 * freed here rather than while the netdev is still registered.
+	 */
+	kvfree(ns->tx_ring);
+	ns->tx_ring = NULL;
+
 	for_each_set_bit(vid, ns->vlan.ctag, VLAN_N_VID)
 		WARN_ON_ONCE(1);
 	for_each_set_bit(vid, ns->vlan.stag, VLAN_N_VID)
diff --git a/drivers/net/netdevsim/netdevsim.h b/drivers/net/netdevsim/netdevsim.h
index e53da201eb30..04fc05ac395c 100644
--- a/drivers/net/netdevsim/netdevsim.h
+++ b/drivers/net/netdevsim/netdevsim.h
@@ -113,6 +113,13 @@ struct nsim_ethtool {
 	struct ethtool_fecparam fec;
 };
 
+/* One producer/consumer pair per queue, sized from tx_pending. */
+struct nsim_tx_ring {
+	u32 size;
+	u32 prod;
+	u32 cons;
+};
+
 struct nsim_rq {
 	struct napi_struct napi;
 	struct sk_buff_head skb_queue;
@@ -177,12 +184,22 @@ struct netdevsim {
 
 	struct notifier_block nb;
 	struct netdev_net_notifier nn;
+
+	/* The modelled transmit ring and its knobs (see netdev.c).
+	 */
+	struct dentry *tx_complete_dfs;
+	struct nsim_tx_ring *tx_ring;
+	struct dentry *tx_busy_dfs;
+	struct dentry *tx_hold_dfs;
+	u32 tx_busy;
+	u32 tx_hold;
 };
 
 struct netdevsim *nsim_create(struct nsim_dev *nsim_dev,
 			      struct nsim_dev_port *nsim_dev_port,
 			      u8 perm_addr[ETH_ALEN]);
 void nsim_destroy(struct netdevsim *ns);
+void nsim_tx_wake_ready(struct netdevsim *ns);
 bool netdev_is_nsim(struct net_device *dev);
 
 void nsim_ethtool_init(struct netdevsim *ns);

base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
-- 
2.43.0

