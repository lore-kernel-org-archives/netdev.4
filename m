Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247995;
	b=TXfFWV0iviSi4c6cWqLs1CK//J0woE8cEEG7ukI0O4DE+U3IBZVVS0luauYeo5CQMlre
	 EXYfZla4JC0lTkmfhUFf/YVxDo0dMc8sXreMYC/EUjgYmO3YdaKOapGPQja84yQMRXsfc
	 O1rHe99XaKh96n0ly3ZISSeRM2TrGs20KUdQbqs/6PTe97j+25n6x+wFeLO4A9UH3xlhJ
	 Qh/6FEIL72YTjKFgvIVAa8dGfu0oIocRiviIhyUXebSI5DkGi629kogyFfw7dILpljB4K
	 sQwMX438SC5gzo8ckSax0jm3SWCe1oFqPteaubETqpVJ58NFjTORQYZ5cBpNMPmIYRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247995;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=d6orFTM08W8/29Mg9/Sp3jjGALRPq3d4TdLRshMqSFA=;
	b=Ufed9pykPMxv5M+2kYHKzJuQ04TogMfOiMOyEavR+jfJD6S/DgGtDEzcTxMG82EFkdDR
	 jbmHo6ZXnBI+g8cHQ+LxcXxEPbnC2hQ2Lihv/O+X5DQv50ralhzBhRtOZTIvA+fdxgK0f
	 WASdLLpQVHgFShP+Qkx5Bok4sxHaeEb4lEYtcdRz1WH2F3m8y4dc3RBJIPqZYsIUEz/WI
	 ds5Z1jtc65+BAsm2948sM+8seL5PZzqodY9r7X7s/4cj9C81Wog21SHDJMlRovss96AVv
	 NdWYkYPLT7hAbArDr2RCQi60m+AsQcAgEYI4zsxmqIO9uMds+6sGgA4d4lRmlYqB9lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EslBVTvP;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBBE606A6AA
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBBE606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EslBVTvP
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-33fb4680717so8047458eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247993; x=1797852793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d6orFTM08W8/29Mg9/Sp3jjGALRPq3d4TdLRshMqSFA=;
        b=QBXMGmLy0LvgepbJLJKveJdiRO/DzlzGZBMx+WuMSy7udkE+u+65e8OcV33dLn8Yxa
         LxpgmL1gxZrvQ07OG4AKc/zPUzcAPOHv8iayB38VnQ69ApLHkedtcNhJVut238q41NBn
         +5bBAnfGTdzojDYKZHUMozf8u6nawVxVF0N7yenL4ZcrMLNoAhWBFCTRA+58QvY+8a+a
         e8MufIusAn5mSEIDg7oyGlAp2SlPGVob/LOEK3WK7oSeDVPuPVxP1lqyaPNQJq9oJdxv
         V6uuaMv58T7NQJlhhipAkaf+aikYdG3aAeKxWFlgW5QgMjWlg1eNKw55p+hq+uCdF48r
         fZyQ==
X-Gm-Message-State: AB4q+uHnRrlVwzXTUVOp9PXRY52DZBLt8eFzgZwYpXG6Xv991+7QtNOZ
	38obN/E0qav0uoqZeqxHUHjzKDBLyrUeG0+3yQtRVIsxlhmEiKIJehwoH8E4zLPAvmNtpfh5Kfg
	RCcgyLxD3mYLEh8Ck/OwxIa2/riKtzitPGf50WcVEF5XSI9DTHc5SAhmuqKs6kVtcROMyyGk/hV
	rArg543z8zjjlg+LFkaNQGQQt7DimLPkjJAs40PsleiZamZODwy/x+FQHRHBFtM/ZlaDijezJqv
	WEJ6A7Wg1k=
X-Gm-Gg: AZFdTZciDIOknyKV4x0ILdptOG67ZpxY3A9mJY/iMzUsexR343RuR4Fn9E5OQGXnDw/
	z5mi35bDJVC9QZG++1hqakxfKR2EeC33gKo+9AWDAPRt4M7FXhyQoXA4H8B9dNDgwRNaMFBXQfC
	1+D1JOPzMRZoPQH/pV0z5sTTtXk28ZPR0SUMP/2MqYp2VF0U5sSspXkzWov4fElw8HoFnIVLBMS
	jnRzBsCoecdT5PK2EuGpBWRJIkQFNuI7i/Rxv9cExlVUS7UA2X3jCqAalrpV/siKCX3zGKC0YGB
	JcH2oOvzq89XpEU+Day9cSL+GxRCrY1sIZ8oLNU4yvdC4oVx1CrhUpi/OlKUu1wayShEtKUIrct
	wlWnQ15TxeJ+N0TLcsTQfndoPyX0EYrFHeP4b4Q87cycu0v7wL8fAhz+UfYM=
