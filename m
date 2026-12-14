Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247977;
	b=tU5ZPnVe+SRcVc1rs8GesvFHeGLsWXT738hu/DdjgVispUQhDby1FDAjUnOSi9I38o/9
	 gpR/OXU9OB3O4RWXaOGmSAP4Vx7IU1uAFGWhY2dfP8Pwf+vz5Y2bZLs7+WMhi9SmAr41z
	 8dnZRUqxMRHkVvUn9YiqiP+H9WlMG769TMkhfSpqNA5wYZJErKdLBBPc5NzudOOnPG/sL
	 zpuuM9hC8y24YL1np8yhM7FGxJtBNQlhJefJWkelcVvMvzGM28gPAUr9E0GZorEZCD2eV
	 +aiKTU3TrFZJFXBf61eD9QCB6t60WKDOHOTBVpeAG6nvqW7v/u6T3Yi3/Iw645ur4AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247977;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=PbcWVfFrLLaMOx8iRRTPlMK7zwN7adnPxFWp5B+SR6k=;
	b=HDVXeNp9nKjELmz6jnR+L1eCdVJfdxekRCD1nWLoRcWYKTSgZyZEQbhn7OnDR2spfa6i
	 unV+9esxxtoP+U3lYdMazreqBInxcAOsJLuVkA9XIcvQxbbHIYWqJsCH9YJENlZ9JHT8t
	 3myhQptfEHD7Jc+cqELjH/laBEHEYs8pZw/Oc45+f5cQh4RONWZI/eoqVK/ScitIgwjiD
	 CLcOyW4JUgOh2W48hkKjQ5aoK2YvYHhnzATTao1EdypN0KR+5fMh2H8hHH+6q0Uwp72Ls
	 8nRsUOpII+nh1HnP4sO/zdoW5uQaqTTQrXFy/Dy9zN/1NNuDUN4HtHj7Iglcn9Lu7cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZxSBBj97;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6627606A32F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6627606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZxSBBj97
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so2008740a91.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247976; x=1797852776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PbcWVfFrLLaMOx8iRRTPlMK7zwN7adnPxFWp5B+SR6k=;
        b=ZrP3cCMZL4XhxRVWcPKGCi90PpfTx1pma45el/snoxSC7RpvgdXTa5Wf2EWRIUn3fa
         6w8EeAc2fd2XoohxNgCvCgFpB+Y4n+w74/OOgmEOEc0Wfwt3qrLD+goemITNL3AJaJ2M
         B7/QzvXxkofr8f6yJN0+qYcjVR0Tl7IQ8Z8X4GGHPRFw+6hskMFlXvaJ2wGUMwNSC8Xk
         SldPH/rR5BCesksL1qcBVl2HEDM01yRx2oYGdww3G6NLayK9avw5bLbVmEhdRMZv/B6F
         FMw/dT+bN92p3dDQHwGf88kf85rn3OVPoxqS1tPFUQ2YIkjVUMv6NTZcb68DoFLvegh/
         CXMg==
X-Gm-Message-State: AB4q+uEbwMOclw4IcsNWNsFyHKPDOFn5Gyn2j5DclhGz7+4Isw1WVztR
	ZsQFj4iy+bsuJBJ6c76VgJ1EnsWIDpwwjNIrg5U35c6THxKtWWCJpYYPpyckbtXDiHi0gbTaDpx
	sETR/R7sJIUKWfRSSt5eMkcSucFVtfCBnWS+JzxD56j9oejBTCEkof6au92uN+YNUaftphPhBFc
	by5kCyOFz+2mmEtb5tC1PpK/oTpX5UX0Ul0bxA6fJb7iZp4+S89JNNQNzJV1UTj+wYMCkmy5AMI
	kCJ9Bsmr8Q=
X-Gm-Gg: AZFdTZfYZ5S+pJU/jP6YvKLj4/STcGymLFnb9fSESVvjA8KnFqgHlQUXvRoLrc9EdUK
	psl70TjcblFL8o9aecSjIJ33rv4/awYHikxnN3LBOzrFIbq9dMe/WAjAlt68AeHsFEFIH6KcLHS
	qveLZhvDogBeShue3qTYz0kdwKJt71cPc8OLfjz2Ux002SVLE/OiMXexW5SnX/l8rhywSu0wCH8
	DiKVWdVl41OphKno0DfgeuNRXEc1dPDzdgkLp58ZI4UQyfUinlMoUkXj+G+PuLctETmDtoU+Hi1
	d9hP+Go58SVV1qx9WBO2QtUvOKU8FtPuno/5m09hFN5tXnOz4HL/27iMVTSaOORI3Uaxjz37/GG
	Snz30wfd77yD0UpOKtfp1v/fbe3xLoKF9DJycXc2KK22MPUElYTggF6QwUo7WAto+oxlMCQMQo3
	4xuitWbhIs1OBC/SLI8113vURhDs84JmIo
X-Received: by 2002:a17:90a:c884:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b8ea003981mr4137363a91.36.1797247976055;
        Mon, 14 Dec 2026 03:32:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc3e925asm2871632a91.2.2026.12.14.03.32.55
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:32:56 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so4251089eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247974; x=1797852774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbcWVfFrLLaMOx8iRRTPlMK7zwN7adnPxFWp5B+SR6k=;
        b=ZxSBBj97g5cPvYcKWWkLzPabVS/vJtdJvwA6BIEp2aLNSqS4LlEhFtM1MSAT9zyOyV
         T/fSifI9RfuH1dhW7q0xyFkHygSDnj4Zw5mk5VUJYvvGV75AirXYP6xNDP1k2X0rFvvg
         2mGLzZ0O5LhE05gUS4Ekts6hFNYzInIcRKUgg=
