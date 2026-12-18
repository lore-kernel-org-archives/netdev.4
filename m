Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567467;
	b=VcFyTVAXBjuJ17ALrMI3/SULCRXxLIHRb9Lje/3rnkPt0EkObsWUttZibzW7ZB02I/UE
	 DHeXN3k3FMX7hhgytuITAK9wzJbfoA3lNO+BhlX/4Iq3M8u7ZliJhxehSskK+XgvgqU8T
	 AOIhSiyLPJuMeQpAhiT94eimiZIpjNLQGYjKxeFhX2kwwamr6/i6ThcIP+MkJbwhdVM4j
	 1VH3+wM5ZzBYE+UIO8XB6t5vqWXvAsoMNOnISPcwIu9LuYPplV+Kq+XzCOOEy1XsrxeFj
	 RUBp4rYTVViog32XR4uvmSqZDizlNPEbrLP6w4G44cwQq2lUnX5/ifa2469ojzRSq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567467;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=85/zayTIGqElcSCQ2/dplsz7q6XOr8uukk3v3StQcWY=;
	b=LDc1VhJs8kwSDwmCZpu1ahMaSprqLMU8XLt38nSfFJS/3UV7kPCg33gv+BPoWucwV9Ua
	 owdMg2q2uaxwKbK5wHJeQnXfDLWJtgQofcRcoFkZWdGthOhz3wXUqikM40767k3Msf2fW
	 qRcC1ZkOz9deiY9FUEwWd3t9Cm1K5mdoqaAbWLZ25dQVe/Qtp4F/2hUmgndA19/HW7ymH
	 WqK1YGKt0slUN0gUC7Q4JTCNMwwKZX8m+APOXnfo57sFo3R7AgLfu9C+DlvA6OeEUELm+
	 cmYPz4uGS75UgakhBVyBqOgWBo6kbb0Z7T11nOx4PjyI1xBQcC5dhlP/ArmHRBrfrQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ATlkbREw;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49729606A339
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49729606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ATlkbREw
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1066231b3a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567467; x=1798172267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85/zayTIGqElcSCQ2/dplsz7q6XOr8uukk3v3StQcWY=;
        b=J+4YoqDxyYSCGep/kaUOMp0rFqCpYRlY2pm4y9zCUrZi9JQsX1rwocDOUzhY8Hw9Qh
         v03A3PU3GKdtYznUH1UuF1c0vCfLM3+KucUCZywfA9yRZRm4Qjf2ky+Y+5nYtkh8Moby
         DYbpP6n2DObR0r/1JPqhZi/qZ7jjVRLGw0q/LUYzewPnNEAblZbc10kerKnZCOfHAe8K
         kZVEq+obKZDJsubIFWkebPZHe1lCcYfUSRdQ0zUYcT9ohyD1KZ2ymfQvurHwT4YtUhrr
         lI2eZTq6SeyuWbHi0fHX1iVZHDXAnXHN01DpG6kx91FxWVLGw9AXY5fwu1ecPEMfrlIL
         Y6Mw==
X-Gm-Message-State: AB4q+uEfpsN2gYnod/+bjOlqiZWHMnuvrk/YsVHs72wjWVEAgn5l1IPS
	vp/8pMtjILoA7UYmjqZYgK61/gOttzryQ+hg8YTlsueyLoiAdR5I+noKDdxxl5tuouFPToIcZfl
	Qnvt2NcdL8/heTk8x58hNgiI0Fl1z/ccHnQzkffE2Y9j9TO/hClm4tlIHHKAnaq6Jzi5ZWNU+lb
	iGQ4Xx9VS5029U9FO27sco33VNgLDS3u3z/hC/sj96OsXdL6TvQFwNiuyGw0MD3uKtbLDhStmRT
	zz6v5iK7lc=
X-Gm-Gg: AZFdTZciSz8VhwSqYhpL4Q4bJIEvmOqbZw7e4RwfKkqmvfXyGhNP9jmJCtDNmYYazj+
	PANQ/hhvSFzbFN2o+sfVqODeAnvtnqWcRuRfMXS6/hJ5w+zJSTw9kpioR3LDOdjuCrkh7yJmaUV
	SiXBUf3Ngh7fbwx439NTWbjVyvN5e+3dw6QgHwXa3K1c3t3bjxBvc/dJzbCvtcHs0UMQDXy3ocQ
	eGuJO7DJ7OqjwJ3hhx/4M6vbkVrMrVmpwZ+BgtWNKdjAcASTDtSJDrGEovHd9v6qDuUulTnaVOV
	/ifJMTh/FqUOXGzXSqT9f46AqmDlCVVHMnEbYeVpOTUZlem8yQu85Nl6NA+X+XcjsiSRTIcGEyj
	W8YtAKbSMR02Wrpa+dAjZcpZ+gCPiCVL49AwmO4nCAflUdkaNJuHU3EPEPeqSXSkpa9HgSTn7WP
	HaVWltE49Km+E0BDC6O1oNz0hEYW4Fh2vhEVLR0nmdwqI=
