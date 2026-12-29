Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537842;
	b=mZVqT4Njz3ToMXcyBoCE8mOTmhgG/3AxRmugrOggErdCD+s3zZcvf0sdce1QHRBJRpz4
	 zQ/+w8+FBHQJPNkVjs4CI0U7PCIHarrNNUgHqaLGxYvbSanNcCyikcHJkVd38d73hpMnw
	 DjTBCrc0yuvHZKOwkWucK5WpDvvg2baoyRBlA2tg24yfCRai3lHo2ONC2OFEAfuBn85sb
	 FlPy07Y/YLPiSwhq93fvGg8Hl4ZM26MTnIupH3CJ6k4GuaWyxSZTTpG/2LdAognSN+D0Q
	 LCZtD5EFUyS9zBwCKT6HhTmCshs2OZuFEL3IsmX6DjnUp445TvU1Sm7fCssSkdRNu4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537842;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=FLrA3Wmveq0en4cYxhlIhEMbtCJXpsQM8C+DyODT+yY=;
	b=eougIWOOnheWa2Ma/KDBKwIf04cAF19TdE8KSvuNTEn9PoVh4VacDD3p8l+hJHO28R8Z
	 JTaqMjpey/pfWOXx7GSXYTKjIA7hUizO7DC+do/8mMI58h7VV3eBEhc2HZqKA8CIg8Xxv
	 n/bR6vd2ds3eZ/DeCchRE7H+FEr4Lo+R5ekg4CVHvkRkddjaGmyCafcv3UKquDupDjZMj
	 BfYwIdd2AF3sEVzhA5EUeCyG4oktGFLWgNr261a2fPhI3mjtAAqiK4+ZRrYOSkePW2sHD
	 tpyWL8fQJaA1emevBC3wRWkAq0tYhMQcd8XFhElmbIG+YPbjYfz1d/BJ+Fv8cV8i8KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PqAAqqtT;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCCB606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PqAAqqtT
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce1525052a1so2201220a12.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:50:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537841; x=1799142641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLrA3Wmveq0en4cYxhlIhEMbtCJXpsQM8C+DyODT+yY=;
        b=szRPKJe2PLvo9sGLjyxOUAIsaqog23UAm5ntLUI55wy2VzB8Q8aQOlMdegQAvZ8FpE
         163pBO8uEXJ/6CeKbPrkz9khKFFJSEInDOG2H+H58s7GdXo4jWuaKJ6knR1j/vwMGTFC
         2R7wpdDqHFT1F7y/8zY2pBtjxyFe6DBAtAT8CGEc1VP4cSMPx927Vz8fusLgpyDLbmo/
         V9Ex1sKkQrBKYs/c5Do6rOXb9tLA9ADD4rE1Q7T0rNu0m2E08aBIYfKcuFQrmEzUiHPi
         wgq6fbB/wBFNEQc+N8L5mQ1E66Xure7Es87AfDb7iEmASe9U6TOE0wTFDOkBPhtdu0At
         X1Gg==
X-Forwarded-Encrypted: i=1; AL+hErGSd2BBunU18acjE6Q3C+udALS7/w76HXOhz9Cc80GSHdvKErW2TrbT+lEs3GforoNnOksLWDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrAx4mSGKVGgZNMIeSa/hZh+NAUg8IdxgOQtN31ne9H950Gs/a
	jaaXNneDGEb8sgC4M1CtfUZ7H+IvLphSmyvXD3gdK2idzrXmpAcLsEvv/YyRjW1vbwb95yx3cZ9
	P04bVThF5BT9FlUFF41M+TNVjGKucqIfdyi15GTdxdFz57dfq5ee/r3EVavjjx4lDR4pulJq02F
	QBFGPScwYzpu36Roz3GIBvAY0puCiryTX2UprzX4CZfsSGQ8WzXNksPfzJbRYt+EL4cgYpRx4bD
	CddKHMq088=
