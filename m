Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247994;
	b=egCaxRJk5nb1E7pYKhroFAg5KGtBb3A+Y0vljqeZrr58llhoBhylujSuhLi4E+bnoHRs
	 ZhlAiEx2g5QNSOliwGxjXLXi5le80bfh4wipPp3vqGV07H+KDDGp9bxeNZKwRDkbVLBhE
	 zWGyT1pTrQJPlVu6HrDWKC/IrjcU8deMMPvSb9E9MkQCYFJy/rFaKo53Q/vV9TOZaSAHt
	 O5s4eU5Xl2d3LSJXGWBMarnUCJ+nMZOH3CiBJ89uAUGLj2TXi/Y0DknXqh/TOqm+KCyt/
	 rLmJOwV2+Urhw5HVfVSQub53VcAEZkXBrnZLq0rZVCX+rZJPy+Ps8mnrmBzJQ5I3SpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247994;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fG/29V1AlRneH6XuLmzob5zBMerrwCVNhBUMHXPrHEI=;
	b=PtyneQFpBMrxPY+V9eUMhEGwYmoJs+/1nx0/lKy5uz6DTyudHcClQZMoeYC0jfoK8XSv
	 khnVeY9KgfxsCElJD0fjHIBCk0xJ8kLhqpj5HfpCelDlzO+Fv40L7AHsptg+7biqqRTeJ
	 r/W6f8zi0V0K4tHkXj17RCnmV+XzQ2WZn4XSdCXX4GNIC4ur/NL8AyebfrELeT0JuwOqj
	 olBlCGtNCBGDvgUsmI+UI0iD4BPQWK4oaEO28AJnPUraH4uobZ/wmqQUgml00XqFMa3tz
	 97fFxVp8esWThzF2mlsN1hcCL8BjfperPgkEjIsPeJfD9rK/UY94/satsEjA2mKplvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=M5RXikN2;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B14C606A68D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B14C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=M5RXikN2
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so2152158a91.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247988; x=1797852788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fG/29V1AlRneH6XuLmzob5zBMerrwCVNhBUMHXPrHEI=;
        b=FjGRDRhpmTCEUS1jekvgCrWIH8y4W+td2qfqyuB01NyXuaV13WiAy7XmyfE00m2CBA
         gSHM46mhNmAtIaHsHO2dfasLYCPqRQaru3N/9NY3rEN/cjXcRwj2nxEkxKkeHXkXZ0SX
         xeydpUyntCnLlJ0qN03NUeOukfsp27Nd33pHglp1svX4Jg+fORPVcCKJRoCDjUYulWC/
         24Ywb+gwJxHByyg9b5lK4a+KqbQxfGRVaG0kgQShthma2c/7tAI7xOITFaq91E2iyzaG
         xknEBCstgqHNYTEbq+zQI27orbENpRpDv6YzHi2uf0c8vu9FZpnpeAmQuuJ/3BajcyQy
         NjRQ==
X-Gm-Message-State: AB4q+uGfKNDOSVjkIKgKvtxr1k8OYjRoV9bL9kuZBf1998qdt6CLYSco
	Ltyeo7cOrvOnRJEh1GvSKAo2rhDKoa1EHWgME4Q5ZzuK3bXxOlVJ0zLB3knmiPztUzkgg4X3Dt1
	ppk7Jo48nnUki6CfMe8laEj6asPXen/SSN+L/xGEZ5m5DKDYw+oyZ/jdnQqnL6s7Po9WC45Vibc
	amV7RKUBIU3x3jPY8T2nkYr///W00kO6Trs/S9iF/p41PEMVW6B6nz82NvBhmEI//+qx/8Ee6pF
	3ZqE2c9M0g=
