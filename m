Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755917;
	b=sGqwII89Ld4N2Epq1OqoV18/3M/DIL2RcR3SMTg12uEYGKqlNAS9skGK9VZHQuRRwpV+
	 qKfcsxrQ9ima+xkBTj8OCIG5wEzsU3ZyJeK8GvnRqjKaqJMGYUPhUMOMEpfVuFE95cN/z
	 QmQqz9LkB7pOu7cfAjj0JnaExDZO4TW3zRfKUfW05JAC3XyxqNMQljgmGG9amek1wE6eB
	 QjkIMJl/GqwuEoHyPysEtlbnYBFkuoTEupu7qBpgB5IkhkwHFWBp/vGIOnBCk+gVmKkCw
	 2wnu/zry7qo7ZOgnpd0f5z/yrBjl0lUt2N7z4qLxm8CQwVtZTV1Qdb8keNbx3LEKAhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iVpur0N03Bt/7lhfq1MjP+aMmrwp3VW/+2uAz5p5tDU=;
	b=3xNLh+FbudwxUlldEY3RMDDW8zGi7LA1RONV1b+z5jrNwWSUYfCPu4P81AbaSQqOmAVu
	 4LyJhFU0ElERXobuLVoQqvjbg+GQF9y6U7IwGVubfseRlRfZTW7rXY55C1HPYpkp9k2wZ
	 +uKJWYl5AQFeQI/j53vEyVMyh+an+KdLWnWHERlSrXx7BhGPm/QB0NLYnlEmnnYB4ATRk
	 XCmdgBANz/9BaQ4Dl5z2jcRFn1vqQPJHBj0Y86xoqCO0f1CXYZwW4OvxMNQasjnC2dtjR
	 HHINt9kSRsC9Lfpz/6G5GLzrLnH3QJ7MeXhUPs30VzTaA363CQyhyfgumCkpQuQabtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=DlYKHkxJ;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E0B60A3803
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E0B60A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=DlYKHkxJ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f5675d6bc8so20250195ad.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755916; x=1798360716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iVpur0N03Bt/7lhfq1MjP+aMmrwp3VW/+2uAz5p5tDU=;
        b=DlYKHkxJcbTIZ3dtlM9qakuKcVXODfXe3bS+q7nLdZloboK9SWY/fNjULoVdXWSXpD
         Dwifr1hbBhmHHYrPOnw7gN3TvwFCSiL5hlydOHeg5sIAvr7o6NF0H5CxSo774kX/B3gC
         rKdx5WzSNaX5382DPM1kkr+zQU9pLzW4rafMvp0WPhYBr6uTDmItEzyIyH9pLhjGSY5w
         ImhQvlvVADbJgxwe89OyHef/aC3UkOfJqeTP1bbVzXBqM/Qp/J8fKO5bUTf7lgGZd3Bk
         EDmoS/5hfVdHB6RqA72EDdcqofWXnw/y8nVksQhkLQ1BA3z1ywhur9HLmBeBkGf+tx/P
         ZeAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755916; x=1798360716;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVpur0N03Bt/7lhfq1MjP+aMmrwp3VW/+2uAz5p5tDU=;
        b=q1CSOKpr2DOHhfgCntZ0D+IGn9uQJUjJD1HdmpL8iy7XS8VlvnaCinnFIcm3tMcKr7
         w6D7ShAFNEST5CiTHJsQaW+3LuePNDtqb7+bHoz6tL8n7DZ62zA6Prlh4jr7qR3ixl+9
         A/VMgq9EutoG043+uYJhMHfuJqeP/lte0QynuNucvRDdET54d86NT5vxxH2TP4hyBTWg
         QwnL3bqtifPTwUK34rNmPx9tClB4ojFsJcmZX4RhQv0G85h9T2cwdiZDUpiCDOGgFxWo
         hc1PzUUSXWJWNtPLLCs7h1s0YkyNq96X6TyfAiX5v9eFg5Az1ZSAiTWbbMNV2lfJFGfG
         YcLg==
