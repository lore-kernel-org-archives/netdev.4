Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018330;
	b=qmBggxv4CwQ0JsnYscIjOF+Jg0xa/LlCEWZM0u97Vcynd0kqOUcWP7SGWvO26D2icJ3q
	 gyIDKQmx14aUDz7wPuc3M8D0c9i8yvJZvevAgaIc5a28z5Y9fidPW/SBoOSIJ2pPes++d
	 Amp9g06tE5KEnFY+JpuII2B0L1dMOGx0kEUtJACwsYgBAcnF/sTfxsIrR4u6m3nBWTRur
	 EGeVuM1shRFELYFjqlyhfLZL/avCqI8Wd6y/WuyYJTK4bcHmt1JoJFSdDLLgobkrJ5F+N
	 mx41utT7LR0Hzvs/LET4ZJdAVFYehFJW9F+Et77sOkihS2CJnoSrs5ovn0Y4T56dahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018330;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=qdblJpJWKfrOSwWxYgUOIva4ST0Du0f5ga5iqv/vDQA=;
	b=LcY4M5GoAyFNlEeqsU4L+yeASzkXsiDCOE0oVc9mTJt+S0YltjCrIpuqvNNU3u7+ELEv
	 JEqqltOtTWbLoPCg50Kd2X5DTHpygaxz1YEJKt1kRrB+9Ggo5N+pMyMfb8kV/lY8N6sED
	 oUHzuJsh4KesSsgLj5lrlJbzbbRF+yuEQ2XTlHKX64wedWfdK4pzFiaisqVGjlKgP8o/I
	 7inczLCW3S62SvIZkRh+n2u8O86y4nyedUI+7nVmC6i4lxpn7PChC3Vinn9rvLYYRTllQ
	 FNrqbBzr0MhXY+mmEtHDVpAqJTgMZAezlbG6eMmCMBg/MGQwYZW3WIQF9vMhVPn3wdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hoO0NPWi;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66463606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66463606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hoO0NPWi
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso4905995a12.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:58:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018330; x=1796623130;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdblJpJWKfrOSwWxYgUOIva4ST0Du0f5ga5iqv/vDQA=;
        b=IvW4BLb5m0oiORzCPteUxgR5nSJcV33umJMvApBkjq+Am8baqaLSEr0OIT3iRXjXN7
         IHmPwruiaoEj4m8JXW2kI/EDJFL+EGOk0yqBwGzlJrQLlHXxStkSH3B8j49e+BxOwAdh
         R4qaMSEpaAYNbZq6jtp55qim+VbDTgVuvxwoE4uN+5DfRC2Yr2wcMR/qkMjgaKDHKMvy
         niz3DYBPdBCXjKHzbYohOb6KfwdCvSThFiAH5TjvtFfX5+50t3UUKlK/+LIA8mv93MyU
         djc80g9uQ6rQz+N8rupIoFUxAvI+IYIKIyi6RykSriAaq2ZYaYgd24U7NJAzry8zrMmk
         F7Pg==
X-Gm-Message-State: APuU4Z8QzGro0rJulbrAYvh87hkxauBa68qoHh2BcGKGo5mTO9nqr8oI
	h9VF7Rr6SIq4MIAh5PPq7JiTG8YcJei/LmBc3VJzGKCOVc0FIzTAhh4wo5gxc4ARDn6ABpePXXJ
	kKa8jEwl//cqYDVJN8UCrZz137iv7Knv78sTB0wHunCljXrKznwnxuE5QfpLVxMXiZjvaBJW4uD
	m69LNEiXtkkiRWU41tefhOtejUEAhHR8YCLz8BMKmE+bK00PVouyul0Q+hwFvvpGQTE/7PqDdpR
	yyLLsSkcQ==
