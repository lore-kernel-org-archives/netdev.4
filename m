Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567453;
	b=wJy0G2AucvNStlF+Eci4IM+V3LlUrnuKPN06mi0+r7/J3WS2jivbEN73ReSZWC2k2b1/
	 7gZjwNOsjHLoGK5F4OqFt+E6mMJdXluAfkQ/375drQc1kuV549HBVLJs2bbgxpw01gDo1
	 Hb5uqsJgtXppmAcs/7ekq6hDXRBAHRTOUCragn85LAMKlSseINkHaEsf/rYBaZb2058hh
	 lv+oKdzh0l5GTbEYTtCjAqdR4q+nwzbXLOi6Sd+mwu356jG1fAvH+RLdLS0UnztmynmUd
	 NmCeuvZAf22Kc6YbOPjKWYso0HzmtEtWu8WcHrluqwySsVwpaBly/gZR2pbMG2EoQ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567453;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=eEZwq9dEBwRm/2rkWMWVGcYxmqQtKEuDgBeMgHgT3ag=;
	b=NdZ1dIwusCaj4zrEnILUDWtOh29b045KJsjxTkuhHOIY7runhtn+QYv6Q5FMcLxkqxQv
	 j1Oi6Cfw4HNguaOcRABixQSVOFkEArjPXCHrfpaEIa1po6jRTNCqEhKjZOLLMpZpLQ/je
	 Ui9/peeHxmqj37xDQUeSHLaXaeelWQmsTBQmvpeHANqEJcfBgzwUfB8tpU8pu3YSWcJct
	 WRwTh5YGP1WtVhBzznjAvyXqBvBjJUcOasjSbUoO2pfa0kuJnfRAKKEaYBDNzCf3CQy9r
	 TzbJNjSsKpTp3erEka6Rvqe4DsxcCgenaTETl5uAMd7vKpGpP9xY8QUzpRXwkPU4QLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZVcfJuk4;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838BE606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZVcfJuk4
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8f156ce1844so756038b3a.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567453; x=1798172253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEZwq9dEBwRm/2rkWMWVGcYxmqQtKEuDgBeMgHgT3ag=;
        b=x5ChFd4q8XBZW/gKIUwZuzrAyyQNU1Yzmo2PKYFIUy4IpKItt1SqrZrerP4oXw8x8t
         kmeknboMFrm9F2nXHVF01KfAUKXRSX1MeQfsLE31OZkPiPhYYVuAWsKiEeXpONtm1M93
         0QAfJEuCEw64JtIiFPMVCJrlwlK5CeKtRzSZlZbJ8xdTdw1x8rnESJMwdcoVIC2aT7xt
         C5LBQq8V7fa82vZFVLJBcUeDYK3cGX26LuNvn885Duzw55hdO7VcoZLSvHz2kpSMOrbY
         1rU8QKb5nNcaHY7Pot3oLuaWkJx6Lra/m81+9cvMrZT2YAEntg5Pr9qhJQ9hjaX1JxEN
         T2pQ==
X-Gm-Message-State: AB4q+uFixx4v+JxIkYwc3Bp0MSA1QZT53PSx3i45x5hW4eeFxkz5dIw0
	5CkVlbsNSBhGQ6KUQemh1cUBOSmgsSLut0BqEW3SXkPD0VnAW64/MQMezo5WPNHtV93RNeLrhbH
	pi+on+AZMv0UJ2d4tCYLQgvT6Zz8m2M5TJXP4eSojySiXAomGt21bj0ueo5oJ05C1rCV2eQBBvX
	FyZ/LnGPoDojelLNwqI8Sk8z60vup7U0F6FcdS6Aill+NHGM3Sl39yLolY5oLOk0bZ5oKlSTII7
	Mu5Ni1Oqd8=
X-Gm-Gg: AZFdTZcJTZ3TyBjefmPbC4VfeldUWBoR1igAgbDHI93ZQFBCq7hL1kanNqrnOPMEJpF
	JCeanQfVfSTwT/nx00HOQB39e+2gpNdD/A/tj8ym+dB5EQr9CH0/RPFDdA1ZwTEY8780tYVNtYx
	JlQ0cuYwVnyEio/HyvAq/BTK0u0JNzN9ql5ovpv7nS6otevd+YEsuH7xtSeEGCMiF2Gvf9O9Yck
	coXY2MJJ0k/yiVzpI2fbx4qfsHVf3m1kTH+XSyOVr0AhrBtMziYjH3VZEXzMIkFuDrvIqPaBG1k
	+z6C0rQviEUj+RrhtoMpH/2QKF6WJdOUDLCRC3d8SOa05eAtyOFl8rA731r9eqA1XJV+J5oy8bf
	s8U/IQH4cNhVl6YXEtD5k3HkqFx/fOJtmUwq35yUEdR98lKLdCKo1tJuXlCCeTB0jTKgaYvZXaw
	vQqZvAbV+m0Sm3R/Hhmw3NoR9NF/WGsEmI5Ou3XuQHMFU=
