Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635841;
	b=KeqC7so7QWRXSzvAaKiAZLkU8buR/cpexl1Cz1ds8vDEptrFafDBFXN0WPms2MbUlr8a
	 yIpg6W8nsxfxy0tgH+z5OhRbcSn5BtrtGPmKDcTwoMZHVwnCmUuQ0pwCqTfQfe71K7/Vk
	 pr+qlnJ3hqCx2ccbXCyQFPtYLov8ihfgWOCxAIg7PnCapgtFGKT/BLQisYs+8dtlPdVRj
	 ZjF7PyV2gh7/aIQyvJFw1pU85p/HOR2EaV+8bxPdt/a3VDzrfv/tjM0vCR9Ns2bHuHhTm
	 g+rEZR3FyiqhBrHl3VybALDZi6bMQT61lXZEyytf/NL2usF65OAweHmTv5yFNKVRjYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635841;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=BdVwMop33yNxQPbrP83rp858p4xdROJWIoeLnXyPIjk=;
	b=kHJdxjLfQc2AsBeOPaMGDGZ4rG/ElVs4kBO0YC+Xre3vyYvts5lRPoNXsmJFJp59IENM
	 I/Wv+K6MwIXMOaaknPs4rKOT9W3FLLbP9Q7NK2hpTqWj33g/UtiQQGnQISJtC6h8cjmD/
	 wLN2LW4gSKAZfgGiOKUaiInxixebDcf8169LeAlgYNLZMbAiEV30R3QSv7cOpztE9MKLi
	 CTz4R77ae5vP4kQ8YXd/mJx6lvd53D9tNX2unH47aBZ20oqsAOH9VcCtQ7VnJnj1A/D8x
	 OuHNpA9lLA6MP51au2ZEcaYH9Ye+ua2e104ijXewqjgBG0KMnaX/l4evSlTelv4+9KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fbqeRYtU;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C11606A33C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C11606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fbqeRYtU
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2e9ae391a05so20058985ad.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:30:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635840; x=1797240640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdVwMop33yNxQPbrP83rp858p4xdROJWIoeLnXyPIjk=;
        b=ZnLIFn/YPfUaaMXjegE28xXgG9TDGxxqM3rtjODmostm0zN/IFGqnOh1husL2CNUg/
         l9GcLmAqAkGm4M4FqVoBSOsNV80nIg0DYsiI5jQEMiuoHYe8twQV8G80AMYpQ33YFDjx
         vUUhgaEoiWKp66rSU7XZjDvC7T9pkEfiLUa40o/sjy4vDbcao0BfjNFQx22m9aEogmoH
         3QWTX21kRfLn0i92mF0RJbouoDR/wFmcHI8AoEKUApv1h93jQo0NZ6wCV23j33oF/tUb
         2aeqqAMgzT4/Fm+zYriKlHHfdenP5o2yhpvEXY5iDyLVLtqglx8za9+LTpQauDaZTYf3
         5I9A==
X-Forwarded-Encrypted: i=1; AL+hErHcYv6gsV4Y54b0Rq69sLnOVv3eVVh/sdKDMUzQYz/hJtmX4aLOiK5ZCdCby8kZrXpdg5CarRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgI1f3en3amDjoSbe8IYRwKEKt4DyKY+OfHZQjzq1lmu+bxUOX
	FHMj7kaz7k7fqwGTGyPkss0onltZOdbkeslizUz5TUM+DlsDOxrl03k95l2BX/ap7FrYdhhuys6
	ZKG0yw34UxNj/r1GL7eqEZ+a/4X5OHO30Q7faVRzk6iU6J/lJYtc6R7iFX4a+UQQKjXY5mwu3Gn
	hNuuXZI8rH5RCbaI/I2CWoJOxk2zxeQsEK1N2jP95Khq4CwIdl+Tiff9iUNNh2QbZeL2lpEPXXp
	+BJymT370E=