X-Received: by 2002:a05:6a00:7482:b0:8f2:2da3:d5e0 with SMTP id d2e1a72fcca58-8f22da3d8e5mr498794b3a.32.1797567466520;
        Thu, 17 Dec 2026 20:17:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8ef7a2afcc9sm311644b3a.6.2026.12.17.20.17.46
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso1871640c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567465; x=1798172265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85/zayTIGqElcSCQ2/dplsz7q6XOr8uukk3v3StQcWY=;
        b=ATlkbREwh6zA5E0m2Iudtof3YgXF2s2rbTDQ17z5NFw3sBReKyeeKXQceXzKENUw6D
         KBCspcLbzfIh7BTlX15ezdZjnPtYeH+pTHKPOJ+92flivUOCWrH2FiMNA9SVI2Tr/Akx
         hqWn1ne2qJVrKphqcUGlNY2IhdYoOka3UWp8w=
X-Received: by 2002:a05:7022:e806:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1bc0bf1fc3dmr3757744c88.32.1797567464368;
        Thu, 17 Dec 2026 20:17:44 -0800 (PST)
X-Received: by 2002:a05:7022:e806:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1bc0bf1fc3dmr3757709c88.32.1797567463462;
        Thu, 17 Dec 2026 20:17:43 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:42 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 12/13] bnxt_en: Fix ring accounting/validation when rings are constrained by FW
Date: Thu, 17 Dec 2026 20:16:44 -0800
Message-ID: <20261218041645.3889945-13-michael.chan@broadcom.com>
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

When __bnxt_reserve_rings() reserves fewer TX rings than requested,
and an XDP program is attached, the driver used to blindly subtract
bp->tx_nr_rings_xdp from bp->tx_nr_rings, potentially causing an integer
underflow.

This patch mainly fixes the existing bnxt_adj_tx_rings(),
bnxt_rings_ok(), some ring helpers, and __bnxt_reserve_rings():

1. bnxt_adj_tx_rings() is now renamed bnxt_adj_rings() to reflect that
all rings (tx, rx, cp) may adjust if needed.  It will now correctly
scale down TX rings for XDP and TCs evenly.  In combined channel mode,
RX and TX rings are now clamped to match each other - required by
XDP's 1:1 TX/RX mapping and now applied to non-XDP mode for
consistency.  CP rings will also be reduced if necessary.  Any
leftover rings after integer division are intentionally left unused
and stay reserved until the next reservation.

2. bnxt_rings_ok() is now updated to robustly check for the absolute
minimum viable ring configuration to support the TC and XDP settings.
We now call bnxt_rings_ok() first in the reservation path before
calling bnxt_adj_rings() to guarantee no math underflow or ring
truncation to 0.

3. bnxt_num_cp_to_tx()/bnxt_num_tx_to_cp() helpers are used while
trimming the rings with possible ring shortages.  These helpers now
use the passed in tx_xdp (now used as boolean) and rx parameters to
accurately scale and clamp the XDP rings.

4. __bnxt_reserve_rings() now only calls bnxt_adj_rings() if
bp->bnapi has not been allocated.  In this context, we may be expanding
and asking for more rings than FW can grant and we need to call
bnxt_adj_rings() for possible adjustments.  We now abort
__bnxt_reserve_rings() for all fatal conditions through the common
reserve_rings_exit label.  We now leave the ring counts unchanged and
the ULP resources reconciled during abort.  If bp->bnapi has been
allocated, a reservation that would shrink the rings now fails with
-ENOSPC because the NAPI and ring arrays cannot be resized at this
point.  For this reason, __bnxt_open_nic() now calls bnxt_adj_rings()
only when irq_re_init is true.

With the stricter minimum, a TX grant below the TC requirement now
fails the reservation instead of silently resetting the TC
configuration.  The TC reset error path at the end of
bnxt_reserve_rings() is still needed for IRQ shortages and will be
removed in the next patch when that path is fixed.

