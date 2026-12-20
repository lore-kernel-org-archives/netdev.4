Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735550;
	b=r3QtUWsZoCGbhHCb1QjKWdbBA5q9/eF646iTygEJ2AEvVXFIrBlQAChDkjE+V93ZjgRK
	 MnTWWJCJMfdMbVJ1X0YJbz2BHhr3SsZPPIi2BypKuiN9B8rhF5diWU4PekjW7E9QxNjKM
	 ULIC/S2X4L6ZjwW7LeMichJIYFWtc7SurIY71skWrpjgv6nEfxn84BlMokt2FcKc34nrO
	 g02BFxWMdobe2p9H5UxtXLuC2Enzt1FJTEGky/B2DHK3fNMSZT6Vd1+veObcK0HWp1Toj
	 Ztst4vXn3zCxmW2x5/rHN25UIhrYy/X6nTsZ8KuusUOnt4BDhIul78PZlxpu/7nS56w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=UrasC8AkmSD4fZRD+1wctmVYTcHzVisYKeDrOz19DpQ=;
	b=wz4r7+U/Hc2Gk7bVdMxhyuHnwa/VX4y6LvDwvMjkt+FFYJJKw9EALwloP1SP9tEgJh+I
	 wHsxSYZ4f0cNDuFEJG3kFNkTcaDfBT2TiEnJa0O9AucgtJYUs7YE1XCDcvSirRW+u4fgK
	 T5B5MFqpNj+fYmegAjAkCWGHhpVgaiTEnF8WhqTTqap84Y8+OSK/JEkbp6KZXvn0iVJUi
	 gT37Z2bkJcIHiKPEUywlOUMUMxiEpxeTU88b7kcLPcdcOc5AKXjm2c1v9aKHtDrwhIZuR
	 V7tICySpciecQOn+1kmGotfbMJ85sVVxrVpyp60foLRf/yI+fh6qUx2I02izLIv/9cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ll1swNDB;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E791C606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E791C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ll1swNDB
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86621a2b4b8so1074201a34.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735549; x=1798340349; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrasC8AkmSD4fZRD+1wctmVYTcHzVisYKeDrOz19DpQ=;
        b=ll1swNDBh5LzzIjDfrNoOD1O6faxxYbv3EYT01kYV55aZmYs7Irn2mr9RjQ7+X2aKQ
         0nT+xPxziI02rzPVj6tVsHPUTsNOFAIKj5zdpyRCjGGzV32pI1xhnrLsJ4C2B69O9x/w
         BHWeVieycBDEUznQSmAgJRqDc11yb2VmxAidgyjLnxWB9WuqJ4KmKbgVjyo/HjOmmOaN
         e0L5xFNNQGTDhaHfxcjLS8Qi67sQts99uE468l2DUoVzEdMIqYI9+us2ap6niCpr36Xw
         KObc16VOEc6AbmYJ4QXo9rACGLmQxpj34p9rSasbtmMVKBsk02luavdAXELgcWecGhDS
         APbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735549; x=1798340349;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UrasC8AkmSD4fZRD+1wctmVYTcHzVisYKeDrOz19DpQ=;
        b=CsaDRrv0oj/I+yOdOmyjokzFk1avzJ6fpGnoaK0jbV1hVOa1nlf00J6VZ02hcQM8il
         NDu8n+qq/jy2mxA7Y93HDlKiElD2kgCNlfQ+At8Hh5u/6cXUXqwBFioqEZEed0ImP35v
         fr4smrMLF/abol39qe4u5U4TuW9hOaNkTZ6WkOh9YbEWGy4VFnuQK0f2bB1oHQREIifQ
         A8sxc565J89/ZXRAY3d7xlZ04G3HLvhydx/qnL1MceoRZR9PIYZ2dIfrmtxJOkJJeDGv
         c86TY3tScp1OHNeI+yAUuNgKSPgF54bULjAU274qVlwOHo0i9ZaBiKlzG1+pIPU68Ysj
         OoCw==
X-Gm-Message-State: AB4q+uEa8gyY9Ig6b53nuqiYST2BtqpjeJgkA/I8uqJR8Up/RwfBVe3R
	tdCZilVmwnJpTYbWs1FiPpOYQR4VXL1YhMbawvgvIAS0oU51tqsirqwi
