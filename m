Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976760;
	b=qYHy/towKWf6T0oYZnCGBOdRzFnYIzQxV+PziYf6CUHVHduT2KADaw24rLMsuXqZjhsj
	 8/9XMgwxhixVQwXK9TU8Ey5n8DMJNtvAcbhy4/xrp5OYdsAU39iszKmC5dDAkT5umcsm+
	 TQf1PT9o5MJ56PxR3VVvzQt4vhCGokc1brYsmzk9YYlrneBkr3Gzg00RN74IjYDPSSNR2
	 yXTqfOnb4i4oJDBbbw2WpZxEvO2jnlqnqkkh070Tm48ZXJml1l7G+GjuJIDcGddg4XiVN
	 OADoCHhTFx/f29nYZ06arPVZ17MclfosNUh26ilDLeQ8uNDeSpdhs8YxEGh7pkAzGYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976760;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=KPM1tE9XKhwgIK5Uru3w8B2tbQisy/P4DfJmhpZhJTs=;
	b=dJZevIsOY+Y/RaavDbmbYKSueKQ7NG/eO+VQPLdbXuEc4jPLNR1Whgw/532w8dbDL/Uc
	 5X/CZZ/ax2yTeQCXac6c49bM2wJWpV00yehVp0ZZbmreVrjVm6D1l9aGHXtPY33NzagKD
	 tkgxfZUxFQMikxWUwPiwAfV6haZsVFKHp9AFX6/lDP2LIN4Wk4T9StaC6e6/ndwygkuQ+
	 lL6E5iigxpdToX0WpyQKbOjuFF6ut9Yys7oFyM/UPy3jnruKlDgH2znvPIkr4y+Og5Uvf
	 lq44rapQir0rNDqXzNij+DFlHpj11EwXCUCTeg4Lk6kmRMDjEJMpM/Aa8bQDpBZfX/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E286C606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E286C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: zesmtpsz7t1796976716tb79fd836
