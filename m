Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177457;
	b=xZyy1sMc/wuTa2ny6no+ncRCMcVDwFi6Vn8FwGcVlvKnv21DZMf13gIroZU1vV2sZ+oW
	 L9mYrsMA4sxN/iwF4qS1gZL6Iebukl/7Trzt8WonGUO2n43COI0xHRoCD+0PCdzATlacJ
	 8EUCBsTQvM5cIOWak7UJpmMFfxJjqf3qZeW61FGcd7TFR/27JX0eaUhTElHG+X54eqUgf
	 oTmQVtaHF9960torBjShUNQHTdK646phqcEagRAyovdGNCQT+QoIDcbrVVDIHHPSUbZ54
	 G2lLl9opq61XMCnVmY3uYNoU03SbhpH1eArxyhihjBasVQqEOfhSrq4tLid6HcQxhAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177457;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=RY7My+3B8l8aK+FEgWeaaBOrH/odn3V9CmLcPnXMUf8=;
	b=mw9h6grvh1XfqpJEZfJzjdn/T2/HmcJ7QOL3cD2AjQsMRLb9RpwiF/o/xUg5yJfDd+ZN
	 4rXDmbBvzdYAwypioRF1Va/ZwV5vyLkBJ2PrIgiksl8hZOmYUzBabsqYCqQfoA6ZTQcIZ
	 QPBhBDTp0UEhSsWdHuHoLWlXizDYHNjZdoYiSdgCqbK/FN6LSkKQECMdPGKbWciXT6IdY
	 YdVwHKNZZ21T3g6TEdo0+5tH2n6dyr2JYBNy46rBsWXNWGhVDnmVsJ/bui1g08r4HO9DE
	 4Q4J3IbaN9R2aLf1gpbamd7e0jDqeT9VyCSmMDirdfcYet9vPSwQ5nq7F2PFJC54C3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FHc80D5k;
	arc=none smtp.remote-ip=209.85.217.100