X-Received: by 2002:a05:7300:2215:b0:382:8358:9e03 with SMTP id 5a478bee46e88-389fc93c488mr8309350eec.17.1797247992448;
        Mon, 14 Dec 2026 03:33:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f768e5afsm901336eec.4.2026.12.14.03.33.11
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:33:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso3747855eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247991; x=1797852791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6orFTM08W8/29Mg9/Sp3jjGALRPq3d4TdLRshMqSFA=;
        b=EslBVTvPxKwBmnG8YQOBLNtDo79bcgceP+sgQf+S8va5gYeF8SqDUkMYNenfibR8p0
         6VvgRYTdPZEsUxX5b+t++EMgWVrmkpfOZeeBCpzF9BFUbR/FWshF5YzRDy/l1S7UZ86C
         IxELF4DfX5Gt3RwSM6jwhaWlr5dR/V59Lf1lY=
X-Received: by 2002:a05:7300:3b06:b0:387:3032:8cfe with SMTP id 5a478bee46e88-389fc956fccmr7102450eec.25.1797247990411;
        Mon, 14 Dec 2026 03:33:10 -0800 (PST)
X-Received: by 2002:a05:7300:3b06:b0:387:3032:8cfe with SMTP id 5a478bee46e88-389fc956fccmr7102397eec.25.1797247989604;
        Mon, 14 Dec 2026 03:33:09 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:09 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v7 13/13] bnxt_en: Fix ring accounting/validation when IRQs are constrained
Date: Mon, 14 Dec 2026 03:32:03 -0800
Message-ID: <20261214113203.3711275-14-michael.chan@broadcom.com>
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

Similar to the previous patch that handles ring shortages from the FW,
this patch handles MSI-X vector shortages.  We use the similar logic
and infrastructure to adjust the rings if there are not enough MSI-X
vectors to satisfy the current ring configuration.

Add a new bnxt_adj_rings_to_irqs() helper to adjust rings to the
available MSI-X vectors.  The helper will fix and replace the logic
in bnxt_init_int_mode().  Note that the helper will return success
early if rings have not been reserved yet.

bnxt_init_int_mode() can also be called late during open from
bnxt_setup_int_mode() if the IRQs were not initialized earlier.
We now call bnxt_init_int_mode() in __bnxt_open_nic() before
bnxt_alloc_mem() if the IRQs have not been set up yet to safely
do the ring adjustments while bp->bnapi is still NULL.  The helper
fails rather than silently trimming the rings if bp->bnapi has
already been allocated.

With the fixes in this patch and the previous patch, we can now
centralize ring adjustments during ring reservations and IRQ
allocations for static MSI-X.  Other ring adjustments and checks
scattered elsewhere can now be deleted.

We now remove the error path at the end of bnxt_reserve_rings() to abort
and reset the TCs if the rings cannot satisfy the TC requirements.  The
open will now fail and the user will have to reduce the TCs and retry.
This failure should be very rare because we first call
bnxt_check_rings() to make sure there is high likelihood of success
before committing.

The default RSS table is rebuilt if the RX rings shrink.  Just like the
previous patch, we have similar existing issues regarding RSS tables
for non-default RSS contexts and user defined n-tuple filters when RX
rings shrink due to MSI-X constraints.  The fixes for these are
deferred to a separate patchset.

Fixes: 1ee581c24dfd ("bnxt_en: Adjust TX rings if reservation is less than requested")
Fixes: 674f50a5b026 ("bnxt_en: Implement new method to reserve rings.")
Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
v7:
Fix the open path with IRQs not yet initialized.
Set the CP rings when returning early with no TX rings.

v6:
Keep the existing behavior of returning -ENOSPC when dynamic MSI-X
vectors cannot grow.

https://lore.kernel.org/netdev/20261210003552.3501459-11-michael.chan@broadcom.com/

v5:
New patch split from patch #12.
Fixed a Sashiko issue in bnxt_init_int_mode() with no rings reserved.
Rebased to handle dynamic MSI-X vectors after:

