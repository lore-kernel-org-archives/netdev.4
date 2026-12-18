Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567465;
	b=GvRvvVHLeu+wqSMQxOoIqlYVhIvRZqjTxr24Tfxm19Ce8zTiAWpuZS1rdWXQVhFzeRqO
	 rSP5CUigDX1wXcMcn3ZsP1vXbXzy0Q+sXm1Eehl4xdpOgdrZuUKwaDqM2mkPorxE9ZzvN
	 IiRoF08q1ngv7DQFGropNOgOD5NsCtP8PBeOwbrRhA9t7Az/jwf/2jP7jI64LSFnaWEwL
	 iJjqrk0UaKyOyASCfTvMiWxfyr4pKTz1/zKCKRuaZqi4mc1zmVCQ2RNrXtvfUT/9IRVBx
	 JgqkBnllf2Ue3ozP3RV9tO1QL/f6PmMjEOUj5XyzeA7fBIVTEUkbq5cPq+2E57oPkdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567465;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Wj7cdQu5Him8Yx3gvfave5vcMX8eR2VOuU7qb8k6HcE=;
	b=qBBX3rjWTgMFS+hjCjQaff6YCVDDagzXAGctLRf02hOrVuCfH2ZTF8rtTp60b6KpcTZ8
	 0iqKJ+QwiD2mOZz55n3pQriBXGf3J+WV4JveY0pGMNp47vWLsNUaUCzbvlqHrSbEbv6kY
	 Xxj+HSsUdaySWJcgbjnryXa2d+rrEsjAqyBS/OI8yeqk9nlmyB+LKrbzS5XiUS9snBxZ1
	 OtAICIggQ/6d0iqN9ZOAv6vOMScbix5UBwo2tIr7M4jKAFrKIGQlhhReMQYctlAUl2fnK
	 3jjytax0ZdW/Hku0xkbWvXdXpV1bXPlXucH3kj3siWGuVLOdmZhrOc+pq6grsOz9qJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="NiupKlI/";
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4445606A334
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4445606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NiupKlI/
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-387486ad5abso2597977eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567464; x=1798172264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wj7cdQu5Him8Yx3gvfave5vcMX8eR2VOuU7qb8k6HcE=;
        b=rBLZCThhz96qlYRWX8NCW5ZtEmX7FOSHr8j2iRlB5sH/FrO0biPUXJX8+XB3jOoqVY
         RPK+XgTP6ko5ogBgeitE5vgm7GXknpMaUQj23Os6A3kFWNHTJaI2MZ1+wenQKLBb6eab
         KFLvDEysJn+vY2kfMp8YidbN8Q+XD67Zi+MHDxVcRB67tdNXq4a0Db0CTs/c86gfUoWE
         XHPfPPgiS4Lc4T0jN1F/weoYOzZJMOOD4j4ws9TcZNOemyktAfkdEfQs6+dXV1I9QfUJ
         erIgjgm63EHABAFlwEJcflf7qYffcnEHwUfe1A42ubkcuj4B/bCAy2YTchObQ2xiWPQh
         Efyw==
X-Gm-Message-State: AB4q+uFuZ/f2EQq2s3O2vwsmVbQ9HcKAE4kdDnhHhEaKhWkHe7LEjSU5
	boTrwqmUwdeIQ3QwT+AwRJE5/i7qScCOrddfZhx1VnpmF0A7keHMw6xrSrmNMUTPsAMuqFCpUnj
	2Wcg5OXcXiLFeErbYsnp4Ewj4RDnfRQjm6b9mL6hnVhA4uBeUfKXmxkWAkE8jUPB9kzgYHazvEz
	DkO+I36AaFXRuWrT/pTmIuNHeqYG1ip9oJUNOEizZLmiKRydqudX/ssfJE//CszSwxoaxcW3Euw
	0LDoHamX7Q=
X-Gm-Gg: AZFdTZemCgwN6b+4BtbTCYp4hW3td6apI2gSxv4PfFutlxZRbyqcQc6LyT98hC0wQYM
	YT3yPvyR23YZu+4Kd98AOaaxIPIirV0JjYHzBoKGni9aKUapAyHyBN+Hvf8Bsf0fAaVWUlL6VQe
	Z4SOqGP186lz22bYqn3dcAzHqU/TCyMXlJCGUcmu0NavfeJWIBi1nALexrmvi4qFVWyGA74GUWo
	Tm7RN8wZ6z7Tdag7K6v+HrB8Jk0UbBxQl+OUfa86cRG0MvU1ahX4FG/S0erFNBOfwxHRt2AwLFJ
	SVjycyuypUnp5rsJUFndlKSUSVd5Uz5A33hVqJn0GUVjfvTYnhpiIKwkI+x4H1C8q400fbXtYGD
	hJjgEuKEFJkqiFvNVEShCEkAeHWBrxnZvrGDYpvKpz8lamR2qh2vPzVNBxY6UV6SWK64E8gG1dL
	APV2xgKJJj0gOOLXVa9e1adSyMAJ1X046r9S/nVGtJcrYMCw==
