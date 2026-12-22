Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927402;
	b=iMTNpSVEmOQooYXx43oe0CXzFq8Cd1hdukxyYWud0Nakegy7BN8sHy/KHHWx/d34Fe5P
	 4GQBTUDSaYsAkXuZTCZSKvSi7NoQrLf2lp/u+dvai0OGH71ey092DC7HM0NVzDRvDuSHF
	 zrVEvaxnnkM/PM4E9LiXNu+9UujBQVneYbLEITA2SyXrH+SWzM5b7lG+p6+M7vDqcxh1T
	 4Iw7DQDomtaCGkNyxmSs6raY2Lrut5+pny0dHThwWqfTKaylpWQbvc8r13xp/lYzz2uGK
	 Bdh89luuBmXDRN8UDrklOitfrsnisS3wkeCk7PoHXXDjGRg44/QhiVtElfmUK2YPcnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927402;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/dOiRZPiYOqv8hC398s85OAHMIE/uqunEMV+SR+0gFE=;
	b=BnaZKultpSz6XNPToflcjtDiv6Dei2nJy0IJve+JN7eyt64SSGSl4u3Bfe/ay+NTqRrW
	 sOyzdlAVs+4FnG3IP2l00L7llDRav23lAabJWJERTw1cF7hI8l2BxZ12dYWe9l3mV+1Ma
	 Led0sKhY0/nZWlyIyegVPN/po2iRFPvWzAf2XpAs5LxhCwfFJZCs3nN81Pi44Y9d6NJqW
	 h61636ukd7nI7Dkr/2VrLqkUqZ1kRWvd7C7ui58fzKWbxCx03cOq96bDWpro1nOR0Fi5j
	 /X6KbdJVtwOomWC4ni4t28hnfNkWYLqVZZyWT/6zsOGUR71moLJU8n0seZ5uXJteEZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y5I9dNAo;
	arc=none smtp.remote-ip=74.125.224.98
