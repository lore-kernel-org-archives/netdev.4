Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863035;
	b=O2PN2J/Et8ak7f9j01zkk7PBtU70hlKC7NUGynBfmH94vV+DNlrPp4nhtp6OpbPYWNgL
	 M1rglGl7m3hfcqRHHaKqyHvN5eVBgWKSQkjxHgTS7uKE7G9W+XJBH0Ci8YLGGt7n+mmFL
	 DhM7rxHuNbjDcd0qVh6JiuSqMUy8qgo3sOHtEZxNZT0s3Q+ZOiKQboKglo4rwD3xuYzJb
	 XT8EyJJCXxjWPanz1ylli6Zd4tEWZdV4+XsY7Tr4P0K7sL8RKZkmpNjMzwLGy+irmqlpn
	 E/mz6ulOzUOHVGYrOo+n4nzgNSHYWjtkF5B2hs55jtGOyft+/leXhsjCAdMkWs5gqGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863035;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=os36KOhH8x3tozRfUyGgCkqd/ii9B4wsd1m3gh1HNV0=;
	b=yya5vX5fdVvotTYlj5o/+Wz+gGjXtGU0QeDvlPDUo6Ryj0JjHGRAitll+A1Fc5TBuIng
	 1pIe23z0cZDq+26sEWm3c/NilEeclAsjR4aYHrPNUOVoXSrXi5l7x/jUb7g2D2LoRCBlP
	 KJpggwcd8J1lZp0cqlPQ0N6DCNYoW2YWAcniOX/WeYjQZ6UxGETesCMAK28khV7m6ifyy
	 eXvw5NC8j9rkgx/BETB5oq7wt9I0ewPiNUxHyc2pcylnrpsr9qNCRhmB9XMBs/g/vTmWe
	 07tTlEW+aIos15IOq8RtHCDfkJxcDJ/l32afNe+Ru+D2QmdJ/lobW0qP2nxyI1vNmyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IcxtCfHI;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B82D606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B82D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IcxtCfHI
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso594550a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863034; x=1797467834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=os36KOhH8x3tozRfUyGgCkqd/ii9B4wsd1m3gh1HNV0=;
        b=oT6Q+9cSmDzQSDLLd694smOADov9rjxny8JXiEIpDG4xSeri3mQ+SYwrawZ/yNyKnP
         YcPDMNafuxYIF8QHBwpyX+xnS0inVlkJumJ9fDgVme2qgIRFOrFh3b9So7LbbEz+Iu3w
         +SuSu8NhxMIaD5GRmQKcc7R2lcNt1W0sP8u4RMCG9Nfu5LoPf8w86F0+CMthb4/oWAKR
         kDUO7bloQOd/WOLSDXxnCnEHUX4EbXGOi0ge/16hwIhkIXXR5FoJAKZug161oAPpif9X
         coksRU/GuLKFrPoUinw7QPbaMWAxa8IAOYWtZEq7FVKNwn9hW5xaXIH84N2oo7619Bbf
         WMXw==
X-Gm-Message-State: AB4q+uGD0vZrwsltpjiiJvUGSbxWzqx7YXXQpeSqvr/j+AAs4Mhr/Brm
	IRiG8mJqp3lr3CF50S1VWAT/PX0S/AUlo5mmwMojgecuxgga9JZ0wHczcwj/z1B8IxXfpUgvsOm
	en8Bz7qN+VK637poxIak15Vmi+rtftZimUI6NOsW4pc9BvuUCgxQD9DMcPnQkVGffXfHRhqFL9C
	LIKogVc4KjrMQ45P0yxkoX0nfAexns9QU7YhBRvZt9n6iV58boZGIzhGET3k0x+pblomhTevzsI
	Tmwi4+BSW4=
X-Gm-Gg: AZFdTZe84U5ClwLGCwvp7diLm/OgAK+vikQl70XRAtRmUIIJmY1BIout+lnRG80nIo+
	dPO3NMVK8DcC9ZkaSIYMc0ybtXaoCfC0TJhzzn9T5PL9hJGeipTcVUswYxZMWQwHrBI+PK32LKh
	iVJfV8H0UE5CrHWbQNFW0g09AchN3f65CiLPnL1BH9QuCr4zE/3y6kBp9Fc4hxdUVwzeOU8/EUO
	mcHjd1e6j0XkjWjIEOI5Il1TPncc1rpFB63w/QPjcC9yj7qDtJ/kazbYfAO2sYs2DJK/v7gmU8+
	0EOT/5WiBj/z2TdLJVaaR9uaMC2JGpomHuWNiUWz3FMP5N9y73E7zfsDcKMh7WceRKQJc+gs/b9
	TZtmeQffeTzXJpUM+ImTYDETVdPJcdztXWQrNIDL3TBCUgI5HtQ8UjEMTyaKEc0Gx0RYwSVaGv4
	lglMY3sD/JS/6o5iW02tpBj0vTB9tlQMlEajg=
