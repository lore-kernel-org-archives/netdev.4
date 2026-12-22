Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927409;
	b=4mtUU89eefj85R02prTRDNZJoteZhlrqimtISN2x5gxmLgzU3ZDl4qX9yk8qwKPiS75M
	 2Nl0xRsTH8NxKFrRoUV7/id2ZyUAFiEaiK9hK9Bfqt4VMdET0cbkvVVplc0H2x4Pb9d7d
	 253QXtjU1cnuT68MEVe/DS5RstiCj5PNSfRiNiJqRAucw1WQlR/BRdE0fTKHSeFPIMhLr
	 vwAdTUNKGUcLV3VWlowB+yKz1F6thtCB5CjgK7RoR+gKmCQd17s1EZw1sqeZzP74UTG77
	 uozgiEPl0icjF7buGEuJyV2tZcle9HGN85RCHrzHvAX7fHN3qkh2KvfSUfqnaU+KNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927409;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Va6Pj8tUUpP+CAObd6wBRZR4tCl+KO/pZKKNiQEOeVY=;
	b=urJc8Ir3XuXnyfLCRuAk0O2DIdZLc6dUdxpn2E1OejS4JbMv7bTAzfi3fNNLj+2nw+9j
	 7ahRaLOxudzBLRXGpIpJxWQOnR7absYkElkIvFCWJFWPOy844qZFUBLAVj3Hs3a4Y6ioI
	 KHygqvlVfot3RiO4DBWho/59OgIOJ8aEXpadk1W8/B3VNZN8c1BO6XOawiZM5/jmtZMUo
	 UhXu/swK4nPyzxEvk0uYettDlq7ys+yF2rGc8X9VZzxDsEMd4IEKjTTFx7jfc4JeHoYX4
	 l/6LXsur7RXaBBCQZ2erskGR84alnjhDCkDlZOWEulmhps1S+GhrUNPArsRzTdBsrqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CcUG4DZn;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA33606A688
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA33606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CcUG4DZn
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso230572a91.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:16:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927403; x=1798532203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Va6Pj8tUUpP+CAObd6wBRZR4tCl+KO/pZKKNiQEOeVY=;
        b=k7fVA5xpDIKmQRqxOnbHq7aaOsO4cQdqXcp0wLLPVr1XYqryTY3TxVINyNqxI4tuOn
         YR6AcINvo+Nez3F8LJaZD0TAzL5yug5ObnkDKUWKz/yuOdMenrUVjju0K6aOrd7CWn4U
         aWnf5mH+49rQC05OEModsHu8blSfmMOhnve8gq76iNK17dJqZ3Nd28DT0BqBmfsK/i4+
         A0CIQUafiY3YYm4ztbkhOvhbgQWp3oL5XMcJWG0pfWPSzh+Kk7m/+KU9UysP35rKqtwr
         OWCZV5QmcYf9yLwO4wFvSUKbfdUjXo70MsfPdzQmVOF5Fr7tN79yrFAiJcaMUu4loCZ0
         HKLg==
X-Forwarded-Encrypted: i=1; AL+hErHFu/IoHfxoHTs5bHTIoMjOoi+PfGQ9K+P9qX4nh8emqBA58lOt1Sp/Sn/jtHhVDIa2aSPkn/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHupm1pP3kyPqfBV0XmR97Gk8CnYI8ZCzLu7R9KObK5Xy71vxUX
	/ldgpKsHchg73vQ/NXgBJtYlqHzMGrPlBwp5HvlM4F1b5H4qoRDf2kcwinW8Ai6uQBcwzqZ3jDW
	4KiJZFKmL6UfwQvjyIgN/V4tD40ef8qqx5nBRc166/rA1BVIJ6Vkmnj5J0U+jJ+CoWp9AkfXubR
	/f4HySvwpQ7s/z16kAise8pvVtLPbWqTkGfPkWq2s5gM0TJ/gNFnKw2VoajlpEMwHkvaSzFpvoZ
	P8yk1s8R0cXZw==
X-Gm-Gg: AZFdTZeJlbz5dlWpxKtK+Z4DYpEShwS9GxtnMrH4FInqc/XtQ8I71/JHTVBpiCufZWK
	B25GnLYloMP4rW0ax45Gw++oxOQu9pcr28gYC2Sw6lzmvKWUy7Nh1EWoYoZZp0Aso2J06v3ZYsW
	8EAig4FUD/m0BJosfery0M3MfTsUWMBHRtk0CKk7JnIExOtRgTjbWbeXSn2QcbkTJvAkYcTZF84
	f1w/1XrALhqedOT6KMgd9VXGlhPgrV9mlAZnkhwemPSdttWpehIgRT4K0XNvouIwW1OGuE2Q0eh
	QEhrzAukjEgVIC9quChofoNS52S+nz9M2AMU98eyK/Cjv5gJkUKbG7SfiCnieuO18gvn5zzoNij
	6gwwbsWNJGCPqb0f4/yqWa+wnDOq/4Z52K/GJRZl0Ej9w+5lXzBXxRzI5RBHo3lqkMlnPZ6Fwsk
	O6Z0txyH3J5v/1jL3tbw2xgT4QX8L3GaFXAoZDq8vNMxBgCBKu
