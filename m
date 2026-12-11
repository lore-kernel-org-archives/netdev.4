Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976761;
	b=KdZugov02DZ3BpEEIfjF1//8TM6YwkZ42KtK4dwLP/aS3HHPHWGeT+mdlkACUNWOQGbf
	 xrfO1qusjqbOsVc46LS/JF4aG839FqKtnmK8ojuRmmPOOMw60tq9LASDbfhjUNz1DX79r
	 yVZ0QB+F9K/kA+ecHOwhKFfZFaSJKBOvMN8MPEqtpKtINSGGaUvx20WveZEcJcP/oooOe
	 nRPUqw0CDh/urSVON9eC7yHO5OhqxgVfd6EX7Mx5LEifFz0UAph17pg89UGA32Sihu1ti
	 EtfT68hJDUtIpMkvZrhDU6V32tQ3EHsAPNIGHmRbji9/aVpRuVClQ3Kn7PxQzDeDB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976761;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=62tYxKlbY3dIIhrpMEe4x2JWMiv9EcOl8sADquyLztM=;
	b=OSxTCxZ+BWdGVLsCgpskyu0lv+DtG5GEUk00mml8uAe0o05RZ58IaVwgRpoZ7fBuerMP
	 sEbH9ZrMgfwa2nTwPXnTFUNFyaT+KdNoMcV5so5s9tegi+thjSs5Ke3yrj+4d5kfKcFuk
	 QsgLwFMBpq4MaODEycnIhdhVkz/Inby4Zs2YB7RYc1r0mimsxC+v1ECfCfqN3RXX3FYz1
	 xQRvXaffpxhZSYGIItKEfayBYmUvQxsH9YrLZ0FRHOSVANfbC1yoalIof9gfD9eb13gu0
	 vtzH1hnrx08NqxvFjDLGGxL5k1ExAKfeb9AVDXDns0dK3Bg2SWvlKvFFCtL/dYueQYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE27606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE27606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: zesmtpsz7t1796976714t754a1307
X-QQ-Originating-IP: GNg18X1KU6VUBabFxt3sv5up8kUoZjQYgTA3GXlEJhI=
Received: from localhost.localdomain ( [115.204.248.63])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 16:11:52 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11728638405432049428
EX-QQ-RecipientCnt: 11
From: Mengyuan Lou <mengyuanlou@net-swift.com>
To: netdev@vger.kernel.org
Cc: Jiawen Wu <jiawenwu@trustnetic.com>,
	Mengyuan Lou <mengyuanlou@net-swift.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	duanqiangwen@net-swift.com,
	linglingzhang@net-swift.com
Subject: [PATCH net-next v3 1/3] net: libwx: preserve queue stats across reconfiguration
Date: Fri, 11 Dec 2026 16:11:27 +0800
Message-Id: <20261211081129.31638-2-mengyuanlou@net-swift.com>
X-Mailer: git-send-email 2.30.1
In-Reply-To: <20261211081129.31638-1-mengyuanlou@net-swift.com>
References: <20261211081129.31638-1-mengyuanlou@net-swift.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: M8Nb4IeahRgLICbk9q5q2NThjbTgQeAbwmbma5sx+QSCY4Au2pVp2l4d
	bEZ/Lvfe/ftvccklKeiuTVFiRw0SAtwgsbY8IUW3ouAQStlGQyl4tYLCczYi9OxV2A0yJ5d
	hW/1/IOcdFLYjAp60HHhgDdze0+ICfTXwqZzC92kVcQ4Uzx1aZKZgpvm4Deh9ynkwh6vpaZ
	WuWNaqdm2FZDoyEGGFNuaIRI9j/6UbUQJv6/PjYrD2DitOeIY5L9ROg5312sXzZYIGLOIBB
	XVy5NdTUgwCc3mMr+veQ/l0LL1ggA/QpOQ848yWIS3XKweyQofn3AJZEzoM21KiLpyRy1iC
	OFssMqzHX7imZBnNAf7J1cZkhRcfWADjrl063bBBuVw/WLuU1THfh7egwJdWNhbMgBy0UKv
	yDj5t1M2m5+HFzYfeH/NrwKSNe2HjMfapLThocLFxw2QMDpteNgJDaKoco8P+tyiN0nwRq4
	8m+0xM+Z6jMBwUx/bwolIv+0dfXJg0Uo4Y5e/wq9HHBgfMwBJiBIMC2BWV6+84jqYGpt//T
	k0wpIetGWwqVdg/7bXGnW2CFHqDY+HTPO99AD5Ex0CKTjvLAyhqTWtpkGvp7fTyk9fzNxnx
	3OilPpOo/GNrXSipauuW8Fc/MRFWqmrZDj801Ra4DxdXoNuIXqB5cMdfS2pAnOcmKqaGf2O
	f2JSXVsg2R65TdGi6A1qXhGPjjXZeNabOJnwesVIqG8norRVi56AqotZ3B/ome/n9Je3uzv
	xHUQv5aDagZxeN1qWhOpKtWn0Q/lT3d6i90PdGfyeQ3DLtRtfk3yPEhGjyQV0zwNw7tiIR6
	pHDZ6oQzUflC2wPpsIimzkXbm9H+ns2d9fyaaizWNVvr6TXwT8JNViPufvZCYX3hEn7lSsa
	V4n65LeNybfOVgw2kpexPDjIIS3pLGqUs/7RUpL4c7BBGgrbxjvpg4fJtiueCEsjlpECqrC
	T+KBOtOhcNLNrD/Nj7C+1VXjE849whR2f0qKdBkfhwRZ95wbTUU5PILivtV577lIJT6q4Jq
	Vk/5Q8ZS+zZ5+Dpvqwo5yScxroCkTpLr4kh6Z7tlzrlgIWLQ3ZSjAcRO9EjrjlVnvMpz5lv
	QDtMjX7WkJPBhwbKWnO/eNPJZAXmYFPXMkbtrknKj0O84GziyI8YTtXPYPXoy7CvNSghdxH
	ana4
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Retain the per-ring packet, byte and error counters when queue vectors
are freed, so that the legacy statistics keep their history across an
ethtool -L, a reset or a resume. Fold the retained values into the
aggregates through the qstats_base_* accumulators and protect the
ring-to-base handoff with hw_stats_lock.

