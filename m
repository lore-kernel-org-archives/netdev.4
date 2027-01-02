Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798909046;
	b=aJ6Bzd2eYpBCS8rtfswk+ZCqRUxV8frgDbQ0QTyM8+vxalxJWP8jGx8aj6sT5V+cWn2F
	 Sa7QVWwExTVzVFPXa/y1nvzmITvtidBQv/8Bq/ihADSqDhqFCcPP9HhbLkqSsnYDKwK2f
	 J24J1j6fg5H4AcaEBVnjyNb8LT94ka4eLKQcpZ9IW91gpUItKMqF5g/dGhtYcQ5Kjhxmt
	 6BLdEe06Z4kiVoZ7y50U4eJ79Ar1r6CjBrKXTjwUeXu+PYahYjxHZA55gD+qOhIjn/6ZT
	 RcOS6ztreLCNDsPNFlstfiukBnhPZ3rwuX/DdWtWF316GB6K3OHCHDglyQoJMssE9/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798909046;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8VF6/lzfVX5ye7JGfP3M91HViUrq6pm83WrOv0Lr2sQ=;
	b=dWJqH9EUml7JsLYwZXYrxXhh+nLju3XDsQ7eQjHhr6ofKuJeRGNfqBlqOMLbrVEOhezm
	 ZBj+RqFKDzVDZjRumHAP7T5nXdQBntmV1flDP1oVdwMZgFMUL1EToZ0jEQ7P9BHFeOaK3
	 RfM9BoF7f1b1pD4Z1wD4QBgknMP6QHevWILmAUSlC0p3wmXO4cvKIfoRSXLLC3CEMbPFO
	 fcrhBAY6on9rXnhPOvGmZUJa2AhMY0kQBXg7RyCJdGreQMQ1F/bEAC2AFIBL9hs9ONgUE
	 SOogoq6ZEvij4Ve//afQ9xjBD0YsKs2Yq4KXu4/qyStjN2cV2snrL+rzfB+nrdkANeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRzOhHqx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F87D606A6A0;
	Sat,  2 Jan 2027 16:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRzOhHqx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798909046;
	b=xlaav/qHdqhm+cXOM1achpXf9kcmPIcl8dIdvNIry0j5+SOrjFUywfMH1RF5UhfmKOIF
	 Y9CqxMBRhK3PqHOMrm15XBA6H5e/PAv3Ds8vxSP+D5XlWISA5BOHNW6SCYb7UZqf3JwE0
	 jhG8IoUe731KQe1gHYNUZ6TXdMGcWHVXZ35hbtPAlB7a+5lg4kM1N3rpVDzcpoBkrkinE
	 JuXqXn/b3BryNFBgbMfeVN1eeMTtXOQP/p+lLmiN8XHecjz/Yf7auZQQuiuqPbHWmDGor
	 +adnt4gGL1gimFgeedhX8/4/mVPjo83NfJUuFqOCsiamUS9BEFzQn2gB+lIWUMRYhEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798909046;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8VF6/lzfVX5ye7JGfP3M91HViUrq6pm83WrOv0Lr2sQ=;
	b=eRZcmldg8qBw/Lepk0zjHUi7zycF/XQzXsnOlWJg8f+cBIeawYrLpK5UaZR7wGgE+Fql
	 rrsCL8lzZovAT0weKWR6p5q5IUNTLzrGk2uANqlmFNi+damafwzkkmV6jB5PInmza2fa5
	 MQvQuMjcEMfJcVmA77N2FI7QV0gI8npFfwPzjyNmWBPcQBDfxVQPRN9juY0npkbuSWJIz
	 LJLPR02xOw5IvFOsOAlwApcYb2I5QgF0nLofko3pR0Rdgx83+Q/ACQxVFm20NSPNrRoqY
	 yw0a02lOFy0Km+BaVUaM5zDW6PPhtkwGe4jXEmfHeSbmJtcE1FHqCcufeNpY27FmuWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 672441F000D4;
	Sat,  2 Jan 2027 16:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798909045;
	bh=8VF6/lzfVX5ye7JGfP3M91HViUrq6pm83WrOv0Lr2sQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fRzOhHqxFDJTZ/GS1nDAtoiJMjxUPivRayo3YhTTIwNvBCoabzHebW5IWdm+sWiOT
	 BdFwveNsbp2ri2+XyK9iPxlJNeWAj1TPqHKx9YJN3TX5aDyhl//mB3bHNReVJAYrVD
	 Lm4vLSLHdNx7h8gloOkgNkRojAfnPcOhK9Sj2Dnv8hGq2qwheq/UQGsQGBjckA3WIV
	 05JayqZu4gvJXQOYaAlAD1uCvQH0BSQygQK3WcV7K7RQcDrAmq0+cVEOPeJ/MOVZNX
	 FvrL+MaAJ5zj0I80PAssaxPFNNKr02TcJ/VL45YAygg2wrsmpLNTgZkWsSkPDKbdIt
	 vOyZNPshavOag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6D975966B;
	Sat,  2 Jan 2027 16:57:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 16:57:22 +0000
