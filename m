Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247981;
	b=bzqsG6ZxpVzpekl7iHaVOrA22Dsn1ctqjnhXHeCcjR1fq5pGBoXEv6yDWEbAWY7kSZB+
	 LfKAH7p730h9hJlDG/7i3032jV8yZw+p/FXqHNtZ+U1SodyQRpAVY6woOeqMgcMQsB7Os
	 QLMuaQMY3gpJTwhmBMJ8eYOuItDCKkoAGhVY6ctHb03tMxRqStG2L4Gcs08l5TrX9p3LH
	 ycVYc2uOmwc8HjurptGD3tK7mzpKLS8091nvr26/qqXuDlVmoZwzk8qALzHiIDsnoQaXb
	 v3GPF/QQC3ktypMWmckLqX9IBmbxU0qYcGSb2Zm0AzTNuuaVLYuRqJiT+HikBA84Dnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247981;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ae4F/7DQu4ZGhfSTg8l2Dkczk1B6PfQPateBPZNjXCI=;
	b=clbHygnwjbXDusvs8muHZLtJ8Ag+chPjNkgqsQU51E0h+ggDw+AURbHtxh9wT550XbGJ
	 2iSxz+Wm378Ijop0UV2nt/O+NQws19lw4Z2P6nMfCcV4RGNhVf8F/fDa8AZFEp9fASgsg
	 Mg1liCAnSexYFrg249cMz/qDBxIztGbu1o1KaqBElekDFxTRwgAcusUfOfNVmsnGTOxm9
	 G+Ktzsv03HzsFnl26+y/u27ep7lRDl+++HE9O1afRGEz2QNn9UaCr3pEsWj9WmRWxq2SP
	 FddjeRYwdA//QlbgQy1zauu7Ub/+PnPMFicQcW4cYHQWchrleU83/YA7oU3BvLOYPFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=iMjEbD+F;
	arc=none smtp.remote-ip=209.85.128.227
