Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537835;
	b=KLDT8kLdbKzIn/daB9apBsm2uSWMJeZ2eBfDhlyjvtyQlITY9M8g27SnYYxur71qP58S
	 yTxUsiAAh4f5T2Y811++mBriWxlPUhoPTnKMntHWYmzWweEn5DyjfuYOX/D+2FidFGwLZ
	 xtk9WwkxUKg9thBBD0F1FjUrdUWNlNwWctx/KDYAcbFkt2azP+YXzhgUcGeMjccfhWhQz
	 GDxphSGgTWOfCGd8F1Fxn6syyypnXDo6SfjL3bnZTCQ5xeIX1ifUO7ipngfcEl43YblZx
	 atagwAIJDUmTDbCzsaii7Cgn7dAz3d74/UxfqQjrsJkM5Rk3P7n4Q8e4pA/CyXswTFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537835;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=VtAthNWBSsM1vWq8EGYZoFFmnfmGgpNrhx8niiJS9+Y=;
	b=uC77lpAYze60ByrpQBdBwrcUDufqgHBki8TabXgNrEEYXzQetTsk33fnsee4tr8LZGkn
	 P/Z5REFzsByIiadqgTXaxQ78lfe500NKeNPD4QOkpIddY+rgQMZmSTZwo0TpkX7bJGnZA
	 UvnA0XEiguE8qtRgt6xxWPiw7Cdi6sA0HOMPLxZMKYdBPCNkZiqcxIEq7dQsqYe9888q5
	 DVsqv9bCaHx1kcGgwtS5J5Jt8L7dMSAXLhcvsKkc6r8VeugyIagAD29JbWmEWPXbKWF7N
	 cZx9VXMB977uWIKOwVW6FsnZXe6O1InjkoUVlAQniUGPRVl7DrWE6cY0CH3xGZbmbeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=acQFMFh+;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8476F606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8476F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=acQFMFh+
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so2114982a91.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:50:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537834; x=1799142634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VtAthNWBSsM1vWq8EGYZoFFmnfmGgpNrhx8niiJS9+Y=;
        b=ekFGvZI1p54fRJayUWIqEWWxoKi/mRzt8wwjw/pWUrkkZEhaN5UscUyTwfVXYp+GYt
         /RgSc7QRdvKadPVuL4fjR9KssHaSzlIzvCQmF1rKmv6Wy5p5LP+nB0tNRfEWVinlT0kU
         e4rjrORdzrLtCdminS6mmgvjbUJPSe+arTRnAc5GQLolGSvX+V4VGToWE24h+J7YZUJY
         vZKefxmaTzcXzmmDnIE4foHQfGU3WoMbIzTZEAAHd4olTNREoO/xnPlNadwItJ6Q38SS
         GTq2c3U/Gxga5KNO5+eFAsmmRLWlyDFP2knPAOJ+IDkXPiGLNjN+2jMbSNdLGjsK09SD
         rvoA==
X-Forwarded-Encrypted: i=1; AL+hErF3aZz3i3SNaSjtDJxr5+XZfch7/64vyf//avw+RoU5SvNCvVEt2dfgYobaE+n+EzZELdRJabk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRcIHAHgF6it12VopzO8qVUMWYXDP3+CD3vNgi2PJvtxzY/K9W
	FUVjBoE0b07nHLsfqtodD1DfKfRg4md7EvceLBTvIoY4phgx/iU/J64Icqyngc5wgZVEYVPZKTC
	yzv9q8bCBVMQn1s8vHJ5OFAIGTmNzJI/BYqcsDpPD/3KUByscynVThm+PlZ7Er4fklCXpOy/BMZ
	8opwbA9QW5/ngbMn7NLsyxCPBJsMRHMQ/sORZcbZJmfLV0C2yH/IsvcNtMJxL99FgXqwtVHSVcQ
	Cfx5BieBug=
X-Gm-Gg: AZFdTZfTcO96T8SrgP9fA/lRqrZq5O7riIQPc0EeHZg2E8HwhpYG9zIOvFZmdJ70vs/
	VHfm/T1gYrhD1JS9XZpmmywu6NIMzJj1v9QRPIehetRw8u1URfVVBR/F5YRzEHMBhxEfdFLiv1W
	a6EoPWd0uRhuaPzzfwJk0UQfnqswOtTBbbTbUWX/Fyos6BQ53ChIzpSfrQ9HNTVhj3e4BlJWUln
	rqnvd/EaSMvX+IzzxkSm/qyGVX+c1jflNZePvVNoMD2j9lHGlOoQSGm7a/nT5Ys/xPtF11xWllo
	GQm/jgqYe4uCqFtu8HZKdRApYr+SO/sU9vfS5TATLU1eZU3Ictm84LSyJVK6JKxukliRBLpnWze
	BBt1CdZmby7yb/vqYebu+2IiVef5wWws17a1o1G9AoxKMN63jDVVCccNjKgP0H6DN3byYhGp67e
	IFCviShlyELIROP2ZWWAnvyhpIppVjo15c35d6blXJCTqHwg==