X-Gm-Gg: AZFdTZdIif8L9wpcu9/Kl2eORGGZpgwQ7qJUOmEEB1ZAeLa5G5g3JpALddLTbES60Zd
	yugOuPNNYYFXwtZxHDgLOvI9rV8ktGAWWTKIOje0BvQkkI8Vdu74Osqno75hzbw/VPDVowyGsCp
	C8L77H7mMzgKGRXNWdj1rbCHB6mfx6EeIWMniDUKcUUaX3TACmKioycXu6Vq+yDgUTi+0XmBvWv
	QpkIctPI1xxUHZHqgUbaALjCm1XjHBkiTLITo6g8OXyIUuLmjICdYCou6mlWBANrCjFBXLi/TMl
	oDdY18mv5TqmPzpqkp0kluqR7JG1mpoOJvXQJ9kH8gx52gNqpIh8L68G82qwBKI5pKYPdTM0I4w
	H9O9gg8e3xmaBuejrT7ino6nchgjH3+Wsofd+2j1AFKchi/MdzvWm5nE5UxmvnxuBDBru44isNg
	RnTRqpunw9k56A4laic1ekuxC5h/0Bk+SAE0hWkAC3VA8=
X-Received: by 2002:a17:90b:4d87:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3bbbb7d4e10mr16008328a91.43.1798537841296;
        Tue, 29 Dec 2026 01:50:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbed7689f8sm13766474a91.2.2026.12.29.01.50.40
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:50:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso8874368eec.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798537839; x=1799142639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FLrA3Wmveq0en4cYxhlIhEMbtCJXpsQM8C+DyODT+yY=;
        b=PqAAqqtTD5RWCpB/dUA0bZNuWn3T/qEx0WZDDA0mA/tnNBZthAvyHHEj/WmevKTyWy
         it2cKz0KCwBLcKZcrhIC4hnNIhYUxhSppxbV24snxlhovcJ5TDloNR76x01sk96B63WE
         3N+pHCqS+QlKAAGUWsSr7V6OPk8U5+dKktP74=
X-Forwarded-Encrypted: i=1; AL+hErFvGPoWwQcf1m2IgCehFBOx6Ygwr8YJ5W9NV4ksqf8779IHP6qXcQqv8kGYpRRuwC0gmLEFj+g=@vger.kernel.org
X-Received: by 2002:a05:7301:5f09:b0:38a:5af9:a948 with SMTP id 5a478bee46e88-38b27896f82mr30544898eec.10.1798537839394;
        Tue, 29 Dec 2026 01:50:39 -0800 (PST)
X-Received: by 2002:a05:7301:5f09:b0:38a:5af9:a948 with SMTP id 5a478bee46e88-38b27896f82mr30544864eec.10.1798537838681;
        Tue, 29 Dec 2026 01:50:38 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm44806292eec.14.2026.12.29.01.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:50:38 -0800 (PST)
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
To: michael.chan@broadcom.com,
	kuba@kernel.org
Cc: andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	Pavan Chebbi <pavan.chebbi@broadcom.com>
Subject: [PATCH net v5 3/4] bnxt_en: Propagate MRU update errors in queue stop and start
Date: Tue, 29 Dec 2026 15:23:14 +0530
Message-ID: <20261229095315.2367916-4-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261229095315.2367916-1-pavan.chebbi@broadcom.com>
References: <20261229095315.2367916-1-pavan.chebbi@broadcom.com>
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

bnxt_set_vnic_mru_p5() discards the firmware status from VNIC_UPDATE.
A failed clamp during queue stop therefore goes unnoticed and the queue
is released while firmware may still steer packets to it. A failed
restore during queue start brings the queue up with a stale MRU. Both
were found by code inspection.

Return the VNIC_UPDATE error and restore the cached MRU if an update
fails. Skip VNICs that have no firmware VNIC, and replace
bnxt_set_rss_ctx_vnic_mru() with bnxt_set_queue_vnics_mru(), which also
covers the driver's VNIC array. Stop at the first failed update, when
clamping as well as when restoring. A failed clamp schedules a reset to
restore the VNICs, and if firmware has stopped responding, each further
VNIC would wait for its own command timeout.

