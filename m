Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738596;
	b=rHgc1xxMfrAv7EMv2La6nRgSVSNTBMPZZGaes+H5iE2rKhOLB8TnCUgV4LMJ7VgM/jrj
	 WwCweytBn3zjIgbRfesOeGfeW/5j9+3iMgIPQrLnSbpOF5M8Myy9qkRERENiH18or4unR
	 NDY7QVlYMt/xCFbpWEb011lV7UQUv7OLvsogHphst1cIlB0KAwTk4RQ0ZfMztbQDZ9dkL
	 m6q4wXCDjdIGPQUanZopjUcM0Ovn3RpE/alw507aqm4wgpFI5VVqnpUe016J/dExYfY3B
	 na4GdL7S4U+ovNo05xvWoW5C49KcGIFoEBEo7/AiZAZJgl6pyd/iz7FqagWdscOrsGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738596;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=7YhdMgLIYBSRFrH4zjSoHDjifUQN8GRDvO/mSPer8js=;
	b=s5GkrWIA/Ist3b758GiCx5UEEt8EsCWhRPFSXCKimy05/dEUSO04iJs7pS3CVh53Q7rZ
	 mexq83QbyV76ImRxft6hUBA3t1NDstOEZ/mKGpnM4WHebBXmk/cn0mRZoNXnxZrI2yWbE
	 iUEvYDEq7o8/sEMwjiZqA+NluviKVsFBIr72bHZBq22GHNQPVtDDLNhejUD3vrhU2Z1t8
	 Y0wOdiQns0Gy32A1K9vMxfBXYAe8r1QN0x1pAjsFxRZVzLkS0EXH8X+amT2O1xtlYfDtq
	 9lyK1iW+VzZH56450ZrhWtJCqHnSKupHmLDaigosXqi+760h6sInS/aL6CnGFTEsjKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cyuS2apm;
	arc=none smtp.remote-ip=209.85.161.100