X-Received: by 2002:a17:90b:4b8b:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b86f70ced6mr4097547a91.53.1796863034281;
        Wed, 09 Dec 2026 16:37:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89d45c463sm583555a91.3.2026.12.09.16.37.13
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 16:37:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso2380602eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796863032; x=1797467832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=os36KOhH8x3tozRfUyGgCkqd/ii9B4wsd1m3gh1HNV0=;
        b=IcxtCfHIKL1xzk0NaAlUJpZ6BJ5Zq2lV1KSJ7SdhRYSQ+rbIG5kEoF20GwrcQfzhVQ
         tXW/0r/4pqjT5l+FlQP+hmYVgee5AuTmzw3kxuToiTOU01SWWWovzpJtIUKkPR6X6Z+0
         Fzsu1DMFlyarGc0FX8GYl6/PF9rsi3Kk0n8fQ=
X-Received: by 2002:a05:693c:69da:b0:387:5b34:9388 with SMTP id 5a478bee46e88-389bc666621mr4075970eec.40.1796863032246;
        Wed, 09 Dec 2026 16:37:12 -0800 (PST)
X-Received: by 2002:a05:693c:69da:b0:387:5b34:9388 with SMTP id 5a478bee46e88-389bc666621mr4075942eec.40.1796863031573;
        Wed, 09 Dec 2026 16:37:11 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm13042708eec.21.2026.12.09.16.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:37:11 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v6 08/10] bnxt_en: Refactor bnxt_num_cp_to_tx()/bnxt_num_tx_to_cp() helpers
Date: Wed,  9 Dec 2026 16:35:50 -0800
Message-ID: <20261210003552.3501459-9-michael.chan@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210003552.3501459-1-michael.chan@broadcom.com>
References: <20261210003552.3501459-1-michael.chan@broadcom.com>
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
index 59b83d086775..423884d7a58e 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -8186,7 +8186,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp)
 	rc = bnxt_trim_rings(bp, &rx_rings, &hwr.tx, hwr.cp, sh);
 	if (bp->flags & BNXT_FLAG_AGG_RINGS)
 		hwr.rx = rx_rings << 1;
-	tx_cp = bnxt_num_tx_to_cp(bp, hwr.tx);
+	tx_cp = bnxt_num_tx_to_cp(bp, hwr.tx, bp->tx_nr_rings_xdp, rx_rings);
 	hwr.cp = sh ? max_t(int, tx_cp, rx_rings) : tx_cp + rx_rings;
 	if (hwr.tx != bp->tx_nr_rings) {
 		netdev_warn(bp->dev,
@@ -11356,27 +11356,24 @@ static int __bnxt_num_tx_to_cp(struct bnxt *bp, int tx, int tx_sets, int tx_xdp)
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
@@ -11385,7 +11382,8 @@ static int bnxt_trim_rings(struct bnxt *bp, int *rx, int *tx, int max,
 		if (rc)
 			return rc;
 		if (tx_cp != tx_saved)
-			*tx = bnxt_num_cp_to_tx(bp, tx_cp);
+			*tx = bnxt_num_cp_to_tx(bp, tx_cp, bp->tx_nr_rings_xdp,
+						*rx);
 		return 0;
 	}
 	return __bnxt_trim_rings(bp, rx, tx, max, sh);
@@ -11610,7 +11608,8 @@ static int bnxt_init_int_mode(struct bnxt *bp)
 	if (rc)
 		goto msix_setup_exit;
 
-	tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings);
+	tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings, bp->tx_nr_rings_xdp,
+				  bp->rx_nr_rings);
 	bp->cp_nr_rings = (min == 1) ?
 			  max_t(int, tx_cp, bp->rx_nr_rings) :
 			  tx_cp + bp->rx_nr_rings;
@@ -15795,7 +15794,8 @@ static int bnxt_change_mtu(struct net_device *dev, int new_mtu)
 
 void bnxt_set_cp_rings(struct bnxt *bp, bool sh)
 {
-	int tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings);
+	int tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings, bp->tx_nr_rings_xdp,
+				      bp->rx_nr_rings);
 
 	bp->cp_nr_rings = sh ? max_t(int, tx_cp, bp->rx_nr_rings) :
 			       tx_cp + bp->rx_nr_rings;
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index 00992da536f7..0c8637f425ff 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -3015,7 +3015,7 @@ int bnxt_hwrm_set_coal(struct bnxt *);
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

