Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863028;
	b=2lqNor8/KDfxXnLbv/1YWSWkX1T1h0eRvx6xmcY3QqOjC64Ycy5ixslDOOwFSqukAcfB
	 R7VnGdSunjjZYhbQU2XOBOSVetHfqH7VrbbaR5TKjaATL3IGonK8IQRPcPVfSZ/I61vaC
	 ROvImGsZnXII07vSXzPpjZURnXYAIH53h/7sasOhuC/KFDBC7diEvxU12kXYHGUc2oBg5
	 /Z+UmkNYZUwSy4duABtI1cU10GBjc91rKdC2Y7Ovi+uuobKeMAcRukUfoVhIC/1eMIjjg
	 M8WxPt8Cs8nldpFoaeGy6P+mC+40y4D2uC0ovDA8UCcXmIuvBrsWYuyO5x49FsWScAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863028;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=W6+TmIKOStJskk7NEqSswnhzwVSum3Bi/ZW3bWPXomY=;
	b=l00wmOFEydAiTvrVmmWLisvxK7jFk9DMl1D+RGdmWhx52BNwlDUBKXvdKyflvaFH4dw7
	 AyFxv8waxDCa/YWj07gu0PCzaXF2kUWyoHdO8D9+34s+PAf1tVpM7brM5LeUIgiB+e3uS
	 ACmvHVS7pv6YnhiZqmPs9LW6nZFSXZ5UA4ImLCmFsDfuKgaEkqcAx7MOpAM/TVZgZfjeD
	 cOLR41smRXjCCB78K2fDVeO5mgsZtHutl5yFTtIBMcJ2AsX0SdHP0k7gJjBUNef4QNEQE
	 1w91fJ27chSJP9EI6AzmSiGGMEgAis0ysKgeTVP676ShLt1iKoLkF7p7K++yveQA2AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YoLmqxhA;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AD8606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35AD8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YoLmqxhA
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3269376eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863026; x=1797467826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6+TmIKOStJskk7NEqSswnhzwVSum3Bi/ZW3bWPXomY=;
        b=oSYZrE4wxzedP9+Hsfdo69iHZ/yl6grFH9XrVAFsoGKgV47uibUDa9V2nPTBGDPt4T
         0QUPhEYitFXqgkyLzolpkdN0LU7GooYQk8uEwK75KDiHsaBmZuP2lL+Ov6AggQav7tnF
         ssIy3+fHPqdJqQ2p/r1jJNWAe8Q83goG7lxGcqLTnQ8TuEjSUWJB9MOsGi1cYL+p02r0
         45/4oFsygk4IxopoGvxj+KYna8dxYhAhbJXbxCCe2vi9WDb0EFfRY/fozBL7lHO4Ovbm
         y8lxKxQCb4ZYp+QW6r13FdjOKrB/GZM+zNf9r9kHHc0xxwY3GVevUOB2U8Vza3oOHleg
         w0og==
X-Gm-Message-State: AB4q+uEmxK7DPdttRM+IU5eDtBXwsEEoYh0fgRaLIuVTMGD5VeV38CKl
	d1nHwr8nqeidQ8K+VLw7eng6wOR2QuT+HoSLnqw7VGpzoVppnfgD9jyBYnXiXUrQAKvMb5EVLr9
	xzsBP5g1CAyFUaC00/3hqW8X64ZtZNOA2L2DTEsEt8jSIYMF4e356/7WSSPFAOVrQv3fJyIrBHd
	OkfJ6t/XkZwpmuaCbk5p34kOWGdiGiw+laCSyOueBXAK5iGkZulz8xW5B5eyPEM3zZLS0YlyomL
	GxhpaV1X9U=
X-Gm-Gg: AZFdTZcrsPWdvPSwScviYdAUJtgQM191PBHnWn/Vv7tAOnlRVuLeiqc3mA81muzptpK
	+5tnw8lMJ9utdR8qSs4VzEn/YtVe0AL7xga16nst9v4Ye+wDYylmiFo0dsAl4+daEHsFLz1YE+o
	Gx7LwOQtzKODn6vDoZfnNLOTfGmMQbA1J1axDqcA8irHn/kHycXZ9E+J2qchdk8m3K727B1/l3I
	HwUTJczD7FYaG1zOLR3ia41RhIlxnf6tJnORxS8hWYaunkE6x0LCBUDzizsn60lYs5gGor0RhzT
	8NML3TrlGlhJcc6Yy0dTMaUaYh4T/IdY+qU0k/CT6+luogvMC2GFnbAZcdUmM9dnuoftIxZojzX
	3LNbpLQGxJVRBRMoCKd1oDrjS1ewQvvs8KTpN2Gc5mL5nv5zQviOQM2rC+dg=
