Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247983;
	b=HPWjihwhu+tHxdbRZwPofiFwJ7kpiMwVgSLEjDiCfUiFLy16zrek17EM916Q7h11NUuf
	 8zJncWbelIHfNZ/eCHpqwoKjnXy/T1peOVqQXRC7RLoJzLHh0SoBLjdhzV2HMRmezbH7T
	 5KEYdXuvq6upu94tHGYLixxZxJhZHWTdOFTSs/dVZg1MD/IlE6g0G4IyI05krp5x4bF0l
	 BsqS7zE38iI1SA9qZcBcx97+WHlGJC0w52uX8I5gSDZyc95ngsWU5tGga3yASh0EqT09W
	 SJ1p72V4SFsx+kfVIyJA6rI4TNbw9qtmOJLgUjjylCJu7J8mzTep4LAwMbDsigb29Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247983;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=a82Rt/qyKy53QDChyggB4uubq1tqUi1IzDttrQoPqeU=;
	b=yBLXN1yi5DyHV7UmdCZAziojJxxA4ef8r8hAun+dqOvGQjVyb+7ho5Exz9Ovpk+6zS0Z
	 qlCVAIM1LoWqbymAT8COvuG0cOYSnc23DSZeTjz4AXQ1n6WTaIIoLkRYrubKctY19f6bn
	 w5JfucfS0vwELtOcBqgbMZQ/nItQ+BwpueyISNZoYaueukfxfJJ9AhVW1Knis5f0tcuZS
	 DrCa/ScQO0CxJvFyj+ZZ2njB6xbeVuPqKPztPBMtrD67u0g/5SbERLBrdSLESMhLZXh1Y
	 4GbIQBwRDCMxGNcvfjXr19EYhfKx+UDCyZslWS9fzXy/6zMLVY4I6KhqVNBFjg4wKjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hnbNyXAP;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8F4606A681
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8F4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hnbNyXAP
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1442433a91.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247979; x=1797852779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a82Rt/qyKy53QDChyggB4uubq1tqUi1IzDttrQoPqeU=;
        b=mkMyN16b/RDu3uhA1v+dpBXtZeW/A6BY/dOuRXVATWI6Vou9jqB2u521x9RKwU8yrI
         0cMx9AbEbNrPAe5Tn+jqMaRHkQww9Ul5nC1ze53nlWp5b6qgLd0dh0Cgp/hUD/WhrWG0
         iKD2vZnl/y6Mk/K8g3CpgxdnKEAymOi13o9egaLX/E4sxFny3tYy+0Cj2HiL7GEEuFVX
         rrbAiW8VT9r4VqkKtY+/DTTfhbZMw8kWxctRIMqhe0LmeIKRUw90ccjf03ygiPkR2clN
         pFYN9UnFwu25g/xRYfjqC33uMAJH6fh67inem0yIHCusr8oApRVlFVIT9mcWnc/N3e3F
         jJNA==
X-Gm-Message-State: AB4q+uEuDO4+5HErKkYXTdhyugDyNpR3DKoum8PK2d3dZqozAEA8pwPF
	EDnG5yrXmMls5Payqzk6VIQTaM+xqwBSo57V73EyCboW3W3Km7LFtbgfgZ0fS10mpnYjbFtasCN
	grOAkenrSpnsb1EimzHyFmVQECW3VwF3jrPE08u5rIqEy+WXlZIUiCZjEaBeBVjr9iMPleVIs/a
	G/rk/J2L5U2QeGvXPnIhbFh1p9NglN3VlAoD0fyrAW/vw2tU8ieVy47M3mMPCuCE/IMxuu8Mf0G
	0msTH+Zz/4=
X-Gm-Gg: AZFdTZcoiOPCcObgjA0FM/sBefIDpImvEl6nVwNqnxR3AWbF2Dr7eDJPMvNzZ80a20J
	IPrPABixKIEsVBY12a8X6KBm/tk2uZwTpMccifOmkNwJAykanNRbxn8Sp9fBmBXzZ5NKTxPIFOD
	tkPZudi7eX7fng8PKgs53Asb+PehQkLl7O53el5WX3EkAITkiReGEGTrwBH2vrgGoephSy26HGV
	bJr204qIYWv08tZ1VpUHQ+fvbNqBpQ0mItV0tGceICLlSXlzbs+0ZPY0tZE85y9IBRax+lI6NJ3
	0Bwgqbuv1XSbVvJqgwNF5IPxIwb2itqNe1s/ujbsbo6Lj+RiGbYvR/JRFXX8JTtYhCL7RpDN270
	VquYfAJM2lq39ItWzlRvaz2W/nJEM9uZ+f8PSQ4dCbASUDEwfR8Z4I/ehFR4=
