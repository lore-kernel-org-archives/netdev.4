Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630877;
	b=aZPOD9r66A+xKwsr0aMmE/gbEEAQ7illphMVxQcOedpkhDMoKeVblljxp3so416GXXPR
	 NPoBMDMNuIMVzu80U40K4XSlgPKJL+wn4kL1NDtYEPI+5GL0l3Ynu2Bp17XFlDdVsaCLh
	 fFlkeHPtnflOjREcmROqp7rchS4DJfcQQs5DFJwFLE4fg0AgGHPBb2PAuDibaMJD0Ysuo
	 bO7zzdl6O/4N6InXKUc7hGZccCAc6KfxOH4z2yqZ0FpJWDtN8uI9XnWWDPYgolC46FZRb
	 eDItDVvkznHWiVqDokA2RbO5jiCO/HpkDibUMnY6TCRH8Pr+FdyMsMBVJcFpIlVDNRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4vX/Aud7197yc4sKlVIFC7TromUjm/gEf6weo7R0QSE=;
	b=fjWfcJyQSI5JP5iRnMb2S154Vgm1qlBArxAIGdCUIdfiMPP4DmqQLsgcnOBlniDNchwq
	 5QOyZph5E7mUi8gNN34G9V66aUdKAXqZQyam5rtQ/jOpS+VEbA2MUthmjR2xApObdpBmb
	 iR23BDXj63uzn3nJRVht9+H+K0YYkb3YYXfx+R5w79Mpkt1ju4zMHf4wWF6engJvirAA7
	 JyvvahuD/j/ZJDtgWxhwfQTUIJrTr/72sCUpN1ZlAxP2Y8K9rT4NgIdhNj7pX0MQXUhiN
	 8IpfrPH2Tnie4VEGWuQvRaoZhzBUdTpEzEyOHSEUPLtKn2A66fTlPkw9WhvI9Wo8Rkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KV/B/ATU";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE915606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE915606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KV/B/ATU
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1272190b3a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 00:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630876; x=1797235676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vX/Aud7197yc4sKlVIFC7TromUjm/gEf6weo7R0QSE=;
        b=KV/B/ATUpIu3Jpn07sPE+s6BPDIB2eTreFdHM8GE5lB0wWM08wdTlyy2VbmcY6ID00
         GEqUjxxsNw9P3f4r/hRV+QMKMAS+CmZVSVHyUS93V7WzBvD5HJ7jSaBMWNcdQVPpT394
         MOl+wqG5AR5rrgs42Kjis1KVx13Fd7t6LbkhERXWhUOZ0vCTqVPj4hyMeFD/sTFiEWde
         Ypcjz8Dw+7eaSyz9k0jxUiQOknoIcoj4lVHkzCTB3a7L5MDbxSUKWsbczoNYGnES0eLK
         zEbBPC6ReNNVH6U+Z1u/U6Y19WZLc84aRvBsgXwwHmlyAtld8J6OhI10OPLx3CDBkUnU
         4RbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630876; x=1797235676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4vX/Aud7197yc4sKlVIFC7TromUjm/gEf6weo7R0QSE=;
        b=K/1NSKbwQ00JkoqcSG7URv6Bie/5hi5x/vLgrwFk3mwbVH5m5/LeaVlVDC0jidNNio
         hSavKiAQtuEQKKwGvzkYoqDfFemnTwFLh5dSaLwCRIfNR2AqDCHN36LGzwqXJJkvL10r
         GkHbAr9k171/XHPPGAL8eTeTLueRWjPQQEmyuiIIxBh9ARFs7bH2ubvSj9MELD93VW66
         5lwxnk8a1Y4CMAD8dGNYE6PCx/itGlZEdw/Les5jnx8axX9NxsUAlDoZjS67duwR5bpr
         UnA/m4fTAttINUZfx2OXxs/XI85Qm6o9OhtCJlFrn84yh2e5Sf5aCgndQvOI6JNwQbpW
         Hxfw==
X-Gm-Message-State: APuU4Z8xEnoV4JHTT9XZ/uRyRUkQOd4qqnhHNFv0TFgcyAoss0KOEidX
	iBFdeNoZV2XfhSCyIa1VD1GwJqZx0ex6BxzX4VPembHuAnGo07DDo1RVZZQbm1RVqiY=
X-Gm-Gg: AZFdTZejMl9E2HxYVywpThVO5rmp9/kPuEuPK5BH6wkgzRL6MSf6jGWecdWOBZYtpgd
	jzmjwxcLxWlQKzYuxrZZhRa3rFTQDS76QWphJiKEoy6rNKrw3JPAJADPs12EiTgxrw4BPdXHAWh
	TMXaOiKWdpYrCNWcjHhZfVyx47PdX5LBow5kAr5NC6TNV1CFaVooHKcL2Xq8fGBUi9xdvYVWRjk
	QQCcoWFl+NO5cE6+/Q2Z/fS7/KOTznNi4UXqs/jaRGcAUvxs8PrqpmNc37XF9gDTsnpST0NhVTU
	u7xUwisPtG7yEQcnMT5c1aG8AV6gEsUCk7iQjGxGYi6nAihufgsQu7zfAa7YKgaWKqkqxJZKUHM
	26Jw/B+gsjGzF4c1k9giS9fr7VoDyEXT9QFCUY7aPo+8vH2PdZoIR+TmqNZsfrGIV7JF5k++mxL
	a0++VfnCcxEq1giGlTo0TX/Zkcb5K8XHvujm5tsZ16GZmWxvb7K4ycb3xgjwsmhphDxrz+drNFM
	i3iTfGPPWfkoNS4m0BPjmsynXMsBP97yMrxpJMkCnoNX5oldCoR9veRDEjvCxHyJBXgLUUrDCo1
	JPHn303EqpF3yjr2Ypq4sdw+yyV78voM6IGZ5U0eHmSgxM20ZnvtbA==
