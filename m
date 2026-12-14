Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247989;
	b=OBKTvomzaknAJmolbo43XF3JsUUwLB+CHg5TXLZAYvjeqAv8H/L3Pj0bMbn56xC+OspN
	 I0WlayocBvyAKlNHTS3DMnQ/qTwBlgV1p5qNpWtlMnyxvJ8WJf0xq97ODzC+Np7QqmJpy
	 RL3oy+JdpkKX3p34ydsYHlUaiuO+32WOdcoCLglDadk14JN4dTPw6q0Vb7OSi83OxXeba
	 727jWkz9V0vUjvVD4KYpDPzWjUpRwoQzsZ/xBzWVa5y1vfZ147udPMK6+DfI59Pc+hkdi
	 3ssF+8LwtpeIjRG9BiA33bj/CK84+wZaqdSRCRBzJ30hkWWywT8heNDVvdGUUYr33gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247989;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=t460XYhoT6W0mkl8ylVn/Kd3Ni8jyl7nFntau5Xfj5g=;
	b=cKQLK6nbVZ5IyPepcqIKzQ147d/Y2viN3alZycl+pKHDb2wn0M89mpXY5BitxFK9XVmy
	 kjuoz513W4Juxb11/3piFRON52VhUTLbzVB4eM+ZSiNr+iSHcY3mQICGSJKrstI4o6f2W
	 FrQWP4EXTiKhEle6k8baZ7ZygQWciITjHdNt8I0wAxOeebBzBOkLuAvKtoKvsNAIw2eBA
	 jUdg+0V+/ydZQJY2XTwS5ZYpDw3uSCq5nwCg2I2ZcLguYmLGsGFHwwLYwHFjq2BLUWrpW
	 mRR4qaBFggzTQwFNkKpSiVkY668K55YjIGhqdzmI03RMZZcWiaBTYYYmJrNnCSmuMog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Lpj4DWxk;
	arc=none smtp.remote-ip=74.125.82.100
