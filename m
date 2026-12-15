Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325142;
	b=bnbrGlyP35j/HIb8QannodKUTxrwz/7IsbEcaTU9tKW7D/LYsZDPpCSl6duxfLPTkl8F
	 yPeC5J4S+f+pwljf7Sej/16LrHYQC6RnRm8zy3E58HLDThKRjP2ixR4lNJjGAmLeSMj0+
	 /OeW1VggrLl1newi++KHOrRnqurzLBWU3/4E4dxMBoCuHPuLVsv2EG/JSgJmERP2pJ6QH
	 kmnXA47gJkgru8sjJbFfvUkLP3bZ3y1crAFanOLPPYIAsWU0IkjPQsXDth9V6pKRv2SKA
	 0B/rHpsZLxr2WWUeVL1Ed6ofGmPKat4jOu4wpjPJN6mZZqYy/VnYVyoJjKKLEyuNkfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X+pjJhc4U7uWl6EwFWVU9Ejtf0m17BqzID+6LeqrbHM=;
	b=QRaj1kTHOOmAlBRE4x1Mw3SVk5OtUiG50c1mHkaW6XQ6l2L3xaEeTVSL1dhIWS4W4kDG
	 Elog6CAVcncSzlJQMMKdOI+7G4BodHFONM4S2GXGy4BWgnCd9jxSqreKrlKLFdMwB8HSh
	 4SGsvSmaiQIFXQ+2lVg79bM9uhYKBRoBfX6L+RlqiJphTuqXJdtnxCqRVRvt987a4F0iS
	 r0V2X0MWYlrXiDL/sHdrQX/9LAXmvNCZVnYC6UUes9dl+i7lCp8JWSnzwAfDM9KkChsQd
	 Z193aurZKJmnIuglqZ0+d/UhlJt6aWpMijFscJMpFGj8yFe2v+3cHCk0mFxL77Dl1bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYkSzPqK;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A7C606A6A7
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A7C606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYkSzPqK
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c527383d51eso84117166b.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325140; x=1797929940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X+pjJhc4U7uWl6EwFWVU9Ejtf0m17BqzID+6LeqrbHM=;
        b=yYkSzPqK20eIF39xIN8WA9SCvYmzNU7Ha8IKBUOCyhLMsJOk1eEqZrJmehqPVEIIQr
         XQ71361L9OPE5x0XBjp7u9RykZVnwMsWzR0cC8USHFC56hnF+Lhoyi+dk0Fi3Rdu+aPy
         0XLQkW41vlsfizDFBn+y7QHjRHBUjHFscmAHn3xl45ZHni3I8ejN4+z14Wy3zh/Vt5uU
         IBM4f0AKmPmQYloTqyq6soglbEr+w6miItXIWZWol0jnACnrTxk5Q16QXDDBfT4DiQwA
         gV+xrZS5AIZpBnt1wngE3UvnOj1nFrnoi2X2vcLxv36yjtD9Xj02IPrmr2GEd88nakQl
         eu2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325140; x=1797929940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X+pjJhc4U7uWl6EwFWVU9Ejtf0m17BqzID+6LeqrbHM=;
        b=N30wBc93sPjBBwKlPCgeMxYDkYoVa2IddiChgVINMz9nwj3Q2rqE1ie/sQI4lthDfK
         QWRGwSZriAALnxDU8EZu0T0i3ymNl3Uuilqi7jifoLNwf12XdcJi5IxwwMw8rQOH7u8h
         cfYf3dQ3Y5gswIon0fDfl342SloL5fn7DZMpMC09bStVhK4/7t2+0qXxxXecjMvUJSTq
         1Lw9/ArjIzBmAQ2f/quaMQ/5Vumwpa60a9NQop6zQMMgE0xXYRSE8O2pgfJxXY+1jIY6
         ++hWKIksg9TVpcp6/KFlbiFLGM7MERtaN0ECNCE2JWWcFCVA8STBAzxmurvAck77dpro
         eDIg==
X-Gm-Message-State: AB4q+uHUKSX709+LWS0CStenWe0Fju0z/uHQeWs+upckWTlhI5TLJx4+
	qFaLNhSvlr2HhVMNPw7Y6XEynKtL+VtJkEboFceHi3VHztn9NMrR4G7u+S1dpAz7VQ4=