Queue stop still releases the queue when clamping fails, because a
caller that is tearing down a memory provider unmaps its buffers as
soon as ndo_queue_stop() returns and does not check the result. Log
the failure and schedule a reset to recover the steering that firmware
may still have for the released ring.

If an MRU update fails during queue start, use the unwind added earlier
in this series.

The cached MRU of the first VNIC can stay non-zero, either because its
clamp failed or because the queue is not in its RSS table and the clamp
skips it. NAPI then still sees the VNIC as active and may schedule the
DIM work after queue stop has cancelled it. Cancel the work again once
NAPI is disabled.

NAPI reads that cached MRU in bnxt_vnic_is_active() without the
instance lock, to decide whether to run DIM. Queue stop and start write
it while NAPI is running, including the restore of the old MRU after a
failed update, and so does bnxt_hwrm_vnic_cfg(). Mark these accesses
with READ_ONCE() and WRITE_ONCE().

Fixes: b9d2956e869c ("bnxt_en: stop packet flow during bnxt_queue_stop/start")
Fixes: 5dacc94c6fe6 ("bnxt_en: Update MRU and RSS table of RSS contexts on queue reset")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 78 ++++++++++++++---------
 1 file changed, 47 insertions(+), 31 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 1dcf3c75b067..b3cbeb308006 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3134,7 +3134,8 @@ static bool bnxt_vnic_is_active(struct bnxt *bp)
 {
 	struct bnxt_vnic_info *vnic = &bp->vnic_info[0];
 
-	return vnic->fw_vnic_id != INVALID_HW_RING_ID && vnic->mru > 0;
+	return vnic->fw_vnic_id != INVALID_HW_RING_ID &&
+	       READ_ONCE(vnic->mru) > 0;
 }
 
 static irqreturn_t bnxt_msix(int irq, void *dev_instance)
@@ -7060,7 +7061,7 @@ int bnxt_hwrm_vnic_cfg(struct bnxt *bp, struct bnxt_vnic_info *vnic)
 	req->dflt_ring_grp = cpu_to_le16(bp->grp_info[grp_idx].fw_grp_id);
 	req->lb_rule = cpu_to_le16(0xffff);
 vnic_mru:
-	vnic->mru = bp->dev->mtu + VLAN_ETH_HLEN;
+	WRITE_ONCE(vnic->mru, bp->dev->mtu + VLAN_ETH_HLEN);
 	req->mru = cpu_to_le16(vnic->mru);
 
 	req->vnic_id = cpu_to_le16(vnic->fw_vnic_id);
