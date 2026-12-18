Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576444;
	b=dRL0vGvwe2arUF9aqsQBvqJNCE7f2KPI5nkn2mjJtgVyrb2krc9Fq0Eje8nqYGxO5pK/
	 DZhXlIQ6BLdLSb45e26OVjeGcbyfUxo2vo7Y+IFdBVFom/Zg9opdcXJn2PYyfghhx4gs+
	 s8GitlK5yTMNXNLWggQXFdGY9w2aPQFpFC2TLr45RmttgtXu1FSYAV91DMtKrCBjEQYUp
	 YE8l1WIeDGW7XllQGf2CDoUjojpAA0Hv/05Fqegw1VG2Gm4HvXlFSdGW4DS/fojbftTpT
	 XN8KIF0isgW/EBl7Zkec+JuOGIsQS6oIOZ5KeSniuvmm71yvP19u3iOpulxQY+qtwTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576444;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=w0c/okXr0kDwkmKA+vK90R2izEFyHcBBqrnqJS1U32Y=;
	b=hTuFp/F9nDoWtlw2U2+YrhwuQVdc1ErKOAdJ44ppn0+MwAHhp6EVMTEJOqk7ghqNIIAn
	 RefbDBEvMiGBk+JcOgPHYMor6y5wt8k7H33VdpuOxe3+bNsQT6W0+7gKU48IngT8pDn0C
	 m6ali3e6jOLx/7eItmnripus0RMI+JEjzApCMNrq2x6nRxV6CEWEsVpz8wodvb22TmWon
	 OCS8SketgtV1ftbi15iQzLzutNFVEaqby8BFqZ66FYtmH6JuKXOhCniFbjeHli5DBwuFL
	 6OTJmRjEHWnlFzjXtZY5cPMFg6TbnVnQE5isStuh4qzdE0Mbn/s7yaetAG+FL7N2jMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969AF606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: esmtpsz10t1797576397t5ddaf8bf
X-QQ-Originating-IP: 5Zk8SuWE7tJZ8bEZYTgSAMU42kZUogj18r2GqGqMs8Q=
Received: from localhost.localdomain ( [115.194.178.82])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 18 Dec 2026 14:46:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11555994380375233005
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
Subject: [PATCH net-next v4 2/3] net: wangxun: expose queue stats via netdev-genl
Date: Fri, 18 Dec 2026 14:46:22 +0800
Message-Id: <20261218064623.7307-3-mengyuanlou@net-swift.com>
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
X-QQ-XMAILINFO: Ma+A2HZKKIKoIIHg6/NPkOMyLfWh6rBZPBohBRyqOXa6QkWe+b3AZ2Fs
	IOMMMyFo057jDS6Cx2UcOuansjO95EpIWuIckJPG1ioYQbBjZZVNTNJ6jgGLVsdO1uUiSXR
	+bagwF2OV7gQGSJZdmB0TGYZsr+XUyUI+xu9NF/E+nsKs9EP0AqGWPpkpvAgDBTghIBA2ka
	HnqG6378MSmatlItIPllKASv1ONvL/d6x3dEULRvwOD940eXaM10xNYRT+qs/lNkNCX2X1l
	3iDwwYPwnuz0C+7OQbpXGvYSN6kIOMgGNdKRG2GRZ+fSUurSXCP6UK595ovV1Y+OIfHK+8+
	qaxvG9TgW6DC6ygrxPuJlVAbEvaitgubBoT7mRNZ0nJan8WgCZSnct2gOAK0UTGhDQmSQd1
	v8MCFQK3n9lkFWCkwHOWc8LDbZrQVCQBr0vwp32hW6zaqcLB1R17N/k0JJC5ZZsVZcUtZ/1
	p0hGGkuQdJLlYwn205DccW6sWghH5QbrihCYnfvz7+oWBe0VPz1bh7RKP89QtVHWh9YNJLo
	WSTFzqqfcleK3r86NpQ1GCW5xBIX6BfzBpEn9A6p0HYoj56HxAMMHIqlrCndvLZLAepBndW
	rTcg0GU1+bKhHj7wn60nmYqGyDchLFLEFfqzMpg2AAF8Wgi27WxtP2s7y1KO5xxIPQYTQCx
	iWniM09/J/IkIaQhA2rnYlbPAicBvplp8xITGAtUC0zss0rR2etTCcn+gwSGcsxwi1o+Vxb
	ACBzddnwY2hXiaR7ETyPikBj9wlP/FHG2oUOhIm6n0Acr9YS/dcmpX1pVFsLXKOBUtQdyLf
	KGILvzFtjBbTxSy6cd/3SdbrBz7fai7nDmYu3VFgUIAvhOcIbGrRe2LFzRxXR9dFUJcRJ8S
	qJo3nm+B1G9etVSz62e/ZKyKXZeRfa3tWfQ4b5B36anihe3tDas9E6ZuZkJpg3R0d55NjVS
	XZIYUqm8Bluftz31BAtZF+dc5fv8ORI0XHkSJNm4a+fDH0FXIXJ7PZbQBlzqAMmLLMgKR8a
	rnN3IG8lpFMBN7+OvyEyaUnlmgr+Qc9AEZfVaX7MW2o85sBe1K
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Implement the netdev_stat_ops callbacks in libwx and register them for
the ngbe, ngbevf, txgbe and txgbevf netdevs, so that the queue statistics
already collected by the driver are available through the standard
netdev-genl interface instead of growing more driver-private ethtool -S
strings.

