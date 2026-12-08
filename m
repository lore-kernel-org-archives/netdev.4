Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731532;
	b=WL45/2gKHgRBDEYXZfhA7kV02oeSz3MgRjKYwcDNKEN91cqxhTK2+mh7SyugEmp/ogMI
	 kbrqeQUvZAHuZQoV5bUs7CfKVb3/MFl48SNaplqBn7NQIO5XL0i4ViyQq7j7iiqXa60LK
	 tz239VDd/Ztw8yP0yM9Cu5EyKYkdWYN3I5swSngK2YSoifSQNhD7w90XCTiHOpGX+tpqR
	 gOhKgIa2YtSTAohhO2pCLGKWnrSGmN8oU144/r+3Mw8xgreYY7hp56Tr5mqwI0yi2nqj2
	 EDdnFs/q9R6WExfgCatQ5BjC9AvEuYNMBKsW9uy92i8j0dVnWiih3Ct3Codde9246cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731532;
	h=DMARC-Filter:DKIM-Signature:Message-Id:In-Reply-To:X-Original-From:
	 X-Mailer:To:From:X-Lms-Return-Path:References:
	 Content-Transfer-Encoding:Cc:Date:Content-Type:Received:Subject:
	 Mime-Version;
	bh=cm4CDCwthIS9Ys3/aVDNRO8C9HsAJN9lBp9YPVdMBtI=;
	b=RrmnUTLc6fK6bsBW2JBWUpT1gDTcoLE4+X0rMPFXbsh1w94fDoZreYeR97AIM/Aei5PY
	 SIByNImINE/ZP3VN2dbqH+RHEOtgQr1C32e4HqXvbMtOec/1L22luuL8HnB020yjcyAKy
	 m+MGLBFI5M//LCbkdPEom4CMI1R1wwb5pXaGc5yaXPMK3tJsmy970RopemYQyoGavzWo+
	 FrdYKvuVaDVSDgU+k5+U8qORlBVC5YciosnURGxqQmS9MSHJE9eMO8EwqAAQ7gybS02Yu
	 3bvXYO+LMEm+X09tPDd3HLgMw9YiV3h8ZoAOzDSNkenMJYCrPyu0CV28lj+Y4OSfe/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b="FJuGe2O/";
	arc=none smtp.remote-ip=209.127.231.43
