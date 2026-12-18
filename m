Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567468;
	b=1vqdrvk9xKKyPNZpa9XXUvcT4b3Rf1G0NhKojVUeXcN6zaZkzxoxtprDGQlmJDyDU3XU
	 05/C6jsiDNMPGfDbOyhxTafRCFM0IcTnqN0og1+A5z77E+NXEPeUCFdsQFndpjNGyNeQB
	 bSxbhzfaojubfRugNzaouUtPOetbBMDyezehRj/+o+/+Fytd29V96Sfh4RqBmLp3f+Iy8
	 mAQ6OMf9c6q8XJsVcABBlCO32WnCFxAFYeDLQSrCDrlyNpNHzZXm9ySL76GSefTdNRpOh
	 MGAHfxiSuftqFOe/Ddt9bUDUnmqW7ZSm1Zda/hCt/YJwA04wtfQxi6TdpQJGBMxLfNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567468;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=uYF0ioLRhXVwiVUYLhalEZsAN8YemYwhHWXSRCmBqCk=;
	b=T8mQxqHlzaTr6j9QIUoBLOGKcaKI7uQH39rF9BoLlSc4on992Cxix7xUI6mVzjjyRQb6
	 o2xQx9s45glWH26eKfx9hCtEHqlpBk8ZG52F5IeBIa57cLnGNkC7xVP+Z2CV8FrXDEfWH
	 HmKN3QFIlRmryA0G3Pq4YGsXCSJcXPudjoQyp7tiqzeirTglofOQ2EGdmX15CJ3gaA8Wf
	 Hz59cv+oAfvP2kuE4lbg6f1X2TWeHuHvUCX/RWgBgfrMcXBYHN0/L+jin235XIuO4GvwP
	 jLsRdpKgePYH+QubKGfzC9n8VHFKC6r1Vb3ytBj+7E3T5i1Ust9mdt6F+yHgiMpsBSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QdwZtqAJ;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73243606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73243606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QdwZtqAJ
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b9818deaafso439543a91.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567468; x=1798172268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYF0ioLRhXVwiVUYLhalEZsAN8YemYwhHWXSRCmBqCk=;
        b=JX1TDFXFJlhBf5yPA4UVLrvI6guWG3tXzLKWsUXVQX+MtQK5cQnMLLhNIFKeI5Dhon
         uZz0vwmk3mX9h03xmR4DGmR1WnK00Kirfkr6aEUFZ19fSumzl/OYr3HU24YMWO8CBP+c
         Ia99RsUVY+6sIM31zMc66uGRfzxVnnaBFbP7abnn0mRMQrNe/6FxBxaSucBicww4LdiF
         qojWtBPVlYtQrGGITiF70kZWQ3mXLzGwu/gWtj7U4gKbPxxlNWXJhkHOIOIgkCyEUM/I
         ujYBCHmiaMs4/8BpSEoQ++JJK4WI47I6mTd8dYOAoxBMl6nYeG00li0L9LoOoRZ8EHrO
         nhRw==
X-Gm-Message-State: AB4q+uHAxowEsOpiqJfWOq5u9K20lUXrooWoX2qDFn3SlTsGYkSb8hk3
	6CpVOjGwmMpKj3/uNHKGGnPzeQdKEb4xcrgJfG8krl1Uv2ZZggt+Yi1hEezOq5hQRzDe7xwYvSN
	V8aTQZoJxYOcFkCMGnroJRJTVVDBCuqejlY0YH51mXLBEngpXasMhUA90WZj52M3r/TVe/KwO2G
	6dJQyq1rNUtIAvqpQmGZSlVxn7dlqeW5Ry979BPr9EUALSe1GzG8x18bSm+xE1kNxeVQcJQdebA
	GV+96GmrtQ=
X-Gm-Gg: AZFdTZePna4KpqyTGEeHwYQ3i2AIKs1E4tKaca2ydToTc3NSb/uFMLK2hakFtLjKmfT
	fpyQBz0yF2xGv8fA3IOIdrx2puI8Oc+rFz5fhKGq5+nR603nAXqom5GR6O+Tf6ijraSoVTCLMxc
	aZp1qjxLG42AHMiP0rwUm2Ct6RLmlNDNpUiQwCVtGLKhYbnVasVQ8IYV1JOUFiMZuw4Ay3giHz7
	c1hIQOe8nMXrNoaifFdNY7fYXIixY5D73ZKxAeG5EvRWzt01K0LP2c+gBh9w8AfvdwzaGAUON3s
	TWOx0W4IUZrboj0Frh4qNEnGr9p3wh8uBxh+FrB65XpMM9HGOpvKvRyMCr2sWlDYIC1dSySs/qX
	1WSIPnwmwazzQBcoVOS2sN4zGnqYbbmM4Vl7zyNbCAX+oEVpH/h2IpxYnfLPX1/IrXplgNDzzB3
	hdj3cY6Uz3I5sMAUbWez/oBEEPLxODeaum48UfI4yn6mU=
