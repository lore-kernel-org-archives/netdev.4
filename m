Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576465;
	b=CZSJD5apps6HBmI1/UR8P99Ur1fniLEkOi72HEa/eaFoN6fdXtA7nvNlJiNIrTj9773C
	 ngAJhYdeLjCJavAtl7pMbvq0SfcUXkWes1tgOFUGz24FE2FNtRLMiJZlbrF+yLMlBW4YS
	 k9Hm7jC2x8wZv8fTA245n6HaFwWNKb0LetrmLBZtHQnMsbcoiFw45Su++cRjQomZWqxoH
	 zd56gP0B5n936rlrncfT064BE1hvquWPAFZBi5BxHrZtfM/3kaSrBMayxD8a/lLXswB+d
	 O53rscBfnI2MSTsS2LRFPUvi9OZQBB8c0q8XmvrGf8drpP0xFs86WjGIE2iA2m2BC0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576465;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=/OAOOVOPfvDCM0zczHJnkxqYCaHIlpZcjGaLHBaATr0=;
	b=YYjByoIn22N+bsEusM1Qhst3gE6EUysy+d80y2bMEZIoItfGARSxjQxgSxttQZ3YwkxV
	 EzngPKZSGFXIJzT4w+Da59kPwOqbasobjhVEyAk6pNUou2XuOPqYiquN6G4hPyQS9mLBp
	 k9Zt1akSMZpgxA07kQeWhd3CdsM8kBEDiFoqIk+ggZUyZ4WwlEsHFyC/XilAWRwvQtPlI
	 Z0jPJ+6U2AAgDimtc50GQq/0s54KxSIR59C88PAdWqt9ghemwZTz4QbHAl+77PkAJl1qg
	 3GMDUMTQrBi3Qsi8DeYSNldm/Wby5ShEiouoldhWL8Mp54Rp73RSjI9vYB9ck16meCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A53606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A53606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: esmtpsz10t1797576394t53053f40
X-QQ-Originating-IP: cLNnEHhv3OAo2TO8/WMw8W5S/adPbjjYAh6fPXz7A7c=
Received: from localhost.localdomain ( [115.194.178.82])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 18 Dec 2026 14:46:33 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12381026909373643298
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
Subject: [PATCH net-next v4 1/3] net: libwx: preserve queue stats across reconfiguration
Date: Fri, 18 Dec 2026 14:46:21 +0800
Message-Id: <20261218064623.7307-2-mengyuanlou@net-swift.com>
X-Mailer: git-send-email 2.30.1
In-Reply-To: <20261218064623.7307-1-mengyuanlou@net-swift.com>
References: <20261218064623.7307-1-mengyuanlou@net-swift.com>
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
Feedback-ID: esmtpsz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: NG7xP+P+sy64cD00oFS4zRziVtUP3RXMtJqoC4WVHab3e/6rEAGuuNxW
	jy0bDpwR2oGlVdv3KLl7fUWLMUG8n/v6HCyiYhE/XyBn4kYqj9g7ehB9PwwUp7U6E5KMmkM
	UgUdxfZgTedgpin9DPTOt9eapaXcqZgIobUsOjZ3oupCoeiWrg2U7Ocrni8WDO6cGeN9hkd
	hQI7qPRF7MhGkSHoWz6WwpRB9ioarqKNuQExRKmtlBTFoQn2/4zF6uSTdD72DIE396UoyNU
	PFrfskh0vqD6qV6N5eeYTo3tvUjJWwVAUYUJ5lBdn032ElcgVt1orK0PY4dhCVxvEL8nl2s
	CIbjfwhxOPGa7PVN2vRdZGQLeiZ8029k30FYIDPEC5+uO8Fsc4gEPNBfoKGdut6SBZ1+46A
	gpNEs9Y1TuskpvuihEpmF7Tfr9U3Oa+7XTmWkMTtfA4a/KpIG1g9VrFO3w+VOmZWT3K5FiE
	jLPxpKetKtY0BiCFl9iD0Db+40y3PV7MqzMbzwILbdzJEH8+v5OZ/krl7sJvIz1zFVrFXi2
	2Y+c0clhoKUDLhCpwXT0R+XatvQn3NbtyWAisZwyQDFiekrFJmz+kVdEd5x1/JX5OAepf6B
	SnT5PQ/EC+v3GUdBMzSuv6JmFYWYPhKbk5mcOXQ37ha/eYzF10CFYDAB8tJLBvKktDyX6a/
	v4FdsmFKghaxSlc7ishxT4G5mzMJhJyrOnZhuMQqoZLUjLp0uMTuAqwgoH+x8oDnvMGFIcy
	x69iTKhsN9GKktox2b/wqF6GOSzJG3H/SRrbmmeZ5aPWuKNtqVJLoWyei48acuzY9RhGhVu
	l1Co/4tO+gFAr/QEwItkIWtYFDIEFOaG4mpyAnLJDy1FgXNpSQjy+XXNF3KuYyJhYoeOgKq
	4RiA6AHuV4cYbve/fL9uD4M+7mmBNdVG2tkruHDDlPO0Noy3drDbroIzXAY964cFAF/JpVt
	31+AnsXJ9uvcKiDDSE4uC/kaAGJkkpsRI8Bl3J5dpVH0/ftL9SuSqyJ/tjUDtDA1j41CBtd
	1H8xKjufG5be36glpp9v45LCbldRkp9/q7j1Py1Zke84F6Y9K93dbih7/iNl3fXsIJFPbvn
	A==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

