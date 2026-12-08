Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754315;
	b=wdo4BPNUp+UxKWEwiziT2hVS9jGp4oioN852F6Lrs2MQKu3pjAfRK8LGRL5RQ4TGuxng
	 uZwZ/+oDp/mMlJLsec1/CDR+JGkGsuICGBzgipQfMqDQlxB/sva5LZfVAJt7oRTgrQtPn
	 54cmGbgIQfXvTP5DwoQcIATd+ijC9i57PBCsJe4qweSrhny6chQ/Y3bm4Q/US7Y8cqgCs
	 1BF90u/o98FUTY5tPLiAow4lGnb1WxX7kDSn0Av8cqfZicxUODQLvy0zufR9H5Tz+uW2z
	 f+CJJZ1aLLADkOkO1FK3apyU+34BlFGoPJ1CvDkPxrZP+9MmirGJ5fQ6ogGTrePLI2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=qb3nAFugrmLHTSe5YIzN28OsaasvGMP1GRf4he02Iq4=;
	b=ZmEslHa2glj+/sI5w9W/2pSmXIw6dqUQe+8xPzKp0Uk6rvI9TBcjXzwxvjvvV+hAIXnM
	 DNGRfbsTQi05MkdZz315vkJjTtY7zxRqwbGba3GNEpWEU+zaN1gLwePNrw7nZhpaqmHIv
	 hQn6aSrjBkJEyu9syuN1YblmSOjBr+7haDn8wJHm/jKwq3PoLlt6VHD6yNGw69MXqp2C8
	 Fc1HxXBqB3bGOqIbzVKUhlM3X8GFWw/wiOQw4f+dO3Jv7bMlFex8rIE/jfdvgIzAoJiJM
	 nscAzxYwWR1WPr0xRNNuDvntEs+JsGWJv55IqFJhTOmwDgAsNEx7PpJrooDixo1UGyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vymgfYc4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B6D606A69C
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B6D606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vymgfYc4
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so86575a12.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754310; cv=none;
        d=google.com; s=arc-20260327;
        b=KghphQLIWVMX9AsTdCUW7lE3Ay5Xl3rdhjcIHKQ5qmKVga7R6KgOLWOmf0r/C6Q6Mu
         6UH2w+aDQfC13FTmsU0xovinmxApK6ERLYzhQI0Xg7hwq7NUJjKaVT2/sbem/RSsr7MN
         ol2KKCAip6dBWNaEAzzXZTp5TUD+8MLx0h9N+6grZ1lgF9WhdvRBkQBUvRlvHCjwO/gj
         o4R+9TZdzhV9yb67Ne3zAc326naBGcJvQ04EWrHCcU1jRpfWZglKBCrEEcvGnnJF56wO
         5ZtZhKw3prIv8s3u6HRvMU3HXKpNkuapW9Mxfhc5X6HKZmWsgOi2AcVTBF4x81u8mJKl
         UY7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qb3nAFugrmLHTSe5YIzN28OsaasvGMP1GRf4he02Iq4=;
        fh=pXN5YWS4xi5+FYFpEPbtthfrpOnXdPzaY4TCUmubHao=;
        b=atMUkWh4+a3LFLD20zlI+VDgK3NZnjyICyeDQdC67xt15lI16ud8gSl0BNn11OmGxt
         hfKjqnn5btM7JOylVlHbVaA4T+N5CX9hfp9w1Fy/mz9aQJDcdt/EuKrHAUkVyY8Dt51C
         1XAM4o/ucHeWII7QCY+7zjSaSgK5rmXtWTHxgu9PtjO1bvH/2UlN9KtlZVuj3ntcary2
         WR98yiaxE7b0Z3dqbKIX36ij0CtJiZ/91eAEymkk+PscQM47CkQeNshTej3zRU/GuNBe
         E33j4fNwk+nvIEjBhhBprm9HPu3udV9IORX7FCLentGffkD1hS4rT39ubwlPZGCv54q3
         NpmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754310; x=1797359110; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qb3nAFugrmLHTSe5YIzN28OsaasvGMP1GRf4he02Iq4=;
        b=vymgfYc48t/vJ0hE80tEfjfChFN0XGCtveSsud3yYf+40yZJQ6/hdOKtokLrezCji9
         pCrxs2OsdXGkn7Irk2ovC/lptyo1xU595VLMeFIjn5Qsx9tN5I3AcJH1sQ9po1dgrdd8
         pLHs/vxfEz4WZdHlBnE3PPPQOpYuH/mOcjAjO+j0q5Z3w5mbrcd5nmdrNJqZsg0kwQ9S
         Jx6frhQ+saLxZsG2iVYqfqvssfJAfIl1ZK3efxxp6A1Ovod35g8ok2QJltkNfAnMKtdN
         EjFkAHLsK3L470Uxc9SUaLukOKV8LS8ZdXNlUz8+sHxxwCzB9qqYL8gTDUk0nim4+VtO
         I1VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754310; x=1797359110;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qb3nAFugrmLHTSe5YIzN28OsaasvGMP1GRf4he02Iq4=;
        b=XeSXF0Ds6V6W2roGMEuqJmTTGyJm7AhhCvIgwvlfKUgBlFmbQ+lLKLbwqiv7owRtnH
         daIpAVrweOgnTtgADTJ9AXGfd6qFlWohpCh08VSFnCcUmRao8YICvLJBfIZFeG2Eh9Fg
         zC/7yZgGndtfXZwSCKCMqrUwrcvK1qWHeuEVlD6S9aGoU6wSp63rIYNYmJj9WRPsMjp7
         j02XKfVziy/SmeehtsOK5eW7KE1zf76wr4QRkXMXDnK2gm1JV3pAWLqPGF6ST9hmfCe0
         TRDc9Rqqn1LKnAedNTlgCwkMod1++eXctPRvtnAaJMlTBND/8r0kHmWeJ4IGImcbW1of
         yUdg==