X-Forwarded-Encrypted: i=1; AL+hErFOvuvU4bQUXf51tw46YH5TknbtSh5nFZkyYeYrolr3C8JAy9g/kRf1RQARuLiiWUs3+Vxqh/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsyttTBRUtpKeflejxKEmeZS9+Jt4T6y1H4smfCh/aFsVru3pt
	Wac8Fp8QbPG0TAmEXiHjYan+8Fs8rxDW+bXOpS/9fDE53k3OsfEYcA4J59uU6zX9FTY=
X-Gm-Gg: AZFdTZcv0+Wvnxa5Bvnz2LWQcm//m2cfZg73W+Yj8qn0px81hRQF0uONHBkWh71S7a9
	4fOzgQcx2ZIujl3JWdWz5Z3cKWw6KEZ8Pj3eP40tSdbXDurMyP/XsC1YEyQZNFerItP1GqzRAnq
	ImFVJzE0DyjRCds0UBjEoHdcXTHYWXZsR//rh895gZEfVvk0bQkshaHnIvH4SFwpKOM1tPu5hgZ
	s/mCQIUBiTS6QY6PBr1vHeplaTGRiXJ19HASsYsMATMCWOM0KxKWYvl6qyyjDBeSg7+9A3WLT94
	m5JBPrLnaec/Yt276rRborTvbpC7rZBY4UXutjoWBSsax4e8OzWynfm7ib9E6ZRF+S/B2g3Ujp5
	c5uXj/ifDkucgEPwtZElUS1a07sYz4/K6nm7M+JBPcyfLI0D1GTuQUIxT1peiYLWeqVsXOQZ6fA
	4u1e4qyxHtW+vLjHmwmNny9CHUimXvmn4thCWdjjfoBCesX2tIE6dHwx4sun16rVsTxvmoXvmaf
	T8+NBsapDLwGLeX8FpLb8BvVlMBG3J77viRf4XkmQbPqwyKlxkyZFy8gyrqyYa86t2dyULgddmN
	/c9NCx0bZi81S+rWPGDYIkBWHIbHVffaUaH73cZi4TdvRyOgqVU1NCA+q6SjxFRWPCUGK1SuNZD
	P0dtnDN1uyYTKzNcJgDQZW3Rqi8iIjXuhSwg=
X-Received: by 2002:a17:902:fc4f:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f590d50c16mr32032825ad.28.1797755916566;
        Sun, 20 Dec 2026 00:38:36 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:36 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next 5/7] net: ftgmac100: Handle zero-length TX segments and use napi_consume_skb()
Date: Sun, 20 Dec 2026 08:38:30 +0000
Message-ID: <20261220083900.1-6-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid submitting zero-length DMA mappings or zero-length TX descriptors
when a paged skb has skb_headlen(skb) == 0 or contains zero-length
fragments (for example after TC/eBPF header pop):
- Pull up to ETH_HLEN into the linear head when skb_headlen(skb) == 0.
- Skip zero-length fragments in ftgmac100_hard_start_xmit(), mark LTS on
  the final actually-mapped descriptor, and unwind only mapped
  descriptors on DMA mapping failure.

Also switch NAPI TX completion from dev_kfree_skb() to
napi_consume_skb(skb, budget) so completed TX skbs use the per-CPU NAPI
recycle cache while non-NAPI cleanup paths keep dev_kfree_skb_any().

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 82 ++++++++++++++++--------
 1 file changed, 55 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index ba5afae03ff62..d65225b04dc96 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -707,7 +707,7 @@ static void ftgmac100_free_tx_packet(struct ftgmac100 *priv,
 				     unsigned int pointer,
 				     struct sk_buff *skb,
 				     struct ftgmac100_txdes *txdes,
-				     u32 ctl_stat)
+				     u32 ctl_stat, int budget)
 {
 	dma_addr_t map = le32_to_cpu(txdes->txdes3);
 	size_t len;
@@ -721,12 +721,16 @@ static void ftgmac100_free_tx_packet(struct ftgmac100 *priv,
 	}
 
 	/* Free SKB on last segment */
-	if (ctl_stat & FTGMAC100_TXDES0_LTS)
-		dev_kfree_skb(skb);
+	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
+		if (budget >= 0)
+			napi_consume_skb(skb, budget);
+		else
+			dev_kfree_skb_any(skb);
+	}
 	priv->tx_skbs[pointer] = NULL;
 }
 
