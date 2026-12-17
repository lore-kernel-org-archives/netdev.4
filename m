Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546221;
	b=QL2iQ1gtUHKkGEUIFDW9w80CvxaVrDka5kqzjqV/8D66piP70PsyKkyM3EZWovQ18d1b
	 Z/ZCjDPFrQQjgJFR88b24LFOci/TKwesfVNAr19SNYGlk4JDg1XBJmVUVNbF8X0e21l4b
	 2UsRRzKo5qo6d247CWxdiCKYXAN+Rwuf50Cmatj6PkxSOKlODTYKovKDiZ87qd1tG/+9m
	 73qEK8ABXNT9wv/Zuphq+ro87u3IDjDZPRhF5IVTJFQtzpbIhJlSsu2v7Rvfktpy/nZs9
	 gk2sr5u0pDAgHIcxE8CJgsabcBh3WkTXJAJu5JJkMrSNyRlq5tQhKdfxIUlChml9axA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EeYT77oMhUGJ5rS2Evi/eSZw+g0Y41cgON8Ydf1uaos=;
	b=LBfgHpBthyo9slXsBcn/FBTvDSXyEmr/TiAFZXpoikodbJbreJfWdy6pF0ZZ8Q9AI0EI
	 cOxIf6VWTFUubha8CTI6w/455C3wwJaudRHzk0RLSNzjc23jiHtfGrYANAB88xJ5W6ihh
	 Y+QANyhBKvEQ7E318Uj0X+D+1bL7aXGeNpinyXFNCCP08bYyNXHrUTQ1diw8PCxAjFnf/
	 8ENjlKcs9hoJZN5ymmPPVU/N3fLDi56IZAfnMgGJq+36QbBUGq7tTbGeTzv7j22ZDE2q0
	 NpX36jtQfjzQImO/RWcKMWoH4Q++NMHklUnUIL5OdBITvQKxqv2U+jCqhzE7JJ7jfxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T1WbRNwB;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC929606A331
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC929606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T1WbRNwB
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f3fd180b58so18598045ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797546220; x=1798151020; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeYT77oMhUGJ5rS2Evi/eSZw+g0Y41cgON8Ydf1uaos=;
        b=T1WbRNwBLBzDXYxdtoCL/t41P9OkO+CjyZg+uWXqlQ2ChtgK0fJwQACrihGJN3Ze+j
         opu8XoaSXY6OHai8pXvh8/UPOmSQYxNO9aiWPHTGvJAMx6DzenihX/yCuSB7mCSdw1p7
         skTacB3EuQT+/fBFiv4zYEWUwoIfAsICEWx8l6CcFIlJ1AdQnMfiSR9jwk08wZKgO7Bj
         oM2vd0xLburQ907sCnXcu2Q1la4alaRWPH7U59BthzwPaSc05qAbMktEfIkKQwA7hXeX
         5/LkoGknxCBdQE6an1ITu8fWN4JZTI0oJ+ztvi0OO7xL00ZZMyxFax5Jvn9srwOFvMT8
         fuWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546220; x=1798151020;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeYT77oMhUGJ5rS2Evi/eSZw+g0Y41cgON8Ydf1uaos=;
        b=uciIJhaoVm01Ecy44IlolaIlMobP/FzV2vIEosWxJTdIJ8ecq85L75V8cc4Mp0pwN2
         bFylRWAZjpijdU0dzqwq8aq1PgHsXMRy1ct/DFJdQu3lee/bkjDOqSUpl2ok8VzvUnfi
         KeFNmBXdu9j3LlkHvfh2Z8AbBIUBqH4wP13c+tnNhMrxkbFjbOJoKMIraQn9DyqdlchU
         4K7jwTG9fqD4rGvrnxJfvMczNnUO93+H9jGfnkTlcy+SKzpS+3keQCTSto7ndMu0uktX
         iaAKKjNXba/GNzmseQqgvVvw3CTNXQQIRi9E/f9Jil9PAkmNUk20+ySgj50N2dXsS9i0
         7nRA==
X-Gm-Message-State: AB4q+uGPfQARu9dnfdpIFMqpqsfjv6lAxWxYwGWhSaF9VURqal5bd3zl
	i4CUHX6FWlE5q7Oo186alYRzMq9SOn9YB5CiFhybSZ7NA/ZkmpdgCLNXiVM/EMdJYkbT+y6Caph
	bCLd3/YDYZtKdDrLfviKC9uRpMnr3rIB47cbTVu5rcF3K+s+3IxXOdgXAeTx+IgqirTDkIQQehq
	wkqX5Wml2Q7RCWDklrl59WoWS3lKwRJ0CmpU1IgGvlWznA4ZX2TDPSxHYBaSUq878=