af449230bd8d ("bnxt_en: Don't keep MSI-X vectors added before FW reserves them")

https://lore.kernel.org/netdev/20261120012921.2537903-10-michael.chan@broadcom.com/
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 110 +++++++++++++++-------
 1 file changed, 76 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index a655bb4fcfb7..f3fa999b14f3 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11727,9 +11727,76 @@ static int bnxt_get_num_msix(struct bnxt *bp)
 	return bnxt_nq_rings_in_use(bp);
 }
 
+/* Adjust rings to fit bp->total_irqs */
+static int bnxt_adj_rings_to_irqs(struct bnxt *bp)
+{
+	int req_rx_rings, req_tx_rings, req_cp_rings, req_tx_per_tc, req_tx_xdp;
+	int ulp_msix = bnxt_get_ulp_msix_num(bp);
+	int min_tx, rc;
+
+	/* Nothing to adjust if rings have not been setup yet, e.g. after
+	 * bnxt_clear_reservations() during devlink reload, or on a VF with
+	 * 0 rings provisioned by the PF.  The caller must ensure that genuine
+	 * ring shortage cannot reach here.
+	 */
+	if (!bp->tx_nr_rings) {
+		bnxt_set_cp_rings(bp, bp->flags & BNXT_FLAG_SHARED_RINGS);
+		return 0;
+	}
+
+	req_tx_rings = bp->tx_nr_rings;
+	req_tx_per_tc = bp->tx_nr_rings_per_tc;
+	req_tx_xdp = bp->tx_nr_rings_xdp;
+	req_rx_rings = bp->rx_nr_rings;
+	req_cp_rings = bp->cp_nr_rings;
+
+	/* Trim rings based upon num of vectors allocated */
+	rc = bnxt_trim_rings(bp, &bp->rx_nr_rings, &bp->tx_nr_rings,
+			     bp->total_irqs - ulp_msix,
+			     bp->flags & BNXT_FLAG_SHARED_RINGS);
+	if (rc)
+		goto adj_irqs_err;
+
+	min_tx = bnxt_min_tx_rings(bp);
+	if (bp->tx_nr_rings < min_tx) {
+		netdev_err(bp->dev, "Not enough MSI-X to satisfy minimum TX rings\n");
+		rc = -ENOMEM;
+		goto adj_irqs_err;
+	}
+
+	bnxt_adj_rings(bp);
+
+	if (bp->bnapi && (req_tx_rings != bp->tx_nr_rings ||
+			  req_rx_rings != bp->rx_nr_rings)) {
+		netdev_err(bp->dev, "Cannot shrink rings once NAPI is allocated\n");
+		rc = -ENOSPC;
+		goto adj_irqs_err;
+	}
+
+	if (req_tx_rings != bp->tx_nr_rings)
+		netdev_warn(bp->dev, "TX rings reduced from %d to %d\n",
+			    req_tx_rings, bp->tx_nr_rings);
+	if (req_rx_rings != bp->rx_nr_rings) {
+		netdev_warn(bp->dev, "RX rings reduced from %d to %d\n",
+			    req_rx_rings, bp->rx_nr_rings);
+		bnxt_check_rss_tbl_lost(bp, req_rx_rings, bp->rx_nr_rings);
+		/* In case we just lost the user configured table */
+		bnxt_reset_dflt_rss_tbl(bp);
+	}
+	return 0;
+
+adj_irqs_err:
+	bp->tx_nr_rings = req_tx_rings;
+	bp->tx_nr_rings_per_tc = req_tx_per_tc;
+	bp->tx_nr_rings_xdp = req_tx_xdp;
+	bp->rx_nr_rings = req_rx_rings;
+	bp->cp_nr_rings = req_cp_rings;
+	return rc;
+}
+
 static int bnxt_init_int_mode(struct bnxt *bp)
 {
-	int i, total_vecs, max, rc, min = 1, ulp_msix, tx_cp, tbl_size;
+	int i, total_vecs, max, rc, min = 1, ulp_msix, tbl_size;
 	struct bnxt_irq *irq_tbl = NULL;
 
 	if (bp->irq_tbl) {
@@ -11774,18 +11841,10 @@ static int bnxt_init_int_mode(struct bnxt *bp)
 		irq_tbl[i].vector = pci_irq_vector(bp->pdev, i);
 
 	bp->total_irqs = total_vecs;
-	/* Trim rings based upon num of vectors allocated */
-	rc = bnxt_trim_rings(bp, &bp->rx_nr_rings, &bp->tx_nr_rings,
-			     total_vecs - ulp_msix, min == 1);
+	rc = bnxt_adj_rings_to_irqs(bp);
 	if (rc)
 		goto msix_setup_exit;
 
-	tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings, bp->tx_nr_rings_xdp,
-				  bp->rx_nr_rings);
-	bp->cp_nr_rings = (min == 1) ?
-			  max_t(int, tx_cp, bp->rx_nr_rings) :
-			  tx_cp + bp->rx_nr_rings;
-
 	mutex_lock(&bp->irq_tbl_lock);
 	bp->irq_tbl = irq_tbl;
 	bp->irq_tbl_size = tbl_size;
@@ -11833,7 +11892,6 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 {
 	bool irq_cleared = false;
 	bool irq_change = false;
-	int tcs = bp->num_tc;
 	int irqs_required;
 	int rc;
 
@@ -11884,17 +11942,6 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 		netdev_err(bp->dev, "ring reservation/IRQ init failure rc: %d\n", rc);
 		return rc;
 	}
-	if (tcs && (bp->tx_nr_rings_per_tc * tcs !=
-		    bp->tx_nr_rings - bp->tx_nr_rings_xdp)) {
-		netdev_err(bp->dev, "tx ring reservation failure\n");
-		netdev_reset_tc(bp->dev);
-		bp->num_tc = 0;
-		if (bp->tx_nr_rings_xdp)
-			bp->tx_nr_rings_per_tc = bp->tx_nr_rings_xdp;
-		else
-			bp->tx_nr_rings_per_tc = bp->tx_nr_rings;
-		return -ENOMEM;
-	}
 	return 0;
 }
 