X-Received: by 2002:a05:6a00:3698:b0:8f2:3809:5782 with SMTP id d2e1a72fcca58-8f2380957femr48374b3a.58.1797567452611;
        Thu, 17 Dec 2026 20:17:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8ef7a2adf2csm318988b3a.5.2026.12.17.20.17.32
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so4259891c88.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567451; x=1798172251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEZwq9dEBwRm/2rkWMWVGcYxmqQtKEuDgBeMgHgT3ag=;
        b=ZVcfJuk4xlqzfYZenpWf/sqquQ7WFk7KKugsrt/F+1c1BzzJ4HuWmKFfQpfP1DLCPR
         Z731hzS/uFwkGvQXXoIrrJvIyRsujAN5H/FDQgCuXh99wSQFHCTYF69lZFHhpk0XBh6f
         HyXX8UQYVM6KKWvsqP/VAdG166R/MU5+YAKtM=
X-Received: by 2002:a05:701b:464e:10b0:1b5:5159:d813 with SMTP id a92af1059eb24-1bc0aeb10ddmr4105470c88.18.1797567450592;
        Thu, 17 Dec 2026 20:17:30 -0800 (PST)
X-Received: by 2002:a05:701b:464e:10b0:1b5:5159:d813 with SMTP id a92af1059eb24-1bc0aeb10ddmr4105444c88.18.1797567449900;
        Thu, 17 Dec 2026 20:17:29 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:29 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 01/13] bnxt_en: Fix lockless read of bp->irq_tbl in bnxt_ulp_start()
Date: Thu, 17 Dec 2026 20:16:33 -0800
Message-ID: <20261218041645.3889945-2-michael.chan@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218041645.3889945-1-michael.chan@broadcom.com>
References: <20261218041645.3889945-1-michael.chan@broadcom.com>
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

bnxt_ulp_start() reads bp->irq_tbl lockless while bnxt_init_int_mode(),
bnxt_clear_int_mode(), and bnxt_change_msix() write to it (possibly
clearing it) under netdev_lock().  The obvious fix is to add
netdev_lock() to bnxt_ulp_start(), but it won't work because
bnxt_ulp_start() can be called from bnxt_sp_task().  Taking
netdev_lock() requires clearing BNXT_STATE_IN_SP_TASK and it can lead
to many undesirable side effects and new issues.

Fix it by adding a new bp->irq_tbl_lock mutex to protect the
bp->irq_tbl pointer and the vector values while they are copied.  All
run-time writers now hold this lock in addition to netdev_lock().  All
existing readers already hold netdev_lock() except bnxt_ulp_start() ->
bnxt_fill_msix_vecs().  Hold the new bp->irq_tbl_lock in
bnxt_fill_msix_vecs() and check for NULL bp->irq_tbl to prevent NULL
pointer dereference.  If it is NULL, no vectors are available and the
ULP will stay stopped until a FW reset or a devlink reload makes
vectors available again.  Clear BNXT_EN_FLAG_ULP_STOPPED in
bnxt_register_dev() and bnxt_unregister_dev() so that a new
registration does not start in the stopped state.

bnxt_init_int_mode() now logs an error and fails if bp->irq_tbl is
unexpectedly still allocated, instead of relying on
pci_alloc_irq_vectors() to fail.

This existing issue was found by Sashiko while reviewing the next patch:

https://lore.kernel.org/netdev/179548624915.3135.3359343024461356242@kernel.org/

Fixes: 3c163f35bd50 ("bnxt_en: Optimize recovery path ULP locking in the driver")
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
v8:
Update commit message to drop the ULP reload claim, clarify the lock
scope, describe the bnxt_init_int_mode() check.

v7:
Fix the clearing of BNXT_EN_FLAG_ULP_STOPPED.

https://lore.kernel.org/netdev/20261214113203.3711275-2-michael.chan@broadcom.com/

