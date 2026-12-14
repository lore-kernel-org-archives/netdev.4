Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247985;
	b=N0DhedWpFzvKvLRadzvmBoUD2eVveW6KqWNESjKC4z7UYxtNqfeT1JAWHqum8EeW3Nzm
	 EmbhyzhvErTiNKD+KoYlE2JopBcZ+4f0U+WkQ0CbddD4hSy+f0R9Ft297QLgVKxlk6sal
	 ZMYc6QXBJ42c2baHvMGUFbyJ9CsF4s+wVFa5a3t4i3tpaD7P4oseg3zW0FXxDPJgt04Yy
	 1/NoeP8UdcBTTdJhsPwhDsW8e8dKg5WQAKVol/VLISAXCcqY0yDKoPWExbEfx3Yj19wxH
	 uvrpbihU8QRdrSLPqEdRlqDTpXoSAFopmt3N2vWp4L2dRxlcaEWyYHuV/wfckhmuO2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247985;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KiROikHEvfRP+Y8JFMxFOKR1rfeU8sgiCQEHGitr+7Y=;
	b=ZNFp3gEGiYSiIuzKRaNISCrh6CEhv4Y2lgFggB6J7SoDcTARBcMPSzlNOiDYidb3ucNK
	 N75b5Km8NzhCwesDc3sbjGPyrsGHfrw6Z2NWhUNztGWQLEllhIfyDECl3KeGJwWAVwlX1
	 t3cwd6BJ9TWlC2F093HUVzdPYklhDfHLJnJHVaJIqBgGX8y9l8q0nkuXD1yJq5q6e54u9
	 wHRwJ20eDuLgzpnHNeYTAa1oKQxwc/O0tY9YiN/AE0ZpbapUZLHYavDmqxoG2yjRA2tMP
	 +kNc7yi7pFOFH1nrcuLvpZnfjeb9KitXz278gr+nPxPt+Ley/Ia9kHVKrSPJRX7bNJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GIv6jVy4;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F9D606A6B6
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F9D606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GIv6jVy4
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso1170344a91.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247983; x=1797852783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KiROikHEvfRP+Y8JFMxFOKR1rfeU8sgiCQEHGitr+7Y=;
        b=aknyYi8fFIbXpNsFi531lWr15E0y9Mv/cbTgLNtRVBX1tnEAee7nowXuq0YGOnw+LT
         6rYc7QvazzZOMWQPKj0eMD/WfLrgXQXvcbGoC+bXvr+YRhksgu5SLhKFL2J7F3xirK7k
         0WnNG7W/7hGa5DHM9AIe3tWZ6E68aMs1dKz9NRUTmlaxQd+eJLgERYOqH00sfGbUJGBc
         Gpq6q1OIudvETJkgExQ5KriCavi03+aYicNvT6rvi8v1AoyAk3Ti1twFdeGxncK4uoHA
         B84+TsfMJ3Y+6tmJvEKHSIMlAzbBnCc7DMowPsJYPpzoAi/p8dbNC5VTDerimRFz6F3W
         in1A==
X-Gm-Message-State: AB4q+uF9cF/4B1NxWymgxidZisax0mQmziDIi4MMlfaN32QNGTdW+7/E
	95ZR8FRA2Rofc4/RaRb73heiLPSoaMNjbjiItmknGA6Trb/5OCBObfn63z2q8Cqe+WRsuYszJeM
	k1hnbdl+PlrGtLPGKwfIs2uwz6R++XAjpDTVFqwjX48cqGorgvF5KALBS785y40IKzgA5CdY9ia
	VYkOh8vqTDXonPKcXbQ9MqypOBD9PO+sAlKeKwp5zPS5s+kZ9QI70M2y21K00n2iDOBhF4VIsvZ
	fj6SgHTK5k=
X-Gm-Gg: AZFdTZeg181VLJtxUvxg5TNJfK2igm7QhpiuK1TxquoT4pTgVx0zhkuWcEtwEV4gxuI
	rnWYE/LSpddrTV3yvQA30o6ADJmc0NgOl6TVxHbzreqEjzPPDaNiUeYGX9d1H6lQaKabGxtVEiI
	wuRNPBDOMo2Il8rNEGdlRcNN9YdJ5i83C/Gu+fCFU7sz/Hn3YVPRd+QXQXaMQw72Izz0rlPc7d3
	/DR88RHkIWifj4mpJIWtKoCX5CKyqKFiutx7KqBX5nMDw6TI7DB39cz+S2KAtVqqSvzZGFgKDK0
	gkAVdtlU56+n/xTbcvRuM89uNwuQFudrsmEU7NqqOMgoyRGvkKMM9XJ6n9+yJ7NudTVaKkO+T2h
	MbNzR5aQ42BG4TuOWAZL198f8oXrwV1Xw46tFR/HP6E0FoMyclIJJMu3AfzU=
X-Received: by 2002:a17:90b:3911:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b8e05e0b68mr4676421a91.14.1797247982445;
        Mon, 14 Dec 2026 03:33:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc412708sm2724354a91.3.2026.12.14.03.33.01
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:33:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd4a2so320423c88.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247980; x=1797852780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KiROikHEvfRP+Y8JFMxFOKR1rfeU8sgiCQEHGitr+7Y=;
        b=GIv6jVy4jyfnFXBbXCXS5cqO0xL686WhgewJXkwPD8Ziqc/x/BBkSDcauo8Zw+bUvK
         4aW2oop6S0yvfUHChGKHLkzJulg+pBzeqFLkPCBxtTSUM1uOa/f5JtU/0gmgJnZjQrdn
         7UZes6tFN/crt2FKZ73GugMlKvn9BNjwNfM+Q=