Received: from mail-yx1-f98.google.com (mail-yx1-f98.google.com [74.125.224.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F68606A688
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F68606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y5I9dNAo
Received: by mail-yx1-f98.google.com with SMTP id 956f58d0204a3-681fe3918beso564970d50.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:16:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927400; x=1798532200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dOiRZPiYOqv8hC398s85OAHMIE/uqunEMV+SR+0gFE=;
        b=G9eY4rYAb/OHWxCLLTPhj6AVSlp8sRGsDc0zkqVnF4e61mpkIloOWMe9AhL7A+wyPy
         Io2m+BmRWczmz50E0WjUMQBl1DUUowfFGu5XDz0dP+YOy/sPhO9An9PZ/zgKj00Rkd2Z
         GMx2NP8loMO2MilDMLwxpsL256E8Ck1S21yyPS8eTtHs+c+3LI2RvigdbkVGL/Ljuebk
         +iFnGXTd09q+p3Zr5PZqteRKPDEYceDDXmHx4JzpisKvNbHu/C6HxUE43FfJCsOSCKBF
         1Qs37ay2Z84Z4aPXE+yz2GeMIAvCwPpAWWXc9zwjcD8ckGm64KAuLZQGl7aFDVIafc4M
         MxCg==
X-Forwarded-Encrypted: i=1; AL+hErFdHR2RiCmqkXlyAVoFwmawHRWL6kOBmmTLUMT/dTw733JBT8j5Z385HoZ/AVutfSkiUtGzza8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoKbJ+/Xtqr2Aeh1+jIeTlpDQrtCrSQfPPJOa9YuG0q+AgRhtJ
	vxC3UWTzLABSq6xjyb0QkAAHCpVJZgxsg9dJGnMwqNt3bMHFCVX3Vo+QVyLy0nP+JTZTfsr/bsq
	ZbEgaCNXBIcS4mVWUoDgHlKWbxIbyitgtK4lIKJRw7IfLa0GkgI5uGex1ZKA4zefHJcnTjWw2dj
	UPKTUWuQ+oMGLrYJvoPE6JLgxwTPF4pKeCKeCgmZGj0Pt2yceXLyml2Co5zPdoKjdmxpcVPq0v6
	llzvDY4wCCU7Q==
X-Gm-Gg: AZFdTZdlHTCZOX3wTQZ/mCkA8Y+9HfwBR0auWIqkqE0nGwm1Ndl4fLD//xTbU/lsX2F
	JyWy5sILEFvCJEBteygVOjLZO5PM4vMEvS31/5/surJHWwFD4OVkk876P7biaqRcp9sy89pIO+Q
	yIcIx0BTG7nFF2cT2B3xxgBWG67ff4wPB+si8xcpqKmHUI/Cee4Xh+hfeX1jFYYcT/Mw+W3YaqC
	ehSBNWujlHMw6g283gIAhn4bh1lV00ZW48JbpBSpGJngvzhEMiAuOKbuuPGpLlI9RKW6QYy2gmy
	OfFlesayQRZCjWF8z9QZUOxdrpaLj0hmZw6PI8DFTBjU4TSBlc3DU2y4Z7DjMDqLW4WJgXL8XgW
	A9oz/Qr+xWYzewpWZQt4EpWaKFWFnXx+2y0jJoRFx9YDlGunO0IhldHIIup11URg12Zpu38Sjxh
	c/zpvfjKzyOwh5MnVqnvANJsg4LJ9qYqxOkyeR1PoJxTXbu/v2
X-Received: by 2002:a05:690e:128d:b0:67d:994d:391a with SMTP id 956f58d0204a3-6820ebb78dfmr458056d50.95.1797927399344;
        Tue, 22 Dec 2026 00:16:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681d9411840sm327358d50.8.2026.12.22.00.16.38
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:16:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aac41160eso1279358eec.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797927398; x=1798532198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/dOiRZPiYOqv8hC398s85OAHMIE/uqunEMV+SR+0gFE=;
        b=Y5I9dNAo1DirWBwc+xcqLN2XQH00EiuoxWlnyGItAOw/FCJlDVtR28ATMOzaAzhvNa
         XjMxoYFGvHyHiP0BNEbzTxfchGcZTGXpG1Gs5TeDkbB/Hon7Xo4aFn9CWWQR3KlZg5hl
         lJdh95UDvrB2i1D/6Uet9y3rC0lnUwjW+ML2k=
X-Forwarded-Encrypted: i=1; AL+hErEtBtiprx1ASVVhe2KZXYARsMkpTThgmXOr+q60TDvCo49psPrggdiIh0Efqa/7b8F6d3bhCbs=@vger.kernel.org
X-Received: by 2002:a05:7300:dc05:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38b182066a6mr2092220eec.5.1797927397549;
        Tue, 22 Dec 2026 00:16:37 -0800 (PST)
X-Received: by 2002:a05:7300:dc05:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38b182066a6mr2092184eec.5.1797927396951;
        Tue, 22 Dec 2026 00:16:36 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm30022379eec.23.2026.12.22.00.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:16:36 -0800 (PST)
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
Subject: [PATCH net v3 1/4] bnxt_en: Stop DMA if a ring free times out in queue stop
Date: Tue, 22 Dec 2026 13:49:18 +0530
Message-ID: <20261222081921.2190218-2-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
References: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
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

bnxt_queue_stop() frees the RX and AGG rings, and with TPH the TX ring,
but ignores the result. When HWRM_RING_FREE gets no response, the
helpers return -EBUSY and the firmware may still own the ring. The core
then releases the queue's ring memory and buffers, and with TPH
bnxt_tx_queue_stop() unmaps the TX buffers right away.

Stop DMA in that case before the memory is released, as
bnxt_hwrm_ring_free() does on close. Queue stop still returns 0, as the
core would otherwise skip restarting the queue. The device stays
unusable until the driver is rebound.

Fixes: 2d694c27d32e ("bnxt_en: implement netdev_queue_mgmt_ops")
Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 5e8ce7cffe86..3bc9e9f778c8 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11932,7 +11932,8 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 		if (!bp->tph_mode)
 			continue;
 
-		bnxt_hwrm_tx_ring_free(bp, txr, true);
+		if (bnxt_hwrm_tx_ring_free(bp, txr, true) == -EBUSY)
+			bnxt_stop_dma(bp);
 	}
 }
 
@@ -16830,7 +16831,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
-	int i;
+	int i, stuck = 0;
 
 	for (i = 0; i < bp->nr_vnics; i++) {
 		vnic = &bp->vnic_info[i];
@@ -16844,8 +16845,12 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	bnapi = rxr->bnapi;
 	cpr = &bnapi->cp_ring;
 	cancel_work_sync(&cpr->dim.work);
-	bnxt_hwrm_rx_ring_free(bp, rxr, false);
-	bnxt_hwrm_rx_agg_ring_free(bp, rxr, false);
+	if (bnxt_hwrm_rx_ring_free(bp, rxr, false) == -EBUSY)
+		stuck++;
+	if (bnxt_hwrm_rx_agg_ring_free(bp, rxr, false) == -EBUSY)
+		stuck++;
+	if (stuck)
+		bnxt_stop_dma(bp);
 	page_pool_disable_direct_recycling(rxr->page_pool);
 	if (bnxt_separate_head_pool(rxr))
 		page_pool_disable_direct_recycling(rxr->head_pool);
-- 
2.52.0