X-Received: by 2002:a17:90b:5885:b0:3bc:6344:b27c with SMTP id 98e67ed59e1d1-3bc6344b5aamr7595681a91.24.1798537833761;
        Tue, 29 Dec 2026 01:50:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbfae9340dsm6840710a91.5.2026.12.29.01.50.33
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:50:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso10874319eec.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798537832; x=1799142632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VtAthNWBSsM1vWq8EGYZoFFmnfmGgpNrhx8niiJS9+Y=;
        b=acQFMFh+y6YPfTMXjsHef+kbQIGZ9daqRAOtF2/b9+NYg+497N7WD28q0Edk0RgE33
         GcXxM5CfrtuSntm70OqkYcKDPJlMgQp1rk7EKstJPVcYIilzUYxVuFPhQ+XGQsh511qc
         N2hoEE806982HUGTol8F9/auYx8uDmCiR1h58=
X-Forwarded-Encrypted: i=1; AL+hErEbt0o4ah1ixz9k990fX8y2wVgJIOqfGjIupechGc4SvD7brLBmWwivdtNa7+/IVxe2uEOkcK8=@vger.kernel.org
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id 5a478bee46e88-38d0d545ebfmr26077378eec.29.1798537832091;
        Tue, 29 Dec 2026 01:50:32 -0800 (PST)
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id 5a478bee46e88-38d0d545ebfmr26077342eec.29.1798537831306;
        Tue, 29 Dec 2026 01:50:31 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm44806292eec.14.2026.12.29.01.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:50:30 -0800 (PST)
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
Subject: [PATCH net v5 1/4] bnxt_en: Unwind queue start instead of closing the device
Date: Tue, 29 Dec 2026 15:23:12 +0530
Message-ID: <20261229095315.2367916-2-pavan.chebbi@broadcom.com>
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

bnxt_queue_start() has two bugs in its error handling.

If a VNIC update fails at the end of bnxt_queue_start(), the function
returns with the new RX ring allocated, NAPI enabled and the doorbell
armed. The core then calls ndo_queue_start() again with the old queue
memory, without a ndo_queue_stop() in between. The ring is allocated a
second time, and napi_enable_locked() hits its BUG_ON() because NAPI is
already enabled.

An earlier HWRM failure calls netif_close(), which needs RTNL.
netdev_rx_queue_reconfig() holds only the netdev instance lock, so a
caller that binds a memory provider, such as devmem bind or io_uring
zcrx, hits the RTNL assertion in __dev_close_many(). For any caller,
the close also frees bp->rx_ring, which the restart of the saved queue
then dereferences.

Fix both by releasing the queue with bnxt_queue_stop() on any failure
and returning the error, so that the core restarts the saved queue.
The remaining changes cover the paths this opens:

- The saved queue was stopped with its ring partly consumed, while the
  new hardware ring starts at index 0, so the first completion would
  not match the expected index. Free its buffers and allocate new ones
  from index 0 before restarting it. Move the code that
  bnxt_rx_ring_reset() uses for this into a helper,
  bnxt_clear_one_rx_ring().

- If the saved queue itself fails to start, the core has nothing left
  to restart. Keep the ring memory with the driver and clear the core's
  copy, so that bnxt_queue_mem_free() skips it and the memory is freed
  only once. Release the buffers right away, as a memory provider may
  unmap them as soon as ndo_queue_start() returns, discard any
  completion still pending for them, and schedule a reset. The reset
  closes and reopens the whole device. Until it runs, RX stays clamped
  on every VNIC that steers to the queue, and with shared rings its TX
  queue stays stopped.

- Enable direct page pool recycling only after the last VNIC update
  has succeeded, so that releasing a failed new queue does not disable
  recycling on a pool whose NAPI is running.

- Stop the TPH update at the first failed restart. The queue may have
  no rings until the scheduled reset runs, and restarting another
  queue would program them into the VNICs.

Fixes: 5ac066b7b062 ("bnxt_en: Fix queue start to update vnic RSS table")
Fixes: 5dacc94c6fe6 ("bnxt_en: Update MRU and RSS table of RSS contexts on queue reset")
Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Fixes: 325eb217e41f ("bnxt_en: bring back rtnl_lock() in the bnxt_open() path")
Fixes: b6197b386677 ("Reapply "bnxt_en: bring back rtnl_lock() in the bnxt_open() path"")
Acked-by: Joe Damato <joe@dama.to>
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 77 +++++++++++++++++++----
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |  2 +
 2 files changed, 67 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index eea7a0f892b1..f4d81e1c7c27 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -14877,7 +14877,7 @@ static void bnxt_tph_update(struct bnxt *bp)
 		if (err) {
 			netdev_err(dev, "RX queue restart failed: err=%d\n",
 				   err);
-			continue;
+			break;
 		}
 
 		irq->tag = tag;