X-Gm-Gg: AZFdTZffN7xx+WZJgY/qbWeSf2dI5n4e+wTjEJtoUY+OCLWqcrCHdcvutEKwVKHSK9d
	uumTW52/qHXQIDwJTkDA8RF8jfZfFD/YyK7P8d6P/IrViPLtiu0UOxatol5FaJoifDtNvEJ+v6a
	DvnZMUhFU5s3E5HsUT58rKJ4EM9RLzxVk4mjBSP85xVGUKPQPz4Zz/prG4pBX0QpwlKUglL0qYf
	H6LanAJHnmbgoGB02AEPkHsQ5+M/CfcNP/Pq5HE/n/dD802S6GLg6CFyNX8H0OItTHXZ3nk/olf
	IVKrPdWZfY9CK/Xw+6r9X61cbObEN15weBvTDHkUjNz9uGZfIX1W9ETWDLOGMoHCKW9ZXYmFpO4
	oUANW/v/GKOzz+pdGWoeHm9Jh8SwleH19dKJDdBCtMW6XNKz/D7maMFxKwxZBbKhLozsOxVMSav
	P59tZBr7fIZ5hRz99OschdruU3hJ2cgdZ85GpvTxRfcz5NX57Ky9isIzCBENAK5cbH9uDz4HR1g
	pxSMV+HrQmFCs36tvyoTgCa6dmsH+E3HdZlPGIOBsSb0naIcrUYqWCjxZzhhpIjcseS3NR+PR5O
	N9vSDJ7w1QLO2iVAIu6YQDUnPllxhBqwf6QrR4N0MtDuM34RCEFA4ksemR5zvyoC5KW8eq7q8Qj
	YsAO6ke/Rv3gRSddIjzjdC3WaYNyfVd1Ps6732wXXei47glh7etgIHnYBXxAjMMkOKtWZRWJ0bA
	zZWetWgO4k1z5WHSjfKpB+MkfY7xYKXd0Er8INfyN4+6lphswEh0QIrXWhO65vlSLpo3fhh70M/
	xtMInPEa1AJ6IL+O6bVDnCr
X-Received: by 2002:a05:6830:6412:b0:844:4959:e856 with SMTP id 46e09a7af769-8664e5c6c51mr2550097a34.11.1797735548901;
        Sat, 19 Dec 2026 18:59:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:58:56 -0700
Subject: [PATCH net-next v7 1/7] net: stmmac: check RX ring space before
 accounting descriptor errors
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-1-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When the RX ring is short of refilled buffers, polling can count the
same CRC or length error more than once. Both the page-pool and AF_XDP
paths decode the descriptor, updating the counters, before checking
whether advancing the consumer would catch the refill index. If the
check stops the poll, the next poll decodes the same descriptor again.

Check the next index before decoding the descriptor. Keep it after the
AF_XDP refill attempt, and advance the consumer only after DMA has
returned ownership.

Fixes: 0bb05e6adfa9 ("net: stmmac: Prevent NULL deref when RX memory exhausted")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 951ff618d1a9..fde12a5f0ad7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5768,6 +5768,10 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 			dirty = 0;
 		}
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5776,12 +5780,6 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 		if (unlikely(status & dma_own))
 			break;
 
-		/* Prefetch the next RX descriptor */
-		next_entry = STMMAC_NEXT_ENTRY(rx_q->cur_rx,
-					       priv->dma_conf.dma_rx_size);
-		if (unlikely(next_entry == rx_q->dirty_rx))
-			break;
-
 		rx_q->cur_rx = next_entry;
 
 		np = stmmac_get_rx_desc(priv, rx_q, next_entry);
@@ -5971,6 +5969,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		entry = next_entry;
 		buf = &rx_q->buf_pool[entry];
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5979,11 +5981,6 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		if (unlikely(status & dma_own))
 			break;
 
-		next_entry = STMMAC_NEXT_ENTRY(rx_q->cur_rx,
-					       priv->dma_conf.dma_rx_size);
-		if (unlikely(next_entry == rx_q->dirty_rx))
-			break;
-
 		rx_q->cur_rx = next_entry;
 
 		np = stmmac_get_rx_desc(priv, rx_q, next_entry);

-- 
2.53.0