Retain per-ring packet, byte and error counters when queue vectors are
freed, folding them into qstats_base_* so legacy statistics survive
ethtool -L, reset and resume. Fold rings and clear ring pointers under
hw_stats_lock, and zero num_tx_queues/num_rx_queues only after all rings
are folded so base + live rings remains invariant during teardown.
Callers have disabled NAPI and TX queues, and vectors from a partially
failed allocation were never enabled, so no writer races the fold.
Refresh software aggregates while the device is down or resetting
without reading hardware registers.

The aggregate byte and packet counters were updated under a seqcount
that was never initialized: rings come from kzalloc_flex() and no
u64_stats_init() runs. On 32-bit with CONFIG_DEBUG_LOCK_ALLOC, the first
update in wx_clean_tx_irq() acquires an uninitialized lockdep_map.
Initialize the seqcounts at ring allocation and split them by writer:
napi_syncp for NAPI-updated counters and xmit_syncp for the xmit path,
which is only taken at queue-stop boundaries, not per packet. Move the
error counters under the matching seqcount as well. Make per-ring
counters u64_stats_t and read them with u64_stats_copy()/read() instead
of plain struct assignment; wx_qstats_base_add() keeps 64-bit additions
intact on 32-bit. Read ethtool -S aggregates under hw_stats_lock,
matching wx_update_stats().

Initializing the seqcount alone could be split out as a fix for
commit 3c47e8ae113a ("net: libwx: Support to receive packets in NAPI"),
but this patch also renames it, moves the error counters and adds
per-ring readers, so leave the split to a follow-up.

Rename csum_good_cnt to csum_unnecessary_cnt. Count TX queue stops next
to restarts and retain both as stop/wake; tx-stop includes the reprieve
path in wx_maybe_stop_tx(), and wake includes NAPI and xmit restarts.
Per-queue ethtool counters cover live queues only; aggregates retain
history.

Signed-off-by: Mengyuan Lou <mengyuanlou@net-swift.com>
---
 .../net/ethernet/wangxun/libwx/wx_ethtool.c   |  25 ++-
 drivers/net/ethernet/wangxun/libwx/wx_hw.c    |  82 ++++----
 drivers/net/ethernet/wangxun/libwx/wx_lib.c   | 190 ++++++++++++------
 drivers/net/ethernet/wangxun/libwx/wx_type.h  | 118 +++++++++--
 4 files changed, 302 insertions(+), 113 deletions(-)

