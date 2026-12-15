Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323277;
	b=4DrKw2GXAK1vPPxuPArrj6CwvJgl1e+7Hk0NV2fJ83aoO8h2WBBSSFN0B44dg+784v2O
	 SrSzelpY2OWQxlsXzhgATIvo0lIKW/MKkGwTrGfuTeVpvEdPnbmMe30VhBDjAbIQMkrVC
	 cfcInUTN5ne14JUxHldAljGSA6RX6cHxFs68emWIRMRKfVw2Un+0D0PZx+SCMlnHSmxSc
	 xZ+LYdwUwZKD+dn/w/E1ykH79rhVCsn9SqXkxfFCVo9ItqM2ozmQ/9XyGYpGznqulI7tY
	 5i3YE64NQMb1WyKMk8yOh7cNMP146xrJJiv6SZeXLHleW23U57PhITb37gfviY9+xdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323277;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=E7Z9FHKpDmM3aOG7c3fXRG/qwhzv93BRisXHVFU65Vk=;
	b=XX3DT9/Yck3/AU2bUw4m57g6YyNIVi046+Nqp8LmbZr+yzeLTKjUMcrM3nPHJU+A0Hqm
	 5vlTOv5uX+s7HWbF9Dd92KwEnx9cwnAxnDa85HeVVTvhCJVaH9rKIzU+d3iNZkGh/Xci/
	 Y0LbKQbLfb5L8xcdaVBib51H2esBfrDoQvhLXeuPpYMM0mwCS6s/Oj2AdbY8f6TSTMfsA
	 LobY4PJizvlV2YPFISVUQnsglABGWGikj4XLt5MkdXKRXcbeLQBqg72oPkDhdkIBrZfTX
	 /cYL3l2iTlWdFJIJLyu71fmrmy89lLzuDgg7RLXTjOx5om2nLQdNI9GQf2L5X055/MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="JxpZs/4T";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF38E606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF38E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JxpZs/4T
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so317058a91.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:27:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323276; x=1797928076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7Z9FHKpDmM3aOG7c3fXRG/qwhzv93BRisXHVFU65Vk=;
        b=gvnHAjIsfieCAmoZyRJvYOnTnbXN7q5oqnWN1pDUV8ZQ4rXIyY+wf6WrUspgvwcszC
         N4Wl1USz7piUA5MAQhpz72s0yg8devyOlLJJnrVR5x6JGpCA8kK+VlC75WuwZAKXAIP8
         d1Ew961bKgOLFjc5RDYPpn9ukgOPR+j1WRoGaU4Vh6hVDaJjKkbLr06u0ZT7mol7Cn2N
         Ki67BbXlfdr3uCMJaUA9+IssSnu7AVzJctBjMCR119IU7rVjxN42B0jF+uIUQbOqF1ZO
         kNAEeCBJ3HMeFAJwYdpyHwJpL93J8rit6F+a4+HDyoWlyhHoNATvCGOUD9ir0vNGjzsT
         wO7A==
X-Forwarded-Encrypted: i=1; AL+hErFYxym7aPJ2/Du+8ez4kVpglMHcpV/9aYbfuH2FjVB/wuOSSfGpxbYFTYun7SYKrNuecHjNTPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc+9UUcnfhbEmM6PVoV/+bkjCTJi1Ruz0AW75W8L6klx1YlyrQ
	DADEDJo2O8o/CcMR0H2ZHjbQVTVn2GCK4a5gntz38Cj4w4pExFBgTNFIloWRqiyfRM6/IrvBVPU
	En7wjSFRwmrqDGKz4rW7zn2SQoPFXZYPuyWIJiPaVCtjdTAZo2Lyp/V5l3PZuJFthU5S9ol0USO
	5XF/YUlC1i7FlLSsXnFGQsUum1q01J4QclUExzT6bN+wBGYIxeBqq2UFHnekJGneBo0+hSxb0/v
	JD7NPL4i0s=
X-Gm-Gg: AZFdTZdzlKqcOfb16NkrWTUbUjLXLAM40QUe5AQlW8+gCcd6HlEadfBbdDb6/1hd9Rg
	ysCndWLxTyU2jMkh9uVw9d6zmVtIQdXXKBpjInDuiI41M2AwiAvkRTf87OVc3/I0ZFO9HlPQSw9
	l/9pgt4p5YZg8R4SMTSzhiLM+zjYx0oN0LnyIa+Yrq1oY9t0plfGkrhWtMVD7zbd0PkM6s6d7WQ
	4FGT4PNYvGPwh1BZNR2Gg7RQCYRG3KxYWIObdZXwDNLWgcfPiwdjGahOGTMbcE+Mp5drxZfFMwh
	/tb+pUyqQB5VA/EWgpEJYm1cFlyTebZ8xRlZ1pWpWx+pJjie0cPjpcn2oIFSWFU4zftRh7n9odi
	OVbGEqUAfuYs+r6V2isiCmwwKT4uf3BUcgoEj3A8aCvej5UFGZowQc3eGDT3IGvqdDn2SWBaHOR
	gbeZsUAGxpn15OwvBkQ3o8SHTqYzvRDtLrInqYfHCgm6TRpg==
