Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027725;
	b=oufPEG1TJNucFK87ml/M6hDH32EJKcHjA4IoNPsyBdLBEXJIS0b1Jvvudp7UtAGq4SSz
	 gJHBw6mgsetIfEXUWBY35uK90s5EvX1NX5+kJxrW/fvz4iLGtMBMJulXJheCCftMfxmPj
	 EV0wNKno8Md0tDCsxMwt78g6mWHkvTYh9rrE+i+IU8tcy8SHUa9bnjPPGDO5B3ltddfTA
	 1xpZSg2vAofzhJ4hxzucySCboQRy1iTzVKBpddFYnw3Ux1sfXlUgSE1aOrMatRkMLedVh
	 4FN7UH6+yyXmXJUbFydDZk3MXtk1OIq7katH4IXIFw4QsWst9/dc07ABlaNmOcPw59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027725;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=wVWl3tajmcBS98Fg8JRUKzx/+R3ZyhkzRGuDOMm5JzU=;
	b=fyYj0sWojYllgJXgJ7V/bT473uAQXfQZyUnkgOXM8xXE2PvI0Z/T9jT534n+I1SCa7NF
	 7dzPHQhxRzwPSquapckAS5rqyazuOXeTcmF8E9fWYmYr/WlFvELVRSlHTsuso25DF+/xD
	 V4DPWp8ucQU4glDiNtgTCtiiFMnrqYOn7i8bvJmI7PRNDyZ8DIpvO79Go2KKxRaDPgdyy
	 EK2uSdDKPSy5i85gkopFxJ4HT/xz3KV6OfJRJk2Ny6sJFi5xy/oqoYJSjBolrjj82DEeh
	 UbnFcePum1C+W369D2eTkhxM4Dzzn6UVJgoeGTJ3qBfbL+kwWQW5Bs/pe/gQxNTH/Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E78606A32F
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E78606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: esmtpgz15t1796027659td32a99c0
X-QQ-Originating-IP: xIPxgEQrJNKB2aS4dSZxbRW51lXxg2YNhSaHa+vxLm0=
Received: from localhost.localdomain ( [115.227.136.129])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 16:34:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14482927259859908720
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
Subject: [PATCH net-next v2 3/3] net: wangxun: expose VF stats through ndo_get_stats64
Date: Mon, 30 Nov 2026 16:34:07 +0800
Message-Id: <20261130083407.78429-4-mengyuanlou@net-swift.com>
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
X-QQ-XMAILINFO: NBIK1arHbnVmqiIiBsmdAk/PH0da49gH4nwfYtby5gncTYkAaa7LlPlg
	YxfDYTRyOyPi2/sQkX1jPyZQdRW++7U6DI79J8tdBWkMBX2ykVvwWoGn5I/e+HyT+va8Kft
	RfWce1jh91Z6tmn1naVEO53UDSeKK7di7gYaAEryXOfOCJWVzSlfZq7nf0hRwtFzi1U+L0X
	BwW0jzUAymMQm7COyWEDMbRApnO2Ta9Cc6qLif+O3DY9gnX6qTIJGQo1alNMBYPqFbqOGIi
	fD3SY2LiKdO4l0kyEV7YSYqTR7/4tnOjd9MgW1RZVWff5aJjEkq0chpYd/1HB9exAUveizJ
	VRWvV+wIE4JJZ7ofs6a9yDasU6hm41D0+tZrGMAeohPDtl6J4Chp3L3Y8ZDwtXbTcS7/2GE
	hRYkwCFdnRJKs9Y52/ShkhIKgTQN21dBUwoLupSf3qu/PV/IF8uHqKvNhdvooLc9L+eycMD
	EcWpfGTWJNBGNh/Pyv6ZjX8q49roEO43qR5Bm97C2UYysMWFuy1ahozyjiBCvwE59SE0ppc
	GCZkD7fFDXigEEKPtoqXuETr/R/W2naqgdH6KAdOMioNvxbAlFZzcvfj+UvWXiCuetGBxqo
	ZKr0TywoITjXkVrks2hWwghRwhXN6QSaLvb104btYRkJ+zJBq6y+z6QWVaWWo4p2TElfFsP
	/JMlKas9H+lUEMzgjSJludaEl/2BAfb5sjBbjjB38+GU8BWKAWiF1tD19WHCttRzM4LXZKD
	Za4y/PpkpsPGwWga74H4zV4E6fjV+ZI5oMPwi1CobhNV7Ft32UwCJSfT93+lb9E5kMY4+qI
	K+OMeJfAPWQXu8Uwxuf26yUw8uXHdKI3vVAWJW9DDr7kBtKuY+Ktkj2NR/4n5L8di7fMmB2
	5RvfksTnwXQ93IBdxJECxWVSKFfxc+c+8zxwc48bnohPxc1WQYz9aBgHHs0gD9ukFxwDXnq
	kxf3NOG+4bCVv5ShMzzu7SZ2NPk6RI1tbjsVnNh5ODwGLdIXtN5SjNMhLxLK+7sKmPn+kGN
	ToFdMRt+z/Nm3iZZCGHzcqlbjNgQiL+FBj3NlnY3hwepNl/ksgKf23dnYrJWhwEAvQKi0YN
	z9Ymii8hiGwbX/1tea+ZBKpfbCuUyhknw==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