X-Received: by 2002:a17:90b:51cf:b0:3b9:5393:1fa1 with SMTP id 98e67ed59e1d1-3b96fe84836mr3269928a91.6.1797567467743;
        Thu, 17 Dec 2026 20:17:47 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9893d2095sm249232a91.1.2026.12.17.20.17.47
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:47 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so4084568eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567466; x=1798172266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYF0ioLRhXVwiVUYLhalEZsAN8YemYwhHWXSRCmBqCk=;
        b=QdwZtqAJqvpJiDHj42p4osUdsm3cIcSqBjSu/vVDnJ7LRXowzRu0UBFEpMoBWWGXGq
         8ejCrN71seCLPs8jgLeW/EnR02cU5qnyR2LQA1uzXr+BVOr4meUjsLqGtdeT92BCtzhL
         /GRbh/OOq1GE3OMOtErxbDhX8+pb9Gohj0r4Q=
X-Received: by 2002:a05:7301:9f0a:b0:386:2184:42a7 with SMTP id 5a478bee46e88-38a725853a9mr5598875eec.10.1797567465511;
        Thu, 17 Dec 2026 20:17:45 -0800 (PST)
X-Received: by 2002:a05:7301:9f0a:b0:386:2184:42a7 with SMTP id 5a478bee46e88-38a725853a9mr5598825eec.10.1797567464667;
        Thu, 17 Dec 2026 20:17:44 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:44 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 13/13] bnxt_en: Fix ring accounting/validation when IRQs are constrained
Date: Thu, 17 Dec 2026 20:16:45 -0800
Message-ID: <20261218041645.3889945-14-michael.chan@broadcom.com>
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

https://lore.kernel.org/netdev/20261214113203.3711275-14-michael.chan@broadcom.com/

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
index 9189d40469e0..92031a5b8f32 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11734,9 +11734,76 @@ static int bnxt_get_num_msix(struct bnxt *bp)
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
@@ -11781,18 +11848,10 @@ static int bnxt_init_int_mode(struct bnxt *bp)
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
@@ -11840,7 +11899,6 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 {
 	bool irq_cleared = false;
 	bool irq_change = false;
-	int tcs = bp->num_tc;
 	int irqs_required;
 	int rc;
 
@@ -11891,17 +11949,6 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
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
 
@@ -13068,7 +13115,7 @@ static int bnxt_hwrm_if_change(struct bnxt *bp, bool up)
 				set_bit(BNXT_STATE_ABORT_ERR, &bp->state);
 				return rc;
 			}
-			/* IRQ will be initialized later in bnxt_request_irq()
+			/* IRQ will be initialized later in __bnxt_open_nic()
 			 * or bnxt_reserve_rings().
 			 */
 			bnxt_clear_int_mode(bp);
@@ -13449,8 +13496,12 @@ static int __bnxt_open_nic(struct bnxt *bp, bool irq_re_init, bool link_re_init)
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
@@ -17218,7 +17269,6 @@ static int bnxt_set_dflt_rings(struct bnxt *bp, bool sh)
 	if (rc && rc != -ECOMM)
 		netdev_warn(bp->dev, "Unable to reserve tx rings\n");
 
-	bnxt_adj_rings(bp);
 	if (sh)
 		bnxt_adj_dflt_rings(bp, true);
 
@@ -17227,7 +17277,6 @@ static int bnxt_set_dflt_rings(struct bnxt *bp, bool sh)
 		rc = __bnxt_reserve_rings(bp, true);
 		if (rc && rc != -ECOMM)
 			netdev_warn(bp->dev, "2nd rings reservation failed.\n");
-		bnxt_adj_rings(bp);
 	}
 	if (rc) {
 		bp->tx_nr_rings = 0;
@@ -17257,8 +17306,6 @@ static int bnxt_init_dflt_ring_mode(struct bnxt *bp)
 	if (rc)
 		goto init_dflt_ring_err;
 
-	bnxt_adj_rings(bp);
-
 	bnxt_set_dflt_rfs(bp);
 
 init_dflt_ring_err:
@@ -17653,11 +17700,6 @@ static int bnxt_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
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

