Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177461;
	b=Lv4SiaqJtBHUKMti80xdL7alSw0t7OqYq4QBm+mCifnSVdHd6E8LWO94BVrzRWbcFmeg
	 w8poHMLMbszP6eqKD905YlyWk8mYe8wvgocdo1QNtahMKI1GS37x9DrV5MVQBUbdRJZgI
	 kjQOt7Mk3P5Lzibemu8oz/8v7mYxPYLf5OtoU2FrkFi9FXhUtTPzuAOCw9czOVebJ8fwz
	 1rh+9bjqFEubYlZ5n7U/juMj0Svl7NI4eqXZKkF/tJQpIHApt3OH66DpSV8vbbtX2/Sss
	 AhsG3WELonhZZXVmVPaouzDhHKenXFiMXY4yDZAY1HuDjpjVkxs7vizbPEw+XEBRDLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177461;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=faM/8xr70ISErbfiwtqvS2olOTVJA39HDNd2qKjPzPk=;
	b=NoTH8D17BWaAgZ3PnLsbpwCDxtCwv53WOLMVFq/B2aQ8gXFwA8wo65ZPOgEPtxw/PdRT
	 f4F1iW/f1/QxfQJyQdDz8odnSPURz6gX2l/vqUARbphR/em49PT9PA09euB2EQkUt3Gn5
	 dE2OkTeKIAcFG8GQds2BbQhNLu25wwm9HUbISqZb923psy2D4sfbgxaVaaQADXIDRADhc
	 Sw0lRxtpWamusIllJ7Pv9ogaOWqUx+eYiCEszn2fvkIrRCHi2Zzp4VtRopxwxaLwTHyiq
	 vw1sfROgdBOiNzn58oz3tqWTQEH4o16TTe8AtaJYqHyzGUcJUjHFG9gWGuCla/DYNMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Kiii368L;
	arc=none smtp.remote-ip=209.85.160.100