X-Received: by 2002:a05:7300:80ca:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389fc92e35dmr6975832eec.13.1797247974063;
        Mon, 14 Dec 2026 03:32:54 -0800 (PST)
X-Received: by 2002:a05:7300:80ca:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389fc92e35dmr6975804eec.13.1797247973276;
        Mon, 14 Dec 2026 03:32:53 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:52 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v7 02/13] bnxt_en: Clear bp->total_irqs when disabling IRQs
Date: Mon, 14 Dec 2026 03:31:52 -0800
Message-ID: <20261214113203.3711275-3-michael.chan@broadcom.com>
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
v7:
Do not call ulp_stop if irq_tbl is NULL in bnxt_reserve_rings().

v6:
ULP fixes now moved to patch #1.

https://lore.kernel.org/netdev/20261210003552.3501459-3-michael.chan@broadcom.com/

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
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 25 +++++++++++++++++------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |  6 ++++--
 2 files changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 5da8e2e2af14..5d44b955f362 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11704,6 +11704,9 @@ static int bnxt_change_msix(struct bnxt *bp, int total)
 
 	mutex_lock(&bp->irq_tbl_lock);
 
+	if (!bp->irq_tbl || total > bp->irq_tbl_size)
+		goto msix_done;
+
 	/* add MSIX to the end if needed */
 	for (i = bp->total_irqs; i < total; i++) {
 		map = pci_msix_alloc_irq_at(bp->pdev, i, NULL);
@@ -11860,7 +11863,7 @@ static int bnxt_init_int_mode(struct bnxt *bp)
 
 	tbl_size = total_vecs;
 	if (pci_msix_can_alloc_dyn(bp->pdev))
-		tbl_size = max;
+		tbl_size = bp->max_irqs;
 	irq_tbl = kzalloc_objs(*bp->irq_tbl, tbl_size);
 	if (!irq_tbl) {
 		rc = -ENOMEM;
@@ -11884,12 +11887,17 @@ static int bnxt_init_int_mode(struct bnxt *bp)
 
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
@@ -11901,6 +11909,8 @@ static void bnxt_clear_int_mode(struct bnxt *bp)
 
 	kfree(bp->irq_tbl);
 	bp->irq_tbl = NULL;
+	bp->total_irqs = 0;
+	bp->irq_tbl_size = 0;
 	mutex_unlock(&bp->irq_tbl_lock);
 }
 
@@ -11943,8 +11953,9 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 
 	if (irq_re_init && BNXT_NEW_RM(bp) && irqs_required != bp->total_irqs) {
 		irq_change = true;
-		if (!pci_msix_can_alloc_dyn(bp->pdev)) {
-			bnxt_ulp_irq_stop(bp);
+		if (!pci_msix_can_alloc_dyn(bp->pdev) || !bp->irq_tbl) {
+			if (bp->irq_tbl)
+				bnxt_ulp_irq_stop(bp);
 			bnxt_clear_int_mode(bp);
 			irq_cleared = true;
 		}
@@ -13150,7 +13161,9 @@ static int bnxt_hwrm_if_change(struct bnxt *bp, bool up)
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
@@ -15362,7 +15375,7 @@ int bnxt_check_rings(struct bnxt *bp, int tx, int rx, bool sh, int tcs,
 			hwr.cp += bnxt_get_ulp_msix_num(bp);
 			hwr.cp = min_t(int, hwr.cp, bnxt_get_max_func_irqs(bp));
 		}
-		if (hwr.cp > bp->total_irqs) {
+		if (bp->irq_tbl && hwr.cp > bp->total_irqs) {
 			int old_total = bp->total_irqs;
 			int total_msix = bnxt_change_msix(bp, hwr.cp);
 
@@ -18079,7 +18092,7 @@ static void bnxt_io_resume(struct pci_dev *pdev)
 			err = bnxt_open(netdev);
 		} else {
 			err = bnxt_reserve_rings(bp, true);
-			if (!err)
+			if (!err && !bp->irq_tbl)
 				err = bnxt_init_int_mode(bp);
 		}
 	}
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index 873932d825a3..d0b640252dad 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -2501,8 +2501,9 @@ struct bnxt {
 	 pci_channel_offline((bp)->pdev))
 
 	struct bnxt_irq	*irq_tbl;
-	/* Protects irq_tbl and the vector number entries.  Writers hold
-	 * netdev_lock and irq_tbl_lock during run-time.  Readers hold either.
+	/* Protects irq_tbl, the vector number entries, and irq_tbl_size.
+	 * Writers hold netdev_lock and irq_tbl_lock during run-time.  Readers
+	 * hold either.
 	 */
 	struct mutex	irq_tbl_lock;
 
@@ -2515,6 +2516,7 @@ struct bnxt {
 	 */
 	unsigned long		*ring_affinity_set;
 	int			max_irqs;
+	int			irq_tbl_size;
 	int			total_irqs;
 	int			ulp_num_msix_want;
 	u8			mac_addr[ETH_ALEN];
-- 
2.51.0

