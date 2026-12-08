Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731509;
	b=to6zbRjKNzX/zrlm+DoqFpcEt0K9rgvEhZUBvdIm3ngImbjFB+eDeepbPpgZto/ekdGX
	 puZ5muqtL3iIo04jiZCVzpxOesWiqQBtNVcZvr8ChS3f0BVHv++SzWhi+TzIToK04Hehc
	 yPnGwD/pgObBWYm3S+O9xWkCwAzfnAZTIkRpDYoEocHA9bbE/Dgb1vkh6HbOtAjyfi7aT
	 /DbS9lh9Kq6tfoDEbwRJtHShdi9b8Zlw0H9lqTDJjIkf11oJe0Zx2JF01LHMT6a6nbojN
	 rgj1h+dSWy31JorAo+V/9vFmVoJ+oY85fuVsXFG3qEAKrDMrqzvDfGXr9lGQsYYs9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731509;
	h=DMARC-Filter:DKIM-Signature:Date:Received:X-Lms-Return-Path:Subject:
	 Mime-Version:Content-Type:To:X-Mailer:References:In-Reply-To:
	 X-Original-From:Content-Transfer-Encoding:Cc:From:Message-Id;
	bh=tI3tYlyBD0iYbyvYeCcOhOt4ljjPxTunvJtZsF5WbBc=;
	b=bzvkvEZbzKs+GoPzw3yovQm9y0VEmprpp7k2d2coOzSbTf2f+Fz8shiiyHNhQrrUnAo6
	 XHpCk3aVLfrKZaffzvLJjH1j65v75aVt8+pcSu6W+OvwbM1YiJgwhir1GwoiiAKgBzvXe
	 jEtElW0+RWAqPEP2fm9aWEGGHOtKK1mfgoHG0Ty/86AnfQIeQ81VWbyzjyR+YS1aSZcLx
	 WwpeZJ5j4bUm64gd2/NP7A2/QKUoM/1ZQ2AQ8uIc1oSd+7MY3g/h0SqhfqQ6Sv5Q6qkkO
	 x9mobAQ4QwSsE1S+6IlqGmkCQoPBwDcyZ6T4/34wZBzODn4nFBdT8X68K6LXren1vZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=KTAlnKfV;
	arc=none smtp.remote-ip=209.127.231.59