X-QQ-Originating-IP: x3HlSFBEPFHNUPlPS7UME9pWcVejWqUKO6MqABUlvBM=
Received: from localhost.localdomain ( [115.204.248.63])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 16:11:55 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10225841923271346655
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
Subject: [PATCH net-next v3 2/3] net: wangxun: expose queue stats via netdev-genl
Date: Fri, 11 Dec 2026 16:11:28 +0800
Message-Id: <20261211081129.31638-3-mengyuanlou@net-swift.com>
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
X-QQ-XMAILINFO: N/TacslKx3atyu5VbWnU2d0wCO74CGjo6S2RqWloC+mJ6OHBjYSOTj2x
	bjN/dpDpcKeW5pFvPb77W+OevX5XesDG+jHCkcgIADsy3sDUweINmu4NQm6Cs1SXtASGdlc
	SogkTi85vSgoaAlBQsSkXHOawqbwNY6r+7L/lQrRIpcr2u29Do7EEshYzSwqeWmMSMIdt4C
	gF8shm0c1CJqRhhsFUTyGuNLPNTI5AB1BqNR+rPu+Q7ZGisOpNRMdd3zeBb33Af/53G8rZq
	lSRQ7V+A4HzN3Vb0WK8Ww2iwoFmw7fPzqQmAY0fXg2T+e3ij/9FrSrtKjAj2Q9jrvWQ4RnP
	KVpJ0VlxFGa2HDmCoIKIHphe0fQ9JCo/gqK1jx3y8lSFOOMTFzNJ9BAd5z+OaxS/RmRx3lG
	9Bu3Od7ZQO993+1S8QL9EAvJI6cAJp2RkTPEiSZOP2i6DLUsym7pmtiR0HX9YZam27uBo/T
	ZPKILHdatvo7+ZJR9vW1xVwmEhtpUMHQTZx7lT4vEF2KhBab/DA22ca6SHvUd5ki18pwkg8
	b5qLF89rlPVxNm9g21+ML/5ZCLlm6TaEwKnyOUQBR0rDjVg117I5G2DHFuRXmN1EbDCwwAf
	kqIqTm21UaZLxcCdx7k+xNiHVDblB8It7Wg+1tEmWLjaTyBinbm9fkarQlYZ7NoT3472DS5
	PjVv1wUhnVgl70CuCiabjBG52FR1oEh5hVH+c2iXU7eCjAcM7l0j3rST2AEDqWBJ7T8tLma
	Ic5UEzBwG5sY3QDP03X3Oi3AycXga1Elm5Rr31T07U6Y7qJ2KRiBBGHPVs5/3z4P6Aqp34k
	sUi5F54ERva/O3sldn0Cuq+s3UhPUKGSzJaoseyr5nMVYpoF5G7VVLbxZLMteO1DysLbJVV
	HgCMdq22LTIJsvEf1gZE/0qzhr/r6/Fom+AXiOE9Qw4m1746qj8l+a4DPm/L3KFdW35T05X
	PropAoCmuLge5KvAQWVrRWX8KuF9RNTXJnoFi4xDDaRmh466O7kSuVBJd6zQSFZ50mvnNiU
	ojxjbgIwHKYnjoN6a5s6gUUXZbGvHRR/0Qsk6auFH1gp1ZOsge4CZav/XXScRNEfhTegyRx
	MZ0jbe3EhIRQWvP2MY1HJnXvrQ5MWH9b0OAO5txKZAZfvj1DLGE7HF7x15B57oGAy5ZT1Ii
	FVNALptSMoiGhJQ=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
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
 drivers/net/ethernet/wangxun/libwx/wx_lib.c   | 97 ++++++++++++++++++-
 drivers/net/ethernet/wangxun/libwx/wx_lib.h   |  1 +
 drivers/net/ethernet/wangxun/libwx/wx_type.h  |  7 +-
 drivers/net/ethernet/wangxun/ngbe/ngbe_main.c |  1 +
 .../net/ethernet/wangxun/ngbevf/ngbevf_main.c |  1 +
 .../net/ethernet/wangxun/txgbe/txgbe_main.c   |  1 +
 .../ethernet/wangxun/txgbevf/txgbevf_main.c   |  1 +
 7 files changed, 106 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.c b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
index 3fc69649aab9..121ba189a681 100644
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
+		rx_ring->rx_stats.alloc_rx_buff_failed++;
+		u64_stats_update_end_irqrestore(&rx_ring->napi_syncp, flags);
 		return false;
+	}
 	dma = page_pool_get_dma_addr(page);
 
 	bi->dma = dma;
@@ -3194,6 +3200,95 @@ void wx_get_stats64(struct net_device *netdev,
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
+	stats->packets = ring_stats.queue.packets;
+	stats->bytes = ring_stats.queue.bytes;
+	stats->alloc_fail = ring_stats.rx.alloc_rx_buff_failed;
+	stats->csum_unnecessary = ring_stats.rx.csum_unnecessary_cnt;
+	stats->csum_bad = ring_stats.rx.csum_err;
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
+	stats->packets = ring_stats.queue.packets;
+	stats->bytes = ring_stats.queue.bytes;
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
+	rx->bytes = wx->qstats_base_rx.bytes;
+	rx->packets = wx->qstats_base_rx.packets;
+	rx->alloc_fail = wx->qstats_base_rx_stats.alloc_rx_buff_failed;
+	rx->csum_unnecessary =
+		wx->qstats_base_rx_stats.csum_unnecessary_cnt;
+	rx->csum_bad = wx->qstats_base_rx_stats.csum_err;
+	tx->bytes = wx->qstats_base_tx.bytes;
+	tx->packets = wx->qstats_base_tx.packets;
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
index 41c73fd083c0..fbb8bf87b15a 100644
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
-- 
2.56.1