v6:
https://lore.kernel.org/netdev/20261210003552.3501459-2-michael.chan@broadcom.com/
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c     | 32 +++++++++++++++----
 drivers/net/ethernet/broadcom/bnxt/bnxt.h     |  5 +++
 drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c | 30 +++++++++++++----
 3 files changed, 55 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index d61f1663a163..5da8e2e2af14 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11702,11 +11702,13 @@ static int bnxt_change_msix(struct bnxt *bp, int total)
 	struct msi_map map;
 	int i;
 
+	mutex_lock(&bp->irq_tbl_lock);
+
 	/* add MSIX to the end if needed */
 	for (i = bp->total_irqs; i < total; i++) {
 		map = pci_msix_alloc_irq_at(bp->pdev, i, NULL);
 		if (map.index < 0)
-			return bp->total_irqs;
+			goto msix_done;
 		bp->irq_tbl[i].vector = map.virq;
 		bp->total_irqs++;
 	}
@@ -11719,6 +11721,8 @@ static int bnxt_change_msix(struct bnxt *bp, int total)
 		bp->irq_tbl[i - 1].vector = 0;
 		bp->total_irqs--;
 	}
+msix_done:
+	mutex_unlock(&bp->irq_tbl_lock);
 	return bp->total_irqs;
 }
 
@@ -11823,6 +11827,17 @@ static int bnxt_get_num_msix(struct bnxt *bp)
 static int bnxt_init_int_mode(struct bnxt *bp)
 {
 	int i, total_vecs, max, rc, min = 1, ulp_msix, tx_cp, tbl_size;
+	struct bnxt_irq *irq_tbl = NULL;
+
+	if (bp->irq_tbl) {
+		netdev_err(bp->dev, "%s: IRQ table already valid\n", __func__);
+		mutex_lock(&bp->irq_tbl_lock);
+		kfree(bp->irq_tbl);
+		bp->irq_tbl = NULL;
+		mutex_unlock(&bp->irq_tbl_lock);
+		rc = -EINVAL;
+		goto msix_setup_exit;
+	}
 
 	total_vecs = bnxt_get_num_msix(bp);
 	max = bnxt_get_max_func_irqs(bp);
@@ -11846,14 +11861,14 @@ static int bnxt_init_int_mode(struct bnxt *bp)
 	tbl_size = total_vecs;
 	if (pci_msix_can_alloc_dyn(bp->pdev))
 		tbl_size = max;
-	bp->irq_tbl = kzalloc_objs(*bp->irq_tbl, tbl_size);
-	if (!bp->irq_tbl) {
+	irq_tbl = kzalloc_objs(*bp->irq_tbl, tbl_size);
+	if (!irq_tbl) {
 		rc = -ENOMEM;
 		goto msix_setup_exit;
 	}
 
 	for (i = 0; i < total_vecs; i++)
-		bp->irq_tbl[i].vector = pci_irq_vector(bp->pdev, i);
+		irq_tbl[i].vector = pci_irq_vector(bp->pdev, i);
 
 	bp->total_irqs = total_vecs;
 	/* Trim rings based upon num of vectors allocated */
@@ -11867,22 +11882,26 @@ static int bnxt_init_int_mode(struct bnxt *bp)
 			  max_t(int, tx_cp, bp->rx_nr_rings) :
 			  tx_cp + bp->rx_nr_rings;
 
+	mutex_lock(&bp->irq_tbl_lock);
+	bp->irq_tbl = irq_tbl;
+	mutex_unlock(&bp->irq_tbl_lock);
 	return 0;
 
 msix_setup_exit:
 	netdev_err(bp->dev, "bnxt_init_int_mode err: %x\n", rc);
-	kfree(bp->irq_tbl);
-	bp->irq_tbl = NULL;
+	kfree(irq_tbl);
 	pci_free_irq_vectors(bp->pdev);
 	return rc;
 }
 
 static void bnxt_clear_int_mode(struct bnxt *bp)
 {
+	mutex_lock(&bp->irq_tbl_lock);
 	pci_free_irq_vectors(bp->pdev);
 
 	kfree(bp->irq_tbl);
 	bp->irq_tbl = NULL;
+	mutex_unlock(&bp->irq_tbl_lock);
 }
 
 int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
@@ -17503,6 +17522,7 @@ static int bnxt_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	mutex_init(&bp->hwrm_cmd_lock);
 	mutex_init(&bp->link_lock);
+	mutex_init(&bp->irq_tbl_lock);
 
 	rc = bnxt_fw_init_one_p1(bp);
 	if (rc)
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index 8797440aee9c..873932d825a3 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -2501,6 +2501,11 @@ struct bnxt {
 	 pci_channel_offline((bp)->pdev))
 
 	struct bnxt_irq	*irq_tbl;
+	/* Protects irq_tbl and the vector number entries.  Writers hold
+	 * netdev_lock and irq_tbl_lock during run-time.  Readers hold either.
+	 */
+	struct mutex	irq_tbl_lock;
+
 	/* IRQ affinity, indexed by completion ring. Kept across IRQ
 	 * reallocation, the MSI-X vector index is not stable.
 	 */
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c b/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
index a515c368bac0..735dafbd4a0c 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
@@ -54,16 +54,21 @@ static struct bnxt_aux_device bnxt_aux_devices[__BNXT_AUXDEV_MAX] = {{
 	.name		= "fwctl",
 }};
 
-static void bnxt_fill_msix_vecs(struct bnxt *bp, struct bnxt_msix_entry *ent)
+static int bnxt_fill_msix_vecs(struct bnxt *bp, struct bnxt_msix_entry *ent)
 {
 	struct bnxt_en_dev *edev = bp->edev[BNXT_AUXDEV_RDMA];
 	int num_msix, i;
 
 	if (!edev->ulp_tbl->msix_requested) {
 		netdev_warn(bp->dev, "Requested MSI-X vectors insufficient\n");
-		return;
+		return 0;
 	}
 	num_msix = edev->ulp_tbl->msix_requested;
+	mutex_lock(&bp->irq_tbl_lock);
+	if (!bp->irq_tbl) {
+		mutex_unlock(&bp->irq_tbl_lock);
+		return -ENODEV;
+	}
 	for (i = 0; i < num_msix; i++) {
 		ent[i].vector = bp->irq_tbl[i].vector;
 		ent[i].ring_idx = i;
@@ -72,6 +77,8 @@ static void bnxt_fill_msix_vecs(struct bnxt *bp, struct bnxt_msix_entry *ent)
 		else
 			ent[i].db_offset = i * 0x80;
 	}
+	mutex_unlock(&bp->irq_tbl_lock);
+	return 0;
 }
 
 int bnxt_get_ulp_msix_num(struct bnxt *bp)
@@ -184,6 +191,7 @@ int bnxt_register_dev(struct bnxt_en_dev *edev,
 		}
 	}
 
