Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537838;
	b=3T45XdjKxcge3crtrqmCygVNV6MWpJj9gHf7koXWloJjfbNoN0Oql4UK27i9zBA1l1GZ
	 VJ163kXFbgpTQi9oJcJdSaVwY0sGb7RIp0/S0ApF8skH5w2C6dnI71Hppu5nSo5nnZDBo
	 2mzGbicnCWS4UOJNwPszvBQcxflj9JysFqYPpkmPOJIlwSXlMH9MtMgS9A7N6P0VW4kz8
	 Pd9dDqQ+1K94vBtOAP9kdjeXN2I1IU/Xh1z1Ou5PUzek//BSmgGrdD6UQcVuorTtnWO3P
	 ez1bBdzLtAfwvBPD0cjfc0tchYRqMHEKa3fGyqU9a742zQk7KYo+m8X6jwQd5AiiMug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537838;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=icayiRi5EPWUL9oZZKPjxrEi3Y3y+98vm/kvrV/er80=;
	b=TUAH3tS+rnBXc5JFiwQUam/s2oZ1+lUUcmf2IABgQUcafahHtfSaA+q8zDBcDM6+Zw0y
	 gpJVpY1g3rSb37FXwQKpNwiNb6CkZo1VIW5PympBsqjKlinnsvevtnpUKc0WrTyS0P0+1
	 o5SwXXgPQ2F/ioT4pylwnKc1ZLWhBVOfd4BH1c7fDZg0PWtlaHTS5EIOcqm0oG1UKkxd1
	 DtuKynHKyLEnRzdEqxZP1KRrR1LBFjaRbf7NsCivQz9T7TXbs/VtIBmdgJrEXr1lWXZwR
	 Emot94eBsg6UpOU6O5KRByvafWJiko0VOvcOxjNEY7Ik7PO2HppsbI2IgQ1m+fJjORQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BuHOneNO;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07797606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07797606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BuHOneNO
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1879094a12.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:50:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537837; x=1799142637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=icayiRi5EPWUL9oZZKPjxrEi3Y3y+98vm/kvrV/er80=;
        b=gl1R5et3FiYYKhy362Bzo2zvFiEUcCFleLY0lx7TDJqcDVBlVaiQdmEbQJjbKbGChg
         W8tvLJZnILJrLR8zeODQnte7fw6oYS4tRyaL0PoiWDYXLMdb29q1n1UCogkeodBXJUSp
         bQi0NrsIMVpVcrIt/gy9qAWBcc184fijfQAExAc01KyuR4+/+d7RTloQHG56LfLr6vEn
         xwbsROOGk/nWsmVwJpKDBdsYgs1H0X0OLzmYouwYEOcXQE4e9yK1kxbZok1oKdHk6Z++
         3T7XwsY6uY5HE6Lkx5wi0ujREFWmWpA/CGzxgt4Rxzg1k3iIsDR9FtrJq2QwSev0/xv0
         zsxA==
X-Forwarded-Encrypted: i=1; AL+hErGNOH+cUyd3C7V7M54CdtGvQUsWDumP67pceDc8dbhn4+KTMiN1Gwwa8Y6zhU5AOdvhs2xx0bE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJiHt+vNOLBTj/lfbKrO6J3wEmkWCCDNX8ZKv2kWPNVBujxolM
	FojfwVFj5L8xv86W+hb79OeVv1FbvFzib9QDOdJbYNmcHmoJqnOjcarg85YyhbCmkU8Kk6OXV0f
	3Z1ZoAmFI+aJ6otNOY6rEAPXFUtkj7Ah2JgGMotKZM+2lwEy0Tatt8vF3Rcct5olzTKzCr3WaK8
	aDvmR75R4XdxtXGVn/kWSWduNfFD9/ySWVMF8s9YexpQD4eOGJdy6zemzfkQVjDj0YE0FY6osfj
	MWcEWHYVQ8=
