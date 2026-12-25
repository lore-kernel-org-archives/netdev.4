Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177453;
	b=hC5RyYvbRLHG2tuQAbl1iTjtwqhT2a1Fzw0k+ryziFZnV+DSrdOKCjcz5u47eGJ8hhmV
	 gVgdJpq7hceV4OcMLmXapi4h/2lVHyeDLhS6GQXtzncHf14y6lIiSuvnkhw4hxHMfsRZR
	 KitQ3FZ7Qf51RB5e2VstqoLIDbHQgd/eHYI04pHQIbFOqL8BnFGfRlu/hTFEeQT/a3ZCS
	 3AWvfXL71YYhmYnTvZx2+TktFHncf+nJliZnwOoq4jhm54913vQTXTLd6bVShOuC7goi1
	 LFUphWLydVHigBm+iK/heu98cQJrP5cZdEkPjyao8mM1UONJ5rY2NCCpGpqIMg30DWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177453;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=xIimbv2yUgO7nqVxolMBOqwPzPZGw/Ng3F+3dPS1aNc=;
	b=nFysn66v4oGWBEyY8voTOCM3UWvTZE07p8MVRzGUPtkIOE8Gl21f03i51cxlHkNTUurk
	 BfNEvc0qdjnU+rXyKaVoBgylp3KrR0UknzUu7zcOz+fLN7cAntVTvNBYwKlSyaKpMV/ts
	 9N3Z7bd1K2GO55VQNID/QtLSWD5qHGMpywabpld/48gbsj/PPtmLzr4OIsE3SGcfOz4Oc
	 PAdqXNLjJP3qILsZAd6YoqrqRxvn/KJt17a5WVQcJnveFBRsP5j6FKr4LFo3BvLycoPZU
	 oc9VRC+1CNSQ9Ro7RhnX171W4LM9qBhSn6wHUvRqTKVwUklq7xDB4LsLw7FeY5bmYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y+99dMr8;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB79606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y+99dMr8
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cc751eddf25so2418289a12.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:44:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798177452; x=1798782252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIimbv2yUgO7nqVxolMBOqwPzPZGw/Ng3F+3dPS1aNc=;
        b=k2wHo7ZoPy5zwk/RxeOjn9FHnKeMLMwRUWXuybFUbigWIWS2LLswUk619O4nAehzb2
         2Y88NqmwvhevBWJJtnL+J2ixu9w9UNgiClqI5uhEUX7pGkRNv1buHNoE3Jc32OlsRBKU
         iUMmjcd/io2JrOwlQZPNoq4Qb0j9pVNIKL4mOKODkxrWbOh5KYy24qkfR68V2Qf65n7D
         9cQKyEah1bQe1FQf+Urhd7IejO0JygFx+YutZUHLIAYozPCW9HnTt0fB9hYGPBfCYArQ
         XGQhbai1DhBWF+/KTpOMEjydyO0epNWZfDCT8OGK2GIzhKTeY8dXk5d9OOoYXcWZK+yI
         Asqg==
X-Forwarded-Encrypted: i=1; AL+hErE822zSv4xNOEqTkZyuyZfCDWXjlQZz8zme750a4Fwqr1Az2vgpPmnZxtYJq4VP6QThlZNnIFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjTuUOB6ccDNv61anlUTQhNT9hz0Zq0TwXVfL6erRkueztWu0v
	+gOc8qzhL37cUFjOAOxsmxlA27965EviEqyElypOxEAuCjHOJDESGe6PaPkn1EPHMG9abz/1GPJ
	tEI7PACrvudXJ6y4QOVCNx0oYvVmCLFtxmY071lwGiudmItrF3gYW4gxZGobFhNE68uJ0cx1o0y
	9uVnzkgzVIUHDPtCerjuCVZxz8MkjUPHxcmbC1+EavrzbI3mnaGUKa9oU54aVTBpkf7ljOi8KPY
	jd84F5HFX0=
