Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567463;
	b=q5fihy1cYFF/2raOZ7SsKmMGZSKDkaltcsfll7c7ue7wcWOZda0LaBCilWT8JnR5NPq8
	 gdNgo5A4b/C/1JbWsLRiHpx/RqlSrktWWwJzTijSRwX/EyyrJLUyOqA2S8nrBAtyu1sR+
	 YeMTz8Y1/Cc2HCG1MxEIB1gqQ0nMdxyUs+8TwdCT4ZomBz05lvHpidRBAtH7rn8krVw4+
	 zfZghVRT3JDuV3tn1ewfSwcByiuR4a8//PZBN5XjkLdkGAFSSNdCyfSccMFi3O6jUOtkT
	 RLeqThGe42BpYc8GGZKdKGCbQnbGv3fAamyFuz7zSTuO0cEBBNeV7jOODE4pyTytVag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567463;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=M0tw71LEYWSCsyMavSI57+CZxV9CWN0oWnfICVPeIV0=;
	b=kCEFZTukOCv3TzN6EB6R7Jg8//Rt7yPR+hgaGIHRabhl0dompWya5R42GhLjTBJyUI/5
	 EliaiFxNIOEh6rF2PrtsAmlewIETmEY/BXeAB144L7CkGRKALstEyvpI2xBh0NrGvgh9T
	 oqY3s4tqM7Fzn0bYu508M9MczKuHk3bZTeoUOSBrk95jVBI2wLVLoDqPmoMZ4sFOMB/y8
	 gvvTgXq7gwRSKLXLy8GPwH2FUFs0oePgZ/Oo8Qf2NmM67a89l1ho1wBWkmg7lEG+EXdwi
	 5FUSEUZqoIBhDp+q6u43/L/2DEWATlmUV2+lq5r8eqUknJXnq38RNzqj4LUkGMyCJrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="JRfe/tw5";
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0F1606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JRfe/tw5
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso674991a91.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567462; x=1798172262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0tw71LEYWSCsyMavSI57+CZxV9CWN0oWnfICVPeIV0=;
        b=s26X1ZHrcFa176PqvDIOfRoop8S7kkObHI6Io9DYMJBobk01DKW5FLOT7kPCpdib4R
         bL20+dDJTVhNZUiliijKB4MvqY1VHP6tB4OlGMywsD7Wu9q0j2GTmh/usYeNd+OYG+IM
         mgznqnVdraf9j09BQ+T9kc8qK9OMMjdao0ilg0U6ZIS0nkY3tUkrrgbqT/LDBf8DEygZ
         oZirnFZAI3OpVzaJWlVxB+zo2OyqVpOgyV5kSmNN5fpPIb+FEucZCrl6N8UjG39EVIGp
         03Yh9I+jwHlCzmsevTek+QMl0ua9+y91rDsWy+u2V4giabf1Jc6p7Aj51PnFYkJVmBxJ
         uKPQ==
X-Gm-Message-State: AB4q+uE/48qdgeKz9A9LmFHwom68sK+7df9rGUnsPnoRMPC5Ncr7sxZy
	xrlJ5nla0PhSk6ZeECDfq04stbTcHRVmo9EvRmbDvXQuNJcPmhQ6m9roYgNF6qukwTOrnj7qMBR
	PBgahpp2rViDfRlUMEDF6QuLWr3IggnIFJ/Aljx2IgIi6W6lyx/14jDwr1LxdZJ6aIAXrUpEdJG
	W9GHIPjStfEHkQHBzM8nPq9LLgpusuZ2pgVPK9vHGlJOG6GajSpiiy3c32HJvOFC14t+aoh2siG
	ge2ZYpzaSE=
X-Gm-Gg: AZFdTZdIN5QiOgPa1w5f880AvGKEr3ruc1Hik+ragwvwwwE+wplxiB1Sluoyt2tW/+j
	asU/LrJmVWy5O3yH1muGFiU3c3B3s3wsegZ9RiEGHiXyO1wCA4Z8VWlY8EioDfBRnuGYQuKCpoB
	mn2GePSvK3GGQFkCMO8CAI4fg6l2/m7g/2A8X6lQs/mbqQw/rIWztKby+nEWawEfVpPpiMuaW2Y
	Ds5/MIoi9CxkV2LqyXw6zLYwgT+W6FEjRw5NeyMq7nZRQZ5AitrqzglqlNd2nbHARj7g4+ezbfi
	ewgRms0SSUx4vcUv6T/ZvdUDgV++ZZ4ovG6hhcESGjyc+Nckvc1VXRlumG5SlroRnGDy28K+yAl
	Yi5vzlP57/s3qMShF6lUNlv9A20j9k/ZV1gOtxOBZ03fpmToeD0rwsXU3OxmxFExT6/FiVu231m
	P2UGm7/y/kNp1AJ/j/uF8DYHcVeVZbbe5e6hHAj1Q1H1XDnw==
