Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863029;
	b=HWzDdgEev0+JCsKdr0B6bROiHZJYIrpnbWAHf17mrL/uIBE1NZwBv3rVjN672ouHwStL
	 s4c1lhYo5mQlkxNc1UDS4cXrDpVzABWo3+qAAU0djQGlXZlvjoqYxh7EKci87SnGViJnR
	 ZIEs3+Ha1y3lvQ8g0zqUi0F9MZK0uo1q+YuoWxtvuXkGct1bbbDHMT7wuLfqkk7HELFbK
	 g/WUma2LjrfzBrR3dAS65SA/1/uoxlAno2O3Vn6undG0Ud5ETN8pwn1M2LWgdBQQ2w18/
	 1x8BC0AVZdROyZpHiIx7+EAUp3FoDMHSGHlH2LqtjMPWaBkJDB/gskqnuTD0FOJoFyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863029;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=sVryWov6rDnipV8r5labdwxFJEDN4eLXSKe1yfBrJg0=;
	b=l9OwiG8sLrr7LpyrY8KlthcZ/M7NWlEM4IB36zgpeSJMR09KSwRfr4Tu5cSVG/sqsL2g
	 TXZBTOfaKoPeJ0ozlD+1NOupeswYD7pPCR5C6YsN+66+sk058LCZ8K208BoJUm9L6w0bX
	 sjUae3ofCCS3+GFz0CDLyYuZV5bKLNcw1hYxgobRso2CGiXs9+CbkllrTldzQql4zBrwV
	 ktKTiy3oU+EpyiodSI0lY17yhnO8/HcxJl2F3xVFygeCJdRXskpNVC58hNanE3ij8o33E
	 msQzYe54PndbEuqGwuLaeXxeMQeGmgBeJZJfsvI7WfP4PnOij/PwywTuD6iBCDUJrwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U387W8Ha;
	arc=none smtp.remote-ip=209.85.219.99
