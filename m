Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731527;
	b=G+tM8l/YOata6anUgCRPCGDb/zp6OSyqyZSGoSVJCZsFtiCwxCITKdDQZRnvOd9wfTvx
	 bUTiaqFmQ4sWtk34Cm70R0AdV9CUf17sWAXrMbpsyPoWmlKbEFVpmo5HghBku8tWEk+GM
	 j4ppn2Bs1AQQZFBtOaKBSaGA70iS3LK8tnuoPMP5TxJvvIkiWKs/dLfZv1Tm0EJq4mZJo
	 wuoJV4uFk972Ib+3zbGXz1idOaBT1CPOskUVM6FUJzUCuMlkHC3p0zKgNp6yQdb2YVWIL
	 gr8tKA6ZS3oebIUAXRLqJXXNyRhvAe2wU3+R91/x8AnmH9wXA7ChplH8RZpgpIzehYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731527;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Mime-Version:X-Original-From:
	 Message-Id:Content-Type:Content-Transfer-Encoding:To:X-Mailer:
	 X-Lms-Return-Path:Subject:Date:References:In-Reply-To:Received;
	bh=ADT3IVBsRhgvogKSMuA3y/DT96zG45L6+4+IfcJTo8I=;
	b=uxWBUJY0nDuzxGP/TGR6XqJQH7LomAi+7x3Ny0pGdykX9wMiGxPeBMuIxDTTY375mf4k
	 +3zDgHKFjQcXtDic9mzICTQpWHUF3rVY+zF2Sj3NbW8ZfB2egU3vWRmhdWL5mGja9vbVM
	 ZwOO06upNqm+DHQiN75tmr1QOLCNrfgbLdMo5zEWRt7auVxs+tC7OVmzwdm/FE6nYueUl
	 ETX/8H5vOdLn1+IGYWSIt60qDbYDpTDtgg4DI4eP9aJtpam89F7V7GGXHgYlLC41u5wOd
	 M7SaLfGOVAOHUc4WU8zdPmfR3AHO+4UbY9qPL6Kyg4dU58kISk2iSk/U2y2TEY7O3PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b="Zgb/NfHl";
	arc=none smtp.remote-ip=209.127.231.51