The per-queue callbacks read the live rings: packet and byte counters for
both directions, the RX allocation failure and checksum counters that
netdev-genl has attributes for, and the transmit queue stop and wake
counts. The tx_busy counter is not reported, as it counts packets
deferred because the ring was full rather than queue state changes.

get_base_stats() reports the counters retained when a queue vector is
torn down, and netdev-genl adds the live queue statistics on top of
them. A device total therefore keeps including the traffic of queues
that no longer exist and does not drop when the ring count is lowered,
while a plain sum over the current queues no longer adds up to that
total.

The statistics the driver collects come from two separate sources. The
per-queue counters, which this interface reports, are kept in software in
the ring structures. The hardware registers are port-level counters that
only the PF reads, and a VF never touches them; patch 3 makes
wx_update_stats() skip them on a VF, so the VF drivers expose the
software counters alone.

The PF-only hardware counters stay available through ethtool -S, among
them rdmdrop, which the driver reports as rx_no_dma_resources. They are
not reported through get_base_stats(), which belongs to the software
model: it fills in the counters that a torn-down queue vector left
behind, so that the per-queue totals keep their history across a
reconfiguration. Note that rdmdrop does have a counterpart attribute,
rx-hw-drop-overruns; it is left out here because it is a hardware counter
state and not part of the queue statistics, not because no attribute
exists.

The error counters and qmprc, as multicast, are also exported through
rtnl_link_stats64. csum_err is reported as RX csum_bad, which is the
counter that ethtool -S calls rx_csum_offload_errors.

alloc_rx_buff_failed used to count only the skb allocations that failed
in wx_build_skb(), while the attribute it is now exported as,
rx-alloc-fail, is defined for buffer allocation failures too. Count the
page_pool refill failure in wx_alloc_mapped_page() as well, so that a
ring that cannot get buffers back under memory pressure no longer reads
zero. The ethtool -S aggregate covers the same path. The refill runs
from ndo_open() as well as from NAPI, so the counter is updated with
the irqsave variant of the u64_stats helpers.

Signed-off-by: Mengyuan Lou <mengyuanlou@net-swift.com>
---
 drivers/net/ethernet/wangxun/libwx/wx_lib.c   | 99 ++++++++++++++++++-
 drivers/net/ethernet/wangxun/libwx/wx_lib.h   |  1 +
 drivers/net/ethernet/wangxun/libwx/wx_type.h  |  7 +-
 drivers/net/ethernet/wangxun/ngbe/ngbe_main.c |  1 +
 .../net/ethernet/wangxun/ngbevf/ngbevf_main.c |  1 +
 .../net/ethernet/wangxun/txgbe/txgbe_main.c   |  1 +
 .../ethernet/wangxun/txgbevf/txgbevf_main.c   |  1 +
 7 files changed, 108 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.c b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
index 35a862dc8bfb..20d662a7c87d 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_lib.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
@@ -5,6 +5,7 @@
 #include <net/ip6_checksum.h>
 #include <net/page_pool/helpers.h>
 #include <net/inet_ecn.h>
+#include <net/netdev_queues.h>
 #include <linux/workqueue.h>
 #include <linux/iopoll.h>
 #include <linux/sctp.h>