Received: from mail-qv1-f99.google.com (mail-qv1-f99.google.com [209.85.219.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DC5606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DC5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U387W8Ha
Received: by mail-qv1-f99.google.com with SMTP id 6a1803df08f44-921d253bb28so641926d6.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863028; x=1797467828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sVryWov6rDnipV8r5labdwxFJEDN4eLXSKe1yfBrJg0=;
        b=bMNw4aIrRD0uMlaKS/UgMI42Acg59qBw5fXIRBHCFfhDee2cHeWuVJAJXEinJbz8c+
         nMUum8yGDedVIXisTXRd7JUEIV2Safb2oqb4+6Rq99kIuP//djncJ/8yBP5w8JvmQT3R
         ua2nFfyOaP9WVki6CXeTbga/YUttmB9UYdq2ukDmhV5BaKeTHEzKweYCCYe7g31bvGC+
         S9URpUrMjggj8F9CfPH2cPil0xI/PfzrjYehtFKiHi36dgHCCMSW3t9JNVlVSY55vSC0
         43eJma+2fPXfU/DYE6uWbotf3cfd3KHrXx5wYyuaxY8ohOsxftuMOI8qWnSua1GaCCV3
         C90A==
X-Gm-Message-State: AB4q+uE03YfCMiY8/2s3pMUKlHT4vxQVL6lIInA0PnzJVVjENTxCXs3T
	ILs8tGoxS8zkVrKm8wsB0LuUBJtLowln7LikGcjfNQWvUTjoDN5nFTAQjmQsHDWQZISpEX3xgF4
	fJFrkQZgR9A/LS0Zl6gMYg7qtGz+Qw/ac6zftaCUM2B314QcG8iIwxiFMbpDtLu2yhfV9DKlmym
	DLhc/EX00pX8GfMY5Nwxe0aI1TNknfUIDE0oQLmtWZFlZHnSSSFrsKqdbFdV5oLazNm2kftTmUd
	g7nBsB4HjQ=
X-Gm-Gg: AZFdTZck1HDfbQYGwZD4UrGRfvVKtd5ZsOgi+NPwXs3XFQ2KtOGPmTP8p0Hanu9UfS4
	H6SKjSo2Kf8uXsaEnrAhW/fHPoIs2DOR9469t1VWPkLijG6sEyUT4PI8hzLyyHH+OyJJHXGTEUH
	MbmSfikniXypmxRELaML4O9lastIe76K2cCjbRQc69xgdPyCXhq+vdxO9MzJngi+lgB8hoUvXs4
	fqTfX/YBxcQG31oegJC4FcCrCmExwYEtG/dGn+LbYkKL4nYgVPew22libvu2wrA4mxkzgmi27bX
	Zwk9BdeHAeHcGOlOZrpPGhTwpGUba4xa4itHFmdxwJJFwq28qWdlN0D9adDTjKJLVqybCyXRiI5
	pB+q49ZD7qc3Jv6pRKvdopt7E19ZLoVBppnwS47uc167gjedBg7HIxvHlfsYJ9/UYo/h8bBpgoB
	0aKUlUPdBTgEABdMe8ap/Eom7Kfu72xKvsTIA=
X-Received: by 2002:a05:6214:46a0:b0:921:d25f:bbbf with SMTP id 6a1803df08f44-923c36e6496mr70715806d6.12.1796863028204;
        Wed, 09 Dec 2026 16:37:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-923c306ced8sm346516d6.42.2026.12.09.16.37.07
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 16:37:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so66518eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796863027; x=1797467827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVryWov6rDnipV8r5labdwxFJEDN4eLXSKe1yfBrJg0=;
        b=U387W8HayH6lmbUx2CNqpOjlKQQNUB7MKX008YD+7/cz4zNmy/6veSfl8WIAAXefuU
         doqPYagyCuis9u/OIt9ux184BX5eMk7P8SL4cCd5IhDwAWK4nBY6l3PIlm7BYVeUBDJz
         6M1hh6pJ1XHEdiiTQou6n8XhIiN49VtZaNBHE=
X-Received: by 2002:a05:693c:83cc:20b0:387:4c40:b799 with SMTP id 5a478bee46e88-389bc5ec469mr4161756eec.39.1796863026531;
        Wed, 09 Dec 2026 16:37:06 -0800 (PST)
X-Received: by 2002:a05:693c:83cc:20b0:387:4c40:b799 with SMTP id 5a478bee46e88-389bc5ec469mr4161729eec.39.1796863025888;
        Wed, 09 Dec 2026 16:37:05 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm13042708eec.21.2026.12.09.16.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:37:04 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com,
	Joe Damato <joe@dama.to>
Subject: [PATCH net-next v6 04/10] bnxt_en: Refactor RSS table check logic
Date: Wed,  9 Dec 2026 16:35:46 -0800
Message-ID: <20261210003552.3501459-5-michael.chan@broadcom.com>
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

We have logic to see if we need to reset the user configured RSS
table for the default RSS context if the RX rings have changed
in __bnxt_reserve_rings().  Refactor this code into a helper that
will be used by other callers later in the patch series.  There is
no change in behavior.

Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Reviewed-by: Joe Damato <joe@dama.to>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 6593feacd6f5..b4b1d12a8d57 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -8193,6 +8193,20 @@ static bool bnxt_rings_ok(struct bnxt *bp, struct bnxt_hw_rings *hwr)
 	       hwr->stat && (hwr->cp_p5 || !(bp->flags & BNXT_FLAG_CHIP_P5_PLUS));
 }
 
+/* Check to see if we need to reset the user configured RSS table
+ * (default RSS context) because of change in RX rings from
+ * old_rx to new_rx.
+ */
+static void bnxt_check_rss_tbl_lost(struct bnxt *bp, int old_rx, int new_rx)
+{
+	if (netif_is_rxfh_configured(bp->dev) &&
+	    (bnxt_get_nr_rss_ctxs(bp, old_rx) !=
+	     bnxt_get_nr_rss_ctxs(bp, new_rx) ||
+	     bnxt_get_max_rss_ring(bp) >= new_rx)) {
+		ethtool_rxfh_indir_lost(bp->dev);
+	}
+}
+
 static int bnxt_get_avail_msix(struct bnxt *bp, int num);
 
 static int __bnxt_reserve_rings(struct bnxt *bp)
@@ -8282,12 +8296,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp)
 	if (rx_rings != bp->rx_nr_rings) {
 		netdev_warn(bp->dev, "Able to reserve only %d out of %d requested RX rings\n",
 			    rx_rings, bp->rx_nr_rings);
-		if (netif_is_rxfh_configured(bp->dev) &&
-		    (bnxt_get_nr_rss_ctxs(bp, bp->rx_nr_rings) !=
-		     bnxt_get_nr_rss_ctxs(bp, rx_rings) ||
-		     bnxt_get_max_rss_ring(bp) >= rx_rings)) {
-			ethtool_rxfh_indir_lost(bp->dev);
-		}
+		bnxt_check_rss_tbl_lost(bp, bp->rx_nr_rings, rx_rings);
 	}
 	bp->rx_nr_rings = rx_rings;
 	bp->cp_nr_rings = hwr.cp;
-- 
2.51.0

