Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247993;
	b=p1M5gRxno9ugoqjIgzvUSzn3EU49I8O0P13CZ860r7HBED/xEmjnhvhLguZth/DZf11l
	 iMLxfIAPLUuLNCRtwWBMMnkP30VfRrm3m0h0+/SobaT7ajjLsdo7xowAWtCssooAJAJZf
	 O2E9A5t5WwCbFtaC1M+IR2aB+pj07pvLMFIOCkYIjfZYXxfNXh+JBfigJwKXCvb66QA59
	 NlyKrNNEt2Bq8yqbHq3HRTObdWHTIxJ7kQi2DNhUfxFCRrf09TgE99aPRNsqr73k/FZz1
	 Bwc1TJM90GKN0upCXiQrFnGR+VG1R0Cy5ZDAMmQS1Uer7GfU/TUnXOfCPjH9iPIYP7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247993;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=4+LW7LSXWGMyL9rC6KFPSXWtpGK3MLFA9/AJOTy+Pzs=;
	b=iWosktxOGU9aUCxfvrVT/GYfmAGmqV2PgyMzPxYVdrfH8Bb5qGOZ5WHgFjho3/LHnGEZ
	 ma+hfVB7EwOz5afZzDepG0e/5mDkI8xr+vTbfi6Vk+QopdQ2VuBgnnaop2qsgkvJvdUux
	 XbrEo+ZdpMPPI8he4v55uOtPyC/UfC/Or9o7x4uNU7cXVwjbKxtMp93aO5sbwj9KftrFK
	 WMzfXt1YA+LoJWWRXmWozZF317Hb8ojLwNAGmJTm3XcGvnLi94tqJA0/6zx5X5wJIoAvm
	 F0+ory3ALjGjqwm5im0ZF0qDHr6P3e+qUkLXOWNfa9e1scs0RifFE1kq5VN2R4j7Upg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JcfoXHOp;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE16606A6A3
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE16606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JcfoXHOp
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f03eeda984so17602745ad.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247990; x=1797852790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+LW7LSXWGMyL9rC6KFPSXWtpGK3MLFA9/AJOTy+Pzs=;
        b=fLcegv99o8dNV6Hjj3T/S10G7w+rhIJPhVvyk5C3o7GCvcCtXw7zUS2oHkTyoq+Uur
         6AIpr1xg0U8hEirECdKbi2g0i5w0rZ8bqU69p4fF/FywtiY70isZ6myeqPlIkoAxT2sV
         mLxegwcbkQr2xl94B88A02Yc37nthVcYDeWGl61Dt3Ta0fiufPLydzTV54kS/NSIpibl
         rP5QZSL9pt0N2Vy8UkCpy9jJhKhLahRuHEUfjhePeEquVwRT+8nWwS5JDQOpw+gx8NMP
         HFmwmftjC/3klMWbOwLLobYjwVm/zkS5rVhuob3MFJ8jhvzldy15HNUk/0fGAwL33ZcT
         wl+Q==
X-Gm-Message-State: AB4q+uFQox8uGoNYAi1UguLKhfxgBnjko1Z4mnrrZqthpI4P2YscrWcf
	yktPOdBcZTY72Dt5C2G0U9T5O6iNibqtx1Ac5+/GAjwK8sMgdvGZiLFVOsHtczpwxCb1C0tGpG4
	KaweqpuHbFmpFBPoYempL5hbbHZ+lGo3mDfqQOAbd1lPAE/qa759iZtO9d2hzBvNWhGV0HH6u9t
	0nA+AFtqxs8hHxcUi0Ytmxc9m+bkRqDroBfwlooEj7FhP0mtxglCBsLJ2/yrOSd38VSckGtYfj9
	WxPBxEz41k=
X-Gm-Gg: AZFdTZfe7FbnUxJozqBijDIlxu8LIuqS+CYKcugnuUjFg3hMeNQ48U471pE7hMFvf8h
	+s5k5x5xCFVkFDw+eMJ5XGE7kf38FAiQAM+uJ3stVa7lEY3N5QuOgfhpVlkPfoDYrx2tXn9AvKs
	zKkMvmvHQDbSmYobUNc9KI1KvPMDUhmK5w+xe34H2lkRClPh6H7LESs8msiyO8dNNhLJsroQWip
	xskuYYYHEIitszpu10E4tIyOm2lFJUaVjrNtOPCuCfDsopjzpn/HI4UEV7Y06ewIgyU5rpn9CNr
	+MrLeHrBVLnB/INaF8Ka+jX7/x2ID0POUUMTwgc3L2T9RhMAF9yCDli+6VTZsD8CLKTRX2C/gn2
	3hzDqnA6orUfPFAzcrNQsRnWix0iwKnpowqJa+maZKF6QG8GertLGTd0LocK5/6ks6E1iTQWx71
	a1bCOfHBKD23OmU6TSAqKJD7HgZ3WbtrNauus=
