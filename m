Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027726;
	b=YQ05qdEjm12L4+6O3vWzUmQixxmGAGY7BnEc8cZRiAT+oaQNHiRkTycGiMHOU/pP2Ih3
	 8zvYT1LIz4EIKwgI2qQplQTNkWyDpTGHEwRS6kQ/rHIAQGJZxlHb+Z07XzUHXbsTw+27b
	 EC+LKjyEn6Zwzjq7i7SEniQ0jS8nTWRBTJ60981/gN7fk94EelP4aZcN8YdxXcBjKk3SR
	 VGuPwwktYwDNXLmgS/GJ1DyeGlLmF7Lxk8sXBNrZhJMAovw32QwDAjmittcX0wCTXDosJ
	 U2hZHhZGH5VtOmARh54gM9QKI5uAW08VRjbh0d2JWNrd+kb4cqw7siei5CRGivpjyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027726;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=3LeHlbcL9hNj//uw1KDuFAes1mWET7BqvUf41PgpOxQ=;
	b=4GhbqZTVwvtsDBDDwJl8hB6eM4e7wC7lVn+c89Ld3aSgOxv3lPS8/HHk2nIr9X5KBnqX
	 NSeI3KPf2p31do0pCp9ZvzO4przYmPZKwp07eV0yrEH5CVGB0rwzoZrvLmpirEsbALtU+
	 Yf6j8NJEEB/XuON7t/2WbjmmYjqWKb2XKcB83HmrUoqnXTEsnD79iM8tdpsvM8nYwwq6x
	 SROIFyGJ6/Jp7KNir7nYgGLvqsdsobLjDaZLaIiCS6+H1Fpr1LLpMbDo0BKKWc9TAZBKw
	 Dcphnu3ZsmEUhfUJ92Du3BszGDQjCd1f3e7ZzSCx2Ta6rbHlW3jC6mQ/aejwUJZrk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214C5606A333
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214C5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: esmtpgz15t1796027657t5a539910
X-QQ-Originating-IP: xZcBgyhV317xEEb41vfNx76fVkLVNWsx+BuimcvGy8g=
Received: from localhost.localdomain ( [115.227.136.129])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 16:34:16 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13813394783309241495
EX-QQ-RecipientCnt: 10
From: Mengyuan Lou <mengyuanlou@net-swift.com>
To: netdev@vger.kernel.org
Cc: jiawenwu@trustnetic.com,
	duanqiangwen@net-swift.com,
	linglingzhang@net-swift.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	Mengyuan Lou <mengyuanlou@net-swift.com>
Subject: [PATCH net-next v2 2/3] net: wangxun: expose queue stats via netdev-genl
Date: Mon, 30 Nov 2026 16:34:06 +0800
Message-Id: <20261130083407.78429-3-mengyuanlou@net-swift.com>
X-Mailer: git-send-email 2.30.1
In-Reply-To: <20261130083407.78429-1-mengyuanlou@net-swift.com>
References: <20261130083407.78429-1-mengyuanlou@net-swift.com>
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
Feedback-ID: esmtpgz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: NwjOmmVAxEXugFIW4gi63yghg3winQgYWU+3Ej2ZC+3wg809y/vGoFHg
	CBqjvmev4q9+Yt7N7L9Qgzh7sIi1grYUh+xZUK5c+GFTD53UccG0gFfM7bmXxIRwFeyoc1Q
	455VKGARBAnLt/k4IsT2BRKEM39SPqRKfVmTNpWukDbHn7RiSXd/xbXo0ZrM2hE71K9ePer
	b9KsVkFNuKzslg44kTgorAb5L19HMFowJ9MsBtQ8wWqlLBSjfJjEOQoiGbI+UXwaw5rvzaZ
	74uzE33Q7rGwfn3Zct95RWKv/CRcQ9gYVs+sujCusXTX8kA9E1jcUD6xD0fw+kVUq1P7QvW
	1zwNCYW50p0+6i36DMEfLKJ67xtXDi+nE2SenSEV9Sjr33LXqeWcilcYJLrtTmrbgckcp9x
	H5UEEhwFt4ZnxlQYUmJqfgbRqco6kPSStUPVoFgvwldIKUZhG3K+cpDdDfYsfNZ+f0CP9Ea
	c26AhEyfU4ab+uuqNpo8OQ3VhigXHoyt4hUCZfL0k1Bk0qwpru7/q8IQX/Vl0HsdamjGK9Y
	X5/NMHw7b++ez/5oxPi41Sieu6zSdKUTWLpIc0V7WKW1yTTGRAdk9OQhy51SoMZdEloHOYS
	CyUy+AQ1Q/ddhfAyR4eC+icV7aIZ0jtdKexGkwdpKz8AmjgO1Oad5puF4hpJUy6VZzC4Ixd
	C0nuOknMTNbmKcMZe7p3tC1mZvbQ/fdkSAK6/VDOFo6AAO3eGtR56iM26nZYAfh1ZV4Vh7Z
	l+urLJ32qetLPocKu99H1xs++c0nAtC9PiUngp4xgHnJeWWj/PJ1Wpc4qv/uoRzSgsczDBi
	U4MlOmVlnRHayiYrqo9jvkWcc7770jtodCMBHH0Ux7HlESpb37BNAgCEvj3Ky0d3FZufoQ2
	Hkjw2XONBGrW+c6EDb8feaNpxo5QQHhFx3O/ZBvJmKYQ1cINz4Dz/bGsCuO+erR2l+avK3x
	tPmlHPcWC4f5HgkvXQzhsI2VEdE8j5KYhboT60W+lTJ1QNNCU3Xm7A9T3oOjgrovdZRo8Wl
	WavuLaLGsQA0SqRK880IFR8skENYHp5Bh/1RjXLlIW0rFtOEwHaVXP8TV/hs/crcJQC4j27
	eXrTS6h1rBBnegtEMpdn/4=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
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