The accumulators are read under that same lock, which wx_free_q_vector()
holds while it folds a ring and clears its pointer, so a reader cannot
mix a ring with its retained value. The queue counts are sampled under
the lock as well: a count read before it can be paired with base values
from a later reconfiguration, and the snapshot would then leave out the
rings that the reconfiguration added. Clear the queue counts only after
every ring has been folded, so that a reader which pairs the counts with
the base values cannot skip a ring that is still waiting to be folded;
that keeps base plus live rings invariant while a queue vector is being
torn down. The per-queue counters reported by ethtool -S keep describing
the live queues only, so after a reconfiguration they no longer add up
to the aggregates.

Only the aggregate byte and packet counters were updated under a
seqcount, and that seqcount was never initialized: wx_alloc_q_vector()
allocates the rings with kzalloc_flex() and no u64_stats_init() ran
anywhere in the driver, so the zeroed seqcount was used as it was. On
32-bit kernels with CONFIG_DEBUG_LOCK_ALLOC, the first
u64_stats_update_begin() of the NAPI poll path, in wx_clean_tx_irq(),
therefore ran seqcount_acquire() on an uninitialized lockdep_map, which
makes lockdep report a non-static key and turn itself off.

Initialize the seqcounts where the rings are allocated; the per-queue
readers added here need them anyway. Serialize the per-ring counter
updates with them, and the readers that run outside the NAPI context.
Name them after the writer they protect: napi_syncp for the counters
updated from NAPI, xmit_syncp for the ones updated from the xmit path,
so that a new writer goes under the matching lock by name and the two
producers never hold the same seqcount odd at the same time. The
xmit-side lock is only taken when the transmit queue is stopped and when
a full ring defers a packet, not on the normal transmit path, so the
32-bit preemption and seqcount cost is paid at queue-stop boundaries
rather than per packet.

No Fixes: tag is added on purpose: the initialization cannot be
separated from the per-queue readers this series adds, so the lockdep
and torn-read fixes are not queued for stable.

The error counters did not use the seqcount at all: rx_stats and tx_stats
were written by their producers and summed by wx_update_stats() with
plain adds instead of a fetch-and-retry loop, so a 32-bit reader could
see torn values. They are part of the per-ring snapshot now, so put
their updates under the matching seqcount as well.

Rename rx_stats.csum_good_cnt and its accumulator to use
csum_unnecessary_cnt; the local snapshot uses the same wording. The
counter reflects the packets that wx_rx_checksum() hands to the stack
with CHECKSUM_UNNECESSARY.

Count the transmit queue stops in the ring, next to restart_queue, and
report both as retained stop and wake counters. A stop is counted every
time wx_maybe_stop_tx() calls netif_stop_subqueue(), including the
reprieve path that restarts the queue right away, so a queue-full pause
always has its stop counted. tx-stop is defined as queue-full pauses
in Documentation/netlink/specs/netdev.yaml, so the tx hang stop is left
out on purpose and tx-wake is an independent restart count for that
queue. The snapshot type is named after what it holds,
wx_tx_retained_stats, and its wake member already includes the NAPI
wake-ups, so a consumer cannot lose them by adding up only one of the
two producers.

Refresh software aggregates while the device is down or resetting,
while skipping hardware register reads. This keeps retained values
visible through ethtool -S after queue teardown. Use shared ring
snapshots in the aggregation, teardown, stats64 and ethtool readers.

Clearing the ring pointers stays under the lock as well, but the teardown
itself does not stop the device: every caller has already disabled NAPI
and the TX queues, and vectors from a partially failed allocation were
never enabled, so no writer races the fold.

Signed-off-by: Mengyuan Lou <mengyuanlou@net-swift.com>
---
 .../net/ethernet/wangxun/libwx/wx_ethtool.c   |  19 +--
 drivers/net/ethernet/wangxun/libwx/wx_hw.c    |  72 ++++----
 drivers/net/ethernet/wangxun/libwx/wx_lib.c   | 161 ++++++++++++------
 drivers/net/ethernet/wangxun/libwx/wx_type.h  |  82 ++++++++-
 4 files changed, 239 insertions(+), 95 deletions(-)