We also need to reset the RSS table of the default context as needed
if the RX rings have shrunk.  bnxt_adj_rings() can reduce
bp->rx_nr_rings after the reservation has completed, so call
bnxt_reset_dflt_rss_tbl() at the end to rebuild the default RSS
table before bnxt_alloc_mem() sizes bp->rx_ring[].

Similarly, we need to save and restore bp->rx_nr_rings in
bnxt_xdp_set(), together with bp->tx_nr_rings_per_tc that
bnxt_xdp_apply_cfg() uses to rebuild bp->tx_nr_rings, so that a
failed XDP attach does not leave the channel count permanently
reduced.

As noted in the cover letter, we have similar existing issues
regarding RSS tables for non-default RSS contexts and user defined
n-tuple filters when RX rings shrink due to FW or MSI-X constraints.
The fixes for these are deferred to a separate patchset.

The next patch will fix similar issues when MSI-X vectors are
constrained.  The 2 patches together fix these ring shortage issues
more completely.

These existing issues were detected by Sashiko when reviewing the
new kTLS patchset (patch #3 of 15):

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260810051358.1244418-7-michael.chan@broadcom.com

Fixes: 1ee581c24dfd ("bnxt_en: Adjust TX rings if reservation is less than requested")
Fixes: 674f50a5b026 ("bnxt_en: Implement new method to reserve rings.")
Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
v8:
Describe the new -ENOSPC failure and the irq_re_init condition in the
commit message.

v7:
Use the new helper bnxt_reset_dflt_rss_tbl() to reset the default RSS
table after rings are reduced.
Save and restore rings in bnxt_xdp_set() if reopen fails.

https://lore.kernel.org/netdev/20261214113203.3711275-13-michael.chan@broadcom.com/

v6:
Update commit message.

https://lore.kernel.org/netdev/20261210003552.3501459-10-michael.chan@broadcom.com/

v5:
Split out the MSI-X changes to the new patch #13.

https://lore.kernel.org/netdev/20261120012921.2537903-9-michael.chan@broadcom.com/

v4:
Fix bnxt_num_cp_to_tx()/bnxt_num_tx_to_cp() helpers to fix the
ring trimming issue reported by Sashiko.

https://lore.kernel.org/netdev/20261016064427.496944-9-michael.chan@broadcom.com/

v3:
No longer have to deal with dropped NITRO A0
Fix the dynamic IRQ code path in bnxt_reserve_rings().
Use the proper __bnxt_num_tx_to_cp() in bnxt_rings_ok().

https://lore.kernel.org/netdev/20261012220827.340998-8-michael.chan@broadcom.com/

v2:
Reduce RX and CP rings if needed when TX rings are reduced to keep it
consistent.
Handle NITRO_A0 special RX requirements to keep it consistent.
Fix all unwind issues in these code paths.

https://lore.kernel.org/netdev/20260928041712.3467803-7-michael.chan@broadcom.com/

v1:
https://lore.kernel.org/netdev/20260831024342.2161156-2-michael.chan@broadcom.com/
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c     | 136 ++++++++++++++----
 drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.c |   6 +-
 2 files changed, 111 insertions(+), 31 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index fbe438ab72e1..9189d40469e0 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -8210,10 +8210,32 @@ static void bnxt_copy_reserved_rings(struct bnxt *bp, struct bnxt_hw_rings *hwr)
 	}
 }
 
