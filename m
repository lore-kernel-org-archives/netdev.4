Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325144;
	b=OA4JU4z4eseehWt+QGgntJ5gSy2CUs1pgDY5xdx72JRcXxRCeLOo353d/p3A5z9jCh27
	 7NIqKbmlLu+v4HDQkZJ7Iv6phdDXItioyEcdE/y42u5Uv+TbPKV9qlnaAIT6sfcjvAf5z
	 vaXAIk1rzpGIFiU+t6Y0Yzty+T8Gm3NlAxIDMw966UK5ngoCF5X5fO2cAVBsNwZAhEbNI
	 CHBHloKN6OaBqk/KVgi+eKriBxlioaycUK2k4eyNsM/ig7hK605+9qBOO7jyb2RAY1aKo
	 w5OoLEw4Fy9gWwo7vIHE7JxR4/DVGs3gygi4rBOdxB+b77GKBQJrrPnSnOPvJ4fvs+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pEQJkeVW9NM2eGnDgEPSa+z8q0AHl53DCdqr37oBvHo=;
	b=1qXkazThXpl1371ufkhHYslOD2rMspd0B9RLpZ9TstGzbp/ByRTBtKmFGZwuZnafN6wq
	 uHhQWWdl3Kfr3LSO1V11VxoY0vs5PUH0yot2lytSt+2+r+ulTVcwHSuOjoWjskwUbjMBg
	 4DTRnty/CTnCET+5GS948mtA+wsVhDFkiOu3QnUlROWUg87JxjmM9WaNK7f9SgAT+JkUw
	 yh4lRfWCsWHllvKmtw/Xi9i9DunTcmP+MYExHMH0R4h22+c+2s9gal02hn5mUaX2s6JeQ
	 FjYREAB67IlxojRLWr+mhQFMw/4p5X/vsGQgDQtldsmXutwIxiyh76M9w3xOEQkaPrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWpCnP54;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDADC606A6BC
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDADC606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWpCnP54
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so87229766b.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325142; x=1797929942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEQJkeVW9NM2eGnDgEPSa+z8q0AHl53DCdqr37oBvHo=;
        b=dWpCnP54UtHVvUvs0J2zKe01cMvobMwKIV7/4Cf7h19ons7LsVLC3ije/zjqAfdSLy
         KhFgaOl+whVB+YMJeAYO3dnY2g0FAVrZ5ztFQ8WvpkV2d8X91LBgGYUlhbgLvtoj2Dum
         cv52eSW+dBrAzsfGF+l4zApVdC3zIGCNalMaQhDIt67C6qu5R4JFVpOkr13+JVahrgdm
         N9wEgVYinJt0iFNbUFX9mxbcvJajQAoIio4TskB3j0H0hUS9PVOZTotbRx9ZEP76XUJ+
         2r22xEn1wHRlZ8e5vVxr1Z3i6mPxNnCpOlmjhSSeKFgbgNHWkWEnGKdApbND8ATe2RzM
         iR+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325142; x=1797929942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEQJkeVW9NM2eGnDgEPSa+z8q0AHl53DCdqr37oBvHo=;
        b=jSoMhrTmxamDGka+elDumbRGO0IpvXW9AuJhZp2dTvjDZlNiC3oxnq9MvWdfbk1UTT
         CeaZn0f15SVJkAcQoMlrvGFy1Mw5WiDUUV5PUYaEjs5jfXJv9NkrRK81WtLuS1+sHCtg
         AwlzeyWGbUwaJf6zMTvwgOtoH2LIDQt4qbQqCSbzKThl9aHeCiY60J7ZuHnHjYqRzIkh
         CuxdA+HBN3gwrYK6ftoNHRrulNq4XffXjDfCnvKNAoROuKFxXz7D9Qv9NrfyFtjzHqIP
         g2U8l0ctCZK1FZ1bDQLx1NotBydZ+UyCuCVylU8b6DA2Aa21Bp60P3m1LuDVJQ1MwBlq
         7Dcg==
X-Gm-Message-State: APuU4Z9VD9D1GkgThVIX8XwGQ1TiLE3PO2UKxk4X76LiFqQ1xbXUQuV0
	uXaFBHPOt4fgb9TuwQIvwds7hnNFBRwjz0GxVlU08xDYduSqo+T+KET9Mj5ZQr/uftU=
