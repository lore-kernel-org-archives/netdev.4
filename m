Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546225;
	b=L7e/eJ098G5FDqwfLlxHh4RM9eCeyGf0xZ+hOcazbwwimVkQTW6SrS/xM6tRcOJtB+1C
	 OC+0CT0r2SEobqn2xE3s7OkSbsFfiSpH37kpHmcw2/JFXTOG0xPNWP5nqxx79G+lu1Zja
	 W8QqUfyeCBBq0e67zYUQysNsx91PcQ9KwP7RF2Zh29z3T1z26ve0JmRWg/tSX3OVkRhns
	 mTmpQrpx2QdXsdHGMvFrYDEnFVfQLg+4ZH8BAMwJTtevXca39V5FNiNZ/CJk/2akv4PcA
	 2rf8tHvhv1NlX/8qx+TJLWspc0xqVnsxOt0AlYmLdAyoWNWWzOBDT4EVs++avQtNupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=fNKewzpBTKUte+b6KSmgLEViSvfoxhp0ZN017ELAFAU=;
	b=D/a9flz6icU0IYrY5KNFX9agKQ/gnYBsEGueEKBByuygCwYx7YTpyh0ylYoIagaRIhBA
	 vrczrul+pAPjTdPQYaSpap1GCved8s+GKR8UcPflTsXwlXhTAYBpiO3u0RjUOSVKIWxJF
	 dgyPFTMylnOD7mgoOA0A1Vn7dqzn7OyICVj+8oh2Od61iKtpoRzplpMjTEi5fPn7reM/0
	 fQ5xIDx5X7Xdu341W1m/0l0njaiSWKTq8JGmneX3CryBDbV8htqoAcja9skCRLmb9uoe/
	 gJr04QHV54Jo5A3klEc6wqBkPIgZbmGBpmTwlgP0aA/ti2bFtPrMYnMjRyXise/rr8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmLElfFO;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E643606A336
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E643606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmLElfFO
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b95f6de924so1298635a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797546224; x=1798151024; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fNKewzpBTKUte+b6KSmgLEViSvfoxhp0ZN017ELAFAU=;
        b=jmLElfFOp826p1tBD/IF9BM55avjK4n353zirQnR/OnevAN2WJDIyuNWpu0OqDFKJa
         ppg9DJHAv6LRzWE1fXg8Qt9Mp2zFvsLwzuYJia3BElLhyR7JvRRh5Ij4DnJnKfxHGgGy
         5mINiAjS5JT1b4rcKdbcpf0nCS+rJA0rdNtqFp098+eW0ygYAb3mXIOOaPq3aL3kH/sV
         Jk0JWLmmyOj+a+ExigFQMZKowCFlLDeyXusyUpUkWwezBDDAdmxrfFyhpxvM5EeWgqbh
         a4iY5hvwIIyy7XRXCYKWrQMeWFWDtA8P41j4MrQ8sczhnAHUeNaKK2bnilMyNhroC43q
         GG5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546224; x=1798151024;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNKewzpBTKUte+b6KSmgLEViSvfoxhp0ZN017ELAFAU=;
        b=Kr0m09d82tWm/zRvi0FhMs5/UHEvIq5i+SVdxaNZOuM+EwxYcDHEu/YnHryyanL8JD
         KUULNk6WLfD59nKqCLCkhltRM2n9BY9tsuGj4YDIpdRNAO/iHfZXl5Pxey0eWlgS7qEX
         Nv074eEbDbrkB7zP3CZosq4eOMsvgBVLR0qavksiuyBywK9KOng/4k0+Ti8+S6IphLHP
         V0NZ5MGO4616O88u8YDtOpxK8OrjH6PR1gr3MDsnnSDodboGrinzYIRwqfX676jY6jd/
         7Kyc6YPXnVCEzxu2mqHxQT4HmliKvuqTEf4PjQrljPmTZqM/QvEReoeSZHCkFXXrcRga
         SUgw==
X-Gm-Message-State: AB4q+uGxFGTqIt49y+ukPGoHzx+1dphZwfIsAfGz68wEwk9lS0Cqmk+E
	3Ihxlji3oj/MwMgcCSbofVxYFt8NPy4gUaoP69SurhsfHlGQlB+upwTckQZZFH6lWpwkOi9z5Ps
	vC0YqaTMuPEhtatrrglVJiLSaLsBjGJiweJg9qJT+gLyO63CE73Oi/8nVBtHxl+5XWpKawtWIBx
	wc3OVdV8oSUuBYdoEBThdWGk/1Pb5l2/X9fNwQtt6+WJJJOHCNBTplorBsyttgAy4=