X-Forwarded-Encrypted: i=1; AL+hErGBaeyR5gnK2H0nh92MDbAz7P6pcoTmFqmWOYJEt3wV4ACpSmGuxg8Cp5wGpszB3nSdp7xXrQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6KNcqeqkFraSs7+ucv0vD5rm/iQbPxSA3S5ZyvpQysU9GytqR
	Hdjc75OLItKLKpP5OliaoAVNe6u2ytWYoVqp+Nlj41uB1vaSU6q05cGwNB3MSf+KOQbkAE/WT+J
	L/QQoC47uIVrEF+gUyQamfY0Vq/Fb8Mo=
X-Gm-Gg: AZFdTZc5p1+PyuM+Nxoj54aYUcF49MM5UrF9N9TIgJfCqcXOA6mPaXHB5mqecinMxtp
	7lkOkYzMOHUjFFgSexWfBY0I4NJ4rh0TQOEvZLVDv4sgtl93RUI2DSA7ADSSgLaJnYq0JyWNyTO
	Za/7FcuWpDCB9aimjAMcILyPdBk5x48rQH45GG9+KvKraT4xUttZqmR8C/+c0095fNRXhUWupaF
	pyIV7zqYlp9Cq1lhbTFXm+tRfAdS2IB8pxzRBpmCXoZPAeuyFzSuSfMWs3ubEgN6b7qN5yuRt+7
	c4DyCLh613w6gb0ekeE6US21XGCOxWyWLaaJkOb4e4QmWOQtcoojIchq76fry4x6z4dzyBuvOv0
	d8OFjoet46dfykSHS9zqSIdIIZhSOnbFdbakfqfBkJXI7ckRT14ibF/w2GoI4Q/Js672wI+9/O/
	2CHpz/NaSyI1276BwDZMtk66nWpOZfFe4ipkDkexruT3BRYZis
X-Received: by 2002:a05:6402:2b9b:b0:6be:5c8:cc6a with SMTP id
 4fb4d7f45d1cf-6be05c8cd0cmr289151a12.35.1796754310203; Tue, 08 Dec 2026
 10:25:10 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 21:25:33 +0300
