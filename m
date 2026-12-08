Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731536;
	b=AzTU8/CdCH0yIfiwNTdnZ0Rd8BNvpwXX7W8bb95+iZId7gpf44j0lZviVL4bPVXsRMr2
	 Is6hqeiktoeRRPTuj5Hg/OO0+hGlNnVtlXhNJpxG6X2KX/hCBAPHBF3DZ7+Ldx/kr/Drn
	 M+2xM9AemyoIZas6+2KGeQaYWqyPPJZVVsh0x0TNJ+UEOWpQCb7beESpWoYlNqEx5Oe+x
	 xAyg21+Zw2L7Ut4A4lyai9lRylrvJPioBjnzX4nkUWLRRYpY2dJWbTjwnmBMyyzsQlP09
	 zBg7Rc8T4iE2cJnH1e5rVwT6m1u1srr3FM2XRwyx5qw3Rnr7NalhnxMzO3SFzOYIwpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731536;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:In-Reply-To:Content-Type:To:Cc:
	 From:Date:Message-Id:Mime-Version:References:X-Lms-Return-Path:
	 Subject:X-Original-From:Received:Content-Transfer-Encoding;
	bh=Y/8SJfMep/sHcUevep0bFtfEr5SRultd0p7IBA5qpEQ=;
	b=fP4gkkmEDPQhZvSIsorAUVOL7nOQkiHdXRm8gLfgZer2drDLMfROuxHaHvE31EjsLDdP
	 qcEkN6t2DdYblgpO78uZPUu0EN29KkqlG8adpSYJ/OBXFEFTJV+R2v5h+lGhiWsf1Kcgg
	 tAZDVu7yQNIz84MI63YaaCSJu171P14r67YIjP+Rw6FOV5DoxM0+Y0/af74O9Cs3IZh4b
	 53O/KU7lHWartHc2bOYt5JmFfDKbDTRTfjMBADD+uDVVxtgUNYivKTCrsIce12NKnusb2
	 IJjhG4W96VPU9+bIur4BKLvYcP4xYlzKqbf7aWa1ysWXW+0Jgeq9iSDYjNlvo86EOxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=KE7l8wAq;
	arc=none smtp.remote-ip=209.127.231.48
