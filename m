Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863039;
	b=qYmupVg9MyRWBLmI9Sl7l2XST+Af59BkGf1CMcYqTdGZ0p002s5OZDkr7VPcTfrOoUAh
	 m+gKsE5dECSelxSYGyEioOWHzDiP1Qb4Zt2QdFgQjsrVHGng1t83D6b0AsDR0KHONOa+D
	 VElwUc5GJ9ZIkxOYTs17OeYFqcUvLWHp+5zadDEbFqzPfHyFVpaRbqhtHCHHBjv+f600i
	 iaOL42NljAIE6QnBfigIdPpJLllgGL3S9b1yxoLARnVNC0RVZCs6C6mjEgXpjSHjz5CKM
	 d+EZqqx7anAt8L0SKuB4iZ37wr8f/It8GhN9G2Xt+gpJtBOw1tNWY1lzKqQn8FoVuiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863039;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Oa2BWs2NPvK3wRr0z5EhzJvnXYvZ0zJE62j5goQSYbY=;
	b=U+Cs9DDlm4Oo5CxacZD0xuolv5Mp/WBvkx53IgOAdh22ZkOj2tpH3i42iAqU8rw5Y+xp
	 S2ucGwYTdP6+xNDNVHR2zq2zqx09FjyEM1McEOq8rLdVGu4qRlP00y4f39KyeZ94Vnr+w
	 wlbLNzbxt3XB7eEUCcPEiC37PUidLtpO7+7o25TaFedLNwaPI6IoGAbmZk8sDMsH0sLej
	 fkBT97Cd9kiedrWb6hlyGlwv+6Cs0UnaPc/K1HbD3eVRbv/akKIZtOySk5YuaqfXkHTUs
	 4vgxyUI5L7CWuY24LYHvkoD6CS33LHy0Th5as5hzTSI8o5ymXCEtqlE4xRKPl9U7SMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="dQt+f/XC";
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F415606A331
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F415606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dQt+f/XC
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38747f42472so2488846eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863037; x=1797467837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oa2BWs2NPvK3wRr0z5EhzJvnXYvZ0zJE62j5goQSYbY=;
        b=lBthnveXEiiJPGrzxCKasChtWSRyJPm80NBYYbA8QgIfa/cKi7MgP1KsLCpJ9wSS42
         6629uOLARK3kkMDmNAClkHYWc7oXrmTe5h3pSnp+lLSi6mk2XEz/iZwxlUS9Njn3x99D
         +R1vxs18mPxIvScUhFshe0l525CDmUjkQchvhmpmdmCwb4mgDEtQTcuCZ4xgpFb5ZoyW
         P16QMfswkdAPAxds4NOJfvMPuf0V/o5jdNq/kyqPZHVbFannB+QewaCL9fnCPtcYjMf5
         jdazlm+v3k+j+UQJLbWwcAjqGBUnGez7A+xqAzyVVOzzn/JBwhVvbFf+rLzLgZj//6tF
         QySQ==
X-Gm-Message-State: AB4q+uFx4s4IAuwVDyxQdTuA49+mQz++49K4JdZkkFEyi9sVOWp3yyL3
	uBTBQ1p7UehR1R/IRM5OC95kXpF5ESI1W0NIJQNdNRRyKBrqnuaamdRQ0NcjqahPJqRFSuOQ0h+
	zi+pzpmu2T45ZV7WK2Optpz0ZjgQKCU5zoYPjjBjlBldSq6AiD8MrLacikvRC4C+3l7DrqxIB1a
	p2FSpa8TmB3dtmwvKk1B5mXIilmEzDF3Mz4lx37ka8OPrA5eBezO/pvM/Iw3HnNQnQfwdqto80G
	mEF09dw76c=
X-Gm-Gg: AZFdTZdWF7IqWL6IW9Ep0cWFaN50tMLhyxiHtTlJhqO93bpU5Ms5wBxqtreAaEgj0K1
	T487m1BWCtFv6iJ+Y4Ii9BbVExQ+SsyrugDxmkEux6Dzq19DmDtpu4l95DqN1ZfTBSsM70qIQqk
	IE76RmFqLrSZbn4mN06FJcIKCAwdCzSCWdq66uXDv9Y+qkeuWQ7joMauu3F1Pvszck7SSlaKMPs
	eiCgPcjMPT+dzVAdbX90smVQPonjc5PDBitRdmXmUdmZpyc41bLrDsa3EHuslG7N5Qyq+OyKGl4
	P6WsGa6R5YnjS9wsV5juAkPG50be1GQX8Tu7mFv0aQrNsIyG9QMHlPwEGGLGON4/8o9RmzcuRkL
	TG/wzztvU+fVp2PmEgVSW9FCq9CHEmQnSSx2WMafXo89NN0SqnWkT+7TsPsc=
X-Received: by 2002:a05:693c:6399:20b0:375:ed63:5f12 with SMTP id 5a478bee46e88-389bc372704mr4208091eec.22.1796863037252;
        Wed, 09 Dec 2026 16:37:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389bef140e9sm654295eec.26.2026.12.09.16.37.16
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 16:37:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so3293435eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796863035; x=1797467835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oa2BWs2NPvK3wRr0z5EhzJvnXYvZ0zJE62j5goQSYbY=;
        b=dQt+f/XCB8Oyt5O6A+2Z8+W9OgAHqL19G8c3T0p1MWPATF2HQHWQKsTkpb9PILUuSH
         LdegvJt959OaqMhuSbFZEWxwlb1Kq97aFbqqurAvI+ZyD9vwpZ1/9VTOEoSMkBiw2jMc
         +Ob9uY7c9hUlT8XfTntQsElQ1mtx+nw6sJMIQ=
