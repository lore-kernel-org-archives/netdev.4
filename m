Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567468;
	b=EgZqrh+fbMzpl+Ji/bXXIFLGYqm3dPmCQAOJHiYkk4aF3y3FnMKC8czYnacpv5kPvHWs
	 EmYhvcr/d+IcNMGnJYsL6HYcYUx/n1nakc+dCjdymZJpl09Zggpa29ff40i4LFtoQopQ6
	 ByhsTTZ2CFEHgGWWshBoXi2a4sRqSwZH1HmXU/4X14ZqU/+xorktb1DdgJgQVEOuJ4VRY
	 xFwMgTnyYt22QqwbLY1GxUnsFbMuHRqT+5Owg0lDAzk4pv3wbZh/2+WBZPFBcXe1o1Sz5
	 Iq6N/mrcEX33O4I8ggSLpgCyauATUfZ9i4SI/r5Zcns2AldTxNC+B04MgB4Cm0DsqeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567468;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=t460XYhoT6W0mkl8ylVn/Kd3Ni8jyl7nFntau5Xfj5g=;
	b=HSgRMKV7MgofmIX34aO92abeN+cfz9mfZqg8jV2BJ5x8IVTt1bTDK6Yh2d4jTTZCadN6
	 PvGqgLa1t7xDEx2h+Lbqus0gEgGCgw1OZGFru2kntdbB9kk5wX7shppSgTbXtXJhibY2j
	 BcXoxbZFdfaiB+On8dvNwfN9v9cuZ+s5NTVAw74MDc+xUidU3x3l/XoBFbs4DEJ8HbzYW
	 oyZW5G22pF9Zpvxtcg2An4m3qdpUOZAle9Bub8n9v7M0q260HMnRcuI3LG/1coN2f0lJf
	 XR/lXXy5P7+Koh7vMYpgemsl5WcnRG+WF55vTf9W0Rvl1taMBgtcy+Tq6dMesMJ3CLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YsiTHoYX;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1739F606A32C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1739F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YsiTHoYX
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so561831a12.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567467; x=1798172267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t460XYhoT6W0mkl8ylVn/Kd3Ni8jyl7nFntau5Xfj5g=;
        b=l9eYaPCIgG0P8KKiwt0B1YzkoJoD2QUisLZpmrv784r/+1+15Mh8VXz0BIajRFGjRt
         1agM+9/ssk+yorEe6HO96M8PZ0dU1t3rTKO1a4IDxf91mhtTNlPnOHY3znJKiw6mx37+
         MqV7yhvQO4U/ATOKBIG7Tq0GX70WWvGNF56M6pR5dN86KoM82EQacm21bCwOTLnAiGS9
         1DorsawJEkwMFy/0u1DI/mxWUPQvde2Q+3FE6lGuY2Kaez0psO0GIvu8DEPNuf4O8rER
         n9bpFJULM52iE0dQTVACpRtM9TFbffay/5/GClt33oUVlUTIqinpFdPXHp87ruGAS7ss
         mJ5Q==
X-Gm-Message-State: AB4q+uFqcmKPLlQnmEG/spaRb9WL/zTKEsYRZCIM1ymih6Q/OwFZT7sn
	G/UPvcPLoAlF6+lgvE6KoDWebLJpQjDe9vTe433DpKPZ+OnKr7Ro6phhq7XnKN0S+T/Jy2UcWRb
	4L211X5n9VgR4Fy/PSeYfeVIMIBtgeMBpksfC/lUyme/Opioqbk7QoZiabMjyn5oJZFz1PSNM1O
	dp2YL1M5MxmNy3irTmJj6v5P8SzC24bWkbsh4wXtQ5QUnH+IMdvWlrB7XEbp86NuQKj7+UGt1pJ
	XR9+IjHwng=
X-Gm-Gg: AZFdTZfcf7TKkt4hQP77FQU7DP1gcTKtkVI/Pki9Oqk/B5/3vJ3T63kaok4KLQGL8zj
	6d8EN+4D6ZBzC03QAXZ9z3KyBB0phmOhMEDuwFuQlNw+41q8s1CiCCUki9kVw5R31SR7g2EF31D
	EjQtM+BmLNfRBzm9fONF7/7QK9bTir27o+ri3ZyBGJnLwFI6Q6qVSqUtW2/UwNq6BCY/RBZFpJO
	fcJ3TLYn/Cn6KW7LfA0v7+REJT/Qs9U5FZ6q3QZ7PQCkApaN0JAcnkcmDTrJ/qQwG+SjC+TxG9Q
	BchJGuU/8rFs74omE0gwRSzW7KIx8SU3AP50q51kL39+to41hbxXzQN3IOupFTg5UoLN3mNwf9B
	kwHG2lgnJgx5QQoO5Fr68QpdExQF4GD+9m7mAICudzV7DXc0nc0nnkIZ5gUlf0Ks3el6sxb2SJd
	aNfXD6HYHm+d/DqGq2WE55CvPRRijRue6z78iCF02qTfPk1g==
X-Received: by 2002:a17:90b:3848:b0:3b9:56bd:a63c with SMTP id 98e67ed59e1d1-3b96ffd54c1mr3202777a91.42.1797567456888;
        Thu, 17 Dec 2026 20:17:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c623dc9sm207730a91.4.2026.12.17.20.17.36
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b608b74904so1423586c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567455; x=1798172255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t460XYhoT6W0mkl8ylVn/Kd3Ni8jyl7nFntau5Xfj5g=;
        b=YsiTHoYXehYFm/NLpSFBrxGwSChuqY18CO/mO507ISagkUqBOH7MmNVLiMpym+5itg
         Svchfo5gGDToW99pYFvr68zefUEm/fT3I5Vf/Wf+KdLkW0dleC1m13dNwsegJ7YoOrvo
         7nsngBYM4Uz4VtBzsW0/o8RlQKE/s4yqG6yIU=
X-Received: by 2002:a05:7023:e44:20b0:1b7:7fc6:403a with SMTP id a92af1059eb24-1bc08325f47mr3981972c88.14.1797567454920;
        Thu, 17 Dec 2026 20:17:34 -0800 (PST)
X-Received: by 2002:a05:7023:e44:20b0:1b7:7fc6:403a with SMTP id a92af1059eb24-1bc08325f47mr3981946c88.14.1797567454289;
        Thu, 17 Dec 2026 20:17:34 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:33 -0800 (PST)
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
Subject: [PATCH net-next v8 05/13] bnxt_en: Refactor IRQs required logic
Date: Thu, 17 Dec 2026 20:16:37 -0800
Message-ID: <20261218041645.3889945-6-michael.chan@broadcom.com>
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

