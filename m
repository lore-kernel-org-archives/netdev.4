Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798909045;
	b=DXufEplLwO1BJqJi803jvpaekzTLGFDH0kaJL1yxV50F0jFhaZlYc7R7yeTmYh0f38u/
	 TeX+qTMyauKvsTZ1cUnIEQsJdoSQVmBdMTPfaTJYCZ0SV5LZoHcNZECY3eCS0BLYL9JeO
	 wNAoacT4H4B6yj1g39mpH7q0tYDWojC+zhRSw9QiQ6RI6NN+OTyFN4RdB7olcuxsiIuQ+
	 SlKyWp9j35MpfX9G+s0Bes6g7A+qCrHdTSNJLaPLmC91exyJahPTmA1oH5oTmuM8yWR9Y
	 ejYVCAkb6mOi3k7T3yK2nkgwIIAONlDOatjWy7ucQQZzICaVFkCh1fYqrD/2Fs5VTjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798909045;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mz+f4Yc/VnPVV9PeKXJ8+b+SL4ep8Qah7xOI36kNyYQ=;
	b=2zfa3D8bzvY6X1z9xsHEUKbqMPt4W+YrhPbZt3KteflgPK0AdaTQnVRacVFtc4vrGTm6
	 oyd27aeBAouB038QGzXD30z0E3rxKxE2z+tiMVECZFBr1mVkac8B12ZTN9alSKCRDurWh
	 +OgEYMbn1OI6XIGI7ygNMhdbXf3dulk6T+LPfhuMfRR7p1bYl7veEdow4rGzghHOlf27V
	 e4SwndBR5bOAPj7iyHzU4rRQIptLEMS7xvd0T2sauWT3yOQkzhNfMattdH6Fiozq2Mq38
	 ZuV6p/k4zqeg3ePi+gKS1fgcCFHOz+lZ6Ock7hvlb1tWr3bBJbEqQadWl5n/9nP/2UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ces88Elr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A3F606A69A;
	Sat,  2 Jan 2027 16:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ces88Elr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798909045;
	b=bLR/WirvQOTvhb+dJS94TWx1chkKi/PAvRWyw2emjRsv7Ts85MfoGGnZCzD0LWA/pAHy
	 zDtZI78YQ2tBFfrAe+IdSwgp4WEryweJAi5X8Zbq9mHg72tOTnzPdOJXnk68ULNIe/P+2
	 5ln3bhF8KUvEP7o/ycAJYCqQFvBrHXSl0DhaTnCXQIk27C09MjHcsapwuVCdhHfNX1Gsk
	 1Q3XfHFeWICxdZ2n8X7SPBj9kzpsM4cYgcjy4PU61plvIZzzT4D+I/jfBX1Sq7LCsfQe3
	 3lCn/b4+n2HuysO5lk+B6l+vHMhugDI7Yaz3mq/kKHnrMkpcxAAkgWa6qTo87lBpM4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798909045;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mz+f4Yc/VnPVV9PeKXJ8+b+SL4ep8Qah7xOI36kNyYQ=;
	b=gtFr+gPrQ5G+pNGquiocSXRkMuPqybxAW6NWYdFWDs93cl5fhxUm2xJRdExnFElKDEHX
	 HagfGRUeXGtsUwuzDOCsxQ0M2vb9YwgWU4dSbpA4Yp4VjZ4h/xvS2pi05LDI9O3sb2+7x
	 +h5u8XkySg5IpnUzcF+YD5irdALonovjzPgSL4lArcerGS8NNVkkTMCwYbMM1MnwJM+3T
	 e9fCpDojtE3k2nsPuUmAvtmOmofHNcMcCYv3sg+eJxlDfq1tO+YdyUFdEM9MpIPYHA1UD
	 VzH1R5AHYikZwbreT1L6xiBQEgwSJy8xbGiuWuGrDkNwAV12Z95BHtfI6VEBeq3QFjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1083D1F000C4;
	Sat,  2 Jan 2027 16:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798909045;
	bh=Mz+f4Yc/VnPVV9PeKXJ8+b+SL4ep8Qah7xOI36kNyYQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ces88Elrw/4oaZ/UXlioJTkrUWrPBGS44Uw4ayUcsdNIBLxowxifJUbMEVbsyrCe7
	 4gPzgnpv5GdLymeKZDXEUB9wMaeypXSn9+35tt+Szqo5uTSDO2OIt20Bonhxj8zEPo
	 8uZFSVqx28CHIRZViUNBZY2qqxQp+2JbAevc/QWesVrAiVDBSxZoMjBmc3XsKyqUCI
	 YkZPBxL8uFv4RjQgfGXzdrjm7IIYkiGFmTyCLid4cpJ1ZClfrVphnS9OHm4U0m1mJj
	 GsuXNOmxZiHCZj3z6vrZHRvoM9Ro9pu817/69+jTfJZWZoui71VvlhPnAx3t2cosmB
	 obmKs5LzIKvoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 92AC759662;
	Sat,  2 Jan 2027 16:57:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 16:57:21 +0000
