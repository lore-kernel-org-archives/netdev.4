Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863025;
	b=Slo0MaUH6Q+ePY0VgdicDOGCLnb8tQ+RHs9RYCB/i0KSxfC0HQdIYOy4CzVnospOmi6k
	 V0/V0VoYnYJqb8huiPT3O8I4SUflTivWeiE2pkMLJm9WRw+woRBDEhO42cGhjS9AzV0ZV
	 4wrdgtIZkzdvjL7KRzwRcL+xUFIqw0qEMlHoq6QhdlsLLeVtpVerE/qOV8/NMv3cNitrY
	 Yn7annw/NTL/FOouPJbYa7sbrVL/Dv0j18StNq3DgeViv5WI2csTwWgK+FSnNVnKTgo8y
	 v/DIMVMciTByMy6pVqEsmD2kT/tAEoB4Ih8ad/in1IqcMds48GQqoFI2t7UyEHEgcGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863025;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=D8gj0n34jIJFBH47+43KMfURdJ778f3vyewoDdiPokM=;
	b=DDTlfB+4nySpAcgCfbssgPs1ag9JzG4QaSiENj170t+E+BrT9RHOoLvaKg6dtQStcBE8
	 NOoMsMFk0THLrJIoBnJs8K2MlEBJGRJuDZUgMp8pUJl/SU3JhpQzzXtst3PlnhmZNK9qX
	 d9t/MQCkFD0E7qPUUUaIWPZFkPN3yqVMaIelWO192ctvB6lkZCTK4SEAsoTcf1gaNmxDV
	 UDS+iySeLolh3v8I+TfRMfYPtBQx0WApOZhwVlTJPOulUomr5ZuwEIkNmfLTYD3q/fWBc
	 xhu2zxol5ODbs5dBpcOgdvEPHyE2wNDDpTFuRaV6RUMZ2tqHtuIYVDcpaYQO/6dVDuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="e/w2svQV";
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB3F606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB3F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=e/w2svQV
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f11330e550so10170025ad.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863024; x=1797467824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D8gj0n34jIJFBH47+43KMfURdJ778f3vyewoDdiPokM=;
        b=dzYXxu+zGRywqUOgJcy666OrkjJ6v/7EqSeu3YLWZvIMh+D6O9eMv2+i2W+jY5G9ec
         /a49rJKSJw8jguRBd2EXyrJGtQtVmp4Dbj7dUnCchpfLS92QljaEWoA/JEx7WkkD5tQL
         oUdxwg8edbycwqtD+iZuSTmaq93XhnlIrYv1DpQpIYHpwmlwDdSznNOYpPPC4LHE2kxs
         YmqXTXkpa0jEwI++PFmMsyX/xlkMoVEhJqgf6ga2zVq+DnprsVOufeG1/JOAiK5nzhsK
         ee63TQL7de6t7xVs8BbkihihrJMuGkS6VaoclSOhz5pgYYQ4B2N4KjlJcqR7a5iyBD9S
         i55A==
X-Gm-Message-State: AB4q+uGi6STjqUnQzHUMgR7GLKRHjGofsx2pzuXzkWXMpq1YMj5UOJot
	0w7To2ZSst1n/MIXhW5N7XofvtfF5aowEY6dkLdBqU7KGln6JiwtbL45veI4sBHYjVAnzrdX/0M
	6CRH2mQSTJaWEXUPX+stj795bEiVCVHr9A5kl5Knvcwsh1VYP1Q2FHXAWpbf40kSbT6I2nzW6Vv
	LyCak1RAErf997ydpimr1QSKkuWRT1NLJdXmeKq65xznzEZd6BIx9t/1x6WyXQV0aheTDsII9ey
	ueriOrxUPk=
X-Gm-Gg: AZFdTZd8hI0wyRYfXdHKFLsBWfgs2qTaPRzpLt6gcNj4u0fOqoIh7976/SBFSQxgvFH
	h/GQCoiZcPgG5il1iflodUGbGqeYDqinnhXn5ypfFPBeCZ5xpKxutRhY6P2Bm+THeWT9fiY5ui4
	sfwIpcHYon8v7O+vO1WYWBfId3uASGt/cIK7A/5CEbE6fwWxNFe7MB5FfCFNk6KPUhsPWLHAfU9
	0naPzQvAQ70MT2gYvJqstmZKv9pSuqxYkRMJRESRpyfjjIShYBiPiWFw9OLmA/l4v0jQs56jXzU
	2svzmUhMJnvHyNZIMHeHPicmDZh5whSwhN3fpWDnVqA36HUbnRLu7rocoh8iR82z1SaL4OqVxj3
	XxdyD/pnzqi2XdOaqNzVFlseqIIPcoso4pYiZlM1mSO/ep6y6utewVPyEFVnhbxvj9xlTgIlHwb
	0cI/WsSk4/NzTRl85jZdlh5O63BLSd7XxrFvVeFw==