Received: from mail-oo1-f100.google.com (mail-oo1-f100.google.com [209.85.161.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BCC606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 03:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cyuS2apm
Received: by mail-oo1-f100.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso1948739eaf.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:49:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797738594; x=1798343394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7YhdMgLIYBSRFrH4zjSoHDjifUQN8GRDvO/mSPer8js=;
        b=qUqWfeEgtKcXt+Z0BE1Nk2guyyzpBOxdOA3pnfROu+VqGOfzHzsyRHYtU+wAVjeLg6
         bTtRW0kxqZU1PgmQNQzNgKfieMg4gBVaalOULxpIk0/RYUV4HEFjktEjYJUURs4iGXKi
         rXYVZDnu6doFsA2626jPDxsnGgoAAjKDZk6fFnpIcPw2xFOHabUMw1k7twdwsfAsNT9X
         XbW/AF8wMe5vPZ4LgWnOMofKbDoExMnMJJxy0TnZXfYBKA/9CpK19114ou78jM4e9Dr4
         7HPT4cVu7G7xyZMZSC5j6UzNmg2MLenyx7GNZko1oZT4zuOSZhUxvKskWdL4SHNea2gF
         niOQ==
X-Gm-Message-State: AB4q+uH09BhySV6d+yCGSDHMyK7LPy9AribGGVtD1RTHnJ3KkUUb6T4p
	Lfa3bWcgUqGT1EFuU6CuOn/q4i+7GHlzXB3UurUdKM63yXfTxlOmXx4lnvQfZP1e93QOBn6VElY
	xNCwSkwfbhMqY0M99lhbNw/m1s0lDAVCJjjs18t5FJxpCoHHEQJdYu1IBjovpKlHmBwPqenkQ+d
	CJten3FdPUHkSgshBbfuzw6IWxpEW2z0NzBPxNMpqNi2HlgMXcney4V5bdkgCoxVGmMFE9rLomm
	o/IXzIXSQ==
X-Gm-Gg: AZFdTZdeTLaiNGqHKt2B+zfo7BvybjaTyHAoWBpzIe/zIday4azVvPW00mfZRLbM4Bz
	8HnhfWr5/v3fxClBl3rjtU/O+6jV71fLGnwfZF3lyPKT7XwcMjsSZfXUtLgHuClHf6Tp1F/ApLb
	rNEUfegbFPLNZkRpr2KzYVJq/pUhiJlxPqrmjg7TlAj8KRY44wyf6xd4fY1PWf3QE3a4RMsCzFu
	4RotwjQB/yHQWPb1daR6XNRt9gtg0IFRGz9PgbdOlnQYO4Mt8AZpzujWGGCw1yoIAOAaRJLka9H
	ldVk6jdGqjXWWnnXL9D0hHHf3xflIkoXYxxaxroTIqQdiOpXW+YB8DzBtec84h9q1+5IalWrAtA
	hYTHsEFu3BpIYDOsTJ7elWZNV1IOiPKDXNzaI/Msrqux817Go/zwEl6PrcgBrNZRT1PpmjWiONv
	IwX0sxwZKzgbw40HGpdcY+nxHYvLFYRJubjsSkYIsB3zq+0Wk=
X-Received: by 2002:a05:6820:7081:10b0:71a:fcbf:248a with SMTP id 006d021491bc7-72ecab2efeamr1599009eaf.32.1797738594268;
        Sat, 19 Dec 2026 19:49:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-72e69fe9a70sm129763eaf.35.2026.12.19.19.49.53
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 19 Dec 2026 19:49:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f24b84d7f3so475828b3a.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797738592; x=1798343392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YhdMgLIYBSRFrH4zjSoHDjifUQN8GRDvO/mSPer8js=;
        b=cyuS2apm5Q27EKIhbbW3MCbRbmlCVg94m8sb8gVu4UL2QtytMbDkPLnd8/IxcVst3P
         jEP8XleJLIZ6OYfh7ITGQaiet0Zm4MRJeDU2Q5oSc9YEcpoqtRryp1g4tSw/pJQafWbm
         1HbFV6yencVcue/4+FfdNWZwdjbNNzRbp2p6M=
X-Received: by 2002:a05:6a00:35ca:b0:8e9:3cca:a417 with SMTP id d2e1a72fcca58-8f2460c3167mr2433552b3a.38.1797738592500;
        Sat, 19 Dec 2026 19:49:52 -0800 (PST)
X-Received: by 2002:a05:6a00:35ca:b0:8e9:3cca:a417 with SMTP id d2e1a72fcca58-8f2460c3167mr2433542b3a.38.1797738592004;
        Sat, 19 Dec 2026 19:49:52 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm2261050b3a.46.2026.12.19.19.49.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:49:51 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next] bnge: preserve additional RSS context tables
Date: Sun, 20 Dec 2026 09:19:42 +0530
Message-ID: <20261220034942.1530928-1-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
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

Additional RSS contexts own their indirection tables even when userspace
creates them without an explicit table. Reopening the interface must not
replace those tables with a spread based on a different RX ring count.

bnge_refill_dflt_rss_ctxs() currently resizes these contexts and then
rebuilds their tables. The resize helper sends notifications before the
rebuild, so userspace can receive a table which differs from the one
subsequently programmed into hardware. A ring count change within the
same table size silently replaces the table without a notification.
The reservation path can also delete contexts with explicit tables when
a smaller RX allocation is returned.

Preserve all additional RSS context tables across reopen. Validate their
existing table sizes and queue indices against the final RX ring count
before updating the driver ring counts. Reject an incompatible resource
allocation with -ENOSPC, keeping the contexts and their filters intact,
instead of resizing, regenerating or deleting them. The existing hardware
programming path requires each table size to match the active ring count.

Leave initialization of a new context and the default context's table
handling unchanged. Context loss reporting remains available for a
firmware context that cannot be restored.

Fixes: 9d73f8f487e9 ("bnge: add ethtool support to manage RSS contexts")
Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_resc.c    | 10 ++-
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    | 88 +++++--------------
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |  3 +-
 3 files changed, 29 insertions(+), 72 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index 1fe2242df738..e6d5096f4b23 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -401,11 +401,17 @@ int bnge_reserve_rings(struct bnge_dev *bd)
 	if (!bnge_rings_ok(&hwr))
 		return -ENOMEM;
 
+	rx_changed = rx_rings != bd->rx_nr_rings;
+	if (rx_changed) {
+		rc = bnge_check_rss_ctxs_rings(bd, rx_rings);
+		if (rc)
+			return rc;
+	}
+
 	bd->tx_nr_rings = hwr.tx;
 	if (!bd->num_tc)
 		bd->tx_nr_rings_per_tc = bd->tx_nr_rings;
 
-	rx_changed = rx_rings != bd->rx_nr_rings;
 	if (rx_changed) {
 		dev_warn(bd->dev, "RX rings resv reduced to %d than earlier %d requested\n",
 			 rx_rings, bd->rx_nr_rings);
@@ -414,7 +420,6 @@ int bnge_reserve_rings(struct bnge_dev *bd)
 			     (bnge_cal_nr_rss_ctxs(bd->rx_nr_rings) !=
 			      bnge_cal_nr_rss_ctxs(rx_rings) ||
 			      bnge_get_max_rss_ring(bd) >= rx_rings);
-		bnge_check_rss_ctxs_lost(bd, rx_rings);
 	}
 
 	bd->rx_nr_rings = rx_rings;
@@ -424,7 +429,6 @@ int bnge_reserve_rings(struct bnge_dev *bd)
 		if (!bd->netdev || indir_lost ||
 		    !netif_is_rxfh_configured(bd->netdev))
 			bnge_set_dflt_rss_indir_tbl(bd, NULL);
-		bnge_refill_dflt_rss_ctxs(bd);
 	}
 
 	/* Notify only now, so the notification reports the new ring count
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
index a18a2be118cd..3e81c9e4d755 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
@@ -54,9 +54,9 @@ void bnge_fill_hw_rss_tbl(struct bnge_net *bn, struct bnge_vnic_info *vnic)
 		else
 			j = bd->rss_indir_tbl[i];
 
-		/* Defensive fallback: custom contexts with stale indices are
-		 * invalidated via ethtool_rxfh_context_lost() during ring
-		 * reduction. Clamp here to prevent out-of-bounds array reads.
+		/* Ring reservation validates additional RSS contexts before
+		 * accepting a different RX ring count. Keep the index within
+		 * the allocated RX ring array here as well.
 		 */
 		if (j >= bd->rx_nr_rings)
 			j = ethtool_rxfh_indir_default(i, bd->rx_nr_rings);