diff --git a/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c b/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
index 7f22008a5cf2..4dd9c679b115 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
@@ -127,13 +127,19 @@ void wx_get_ethtool_stats(struct net_device *netdev,
 			  struct ethtool_stats *stats, u64 *data)
 {
 	struct wx *wx = netdev_priv(netdev);
+	struct wx_tx_ring_stats tx_stats;
+	struct wx_rx_ring_stats rx_stats;
 	struct wx_ring *ring;
-	unsigned int start;
 	int i, j, k;
 	char *p;
 
 	wx_update_stats(wx);
 
+	/* Every wx_update_stats() caller rewrites these aggregate counters
+	 * under hw_stats_lock; on 32-bit the u64 stores are not atomic, so
+	 * read them while holding that lock too.
+	 */
+	spin_lock(&wx->hw_stats_lock);
 	for (i = 0; i < WX_GLOBAL_STATS_LEN; i++) {
 		p = (char *)wx + wx_gstrings_stats[i].stat_offset;
 		data[i] = (wx_gstrings_stats[i].sizeof_stat ==
@@ -153,6 +159,7 @@ void wx_get_ethtool_stats(struct net_device *netdev,
 			data[i++] = *(u64 *)p;
 		}
 	}
+	spin_unlock(&wx->hw_stats_lock);
 
 	rcu_read_lock();
 	for (j = 0; j < netdev->num_tx_queues; j++) {
@@ -163,11 +170,9 @@ void wx_get_ethtool_stats(struct net_device *netdev,
 			continue;
 		}
 
-		do {
-			start = u64_stats_fetch_begin(&ring->syncp);
-			data[i] = ring->stats.packets;
-			data[i + 1] = ring->stats.bytes;
-		} while (u64_stats_fetch_retry(&ring->syncp, start));
+		wx_ring_get_tx_stats(ring, &tx_stats);
+		data[i] = u64_stats_read(&tx_stats.queue.packets);
+		data[i + 1] = u64_stats_read(&tx_stats.queue.bytes);
 		i += 2;
 	}
 	for (j = 0; j < WX_NUM_RX_QUEUES; j++) {
@@ -178,11 +183,9 @@ void wx_get_ethtool_stats(struct net_device *netdev,
 			continue;
 		}
 
-		do {
-			start = u64_stats_fetch_begin(&ring->syncp);
-			data[i] = ring->stats.packets;
-			data[i + 1] = ring->stats.bytes;
-		} while (u64_stats_fetch_retry(&ring->syncp, start));
+		wx_ring_get_rx_stats(ring, &rx_stats);
+		data[i] = u64_stats_read(&rx_stats.queue.packets);
+		data[i + 1] = u64_stats_read(&rx_stats.queue.bytes);
 		i += 2;
 	}
 	rcu_read_unlock();
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_hw.c b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
index 8385d2ee56c9..9618ea3f8a4a 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_hw.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
@@ -2914,19 +2914,18 @@ static void wx_update_xoff_rx_lfc(struct wx *wx)
  **/
 void wx_update_stats(struct wx *wx)
 {
-	struct wx_hw_stats *hwstats = &wx->stats;
-
 	u64 non_eop_descs = 0, alloc_rx_buff_failed = 0;
 	u64 hw_csum_rx_good = 0, hw_csum_rx_error = 0;
+	struct wx_hw_stats *hwstats = &wx->stats;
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
@@ -2934,48 +2933,62 @@ void wx_update_stats(struct wx *wx)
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
+		non_eop_descs += u64_stats_read(&ring_stats.rx.non_eop_descs);
+		alloc_rx_buff_failed +=
+			u64_stats_read(&ring_stats.rx.alloc_rx_buff_failed);
+		hw_csum_rx_good +=
+			u64_stats_read(&ring_stats.rx.csum_unnecessary_cnt);
+		hw_csum_rx_error += u64_stats_read(&ring_stats.rx.csum_err);
+		rsc_count += u64_stats_read(&ring_stats.rx.rsc_count);
+		rsc_flush += u64_stats_read(&ring_stats.rx.rsc_flush);
 	}
-	wx->non_eop_descs = non_eop_descs;
-	wx->alloc_rx_buff_failed = alloc_rx_buff_failed;
-	wx->hw_csum_rx_error = hw_csum_rx_error;
-	wx->hw_csum_rx_good = hw_csum_rx_good;
+	wx->non_eop_descs =
+		u64_stats_read(&wx->qstats_base_rx_stats.non_eop_descs) +
+		non_eop_descs;
+	wx->alloc_rx_buff_failed =
+		u64_stats_read(&wx->qstats_base_rx_stats.alloc_rx_buff_failed) +
+		alloc_rx_buff_failed;
+	wx->hw_csum_rx_error =
+		u64_stats_read(&wx->qstats_base_rx_stats.csum_err) +
+		hw_csum_rx_error;
+	wx->hw_csum_rx_good =
+		u64_stats_read(&wx->qstats_base_rx_stats.csum_unnecessary_cnt) +
+		hw_csum_rx_good;
 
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
+	wx->rsc_count =
+		u64_stats_read(&wx->qstats_base_rx_stats.rsc_count) + rsc_count;
+	wx->rsc_flush =
+		u64_stats_read(&wx->qstats_base_rx_stats.rsc_flush) + rsc_flush;
 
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
 
@@ -3016,6 +3029,7 @@ void wx_update_stats(struct wx *wx)
 		hwstats->qmprc += rd32_wrap(wx, WX_PX_MPRC(i),
 					    &wx->last_stats.qmprc[i]);
 
+skip_hw_stats:
 	spin_unlock(&wx->hw_stats_lock);
 }
 EXPORT_SYMBOL(wx_update_stats);
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.c b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
index fa4cd55c5091..35a862dc8bfb 100644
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
+	u64_stats_inc(&stats->non_eop_descs);
 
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
+		u64_stats_inc(&stats->csum_err);
 		return;
 	}
 