@@ -11270,9 +11271,11 @@ static bool bnxt_vnic_has_rx_ring(struct bnxt *bp, struct bnxt_vnic_info *vnic,
 static int bnxt_set_vnic_mru_p5(struct bnxt *bp, struct bnxt_vnic_info *vnic,
 				u16 mru, int rxr_id)
 {
+	u16 old_mru = vnic->mru;
 	int rc;
 
-	if (!bnxt_vnic_has_rx_ring(bp, vnic, rxr_id))
+	if (vnic->fw_vnic_id == INVALID_HW_RING_ID ||
+	    !bnxt_vnic_has_rx_ring(bp, vnic, rxr_id))
 		return 0;
 
 	if (mru) {
@@ -11284,22 +11287,36 @@ static int bnxt_set_vnic_mru_p5(struct bnxt *bp, struct bnxt_vnic_info *vnic,
 		}
 		if (rxr_id == vnic->default_rx_ring) {
 			rc = bnxt_hwrm_vnic_cfg(bp, vnic);
-			if (rc)
-				return rc;
+			if (rc) {
+				netdev_err(bp->dev, "hwrm vnic %u cfg failure rc: %d\n",
+					   vnic->vnic_id, rc);
+				goto err_mru;
+			}
 		}
 	}
-	vnic->mru = mru;
-	bnxt_hwrm_vnic_update(bp, vnic,
-			      VNIC_UPDATE_REQ_ENABLES_MRU_VALID);
+	WRITE_ONCE(vnic->mru, mru);
+	rc = bnxt_hwrm_vnic_update(bp, vnic, VNIC_UPDATE_REQ_ENABLES_MRU_VALID);
+	if (!rc)
+		return 0;
 
-	return 0;
+	netdev_err(bp->dev, "hwrm vnic %u set mru failure rc: %d\n",
+		   vnic->vnic_id, rc);
+err_mru:
+	WRITE_ONCE(vnic->mru, old_mru);
+	return rc;
 }
 
-static int bnxt_set_rss_ctx_vnic_mru(struct bnxt *bp, u16 mru, int rxr_id)
+static int bnxt_set_queue_vnics_mru(struct bnxt *bp, u16 mru, int rxr_id)
 {
 	struct ethtool_rxfh_context *ctx;
 	unsigned long context;
-	int rc;
+	int i, rc;
+
+	for (i = 0; i < bp->nr_vnics; i++) {
+		rc = bnxt_set_vnic_mru_p5(bp, &bp->vnic_info[i], mru, rxr_id);
+		if (rc)
+			return rc;
+	}
 
 	xa_for_each(&bp->dev->ethtool->rss_ctx, context, ctx) {
 		struct bnxt_rss_ctx *rss_ctx = ethtool_rxfh_context_priv(ctx);
@@ -16909,11 +16926,9 @@ static int bnxt_queue_start(struct net_device *dev,
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_rx_ring_info *rxr, *clone;
 	struct bnxt_cp_ring_info *cpr;
-	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
 	bool saved;
-	int i, rc;
-	u16 mru;
+	int rc;
 
 	rxr = &bp->rx_ring[idx];
 	clone = qmem;
@@ -16982,15 +16997,7 @@ static int bnxt_queue_start(struct net_device *dev,
 	napi_enable_locked(&bnapi->napi);
 	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
 
-	mru = bp->dev->mtu + VLAN_ETH_HLEN;
-	for (i = 0; i < bp->nr_vnics; i++) {
-		vnic = &bp->vnic_info[i];
-
-		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, idx);
-		if (rc)
-			goto err_release;
-	}
-	rc = bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
+	rc = bnxt_set_queue_vnics_mru(bp, dev->mtu + VLAN_ETH_HLEN, idx);
 	if (!rc) {
 		bnxt_enable_rx_page_pool(rxr);
 		return 0;
@@ -17033,17 +17040,21 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	struct bnxt_rx_ring_info *rxr;
 	struct bnxt_tx_ring_info *txr;
 	struct bnxt_cp_ring_info *cpr;
-	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
-	int i, stuck = 0;
-
-	for (i = 0; i < bp->nr_vnics; i++) {
-		vnic = &bp->vnic_info[i];
+	int i, rc, stuck = 0;
 
-		bnxt_set_vnic_mru_p5(bp, vnic, 0, idx);
+	rc = bnxt_set_queue_vnics_mru(bp, 0, idx);
+	if (rc) {
+		/* Release the queue even so. A caller that is tearing down a
+		 * memory provider unmaps its buffers as soon as this returns,
+		 * so the ring must stop posting them. Firmware may still steer
+		 * to the released ring, which the reset tries to recover.
+		 */
+		netdev_err(bp->dev, "queue %d: MRU clamp failed rc: %d, releasing anyway and scheduling reset\n",
+			   idx, rc);
+		bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT);
 	}
-	bnxt_set_rss_ctx_vnic_mru(bp, 0, idx);
-	/* Make sure NAPI sees that the VNIC is disabled */
+	/* Make sure NAPI sees the MRU set above */
 	synchronize_net();
 	rxr = &bp->rx_ring[idx];
 	bnapi = rxr->bnapi;
@@ -17067,6 +17078,11 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	 * after seeing the completion.
 	 */
 	napi_disable_locked(&bnapi->napi);
+	/* The first VNIC can stay active, either because its clamp failed or
+	 * because the queue is not in its RSS table, so NAPI may have
+	 * scheduled the DIM work after the first cancel.
+	 */
+	cancel_work_sync(&cpr->dim.work);
 
 	if (bp->tph_mode) {
 		/* With the NAPI disabled, nothing else uses the TX rings
-- 
2.52.0

