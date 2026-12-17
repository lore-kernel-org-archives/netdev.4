Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546223;
	b=a3C4GrruKE8yl7foy3YFkhYkxnp9RJvM5Z6Qvp6PhSGOAGiC/NNbxIjlvvV5Bl90BULZ
	 RZnraRR8VvPlln3byuTNrCMBqWqDzXC0h/3HlNmRj1dNix4WP7Gb47TZHanGcV1eOxSkV
	 iPCLhsSvqikVWMsqDkitlu5pZMEA+pVYc3y8zxmgFRju7g6p16X/sLq5izJBXxspaA4KW
	 zs4iWFShgdAzcdcOlrXyY0U3v8LI6gaXpGMN7xN3zOw2mCpbC0gawCdRJKMxPqmLjl9gS
	 e9LkVU392sdGxDVOxl29CIqe9boQYZnzBwXlW29XFMT3x1BGATQvsr1BaJH6a2kcUdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=V4vpC2SjtF6jcetPrE/R2TweLPEh/vhLs/wDrdm8+LM=;
	b=32E+C5bYdtpTAN8hyNOSpYS5qDbG8sYFLXLvvs1+SSgij5KOKqPuWPQuA2Pk8aGh0EdI
	 PnZVLh4balz0imiJ8uz87Oocuhr+D9QfsUQquQnKqxqw1u8+xyOSvUY/Ut+d4sU5awL4z
	 4Gi2XLXZ6tyMUFFks/7d4sf4+pC2CSzw5NI/xGcNwXsK52HvFORYya5L8AN2xdNAILN+k
	 TMWySNj2l/TxM9ioQFQ/uAbTMqlVfIdSByq2tnM/bKO/J0MLwz23fpoJm5dGYuxEi35d/
	 X0eEPY9lCT26tsCSosPIr6hMfrlSKayz/WCdatcWFnaINH83o2p3556IvFc+LY8uyHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dVboXnei;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80404606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80404606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dVboXnei
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cc89e86e9eso1976334b6e.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797546221; x=1798151021; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4vpC2SjtF6jcetPrE/R2TweLPEh/vhLs/wDrdm8+LM=;
        b=dVboXnei8MlfF6JlvXfP1LATYQVwlFGkywFlhwVagjvqO7ulXvcg2H79VBW0+ShqTR
         0ob+fXHSip4Rr+vU0KWJ55rA8N4fGUljQ7T9WrhQUzoIjiG6SvLDlxJZsDlSjYJlbb7B
         gS14bbrqEyoYtL5g4c73NawQpFvvPDU6m+SxAIR6JmYXxIZUr1jMnakb0SXmQyFzHOru
         T15cX/QDNLBXtvHv7gtFjz2buhXrhrB6RXjwo1O5UqtaVXzGpZrrGiMZmAfwGs4kgpwR
         afRKq2e29A5RgMGcxx8kLBSbKLXUzEN5PzOuK+HsIK5WDuwBThfV+9LNaMjmxtjXxAnr
         T0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546221; x=1798151021;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4vpC2SjtF6jcetPrE/R2TweLPEh/vhLs/wDrdm8+LM=;
        b=auQmOUCh6sR0x7HwPPFs8tu0JLQSz2fk93yEm0t5sbJCH5Sd32TD9PjdgfkfWMyMVr
         AH6IMhOH0xZAJstJ2zuaZ8eCUqKXJid1EElrxxIpRY8WHxx0yceZi0iy2TAwfhAe+C9E
         0eafDPpN5iFxHREWYFXiLRloRZz0niG/u7clXTnGhmOvihPEp1K+Fx3ZB3SqFJbxEtUN
         SqwvAUK7bMvZaCsvSCO0cdI+08KbSZSHrpxko7Lp7nknPqoKzsRiJIsG9YCSlCDbKuZA
         FWS/y5izxjOuVJYpWzSL9rvCT0YwuUhYJ4bCFOopnF5Czie6aDI+rbRx+Et+8aai4gLr
         pQbA==
X-Gm-Message-State: AB4q+uGGFDky3FK4Mk290QTKD2pderj3tF3jKblWPLeVBVyoxut/NQfV
	j9d1h+Ccof1LPJ2lcTC5Bx7hJI/p4/DGqYu8RDuPnLmkn75zXgZ05OyYn46qayr7nj5a3eCuYeo
	KYwF/O5RtTbmMtMb3CYPFtOE8uxLl5KfLVCH+W2BGQHEFVzqVXzsgHOZ7ynmafXBGUCWCn9+FeC
	x5g/746dJRnhOnDh49BXAZ+/NZu3JrPAdgWIkSuCn6wlYLESo8zWDIWmt/JFpAzYk=
