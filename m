Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635850;
	b=UhxoQ09yR0zRgUi388NHTExXmjmUJkLNRrIxMaz82tIJ/KTAdd44FfRxRxH0wBQ4/Mhp
	 jz3AGxJvr4YrMAgCYfCnTIIcTdZbGgM4chGhftXoUSPqGiBPcv11HixVWziWU+GbHXCJe
	 2pwbGDVRi8qdfvOLMj7MG5uTfk4l3oE607mekediH7IZAmJSEqo4gGy8JtPwRaJjQE64b
	 7vx8nsneUWlc0RIrkhfKGbRFcfsixkKrFItTpqJPM4vBdUGGamkz70z+8V3ZX2OBD3qhj
	 H+uD1BOjoCVbmyOmaeHvQ2mtD8VjqJ/JlvdaY7kuvLtR41lJY7LGuV8qSkpWsEe8M8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635850;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/LGtLvlO4hi7ejXQS5hTPg+0W38C1vihZTD7fn4fhnQ=;
	b=PvKgglcRJ3I1BY/fzRXc2lvb8+79C08FybpILPrVV8+hb5jgoYnbdRpTYej4uIhUHj7n
	 e0u0QOAfT9rNuVut9yuwzh/Qy+nKlK0C6OpeCUk9rGO8iB4doSl11Vt3XxEg26X4R/9Z7
	 XeKOErysvaUNRdM1+jQ2y87U05Zc8g02Mn95TJqFTeRUE4wtKVJ4M3md6a2XzkqEkGliv
	 zUPfm9EGbDIUiKiD31Pzs0eZX49CgJux6WK1la12A3DlhUzpWjnNBLuSNs35Bsr04l3W4
	 xOywowVaEv682sRgszuaaG2ZWcqLolmYbKGaX2nkOQ/62M7TOvD9hL+7AURKJrMHimA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OWdYJNfg;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F006606A682
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F006606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OWdYJNfg
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1754416a91.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:30:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635843; x=1797240643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/LGtLvlO4hi7ejXQS5hTPg+0W38C1vihZTD7fn4fhnQ=;
        b=S7N+YztK8vnL90pjATND3PbyGD+ft/Sn0UEn0R8tX36SRFBmUV5hUK6sg5zKs9UAWO
         b4UHvI6I7p4UJ83Mbo8G6qHMcj/nRVku0yI9m+Jhh9C/DAHIy+ncdzs4y0vsqjkBmjxT
         GY6VkLAApts9T49jcmD0BsLIXhkDLtSsay1/Yem/bqcopNroBC9hnR+93Tuf9hGjfEoQ
         BQwCz/Zsc59LAT3UBiuD9pW0DqpE/jLycrAl1b5UZNh70SNc2bH4IqY40BNHrJn3ID7c
         HwUNMYX/fqUqtHnQ1zgP9Rmsr5v1JGAu3xgCUOs6ihSih1UkY1XgEIhO8jSE+UyBLPSR
         IFEw==
X-Forwarded-Encrypted: i=1; AL+hErFdDWVm6FXFzd4qKcoBLtgT4rO7NYOPF6NZdRr6VO30UANyF55/XeznHDY/b+/Tk35fMuyMpoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7t3owtFk7om+kgYKQRt00ZZeKP+KnInwTQxbFx9fxysU64uLn
	JiK2pVTaKZMuGef1f6OorFdvz/f3+35kvuWEa5k+hCS4G/f2KumlH5FAI4TxrrnevFYb5unp/M7
	GDeTqHgAboqV/Rt1b4GIg7ALY8UPv4uG3NPIM+ssFMxPtMuYYcKlow/yVQP3Jc4DFVeLptTmrgB
	FpXMZIAtW0yHArKdD3KP/YuiQPTd0eMT5HT/aWMdg2yKpumhSmeG1f/i6oicazI+xaJ2SSCBNw3
	VvjCu30v3Q=
X-Gm-Gg: AZFdTZfWVbEPt6/BEnQr2r20jod04OK92q9nHnUMViK2bIAj9QT89IeJEqPRB9EZgtO
	04LwZW2zDKgBty5MHUMnFp6sGC7AdfwPqBpPOrruGjselOSwiIExRcboFtD8IbvxyH4FONjFSHT
	nWheiKrbqy6YNhaQbe4AY84XB0Hpduxn6rNqzdpgTS6ypPU6yesv9SG1/cOMYDLV8IYgTkWOi4j
	RXrTyebGm8p+0EFszTHFf+aUVNnV3qLt5ciuD0OaTTZwmBMmzQUQrGvj9Y7o9qLw2i6KMCfn5Rz
	srNYJDRQ58Noj0ayXQeikLUvPNAoVlUCdV0XJPS6/RSr9FmWQZQXeSKRGLXCwLqV+qzlrO3IFUc
	oAeGrEg6Gs2D2WIL1jDcwvGlB/ZIHgIUtxfJS+lqoS1yuhv5Lq6PShTnziDoBBtXRDL+O5Y+mkE
	8XjeduLDRAQgXSo2WB0bWzBaAIZMUa3FegHG0=