@@ -14896,6 +14896,16 @@ static void bnxt_reset(struct bnxt *bp, bool silent)
 	bnxt_rtnl_unlock_sp(bp);
 }
 
+static void bnxt_clear_one_rx_ring(struct bnxt *bp,
+				   struct bnxt_rx_ring_info *rxr)
+{
+	bnxt_free_one_rx_ring_skbs(bp, rxr);
+	rxr->rx_prod = 0;
+	rxr->rx_agg_prod = 0;
+	rxr->rx_sw_agg_prod = 0;
+	rxr->rx_next_cons = 0;
+}
+
 /* Only called from bnxt_sp_task() */
 static void bnxt_rx_ring_reset(struct bnxt *bp)
 {
@@ -14927,11 +14937,7 @@ static void bnxt_rx_ring_reset(struct bnxt *bp)
 			bnxt_reset_task(bp, true);
 			break;
 		}
-		bnxt_free_one_rx_ring_skbs(bp, rxr);
-		rxr->rx_prod = 0;
-		rxr->rx_agg_prod = 0;
-		rxr->rx_sw_agg_prod = 0;
-		rxr->rx_next_cons = 0;
+		bnxt_clear_one_rx_ring(bp, rxr);
 		rxr->bnapi->in_reset = false;
 		rc = bnxt_alloc_one_rx_ring(bp, i);
 		if (rc) {
@@ -16728,6 +16734,7 @@ static int bnxt_queue_mem_alloc(struct net_device *dev,
 	clone->rx_sw_agg_prod = 0;
 	clone->rx_next_cons = 0;
 	clone->need_head_pool = false;
+	clone->saved_queue = false;
 	clone->rx_page_size = qcfg->rx_page_size;
 	clone->rx_agg_bmap = NULL;
 	clone->rx_tpa = NULL;
@@ -16809,6 +16816,12 @@ static void bnxt_queue_mem_free(struct net_device *dev, void *qmem)
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_ring_struct *ring;
 
+	/* A failed restart of the saved queue zeroes the clone. The driver
+	 * has kept that ring memory and the reset will free it.
+	 */
+	if (!rxr->page_pool)
+		return;
+
 	bnxt_free_one_rx_ring_skbs(bp, rxr);
 	bnxt_free_one_tpa_info(bp, rxr);
 
@@ -16886,6 +16899,8 @@ static void bnxt_copy_rx_ring(struct bnxt *bp,
 	dst->rx_agg_bmap = src->rx_agg_bmap;
 }
 
+static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx);
+
 static int bnxt_queue_start(struct net_device *dev,
 			    struct netdev_queue_config *qcfg,
 			    void *qmem, int idx)
@@ -16895,6 +16910,7 @@ static int bnxt_queue_start(struct net_device *dev,
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
+	bool saved;
 	int i, rc;
 	u16 mru;
 
@@ -16917,6 +16933,17 @@ static int bnxt_queue_start(struct net_device *dev,
 	bnapi = rxr->bnapi;
 	cpr = &bnapi->cp_ring;
 
+	/* The saved queue was stopped with its ring partly consumed, but the
+	 * new hardware ring starts at index 0. Free its buffers and allocate
+	 * new ones from index 0.
+	 */
+	if (clone->saved_queue) {
+		bnxt_clear_one_rx_ring(bp, rxr);
+		rc = bnxt_alloc_one_rx_ring(bp, idx);
+		if (rc)
+			goto err_reset;
+	}
+
 	/* All rings have been reserved and previously allocated.
 	 * Reallocating with the same parameters should never fail.
 	 */
@@ -16951,7 +16978,6 @@ static int bnxt_queue_start(struct net_device *dev,
 			goto err_reset;
 	}
 
-	bnxt_enable_rx_page_pool(rxr);
 	napi_enable_locked(&bnapi->napi);
 	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
 
@@ -16961,21 +16987,47 @@ static int bnxt_queue_start(struct net_device *dev,
 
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
@@ -17029,6 +17081,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 
 	memcpy(qmem, rxr, sizeof(*rxr));
 	bnxt_init_rx_ring_struct(bp, qmem);
+	clone->saved_queue = true;
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index d686a516e592..cdecaba6eaf4 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -1141,6 +1141,8 @@ struct bnxt_rx_ring_info {
 	u16			rx_agg_bmap_size;
 	u32			rx_page_size;
 	bool                    need_head_pool;
+	/* Only meaningful in the queue API copy of this struct. */
+	bool			saved_queue;
 
 	dma_addr_t		rx_desc_mapping[MAX_RX_PAGES];
 	dma_addr_t		rx_agg_desc_mapping[MAX_RX_AGG_PAGES];
-- 
2.52.0

