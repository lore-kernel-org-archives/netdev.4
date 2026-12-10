Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863032;
	b=uzPjEBNjzC6pDZ8SpTUID7Zide7LvBpYuOYpDy7h6c4HfX2DZ5xbIEMCkA3L+wjIPhUc
	 HDzpa3iAM3NTruSw1/sXFt2+xPcceHK47G9U6OfzdSzerN/ggy+2TkpIEkK4/I6fq773q
	 H0T8wfPHbFryN18zIsYSZoOfcFK9HrH9hAWSJqw7gDaG7930UhgJlG9hvq+Sz+MDINSoA
	 CmHTiIzDRzopkEVRlZ0eiM1br9QqzO3rTTz1y2uUf+UeB9993KqDir23ACybaQPOt68Qh
	 FEwfiDkQy+5qU9TIDLGoyyNJ1Ok/aPEvAB310wYzwC9XQVRLEbbW5XtYEEtcS6du8TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863032;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=qaphNEkth38AOHfZccLN/A6b9Dajn3e0P/HGZJOA2dw=;
	b=voABHnUMpVIAwRITmQ1ZrzrLntF9keDDHl4se4WZGaksxVmoTqawfwS7wAe9+1Ypjifc
	 CaPxyzlkGtn3mtLuX4ixvvLqyX6D1KPMqK6yNN7AwTHnQhbS/F6Y166eUNjl24Gug/H8d
	 NWNNgmddLyv57JRAlN9L7fJVM74qvQqXgRdP4ecXTSkcxfvuyy7K+BcWFmEy8Mqyb2WP/
	 RE7Glqo1dC1iszSOFH1UhxV4zmRQjZ77Vk3m60wqzxjs+9jwHlEG1WQNdv1sVqWWPGy1o
	 u2dj6/czVXcSfpwxA7QMr0GASHjC7J9on8EIZJyQoRmyDOojZCuf5uh2bvJLA2vhAWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IV0OAR+Y;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FDB606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IV0OAR+Y
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f0458cc9easo1221315ad.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863031; x=1797467831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaphNEkth38AOHfZccLN/A6b9Dajn3e0P/HGZJOA2dw=;
        b=OQMUdIcISXVNY0CH5z0j5FLNqCk6eLBk3szbjLVVM4R1OF1KZtRGspqDTID4nyHgGU
         xkMMRFfWChn3k1G+0aCFQsFBdbNWxqyZ0HfUj4oKdbKmDU6yCPO9sTzTexISBHgRCzFF
         m3GlYGhNXFMksV48blYT6B6qfhzRq+vOCBaYEdOKPmy46C2USH0BLDiuf1ZS6OQTxEbw
         IyOv2Vo+yYXPLjp0u4ULKOLCIbVArCUfiqdYmYWIa5Vu5GSLV0NcWyf2/HAbAZJanBvl
         5oSndH+tT7nesWWPTiKodDVk5TwK1+GkRJN9o8QNqxX2f+jYQy0J6VW+8+YgIrXOHmvu
         pXvg==
X-Gm-Message-State: AB4q+uHcKvUVL5IWHSDmNvwvwQh4qk/SStADGBH6rh+HoZOuk5WoMNo3
	JXBlWIylfUVnVe3lg9sPjMnFBjdM8TVmAFtEaV0sQRmacijYWuyfncZzHZBB8M2jkX5hQvWQ57l
	2/avanzpZLQpnGpNz0ZxazwdcdikHtTG1Q12HXCrq1t7l2JLoYwUIhBef+/j25L2vg7PKBvn+5o
	fVnCNtd0wDNMTn0pvQNCXuRaMfWt+399a3JOJ2xF4FtbmQiz4e1MnfXi0XWsB+x05CO7vuYlqDe
	EgZ+li8d6A=
X-Gm-Gg: AZFdTZcQi2GJasfMquE/B2WBw96adDOCtBGZ+jdyZzQo+R/FMeN4/DMcbbJNBZ1OSx6
	EcPIw8d7GqsAPdjA5mTddFvCAkFw9tl64UCRP3AjHUesRbHcTs3syY96aZTcFRy1dWwwr3QejAl
	tcA5iynQnmi7z9i1l+nMyFzKPfEUJxL11UMw3q7hHNIJ7eKEH3OXGErs9edG7/VhLy9Bepwkmb6
	02EnMXlmd1pga06mXma1ZLMaBx/2CaZN79cBKT+HRNMir/d1DzT4KZ6fdtAV2CIMk+CZx7FV6JU
	anXoMQPYs8eW200JsFM584Z6+2RaxNHkr6o61zJt7thzghHr2qst97DFge+NGltGyxRAjbH9nND
	2uNAOtOUxTAEixXjYqYzDZ7emJ8G/kpgJvTnPXqAt6UxuZpNBQ7PfTt3gdXQEouq+Zyj5s3BRBv
	fX3GN9bv3t8FUUjhP3FAuA+eJBn9hHhAfT3ku7YA==
