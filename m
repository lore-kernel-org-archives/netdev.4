Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204765;
	b=bkkP/CWGswsoUbYBgSUOBkm/mTEnYtoF2L2C9GHuOHDCsqCyrJ2Ofm0uwKbOvHYA7oHO
	 0ho0x+oXhICcsvQDCnlnMRouWwuo5nsjboycBDCIcK+G/J6+24FNyvunonTqALl5fzls8
	 qooSpUWcVdMyzit5WpLPrlD/dAanhDtDZE8JRobF92UdrCgKZfVMWqrq4eWpwA9Q+oP6l
	 51Q3JH4uL+wpm1F/lrm4Hbf3Gwk2uxo3hQfrTTpsWr34Bh2tsjbjM6D6sf9qr8rtfxpkh
	 S5o/praDR6h6nNsHGO2yRon0+xobyd4hlRfU7/I6YBtmrzFVEWa8jPZtEULxGZCh7Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204765;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=l4YrKzy70iNWcG7QLRzYfxJ7jM5229SuZWBcr9BCMlc=;
	b=oUtZR2h6qffr3TwllXnCtcnCWws7s/BkQSfbLKqCHaeY+WSFkkNUVRUcahGZQMgJ9Wd5
	 UOiTcUxyOyjNluKqjT55lPxoKmciUaQ0LFj0SQdMG7ZT3hXiDNUEQeD58vn9v8BqcpNET
	 HKgGR9oIvN2p9qFIMW69nUJeNhvzoSIf2VQddVBOU3eRzaqwQ2mczc7WctWP+Kq/vV7Mq
	 mJQcD8mMAamabmkYe1o2mFTmfrZMPJKVtxWXtllFeP2QhBFbFmghTwzKo4KkYJeRLS4Fk
	 f6bZC3N0fZBz/4DOvTFgVrt8CiUlNy9EHAgdKyXZE+38lbXTiKUSN5Gupk51wwZGspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BFB606A325
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BFB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: esmtpsz10t1796204695tb078fa28
X-QQ-Originating-IP: EBR/+us3UuTiF+rtdNsTvmxZrji6P0TtqnxYV8gXfQQ=
Received: from localhost.localdomain ( [122.235.196.55])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 17:44:53 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10520771046565021486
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
Subject: [PATCH net] net: libwx: determine the device role without pci_dev::is_virtfn
Date: Wed,  2 Dec 2026 17:44:51 +0800
Message-Id: <20261202094451.68743-1-mengyuanlou@net-swift.com>
X-Mailer: git-send-email 2.30.1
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
X-QQ-XMAILINFO: Nv1Zs1ssfOILSXAt902N5GW0g5TOFGpfcQLsfvZGWkGNsVnBMg8cPUEn
	N7WKD+hle1k8Qzks5wZImUscXDqpHK2fy02UPHmlm0ZV/NWAyNHIBk6L7Nv/OQ02MiEi09O
	SszDrRz5lG4ZjV7yAYPvfb2up/2Zr33wwWXySyoVoC13CK0BDUiORUEjD9xcsD/yJloMuJu
	n4s6iXffDEZ0Rt4ej/StWWo10oE0YYngL9p5uRMAyzvDX+qrm5JEVUW4cHhtZEaR/cs24iI
	5wOyiqkmvZvA6Amby6LG502ED0gy31+O52va+lRN15h51qiouxEFsw+O+1NJ/iD6DuVRrP1
	7zGvcuPuyzMR9pbgEFm92mY4jxiBGUoWwpnepWSP2KQSSiCtON3J8Mcp0NfUICncJs5Elo2
	24lNc8S3m+m+plIz+SksI2x5PLxcJA1cyb5gKyHKdnx7CQXWSnu8BL/FqBRu3inVfM2EVTx
	Qfzfc5udlnB5LMa0H+czB6Hff0SPsFkT3a+5D7AoFJkgeqzNVLpkn79Haw069lgmWKNfC47
	H8FCGo1/Ayzy7KZlbHYZ2TdQKkM31SnhkgkuecAAVWVB6CaVAfiKSKDd/KFoPApaG/cx1wO
	mr+2FsAMgqbcfPvEW0v7jlwAFcnF1UN7WUfQYrSlawQyuAZn/mS9+pKbms+UBawY7y9Xv+S
	d9J4TJvOyqAXVgn9FlZERFYf45GGyi1ZipQfR+ikkm5QSW5pg5fcFth71aqm2Yna16IQh66
	bV+bT8jOAZrC+X2kMNnimozulvB+bQv5OlHxQfQkqYK8ZXgM4nxDFKPW4pv1KLpFAXxt/GY
	W22dyJHiCy0hcaHuDfJem+ZfkL71uAVFIaHCQihvBqMcYp+l2Zaer45YdZ69wdpgdfxY5yF
	PG1UTCzKTG4Y1dWCdA6BDCiUI0PlF5xWmb5acQUzww6veEtAbenB+NyB1iuuZ0gqhlOR0BK
	3OP6d1gxjPxIb43XeRE6VGVlBqKKN2ZhJWPmVrC58ZNp2UmktATOSJdKYPcnqLfYfmErPzx
	9FrP3W9gvX7y+QdYNT/hDrqtLT+fRN7wk2OvjHDiD4wqanqK8Ir6RnueFy/5UQzKSA9hU21
	Qf3uFFTaFcx
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