diff --git a/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c b/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
index 7f22008a5cf2..b4ee424604e7 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
@@ -127,8 +127,9 @@ void wx_get_ethtool_stats(struct net_device *netdev,
 			  struct ethtool_stats *stats, u64 *data)
 {
 	struct wx *wx = netdev_priv(netdev);
+	struct wx_tx_ring_stats tx_stats;
+	struct wx_rx_ring_stats rx_stats;
 	struct wx_ring *ring;
-	unsigned int start;
 	int i, j, k;
 	char *p;
 
@@ -163,11 +164,9 @@ void wx_get_ethtool_stats(struct net_device *netdev,
 			continue;
 		}
 
-		do {
-			start = u64_stats_fetch_begin(&ring->syncp);
-			data[i] = ring->stats.packets;
-			data[i + 1] = ring->stats.bytes;
-		} while (u64_stats_fetch_retry(&ring->syncp, start));
+		wx_ring_get_tx_stats(ring, &tx_stats);
+		data[i] = tx_stats.queue.packets;
+		data[i + 1] = tx_stats.queue.bytes;
 		i += 2;
 	}
 	for (j = 0; j < WX_NUM_RX_QUEUES; j++) {
@@ -178,11 +177,9 @@ void wx_get_ethtool_stats(struct net_device *netdev,
 			continue;
 		}
 
-		do {
-			start = u64_stats_fetch_begin(&ring->syncp);
-			data[i] = ring->stats.packets;
-			data[i + 1] = ring->stats.bytes;
-		} while (u64_stats_fetch_retry(&ring->syncp, start));
+		wx_ring_get_rx_stats(ring, &rx_stats);
+		data[i] = rx_stats.queue.packets;
+		data[i + 1] = rx_stats.queue.bytes;
 		i += 2;
 	}
 	rcu_read_unlock();
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_hw.c b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
index 8385d2ee56c9..ee2a6ad8b801 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_hw.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
@@ -2920,13 +2920,13 @@ void wx_update_stats(struct wx *wx)
 	u64 hw_csum_rx_good = 0, hw_csum_rx_error = 0;
 	u64 restart_queue = 0, tx_busy = 0;
 	int num_rx_queues, num_tx_queues;
+	u64 rsc_count = 0, rsc_flush = 0;
+	bool update_hw_stats;
 	u32 i;
 
-	if (test_bit(WX_STATE_DOWN, wx->state) ||
-	    test_bit(WX_STATE_RESETTING, wx->state))
-		return;
-
 	spin_lock(&wx->hw_stats_lock);
+	update_hw_stats = !test_bit(WX_STATE_DOWN, wx->state) &&
+			  !test_bit(WX_STATE_RESETTING, wx->state);
 
 	num_rx_queues = READ_ONCE(wx->num_rx_queues);
 	num_tx_queues = READ_ONCE(wx->num_tx_queues);
@@ -2934,48 +2934,55 @@ void wx_update_stats(struct wx *wx)
 	/* gather some stats to the wx struct that are per queue */
 	for (i = 0; i < num_rx_queues; i++) {
 		struct wx_ring *rx_ring = rcu_dereference(wx->rx_ring[i]);
+		struct wx_rx_ring_stats ring_stats;
 
 		if (!rx_ring)
 			continue;
-		non_eop_descs += rx_ring->rx_stats.non_eop_descs;
-		alloc_rx_buff_failed += rx_ring->rx_stats.alloc_rx_buff_failed;
-		hw_csum_rx_good += rx_ring->rx_stats.csum_good_cnt;
-		hw_csum_rx_error += rx_ring->rx_stats.csum_err;
+
+		wx_ring_get_rx_stats(rx_ring, &ring_stats);
+
+		non_eop_descs += ring_stats.rx.non_eop_descs;
+		alloc_rx_buff_failed += ring_stats.rx.alloc_rx_buff_failed;
+		hw_csum_rx_good += ring_stats.rx.csum_unnecessary_cnt;
+		hw_csum_rx_error += ring_stats.rx.csum_err;
+		rsc_count += ring_stats.rx.rsc_count;
+		rsc_flush += ring_stats.rx.rsc_flush;
 	}
-	wx->non_eop_descs = non_eop_descs;
-	wx->alloc_rx_buff_failed = alloc_rx_buff_failed;
-	wx->hw_csum_rx_error = hw_csum_rx_error;
-	wx->hw_csum_rx_good = hw_csum_rx_good;
+	wx->non_eop_descs =
+		wx->qstats_base_rx_stats.non_eop_descs + non_eop_descs;
+	wx->alloc_rx_buff_failed =
+		wx->qstats_base_rx_stats.alloc_rx_buff_failed +
+		alloc_rx_buff_failed;
+	wx->hw_csum_rx_error =
+		wx->qstats_base_rx_stats.csum_err + hw_csum_rx_error;
+	wx->hw_csum_rx_good =
+		wx->qstats_base_rx_stats.csum_unnecessary_cnt + hw_csum_rx_good;
 