+static int bnxt_min_tx_rings(struct bnxt *bp)
+{
+	int min_tx = bp->num_tc ? bp->num_tc : 1;
+
+	return bp->tx_nr_rings_xdp ? min_tx + 1 : min_tx;
+}
+
 static bool bnxt_rings_ok(struct bnxt *bp, struct bnxt_hw_rings *hwr)
 {
-	return hwr->tx && hwr->rx && hwr->cp && hwr->grp && hwr->vnic &&
-	       hwr->stat && (hwr->cp_p5 || !(bp->flags & BNXT_FLAG_CHIP_P5_PLUS));
+	int min_tx, min_tx_xdp = 0;
+	int min_rx = 1;
+	int min_cp;
+	int tx_cp;
+
+	min_tx = bnxt_min_tx_rings(bp);
+	if (bp->tx_nr_rings_xdp)
+		min_tx_xdp = 1;
+
+	tx_cp = bnxt_num_tx_to_cp(bp, min_tx, min_tx_xdp, min_rx);
+	if (bp->flags & BNXT_FLAG_SHARED_RINGS)
+		min_cp = max(tx_cp, min_rx);
+	else
+		min_cp = tx_cp + min_rx;
+	return hwr->tx >= min_tx && hwr->rx >= min_rx && hwr->cp >= min_cp &&
+	       hwr->grp && hwr->vnic && hwr->stat &&
+	       (hwr->cp_p5 || !(bp->flags & BNXT_FLAG_CHIP_P5_PLUS));
 }
 
 /* Check to see if we need to reset the user configured RSS table
@@ -8231,10 +8253,13 @@ static void bnxt_check_rss_tbl_lost(struct bnxt *bp, int old_rx, int new_rx)
 }
 
 static int bnxt_get_avail_msix(struct bnxt *bp, int num);
+static void bnxt_adj_rings(struct bnxt *bp);
 
 static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 {
 	struct bnxt_en_dev *edev = bp->edev[BNXT_AUXDEV_RDMA];
+	int req_rx_rings = bp->rx_nr_rings;
+	int req_tx_rings = bp->tx_nr_rings;
 	struct bnxt_hw_rings hwr = {0};
 	int cp = bp->cp_nr_rings;
 	int rx_rings, tx_cp, rc;
@@ -8277,7 +8302,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 
 	rc = bnxt_hwrm_reserve_rings(bp, &hwr);
 	if (rc)
-		return rc;
+		goto reserve_rings_exit;
 
 	bnxt_copy_reserved_rings(bp, &hwr);
 
@@ -8286,8 +8311,10 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 		if (hwr.rx >= 2) {
 			rx_rings = hwr.rx >> 1;
 		} else {
-			if (netif_running(bp->dev))
-				return -ENOMEM;
+			if (netif_running(bp->dev)) {
+				rc = -ENOMEM;
+				goto reserve_rings_exit;
+			}
 
 			bp->flags &= ~BNXT_FLAG_AGG_RINGS;
 			bp->flags |= BNXT_FLAG_NO_AGG_RINGS;
@@ -8302,49 +8329,67 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 		hwr.stat -= bnxt_get_ulp_stat_ctxs(bp);
 	hwr.cp = min_t(int, hwr.cp, hwr.stat);
 	rc = bnxt_trim_rings(bp, &rx_rings, &hwr.tx, hwr.cp, sh);
+	if (rc)
+		goto reserve_rings_exit;
+
+	if (bp->bnapi && (rx_rings < req_rx_rings ||
+			  hwr.tx < req_tx_rings)) {
+		netdev_err(bp->dev, "Unexpected ring shrinkage %d/%d RX/TX to %d/%d\n",
+			   req_rx_rings, req_tx_rings, rx_rings, hwr.tx);
+		rc = -ENOSPC;
+		goto reserve_rings_exit;
+	}
 	if (bp->flags & BNXT_FLAG_AGG_RINGS)
 		hwr.rx = rx_rings << 1;
 	tx_cp = bnxt_num_tx_to_cp(bp, hwr.tx, bp->tx_nr_rings_xdp, rx_rings);
 	hwr.cp = sh ? max_t(int, tx_cp, rx_rings) : tx_cp + rx_rings;
-	if (hwr.tx != bp->tx_nr_rings) {
-		netdev_warn(bp->dev,
-			    "Able to reserve only %d out of %d requested TX rings\n",
-			    hwr.tx, bp->tx_nr_rings);
+
+	if (!bnxt_rings_ok(bp, &hwr)) {
+		rc = -ENOMEM;
+		goto reserve_rings_exit;
 	}
 	bp->tx_nr_rings = hwr.tx;
+	bp->rx_nr_rings = rx_rings;
+	bp->cp_nr_rings = hwr.cp;
+
+	if (!bp->bnapi)
+		bnxt_adj_rings(bp);
 
+	if (req_tx_rings != bp->tx_nr_rings) {
+		netdev_warn(bp->dev,
+			    "Able to reserve only %d out of %d requested TX rings\n",
+			    bp->tx_nr_rings, req_tx_rings);
+	}
 	/* If we cannot reserve all the RX rings, reset the RSS map only
 	 * if absolutely necessary
 	 */