@@ -13061,7 +13108,7 @@ static int bnxt_hwrm_if_change(struct bnxt *bp, bool up)
 				set_bit(BNXT_STATE_ABORT_ERR, &bp->state);
 				return rc;
 			}
-			/* IRQ will be initialized later in bnxt_request_irq()
+			/* IRQ will be initialized later in __bnxt_open_nic()
 			 * or bnxt_reserve_rings().
 			 */
 			bnxt_clear_int_mode(bp);
@@ -13442,8 +13489,12 @@ static int __bnxt_open_nic(struct bnxt *bp, bool irq_re_init, bool link_re_init)
 	if (rc)
 		return rc;
 
-	if (irq_re_init)
-		bnxt_adj_rings(bp);
+	if (!bp->irq_tbl) {
+		rc = bnxt_init_int_mode(bp);
+		if (rc)
+			return rc;
+	}
+
 	rc = bnxt_alloc_mem(bp, irq_re_init);
 	if (rc) {
 		netdev_err(bp->dev, "bnxt_alloc_mem err: %x\n", rc);
@@ -17197,7 +17248,6 @@ static int bnxt_set_dflt_rings(struct bnxt *bp, bool sh)
 	if (rc && rc != -ECOMM)
 		netdev_warn(bp->dev, "Unable to reserve tx rings\n");
 
-	bnxt_adj_rings(bp);
 	if (sh)
 		bnxt_adj_dflt_rings(bp, true);
 
@@ -17206,7 +17256,6 @@ static int bnxt_set_dflt_rings(struct bnxt *bp, bool sh)
 		rc = __bnxt_reserve_rings(bp, true);
 		if (rc && rc != -ECOMM)
 			netdev_warn(bp->dev, "2nd rings reservation failed.\n");
-		bnxt_adj_rings(bp);
 	}
 	if (rc) {
 		bp->tx_nr_rings = 0;
@@ -17236,8 +17285,6 @@ static int bnxt_init_dflt_ring_mode(struct bnxt *bp)
 	if (rc)
 		goto init_dflt_ring_err;
 
-	bnxt_adj_rings(bp);
-
 	bnxt_set_dflt_rfs(bp);
 
 init_dflt_ring_err:
@@ -17632,11 +17679,6 @@ static int bnxt_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (rc)
 		goto init_err_pci_clean;
 
-	/* No TC has been set yet and rings may have been trimmed due to
-	 * limited MSIX, so we re-initialize the TX rings per TC.
-	 */
-	bp->tx_nr_rings_per_tc = bp->tx_nr_rings;
-
 	if (BNXT_PF(bp)) {
 		if (!bnxt_pf_wq) {
 			bnxt_pf_wq =
-- 
2.51.0