X-Received: by 2002:a05:7300:e9d6:10b0:387:5d44:942c with SMTP id 5a478bee46e88-389bc572cf6mr4510153eec.16.1796863026094;
        Wed, 09 Dec 2026 16:37:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389bee6ab47sm645651eec.13.2026.12.09.16.37.05
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 16:37:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so3679299eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796863024; x=1797467824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6+TmIKOStJskk7NEqSswnhzwVSum3Bi/ZW3bWPXomY=;
        b=YoLmqxhAnOf/jivr+stqOtoHNCMsVSi1dIBzMz+uhlhW4ABuZSF0wXEId6xVaedfiv
         ZZzyhjRstLMHjLHRy+risvDVsqTeREQ6QO6AhtfdqI5uWsxZSLD81WBQpINg8NclY+0H
         VCNA8qJwRxNwHVSBq+VfkmEdx8UrK3/CF6n+A=
X-Received: by 2002:a05:7300:e60b:b0:381:9593:9984 with SMTP id 5a478bee46e88-389bc5dbdd6mr5846319eec.37.1796863023692;
        Wed, 09 Dec 2026 16:37:03 -0800 (PST)
X-Received: by 2002:a05:7300:e60b:b0:381:9593:9984 with SMTP id 5a478bee46e88-389bc5dbdd6mr5846282eec.37.1796863022831;
        Wed, 09 Dec 2026 16:37:02 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm13042708eec.21.2026.12.09.16.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:37:02 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v6 02/10] bnxt_en: Clear bp->total_irqs when disabling IRQs
Date: Wed,  9 Dec 2026 16:35:44 -0800
Message-ID: <20261210003552.3501459-3-michael.chan@broadcom.com>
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

bnxt_init_int_mode() and bnxt_clear_int_mode() will free bp->irq_tbl
but bp->total_irqs retains the old value.  If a subsequent
reinitialization happens, bnxt_reserve_rings() may see that
bp->total_irqs does not match a new irqs_required.  It will then
try to adjust if dynamic MSI-X is supported and call
bnxt_change_msix().  It will then crash when dereferencing the NULL
bp->irq_tbl.

Fix it by clearing bp->total_irqs when freeing bp->irq_tbl.  Dynamic
MSI-X adjustments should only proceed if bp->irq_tbl is valid which
means that MSI-X has been initialized and can be adjusted.

Add a bp->irq_tbl_size to prevent OOB bp->irq_tbl[] array access in
case MSI-X capabilities change during re-init.  For dynamic MSI-X,
allocate the biggest bp->irq_tbl that is configured in the NVRAM
without clamping it with maximum CP/NQ rings to allow dynamic MSI-X
to grow to the max.

In the AER path, bnxt_io_slot_reset() calls bnxt_clear_int_mode() and
bnxt_clear_reservations().  Now that bnxt_clear_int_mode() also clears
bp->total_irqs, bnxt_reserve_rings() called from bnxt_io_resume() will
always re-initialize MSI-X on NEW_RM firmware.  Add a bp->irq_tbl check
in bnxt_io_resume() so that bnxt_init_int_mode() is not called a second
time.

Fixes: e68256c8a73c ("bnxt_en: Support dynamic MSIX")
Fixes: c2d20a3814d1 ("bnxt_en: delay pci_alloc_irq_vectors() in the AER path")
Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
v6:
ULP fixes now moved to patch #1.

v5:
Fix a Sashiko issue: possible NULL bp->irq_tbl issue in bnxt_ulp_start().

https://lore.kernel.org/netdev/20261120012921.2537903-2-michael.chan@broadcom.com/

v4:
Clear bp->total_irqs in bnxt_clear_int_mode() to fix a possible NULL
bp->irq_tbl issue reported by Sashiko and Gregory Price on patch #9.

https://lore.kernel.org/netdev/20261016064427.496944-2-michael.chan@broadcom.com/

v3:
Added an additional Fixes tag.

https://lore.kernel.org/netdev/20261012220827.340998-2-michael.chan@broadcom.com/

v2:
https://lore.kernel.org/netdev/20260928041712.3467803-2-michael.chan@broadcom.com/
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 22 +++++++++++++++++-----
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |  6 ++++--
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 5ef2f39c1a45..56caa169c2ad 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11574,6 +11574,9 @@ static int bnxt_change_msix(struct bnxt *bp, int total)
 
 	mutex_lock(&bp->irq_tbl_lock);
 