X-Gm-Gg: AZFdTZd89db3TdU+GPEdsFFzk9Tn/X8uEx5zS/cL5Mq5zhFLmcIQJIZHOe2hh1eBZ4E
	yS51ntDLQ82+JA1heBbQMQxg7SSxYsOBEMiYmAcT/D/U8tuBCAgschfAMx/3G7O1Auq1z6heSoB
	EBNfc6KddavA2qHAGcHcNXMgb0O6TZZ4UiPHMxSFqJreGGHbZMyW2uOJG3+HV9IaohcOffFDcqZ
	v/uuo8TbVoVbkjPSzsbrkOSMdZ5AFsKZgILRMQFUhTsdE3e2eQiypEo9ByfrtPisuhe9fZJ3nlq
	pstrlSa+b6YkmnjRmUJ74Br7IrlaGqJ/0jN9HHlSDPNNh9x8cjFuJVi9Rsia96qVWV4g52dpw58
	Zi/0eJuwbqCaGdj2RXt8UonntQUZ9qEwu4r9FJBXKEf6S7DwkE0uF1bnYPcjOTM62vLYNfZWBHY
	YG6Km700BuGWgGPwrHmju/VRrRRJt6NLPsNdckuI95ZZ6Fj/kp
X-Received: by 2002:a05:6a20:94c8:b0:42e:7dd0:12e2 with SMTP id adf61e73a8af0-430de003bd9mr19838575637.55.1798537837434;
        Tue, 29 Dec 2026 01:50:37 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 41be03b00d2f7-ce41cf7ac56sm262955a12.19.2026.12.29.01.50.37
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:50:37 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38d15a426ccso5384579eec.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798537836; x=1799142636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=icayiRi5EPWUL9oZZKPjxrEi3Y3y+98vm/kvrV/er80=;
        b=BuHOneNOuVdmi4rb9JqDCMzkUYpG5miwTfChq18qgf5v3h6sZPREYoXsQFJvfTmiXe
         wesyK7v4ng4dS8e9ZzOOYLxctZbNWfWkCJreYJzfk0q1iBwmyx4iPQ6PR6r1AUNrX7UU
         92Qz48tii+l8bpFhRTti5JMXqiWeW1snUSmfQ=
X-Forwarded-Encrypted: i=1; AL+hErFU1KmSElLUAjShyDU/xq+v1K1SJk9wP4eAqP6mMDrxPm8ltlWrgVcBljqFbnjQPvYKIFefhkk=@vger.kernel.org
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr34775767eec.15.1798537835715;
        Tue, 29 Dec 2026 01:50:35 -0800 (PST)
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr34775725eec.15.1798537835122;
        Tue, 29 Dec 2026 01:50:35 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm44806292eec.14.2026.12.29.01.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:50:34 -0800 (PST)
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
Subject: [PATCH net v5 2/4] bnxt_en: Stop DMA if a ring free times out in queue stop
Date: Tue, 29 Dec 2026 15:23:13 +0530
Message-ID: <20261229095315.2367916-3-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261229095315.2367916-1-pavan.chebbi@broadcom.com>
References: <20261229095315.2367916-1-pavan.chebbi@broadcom.com>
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
bnxt_queue_stop() unmaps the TX buffers once NAPI is disabled.

Stop DMA in that case before the memory is released, as the close path
does. Queue stop still returns 0, as the core would otherwise skip
restarting the queue. The device stays unusable until the driver is
rebound.

Fixes: 2d694c27d32e ("bnxt_en: implement netdev_queue_mgmt_ops")
Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Reviewed-by: Joe Damato <joe@dama.to>
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index f4d81e1c7c27..1dcf3c75b067 100644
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
 
@@ -17034,7 +17035,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
-	int i;
+	int i, stuck = 0;
 
 	for (i = 0; i < bp->nr_vnics; i++) {
 		vnic = &bp->vnic_info[i];
@@ -17048,8 +17049,12 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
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