-	if (rx_rings != bp->rx_nr_rings) {
+	if (req_rx_rings != bp->rx_nr_rings) {
 		netdev_warn(bp->dev, "Able to reserve only %d out of %d requested RX rings\n",
-			    rx_rings, bp->rx_nr_rings);
-		bnxt_check_rss_tbl_lost(bp, bp->rx_nr_rings, rx_rings);
+			    bp->rx_nr_rings, req_rx_rings);
+		bnxt_check_rss_tbl_lost(bp, req_rx_rings, bp->rx_nr_rings);
 	}
-	bp->rx_nr_rings = rx_rings;
-	bp->cp_nr_rings = hwr.cp;
 
 	/* Fall back if we cannot reserve enough HW RSS contexts */
 	if ((bp->rss_cap & BNXT_RSS_CAP_LARGE_RSS_CTX) &&
 	    hwr.rss_ctx < bnxt_get_total_rss_ctxs(bp, &hwr))
 		bp->rss_cap &= ~BNXT_RSS_CAP_LARGE_RSS_CTX;
 
-	if (!bnxt_rings_ok(bp, &hwr))
-		return -ENOMEM;
-
 	bnxt_reset_dflt_rss_tbl(bp);
 
+reserve_rings_exit:
 	if (!bnxt_ulp_registered(edev) && BNXT_NEW_RM(bp)) {
 		int resv_msix, resv_ctx, ulp_ctxs;
 		struct bnxt_hw_resc *hw_resc;
 
 		hw_resc = &bp->hw_resc;
 		if (irq_re_init) {
-			resv_msix = hw_resc->resv_irqs - bp->cp_nr_rings;
+			resv_msix = max_t(int, hw_resc->resv_irqs -
+					  bp->cp_nr_rings, 0);
 			ulp_msix = min_t(int, resv_msix, ulp_msix);
 			bnxt_set_ulp_msix_num(bp, ulp_msix);
 		}
-		resv_ctx = hw_resc->resv_stat_ctxs  - bp->cp_nr_rings;
+		resv_ctx = max_t(int, hw_resc->resv_stat_ctxs - bp->cp_nr_rings,
+				 0);
 		ulp_ctxs = min(resv_ctx, bnxt_get_ulp_stat_ctxs(bp));
 		bnxt_set_ulp_stat_ctxs(bp, ulp_ctxs);
 	}
@@ -11481,14 +11526,27 @@ int bnxt_num_tx_to_cp(struct bnxt *bp, int tx, int tx_xdp, int rx)
 {
 	int tcs = bp->num_tc ? bp->num_tc : 1;
 
+	if (tx_xdp) {
+		tx_xdp = tx / (tcs + 1);
+		tx_xdp = min(tx_xdp, rx);
+	}
 	return __bnxt_num_tx_to_cp(bp, tx, tcs, tx_xdp);
 }
 
 static int bnxt_num_cp_to_tx(struct bnxt *bp, int tx_cp, int tx_xdp, int rx)
 {
 	int tcs = bp->num_tc ? bp->num_tc : 1;
+	int cp_per_tc;
 
-	return (tx_cp - tx_xdp) * tcs + tx_xdp;
+	if (tx_xdp) {
+		/* The CP rings are divided equally between XDP TX rings and
+		 * the regular TX rings.
+		 */
+		cp_per_tc = tx_cp / 2;
+		cp_per_tc = min(cp_per_tc, rx);
+		return cp_per_tc * (tcs + 1);
+	}
+	return tx_cp * tcs;
 }
 
 static int bnxt_trim_rings(struct bnxt *bp, int *rx, int *tx, int max,
@@ -13348,13 +13406,30 @@ static void bnxt_set_xdp_tx_rings(struct bnxt *bp)
 	bp->tx_nr_rings += bp->tx_nr_rings_xdp;
 }
 