X-Received: by 2002:a17:90b:2e50:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b93134e0c2mr1439576a91.51.1797323276047;
        Tue, 15 Dec 2026 00:27:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934a18e4esm517018a91.2.2026.12.15.00.27.55
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:27:56 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so630626a91.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797323274; x=1797928074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7Z9FHKpDmM3aOG7c3fXRG/qwhzv93BRisXHVFU65Vk=;
        b=JxpZs/4TA5u3C78hOtLAzaJiTYKLIQKeS92xH5FW3jXgIENVLPiVyiEv4MQjUWFAaD
         yT0P3XoSS8WtDi9FSqIl0VW09CEySgQdj3g3oOQ0xUAqqiWs1jReFtE/h7qKbI3WH5g+
         6hpmqZH2IzonRxG4sfM4+J89+hiIWk4HdAeTk=
X-Forwarded-Encrypted: i=1; AL+hErEkT55Q2zEmA67B4aimJ4Cw/Kmt6cLBaYvHDRldBuGd3BOedlg+/RobIpuTFdogpRcfooQ4q/M=@vger.kernel.org
X-Received: by 2002:a17:90b:44:b0:3b8:b7c8:a863 with SMTP id 98e67ed59e1d1-3b93135911fmr1428296a91.53.1797323274356;
        Tue, 15 Dec 2026 00:27:54 -0800 (PST)
X-Received: by 2002:a17:90b:44:b0:3b8:b7c8:a863 with SMTP id 98e67ed59e1d1-3b93135911fmr1428266a91.53.1797323273796;
        Tue, 15 Dec 2026 00:27:53 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm1249430b3a.6.2026.12.15.00.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:27:53 -0800 (PST)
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
Subject: [PATCH net v2 1/2] bnxt_en: Unwind queue start instead of closing the device
Date: Tue, 15 Dec 2026 14:00:38 +0530
Message-ID: <20261215083039.1804054-2-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261215083039.1804054-1-pavan.chebbi@broadcom.com>
References: <20261215083039.1804054-1-pavan.chebbi@broadcom.com>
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

If a VNIC update fails at the end of bnxt_queue_start(), the function
returns with the new RX ring allocated, NAPI enabled and the doorbell
armed. The core then calls ndo_queue_start() again with the old queue
memory, without a ndo_queue_stop() in between. The ring is allocated a
second time, and napi_enable_locked() hits its BUG_ON() because NAPI is
already enabled.

An earlier HWRM failure calls netif_close(), which needs RTNL.
netdev_rx_queue_reconfig() holds only the netdev instance lock, so a
caller that binds a memory provider, such as devmem bind or io_uring
zcrx, hits the RTNL assertion in __dev_close_many().

Release the queue with bnxt_queue_stop() on any failure and return the
error, so that the core restarts the saved queue. If the saved queue
itself fails to start there is nothing left to restart. Keep the ring
memory with the driver, clear the core's copy so that it is freed once,
and schedule a reset. The reset closes and reopens the whole device.
Until it runs, RX stays clamped on every VNIC that steers to the queue,
and with shared rings its TX queue stays stopped.

Post the buffers of the saved queue again before restarting it. It was
stopped with its ring partly consumed, while the new hardware ring
starts at index 0, so the first completion would not match the
expected index.

Enable direct page pool recycling only after the last VNIC update has
succeeded, so that releasing a failed new queue does not disable
recycling on a pool whose NAPI is running.