X-Gm-Gg: AZFdTZemPdwP+f45Qiop6nt1d8GVJqvOBqj509rcsikImsaXzG/hyXpv9hdQA8Dtnd7
	DAQlxm5dPzwLyW4QLiePnVDpzEAkA0Tyg++9DmYmwXcirpjeIOSa1bhlqnrPhHK0LbsYrYZcieO
	t6zUQ6//3hzTX4SQOjK+FM0EtmRRAKgskQPRn06Pf0LYUAo+/trSZSTk7mWoL1ZKwo8E8dczHXS
	PzcX1YLQDyTwTxqzIWiXKTToFtxVjQnFfV6C5xR/HMCKnnV9FppJuSgKnz5mx3ewqTKpjKNwm4V
	RJXewCjrvNMWuwnWQsKkbcC5LEc7DFYXpWvMxdoGKPZnVZ1P57oRGd9ozZoUCl9xw88dQPmKnqh
	oQaK0fMySocU+tV+loI9WQOGzQKBcpTKHYbrH0pjWFm+EtA8t/gpJ3Im5csXd8lFRlXZ+htH+1d
	7HorfpDsq7ZhHzV+Ui0awxHUBi6afqRsz4CUs6
X-Received: by 2002:a17:90a:d2c6:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b41c57565emr35789473a91.0.1796018329724;
        Sun, 29 Nov 2026 21:58:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac84fd5sm22160509a91.2.2026.11.29.21.58.49
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:58:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so7141185eec.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796018328; x=1796623128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdblJpJWKfrOSwWxYgUOIva4ST0Du0f5ga5iqv/vDQA=;
        b=hoO0NPWi+xIwzIifOz7DJ/ML+uoIHdnwLPIlipt6J4TuLwTfIhNzFyl9Dhwc/mjz+Q
         wJ/Zz6rQ0qY7Ef0dQZuHenzcsZ3S7ANy8x/65eJcr2LRIu137XBz06gSU53CwV0cTD34
         ZVg4N+Vp+zJbV0jhTG6zd4nYGMVqaQC/0BJ5A=
X-Received: by 2002:a05:7022:f516:b0:143:26cf:8615 with SMTP id a92af1059eb24-1b5568ded03mr27620874c88.25.1796018327930;
        Sun, 29 Nov 2026 21:58:47 -0800 (PST)
X-Received: by 2002:a05:7022:f516:b0:143:26cf:8615 with SMTP id a92af1059eb24-1b5568ded03mr27620852c88.25.1796018327149;
        Sun, 29 Nov 2026 21:58:47 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm111911159c88.14.2026.11.29.21.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:58:46 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v11 10/10] bnge: add cpu_rmap support for IRQ affinity
Date: Mon, 30 Nov 2026 11:27:36 +0530
Message-ID: <20261130055736.2306367-11-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261130055736.2306367-1-vikas.gupta@broadcom.com>
References: <20261130055736.2306367-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

When CONFIG_RFS_ACCEL is enabled, allocate and populate a cpu_rmap
for the RX IRQ vectors so that the kernel's aRFS infrastructure can
correctly map flows to the RX queues serviced by the nearest CPU.

This ensures that NTUPLE rules created by the kernel steer packets
to the optimal queue based on CPU/IRQ affinity.

Also, This is the patch that turns aRFS on. Before it dev->rx_cpu_rmap
was never set, so set_rps_cpu() took its early exit and
bnge_rx_flow_steer() from the previous patch was never called.
A failed rmap allocation does not fail the open; aRFS stays off.
If adding an IRQ to the rmap fails for one ring, aRFS is turned off
for all rings, because a later ring would otherwise take the free slot
and map to the wrong RX queue.

NQ0 is requested at probe, before the rmap exists, and is not one of
the open NQs that bnge_request_irq() loops over. Add its vector to the
rmap first, so that the index of every vector in the rmap is its RX
ring index. Otherwise each vector lands one slot too low, and aRFS
steers a flow to the wrong RX queue.

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 186 +++++++++++++++++-
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |   8 +
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |   8 +
 3 files changed, 199 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index de7320521a3e..d336c0f580b6 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -6,6 +6,7 @@
 #include <linux/dmapool.h>
 #include <linux/delay.h>
 #include <linux/errno.h>
+#include <linux/irq.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
 #include <linux/pci.h>
@@ -18,6 +19,7 @@
 #include <net/ip.h>
 #include <linux/skbuff.h>
 #include <net/page_pool/helpers.h>
+#include <linux/cpu_rmap.h>
 
 #include "bnge.h"
 #include "bnge_hwrm.h"
