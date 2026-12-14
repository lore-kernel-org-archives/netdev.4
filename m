Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247989;
	b=2DYj8j3lLBOUTW2s4gyiCkvKHfc30gGkvwa/pB5XyD+MevSJDzYkDUmv6aDVxZlImH6m
	 i0rBAcRtgCcwX5u5EeyWEkGIs/PkL2R6C/65X+wcRSzfWbuzQ0ECHbIs3T/BqSBc8ccSd
	 aO1da1HSFPla5YmBy4m45JVEi+/toR20ic37I9S8pkdaRsUDkPK9ytNB0RIFD/PbsIpqB
	 aKUyzTl+J54dbcuqXoyvyto8EK3JAdfCeXOuGx/LnA8DUOthQLuD5YAWvls7Rt5Q8e1BC
	 0MQLgu5QGQHfwlRdKhJfPfPm3t+2pE3GZq60LnJXjOwI4M6JkQrRnmJtMIhY3/iefKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247989;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=EyINlUiFrWOlnz3Zpq9Wimc7L7aUuzuFqfU8s3pTtHM=;
	b=o3Rv5muo4ReshhT7HndP18VPKp01D8FKH7QO8Z7USoDu786DfJMghhY+C37T2vPWNwix
	 CozxDA/d+bi1e/cf3STsAZc1LpE+SCygn8rKlDHxjAkGGEiJ5z+fu27hjcYByO014jQjZ
	 nOKnQZ0RR/LPRV05qjNViGojB5Khy3+PVjasU1V/W92UJF9URJYy9etz2WmuSYJg5qkRI
	 zbAgajNjSlHgupSZLW2z9IJtruddezI47H1VtYzJsdxLjEOZqkbpcmndrjKYuUcrAEITV
	 32dcnpMhH2XRJNZbP+EChYPdTw6/FIBP+fR4ePrRV9NOUWB/C7cgNaUPUxWlBz5ji/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FCk0CU1j;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED32606A6A7
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED32606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FCk0CU1j
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ce1b586179dso622372a12.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247984; x=1797852784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyINlUiFrWOlnz3Zpq9Wimc7L7aUuzuFqfU8s3pTtHM=;
        b=D3Z40d1rtLpaVQ0DKpz/REJw0TJLVDwMx8h4Lt0SPLww9IXODqteE4UbFjYziV1qLy
         JzVVzKs12reCzZaowgFob391i7l7Rx6K+g9Y6HJjcaj5t5GE8BqxNvIgBPR9/yjPVDNP
         sSTTDl9HLUixjtbuRH6dc1au2Inmrg7NC1k5MyemZyIrlregzCjTQvySuMwlEkri6qBk
         DYFFY95Ns1vtjtpcyKbdB0FvFjhp/2zcbAloUfXntwfcpq5Bi3ErSgzT0zOtV1ZgzDYL
         DcyKa79XPePS4H1vWB1CWwEOxYnNeWKXgZRJKqCn5uJlkoAR4CsxQtbRoELhluMRRACa
         9W1Q==
X-Gm-Message-State: AB4q+uGFsd3BVhzSbJlNq7U6MSX8LnIERkhG6puw4zQXfT8ZEidbA2nD
	0clciJeB0z5OEeJ4IKBTkCFtE+D0jSimU6cfB/ITcB6NsZ7r9wrSel6gG/Em73vhjmkfeW2Utpo
	BQRvLVoZKsWEplz2c7ruJjLds4vRBauAS0Hh8mlL62fSlSaIzpH/V8428sXsRKwvp36CkZtFGeF
	iU1gTOwtXNKCQ07s6yskCs1KRFSyO9hwzu4+nbaF2Rc1+Xhej4FC0zgiFyC0ptOgEhDz9QHxjmV
	YW7RJDH+8I=
X-Gm-Gg: AZFdTZfKGBZeafm4V/jJZxZ3rul415oIjf5UXrYtxJSsoJ3QgrYO1X8nPtgSHgKHAOy
	1NhX1XAmESmQCR4YltZUp320LByUrl/hFAQgMVjExAGYFDB3DL/hs9+lZi/xgV6Waazpxj5uHfz
	oMcPupwGU5JlnTmvTbOOBUYqmbogbgFT60FbiCeJsgw+Rapl2Al8zp/CaK4vct4q4IrOFhtuiJx
	+joDncFeeXSI88bzxq4SNanSa3vDHcrFqYQVIA8hu2XZykjgpu/DoiNQxmuUzKnxkL3nfwis1rt
	io7SjUkjHLvVut1L4lTMGX0m7NYvXE1xIcyIE0SD6bH8p4zqv5viryHgKkrvlZx9AywFosaQx1T
	AIc3hXmQVXAv7CA02dAVTGhB9IotMdyWy/+SnNE/Ej47ydwYmwATlgOA9dyGZvharM4aVqYwOBd
	bMYAYZyv/Jg1iG8BSCraMom7zpsant3llR
X-Received: by 2002:a17:90b:1fc5:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b8dd5e4486mr3845936a91.2.1797247984257;
        Mon, 14 Dec 2026 03:33:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc3e4808sm3304375a91.4.2026.12.14.03.33.03
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:33:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so4032295eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247982; x=1797852782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyINlUiFrWOlnz3Zpq9Wimc7L7aUuzuFqfU8s3pTtHM=;
        b=FCk0CU1jQdSBZHdUMVRJXl7ZVZVmvQDJ8YwbXHbRX17Lt7CVr1TfbsyOcdWBGKrhdw
         QE7EvoA4VoIK+HqmEX5vjYxWRVTs8NwqZat6ceWZOGeTFEIYMTHN0dvbC4fGqKrUFpug
         fllrKFQrGX/gU6fCaglpau3JCZ/ifMDGBiXjY=
X-Received: by 2002:a05:7300:d706:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389f4bf0131mr9367164eec.3.1797247982230;
        Mon, 14 Dec 2026 03:33:02 -0800 (PST)
X-Received: by 2002:a05:7300:d706:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389f4bf0131mr9367119eec.3.1797247981496;
        Mon, 14 Dec 2026 03:33:01 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.32.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:00 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v7 07/13] bnxt_en: Reinit IRQ when configuring LRO/GRO/HDS
Date: Mon, 14 Dec 2026 03:31:57 -0800
Message-ID: <20261214113203.3711275-8-michael.chan@broadcom.com>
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
index e6485f1e49d9..acfe4b747584 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -14377,10 +14377,11 @@ static int bnxt_set_features(struct net_device *dev, netdev_features_t features)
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
@@ -14407,8 +14408,12 @@ static int bnxt_set_features(struct net_device *dev, netdev_features_t features)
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
@@ -14431,7 +14436,7 @@ static int bnxt_set_features(struct net_device *dev, netdev_features_t features)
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