X-Received: from plkb11.prod.google.com ([2002:a17:903:fab:b0:2f5:4021:24ec])
 (user=hramamurthy job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:4407:b0:2f5:5edb:7dca with SMTP id d9443c01a7336-2f55edb8706mr16069725ad.15.1797546219979;
 Thu, 17 Dec 2026 14:23:39 -0800 (PST)
Date: Thu, 17 Dec 2026 22:23:31 +0000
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
Message-ID: <20261217222336.3587200-2-hramamurthy@google.com>
Subject: [PATCH net-next 1/6] gve: add mailbox mode helper and prep the reset
 path for mailbox mode
From: Harshitha Ramamurthy <hramamurthy@google.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ziweixiao@google.com, willemb@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, maolson@google.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

To add support for the new mailbox queue control plane, add a
'mailbox' pointer to the priv structure and a gve_is_mailbox_mode()
helper which indicates the mode the driver is running in.

Now that the driver knows to differentiate between mailbox mode
and adminq mode, prepare the driver's reset path to accommodate
a reset in both modes. To that effect:
- access the device status register in gve_service_task() only in
  AdminQ mode since it's only valid there.
- make gve_reset_device() and gve_recover() control plane mode agnostic
  by introducing two new ops: start/stop_ctrl_plane()

stop_ctrl_plane resets the device and stops the control plane - once
it returns the device no longer accesses memory shared with the driver.
start_ctrl_plane brings the control plane back up afterwards. Hook up
existing AdminQ functionality to this ops accordingly.

Reviewed-by: Willem de Bruijn <willemb@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
---
 drivers/net/ethernet/google/gve/gve.h        | 15 +++++++++++
 drivers/net/ethernet/google/gve/gve_adminq.c | 18 ++++++++++++++
 drivers/net/ethernet/google/gve/gve_adminq.h |  1 +
 drivers/net/ethernet/google/gve/gve_main.c   | 26 ++++++++------------
 4 files changed, 44 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 90b633eb39ea..48d78b830634 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -827,8 +827,14 @@ struct gve_device_info {
 	bool cache_rss_config;
 };
 
+struct gve_mailbox;
+
 /**
  * struct gve_ctrl_ops - Control plane operations structure
+ * @stop_ctrl_plane: Reset the device and stop the control plane. Once this
+ *		     returns, the device no longer accesses any memory it
+ *		     shares with the driver.
+ * @start_ctrl_plane: Bring the control plane back up after @stop_ctrl_plane.
  * @map_db_bar: Maps the doorbell BAR for the device and store in @priv.
  * @unmap_db_bar: Unmaps the doorbell BAR previously mapped by @map_db_bar.
  * @set_num_queues: Sets default and max TX/RX queues into allocation
@@ -850,6 +856,8 @@ struct gve_device_info {
  * @report_link_speed: Set link speed into @priv->link_speed
  */
 struct gve_ctrl_ops {
+	void (*stop_ctrl_plane)(struct gve_priv *priv);
+	int (*start_ctrl_plane)(struct gve_priv *priv);
 	int (*map_db_bar)(struct gve_priv *priv);
 	void (*unmap_db_bar)(struct gve_priv *priv);
 	void (*set_num_queues)(struct gve_priv *priv);
@@ -950,6 +958,8 @@ struct gve_priv {
 	u32 adminq_cfg_rss_cnt;
 	u32 adminq_query_rss_cnt;
 
+	struct gve_mailbox *mailbox;
+
 	/* Global stats */
 	u32 interface_up_cnt; /* count of times interface turned up since last reset */
 	u32 interface_down_cnt; /* count of times interface turned down since last reset */
@@ -1173,6 +1183,11 @@ static inline void gve_clear_report_stats(struct gve_priv *priv)
 	clear_bit(GVE_PRIV_FLAGS_REPORT_STATS, &priv->ethtool_flags);
 }
 
+static inline bool gve_is_mailbox_mode(const struct gve_priv *priv)
+{
+	return priv->mailbox;
+}
+
 /* Returns the address of the ntfy_blocks irq doorbell
  */
 static inline __be32 __iomem *gve_irq_doorbell(struct gve_priv *priv,
diff --git a/drivers/net/ethernet/google/gve/gve_adminq.c b/drivers/net/ethernet/google/gve/gve_adminq.c
index d0e0d9ace3bc..ac730eada635 100644
--- a/drivers/net/ethernet/google/gve/gve_adminq.c
+++ b/drivers/net/ethernet/google/gve/gve_adminq.c
@@ -408,6 +408,24 @@ void gve_adminq_free(struct gve_priv *priv)
 	gve_clear_admin_queue_ok(priv);
 }
 
+int gve_adminq_start_ctrl_plane(struct gve_priv *priv)
+{
+	int err;
+
+	err = gve_adminq_init(priv);
+	if (err) {
+		dev_err(&priv->pdev->dev,
+			"Failed to alloc admin queue: err=%d\n", err);
+		return err;
+	}
+
+	err = gve_adminq_verify_driver_compatibility(priv);
+	if (err)
+		dev_err(&priv->pdev->dev,
+			"Could not verify driver compatibility: err=%d\n", err);
+	return err;
+}
+
 static void gve_adminq_kick_cmd(struct gve_priv *priv, u32 prod_cnt)
 {
 	iowrite32be(prod_cnt, &priv->reg_bar0->adminq_doorbell);
diff --git a/drivers/net/ethernet/google/gve/gve_adminq.h b/drivers/net/ethernet/google/gve/gve_adminq.h
index 8daac5fd685a..8b583e7be19d 100644
--- a/drivers/net/ethernet/google/gve/gve_adminq.h
+++ b/drivers/net/ethernet/google/gve/gve_adminq.h
@@ -621,6 +621,7 @@ static_assert(sizeof(union gve_adminq_command) == 64);
 
 int gve_adminq_init(struct gve_priv *priv);
 void gve_adminq_free(struct gve_priv *priv);
+int gve_adminq_start_ctrl_plane(struct gve_priv *priv);
 int gve_adminq_describe_device(struct gve_priv *priv);
 int gve_adminq_configure_device_resources(struct gve_priv *priv,
 					  dma_addr_t counter_array_bus_addr,
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 5156259232b2..b364afcf2911 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -860,13 +860,13 @@ static void gve_teardown_control_plane_resources(struct gve_priv *priv)
  * Once this returns, the device is guaranteed not to access any memory it
  * shares with the driver, so it is safe for the caller to recycle it. Device
  * commands in gve_teardown_control_plane_resources() can fail, in which case
- * the hardware reset triggered by gve_adminq_free() is the only such
+ * the hardware reset triggered by the stop_ctrl_plane op is the only such
  * guarantee.
  */
 static void gve_reset_device(struct gve_priv *priv)
 {
 	gve_teardown_control_plane_resources(priv);
-	gve_adminq_free(priv);
+	priv->ctrl_ops->stop_ctrl_plane(priv);
 }
 
 static void gve_teardown_device(struct gve_priv *priv)
@@ -2422,9 +2422,11 @@ static void gve_service_task(struct work_struct *work)
 	struct gve_priv *priv = container_of(work, struct gve_priv,
 					     service_task);
 	const struct gve_ctrl_ops *ops = priv->ctrl_ops;
-	u32 status = ioread32be(&priv->reg_bar0->device_status);
 
-	gve_handle_status(priv, status);
+	/* The device status register is only present in AdminQ mode */
+	if (!gve_is_mailbox_mode(priv))
+		gve_handle_status(priv,
+				  ioread32be(&priv->reg_bar0->device_status));
 
 	gve_handle_reset(priv);
 
@@ -2547,6 +2549,8 @@ static int gve_setup_device(struct gve_priv *priv)
 }
 
 static const struct gve_ctrl_ops gve_adminq_ops = {
+	.stop_ctrl_plane	= gve_adminq_free,
+	.start_ctrl_plane	= gve_adminq_start_ctrl_plane,
 	.map_db_bar		= gve_adminq_map_db_bar,
 	.unmap_db_bar		= gve_adminq_unmap_db_bar,
 	.set_num_queues		= gve_adminq_set_num_queues,
@@ -2632,19 +2636,9 @@ static int gve_recover(struct gve_priv *priv, bool setup_queues)
 {
 	int err;
 
-	err = gve_adminq_init(priv);
-	if (err) {
-		dev_err(&priv->pdev->dev,
-			"Failed to alloc admin queue: err=%d\n", err);
-		goto teardown_device;
-	}
-
-	err = gve_adminq_verify_driver_compatibility(priv);
-	if (err) {
-		dev_err(&priv->pdev->dev,
-			"Could not verify driver compatibility: err=%d\n", err);
+	err = priv->ctrl_ops->start_ctrl_plane(priv);
+	if (err)
 		goto teardown_device;
-	}
 
 	err = gve_setup_device(priv);
 	if (err)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