@@ -2539,10 +2541,28 @@ static int bnge_setup_interrupts(struct bnge_net *bn)
 {
 	struct net_device *dev = bn->netdev;
 	struct bnge_dev *bd = bn->bd;
+	int rc;
 
 	bnge_setup_msix(bn);
 
-	return netif_set_real_num_queues(dev, bd->tx_nr_rings, bd->rx_nr_rings);
+	rc = netif_set_real_num_queues(dev, bd->tx_nr_rings, bd->rx_nr_rings);
+	if (rc)
+		return rc;
+
+#ifdef CONFIG_RFS_ACCEL
+	if (bn->priv_flags & BNGE_NET_EN_NTUPLE) {
+		struct cpu_rmap *rmap = alloc_irq_cpu_rmap(bd->rx_nr_rings);
+
+		if (!rmap)
+			netdev_warn(dev, "Unable to allocate the CPU rmap, aRFS disabled\n");
+		/* Publish under rmap_lock: the NQ0 notifier reads it. */
+		mutex_lock(&bn->rmap_lock);
+		dev->rx_cpu_rmap = rmap;
+		mutex_unlock(&bn->rmap_lock);
+	}
+#endif
+
+	return rc;
 }
 
 static void bnge_hwrm_resource_free(struct bnge_net *bn, bool close_path)
@@ -2552,14 +2572,140 @@ static void bnge_hwrm_resource_free(struct bnge_net *bn, bool close_path)
 	bnge_hwrm_stat_ctx_free(bn);
 }
 