Received: from va-2-48.ptr.blmpb.com (va-2-48.ptr.blmpb.com [209.127.231.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D51606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=KE7l8wAq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796731530; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Y/8SJfMep/sHcUevep0bFtfEr5SRultd0p7IBA5qpEQ=;
 b=KE7l8wAqtERRIAlbfn/PpNR/D9abuHEejCqHsFre4ZcQfeE5Dh5wH1ukLRSnxGU2e4Bk2V
 PJsAaGcsMiB7ATr9wAvcOOeMwfVoC7sNqWQcgZqUsMf4F74dUWwn4DE2NVN+XtTrdZRVUV
 Sq+ml9mHyCd1wNnCq7xBDnEp2qLIVujgQT9xfNX1RBZDgyc6IquGxMDVdyWn8q7Y2lcV64
 QRDsyfknkzzZUlvCOFLeJ3UvXsYaCqFavfOz7aiScOqycQOEn/2jz4sxr6SIiX86lGnMoO
 LbCXJAkK7DL8cnDChACPSxGCXiQ3n/jxErmXSrLKQ/T1SEYqP3MfyoC4ELCeJQ==
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261208120454.692010-1-tianx@yunsilicon.com>
Content-Type: text/plain; charset=UTF-8
To: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>
Cc: <weihg@yunsilicon.com>, <netdev@vger.kernel.org>, 
	<kerneljasonxing@gmail.com>
From: "Xin Tian" <tianx@yunsilicon.com>
Date: Tue, 08 Dec 2026 20:05:28 +0800
Message-Id: <20261208120526.692010-12-tianx@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208120454.692010-1-tianx@yunsilicon.com>
X-Lms-Return-Path: <lba+26b17f288+b47e56+vger.kernel.org+tianx@yunsilicon.com>
Subject: [PATCH v3 11/11] net/xsc: add the receive path
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Received: from DESKTOP-TGBQGEC.localdomain ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 08 Dec 2026 20:05:28 +0800
Content-Transfer-Encoding: 7bit

Receive frames on a page pool, and drive both TX and RX completions from
a single NAPI poll.

Signed-off-by: Xin Tian <tianx@yunsilicon.com>
---
 .../ethernet/yunsilicon/xsc/common/xsc_core.h |   4 +
 .../net/ethernet/yunsilicon/xsc/net/Makefile  |   2 +-
 .../net/ethernet/yunsilicon/xsc/net/main.c    |  30 +++
 .../yunsilicon/xsc/net/xsc_eth_common.h       |   1 +
 .../ethernet/yunsilicon/xsc/net/xsc_eth_rx.c  | 212 ++++++++++++++++++
 .../yunsilicon/xsc/net/xsc_eth_txrx.c         |  25 +++
 .../yunsilicon/xsc/net/xsc_eth_txrx.h         |   9 +
 .../ethernet/yunsilicon/xsc/net/xsc_queue.h   |   2 +-
 8 files changed, 283 insertions(+), 2 deletions(-)
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_rx.c

diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
index 3a42ddab4..4cede26a2 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
+++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
@@ -132,6 +132,10 @@ struct xsc_cqe {
 	__le32		data1;
 };
 
+#define XSC_CQE_DATA0_MSG_OPCD_MASK		GENMASK(7, 0)
+#define XSC_CQE_DATA0_ERR_CODE_MASK		GENMASK(6, 0)
+#define XSC_CQE_DATA0_IS_ERR			BIT(7)
+#define XSC_CQE_DATA0_QP_ID_MASK		GENMASK(22, 8)
 #define XSC_CQE_DATA1_OWNER			BIT(31)
 
 /* eq */
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/Makefile b/drivers/net/ethernet/yunsilicon/xsc/net/Makefile
index ffb819884..ce2fffd48 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/net/Makefile
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/Makefile
@@ -6,4 +6,4 @@ ccflags-y += -I$(srctree)/drivers/net/ethernet/yunsilicon/xsc
 
 obj-$(CONFIG_YUNSILICON_XSC_ETH) += xsc_eth.o
 
-xsc_eth-y := main.o xsc_eth_wq.o xsc_eth_txrx.o xsc_eth_tx.o
+xsc_eth-y := main.o xsc_eth_wq.o xsc_eth_txrx.o xsc_eth_tx.o xsc_eth_rx.o
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/main.c b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
index 34f09b858..10202b5e5 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/net/main.c
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
@@ -114,6 +114,13 @@ static void xsc_eth_cq_error_event(struct xsc_core_cq *xcq,
 		   "Eth catch CQ ERROR: %x, cqn: %d\n", event, xcq->cqn);
 }
 
+static void xsc_eth_comp(struct xsc_core_cq *xcq)
+{
+	struct xsc_cq *cq = container_of(xcq, struct xsc_cq, xcq);
+
+	napi_schedule(cq->napi);
+}
+
 static int xsc_eth_alloc_cq(struct xsc_channel *c, struct xsc_cq *pcq,
 			    struct xsc_cq_param *pcq_param)
 {
@@ -133,6 +140,7 @@ static int xsc_eth_alloc_cq(struct xsc_channel *c, struct xsc_cq *pcq,
 	if (ret)
 		return ret;
 
+	core_cq->comp = xsc_eth_comp;
 	core_cq->event = xsc_eth_cq_error_event;
 	core_cq->vector = 0;
 
@@ -212,6 +220,7 @@ static int xsc_eth_open_cq(struct xsc_channel *c,
 
 	xsc_arm_cq(pcq->xdev, pcq->xcq.cqn, pcq->wq.cc, 0);
 
+	pcq->napi = &c->napi;
 	pcq->channel = c;
 
 	return 0;
@@ -466,6 +475,8 @@ static int xsc_eth_open_channel(struct xsc_adapter *adapter,
 	if (ret)
 		goto err_close_sq_cq;
 
+	netif_napi_add(adapter->netdev, &c->napi, xsc_eth_napi_poll);
+
 	netdev_dbg(adapter->netdev, "open channel ok\n");
 	return 0;
 
@@ -483,6 +494,8 @@ static int xsc_eth_modify_qps_channel(struct xsc_adapter *adapter,
 {
 	int ret;
 
+	xsc_eth_post_rx_wqes(&c->qp.rq);
+
 	ret = xsc_core_eth_modify_qp_status(adapter->xdev, c->qp.rq.rqn,
 					    XSC_CMD_OP_RTR2RTS_QP);
 	if (ret)
@@ -633,6 +646,8 @@ static int xsc_eth_open_qp_rq(struct xsc_channel *c,
 static void xsc_eth_close_qp_rq(struct xsc_channel *c, struct xsc_rq *prq)
 {
 	struct xsc_core_device *xdev = c->adapter->xdev;
+	u32 wq_sz = xsc_wq_cyc_get_size(&prq->wqe.wq);
+	u32 i;
 
 	xsc_core_destroy_resource_common(xdev, &prq->cqp);
 
@@ -646,11 +661,17 @@ static void xsc_eth_close_qp_rq(struct xsc_channel *c, struct xsc_rq *prq)
 		return;
 	}
 
+	/* return the pages still posted to hardware before the pool dies */
+	for (i = 0; i < wq_sz; i++)
+		xsc_eth_dealloc_rx_wqe(prq, i);
+
 	xsc_eth_free_qp_rq(prq);
 }
 
 static void xsc_eth_close_channel(struct xsc_channel *c, bool free_rq)
 {
+	netif_napi_del(&c->napi);
+
 	if (free_rq)
 		xsc_eth_close_qp_rq(c, &c->qp.rq);
 	xsc_eth_close_cq(c, &c->qp.rq.cq);
@@ -665,6 +686,7 @@ static int xsc_eth_open_channels(struct xsc_adapter *adapter)
 {
 	struct xsc_channel_param *chl_param;
 	bool free_rq = false;
+	bool napi_enabled = false;
 	int ret = 0;
 
 	chl_param = kvzalloc_obj(*chl_param, GFP_KERNEL);
@@ -687,10 +709,15 @@ static int xsc_eth_open_channels(struct xsc_adapter *adapter)
 	if (ret)
 		goto err_close_channel;
 
+	napi_enable(&adapter->channel.napi);
+	napi_enabled = true;
+
 	kvfree(chl_param);
 	return 0;
 
 err_close_channel:
+	if (napi_enabled)
+		napi_disable(&adapter->channel.napi);
 	xsc_eth_close_channel(&adapter->channel, free_rq);
 err_free_param:
 	kvfree(chl_param);
@@ -723,6 +750,9 @@ static void xsc_eth_deactivate_channel(struct xsc_channel *c)
 	clear_bit(XSC_ETH_SQ_STATE_ENABLED, &c->qp.sq.state);
 
 	synchronize_net();
+
+	/* last doorbell out */
+	napi_disable(&c->napi);
 }
 
 static int xsc_eth_sw_init(struct xsc_adapter *adapter)
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_common.h b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_common.h
index dfbeb422f..e3bf97610 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_common.h
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_common.h
@@ -102,6 +102,7 @@ struct xsc_eth_params {
 struct xsc_channel {
 	/* data path */
 	struct xsc_eth_qp	qp;
+	struct napi_struct	napi;
 
 	/* relationship */
 	struct xsc_adapter	*adapter;
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_rx.c b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_rx.c
new file mode 100644
index 000000000..bc517df62
--- /dev/null
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_rx.c
@@ -0,0 +1,212 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
+ * All rights reserved.
+ */
+
+#include "xsc_eth.h"
+#include "xsc_eth_txrx.h"
+
+static void xsc_rq_notify_hw(struct xsc_rq *rq)
+{
+	struct xsc_core_device *xdev = rq->cq.xdev;
+
+	/* reverse wqe index to ds index */
+	xsc_update_rx_db(xdev, rq->rqn,
+			 rq->wqe.wq.wqe_ctr << ilog2(xdev->caps.recv_ds_num));
+}
+
+static struct sk_buff *xsc_skb_from_cqe(struct xsc_rq *rq,
+					struct xsc_dma_info *di,
+					u32 cqe_bcnt)
+{
+	struct sk_buff *skb;
+	void *va;
+
+	va = page_address(di->page);
+
+	dma_sync_single_range_for_cpu(rq->cq.xdev->device, di->addr,
+				      0, cqe_bcnt, DMA_FROM_DEVICE);
+	net_prefetch(va);
+
+	skb = napi_build_skb(va, PAGE_SIZE);
+	if (unlikely(!skb))
+		return NULL;
+
+	skb_put(skb, cqe_bcnt);
+	skb_mark_for_recycle(skb);
+
+	return skb;
+}
+
+static void xsc_dump_error_rqcqe(struct xsc_rq *rq, struct xsc_cqe *cqe)
+{
+	struct xsc_channel *c = rq->cq.channel;
+	u32 data0 = le32_to_cpu(cqe->data0);
+
+	net_err_ratelimited("Error cqe on dev=%s, cqn=0x%x, ci=0x%x, rqn=0x%x, qpid=0x%lx, err_code=0x%lx\n",
+			    c->netdev->name, rq->cq.xcq.cqn,
+			    xsc_cqwq_get_ci(&rq->cq.wq), rq->rqn,
+			    FIELD_GET(XSC_CQE_DATA0_QP_ID_MASK, data0),
+			    FIELD_GET(XSC_CQE_DATA0_ERR_CODE_MASK, data0));
+}
+
+void xsc_eth_handle_rx_cqe(struct xsc_rq *rq, struct xsc_cqe *cqe)
+{
+	struct xsc_wq_cyc *wq = &rq->wqe.wq;
+	struct xsc_dma_info *di;
+	struct sk_buff *skb;
+	u32 cqe_bcnt;
+	u16 ci;
+
+	ci = xsc_wq_cyc_ctr2ix(wq, rq->cq.wq.cc);
+	di = &rq->wqe.di[ci];
+
+	if (unlikely(le32_to_cpu(cqe->data0) & XSC_CQE_DATA0_IS_ERR)) {
+		xsc_dump_error_rqcqe(rq, cqe);
+		page_pool_recycle_direct(rq->page_pool, di->page);
+		di->page = NULL;
+		xsc_wq_cyc_pop(wq);
+		return;
+	}
+
+	cqe_bcnt = le32_to_cpu(cqe->msg_len);
+	skb = (cqe_bcnt >= ETH_HLEN && cqe_bcnt <= rq->frag_size) ?
+	      xsc_skb_from_cqe(rq, di, cqe_bcnt) : NULL;
+
+	if (skb) {
+		skb_record_rx_queue(skb, 0);
+		skb->protocol = eth_type_trans(skb, rq->cq.channel->netdev);
+
+		napi_gro_receive(rq->cq.napi, skb);
+	} else {
+		/* when the skb took the page, it recycles it via pp_recycle */
+		page_pool_recycle_direct(rq->page_pool, di->page);
+	}
+	di->page = NULL;
+
+	xsc_wq_cyc_pop(wq);
+}
+
+int xsc_poll_rx_cq(struct xsc_cq *cq, int budget)
+{
+	struct xsc_rq *rq = container_of(cq, struct xsc_rq, cq);
+	struct xsc_cqe *cqe;
+	int work_done = 0;
+
+	if (!test_bit(XSC_ETH_RQ_STATE_ENABLED, &rq->state))
+		return 0;
+
+	while (work_done < budget) {
+		cqe = xsc_cqwq_get_cqe(&cq->wq);
+		if (!cqe)
+			break;
+		/* ensure cqe content is read after cqe ownership bit */
+		dma_rmb();
+
+		xsc_eth_handle_rx_cqe(rq, cqe);
+		++work_done;
+
+		xsc_cqwq_pop(&cq->wq);
+	}
+
+	if (work_done)
+		xsc_cq_notify_hw(cq);
+
+	return work_done;
+}
+
+void xsc_eth_dealloc_rx_wqe(struct xsc_rq *rq, u16 ix)
+{
+	struct xsc_dma_info *di = &rq->wqe.di[ix];
+
+	if (!di->page)
+		return;
+
+	page_pool_recycle_direct(rq->page_pool, di->page);
+	di->page = NULL;
+}
+
+static int xsc_alloc_rx_wqes(struct xsc_rq *rq, u16 head, int bulk)
+{
+	struct xsc_wq_cyc *wq = &rq->wqe.wq;
+	struct xsc_dma_info *di;
+	struct xsc_eth_rx_wqe_cyc *wqe;
+	int i;
+
+	for (i = 0; i < bulk; i++) {
+		u16 ix = xsc_wq_cyc_ctr2ix(wq, head + i);
+
+		di = &rq->wqe.di[ix];
+		di->page = page_pool_dev_alloc_pages(rq->page_pool);
+		if (unlikely(!di->page)) {
+			while (--i >= 0)
+				xsc_eth_dealloc_rx_wqe(rq,
+						       xsc_wq_cyc_ctr2ix(wq, head + i));
+			return -ENOMEM;
+		}
+		di->addr = page_pool_get_dma_addr(di->page);
+
+		wqe = xsc_wq_cyc_get_wqe(wq, ix);
+		wqe->data[0].va = cpu_to_le64(di->addr);
+	}
+
+	return 0;
+}
+
+bool xsc_eth_post_rx_wqes(struct xsc_rq *rq)
+{
+	struct xsc_wq_cyc *wq = &rq->wqe.wq;
+	bool failed = false;
+	int alloc;
+	u16 head;
+
+	if (xsc_wq_cyc_missing(wq) < rq->wqe.wqe_bulk)
+		return false;
+
+	do {
+		head = xsc_wq_cyc_get_head(wq);
+		alloc = min_t(int, rq->wqe.wqe_bulk, xsc_wq_cyc_missing(wq));
+
+		if (xsc_alloc_rx_wqes(rq, head, alloc)) {
+			failed = true;
+			break;
+		}
+
+		xsc_wq_cyc_push_n(wq, alloc);
+	} while (xsc_wq_cyc_missing(wq) >= rq->wqe.wqe_bulk);
+
+	dma_wmb();
+
+	/* ensure wqes are visible to device before updating doorbell record */
+	xsc_rq_notify_hw(rq);
+
+	return failed;
+}
+
+int xsc_eth_napi_poll(struct napi_struct *napi, int budget)
+{
+	struct xsc_channel *c = container_of(napi, struct xsc_channel, napi);
+	struct xsc_rq *rq = &c->qp.rq;
+	int tx_budget = c->adapter->nic_param.sq_size >> 2;
+	bool busy;
+	int work_done;
+
+	busy = xsc_poll_tx_cq(&c->qp.sq.cq, tx_budget);
+
+	work_done = xsc_poll_rx_cq(&rq->cq, budget);
+	busy |= work_done == budget;
+
+	if (budget && xsc_eth_post_rx_wqes(rq))
+		busy = true;
+
+	if (busy)
+		return budget;
+
+	if (unlikely(!napi_complete_done(napi, work_done)))
+		return work_done;
+
+	xsc_cq_notify_hw_rearm(&c->qp.sq.cq);
+	xsc_cq_notify_hw_rearm(&rq->cq);
+
+	return work_done;
+}
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c
index 4c34211f9..0c1fcef74 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.c
@@ -18,6 +18,28 @@ struct xsc_cqe *xsc_cqwq_get_cqe(struct xsc_cqwq *wq)
 	return cqe;
 }
 
+void xsc_cq_notify_hw_rearm(struct xsc_cq *cq)
+{
+	xsc_arm_cq(cq->xdev, cq->xcq.cqn, cq->wq.cc, 0);
+}
+
+void xsc_cq_notify_hw(struct xsc_cq *cq)
+{
+	xsc_update_cq_ci(cq->xdev, cq->xcq.cqn, cq->wq.cc);
+}
+
+static void xsc_dump_error_sqcqe(struct xsc_sq *sq, struct xsc_cqe *cqe)
+{
+	struct xsc_channel *c = sq->channel;
+	u32 data0 = le32_to_cpu(cqe->data0);
+
+	net_err_ratelimited("Err cqe on dev %s cqn=0x%x ci=0x%x sqn=0x%x err_code=0x%lx qpid=0x%lx\n",
+			    c->netdev->name, sq->cq.xcq.cqn,
+			    xsc_cqwq_get_ci(&sq->cq.wq), sq->sqn,
+			    FIELD_GET(XSC_CQE_DATA0_ERR_CODE_MASK, data0),
+			    FIELD_GET(XSC_CQE_DATA0_QP_ID_MASK, data0));
+}
+
 int xsc_poll_tx_cq(struct xsc_cq *cq, int budget)
 {
 	struct xsc_cqe *cqe;
@@ -44,6 +66,9 @@ int xsc_poll_tx_cq(struct xsc_cq *cq, int budget)
 		/* ensure cqe content is read after cqe ownership bit */
 		dma_rmb();
 
+		if (unlikely(le32_to_cpu(cqe->data0) & XSC_CQE_DATA0_IS_ERR))
+			xsc_dump_error_sqcqe(sq, cqe);
+
 		xsc_cqwq_pop(&cq->wq);
 		wi = &sq->wqe_info[xsc_wq_cyc_ctr2ix(&sq->wq, sqcc)];
 
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.h b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.h
index 80e6f9693..5a1e0320d 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.h
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth_txrx.h
@@ -17,6 +17,12 @@ int xsc_poll_tx_cq(struct xsc_cq *cq, int budget);
 void xsc_free_tx_wqe(struct device *dev, struct xsc_sq *sq);
 netdev_tx_t xsc_eth_xmit(struct sk_buff *skb, struct net_device *netdev);
 
+int xsc_poll_rx_cq(struct xsc_cq *cq, int budget);
+int xsc_eth_napi_poll(struct napi_struct *napi, int budget);
+void xsc_eth_handle_rx_cqe(struct xsc_rq *rq, struct xsc_cqe *cqe);
+bool xsc_eth_post_rx_wqes(struct xsc_rq *rq);
+void xsc_eth_dealloc_rx_wqe(struct xsc_rq *rq, u16 ix);
+
 struct xsc_cqe *xsc_cqwq_get_cqe(struct xsc_cqwq *wq);
 
 static inline u16 xsc_sq_free_desc(struct xsc_sq *sq)
@@ -24,4 +30,7 @@ static inline u16 xsc_sq_free_desc(struct xsc_sq *sq)
 	return sq->wq.sz - (u16)(READ_ONCE(sq->pc) - READ_ONCE(sq->cc));
 }
 
+void xsc_cq_notify_hw(struct xsc_cq *cq);
+void xsc_cq_notify_hw_rearm(struct xsc_cq *cq);
+
 #endif /* __XSC_ETH_TXRX_H */
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_queue.h b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_queue.h
index d89e62d93..61a2de9ef 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_queue.h
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_queue.h
@@ -37,7 +37,7 @@ enum {
 struct xsc_cq {
 	/* data path - accessed per cqe */
 	struct xsc_cqwq		wq;
-
+	struct napi_struct	*napi;
 	struct xsc_core_cq	xcq;
 	struct xsc_channel	*channel;
 
-- 
2.43.0
