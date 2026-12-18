Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567455;
	b=HXoYROhJXUM9eODV4BH1JZVvjyYVgqTkiSGd22zda0ot8e1L8Gk2g3YfcKjSYUa1bLbd
	 dz21EH4zOEFEA0xjVAn6pnYAPxz4rXV0728H30o3kBxSwaKGT7ryfmg5pOaCQzTq6m3B7
	 WkqrfuivW5urbBDkNk2lDoGEpx+Dx8hTBsQV+r4Bna0iNDOP1RO9/VFDDruFGNZ64hFpE
	 lZTPrlrEiknScWbrKEWuY1cvUfXacmCC9G7QYIsRDFX2puGKgS6rTAlFOJ+MWfxQPMjXK
	 KH2WL3evcoivank85ttAkUvz+ZWfzzVYgYyPJF+V3tJxVesR5SJrIqsdemZCjaaKIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567455;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/YkGVUIBEZX5HD8HmpvRN5sTJJ7cgOkUNODaXeA0T4Y=;
	b=4NLuDC3Fg+l3VNjzeUs3eEN9aG9nAl97a6QsmgWB1lO7rvCIjhl1OYdFNHV9G7ZSxxR8
	 edPRLdIgG/kmwEzw8b8+1xj+hQEM5ST0wqSlPjbpPSEDPn5l74NZPxeVZhn8hj1m26en0
	 B9s/mIn6Zyx5bTP+PCKM9VYvCEbBxVsn+xQulVnO9O4KZ/m2fxjWDzb05FaRQwEu7wwji
	 kVKzP7e8Gx+vXCK6tEwQKxqhnRuw2u842xh1ZNwy8Ue5gkTZS/nYEqZ3lTOesOvAmgztx
	 /ujAqizj0tWdAzBq2XASX06joESIuao7vG4UgNcazuQxJa8tSnwVSvskePIc+wUXIxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fRPsnmlZ;
	arc=none smtp.remote-ip=74.125.224.98
Received: from mail-yx1-f98.google.com (mail-yx1-f98.google.com [74.125.224.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C41606A33C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C41606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fRPsnmlZ
Received: by mail-yx1-f98.google.com with SMTP id 956f58d0204a3-68025ff7ea2so1212233d50.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567454; x=1798172254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/YkGVUIBEZX5HD8HmpvRN5sTJJ7cgOkUNODaXeA0T4Y=;
        b=Qajr4YNp2H26BS4Tsd/dPlMMh42VgLbbvRiWEB3En8cKedNe1/PLlm6ixVQGlE+TyP
         2CEEDiqcwb/UaUlWUqyn1I+yLZnhcaUWzUwG7r/wbGY1zLpoyKA3+zRy+1MvlAYwcRV8
         JupMXfx5u2Ljc4l9EvKlxnZecxY4Ws5vCNENf9T5CwQE2U8Bv2Ob6/1CUK70fRcn62hg
         ZFFM+xwkVkCabH+XEKgGLUtxSI6jGDR7PCw/0G5/7C7lSaEt0urgqjoO4l70O3uZf7Rw
         gSFX+QwO+jd3jHUu+GrEYINlli964Hx/I0vOxd/3DRdhFF+axB+qkOUcyasAA08S8V18
         lmhA==
X-Gm-Message-State: AB4q+uHl7tA/AtAg39Yp8Alu2xYHKvCWrVLMklkUlJCY/d+lFSYlQM5N
	pJeyPQOfiuFS9DcG74rFshLn8T0z7fUr1LUeJl0ieDH/anlUpFaacnmUrp2fbFMLR9m7POlKnXg
	nm11uJzf96gh8MuqMW6wQkczPz8KRHLxrir3FcB/bmrWuCZZUHBXKKFTsXVQDyEr8BEAmyjmPb3
	8pzfsl+KfFUiskIPg0j/fYUV72T5pWZQPG75OSOoK7CsruAR+1+5/gR8nKYuT1U2rHrZLxIUBCS
	3N4TT8Hnj8=
X-Gm-Gg: AZFdTZdyjbbcpGYT550+9ynIZEfglyBARZRdHz52yfCkJB9FEZdO9GmeHYpkueuiUxf
	fuikCjQw9zjMsvRjRmDwEbqDkG0DB9doSWxwbg/cNOA+JRs0n1hVZB6EEcU1ScUSpu657m97fN7
	X0HL2hz4vjyPnh/zxRtYcyXL/+ngdPMzijNhd3c8tyGYd7EFZGod5WakOS2vzAYWKez3KlH9O23
	PFP6NjW+fOb+FHDg4GV9jRzZ2taAL6aNL6Z2lw91pTN9oxy6WNuL5JUo60at9zov8An+JDUOdVh
	M7W0wPCeNtgP67FareLQMxY7jgr496nL7FJtUuSgi6d82Gl2Txcep38rOe3sJ8L6ZzFS2+LIkd8
	dqs4YpkZ+yb9LSKglFkFN5+Q20Mtz4JAgwIG0FnjSQP3IqeqquAw5NRo5CUPen3YCGr49QAAXr4
	qDg3XJgK4hZ9v5RSVExielRO2DZ/kkpkCv7jKMEK2CKFpa+g==
X-Received: by 2002:a05:690e:418c:b0:67e:ce69:ad7b with SMTP id 956f58d0204a3-680cf911697mr272236d50.77.1797567453591;
        Thu, 17 Dec 2026 20:17:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-680953c7a62sm268428d50.56.2026.12.17.20.17.32
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f81059so1272656c88.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567452; x=1798172252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YkGVUIBEZX5HD8HmpvRN5sTJJ7cgOkUNODaXeA0T4Y=;
        b=fRPsnmlZnLxnpGoqkL0Lu3oShhcR0ZmfjT9+I0nu4QhCI/ntRVBBYhBEX/lzG6EM7B
         WM+xL8NXczjAlLkYY89ZNz4NPvBuQdwG/DhIxYrnPLVlBgTeUnrQJPtlj92P2bKAQMMC
         M5jodbYFN97lKQ3rmasIfkNnpuIqdCghm1Sgw=
X-Received: by 2002:a05:701a:6945:20b0:147:a685:9125 with SMTP id a92af1059eb24-1be93aa54ffmr816495c88.2.1797567451670;
        Thu, 17 Dec 2026 20:17:31 -0800 (PST)
X-Received: by 2002:a05:701a:6945:20b0:147:a685:9125 with SMTP id a92af1059eb24-1be93aa54ffmr816474c88.2.1797567450968;
        Thu, 17 Dec 2026 20:17:30 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:30 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 02/13] bnxt_en: Clear bp->total_irqs when disabling IRQs
Date: Thu, 17 Dec 2026 20:16:34 -0800
Message-ID: <20261218041645.3889945-3-michael.chan@broadcom.com>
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

Add a bp->irq_tbl_size so that bnxt_change_msix() does not access
bp->irq_tbl[] out of bounds during re-init.  For dynamic MSI-X,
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
v8:
Clarify in the commit message that irq_tbl_size bounds
bnxt_change_msix().

v7:
https://lore.kernel.org/netdev/20261214113203.3711275-3-michael.chan@broadcom.com/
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