Subject: [PATCH net 2/2] net: ethernet: mtk_eth_soc: unmap the QDMA scratch
 buffers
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
Message-Id: <20270102-mtk-dma-unmap-fixes-v1-2-8db25353f417@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798909042; l=3406;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=PyjJf5tKQH+oPUbfWg+Bt5//7wGxAkk3XQvG/Z+t2HM=;
 b=2p4YOovnjhP60qo+2P2rAz/5GtQ831huTGSEWaC34PBW2zJqjtQk3f5cNSYTm2Ubznm6QU/Z7
 lYUo3x3zvXaCvnTS18Z204pvH5esxdSVYn90uubgjgGsUF4xO2jtZGC
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_init_fq_dma() maps the scratch buffers with dma_map_single().
mtk_dma_free() only frees them, so each open of the first MAC and each
reset leaves their mappings behind.

Keep the DMA addresses and unmap the buffers before freeing them. If
the mapping fails, free that buffer right away, so that
mtk_dma_free() only sees mapped ones.

On a Zbtlink ZBT-Z8102AX (MT7981B) running the net tree with
CONFIG_DMA_API_DEBUG, each close of both MACs left one more 4 MiB
mapping behind, 21 after 21 closes, and reopening them triggered

  DMA-API: exceeded 7 overlapping mappings of cacheline 0x00000000011a0000

With this series applied no scratch mapping was left after any of the
closes in two runs of 20, and the message did not appear.

Claude assisted with finding the cause, the fix, the board tests and
the commit message.

Fixes: 656e705243fd ("net-next: mediatek: add support for MT7623 ethernet")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 15 ++++++++++++++-
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  2 ++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 5be8b89d7b49..ab63e2a6f5e2 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1347,8 +1347,12 @@ static int mtk_init_fq_dma(struct mtk_eth *eth)
 					  eth->scratch_head[j], len * MTK_QDMA_PAGE_SIZE,
 					  DMA_FROM_DEVICE);
 
-		if (unlikely(dma_mapping_error(eth->dma_dev, dma_addr)))
+		if (unlikely(dma_mapping_error(eth->dma_dev, dma_addr))) {
+			kfree(eth->scratch_head[j]);
+			eth->scratch_head[j] = NULL;
 			return -ENOMEM;
+		}
+		eth->phy_scratch_head[j] = dma_addr;
 
 		for (i = 0; i < len; i++) {
 			struct mtk_tx_dma_v2 *txd;
@@ -3365,6 +3369,15 @@ static void mtk_dma_free(struct mtk_eth *eth)
 	}
 
 	for (i = 0; i < DIV_ROUND_UP(soc->tx.fq_dma_size, MTK_FQ_DMA_LENGTH); i++) {
+		int len;
+
+		if (!eth->scratch_head[i])
+			continue;
+
+		len = min_t(int, soc->tx.fq_dma_size - i * MTK_FQ_DMA_LENGTH,
+			    MTK_FQ_DMA_LENGTH);
+		dma_unmap_single(eth->dma_dev, eth->phy_scratch_head[i],
+				 len * MTK_QDMA_PAGE_SIZE, DMA_FROM_DEVICE);
 		kfree(eth->scratch_head[i]);
 		eth->scratch_head[i] = NULL;
 	}
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 88a9b3b23bea..44e72fc29b7c 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1284,6 +1284,7 @@ struct mtk_soc_data {
  * @scratch_ring:	Newer SoCs need memory for a second HW managed TX ring
  * @phy_scratch_ring:	physical address of scratch_ring
  * @scratch_head:	The scratch memory that scratch_ring points to.
+ * @phy_scratch_head:	DMA addresses of the scratch_head buffers
  * @clks:		clock array for all clocks required
  * @mii_bus:		If there is a bus we need to create an instance for it
  * @pending_work:	The workqueue used to reset the dma ring
@@ -1319,6 +1320,7 @@ struct mtk_eth {
 	void				*scratch_ring;
 	dma_addr_t			phy_scratch_ring;
 	void				*scratch_head[MTK_FQ_DMA_HEAD];
+	dma_addr_t			phy_scratch_head[MTK_FQ_DMA_HEAD];
 	struct clk			*clks[MTK_CLK_MAX];
 
 	struct mii_bus			*mii_bus;

-- 
2.53.0