The PF-only hardware counters that have no netdev-genl attribute stay
available through ethtool -S, among them rdmdrop, which the driver
reports as rx_no_dma_resources; a VF does not read them at all. The error
counters and qmprc, as multicast, are also exported through
rtnl_link_stats64. csum_err is reported as RX csum_bad, which is the
counter that ethtool -S calls rx_csum_offload_errors.

Signed-off-by: Mengyuan Lou <mengyuanlou@net-swift.com>
---
 drivers/net/ethernet/wangxun/libwx/wx_lib.c   | 90 +++++++++++++++++++
 drivers/net/ethernet/wangxun/libwx/wx_lib.h   |  1 +
 drivers/net/ethernet/wangxun/ngbe/ngbe_main.c |  1 +
 .../net/ethernet/wangxun/ngbevf/ngbevf_main.c |  1 +
 .../net/ethernet/wangxun/txgbe/txgbe_main.c   |  1 +
 .../ethernet/wangxun/txgbevf/txgbevf_main.c   |  1 +
 6 files changed, 95 insertions(+)

diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.c b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
index 2868232792588..0502b5d8e96e8 100644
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
@@ -3193,6 +3194,95 @@ void wx_get_stats64(struct net_device *netdev,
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
index 9d85d399e17f4..f9ce79ba350b7 100644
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
diff --git a/drivers/net/ethernet/wangxun/ngbe/ngbe_main.c b/drivers/net/ethernet/wangxun/ngbe/ngbe_main.c
index bef7089d0e47e..cdfb6e61f70af 100644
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
index c40b64564d41f..2df781150cc0e 100644
--- a/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
+++ b/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
@@ -190,6 +190,7 @@ static int ngbevf_probe(struct pci_dev *pdev,
 	wx->driver_name = KBUILD_MODNAME;
 	wx_set_ethtool_ops_vf(netdev);
 	netdev->netdev_ops = &ngbevf_netdev_ops;
+	wx_set_stat_ops(netdev);
 
 	/* setup the private structure */
 	err = ngbevf_sw_init(wx);
diff --git a/drivers/net/ethernet/wangxun/txgbe/txgbe_main.c b/drivers/net/ethernet/wangxun/txgbe/txgbe_main.c
index 3111409861590..f3c37609710d7 100644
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
index f1784c0ed114d..984ccb52bd6de 100644
--- a/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
+++ b/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
@@ -255,6 +255,7 @@ static int txgbevf_probe(struct pci_dev *pdev,
 	wx->driver_name = KBUILD_MODNAME;
 	wx_set_ethtool_ops_vf(netdev);
 	netdev->netdev_ops = &txgbevf_netdev_ops;
+	wx_set_stat_ops(netdev);
 
 	/* setup the private structure */
 	err = txgbevf_sw_init(wx);
-- 
2.30.1

