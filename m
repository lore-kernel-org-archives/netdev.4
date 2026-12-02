Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205381;
	b=AFcDfXeQzNL0sIw7nhVf9jm1L80UynqwWpdd+LTHwTvr8I0VlMiQja25eu7+0eGjA2FH
	 LWLUCX+CbJXLYdg/OkGKiPHltNXcT9EAQOuJj5PN5W3Lz970fMA4sJCLXSLHe6krsUA54
	 tt6Bo736CQ+SPZ898/8ySWCwnuZNn6+vyEcgvauTavAADP2q6GwB3nvBmvkF6HuTel/mt
	 LreF1/h6EiNWEmhi5zM4zGkRlGaVVfZHGjtJbGLzk+Ef08w6mrojLjSVPjb0HHKg+9jrS
	 X5ssRSnOOrK39cPa+97bxcjhlsvKqkTPJmD9L57vaj1XbHKzuMoGRtpPKj0H9U1BVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aBv2vopp4+S6q9F2znHsQq1InZC1xbMSZzs8GEEe93s=;
	b=IvVcmpOQujeykPmIGY5kI8dz8V/KokdfEcvb4K4JvK7143m4Uwzc1WFsey7hDQ/z6Apb
	 XaZhbzHMOb/IsNZoHQgsLJ1c2V9KPHy42t8lxCrhbJav2vmKiTTs0QQS3dxLz/yo8gWCc
	 iHoUnAikyqrfb5VlBT2vazq97+UEaD3wlhenGPds3cJbPBg0Zhrr5EsO3LVKsYV8Rs4fH
	 GWQSSJKUcc6HLY+Iynf8O2LNtfK48v8bA7URFi3bAnwiRRqMMZ3072u6/Bp1uBDmyGt2r
	 Dqp0XtlUhLHT4JcOK6Z2mVo48g3keFmIC7jdMwUW4lvuBDgCZLo7K9C7iiMS9DsPJRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTHxtVvL;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656A9606A32C
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 656A9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTHxtVvL
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso119147066b.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205380; x=1796810180; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBv2vopp4+S6q9F2znHsQq1InZC1xbMSZzs8GEEe93s=;
        b=pTHxtVvLwTh1ByaxDlI9HAjriY0hC+lGzYkCYRu1KiYVfPiX2h1CBatILIm4VUvCjH
         TZrc7mip3qFNM/dMulrlLj0qe9u0fW8UN8mG2kRR9TlbNbmpsj3ULB21NCUqQlTt6+vD
         fW3uS5MYFxNzT5MfpKhHex8JkwIHpCLE8+UZe+Zgysr2Wj+LixLwF3A5cdgwxQDvnwvt
         bHUTM6q/y3wWGCEHtIFEw8sWCq5/BMXe5ddR8a1FTOhsvGKD6Nx5ZJUd9w7UbEC9ApWZ
         U3Eavz2213jt4kw3EJoUO0YmR01A+yBBuAsKsJkRKG7frLN/ZBBonJ2JWbCTpdGL/a10
         a+Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205380; x=1796810180;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aBv2vopp4+S6q9F2znHsQq1InZC1xbMSZzs8GEEe93s=;
        b=lRTFI/sQABIYlMV5NrS6ceCtVXmTbZ5Q00cIACP0tlNuEI1FYtUz85+x4R8IS+NC5z
         OGgPBxmvQTED7hGrErDUddDjuGopuZ5kQTE1zY1pfW0/ICbsEjEkwgRm6scgbrcgPsCx
         yrfieu+n7Jvqp0EAx1K6RUCHwyiPTGpSmFQd2blyzq6K/n5u1x2ig8ooc/NYcwqVLwW7
         X1pOnG/5GQaRHpSEM0a+fAK/ZwCdMoU512bz7USxCwvZKWgzK4bBC/rX04p1Mu8w8o6F
         sjhEHS9zpYsGh3EQSQs7/P8rCULRcP0yLbXr56j9W6mbUqITIJ63y9dZ01WpP+A2WwRY
         fvIA==