+	if (!bp->irq_tbl || total > bp->irq_tbl_size)
+		goto msix_done;
+
 	/* add MSIX to the end if needed */
 	for (i = bp->total_irqs; i < total; i++) {
 		map = pci_msix_alloc_irq_at(bp->pdev, i, NULL);
@@ -11730,7 +11733,7 @@ static int bnxt_init_int_mode(struct bnxt *bp)
 
 	tbl_size = total_vecs;
 	if (pci_msix_can_alloc_dyn(bp->pdev))
-		tbl_size = max;
+		tbl_size = bp->max_irqs;
 	irq_tbl = kzalloc_objs(*bp->irq_tbl, tbl_size);
 	if (!irq_tbl) {
 		rc = -ENOMEM;
@@ -11754,12 +11757,17 @@ static int bnxt_init_int_mode(struct bnxt *bp)
 
 	mutex_lock(&bp->irq_tbl_lock);
 	bp->irq_tbl = irq_tbl;
+	bp->irq_tbl_size = tbl_size;
 	mutex_unlock(&bp->irq_tbl_lock);
 	return 0;
 
 msix_setup_exit:
 	netdev_err(bp->dev, "bnxt_init_int_mode err: %x\n", rc);
 	kfree(irq_tbl);
+	mutex_lock(&bp->irq_tbl_lock);
+	bp->total_irqs = 0;
+	bp->irq_tbl_size = 0;
+	mutex_unlock(&bp->irq_tbl_lock);
 	pci_free_irq_vectors(bp->pdev);
 	return rc;
 }
@@ -11771,6 +11779,8 @@ static void bnxt_clear_int_mode(struct bnxt *bp)
 
 	kfree(bp->irq_tbl);
 	bp->irq_tbl = NULL;
+	bp->total_irqs = 0;
+	bp->irq_tbl_size = 0;
 	mutex_unlock(&bp->irq_tbl_lock);
 }
 
@@ -11813,7 +11823,7 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 
 	if (irq_re_init && BNXT_NEW_RM(bp) && irqs_required != bp->total_irqs) {
 		irq_change = true;
-		if (!pci_msix_can_alloc_dyn(bp->pdev)) {
+		if (!pci_msix_can_alloc_dyn(bp->pdev) || !bp->irq_tbl) {
 			bnxt_ulp_irq_stop(bp);
 			bnxt_clear_int_mode(bp);
 			irq_cleared = true;
@@ -13020,7 +13030,9 @@ static int bnxt_hwrm_if_change(struct bnxt *bp, bool up)
 				set_bit(BNXT_STATE_ABORT_ERR, &bp->state);
 				return rc;
 			}
-			/* IRQ will be initialized later in bnxt_request_irq()*/
+			/* IRQ will be initialized later in bnxt_request_irq()
+			 * or bnxt_reserve_rings().
+			 */
 			bnxt_clear_int_mode(bp);
 		}
 		rc = bnxt_cancel_reservations(bp, fw_reset);
@@ -15215,7 +15227,7 @@ int bnxt_check_rings(struct bnxt *bp, int tx, int rx, bool sh, int tcs,
 			hwr.cp += bnxt_get_ulp_msix_num(bp);
 			hwr.cp = min_t(int, hwr.cp, bnxt_get_max_func_irqs(bp));
 		}
-		if (hwr.cp > bp->total_irqs) {
+		if (bp->irq_tbl && hwr.cp > bp->total_irqs) {
 			int old_total = bp->total_irqs;
 			int total_msix = bnxt_change_msix(bp, hwr.cp);
 
@@ -17932,7 +17944,7 @@ static void bnxt_io_resume(struct pci_dev *pdev)
 			err = bnxt_open(netdev);
 		} else {
 			err = bnxt_reserve_rings(bp, true);
-			if (!err)
+			if (!err && !bp->irq_tbl)
 				err = bnxt_init_int_mode(bp);
 		}
 	}
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index 3ded1a9e9819..1c84c77bb083 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -2486,8 +2486,9 @@ struct bnxt {
 	 pci_channel_offline((bp)->pdev))
 
 	struct bnxt_irq	*irq_tbl;
-	/* Protects irq_tbl and the vector number entries.  Writers hold
-	 * netdev_lock and irq_tbl_lock during run-time.  Readers hold either.
+	/* Protects irq_tbl, the vector number entries, and irq_tbl_size.
+	 * Writers hold netdev_lock and irq_tbl_lock during run-time.  Readers
+	 * hold either.
 	 */
 	struct mutex	irq_tbl_lock;
 
@@ -2500,6 +2501,7 @@ struct bnxt {
 	 */
 	unsigned long		*ring_affinity_set;
 	int			max_irqs;
+	int			irq_tbl_size;
 	int			total_irqs;
 	int			ulp_num_msix_want;
 	u8			mac_addr[ETH_ALEN];
-- 
2.51.0

