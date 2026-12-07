Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659163;
	b=QK7MjoL8mKU8PcwdTC4woe287d+M02AaCmoVIJSSst5vA7iyquXjGbtCP0R5KTHufCXY
	 suSIMDR2/5A9CRw7zO/iZgUrQzIoEOhOPvIbqDC+RKO9+WTCSd4ZN/KZMKxtFjVIG4Xcl
	 DHek2GOGMyn4UBLoyf6YySuq346ddJq72yWhGesJGTVPLQURsEvfn7eDj7+E+JDFLNIW4
	 oR6zwecYJ/6HLYR0Xw2gKgGWpQ/rqedt+Kt7wxaHT59XwOEIojNSkmA/gTKANhDrTXhm6
	 ROjt6qomag8jtS6+a2Xz8c5uqqxXTu5RerlCMa5vRXh4i0qNt3M8tsobDiOJBxKABfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c2E4wZ2URyupn9AzVGjN9cmqrTKzcuPmR/xGXIMOPAY=;
	b=M2hbSJ4z6jNA+ZSiKEA3iKds7TrHmHkyzhqMYlTotRiqvM627Nph+36A8S55Mt+NHhCK
	 az31ufeYk49bgcQYZXarNKen79D2J843PFwMJ1Y7lGLiG3nIiuEUM9GC0AC+HngpK+OYS
	 Ta0Tf4cYZ8MVecGWb70jaqIvqKu08wGy+xG70X/0hN7UrKgDgv52TUCBZL0Tkyz6RG91d
	 PEXgnFKEPLW7p2m5no3P33k8QNtgKYAZggOwVqq+8eQpQsIyaWEterHk5CIHR+y2Yex1w
	 VW+SSF3nRGaBvmqBcMN3lJy30r5u13sC1lJij+jzRdD6ESPoX72sfvF/snCSGclEmlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhhSFslK;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E054606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E054606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhhSFslK
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so523208b3a.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 07:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659162; x=1797263962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c2E4wZ2URyupn9AzVGjN9cmqrTKzcuPmR/xGXIMOPAY=;
        b=lhhSFslKH1SX/Onum6iHqyeLIEFqFDMKqDnA6TLozE4iGh3g10NojgJ/vWb0Xq3esx
         hXUVheTErANtOL9le/Pye8XR50979WPUiSqD84k5sAA4rmJ7dZSLazUYMlUETIjIyGke
         U2L2tjq+ujTLY2ZU1d8wMUHrPoEkyhBc9u2IpCWVc7xYDhA+x8jZSUK+Z0Z6jqlB4YvB
         D+tz3loqF0pmrBqHBRzBo/YSjpWW9I2Hq4RboAGRTsCLCzK4uiZXoWcg4EJhf78QMbS4
         AiKkI1yf8KDltdSYUmBQEQhZ7E64Z2PSLHHaY+ITUtFFrH3i5QVoqJxleTQ5jDwZQ5FK
         rYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659162; x=1797263962;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c2E4wZ2URyupn9AzVGjN9cmqrTKzcuPmR/xGXIMOPAY=;
        b=CSCHk5rpg4GveF+2pN09gZRpo4qptI42ApjSU9PBEJA4BWIIse0xzl0wHcGop6yw9V
         ysO0kQr971E+aHP9IDGEF4eHtJ7o07kDXaujAIhzN0DmXMOgZXfBPRI1o6NyJ3wPi+oe
         wHhhqG3i5GP8VP4jSh4Pzg/c9pcGOP99+UALs1s/vw9Q9oA3QtXN0RvqcXjpVCWdnkp3
         bm+tNc5hEqI784W6mSQvVEB/IhrCy24Lk9MVxKTZnHUDo2rQmFAObQPTcpPPAxVnruqh
         9owAH3qJy1WORzuj+x4Hl2P4p2BHzLACTC0OJVomrn1gkfIqHrCx9vzPFef7fvWEzeZt
         SZ/w==
