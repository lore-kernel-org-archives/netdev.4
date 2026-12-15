Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323280;
	b=NcalRaH0CLH/QACuH4+HTXuVrTAEW/A36aKHxb7SOD5r3ObD+6oWcLE3liOCwv0YoTOu
	 hnbVraHUGHwJE1FkYnvrUeOvNroKxttCJvhrTdamrfjTd7+jtX0+e2S1RpqqD3Lh49K/N
	 dJJpcQIvR00PdJrmI5z2kxoQx0rOxG3jKJNl6s8+tY9hBqLocUSa3atJ+/+isNLqPgLQ3
	 1rZ62RD1wqDQv5gtMliV3cLEHTN7c9Ohi5xC+9Ss3JreVIvCg1fs5qxFD/bp/NzM7JrYh
	 r2XFZ9BpR5bwRt6vLvTTjgpy3EZE5jf73KQMCV0rROxC/v++SLSptiSXrGi3Zr3Ei0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323280;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=f4a1Z1pcMdNrOsZVXT7TgaicI9/bb1q2LaWS3hL/eaU=;
	b=qKKCo+dtiQJyzmKvMPnbOcE3F2Uf3IGXSBG4Izf22ZrDOgNst9qLA9dNK3ZBFF62iSx3
	 hstImdbUcOwgaUKQ6+Tql4ixf9EfkZmGm+8dEC5zt/5d7AKpvrjHLfPuawjHrxz7G1AmN
	 2/YZcqflBJcJsytfsiOzXTbrm72Jk9FqhwZma4/ewokAXcdOy1QTvUGzewWRav1X08CGX
	 8H80CmEadDyapg+KBAaRd+lflCZR7vRaxUR5VPqdbXSJnTKrlzMbqMZ/39EL/KB4W/CGW
	 b6clXanGEnoXv8CKrexmKe/nMAqwvO4fzVqdP1Iumc9HFGoZmMdIpBF/7pj1o+VPMDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="K/TCsCc1";
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFB8606A324
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFB8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=K/TCsCc1
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso650882a91.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:28:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323280; x=1797928080;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f4a1Z1pcMdNrOsZVXT7TgaicI9/bb1q2LaWS3hL/eaU=;
        b=Z6wA5gP0lHZmyat2YdtPCZKhCJkDCZQe3DRfmQ0Fgex0ZkmfTC7m48nx9hQ79uRjIC
         u2ReZqxJbWmUpOz17XcMVNLK3BFRLjFuBe3cx42q4ootVz2H+YxuqeD009FVvg7SGY8m
         xcWzPmXQttdAJbJ9G6FytrDz67pPymiiSxFvIhYznEFjhovqmQSWuIXvuIuqzOyuvRnm
         l603BYuM0l/RezZBKEZCjQSNfF3wMT5fmirGKlBYzBcslFtzNdQx7TZxuFlpAFs+mBgk
         MiHjIE5/mw0XmUGrXRGVWaNnuT+gGK9EzsdD5hV+eaWPL1xrGTG2nJDjFIL9Gv9gpg6P
         nCGQ==
X-Forwarded-Encrypted: i=1; AL+hErEvuUa1w9yrUxIPTd1qPXstpdyptZVYuyV/pcBUgsnbJt8Gqh3qku3SK4xMezM1Sua6YdIxofM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAwy6jXN73d4M3wTnxtohqUJW+7h6PM85wVG5y1AgHilAixFt6
	mowTIrPrdXVTQ35u1Q2LPLE3+tshTwLofBHK2WU5CzJeWlsPzABQF5ksHY12OzDcKANobJ8q08e
	ShccnzMYGPEzOLlsSQmAbla+k1zZcVDBG/htL0gMKMECU7AxmzDEr2FfD3n64yIIhDmv0c5fDkI
	mZOWh1GXaiLmD8VWHNkzH5wr+WgYFDzFN9dSsGQI8flPd/Ku+d/H+tDhcic2D+b3cyQ7tFaQ7eY
	4Cj+kmdmwc=
X-Gm-Gg: AZFdTZfg+W12GVi5xRZ7urONZDj9NX7kR6FmMZ1Dzi0HyzG6y7RVtIx3x9mX2a3TfBr
	ypMrIzcsSGZtEQoasYOpj7aOU2TmJEq0z0TP2VTEAdfxmCxpJlduXImrchHDsi6C8lukfWxvjHM
	fhipt2XZcdqDXbxBEtuoPJeA8f0lU0MaKWMimuKGMZpVZopE6HcRNcbhx/cJd3IFoVq7kDqxsOk
	rRxUF11p7zTrd6ItAFONI6ANLXwx9o2ZIyifQJU4Tru1OQBzRHH54+YGWD9bBSs0N5nYeNwi/ih
	+rGIaCf+VgYqtb0QPOivMVAtsKyIyjO9byRUU+/HPYCOfB+GIOmQtaVwzuQ42Dpv7IqTZtB16lV
	vXLu/247TKt9s4QTodnYzxhsR7cn3SRg2ONNTGAP/v4zCGwf71bIR1W+5HtyAO3hmxCO9QQ==