libwx decides whether it drives a PF or a VF by checking
pci_dev::is_virtfn. Only pci_iov_scan_device() sets that flag, for a VF
that the local PCI core enumerated, so it stays clear when a VF is passed
through to a guest, which is how VFs are normally deployed. A VF that the
guest enumerated itself therefore takes the PF branch of every check in
libwx:

 - wx_sw_init() reads WX_CFG_PORT_ST, the PF-only register that commit
   694de316f607 ("net: libwx: fix VF illegal register access") records as
   hanging the system when a VF reads it, and can call
   wx_flash_read_dword() for a subsystem vendor that is not Wangxun.

 - wx_intr_enable() writes WX_PX_IMC(0/1) instead of WX_VXIMC.

 - wx_set_itr() and wx_set_coalesce() write WX_PX_ITR through
   wx_write_eitr() instead of using wx_write_eitr_vf().

 - wx_init_interrupt_scheme() runs the PF wx_set_num_queues() instead of
   the wx->set_num_queues callback.

 - wx_set_interrupt_capability() falls back to MSI or INTx instead of
   returning the MSI-X error.

The VF drivers are separate modules with their own device IDs, so the
role is known at probe time. Record it in a wx field that the VF drivers
set before the hardware is touched, and check that field everywhere
instead of pci_dev::is_virtfn.

Commit 694de316f607 ("net: libwx: fix VF illegal register access") fixed
only the WX_CFG_PORT_ST read and kept the same check for it, so the hang
it describes stays reachable from a guest VF.

The issue was pointed out by the Sashiko review of the net-next series
that adds VF statistics; the code change is confined to the role check.

Fixes: 4ee8afb44aee ("net: txgbevf: add sw init pci info and reset hardware")
Fixes: 694de316f607 ("net: libwx: fix VF illegal register access")
Signed-off-by: Mengyuan Lou <mengyuanlou@net-swift.com>
---
 drivers/net/ethernet/wangxun/libwx/wx_ethtool.c     | 2 +-
 drivers/net/ethernet/wangxun/libwx/wx_hw.c          | 6 +++---
 drivers/net/ethernet/wangxun/libwx/wx_lib.c         | 6 +++---
 drivers/net/ethernet/wangxun/libwx/wx_type.h        | 6 ++++++
 drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c   | 1 +
 drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c | 1 +
 6 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c b/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
