Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247990;
	b=2k9umn1SCk4P8kM/xVlpww1XLjRBFIUtpApG1dLj/K+nj+6IxBEltbGDEI4DCAfbznGv
	 oFhJYV2JO5cvR6+XNOCPd9NT1A1ZAPDtUngwUQO/uuuU21KpmdA1LN3KcIzeYodt5vojg
	 ePUA0QvB6UHjpP4p0RZd/bpzS3GFvsCzdAVV0HIEaxt1FMyQEvMPYXiDqSRDUv5I8ktx+
	 ewl3NNoig3heiSgbE05Ly2uZfdAF8HA0MWdRNtINguUFwcrczoy5T+q5SMMoSwzvv+Fpm
	 ssHS1+nvJsg8DCdl1SqiSmeZrx3a59xaZZNbTMMIgVWxqIAmZVf3SxQl/TJtGc4RElA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247990;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=WpydJ8cwFrcuZswe7xwjVHLjdFeQioy9HrgXTdN2cKM=;
	b=yb1IFcc499yVrHXwlYBDx6OnkmDuX2O0p8SaQ40s3P+T3oZN1BbjJcTcj1URLmoyhw8j
	 pt/5siQPkQyqosNvV7yhucwFHLzW8YfeKSREz2+HVLA1kQoDsiJI9ogyin0IE18bdaQgR
	 fBrbUyxlUxq+BPUg0+2BTQZBioRqIg9ZzA9AKi7ilVTFw50QLpg34nX4z6+x+1C2+Sw/a
	 5GJcIBMZ4LWLpWGYY9PI5aa6MjnrIgM8c8yHqANyYm5Z5RHTaCASzTC7qG+31PVxUL472
	 YMiatUCjAmzgSUI4N9i+RrAganMnRDk2kgBC+v0cVh8eH30NYt4dtKVWL2yT/1zCUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Q5tNa5lI;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9865E606A33B
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9865E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Q5tNa5lI
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b877050391so1624931a91.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247987; x=1797852787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpydJ8cwFrcuZswe7xwjVHLjdFeQioy9HrgXTdN2cKM=;
        b=iwEv96zg1N7OD5U8cJ27FYiHHCHvaZJ65kHQGMaBNbBgrQ7pyOQR733Ky0KFDU4cRx
         mDbFH/WO3vdsYUfeaxW+iXgoJsRXgkd3EsV1G1BcyRraLujD/hTZ5UDP5B2UDo6TcLfy
         9xiKcztpd2VaU4KESg/TPSYduZykx8unYE+aWzZVwwET5ba8Ap+2o1K/QpBn5TjJZZbL
         HX0m7Po9hrQvtJKU1uCojSYR5MrOqIBjTLPX2Zk9GNY5S4y1oshQp1uwU6e0kZbRasFC
         3A6q1jPBhutETEPvGBZDopQxoEMpkOnQQ0LJtAqcsJC5sjTsoFAghbCvTy6hPM699ikT
         ++Wg==
X-Gm-Message-State: AB4q+uG2V+IVMyCi60kaZOxDSmCQz88glKnEXL/gGkgVmurpCHemH1tS
	khI8nFvfhiP7OhSPCdrvJapd3oA9ztmaRedE8Wj4OvZK7tI9/+CBHBhYCZK7/uFj5+TB6g6sqH/
	RAx82mIM/rWaYYLFQqftN2shJhLmuI7bJH+MJP3DH1LlJqEBz/efsbRR+iPMtgp5uMAh14OYzsV
	aPVxD+HVUKfVNiDnO2TNuekBe4lYlXgSJGZbe17lAHog3Lnic0grp/+F6jjx45U0tPbxGPUXnIf
	VPH0RMwnT4=
X-Gm-Gg: AZFdTZfOGnQ0tKPbtsMyFpoDeBZfIc32H5+nyPdJT4iSwaFv+mmNn7jekdDyQDp61zV
	e9TQy31YB8bx06fSbn+ZTaGrnTo5n4COZoZPLH8mp/mj3JtPgQHpYsD+NV8Cviy6wpghzLgJhxn
	wLr353u1jPtrTKucrCuaehhizTgh33mD3yBugACPp3S38L+mShmF+In3zn3CGnEw6600KadsFpp
	jkTPXreNzhNlRKIMq+9PJrnDGvlzH5LizY4GDajuv6OTk2yYy4+rGyMLdK1Ws06JA99gb+jgTts
	Ok/P9vgtGf89byrBfCKLrNTnIpDdJ0UXTm7Il6LRonIX9gHinb/X09O0QMk9WVrRSbtHbpUa5l1
	aP93TUYCTcj+keDH37meq1VWqgj+tMlfYmzQ6aOKEa+uWpl9KLDnEcXcMSJYSoBJOC1okyPAmNf
	gguHgU+K4RTa2oZBDChV0Cexbrd/6uaulKCho=