-static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
+static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv, int budget)
 {
 	struct net_device *netdev = priv->netdev;
 	struct ftgmac100_txdes *txdes;
@@ -746,7 +750,7 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 		netdev->stats.tx_packets++;
 		netdev->stats.tx_bytes += skb->len;
 	}
-	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
+	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat, budget);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
 	/* Ensure the descriptor config is visible before setting the tx
@@ -759,13 +763,13 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 	return true;
 }
 
-static void ftgmac100_tx_complete(struct ftgmac100 *priv)
+static void ftgmac100_tx_complete(struct ftgmac100 *priv, int budget)
 {
 	struct net_device *netdev = priv->netdev;
 
 	/* Process all completed packets */
 	while (ftgmac100_tx_buf_cleanable(priv) &&
-	       ftgmac100_tx_complete_packet(priv))
+	       ftgmac100_tx_complete_packet(priv, budget))
 		;
 
 	/* Restart queue if needed */
@@ -813,9 +817,9 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 					     struct net_device *netdev)
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
-	struct ftgmac100_txdes *txdes, *first;
-	unsigned int pointer, nfrags, len, i, j;
-	u32 f_ctl_stat, ctl_stat, csum_vlan;
+	struct ftgmac100_txdes *txdes, *first, *prev = NULL;
+	unsigned int pointer, end_ptr, nfrags, len, i;
+	u32 f_ctl_stat, ctl_stat, prev_ctl_stat = 0, csum_vlan;
 	dma_addr_t map;
 
 	/* Drop packets while hardware is quiesced after a failed MAC reset */
@@ -843,8 +847,15 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		return NETDEV_TX_OK;
 	}
 
-	/* Read fragment count after csum prep and padding, which may
-	 * linearize or pull fragments from the skb.
+	/* Ensure the linear head is non-empty so we never submit a
+	 * zero-length DMA mapping or FTS descriptor.
+	 */
+	if (unlikely(!skb_headlen(skb)) &&
+	    !pskb_may_pull(skb, min_t(unsigned int, skb->len, ETH_HLEN)))
+		goto drop;
+
+	/* Read fragment count after csum prep, padding, and head pull,
+	 * which may linearize or consume fragments from the skb.
 	 */
 	nfrags = skb_shinfo(skb)->nr_frags;
 
@@ -867,7 +878,8 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 
 	/* Grab the next free tx descriptor */
 	pointer = priv->tx_pointer;
