Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564531;
	b=LPlfDS5TorTw/9AFQ8tXMwOD3VG14h0h/BW8J34Kko61EhsCCdke9LTGaxVsTipKfuXl
	 xP35agvr1qpJ7e4iDGNL6jrtkMpRdRZmNJkiwEAI6IwOMp4dcPZD7ONR9gTB79VWQ5HOR
	 exCvGEBB5iPkXn70sdH85sG107cslUsA9znCyU8lzY3mUE+i/6GNk1F6yMGQTrvPDsVpu
	 OAlOcC2x9k7adep0zKuaGaVjq0B4TGCH37Inq9AE7MQUcMgAbYwUiZbB5i5InGpq2u/5t
	 fI5/KD5gjwoUjweVODaPdCpMf+aF1Vd3CUcaqPP13sN3FE17nkMHEm+Mg1cjHxpncHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S36CQhistSH8OFiCygIPBUbryYm6q91xgmpO/4IyXTg=;
	b=0X4VUaoSNnoC10B/doj3u1Ng1344PYOK2+koeG8GFWxPkK2YlrFdG8Ke9yzmgg5vB+s6
	 UuSBd8ClwVxSCy2jPBKBv0G6ZUio2gBzRC91nYm++MtB/BUn7cRTtPMyzQ/eJ0kXH75BP
	 EuDZtc28cD11nWJR7yYtCXxos1AZszgjY/VUcnte2DbkIEsl3XiWTOvnKf99BVNUIbHpb
	 INZmveNyk9upOr7brJs6ASC/8JoKYhfPjxAloULNfmDhBvNuWaoatj5zabkm5ku1UdADY
	 UTsZhNw0u4vameeWxUhXhC+O5qNLlbLrle6jme5VSj/BQY00yKKHu2P+0g6n2qD1TUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkkzU1Jq;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346D160A2611
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346D160A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkkzU1Jq
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566cf8359cso239907266b.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564529; x=1798169329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S36CQhistSH8OFiCygIPBUbryYm6q91xgmpO/4IyXTg=;
        b=gkkzU1JqWyUblRQWp/odPvay103V+0vejgGYzFxe+FRZTBM2LpJvOVgBg9K8FsdXWc
         ARLJk+AgYrute05a16SaMvPSLNWYhghkENxWOhsqczbDOutvIKvitYqn+W5uJJflSkm6
         79cnMPLzHQbZEniAPGPWLh6o6SiqkzjTf/6cs2wVJW91L2NWMLM2sI2Rgp/lSi/O4rqy
         MMy2njF1lPKXiWHwaBnXxt1M2d5i5K5YmOsuooYD4+Y7tqf1s/cH31YamwJwhYhyojXO
         wili4hsDo2hmFByNQG6Q70J3p8G+vDQu7MD807h8m1md+qnH+OwZBwUaOj8u+BiFCFKw
         mezQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564529; x=1798169329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S36CQhistSH8OFiCygIPBUbryYm6q91xgmpO/4IyXTg=;
        b=NbV87toT0UdL2BjCo6GmSzDE/+eqd68r9Z3VovsA/w32iohttFU8chosS/fqT12dZB
         6MOSgrehhTzrrnymZiVF7winuI2X+2l2R6JsdMLlRFdzTMIdg+pFTxD5TIKTrFQOQ54A
         KiGEUU3C4qKqzgSOgHYEjkcrolZpTM2V7M3e7725+1PkBFoAA+YdvyK8V6q9bhKt9WQI
         z+e+JNXYZewJKoRxrHOVTmy46wxtJj0ungd39Ldip4la1srI7v5s+XqNKNLQbaHNRbFn
         5yyrRAivd5/Zy0VeBqTPyrPgbWa8bB7ZZhx3FP1NUwiWAc0JChzIXe6fsunuuCXNb20q
         Ysxg==
X-Gm-Message-State: AB4q+uG9ckoBNQ9IEnxAXmgUzXfH5lqtjtXhvTPlQBGw3BWC2zyy8ERl
	jNY1YcIObTVITltG/Z3CCONP1aNxRK2nP+6UjV+X4PL5gQK6MARDhYlOYw2DZgsQHgk=