Received: from mail-vs1-f100.google.com (mail-vs1-f100.google.com [209.85.217.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2FD606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FHc80D5k
Received: by mail-vs1-f100.google.com with SMTP id ada2fe7eead31-7dd7897fa64so1746418137.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:44:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798177456; x=1798782256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RY7My+3B8l8aK+FEgWeaaBOrH/odn3V9CmLcPnXMUf8=;
        b=EaxOjdd+BqvON7X91j8NSY3nAo8Ypnmc9ubtagjRH2CI5CSjTA9nXT9DoiNEBoFlXo
         Uvldmyg3WM8PIV81+l9ZYawQesoRDlTQKoDlUjmRzDeVe0pbvCuvnzDP9GlRS9cV8qq2
         ux7TxuL+sFOL+SnabXWthyQaN0tajMcFKL/PKwlnlBxpNYOBKtlnB85ZmtZJYS7Cuy/I
         +TQF84CCOO2F232KpYBHjQyVBN/zSrPORc3g9G9i9w8h7IBqffSXXx97voEr3ZR6k+ty
         CkMoaWW2+LPs1BLQ1gn3UsgKPWRVFaCTEsRJsAq9ocwIE/yPVDTC7BK9sXAKNeA3r/5L
         pQcg==
X-Forwarded-Encrypted: i=1; AL+hErEfhZSt/ywGt0bPLX6AZO7e3xJmv4lJPFepjyGzwWxbm0ocbgGq5xSu0A1aDIIYiNwNP0tX32U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoV0JcQzPykrttpxtCuXxRq8DO+IAXKxUs1cmBic6yYJR6GS/G
	nSp/jC6Om77VUZhps66clTUPU878xH4xxKOaD2gPD+ekaSjHsWwQQ4nYgUbKgekUtOJCl3sOTsH
	jl48fdLgqqfojMhKrTCJ7HInSX/EfUpoGjX+n2x9ufxInaQLH7rcGvrqmTD38+rsfg8kARpQq4R
	vB2H/o9hOwXWo7gT45Fqki/CSH2viwYUA7zSxcIIwV8YVYviOVLFz92HyiHIFo4P11DRSP4GzY2
	i6IvkW3Sgc=
X-Gm-Gg: AZFdTZf9LM/HWDYe4ax/CUGWRSTyT4G3zmlsuCn0S88YCFEPhVmCTC8axVkSuANbPvO
	YBr6imoNHX+gpuc92ouXZkxAUkxB3C+frkkNbsppLHD43dvIP8cXtey69xE7DBJRuvpr9QB6FL7
	N5+Ipa6ONqR1jcfRIR8anlWezYAInBJxi9sduKGrOmFXaV3593/Zp2E1rTgvSRKDEm7MVt2VoN/
	dICNm9G518pUYuenoaI6XzlESsCmrf/FLHZTxxss0xd5u2ZC+wfKyLp5EVSV2qdu/uX/AvE1ctc
	udF9F50xqHQrVXFJnNh5uKIwleSPznb4dSrTqGyRlCc5xRmNQr2pK/db8/msVk6E62l8xXoGHB2
	BMMDJ9jgl1PEmZAn96T1xFK1jJyk1FYngyLGIHTW4gZjbbJy3m5AX0zfXiBllFkJt/FP9OcEWZJ
	ICnSQfFfZJ7OGimQsrQX3dp15YQeyMGUimQZ8eJfoXwz4U863U
X-Received: by 2002:a05:6102:508d:b0:7c3:881f:b775 with SMTP id ada2fe7eead31-7ddc00418d0mr4110253137.24.1798177455967;
        Thu, 24 Dec 2026 21:44:15 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7dd9033836esm399318137.24.2026.12.24.21.44.15
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 21:44:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso6192278eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798177454; x=1798782254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RY7My+3B8l8aK+FEgWeaaBOrH/odn3V9CmLcPnXMUf8=;
        b=FHc80D5kMOwdooM9TMuq/MaEmoRBxjH1RzsnP0DO2XXGwooz5hot9vtF33jYPKTNCx
         D4RxEND2k3t/qAvDKHOT61zHCFZ6eaESKjwdIXElVss28IDJkoS8f13PWpuZJksbZktQ
         j1QJQE+6QCd6EjPQHzwiQiy1/gYMCP3uDB1co=
X-Forwarded-Encrypted: i=1; AL+hErH7skyQ8U/UEr+7khsQMjuEtfcRdiZxdACuOi/ydArRJwwGecfQmTJcmrcPDk44SiscfxuM6E4=@vger.kernel.org
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr16376709eec.2.1798177454219;
        Thu, 24 Dec 2026 21:44:14 -0800 (PST)
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr16376672eec.2.1798177453515;
        Thu, 24 Dec 2026 21:44:13 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm55916335eec.21.2026.12.24.21.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:44:13 -0800 (PST)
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
Subject: [PATCH net v4 2/4] bnxt_en: Unwind queue start instead of closing the device
Date: Fri, 25 Dec 2026 11:16:45 +0530
Message-ID: <20261225054647.2304552-3-pavan.chebbi@broadcom.com>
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
zcrx, hits the RTNL assertion in __dev_close_many().

Fix both by releasing the queue with bnxt_queue_stop() on any failure
and returning the error, so that the core restarts the saved queue.
The remaining changes cover the paths this opens:

- The saved queue was stopped with its ring partly consumed, while the
  new hardware ring starts at index 0, so the first completion would
  not match the expected index. Post its buffers again from index 0
  before restarting it. Move the code that bnxt_rx_ring_reset() uses
  for this into a helper, bnxt_clear_one_rx_ring().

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
index e0a6fc5cf5e0..291a4182247f 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -14878,7 +14878,7 @@ static void bnxt_tph_update(struct bnxt *bp)
 		if (err) {
 			netdev_err(dev, "RX queue restart failed: err=%d\n",
 				   err);
-			continue;
+			break;
 		}
 
 		irq->tag = tag;
@@ -14897,6 +14897,16 @@ static void bnxt_reset(struct bnxt *bp, bool silent)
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
@@ -14928,11 +14938,7 @@ static void bnxt_rx_ring_reset(struct bnxt *bp)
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
@@ -16729,6 +16735,7 @@ static int bnxt_queue_mem_alloc(struct net_device *dev,
 	clone->rx_sw_agg_prod = 0;
 	clone->rx_next_cons = 0;
 	clone->need_head_pool = false;
+	clone->saved_queue = false;
 	clone->rx_page_size = qcfg->rx_page_size;
 	clone->rx_agg_bmap = NULL;
 	clone->rx_tpa = NULL;
@@ -16810,6 +16817,12 @@ static void bnxt_queue_mem_free(struct net_device *dev, void *qmem)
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
 
@@ -16887,6 +16900,8 @@ static void bnxt_copy_rx_ring(struct bnxt *bp,
 	dst->rx_agg_bmap = src->rx_agg_bmap;
 }
 
+static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx);
+
 static int bnxt_queue_start(struct net_device *dev,
 			    struct netdev_queue_config *qcfg,
 			    void *qmem, int idx)
@@ -16896,6 +16911,7 @@ static int bnxt_queue_start(struct net_device *dev,
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
+	bool saved;
 	int i, rc;
 	u16 mru;
 
@@ -16918,6 +16934,17 @@ static int bnxt_queue_start(struct net_device *dev,
 	bnapi = rxr->bnapi;
 	cpr = &bnapi->cp_ring;
 
+	/* The saved queue was stopped with its ring partly consumed, but the
+	 * new hardware ring starts at index 0. Post its buffers again from
+	 * index 0.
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
@@ -16952,7 +16979,6 @@ static int bnxt_queue_start(struct net_device *dev,
 			goto err_reset;
 	}
 
-	bnxt_enable_rx_page_pool(rxr);
 	napi_enable_locked(&bnapi->napi);
 	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
 
@@ -16962,21 +16988,47 @@ static int bnxt_queue_start(struct net_device *dev,
 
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
@@ -17034,6 +17086,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 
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