Register wx_get_stats64() as ndo_get_stats64 for ngbevf and txgbevf, so
their standard network statistics include aggregate RX/TX packet and
byte totals summed from the queue rings, including values retained
across queue-vector reconfiguration.

wx_update_stats() must not touch the PF-only statistics registers when it
runs on a VF: they sit in the PF register block where an access from a VF
hangs the system, as commit 694de316f607 ("net: libwx: fix VF illegal
register access") records for WX_CFG_PORT_ST. Record the device role in a
wx field that the VF drivers set before touching the hardware, instead of
relying on pci_dev::is_virtfn, which only the host's SR-IOV implementation
sets: a VF enumerated inside a guest does not have it. Convert the other
VF checks in libwx to the same field so that every path agrees on the
role.

Signed-off-by: Mengyuan Lou <mengyuanlou@net-swift.com>
---
 drivers/net/ethernet/wangxun/libwx/wx_ethtool.c     | 2 +-
 drivers/net/ethernet/wangxun/libwx/wx_hw.c          | 8 ++++----
 drivers/net/ethernet/wangxun/libwx/wx_lib.c         | 6 +++---
 drivers/net/ethernet/wangxun/libwx/wx_type.h        | 6 ++++++
 drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c   | 5 +++++
 drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c | 5 +++++
 6 files changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c b/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
index 8f0bbdbb4cf23..b4ee424604e75 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
@@ -488,7 +488,7 @@ int wx_set_coalesce(struct net_device *netdev,
 		else
 			/* rx only or mixed */
 			q_vector->itr = rx_itr_param;
-		if (wx->pdev->is_virtfn)
+		if (wx->is_vf)
 			wx_write_eitr_vf(q_vector);
 		else
 			wx_write_eitr(q_vector);
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_hw.c b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
index a367ed45fc127..5463ca426fc33 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_hw.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
@@ -125,7 +125,7 @@ void wx_intr_enable(struct wx *wx, u64 qmask)
 {
 	u32 mask;
 
-	if (wx->pdev->is_virtfn) {
+	if (wx->is_vf) {
 		wr32(wx, WX_VXIMC, qmask);
 		return;
 	}
@@ -2492,14 +2492,14 @@ int wx_sw_init(struct wx *wx)
 	wx->oem_svid = pdev->subsystem_vendor;
 	wx->oem_ssid = pdev->subsystem_device;
 	wx->bus.device = PCI_SLOT(pdev->devfn);
-	if (pdev->is_virtfn)
+	if (wx->is_vf)
 		wx->bus.func = PCI_FUNC(pdev->devfn);
 	else
 		wx->bus.func = FIELD_GET(WX_CFG_PORT_ST_LANID,
 					 rd32(wx, WX_CFG_PORT_ST));
 
 	if (wx->oem_svid == PCI_VENDOR_ID_WANGXUN ||
-	    pdev->is_virtfn) {
+	    wx->is_vf) {
 		wx->subsystem_vendor_id = pdev->subsystem_vendor;
 		wx->subsystem_device_id = pdev->subsystem_device;
 	} else {
@@ -2981,7 +2981,7 @@ void wx_update_stats(struct wx *wx)
 	wx->restart_queue = wx->qstats_base_tx_stats.wake + restart_queue;
 	wx->tx_busy = wx->qstats_base_tx_stats.tx_busy + tx_busy;
 
-	if (!update_hw_stats)
+	if (!update_hw_stats || wx->is_vf)
 		goto skip_hw_stats;
 
 	wx_update_xoff_rx_lfc(wx);
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.c b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
index 0502b5d8e96e8..4808363f844dc 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_lib.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
@@ -1796,7 +1796,7 @@ static void wx_set_itr(struct wx_q_vector *q_vector)
 		/* save the algorithm value here */
 		q_vector->itr = new_itr;
 
-		if (wx->pdev->is_virtfn)
+		if (wx->is_vf)
 			wx_write_eitr_vf(q_vector);
 		else
 			wx_write_eitr(q_vector);
@@ -2067,7 +2067,7 @@ static int wx_set_interrupt_capability(struct wx *wx)
 
 	/* We will try to get MSI-X interrupts first */
 	ret = wx_acquire_msix_vectors(wx);
-	if (ret == 0 || (ret == -ENOMEM) || pdev->is_virtfn)
+	if (ret == 0 || (ret == -ENOMEM) || wx->is_vf)
 		return ret;
 
 	/* Disable VMDq support */
@@ -2414,7 +2414,7 @@ int wx_init_interrupt_scheme(struct wx *wx)
 	int ret;
 
 	/* Number of supported queues */
-	if (wx->pdev->is_virtfn) {
+	if (wx->is_vf) {
 		if (wx->set_num_queues)
 			wx->set_num_queues(wx);
 	} else {
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_type.h b/drivers/net/ethernet/wangxun/libwx/wx_type.h
index c343831c1dd0a..c37e6cbb05c50 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_type.h
+++ b/drivers/net/ethernet/wangxun/libwx/wx_type.h
@@ -1370,6 +1370,12 @@ struct wx {
 	u8 __iomem *hw_addr;
 	u8 __iomem *b4_addr; /* vf only */
 	struct pci_dev *pdev;
+	/* Whether this instance drives a VF. Set by the VF drivers before the
+	 * hardware is touched: pci_dev::is_virtfn is only set for the VFs the
+	 * host's SR-IOV implementation enumerates, so it stays clear for a VF
+	 * probed inside a guest.
+	 */
+	bool is_vf;
 	struct net_device *netdev;
 	struct wx_bus_info bus;
 	struct wx_mbx_info mbx;
diff --git a/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c b/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
index 2df781150cc0e..44b8d4d4f3acc 100644
--- a/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
+++ b/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
@@ -48,6 +48,7 @@ static const struct net_device_ops ngbevf_netdev_ops = {
 	.ndo_start_xmit         = wx_xmit_frame,
 	.ndo_validate_addr      = eth_validate_addr,
 	.ndo_set_mac_address    = wx_set_mac_vf,
+	.ndo_get_stats64        = wx_get_stats64,
 };
 
 static void ngbevf_set_num_queues(struct wx *wx)
@@ -176,6 +177,10 @@ static int ngbevf_probe(struct pci_dev *pdev,
 	wx = netdev_priv(netdev);
 	wx->netdev = netdev;
 	wx->pdev = pdev;
+	/* Record the role before the hardware is touched: pci_dev::is_virtfn
+	 * is not set for a VF that the guest enumerated itself.
+	 */
+	wx->is_vf = true;
 
 	wx->msg_enable = netif_msg_init(-1, NETIF_MSG_DRV |
 					NETIF_MSG_PROBE | NETIF_MSG_LINK);
diff --git a/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c b/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
index 984ccb52bd6de..0391c8232ef04 100644
--- a/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
+++ b/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
@@ -44,6 +44,7 @@ static const struct net_device_ops txgbevf_netdev_ops = {
 	.ndo_start_xmit         = wx_xmit_frame,
 	.ndo_validate_addr      = eth_validate_addr,
 	.ndo_set_mac_address    = wx_set_mac_vf,
+	.ndo_get_stats64        = wx_get_stats64,
 };
 
 static void txgbevf_set_num_queues(struct wx *wx)
@@ -233,6 +234,10 @@ static int txgbevf_probe(struct pci_dev *pdev,
 	wx = netdev_priv(netdev);
 	wx->netdev = netdev;
 	wx->pdev = pdev;
+	/* Record the role before the hardware is touched: pci_dev::is_virtfn
+	 * is not set for a VF that the guest enumerated itself.
+	 */
+	wx->is_vf = true;
 
 	wx->msg_enable = netif_msg_init(-1, NETIF_MSG_DRV |
 					NETIF_MSG_PROBE | NETIF_MSG_LINK);
-- 
2.30.1