X-Received: by 2002:a17:90b:2590:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b86f30b4d2mr4890590a91.25.1796863024513;
        Wed, 09 Dec 2026 16:37:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f5f1e9asm227522a91.0.2026.12.09.16.37.04
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 16:37:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso2778560eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796863023; x=1797467823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8gj0n34jIJFBH47+43KMfURdJ778f3vyewoDdiPokM=;
        b=e/w2svQVz4RZIfh1TXIZ7fR7IS9NM+4MabxhkT7Lv4ynRT4+5bKn5KPXdtJEsLIOTU
         wYHPSZFUAhVHTnuu5ptdPAZUzx+RyRsnCzchthB9MTmcCKgsuJG/sJKLJiCBnmuTxtq+
         0RZnMiDSxdxzMxyoCCVGCqjk2BMkh8EbFjh6o=
X-Received: by 2002:a05:7301:fb89:b0:389:147a:fc4d with SMTP id 5a478bee46e88-389bc3c66a8mr4173512eec.39.1796863022652;
        Wed, 09 Dec 2026 16:37:02 -0800 (PST)
X-Received: by 2002:a05:7301:fb89:b0:389:147a:fc4d with SMTP id 5a478bee46e88-389bc3c66a8mr4173479eec.39.1796863021720;
        Wed, 09 Dec 2026 16:37:01 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm13042708eec.21.2026.12.09.16.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:37:01 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v6 01/10] bnxt_en: Fix lockless read of bp->irq_tbl in bnxt_ulp_start()
Date: Wed,  9 Dec 2026 16:35:43 -0800
Message-ID: <20261210003552.3501459-2-michael.chan@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210003552.3501459-1-michael.chan@broadcom.com>
References: <20261210003552.3501459-1-michael.chan@broadcom.com>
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
ULP will stay stopped.  For now, this condition can only be recovered
by reloading the ULP driver once vectors become available again.  Clear
BNXT_EN_FLAG_ULP_STOPPED in bnxt_unregister_dev() to allow ULP to
recover during reload.

This existing issue was found by Sashiko while reviewing the next patch:

https://lore.kernel.org/netdev/179548624915.3135.3359343024461356242@kernel.org/

Fixes: 3c163f35bd50 ("bnxt_en: Optimize recovery path ULP locking in the driver")
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c     | 32 +++++++++++++++----
 drivers/net/ethernet/broadcom/bnxt/bnxt.h     |  5 +++
 drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c | 26 +++++++++++----
 3 files changed, 51 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 3c5cb617f1ed..5ef2f39c1a45 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11572,11 +11572,13 @@ static int bnxt_change_msix(struct bnxt *bp, int total)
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
@@ -11589,6 +11591,8 @@ static int bnxt_change_msix(struct bnxt *bp, int total)
 		bp->irq_tbl[i - 1].vector = 0;
 		bp->total_irqs--;
 	}
+msix_done:
+	mutex_unlock(&bp->irq_tbl_lock);
 	return bp->total_irqs;
 }
 
@@ -11693,6 +11697,17 @@ static int bnxt_get_num_msix(struct bnxt *bp)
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
@@ -11716,14 +11731,14 @@ static int bnxt_init_int_mode(struct bnxt *bp)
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
@@ -11737,22 +11752,26 @@ static int bnxt_init_int_mode(struct bnxt *bp)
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
@@ -17356,6 +17375,7 @@ static int bnxt_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	mutex_init(&bp->hwrm_cmd_lock);
 	mutex_init(&bp->link_lock);
+	mutex_init(&bp->irq_tbl_lock);
 
 	rc = bnxt_fw_init_one_p1(bp);
 	if (rc)
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index 51c1568432b6..3ded1a9e9819 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -2486,6 +2486,11 @@ struct bnxt {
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
index a515c368bac0..0bdce6512889 100644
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
@@ -204,6 +211,7 @@ void bnxt_unregister_dev(struct bnxt_en_dev *edev)
 	netdev_lock(dev);
 	mutex_lock(&edev->en_dev_lock);
 	edev->ulp_tbl->msix_requested = 0;
+	edev->flags &= ~BNXT_EN_FLAG_ULP_STOPPED;
 
 	if (ulp->max_async_event_id)
 		bnxt_hwrm_func_drv_rgtr(bp, NULL, 0, true);
@@ -334,9 +342,12 @@ void bnxt_ulp_start(struct bnxt *bp)
 			goto clear_flag_continue;
 		}
 
-		if (edev->ulp_tbl->msix_requested)
-			bnxt_fill_msix_vecs(bp, edev->msix_entries);
-
+		if (edev->ulp_tbl->msix_requested &&
+		    bnxt_fill_msix_vecs(bp, edev->msix_entries)) {
+			/* Stay stopped if there are no vectors */
+			mutex_unlock(&edev->en_dev_lock);
+			continue;
+		}
 
 		adev = &aux_priv->aux_dev;
 		if (adev->dev.driver) {
@@ -400,7 +411,10 @@ void bnxt_ulp_irq_restart(struct bnxt *bp, int err)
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

