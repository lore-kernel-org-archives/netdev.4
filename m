Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447391;
	b=CmTN+YUUabNwuuFHzITPTR2qWYu8M+OSsbGcSf7qNyOReessX3Qd+F586KTZMlLw9WKH
	 LlBJTxjmeDVkmbBS2sdmakTQCUWjU/ngswIIQvQCAo3OxKr78V2S8eFtvWFm1sj05dqX8
	 RYps/xtMybvi9MXkcrIem0Jejtl82IQfPsRN3rUrZxy0AovM0si+Zqqr1dD1AxkQNeTRD
	 U8O88UHXNP0h4OtOjQfKAQTph3aqP/vp0uIP1FXZLDT8teBh/2kSwJeHE75lSC+V6PlpZ
	 xXhabJzKa58drEKeheN86bjGRBBvPoR8fRRidf89A12qNWmXN0XCewVQCySBVEOIhjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+j5g/HXB4KfZUplskat4PK5PhICPpX24o9LkPqSM1VU=;
	b=pPPzDdURSPRixmsWWgIf6xuJRcssEkOelEqTr5iZ0i2CoC8TyjK/5EzYEKvZToGpCtmX
	 E4nCMNSun9szwyPzcQZ2zC4Rs71igqr7jjlLtu0aIsLX+QLOkqe8hzb5QKTldCQnWDyu5
	 9zz9N5i+aBXXe4XGPcKWTIvf5lnkt31mTBs30CRwa7ZX2kP49Skb/kMis3EfhVWRqCVjV
	 RZ7keiBekXyQHgGCbh+TF3Sfmoo/VNRdE4ZsVSebJerCRHb6xr6n8H7wpCizlEAcRGBVq
	 TIuff0O9SWA12Wh+OLMHWzEbgjDpGF/VsHlYI4XLC2FQZXG/p/B9HO3IjdlDu27YzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NxNmyJ+2;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE991606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE991606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NxNmyJ+2
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f052ae3c86so13096875ad.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447390; x=1798052190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+j5g/HXB4KfZUplskat4PK5PhICPpX24o9LkPqSM1VU=;
        b=NxNmyJ+2LUGqLUPixVc1ZbbeMMYLT7Y6jTyvfA5WBZDihOZRYrxGzcsiq5X7fXLUsY
         4X/kff1+D3Fkj1qhQbvcfJREPAcUd8iHMPjxuoIWbieIFuKBJSZFch0UO1tfvSZn/Tap
         Fikm21xHTZQDh9KZiQ5a4Pv8my4JRbUZig+R57DY6XUc0JPdWNmc8FJakkymaJ81mp2e
         BTVqq3Snqnt9fxCyF+ZOun6pVR6enng+4gcMAOA95WpnyG5dbDmbKlk3DBIpP/bn/SQQ
         wrsEgDP3JrFk4EQnrs4lyFyOlX9h4iC0MzEMhNoOBtTxvLZ8OkU7nS5fWGo4LAKNGL7k
         wXtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447390; x=1798052190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+j5g/HXB4KfZUplskat4PK5PhICPpX24o9LkPqSM1VU=;
        b=v/YzwUXPNSmAsl6zrJmWj4npQfgVjROls/kPWeAr7Ptar39BbxxI519Wup5Mzhs37r
         x7fcHwBPGhtotITb4n29iAJJPUdPZSuvrWwLWXYGUx6bKaAMtMS3AE2tngyBFB74u5sb
         PcKX048pKCROuyeGkOyjmBcCtT4c+n7EzIx9RCs7xnXiPZQquOIc1JAS1oE89jFYxrKg
         GjbfhRSRX/+FghYXT/ERHE2ye/NffYD4uFpzhZRKS/wg18StBUq7w38mqIW0ULMHyylP
         yQtPTOUEzD8kaylV5uJBoP/h4YMyfXWQguo78DbZG5QYXvOap1MX5KaagnfCKr+bL2qE
         q/6A==
X-Forwarded-Encrypted: i=1; AL+hErH/q3u4REp3Xz29K+rvi04MsqgMOFOPw9CQC56B10+j6uZDd7MxYm4xTzMIUuzONIDG28xgYqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFIXYYvH1HsjYS6dpad3BP851nj0KFWMfg6Rv6hETcdFjgiXHA
	MSzMpU08k8mp1nl2nm/7JIDjyC1LogAWqEYExXP8qfNkeiS0FYPJhaXFelTdS3NDmDM=
X-Gm-Gg: AZFdTZc6fVcQL6Kuz+BGCNtkm1SsVmAv/tS6fLFrWD8+mE1N7yHrjjf1Pxdm6pJPDYr
	JIkPefB5wfAU4dZzpkMSq7v1bQGJxw80hJSzlXq9nY0GNpOWLU/zbz66Hg2aFEmh6INMxXuJg60
	mpJfbyuM5zfTLPVAeSW+CVW/1qdi/YsF6DEK7WTNsS/2ECSMrlpXLctZYxDEoXIfWzKTg8x5gD+
	Vy4ROhq6DqkwAixgw7jPTLq6BTqC0lLzMrTqYNE8VXNwHjO0NBwQjBieoFH/PUOnfskQfaUKnAN
	O0BtxklqqCW+08stWz9SqPhyGkyA75hd1nGd4uP1OQNlHJTe4wxPEiFni0RLuExlQ9p88znzp8b
	MOVIOUmCfBKEf8cFExaHcxJ2Hro3s+zjPlXJIvVhT+djvIRDJzMaHzPs63g/Lq0dKg+hyeo8DH0
	UFf2j1+f+HJ2Gdbbs/5v5CPjcX7gecFpqGsvxWVe4MEdDO6i6//nN9J+IqkvizY9sHgGmvF5Hdj
	YVfKanzV+3z84Uy9X64eSfCY7cFA4FQxM+LiNBpOsgMPyz8n8/4cGaEMAU3UMhm8LEqulOl3snK
	RU+MYtYgMYSSjB+WYq1ww3IILDICnWw+xW41YWYcZuhU+7fq7Xmt2Yu61riyo30b+OWEPnyD6WI
	oYvdMG4r2ACBSbQ==
X-Received: by 2002:a17:903:228a:b0:2f5:1af0:36f5 with SMTP id d9443c01a7336-2f52121eabemr33606985ad.15.1797447390055;
        Wed, 16 Dec 2026 10:56:30 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:29 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 6/9] igc: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:19 -0800
Message-ID: <20261216185622.5655-7-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If igc_xdp_init_tx_descriptor() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: fc9df2a0b520 ("igc: Enable RX via AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..2afcf31af695 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -2487,6 +2487,7 @@ struct igc_ring *igc_get_tx_ring(struct igc_adapter *adapter, int cpu)
 
 static int igc_xdp_xmit_back(struct igc_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct netdev_queue *nq;
@@ -2504,6 +2505,11 @@ static int igc_xdp_xmit_back(struct igc_adapter *adapter, struct xdp_buff *xdp)
 	txq_trans_cond_update(nq);
 	res = igc_xdp_init_tx_descriptor(ring, xdpf);
 	__netif_tx_unlock(nq);
+
+	/* With zero-copy, xdpf is a copy and the XSK buff is already released */
+	if (unlikely(res) && zc)
+		xdp_return_frame(xdpf);
+
 	return res;
 }
 
-- 
2.47.3