X-Gm-Gg: AZFdTZcLHTkB3vWrylKVXxHUK/wKRAp2EZPqu9zrqZA7H6+SpNm5VsjXboTHO3YZA18
	6dCncfMMcfwePdfT0xTtRc0O/7FH+k9lJLmQqmk1Ks1/dZjeUEEgM/GfKl7OZC1MsGezu/PoroB
	tIGpYtvPGQh/o8aCCa8qaoJIAbMNBJqdmccTwDbxBCL9s41HegWyVnWD2LKJV2Qu5O7ATNm5nl3
	UP30GsWGL1eZp0xdeW6c2PVhZWagHbP55i0nUlC3YCV5LVT9XUvGsEkkB6Y3jE+g2WLDDfoRcaQ
	IxtTSB9RZfdk7Q1PrVz6eKctDGI9+B7bXN5W62bN09lJUqV/yy89mWqZ/FsekN/ubgfaijRlYb/
	QMxBY6zK20iTrh+NdFQKJg4B/qv0ACI8u1v43LustrXWwbfEelmeJZoct1g1rnOEb5dP+yY3Uqq
	KvRl/RYI8qwYgc6g8Z+LQGIv6263bGxcgLkV1vKm3tQyEuSWZtjf/9eQhmy7StE7PKCkzsNsCge
	3v/+y4Ab9DqHhJc+12RPfQYwzrDdx6QyTVSD62c+7V09LnOOZwp8eDcG82nnhs9nJ13/CJMSk/4
	yV4ogYM5F1KdmKhpcCtQO2ExvMIVbsTPprIk5OquMegZw+vMFAJnfJNjRJUwmtLMJe1hap1DrMJ
	rDqI8Tnyq1NPbaojWW1JNaoiD2OXXeLlZ71RjgxhOXVQPMt1FcA0wI2H+K41ulQ==
X-Received: by 2002:a17:907:d716:b0:c55:dc4a:c2c8 with SMTP id a640c23a62f3a-c56bfc86c2fmr43379566b.38.1797564529584;
        Thu, 17 Dec 2026 19:28:49 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:49 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netdev@vger.kernel.org,
	manishc@marvell.com,
	rahulv@marvell.com,
	GR-Linux-NIC-Dev@marvell.com
Cc: willemb@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH net-next v2 5/6] netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass
Date: Fri, 18 Dec 2026 06:29:15 +0300
Message-ID: <20261218032916.44339-6-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218032916.44339-1-GermanAizek@yandex.ru>
References: <20261218032916.44339-1-GermanAizek@yandex.ru>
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

Previously netxen_nic_xmit_frame() mapped all SKB fragments into
pbuf->frag_array[] via netxen_map_tx_skb(), then performed a second loop
over pbuf->frag_array[] with i % 4 and a switch(k) to populate TX
hardware descriptors. Meanwhile netxen_process_cmd_ring() zeroed every
frag->dma field on TX completion, and netxen_release_tx_buffers() relied
on frag_array[0].dma != 0.

Map the linear head directly into first_desc and populate paged fragment
descriptors in the same pass (skipping the fragment loop altogether for
linear packets). Establish the invariant that cmd_buf->skb != NULL
exclusively tracks live DMA mappings:
- netxen_nic_xmit_frame() assigns pbuf->skb only after all fragments map
  successfully (all other writers already set skb = NULL).
- netxen_release_tx_buffers() gates unmapping on cmd_buf->skb != NULL.
- netxen_process_cmd_ring() skips zeroing frag->dma on completion.