X-Gm-Gg: AZFdTZczxMHbFmLhh3J0xvc97nXi4UvndIBgsgx6yNNiiq7OTlkKIaCRjombU3bJNG3
	Bxs4PlmAv6qIhOTR2paAKIEEBaEGXgN5If/ArKT5nNy52wovL0YdoHD2sDMYroRu1aRIWrgZESf
	YrofxiEso/vHqY8VMj+k/TWSEMpoDN1scBA3dHDaYKPRL6kuarzS/r79tgtoQCth82BxWD2l5M0
	w3jvDN5+A9E/Sm7TMV47tJJ6xjX6zBGvT0h1MwmXeK0qYSNl1Ot38JROcS/Ue4APxiEkqp+nBIN
	boSAMwW0/TlVsBRzW1oDAJpH9cD05bD73ME4OCMbyMfAi4+8eBPrNklfRLafYtg+nHJJs4rc7+r
	7NfLExob3C6m1bHiZJCKBumSCtwkEfXdrGoOHlQl6mibacWpQzf7PzePQAMazuzK4Ab/84cF8LQ
	QUWhIP4Y5BQw6FYReHOdDl5AtOJme9+Atlxy9yxgwH/KauPZrWwb7clXZEEe7z4JFZNT5osZhIv
	l48+Ssz0RMok0J3wxMQQpNLbHJh7Ld6+jA92wf3OyzOYlPj0KPNoWylLpboinlhQE9ZIDk36k8Z
	p5VU6PHMnvLrwYy8iwLFcboBQ+i9v6xh0hYo7Ugw+2FhGyV0PQY9jEBdwWhlPMsA1VtJf24qDWH
	wgkxRA6E+BpcEADj4oRQRXDbCV7M9ixLYDl1eGABC
X-Received: by 2002:a17:907:ea8:b0:c55:dc4a:c2c8 with SMTP id a640c23a62f3a-c564b2be5ffmr118299866b.38.1797325142207;
        Tue, 15 Dec 2026 00:59:02 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:59:01 -0800 (PST)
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
Subject: [PATCH net-next 6/6] netxen_nic: batch RX free-list removal under rds_ring lock
Date: Tue, 15 Dec 2026 11:59:13 +0300
Message-ID: <20261215085913.21936-7-GermanAizek@yandex.ru>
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

While holding rds_ring->lock, netxen_post_rx_buffers_locked() previously
looped over rds_ring->free_list removing buffers one by one with
list_del(), dirtying prev/next pointers for every descriptor replenished.

Iterate with list_for_each_entry() instead, hoist constant cpu_to_le32()
and ring-mask calculations out of the loop, and detach all posted entries
at once via INIT_LIST_HEAD() (or list_cut_before() on partial fill).
Also unify netxen_post_rx_buffers() on top of
netxen_post_rx_buffers_locked() and replace list_for_each()+list_entry()
with list_for_each_entry() in netxen_process_rcv_ring().

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (8s iperf3 + 40-packet ping, back-to-back A/B vs P1-P5):

  Test (eth2 -> 192.168.5.1)    Before (P1-P5)       After (P1-P6)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg      0.408/0.513 ms       0.380/0.507 ms
  iperf3 TX 1 stream (run1/run2) 661 / 725 Mbps       671 / 749 Mbps
  iperf3 RX 1 stream (run1/run2) 607 / 423 Mbps       632 / 604 Mbps
  iperf3 TX 4 streams (run1)     909 Mbps             914 Mbps
  iperf3 RX 4 streams (run2)     664 Mbps             667 Mbps

Full series (10s): Stock TX4 904 Mbps (391 retr) -> P1-P6 934 Mbps
(2 retr), RX4 655 (P1-P4) -> 673 Mbps, ping mdev 0.050 -> 0.037 ms.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 116 +++++++-----------
 1 file changed, 44 insertions(+), 72 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 3779bf38c66d..d848d57df9fc 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -28,7 +28,7 @@ static unsigned int crb_addr_xform[NETXEN_MAX_CRB_XFORM];
 
 #define NETXEN_NIC_XDMA_RESET 0x8000ff
 
-static void
+static int
 netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
 			      struct nx_host_rds_ring *rds_ring);
 static void
@@ -1646,8 +1646,6 @@ netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max)
 {
 	struct netxen_adapter *adapter = sds_ring->adapter;
 
-	struct list_head *cur;
-
 	struct status_desc *desc;
 	struct netxen_rx_buffer *rxbuf;
 
@@ -1709,11 +1707,9 @@ netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max)
 			&adapter->recv_ctx.rds_rings[ring];
 
 		if (!list_empty(&sds_ring->free_list[ring])) {
-			list_for_each(cur, &sds_ring->free_list[ring]) {
-				rxbuf = list_entry(cur,
-						struct netxen_rx_buffer, list);
+			list_for_each_entry(rxbuf, &sds_ring->free_list[ring],
+					    list)
 				netxen_alloc_rx_skb(adapter, rds_ring, rxbuf);
-			}
 			spin_lock(&rds_ring->lock);
 			netxen_merge_rx_buffers(&sds_ring->free_list[ring],
 						&rds_ring->free_list);
@@ -1805,101 +1801,77 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
 	return done;
 }
 
