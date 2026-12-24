Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071567;
	b=ab+gqJiWImDvRWQrk/bxXuQ6oMpHSEmctWFQB8GaxdmpEwCdsQpxPVG6oi7rPRQ3rdtB
	 eMARG0N7Y5wotsa6TDjbtQBtZAEsJZqteI1Bacyqey3CSWwH1uqaMH6+7Fa0JLGjWiC/1
	 zm6yVQsVDhwEfVEi/jvetKwPzs9plFwRjRrTjWSFGNrBk8gqvMlo+traHKzfz7CFepKAq
	 1nEoObO8j0Yq/6IyJtAetEwiD/8l3eyTaQFcddqk2n06oLwdxlQZCiVnEIz7dWFlfwMUU
	 1a5fKQnDL/MdRov0iX/h+4mPdvPaQ29SP4lBrga7GEytL3U6Q3A0oEupYqi0ThXyS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9rsuARZ53lg8CkFDl73SKj/maTmey9K+X+Gh2Vky1rs=;
	b=ZtYS0CctvghP/Tp2psDgBjLOiVUSaLKf2J3Rw6RK1Hfgtf+Qu8wRc9Rau3T1BJxObt3U
	 kkvGlW/ATnfuKFyVARstroh7mNBuq2QbBb936a2HhwGLRLzjn3w2JpcaitOFMYmb9LsHS
	 s2EVeRbhvNNRzZLoQd1hiWqcJLWPtciPba8H307DWw1b+4Dw6hSITmNR66jkAwVi5FgWP
	 mzY37Xp3JQW0g6jtwUfC3VAFHhYPz73A1AdhFfFkLiU2GQk7hu/Njzr0yaBpDvLQ87ehL
	 w6po7Xf2xStDUjd04X/PmBW/djkqsxifOxR8PynN2gEQPY8GlaiI8NsxdCgzRtE/O5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--joshwash.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jSexBgon;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5127606A333
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5127606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--joshwash.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jSexBgon
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-49e5451d6a5so1967515fac.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798071565; x=1798676365; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9rsuARZ53lg8CkFDl73SKj/maTmey9K+X+Gh2Vky1rs=;
        b=jSexBgonB2FRMKFC+n40mLQXvWnRWpD+2mE0p/GLMyWKoITr2CkEFcZTCJXW9qZ0Mb
         +bG8nEmRO2Jm1AQwPtoACQzSgV/XejKvTyo9+Uw5AhguQL3AaEorsCb4EDVsWKvr9twX
         SNxaikcB6PobF5tstCWMgOK6u7+cEGCAMdbgPoCBs3/IHDSFxk4JCvTdbtWunC3sNMzK
         zDnSecDsrqEibfHRG57Elko/a04C8jWSIczTY4m34o9sEg6CVKk3OJ2Zd7gHNfECpVkO
         /g65dZrNmYiPFfKFWpljlHVo5DY2QVSSG6C04+XpsonFZF/inFpUhdDTVzpEELDWkj9q
         uisA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798071565; x=1798676365;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rsuARZ53lg8CkFDl73SKj/maTmey9K+X+Gh2Vky1rs=;
        b=TlijGFR2IjKw5WB3Qf47MNTd9v/gyLwoSXYrETKgOLjNbhsNKt+wYCiVoNSUbM4RcJ
         T8V3QqfWVaiqKj9bvqo8qN/shGuOxfasX83ci07ujqrTHUJ982AqnTeitxAT/J2jJFSV
         Lsu/rdLVuPX6OBmZUyQDrHjV2rTp6+BANQ7XVwKhOn1Y5NfBN6iqTB0/IappmxpEl+Co
         FecJddFy/DXEiSilBx+erDWoIP06uSzgOkewoOpYPcWpEs9RihaxI2Q5qq7WpKCIMSw1
         c1+j7HJiCXH/6uFowSWifivQYWeaYqNR0/LfsubdJNFESgV/DCxD89DEx6lEawrpZXfD
         TpUA==
X-Gm-Message-State: AB4q+uElNfwSsUYbIZ/5VRua4slsgBlxdPrZnrdHYkUqFm/A5zYzWRSx
	n8bZAD/B58THgqQuikeBp8U/gzM+TfL0bq/ERewOHaZH2iVEiN4rWXN20r5tuyx3VNFuyFg+EXP
	y7CslAzYY4wXzJvoqY5mL6lSJBEbyBNnHYT2a7LaCnA6dao0A6t/d8tg2hMzhJ/EMFB02CQ4IGR
	BF4XLCNeIZZ854fEJzCYgn5YbVHzw8250JQxIK//noSADxwHE=