X-Received: from pjza3.prod.google.com ([2002:a17:90a:e203:b0:3b9:357e:f3a3])
 (user=hramamurthy job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4cca:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b98f672fedmr92028a91.15.1797546224070;
 Thu, 17 Dec 2026 14:23:44 -0800 (PST)
Date: Thu, 17 Dec 2026 22:23:34 +0000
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
Message-ID: <20261217222336.3587200-5-hramamurthy@google.com>
Subject: [PATCH net-next 4/6] gve: add logic to receive mbx messages
From: Harshitha Ramamurthy <hramamurthy@google.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ziweixiao@google.com, willemb@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, maolson@google.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add relevant defines and status codes for RX message processing.
gve_mbx_clean_rx_ring() is the routine which will get hooked up
to processing responses for sent messages. It cleans all completed
descriptors and then gve_mbx_post_rx_bufs() recycles RX buffers.

When the device responds with a unrecoverable mailbox error, the
driver needs to schedule a reset. So:
1) store a priv back-pointer in struct gve_mailbox so
   gve_mbx_process_err_resp() can schedule a device reset.
2) a mailbox error can schedule a device reset as soon as it has the
   priv back-pointer in probe, so allocate gve_wq and initialize the
   service task before setting mailbox->priv in probe.

Reviewed-by: Willem de Bruijn <willemb@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
---
 drivers/net/ethernet/google/gve/gve_mailbox.c | 62 +++++++++++++++++++
 drivers/net/ethernet/google/gve/gve_mailbox.h | 33 ++++++++++
 drivers/net/ethernet/google/gve/gve_main.c    | 62 +++++++++++--------
 3 files changed, 132 insertions(+), 25 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
index bb95e11810eb..81ec909e0750 100644
--- a/drivers/net/ethernet/google/gve/gve_mailbox.c
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.c
@@ -66,6 +66,68 @@ static void gve_mbx_post_rx_bufs(struct gve_mailbox *mailbox)
 	iowrite32(ntp, &mbx_rx->reg->queue_tail);
 }
 