X-Received: by 2002:a17:90b:558c:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b8dd75ad70mr3835487a91.19.1797247986962;
        Mon, 14 Dec 2026 03:33:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf08dfdcsm5403167a91.8.2026.12.14.03.33.06
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:33:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so4032350eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247985; x=1797852785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WpydJ8cwFrcuZswe7xwjVHLjdFeQioy9HrgXTdN2cKM=;
        b=Q5tNa5lIBe8c34kx+fcXbtYGmtbvPIpqEcnWNHtK+6qRuarfd99z0bogvvaWp3IW5Q
         lwhMs3mUTEg0FzOXzQg72G73ml+xZMAZ2CNE0sFBFjHiUaxTeSzbNtJC3Bk3EI5ygE2r
         luFPeo5ed8FlXkNTfnvclzlKeVqk+b2T8tA+I=
X-Received: by 2002:a05:7300:fe45:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389f48c53aamr6518678eec.13.1797247984730;
        Mon, 14 Dec 2026 03:33:04 -0800 (PST)
X-Received: by 2002:a05:7300:fe45:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389f48c53aamr6518644eec.13.1797247984093;
        Mon, 14 Dec 2026 03:33:04 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:03 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v7 09/13] bnxt_en: Rebuild the default RSS table in the reservation path
Date: Mon, 14 Dec 2026 03:31:59 -0800
Message-ID: <20261214113203.3711275-10-michael.chan@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214113203.3711275-1-michael.chan@broadcom.com>
References: <20261214113203.3711275-1-michael.chan@broadcom.com>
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
path if it is not user configured.  Updating hw_resc->resv_rx_rings
for !BNXT_NEW_RM() is not needed because it is only read when
BNXT_NEW_RM() is true.

The issue was found by Sashiko while reviewing patch 12 of this series.

Link: https://lore.kernel.org/netdev/179695143117.3148.10354525482046178138@kernel.org/#t
Fixes: b43b9f53fbb0 ("bnxt_en: Setup default RSS map in all scenarios.")
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 38 +++++++----------------
 1 file changed, 11 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 86a416584b69..f6ec9c088205 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -8120,19 +8120,11 @@ static int bnxt_get_total_rss_ctxs(struct bnxt *bp, struct bnxt_hw_rings *hwr)
 	return 1;
 }
 
-/* Check if a default RSS map needs to be setup.  This function is only
- * used on older firmware that does not require reserving RX rings.
- */
-static void bnxt_check_rss_tbl_no_rmgr(struct bnxt *bp)
+/* Rebuild the default RSS indirection table if it is not user configured */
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
+	if (!netif_is_rxfh_configured(bp->dev))
+		bnxt_set_dflt_rss_indir_tbl(bp, NULL);
 }
 
 static int bnxt_get_total_vnics(struct bnxt *bp, int rx_rings)
@@ -8169,14 +8161,6 @@ static bool bnxt_need_reserve_rings(struct bnxt *bp)
 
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
 
@@ -8245,14 +8229,15 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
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
@@ -8282,7 +8267,6 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 	hwr.grp = bp->rx_nr_rings;
 	hwr.rss_ctx = bnxt_get_total_rss_ctxs(bp, &hwr);
 	hwr.stat = bnxt_get_func_stat_ctxs(bp);
-	old_rx_rings = bp->hw_resc.resv_rx_rings;
 
 	rc = bnxt_hwrm_reserve_rings(bp, &hwr);
 	if (rc)
@@ -8341,9 +8325,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 	if (!bnxt_rings_ok(bp, &hwr))
 		return -ENOMEM;
 
-	if (old_rx_rings != bp->hw_resc.resv_rx_rings &&
-	    !netif_is_rxfh_configured(bp->dev))
-		bnxt_set_dflt_rss_indir_tbl(bp, NULL);
+	bnxt_reset_dflt_rss_tbl(bp);
 
 	if (!bnxt_ulp_registered(edev) && BNXT_NEW_RM(bp)) {
 		int resv_msix, resv_ctx, ulp_ctxs;
@@ -11799,6 +11781,8 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 	int rc;
 
 	if (!bnxt_need_reserve_rings(bp)) {
+		bnxt_reset_dflt_rss_tbl(bp);
+
 		/* FW may already hold the reservation from an earlier
 		 * reservation that was not followed by growing the dynamic
 		 * MSI-X vectors, e.g. because the allocation failed.
-- 
2.51.0