-	if (test_bit(WX_FLAG_RSC_ENABLED, wx->flags)) {
-		u64 rsc_count = 0;
-		u64 rsc_flush = 0;
-
-		for (i = 0; i < num_rx_queues; i++) {
-			struct wx_ring *rx_ring = rcu_dereference(wx->rx_ring[i]);
-
-			if (!rx_ring)
-				continue;
-
-			rsc_count += rx_ring->rx_stats.rsc_count;
-			rsc_flush += rx_ring->rx_stats.rsc_flush;
-		}
-		wx->rsc_count = rsc_count;
-		wx->rsc_flush = rsc_flush;
-	}
+	/* The ring counters are folded into this value when they are freed,
+	 * so keep it current even while RSC is turned off and no ring can
+	 * add to it.
+	 */
+	wx->rsc_count = wx->qstats_base_rx_stats.rsc_count + rsc_count;
+	wx->rsc_flush = wx->qstats_base_rx_stats.rsc_flush + rsc_flush;
 
 	for (i = 0; i < num_tx_queues; i++) {
 		struct wx_ring *tx_ring = rcu_dereference(wx->tx_ring[i]);
+		struct wx_tx_ring_stats ring_stats;
 
 		if (!tx_ring)
 			continue;
 
-		restart_queue += tx_ring->tx_stats.restart_queue;
-		tx_busy += tx_ring->tx_stats.tx_busy;
+		wx_ring_get_tx_stats(tx_ring, &ring_stats);
+
+		restart_queue += ring_stats.tx.wake;
+		tx_busy += ring_stats.tx.tx_busy;
 	}
 	rcu_read_unlock();
-	wx->restart_queue = restart_queue;
-	wx->tx_busy = tx_busy;
+	wx->restart_queue = wx->qstats_base_tx_stats.wake + restart_queue;
+	wx->tx_busy = wx->qstats_base_tx_stats.tx_busy + tx_busy;
+
+	if (!update_hw_stats)
+		goto skip_hw_stats;
 
 	wx_update_xoff_rx_lfc(wx);
 
@@ -3016,6 +3023,7 @@ void wx_update_stats(struct wx *wx)
 		hwstats->qmprc += rd32_wrap(wx, WX_PX_MPRC(i),
 					    &wx->last_stats.qmprc[i]);
 
+skip_hw_stats:
 	spin_unlock(&wx->hw_stats_lock);
 }
 EXPORT_SYMBOL(wx_update_stats);
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.c b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
index fa4cd55c5091..3fc69649aab9 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_lib.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
@@ -387,6 +387,7 @@ u16 wx_desc_unused(struct wx_ring *ring)
  * @rx_ring: Rx ring being processed
  * @rx_desc: Rx descriptor for current buffer
  * @skb: Current socket buffer containing buffer in progress
+ * @stats: RX counters accumulated for this NAPI poll
  *
  * This function updates next to clean. If the buffer is an EOP buffer
  * this function exits returning false, otherwise it will place the
