Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745846;
	b=KJwq6EOhTE659B+C5+g08f77AXvx47zSJcJpmUrgLNtvpn/3FRTbyrH89iH3Lj0ha+YX
	 eOBro554plBXN/qkmCND/RM8tKPL0DvmzB1kVqKMmlPM/+2JtDApZ2QVQt03+oYSvJw7B
	 VkG6vZWBj2p/nZXOn26Na+Y9hLkztH/zu4Lz3T5cEsGbG65i5CDE77b0/Ak7d2I4DyfEA
	 lhC2gBecZZMBLjH4NGkgwkDCa297SgD25MT9qBQ6KZE6zO2E/0qnNCO6+akHUq2vlN5JC
	 W2MhGnMiv8BgFdpi2IidAKYpePeOtAyV+eVkzHIPIAKa3tAA4s23pTNhSPjuLwFsdhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YvCvKqB2VKaE4XWUKpOQn79AwyWBjGBHaPu7NP6xGnM=;
	b=4wJ7grFdpojcjrmGptbJ+OZnpq8r7AsUk59Kc0xdEyQveR9GQBQIcCfGp6NpPGyeBBux
	 VJULdq6JfUajwSH8yFJv6yL64AWXOO/9zGiv8TBXvkM86G1SoH6RXzCirl4/+5svb01xE
	 a5cOcDVGD8eCdsiLCILz8ISyxE1mv2rthwDQWZPw8OeiRttWb/X8lhnm9Nzsk6d0VqqmQ
	 S0JMhVS8KGqCB2sdZZbMy25w17VJI5aF60fMn1S4vj96GeNhh/K3JtlU/ri7tdVnlw71T
	 S3WhPZuZiegfTfcTCpiCtzLD7L0iLuHOMklfhBjQ4XKrhX/z2tWljv7QIORAeakjr8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPQBYRT+;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1492606A338
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1492606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZPQBYRT+
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1000495a12.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745845; x=1797350645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YvCvKqB2VKaE4XWUKpOQn79AwyWBjGBHaPu7NP6xGnM=;
        b=ZPQBYRT+cwt89bfmuHV1CNeXMu5UpjZU2OgkcAKthlNA/Wy5eR2S/9sjxrWeihR/4o
         MU1i3ERy+oPhY5b7Xk2EY+ueaNGwYD1cpKSEkEObsTQSf0YPyEi0JR+VMeFgZTm+0dY0
         cCrqKMFrApjNFMtN3HHgnP8fKOJmcgRq2A03WTvHPLzM04yIcppQbTgF/pMqpA/XuuaY
         7+YKg09b1gmR+G3gETrZR5J9TPBEY7wy+zIsTP4jxo8GF+QfEYmBv0g8/H2sDM55FjhN
         gxngNhT/lXu1Q37hK4A3sXqpeYTzbNENjdqZfMwKxRDLlwoorPjbjNHBcuhxSibeAzGy
         tXpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745845; x=1797350645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YvCvKqB2VKaE4XWUKpOQn79AwyWBjGBHaPu7NP6xGnM=;
        b=0JJSj8v3K/wQQUZ83Wc4dJ846Yjj34jYi7erLysPC9DK/8vF7kNIJ+QAavnXUgl/Do
         n6M0YvWqzJaF2CCC9hCxiubMKXO57YmnwjF8jPz7i15s7dV3dxIFzM/3zc3S0gQcQ//2
         IfzxSnkAIAvxfvPK9zswrnpg2kseq/QPTAMk6/bDKcyTQ8UdaHJNC6kBeScNzqFiFk2g
         Z5xIY+jtqmu43a/BJEEyv2Pw/Sm1oCSkFzGfNld62UFtrI4ReiS9nNig9PPWGzjdGDKz
         IuxUfb5ZMpCChCSllvDQ6+CZHkpKC0ldYNOR3nHe7kpPNCB+IYhw2kdZSOVwTI30m1s1
         5d4g==
X-Forwarded-Encrypted: i=1; AL+hErHMuREqb+NaZqvfjq4mzXNTUozI1k6zBtEHeJOA6xlIeIKhQtvf+ZYh4n5Ef//Yp60dB/T+Zt0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJdw/64LUxWICzA5x1Uuuf3eA64kVg+U7Fg1EHfMAh3EJkKCtF
	lZrBa/YgGoyTtwOT8Cx4Pu/cXHXFrKMgcjsmzxfNrrP2XEAn+3KgO+Wo