@@ -561,7 +565,7 @@ static void wx_rx_checksum(struct wx_ring *ring,
 
 	/* if L4 checksum error */
 	if (wx_test_staterr(rx_desc, WX_RXD_ERR_TCPE)) {
-		ring->rx_stats.csum_err++;
+		u64_stats_inc(&stats->csum_err);
 		return;
 	}
 
@@ -574,7 +578,7 @@ static void wx_rx_checksum(struct wx_ring *ring,
 	 */
 	if (dptype.etype >= WX_DEC_PTYPE_ETYPE_IG)
 		__skb_incr_checksum_unnecessary(skb);
-	ring->rx_stats.csum_good_cnt++;
+	u64_stats_inc(&stats->csum_unnecessary_cnt);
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
+	u64_stats_add(&stats->rsc_count, WX_CB(skb)->append_cnt);
+	u64_stats_inc(&stats->rsc_flush);
 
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
+			u64_stats_inc(&rx_stats.alloc_rx_buff_failed);
 			break;
 		}
 
@@ -710,7 +718,7 @@ static int wx_clean_rx_irq(struct wx_q_vector *q_vector,
 		cleaned_count++;
 
 		/* place incomplete frames back on ring for completion */
-		if (wx_is_non_eop(rx_ring, rx_desc, skb))
+		if (wx_is_non_eop(rx_ring, rx_desc, skb, &rx_stats))
 			continue;
 
 		/* verify the packet layout is correct */
@@ -721,17 +729,29 @@ static int wx_clean_rx_irq(struct wx_q_vector *q_vector,
 		total_rx_bytes += skb->len;
 
 		/* populate checksum, timestamp, VLAN, and protocol */
-		wx_process_skb_fields(rx_ring, rx_desc, skb);
+		wx_process_skb_fields(rx_ring, rx_desc, skb, &rx_stats);
 		napi_gro_receive(&q_vector->napi, skb);
 
 		/* update budget accounting */
 		total_rx_packets++;
 	} while (likely(total_rx_packets < budget));
 
-	u64_stats_update_begin(&rx_ring->syncp);
-	rx_ring->stats.packets += total_rx_packets;
-	rx_ring->stats.bytes += total_rx_bytes;
-	u64_stats_update_end(&rx_ring->syncp);
+	u64_stats_update_begin(&rx_ring->napi_syncp);
+	u64_stats_add(&rx_ring->stats.packets, total_rx_packets);
+	u64_stats_add(&rx_ring->stats.bytes, total_rx_bytes);
+	u64_stats_add(&rx_ring->rx_stats.non_eop_descs,
+		      u64_stats_read(&rx_stats.non_eop_descs));
+	u64_stats_add(&rx_ring->rx_stats.csum_unnecessary_cnt,
+		      u64_stats_read(&rx_stats.csum_unnecessary_cnt));
+	u64_stats_add(&rx_ring->rx_stats.csum_err,
+		      u64_stats_read(&rx_stats.csum_err));
+	u64_stats_add(&rx_ring->rx_stats.alloc_rx_buff_failed,
+		      u64_stats_read(&rx_stats.alloc_rx_buff_failed));
+	u64_stats_add(&rx_ring->rx_stats.rsc_count,
+		      u64_stats_read(&rx_stats.rsc_count));
+	u64_stats_add(&rx_ring->rx_stats.rsc_flush,
+		      u64_stats_read(&rx_stats.rsc_flush));
+	u64_stats_update_end(&rx_ring->napi_syncp);
 	q_vector->rx.total_packets += total_rx_packets;
 	q_vector->rx.total_bytes += total_rx_bytes;
 
@@ -755,9 +775,9 @@ static u32 wx_get_tx_pending(struct wx_ring *ring)
 
 static bool wx_check_tx_hang(struct wx_ring *ring)
 {
+	u32 tx_done = u64_stats_read(&ring->stats.packets);
 	u32 tx_done_old = ring->tx_stats.tx_done_old;
 	u32 tx_pending = wx_get_tx_pending(ring);
-	u32 tx_done = ring->stats.packets;
 
 	if (!test_and_clear_bit(WX_TX_DETECT_HANG, ring->state))
 		return false;
@@ -888,10 +908,10 @@ static bool wx_clean_tx_irq(struct wx_q_vector *q_vector,
 
 	i += tx_ring->count;
 	tx_ring->next_to_clean = i;
-	u64_stats_update_begin(&tx_ring->syncp);
-	tx_ring->stats.bytes += total_bytes;
-	tx_ring->stats.packets += total_packets;
-	u64_stats_update_end(&tx_ring->syncp);
+	u64_stats_update_begin(&tx_ring->napi_syncp);
+	u64_stats_add(&tx_ring->stats.bytes, total_bytes);
+	u64_stats_add(&tx_ring->stats.packets, total_packets);
+	u64_stats_update_end(&tx_ring->napi_syncp);
 	q_vector->tx.total_bytes += total_bytes;
 	q_vector->tx.total_packets += total_packets;
 
@@ -916,7 +936,9 @@ static bool wx_clean_tx_irq(struct wx_q_vector *q_vector,
 		    !test_bit(WX_STATE_DOWN, wx->state)) {
 			netif_wake_subqueue(tx_ring->netdev,
 					    tx_ring->queue_index);
-			++tx_ring->tx_stats.restart_queue;
+			u64_stats_update_begin(&tx_ring->napi_syncp);
+			u64_stats_inc(&tx_ring->tx_stats.restart_queue_napi);
+			u64_stats_update_end(&tx_ring->napi_syncp);
 		}
 	}
 
@@ -1014,6 +1036,9 @@ static int wx_maybe_stop_tx(struct wx_ring *tx_ring, u16 size)
 		return 0;
 
 	netif_stop_subqueue(tx_ring->netdev, tx_ring->queue_index);
+	u64_stats_update_begin(&tx_ring->xmit_syncp);
+	u64_stats_inc(&tx_ring->tx_stats.stop_queue);
+	u64_stats_update_end(&tx_ring->xmit_syncp);
 
 	/* For the next check */
 	smp_mb();
@@ -1026,7 +1051,9 @@ static int wx_maybe_stop_tx(struct wx_ring *tx_ring, u16 size)
 
 	/* A reprieve! - use start_queue because it doesn't call schedule */
 	netif_start_subqueue(tx_ring->netdev, tx_ring->queue_index);
-	++tx_ring->tx_stats.restart_queue;
+	u64_stats_update_begin(&tx_ring->xmit_syncp);
+	u64_stats_inc(&tx_ring->tx_stats.restart_queue);
+	u64_stats_update_end(&tx_ring->xmit_syncp);
 
 	return 0;
 }
@@ -1631,7 +1658,9 @@ static netdev_tx_t wx_xmit_frame_ring(struct sk_buff *skb,
 						     frags[f]));
 
 	if (wx_maybe_stop_tx(tx_ring, count + 3)) {
-		tx_ring->tx_stats.tx_busy++;
+		u64_stats_update_begin(&tx_ring->xmit_syncp);
+		u64_stats_inc(&tx_ring->tx_stats.tx_busy);
+		u64_stats_update_end(&tx_ring->xmit_syncp);
 		return NETDEV_TX_BUSY;
 	}
 
@@ -2182,6 +2211,8 @@ static int wx_alloc_q_vector(struct wx *wx,
 
 		/* apply Tx specific ring traits */
 		ring->count = wx->tx_ring_count;
+		u64_stats_init(&ring->napi_syncp);
+		u64_stats_init(&ring->xmit_syncp);
 
 		ring->queue_index = txr_idx;
 		ring->reg_idx = wx_get_reg_idx(wx, txr_idx, false);
@@ -2210,6 +2241,7 @@ static int wx_alloc_q_vector(struct wx *wx,
 
 		/* apply Rx specific ring traits */
 		ring->count = wx->rx_ring_count;
+		u64_stats_init(&ring->napi_syncp);
 		ring->queue_index = rxr_idx;
 		ring->reg_idx = wx_get_reg_idx(wx, rxr_idx, true);
 
@@ -2241,11 +2273,44 @@ static void wx_free_q_vector(struct wx *wx, int v_idx)
 	struct wx_q_vector *q_vector = wx->q_vector[v_idx];
 	struct wx_ring *ring;
 
-	wx_for_each_ring(ring, q_vector->tx)
-		rcu_assign_pointer(wx->tx_ring[ring->queue_index], NULL);
+	spin_lock(&wx->hw_stats_lock);
+	wx_for_each_ring(ring, q_vector->tx) {
+		struct wx_tx_ring_stats ring_stats;
 
-	wx_for_each_ring(ring, q_vector->rx)
+		wx_ring_get_tx_stats(ring, &ring_stats);
+		wx_qstats_base_add(&wx->qstats_base_tx.packets,
+				   u64_stats_read(&ring_stats.queue.packets));
+		wx_qstats_base_add(&wx->qstats_base_tx.bytes,
+				   u64_stats_read(&ring_stats.queue.bytes));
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
+		wx_qstats_base_add(&wx->qstats_base_rx.packets,
+				   u64_stats_read(&ring_stats.queue.packets));
+		wx_qstats_base_add(&wx->qstats_base_rx.bytes,
+				   u64_stats_read(&ring_stats.queue.bytes));
+		wx_qstats_base_add(&wx->qstats_base_rx_stats.non_eop_descs,
+				   u64_stats_read(&ring_stats.rx.non_eop_descs));
+		wx_qstats_base_add(&wx->qstats_base_rx_stats.alloc_rx_buff_failed,
+				   u64_stats_read(&ring_stats.rx.alloc_rx_buff_failed));
+		wx_qstats_base_add(&wx->qstats_base_rx_stats.csum_unnecessary_cnt,
+				   u64_stats_read(&ring_stats.rx.csum_unnecessary_cnt));
+		wx_qstats_base_add(&wx->qstats_base_rx_stats.csum_err,
+				   u64_stats_read(&ring_stats.rx.csum_err));
+		wx_qstats_base_add(&wx->qstats_base_rx_stats.rsc_count,
+				   u64_stats_read(&ring_stats.rx.rsc_count));
+		wx_qstats_base_add(&wx->qstats_base_rx_stats.rsc_flush,
+				   u64_stats_read(&ring_stats.rx.rsc_flush));
 		rcu_assign_pointer(wx->rx_ring[ring->queue_index], NULL);
+	}
+	spin_unlock(&wx->hw_stats_lock);
 
 	wx->q_vector[v_idx] = NULL;
 	netif_napi_del(&q_vector->napi);
@@ -2288,13 +2353,13 @@ static int wx_alloc_q_vectors(struct wx *wx)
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
 
@@ -2310,12 +2375,16 @@ static void wx_free_q_vectors(struct wx *wx)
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
@@ -3085,41 +3154,50 @@ void wx_get_stats64(struct net_device *netdev,
 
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
+			stats->rx_packets +=
+				u64_stats_read(&ring_stats.queue.packets);
+			stats->rx_bytes +=
+				u64_stats_read(&ring_stats.queue.bytes);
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
+			stats->tx_packets +=
+				u64_stats_read(&ring_stats.queue.packets);
+			stats->tx_bytes +=
+				u64_stats_read(&ring_stats.queue.bytes);
 		}
 	}
+	stats->rx_packets += u64_stats_read(&wx->qstats_base_rx.packets);
+	stats->rx_bytes += u64_stats_read(&wx->qstats_base_rx.bytes);
+	stats->tx_packets += u64_stats_read(&wx->qstats_base_tx.packets);
+	stats->tx_bytes += u64_stats_read(&wx->qstats_base_tx.bytes);
+	spin_unlock(&wx->hw_stats_lock);
 
 	rcu_read_unlock();
 
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_type.h b/drivers/net/ethernet/wangxun/libwx/wx_type.h
index cf4195a5821f..7be45294d5d5 100644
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
@@ -1038,23 +1039,36 @@ struct wx_rx_buffer {
 };
 
 struct wx_queue_stats {
-	u64 packets;
-	u64 bytes;
+	u64_stats_t packets;
+	u64_stats_t bytes;
 };
 
 struct wx_tx_queue_stats {
-	u64 restart_queue;
-	u64 tx_busy;
+	u64_stats_t restart_queue;
+	u64_stats_t restart_queue_napi;
+	u64_stats_t stop_queue;
+	u64_stats_t tx_busy;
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
-	u64 non_eop_descs;
-	u64 csum_good_cnt;
-	u64 csum_err;
-	u64 alloc_rx_buff_failed;
-	u64 rsc_count;
-	u64 rsc_flush;
+	u64_stats_t non_eop_descs;
+	u64_stats_t csum_unnecessary_cnt;
+	u64_stats_t csum_err;
+	u64_stats_t alloc_rx_buff_failed;
+	u64_stats_t rsc_count;
+	u64_stats_t rsc_flush;
 };
 
 /* iterator for handling rings in ring container */
@@ -1114,13 +1128,83 @@ struct wx_ring {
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
+		u64_stats_copy(&stats->queue, &ring->stats,
+			       sizeof(stats->queue));
+		u64_stats_copy(&stats->rx, &ring->rx_stats,
+			       sizeof(stats->rx));
+	} while (u64_stats_fetch_retry(&ring->napi_syncp, start));
+}
+
+/* u64_stats_add() takes an unsigned long, so adding a u64 read from a ring
+ * to one of the qstats_base_* accumulators would truncate it to 32 bits on
+ * 32-bit kernels. The accumulators are only ever touched under
+ * hw_stats_lock, so go through u64_stats_set() to keep the full value.
+ */
+static inline void wx_qstats_base_add(u64_stats_t *base, u64 val)
+{
+	u64_stats_set(base, u64_stats_read(base) + val);
+}
+
+static inline void wx_ring_get_tx_stats(struct wx_ring *ring,
+					struct wx_tx_ring_stats *stats)
+{
+	u64 stop_queue, restart_queue, tx_busy;
+	u64 restart_queue_napi;
+	unsigned int start;
+
+	do {
+		start = u64_stats_fetch_begin(&ring->napi_syncp);
+		u64_stats_copy(&stats->queue, &ring->stats,
+			       sizeof(stats->queue));
+		restart_queue_napi =
+			u64_stats_read(&ring->tx_stats.restart_queue_napi);
+	} while (u64_stats_fetch_retry(&ring->napi_syncp, start));
+
+	do {
+		start = u64_stats_fetch_begin(&ring->xmit_syncp);
+		stop_queue = u64_stats_read(&ring->tx_stats.stop_queue);
+		restart_queue = u64_stats_read(&ring->tx_stats.restart_queue);
+		tx_busy = u64_stats_read(&ring->tx_stats.tx_busy);
+	} while (u64_stats_fetch_retry(&ring->xmit_syncp, start));
+
+	stats->tx.stop = stop_queue;
+	stats->tx.wake = restart_queue + restart_queue_napi;
+	stats->tx.tx_busy = tx_busy;
+}
+
 struct wx_q_vector {
 	struct wx *wx;
 	int cpu;        /* CPU for DCA */
@@ -1377,6 +1461,10 @@ struct wx {
 	struct wx_ring __rcu *tx_ring[64] ____cacheline_aligned_in_smp;
 	struct wx_ring __rcu *rx_ring[64];
 	struct wx_q_vector *q_vector[64];
+	struct wx_queue_stats qstats_base_rx;
+	struct wx_queue_stats qstats_base_tx;
+	struct wx_rx_queue_stats qstats_base_rx_stats;
+	struct wx_tx_retained_stats qstats_base_tx_stats;
 	int num_rx_pools;
 	int num_rx_queues_per_pool;
 
@@ -1407,7 +1495,13 @@ struct wx {
 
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