X-Received: by 2002:a05:7300:7c0d:b0:375:50d9:474e with SMTP id 5a478bee46e88-389f61e2d1cmr8343136eec.4.1797247980444;
        Mon, 14 Dec 2026 03:33:00 -0800 (PST)
X-Received: by 2002:a05:7300:7c0d:b0:375:50d9:474e with SMTP id 5a478bee46e88-389f61e2d1cmr8343096eec.4.1797247979590;
        Mon, 14 Dec 2026 03:32:59 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.32.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:58 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v7 06/13] bnxt_en: Don't move the ULP MSI-X base when irq_re_init is false
Date: Mon, 14 Dec 2026 03:31:56 -0800
Message-ID: <20261214113203.3711275-7-michael.chan@broadcom.com>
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

When the ULP driver is not registered, __bnxt_reserve_rings()
recomputes the ULP MSI-X vector count with bnxt_get_avail_msix() on
every reservation and publishes it with bnxt_set_ulp_msix_num().  That
count is the base index for the L2 completion rings.

The ULP MSI-X vector count is derived by subtracting the L2 MSI-X count
from the PCI function's maximum count, so it grows whenever the L2
count has been reduced.  The bp->irq_tbl is resized and rebuilt only
when irq_re_init is true so we must not let the ULP MSI-X vector count
change unless irq_re_init is true.

Sashiko found this issue while reviewing the next patch in the series.
When GRO/LRO/HDS is disabled, we reserve rings with irq_re_init set to
false.  The ULP vector count can possibly grow and move the starting L2
vector unexpectedly, causing the L2 rings to desynchronize with the old
L2 vectors in the irq_tbl.  The next close may not free all the IRQs
correctly before calling bnxt_free_mem() with some IRQs still active.

Fix it by passing irq_re_init down to __bnxt_reserve_rings() and only
recompute and publish the ULP MSI-X count when it is set.  Otherwise
use the path already taken when ULP is registered which will not
update the ULP MSI-X count.

Note that this issue is unlikely to happen in real life.  To trigger
it, a config change has to enable GRO/LRO/HDS first and encounter ring
shortage.  A subsequent disabling of GRO/LRO/HDS may then trigger the
issue.

Link: https://lore.kernel.org/netdev/179695143005.3148.13505034322095718619@kernel.org/
Fixes: d630624ebd70 ("bnxt_en: Utilize ulp client resources if RoCE is not registered")
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index e33b4cf941c7..e6485f1e49d9 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -8336,7 +8336,7 @@ static void bnxt_check_rss_tbl_lost(struct bnxt *bp, int old_rx, int new_rx)
 
 static int bnxt_get_avail_msix(struct bnxt *bp, int num);
 
-static int __bnxt_reserve_rings(struct bnxt *bp)
+static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 {
 	struct bnxt_en_dev *edev = bp->edev[BNXT_AUXDEV_RDMA];
 	struct bnxt_hw_rings hwr = {0};
@@ -8349,7 +8349,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp)
 	if (!bnxt_need_reserve_rings(bp))
 		return 0;
 
-	if (BNXT_NEW_RM(bp) && !bnxt_ulp_registered(edev)) {
+	if (BNXT_NEW_RM(bp) && !bnxt_ulp_registered(edev) && irq_re_init) {
 		ulp_msix = bnxt_get_avail_msix(bp, bp->ulp_num_msix_want);
 		if (!ulp_msix)
 			bnxt_set_ulp_stat_ctxs(bp, 0);
@@ -8445,9 +8445,11 @@ static int __bnxt_reserve_rings(struct bnxt *bp)
 		struct bnxt_hw_resc *hw_resc;
 
 		hw_resc = &bp->hw_resc;
-		resv_msix = hw_resc->resv_irqs - bp->cp_nr_rings;
-		ulp_msix = min_t(int, resv_msix, ulp_msix);
-		bnxt_set_ulp_msix_num(bp, ulp_msix);
+		if (irq_re_init) {
+			resv_msix = hw_resc->resv_irqs - bp->cp_nr_rings;
+			ulp_msix = min_t(int, resv_msix, ulp_msix);
+			bnxt_set_ulp_msix_num(bp, ulp_msix);
+		}
 		resv_ctx = hw_resc->resv_stat_ctxs  - bp->cp_nr_rings;
 		ulp_ctxs = min(resv_ctx, bnxt_get_ulp_stat_ctxs(bp));
 		bnxt_set_ulp_stat_ctxs(bp, ulp_ctxs);
@@ -11973,7 +11975,7 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 			irq_cleared = true;
 		}
 	}
-	rc = __bnxt_reserve_rings(bp);
+	rc = __bnxt_reserve_rings(bp, irq_re_init);
 	if (irq_cleared) {
 		if (!rc)
 			rc = bnxt_init_int_mode(bp);
@@ -17265,7 +17267,7 @@ static int bnxt_set_dflt_rings(struct bnxt *bp, bool sh)
 		bnxt_set_dflt_ulp_stat_ctxs(bp);
 	}
 
-	rc = __bnxt_reserve_rings(bp);
+	rc = __bnxt_reserve_rings(bp, true);
 	if (rc && rc != -ECOMM)
 		netdev_warn(bp->dev, "Unable to reserve tx rings\n");
 
@@ -17275,7 +17277,7 @@ static int bnxt_set_dflt_rings(struct bnxt *bp, bool sh)
 
 	/* Rings may have been trimmed, re-reserve the trimmed rings. */
 	if (bnxt_need_reserve_rings(bp)) {
-		rc = __bnxt_reserve_rings(bp);
+		rc = __bnxt_reserve_rings(bp, true);
 		if (rc && rc != -ECOMM)
 			netdev_warn(bp->dev, "2nd rings reservation failed.\n");
 		bnxt_adj_tx_rings(bp);
-- 
2.51.0