X-Received: by 2002:a17:90b:4984:b0:3b3:b750:d2ed with SMTP id 98e67ed59e1d1-3bbbaeb57b3mr1308464a91.8.1797927403302;
        Tue, 22 Dec 2026 00:16:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c8beb564sm5598359a91.2.2026.12.22.00.16.42
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:16:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so812980eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797927402; x=1798532202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Va6Pj8tUUpP+CAObd6wBRZR4tCl+KO/pZKKNiQEOeVY=;
        b=CcUG4DZn6HPz+tYCKPvRjow77HWk63nPkcvay1AqBAhRpXn9GBjTtG9wLF8Dqr7+mF
         sFGQtTJMgJwQ8eTSVYvloJFsO6OIHWaQj8Vj2Cd7KlOEiKiIQ4U44OsO/Pxklhf8NMZj
         RsKldHz/j/6L5c2hyw3k1UbYhpalVLg40+qtY=
X-Forwarded-Encrypted: i=1; AL+hErH+Bq33k4GvA0VsprCk/nOxj8qJgz0jC4p0WA+x3+TQqgspyAwKQJYDxGfBB61iMKiPcpqyMaw=@vger.kernel.org
X-Received: by 2002:a05:7300:372c:b0:38d:1c2:d942 with SMTP id 5a478bee46e88-38d01c2db43mr120093eec.22.1797927401562;
        Tue, 22 Dec 2026 00:16:41 -0800 (PST)
X-Received: by 2002:a05:7300:372c:b0:38d:1c2:d942 with SMTP id 5a478bee46e88-38d01c2db43mr120064eec.22.1797927400862;
        Tue, 22 Dec 2026 00:16:40 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm30022379eec.23.2026.12.22.00.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:16:40 -0800 (PST)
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
Subject: [PATCH net v3 2/4] bnxt_en: Unwind queue start instead of closing the device
Date: Tue, 22 Dec 2026 13:49:19 +0530
Message-ID: <20261222081921.2190218-3-pavan.chebbi@broadcom.com>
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

Stop the TPH update at the first failed restart. The queue may have no
rings until the scheduled reset runs, and restarting another queue would
program them into the VNICs.

Fixes: 5ac066b7b062 ("bnxt_en: Fix queue start to update vnic RSS table")
Fixes: 5dacc94c6fe6 ("bnxt_en: Update MRU and RSS table of RSS contexts on queue reset")
Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Fixes: 325eb217e41f ("bnxt_en: bring back rtnl_lock() in the bnxt_open() path")
Fixes: b6197b386677 ("Reapply "bnxt_en: bring back rtnl_lock() in the bnxt_open() path"")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 65 ++++++++++++++++++++---
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |  2 +
 2 files changed, 60 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 3bc9e9f778c8..239db05c169c 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -14768,7 +14768,7 @@ static void bnxt_tph_update(struct bnxt *bp)
 		if (err) {
 			netdev_err(dev, "RX queue restart failed: err=%d\n",
 				   err);
-			continue;
+			break;
 		}
 
 		irq->tag = tag;
@@ -16577,6 +16577,7 @@ static int bnxt_queue_mem_alloc(struct net_device *dev,
 	clone->rx_sw_agg_prod = 0;
 	clone->rx_next_cons = 0;
 	clone->need_head_pool = false;
+	clone->saved_queue = false;
 	clone->rx_page_size = qcfg->rx_page_size;
 	clone->rx_agg_bmap = NULL;
 	clone->rx_tpa = NULL;
@@ -16658,6 +16659,12 @@ static void bnxt_queue_mem_free(struct net_device *dev, void *qmem)
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_ring_struct *ring;
 
+	/* A failed start zeroes the clone. Driver has kept that ring
+	 * memory and the reset will free it.
+	 */
+	if (!rxr->page_pool)
+		return;
+
 	bnxt_free_one_rx_ring_skbs(bp, rxr);
 	bnxt_free_one_tpa_info(bp, rxr);
 
@@ -16735,6 +16742,8 @@ static void bnxt_copy_rx_ring(struct bnxt *bp,
 	dst->rx_agg_bmap = src->rx_agg_bmap;
 }
 
+static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx);
+
 static int bnxt_queue_start(struct net_device *dev,
 			    struct netdev_queue_config *qcfg,
 			    void *qmem, int idx)
@@ -16744,6 +16753,7 @@ static int bnxt_queue_start(struct net_device *dev,
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
+	bool saved;
 	int i, rc;
 	u16 mru;
 
@@ -16766,6 +16776,21 @@ static int bnxt_queue_start(struct net_device *dev,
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
@@ -16800,7 +16825,6 @@ static int bnxt_queue_start(struct net_device *dev,
 			goto err_reset;
 	}
 
-	bnxt_enable_rx_page_pool(rxr);
 	napi_enable_locked(&bnapi->napi);
 	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
 
@@ -16810,21 +16834,47 @@ static int bnxt_queue_start(struct net_device *dev,
 
 		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, idx);
 		if (rc)
-			return rc;
+			goto err_release;
 	}
-	return bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
+	rc = bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
+	if (!rc) {
+		bnxt_enable_rx_page_pool(rxr);
+		return 0;
+	}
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
+	 * once. Release the buffers now, as a memory provider may unmap them
+	 * as soon as this returns, and discard any completion still pending
+	 * for them. Enable NAPI again, as the reset disables it.
+	 */
+	memset(clone, 0, sizeof(*clone));
+	bnxt_free_one_rx_ring_skbs(bp, rxr);
+	bnapi->in_reset = true;
+	rxr->rx_next_cons = 0xffff;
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
 	struct bnxt_tx_ring_info *txr;
@@ -16882,6 +16932,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 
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