X-Received: by 2002:a17:90b:4f42:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3b9701a344bmr3410011a91.40.1797567462424;
        Thu, 17 Dec 2026 20:17:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9898faa26sm299771a91.1.2026.12.17.20.17.41
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so2079162eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567460; x=1798172260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M0tw71LEYWSCsyMavSI57+CZxV9CWN0oWnfICVPeIV0=;
        b=JRfe/tw5jjDkXL3rEWigr/3YY68w+PoukBBRe7iOP3yh+ZPuncx2aav7pBnoLny1QL
         7BggtGP7y7fa060EoLXjHmWYxl20aSzcDKpkEAN5uwkpj4xlSmgDA8edhSTnbF//dDUI
         0MkpbhEceuxEan3QRGP+IdtGvgpiIc47quxA4=
X-Received: by 2002:a05:7023:d210:20b0:1bb:163b:d71a with SMTP id a92af1059eb24-1bc07b70c0fmr3811914c88.6.1797567460169;
        Thu, 17 Dec 2026 20:17:40 -0800 (PST)
X-Received: by 2002:a05:7023:d210:20b0:1bb:163b:d71a with SMTP id a92af1059eb24-1bc07b70c0fmr3811859c88.6.1797567459394;
        Thu, 17 Dec 2026 20:17:39 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:38 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 09/13] bnxt_en: Rebuild the default RSS table in the reservation path
Date: Thu, 17 Dec 2026 20:16:41 -0800
Message-ID: <20261218041645.3889945-10-michael.chan@broadcom.com>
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

In the current reservation path, whether the equal-weight (default)
indirection table of the default RSS context is still valid is
inferred from the reserved RX rings changing.  bnxt_trim_rings() can
clamp the RX rings below the reserved value when CP rings run short.
The RSS table is then built for the trimmed count while the reserved
value is unchanged.  Later, when bp->rx_nr_rings grows back, the RSS
table is not rebuilt when the driver sees that the reserved value is
unchanged.  On older FW (!BNXT_NEW_RM()), bnxt_check_rss_tbl_no_rmgr()
records the RX rings before they are trimmed, so it has the same
problem.

Fix it by always rebuilding the default RSS table in the reservation
path if it is not user configured.  The ethtool core marks the table
as user configured only after .set_rxfh() returns, so bnxt_set_rxfh()
sets a new state flag during its reopen to keep the new user table,
unless it no longer fits the RX rings.  Updating hw_resc->resv_rx_rings
for !BNXT_NEW_RM() is not needed because it is only read when
BNXT_NEW_RM() is true.

The issue was found by Sashiko while reviewing patch 12 of this series.

Link: https://lore.kernel.org/netdev/179695143117.3148.10354525482046178138@kernel.org/#t
Fixes: b43b9f53fbb0 ("bnxt_en: Setup default RSS map in all scenarios.")
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
v8:
Keep the user RSS table during the reopen in bnxt_set_rxfh().

v7:
https://lore.kernel.org/netdev/20261214113203.3711275-10-michael.chan@broadcom.com/
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c     | 43 ++++++++-----------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h     |  1 +
 .../net/ethernet/broadcom/bnxt/bnxt_ethtool.c |  6 +++
 3 files changed, 24 insertions(+), 26 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 86a416584b69..553f91158a6a 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -8120,19 +8120,18 @@ static int bnxt_get_total_rss_ctxs(struct bnxt *bp, struct bnxt_hw_rings *hwr)
 	return 1;
 }
 
-/* Check if a default RSS map needs to be setup.  This function is only
- * used on older firmware that does not require reserving RX rings.
+/* Rebuild the default RSS indirection table if it is not user configured.
+ * Keep a new user table that bnxt_set_rxfh() is applying unless it no
+ * longer fits the RX rings.
  */
-static void bnxt_check_rss_tbl_no_rmgr(struct bnxt *bp)
+static void bnxt_reset_dflt_rss_tbl(struct bnxt *bp)
 {
-	struct bnxt_hw_resc *hw_resc = &bp->hw_resc;
-
-	/* The RSS map is valid for RX rings set to resv_rx_rings */
-	if (hw_resc->resv_rx_rings != bp->rx_nr_rings) {
-		hw_resc->resv_rx_rings = bp->rx_nr_rings;
-		if (!netif_is_rxfh_configured(bp->dev))
-			bnxt_set_dflt_rss_indir_tbl(bp, NULL);
-	}
+	if (netif_is_rxfh_configured(bp->dev))
+		return;
+	if (test_bit(BNXT_STATE_RSS_TBL_PENDING, &bp->state) &&
+	    bnxt_get_max_rss_ring(bp) < bp->rx_nr_rings)
+		return;
+	bnxt_set_dflt_rss_indir_tbl(bp, NULL);
 }
 
 static int bnxt_get_total_vnics(struct bnxt *bp, int rx_rings)