Fixes: 5ac066b7b062 ("bnxt_en: Fix queue start to update vnic RSS table")
Fixes: 5dacc94c6fe6 ("bnxt_en: Update MRU and RSS table of RSS contexts on queue reset")
Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Fixes: 325eb217e41f ("bnxt_en: bring back rtnl_lock() in the bnxt_open() path")
Fixes: b6197b386677 ("Reapply "bnxt_en: bring back rtnl_lock() in the bnxt_open() path"")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 58 ++++++++++++++++++++---
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |  2 +
 2 files changed, 54 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index a69c8eb94063..dbab1cae72bc 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -16556,6 +16556,7 @@ static int bnxt_queue_mem_alloc(struct net_device *dev,
 	clone->rx_sw_agg_prod = 0;
 	clone->rx_next_cons = 0;
 	clone->need_head_pool = false;
+	clone->saved_queue = false;
 	clone->rx_page_size = qcfg->rx_page_size;
 	clone->rx_agg_bmap = NULL;
 	clone->rx_tpa = NULL;
@@ -16637,6 +16638,12 @@ static void bnxt_queue_mem_free(struct net_device *dev, void *qmem)
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_ring_struct *ring;
 
+	/* A failed restart hands back a zeroed copy. The driver keeps that
+	 * ring memory and the reset frees it.
+	 */
+	if (!rxr->page_pool)
+		return;
+
 	bnxt_free_one_rx_ring_skbs(bp, rxr);
 	bnxt_free_one_tpa_info(bp, rxr);
 
@@ -16714,6 +16721,8 @@ static void bnxt_copy_rx_ring(struct bnxt *bp,
 	dst->rx_agg_bmap = src->rx_agg_bmap;
 }
 
+static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx);
+
 static int bnxt_queue_start(struct net_device *dev,
 			    struct netdev_queue_config *qcfg,
 			    void *qmem, int idx)
@@ -16723,6 +16732,7 @@ static int bnxt_queue_start(struct net_device *dev,
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
+	bool saved;
 	int i, rc;
 	u16 mru;
 
@@ -16745,6 +16755,21 @@ static int bnxt_queue_start(struct net_device *dev,
 	bnapi = rxr->bnapi;
 	cpr = &bnapi->cp_ring;
 
+	/* The saved queue was stopped with its ring partly consumed, but the
+	 * new hardware ring starts at index 0. Post its buffers again from
+	 * index 0, as bnxt_rx_ring_reset() does.
+	 */
+	if (clone->saved_queue) {
+		bnxt_free_one_rx_ring_skbs(bp, rxr);
+		rxr->rx_prod = 0;
+		rxr->rx_agg_prod = 0;
+		rxr->rx_sw_agg_prod = 0;
+		rxr->rx_next_cons = 0;
+		rc = bnxt_alloc_one_rx_ring(bp, idx);
+		if (rc)
+			goto err_reset;
+	}
+
 	/* All rings have been reserved and previously allocated.
 	 * Reallocating with the same parameters should never fail.
 	 */
@@ -16777,7 +16802,6 @@ static int bnxt_queue_start(struct net_device *dev,
 			goto err_reset;
 	}
 
-	bnxt_enable_rx_page_pool(rxr);
 	napi_enable_locked(&bnapi->napi);
 	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
 
@@ -16787,21 +16811,42 @@ static int bnxt_queue_start(struct net_device *dev,
 
 		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, idx);
 		if (rc)
-			return rc;
+			goto err_release;
+	}
+	rc = bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
+	if (!rc) {
+		bnxt_enable_rx_page_pool(rxr);
+		return 0;
 	}
-	return bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
+	goto err_release;
 
 err_reset:
-	netdev_err(bp->dev, "Unexpected HWRM error during queue start rc: %d\n",
-		   rc);
 	napi_enable_locked(&bnapi->napi);
 	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
-	netif_close(dev);
+err_release:
+	saved = clone->saved_queue;
+	bnxt_queue_stop(dev, qmem, idx);
+	if (!saved) {
+		netdev_err(bp->dev, "queue %d: start failed rc: %d, released the new queue\n",
+			   idx, rc);
+		return rc;
+	}
+	/* The core has no queue left to restart. The ring memory stays with
+	 * the driver, so clear the core's copy to have the reset free it
+	 * once. Enable NAPI again, as the reset disables it.
+	 */
+	memset(clone, 0, sizeof(*clone));
+	napi_enable_locked(&bnapi->napi);
+	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
+	netdev_err(bp->dev, "queue %d: start failed rc: %d, scheduling reset\n",
+		   idx, rc);
+	bnxt_queue_sp_work(bp, BNXT_RESET_TASK_SP_EVENT);
 	return rc;
 }
 
 static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 {
+	struct bnxt_rx_ring_info *clone = qmem;
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_rx_ring_info *rxr;
 	struct bnxt_cp_ring_info *cpr;
@@ -16844,6 +16889,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 
 	memcpy(qmem, rxr, sizeof(*rxr));
 	bnxt_init_rx_ring_struct(bp, qmem);
+	clone->saved_queue = true;
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index 50c024dd3c6c..dfd7114922f7 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -1124,6 +1124,8 @@ struct bnxt_rx_ring_info {
 	u16			rx_agg_bmap_size;
 	u32			rx_page_size;
 	bool                    need_head_pool;
+	/* Only meaningful in the queue API copy of this struct. */
+	bool			saved_queue;
 
 	dma_addr_t		rx_desc_mapping[MAX_RX_PAGES];
 	dma_addr_t		rx_agg_desc_mapping[MAX_RX_AGG_PAGES];
-- 
2.52.0