Received: from mail-dl1-f100.google.com (mail-dl1-f100.google.com [74.125.82.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDF2606A6A0
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDF2606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Lpj4DWxk
Received: by mail-dl1-f100.google.com with SMTP id a92af1059eb24-1b546061d58so224979c88.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247982; x=1797852782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t460XYhoT6W0mkl8ylVn/Kd3Ni8jyl7nFntau5Xfj5g=;
        b=uQZWDc2KVCmFKaih8CyyaOSND1qKJGi7Cef0aoFIVDFddBM2IzpWHVzuYKJunVk/lz
         hZO8IIvOOztXmqIgl58U0PmSfczD8K1L7eRdOCwHP5FM1CDZkm4w7qBdt/6c502h8aeT
         FToYHj1ooElsXyeMkTBpVEb+Tl1Tu6uFbgZvFmapfXDOTorDtdoYU13m/uxu8iS3Hbi9
         vcSRfzLMYaSJ/o4F7kAU1I/WD7H73bLO/zJGNz/wltg9UG07oIdY/A7NU0aqa4wLAdkr
         By1HAlB51Y82K/Ufmv0siXmftbpsqk/gFUXNZjBPKmcPnz4UuaNnCuO5UaX8NPZnsCaf
         jQhA==
X-Gm-Message-State: AB4q+uHcpxsexghZcnQa1T+sh+iVdpg1l9+svQGQEc2arhT3UK4CjJ4O
	Als/PHkRtXyCxBoEAgZBULfOKvTAAh//spPZ+VHYBV1/3nWdloUisY/OLwwrX2q6XqCziC8sTkA
	p98OgMKmZEZ3RYq1IJQ5EX3CWhGHuHNf4g5xrTsxnAV6jOuFhJWxQB3/vI08HmLQfclJwZtgA8g
	8PspkxKd82Gu94zCPoyS5xFLYrPnsTMXQ2l5fbQ0iHhGwRyOyQIB1OrXSyf7k38tTQ/kvDf8wdO
	daht43HkJs=
X-Gm-Gg: AZFdTZeBPSfwEQT+PpUrTPLlWvs084btBaEZEvUi+nCMTBQi7YemhE35PRPTzWcNv3I
	rRTlFRUcZb4b693Y0rMDxtyQWPHfO98/qSKuB3+gmmTFigqhLgeZ92B4kqFLXbs8wP2zH9leSN+
	UHFx1TOLlexLzPSDEq2oy3gwULlSdQOcU7lRa/H3jrfU41nqoSSQaeSSLldFDscuOFWnxpmwtQ4
	14SiKbAkWG1xdRfaZu92z+8l3Hg6/wDLop4aCZ+d3yMjKS5VrX5dkKKaAbkt9jEfxR9OTQoYeNG
	u7yalYZ8X94i9n9H7SzZCEKMzu9XuM2yjs8JCP05tP05cwfkEQg9moMxBUBboeGNQTyL0HSaLcb
	zDt71Ya2ZEH8ETJAPZvP+GJpZPKmJ8f4Dhjf2y+Deo88gTfs63LVEkU6xlkA=
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389fc90905dmr7657899eec.13.1797247981650;
        Mon, 14 Dec 2026 03:33:01 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f76ad6bbsm833856eec.10.2026.12.14.03.33.00
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:33:01 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so10035219eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247979; x=1797852779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t460XYhoT6W0mkl8ylVn/Kd3Ni8jyl7nFntau5Xfj5g=;
        b=Lpj4DWxkj/ryP01MZWc7C/2v2zcsI5zJAgONbjO3KR9pN5xgVcXUHjFC2UUIK0EKS+
         joTHI2m3LOE0Wf+FszzU3H2T0SO2HiGZ9DDNIhyDegl5VRkUkQ/W3nr7iFVDKa/Sd5gK
         p6mYZEwHJI3cwmU2kMXF34QOdILxuEs/zfbG0=
X-Received: by 2002:a05:7301:1689:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-389fc98f854mr8020215eec.38.1797247979020;
        Mon, 14 Dec 2026 03:32:59 -0800 (PST)
X-Received: by 2002:a05:7301:1689:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-389fc98f854mr8020179eec.38.1797247978203;
        Mon, 14 Dec 2026 03:32:58 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:57 -0800 (PST)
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
Subject: [PATCH net-next v7 05/13] bnxt_en: Refactor IRQs required logic
Date: Mon, 14 Dec 2026 03:31:55 -0800
Message-ID: <20261214113203.3711275-6-michael.chan@broadcom.com>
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

Refactor the logic to determine the required IRQ vectors into a new
helper.  This is for better readability before we make more changes
to bnxt_reserve_rings() in later patches in the series.  There is no
change in behavior.

Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Reviewed-by: Joe Damato <joe@dama.to>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 26 +++++++++++++----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index c3037caac6dc..e33b4cf941c7 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11923,9 +11923,22 @@ static void bnxt_clear_int_mode(struct bnxt *bp)
 	mutex_unlock(&bp->irq_tbl_lock);
 }
 
-int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
+static int bnxt_irqs_required(struct bnxt *bp)
 {
 	struct bnxt_en_dev *edev = bp->edev[BNXT_AUXDEV_RDMA];
+
+	if (BNXT_NEW_RM(bp) && !bnxt_ulp_registered(edev)) {
+		int ulp_msix = bnxt_get_avail_msix(bp, bp->ulp_num_msix_want);
+
+		if (ulp_msix > bp->ulp_num_msix_want)
+			ulp_msix = bp->ulp_num_msix_want;
+		return ulp_msix + bp->cp_nr_rings;
+	}
+	return bnxt_get_num_msix(bp);
+}
+
+int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
+{
 	bool irq_cleared = false;
 	bool irq_change = false;
 	int tcs = bp->num_tc;
@@ -11949,16 +11962,7 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 		}
 		return 0;
 	}
-
-	if (BNXT_NEW_RM(bp) && !bnxt_ulp_registered(edev)) {
-		int ulp_msix = bnxt_get_avail_msix(bp, bp->ulp_num_msix_want);
-
-		if (ulp_msix > bp->ulp_num_msix_want)
-			ulp_msix = bp->ulp_num_msix_want;
-		irqs_required = ulp_msix + bp->cp_nr_rings;
-	} else {
-		irqs_required = bnxt_get_num_msix(bp);
-	}
+	irqs_required = bnxt_irqs_required(bp);
 
 	if (irq_re_init && BNXT_NEW_RM(bp) && irqs_required != bp->total_irqs) {
 		irq_change = true;
-- 
2.51.0