Subject: [PATCH net 1/2] net: ethernet: mtk_eth_soc: do not unmap page pool
 buffers in mtk_rx_clean()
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
Message-Id: <20270102-mtk-dma-unmap-fixes-v1-1-8db25353f417@gmail.com>
References: <20270102-mtk-dma-unmap-fixes-v1-0-8db25353f417@gmail.com>
In-Reply-To: <20270102-mtk-dma-unmap-fixes-v1-0-8db25353f417@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 John Crispin <john@phrozen.org>, Michael Lee <igvtee@gmail.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798909042; l=2290;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=3wy9Gy9q3VXHvK2dOHb2bSQXqOprYEji2JC3UYw3jZQ=;
 b=SrGD0zQcJhMrCHwQj60FMAPeIu+NbOUG4O2e++04Ie6Dgg33cb1GZNzN7dhtYazWLrY+tM812
 MsL4ZcRuy8qB4UoVp0ZKIYKyjqSGjndSKHH/cJUbT/TyQHvpp1nFtg9
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

On NETSYS v2 and later the RX buffers come from a page pool created
with PP_FLAG_DMA_MAP. The pool maps each page and unmaps it when the
page is released.

mtk_rx_clean() also calls dma_unmap_single() on every buffer left in
the ring when the last MAC is closed or the hardware is reset. The
address is offset by MTK_PP_HEADROOM from the one the pool mapped and
the size differs, so this is not a valid unmap. Where the page is
bounced through swiotlb, it can release a slot that the pool still
owns.

Unmap only the buffers that the driver mapped itself.

On a Zbtlink ZBT-Z8102AX (MT7981B) running the net tree with
CONFIG_DMA_API_DEBUG, each close of both MACs under traffic added 4096
errors, one for every buffer of the two RX rings:

  DMA-API: mtk_soc_eth 15100000.ethernet: device driver tries to free
  DMA memory it has not allocated [device address=0x000000004c64a100]
  [size=2048 bytes]

With this series applied there were none in two runs of 20 closes. No
swiotlb or IOMMU setup was tested.

The Sashiko AI review reported this as an existing problem. Claude
assisted with the fix, the board tests and the commit message.

Fixes: 23233e577ef9 ("net: ethernet: mtk_eth_soc: rely on page_pool for single page buffers")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 2acadebb036e..5be8b89d7b49 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2964,8 +2964,12 @@ static void mtk_rx_clean(struct mtk_eth *eth, struct mtk_rx_ring *ring, bool in_
 			if (MTK_HAS_CAPS(eth->soc->caps, MTK_36BIT_DMA))
 				addr64 = RX_DMA_GET_ADDR64(rxd->rxd2);
 
-			dma_unmap_single(eth->dma_dev, ((u64)rxd->rxd1 | addr64),
-					 ring->buf_size, DMA_FROM_DEVICE);
+			/* The page pool owns the mapping of its pages. */
+			if (!ring->page_pool)
+				dma_unmap_single(eth->dma_dev,
+						 ((u64)rxd->rxd1 | addr64),
+						 ring->buf_size,
+						 DMA_FROM_DEVICE);
 			mtk_rx_put_buff(ring, ring->data[i], false);
 		}
 		kfree(ring->data);

-- 
2.53.0