X-Gm-Message-State: APuU4Z/OpRVwhI6HcWv0v3dQ77va3nv0rInHj4Y1qoZtM1W+BkmxPzwd
	BuNgnuqrZyVgVPs82TpR0I0O03YwW3ltsbl09YcO0i8twyewvfbMjs9NdxLAmqMV
X-Gm-Gg: AZFdTZdQIhIJCdZh86+PfNZ3zZE0PwPJxfEg+A1HqTwh+MDMKEJ4tnTnpZiWxWLNo5r
	A3jLiNgZi0v3kwNcYX77Ftv3m7v7wzRTgcdOREM1siJKetVukhfSCCjZ0e4HcNAgPZobSQWZMHg
	q/k6fsHpFQrlbnMY8pFYjIISEu63uxADv5WJ7K6CoPzZp5PJiFWV9u3gLBgPkDpCQZKw/wRgqMH
	/aBTLqH4bi7Hi4fo7N5yjM1kzwKIgXfywi0Az1q2tZ5nOkF0Ac210NDq5nQmtnBJvfanLeLagc0
	JfdloRKY/kMLbBmx3okEXsEtdVaPA/JZHYzTg6av8juueWBeRPozV593SQd4sOxoHCm5svdHD6i
	ZPU8SMJbYYDzQhZtfJV8MEHcuAaQv4Hu6z9DF6i3vFjkNstQfyptrVjJhYhBFQHmCZ9hFZrXsTN
	euTxGhvU4DBEH3TR2VNptMZdLVRLxd/bu5idzW+C1hLFmJ8StlT88tWj6ja3Ng8t8FgkgsAyeJ+
	P5HpeGCswV0h6vXqYR7ejF3BzBg8ltPL/91NxMN6Bdc5xIqw0QyACgi0HneLNuXmFRLby/+mnK6
	PICRtmzpq3bnXfUZWY/ZeAP3V0EJrFWlP0Oz9F8z
X-Received: by 2002:a17:906:4546:b0:c41:5a0e:3356 with SMTP id a640c23a62f3a-c513aad0fc8mr2239067766b.41.1796205379729;
        Wed, 02 Dec 2026 01:56:19 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1186142766b.66.2026.12.02.01.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:56:19 -0800 (PST)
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
Subject: [PATCH net 1/2] net: bcm4908_enet: keep the RX buffer when the refill fails
Date: Wed,  2 Dec 2026 10:56:10 +0100
Message-ID: <20261202095611.156840-2-kudzo51@gmail.com>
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

poll_rx() refills a descriptor before it passes the old buffer up the
stack, but bcm4908_enet_dma_alloc_rx_buf() writes the results of the
allocation and of the mapping into the ring slot before it checks them.
When either fails, the slot is left with buf == NULL, the old buffer is
lost while still mapped, and read_idx stays on a descriptor the DMA has
already completed. A later poll takes that descriptor again and, once
its refill works, hands the NULL buffer to build_skb(), or to
skb_free_frag() on the bad-frame path.

Allocate and map into local variables and update the slot only once
both have worked. When either fails, drop the frame and give its buffer
back to the DMA, so that the ring keeps going.

Sashiko's reviews of the TX ring series pointed this out. I have not
seen a refill fail on its own on the hardware.

Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 60 +++++++++++++-------
 1 file changed, 41 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index 8bc620de2ef0..d6cbb771b88a 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -265,36 +265,50 @@ static void bcm4908_enet_dma_reset(struct bcm4908_enet *enet)
 	}
 }
 