X-Received: by 2002:a05:6a00:244f:b0:8e1:ee85:22e3 with SMTP id d2e1a72fcca58-8e1ee852971mr2113784b3a.44.1796630876074;
        Mon, 07 Dec 2026 00:07:56 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0c77eab9esm1968438b3a.11.2026.12.07.00.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:07:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] dpaa2-eth: defer freeing S/G table page until after Rx processing
Date: Mon,  7 Dec 2026 16:07:48 +0800
Message-ID: <20261207080748.3315082-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

For scatter-gather (dpaa2_fd_sg) frames, vaddr points to the RX buffer
page that holds the hardware annotation (fas, ts, fapr) and the S/G
table. Both dpaa2_eth_rx() and dpaa2_eth_rx_err() call
free_pages((unsigned long)vaddr, 0) right after
dpaa2_eth_build_frag_skb(), while later code in the same functions still
reads that page or frees it on error:

- In dpaa2_eth_rx(), if dpaa2_eth_build_frag_skb() returns NULL,
  err_build_skb calls dpaa2_eth_free_rx_fd(priv, fd, vaddr), which reads
  the remaining S/G entries out of the freed page and frees vaddr a
  second time. Otherwise dpaa2_eth_receive_skb() accesses fas and ts in
  vaddr after the page has already been freed.
- In dpaa2_eth_rx_err(), dpaa2_eth_dl_get_trap() reads fapr from vaddr
  immediately after vaddr was freed:

  BUG: KASAN: use-after-free in dpaa2_eth_dl_get_trap
  Read of size 4
  Call Trace:
   dpaa2_eth_dl_get_trap
   dpaa2_eth_rx_err

Defer free_pages((unsigned long)vaddr, 0) in both dpaa2_eth_rx() and
dpaa2_eth_rx_err() until after all annotation reads complete, matching
the existing recycle_rx_buf lifetime order. Also guard NULL skb from
dpaa2_eth_build_frag_skb() in dpaa2_eth_rx_err() with
dpaa2_eth_free_rx_fd() before error unwinding so the S/G fragments and
table page are released safely without double-free or NULL skb
reporting.

Fixes: 27c874867c4e ("dpaa2-eth: Use a single page per Rx buffer")
Fixes: 061d631f7de2 ("dpaa2-eth: add support for devlink parser error drop traps")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.o with W=1 on
x86_64 (0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64
KASAN QEMU guest via dpaa2_eth_rx_err() receiving a dpaa2_fd_sg frame:
before this fix, KASAN reports use-after-free in
dpaa2_eth_dl_get_trap() reading fapr from the freed page; after this
fix, 10/10 iterations complete with 0 KASAN, BUG, WARNING, or DMA-API
diagnostics.

 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index bb3c55d84..d7793d175 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -626,7 +626,6 @@ void dpaa2_eth_rx(struct dpaa2_eth_priv *priv,
 		dma_unmap_page(dev, addr, priv->rx_buf_size,
 			       DMA_BIDIRECTIONAL);
 		skb = dpaa2_eth_build_frag_skb(priv, ch, buf_data);
-		free_pages((unsigned long)vaddr, 0);
 		percpu_extras->rx_sg_frames++;
 		percpu_extras->rx_sg_bytes += dpaa2_fd_get_len(fd);
 	} else {
@@ -641,6 +640,8 @@ void dpaa2_eth_rx(struct dpaa2_eth_priv *priv,
 
 	if (recycle_rx_buf)
 		dpaa2_eth_recycle_buf(priv, ch, dpaa2_fd_get_addr(fd));
+	else if (fd_format == dpaa2_fd_sg)
+		free_pages((unsigned long)vaddr, 0);
 	return;
 
 err_build_skb:
@@ -681,18 +682,24 @@ static void dpaa2_eth_rx_err(struct dpaa2_eth_priv *priv,
 		dma_unmap_page(dev, addr, priv->rx_buf_size,
 			       DMA_BIDIRECTIONAL);
 		skb = dpaa2_eth_build_frag_skb(priv, ch, buf_data);
-		free_pages((unsigned long)vaddr, 0);
 	} else {
 		/* We don't support any other format */
 		dpaa2_eth_free_rx_fd(priv, fd, vaddr);
 		goto err_frame_format;
 	}
 
+	if (unlikely(!skb)) {
+		dpaa2_eth_free_rx_fd(priv, fd, vaddr);
+		goto err_frame_format;
+	}
+
 	fapr = dpaa2_get_fapr(vaddr, false);
 	trap_item = dpaa2_eth_dl_get_trap(priv, fapr);
 	if (trap_item)
 		devlink_trap_report(priv->devlink, skb, trap_item->trap_ctx,
 				    &priv->devlink_port, NULL);
+	if (fd_format == dpaa2_fd_sg)
+		free_pages((unsigned long)vaddr, 0);
 	consume_skb(skb);
 
 err_frame_format:

-- 
2.53.0