X-Received: by 2002:a17:90b:4c4b:b0:3b5:7d1d:8847 with SMTP id 98e67ed59e1d1-3b5e0699794mr8715758a91.52.1796635843380;
        Mon, 07 Dec 2026 01:30:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddc32aecsm7311923a91.5.2026.12.07.01.30.43
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:30:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4144067eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796635842; x=1797240642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LGtLvlO4hi7ejXQS5hTPg+0W38C1vihZTD7fn4fhnQ=;
        b=OWdYJNfgwKwiozpPeF4/NH/l/CVaTsy9s/5FaCqNeOmLqmZARHD9hc+xVf5khrRlPq
         U8kdN3ALSaWdPqEAFlVwdKU0dw1nAwlLfy0L1hjOrNxkBxHXof/IvQtfkvH8YvftU/fX
         K4+WxZO/0cF5X0HhAgWMXHcujoTO88DkXGFeQ=
X-Forwarded-Encrypted: i=1; AL+hErHE+8Rj6POM2lauNBkj6a0pYIc5FN9DXXvlrgpNA14jr1mKhRnUPzoH4KPSiba+08+Wim6La8A=@vger.kernel.org
X-Received: by 2002:a05:693c:61cb:b0:387:4726:abb3 with SMTP id 5a478bee46e88-387521ceceamr11884483eec.29.1796635841337;
        Mon, 07 Dec 2026 01:30:41 -0800 (PST)
X-Received: by 2002:a05:693c:61cb:b0:387:4726:abb3 with SMTP id 5a478bee46e88-387521ceceamr11884449eec.29.1796635840606;
        Mon, 07 Dec 2026 01:30:40 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm36773876eec.16.2026.12.07.01.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:30:40 -0800 (PST)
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
Subject: [PATCH net 3/3] bnxt_en: Propagate MRU update errors in queue stop and start
Date: Mon,  7 Dec 2026 15:03:07 +0530
Message-ID: <20261207093307.1598229-4-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261207093307.1598229-1-pavan.chebbi@broadcom.com>
References: <20261207093307.1598229-1-pavan.chebbi@broadcom.com>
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

Fixes: b9d2956e869c ("bnxt_en: stop packet flow during bnxt_queue_stop/start")
Fixes: 5dacc94c6fe6 ("bnxt_en: Update MRU and RSS table of RSS contexts on queue reset")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 77 ++++++++++++++---------
 1 file changed, 46 insertions(+), 31 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index f65dce63ad4d..1c4e15c084f8 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11178,9 +11178,11 @@ static bool bnxt_vnic_has_rx_ring(struct bnxt *bp, struct bnxt_vnic_info *vnic,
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
@@ -11192,33 +11194,53 @@ static int bnxt_set_vnic_mru_p5(struct bnxt *bp, struct bnxt_vnic_info *vnic,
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
 	vnic->mru = mru;
-	bnxt_hwrm_vnic_update(bp, vnic,
-			      VNIC_UPDATE_REQ_ENABLES_MRU_VALID);
+	rc = bnxt_hwrm_vnic_update(bp, vnic, VNIC_UPDATE_REQ_ENABLES_MRU_VALID);
+	if (!rc)
+		return 0;
 
-	return 0;
+	netdev_err(bp->dev, "hwrm vnic %u set mru failure rc: %d\n",
+		   vnic->vnic_id, rc);
+err_mru:
+	vnic->mru = old_mru;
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
@@ -16659,10 +16681,8 @@ static int bnxt_queue_start(struct net_device *dev,
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_rx_ring_info *rxr, *clone;
 	struct bnxt_cp_ring_info *cpr;
-	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
-	int i, rc;
-	u16 mru;
+	int rc;
 
 	/* The core can retry after a failed start closed the device. */
 	if (!netif_running(dev))
@@ -16722,21 +16742,12 @@ static int bnxt_queue_start(struct net_device *dev,
 	napi_enable_locked(&bnapi->napi);
 	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
 
-	mru = bp->dev->mtu + VLAN_ETH_HLEN;
-	for (i = 0; i < bp->nr_vnics; i++) {
-		vnic = &bp->vnic_info[i];
-
-		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, idx);
-		if (rc)
-			goto err_unwind;
-	}
-	rc = bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
+	rc = bnxt_set_queue_vnics_mru(bp, dev->mtu + VLAN_ETH_HLEN, idx);
 	if (!rc) {
 		bnxt_enable_rx_page_pool(rxr);
 		return 0;
 	}
 
-err_unwind:
 	/* The saved queue cannot be unwound again, so close the device. */
 	if (clone->saved_queue)
 		goto err_close;
@@ -16766,16 +16777,20 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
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
-- 
2.52.0