X-Forwarded-Encrypted: i=1; AL+hErFhDtLjdMYVftLi7wcqRFslR2+oo/nQcxdHXzhen5iq6ShyY201yk4CNGCbUQt6eJ6QsxbxG90=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaqL8gzt2bpd0sOZNDywuca2vmb9WfGdDh/75HPDyRKAaBN8UM
	41qdf8gMDAHThzFtbWWSiqVyKB5pPHK0YF7wuge/qCKehKUsbGRJSExU
X-Gm-Gg: AZFdTZddiXZbTVw6RNGqgRn665ODEW9HnJhtfqCNxT41EEuNK9vB81CnWDjgd96GxAk
	FpxX6thOk0PEA/m/HzfoO5ycXgRqfE1Mn3ZRw4ciXAtXiCNKE9c5N8C5hJ+LWjMQrTdHTaOittv
	tLUTzd6MJrVH/lM8SM81dZ0kqMFYlevtyCuwZ6rdoOc2jNiLqolwn9Qci7OdIHKwy0XscpDkKi7
	Rc612/ZUCbs+fT6fbzJfZT763MWrBEbpxHmpE70RPdcecRh54C+pSthLD/Yj+97YFklVGhQoZ6v
	UgWKcZEnXXUJYJCpz1pl84GNTVVPmSW/Uqwe64n2/r1cFbAs4cVFI3TSEbbc8Mh5AIDHJ/DnGRB
	8hc2TWeFfB2lQFUkRkzwykZLhIJAyqFIgFY27nf7sSlerMmhwWQdhJx9TBzZc/Khs9HZYSqnE5h
	7OTm6t/wQohVBoOv9YvALmqVqjHh4NbS6gGtSJdnYjUckfpdfi6tZDBgHwS2UYyMGFGErpoWuQT
	G/MoBJNaEv/s/BOCgsdlLKrNxyc66hNU9LsnLjavBB3QgxwBiGEGho8vpctOK92ly9aPNNy9gvY
	8fBpP3hZCBDbbf1TFj+E+jJlSnTohGuKZU04tWaSAaX59nEKzG1Sgki8Sus=
X-Received: by 2002:a17:90b:4d81:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b5e06590c2mr10610119a91.18.1796659162476;
        Mon, 07 Dec 2026 07:59:22 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm23224040a91.0.2026.12.07.07.59.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 07:59:22 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Conor Dooley <conor.dooley@microchip.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH net] net: macb: subtract TX ring DMA base when computing TBQP index
Date: Mon,  7 Dec 2026 23:59:16 +0800
Message-ID: <20261207155916.60538-1-idleassetsd@gmail.com>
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

In macb_tx_restart(), the hardware TBQP register holds the lower 32 bits
of the current TX descriptor's DMA address, not a byte offset from the
start of the ring. Dividing the raw TBQP register value directly by the
descriptor size shifts the derived slot index whenever
(lower_32_bits(txq->ring_dma) / desc_size) % tx_ring_size is non-zero --
for instance with 24-byte descriptors (64-bit DMA + PTP), where 512 * 24
= 12288 is not a power of two (at a low-32-bit ring base of 0x4000,
hardware slot 0 yields (0x4000 / 24) & 511 = 170), or on multi-queue
rings with per-queue descriptor-prefetch padding.

This constant offset breaks the head comparison in both directions: when
the shifted index happens to match head_idx while hardware is still
lagging, macb_tx_restart() can skip setting NCR.TSTART and leave queued
TX descriptors idle; conversely, when hardware has already caught up
with unreaped completions, the shifted index can cause a redundant
TSTART and spurious TXUBR interrupt.

Subtract lower_32_bits(txq->ring_dma) from the TBQP register value
before dividing by the descriptor size so tbqp reflects the actual
ring-relative descriptor index.

Found by code inspection while bringing up Phytium PE2204 GEM (64-bit
DMA + PTP, 24-byte descriptors). Compile-tested on arm64.

Fixes: 5ad7f18cd82c ("net: macb: Restart tx only if queue pointer is lagging")
Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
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