+	edev->flags &= ~BNXT_EN_FLAG_ULP_STOPPED;
 	edev->ulp_tbl->msix_requested = bnxt_get_ulp_msix_num(bp);
 
 	bnxt_fill_msix_vecs(bp, edev->msix_entries);
@@ -204,6 +212,7 @@ void bnxt_unregister_dev(struct bnxt_en_dev *edev)
 	netdev_lock(dev);
 	mutex_lock(&edev->en_dev_lock);
 	edev->ulp_tbl->msix_requested = 0;
+	edev->flags &= ~BNXT_EN_FLAG_ULP_STOPPED;
 
 	if (ulp->max_async_event_id)
 		bnxt_hwrm_func_drv_rgtr(bp, NULL, 0, true);
@@ -334,9 +343,15 @@ void bnxt_ulp_start(struct bnxt *bp)
 			goto clear_flag_continue;
 		}
 
-		if (edev->ulp_tbl->msix_requested)
-			bnxt_fill_msix_vecs(bp, edev->msix_entries);
-
+		if (edev->ulp_tbl->msix_requested &&
+		    bnxt_fill_msix_vecs(bp, edev->msix_entries)) {
+			/* Stay stopped if there are no vectors */
+			mutex_unlock(&edev->en_dev_lock);
+			netdev_warn(bp->dev,
+				    "No IRQ vectors available for auxiliary device type %d during ULP start.\n",
+				    i);
+			continue;
+		}
 
 		adev = &aux_priv->aux_dev;
 		if (adev->dev.driver) {
@@ -400,7 +415,10 @@ void bnxt_ulp_irq_restart(struct bnxt *bp, int err)
 			ent = kzalloc_objs(*ent, ulp->msix_requested);
 			if (!ent)
 				return;
-			bnxt_fill_msix_vecs(bp, ent);
+			if (bnxt_fill_msix_vecs(bp, ent)) {
+				kfree(ent);
+				ent = NULL;
+			}
 		}
 		ops->ulp_irq_restart(ulp->handle, ent);
 		kfree(ent);
-- 
2.51.0