Received: from va-2-43.ptr.blmpb.com (va-2-43.ptr.blmpb.com [209.127.231.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E1E606A33A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E1E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=FJuGe2O/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796731527; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=cm4CDCwthIS9Ys3/aVDNRO8C9HsAJN9lBp9YPVdMBtI=;
 b=FJuGe2O/IoRqypyugYtWiGZm1VjaedaLswoFdDYYXnNFyR16C6UrYpQqOFwf8pbrovgZxE
 7kUsXs59hQz+48ylznf3MdNZ87Ez63PIkZFKTcgajvmYPIaBKiC2JWsA/mXlY92tPIBs2u
 lSguEv/RVGJE71/yAcqzrce09ZDHnvYm1h0zWdQfPkNw/qUOKHYGT2RP8+QkxZc3GPRg6i
 OcRXSaBh8y8Z4hson1jFuI2s9cdvwyNgdJ5xcteRxryeg19NroAmQEhCfjXsKEsfKq7O3p
 gcQWM7R0awn7IGOihD0qa3WIcoVUTkntm4HGUI872CtTPhbFEAtmj4LTpl+UoQ==
Message-Id: <20261208120520.692010-11-tianx@yunsilicon.com>
In-Reply-To: <20261208120454.692010-1-tianx@yunsilicon.com>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
X-Mailer: git-send-email 2.25.1
To: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>
From: "Xin Tian" <tianx@yunsilicon.com>
X-Lms-Return-Path: <lba+26b17f285+4791c3+vger.kernel.org+tianx@yunsilicon.com>
References: <20261208120454.692010-1-tianx@yunsilicon.com>
Content-Transfer-Encoding: 7bit
Cc: <weihg@yunsilicon.com>, <netdev@vger.kernel.org>, 
	<kerneljasonxing@gmail.com>
Date: Tue, 08 Dec 2026 20:05:22 +0800
Content-Type: text/plain; charset=UTF-8
Received: from DESKTOP-TGBQGEC.localdomain ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 08 Dec 2026 20:05:22 +0800
Subject: [PATCH v3 10/11] net/xsc: add the transmit path
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

Send frames: map the skb, post it to the send queue, ring the doorbell,
and account the queue through BQL. With no offloads in this series every
frame takes the same simple path. TX completions are reaped by a later
patch.

Signed-off-by: Xin Tian <tianx@yunsilicon.com>
---
 .../ethernet/yunsilicon/xsc/common/xsc_core.h |   4 +
 .../net/ethernet/yunsilicon/xsc/net/Makefile  |   2 +-
 .../net/ethernet/yunsilicon/xsc/net/main.c    |  11 +-
 .../ethernet/yunsilicon/xsc/net/xsc_eth_tx.c  | 101 ++++++++++++++++++
 .../yunsilicon/xsc/net/xsc_eth_txrx.c         |  74 +++++++++++++
 .../yunsilicon/xsc/net/xsc_eth_txrx.h         |  27 +++++
 6 files changed, 210 insertions(+), 9 deletions(-)
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.h

diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
index 1001687db..3a42ddab4 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
+++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
@@ -113,6 +113,10 @@ struct xsc_wqe_data_seg {
 	__le64		va;
 };
 
+#define XSC_WQE_CTRL_SEG_DATA0_MSG_OPCODE_MASK		GENMASK(7, 0)
+#define XSC_WQE_CTRL_SEG_DATA0_DS_DATA_NUM_MASK		GENMASK(15, 11)
+#define XSC_WQE_CTRL_SEG_DATA0_WQE_ID_MASK		GENMASK(31, 16)
+#define XSC_WQE_CTRL_SEG_DATA3_CE			BIT(1)
 #define XSC_WQE_DATA_SEG_DATA0_SEG_LEN_MASK	GENMASK(31, 1)
 
 /* cqe */
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/Makefile b/drivers/net/ethernet/yunsilicon/xsc/net/Makefile
index 0e6249cec..ffb819884 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/net/Makefile
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/Makefile
@@ -6,4 +6,4 @@ ccflags-y += -I$(srctree)/drivers/net/ethernet/yunsilicon/xsc
 
 obj-$(CONFIG_YUNSILICON_XSC_ETH) += xsc_eth.o
 
-xsc_eth-y := main.o xsc_eth_wq.o
+xsc_eth-y := main.o xsc_eth_wq.o xsc_eth_txrx.o xsc_eth_tx.o
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/main.c b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
index 172fd8cbc..34f09b858 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/net/main.c
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
@@ -12,6 +12,7 @@
 #include "common/xsc_cmd.h"
 #include "xsc_eth_common.h"
 #include "xsc_eth.h"
+#include "xsc_eth_txrx.h"
 
 static void xsc_eth_build_nic_params(struct xsc_adapter *adapter)
 {
@@ -421,6 +422,7 @@ static void xsc_eth_close_qp_sq(struct xsc_channel *c, struct xsc_sq *psq)
 		return;
 	}
 
+	xsc_free_tx_wqe(c->adapter->dev, psq);
 	xsc_free_qp_sq(psq);
 }
 
@@ -995,17 +997,10 @@ static int xsc_eth_set_hw_mtu(struct xsc_core_device *xdev,
 	return 0;
 }
 
-static netdev_tx_t xsc_eth_xmit_stub(struct sk_buff *skb,
-				     struct net_device *netdev)
-{
-	dev_kfree_skb(skb);
-	return NETDEV_TX_OK;
-}
-
 static const struct net_device_ops xsc_netdev_ops = {
 	.ndo_open		= xsc_eth_open,
 	.ndo_stop		= xsc_eth_close,
-	.ndo_start_xmit		= xsc_eth_xmit_stub,
+	.ndo_start_xmit		= xsc_eth_xmit,
 };
 
 static void xsc_eth_build_nic_netdev(struct xsc_adapter *adapter)
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c
new file mode 100644
index 000000000..deb5fef96
--- /dev/null
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_tx.c
@@ -0,0 +1,101 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
+ * All rights reserved.
+ */
+
+#include "xsc_eth.h"
+#include "xsc_eth_txrx.h"
+
+#define XSC_OPCODE_RAW			7
+
+netdev_tx_t xsc_eth_xmit(struct sk_buff *skb, struct net_device *netdev)
+{
+	struct xsc_adapter *adapter = netdev_priv(netdev);
+	struct xsc_core_device *xdev = adapter->xdev;
+	struct xsc_send_wqe_ctrl_seg *cseg;
+	struct xsc_tx_wqe_info *wi;
+	struct xsc_sq *sq = &adapter->channel.qp.sq;
+	struct xsc_tx_wqe *wqe;
+	u32 ds_num_log = ilog2(xdev->caps.send_ds_num);
+	dma_addr_t dma_addr;
+	u16 pi, pc;
+
+	if (!READ_ONCE(adapter->opened))
+		return NETDEV_TX_BUSY;
+
+	if (unlikely(skb_is_nonlinear(skb) || skb->len == 0 ||
+		     skb->len > sq->hw_mtu))
+		goto err_drop;
+
+	if (unlikely(netif_txq_maybe_stop(sq->txq, xsc_sq_free_desc(sq),
+					  sq->stop_room, sq->stop_room) == 0))
+		return NETDEV_TX_BUSY;
+
+	pc = READ_ONCE(sq->pc);
+	pi = xsc_wq_cyc_ctr2ix(&sq->wq, pc);
+	wqe = xsc_wq_cyc_get_wqe(&sq->wq, pi);
+	memset(wqe, 0, xdev->caps.send_ds_num * XSC_SEND_WQE_DS);
+
+	dma_addr = dma_map_single(sq->channel->adapter->dev, skb->data,
+				  skb->len, DMA_TO_DEVICE);
+	if (unlikely(dma_mapping_error(sq->channel->adapter->dev, dma_addr)))
+		goto err_drop;
+
+	wi = &sq->wqe_info[pi];
+	wi->skb = skb;
+	wi->dma_addr = dma_addr;
+
+	cseg = &wqe->ctrl;
+	cseg->data0 = cpu_to_le32(FIELD_PREP(XSC_WQE_CTRL_SEG_DATA0_MSG_OPCODE_MASK,
+					     XSC_OPCODE_RAW) |
+				  FIELD_PREP(XSC_WQE_CTRL_SEG_DATA0_DS_DATA_NUM_MASK,
+					     1) |
+				  FIELD_PREP(XSC_WQE_CTRL_SEG_DATA0_WQE_ID_MASK,
+					     pc << ds_num_log));
+	cseg->msg_len = cpu_to_le32(skb->len);
+	cseg->data3 = cpu_to_le32(XSC_WQE_CTRL_SEG_DATA3_CE);
+	wqe->data[0].data0 =
+		cpu_to_le32(FIELD_PREP(XSC_WQE_DATA_SEG_DATA0_SEG_LEN_MASK,
+				       skb->len));
+	wqe->data[0].mkey = cpu_to_le32(XSC_INVALID_LKEY);
+	wqe->data[0].va = cpu_to_le64(dma_addr);
+
+	WRITE_ONCE(sq->pc, pc + 1);
+
+	netif_txq_maybe_stop(sq->txq, xsc_sq_free_desc(sq),
+			     sq->stop_room, sq->stop_room);
+
+	if (__netdev_tx_sent_queue(sq->txq, skb->len, netdev_xmit_more()))
+		xsc_update_tx_db(xdev, sq->sqn, READ_ONCE(sq->pc) << ds_num_log);
+
+	return NETDEV_TX_OK;
+
+err_drop:
+	dev_kfree_skb_any(skb);
+	if (!netdev_xmit_more() || netif_xmit_stopped(sq->txq))
+		xsc_update_tx_db(xdev, sq->sqn, READ_ONCE(sq->pc) << ds_num_log);
+	return NETDEV_TX_OK;
+}
+
+void xsc_free_tx_wqe(struct device *dev, struct xsc_sq *sq)
+{
+	u32 nbytes = 0;
+	int npkts = 0;
+
+	for (; sq->cc != sq->pc; sq->cc++) {
+		struct xsc_tx_wqe_info *wi =
+			&sq->wqe_info[xsc_wq_cyc_ctr2ix(&sq->wq, sq->cc)];
+
+		if (!wi->skb)
+			continue;
+
+		dma_unmap_single(dev, wi->dma_addr, wi->skb->len,
+				 DMA_TO_DEVICE);
+		nbytes += wi->skb->len;
+		npkts++;
+		dev_kfree_skb_any(wi->skb);
+	}
+
+	if (npkts)
+		netdev_tx_completed_queue(sq->txq, npkts, nbytes);
+}
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c
new file mode 100644
index 000000000..4c34211f9
--- /dev/null
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c
@@ -0,0 +1,74 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
+ * All rights reserved.
+ */
+
+#include "xsc_eth.h"
+#include "xsc_eth_txrx.h"
+
+struct xsc_cqe *xsc_cqwq_get_cqe(struct xsc_cqwq *wq)
+{
+	struct xsc_cqe *cqe = xsc_frag_buf_get_wqe(&wq->fbc,
+						   xsc_cqwq_get_ci(wq));
+
+	if (!!(le32_to_cpu(cqe->data1) & XSC_CQE_DATA1_OWNER) !=
+	    (xsc_cqwq_get_wrap_cnt(wq) & 1))
+		return NULL;
+
+	return cqe;
+}
+
+int xsc_poll_tx_cq(struct xsc_cq *cq, int budget)
+{
+	struct xsc_cqe *cqe;
+	struct device *dev;
+	struct xsc_sq *sq;
+	u16 sqcc;
+	u32 nbytes = 0;
+	int i = 0;
+
+	sq = container_of(cq, struct xsc_sq, cq);
+	if (!test_bit(XSC_ETH_SQ_STATE_ENABLED, &sq->state))
+		return 0;
+
+	dev = sq->channel->adapter->dev;
+	sqcc = sq->cc;
+
+	while (i < budget) {
+		struct xsc_tx_wqe_info *wi;
+		struct sk_buff *skb;
+
+		cqe = xsc_cqwq_get_cqe(&cq->wq);
+		if (!cqe)
+			break;
+		/* ensure cqe content is read after cqe ownership bit */
+		dma_rmb();
+
+		xsc_cqwq_pop(&cq->wq);
+		wi = &sq->wqe_info[xsc_wq_cyc_ctr2ix(&sq->wq, sqcc)];
+
+		skb = wi->skb;
+		wi->skb = NULL;
+		if (skb) {
+			dma_unmap_single(dev, wi->dma_addr, skb->len,
+					 DMA_TO_DEVICE);
+			nbytes += skb->len;
+			napi_consume_skb(skb, budget);
+		}
+
+		sqcc++;
+		i++;
+	}
+
+	if (!i)
+		return 0;
+
+	xsc_update_cq_ci(cq->xdev, cq->xcq.cqn, cq->wq.cc);
+
+	WRITE_ONCE(sq->cc, sqcc);
+
+	netif_txq_completed_wake(sq->txq, i, nbytes,
+				 xsc_sq_free_desc(sq), sq->stop_room);
+
+	return i == budget;
+}
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.h b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.h
new file mode 100644
index 000000000..80e6f9693
--- /dev/null
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
+ * All rights reserved.
+ */
+
+#ifndef __XSC_ETH_TXRX_H
+#define __XSC_ETH_TXRX_H
+
+#include <linux/dma-mapping.h>
+#include <linux/netdevice.h>
+#include <net/netdev_queues.h>
+#include <linux/skbuff.h>
+
+#include "xsc_eth.h"
+
+int xsc_poll_tx_cq(struct xsc_cq *cq, int budget);
+void xsc_free_tx_wqe(struct device *dev, struct xsc_sq *sq);
+netdev_tx_t xsc_eth_xmit(struct sk_buff *skb, struct net_device *netdev);
+
+struct xsc_cqe *xsc_cqwq_get_cqe(struct xsc_cqwq *wq);
+
+static inline u16 xsc_sq_free_desc(struct xsc_sq *sq)
+{
+	return sq->wq.sz - (u16)(READ_ONCE(sq->pc) - READ_ONCE(sq->cc));
+}
+
+#endif /* __XSC_ETH_TXRX_H */
-- 
2.43.0