X-Gm-Gg: AZFdTZdYPTHzxjpwOml9pRUPldkjqx6PB5w8RTDDNSeMZ7i3KX4AONXWgAz/TNYK8ya
	8weniypz0FoH8EgzbiPAZhzCNQCjJjGTZdV+ZtgiuwI1Bz2KXJgov1K6R3gNgyZNrIowHylVNcN
	5v5yBpD4J1zc+C/OGLoUY6qL6IOAywjjWGJZnL8SQj3ybfakhRtJ4jpcEbhALXJO7dgzQXE3679
	mBCfayhOe4riko/CPpXj6XzWCZ44dI7zrI+5RTeUt79oxJkKmE6/Ub6hbDRiJEuK5ifC5UCuAax
	dGa/6y4oNZ7xK/RFWrdp72h1vCCHOvRwQ6zHk8/dgxdi4kFHL5Pz3ndffvBkfUVX2IZj32rIUHo
	z1aoIDj2lcrmNApAYcXNqUhoFAmumfvkC0pANU5mO5EuRQ1WsgKOR9aFhCDP0JEEX8dcOhL171+
	euaRIT5FtUKa8e1iBP4b3WzH3DLj8i7Deei6c=
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b8ea03101dmr4168363a91.67.1797247988494;
        Mon, 14 Dec 2026 03:33:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8beffc62fsm4918966a91.3.2026.12.14.03.33.07
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:33:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso3747685eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247986; x=1797852786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fG/29V1AlRneH6XuLmzob5zBMerrwCVNhBUMHXPrHEI=;
        b=M5RXikN2FJ6Ky7dWWVLdzTXxuHHqB+PrctyooE8/I7wy0L9fzkWbhniH4YQYs3gzao
         0TQ+mb8+uRExK7Dg8grf3vG+/4+mijdSOsEdqgWitT7ZFxHja2exSbwC7xD2WgO4Ozfu
         CuSgEQb0eZH5XmN3tiiNc9I0F/WeuhB3lHgN8=
X-Received: by 2002:a05:7300:7f9f:b0:389:df50:d192 with SMTP id 5a478bee46e88-389fc97db55mr8122421eec.33.1797247986127;
        Mon, 14 Dec 2026 03:33:06 -0800 (PST)
X-Received: by 2002:a05:7300:7f9f:b0:389:df50:d192 with SMTP id 5a478bee46e88-389fc97db55mr8122382eec.33.1797247985461;
        Mon, 14 Dec 2026 03:33:05 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:04 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v7 10/13] bnxt_en: Refactor bnxt_num_cp_to_tx()/bnxt_num_tx_to_cp() helpers
Date: Mon, 14 Dec 2026 03:32:00 -0800
Message-ID: <20261214113203.3711275-11-michael.chan@broadcom.com>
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

Add 2 parameters tx_xdp and rx to these 2 helpers.  tx_xdp will be
passed in by the caller instead of always using bp->tx_nr_rings_xdp.
All current callers will pass in bp->tx_nr_rings_xdp so there is no
change in behavior.  The rx parameter is unused until the next patch
to clamp the XDP rings.  The callers now pass in the correct rx
value for this purpose.

To be consistent in bnxt_num_cp_to_tx(), tcs is now correctly set to 1
when bp->num_tc is 0.  This fix is for correctness and is unreachable
today.

Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 28 +++++++++++------------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |  2 +-
 2 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index f6ec9c088205..f8b8a2b1a959 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -8297,7 +8297,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 	rc = bnxt_trim_rings(bp, &rx_rings, &hwr.tx, hwr.cp, sh);
 	if (bp->flags & BNXT_FLAG_AGG_RINGS)
 		hwr.rx = rx_rings << 1;