X-Gm-Features: Aa3M54pu9HYDpz4nibrnnO8Njtqp5-1vd-nIWkjhNRwH6m2ekE4ZRgwa01aeQcQ
Message-ID: <CAMnMt5bxZ8XxgHGua+jafpyJb5KCvpJydQe+05aPRwMFa45MwQ@mail.gmail.com>
Subject: [PATCH 5/6] netxen_nic: fuse TX DMA mapping and descriptor fill into
 a single pass
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 14bab6e1ffcf98b8ebec89437643f2dcd5b071dc Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 20:24:15 +0300
Subject: [PATCH 5/6] netxen_nic: fuse TX DMA mapping and descriptor fill into
 a single pass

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

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index c8b383be1897..3779bf38c66d 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -123,25 +123,21 @@ void netxen_release_tx_buffers(struct
netxen_adapter *adapter)
  spin_lock_bh(&adapter->tx_clean_lock);
  cmd_buf = tx_ring->cmd_buf_arr;
  for (i = 0; i < tx_ring->num_desc; i++) {
- buffrag = cmd_buf->frag_array;
- if (buffrag->dma) {
- dma_unmap_single(&adapter->pdev->dev, buffrag->dma,
- buffrag->length, DMA_TO_DEVICE);
- buffrag->dma = 0ULL;
+ if (!cmd_buf->skb) {
+ cmd_buf++;
+ continue;
  }
+ buffrag = cmd_buf->frag_array;
+ dma_unmap_single(&adapter->pdev->dev, buffrag->dma,
+ buffrag->length, DMA_TO_DEVICE);
  for (j = 1; j < cmd_buf->frag_count; j++) {
  buffrag++;
- if (buffrag->dma) {
- dma_unmap_page(&adapter->pdev->dev,
-       buffrag->dma, buffrag->length,
-       DMA_TO_DEVICE);
- buffrag->dma = 0ULL;
- }
- }
- if (cmd_buf->skb) {
- dev_kfree_skb_any(cmd_buf->skb);
- cmd_buf->skb = NULL;
+ dma_unmap_page(&adapter->pdev->dev,
+       buffrag->dma, buffrag->length,
+       DMA_TO_DEVICE);
  }
+ dev_kfree_skb_any(cmd_buf->skb);
+ cmd_buf->skb = NULL;
  cmd_buf++;
  }
  spin_unlock_bh(&adapter->tx_clean_lock);
@@ -1763,12 +1759,10 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter)
  frag = &buffer->frag_array[0];
  dma_unmap_single(&pdev->dev, frag->dma, frag->length,
  DMA_TO_DEVICE);
- frag->dma = 0ULL;
  for (i = 1; i < buffer->frag_count; i++) {
  frag++; /* Get the next frag */
  dma_unmap_page(&pdev->dev, frag->dma,
        frag->length, DMA_TO_DEVICE);
- frag->dma = 0ULL;
  }

  adapter->stats.xmitfinished++;
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 62a265f577bb..694d2589dddc 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -1964,56 +1964,6 @@ netxen_tso_check(struct net_device *netdev,
  barrier();
 }