@@ -395,7 +396,8 @@ u16 wx_desc_unused(struct wx_ring *ring)
  **/
 static bool wx_is_non_eop(struct wx_ring *rx_ring,
 			  union wx_rx_desc *rx_desc,
-			  struct sk_buff *skb)
+			  struct sk_buff *skb,
+			  struct wx_rx_queue_stats *stats)
 {
 	struct wx *wx = rx_ring->q_vector->wx;
 	u32 ntc = rx_ring->next_to_clean + 1;
@@ -429,7 +431,7 @@ static bool wx_is_non_eop(struct wx_ring *rx_ring,
 		return false;
 
 	rx_ring->rx_buffer_info[ntc].skb = skb;
-	rx_ring->rx_stats.non_eop_descs++;
+	stats->non_eop_descs++;
 
 	return true;
 }
@@ -529,10 +531,12 @@ static void wx_rx_hash(struct wx_ring *ring,
  * @ring: structure containing ring specific data
  * @rx_desc: current Rx descriptor being processed
  * @skb: skb currently being received and modified
+ * @stats: RX counters accumulated for this NAPI poll
  **/
 static void wx_rx_checksum(struct wx_ring *ring,
 			   union wx_rx_desc *rx_desc,
-			   struct sk_buff *skb)
+			   struct sk_buff *skb,
+			   struct wx_rx_queue_stats *stats)
 {
 	struct wx_dec_ptype dptype = wx_decode_ptype(WX_RXD_PKTTYPE(rx_desc));
 
@@ -546,7 +550,7 @@ static void wx_rx_checksum(struct wx_ring *ring,
 	     wx_test_staterr(rx_desc, WX_RXD_ERR_IPE)) ||
 	    (wx_test_staterr(rx_desc, WX_RXD_STAT_OUTERIPCS) &&
 	     wx_test_staterr(rx_desc, WX_RXD_ERR_OUTERIPER))) {
-		ring->rx_stats.csum_err++;
+		stats->csum_err++;
 		return;
 	}
 
@@ -561,7 +565,7 @@ static void wx_rx_checksum(struct wx_ring *ring,
 
 	/* if L4 checksum error */
 	if (wx_test_staterr(rx_desc, WX_RXD_ERR_TCPE)) {
-		ring->rx_stats.csum_err++;
+		stats->csum_err++;
 		return;
 	}
 
@@ -574,7 +578,7 @@ static void wx_rx_checksum(struct wx_ring *ring,
 	 */
 	if (dptype.etype >= WX_DEC_PTYPE_ETYPE_IG)
 		__skb_incr_checksum_unnecessary(skb);
-	ring->rx_stats.csum_good_cnt++;
+	stats->csum_unnecessary_cnt++;
 }
 
 static void wx_rx_vlan(struct wx_ring *ring, union wx_rx_desc *rx_desc,
@@ -606,14 +610,15 @@ static void wx_set_rsc_gso_size(struct wx_ring *ring,
 }
 
 static void wx_update_rsc_stats(struct wx_ring *rx_ring,
-				struct sk_buff *skb)
+				struct sk_buff *skb,
+				struct wx_rx_queue_stats *stats)
 {
 	/* if append_cnt is 0 then frame is not RSC */
 	if (!WX_CB(skb)->append_cnt)
 		return;
 
-	rx_ring->rx_stats.rsc_count += WX_CB(skb)->append_cnt;
-	rx_ring->rx_stats.rsc_flush++;
+	stats->rsc_count += WX_CB(skb)->append_cnt;
+	stats->rsc_flush++;
 
 	wx_set_rsc_gso_size(rx_ring, skb);
 
@@ -626,6 +631,7 @@ static void wx_update_rsc_stats(struct wx_ring *rx_ring,
  * @rx_ring: rx descriptor ring packet is being transacted on
  * @rx_desc: pointer to the EOP Rx descriptor
  * @skb: pointer to current skb being populated
+ * @stats: RX counters accumulated for this NAPI poll
  *
  * This function checks the ring, descriptor, and packet information in
  * order to populate the hash, checksum, protocol, and
@@ -633,15 +639,16 @@ static void wx_update_rsc_stats(struct wx_ring *rx_ring,
  **/
 static void wx_process_skb_fields(struct wx_ring *rx_ring,
 				  union wx_rx_desc *rx_desc,
-				  struct sk_buff *skb)
+				  struct sk_buff *skb,
+				  struct wx_rx_queue_stats *stats)
 {
 	struct wx *wx = netdev_priv(rx_ring->netdev);
 
 	if (test_bit(WX_FLAG_RSC_CAPABLE, wx->flags))
-		wx_update_rsc_stats(rx_ring, skb);
+		wx_update_rsc_stats(rx_ring, skb, stats);
 
 	wx_rx_hash(rx_ring, rx_desc, skb);
-	wx_rx_checksum(rx_ring, rx_desc, skb);
+	wx_rx_checksum(rx_ring, rx_desc, skb, stats);
 
 	if (unlikely(test_bit(WX_FLAG_RX_HWTSTAMP_ENABLED, wx->flags)) &&
 	    unlikely(wx_test_staterr(rx_desc, WX_RXD_STAT_TS))) {
@@ -673,6 +680,7 @@ static int wx_clean_rx_irq(struct wx_q_vector *q_vector,
 {
 	unsigned int total_rx_bytes = 0, total_rx_packets = 0;
 	u16 cleaned_count = wx_desc_unused(rx_ring);
+	struct wx_rx_queue_stats rx_stats = {};
 
 	do {
 		struct wx_rx_buffer *rx_buffer;
@@ -702,7 +710,7 @@ static int wx_clean_rx_irq(struct wx_q_vector *q_vector,
 
 		/* exit if we failed to retrieve a buffer */
 		if (!skb) {
-			rx_ring->rx_stats.alloc_rx_buff_failed++;
+			rx_stats.alloc_rx_buff_failed++;
 			break;
 		}
 
@@ -710,7 +718,7 @@ static int wx_clean_rx_irq(struct wx_q_vector *q_vector,
 		cleaned_count++;
 
 		/* place incomplete frames back on ring for completion */
-		if (wx_is_non_eop(rx_ring, rx_desc, skb))
+		if (wx_is_non_eop(rx_ring, rx_desc, skb, &rx_stats))
 			continue;
 
 		/* verify the packet layout is correct */
@@ -721,17 +729,25 @@ static int wx_clean_rx_irq(struct wx_q_vector *q_vector,
 		total_rx_bytes += skb->len;
 
 		/* populate checksum, timestamp, VLAN, and protocol */
-		wx_process_skb_fields(rx_ring, rx_desc, skb);
+		wx_process_skb_fields(rx_ring, rx_desc, skb, &rx_stats);
 		napi_gro_receive(&q_vector->napi, skb);
 
 		/* update budget accounting */
 		total_rx_packets++;
 	} while (likely(total_rx_packets < budget));
 
-	u64_stats_update_begin(&rx_ring->syncp);
+	u64_stats_update_begin(&rx_ring->napi_syncp);
 	rx_ring->stats.packets += total_rx_packets;
 	rx_ring->stats.bytes += total_rx_bytes;
-	u64_stats_update_end(&rx_ring->syncp);
+	rx_ring->rx_stats.non_eop_descs += rx_stats.non_eop_descs;
+	rx_ring->rx_stats.csum_unnecessary_cnt +=
+		rx_stats.csum_unnecessary_cnt;
+	rx_ring->rx_stats.csum_err += rx_stats.csum_err;
+	rx_ring->rx_stats.alloc_rx_buff_failed +=
+		rx_stats.alloc_rx_buff_failed;
+	rx_ring->rx_stats.rsc_count += rx_stats.rsc_count;
+	rx_ring->rx_stats.rsc_flush += rx_stats.rsc_flush;
+	u64_stats_update_end(&rx_ring->napi_syncp);
 	q_vector->rx.total_packets += total_rx_packets;
 	q_vector->rx.total_bytes += total_rx_bytes;
 
@@ -888,10 +904,10 @@ static bool wx_clean_tx_irq(struct wx_q_vector *q_vector,
 
 	i += tx_ring->count;
 	tx_ring->next_to_clean = i;
-	u64_stats_update_begin(&tx_ring->syncp);
+	u64_stats_update_begin(&tx_ring->napi_syncp);
 	tx_ring->stats.bytes += total_bytes;
 	tx_ring->stats.packets += total_packets;
-	u64_stats_update_end(&tx_ring->syncp);
+	u64_stats_update_end(&tx_ring->napi_syncp);
 	q_vector->tx.total_bytes += total_bytes;
 	q_vector->tx.total_packets += total_packets;
 
@@ -916,7 +932,9 @@ static bool wx_clean_tx_irq(struct wx_q_vector *q_vector,
 		    !test_bit(WX_STATE_DOWN, wx->state)) {
 			netif_wake_subqueue(tx_ring->netdev,
 					    tx_ring->queue_index);
-			++tx_ring->tx_stats.restart_queue;
+			u64_stats_update_begin(&tx_ring->napi_syncp);
+			++tx_ring->tx_stats.restart_queue_napi;
+			u64_stats_update_end(&tx_ring->napi_syncp);
 		}
 	}
 
@@ -1014,6 +1032,9 @@ static int wx_maybe_stop_tx(struct wx_ring *tx_ring, u16 size)
 		return 0;
 
 	netif_stop_subqueue(tx_ring->netdev, tx_ring->queue_index);
+	u64_stats_update_begin(&tx_ring->xmit_syncp);
+	++tx_ring->tx_stats.stop_queue;
+	u64_stats_update_end(&tx_ring->xmit_syncp);
 
 	/* For the next check */
 	smp_mb();
@@ -1026,7 +1047,9 @@ static int wx_maybe_stop_tx(struct wx_ring *tx_ring, u16 size)
 
 	/* A reprieve! - use start_queue because it doesn't call schedule */
 	netif_start_subqueue(tx_ring->netdev, tx_ring->queue_index);
+	u64_stats_update_begin(&tx_ring->xmit_syncp);
 	++tx_ring->tx_stats.restart_queue;
+	u64_stats_update_end(&tx_ring->xmit_syncp);
 
 	return 0;
 }
@@ -1631,7 +1654,9 @@ static netdev_tx_t wx_xmit_frame_ring(struct sk_buff *skb,
 						     frags[f]));
 
 	if (wx_maybe_stop_tx(tx_ring, count + 3)) {
+		u64_stats_update_begin(&tx_ring->xmit_syncp);
 		tx_ring->tx_stats.tx_busy++;
+		u64_stats_update_end(&tx_ring->xmit_syncp);
 		return NETDEV_TX_BUSY;
 	}
 
@@ -2182,6 +2207,8 @@ static int wx_alloc_q_vector(struct wx *wx,
 
 		/* apply Tx specific ring traits */
 		ring->count = wx->tx_ring_count;
+		u64_stats_init(&ring->napi_syncp);
+		u64_stats_init(&ring->xmit_syncp);
 
 		ring->queue_index = txr_idx;
 		ring->reg_idx = wx_get_reg_idx(wx, txr_idx, false);
@@ -2210,6 +2237,7 @@ static int wx_alloc_q_vector(struct wx *wx,
 
 		/* apply Rx specific ring traits */
 		ring->count = wx->rx_ring_count;
+		u64_stats_init(&ring->napi_syncp);
 		ring->queue_index = rxr_idx;
 		ring->reg_idx = wx_get_reg_idx(wx, rxr_idx, true);
 
@@ -2241,11 +2269,37 @@ static void wx_free_q_vector(struct wx *wx, int v_idx)
 	struct wx_q_vector *q_vector = wx->q_vector[v_idx];
 	struct wx_ring *ring;
 
-	wx_for_each_ring(ring, q_vector->tx)
-		rcu_assign_pointer(wx->tx_ring[ring->queue_index], NULL);
+	spin_lock(&wx->hw_stats_lock);
+	wx_for_each_ring(ring, q_vector->tx) {
+		struct wx_tx_ring_stats ring_stats;
 
-	wx_for_each_ring(ring, q_vector->rx)
+		wx_ring_get_tx_stats(ring, &ring_stats);
+		wx->qstats_base_tx.packets += ring_stats.queue.packets;
+		wx->qstats_base_tx.bytes += ring_stats.queue.bytes;
+		wx->qstats_base_tx_stats.stop += ring_stats.tx.stop;
+		wx->qstats_base_tx_stats.wake += ring_stats.tx.wake;
+		wx->qstats_base_tx_stats.tx_busy += ring_stats.tx.tx_busy;
+		rcu_assign_pointer(wx->tx_ring[ring->queue_index], NULL);
+	}
+
+	wx_for_each_ring(ring, q_vector->rx) {
+		struct wx_rx_ring_stats ring_stats;
+
+		wx_ring_get_rx_stats(ring, &ring_stats);
+		wx->qstats_base_rx.packets += ring_stats.queue.packets;
+		wx->qstats_base_rx.bytes += ring_stats.queue.bytes;
+		wx->qstats_base_rx_stats.non_eop_descs +=
+			ring_stats.rx.non_eop_descs;
+		wx->qstats_base_rx_stats.alloc_rx_buff_failed +=
+			ring_stats.rx.alloc_rx_buff_failed;
+		wx->qstats_base_rx_stats.csum_unnecessary_cnt +=
+			ring_stats.rx.csum_unnecessary_cnt;
+		wx->qstats_base_rx_stats.csum_err += ring_stats.rx.csum_err;
+		wx->qstats_base_rx_stats.rsc_count += ring_stats.rx.rsc_count;
+		wx->qstats_base_rx_stats.rsc_flush += ring_stats.rx.rsc_flush;
 		rcu_assign_pointer(wx->rx_ring[ring->queue_index], NULL);
+	}
+	spin_unlock(&wx->hw_stats_lock);
 
 	wx->q_vector[v_idx] = NULL;
 	netif_napi_del(&q_vector->napi);
@@ -2288,13 +2342,13 @@ static int wx_alloc_q_vectors(struct wx *wx)
 	return 0;
 
 err_out:
+	while (v_idx--)
+		wx_free_q_vector(wx, v_idx);
+
 	WRITE_ONCE(wx->num_tx_queues, 0);
 	WRITE_ONCE(wx->num_rx_queues, 0);
 	wx->num_q_vectors = 0;
 
-	while (v_idx--)
-		wx_free_q_vector(wx, v_idx);
-
 	return -ENOMEM;
 }
 
@@ -2310,12 +2364,16 @@ static void wx_free_q_vectors(struct wx *wx)
 {
 	int v_idx = wx->num_q_vectors;
 
+	while (v_idx--)
+		wx_free_q_vector(wx, v_idx);
+
+	/* Publish the zeroed counts only once every ring has been folded into
+	 * the base values, so a reader that pairs the counts with the base
+	 * cannot miss a ring that is still waiting to be folded.
+	 */
 	WRITE_ONCE(wx->num_tx_queues, 0);
 	WRITE_ONCE(wx->num_rx_queues, 0);
 	wx->num_q_vectors = 0;
-
-	while (v_idx--)
-		wx_free_q_vector(wx, v_idx);
 }
 
 void wx_reset_interrupt_capability(struct wx *wx)
@@ -3085,41 +3143,46 @@ void wx_get_stats64(struct net_device *netdev,
 
 	wx_update_stats(wx);
 
+	/* Pair with kfree_rcu() in wx_free_q_vector(). */
+	rcu_read_lock();
+	/* wx_free_q_vector() folds a ring into the base values under the same
+	 * lock, so the snapshot cannot mix a ring with its retained value.
+	 * The lock has to span the ring walk and the count samples: the base
+	 * values are read after it, and a ring folded in between would be
+	 * counted twice, while a count sampled before a reconfiguration would
+	 * leave out the rings that it added.
+	 */
+	spin_lock(&wx->hw_stats_lock);
 	num_rx_queues = READ_ONCE(wx->num_rx_queues);
 	num_tx_queues = READ_ONCE(wx->num_tx_queues);
-	rcu_read_lock();
 	for (i = 0; i < num_rx_queues; i++) {
 		struct wx_ring *ring = rcu_dereference(wx->rx_ring[i]);
-		u64 bytes, packets;
-		unsigned int start;
 
 		if (ring) {
-			do {
-				start = u64_stats_fetch_begin(&ring->syncp);
-				packets = ring->stats.packets;
-				bytes   = ring->stats.bytes;
-			} while (u64_stats_fetch_retry(&ring->syncp, start));
-			stats->rx_packets += packets;
-			stats->rx_bytes   += bytes;
+			struct wx_rx_ring_stats ring_stats;
+
+			wx_ring_get_rx_stats(ring, &ring_stats);
+			stats->rx_packets += ring_stats.queue.packets;
+			stats->rx_bytes += ring_stats.queue.bytes;
 		}
 	}
 
 	for (i = 0; i < num_tx_queues; i++) {
 		struct wx_ring *ring = rcu_dereference(wx->tx_ring[i]);
-		u64 bytes, packets;
-		unsigned int start;
 
 		if (ring) {
-			do {
-				start = u64_stats_fetch_begin(&ring->syncp);
-				packets = ring->stats.packets;
-				bytes   = ring->stats.bytes;
-			} while (u64_stats_fetch_retry(&ring->syncp,
-							   start));
-			stats->tx_packets += packets;
-			stats->tx_bytes   += bytes;
+			struct wx_tx_ring_stats ring_stats;
+
+			wx_ring_get_tx_stats(ring, &ring_stats);
+			stats->tx_packets += ring_stats.queue.packets;
+			stats->tx_bytes += ring_stats.queue.bytes;
 		}
 	}
+	stats->rx_packets += wx->qstats_base_rx.packets;
+	stats->rx_bytes += wx->qstats_base_rx.bytes;
+	stats->tx_packets += wx->qstats_base_tx.packets;
+	stats->tx_bytes += wx->qstats_base_tx.bytes;
+	spin_unlock(&wx->hw_stats_lock);
 
 	rcu_read_unlock();
 
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_type.h b/drivers/net/ethernet/wangxun/libwx/wx_type.h
index cf4195a5821f..41c73fd083c0 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_type.h
+++ b/drivers/net/ethernet/wangxun/libwx/wx_type.h
@@ -8,6 +8,7 @@
 #include <linux/timecounter.h>
 #include <linux/bitfield.h>
 #include <linux/netdevice.h>
+#include <linux/u64_stats_sync.h>
 #include <linux/if_vlan.h>
 #include <linux/phylink.h>
 #include <linux/dim.h>
@@ -1044,13 +1045,26 @@ struct wx_queue_stats {
 
 struct wx_tx_queue_stats {
 	u64 restart_queue;
+	u64 restart_queue_napi;
+	u64 stop_queue;
 	u64 tx_busy;
 	u32 tx_done_old;
 };
 
+/* TX counters that survive a queue teardown, named after what netdev-genl
+ * reports: stop counts every time the driver paused the queue because it
+ * was full, wake counts every restart, from the xmit reprieve path and
+ * from NAPI alike.
+ */
+struct wx_tx_retained_stats {
+	u64 stop;
+	u64 wake;
+	u64 tx_busy;
+};
+
 struct wx_rx_queue_stats {
 	u64 non_eop_descs;
-	u64 csum_good_cnt;
+	u64 csum_unnecessary_cnt;
 	u64 csum_err;
 	u64 alloc_rx_buff_failed;
 	u64 rsc_count;
@@ -1114,13 +1128,65 @@ struct wx_ring {
 	};
 
 	struct wx_queue_stats stats;
-	struct u64_stats_sync syncp;
+	/* Guards the counters updated from NAPI: stats and rx_stats on an RX
+	 * ring, stats and tx_stats.restart_queue_napi on a TX ring.
+	 */
+	struct u64_stats_sync napi_syncp;
+	/* Guards the counters updated from the xmit path on a TX ring:
+	 * tx_stats.restart_queue, tx_stats.stop_queue and tx_stats.tx_busy.
+	 * Keep it separate from napi_syncp so that the two producers never
+	 * hold the same seqcount odd at the same time.
+	 */
+	struct u64_stats_sync xmit_syncp;
 	union {
 		struct wx_tx_queue_stats tx_stats;
 		struct wx_rx_queue_stats rx_stats;
 	};
 } ____cacheline_internodealigned_in_smp;
 
+struct wx_rx_ring_stats {
+	struct wx_queue_stats queue;
+	struct wx_rx_queue_stats rx;
+};
+
+struct wx_tx_ring_stats {
+	struct wx_queue_stats queue;
+	struct wx_tx_retained_stats tx;
+};
+
+static inline void wx_ring_get_rx_stats(struct wx_ring *ring,
+					struct wx_rx_ring_stats *stats)
+{
+	unsigned int start;
+
+	do {
+		start = u64_stats_fetch_begin(&ring->napi_syncp);
+		stats->queue = ring->stats;
+		stats->rx = ring->rx_stats;
+	} while (u64_stats_fetch_retry(&ring->napi_syncp, start));
+}
+
+static inline void wx_ring_get_tx_stats(struct wx_ring *ring,
+					struct wx_tx_ring_stats *stats)
+{
+	u64 restart_queue_napi;
+	unsigned int start;
+
+	do {
+		start = u64_stats_fetch_begin(&ring->napi_syncp);
+		stats->queue = ring->stats;
+		restart_queue_napi = ring->tx_stats.restart_queue_napi;
+	} while (u64_stats_fetch_retry(&ring->napi_syncp, start));
+
+	do {
+		start = u64_stats_fetch_begin(&ring->xmit_syncp);
+		stats->tx.stop = ring->tx_stats.stop_queue;
+		stats->tx.wake = ring->tx_stats.restart_queue +
+				 restart_queue_napi;
+		stats->tx.tx_busy = ring->tx_stats.tx_busy;
+	} while (u64_stats_fetch_retry(&ring->xmit_syncp, start));
+}
+
 struct wx_q_vector {
 	struct wx *wx;
 	int cpu;        /* CPU for DCA */
@@ -1377,6 +1443,10 @@ struct wx {
 	struct wx_ring __rcu *tx_ring[64] ____cacheline_aligned_in_smp;
 	struct wx_ring __rcu *rx_ring[64];
 	struct wx_q_vector *q_vector[64];
+	struct wx_queue_stats qstats_base_rx;
+	struct wx_queue_stats qstats_base_tx;
+	struct wx_rx_queue_stats qstats_base_rx_stats;
+	struct wx_tx_retained_stats qstats_base_tx_stats;
 	int num_rx_pools;
 	int num_rx_queues_per_pool;
 
@@ -1407,7 +1477,13 @@ struct wx {
 
 	struct wx_hw_stats stats;
 	struct wx_last_stats last_stats;
-	spinlock_t hw_stats_lock; /* spinlock for accessing to hw stats */
+	/* Protects the read-modify-write updates of wx->stats, including the
+	 * hardware counters sampled in wx_update_stats(), the qstats_base_*
+	 * accumulators and the hand-off of a ring into them when a queue
+	 * vector is freed. Readers hold it while they pair the live rings
+	 * with the retained values.
+	 */
+	spinlock_t hw_stats_lock;
 	u64 tx_busy;
 	u64 non_eop_descs;
 	u64 restart_queue;
-- 
2.56.1

