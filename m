Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567461;
	b=gAO4s3C2LPPAbVEwK1+n33yDoDiQZgORVCDSrGORmO6A89UbofBBYjHJwOE75JgrxCZ9
	 HyDggQjJDtSUZtERM5tf85SfWMKlbmSDEakyvDJ6IC9grA93oZ1F+UqJcikab1Xl1LLam
	 cI2itqgZB0gszpRQQoVRPAZ2pzvdQqo1AP2wHkhz3mLLnNZddvSbEkhSrTjPhD/DjoXeV
	 qHIx2p4Nyd1h6H2VfzdlzEqvmkpToZ50YfL6JRJAdiqL3OyQstbH5W5Em1cnw3uPejj9S
	 tUuf5HQup3HAh7ydRwCJkDhinZvZ6kq6bhw8828oOH5aG1yhyWycmkcrAOtQM+a1M8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567461;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=EyINlUiFrWOlnz3Zpq9Wimc7L7aUuzuFqfU8s3pTtHM=;
	b=MHE3e0enlHfcGqpCM16kt0jT0Tgh0jnmG2UX/I4mtdSABEN95iuCjcDvai/kir1ljj5J
	 JpkYjSfiU8+8j805V9zx1p3IcNolp/htf3GL4gX+God7aWWePMGQq4lqDPjr9sWk24Lb5
	 CDd3ZHLoi8uOx7XxXq6kY3tlTpYQWC+L7XUAPefBGA5c+D0XpxgRoLCM3vXztg9NBCRWP
	 tYb/314D5R2H3ckRSTZzjdOdIq4zXJnTrh6EOUNocag80/vv7FDi+fU869GQGlBM1TYaJ
	 bvRWsSrZfXMH50eiy+KvK+CjzQhLZXLNzws5GSvWiKa3Tl+OqU58fJazhy4Zpu4z4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aerUw4Vj;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D034606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D034606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aerUw4Vj
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso108170a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567460; x=1798172260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyINlUiFrWOlnz3Zpq9Wimc7L7aUuzuFqfU8s3pTtHM=;
        b=VS4LC3c7waZRYmfnj4gR4AA7wz0bYxIBZYtjmocl4kQz6a8K8IHLOo72d3w81BLXY4
         NXZz96KV1ZSlbsUXwbZUb4NqgQ7kN0qB3BtCoANl9YYlsPSYPddPOEsfcyGcKZXjoCe5
         wJ/hrD9eml3Rn+IKDp8rTBHJaRMFIuDa6UeZt+EVP6DnSGA1E5HE6jZKPdaOV/hJXu8p
         +ZXjM5cob2F/K8gqclcGPr7+HNdOLWWT+8SJCxJpXVWxaqEe/2mGmXiWqupxFjlm68gh
         dMqX6e/LgyqMecdhNJssqfdWKLOFOjnwVT2KLB6OIcCl8QT0VoLY3Dty7UzaioAg6n5u
         aF4A==
X-Gm-Message-State: AB4q+uG8e32UnDAcclXC2gyVnqKxtVLD+BNSKMF2aaUCsVjLzTx8i6Da
	8mw4uGpVkA9hzGYnx4CKyL+RdVlT9mX1GY0tYspIq9SqCGKgI5Cig6/olGlLMeWtQfEsI0zD56A
	SKZBbxnY8nsd2R1/OuAJ9TPjRSKnWS9iboiypnDhurWUejAyhsYfO6Z79Fw+9jP+c7/RCYbpdCQ
	/akbcv9LZkweYE7zdgIwwwmqRN+SQIysCKTWQw/PCbINbI3fDtrKO1QvA1xHwGpnXZPtOP3PKxi
	TH/DUn1D4Q=
X-Gm-Gg: AZFdTZfA4Nm+UJcNiLutYUugAmmzonmHnZOi+dQwOJRtIrincdew3yZO1dXZODiKviY
	d/AL16N/eciiRNamXaGG+g4dkbLjTVDw74JjvmTudnZ/e6Sk/InE6Sp8MOK1Dxfpi67GqTaf3Kd
	0RC9BiywlhqIT6n87xf3W50bXr/YyKxHKhc9BSNi7ZJj4JD6p4Y/1tRSP/ttXChs4fKaD22yp7g
	uN0cuxqxui9oE1UE06aFPZBEv4XAPliUo9sAXzjg8GSO0Bq0oGhmjZcCCkGbg5GJDaTXbOvl/mc
	sxhYTC2YNWQvMB+LuE6NOdXfincKr9IxuCt6raHv+UfCffqtiiVI+ALHjHOuaS8UHr7uHjHQnAq
	cgZZ5ZXi0r3M9wxl7LAsw1zJHryE4KbQ6vGWQQLa0zCSrqM/mp1AVnjL0fz7zKY7b1QBvu0/s0p
	cSXMLOd4UyQIGbIDTNltAJrZDO7HRZt/GzgKNUi2YUb0R8CA==
X-Received: by 2002:a17:90b:1dcf:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b970007068mr2148801a91.12.1797567459631;
        Thu, 17 Dec 2026 20:17:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c58a283sm205737a91.2.2026.12.17.20.17.39
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b620482f7dso142447c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567457; x=1798172257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyINlUiFrWOlnz3Zpq9Wimc7L7aUuzuFqfU8s3pTtHM=;
        b=aerUw4VjJE7Jn6CKXAS/mG9f5czdtjHnoES7RwEk5KYsznNQRY90QnFGZfBXkj/+kr
         lQyP0qE/862ucIzSpS9gTgsrrf4LSzkja6MGVQK8BpvnUzZcm0CqCH7GNLv5dQ14I6gA
         4K6iL9LhkInqJ1o9bgdcGxaRhTdBl2Zs/mq/0=
X-Received: by 2002:a05:701b:4585:10b0:1be:6443:787c with SMTP id a92af1059eb24-1be6452bc35mr1060925c88.2.1797567457535;
        Thu, 17 Dec 2026 20:17:37 -0800 (PST)
X-Received: by 2002:a05:701b:4585:10b0:1be:6443:787c with SMTP id a92af1059eb24-1be6452bc35mr1060903c88.2.1797567456699;
        Thu, 17 Dec 2026 20:17:36 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:36 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 07/13] bnxt_en: Reinit IRQ when configuring LRO/GRO/HDS
Date: Thu, 17 Dec 2026 20:16:39 -0800
Message-ID: <20261218041645.3889945-8-michael.chan@broadcom.com>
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