Received: from mail-yw1-f227.google.com (mail-yw1-f227.google.com [209.85.128.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589C6606A69C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589C6606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=iMjEbD+F
Received: by mail-yw1-f227.google.com with SMTP id 00721157ae682-8b4cd576f2aso24972687b3.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247974; x=1797852774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ae4F/7DQu4ZGhfSTg8l2Dkczk1B6PfQPateBPZNjXCI=;
        b=E2FaShZ1tvA/jf0qLPST6ItES0DK5+BrvBgxhIxYqbegx6CLakNm6WTYpptN4mBCmO
         48AfvDU8UhJ/OE7VJ47t2BxAxs0wBhhwwY33kAaxRQGK6LqfCBr0xP+Z8HNO03fE2yar
         lT8EN7UR/vW7xRlRX2o5AAiq2fENjO0VlhTpxoJJBPwjXEG4bxtl9fsbNBBcBpNPT3Nc
         3OIQBvVTf0sRG2V3021OBBOZ0xsgLnrqiS07kGDjvB30CVnwzGFC6Bi50xRNYnSTFx37
         8s/WoniG6p95gOrAVMNAyET6OLkMoRAkfY17LgW3KCUOgHY2G0r4IcQAGIp1As87PRAZ
         87zQ==
X-Gm-Message-State: AB4q+uF7zMdN/1T+TCWsoTyMzcXp4IhA1tHG8Kom+QI6qoHlMhY+y13T
	L4kzIjGeAxF4a9lcvdi/fd56WRu1EtNDy/Bcvq/SWTZdUyDrSJq1VfjsBpW70ll5OE+JtVSzdgN
	w6FxzuQlYoQTJf6ssD+kOdTQK++zsqvzJddh/R0GXqn61vqHRfmckJvgAroroZaMmcf7fs2yA3q
	Ei4rwpMaGT8+fzJM0WnvZCIf0T/ZhvCiPyj+ug5AqnO4Dk4PW+3E7d8XglrHaOPMYihFLv4ra6C
	HF/pMFjZrk=
X-Gm-Gg: AZFdTZcuB7nVlZvqu760+dhMTF4Txp5OmwfCmFYLgNTU6JsPJkrcNXLjOhKoCpgi3rc
	NfkXLG0I34pZq8eACgyDHfzYK/zrDwpZ6UkXwztdNV/2vmNNpF3o8mB+b2Y4W9nU0w4GxYyru1v
	KAdhSO1PyO6jKVwMSeUD7lmsl+xuSM/xmVEBRLxoHiXEyA32juRWh89z0+a/E+sthDlmxl+Tn5B
	3spvff1di+zHeQiatH1btNxSiERmvR3BOD7e3sPQUH7DR/vwAhDdOCWK0xMF2oQc+bo1q3isyW3
	yxbL6UEY6qTW7Q9cHsbYJb/jdT2xu3b4gpy0NbvEcz3Ele3wEweSFpycbvuUmGMNdYxoiVCYcM7
	F/yOyVbSQtyQ8jV5dv+wFXaVbznyX3F0cvC76sken5opWn8sHkT4j+f1EQ2+QsDr7x8yMQS66Py
	SQ1GGr2G1hl0kVIy42O/4/R0K2bWDXhAN7
X-Received: by 2002:a05:690c:6d84:b0:8b7:6ac8:5b73 with SMTP id 00721157ae682-8b7776254abmr29493127b3.58.1797247974251;
        Mon, 14 Dec 2026 03:32:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b77b7ca1easm563517b3.19.2026.12.14.03.32.53
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:32:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so10214139eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247972; x=1797852772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ae4F/7DQu4ZGhfSTg8l2Dkczk1B6PfQPateBPZNjXCI=;
        b=iMjEbD+FZFp1fVxX1JnLUy7p7gV6EZQpEz/xVs9rrJNT4K2zIlfsAmGhpOVhuu2hNl
         dfh7cebyM++hgPkvPXxabN+LPrrgy8TCmLeNF8az44DpWXMfgLH/vOnHAoBhE8oVz6rO
         tfNzwfrs4vdEpuf2LzPDl0hAksZQVPrQq/g8g=
X-Received: by 2002:a05:7301:1689:b0:386:9b72:274 with SMTP id 5a478bee46e88-389fc98f6c4mr7499979eec.39.1797247972195;
        Mon, 14 Dec 2026 03:32:52 -0800 (PST)
X-Received: by 2002:a05:7301:1689:b0:386:9b72:274 with SMTP id 5a478bee46e88-389fc98f6c4mr7499939eec.39.1797247971532;
        Mon, 14 Dec 2026 03:32:51 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:51 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v7 01/13] bnxt_en: Fix lockless read of bp->irq_tbl in bnxt_ulp_start()
Date: Mon, 14 Dec 2026 03:31:51 -0800
Message-ID: <20261214113203.3711275-2-michael.chan@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214113203.3711275-1-michael.chan@broadcom.com>
References: <20261214113203.3711275-1-michael.chan@broadcom.com>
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
bp->irq_tbl pointer and the vector values in the table.  All run-time
writers now hold this lock in addition to netdev_lock().  All existing
readers already hold netdev_lock() except bnxt_ulp_start() ->
bnxt_fill_msix_vecs().  Hold the new bp->irq_tbl_lock in
bnxt_fill_msix_vecs() and check for NULL bp->irq_tbl to prevent NULL
pointer dereference.  If it is NULL, no vectors are available and the
ULP will stay stopped.  For now, this stopped condition will persist
until a FW reset, a devlink reload, or a ULP driver reload makes
vectors available again.  Clear BNXT_EN_FLAG_ULP_STOPPED in
bnxt_register_dev() and bnxt_unregister_dev() to allow ULP to start
in a clean state after reload.

This existing issue was found by Sashiko while reviewing the next patch:

https://lore.kernel.org/netdev/179548624915.3135.3359343024461356242@kernel.org/

Fixes: 3c163f35bd50 ("bnxt_en: Optimize recovery path ULP locking in the driver")
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
v7:
Fix the clearing of BNXT_EN_FLAG_ULP_STOPPED.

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

