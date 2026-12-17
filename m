Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546230;
	b=q5rWt/Onhw1OOVabNDJGceIBfNt/Y9ODp/0CGhPGzDQweJ3K0r0UdTY8lcVuuQ4IwdnJ
	 fU875j8Y67Dpwt18Q7DAjMT9dvhDuGG6yCSbQtJ9ILzEpiPn8eyKZkSQg5AGs57jTOw2D
	 rpn9nj3gpE/v1ah3F03tc4sDfH3a0iAfAxfq4CtA4REo68DoiWQ9BFwio9BuZBZMpn6ED
	 Wo91GDXQNpB557O33DYa23BbaEPvl2EqNTwZjeo6mvOxDnDw1DnDxhaxD6GikmpVAeNle
	 PjqM4nnzJhrmvd9Ey68sy7Z5gs/nHO013bB1Jbh1qMGqWvxPOBl5e/BYx+V+4g1LJzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bzn4Vko9oh2rMFoT2N2WlvthwxmVHHkUO67Eeom1qgM=;
	b=OcjdM8Mz7XXIFvizLYVbh1uzp/ExwaBQJ8uHOTh/mHiJWPYg8BCoXEA41i9Cr8TKc6z7
	 kpkbywWaJ4pUsTPmzSea99W+WdI78BWZhgi1iip4KzA22AdeNliG1AW3Vo1rg2/lwHQBv
	 l290yHu1RhqDgHdvh1oT0pIQIptyTG4StlT0JzPOH2iljvADTrB1nf2g9F1/aAzTJhs4s
	 6CNXtwmj854iL2WW8WbbJsDYpYqAMhAFJAMCOgE2AG/ezAM1OI7lolzbLunJl4BRWp+6z
	 a4XflJ9gh2GKmV5duVDR2fRlF0iOdc1IaKC2Wr+sZ2jZDNjN9EpHlWjo3uAfQTJa4GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ERgdK7CH;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACD6606A69C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACD6606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ERgdK7CH
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f53522770cso10135605ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797546229; x=1798151029; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bzn4Vko9oh2rMFoT2N2WlvthwxmVHHkUO67Eeom1qgM=;
        b=ERgdK7CHXfzbfsCGQtdu98R/PO28bfFLdABxVDow36AysKMzIiSYdfeXk6vT1avFv2
         v4u0SbghxBc+BW0aV75pc69Ywmx/8CIU6bZYakrgwA1xQkMrQFnCOpv2NEKHY/HJZvaj
         Kz3rsm15lFEct/FlYxk6l6C9RDj532HC3T0jNp7uC2iDIIUeUocVaT+zoPzh00bGMmeC
         DyJLsyrxq8x4hGKQsyQigkJBJnrP6Eh6y52P8sM4SjwGsYpdwPJJXeJL1Nad83IvOHEi
         HsvUEeHV1Fx31FTHcsu0EE15FZ6KwwQUnOC0vsgDSMuiLLBe/6Rp+Hd7IRaPb8a7hsJ5
         bPgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546229; x=1798151029;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzn4Vko9oh2rMFoT2N2WlvthwxmVHHkUO67Eeom1qgM=;
        b=dQbdfMU2HdD30WHL4axZXz6BU20tjXzPk8cXzgr4mlOpXMTIy91yiIK6SVAbp5a5QO
         +BDSwc6dEDR/0LXUfVZqkQMyOwwgeCcJI6jmMt7wpTGoMGLi1zzQ2BYrt5Ju+eGCmyoe
         HYDmcvurVp7nRqi8CMaqCyfL39DJOspsHCP8zfCt7B+6hbpjAzhX/CBjGAjn3lc/nxuX
         fxRMUPCx2zY/7ReqEQYCwUvJS3NXV1JryDPf7cxlsooj+++bjvJ86Jsr98+nsXVppREd
         EZuo7cXlB6lp/OpZhyH+MOKgbxeudNYZXbF3bYgzDvhQFoOiD/3F5MQvw9cpxKEBBL3d
         533w==
X-Gm-Message-State: AB4q+uEQ1mZQlh3jZDnIpjQu35Dm3qi+trUlo9Hq4H1sro0Wai72IGUq
	t0rnILJxXR00+q9goUgybXNQokMozdrvdMc9qK+uIZ/WmrLkDre8JA3C3uMxjidFFDX/gNl3hRR
	Agx/fDE4AGbh/b9DRpNktJF0zE9jx68i9voSHsOcBYwePDVdm3zLwudXkO1r9gBeVxB5DeUGb9S
	HNFJI25Q7PqE8oOI/354LFY3ElteISDHgnGj3XwEGRefkpicuw9RWk8BZne/ll/60=