X-Gm-Gg: AZFdTZfSvwySi6YCU6NmBoOlJcqR4R/T+bz+OrU6E2hUOfZyrR0SV3uE7wRK0baLJcY
	CwSbM+eRNY+ftmO8uiNkJ2Fuih92mT0i8acZAwugmXY+vamAiitPA9bgvq9VSOK1KnxGZHizRWN
	3g5+P0te95Mfg1D5t6MahHumtNUIom3uoPLS/P5WZMozp8xckWkyyobSYb0JvNi4YjbBrfxKjnp
	CqBTTSp+f15QQsP2AW7Yy52bTQM/ITCwlRWXo8Z6asahESp6i+h4dUPyy1tDfm/hCcKdt+ubozu
	rPTU5lICBtSlRicgnVBN+YQdFa2++IVJHHyM1nkxyRAokbHiynaILmAnHYwUUtFe+6SL4Cy8wi7
	PCjOEpuLcUbxzLx8ca2/pEPlW2yYICFpBAIJmeT3RQrdKkwrLkWuHyCqPyA/nO3jTExHEly3FZ9
	di4zy+TV7/8tB+0F/9dwxye2BkaWEMQMjgDGa/cGZV/4lwt/TEJwZHpl9oIql5gpC0C5iKGUerr
	F6X5BzpDrx0y8mN0mCtXCXvTqOzFO7B4CRmhQ91Wdtkf+NXhbVbbCDSLgdE8UGVJmk9KNsWukM+
	ekgP70Z2vneyHS0fw7iqCUBQ+Xre5IWAGnIFqdxqQT/VJTce2Z9abqhccG/Lf+WaQwum549tU1n
	Q3Y3pRUKPiad7VWFfdjcjocKRnh//4ABYGsZXuhIj
X-Received: by 2002:a17:907:728d:b0:c56:5a5f:fa38 with SMTP id a640c23a62f3a-c565a6060a2mr58170166b.14.1797325140270;
        Tue, 15 Dec 2026 00:59:00 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:59:00 -0800 (PST)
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
Subject: [PATCH net-next 5/6] netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass
Date: Tue, 15 Dec 2026 11:59:12 +0300
Message-ID: <20261215085913.21936-6-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215085913.21936-1-GermanAizek@yandex.ru>
References: <20261215085913.21936-1-GermanAizek@yandex.ru>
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
frag->dma field on TX completion even though cmd_buf->skb alone tracks
live TX buffers.

Map the linear head directly into first_desc and populate paged fragment
descriptors in the same pass (skipping the fragment loop altogether for
linear packets). Gate netxen_release_tx_buffers() on cmd_buf->skb so
the TX completion hot path no longer zeroes frag->dma entries.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (8s iperf3 + 40-packet ping, back-to-back A/B vs P1-P4):

  Test (eth2 -> 192.168.5.1)    Before (P1-P4)       After (P1-P5)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg      0.334/0.553 ms       0.277/0.396 ms
  iperf3 TX 1 stream (8s recv)   628 Mbps             722 Mbps (+15.0%)
  iperf3 RX 1 stream (8s -R)     389 Mbps             615 Mbps
  iperf3 TX 4 streams (8s recv)  896 Mbps             906 Mbps
  iperf3 RX 4 streams (8s -R)    639 Mbps             647 Mbps

Full series (10s): Stock TX4 904 Mbps (391 retr) -> P1-P6 934 Mbps
(2 retr), RX4 655 (P1-P4) -> 673 Mbps.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  |  28 ++---
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 105 +++++++-----------
 2 files changed, 50 insertions(+), 83 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index c8b383be1897..3779bf38c66d 100644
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
@@ -1763,12 +1759,10 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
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
index 62a265f577bb..694d2589dddc 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -1964,56 +1964,6 @@ netxen_tso_check(struct net_device *netdev,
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
@@ -2027,12 +1977,14 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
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
@@ -2069,24 +2021,37 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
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
@@ -2094,25 +2059,25 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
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
 
+	pbuf->skb = skb;
+	pbuf->frag_count = frag_count;
 	tx_ring->producer = get_next_index(producer, num_txd);
 
 	netxen_tso_check(netdev, tx_ring, first_desc, skb);
@@ -2124,6 +2089,14 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 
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