X-Gm-Gg: AZFdTZdIO8GfdO4VFWjC+0jePpM3AJ/RMTc65d8Mg8UtYRSCaqAEgHhxk8LDtsgHYPN
	Lx/H9fcUTUJqx8VJWEJtRyvXw1ciwcWotFmZOtHlXxsN0jGgQD43uEQOEbeSdO8Xs31iv3DUf5g
	aGXlovn7ES19wJnBSzNnCLcCD/APdq1Dkui4zMC9lRdDTOqTalTs/vG2aqfU+ReBQFj2EeXVYFf
	BMsPEIsz2x6lMP7YzaA6Kf457HF63GD5xvxburbKkm7u12yPVPKK/Rfz+/N28dkOzeD3o3qyw3h
	mkI8w0K3qCOiDitVWhfQ8uRKzUyY1Q2CgqNfW8Fo7YjCLNCIm3anBzw0sQm4am5gBThSh0x2C+s
	KPZhVNkAwDi87TEtMcQeexov/gEw2cOGnTPRoODUc1WFHDNqgnKx/t4hQo8u8budt6BWwBKjOgX
	O146dXi3A53+cmSWZaKZkreqatz6EovOP2EBySbg==
X-Received: by 2002:a17:902:f602:b0:2ed:238b:7db1 with SMTP id d9443c01a7336-2f1ba24f459mr70840485ad.13.1796635839672;
        Mon, 07 Dec 2026 01:30:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f1ffbcaa32sm450215ad.30.2026.12.07.01.30.39
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:30:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so2853714eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796635838; x=1797240638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdVwMop33yNxQPbrP83rp858p4xdROJWIoeLnXyPIjk=;
        b=fbqeRYtUqneVtZyL1C99yQQAVhALHj3RlNC0vX8HeqVEf/3aISdESsVzzY70jSDvXy
         b2NXE0ZyvhBs0So1nIa/4c7MBGAGxi3lAEK2ZN4vi34S09EytV2Xh7yPWjnhcR2rHO4n
         GBUxK81HyAyNSgZ1agHStIkOkEN9z0OpnhhO4=
X-Forwarded-Encrypted: i=1; AL+hErE+ONT1dsQyokhbSexZNLD7qMcvHxhjLfjG4SVhzrSyhE0ZlUmvjYSBHMvgetvf7oLXY+meIUc=@vger.kernel.org
X-Received: by 2002:a05:693c:80dc:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-38742cf7f94mr13790845eec.6.1796635837586;
        Mon, 07 Dec 2026 01:30:37 -0800 (PST)
X-Received: by 2002:a05:693c:80dc:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-38742cf7f94mr13790805eec.6.1796635836875;
        Mon, 07 Dec 2026 01:30:36 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm36773876eec.16.2026.12.07.01.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:30:36 -0800 (PST)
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
Subject: [PATCH net 2/3] bnxt_en: Unwind queue start when a VNIC update fails
Date: Mon,  7 Dec 2026 15:03:06 +0530
Message-ID: <20261207093307.1598229-3-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261207093307.1598229-1-pavan.chebbi@broadcom.com>
References: <20261207093307.1598229-1-pavan.chebbi@broadcom.com>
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
memory, without a ndo_queue_stop() in between, so the ring is allocated
and NAPI is enabled a second time.

Release the new queue with bnxt_queue_stop() and return the error, so
that the core restarts the saved queue. If the saved queue itself fails
to start, there is no fallback left, so close the device.

Enable direct page pool recycling only after the last VNIC update has
succeeded, so that releasing a failed new queue does not disable
recycling on a pool whose NAPI is running.

Stop walking the TPH queues once a restart has closed the device.

Fixes: 5ac066b7b062 ("bnxt_en: Fix queue start to update vnic RSS table")
Fixes: 5dacc94c6fe6 ("bnxt_en: Update MRU and RSS table of RSS contexts on queue reset")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 42 ++++++++++++++++++++---
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |  1 +
 2 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 52525c03c7d2..f65dce63ad4d 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -14677,6 +14677,8 @@ static void bnxt_tph_update(struct bnxt *bp)
 		if (err) {
 			netdev_err(dev, "RX queue restart failed: err=%d\n",
 				   err);
+			if (!netif_running(dev))
+				break;
 			continue;
 		}
 
