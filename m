Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927410;
	b=VGphG2hjb1W94CLnam7r1hXgxW/KTQ93rOs3MItT3MUTXj7UHhiuL/SxeOyO7d4rZYko
	 ahC8pfXZh6DF/ZMvdhRE3XSIgefELnXB7jSbr4MDGdxe5lpzdqEzrxvwlD+34nehgyByC
	 +qYEBPlEPEQ+58ekeZ7zLJGBMiL4lQy4z4H0lB/pZT+H9O0X/IKqxasZ08vYenQ1pwYU1
	 z9KHcONyxWJ+GqD2IrU/+q3+QDDb1vm9zMH1DDr2ZEiyDXcnFkwGtMHjk4I1XQAPcwmiy
	 227dBvjl4f08YKB4LKNtMX54OAPeI0z1ojXzqGZ7GcIe5OUW5++DkYVRKiaOYwLa6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927410;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=NIfDemXZPJtVHInc2iqan2ZLzUZBfgxsnakFtDuanIo=;
	b=fPA0rs26rlWwvwCZPMrvTpKINWMEhVSE5kN8OjOzy/mAvZlPTxxbtlUYosENL48ZNZvq
	 uFZLoRqdbc8IIoZ+AKMnAzHNF2r9rtxSa5xW/HQk9n3ecQwg7bsKoFlsFzqVDORRcjmxB
	 Yhxa2mpeft9mYNqmoJp1brCv/vtPS+LU81MqTfZ85OYVlI4TigSLY8y/E7+M8t0B9Sh/Q
	 tSGjZwzW9zM6QU3wSUs7cUJQ+sKxk1HCPQzjPP1u7Fs971xERBJD5ZNIMksWFkIJZoupX
	 CE8KX42p2oSxa6krkSu8pukojSQSMo7K6dtC07I2ePvAz2jqF7Gj5ZUPqsvFkDsOqSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WjHnFggK;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD32B606A687
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD32B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WjHnFggK
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f738ca2b60so3076955ad.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:16:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927407; x=1798532207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NIfDemXZPJtVHInc2iqan2ZLzUZBfgxsnakFtDuanIo=;
        b=zcpJv3KUJ0Pv6TJx43BKoA1+88rS8c71HkFFni731xS/PPrLRA//P600GYJtNYDLhP
         xvLm2/9YXov7fWfC3niUnbmPOHxDUd2qyFwtVc7l0oLAnYTc0vf/8x3Qwc+gTjNXukX+
         yIm7j5EIbgu2QSKlaq9hPspP69IXhOoDHYytphId5OKOkbQZznhzgs1dIxqRI+4LpoMA
         Azf3ifj2Jg0kcVyRyUexUj1GxdphwbDHSFXwci8aUN5/mNTG8O3DP84XL83b0QUrV4x8
         iMANiMIADXh1Dm4pY0XwyY1Ey7miLniKwfjPvs070VxBN6X5AU68ey1IBEq/+hn/4Tiy
         UjfA==
X-Forwarded-Encrypted: i=1; AL+hErGlA0t1bPPHQ55kgcNxsaWmyOaxtbnWTaC18wsaLALJBRUC4K9THxTtvuKP31TSHu2vyew+T6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE19Uzm+mnC7x2sM6dci7Pcz640C4k0YoKdcrqaggXyc2mnCPuM
	L+xfjDy4Le2Ao5Xx7+ehiT7IVq26y/nw4eYRSH2cRCfTB98HFpGmWgw46J5Np0PGH/ertiQ9Une
	CpJzP3fsJerPSOinypgegTCbMIcGg24P7rRV+RPyt04Gjwa/2kSfFAU2UqemAbRkwi8ncIaw/ng
	uKaoZbT3FKyiddNSbIVtjv8Oy5kOV5AQhNLY5dSP2ujtUJoA+R1cyvCSSJEpqgRfu+4wJIm7MjP
	z4GYsxLxfzacw==
X-Gm-Gg: AZFdTZfrnEZMSawB9b5KzAufM9LTZ0464R1WEJJEnIqVkp5WGhK6lGGbTnhDRpCvAky
	K0JM0Q58PM4LPkLSG8U0nCsNW13Hx5Ie3hHwCKUBQOxLi29ne6FP+msjeD5eRCp0A5wKeNbIeke
	+vzLFOrNpmCgeJrw+s1rHMZN5kBQ3tUuhsuJdIgmEjpvSQf4R5s4iRCsk8yqoSaqScOy+z9UU6O
	mBPr8jn9vuhSWJ6yhbHoIdDSLLhCc92VIziNGyJHYgd4vTiBJSgINh8QBabAJiWBHy8Og4qsVvP
	K7CcD1K9dAPZW6BpheqjsGOVPhbMziujdtC2X6a/NZjYlQ8/C0KkHg8JbJl7uMUBKrW0iSfHe0g
	MlltYScBZ8oVHvmoi9+ewMXexomF7218Cb9DzjMqS6WvFELdZhwX6tPNASYn+0u+1Qaf1VkzT8R
	39NkIETc0L5b7M0fLN/EDb8ap0SR6VmwUC+fq9TyTXjY2RQro7