+#ifdef CONFIG_RFS_ACCEL
+/* The aRFS cpu_rmap is indexed by RX ring number. The affinity notifier updates
+ * the rmap entry of a ring whenever the affinity of its IRQ changes, and
+ * bnge_nq0_seed_cpu_rmap() writes the first entry of ring 0 at open. The
+ * notifier does not touch @cpu_mask, which only holds the affinity hint of the
+ * IRQ. bn->rmap_lock orders both writers against each other and against
+ * bnge_free_cpu_rmap() tearing the rmap down, which matters because NQ0's
+ * notifier is persistent (probe to remove) and can fire while the interface is
+ * down.
+ */
+static void bnge_irq_affinity_notify(struct irq_affinity_notify *notify,
+				     const cpumask_t *mask)
+{
+	struct bnge_irq *irq = container_of(notify, struct bnge_irq,
+					    affinity_notify);
+	struct bnge_net *bn = irq->bn;
+	struct cpu_rmap *rmap;
+	int rc;
+
+	mutex_lock(&bn->rmap_lock);
+	rmap = bn->netdev->rx_cpu_rmap;
+	if (rmap && irq->ring_nr < bn->bd->rx_nr_rings) {
+		rc = cpu_rmap_update(rmap, irq->ring_nr, mask);
+		if (rc)
+			netdev_warn(bn->netdev,
+				    "aRFS rmap update failed: %d\n", rc);
+	}
+	mutex_unlock(&bn->rmap_lock);
+}
+
+static void bnge_irq_affinity_release(struct kref *ref)
+{
+	/* The bnge_irq and its notifier are owned by irq_tbl, nothing to do. */
+}
+
+static void bnge_register_irq_notifier(struct bnge_net *bn,
+				       struct bnge_irq *irq)
+{
+	struct irq_affinity_notify *notify = &irq->affinity_notify;
+	int rc;
+
+	irq->bn = bn;
+	notify->irq = irq->vector;
+	notify->notify = bnge_irq_affinity_notify;
+	notify->release = bnge_irq_affinity_release;
+	rc = irq_set_affinity_notifier(irq->vector, notify);
+	if (rc)
+		netdev_warn(bn->netdev,
+			    "Set affinity notifier failed, IRQ = %d: %d\n",
+			    irq->vector, rc);
+}
+
+static void bnge_release_irq_notifier(struct bnge_irq *irq)
+{
+	/* Cancels any pending notify work, so it cannot touch the rmap after
+	 * this returns.
+	 */
+	irq_set_affinity_notifier(irq->vector, NULL);
+}
+
+/* set_rps_cpu() reads rx_cpu_rmap under rcu_read_lock(). Hide the pointer so
+ * that new readers do not see it, wait for the readers that already loaded it,
+ * and serialise against the affinity notifier via rmap_lock before the rmap is
+ * freed. set_rps_cpu() loads the pointer twice with plain loads, so a reader
+ * that is between the two loads is not covered; that has to be fixed in the
+ * core.
+ */
+static void bnge_free_cpu_rmap(struct bnge_net *bn)
+{
+	struct cpu_rmap *rmap;
+
+	mutex_lock(&bn->rmap_lock);
+	rmap = bn->netdev->rx_cpu_rmap;
+	WRITE_ONCE(bn->netdev->rx_cpu_rmap, NULL);
+	mutex_unlock(&bn->rmap_lock);
+
+	if (!rmap)
+		return;
+
+	synchronize_net();
+	free_irq_cpu_rmap(rmap);
+}
+
+static void bnge_nq0_seed_cpu_rmap(struct bnge_net *bn)
+{
+	const struct cpumask *mask;
+	unsigned int vector;
+	u16 map_idx;
+	int rc;
+
+	map_idx = bn->nq0->nq_ring.ring_struct.map_idx;
+	vector = bn->bd->irq_tbl[map_idx].vector;
+	mask = irq_get_affinity_mask(vector);
+
+	mutex_lock(&bn->rmap_lock);
+	if (bn->netdev->rx_cpu_rmap && mask) {
+		rc = cpu_rmap_update(bn->netdev->rx_cpu_rmap, 0, mask);
+		if (rc)
+			netdev_warn(bn->netdev,
+				    "aRFS rmap seed failed: %d\n", rc);
+	}
+	mutex_unlock(&bn->rmap_lock);
+}
+#else
+static void bnge_register_irq_notifier(struct bnge_net *bn,
+				       struct bnge_irq *irq)
+{
+}
+
+static void bnge_release_irq_notifier(struct bnge_irq *irq)
+{
+}
+
+static void bnge_free_cpu_rmap(struct bnge_net *bn)
+{
+}
+
+static void bnge_nq0_seed_cpu_rmap(struct bnge_net *bn)
+{
+}
+#endif
+
 static void bnge_nq_free_irq(struct bnge_net *bn, struct bnge_napi *bnapi)
 {
 	int map_idx = bnapi->nq_ring.ring_struct.map_idx;
 	struct bnge_irq *irq = &bn->bd->irq_tbl[map_idx];
 
 	if (irq->requested) {
+		/* Drop the affinity notifier before freeing the IRQ and the
+		 * rmap.
+		 */
+		bnge_release_irq_notifier(irq);
 		if (irq->have_cpumask) {
-			irq_set_affinity_hint(irq->vector, NULL);
+			irq_update_affinity_hint(irq->vector, NULL);
 			free_cpumask_var(irq->cpu_mask);
 			irq->have_cpumask = 0;
 		}
@@ -2583,6 +2729,16 @@ static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_napi *bnapi)
 		return rc;
 
 	irq->requested = 1;
+	irq->ring_nr = bnapi->index;
+
+	/* The affinity notifier keeps the aRFS rmap entry of this ring
+	 * current. It does not use cpu_mask, so install it independent of
+	 * the allocation of the hint mask below. NQ0 is requested at probe,
+	 * when it has no rx_ring yet, and its notifier must exist from then
+	 * on.
+	 */
+	if (bnapi->rx_ring || bnapi == bn->nq0)
+		bnge_register_irq_notifier(bn, irq);
 
 	if (zalloc_cpumask_var(&irq->cpu_mask, GFP_KERNEL)) {
 		int numa_node = dev_to_node(&bd->pdev->dev);
@@ -2590,9 +2746,12 @@ static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_napi *bnapi)
 		irq->have_cpumask = 1;
 		cpumask_set_cpu(cpumask_local_spread(bnapi->index, numa_node),
 				irq->cpu_mask);
-		if (irq_set_affinity_hint(irq->vector, irq->cpu_mask))
+		if (irq_set_affinity_and_hint(irq->vector, irq->cpu_mask))
 			bnge_warn(bd, "Set affinity failed, IRQ = %d\n",
 				  irq->vector);
+	} else {
+		bnge_warn(bd, "No affinity hint mask, IRQ = %d\n",
+			  irq->vector);
 	}
 	return 0;
 }
@@ -2602,8 +2761,14 @@ static void bnge_free_irq(struct bnge_net *bn)
 	struct bnge_dev *bd = bn->bd;
 	int i;
 