X-Gm-Gg: AZFdTZd6kd7wjkpiF9z0YqfJi8BqcH/eYhuvC0NlJ0G+LCbgZ8LS6eQMzXUMz+8iz2L
	fSDL9l0JvzGcFkUUYHy0kUp1gSZuaCq6SaghBsDTsAlfBlyq/wGbagxAbGgwgS86cwkA69LeSnC
	N6NzQUuMkMi0CKT3xYbWgFG2oiWDtmWRgmzFnBt+WRE1rINJVgHTxf+bYbmcb8Lwmkx/og2/cU2
	grw5RTxEVRHjgfUXru9P13z3qPb4+mTBb9VcJTxpy/JTKloRcqMBsuWFjqTKGaGOePUw3LQ5Rby
	dDXRVxtM0drHW4jFUey/J5CHNxbaqDmRI7bAaganeliNCnXD3Of336QFFsUeEsMI6a8UbvBy+Ia
	5qNmpDYJOqGS76hH4OhTkmXUQo6GVEp1EcDjpEDv2VF0mAF21AJff/SJVKChLlalJvXahxxtoxq
	6dXV6dfxCBbWYSfQNX0oxsfvgSgdCTMhOk8L9jI5R2ioszFiAgyzUXJJmCssU94j6/k5v6/U3MJ
	7JPyvjwsoq4WrdRG2oxgosivKPk1d0bsq1SXsee+bDvXrUg9YmHVe3urRiv9v4qj8xK0FI2Zwuv
	dvgSsu2SiV3sdudcAuYhygPweKbvLAdjB89LJw==
X-Received: by 2002:a17:902:e946:b0:2ef:ea94:e04c with SMTP id d9443c01a7336-2f1b9ffe9ebmr138854485ad.3.1796745844911;
        Tue, 08 Dec 2026 08:04:04 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3bdbc4a8esm37056085ad.28.2026.12.08.08.03.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:04:03 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: theo.lebrun@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: conor.dooley@microchip.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: macb: subtract TX ring DMA base when computing TBQP index
Date: Wed,  9 Dec 2026 00:03:57 +0800
Message-ID: <20261208160357.61923-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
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

In macb_tx_restart(), TBQP holds the lower 32 bits of the current TX
descriptor DMA address, not a ring offset. Dividing it directly by the
descriptor size gives the wrong index unless the ring base is aligned
to the ring byte size.

For example, with ring_dma = 0x4000, slot = 8, desc_size = 24, and
tx_ring_size = 512:
  queue_readl(queue, TBQP) = 0x4000 + 8 * 24 = 0x40c0
  tbqp = 0x40c0 / 24 = 690
  macb_tx_ring_wrap(ctx, 690) = 178 (expected 8)

Subtract lower_32_bits(txq->ring_dma) from TBQP before dividing.

Found by code inspection while bringing up Phytium PE2204 GEM (not hit
on hardware). Compile-tested on arm64.

Fixes: 5ad7f18cd82c ("net: macb: Restart tx only if queue pointer is lagging")
Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
Changes in v2:
- Shorten and simplify the commit message, add a concrete value example,
  and note that the issue was not hit on hardware.
- Link to v1: https://lore.kernel.org/netdev/20261207155916.60538-1-idleassetsd@gmail.com/

 drivers/net/ethernet/cadence/macb_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index 5ad0e32e2b..3b3af01e00 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -2058,7 +2058,8 @@ static void macb_tx_restart(struct macb_queue *queue)
 	if (txq->head == txq->tail)
 		goto out_unlock;
 
-	tbqp = queue_readl(queue, TBQP) / macb_dma_desc_get_size(ctx->info);
+	tbqp = (queue_readl(queue, TBQP) - lower_32_bits(txq->ring_dma)) /
+	       macb_dma_desc_get_size(ctx->info);
 	tbqp = macb_adj_dma_desc_idx(ctx, macb_tx_ring_wrap(ctx, tbqp));
 	head_idx = macb_adj_dma_desc_idx(ctx, macb_tx_ring_wrap(ctx, txq->head));
 
-- 
2.54.0 (Apple Git-157)