@@ -8169,14 +8168,6 @@ static bool bnxt_need_reserve_rings(struct bnxt *bp)
 
 	bnxt_get_total_resources(bp, &hwr);
 
-	/* Old firmware does not need RX ring reservations but we still
-	 * need to setup a default RSS map when needed.  With new firmware
-	 * we go through RX ring reservations first and then set up the
-	 * RSS map for the successfully reserved RX rings when needed.
-	 */
-	if (!BNXT_NEW_RM(bp))
-		bnxt_check_rss_tbl_no_rmgr(bp);
-
 	if (hw_resc->resv_tx_rings != hwr.tx && bp->hwrm_spec_code >= 0x10601)
 		return true;
 
@@ -8245,14 +8236,15 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 {
 	struct bnxt_en_dev *edev = bp->edev[BNXT_AUXDEV_RDMA];
 	struct bnxt_hw_rings hwr = {0};
-	int rx_rings, old_rx_rings, rc;
 	int cp = bp->cp_nr_rings;
+	int rx_rings, tx_cp, rc;
 	int ulp_msix = 0;
 	bool sh = false;
-	int tx_cp;
 
-	if (!bnxt_need_reserve_rings(bp))
+	if (!bnxt_need_reserve_rings(bp)) {
+		bnxt_reset_dflt_rss_tbl(bp);
 		return 0;
+	}
 
 	if (BNXT_NEW_RM(bp) && !bnxt_ulp_registered(edev) && irq_re_init) {
 		ulp_msix = bnxt_get_avail_msix(bp, bp->ulp_num_msix_want);
@@ -8282,7 +8274,6 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 	hwr.grp = bp->rx_nr_rings;
 	hwr.rss_ctx = bnxt_get_total_rss_ctxs(bp, &hwr);
 	hwr.stat = bnxt_get_func_stat_ctxs(bp);
-	old_rx_rings = bp->hw_resc.resv_rx_rings;
 
 	rc = bnxt_hwrm_reserve_rings(bp, &hwr);
 	if (rc)
@@ -8341,9 +8332,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 	if (!bnxt_rings_ok(bp, &hwr))
 		return -ENOMEM;
 
-	if (old_rx_rings != bp->hw_resc.resv_rx_rings &&
-	    !netif_is_rxfh_configured(bp->dev))
-		bnxt_set_dflt_rss_indir_tbl(bp, NULL);
+	bnxt_reset_dflt_rss_tbl(bp);
 
 	if (!bnxt_ulp_registered(edev) && BNXT_NEW_RM(bp)) {
 		int resv_msix, resv_ctx, ulp_ctxs;
@@ -11799,6 +11788,8 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 	int rc;
 
 	if (!bnxt_need_reserve_rings(bp)) {
+		bnxt_reset_dflt_rss_tbl(bp);
+
 		/* FW may already hold the reservation from an earlier
 		 * reservation that was not followed by growing the dynamic
 		 * MSI-X vectors, e.g. because the allocation failed.
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index 77314f53fc7f..dd747dec5c46 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -2489,6 +2489,7 @@ struct bnxt {
 #define BNXT_STATE_FW_ACTIVATE_RESET	14
 #define BNXT_STATE_HALF_OPEN		15	/* For offline ethtool tests */
 #define BNXT_STATE_DMA_STOPPED		16
+#define BNXT_STATE_RSS_TBL_PENDING	17	/* bnxt_set_rxfh() in progress */
 
 #define BNXT_NO_FW_ACCESS(bp)					\
 	(test_bit(BNXT_STATE_FW_FATAL_COND, &(bp)->state) ||	\
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c b/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c
index ac9361e4448c..97f8ea7416e5 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c
@@ -2078,8 +2078,14 @@ static int bnxt_set_rxfh(struct net_device *dev,
 	bnxt_modify_rss(bp, NULL, NULL, rxfh);
 
 	if (netif_running(bp->dev)) {
+		/* The ethtool core marks the table as user configured only
+		 * after we return, so don't let the reopen rebuild it.
+		 */
+		if (rxfh->indir)
+			set_bit(BNXT_STATE_RSS_TBL_PENDING, &bp->state);
 		bnxt_close_nic(bp, false, false);
 		rc = bnxt_open_nic(bp, false, false);
+		clear_bit(BNXT_STATE_RSS_TBL_PENDING, &bp->state);
 	}
 	return rc;
 }
-- 
2.51.0

