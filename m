Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936308;
	b=dPVMCWv+xxC49IR3YtDlrJ6xOO4cQuwJrK7FFv1outdQKHDjJbC0VxKJtQeVj0leJmKh
	 iu1CCoOlLHKGiPNHW2V0r23TMaftuAkNQP3oagYWLhe5wDBxasWw3m4Zd8PAa6EZcqc6B
	 YyBE4j1T/+nTWIFVeVW3GOMmcERcSkabumFf5rP0RLE0IpHw3EYApARyqgGTXPWoIrd62
	 aaUg+EWlSlqpZ4Dzf9qwLGPMe5l02d6+UzKAkMavUe49SLqUg4FYgymclX5Dirnc0NzaD
	 WzasiSpPdlaN6Ebrm1ZZJqsbjJf3v713edlcwkGG/lB7K+4X1jix+F6ekoPFnVJ6kbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tjxSJqAOkIVhsbxkJFHAkZhDdrMZzSbXs9SMBi/QNd0=;
	b=KM2swa1TX2rdS8kRtTm6NC7u4mesr8tkLd2hJeYCP2x2BZC0JPLrMkssGeKK3GB86k8+
	 36UTEbxYebRniOmQMWQPBYSzGKyIG7wctqnJMnFcbaR7Ip1Np5cvx7u7UsneGZbU/QLAR
	 k4wjBlmdzlfliApEZ2Wu7pvV9iSRIJ/Q1OoH6EJYlWXL6EMgctrmHAdWDSGOoExPVZTy8
	 7BPDlnbP3jAzZhfqKh6LRnNWZii8i0Q3zpbi7HCt+TUZPxjQN4XjbsCUgeA9MhAXsc3YV
	 7wLwGk6xlwkYTJOxfg2lfX6KIGvEEl2eSTe6xqSt30ghZvFFZuuYDugke1giofH8VzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRFt4pD6;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38D5606A334
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38D5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRFt4pD6
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55435ba668so51309366b.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936306; x=1797541106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjxSJqAOkIVhsbxkJFHAkZhDdrMZzSbXs9SMBi/QNd0=;
        b=sRFt4pD6YuR9nPqN6hl2n7ZFb584O6Tdp0Jotnua+f8J2FcNoKPaU8SyduiESUsM8k
         AZz/EYgIwwEzXIqYngvkw6yf3TH7lsRlz1uoLlbwwDkPuQblpJjkmMrGYvi8b0W4QSDX
         cKgG6qQqaWd6uWgrdXc6l51t7OECmmQ2WqfA2D9Foabv8bUUUhFO9jbkUrLoWEt+OgUE
         BRVuBZEdNXXixyQB4UPregG40U7uEEFHmV9+Iu1y0zc8WACeeG+B2RAOsh572NTbeJ4R
         W0tzsY+992lh+Prm1TFvPaaNen04/lWEcITljYLi08Ez677dgYOaRkv7zyY3SMhcujdB
         J+GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936306; x=1797541106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjxSJqAOkIVhsbxkJFHAkZhDdrMZzSbXs9SMBi/QNd0=;
        b=m+JnaaxA4F6tGDIQ34FieH/rwdehAmjidMAiXjWrwfeoOKjOhqRRuvCbWcGoJjXjR9
         RpJSmUE3DJQL5TaPrp3QTGfhdKQ6mq2IuJyX2JQ//2ZcDOYu3bsrTKeErmc1uapHWHvl
         ed8iSXfYMSR1JoukVrTWJ/aTyv3JrL9wr7f2gzigkWvYT5o4UKDbGQtCK5MGjvw03Mb/
         FWE1oBHu0WP2CF8v4zV1s0yjJJXECoeYE0rk3WQwIOb3Qd/7wLkKzHZBJ5ILdqBIenhy
         tELeZy1BRKYClmrffB+PHjWrULbwVx3EFM71P2XY05nHD8LFUMVXmN3lfnywdNd3yoZm
         /VcQ==