X-Received: from oall10.prod.google.com ([2002:a05:6870:40ca:b0:513:bc4b:fcdc])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:8290:b0:513:d14f:8701 with SMTP id 586e51a60fabf-51a7790eaafmr5841802fac.34.1798071565219;
 Wed, 23 Dec 2026 16:19:25 -0800 (PST)
Date: Wed, 23 Dec 2026 16:19:15 -0800
In-Reply-To: <20261224001915.287248-1-joshwash@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224001915.287248-1-joshwash@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224001915.287248-3-joshwash@google.com>
Subject: [PATCH net v2 2/2] gve: Move XPS configurations to preserve user settings
From: Joshua Washington <joshwash@google.com>
To: netdev@vger.kernel.org
Cc: Joshua Washington <joshwash@google.com>, Harshitha Ramamurthy <hramamurthy@google.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jordan Rhee <jordanrhee@google.com>, Willem de Bruijn <willemb@google.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Matt Olson <maolson@google.com>, 
	Amaan Cheval <amaan.cheval@gmail.com>, Ankit Garg <nktgrg@google.com>, 
	Simon Horman <horms@kernel.org>, Jeroen de Borst <jeroendb@google.com>, 
	David Awogbemila <awogbemila@google.com>, Catherine Sullivan <csully@google.com>, 
	Eugene Lee <eugenehlee@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Eugene Lee <eugenehlee@google.com>

User XPS settings are lost when the GVE driver performs a soft reset
because gve_tx_add_to_block() overwrites them with default mappings on
every queue setup. In addition, default XPS mappings currently assign TX
queues starting from CPU 0 regardless of NUMA node, so on multi-NUMA
systems where the device is not on node 0, default TX queues end up
mapped to different CPUs than their IRQ affinity counterparts.

Remove default XPS configuration from gve_tx_add_to_block() and instead
track the number of TX queues with configured XPS mappings. Set the
initial real TX/RX queue counts and default XPS mappings during probe
before register_netdev() (clearing them on registration failure), and
configure default mappings for newly added TX queues in
gve_queues_start() right after netif_set_real_num_tx_queues() succeeds,
which already clears mappings for removed queues.

Use gve_get_numa_cpu() under cpus_read_lock() with
__netif_set_xps_queue() so default XPS mappings match NUMA-local IRQ
affinities 1-to-1. Wrapping within the device's local NUMA node is
intentional to preserve TX/IRQ cache locality even when TX queues exceed
the local node's online CPU count (in which case remote-node CPUs fall
back to skb_tx_hash()).

The preservation issue was hit on GCE VMs when modifying queue counts or
ring parameters with custom XPS mappings, and the NUMA misalignment was
found by Sashiko during review and reproduced on a multi-NUMA GCE VM by
binding the device to NUMA node 1 and reloading the driver. The fix was
tested on single-NUMA and multi-NUMA GCE gVNIC VMs using both GQI and
DQO queue formats.

Fixes: 4edf8249bcd1 ("gve: Add netif_set_xps_queue call")
Fixes: d991666b7b69 ("gve: make IRQ handlers and page allocation NUMA aware")
Cc: stable@vger.kernel.org
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Eugene Lee <eugenehlee@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
Changes in v2:
- Drop cached block->affinity_mask and use gve_get_numa_cpu() under
  cpus_read_lock() with __netif_set_xps_queue() to avoid stale masks
  across CPU hotplug and align default XPS with NUMA-local IRQs
  (Sashiko).
- Track priv->num_xps_queues and update XPS mappings in
  gve_queues_start() after netif_set_real_num_tx_queues() succeeds to
  handle partial failures and queue-count clamping on reset (Sashiko).
- Set initial real TX/RX queue counts before register_netdev() in
  gve_probe() and split cleanup into gve_clear_xps_mappings() (Sashiko).
- Document why default XPS mappings wrap within the local NUMA node
  (Sashiko).

 drivers/net/ethernet/google/gve/gve.h       |  1 +
 drivers/net/ethernet/google/gve/gve_main.c  | 52 ++++++++++++++++++++-
 drivers/net/ethernet/google/gve/gve_utils.c |  4 --
 3 files changed, 52 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 90b633eb39ea..b3a45e059210 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -905,6 +905,7 @@ struct gve_priv {
 	struct bpf_prog *xdp_prog; /* XDP BPF program */
 	u32 rx_copybreak; /* copy packets smaller than this */
 	u16 default_num_queues; /* default num queues to set up */
+	u16 num_xps_queues; /* last number of configured XPS queues */
 
 	struct gve_tx_queue_config tx_cfg;
 	struct gve_rx_queue_config rx_cfg;
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 2902988fd270..deb3fc451c5a 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1474,6 +1474,41 @@ static void gve_turnup_and_check_status(struct gve_priv *priv)
 	gve_handle_link_status(priv);
 }
 