-	tx_cp = bnxt_num_tx_to_cp(bp, hwr.tx);
+	tx_cp = bnxt_num_tx_to_cp(bp, hwr.tx, bp->tx_nr_rings_xdp, rx_rings);
 	hwr.cp = sh ? max_t(int, tx_cp, rx_rings) : tx_cp + rx_rings;
 	if (hwr.tx != bp->tx_nr_rings) {
 		netdev_warn(bp->dev,
@@ -11470,27 +11470,24 @@ static int __bnxt_num_tx_to_cp(struct bnxt *bp, int tx, int tx_sets, int tx_xdp)
 	return (tx - tx_xdp) / tx_sets + tx_xdp;
 }
 
-int bnxt_num_tx_to_cp(struct bnxt *bp, int tx)
+int bnxt_num_tx_to_cp(struct bnxt *bp, int tx, int tx_xdp, int rx)
 {
-	int tcs = bp->num_tc;
+	int tcs = bp->num_tc ? bp->num_tc : 1;
 
-	if (!tcs)
-		tcs = 1;
-	return __bnxt_num_tx_to_cp(bp, tx, tcs, bp->tx_nr_rings_xdp);
+	return __bnxt_num_tx_to_cp(bp, tx, tcs, tx_xdp);
 }
 
-static int bnxt_num_cp_to_tx(struct bnxt *bp, int tx_cp)
+static int bnxt_num_cp_to_tx(struct bnxt *bp, int tx_cp, int tx_xdp, int rx)
 {
-	int tcs = bp->num_tc;
+	int tcs = bp->num_tc ? bp->num_tc : 1;
 
-	return (tx_cp - bp->tx_nr_rings_xdp) * tcs +
-	       bp->tx_nr_rings_xdp;
+	return (tx_cp - tx_xdp) * tcs + tx_xdp;
 }
 
 static int bnxt_trim_rings(struct bnxt *bp, int *rx, int *tx, int max,
 			   bool sh)
 {
-	int tx_cp = bnxt_num_tx_to_cp(bp, *tx);
+	int tx_cp = bnxt_num_tx_to_cp(bp, *tx, bp->tx_nr_rings_xdp, *rx);
 
 	if (tx_cp != *tx) {
 		int tx_saved = tx_cp, rc;
@@ -11499,7 +11496,8 @@ static int bnxt_trim_rings(struct bnxt *bp, int *rx, int *tx, int max,
 		if (rc)
 			return rc;
 		if (tx_cp != tx_saved)
-			*tx = bnxt_num_cp_to_tx(bp, tx_cp);
+			*tx = bnxt_num_cp_to_tx(bp, tx_cp, bp->tx_nr_rings_xdp,
+						*rx);
 		return 0;
 	}
 	return __bnxt_trim_rings(bp, rx, tx, max, sh);
@@ -11724,7 +11722,8 @@ static int bnxt_init_int_mode(struct bnxt *bp)
 	if (rc)
 		goto msix_setup_exit;
 
-	tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings);
+	tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings, bp->tx_nr_rings_xdp,
+				  bp->rx_nr_rings);
 	bp->cp_nr_rings = (min == 1) ?
 			  max_t(int, tx_cp, bp->rx_nr_rings) :
 			  tx_cp + bp->rx_nr_rings;
@@ -15929,7 +15928,8 @@ static int bnxt_change_mtu(struct net_device *dev, int new_mtu)
 
 void bnxt_set_cp_rings(struct bnxt *bp, bool sh)
 {
-	int tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings);
+	int tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings, bp->tx_nr_rings_xdp,
+				      bp->rx_nr_rings);
 
 	bp->cp_nr_rings = sh ? max_t(int, tx_cp, bp->rx_nr_rings) :
 			       tx_cp + bp->rx_nr_rings;
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index 77314f53fc7f..5ba105014822 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -3030,7 +3030,7 @@ int bnxt_hwrm_set_coal(struct bnxt *);
 size_t bnxt_copy_ctx_mem(struct bnxt *bp, struct bnxt_ctx_mem_type *ctxm,
 			 void *buf, size_t offset);
 void bnxt_free_ctx_mem(struct bnxt *bp, bool force);
-int bnxt_num_tx_to_cp(struct bnxt *bp, int tx);
+int bnxt_num_tx_to_cp(struct bnxt *bp, int tx, int tx_xdp, int rx);
 unsigned int bnxt_get_max_func_stat_ctxs(struct bnxt *bp);
 unsigned int bnxt_get_avail_stat_ctxs_for_en(struct bnxt *bp);
 unsigned int bnxt_get_max_func_cp_rings(struct bnxt *bp);
-- 
2.51.0