X-Received: from iofi17-n2.prod.google.com ([2002:a05:6602:7051:20b0:9ea:28ad:a96a])
 (user=hramamurthy job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:bcd:b0:572:f1d1:d6b3 with SMTP id 5614622812f47-5827266c0c4mr2795478b6e.21.1797546221149;
 Thu, 17 Dec 2026 14:23:41 -0800 (PST)
Date: Thu, 17 Dec 2026 22:23:32 +0000
In-Reply-To: <20261217222336.3587200-1-hramamurthy@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217222336.3587200-1-hramamurthy@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217222336.3587200-3-hramamurthy@google.com>
Subject: [PATCH net-next 2/6] gve: create and initialize mailbox queues
From: Harshitha Ramamurthy <hramamurthy@google.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ziweixiao@google.com, willemb@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, maolson@google.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

If the device supports the mailbox control plane ABI, allocate the TX
and RX mailbox descriptor rings and bring the mailbox up. The ring
memory is allocated once in gve_mbx_init() and reused across
resets. gve_mbx_start() re-initializes ring state and gve_mbx_stop()
currently only wraps the device reset. It will be augmented in a later
patch in the series to ensure the driver also stops accessing the rings.

Add gve_check_mailbox_mode() to determine whether the device runs the
mailbox control plane. At the end of the multiple patch series which
completes adding mailbox mode support, gve_check_mailbox_mode() will
check for a new device ID PCI_DEV_ID_GVNIC_MBX 0x0043 to determine
if the device is in mailbox mode.

Co-developed-by: Ziwei Xiao <ziweixiao@google.com>
Signed-off-by: Ziwei Xiao <ziweixiao@google.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
---
 drivers/net/ethernet/google/gve/Makefile      |   2 +-
 drivers/net/ethernet/google/gve/gve_mailbox.c | 204 ++++++++++++++++++
 drivers/net/ethernet/google/gve/gve_mailbox.h |  91 ++++++++
 drivers/net/ethernet/google/gve/gve_main.c    |  38 +++-
 4 files changed, 333 insertions(+), 2 deletions(-)
 create mode 100644 drivers/net/ethernet/google/gve/gve_mailbox.c
 create mode 100644 drivers/net/ethernet/google/gve/gve_mailbox.h

diff --git a/drivers/net/ethernet/google/gve/Makefile b/drivers/net/ethernet/google/gve/Makefile
index e0ec227a50f7..070202e9206c 100644
--- a/drivers/net/ethernet/google/gve/Makefile
+++ b/drivers/net/ethernet/google/gve/Makefile
@@ -2,6 +2,6 @@
 
 obj-$(CONFIG_GVE) += gve.o
 gve-y := gve_main.o gve_tx.o gve_tx_dqo.o gve_rx.o gve_rx_dqo.o gve_ethtool.o gve_adminq.o gve_utils.o gve_flow_rule.o \
-	    gve_buffer_mgmt_dqo.o
+	    gve_buffer_mgmt_dqo.o gve_mailbox.o
 
 gve-$(CONFIG_PTP_1588_CLOCK) += gve_ptp.o
diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
new file mode 100644
index 000000000000..1f153f732f32
--- /dev/null
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.c
@@ -0,0 +1,204 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/* Google virtual Ethernet (gve) driver
+ *
+ * Copyright (C) 2026 Google LLC
+ */
+
+#include <linux/etherdevice.h>
+#include <linux/iopoll.h>
+#include "gve.h"
+#include "gve_mailbox.h"
+
+static void gve_mbx_enable_queue(struct gve_mbx_queue *mbx_q, u32 tail)
+{
+	iowrite32(tail, &mbx_q->reg->queue_tail);
+	iowrite32(0, &mbx_q->reg->queue_head);
+	iowrite32(lower_32_bits(mbx_q->desc_ring.pa),
+		  &mbx_q->reg->base_addr_low);
+	iowrite32(upper_32_bits(mbx_q->desc_ring.pa),
+		  &mbx_q->reg->base_addr_high);
+
+	/* Enabling the queue must be the last write */
+	iowrite32((mbx_q->ring_size | GVE_MBX_Q_ENABLE_M),
+		  &mbx_q->reg->queue_len);
+}
+
+static int gve_mbx_alloc_desc_ring(struct gve_mailbox *mailbox,
+				   struct gve_mbx_queue *mbx_q,
+				   u32 reg_offset)
+{
+	struct gve_dma_mem *desc_ring = &mbx_q->desc_ring;
+	size_t size;
+
+	mbx_q->ring_size = GVE_MBX_RING_SIZE;
+	mbx_q->reg = mailbox->reg_bar0 + reg_offset;
+
+	size = GVE_MBX_RING_SIZE * sizeof(struct gve_mbx_desc);
+	desc_ring->va = dma_alloc_coherent(&mailbox->pdev->dev, size,
+					   &desc_ring->pa, GFP_KERNEL);
+	if (!desc_ring->va)
+		return -ENOMEM;
+
+	desc_ring->size = size;
+	return 0;
+}
+
+static void gve_mbx_free_desc_ring(struct gve_mailbox *mailbox,
+				   struct gve_mbx_queue *mbx_q)
+{
+	struct gve_dma_mem *desc_ring = &mbx_q->desc_ring;
+
+	dma_free_coherent(&mailbox->pdev->dev, desc_ring->size, desc_ring->va,
+			  desc_ring->pa);
+	desc_ring->size = 0;
+	desc_ring->va = NULL;
+	desc_ring->pa = 0;
+}
+
+static void gve_mbx_free_rings(struct gve_mailbox *mailbox)
+{
+	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_rx);
+	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_tx);
+}
+
+static void gve_mbx_reset_queue(struct gve_mbx_queue *mbx_q)
+{
+	memset(mbx_q->desc_ring.va, 0, mbx_q->desc_ring.size);
+	mbx_q->next_to_use = 0;
+	mbx_q->next_to_clean = 0;
+	mbx_q->next_to_post = 0;
+}
+
+static int gve_mbx_alloc_rings(struct gve_mailbox *mailbox)
+{
+	int err;
+
+	err = gve_mbx_alloc_desc_ring(mailbox, &mailbox->mbx_tx,
+				      GVE_PF_MBX_TX_BASE);
+	if (err)
+		return err;
+
+	err = gve_mbx_alloc_desc_ring(mailbox, &mailbox->mbx_rx,
+				      GVE_PF_MBX_RX_BASE);
+	if (err)
+		goto free_mbx_tx_desc_ring;
+
+	return 0;
+
+free_mbx_tx_desc_ring:
+	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_tx);
+	return err;
+}
+
+static bool gve_pf_reset_done(u32 status)
+{
+	return status != U32_MAX && (status & GVE_PF_MBX_RESET_COMPLETE);
+}
+
+/* HW reset of the entire device, which also stops the mailbox queues. */
+static int gve_pf_reset(struct pci_dev *pdev, void __iomem *reg_bar0)
+{
+	void __iomem *status_reg = reg_bar0 + GVE_PF_MBX_RESET_STATUS;
+	void __iomem *reset_reg = reg_bar0 + GVE_PF_MBX_RESET_CTRL;
+	u32 status;
+	int err;
+
+	iowrite32(ioread32(reset_reg) | GVE_PF_MBX_RESET_TRIGGER, reset_reg);
+
+	err = readx_poll_timeout(ioread32, status_reg, status,
+				 gve_pf_reset_done(status),
+				 GVE_MBX_RESET_POLL_US,
+				 GVE_MBX_RESET_TIMEOUT_US);
+	if (err)
+		dev_warn(&pdev->dev, "Device reset timeout!\n");
+
+	return err;
+}
+
+/**
+ * gve_mbx_stop - stop the mailbox and reset the device
+ * @mailbox: mailbox to stop
+ *
+ * Resets the device so that it no longer accesses the rings. Safe to call
+ * on an already stopped mailbox.
+ *
+ * Return: 0, or the error from the device reset.
+ */
+int gve_mbx_stop(struct gve_mailbox *mailbox)
+{
+	return gve_pf_reset(mailbox->pdev, mailbox->reg_bar0);
+}
+
+/**
+ * gve_mbx_start - bring the mailbox up after gve_mbx_stop()
+ * @mailbox: mailbox to start
+ *
+ * Re-initializes the existing rings and enables the queues. Must only
+ * be called on a stopped mailbox.
+ *
+ * Return: 0.
+ */
+int gve_mbx_start(struct gve_mailbox *mailbox)
+{
+	gve_mbx_reset_queue(&mailbox->mbx_tx);
+	gve_mbx_reset_queue(&mailbox->mbx_rx);
+
+	gve_mbx_enable_queue(&mailbox->mbx_tx, 0);
+	return 0;
+}
+
+/**
+ * gve_mbx_init - initialize a mailbox in caller-provided zeroed memory
+ * @mailbox: zeroed mailbox memory
+ * @pdev: PCI device the mailbox belongs to
+ * @reg_bar0: mapped register BAR of @pdev
+ *
+ * Allocates the descriptor rings for the lifetime of the mailbox, resets
+ * the device and brings the mailbox up.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
+		 void __iomem *reg_bar0)
+{
+	int err;
+
+	mailbox->pdev = pdev;
+	mailbox->reg_bar0 = reg_bar0;
+
+	err = gve_mbx_alloc_rings(mailbox);
+	if (err) {
+		dev_err(&pdev->dev, "Failed to alloc mailbox queues\n");
+		return err;
+	}
+
+	/* The device must be reset before the mailbox is started */
+	err = gve_pf_reset(pdev, reg_bar0);
+	if (err)
+		goto free_rings;
+
+	err = gve_mbx_start(mailbox);
+	if (err)
+		goto free_rings;
+
+	return 0;
+
+free_rings:
+	gve_mbx_free_rings(mailbox);
+	return err;
+}
+
+/**
+ * gve_mbx_teardown - stop the mailbox and free ring memory
+ * @mailbox: mailbox to tear down
+ *
+ * The caller frees the gve_mailbox memory. Must be called once per
+ * successful gve_mbx_init().
+ */
+void gve_mbx_teardown(struct gve_mailbox *mailbox)
+{
+	if (WARN_ON(gve_mbx_stop(mailbox)))
+		return;
+
+	gve_mbx_free_rings(mailbox);
+}
diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.h b/drivers/net/ethernet/google/gve/gve_mailbox.h
new file mode 100644
index 000000000000..2b795b2e7e50
--- /dev/null
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.h
@@ -0,0 +1,91 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT
+ * Google virtual Ethernet (gve) driver
+ *
+ * Copyright (C) 2026 Google LLC
+ */
+
+#ifndef _GVE_MAILBOX_H
+#define _GVE_MAILBOX_H
+
+#include <linux/io.h>
+#include <linux/kernel.h>
+
+#define GVE_PF_MBX_RESET_TRIGGER	BIT(0)
+#define GVE_PF_MBX_RESET_CTRL		0x0840700C
+#define GVE_PF_MBX_RESET_STATUS		0x08407008
+#define GVE_PF_MBX_RESET_COMPLETE	0x1
+
+#define GVE_MBX_RESET_POLL_US		10000
+#define GVE_MBX_RESET_TIMEOUT_US	(10 * USEC_PER_SEC)
+
+#define GVE_PF_MBX_RX_BASE		0x08400000
+#define GVE_PF_MBX_TX_BASE		0x08400014
+
+#define GVE_MBX_Q_ENABLE_M		BIT(31)
+
+/* No. of descriptors in the MBX queue, max the HW supports is 1023 */
+#define GVE_MBX_RING_SIZE		64
+
+struct gve_mailbox;
+
+struct gve_dma_mem {
+	void *va;
+	dma_addr_t pa;
+	size_t size;
+};
+
+/* Registers controlling the PF mailbox queue as laid out in BAR0 */
+struct gve_pf_mbx_registers {
+	/* Descriptor ring base address must be 256-byte aligned */
+	u32 base_addr_low;
+	u32 base_addr_high;
+	u32 queue_len;
+	u32 queue_head;
+	u32 queue_tail;
+};
+
+static_assert(sizeof(struct gve_pf_mbx_registers) == 20);
+
+struct gve_mbx_queue {
+	struct gve_dma_mem desc_ring;
+	struct gve_pf_mbx_registers __iomem *reg;
+	u16 ring_size;
+	u16 next_to_use;
+	u16 next_to_clean;
+	u16 next_to_post;
+};
+
+/* MBX queue descriptor format */
+struct gve_mbx_desc {
+	__le16 flags;			/* DD bit, extra payload etc */
+	__le16 destination;
+	__le16 buf_len;			/* 0 when no payload, max is 4k */
+	union {
+		__le16 retval;
+		__le16 pfid_vfid;	/* MBX TX: func_id, 0 for PF */
+	};
+	__le32 cmd_opcode;
+	__le16 cmd_retval;		/* MBX RX: message status */
+	__le16 reserved1;
+	__le32 function_id;
+	__le16 reserved2;
+	__le16 cmd_cookie;
+	__le32 addr_high;
+	__le32 addr_low;
+};
+
+struct gve_mailbox {
+	struct pci_dev *pdev;
+	void __iomem *reg_bar0;
+	struct gve_mbx_queue mbx_rx;
+	struct gve_mbx_queue mbx_tx;
+};
+
+static_assert(sizeof(struct gve_mbx_desc) == 32);
+
+int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
+		 void __iomem *reg_bar0);
+void gve_mbx_teardown(struct gve_mailbox *mailbox);
+int gve_mbx_stop(struct gve_mailbox *mailbox);
+int gve_mbx_start(struct gve_mailbox *mailbox);
+#endif /* _GVE_MAILBOX_H */
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index b364afcf2911..ba5225a52688 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -26,6 +26,7 @@
 #include "gve_adminq.h"
 #include "gve_register.h"
 #include "gve_utils.h"