X-Received: by 2002:a17:903:2f8d:b0:2f7:41d6:23ad with SMTP id d9443c01a7336-2f7723e056cmr10980515ad.65.1797927407114;
        Tue, 22 Dec 2026 00:16:47 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f596f052b8sm4194945ad.5.2026.12.22.00.16.46
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:16:47 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a9d455ee4so1271509eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797927406; x=1798532206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NIfDemXZPJtVHInc2iqan2ZLzUZBfgxsnakFtDuanIo=;
        b=WjHnFggK6oFuiATnro/G6CbC6+puo5eJxxx1IQs0ei3Pff7Xxiuuqa9Awj7PlN2Qqn
         GCvf1/xX5RblcgntdTG6S/X7/zSNq57nzb/IZPgO+EfiYw4XCFo9kb6IdmRpUK4m0Pqs
         NYJE3aLU6NVarOCeVhuAg/+GJHr2O7EWGk/n4=
X-Forwarded-Encrypted: i=1; AL+hErFjmXVlO1KSUxJxrHeD95nwNYFNrlImdKEqqjM1OmKQ+2Sj77zmQvefKIFMvO5NKO4UyiImorU=@vger.kernel.org
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr444151eec.1.1797927405475;
        Tue, 22 Dec 2026 00:16:45 -0800 (PST)
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr444109eec.1.1797927404731;
        Tue, 22 Dec 2026 00:16:44 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm30022379eec.23.2026.12.22.00.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:16:44 -0800 (PST)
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
Subject: [PATCH net v3 3/4] bnxt_en: Propagate MRU update errors in queue stop and start
Date: Tue, 22 Dec 2026 13:49:20 +0530
Message-ID: <20261222081921.2190218-4-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
References: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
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
covers the driver's VNIC array.

Queue stop still releases the queue when clamping fails, because a
caller that is tearing down a memory provider unmaps its buffers as
soon as ndo_queue_stop() returns and does not check the result. Log the
failure and schedule a reset, which recovers the steering that firmware
still has for the released ring.

If an MRU update fails during queue start, use the unwind added by the
previous patch.

The cached MRU of the first VNIC can stay non-zero, either because its
clamp failed or because the queue is not in its RSS table and the clamp
skips it. NAPI then still sees the VNIC as active and may schedule the
DIM work after queue stop has cancelled it. Cancel the work again once
NAPI is disabled, and mark the accesses to the cached MRU, which NAPI
reads without a lock, including the store in bnxt_hwrm_vnic_cfg().

Fixes: b9d2956e869c ("bnxt_en: stop packet flow during bnxt_queue_stop/start")
Fixes: 5dacc94c6fe6 ("bnxt_en: Update MRU and RSS table of RSS contexts on queue reset")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 88 ++++++++++++++---------
 1 file changed, 55 insertions(+), 33 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 239db05c169c..33622c924fa7 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3058,7 +3058,8 @@ static bool bnxt_vnic_is_active(struct bnxt *bp)
 {
 	struct bnxt_vnic_info *vnic = &bp->vnic_info[0];
 
-	return vnic->fw_vnic_id != INVALID_HW_RING_ID && vnic->mru > 0;
+	return vnic->fw_vnic_id != INVALID_HW_RING_ID &&
+	       READ_ONCE(vnic->mru) > 0;
 }
 
 static irqreturn_t bnxt_msix(int irq, void *dev_instance)
@@ -7076,7 +7077,7 @@ int bnxt_hwrm_vnic_cfg(struct bnxt *bp, struct bnxt_vnic_info *vnic)
 	req->dflt_ring_grp = cpu_to_le16(bp->grp_info[grp_idx].fw_grp_id);
 	req->lb_rule = cpu_to_le16(0xffff);
 vnic_mru:
-	vnic->mru = bp->dev->mtu + VLAN_ETH_HLEN;
+	WRITE_ONCE(vnic->mru, bp->dev->mtu + VLAN_ETH_HLEN);
 	req->mru = cpu_to_le16(vnic->mru);
 
 	req->vnic_id = cpu_to_le16(vnic->fw_vnic_id);
@@ -11260,9 +11261,11 @@ static bool bnxt_vnic_has_rx_ring(struct bnxt *bp, struct bnxt_vnic_info *vnic,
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
@@ -11274,33 +11277,53 @@ static int bnxt_set_vnic_mru_p5(struct bnxt *bp, struct bnxt_vnic_info *vnic,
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
+	int i, rc, err = 0;
+
+	for (i = 0; i < bp->nr_vnics; i++) {
+		rc = bnxt_set_vnic_mru_p5(bp, &bp->vnic_info[i], mru, rxr_id);
+		err = err ?: rc;
+		/* Stop at the first error when programming, as the caller
+		 * unwinds the queue. Keep clamping after an error, as the
+		 * queue is released either way.
+		 */
+		if (err && mru)
+			return err;
+	}
 
 	xa_for_each(&bp->dev->ethtool->rss_ctx, context, ctx) {
 		struct bnxt_rss_ctx *rss_ctx = ethtool_rxfh_context_priv(ctx);
 		struct bnxt_vnic_info *vnic = &rss_ctx->vnic;
 
 		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, rxr_id);
-		if (rc)
-			return rc;
+		err = err ?: rc;
+		if (err && mru)
+			return err;
 	}
 
-	return 0;
+	return err;
 }
 
 static void bnxt_hwrm_realloc_rss_ctx_vnic(struct bnxt *bp)
@@ -16751,11 +16774,9 @@ static int bnxt_queue_start(struct net_device *dev,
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
@@ -16828,15 +16849,7 @@ static int bnxt_queue_start(struct net_device *dev,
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
@@ -16879,16 +16892,20 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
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
@@ -16913,6 +16930,11 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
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