X-Received: from plbkh4.prod.google.com ([2002:a17:903:644:b0:2f4:1500:9ada])
 (user=hramamurthy job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:384c:b0:2f4:fedf:62bc with SMTP id d9443c01a7336-2f54927302emr29292105ad.50.1797546228901;
 Thu, 17 Dec 2026 14:23:48 -0800 (PST)
Date: Thu, 17 Dec 2026 22:23:36 +0000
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
Message-ID: <20261217222336.3587200-7-hramamurthy@google.com>
Subject: [PATCH net-next 6/6] gve: set up a mailbox task to clean messages
 from the mbx queue
From: Harshitha Ramamurthy <hramamurthy@google.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ziweixiao@google.com, willemb@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, maolson@google.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a delayed work item that polls the mailbox RX queue and cleans
completed messages. A later patch will introduce support for interrupt
mode. Polling mode is only used for the initial messages until
the mailbox message processing switches to interrupt mode.

The work runs on a dedicated workqueue. The workqueue and the work
item are created in gve_mbx_init() and live as long as the mailbox.
The work is enabled by gve_mbx_start() once the queues are enabled,
and disabled by gve_mbx_stop() before the device is reset, so it
cannot run while the mailbox is stopped.

gve_mbx_clean_rx_ring() is only called from this work item, which
never runs concurrently with itself, so it needs no locking.

Co-developed-by: Joshua Washington <joshwash@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
---
 drivers/net/ethernet/google/gve/gve_mailbox.c | 56 +++++++++++++++++--
 drivers/net/ethernet/google/gve/gve_mailbox.h |  6 ++
 drivers/net/ethernet/google/gve/gve_main.c    |  8 ++-
 3 files changed, 62 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
index 4992dda93b26..c8877d65d8cd 100644
--- a/drivers/net/ethernet/google/gve/gve_mailbox.c
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.c
@@ -339,7 +339,10 @@ static void gve_mbx_process_resp_completion(struct gve_mailbox *mailbox,
 	spin_unlock(&mailbox->lock);
 }
 
-static void __maybe_unused gve_mbx_clean_rx_ring(struct gve_mailbox *mailbox)
+/* Only called from gve_mbx_task(). A work item never runs concurrently
+ * with itself, so no locking is needed.
+ */
+static void gve_mbx_clean_rx_ring(struct gve_mailbox *mailbox)
 {
 	struct gve_mbx_queue *mbx_rx = &mailbox->mbx_rx;
 	u16 ntc = mbx_rx->next_to_clean;
@@ -386,6 +389,17 @@ static void __maybe_unused gve_mbx_clean_rx_ring(struct gve_mailbox *mailbox)
 	gve_mbx_post_rx_bufs(mailbox);
 }
 
+static void gve_mbx_task(struct work_struct *work)
+{
+	struct gve_mailbox *mailbox = container_of(work, struct gve_mailbox,
+						   task.work);
+
+	gve_mbx_clean_rx_ring(mailbox);
+
+	queue_delayed_work(mailbox->wq, &mailbox->task,
+			   msecs_to_jiffies(1));
+}
+
 static void gve_mbx_free_bufs(struct gve_mailbox *mailbox,
 			      struct gve_dma_mem *bufs, u16 count)
 {
@@ -543,13 +557,18 @@ static int gve_pf_reset(struct pci_dev *pdev, void __iomem *reg_bar0)
  * gve_mbx_stop - stop the mailbox and reset the device
  * @mailbox: mailbox to stop
  *
- * Resets the device so that it no longer accesses the rings. Safe to call
- * on an already stopped mailbox.
+ * Stops the mailbox task and resets the device so that it no longer
+ * accesses the rings. Safe to call on an already stopped mailbox, in
+ * which case only the device reset is repeated.
  *
  * Return: 0, or the error from the device reset.
  */
 int gve_mbx_stop(struct gve_mailbox *mailbox)
 {
+	if (mailbox->started) {
+		disable_delayed_work_sync(&mailbox->task);
+		mailbox->started = false;
+	}
 	return gve_pf_reset(mailbox->pdev, mailbox->reg_bar0);
 }
 
@@ -560,16 +579,23 @@ int gve_mbx_stop(struct gve_mailbox *mailbox)
  * Re-initializes the existing rings and enables the queues. Must only
  * be called on a stopped mailbox.
  *
- * Return: 0.
+ * Return: 0 on success, -EBUSY if the mailbox is already started.
  */
 int gve_mbx_start(struct gve_mailbox *mailbox)
 {
+	if (WARN_ON(mailbox->started))
+		return -EBUSY;
+
 	gve_mbx_reset_queue(&mailbox->mbx_tx);
 	gve_mbx_reset_queue(&mailbox->mbx_rx);
 	gve_mbx_post_rx_bufs(mailbox);
 
 	gve_mbx_enable_queue(&mailbox->mbx_tx, 0);
 	gve_mbx_enable_queue(&mailbox->mbx_rx, mailbox->mbx_rx.ring_size - 1);
+
+	mailbox->started = true;
+	enable_delayed_work(&mailbox->task);
+	queue_delayed_work(mailbox->wq, &mailbox->task, 0);
 	return 0;
 }
 
@@ -592,6 +618,9 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
 	mailbox->pdev = pdev;
 	mailbox->reg_bar0 = reg_bar0;
 	spin_lock_init(&mailbox->lock);
+	INIT_DELAYED_WORK(&mailbox->task, gve_mbx_task);
+	/* The task is disabled whenever the mailbox is stopped */
+	disable_delayed_work(&mailbox->task);
 
 	mailbox->buf_pool = dma_pool_create("gve_mbx", &pdev->dev,
 					    GVE_MBX_BUF_SIZE, GVE_MBX_BUF_SIZE,
@@ -599,10 +628,18 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
 	if (!mailbox->buf_pool)
 		return -ENOMEM;
 
+	mailbox->wq = alloc_ordered_workqueue("gve-mbx-%s", 0,
+					      pci_name(pdev));
+	if (!mailbox->wq) {
+		dev_err(&pdev->dev, "Failed to allocate mailbox workqueue\n");
+		err = -ENOMEM;
+		goto destroy_buf_pool;
+	}
+
 	err = gve_mbx_alloc_rings(mailbox);
 	if (err) {
 		dev_err(&pdev->dev, "Failed to alloc mailbox queues\n");
-		goto destroy_buf_pool;
+		goto destroy_wq;
 	}
 
 	/* The device must be reset before the mailbox is started */
@@ -618,6 +655,8 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
 
 free_rings:
 	gve_mbx_free_rings(mailbox);
+destroy_wq:
+	destroy_workqueue(mailbox->wq);
 destroy_buf_pool:
 	dma_pool_destroy(mailbox->buf_pool);
 	return err;
@@ -632,7 +671,12 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
  */
 void gve_mbx_teardown(struct gve_mailbox *mailbox)
 {
-	if (WARN_ON(gve_mbx_stop(mailbox)))
+	int err = gve_mbx_stop(mailbox);
+
+	destroy_workqueue(mailbox->wq);
+
+	/* If reset failed, leak ring memory to avoid DMA use-after-free */
+	if (err)
 		return;
 
 	gve_mbx_free_rings(mailbox);
diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.h b/drivers/net/ethernet/google/gve/gve_mailbox.h
index ebd669201c6a..ab8e2e415978 100644
--- a/drivers/net/ethernet/google/gve/gve_mailbox.h
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.h
@@ -165,6 +165,12 @@ struct gve_mailbox {
 	/* Protects msg_pool and serializes senders on mbx_tx */
 	spinlock_t lock;
 	struct gve_mbx_msg_pool msg_pool;
+	struct workqueue_struct *wq;
+	struct delayed_work task;
+	/* True between gve_mbx_start() and gve_mbx_stop(), which are
+	 * serialized by the caller. The task is enabled only while set.
+	 */
+	bool started;
 };
 
 static_assert(sizeof(struct gve_mbx_desc) == 32);
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index f8acab25f872..d524634b389d 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -3143,6 +3143,9 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (mailbox)
 		WRITE_ONCE(mailbox->priv, NULL);
 	disable_work_sync(&priv->service_task);
+	/* Stop the mailbox work before priv goes away */
+	if (mailbox)
+		gve_mbx_stop(mailbox);
 	destroy_workqueue(priv->gve_wq);
 
 abort_with_netdev:
@@ -3176,14 +3179,15 @@ static void gve_remove(struct pci_dev *pdev)
 	unregister_netdev(netdev);
 	disable_work_sync(&priv->service_task);
 	gve_teardown_device(priv);
-	destroy_workqueue(priv->gve_wq);
-	priv->ctrl_ops->unmap_db_bar(priv);
 
 	if (mailbox) {
 		WRITE_ONCE(mailbox->priv, NULL);
 		gve_mbx_teardown(mailbox);
 	}
 
+	destroy_workqueue(priv->gve_wq);
+	priv->ctrl_ops->unmap_db_bar(priv);
+
 	free_netdev(netdev);
 	kfree(mailbox);
 	pci_iounmap(pdev, reg_bar);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

