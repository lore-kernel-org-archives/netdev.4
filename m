Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205382;
	b=qmpoDy8ZOmLHIT9xOujRDl+88p98WpstY7DtvoR0XdjApabDO1CeYUoKzDSHeAWCReKd
	 oTni6OG5g6E0xHKM1Alu5fLimSJle4N99GpjC5AocZjPcKMAx520XkLsL4bLSvPewJV05
	 WpDdwzr15Dn2XeKhGA9QbMJdrBfDF0VXSrkdBy8BGBNvkxHezWt5X7TO4jExCZVWGcVcY
	 yvFUnOHdV2irQN9Pv7bTeVImibx08Ovxw5w+nwGoNW6MuJ64Xn+xDhsl1i/WZRFS09r8d
	 QtLEeytyjvCovg7JJukN2ODwSi5BZ3u/0Gm6Sowu+/5o6I61NdpuSoDvMo8HElasKMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IHjLB/h8xbYJiclVRg3T5q8ki9IYX+1L2FNdyWqPjcg=;
	b=4faFph9xDn9/Zfd0bjc8uJZjeB6aJTV4xVHDvGnAeSgyn+JX3xGq0Ykvdd0Av6XWEqHp
	 ga0W2DNe6eXCnoqjjT1/wREm9g25Z2P40Qp1oU9Kq9Rkx39hDCQHmH+N3jQIxym+5/e41
	 2TBDkO/7lfZtsfEbX3gJhI0pBjBJfDTkYm48rG7ym2oPPSyjTuu91ppWn7ue7Gba+//RJ
	 FW0CWx8Nop9aPP9l5ldRszpTAjRiiq1ouXxls+CNasTZXlqlrbNvVM/MDQclxJhVPNt/0
	 h0MBVYwvdXRvOijqMfR/t3pALSQuZlsCWhz3F571jZJPWTbRPcIoWd8qXplF/rqQOqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ua6hGoa8;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2628E606A332
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2628E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ua6hGoa8
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5118deebcfso1933261966b.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205380; x=1796810180; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHjLB/h8xbYJiclVRg3T5q8ki9IYX+1L2FNdyWqPjcg=;
        b=ua6hGoa8ArcarwoudpV5iwuFX6TdUAAC3zKC/mSaXirRxnH+0g/qXe3IZROh+OjCWU
         6CSpiVwJUa5Dh8Rh+rnta9MsKF3x7feVaMhNalUBkjx/J6UXysVyLCKbPW8thMJvYnId
         JY7OPT/S7dhK13ZNwhA5skm91dBsFb23CIRwxJuUXvLng5e21N59/gyZks/WuXcQi9CU
         UlgTReVioCuyHrvwO/fX2FGFlf/Lg33ZnN71mv1UAjmK+0cnRiGFRVLOhUZhAduuX2vr
         PF5RsKFXHlKTkuYRXIn/w6YHEe5YrMbojjXTRK2NYJxmoDCjO5AwN/aZ4AlaxAynOlTG
         v88A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205380; x=1796810180;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHjLB/h8xbYJiclVRg3T5q8ki9IYX+1L2FNdyWqPjcg=;
        b=m2WtkF6QAHT2aONwADO/8vnTKfL76GNwESd9jImEjtESyz+qvJN5YtWrz9uVjqZMyZ
         3Cdu9CwbLyEimx80oZcGMALkArItcNRUYJZF2xEN99OsK9lAEpZ7OUvZayCobr0L/5yU
         BQKgB2RvVB27SEBAyGyA0nf9rGamUmNmIK7DD1/ninUjVYj5uXLghcPcbZYy92IbNgoY
         P2fDIurqpkWwkGuGcDLqLnSZlC7fkh4K1D6gNITejg1AsSyfJ7r24LycdtdrXax0L4ZF
         Kwl+C2TqUQnotMzMUUGviM3JCgx+YMXp52GnVNPOPzaHqwsHw3SWiqSpEvtdcMZG6/vi
         S53w==