-static int bcm4908_enet_dma_alloc_rx_buf(struct bcm4908_enet *enet, unsigned int idx)
+/* Give the descriptor, with the buffer of its slot, to the DMA */
+static void bcm4908_enet_dma_rx_desc_arm(struct bcm4908_enet *enet,
+					 unsigned int idx)
 {
 	struct bcm4908_enet_dma_ring_bd *buf_desc = &enet->rx_ring.buf_desc[idx];
 	struct bcm4908_enet_dma_ring_slot *slot = &enet->rx_ring.slots[idx];
-	struct device *dev = enet->dev;
 	u32 tmp;
+
+	tmp = ENET_RX_BUF_DMA_SIZE << DMA_CTL_LEN_DESC_BUFLENGTH_SHIFT;
+	tmp |= DMA_CTL_STATUS_OWN;
+	if (idx == enet->rx_ring.length - 1)
+		tmp |= DMA_CTL_STATUS_WRAP;
+	buf_desc->addr = cpu_to_le32(slot->dma_addr);
+	/* Hand the descriptor to the DMA only once it holds the address */
+	dma_wmb();
+	buf_desc->ctl = cpu_to_le32(tmp);
+}
+
+static int bcm4908_enet_dma_alloc_rx_buf(struct bcm4908_enet *enet,
+					 unsigned int idx)
+{
+	struct bcm4908_enet_dma_ring_slot *slot = &enet->rx_ring.slots[idx];
+	struct device *dev = enet->dev;
+	dma_addr_t dma_addr;
+	void *buf;
 	int err;
 
-	slot->buf = napi_alloc_frag(ENET_RX_SKB_BUF_ALLOC_SIZE);
-	if (!slot->buf)
+	buf = napi_alloc_frag(ENET_RX_SKB_BUF_ALLOC_SIZE);
+	if (!buf)
 		return -ENOMEM;
 
-	slot->dma_addr = dma_map_single(dev, slot->buf + ENET_RX_BUF_DMA_OFFSET,
-					ENET_RX_BUF_DMA_SIZE, DMA_FROM_DEVICE);
-	err = dma_mapping_error(dev, slot->dma_addr);
+	dma_addr = dma_map_single(dev, buf + ENET_RX_BUF_DMA_OFFSET,
+				  ENET_RX_BUF_DMA_SIZE, DMA_FROM_DEVICE);
+	err = dma_mapping_error(dev, dma_addr);
 	if (err) {
 		dev_err(dev, "Failed to map DMA buffer: %d\n", err);
-		skb_free_frag(slot->buf);
-		slot->buf = NULL;
+		skb_free_frag(buf);
 		return err;
 	}
 
-	tmp = ENET_RX_BUF_DMA_SIZE << DMA_CTL_LEN_DESC_BUFLENGTH_SHIFT;
-	tmp |= DMA_CTL_STATUS_OWN;
-	if (idx == enet->rx_ring.length - 1)
-		tmp |= DMA_CTL_STATUS_WRAP;
-	buf_desc->addr = cpu_to_le32(slot->dma_addr);
-	/* Hand the descriptor to the DMA only once it holds the new buffer */
-	dma_wmb();
-	buf_desc->ctl = cpu_to_le32(tmp);
+	/* The slot changes only now, so a failure above leaves it as it was */
+	slot->buf = buf;
+	slot->dma_addr = dma_addr;
+	bcm4908_enet_dma_rx_desc_arm(enet, idx);
 
 	return 0;
 }
@@ -662,8 +676,16 @@ static int bcm4908_enet_poll_rx(struct napi_struct *napi, int weight)
 
 		/* Provide new buffer before unpinning the old one */
 		err = bcm4908_enet_dma_alloc_rx_buf(enet, enet->rx_ring.read_idx);
-		if (err)
-			break;
+		if (err) {
+			/* Drop the frame and give its buffer back to the DMA */
+			bcm4908_enet_dma_rx_desc_arm(enet,
+						     enet->rx_ring.read_idx);
+			if (++enet->rx_ring.read_idx == enet->rx_ring.length)
+				enet->rx_ring.read_idx = 0;
+			enet->netdev->stats.rx_dropped++;
+			handled++;
+			continue;
+		}
 
 		if (++enet->rx_ring.read_idx == enet->rx_ring.length)
 			enet->rx_ring.read_idx = 0;
-- 
2.56.1