+static void gve_set_xps_mappings(struct gve_priv *priv)
+{
+	u16 num_tx = priv->tx_cfg.num_queues;
+	int i;
+
+	/* Removed queues are cleared by netif_set_real_num_tx_queues(). */
+	if (priv->num_xps_queues < num_tx) {
+		cpus_read_lock();
+		for (i = priv->num_xps_queues; i < num_tx; i++) {
+			unsigned int ntfy_idx = gve_tx_idx_to_ntfy(priv, i);
+			unsigned int cpu = gve_get_numa_cpu(priv, ntfy_idx);
+
+			__netif_set_xps_queue(priv->dev,
+					      cpumask_bits(cpumask_of(cpu)),
+					      i, XPS_CPUS);
+		}
+		cpus_read_unlock();
+	}
+
+	priv->num_xps_queues = num_tx;
+}
+
+static void gve_clear_xps_mappings(struct gve_priv *priv)
+{
+	int i;
+
+	cpus_read_lock();
+	for (i = 0; i < priv->num_xps_queues; i++)
+		__netif_set_xps_queue(priv->dev, cpumask_bits(cpu_none_mask),
+				      i, XPS_CPUS);
+	cpus_read_unlock();
+
+	priv->num_xps_queues = 0;
+}
+
 /* The passed-in queue memory is stored into priv and the queues are made live.
  * No memory is allocated. Passed-in memory is freed on errors.
  */
@@ -1508,6 +1543,9 @@ static int gve_queues_start(struct gve_priv *priv,
 	err = netif_set_real_num_tx_queues(dev, priv->tx_cfg.num_queues);
 	if (err)
 		goto stop_rings;
+
+	gve_set_xps_mappings(priv);
+
 	err = netif_set_real_num_rx_queues(dev, priv->rx_cfg.num_queues);
 	if (err)
 		goto stop_rings;
@@ -3108,16 +3146,28 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (!gve_is_gqi(priv) && !gve_is_qpl(priv))
 		dev->netmem_tx = NETMEM_TX_DMA;
 
-	err = register_netdev(dev);
+	err = netif_set_real_num_tx_queues(dev, priv->tx_cfg.num_queues);
+	if (err)
+		goto abort_teardown_device;
+	err = netif_set_real_num_rx_queues(dev, priv->rx_cfg.num_queues);
 	if (err)
 		goto abort_teardown_device;
 
+	gve_set_xps_mappings(priv);
+
+	err = register_netdev(dev);
+	if (err)
+		goto abort_clear_xps;
+
 	dev_info(&pdev->dev, "GVE version %s\n", gve_version_str);
 	dev_info(&pdev->dev, "GVE queue format %d\n", (int)priv->queue_format);
 	gve_clear_probe_in_progress(priv);
 	queue_work(priv->gve_wq, &priv->service_task);
 	return 0;
 
+abort_clear_xps:
+	gve_clear_xps_mappings(priv);
+
 abort_teardown_device:
 	disable_work_sync(&priv->service_task);
 	gve_teardown_device(priv);
diff --git a/drivers/net/ethernet/google/gve/gve_utils.c b/drivers/net/ethernet/google/gve/gve_utils.c
index 930555ac8fe9..2750c8c18fbe 100644
--- a/drivers/net/ethernet/google/gve/gve_utils.c
+++ b/drivers/net/ethernet/google/gve/gve_utils.c
@@ -26,16 +26,12 @@ void gve_tx_remove_from_block(struct gve_priv *priv, int queue_idx)
 
 void gve_tx_add_to_block(struct gve_priv *priv, int queue_idx)
 {
-	unsigned int active_cpus = min_t(int, priv->num_ntfy_blks / 2,
-					 num_online_cpus());
 	int ntfy_idx = gve_tx_idx_to_ntfy(priv, queue_idx);
 	struct gve_notify_block *block = &priv->ntfy_blocks[ntfy_idx];
 	struct gve_tx_ring *tx = &priv->tx[queue_idx];
 
 	block->tx = tx;
 	tx->ntfy_id = ntfy_idx;
-	netif_set_xps_queue(priv->dev, get_cpu_mask(ntfy_idx % active_cpus),
-			    queue_idx);
 }
 
 bool gve_rx_was_added_to_block(struct gve_priv *priv, int queue_idx)
-- 
2.98.0.rc2.307.g244b56dba8-goog