X-Received: by 2002:a17:90b:4d01:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8e0647c76mr4590658a91.22.1797247979162;
        Mon, 14 Dec 2026 03:32:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf0498bbsm5604965a91.5.2026.12.14.03.32.58
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:32:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso4694832eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247977; x=1797852777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a82Rt/qyKy53QDChyggB4uubq1tqUi1IzDttrQoPqeU=;
        b=hnbNyXAPiGzqE5uwi/prJutJhPtEYiKMxCdc4Lry8sfHTYeybx4nHGBVzrduThnzp9
         tAAAeKjR23Uj3h1JiQa+0u3fJU5vShMvVqJbXTWEvqvQAq1TxkZkCUS3rpasiUNkIDdj
         zEBTXizDTidB83wVAMSjo4Jg6dMVIVRDuRAmQ=
X-Received: by 2002:a05:7300:818c:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-389f6414f20mr7684875eec.28.1797247977258;
        Mon, 14 Dec 2026 03:32:57 -0800 (PST)
X-Received: by 2002:a05:7300:818c:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-389f6414f20mr7684850eec.28.1797247976587;
        Mon, 14 Dec 2026 03:32:56 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:56 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com,
	Joe Damato <joe@dama.to>
Subject: [PATCH net-next v7 04/13] bnxt_en: Refactor RSS table check logic
Date: Mon, 14 Dec 2026 03:31:54 -0800
Message-ID: <20261214113203.3711275-5-michael.chan@broadcom.com>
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

We have logic to see if we need to reset the user configured RSS
table for the default RSS context if the RX rings have changed
in __bnxt_reserve_rings().  Refactor this code into a helper that
will be used by other callers later in the patch series.  There is
no change in behavior.

Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Reviewed-by: Joe Damato <joe@dama.to>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 5ff9c0779826..c3037caac6dc 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -8320,6 +8320,20 @@ static bool bnxt_rings_ok(struct bnxt *bp, struct bnxt_hw_rings *hwr)
 	       hwr->stat && (hwr->cp_p5 || !(bp->flags & BNXT_FLAG_CHIP_P5_PLUS));
 }
 
+/* Check to see if we need to reset the user configured RSS table
+ * (default RSS context) because of change in RX rings from
+ * old_rx to new_rx.
+ */
+static void bnxt_check_rss_tbl_lost(struct bnxt *bp, int old_rx, int new_rx)
+{
+	if (netif_is_rxfh_configured(bp->dev) &&
+	    (bnxt_get_nr_rss_ctxs(bp, old_rx) !=
+	     bnxt_get_nr_rss_ctxs(bp, new_rx) ||
+	     bnxt_get_max_rss_ring(bp) >= new_rx)) {
+		ethtool_rxfh_indir_lost(bp->dev);
+	}
+}
+
 static int bnxt_get_avail_msix(struct bnxt *bp, int num);
 
 static int __bnxt_reserve_rings(struct bnxt *bp)
@@ -8409,12 +8423,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp)
 	if (rx_rings != bp->rx_nr_rings) {
 		netdev_warn(bp->dev, "Able to reserve only %d out of %d requested RX rings\n",
 			    rx_rings, bp->rx_nr_rings);
-		if (netif_is_rxfh_configured(bp->dev) &&
-		    (bnxt_get_nr_rss_ctxs(bp, bp->rx_nr_rings) !=
-		     bnxt_get_nr_rss_ctxs(bp, rx_rings) ||
-		     bnxt_get_max_rss_ring(bp) >= rx_rings)) {
-			ethtool_rxfh_indir_lost(bp->dev);
-		}
+		bnxt_check_rss_tbl_lost(bp, bp->rx_nr_rings, rx_rings);
 	}
 	bp->rx_nr_rings = rx_rings;
 	bp->cp_nr_rings = hwr.cp;
-- 
2.51.0