-static int
-netxen_map_tx_skb(struct pci_dev *pdev,
- struct sk_buff *skb, struct netxen_cmd_buffer *pbuf)
-{
- struct netxen_skb_frag *nf;
- skb_frag_t *frag;
- int i, nr_frags;
- dma_addr_t map;
-
- nr_frags = skb_shinfo(skb)->nr_frags;
- nf = &pbuf->frag_array[0];
-
- map = dma_map_single(&pdev->dev, skb->data, skb_headlen(skb),
-     DMA_TO_DEVICE);
- if (dma_mapping_error(&pdev->dev, map))
- goto out_err;
-
- nf->dma = map;
- nf->length = skb_headlen(skb);
-
- for (i = 0; i < nr_frags; i++) {
- frag = &skb_shinfo(skb)->frags[i];
- nf = &pbuf->frag_array[i+1];
-
- map = skb_frag_dma_map(&pdev->dev, frag, 0, skb_frag_size(frag),
-       DMA_TO_DEVICE);
- if (dma_mapping_error(&pdev->dev, map))
- goto unwind;
-
- nf->dma = map;
- nf->length = skb_frag_size(frag);
- }
-
- return 0;
-
-unwind:
- while (--i >= 0) {
- nf = &pbuf->frag_array[i+1];
- dma_unmap_page(&pdev->dev, nf->dma, nf->length, DMA_TO_DEVICE);
- nf->dma = 0ULL;
- }
-
- nf = &pbuf->frag_array[0];
- dma_unmap_single(&pdev->dev, nf->dma, skb_headlen(skb), DMA_TO_DEVICE);
- nf->dma = 0ULL;
-
-out_err:
- return -ENOMEM;
-}
-
 static inline void
 netxen_clear_cmddesc(u64 *desc)
 {
@@ -2027,12 +1977,14 @@ netxen_nic_xmit_frame(struct sk_buff *skb,
struct net_device *netdev)
  struct netxen_adapter *adapter = netdev_priv(netdev);
  struct nx_host_tx_ring *tx_ring = adapter->tx_ring;
  struct netxen_cmd_buffer *pbuf;
- struct netxen_skb_frag *buffrag;
+ struct netxen_skb_frag *nf;
  struct cmd_desc_type0 *hwdesc, *first_desc;
  struct pci_dev *pdev;
- int i, k;
+ int i, k, nr_frags;
  int delta = 0;
  skb_frag_t *frag;
+ dma_addr_t map;
+ unsigned int headlen, len;

  u32 producer;
  int frag_count;
@@ -2069,24 +2021,37 @@ netxen_nic_xmit_frame(struct sk_buff *skb,
struct net_device *netdev)
  pbuf = &tx_ring->cmd_buf_arr[producer];

  pdev = adapter->pdev;
+ nr_frags = frag_count - 1;
+ headlen = skb_headlen(skb);

- if (netxen_map_tx_skb(pdev, skb, pbuf))
+ map = dma_map_single(&pdev->dev, skb->data, headlen, DMA_TO_DEVICE);
+ if (dma_mapping_error(&pdev->dev, map))
  goto drop_packet;

- pbuf->skb = skb;
- pbuf->frag_count = frag_count;
+ pbuf->frag_array[0].dma = map;
+ pbuf->frag_array[0].length = headlen;

  first_desc = hwdesc = &tx_ring->desc_head[producer];
- netxen_clear_cmddesc((u64 *)hwdesc);
+ netxen_clear_cmddesc((u64 *)first_desc);

  netxen_set_tx_frags_len(first_desc, frag_count, skb->len);
  netxen_set_tx_port(first_desc, adapter->portnum);
+ first_desc->buffer_length[0] = cpu_to_le16(headlen);
+ first_desc->addr_buffer1 = cpu_to_le64(map);

- for (i = 0; i < frag_count; i++) {
+ for (i = 0; i < nr_frags; i++) {
+ frag = &skb_shinfo(skb)->frags[i];
+ len = skb_frag_size(frag);
+ map = skb_frag_dma_map(&pdev->dev, frag, 0, len, DMA_TO_DEVICE);
+ if (dma_mapping_error(&pdev->dev, map))
+ goto unwind;

- k = i % 4;
+ nf = &pbuf->frag_array[i + 1];
+ nf->dma = map;
+ nf->length = len;

- if ((k == 0) && (i > 0)) {
+ k = (i + 1) & 3;
+ if (k == 0) {
  /* move to next desc.*/
  producer = get_next_index(producer, num_txd);
  hwdesc = &tx_ring->desc_head[producer];
@@ -2094,25 +2059,25 @@ netxen_nic_xmit_frame(struct sk_buff *skb,
struct net_device *netdev)
  tx_ring->cmd_buf_arr[producer].skb = NULL;
  }

- buffrag = &pbuf->frag_array[i];
-
- hwdesc->buffer_length[k] = cpu_to_le16(buffrag->length);
+ hwdesc->buffer_length[k] = cpu_to_le16(len);
  switch (k) {
  case 0:
- hwdesc->addr_buffer1 = cpu_to_le64(buffrag->dma);
+ hwdesc->addr_buffer1 = cpu_to_le64(map);
  break;
  case 1:
- hwdesc->addr_buffer2 = cpu_to_le64(buffrag->dma);
+ hwdesc->addr_buffer2 = cpu_to_le64(map);
  break;
  case 2:
- hwdesc->addr_buffer3 = cpu_to_le64(buffrag->dma);
+ hwdesc->addr_buffer3 = cpu_to_le64(map);
  break;
  case 3:
- hwdesc->addr_buffer4 = cpu_to_le64(buffrag->dma);
+ hwdesc->addr_buffer4 = cpu_to_le64(map);
  break;
  }
  }

+ pbuf->skb = skb;
+ pbuf->frag_count = frag_count;
  tx_ring->producer = get_next_index(producer, num_txd);

  netxen_tso_check(netdev, tx_ring, first_desc, skb);
@@ -2124,6 +2089,14 @@ netxen_nic_xmit_frame(struct sk_buff *skb,
struct net_device *netdev)

  return NETDEV_TX_OK;

+unwind:
+ while (--i >= 0) {
+ nf = &pbuf->frag_array[i + 1];
+ dma_unmap_page(&pdev->dev, nf->dma, nf->length, DMA_TO_DEVICE);
+ }
+ dma_unmap_single(&pdev->dev, pbuf->frag_array[0].dma,
+ headlen, DMA_TO_DEVICE);
+
 drop_packet:
  adapter->stats.txdropped++;
  dev_kfree_skb_any(skb);
-- 
2.55.0