-void
-netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
-	struct nx_host_rds_ring *rds_ring)
+static int
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+			      struct nx_host_rds_ring *rds_ring)
 {
 	struct rcv_desc *pdesc;
 	struct netxen_rx_buffer *buffer;
 	int producer, count = 0;
-	netxen_ctx_msg msg = 0;
 	struct list_head *head;
+	__le32 dma_size;
+	u32 mask;
 
 	producer = rds_ring->producer;
-
 	head = &rds_ring->free_list;
-	while (!list_empty(head)) {
-
-		buffer = list_entry(head->next, struct netxen_rx_buffer, list);
+	dma_size = cpu_to_le32(rds_ring->dma_size);
+	mask = rds_ring->num_desc - 1;
 
+	list_for_each_entry(buffer, head, list) {
 		if (!buffer->skb) {
 			if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
 				break;
 		}
 
 		count++;
-		list_del(&buffer->list);
 
 		/* make a rcv descriptor  */
 		pdesc = &rds_ring->desc_head[producer];
-		pdesc->addr_buffer = cpu_to_le64(buffer->dma);
 		pdesc->reference_handle = cpu_to_le16(buffer->ref_handle);
-		pdesc->buffer_length = cpu_to_le32(rds_ring->dma_size);
+		pdesc->buffer_length = dma_size;
+		pdesc->addr_buffer = cpu_to_le64(buffer->dma);
 
-		producer = get_next_index(producer, rds_ring->num_desc);
+		producer = (producer + 1) & mask;
 	}
 
 	if (count) {
+		if (list_entry_is_head(buffer, head, list)) {
+			INIT_LIST_HEAD(head);
+		} else {
+			LIST_HEAD(done);
+
+			list_cut_before(&done, head, &buffer->list);
+		}
 		rds_ring->producer = producer;
 		NXWRIO(adapter, rds_ring->crb_rcv_producer,
-				(producer-1) & (rds_ring->num_desc-1));
-
-		if (NX_IS_REVISION_P2(adapter->ahw.revision_id)) {
-			/*
-			 * Write a doorbell msg to tell phanmon of change in
-			 * receive ring producer
-			 * Only for firmware version < 4.0.0
-			 */
-			netxen_set_msg_peg_id(msg, NETXEN_RCV_PEG_DB_ID);
-			netxen_set_msg_privid(msg);
-			netxen_set_msg_count(msg,
-					     ((producer - 1) &
-					      (rds_ring->num_desc - 1)));
-			netxen_set_msg_ctxid(msg, adapter->portnum);
-			netxen_set_msg_opcode(msg, NETXEN_RCV_PRODUCER(ringid));
-			NXWRIO(adapter, DB_NORMALIZE(adapter,
-					NETXEN_RCV_PRODUCER_OFFSET), msg);
-		}
+		       (producer - 1) & mask);
 	}
+
+	return count;
 }
 
-static void
-netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
-			      struct nx_host_rds_ring *rds_ring)
+void
+netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
+		       struct nx_host_rds_ring *rds_ring)
 {
-	struct rcv_desc *pdesc;
-	struct netxen_rx_buffer *buffer;
-	int producer, count = 0;
-	struct list_head *head;
-
-	producer = rds_ring->producer;
-
-	head = &rds_ring->free_list;
-	while (!list_empty(head)) {
-
-		buffer = list_entry(head->next, struct netxen_rx_buffer, list);
-
-		if (!buffer->skb) {
-			if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
-				break;
-		}
-
-		count++;
-		list_del(&buffer->list);
-
-		/* make a rcv descriptor  */
-		pdesc = &rds_ring->desc_head[producer];
-		pdesc->reference_handle = cpu_to_le16(buffer->ref_handle);
-		pdesc->buffer_length = cpu_to_le32(rds_ring->dma_size);
-		pdesc->addr_buffer = cpu_to_le64(buffer->dma);
-
-		producer = get_next_index(producer, rds_ring->num_desc);
-	}
+	netxen_ctx_msg msg = 0;
 
-	if (count) {
-		rds_ring->producer = producer;
-		NXWRIO(adapter, rds_ring->crb_rcv_producer,
-				(producer - 1) & (rds_ring->num_desc - 1));
+	if (netxen_post_rx_buffers_locked(adapter, rds_ring) &&
+	    NX_IS_REVISION_P2(adapter->ahw.revision_id)) {
+		u32 last_prod = (rds_ring->producer - 1) &
+				(rds_ring->num_desc - 1);
+		/*
+		 * Write a doorbell msg to tell phanmon of change in
+		 * receive ring producer
+		 * Only for firmware version < 4.0.0
+		 */
+		netxen_set_msg_peg_id(msg, NETXEN_RCV_PEG_DB_ID);
+		netxen_set_msg_privid(msg);
+		netxen_set_msg_count(msg, last_prod);
+		netxen_set_msg_ctxid(msg, adapter->portnum);
+		netxen_set_msg_opcode(msg, NETXEN_RCV_PRODUCER(ringid));
+		NXWRIO(adapter,
+		       DB_NORMALIZE(adapter, NETXEN_RCV_PRODUCER_OFFSET), msg);
 	}
 }
 
-- 
2.55.0