X-Gm-Message-State: AB4q+uFHLNkMVg1xVQuhSkKDQLmj0PnJnIkI6scIOg6+MmAPDRccuL4h
	rjb+YvAu2TZkCHviiGDVestma65uomsph5O53g/f4dM4xmRiC3uLHTxHczWFbD6b
X-Gm-Gg: AZFdTZflVGOyzeLjg0/h6lx5+5s0oAT5+lrWfzaF2NV9du//P/JOzkOLxRVHH0ympsx
	Jkij6OnP9Yurwkw4joki4uA6G5sIpLm4COg5wn4wX9YtiFiUGvW95xg/Gu/ZQ3Yn6QqpivMJAyX
	3/ncc7DycL3Z5+ggdbpCW17Oo4bjBNEBAs/aIC4SH9oHNvHga4aEjxZ48QnSdHfk5C2kTyg7H7S
	RuMk1jHvLfds01uGZokprw2hkIV/yst5NWIRqWlSi5GLVFhq6l3AdR5VwREEhePKCg0dMrWkvAb
	QNuThIosd8Af6uD7MRyiooACU+x8D+We1a6oY+TpB4m3jzOGSmLo+J0Xl3FVO90gtUf3ofqZHBf
	kTMJZoqnrmLESn/tAZ/iNvym+/T7zkCh0wayWxGzCFU1GK9v11uU0EucVLC512YfaviuL6hFnSX
	JBO+P5nr7RtLEDmUNi49bvFrmyJk8GWQpe+nE6qHsTXcBt9QnC3gMGxTjc04fXQNR0VmkeZPiBg
	BaQU0n/ahCR2jTUHMb5cpZ7Fm2j3K0FXmtz9nL04zOlxh+qLhlyccGx0GjNzfOnmSY2RSUGkhPC
	BAvQchUROEHnv91DJUoVgVU6cmBQGiBPMsDE91q2mkoDcHv0scp1fDkC1AsE/w==
X-Received: by 2002:a17:906:7306:b0:c52:4e38:5a8 with SMTP id a640c23a62f3a-c55d11984dfmr26657766b.26.1796936305925;
        Thu, 10 Dec 2026 12:58:25 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c60c::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950653sm12933166b.18.2026.12.10.12.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:58:25 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 1/2] net: bcm4908_enet: fail open() when the RX ring cannot be filled
Date: Thu, 10 Dec 2026 21:58:21 +0100
Message-ID: <20261210205822.701768-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210205822.701768-1-kudzo51@gmail.com>
References: <20261210205822.701768-1-kudzo51@gmail.com>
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

bcm4908_enet_open() ignores the return value of bcm4908_enet_dma_init().
When an RX buffer cannot be allocated or mapped, bcm4908_enet_dma_init()
unmaps and frees the buffers it has already put in the ring and returns
before bcm4908_enet_dma_ring_init(), but open() goes on. It enables the
DMA and the RX channel with the descriptor base that
bcm4908_enet_dma_reset() has just set to 0. The descriptors armed before
the failure still hold the bus addresses of the freed buffers, and every
slot of the ring is left without a buffer, so NAPI would pass NULL to
build_skb() or skb_free_frag() for any descriptor it finds completed.

Free the IRQs and return the error instead.

Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index f42ad45a47ea..21b228c197b1 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -528,7 +528,13 @@ static int bcm4908_enet_open(struct net_device *netdev)
 
 	bcm4908_enet_gmac_init(enet);
 	bcm4908_enet_dma_reset(enet);
-	bcm4908_enet_dma_init(enet);
+	err = bcm4908_enet_dma_init(enet);
+	if (err) {
+		if (enet->irq_tx > 0)
+			free_irq(enet->irq_tx, enet);
+		free_irq(netdev->irq, enet);
+		return err;
+	}
 
 	enet_umac_set(enet, UMAC_CMD, CMD_TX_EN | CMD_RX_EN);
 
-- 
2.56.1