X-Gm-Message-State: APuU4Z8s4KAu9gCCcnwn6+tTTIvksRo6L+hg0HD5CZnn9WXCuQr1TEvX
	h07NdpK3GcjMi59DFJyVdvDp0xYxPoy9KiJHaeCwJ6goZmd2hNeuEhuYpck3Lvn8
X-Gm-Gg: AZFdTZcemKOQo6DW1GXbE902cxL7t85cZPzrnYg0afonPbDIH8Kbiam4vvhTy9D7zD0
	5rnewirDov+yztmevcsRDokHjTBUehMqKwnBRVcmcP9iXOGNckEQpBdIAvPsaql8/7mZB7c/0sa
	le57Rn+VD4SQ8Pma8LHt4XbqIoDl+PhVXyCKUzJ4v2/bDihE7ywv8mW3itV2vb482YiS1+psyld
	18EJs5w4tEebwkA7G/hpEZApaKsmiXM4dxeP1kV/Udjeymi1KzCWjDSZ8JoIwD1TotlqqBIf/SR
	R4g8Rg1+myZdScfd7iI5K03rhGr43+lgzkoElqfQlBhgx9yvOYaC2GRrypo50/Zw+kImsZzH9l5
	oKSEoRy2PsrcskzMM4U7VbtCFPrv/6BteAvuzIT+p7c7/4m17j4HUA06/kj9FZGx7n4ytrwivv0
	d3hhS6R4xcsJ0giJOq5KHOJpdgIrTy3ZHf4j4yMqGcWif3zApeiiWnYBneoWyxgRQvVip1xCitW
	/5ihe6MezBB/tbL7iw5h1OAPefz0D2XZfU6gg9LfgVWF+fmDjoDcNrmM2C3/h/jV/MVVv8f5uRg
	G6qbUr5CEnSTl5hSKt1p04KPabcctfz/wzdxuYga
X-Received: by 2002:a17:907:a890:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c513ab0efcbmr3322809866b.31.1796205380435;
        Wed, 02 Dec 2026 01:56:20 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1186142766b.66.2026.12.02.01.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:56:20 -0800 (PST)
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
Subject: [PATCH net 2/2] net: bcm4908_enet: keep the RX buffers when the RX channel does not stop
Date: Wed,  2 Dec 2026 10:56:11 +0100
Message-ID: <20261202095611.156840-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095611.156840-1-kudzo51@gmail.com>
References: <20261202095611.156840-1-kudzo51@gmail.com>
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

bcm4908_enet_stop() frees the RX buffers even when
bcm4908_enet_dma_rx_ring_disable() timed out, so the DMA may still
write a frame into a buffer that has been freed.

Do for RX what commit e2785f0ff0a2 ("net: bcm4908_enet: release the TX
ring on stop") did for TX: return the timeout and, when the channel did
not stop, leave the buffers to the DMA. They are leaked: the slots
forget them, so that nothing frees them later, not even the error path
of the next open().

The wait itself can also give up too early. Its 2 ms deadline is counted
in jiffies, which is a single tick at HZ=100 or HZ=250, so it can pass
after the first read of the channel config. With the change above, such
an early timeout would leak all the RX buffers. Wait with
read_poll_timeout() instead, and still clear ENABLE on every read that
finds it set, as the loop did.

Sashiko's reviews of the TX ring series pointed out both problems, the
second one in a TX copy of this loop in v2 of that series. I have not
seen the RX channel time out on the hardware.

bcm4908_enet_remove() still frees the descriptor ring, which the DMA may
also write to, after a stop() that timed out. This patch does not
change that.

Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 54 +++++++++++++++-----
 1 file changed, 40 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index d6cbb771b88a..f42ad45a47ea 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -357,6 +357,18 @@ static void bcm4908_enet_dma_uninit(struct bcm4908_enet *enet)
 	}
 }
 