Received: from mail-oa1-f100.google.com (mail-oa1-f100.google.com [209.85.160.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72402606A320
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72402606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Kiii368L
Received: by mail-oa1-f100.google.com with SMTP id 586e51a60fabf-5135716de3bso2482081fac.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:44:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798177460; x=1798782260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=faM/8xr70ISErbfiwtqvS2olOTVJA39HDNd2qKjPzPk=;
        b=Pp7lJe/mM4orxkZ8OQdW+jS6hRl2NvoEp7yn0ADtcG74yI7waE9cZSMhr+A5ZnGLaj
         YcB17y8VoOauLz2iIPbY2Ti7FA/XNk/6GyDFauDOoj7NDsj2kq/YoT38XK8h6DsXmFID
         n/2ibpYHLFuJLjlUnLiyDYRZLNC3tZ0t9wU1SfGqrIyjYm7X4s5vDz/rjgf5cg7aNs/n
         PPHnx2hsLuL0e0eiIXSu43t7UXnX90cSZKb30rhhmv02IECnmKeia4q2oI3TFHrhJqBi
         gLYRejDPgzWaMxDn9EX+jsLz1/4Z5LFtz+FpFc8RP6WeSQ6JsJZizuJR3YihkiOeeKcI
         vYHQ==
X-Forwarded-Encrypted: i=1; AL+hErHp+0YUDW6/B6qHqtgcZ8lvn8ti2gyFJrsWNguK4pJdoSh4kR7AqoBqFeazl7lzWqVSS28iQHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Sf/mcMHn6kh/hkbq7Z3k03WU2xmE50pWAeWDzZpkGzCAWar6
	IQ2sp+rziyfi9UGUJWZi69oKGbMSc2JSjakaqa5xd1WNsrrxiV4yUPDNOuvzICiBBVh2JT2/u+u
	AOadpFpEQIVnpLfrqclKUtuCH/Z6QQ83CXiDGdo1GqIr7Qw9UVgZtp7O8rYQjZCHkRY0ODnmJHK
	aYS9HGtFJx1l9yGH6ERnd3ZsB14BOdy7PyjFxOOElXKFN7HOoSZDsTAl7m9LkSY5Bf387Cjom4d
	UNXJ+JfBAk=
X-Gm-Gg: AZFdTZdH0NOqjXdcgcRkkOq0koSHHqk2+VMqgKYfErcaS7MDRNxYxDEFjKYbDwdxECc
	piYTm5umjc3OxUpeZUNOEwDjw30wTPv21xbpJ0ORZhuRa38PkfHmaXER2lQNKgwg4pMDkGs7zRk
	GXPscQ1ei8wna/ZUM6LF6QXwxMe4e2tK8EKHChk2VGc0W2U2IjDMa/VxM5CK+QbeugdBXmksgj4
	z6hu5Tg+0up5a8+oSuuNF/CgtdOAUhHztur309zSEggrjBzD8aJMlXzxENDPHHXtV7Pt4viGtKi
	Gr3hNZJmFUYJ+rPF2tp26D8D1UEVyAT+26MTMbYZs9HFt/qrCk6U6pqcNSYeqgoZx+eMC12kUeX
	oXM1N1SLn/P8uI6C5q5IThrKda9guV7wX4PG/JbkYxrNGqdo2JpodKvcsmwjq09x43xJmOZ3SKK
	6WGPjcVxhevhnY2v/irYmIXFXTz2Y2MNCMFHhZjI8Up9jF1Q==
X-Received: by 2002:a05:6870:ed93:b0:4b3:fa20:baa7 with SMTP id 586e51a60fabf-51a791a56e1mr9283457fac.48.1798177460274;
        Thu, 24 Dec 2026 21:44:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-51811da7e8csm111851fac.31.2026.12.24.21.44.19
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 21:44:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3578713eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798177458; x=1798782258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=faM/8xr70ISErbfiwtqvS2olOTVJA39HDNd2qKjPzPk=;
        b=Kiii368Lx/+7IDoPcgwsKSabZLo451U6+wV+7OfRxreTYvVVam451qCazvjLbzUreW
         4YeHsdu8t9jWl8mfADndlDhTkzSO55R5w/JhpVJQy5jIJXQIpqp9FJQqYDIfx/Nu1Ydr
         2ZEiTrEMk4ZslSfvnMwuseHw0Xerd6+RsktJ8=
X-Forwarded-Encrypted: i=1; AL+hErH497O+MXY41gqTTyUdjDfQ2PMoLUjYmazXMOV3MvcT8/ijbJ8g7nLji2QHLcYmd0ow0jUJMtI=@vger.kernel.org
X-Received: by 2002:a05:7301:e81:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-38b2788eeb9mr15332375eec.12.1798177458346;
        Thu, 24 Dec 2026 21:44:18 -0800 (PST)
X-Received: by 2002:a05:7301:e81:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-38b2788eeb9mr15332341eec.12.1798177457688;
        Thu, 24 Dec 2026 21:44:17 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm55916335eec.21.2026.12.24.21.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:44:17 -0800 (PST)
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
Subject: [PATCH net v4 3/4] bnxt_en: Propagate MRU update errors in queue stop and start
Date: Fri, 25 Dec 2026 11:16:46 +0530
Message-ID: <20261225054647.2304552-4-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261225054647.2304552-1-pavan.chebbi@broadcom.com>
References: <20261225054647.2304552-1-pavan.chebbi@broadcom.com>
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
clamping as well as when restoring. A failed clamp schedules a reset
that restores every VNIC, and if firmware has stopped responding, each
further VNIC would wait for its own command timeout.

Queue stop still releases the queue when clamping fails, because a
caller that is tearing down a memory provider unmaps its buffers as
soon as ndo_queue_stop() returns and does not check the result. Log
the failure and schedule a reset, which recovers the steering that
firmware still has for the released ring.

If an MRU update fails during queue start, use the unwind added by the
previous patch.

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
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 76 ++++++++++++++---------
 1 file changed, 46 insertions(+), 30 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 291a4182247f..d7bd136366a9 100644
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
@@ -17033,16 +17040,20 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	struct bnxt_rx_ring_info *rxr;
 	struct bnxt_tx_ring_info *txr;
 	struct bnxt_cp_ring_info *cpr;
-	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
-	int i, stuck = 0;
+	int i, rc, stuck = 0;
 
-	for (i = 0; i < bp->nr_vnics; i++) {
-		vnic = &bp->vnic_info[i];
-
-		bnxt_set_vnic_mru_p5(bp, vnic, 0, idx);
+	rc = bnxt_set_queue_vnics_mru(bp, 0, idx);
+	if (rc) {
+		/* Release the queue even so. A caller that is tearing down a
+		 * memory provider unmaps its buffers as soon as this returns,
+		 * so the ring must stop posting them. Firmware may still steer
+		 * to the released ring, which the reset recovers.
+		 */
+		netdev_err(bp->dev, "queue %d: MRU clamp failed rc: %d, releasing anyway and scheduling reset\n",
+			   idx, rc);
+		bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT);
 	}
-	bnxt_set_rss_ctx_vnic_mru(bp, 0, idx);
 	/* Make sure NAPI sees that the VNIC is disabled */
 	synchronize_net();
 	rxr = &bp->rx_ring[idx];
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