These three changes are interdependent and must stay together.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (8s):
  Before: ping min/avg 0.334/0.553 ms, TX4 896 Mbps, RX4 639 Mbps
  After:  ping min/avg 0.277/0.396 ms, TX4 906 Mbps, RX4 647 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  |  28 ++---
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 108 +++++++-----------
 2 files changed, 53 insertions(+), 83 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index b94871cd3ae5..ffda9703612d 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -123,25 +123,21 @@ void netxen_release_tx_buffers(struct netxen_adapter *adapter)
 	spin_lock_bh(&adapter->tx_clean_lock);
 	cmd_buf = tx_ring->cmd_buf_arr;
 	for (i = 0; i < tx_ring->num_desc; i++) {
-		buffrag = cmd_buf->frag_array;
-		if (buffrag->dma) {
-			dma_unmap_single(&adapter->pdev->dev, buffrag->dma,
-					 buffrag->length, DMA_TO_DEVICE);
-			buffrag->dma = 0ULL;
+		if (!cmd_buf->skb) {
+			cmd_buf++;
+			continue;
 		}
+		buffrag = cmd_buf->frag_array;
+		dma_unmap_single(&adapter->pdev->dev, buffrag->dma,
+				 buffrag->length, DMA_TO_DEVICE);
 		for (j = 1; j < cmd_buf->frag_count; j++) {
 			buffrag++;
-			if (buffrag->dma) {
-				dma_unmap_page(&adapter->pdev->dev,
-					       buffrag->dma, buffrag->length,
-					       DMA_TO_DEVICE);
-				buffrag->dma = 0ULL;
-			}
-		}
-		if (cmd_buf->skb) {
-			dev_kfree_skb_any(cmd_buf->skb);
-			cmd_buf->skb = NULL;
+			dma_unmap_page(&adapter->pdev->dev,
+				       buffrag->dma, buffrag->length,
+				       DMA_TO_DEVICE);
 		}
+		dev_kfree_skb_any(cmd_buf->skb);
+		cmd_buf->skb = NULL;
 		cmd_buf++;
 	}
 	spin_unlock_bh(&adapter->tx_clean_lock);
@@ -1764,12 +1760,10 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
 			frag = &buffer->frag_array[0];
 			dma_unmap_single(&pdev->dev, frag->dma, frag->length,
 					 DMA_TO_DEVICE);
-			frag->dma = 0ULL;
 			for (i = 1; i < buffer->frag_count; i++) {
 				frag++;	/* Get the next frag */
 				dma_unmap_page(&pdev->dev, frag->dma,
 					       frag->length, DMA_TO_DEVICE);
-				frag->dma = 0ULL;
 			}
 
 			adapter->stats.xmitfinished++;
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index c41f48e9625d..91f06ec2938b 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -1966,56 +1966,6 @@ netxen_tso_check(struct net_device *netdev,
 	barrier();
 }
 
-static int
-netxen_map_tx_skb(struct pci_dev *pdev,
-		struct sk_buff *skb, struct netxen_cmd_buffer *pbuf)
-{
-	struct netxen_skb_frag *nf;
-	skb_frag_t *frag;
-	int i, nr_frags;
-	dma_addr_t map;
-
-	nr_frags = skb_shinfo(skb)->nr_frags;
-	nf = &pbuf->frag_array[0];
-
-	map = dma_map_single(&pdev->dev, skb->data, skb_headlen(skb),
-			     DMA_TO_DEVICE);
-	if (dma_mapping_error(&pdev->dev, map))
-		goto out_err;
-
-	nf->dma = map;
-	nf->length = skb_headlen(skb);
-
-	for (i = 0; i < nr_frags; i++) {
-		frag = &skb_shinfo(skb)->frags[i];
-		nf = &pbuf->frag_array[i+1];
-
-		map = skb_frag_dma_map(&pdev->dev, frag, 0, skb_frag_size(frag),
-				       DMA_TO_DEVICE);
-		if (dma_mapping_error(&pdev->dev, map))
-			goto unwind;
-
-		nf->dma = map;
-		nf->length = skb_frag_size(frag);
-	}
-
-	return 0;
-
-unwind:
-	while (--i >= 0) {
-		nf = &pbuf->frag_array[i+1];
-		dma_unmap_page(&pdev->dev, nf->dma, nf->length, DMA_TO_DEVICE);
-		nf->dma = 0ULL;
-	}
-
-	nf = &pbuf->frag_array[0];
-	dma_unmap_single(&pdev->dev, nf->dma, skb_headlen(skb), DMA_TO_DEVICE);
-	nf->dma = 0ULL;
-
-out_err:
-	return -ENOMEM;
-}
-
 static inline void
 netxen_clear_cmddesc(u64 *desc)
 {
@@ -2029,12 +1979,14 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 	struct netxen_adapter *adapter = netdev_priv(netdev);
 	struct nx_host_tx_ring *tx_ring = adapter->tx_ring;
 	struct netxen_cmd_buffer *pbuf;
-	struct netxen_skb_frag *buffrag;
+	struct netxen_skb_frag *nf;
 	struct cmd_desc_type0 *hwdesc, *first_desc;
 	struct pci_dev *pdev;
-	int i, k;
+	int i, k, nr_frags;
 	int delta = 0;
 	skb_frag_t *frag;
+	dma_addr_t map;
+	unsigned int headlen, len;
 
 	u32 producer;
 	int frag_count;
@@ -2071,24 +2023,37 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 	pbuf = &tx_ring->cmd_buf_arr[producer];
 
 	pdev = adapter->pdev;
+	nr_frags = frag_count - 1;
+	headlen = skb_headlen(skb);
 
-	if (netxen_map_tx_skb(pdev, skb, pbuf))
+	map = dma_map_single(&pdev->dev, skb->data, headlen, DMA_TO_DEVICE);
+	if (dma_mapping_error(&pdev->dev, map))
 		goto drop_packet;
 
-	pbuf->skb = skb;
-	pbuf->frag_count = frag_count;
+	pbuf->frag_array[0].dma = map;
+	pbuf->frag_array[0].length = headlen;
 
 	first_desc = hwdesc = &tx_ring->desc_head[producer];
-	netxen_clear_cmddesc((u64 *)hwdesc);
+	netxen_clear_cmddesc((u64 *)first_desc);
 
 	netxen_set_tx_frags_len(first_desc, frag_count, skb->len);
 	netxen_set_tx_port(first_desc, adapter->portnum);
+	first_desc->buffer_length[0] = cpu_to_le16(headlen);
+	first_desc->addr_buffer1 = cpu_to_le64(map);
 
-	for (i = 0; i < frag_count; i++) {
+	for (i = 0; i < nr_frags; i++) {
+		frag = &skb_shinfo(skb)->frags[i];
+		len = skb_frag_size(frag);
+		map = skb_frag_dma_map(&pdev->dev, frag, 0, len, DMA_TO_DEVICE);
+		if (dma_mapping_error(&pdev->dev, map))
+			goto unwind;
 
-		k = i % 4;
+		nf = &pbuf->frag_array[i + 1];
+		nf->dma = map;
+		nf->length = len;
 
-		if ((k == 0) && (i > 0)) {
+		k = (i + 1) & 3;
+		if (k == 0) {
 			/* move to next desc.*/
 			producer = get_next_index(producer, num_txd);
 			hwdesc = &tx_ring->desc_head[producer];
@@ -2096,25 +2061,28 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 			tx_ring->cmd_buf_arr[producer].skb = NULL;
 		}
 
-		buffrag = &pbuf->frag_array[i];
-
-		hwdesc->buffer_length[k] = cpu_to_le16(buffrag->length);
+		hwdesc->buffer_length[k] = cpu_to_le16(len);
 		switch (k) {
 		case 0:
-			hwdesc->addr_buffer1 = cpu_to_le64(buffrag->dma);
+			hwdesc->addr_buffer1 = cpu_to_le64(map);
 			break;
 		case 1:
-			hwdesc->addr_buffer2 = cpu_to_le64(buffrag->dma);
+			hwdesc->addr_buffer2 = cpu_to_le64(map);
 			break;
 		case 2:
-			hwdesc->addr_buffer3 = cpu_to_le64(buffrag->dma);
+			hwdesc->addr_buffer3 = cpu_to_le64(map);
 			break;
 		case 3:
-			hwdesc->addr_buffer4 = cpu_to_le64(buffrag->dma);
+			hwdesc->addr_buffer4 = cpu_to_le64(map);
 			break;
 		}
 	}
 
+	/* Only commit skb after all DMA mappings succeed; skb != NULL
+	 * tracks live mappings for netxen_release_tx_buffers().
+	 */
+	pbuf->skb = skb;
+	pbuf->frag_count = frag_count;
 	tx_ring->producer = get_next_index(producer, num_txd);
 
 	netxen_tso_check(netdev, tx_ring, first_desc, skb);
@@ -2126,6 +2094,14 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 
 	return NETDEV_TX_OK;
 
+unwind:
+	while (--i >= 0) {
+		nf = &pbuf->frag_array[i + 1];
+		dma_unmap_page(&pdev->dev, nf->dma, nf->length, DMA_TO_DEVICE);
+	}
+	dma_unmap_single(&pdev->dev, pbuf->frag_array[0].dma,
+			 headlen, DMA_TO_DEVICE);
+
 drop_packet:
 	adapter->stats.txdropped++;
 	dev_kfree_skb_any(skb);
-- 
2.55.0