+#include "gve_mailbox.h"
 
 #define GVE_DEFAULT_RX_COPYBREAK	(256)
 
@@ -2966,11 +2967,17 @@ static const struct netdev_stat_ops gve_stat_ops = {
 	.get_base_stats		= gve_get_base_stats,
 };
 
+static bool gve_check_mailbox_mode(const struct pci_dev *pdev)
+{
+	return false;
+}
+
 static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 {
 	int max_tx_queues, max_rx_queues;
 	struct net_device *dev;
 	struct gve_registers __iomem *reg_bar;
+	struct gve_mailbox *mailbox = NULL;
 	struct gve_priv *priv;
 	int err;
 
@@ -2997,6 +3004,21 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		goto abort_with_pci_region;
 	}
 
+	if (gve_check_mailbox_mode(pdev)) {
+		mailbox = kzalloc_obj(*mailbox, GFP_KERNEL);
+		if (!mailbox) {
+			err = -ENOMEM;
+			goto abort_with_reg_bar;
+		}
+		err = gve_mbx_init(mailbox, pdev, reg_bar);
+		if (err) {
+			dev_err(&pdev->dev,
+				"Failed to initialize mailbox queues: err=%d\n",
+				err);
+			goto abort_with_mailbox_mem;
+		}
+	}
+
 	/* Get max queues to alloc etherdev */
 	max_tx_queues = ioread32be(&reg_bar->max_tx_queues);
 	max_rx_queues = ioread32be(&reg_bar->max_rx_queues);
