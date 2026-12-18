Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567459;
	b=nQlw2Vl+fpOwrz9PqUYb2v5Zt4cmfqv71wpg4Ax6Qm+JfvFxH5r0C+LzPnwB7Z49iDMb
	 rQxWyOL9jW7pHR2G0aDR+38jGAMmDzKpUks4vk3XiqQsnXEB2Y+r/6gl+7xBjjWSw5HZR
	 tagKRVN97r9r2CStLKnPRu+/P7HtXnILqUBcfjZlleXG502u/Sg2e+fP5pRtFGhqWM4gr
	 BY2jAcBNErKhGdMXzWpKchI1JmVERwD8va8OkVwbWhbskRZ5jlj4KMhESufmIlOnQV4gJ
	 fZjLTieejnVmaH6haij6ZjFQQGA9+j9gnblPRSi9EljMNgpvfahjqjznxAsIPktH3yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567459;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KiROikHEvfRP+Y8JFMxFOKR1rfeU8sgiCQEHGitr+7Y=;
	b=Fc5v9rW2NCQaGx6WVzMvHbOHuXvUMwroyZ2xw2LkDg1gvnFXsWHd0wa1EWXOx/ZQirb7
	 ymxydA8bI7bwpjSh28Sot7ESenQa+j3kHheqhU4XP61Iddw1Cr/VO32jKdu7XblFRcgce
	 WB8Thawm7Nk3/WK9tUGjWr2uDqv3xoitczsSSGSgKUcZI7fDnblDokTIA3ok9nUOBcVrM
	 4sCmoI5mwFFH+2hwNrYCg8AsvS0qB4KCFgffZzMQBHvtd3AqQeg3iBH8xvBxpsFdb+dzv
	 Fc/TboJzDXKNOLCg6sbq+9a0lG1IBnk+vEUqy4/QzeFFJVbJi5F5Yv/X+iKyq85P9BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S3X9Gg3e;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4882A606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4882A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S3X9Gg3e
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f4f5bf835dso11755325ad.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567459; x=1798172259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KiROikHEvfRP+Y8JFMxFOKR1rfeU8sgiCQEHGitr+7Y=;
        b=R/d0IfzOGh5yZ+JFaGsLbEP3RQqgQbTxe2sVPJagpoep4jYMbVdyJVD8q/VGIX4D+I
         JMa5TfGbOizpkPDlQ5NmKV+eqCp/xrcFQ2Xy+ALUrQlC+seN7XI+WWdhQoH+DH7e/Uda
         lR+gq00ulL7NDmh52mVznsNuG4Ng/oVXH1+cjtMnx0clfVxCs+E7XCFKTsR1puxws21b
         AaihXA+qGna2TTY31URv9JgHSQkQ93Tcj0aYhY/6pSYkb55u/4WOcpv0ssPRH8zpSFpA
         E51/7NvOjHkHkSbPA5i8O4E4Ol2TyMmi2HdDKlkncMjcoxqdCR6HGqQuDvfza6P35O+K
         5GXw==
X-Gm-Message-State: AB4q+uG8ZcGho3K9buCXysEy71XCmEooRr0+bChoGlzlona49I+H1wME
	WUrxALfOQ0If3So5NCj59C61aveyJWKWpxu/hURYkCVvEMi11y7W1OWSfYteoFCxBOBN+2unn2m
	T/8N+B4ZDsk9sgHIlsKjKVVg2nHhm2Hes5ZPfqdxwJFkUKWwA0CoY6BfTECIf80ADyOu7GC1JVF
	Pmc67XwFS/MsnTFuOTfwpM+rAbH6QOIXIe7S5RAi1O4SJjtI/nMXV+8ZwZRnSXpkXjPCQB0lsac
	NzBP7ehS/o=
X-Gm-Gg: AZFdTZf18qtbEdTmVGIpx/RWLYHLgMRKN6/jIpODWWYsLVnojuLxD3eupMH2Qc/lb4Q
	k+/BQctfTGLByhWGgHU0fcLDeK8wtabkAIlcLHizElz4TPqiqlyg8HOpbPPRKgyS/83pc+9YSb2
	USMn+bjhavZFrSJXyJ80GLvxW2c6W/SbgRe0iN3jYJlGx+L1OvLzX3QtGy+L+4CME9uSE8GRdYp
	51oGyXNWy2bGfvmLi0HaXsD1Wb42TNY4YQf4RdY9+zPLJ4fPuG8ILvjeFgGXTnABR15hJO2vFkI
	NuakQJ1YrI5bKzjJfREuYwnUyNQwx8ytQz7WzkVg6xlY7Cgd5wx1DQRgmoSfwUnT8oJkFaR7Z36
	1UhDcuWCnr7Gaz2DhJQVNqJP53c7Aq66kyB7U0YAn0HpFne7ULR+/95TitCvpQbAkEKEGfrqji6
	kH5TvYj+JYsUOiOsWEzdVMtl6FY72CEKL+oipdAyXEKz6Ofg==
X-Received: by 2002:a17:903:3d0c:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f56b65cb76mr7761085ad.32.1797567458473;
        Thu, 17 Dec 2026 20:17:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f52fd51251sm2851275ad.12.2026.12.17.20.17.38
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso1983014eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567456; x=1798172256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KiROikHEvfRP+Y8JFMxFOKR1rfeU8sgiCQEHGitr+7Y=;
        b=S3X9Gg3e6QwMZ5ZwFQQwayWbQNGtnwmU11z9Kl9rwdJcdUeL3jVSti2q748rY3flG2
         gVBgjvj/FiW1L8A5xRiiiEKDG+Qs0LTJgSDLq45vppo76pv3CT/1cpTpeEJS6yeU2OES
         JBpptQk1XAOY3jouKvSay5+YKenmKWTfi2oqI=
X-Received: by 2002:a05:7300:fd07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a84d759b9mr1044227eec.14.1797567456416;
        Thu, 17 Dec 2026 20:17:36 -0800 (PST)
X-Received: by 2002:a05:7300:fd07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a84d759b9mr1044195eec.14.1797567455583;
        Thu, 17 Dec 2026 20:17:35 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:34 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 06/13] bnxt_en: Don't move the ULP MSI-X base when irq_re_init is false
Date: Thu, 17 Dec 2026 20:16:38 -0800
Message-ID: <20261218041645.3889945-7-michael.chan@broadcom.com>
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