Received: from va-2-51.ptr.blmpb.com (va-2-51.ptr.blmpb.com [209.127.231.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D7E606A338
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D7E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=Zgb/NfHl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796731522; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ADT3IVBsRhgvogKSMuA3y/DT96zG45L6+4+IfcJTo8I=;
 b=Zgb/NfHl0cg/alt0jQfYHA+FHWTqjAMEmSg12J4X+2YPePCOuk7MfTQSQ5C/d6D4fT86Uk
 t6LC4YMIbb5ZQV/JsWAXQ+VB3l5Ofsqk3uKFyu786wF+9RjKyqUHqG1rcsVGp4wX6i592o
 Y9hAlueeOOksx5GqPpV3bNAVLqcSgcD1TJssJv3JdA4I70PWDM4sKQ3uJrC1qne6BHM9oC
 5+QvH81+r3FA2lKE5nZJ1l1JASWC2jSrjA8wLYlDjK2Afs0J/MyHslM01u2gBPHvCB9JQf
 wFplyjVQ4A8Om/r9IAHvQwAgBWhb6YcqvVRpR+n30nwKu+cjxffoF1V348cS9g==
Cc: <weihg@yunsilicon.com>, <netdev@vger.kernel.org>, 
	<kerneljasonxing@gmail.com>
From: "Xin Tian" <tianx@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Message-Id: <20261208120517.692010-10-tianx@yunsilicon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
To: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>
X-Mailer: git-send-email 2.25.1
X-Lms-Return-Path: <lba+26b17f280+f341bf+vger.kernel.org+tianx@yunsilicon.com>
Subject: [PATCH v3 09/11] net/xsc: report link state changes
Date: Tue, 08 Dec 2026 20:05:19 +0800
References: <20261208120454.692010-1-tianx@yunsilicon.com>
In-Reply-To: <20261208120454.692010-1-tianx@yunsilicon.com>
Received: from DESKTOP-TGBQGEC.localdomain ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 08 Dec 2026 20:05:19 +0800

The interface's carrier has to follow the physical link, which the
firmware can change while the interface is up. Query the virtual port
state and re-query it on every port event, so the carrier tracks the
link instead of being set once at open.

Signed-off-by: Xin Tian <tianx@yunsilicon.com>
---
 .../ethernet/yunsilicon/xsc/common/xsc_core.h |   3 +
 .../net/ethernet/yunsilicon/xsc/net/main.c    | 107 +++++++++++++++++-
 .../net/ethernet/yunsilicon/xsc/net/xsc_eth.h |   3 +
 .../net/ethernet/yunsilicon/xsc/pci/Makefile  |   2 +-
 .../net/ethernet/yunsilicon/xsc/pci/pci_irq.c |   7 +-
 .../net/ethernet/yunsilicon/xsc/pci/vport.c   |  38 +++++++
 6 files changed, 151 insertions(+), 9 deletions(-)
 create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/vport.c

diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
index 7095cd1d6..1001687db 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
+++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
@@ -268,6 +268,9 @@ int xsc_core_eth_create_cq(struct xsc_core_device *xdev,
 int xsc_core_eth_destroy_cq(struct xsc_core_device *xdev,
 			    struct xsc_core_cq *xcq);
 
+int xsc_core_query_vport_state(struct xsc_core_device *xdev, u16 vport,
+			       u8 *state);
+
 /*
  * Link event callback registration. The events are dispatched from the PCI
  * layer's own workqueue; unregister detaches the callback and waits for one
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/main.c b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
index e259d4721..172fd8cbc 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/net/main.c
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
@@ -742,6 +742,70 @@ static void xsc_eth_sw_deinit(struct xsc_adapter *adapter)
 	xsc_eth_close_channels(adapter);
 }
 
+static int xsc_eth_get_link_status(struct xsc_adapter *adapter, bool *link_up)
+{
+	struct xsc_core_device *xdev = adapter->xdev;
+	u8 state;
+	int err;
+
+	err = xsc_core_query_vport_state(xdev, 0, &state);
+	if (err)
+		return err;
+
+	*link_up = state;
+	return 0;
+}
+
+static int xsc_eth_change_link_status(struct xsc_adapter *adapter)
+{
+	bool link_up;
+	int err;
+
+	err = xsc_eth_get_link_status(adapter, &link_up);
+	if (err) {
+		netdev_err(adapter->netdev, "failed to query link status, err=%d\n",
+			   err);
+		return err;
+	}
+
+	if (link_up && !netif_carrier_ok(adapter->netdev)) {
+		netdev_info(adapter->netdev, "Link up\n");
+		netif_carrier_on(adapter->netdev);
+	} else if (!link_up && netif_carrier_ok(adapter->netdev)) {
+		netdev_info(adapter->netdev, "Link down\n");
+		netif_carrier_off(adapter->netdev);
+	}
+
+	return 0;
+}
+
+/*
+ * Registered with the PCI layer, which runs it on its own workqueue for
+ * every XSC_CMD_EVENT_RESP_CHANGE_LINK event.
+ */
+static void xsc_eth_link_event_handler(void *arg)
+{
+	struct xsc_core_device *xdev = arg;
+	struct xsc_adapter *adapter = xdev->eth_priv;
+	int err;
+
+	if (!adapter)
+		return;
+
+	mutex_lock(&adapter->state_lock);
+	if (!adapter->opened) {
+		mutex_unlock(&adapter->state_lock);
+		return;
+	}
+
+	err = xsc_eth_change_link_status(adapter);
+	if (err)
+		netdev_err(adapter->netdev, "failed to change linkstatus, err=%d\n",
+			   err);
+
+	mutex_unlock(&adapter->state_lock);
+}
+
 static bool xsc_get_pct_drop_config(struct xsc_core_device *xdev)
 {
 	return (xdev->pdev->device == XSC_MC_PF_DEV_ID) ||
@@ -839,24 +903,43 @@ static void xsc_set_port_admin_status(struct xsc_adapter *adapter,
 static int xsc_eth_open(struct net_device *netdev)
 {
 	struct xsc_adapter *adapter = netdev_priv(netdev);
+	bool link_up;
 	int ret;
 
+	mutex_lock(&adapter->state_lock);
+
 	ret = xsc_eth_sw_init(adapter);
 	if (ret)
-		return ret;
+		goto out;
 
 	ret = xsc_eth_enable_nic_hca(adapter);
 	if (ret)
 		goto err_sw_deinit;
 
+	/* Mark the device open and bring the port up before sampling the link,
+	 * so a change-link event queued from now on is handled instead of being
+	 * dropped by the handler's opened check.
+	 */
 	adapter->opened = true;
-
 	xsc_set_port_admin_status(adapter, XSC_PORT_UP);
 
-	return 0;
+	ret = xsc_eth_get_link_status(adapter, &link_up);
+	if (ret) {
+		netdev_warn(netdev, "failed to query link status, err=%d\n", ret);
+		ret = 0;
+	} else if (link_up) {
+		netdev_info(netdev, "Link up\n");
+		netif_carrier_on(adapter->netdev);
+	} else {
+		netdev_info(netdev, "Link down\n");
+	}
+
+	goto out;
 
 err_sw_deinit:
 	xsc_eth_sw_deinit(adapter);
+out:
+	mutex_unlock(&adapter->state_lock);
 	return ret;
 }
 
@@ -865,6 +948,8 @@ static int xsc_eth_close(struct net_device *netdev)
 	struct xsc_adapter *adapter = netdev_priv(netdev);
 	int ret;
 
+	mutex_lock(&adapter->state_lock);
+
 	adapter->opened = false;
 
 	netif_carrier_off(adapter->netdev);
@@ -878,6 +963,8 @@ static int xsc_eth_close(struct net_device *netdev)
 
 	xsc_set_port_admin_status(adapter, XSC_PORT_DOWN);
 
+	mutex_unlock(&adapter->state_lock);
+
 	return ret;
 }
 
@@ -1027,6 +1114,8 @@ static int xsc_eth_probe(struct auxiliary_device *adev,
 	adapter->xdev = xdev;
 	xdev->eth_priv = adapter;
 
+	mutex_init(&adapter->state_lock);
+
 	err = xsc_eth_nic_init(adapter);
 	if (err) {
 		netdev_err(netdev, "xsc_eth_nic_init failed, err=%d\n", err);
@@ -1039,14 +1128,18 @@ static int xsc_eth_probe(struct auxiliary_device *adev,
 		goto err_free_netdev;
 	}
 
+	xsc_irq_event_register(xdev, xsc_eth_link_event_handler);
+
 	err = register_netdev(netdev);
 	if (err) {
 		netdev_err(netdev, "register_netdev failed, err=%d\n", err);
-		goto err_free_netdev;
+		goto err_unregister_event;
 	}
 
 	return 0;
 
+err_unregister_event:
+	xsc_irq_event_unregister(xdev);
 err_free_netdev:
 	xdev->eth_priv = NULL;
 	free_netdev(netdev);
@@ -1060,6 +1153,12 @@ static void xsc_eth_remove(struct auxiliary_device *adev)
 	struct xsc_core_device *xdev = xsc_adev->xdev;
 	struct xsc_adapter *adapter = xdev->eth_priv;
 
+	/* Stop link events reaching this adapter and wait out one already in
+	 * flight, which would otherwise touch the memory freed below.
+	 */
+	xsc_irq_event_unregister(xdev);
+
+	/* Runs ndo_stop(), so the queues and the HCA are shut down first. */
 	unregister_netdev(adapter->netdev);
 
 	free_netdev(adapter->netdev);
diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth.h b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth.h
index 900d3269d..e0adc4119 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth.h
+++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth.h
@@ -21,6 +21,9 @@ struct xsc_adapter {
 
 	/* true between ndo_open and ndo_stop */
 	bool			opened;
+
+	/* serializes open and close against the link event handler */
+	struct mutex		state_lock;
 };
 
 static inline struct net_device *xsc_dev_to_netdev(struct xsc_core_device *xdev)
diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
index 9cdc31f9d..8b22decb4 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
+++ b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
@@ -6,4 +6,4 @@ ccflags-y += -I$(srctree)/drivers/net/ethernet/yunsilicon/xsc
 
 obj-$(CONFIG_YUNSILICON_XSC_PCI) += xsc_pci.o
 
-xsc_pci-y := main.o adev.o cmd.o eq.o cq.o qp.o pci_irq.o alloc.o doorbell.o
+xsc_pci-y := main.o adev.o cmd.o eq.o cq.o qp.o vport.o pci_irq.o alloc.o doorbell.o
diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c b/drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c
index 287680847..3791a6bea 100644
--- a/drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c
+++ b/drivers/net/ethernet/yunsilicon/xsc/pci/pci_irq.c
@@ -164,10 +164,9 @@ static int alloc_comp_eqs(struct xsc_core_device *xdev)
 }
 
 /*
- * Handle an asynchronous event. This runs on the PCI layer's own workqueue,
- * so it outlives any auxiliary driver: the driver only ever registers a
- * callback here, and the memory this touches belongs to xsc_core_device
- * rather than to the eth private area.
+ * Handle an asynchronous event. This runs on the PCI layer's own workqueue.
+ * The registered callback may touch client-owned memory (the eth private
+ * area), so a client must unregister before freeing it.
  */
 static void xsc_event_work(struct work_struct *work)
 {
diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/vport.c b/drivers/net/ethernet/yunsilicon/xsc/pci/vport.c
new file mode 100644
index 000000000..546bfdf45
--- /dev/null
+++ b/drivers/net/ethernet/yunsilicon/xsc/pci/vport.c
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (C) 2021 - 2026, Shanghai Yunsilicon Technology Co., Ltd.
+ * All rights reserved.
+ */
+
+#include <linux/export.h>
+
+#include "common/xsc_core.h"
+#include "common/xsc_cmd.h"
+
+int xsc_core_query_vport_state(struct xsc_core_device *xdev, u16 vport,
+			       u8 *state)
+{
+	struct xsc_query_vport_state_out out;
+	struct xsc_query_vport_state_in in;
+	u32 val = 0;
+	int err;
+
+	memset(&in, 0, sizeof(in));
+	memset(&out, 0, sizeof(out));
+
+	in.hdr.opcode = cpu_to_be16(XSC_CMD_OP_QUERY_VPORT_STATE);
+	val |= FIELD_PREP(XSC_QUERY_VPORT_VPORT_NUM_MASK, vport);
+	if (vport)
+		val |= XSC_QUERY_VPORT_OTHER_VPORT;
+	in.data0 = cpu_to_be32(val);
+
+	err = xsc_cmd_exec(xdev, &in, sizeof(in), &out, sizeof(out));
+	if (err) {
+		pci_err(xdev->pdev, "failed to query vport state, err=%d, status=%d\n",
+			err, out.hdr.status);
+		return err;
+	}
+
+	*state = FIELD_GET(XSC_QUERY_VPORT_STATE_MASK, out.state);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(xsc_core_query_vport_state);
-- 
2.43.0