@@ -16486,6 +16488,7 @@ static int bnxt_queue_mem_alloc(struct net_device *dev,
 	clone->rx_sw_agg_prod = 0;
 	clone->rx_next_cons = 0;
 	clone->need_head_pool = false;
+	clone->saved_queue = false;
 	clone->rx_page_size = qcfg->rx_page_size;
 	clone->rx_agg_bmap = NULL;
 	clone->rx_tpa = NULL;
@@ -16567,6 +16570,9 @@ static void bnxt_queue_mem_free(struct net_device *dev, void *qmem)
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_ring_struct *ring;
 
+	if (!rxr->page_pool)
+		return;
+
 	bnxt_free_one_rx_ring_skbs(bp, rxr);
 	bnxt_free_one_tpa_info(bp, rxr);
 
@@ -16644,6 +16650,8 @@ static void bnxt_copy_rx_ring(struct bnxt *bp,
 	dst->rx_agg_bmap = src->rx_agg_bmap;
 }
 
+static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx);
+
 static int bnxt_queue_start(struct net_device *dev,
 			    struct netdev_queue_config *qcfg,
 			    void *qmem, int idx)
@@ -16656,6 +16664,10 @@ static int bnxt_queue_start(struct net_device *dev,
 	int i, rc;
 	u16 mru;
 
+	/* The core can retry after a failed start closed the device. */
+	if (!netif_running(dev))
+		return -ENETDOWN;
+
 	rxr = &bp->rx_ring[idx];
 	clone = qmem;
 
@@ -16707,7 +16719,6 @@ static int bnxt_queue_start(struct net_device *dev,
 			goto err_reset;
 	}
 
-	bnxt_enable_rx_page_pool(rxr);
 	napi_enable_locked(&bnapi->napi);
 	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
 
@@ -16717,21 +16728,41 @@ static int bnxt_queue_start(struct net_device *dev,
 
 		rc = bnxt_set_vnic_mru_p5(bp, vnic, mru, idx);
 		if (rc)
-			return rc;
+			goto err_unwind;
+	}
+	rc = bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
+	if (!rc) {
+		bnxt_enable_rx_page_pool(rxr);
+		return 0;
 	}
-	return bnxt_set_rss_ctx_vnic_mru(bp, mru, idx);
 
-err_reset:
-	netdev_err(bp->dev, "Unexpected HWRM error during queue start rc: %d\n",
+err_unwind:
+	/* The saved queue cannot be unwound again, so close the device. */
+	if (clone->saved_queue)
+		goto err_close;
+
+	bnxt_queue_stop(dev, qmem, idx);
+	netdev_err(bp->dev, "Queue start failed rc: %d, released the new queue\n",
 		   rc);
+	return rc;
+
+err_reset:
 	napi_enable_locked(&bnapi->napi);
 	bnxt_db_nq_arm(bp, &cpr->cp_db, cpr->cp_raw_cons);
+err_close:
+	netdev_err(bp->dev, "Unexpected HWRM error during queue start rc: %d\n",
+		   rc);
+	/* Close frees the rings installed from qmem. Clear qmem so that the
+	 * core does not free them again.
+	 */
+	memset(clone, 0, sizeof(*clone));
 	netif_close(dev);
 	return rc;
 }
 
 static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 {
+	struct bnxt_rx_ring_info *clone = qmem;
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_rx_ring_info *rxr;
 	struct bnxt_cp_ring_info *cpr;
@@ -16774,6 +16805,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 
 	memcpy(qmem, rxr, sizeof(*rxr));
 	bnxt_init_rx_ring_struct(bp, qmem);
+	clone->saved_queue = true;
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index 41d05efd6307..caa8d1acbfcf 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -1124,6 +1124,7 @@ struct bnxt_rx_ring_info {
 	u16			rx_agg_bmap_size;
 	u32			rx_page_size;
 	bool                    need_head_pool;
+	bool			saved_queue;
 
 	dma_addr_t		rx_desc_mapping[MAX_RX_PAGES];
 	dma_addr_t		rx_agg_desc_mapping[MAX_RX_AGG_PAGES];
-- 
2.52.0