+static void gve_mbx_process_err_resp(struct gve_mailbox *mailbox,
+				     u16 retval, u32 opcode)
+{
+	struct gve_priv *priv;
+
+	dev_err_ratelimited(&mailbox->pdev->dev,
+			    "Mailbox error 0x%04x for opcode 0x%x\n",
+			    retval, opcode);
+
+	/* GVE_MBX_STATUS_UNAVAILABLE_ERROR means that the device is in
+	 * an unrecoverable state. Trigger reset, unless one is already
+	 * running.
+	 */
+	priv = READ_ONCE(mailbox->priv);
+	if (retval == GVE_MBX_STATUS_UNAVAILABLE_ERROR && priv &&
+	    !gve_get_reset_in_progress(priv))
+		gve_schedule_reset(priv);
+}
+
+static void __maybe_unused gve_mbx_clean_rx_ring(struct gve_mailbox *mailbox)
+{
+	struct gve_mbx_queue *mbx_rx = &mailbox->mbx_rx;
+	u16 ntc = mbx_rx->next_to_clean;
+	u16 cleaned = 0;
+
+	/* The slot at next_to_post is not posted to the device, so this
+	 * cleans at most ring_size - 1 descriptors.
+	 */
+	while (ntc != mbx_rx->next_to_post) {
+		struct gve_mbx_desc *recv_desc;
+		u32 opcode;
+		u16 retval;
+
+		recv_desc = gve_mbx_get_desc(mbx_rx, ntc);
+
+		/* check if desc is marked as done */
+		if (!(le16_to_cpu(READ_ONCE(recv_desc->flags)) &
+		      GVE_MBX_FLAG_DD))
+			break;
+		/* Read the descriptor only after seeing DD */
+		dma_rmb();
+
+		retval = le16_to_cpu(recv_desc->cmd_retval);
+		opcode = le32_to_cpu(recv_desc->cmd_opcode);
+
+		/* check for error status code in response */
+		if (retval != GVE_MBX_STATUS_PASSED)
+			gve_mbx_process_err_resp(mailbox, retval, opcode);
+
+		ntc++;
+		if (ntc == mbx_rx->ring_size)
+			ntc = 0;
+		cleaned++;
+	}
+
+	if (!cleaned)
+		return;
+
+	mbx_rx->next_to_clean = ntc;
+	gve_mbx_post_rx_bufs(mailbox);
+}
+
 static void gve_mbx_free_bufs(struct gve_mailbox *mailbox,
 			      struct gve_dma_mem *bufs, u16 count)
 {
diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.h b/drivers/net/ethernet/google/gve/gve_mailbox.h
index e8530a184242..9f48496d13dd 100644
--- a/drivers/net/ethernet/google/gve/gve_mailbox.h
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.h
@@ -19,6 +19,7 @@
 #define GVE_MBX_RESET_TIMEOUT_US	(10 * USEC_PER_SEC)
 
 #define GVE_PF_MBX_RX_BASE		0x08400000
+#define GVE_PF_MBX_RX_LEN_M		GENMASK(12, 0)
 #define GVE_PF_MBX_TX_BASE		0x08400014
 
 #define GVE_MBX_Q_ENABLE_M		BIT(31)
@@ -26,10 +27,15 @@
 /* No. of descriptors in the MBX queue, max the HW supports is 1023 */
 #define GVE_MBX_RING_SIZE		64
 #define GVE_MBX_BUF_SIZE		4096
+#define GVE_MBX_CONTROL_PLANE		0x0801
 
+#define GVE_MBX_FLAG_DD_S		0
+#define GVE_MBX_FLAG_ERR_S		2
 #define GVE_MBX_FLAG_RD_S		10
 #define GVE_MBX_FLAG_BUF_S		12
 
+#define GVE_MBX_FLAG_DD			BIT(GVE_MBX_FLAG_DD_S)
+#define GVE_MBX_FLAG_ERR		BIT(GVE_MBX_FLAG_ERR_S)
 #define GVE_MBX_FLAG_RD			BIT(GVE_MBX_FLAG_RD_S)
 #define GVE_MBX_FLAG_BUF		BIT(GVE_MBX_FLAG_BUF_S)
 
@@ -53,6 +59,28 @@ struct gve_pf_mbx_registers {
 
 static_assert(sizeof(struct gve_pf_mbx_registers) == 20);
 
+enum gve_mbx_status {
+	GVE_MBX_STATUS_UNSET				= 0,
+	GVE_MBX_STATUS_PASSED				= 1,
+	GVE_MBX_STATUS_UNSUPPORTED_ERROR		= 0xFFEF,
+	GVE_MBX_STATUS_ABORTED_ERROR			= 0xFFF0,
+	GVE_MBX_STATUS_ALREADY_EXISTS_ERROR		= 0xFFF1,
+	GVE_MBX_STATUS_CANCELLED_ERROR			= 0xFFF2,
+	GVE_MBX_STATUS_DATA_LOSS_ERROR			= 0xFFF3,
+	GVE_MBX_STATUS_DEADLINE_EXCEEDED_ERROR		= 0xFFF4,
+	GVE_MBX_STATUS_FAILED_PRECONDITION_ERROR	= 0xFFF5,
+	GVE_MBX_STATUS_INTERNAL_ERROR			= 0xFFF6,
+	GVE_MBX_STATUS_INVALID_ARGUMENT_ERROR		= 0xFFF7,
+	GVE_MBX_STATUS_NOT_FOUND_ERROR			= 0xFFF8,
+	GVE_MBX_STATUS_OUT_OF_RANGE_ERROR		= 0xFFF9,
+	GVE_MBX_STATUS_PERMISSION_DENIED_ERROR		= 0xFFFA,
+	GVE_MBX_STATUS_UNAUTHENTICATED_ERROR		= 0xFFFB,
+	GVE_MBX_STATUS_RESOURCE_EXHAUSTED_ERROR		= 0xFFFC,
+	GVE_MBX_STATUS_UNAVAILABLE_ERROR		= 0xFFFD,
+	GVE_MBX_STATUS_UNIMPLEMENTED_ERROR		= 0xFFFE,
+	GVE_MBX_STATUS_UNKNOWN_ERROR			= 0xFFFF,
+};
+
 struct gve_mbx_queue {
 	struct gve_dma_mem desc_ring;
 	struct gve_pf_mbx_registers __iomem *reg;
@@ -83,6 +111,11 @@ struct gve_mbx_desc {
 
 struct gve_mailbox {
 	struct pci_dev *pdev;
+	/* Set by probe once the net_device exists and cleared before
+	 * it is freed. Asynchronous events and device resets are dropped
+	 * while it is NULL.
+	 */
+	struct gve_priv *priv;
 	void __iomem *reg_bar0;
 	struct gve_mbx_queue mbx_rx;
 	struct gve_mbx_queue mbx_tx;
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index ba5225a52688..f8acab25f872 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -2322,13 +2322,6 @@ static void gve_handle_status(struct gve_priv *priv, u32 status)
 
 static void gve_handle_reset(struct gve_priv *priv)
 {
-	/* A service task will be scheduled at the end of probe to catch any
-	 * resets that need to happen, and we don't want to reset until
-	 * probe is done.
-	 */
-	if (gve_get_probe_in_progress(priv))
-		return;
-
 	if (gve_get_do_reset(priv)) {
 		rtnl_lock();
 		netdev_lock(priv->dev);
@@ -2422,7 +2415,16 @@ static void gve_service_task(struct work_struct *work)
 {
 	struct gve_priv *priv = container_of(work, struct gve_priv,
 					     service_task);
-	const struct gve_ctrl_ops *ops = priv->ctrl_ops;
+	const struct gve_ctrl_ops *ops;
+
+	if (gve_get_probe_in_progress(priv))
+		return;
+
+	/* The probe routine can call service task before the ctrl_ops are set.
+	 * So, ensure ctrl ops are set only when probe is finished to avoid
+	 * null pointer dereference.
+	 */
+	ops = priv->ctrl_ops;
 
 	/* The device status register is only present in AdminQ mode */
 	if (!gve_is_mailbox_mode(priv))
@@ -3064,13 +3066,28 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	priv->ethtool_flags = 0x0;
 	priv->rx_cfg.packet_buffer_size = GVE_DEFAULT_RX_BUFFER_SIZE;
 	priv->max_rx_buffer_size = GVE_DEFAULT_RX_BUFFER_SIZE;
-	priv->mailbox = mailbox;
+
+	gve_set_probe_in_progress(priv);
+	priv->gve_wq = alloc_ordered_workqueue("gve", 0);
+	if (!priv->gve_wq) {
+		dev_err(&pdev->dev, "Could not allocate workqueue");
+		err = -ENOMEM;
+		goto abort_with_netdev;
+	}
+	INIT_WORK(&priv->service_task, gve_service_task);
+	INIT_WORK(&priv->stats_report_task, gve_stats_report_task);
+	spin_lock_init(&priv->stats_lock);
+
+	if (mailbox) {
+		priv->mailbox = mailbox;
+		WRITE_ONCE(mailbox->priv, priv);
+	}
 
 	err = gve_adminq_init(priv);
 	if (err) {
 		dev_err(&priv->pdev->dev,
 			"Failed to alloc admin queue: err=%d\n", err);
-		goto abort_with_netdev;
+		goto abort_with_wq;
 	}
 
 	priv->device_info.queue_format = GVE_QUEUE_FORMAT_UNSPECIFIED;
@@ -3085,22 +3102,12 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (err)
 		goto abort_with_adminq;
 
-	gve_set_probe_in_progress(priv);
-	priv->gve_wq = alloc_ordered_workqueue("gve", 0);
-	if (!priv->gve_wq) {
-		dev_err(&pdev->dev, "Could not allocate workqueue");
-		err = -ENOMEM;
-		goto abort_with_unmap_db_bar;
-	}
-	INIT_WORK(&priv->service_task, gve_service_task);
-	INIT_WORK(&priv->stats_report_task, gve_stats_report_task);
-	spin_lock_init(&priv->stats_lock);
 	priv->tx_cfg.max_queues = max_tx_queues;
 	priv->rx_cfg.max_queues = max_rx_queues;
 
 	err = gve_init_priv(priv);
 	if (err)
-		goto abort_with_wq;
+		goto abort_with_unmap_db_bar;
 
 	err = gve_setup_device(priv);
 	if (err) {
@@ -3126,15 +3133,18 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	disable_work_sync(&priv->service_task);
 	gve_teardown_device(priv);
 
-abort_with_wq:
-	destroy_workqueue(priv->gve_wq);
-
 abort_with_unmap_db_bar:
 	priv->ctrl_ops->unmap_db_bar(priv);
 
 abort_with_adminq:
 	gve_adminq_free(priv);
 
+abort_with_wq:
+	if (mailbox)
+		WRITE_ONCE(mailbox->priv, NULL);
+	disable_work_sync(&priv->service_task);
+	destroy_workqueue(priv->gve_wq);
+
 abort_with_netdev:
 	free_netdev(dev);
 
@@ -3169,8 +3179,10 @@ static void gve_remove(struct pci_dev *pdev)
 	destroy_workqueue(priv->gve_wq);
 	priv->ctrl_ops->unmap_db_bar(priv);
 
-	if (mailbox)
+	if (mailbox) {
+		WRITE_ONCE(mailbox->priv, NULL);
 		gve_mbx_teardown(mailbox);
+	}
 
 	free_netdev(netdev);
 	kfree(mailbox);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