@@ -245,86 +245,40 @@ void bnge_hwrm_realloc_rss_ctx_vnic(struct bnge_net *bn)
 	mutex_unlock(&bn->netdev->ethtool->rss_lock);
 }
 
-void bnge_check_rss_ctxs_lost(struct bnge_dev *bd, u16 new_rx_rings)
+int bnge_check_rss_ctxs_rings(struct bnge_dev *bd, u16 new_rx_rings)
 {
 	struct ethtool_rxfh_context *ctx;
 	unsigned long context;
-	struct bnge_net *bn;
+	u32 tbl_size;
+	int rc = 0;
 
 	if (!bd->netdev)
-		return;
+		return 0;
 
-	bn = netdev_priv(bd->netdev);
+	tbl_size = bnge_cal_nr_rss_ctxs(new_rx_rings) * BNGE_RSS_TABLE_ENTRIES;
 	mutex_lock(&bd->netdev->ethtool->rss_lock);
 	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
-		struct bnge_rss_ctx *rss_ctx = ethtool_rxfh_context_priv(ctx);
 		u32 *indir = ethtool_rxfh_context_indir(ctx);
-		bool lost = false;
 		u32 i;
 
-		if (!ctx->indir_user_size)
-			continue;
-
-		if (bnge_cal_nr_rss_ctxs(bd->rx_nr_rings) !=
-		    bnge_cal_nr_rss_ctxs(new_rx_rings)) {
-			lost = true;
-		} else {
-			for (i = 0; i < ctx->indir_size; i++) {
-				if (indir[i] >= new_rx_rings) {
-					lost = true;
-					break;
-				}
-			}
-		}
-
-		if (lost) {
-			bnge_del_one_rss_ctx(bn, rss_ctx, true);
-			ethtool_rxfh_context_lost(bd->netdev, rss_ctx->index);
-		}
-	}
-	mutex_unlock(&bd->netdev->ethtool->rss_lock);
-}
-
-void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd)
-{
-	struct ethtool_rxfh_context *ctx;
-	unsigned long context;
-	bool resize = false;
-	u32 tbl_size;
-
-	if (!bd->netdev)
-		return;
-
-	tbl_size = bnge_get_rxfh_indir_size(bd);
-	mutex_lock(&bd->netdev->ethtool->rss_lock);
-	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
+		/* Hardware programming uses the table size of the active rings. */
 		if (ctx->indir_size != tbl_size) {
-			resize = true;
-			break;
+			rc = -ENOSPC;
+			goto out;
 		}
-	}
-	mutex_unlock(&bd->netdev->ethtool->rss_lock);
-
-	/* bnge_check_rss_ctxs_lost() already dropped every context with a
-	 * user table when the table size changed, even if the table could
-	 * have been folded. Only the default contexts are resized here.
-	 */
-	if (resize) {
-		if (ethtool_rxfh_ctxs_can_resize(bd->netdev, tbl_size)) {
-			dev_warn(bd->dev,
-				 "RSS contexts cannot be resized to %u entries\n",
-				 tbl_size);
-			return;
+		for (i = 0; i < ctx->indir_size; i++) {
+			if (indir[i] >= new_rx_rings) {
+				rc = -ENOSPC;
+				goto out;
+			}
 		}
-		ethtool_rxfh_ctxs_resize(bd->netdev, tbl_size);
-	}
-
-	mutex_lock(&bd->netdev->ethtool->rss_lock);
-	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
-		if (!ctx->indir_user_size)
-			bnge_set_dflt_rss_indir_tbl(bd, ctx);
 	}
+out:
+	if (rc)
+		dev_warn(bd->dev, "RSS context %lu does not fit %u RX rings\n",
+			 context, new_rx_rings);
 	mutex_unlock(&bd->netdev->ethtool->rss_lock);
+	return rc;
 }
 
 void bnge_clear_rss_ctxs(struct bnge_net *bn)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h
index e615690e6b93..3c468a830c9b 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h
@@ -88,8 +88,7 @@ void bnge_modify_rss(struct bnge_net *bn, struct ethtool_rxfh_context *ctx,
 		     const struct ethtool_rxfh_param *rxfh);
 void bnge_del_one_rss_ctx(struct bnge_net *bn, struct bnge_rss_ctx *rss_ctx,
 			  bool all);
-void bnge_check_rss_ctxs_lost(struct bnge_dev *bd, u16 new_rx_rings);
-void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd);
+int bnge_check_rss_ctxs_rings(struct bnge_dev *bd, u16 new_rx_rings);
 void bnge_hwrm_realloc_rss_ctx_vnic(struct bnge_net *bn);
 void bnge_clear_rss_ctxs(struct bnge_net *bn);
 void bnge_init_vnic_mem(struct bnge_vnic_info *vnic);
-- 
2.52.0

