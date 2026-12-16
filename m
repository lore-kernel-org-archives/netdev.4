Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447390;
	b=a4Ues+inVpRa3c5xYXXJvh4Yw7A8rux6CQo9xigmmNE5iJTOljOdQ7opGbUr9ZQ1mwrd
	 1SEdC3NhFblXeTUp8v6DNUgwLhjpskJ6v9L+UpOqyfu95zxnhjr1wJnpCYVnZ6qgJs/Oq
	 nh47wpHouca8Seeg1xjtZP3Geig54lwiXK7RyvG9M4xeU3Le0GpiA3C3PSXlGfoaRrGGf
	 oa4qxbNn1IUgaZzBDroBd7uoG4KZVINk/oofRf0DGJamvU731CXADaOP9K29ucGgM567x
	 lvxsuIcRX3nK+3es3Y9WmvbsytYlGLVWsapHedf/YVgW/vW7TYmCG3CVq6pW8j/0IAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JbiDy7503N2j8aliU3XyFpj2jr6+QIkeW5MGNtoWYCY=;
	b=cEyvBcWj/21zfMxINN155igwW8QBKJtYyxHFunxcO52iLLWk+7oummnPmAJWvKs14FfB
	 koGxOoqiisY+rUPsrZBPyzMsZubWA5vptOEY8BQPvz6XRo3zqdxtXhfQQf8tnFsFKJ9Hq
	 tCMsv0Ozs8U4TUz/sOW5b04tYaK9wwo2/hjJI00zte9R/QzlBiG93F2wHZj1PoLW/YFMW
	 96aDT1uZ11CrlHh9lELy8eRV2hwU0iSYqycnz2ZpWKmjMa/38uW8NLRcreLaFbsh5gAHM
	 vJj52lfaRkIsuBP7CEBo16v2/EvJ3Tun6vTKZJ3szuKX80rkMr0I90CfUbf6DfhcCsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b="jS/VSBVt";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086D7606A69B
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 086D7606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=jS/VSBVt
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f47a869962so11055255ad.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447389; x=1798052189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JbiDy7503N2j8aliU3XyFpj2jr6+QIkeW5MGNtoWYCY=;
        b=jS/VSBVtxcKfyQxVYHXWjhPCaKe0snY0rBFzakP+/7zuB3cHRll1HuYkB5RUz//xj/
         Xw/H8x012Mupr8YmsqIpLzBU4pZQEtYn0vorDwnFZ/2aKvreU0mzz3ajDHUmQcfYnGO7
         +RYBl7t1LFWRakCJ2v34ZhSi8MvmpyGupWeTJhD9lwCLWDl4gFLoh3MUnOi1gQfv4zbG
         JO5BOZjwLeN/Lbik92EUkKaRyZhaWuOBubMT6MpuYm7E8nlNKWDJcO1pwGWid73/5VjM
         6scDNSeRBdJ3ajLQ4k93C6CiwYbiFadloacOdBu0roDIHhIABdcvOkR3bRnW24aEUFOg
         U+Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447389; x=1798052189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JbiDy7503N2j8aliU3XyFpj2jr6+QIkeW5MGNtoWYCY=;
        b=hj4xxhFXDDFM65nYD4EnneU6uPY6FRCtF2wLyxr+y4wHxY22P123GNAV0Dnjb1zn4v
         0rXyZw3XrvwWIFY2JH3+jKWmdrXaUM9b4+8+9Er3dNkP/Qo3cecCnR/p2jRG/K4ouLVn
         WHyAjfWgr3/jaw1qyQjqxg3n01yl7F7d42/oiWO9PxGDoLMIjbGWsN2JPz8Nz/sP1S48
         5h9OrCR6WnkrkijI3kWT0MgBdZcMX2NKwZoJdtiuH47mMd6V7ZtLh0aGqq6Uu+aIbsgj
         5SHDKJ3L15y8NRxZ26tYCFMvJI0KTh3AWx14fXuHPJxmEDMcliFynRHMg3L98io8O8Fa
         H7oQ==