@@ -3005,7 +3027,7 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (!dev) {
 		dev_err(&pdev->dev, "could not allocate netdev\n");
 		err = -ENOMEM;
-		goto abort_with_reg_bar;
+		goto abort_with_mailbox;
 	}
 	SET_NETDEV_DEV(dev, &pdev->dev);
 	pci_set_drvdata(pdev, dev);
@@ -3042,6 +3064,7 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	priv->ethtool_flags = 0x0;
 	priv->rx_cfg.packet_buffer_size = GVE_DEFAULT_RX_BUFFER_SIZE;
 	priv->max_rx_buffer_size = GVE_DEFAULT_RX_BUFFER_SIZE;
+	priv->mailbox = mailbox;
 
 	err = gve_adminq_init(priv);
 	if (err) {
@@ -3115,6 +3138,13 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 abort_with_netdev:
 	free_netdev(dev);
 
+abort_with_mailbox:
+	if (mailbox)
+		gve_mbx_teardown(mailbox);
+
+abort_with_mailbox_mem:
+	kfree(mailbox);
+
 abort_with_reg_bar:
 	pci_iounmap(pdev, reg_bar);
 
@@ -3130,6 +3160,7 @@ static void gve_remove(struct pci_dev *pdev)
 {
 	struct net_device *netdev = pci_get_drvdata(pdev);
 	struct gve_priv *priv = netdev_priv(netdev);
+	struct gve_mailbox *mailbox = priv->mailbox;
 	void __iomem *reg_bar = priv->reg_bar0;
 
 	unregister_netdev(netdev);
@@ -3137,7 +3168,12 @@ static void gve_remove(struct pci_dev *pdev)
 	gve_teardown_device(priv);
 	destroy_workqueue(priv->gve_wq);
 	priv->ctrl_ops->unmap_db_bar(priv);
+
+	if (mailbox)
+		gve_mbx_teardown(mailbox);
+
 	free_netdev(netdev);
+	kfree(mailbox);
 	pci_iounmap(pdev, reg_bar);
 	pci_release_regions(pdev);
 	pci_disable_device(pdev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