-	txdes = first = &priv->txdes[pointer];
+	first = &priv->txdes[pointer];
+	txdes = first;
 
 	/* Setup it up with the packet head. Don't write the head to the
 	 * ring just yet
@@ -877,8 +889,6 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	f_ctl_stat |= FTGMAC100_TXDES0_TXDMA_OWN;
 	f_ctl_stat |= FTGMAC100_TXDES0_TXBUF_SIZE(len);
 	f_ctl_stat |= FTGMAC100_TXDES0_FTS;
-	if (nfrags == 0)
-		f_ctl_stat |= FTGMAC100_TXDES0_LTS;
 	txdes->txdes3 = cpu_to_le32(map);
 	txdes->txdes1 = cpu_to_le32(csum_vlan);
 
@@ -890,6 +900,8 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
 
 		len = skb_frag_size(frag);
+		if (unlikely(!len))
+			continue;
 
 		/* Map it */
 		map = skb_frag_dma_map(priv->dev, frag, 0, len,
@@ -897,23 +909,35 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		if (dma_mapping_error(priv->dev, map))
 			goto dma_err;
 
+		/* Flush the previous fragment's txdes0 now that we know it is
+		 * not the last descriptor, avoiding any uncached RMW.
+		 */
+		if (prev)
+			prev->txdes0 = cpu_to_le32(prev_ctl_stat);
+
 		/* Setup descriptor */
 		priv->tx_skbs[pointer] = skb;
 		txdes = &priv->txdes[pointer];
 		ctl_stat = ftgmac100_base_tx_ctlstat(priv, pointer);
 		ctl_stat |= FTGMAC100_TXDES0_TXDMA_OWN;
 		ctl_stat |= FTGMAC100_TXDES0_TXBUF_SIZE(len);
-		if (i == (nfrags - 1))
-			ctl_stat |= FTGMAC100_TXDES0_LTS;
-		txdes->txdes0 = cpu_to_le32(ctl_stat);
 		txdes->txdes1 = 0;
 		txdes->txdes3 = cpu_to_le32(map);
+		prev = txdes;
+		prev_ctl_stat = ctl_stat;
 
 		/* Next one */
 		pointer = ftgmac100_next_tx_pointer(priv, pointer);
 	}
 
-	/* Order the previous packet and descriptor udpates
+	/* Mark the final actually-mapped descriptor with LTS */
+	if (prev)
+		prev->txdes0 = cpu_to_le32(prev_ctl_stat |
+					   FTGMAC100_TXDES0_LTS);
+	else
+		f_ctl_stat |= FTGMAC100_TXDES0_LTS;
+
+	/* Order the previous packet and descriptor updates
 	 * before setting the OWN bit on the first descriptor.
 	 */
 	dma_wmb();
@@ -948,17 +972,21 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	if (net_ratelimit())
 		netdev_err(netdev, "map tx fragment failed\n");
 
-	/* Free head */
+	/* Free head and all mapped fragments up to end_ptr */
+	if (prev)
+		prev->txdes0 = cpu_to_le32(prev_ctl_stat);
+	end_ptr = pointer;
 	pointer = priv->tx_pointer;
-	ftgmac100_free_tx_packet(priv, pointer, skb, first, f_ctl_stat);
+	ftgmac100_free_tx_packet(priv, pointer, skb, first, f_ctl_stat, -1);
 	first->txdes0 = cpu_to_le32(f_ctl_stat & priv->txdes0_edotr_mask);
 
-	/* Then all fragments */
-	for (j = 0; j < i; j++) {
-		pointer = ftgmac100_next_tx_pointer(priv, pointer);
+	for (pointer = ftgmac100_next_tx_pointer(priv, pointer);
+	     pointer != end_ptr;
+	     pointer = ftgmac100_next_tx_pointer(priv, pointer)) {
 		txdes = &priv->txdes[pointer];
 		ctl_stat = le32_to_cpu(txdes->txdes0);
-		ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
+		ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat,
+					 -1);
 		txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 	}
 
@@ -1004,7 +1032,7 @@ static void ftgmac100_free_buffers(struct ftgmac100 *priv)
 		if (!skb)
 			continue;
 		ftgmac100_free_tx_packet(priv, pointer, skb, txdes,
-					 le32_to_cpu(txdes->txdes0));
+					 le32_to_cpu(txdes->txdes0), -1);
 	}
 
 	priv->rx_pointer = 0;
@@ -1439,7 +1467,7 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 
 	/* Handle TX completions */
 	if (ftgmac100_tx_buf_cleanable(priv))
-		ftgmac100_tx_complete(priv);
+		ftgmac100_tx_complete(priv, budget);
 
 	/* Handle RX packets */
 	while (work_done < budget) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