X-Forwarded-Encrypted: i=1; AL+hErFJBEk0Wfj9iJJ7m5aNq5f4oCAtfg3Wi14aJgBugxuRRpvSAG8DrnEGw6gWmx0qdLPxSDjoT7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0vKHotbBGoR7aFCEcJ1ECd10twDWe1YHtOcSz1hJbAzn86htg
	wUVsXyhvfixtRyG5A7lVmdWzc+HrzrgwYHpSLvIRgIMeLmVZpy+w5HstDwg2EmnP5WSInfp3AmQ
	pr0IGOf4=
X-Gm-Gg: AZFdTZeri+p38Qn8CpwCg2TR2XrETppA42MmNFs40lmA/5ND++N1V3RxDVbaOAv0sHD
	gUsI/MklQvMhPAD1VpNKv+I7oLb5jleIAqPhru5YaFz5WjC2iOz38jSoP3i5Dvg86lYaL2KlAdl
	Vd2A7esp7b3IfbtyAHQUKUcaPPyUVOBv5od7Mp+tdZUUVPeQRuE6JpHEop9LrUNocQKvg+Rwuc6
	EQZP7MMEFsDTPtqiMO4RS78BeRMev8ZzYZ7KlnCi3PWWACiR7N3PbKKt9VehtFmpV7k01e82WX4
	tsWV7VKfA0oA2tEatVSzCHr3Np0y7gHBwL+xYu895JV+p05r82VD6fKeUtH0+MQuxRD74hdmf5M
	00Ubf5eyreyCncxFAUGf1eOsxhRXte7aPcFgH0iEfJ4HDMuE0ZoyRAYgdItFAFl1RXPo2FSAvp+
	gCpiXjpFH8HswyXImOh4dttPQX1xDfqZOalzksTTphXFh3ciuCsAJhmWReusBH+sYa4myoWe/yo
	UhNYV2B/bBoe4CLvx/hc1SRyBPQ+2d9nHS1Z237btqyKViFM4TmlVlN1t0IOZpGmSWHrLNqjLlq
	LnNW+2pTtssRQJ6S5kQTh4Wh8AEnv0yJybjP0m2OpGmIMiiMCQFHEbg+tD6jFlfHUR3i4lvWcwg
	5Fpciz7MIO084qg==
X-Received: by 2002:a17:902:eccb:b0:2e9:734c:5025 with SMTP id d9443c01a7336-2f5212d4c32mr32762035ad.21.1797447389429;
        Wed, 16 Dec 2026 10:56:29 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:29 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 5/9] igb: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:18 -0800
Message-ID: <20261216185622.5655-6-gsmecher@t0.technology>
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
and releases the original. If there is no Tx ring, or
igb_xmit_xdp_ring() fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba1..8c564ba33d5e 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2955,6 +2955,7 @@ static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct igb_ring *tx_ring;
@@ -2969,8 +2970,10 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	 */
 	tx_ring = igb_xdp_is_enabled(adapter) ?
 		igb_xdp_tx_queue_mapping(adapter) : NULL;
-	if (unlikely(!tx_ring))
-		return IGB_XDP_CONSUMED;
+	if (unlikely(!tx_ring)) {
+		ret = IGB_XDP_CONSUMED;
+		goto out;
+	}
 
 	nq = txring_txq(tx_ring);
 	__netif_tx_lock(nq, cpu);
@@ -2979,6 +2982,11 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	ret = igb_xmit_xdp_ring(adapter, tx_ring, xdpf);
 	__netif_tx_unlock(nq);
 
+out:
+	/* With zero-copy, xdpf is a copy and the XSK buff is already released */
+	if (unlikely(ret == IGB_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
 	return ret;
 }
 
-- 
2.47.3