X-Received: by 2002:a05:7300:cb82:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-38a84d94131mr1000883eec.25.1797567463625;
        Thu, 17 Dec 2026 20:17:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a419e1626sm1082013eec.28.2026.12.17.20.17.42
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1769471eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567462; x=1798172262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wj7cdQu5Him8Yx3gvfave5vcMX8eR2VOuU7qb8k6HcE=;
        b=NiupKlI/BMw5lyXC0zIZNeet932EXxkggoKQrP/lhLu8nKfgaEtvbctxsqybdThw5+
         ihgbi+1Qm4u8W0L7qlCGmZMFLNEuoiQ0v6DLNKxngUTy5qVM6e/OYs/NJWq+95DMVJPY
         Y3GgVdeCdSUf7Sz923C+WDcwsS7XkwVH4jlx4=
X-Received: by 2002:a05:701b:465f:20b0:1b5:5915:bb34 with SMTP id a92af1059eb24-1be93aa597fmr798595c88.4.1797567461730;
        Thu, 17 Dec 2026 20:17:41 -0800 (PST)
X-Received: by 2002:a05:701b:465f:20b0:1b5:5915:bb34 with SMTP id a92af1059eb24-1be93aa597fmr798576c88.4.1797567461118;
        Thu, 17 Dec 2026 20:17:41 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:40 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 10/13] bnxt_en: Refactor bnxt_num_cp_to_tx()/bnxt_num_tx_to_cp() helpers
Date: Thu, 17 Dec 2026 20:16:42 -0800
Message-ID: <20261218041645.3889945-11-michael.chan@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218041645.3889945-1-michael.chan@broadcom.com>
References: <20261218041645.3889945-1-michael.chan@broadcom.com>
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
change in behavior.  The rx parameter is unused until a later patch
in this series uses it to clamp the XDP rings.  The callers now pass
in the correct rx value for this purpose.

To be consistent in bnxt_num_cp_to_tx(), tcs is now correctly set to 1
when bp->num_tc is 0.  This fix is for correctness and is unreachable
today.

Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
v8:
Fix the commit message wording about the rx parameter.

v7:
https://lore.kernel.org/netdev/20261214113203.3711275-11-michael.chan@broadcom.com/
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 28 +++++++++++------------
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |  2 +-
 2 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 553f91158a6a..b6f314624813 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -8304,7 +8304,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 	rc = bnxt_trim_rings(bp, &rx_rings, &hwr.tx, hwr.cp, sh);
 	if (bp->flags & BNXT_FLAG_AGG_RINGS)
 		hwr.rx = rx_rings << 1;
-	tx_cp = bnxt_num_tx_to_cp(bp, hwr.tx);
+	tx_cp = bnxt_num_tx_to_cp(bp, hwr.tx, bp->tx_nr_rings_xdp, rx_rings);
 	hwr.cp = sh ? max_t(int, tx_cp, rx_rings) : tx_cp + rx_rings;
 	if (hwr.tx != bp->tx_nr_rings) {
 		netdev_warn(bp->dev,
@@ -11477,27 +11477,24 @@ static int __bnxt_num_tx_to_cp(struct bnxt *bp, int tx, int tx_sets, int tx_xdp)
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
@@ -11506,7 +11503,8 @@ static int bnxt_trim_rings(struct bnxt *bp, int *rx, int *tx, int max,
 		if (rc)
 			return rc;
 		if (tx_cp != tx_saved)
-			*tx = bnxt_num_cp_to_tx(bp, tx_cp);
+			*tx = bnxt_num_cp_to_tx(bp, tx_cp, bp->tx_nr_rings_xdp,
+						*rx);
 		return 0;
 	}
 	return __bnxt_trim_rings(bp, rx, tx, max, sh);
@@ -11731,7 +11729,8 @@ static int bnxt_init_int_mode(struct bnxt *bp)
 	if (rc)
 		goto msix_setup_exit;
 
-	tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings);
+	tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings, bp->tx_nr_rings_xdp,
+				  bp->rx_nr_rings);
 	bp->cp_nr_rings = (min == 1) ?
 			  max_t(int, tx_cp, bp->rx_nr_rings) :
 			  tx_cp + bp->rx_nr_rings;
@@ -15936,7 +15935,8 @@ static int bnxt_change_mtu(struct net_device *dev, int new_mtu)
 
 void bnxt_set_cp_rings(struct bnxt *bp, bool sh)
 {
-	int tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings);
+	int tx_cp = bnxt_num_tx_to_cp(bp, bp->tx_nr_rings, bp->tx_nr_rings_xdp,
+				      bp->rx_nr_rings);
 
 	bp->cp_nr_rings = sh ? max_t(int, tx_cp, bp->rx_nr_rings) :
 			       tx_cp + bp->rx_nr_rings;
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index dd747dec5c46..d686a516e592 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -3031,7 +3031,7 @@ int bnxt_hwrm_set_coal(struct bnxt *);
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