X-Gm-Gg: AZFdTZcl7wY/Rdu/AUpyoo8AlGCkUpMp5M/tlp3NBOi4Y5qDFfoWAV64BJ2gvuVAeOx
	ZdEg3vEy+4MxVV47krobpLqRUIZIJoN/dZCNMtQS6jTC3/DXfSzpe5JvexFPFOdNPAfe+UTVN5R
	8C6Cn5cjXSsuGllPreeSrClqEPd/hzNzROONHJiyJ8n/pKsdRf3lU8DUIfOVAOzu+hZkrUnriw+
	C9vsL1/70Fhshk+OcEEOVMFAsAKhqFsuNd91PMedRqVrCjQlfS5StbJssN/IENyJmEy+86EMPHv
	eunQLiYqLPwF7n1V1fWe83FeYVh97O19ZcgfobvAzgNVVhiHCx376GGy2I2Jd7gqQu4mMCbc7KC
	Stm7uHB5/CSLtHgffhQpBEkJR82NXMCqkG+QP5VxXXcw2GC9UC1ztBe/CweOanMCY2p4ha5aVQl
	cpmf+4TAGSqbnbbWSfT+7tzDm25bDeKRedD7dy2HM+1UA=
X-Received: by 2002:a17:90a:ec84:b0:3bc:348:4c98 with SMTP id 98e67ed59e1d1-3bc03484e52mr4756348a91.55.1798177451907;
        Thu, 24 Dec 2026 21:44:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b511b522sm11829857a91.6.2026.12.24.21.44.11
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 21:44:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso4379491eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798177450; x=1798782250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xIimbv2yUgO7nqVxolMBOqwPzPZGw/Ng3F+3dPS1aNc=;
        b=Y+99dMr8jnDgy8j9qAA1XLEtZOaFrmT40yNx543MezkKL2x3M85xauNOk73tP0xlLf
         3e7KqjUpdw0RD/tggxXIPSlAMvmHNADhLS9/dEXHUyouaNMetGPkLCXos6k+jwBvOrRT
         sArKyWqQc1S0EMMGx3v/43YAcOx5b7wkgVKqo=
X-Forwarded-Encrypted: i=1; AL+hErEqrCyJq52rPaNSCdzmCovGZIZP31ty+Iwd62l7udU3xnp40kyNVTkX2TJPx69NCV39G9BPWzo=@vger.kernel.org
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr14437069eec.19.1798177450080;
        Thu, 24 Dec 2026 21:44:10 -0800 (PST)
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr14437042eec.19.1798177449441;
        Thu, 24 Dec 2026 21:44:09 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm55916335eec.21.2026.12.24.21.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:44:09 -0800 (PST)
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
To: michael.chan@broadcom.com,
	kuba@kernel.org
Cc: andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Joe Damato <joe@dama.to>
Subject: [PATCH net v4 1/4] bnxt_en: Stop DMA if a ring free times out in queue stop
Date: Fri, 25 Dec 2026 11:16:44 +0530
Message-ID: <20261225054647.2304552-2-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261225054647.2304552-1-pavan.chebbi@broadcom.com>
References: <20261225054647.2304552-1-pavan.chebbi@broadcom.com>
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
Reviewed-by: Joe Damato <joe@dama.to>
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index eea7a0f892b1..e0a6fc5cf5e0 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -12002,7 +12002,8 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 		if (!bp->tph_mode)
 			continue;
 
-		bnxt_hwrm_tx_ring_free(bp, txr, true);
+		if (bnxt_hwrm_tx_ring_free(bp, txr, true) == -EBUSY)
+			bnxt_stop_dma(bp);
 	}
 }
 
@@ -16982,7 +16983,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
-	int i;
+	int i, stuck = 0;
 
 	for (i = 0; i < bp->nr_vnics; i++) {
 		vnic = &bp->vnic_info[i];
@@ -16996,8 +16997,12 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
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