X-Received: by 2002:a17:902:e546:b0:2f0:8c3f:b5a2 with SMTP id d9443c01a7336-2f42c55db65mr45279075ad.51.1796863031296;
        Wed, 09 Dec 2026 16:37:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c33dd61sm1420395ad.6.2026.12.09.16.37.10
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 16:37:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so111386eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796863029; x=1797467829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qaphNEkth38AOHfZccLN/A6b9Dajn3e0P/HGZJOA2dw=;
        b=IV0OAR+Yo6FQ2MrgPyOCDJd6jChGxPH7k9Dgoc59QTV7YY0QDJgfpYZhhdDF0kRtpc
         /hqypT1UAuFTSVtkactrZs3n+8qrEZ3ck2+O7FRcnDDA2YeYupBjy0JvpCIeb572w6Xp
         Mmj+i+IoiI1pAuk3sLap1CeyfdBjdjEa4tW9U=
X-Received: by 2002:a05:7300:d08a:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389bc360629mr3990944eec.12.1796863029022;
        Wed, 09 Dec 2026 16:37:09 -0800 (PST)
X-Received: by 2002:a05:7300:d08a:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389bc360629mr3990914eec.12.1796863028113;
        Wed, 09 Dec 2026 16:37:08 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm13042708eec.21.2026.12.09.16.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:37:07 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v6 06/10] bnxt_en: Reinit IRQ when configuring LRO/GRO/HDS
Date: Wed,  9 Dec 2026 16:35:48 -0800
Message-ID: <20261210003552.3501459-7-michael.chan@broadcom.com>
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

When configuring LRO/GRO/HDS, a new set of RX Aggregation rings may be
required.  It is possible that the FW cannot grant the desired number
of Agg rings, causing the driver to reduce the number of ethtool
channels to adjust.  This means that the number of IRQs/NAPIs may
change and we must set irq_re_init to true to make that work.  Without
this patch, when the driver is eventually shutdown, some unused NAPIs
and IRQs may not be properly unregistered before we free the memory
block if the rings have shrunk.

Fixes: 87c8f8496a05 ("bnxt_en: add support for tcp-data-split ethtool command")
Fixes: 674f50a5b026 ("bnxt_en: Implement new method to reserve rings.")
Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c         | 11 ++++++++---
 drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c | 10 ++++++++--
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 44e12cc888b6..bbef477d9bd5 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -14233,10 +14233,11 @@ static int bnxt_set_features(struct net_device *dev, netdev_features_t features)
 {
 	bool update_tpa = false, update_ntuple = false;
 	struct bnxt *bp = netdev_priv(dev);
+	bool irq_re_init = false;
 	u32 flags = bp->flags;
+	bool re_init = false;
 	u32 changes;
 	int rc = 0;
-	bool re_init = false;
 
 	bp->tx_wake_thresh = max_t(int, bp->tx_ring_size / 2,
 				   bnxt_min_tx_desc_cnt(bp, features));
@@ -14263,8 +14264,12 @@ static int bnxt_set_features(struct net_device *dev, netdev_features_t features)
 		update_tpa = true;
 		if ((bp->flags & BNXT_FLAG_TPA) == 0 ||
 		    (flags & BNXT_FLAG_TPA) == 0 ||
-		    (bp->flags & BNXT_FLAG_CHIP_P5_PLUS))
+		    (bp->flags & BNXT_FLAG_CHIP_P5_PLUS)) {
 			re_init = true;
+			if (!(bp->flags & BNXT_FLAG_AGG_RINGS) &&
+			    (flags & BNXT_FLAG_AGG_RINGS))
+				irq_re_init = true;
+		}
 	}
 
 	if (changes & ~BNXT_FLAG_TPA)
@@ -14287,7 +14292,7 @@ static int bnxt_set_features(struct net_device *dev, netdev_features_t features)
 			return bnxt_reinit_features(bp, true, false, flags, update_tpa);
 
 		if (re_init)
-			return bnxt_reinit_features(bp, false, false, flags, update_tpa);
+			return bnxt_reinit_features(bp, irq_re_init, false, flags, update_tpa);
 
 		if (update_tpa) {
 			bp->flags = flags;
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c b/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c
index ef4bea4a0f8c..0739cd80a966 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt_ethtool.c
@@ -853,6 +853,7 @@ static int bnxt_set_ringparam(struct net_device *dev,
 {
 	u8 tcp_data_split = kernel_ering->tcp_data_split;
 	struct bnxt *bp = netdev_priv(dev);
+	bool irq_re_init = false;
 	u8 hds_config_mod;
 	int rc;
 
@@ -876,8 +877,13 @@ static int bnxt_set_ringparam(struct net_device *dev,
 		return -EINVAL;
 	}
 
+	if (hds_config_mod &&
+	    tcp_data_split == ETHTOOL_TCP_DATA_SPLIT_ENABLED &&
+	    !(bp->flags & BNXT_FLAG_AGG_RINGS))
+		irq_re_init = true;
+
 	if (netif_running(dev))
-		bnxt_close_nic(bp, false, false);
+		bnxt_close_nic(bp, irq_re_init, false);
 
 	if (hds_config_mod) {
 		if (tcp_data_split == ETHTOOL_TCP_DATA_SPLIT_ENABLED)
@@ -891,7 +897,7 @@ static int bnxt_set_ringparam(struct net_device *dev,
 	bnxt_set_ring_params(bp);
 
 	if (netif_running(dev)) {
-		rc = bnxt_open_nic(bp, false, false);
+		rc = bnxt_open_nic(bp, irq_re_init, false);
 		if (rc)
 			return rc;
 	}
-- 
2.51.0