+	/* Release the open NQ notifiers (and their IRQs) before the rmap, so no
+	 * notify work can reference it while it is freed. NQ0's notifier is
+	 * persistent and is serialised against the free via rmap_lock instead.
+	 */
 	bnge_for_each_open_nq(i, bd)
 		bnge_nq_free_irq(bn, bn->bnapi[i]);
+
+	bnge_free_cpu_rmap(bn);
 }
 
 static int bnge_request_irq(struct bnge_net *bn)
@@ -2616,6 +2781,14 @@ static int bnge_request_irq(struct bnge_net *bn)
 		netdev_err(bn->netdev, "bnge_setup_interrupts err: %d\n", rc);
 		return rc;
 	}
+
+	/* NQ0 is persistent (requested at probe) and is not one of the open NQs
+	 * below, so it is not re-requested here and its affinity is left
+	 * untouched. Seed the freshly allocated rmap entry of RX ring 0 from
+	 * the current affinity of NQ0.
+	 */
+	bnge_nq0_seed_cpu_rmap(bn);
+
 	bnge_for_each_open_nq(i, bd) {
 		rc = bnge_nq_request_irq(bn, bn->bnapi[i]);
 		if (rc)
@@ -3749,6 +3922,11 @@ int bnge_netdev_alloc(struct bnge_dev *bd, int max_irqs)
 	bn->netdev = netdev;
 	bn->bd = bd;
 
+	/* Must be ready before bnge_nq0_init() requests NQ0's IRQ, whose
+	 * affinity notifier takes this lock.
+	 */
+	mutex_init(&bn->rmap_lock);
+
 	netdev->min_mtu = ETH_ZLEN;
 	netdev->max_mtu = bd->max_mtu;
 
@@ -3885,6 +4063,7 @@ int bnge_netdev_alloc(struct bnge_dev *bd, int max_irqs)
 err_free_workq:
 	destroy_workqueue(bn->bnge_pf_wq);
 err_netdev:
+	mutex_destroy(&bn->rmap_lock);
 	free_netdev(netdev);
 	bd->netdev = NULL;
 	return rc;
@@ -3913,6 +4092,7 @@ void bnge_netdev_free(struct bnge_dev *bd)
 
 	bnge_free_port_stats(bn);
 
+	mutex_destroy(&bn->rmap_lock);
 	free_netdev(netdev);
 	bd->netdev = NULL;
 }
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
index 73879ba7f129..15d4d5695236 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
@@ -6,6 +6,7 @@
 
 #include <linux/bnge/hsi.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/mutex.h>
 #include <linux/refcount.h>
 #include <linux/u64_stats_sync.h>
 #include <net/netdev_queues.h>
@@ -395,6 +396,13 @@ struct bnge_net {
 	 * lock instead.
 	 */
 	spinlock_t		ntp_fltr_lock;
+
+	/* Serialises aRFS cpu_rmap updates (IRQ affinity notifier, NQ0 seed)
+	 * against the creation and teardown of the rmap. Needed because NQ0's
+	 * notifier is persistent (probe to remove) and can fire while the
+	 * interface is down and the rmap is being freed.
+	 */
+	struct mutex		rmap_lock;
 };
 
 #define BNGE_DEFAULT_RX_RING_SIZE	511
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
index 99354ebbe911..be9e753babc8 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
@@ -4,6 +4,7 @@
 #ifndef _BNGE_RESC_H_
 #define _BNGE_RESC_H_
 
+#include <linux/interrupt.h>
 #include "bnge_netdev.h"
 #include "bnge_rmem.h"
 
@@ -61,6 +62,13 @@ struct bnge_irq {
 	u8		have_cpumask:1;
 	char		name[IFNAMSIZ + BNGE_IRQ_NAME_EXTRA];
 	cpumask_var_t	cpu_mask;
+	/* aRFS IRQ affinity notifier state. @cpu_mask above only holds the
+	 * affinity hint of the IRQ. @bn and @ring_nr are used by the notifier:
+	 * @ring_nr is the RX ring (and rmap) index this vector serves.
+	 */
+	struct bnge_net	*bn;
+	int		ring_nr;
+	struct irq_affinity_notify affinity_notify;
 };
 
 int bnge_reserve_rings(struct bnge_dev *bd);
-- 
2.52.0