index 940d2e59876c7..c6175a57ace4b 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_ethtool.c
@@ -489,7 +489,7 @@ int wx_set_coalesce(struct net_device *netdev,
 		else
 			/* rx only or mixed */
 			q_vector->itr = rx_itr_param;
-		if (wx->pdev->is_virtfn)
+		if (wx->is_vf)
 			wx_write_eitr_vf(q_vector);
 		else
 			wx_write_eitr(q_vector);
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_hw.c b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
index 111aadf792089..c7226babe5823 100644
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
@@ -2481,14 +2481,14 @@ int wx_sw_init(struct wx *wx)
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
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_lib.c b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
index dcbf5811046e9..9da06c24e984b 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_lib.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_lib.c
@@ -1757,7 +1757,7 @@ static void wx_set_itr(struct wx_q_vector *q_vector)
 		/* save the algorithm value here */
 		q_vector->itr = new_itr;
 
-		if (wx->pdev->is_virtfn)
+		if (wx->is_vf)
 			wx_write_eitr_vf(q_vector);
 		else
 			wx_write_eitr(q_vector);
@@ -2028,7 +2028,7 @@ static int wx_set_interrupt_capability(struct wx *wx)
 
 	/* We will try to get MSI-X interrupts first */
 	ret = wx_acquire_msix_vectors(wx);
-	if (ret == 0 || (ret == -ENOMEM) || pdev->is_virtfn)
+	if (ret == 0 || (ret == -ENOMEM) || wx->is_vf)
 		return ret;
 
 	/* Disable VMDq support */
@@ -2378,7 +2378,7 @@ int wx_init_interrupt_scheme(struct wx *wx)
 	int ret;
 
 	/* Number of supported queues */
-	if (wx->pdev->is_virtfn) {
+	if (wx->is_vf) {
 		if (wx->set_num_queues)
 			wx->set_num_queues(wx);
 	} else {
diff --git a/drivers/net/ethernet/wangxun/libwx/wx_type.h b/drivers/net/ethernet/wangxun/libwx/wx_type.h
index a7f3c48e9603c..6c9f7a21565eb 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_type.h
+++ b/drivers/net/ethernet/wangxun/libwx/wx_type.h
@@ -1303,6 +1303,12 @@ struct wx {
 	u8 __iomem *hw_addr;
 	u8 __iomem *b4_addr; /* vf only */
 	struct pci_dev *pdev;
+	/* Whether this instance drives a VF. The VF drivers set it before the
+	 * hardware is touched: pci_dev::is_virtfn is only set for the VFs the
+	 * host's SR-IOV implementation enumerates, so it stays clear for a VF
+	 * probed inside a guest.
+	 */
+	bool is_vf;
 	struct net_device *netdev;
 	struct wx_bus_info bus;
 	struct wx_mbx_info mbx;
diff --git a/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c b/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
index d79cf8d8484f9..c21fe51a21e73 100644
--- a/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
+++ b/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
@@ -176,6 +176,7 @@ static int ngbevf_probe(struct pci_dev *pdev,
 	wx = netdev_priv(netdev);
 	wx->netdev = netdev;
 	wx->pdev = pdev;
+	wx->is_vf = true;
 
 	wx->msg_enable = netif_msg_init(-1, NETIF_MSG_DRV |
 					NETIF_MSG_PROBE | NETIF_MSG_LINK);
diff --git a/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c b/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
index 8b16b900820aa..3118a00b57165 100644
--- a/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
+++ b/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
@@ -233,6 +233,7 @@ static int txgbevf_probe(struct pci_dev *pdev,
 	wx = netdev_priv(netdev);
 	wx->netdev = netdev;
 	wx->pdev = pdev;
+	wx->is_vf = true;
 
 	wx->msg_enable = netif_msg_init(-1, NETIF_MSG_DRV |
 					NETIF_MSG_PROBE | NETIF_MSG_LINK);
-- 
2.30.1