X-Received: by 2002:a17:90b:5586:b0:3b8:adaf:3cbd with SMTP id 98e67ed59e1d1-3b931d1d502mr906492a91.37.1797323279566;
        Tue, 15 Dec 2026 00:27:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934b93434sm501010a91.3.2026.12.15.00.27.59
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:27:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e798e36558so409972b3a.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797323278; x=1797928078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f4a1Z1pcMdNrOsZVXT7TgaicI9/bb1q2LaWS3hL/eaU=;
        b=K/TCsCc1Srte53hiXXGChE3lR4Cz4IwLSQ+OMjMQ918zjXMWAqS98YR9LW9Aoe6DbV
         eapQoYn7jv7ETITE5jRKa4A1E1DhFhzhKpXGnqwHMSPZKV+NIGFbSvx6ausOWBTtNbpz
         8BHnJdoPb2P9wKYVIrxautcKSKyhyVhLP4+F0=
X-Forwarded-Encrypted: i=1; AL+hErEgdnYvi6ZGkQrA4o9zTyg2kDr1RbZ00YtpsrkI+F/amJGi0lzCvnRqKLOeCvJ7J6XAVJkUrbI=@vger.kernel.org
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr943000b3a.14.1797323277653;
        Tue, 15 Dec 2026 00:27:57 -0800 (PST)
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr942989b3a.14.1797323277176;
        Tue, 15 Dec 2026 00:27:57 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm1249430b3a.6.2026.12.15.00.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:27:56 -0800 (PST)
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
Subject: [PATCH net v2 2/2] bnxt_en: Propagate MRU update errors in queue stop and start
Date: Tue, 15 Dec 2026 14:00:39 +0530
Message-ID: <20261215083039.1804054-3-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261215083039.1804054-1-pavan.chebbi@broadcom.com>
References: <20261215083039.1804054-1-pavan.chebbi@broadcom.com>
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
index dbab1cae72bc..b41aae1013ac 100644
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
@@ -7053,7 +7054,7 @@ int bnxt_hwrm_vnic_cfg(struct bnxt *bp, struct bnxt_vnic_info *vnic)
 	req->dflt_ring_grp = cpu_to_le16(bp->grp_info[grp_idx].fw_grp_id);
 	req->lb_rule = cpu_to_le16(0xffff);
 vnic_mru:
-	vnic->mru = bp->dev->mtu + VLAN_ETH_HLEN;
+	WRITE_ONCE(vnic->mru, bp->dev->mtu + VLAN_ETH_HLEN);
 	req->mru = cpu_to_le16(vnic->mru);
 
 	req->vnic_id = cpu_to_le16(vnic->fw_vnic_id);
@@ -11237,9 +11238,11 @@ static bool bnxt_vnic_has_rx_ring(struct bnxt *bp, struct bnxt_vnic_info *vnic,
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
@@ -11251,33 +11254,53 @@ static int bnxt_set_vnic_mru_p5(struct bnxt *bp, struct bnxt_vnic_info *vnic,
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
@@ -16730,11 +16753,9 @@ static int bnxt_queue_start(struct net_device *dev,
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
@@ -16805,15 +16826,7 @@ static int bnxt_queue_start(struct net_device *dev,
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
@@ -16850,16 +16863,20 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_rx_ring_info *rxr;
 	struct bnxt_cp_ring_info *cpr;
-	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
-	int i;
-
-	for (i = 0; i < bp->nr_vnics; i++) {
-		vnic = &bp->vnic_info[i];
+	int rc;
 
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
@@ -16880,6 +16897,11 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	 * after seeing the completion.
 	 */
 	napi_disable_locked(&bnapi->napi);
+	/* The first VNIC can stay active, either because its clamp failed or
+	 * because the queue is not in its RSS table, so NAPI may have
+	 * scheduled the DIM work after the first cancel.
+	 */
+	cancel_work_sync(&cpr->dim.work);
 
 	if (bp->tph_mode) {
 		bnxt_hwrm_cp_ring_free(bp, rxr->rx_cpr);
-- 
2.52.0