X-Received: by 2002:a05:7300:8cac:b0:389:a992:beeb with SMTP id 5a478bee46e88-389bc34e75amr5841261eec.14.1796863034784;
        Wed, 09 Dec 2026 16:37:14 -0800 (PST)
X-Received: by 2002:a05:7300:8cac:b0:389:a992:beeb with SMTP id 5a478bee46e88-389bc34e75amr5841207eec.14.1796863033898;
        Wed, 09 Dec 2026 16:37:13 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm13042708eec.21.2026.12.09.16.37.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:37:13 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v6 10/10] bnxt_en: Fix ring accounting/validation when IRQs are constrained
Date: Wed,  9 Dec 2026 16:35:52 -0800
Message-ID: <20261210003552.3501459-11-michael.chan@broadcom.com>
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

Similar to the previous patch that handles ring shortages from the FW,
this patch handles MSI-X vector shortages.  We use the similar logic
and infrastructure to adjust the rings if there are not enough MSI-X
vectors to satisfy the current ring configuration.

Add a new bnxt_adj_rings_to_irqs() helper to adjust rings to the
available MSI-X vectors.  The helper will fix and replace the logic
in bnxt_init_int_mode().  Note that the helper will return success
early if rings have not been reserved yet.

bnxt_init_int_mode() can also be called late during open from
bnxt_setup_int_mode() if the IRQs were not initialized earlier, after
bnxt_alloc_mem() has allocated bp->bnapi and the ring structures.  The
rings can no longer be adjusted at that point, so the helper will now
fail instead of silently trimming the rings and leaving them
inconsistent with the already allocated structures.

With the fixes in this patch and the previous patch, we can now
centralize ring adjustments during ring reservations and IRQ
allocations.  Other ring adjustments and checks scattered elsewhere
can now be deleted.

We now remove the error path at the end of bnxt_reserve_rings() to abort
and reset the TCs if the rings cannot satisfy the TC requirements.  The
open will now fail and the user will have to reduce the TCs and retry.
This failure should be very rare because we first call
bnxt_check_rings() to make sure there is high likelihood of success
before committing.

Just like the previous patch, we have similar existing issues regarding
RSS tables for non-default RSS contexts and user defined n-tuple filters
when RX rings shrink due to MSI-X constraints.  The fixes for these are
deferred to a separate patchset.

Fixes: 1ee581c24dfd ("bnxt_en: Adjust TX rings if reservation is less than requested")
Fixes: 674f50a5b026 ("bnxt_en: Implement new method to reserve rings.")
Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
v6:
Keep the existing behavior of returning -ENOSPC when dynamic MSI-X
vectors cannot grow.

v5:
New patch split from patch #9.
Fixed a Sashiko issue in bnxt_init_int_mode() with no rings reserved.
Rebased to handle dynamic MSI-X vectors after:

af449230bd8d ("bnxt_en: Don't keep MSI-X vectors added before FW reserves them")

https://lore.kernel.org/netdev/20261120012921.2537903-10-michael.chan@broadcom.com/
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 100 +++++++++++++++-------
 1 file changed, 67 insertions(+), 33 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 41a1ee253b16..6cf0f2e938d5 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11613,9 +11613,74 @@ static int bnxt_get_num_msix(struct bnxt *bp)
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
+	if (!bp->tx_nr_rings)
+		return 0;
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
+		if (!netif_is_rxfh_configured(bp->dev))
+			bnxt_set_dflt_rss_indir_tbl(bp, NULL);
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
@@ -11660,18 +11725,10 @@ static int bnxt_init_int_mode(struct bnxt *bp)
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
@@ -11719,7 +11776,6 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 {
 	bool irq_cleared = false;
 	bool irq_change = false;
-	int tcs = bp->num_tc;
 	int irqs_required;
 	int rc;
 
@@ -11767,17 +11823,6 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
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
 
@@ -13324,8 +13369,6 @@ static int __bnxt_open_nic(struct bnxt *bp, bool irq_re_init, bool link_re_init)
 	if (rc)
 		return rc;
 
-	if (irq_re_init)
-		bnxt_adj_rings(bp);
 	rc = bnxt_alloc_mem(bp, irq_re_init);
 	if (rc) {
 		netdev_err(bp->dev, "bnxt_alloc_mem err: %x\n", rc);
@@ -17041,7 +17084,6 @@ static int bnxt_set_dflt_rings(struct bnxt *bp, bool sh)
 	if (rc && rc != -ECOMM)
 		netdev_warn(bp->dev, "Unable to reserve tx rings\n");
 
-	bnxt_adj_rings(bp);
 	if (sh)
 		bnxt_adj_dflt_rings(bp, true);
 
@@ -17050,7 +17092,6 @@ static int bnxt_set_dflt_rings(struct bnxt *bp, bool sh)
 		rc = __bnxt_reserve_rings(bp);
 		if (rc && rc != -ECOMM)
 			netdev_warn(bp->dev, "2nd rings reservation failed.\n");
-		bnxt_adj_rings(bp);
 	}
 	if (rc) {
 		bp->tx_nr_rings = 0;
@@ -17080,8 +17121,6 @@ static int bnxt_init_dflt_ring_mode(struct bnxt *bp)
 	if (rc)
 		goto init_dflt_ring_err;
 
-	bnxt_adj_rings(bp);
-
 	bnxt_set_dflt_rfs(bp);
 
 init_dflt_ring_err:
@@ -17476,11 +17515,6 @@ static int bnxt_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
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