-static void bnxt_adj_tx_rings(struct bnxt *bp)
+static void bnxt_adj_rings(struct bnxt *bp)
 {
-	/* Make adjustments if reserved TX rings are less than requested */
-	bp->tx_nr_rings -= bp->tx_nr_rings_xdp;
-	bp->tx_nr_rings_per_tc = bnxt_tx_nr_rings_per_tc(bp);
-	if (bp->tx_nr_rings_xdp)
-		bnxt_set_xdp_tx_rings(bp);
+	int tcs = bp->num_tc ? bp->num_tc : 1;
+	int rx = bp->rx_nr_rings;
+
+	/* Make adjustments to rings based on TC/XDP/shared rings policies */
+	if (bp->tx_nr_rings_xdp) {
+		tcs++;
+		bp->tx_nr_rings_per_tc = bp->tx_nr_rings / tcs;
+		bp->tx_nr_rings_xdp = bp->tx_nr_rings_per_tc;
+	} else {
+		bp->tx_nr_rings_per_tc = bnxt_tx_nr_rings_per_tc(bp);
+	}
+
+	if (bp->flags & BNXT_FLAG_SHARED_RINGS) {
+		bp->tx_nr_rings_per_tc = min(bp->tx_nr_rings_per_tc, rx);
+		bp->rx_nr_rings = bp->tx_nr_rings_per_tc;
+		if (bp->tx_nr_rings_xdp)
+			bp->tx_nr_rings_xdp = bp->tx_nr_rings_per_tc;
+	}
+
+	bp->tx_nr_rings = bp->tx_nr_rings_per_tc * tcs;
+	bnxt_set_cp_rings(bp, bp->flags & BNXT_FLAG_SHARED_RINGS);
+	bnxt_reset_dflt_rss_tbl(bp);
 }
 
 static int __bnxt_open_nic(struct bnxt *bp, bool irq_re_init, bool link_re_init)
@@ -13374,7 +13449,8 @@ static int __bnxt_open_nic(struct bnxt *bp, bool irq_re_init, bool link_re_init)
 	if (rc)
 		return rc;
 
-	bnxt_adj_tx_rings(bp);
+	if (irq_re_init)
+		bnxt_adj_rings(bp);
 	rc = bnxt_alloc_mem(bp, irq_re_init);
 	if (rc) {
 		netdev_err(bp->dev, "bnxt_alloc_mem err: %x\n", rc);
@@ -17142,7 +17218,7 @@ static int bnxt_set_dflt_rings(struct bnxt *bp, bool sh)
 	if (rc && rc != -ECOMM)
 		netdev_warn(bp->dev, "Unable to reserve tx rings\n");
 
-	bnxt_adj_tx_rings(bp);
+	bnxt_adj_rings(bp);
 	if (sh)
 		bnxt_adj_dflt_rings(bp, true);
 
@@ -17151,7 +17227,7 @@ static int bnxt_set_dflt_rings(struct bnxt *bp, bool sh)
 		rc = __bnxt_reserve_rings(bp, true);
 		if (rc && rc != -ECOMM)
 			netdev_warn(bp->dev, "2nd rings reservation failed.\n");
-		bnxt_adj_tx_rings(bp);
+		bnxt_adj_rings(bp);
 	}
 	if (rc) {
 		bp->tx_nr_rings = 0;
@@ -17181,7 +17257,7 @@ static int bnxt_init_dflt_ring_mode(struct bnxt *bp)
 	if (rc)
 		goto init_dflt_ring_err;
 
-	bnxt_adj_tx_rings(bp);
+	bnxt_adj_rings(bp);
 
 	bnxt_set_dflt_rfs(bp);
 
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.c b/drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.c
index 161e0dd62be6..9a5bf9c1617b 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.c
@@ -403,10 +403,10 @@ static void bnxt_xdp_apply_cfg(struct bnxt *bp, int tx_xdp)
 
 static int bnxt_xdp_set(struct bnxt *bp, struct bpf_prog *prog)
 {
+	int old_tx_xdp, old_tx_per_tc, old_rx;
 	struct net_device *dev = bp->dev;
 	int tx_xdp = 0, rc, tc;
 	struct bpf_prog *old;
-	int old_tx_xdp;
 
 	netdev_assert_locked(dev);
 
@@ -440,6 +440,8 @@ static int bnxt_xdp_set(struct bnxt *bp, struct bpf_prog *prog)
 		bnxt_close_nic(bp, true, false);
 
 	old_tx_xdp = bp->tx_nr_rings_xdp;
+	old_tx_per_tc = bp->tx_nr_rings_per_tc;
+	old_rx = bp->rx_nr_rings;
 	old = xchg(&bp->xdp_prog, prog);
 	bnxt_xdp_apply_cfg(bp, tx_xdp);
 
@@ -448,6 +450,8 @@ static int bnxt_xdp_set(struct bnxt *bp, struct bpf_prog *prog)
 		/* a detach cannot be undone, only an attach */
 		if (rc && prog) {
 			WRITE_ONCE(bp->xdp_prog, old);
+			bp->rx_nr_rings = old_rx;
+			bp->tx_nr_rings_per_tc = old_tx_per_tc;
 			bnxt_xdp_apply_cfg(bp, old_tx_xdp);
 			return rc;
 		}
-- 
2.51.0

