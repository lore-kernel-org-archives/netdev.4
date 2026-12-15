Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361479;
	b=gXYdQblN+RBx5mmDdQdsRBnTE/o1asq0kOrFOaQJvtpyIQYpQJ7k8LYs8SIM26+h9L+T
	 C9vkdkWw8ne1lXO7urekL/Eva6m4M5kFFUuag4NmFQNGzQDJLoljMlQqPAcfSzRaIAQ2k
	 ptmhkWkwDvDrvxyoOsZu8eoZDPf4JY+nGeNXJZglYJkEu06exm4bxH8GkHVW4oUCb3xaJ
	 rp4ty+AIowbf8a3eDOnZJN1oKPFklJRTYPGNmhs16tCZqzo0rKBGHThXHkESa0yeOemIw
	 TAqCSrHQhrfBwwvjT/f0b9CRHv9Zs7x5UqkkbNUWxNkDsuHeyB4B/SfAfWovCvHIPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=qIMsBn8uzfqfPhiQF1gO9oHxfSZTZy+gHZf/odFEo/c=;
	b=2mMivv1zc45szfOK4oXSDWtPl2duGm9RrIJ/zla5NRiifBQ7sCOawmroqKEGYTf6Q+cf
	 IiizCeVxwKyAWltID16LwgRRbhrBrNZVHPzP+zGjDfjiDar3UMhEHiH81XEck5KRS5AlK
	 HqGhyMP2PqyNFfbYbsQbwre74JrX9R8WGIU8KYp7PMPTdwr1x3rwyS6URouPK5YT0Qy9e
	 qLhCEmCAge37YrbZ945091WBD38wm025rGOD4vOqwDDOeSb3/FlalhenLfw+MIWrVWPnb
	 rSpWMKa9JD4yxlkhdp7cMZJtmq30SawEnN6tPnuzcv+87npwzGZ7Mdkv/E4NlvQ1/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fDsfaG/z";
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4F0606A329
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4F0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDsfaG/z
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86288992de5so678001a34.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361478; x=1797966278; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIMsBn8uzfqfPhiQF1gO9oHxfSZTZy+gHZf/odFEo/c=;
        b=fDsfaG/ztjQHI8VtFbe0H7+b0LI0IEvRO/wWx6BUehmVt3c6ivSZ1bv2CM1/xaq0nd
         D8+NFhL3w5MT7NdbLSatY0S7l4VFxiQsby0pkyvmLU1FuPog4N45hUYZr/sFg/bfwdAR
         wSb4pC+s5H/KAvUB9ILNpRMKU8kLB8AohG2Wj7dfSxamFck4/1MJ4xeriTtxMEBOhA4t
         jLLR1GxBQqFJG2y3pTUnelgof9Rty9Pk/6DbjnY2JMQmOCLK+5YWWizSSIOXeBeXxnld
         mX/C2d6Fte1we+wyKoDU27dSG6NolgjkRcznaYFMOtstBHDYoA5Alt9kie2fDSJ0JVup
         zpHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361478; x=1797966278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qIMsBn8uzfqfPhiQF1gO9oHxfSZTZy+gHZf/odFEo/c=;
        b=rrO6CyEVi51EJtTQwWEcquIn9p1u9/a1e0LE/KU6PXGqXEZihAkwZL1uMFcJEyB0mI
         0Hb8QTDV/ad+Hcba8C9BiqUpnP3mZbSxpGFne9hKsmW+7xyWXztQx6xJ5NDwWPIECbYD
         96Ra9SRwkmBYoj4FPEUOOsMVit6Qpfb7zaviIi2crbvkgnVnDEyEm2A/FEf1Lwa6r4NY
         qa9Ynn22ePaejUb7G9lP+7ATKu147g0YrYjR1JtG68bcm6Pxdm7HiTcoP8LZY767Syis
         by51iPsP3wDbiwxPWOUW/9b6Y7dxfN07ONknfYXoVG+Fru5/XNN8+SYhOtQf2RQOsPFh
         gomQ==
X-Gm-Message-State: AB4q+uEMDVGQ4OrooXhBR2PsIF2so2eIgvpKp9Bvklshsb2qKD1tGPuE
	ypuECiOp2f6sg6XXiH1gmRJfU753Fo+LSxpzphQPIWqwjlgvXBojpath
X-Gm-Gg: AZFdTZfbVG7vuCQJNJoS+l1n8fy/LoJgBEVjjkMa3Y4zN5d1S6TerOo/2p8/KuHpUo6
	gERI0iCMP0VQ9JeuG0KHpqrc3W4JHR7i/D+F2bFjdgxHze3Ox8OueWqdmkcj2aYc9325W+UJnIA
	c6W5X+dQGnTzmx4ep2xTCyPA2FGOE2zZM+hWLRX4ncwg7VtKm+6XDzzpiTNLN+qud84ogVg/oDv
	bJyBHP8tH6Zr4Egi6MdGZ8RucGJMMTr2dKvn9uox9AI9hJxTwYjMRM4hYS3EGSZcvJ8sHSVrcWC
	Yn2MR2d2ZyBUQT+h1p4eDNGLwasQuS525OJXGXKoP6fRveK2HSI8fImcBl7M0tsgr0iYw+LL7zv
	7qxpTAc5e4rjiZqIDC6/qNRz62/BxDrBv7Uts9mohDLAFETdP4xYS2TIavSmDoVQBwAE5g+5vnJ
	iOEgkNNacIhGFeMuz82pgvlN0HBMm4fJ16rEBLRVx+Cjkfgs3UnxLGiTzTvmM83uixtTQBA3WlZ
	ZchyKV148dqRyEZzJIstOwav95xV6sHv8GMnRuJIblNBu6ICSNvcv8cxdJk5E2bFViDvDQMkWfj
	0Li1mNpRUgLzJVFpsC9zvHrdHtd7KjrabX2IoR7CneQ3rQT0JBd78JRL9fm0b9aA9oefRqx39dd
	WGRFR2/CoRZvnZ8r0yGGYmhE/YHcTTehHrkf2+2qZrQVC5DDDMTuVe3x39cihV3r7VBquwF68yi
	/MUnaxE8Bys6G1PpW3sMUwQUrtvXk8q5ahHEBMeOncsT/4nFOarltC3c29/4CdBwXJs+HBTuTUY
	JPw
X-Received: by 2002:a05:6830:3103:b0:862:b733:c7ae with SMTP id 46e09a7af769-8654bf4d64cmr2255387a34.29.1797361477908;
        Tue, 15 Dec 2026 11:04:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:29 -0700
Subject: [PATCH net-next v6 1/7] net: stmmac: check RX ring space before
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
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-1-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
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
index 889e3975fe1c..fe9c50fd1df3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5771,6 +5771,10 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 			dirty = 0;
 		}
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5779,12 +5783,6 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -5974,6 +5972,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		entry = next_entry;
 		buf = &rx_q->buf_pool[entry];
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5982,11 +5984,6 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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