@@ -290,6 +291,7 @@ static bool wx_alloc_mapped_page(struct wx_ring *rx_ring,
 				 struct wx_rx_buffer *bi)
 {
 	struct page *page = bi->page;
+	unsigned long flags;
 	dma_addr_t dma;
 
 	/* since we are recycling buffers we should seldom need to alloc */
@@ -297,8 +299,12 @@ static bool wx_alloc_mapped_page(struct wx_ring *rx_ring,
 		return true;
 
 	page = page_pool_dev_alloc_pages(rx_ring->page_pool);
-	if (unlikely(!page))
+	if (unlikely(!page)) {
+		flags = u64_stats_update_begin_irqsave(&rx_ring->napi_syncp);
+		u64_stats_inc(&rx_ring->rx_stats.alloc_rx_buff_failed);
+		u64_stats_update_end_irqrestore(&rx_ring->napi_syncp, flags);
 		return false;
+	}
 	dma = page_pool_get_dma_addr(page);
 
 	bi->dma = dma;
@@ -3209,6 +3215,97 @@ void wx_get_stats64(struct net_device *netdev,
 }
 EXPORT_SYMBOL(wx_get_stats64);
 
+static void wx_get_queue_stats_rx(struct net_device *dev, int idx,
+				  struct netdev_queue_stats_rx *stats)
+{
+	struct wx_rx_ring_stats ring_stats;
+	struct wx *wx = netdev_priv(dev);
+	struct wx_ring *ring;
+
+	/* The ring pointer is published and cleared with RCU primitives, so
+	 * a ring that a teardown has already cleared is simply skipped.
+	 */
+	if (idx < 0 || idx >= READ_ONCE(wx->num_rx_queues))
+		return;
+
+	rcu_read_lock();
+	ring = rcu_dereference(wx->rx_ring[idx]);
+	if (!ring)
+		goto out;
+
+	wx_ring_get_rx_stats(ring, &ring_stats);
+	stats->packets = u64_stats_read(&ring_stats.queue.packets);
+	stats->bytes = u64_stats_read(&ring_stats.queue.bytes);
+	stats->alloc_fail = u64_stats_read(&ring_stats.rx.alloc_rx_buff_failed);
+	stats->csum_unnecessary =
+		u64_stats_read(&ring_stats.rx.csum_unnecessary_cnt);
+	stats->csum_bad = u64_stats_read(&ring_stats.rx.csum_err);
+
+out:
+	rcu_read_unlock();
+}
+
+static void wx_get_queue_stats_tx(struct net_device *dev, int idx,
+				  struct netdev_queue_stats_tx *stats)
+{
+	struct wx_tx_ring_stats ring_stats;
+	struct wx *wx = netdev_priv(dev);
+	struct wx_ring *ring;
+
+	if (idx < 0 || idx >= READ_ONCE(wx->num_tx_queues))
+		return;
+
+	rcu_read_lock();
+	ring = rcu_dereference(wx->tx_ring[idx]);
+	if (!ring)
+		goto out;
+
+	wx_ring_get_tx_stats(ring, &ring_stats);
+	stats->packets = u64_stats_read(&ring_stats.queue.packets);
+	stats->bytes = u64_stats_read(&ring_stats.queue.bytes);
+	stats->stop = ring_stats.tx.stop;
+	stats->wake = ring_stats.tx.wake;
+
+out:
+	rcu_read_unlock();
+}
+
+static void wx_get_base_stats(struct net_device *dev,
+			      struct netdev_queue_stats_rx *rx,
+			      struct netdev_queue_stats_tx *tx)
+{
+	struct wx *wx = netdev_priv(dev);
+
+	/* Read the retained values the same way as wx_get_stats64(), so that
+	 * they cannot be updated while they are being gathered.
+	 */
+	spin_lock(&wx->hw_stats_lock);
+	rx->bytes = u64_stats_read(&wx->qstats_base_rx.bytes);
+	rx->packets = u64_stats_read(&wx->qstats_base_rx.packets);
+	rx->alloc_fail =
+		u64_stats_read(&wx->qstats_base_rx_stats.alloc_rx_buff_failed);
+	rx->csum_unnecessary =
+		u64_stats_read(&wx->qstats_base_rx_stats.csum_unnecessary_cnt);
+	rx->csum_bad = u64_stats_read(&wx->qstats_base_rx_stats.csum_err);
+	tx->bytes = u64_stats_read(&wx->qstats_base_tx.bytes);
+	tx->packets = u64_stats_read(&wx->qstats_base_tx.packets);
+	tx->stop = wx->qstats_base_tx_stats.stop;
+	tx->wake = wx->qstats_base_tx_stats.wake;
+	spin_unlock(&wx->hw_stats_lock);
+}
+
+static const struct netdev_stat_ops wx_stat_ops = {
+	.get_queue_stats_rx  = wx_get_queue_stats_rx,
+	.get_queue_stats_tx  = wx_get_queue_stats_tx,
+	.get_base_stats      = wx_get_base_stats,
+};
+
+void wx_set_stat_ops(struct net_device *netdev)
+{
+	netdev->stat_ops = &wx_stat_ops;
+}
+EXPORT_SYMBOL(wx_set_stat_ops);
+
 int wx_set_features(struct net_device *netdev, netdev_features_t features)
 {
 	netdev_features_t changed = netdev->features ^ features;
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.h b/drivers/net/ethernet/wangxun/libwx/wx_lib.h
index 9d85d399e17f..f9ce79ba350b 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_lib.h
+++ b/drivers/net/ethernet/wangxun/libwx/wx_lib.h
@@ -30,6 +30,7 @@ void wx_free_resources(struct wx *wx);
 int wx_setup_resources(struct wx *wx);
 void wx_get_stats64(struct net_device *netdev,
 		    struct rtnl_link_stats64 *stats);
+void wx_set_stat_ops(struct net_device *netdev);
 int wx_set_features(struct net_device *netdev, netdev_features_t features);
 netdev_features_t wx_fix_features(struct net_device *netdev,
 				  netdev_features_t features);
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_type.h b/drivers/net/ethernet/wangxun/libwx/wx_type.h
index 7be45294d5d5..51dd7c241e99 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_type.h
+++ b/drivers/net/ethernet/wangxun/libwx/wx_type.h
@@ -1128,8 +1128,11 @@ struct wx_ring {
 	};
 
 	struct wx_queue_stats stats;
-	/* Guards the counters updated from NAPI: stats and rx_stats on an RX
-	 * ring, stats and tx_stats.restart_queue_napi on a TX ring.
+	/* Guards the counters of an RX ring and the NAPI-side counters of a
+	 * TX ring: stats and rx_stats on an RX ring, stats and
+	 * tx_stats.restart_queue_napi on a TX ring. The refill path writes
+	 * rx_stats from process context during ndo_open() as well, so it
+	 * takes the lock with the irqsave helpers.
 	 */
 	struct u64_stats_sync napi_syncp;
 	/* Guards the counters updated from the xmit path on a TX ring:
diff --git a/drivers/net/ethernet/wangxun/ngbe/ngbe_main.c b/drivers/net/ethernet/wangxun/ngbe/ngbe_main.c
index bef7089d0e47..cdfb6e61f70a 100644
--- a/drivers/net/ethernet/wangxun/ngbe/ngbe_main.c
+++ b/drivers/net/ethernet/wangxun/ngbe/ngbe_main.c
@@ -771,6 +771,7 @@ static int ngbe_probe(struct pci_dev *pdev,
 	wx->driver_name = ngbe_driver_name;
 	ngbe_set_ethtool_ops(netdev);
 	netdev->netdev_ops = &ngbe_netdev_ops;
+	wx_set_stat_ops(netdev);
 
 	netdev->features = NETIF_F_SG | NETIF_F_IP_CSUM |
 			   NETIF_F_TSO | NETIF_F_TSO6 |
diff --git a/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c b/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
index d3a99fe39a4c..6ef1a51683b6 100644
--- a/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
+++ b/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
@@ -191,6 +191,7 @@ static int ngbevf_probe(struct pci_dev *pdev,
 	wx->driver_name = KBUILD_MODNAME;
 	wx_set_ethtool_ops_vf(netdev);
 	netdev->netdev_ops = &ngbevf_netdev_ops;
+	wx_set_stat_ops(netdev);
 
 	/* setup the private structure */
 	err = ngbevf_sw_init(wx);
diff --git a/drivers/net/ethernet/wangxun/txgbe/txgbe_main.c b/drivers/net/ethernet/wangxun/txgbe/txgbe_main.c
index 311140986159..f3c37609710d 100644
--- a/drivers/net/ethernet/wangxun/txgbe/txgbe_main.c
+++ b/drivers/net/ethernet/wangxun/txgbe/txgbe_main.c
@@ -790,6 +790,7 @@ static int txgbe_probe(struct pci_dev *pdev,
 	wx->driver_name = txgbe_driver_name;
 	txgbe_set_ethtool_ops(netdev);
 	netdev->netdev_ops = &txgbe_netdev_ops;
+	wx_set_stat_ops(netdev);
 	netdev->udp_tunnel_nic_info = &txgbe_udp_tunnels;
 
 	/* setup the private structure */
diff --git a/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c b/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
index 3c17d6b1e848..600ada5d07e3 100644
--- a/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
+++ b/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
@@ -256,6 +256,7 @@ static int txgbevf_probe(struct pci_dev *pdev,
 	wx->driver_name = KBUILD_MODNAME;
 	wx_set_ethtool_ops_vf(netdev);
 	netdev->netdev_ops = &txgbevf_netdev_ops;
+	wx_set_stat_ops(netdev);
 
 	/* setup the private structure */
 	err = txgbevf_sw_init(wx);