+/* Let go of the RX buffers without unmapping or freeing them, for when the
+ * DMA may still write to them: they are leaked, and nothing frees them later
+ */
+static void bcm4908_enet_dma_rx_leak(struct bcm4908_enet *enet)
+{
+	struct bcm4908_enet_dma_ring *rx_ring = &enet->rx_ring;
+	int i;
+
+	for (i = 0; i < rx_ring->length; i++)
+		rx_ring->slots[i].buf = NULL;
+}
+
 static int bcm4908_enet_dma_init(struct bcm4908_enet *enet)
 {
 	struct bcm4908_enet_dma_ring *rx_ring = &enet->rx_ring;
@@ -409,24 +421,32 @@ static void bcm4908_enet_dma_rx_ring_enable(struct bcm4908_enet *enet,
 	enet_set(enet, ring->cfg_block + ENET_DMA_CH_CFG, ENET_DMA_CH_CFG_ENABLE);
 }
 
-static void bcm4908_enet_dma_rx_ring_disable(struct bcm4908_enet *enet,
-					     struct bcm4908_enet_dma_ring *ring)
+/* Read the RX channel config and clear ENABLE again while it is still set */
+static u32 bcm4908_enet_dma_rx_ring_stop(struct bcm4908_enet *enet, u16 offset)
+{
+	u32 tmp = enet_read(enet, offset);
+
+	if (tmp & ENET_DMA_CH_CFG_ENABLE)
+		enet_maskset(enet, offset, ENET_DMA_CH_CFG_ENABLE, 0);
+
+	return tmp;
+}
+
+static int bcm4908_enet_dma_rx_ring_disable(struct bcm4908_enet *enet,
+					    struct bcm4908_enet_dma_ring *ring)
 {
-	unsigned long deadline;
 	u32 tmp;
+	int err;
 
 	enet_maskset(enet, ring->cfg_block + ENET_DMA_CH_CFG, ENET_DMA_CH_CFG_ENABLE, 0);
 
-	deadline = jiffies + usecs_to_jiffies(2000);
-	do {
-		tmp = enet_read(enet, ring->cfg_block + ENET_DMA_CH_CFG);
-		if (!(tmp & ENET_DMA_CH_CFG_ENABLE))
-			return;
-		enet_maskset(enet, ring->cfg_block + ENET_DMA_CH_CFG, ENET_DMA_CH_CFG_ENABLE, 0);
-		usleep_range(10, 30);
-	} while (!time_after_eq(jiffies, deadline));
+	err = read_poll_timeout(bcm4908_enet_dma_rx_ring_stop, tmp,
+				!(tmp & ENET_DMA_CH_CFG_ENABLE), 10, 2000,
+				false, enet, ring->cfg_block + ENET_DMA_CH_CFG);
+	if (err)
+		dev_warn(enet->dev, "Timeout waiting for DMA RX stop\n");
 
-	dev_warn(enet->dev, "Timeout waiting for DMA RX stop\n");
+	return err;
 }
 
 /***
@@ -555,6 +575,7 @@ static int bcm4908_enet_stop(struct net_device *netdev)
 	struct bcm4908_enet *enet = netdev_priv(netdev);
 	struct bcm4908_enet_dma_ring *tx_ring = &enet->tx_ring;
 	struct bcm4908_enet_dma_ring *rx_ring = &enet->rx_ring;
+	int rx_err;
 
 	netif_stop_queue(netdev);
 	netif_carrier_off(netdev);
@@ -562,12 +583,17 @@ static int bcm4908_enet_stop(struct net_device *netdev)
 	napi_disable(&tx_ring->napi);
 	netdev_reset_queue(netdev);
 
-	bcm4908_enet_dma_rx_ring_disable(enet, &enet->rx_ring);
+	rx_err = bcm4908_enet_dma_rx_ring_disable(enet, &enet->rx_ring);
 
 	/* Leave the TX buffers alone if the channel may still read them */
 	if (!bcm4908_enet_dma_tx_ring_disable(enet, &enet->tx_ring))
 		bcm4908_enet_tx_ring_clean(enet);
-	bcm4908_enet_dma_uninit(enet);
+
+	/* Likewise for the RX buffers, which the channel may still write to */
+	if (rx_err)
+		bcm4908_enet_dma_rx_leak(enet);
+	else
+		bcm4908_enet_dma_uninit(enet);
 
 	free_irq(enet->irq_tx, enet);
 	free_irq(enet->netdev->irq, enet);
-- 
2.56.1