X-Received: by 2002:a17:902:d4c4:b0:2f0:2c63:69b2 with SMTP id d9443c01a7336-2f4a9299cdemr47946585ad.16.1797247989772;
        Mon, 14 Dec 2026 03:33:09 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b3b82de3sm2691665ad.41.2026.12.14.03.33.09
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:33:09 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387568f8f14so4040866eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247988; x=1797852788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4+LW7LSXWGMyL9rC6KFPSXWtpGK3MLFA9/AJOTy+Pzs=;
        b=JcfoXHOpL4iT1+minQ73WhCoBnkWS8llpMaw/ruNOdJJ9GfDiSADi7Gd61GeIanhDe
         /Z5WZC/UW76//FztlqHqMDUOvCjJExbUlo/jAxl6uJ4ZJ1YuIDaX6Tq6gCQued+58+8B
         lyh+gfp9LMfIBLkaq4pImHhjPvz+HLgM2TYHA=
X-Received: by 2002:a05:7300:2215:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389fc991ccbmr7612105eec.39.1797247987647;
        Mon, 14 Dec 2026 03:33:07 -0800 (PST)
X-Received: by 2002:a05:7300:2215:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389fc991ccbmr7612069eec.39.1797247986800;
        Mon, 14 Dec 2026 03:33:06 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:06 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v7 11/13] bnxt_en: Restore the TC configuration if the reopen fails
Date: Mon, 14 Dec 2026 03:32:01 -0800
Message-ID: <20261214113203.3711275-12-michael.chan@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214113203.3711275-1-michael.chan@broadcom.com>
References: <20261214113203.3711275-1-michael.chan@broadcom.com>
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

bnxt_setup_mq_tc() updates bp->num_tc and the ring counts and then
calls netdev_set_num_tc() before reopening the device, and restores
none of it if bnxt_open_nic() fails.  Today a TX ring shortage with
TCs configured is caught by the TC reset at the end of
bnxt_reserve_rings(), which leaves bp->num_tc and dev->num_tc both
at 0.  A later patch in this series rejects the short reservation
earlier, so that reset is no longer reached and the mismatched state
becomes visible.

Save the TC configuration and the ring counts before the change and
restore them if the reopen fails, similar to bnxt_xdp_set().
Note that deleting the TCs cannot be unwound if there is a failure.
bnxt_dcbnl_ieee_setets() goes through the same path and is fixed the
same way.

This issue was found by Sashiko while reviewing the last patch in the
series.

Link: https://lore.kernel.org/netdev/179695143236.3148.5121018045055101245@kernel.org/
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 29 +++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index f8b8a2b1a959..6ac679fb5a92 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -15937,8 +15937,10 @@ void bnxt_set_cp_rings(struct bnxt *bp, bool sh)
 
 int bnxt_setup_mq_tc(struct net_device *dev, u8 tc)
 {
+	int old_tx, old_tx_per_tc, old_tx_xdp, old_rx;
 	struct bnxt *bp = netdev_priv(dev);
 	bool sh = false;
+	u8 old_tc;
 	int rc;
 
 	if (tc > bp->max_tc) {
@@ -15958,6 +15960,12 @@ int bnxt_setup_mq_tc(struct net_device *dev, u8 tc)
 	if (rc)
 		return rc;
 
+	old_tc = bp->num_tc;
+	old_tx = bp->tx_nr_rings;
+	old_tx_per_tc = bp->tx_nr_rings_per_tc;
+	old_tx_xdp = bp->tx_nr_rings_xdp;
+	old_rx = bp->rx_nr_rings;
+
 	/* Needs to close the device and do hw resource re-allocations */
 	if (netif_running(bp->dev))
 		bnxt_close_nic(bp, true, false);
@@ -15974,10 +15982,23 @@ int bnxt_setup_mq_tc(struct net_device *dev, u8 tc)
 	bp->tx_nr_rings += bp->tx_nr_rings_xdp;
 	bnxt_set_cp_rings(bp, sh);
 
-	if (netif_running(bp->dev))
-		return bnxt_open_nic(bp, true, false);
-
-	return 0;
+	if (netif_running(bp->dev)) {
+		rc = bnxt_open_nic(bp, true, false);
+		/* a TC delete cannot be undone, only an add or a change */
+		if (rc && tc) {
+			bp->num_tc = old_tc;
+			bp->tx_nr_rings = old_tx;
+			bp->tx_nr_rings_per_tc = old_tx_per_tc;
+			bp->tx_nr_rings_xdp = old_tx_xdp;
+			bp->rx_nr_rings = old_rx;
+			bnxt_set_cp_rings(bp, sh);
+			if (old_tc)
+				netdev_set_num_tc(dev, old_tc);
+			else
+				netdev_reset_tc(dev);
+		}
+	}
+	return rc;
 }
 
 static int bnxt_setup_tc_block_cb(enum tc_setup_type type, void *type_data,
-- 
2.51.0