Received: from va-2-59.ptr.blmpb.com (va-2-59.ptr.blmpb.com [209.127.231.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A957606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A957606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=KTAlnKfV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796731502; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=tI3tYlyBD0iYbyvYeCcOhOt4ljjPxTunvJtZsF5WbBc=;
 b=KTAlnKfVR2pjQ5i715D1BwW2ngxl2rRD8XEZkFCyWlC1Hu78NUdbp1vsnXmfoOSZlJp1mJ
 WQvGgQDVl7b8gTukhFKX5eLbaf50P5ejxaQUbzdECZczkI+ZvIdP8muIsPPd6MPZEP5f8J
 ErOrmrCbDamc57dhdcdDnUp4xUlz5X3BaAlNYEXNdybDaYKXCJSKTw19270jX6NUqyGP2z
 ztVtYr54eU0IVVu8YB/Onuap3wk0FBxUHxFJNUotgVfiTP2+mzXFrFefWmtDEaSWFNYfVS
 b6Lqj/swMe/tBS9bUEUGfvppjAx6oiheY3gYYfeqBwM0JRKz+6QWt4BBZH/G+w==
Date: Tue, 08 Dec 2026 20:05:00 +0800
Received: from DESKTOP-TGBQGEC.localdomain ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 08 Dec 2026 20:04:59 +0800
X-Lms-Return-Path: <lba+26b17f26c+4cbc83+vger.kernel.org+tianx@yunsilicon.com>
Subject: [PATCH v3 02/11] net/xsc: add doorbell and cmdq MMIO accessors
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>
X-Mailer: git-send-email 2.25.1
References: <20261208120454.692010-1-tianx@yunsilicon.com>
In-Reply-To: <20261208120454.692010-1-tianx@yunsilicon.com>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Content-Transfer-Encoding: 7bit
Cc: <weihg@yunsilicon.com>, <netdev@vger.kernel.org>, 
	<kerneljasonxing@gmail.com>
From: "Xin Tian" <tianx@yunsilicon.com>
Message-Id: <20261208120458.692010-3-tianx@yunsilicon.com>

The function is driven by MMIO: doorbells tell it that work was posted,
and the cmdq registers point it at the mailbox buffers. Provide the
readers and writers for these at their fixed offsets in the register
window, so callers program the hardware without carrying the register
layout.

Signed-off-by: Xin Tian <tianx@yunsilicon.com>
---
 .../ethernet/yunsilicon/xsc/common/xsc_core.h |  15 ++
 .../net/ethernet/yunsilicon/xsc/pci/Makefile  |   2 +-
 .../ethernet/yunsilicon/xsc/pci/doorbell.c    | 134 ++++++++++++++++++
 3 files changed, 150 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c

diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
index 2d0eda8a2..9580d89a1 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
+++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
@@ -32,4 +32,19 @@ struct xsc_core_device {
 	int			bar_num;
 };
 
+void xsc_update_tx_db(struct xsc_core_device *xdev, u32 sqn, u32 next_pid);
+void xsc_update_rx_db(struct xsc_core_device *xdev, u32 rqn, u32 next_pid);
+void xsc_arm_cq(struct xsc_core_device *xdev, u32 cqn, u32 next_cid, u8 solicited);
+void xsc_update_cq_ci(struct xsc_core_device *xdev, u32 cqn, u32 next_cid);
+void xsc_update_eq_ci(struct xsc_core_device *xdev, u32 eqn, u32 next_cid, u8 arm);
+void xsc_update_cmdq_req_pid(struct xsc_core_device *xdev, u32 req_pid);
+void xsc_update_cmdq_rsp_cid(struct xsc_core_device *xdev, u32 rsp_cid);
+u32 xsc_get_cmdq_req_pid(struct xsc_core_device *xdev);
+u32 xsc_get_cmdq_rsp_pid(struct xsc_core_device *xdev);
+u32 xsc_get_cmdq_rsp_cid(struct xsc_core_device *xdev);
+void xsc_set_cmdq_req_buf_addr(struct xsc_core_device *xdev, u32 haddr, u32 laddr);
+void xsc_set_cmdq_rsp_buf_addr(struct xsc_core_device *xdev, u32 haddr, u32 laddr);
+u32 xsc_read_cmdq_err_status(struct xsc_core_device *xdev);
+void xsc_clear_cmdq_err_status(struct xsc_core_device *xdev, u32 status);
+
 #endif
diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
index c163aa950..4a08b92cd 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
+++ b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
@@ -6,4 +6,4 @@ ccflags-y += -I$(srctree)/drivers/net/ethernet/yunsilicon/xsc
 
 obj-$(CONFIG_YUNSILICON_XSC_PCI) += xsc_pci.o
 
-xsc_pci-y := main.o
+xsc_pci-y := main.o doorbell.o
diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c b/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
new file mode 100644
index 000000000..25aeb1c8d
--- /dev/null
+++ b/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
@@ -0,0 +1,134 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (C) 2024 - 2026, Shanghai Yunsilicon Technology Co., Ltd.
+ * All rights reserved.
+ */
+
+#include <linux/export.h>
+#include <linux/kernel.h>
+#include <linux/pci.h>
+
+#include "common/xsc_core.h"
+#include "common/xsc_reg.h"
+
+/* doorbell words */
+#define XSC_TX_DB_DATA0_NEXT_PID_MASK	GENMASK(15, 0)
+#define XSC_TX_DB_DATA0_QP_ID_MASK	GENMASK(30, 16)
+#define XSC_RX_DB_DATA0_NEXT_PID_MASK	GENMASK(12, 0)
+#define XSC_RX_DB_DATA0_QP_ID_MASK	GENMASK(27, 13)
+#define XSC_CQ_DB_DATA0_NEXT_CID_MASK	GENMASK(15, 0)
+#define XSC_CQ_DB_DATA0_CQ_ID_MASK	GENMASK(30, 16)
+#define XSC_CQ_DB_DATA0_ARM		BIT(31)
+#define XSC_EQ_DB_DATA0_NEXT_CID_MASK	GENMASK(10, 0)
+#define XSC_EQ_DB_DATA0_EQ_ID_MASK	GENMASK(21, 11)
+#define XSC_EQ_DB_DATA0_ARM		BIT(22)
+
+static u32 xsc_read32(void __iomem *bar, u32 off)
+{
+	return readl(bar + off);
+}
+
+static void xsc_write32(void __iomem *bar, u32 off, u32 val)
+{
+	writel(val, bar + off);
+}
+
+void xsc_update_tx_db(struct xsc_core_device *xdev, u32 sqn, u32 next_pid)
+{
+	u32 db = FIELD_PREP(XSC_TX_DB_DATA0_NEXT_PID_MASK, next_pid) |
+		 FIELD_PREP(XSC_TX_DB_DATA0_QP_ID_MASK, sqn);
+
+	writel(db, xdev->bar + TX_DB_FUNC_MEM_ADDR);
+}
+EXPORT_SYMBOL_GPL(xsc_update_tx_db);
+
+void xsc_update_rx_db(struct xsc_core_device *xdev, u32 rqn, u32 next_pid)
+{
+	u32 db = FIELD_PREP(XSC_RX_DB_DATA0_NEXT_PID_MASK, next_pid) |
+		 FIELD_PREP(XSC_RX_DB_DATA0_QP_ID_MASK, rqn);
+
+	writel(db, xdev->bar + RX_DB_FUNC_MEM_ADDR);
+}
+EXPORT_SYMBOL_GPL(xsc_update_rx_db);
+
+void xsc_arm_cq(struct xsc_core_device *xdev, u32 cqn, u32 next_cid,
+		u8 solicited)
+{
+	/* Writing DB_CQ_FUNC arms the CQ either way; this bit only selects
+	 * between arm-next (0) and arm-solicited (1).
+	 */
+	u32 db = FIELD_PREP(XSC_CQ_DB_DATA0_NEXT_CID_MASK, next_cid) |
+		 FIELD_PREP(XSC_CQ_DB_DATA0_CQ_ID_MASK, cqn) |
+		 FIELD_PREP(XSC_CQ_DB_DATA0_ARM, !!solicited);
+
+	writel(db, xdev->bar + DB_CQ_FUNC_MEM_ADDR);
+}
+EXPORT_SYMBOL_GPL(xsc_arm_cq);
+
+void xsc_update_cq_ci(struct xsc_core_device *xdev, u32 cqn, u32 next_cid)
+{
+	u32 db = FIELD_PREP(XSC_CQ_DB_DATA0_NEXT_CID_MASK, next_cid) |
+		 FIELD_PREP(XSC_CQ_DB_DATA0_CQ_ID_MASK, cqn);
+
+	writel(db, xdev->bar + DB_CQ_CID_DIRECT_MEM_ADDR);
+}
+EXPORT_SYMBOL_GPL(xsc_update_cq_ci);
+
+void xsc_update_eq_ci(struct xsc_core_device *xdev, u32 eqn, u32 next_cid,
+		      u8 arm)
+{
+	u32 db = FIELD_PREP(XSC_EQ_DB_DATA0_NEXT_CID_MASK, next_cid) |
+		 FIELD_PREP(XSC_EQ_DB_DATA0_EQ_ID_MASK, eqn) |
+		 FIELD_PREP(XSC_EQ_DB_DATA0_ARM, !!arm);
+
+	writel(db, xdev->bar + DB_EQ_FUNC_MEM_ADDR);
+}
+
+void xsc_update_cmdq_req_pid(struct xsc_core_device *xdev, u32 req_pid)
+{
+	xsc_write32(xdev->bar, CMDQM_HOST_REQ_PID_MEM_ADDR, req_pid);
+}
+
+void xsc_update_cmdq_rsp_cid(struct xsc_core_device *xdev, u32 rsp_cid)
+{
+	xsc_write32(xdev->bar, CMDQM_HOST_RSP_CID_MEM_ADDR, rsp_cid);
+}
+
+u32 xsc_get_cmdq_req_pid(struct xsc_core_device *xdev)
+{
+	return xsc_read32(xdev->bar, CMDQM_HOST_REQ_PID_MEM_ADDR);
+}
+
+u32 xsc_get_cmdq_rsp_pid(struct xsc_core_device *xdev)
+{
+	return xsc_read32(xdev->bar, CMDQM_HOST_RSP_PID_MEM_ADDR);
+}
+
+u32 xsc_get_cmdq_rsp_cid(struct xsc_core_device *xdev)
+{
+	return xsc_read32(xdev->bar, CMDQM_HOST_RSP_CID_MEM_ADDR);
+}
+
+void xsc_set_cmdq_req_buf_addr(struct xsc_core_device *xdev, u32 haddr,
+			       u32 laddr)
+{
+	xsc_write32(xdev->bar, CMDQM_HOST_REQ_BUF_BASE_H_ADDR_MEM_ADDR, haddr);
+	xsc_write32(xdev->bar, CMDQM_HOST_REQ_BUF_BASE_L_ADDR_MEM_ADDR, laddr);
+}
+
+void xsc_set_cmdq_rsp_buf_addr(struct xsc_core_device *xdev, u32 haddr,
+			       u32 laddr)
+{
+	xsc_write32(xdev->bar, CMDQM_HOST_RSP_BUF_BASE_H_ADDR_MEM_ADDR, haddr);
+	xsc_write32(xdev->bar, CMDQM_HOST_RSP_BUF_BASE_L_ADDR_MEM_ADDR, laddr);
+}
+
+u32 xsc_read_cmdq_err_status(struct xsc_core_device *xdev)
+{
+	return xsc_read32(xdev->bar, CMDQM_HOST_VF_ERR_STS_MEM_ADDR);
+}
+
+void xsc_clear_cmdq_err_status(struct xsc_core_device *xdev, u32 status)
+{
+	if (status)
+		xsc_write32(xdev->bar, CMDQM_HOST_VF_ERR_STS_MEM_ADDR, status);
+}
-- 
2.43.0
