Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325140;
	b=bnbkxBSjU6J6JbtduybmWwEy/ZlvQFsZGK7GQifR1eJTU2iIB+yVg6JXnvrjeU48i/Cp
	 lW9A3dcZnD0w6XEWrd7qg9OFTOkBj5wqSNN4bUZk3OemDApGuJlT3WI1IILa73YwoBeb/
	 EaVFLuEbDFBVIhnBd1mvh6pp1dUlapE7g7bGjQRHBMBzf8Om4TMgdBU/qiRg9T/6s4tdr
	 mHBLCeEFufH1OxGLRpxsHRjwvqlBEwXtVpyfPKIMP9YgghXk+kGmPBRv6dMb+nUT0OR5p
	 Zh4PxT6QlweqN9z3EKXaeovwoszrm7O52HWcw0jdvuPRihIPCCw4mZgqVamLnTrplFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T2wbIIK8jQ37SgegbnAsgB1rKWXgPkveOstfkFUWKG8=;
	b=IzYbij2SlvbjlaISNyDE7SMV6OLQ5MKSw35VXUybpbXFPxMDmqJGrWaqWfNwGonLvqWd
	 q+yBd3lT+0YQERNaEEU03fXN0WqMF/iY5GmX8ZL2ECCMkajGEW4Ihx3buM13Wxh6PxdXK
	 W0wNz5wn/8oQR+nM9aaloToL9urDJd7JoDURGy84XgU+17zJwESGV644J0tD8r/qokIfx
	 yPCNrKMgZ2KxAv2bMOEGQPL+lBk36Zg1XDGfQklSvk+Ypx1IcMyz6CveJnpCJEBMIfCOR
	 HKqcVirKqK3FXQbsKTUDwKC0KOhLQYocbILOmiJ4mcg3ZaKoaM7HJru71g6tszueXtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFE2sa7Z;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86494606A693
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86494606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFE2sa7Z
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ae474103so72876766b.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325139; x=1797929939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T2wbIIK8jQ37SgegbnAsgB1rKWXgPkveOstfkFUWKG8=;
        b=EFE2sa7ZsC2BOFNAuMxM2f9smegfFKEWvLjs52RU2FCfOF0t+3U+xXxO7EFL5SIEck
         zl3M5iyYuLg3mmqEqIpIMuXMjbsHSpGXiJaLYGk3InZiDWx2wsYBJts106zQBtAjEupp
         0AzFHjcS1vzpAGcrLfP77U+3qtPAcz0Mcy8drnsb4kv5xTrrcZaeSS97njLZuzTqHRCq
         UUP1VQ0pEZv1A4zY1Mdpdo4cQzOipDCoZznF8yTriVTeYvR9cvH9uLGKB39nTQtSGq+J
         wcsioYyLJyrHwbmQWWw4MYcbc5dCRJ1Wxm25bSCR23k4hB88e40hLWKIsBiqEd1Vo1Ho
         yY2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325139; x=1797929939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T2wbIIK8jQ37SgegbnAsgB1rKWXgPkveOstfkFUWKG8=;
        b=g96fZ3WlW1rDZkSXrp3fcIFLwJnecqr92NnbB8pXS0qYN+4t473Ipmq0Jez9JOGgAA
         cE4n5s0pw124ijDNnPw2sGwxNljMlEw3KDO59ytzT+Pi7XcAked8mFzQCYwl1HDMn51X
         YHOEI3vlezMV3ArLKTzpy/z9RGQSbxcN7+465jUxjpn01gTaqNBxSIIH/1MbRG1mCkzY
         42hAco3kxLPr9T18NfjcyTMS5CoBfdVSyAqZTkKsr5TW7jC5syUKWmzqVp6GHksiohPb
         7cljqC6Bk9IwB1KlMmbcxKDBihRdTsDZMhCMkFBR6Sx3nyQkjZ1uEWYOnGVrf13ia02V
         MGxw==
X-Gm-Message-State: AB4q+uHIckvLQ7kRbs0v7NXoeafT6Pb58+MZlxaBgtHgxg3gi28hVYcf
	GYfvHf9BiO23TfBmnHVYVCUDmDUhEfIblRYLzC1HLj8IsQaoaZjzWPiWK2KClg7koQY=
X-Gm-Gg: AZFdTZfH5wacXyXbjo0ja7XgnfWLdn7uTYuY2bZUnnG7qV3H9AI3qD71SZyqnDmQBt4
	0ShV65KDBxKfCOX7Tl5Dmok5VYvabW9TLIq6NK+smETgPhsfUZ/Jv5SB4ITqvxtZIwc7dpWxQBT
	kmkEADKFum6RbGBncoR9rMQKqNBJN2jEUSsKxWrFYC4c9xIU7fxGJKvd/8Zox1gzqYeoX4RPgv3
	seBQbVBEdVm5xGLwjNT2feslTc7HnWO3wdR9F4asaEnNV7ENLP9y95DrAm6510DL/xv/VVtDNfE
	lsdpA6EzmWM7IwNiTWavB6ptBxahQC+O4HPe5dWaIQ7oY3YD3hDJXvr6HQYRUYOH/FciGpFohiZ
	wQlmYyIpt2sBids/dn59xUUqoAVerGRPE3nEG8YJ6zozeaaUYBIOjnEqlLGvx1/JXqg8QvFsD2b
	mHpSoWRAdxhdXv8GQu04kKSx/hHpmXHg7utIsx02YdUOdD9dxmd8W2iwEdvYGKFX28O9bDpfLyC
	4jcHqyx918PFQ2MbCReIwdeQDo+OfDnKPTSxXeCLGprewzUV3xT7zzpqEa8Z5KEpxuGFYbzWbwc
	ybkCm5ufJetg5HZbG6Ypy8joW29wyc2xJvAKOEp3qHh9/4BYXAjLWaswOZvDWnaJEJKSPRyl62O
	6dWglnlqvhhSkI5dIWu3x7lwKOoQ0UJ7L1HiDc09hEbzlH8qTYwbrF7lTd+rBjQ==
X-Received: by 2002:a17:907:b411:b0:c42:5363:38dc with SMTP id a640c23a62f3a-c55f38586b6mr614308866b.25.1797325138698;
        Tue, 15 Dec 2026 00:58:58 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:58 -0800 (PST)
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
Subject: [PATCH net-next 4/6] netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
Date: Tue, 15 Dec 2026 11:59:11 +0300
Message-ID: <20261215085913.21936-5-GermanAizek@yandex.ru>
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

Eliminate redundant spinlock acquire/release cycles on RX and TX rings:
- Factor out netxen_post_rx_buffers_locked() and call it directly under
  rds_ring->lock when splicing sds_ring->free_list[ring] in
  netxen_process_rcv_ring(), avoiding an unlock followed immediately by
  a spin_trylock().
- Skip locking idle RDS rings (such as the jumbo ring under normal MTU)
  via list_empty_careful(&rds_ring->free_list).
- Return early from netxen_process_cmd_ring() before taking
  tx_clean_lock when sw_consumer == le32_to_cpu(*tx_ring->hw_consumer).

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (10s runs + 40-packet ping):

  Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-4)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min          0.461 ms             0.434 ms
  iperf3 TX 4 streams -P 4 (10s) 905 Mbps (recv)      922 Mbps (recv)
  iperf3 RX 4 streams -R -P 4    649 Mbps (recv)      674 Mbps (recv)

Back-to-back 6s step measurements in the same test run:
  Stock:   PING avg 0.658 ms, TX1 638, RX1 464, TX4 934, RX4 558 Mbps
  Patch 1: TX1 714 (+11.9%), RX1 621 (+33.8%), TX4 954 (1 retr), RX4 626
  Patch 2: PING avg 0.426 ms (-35.3%), RX1 620, RX4 613 Mbps
  Patch 3: PING avg 0.411 ms (max 0.740 ms), TX4 935 Mbps
  Patch 4: TX1 642, RX1 393, RX4 635 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 006793d8d72b..c8b383be1897 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -28,9 +28,12 @@ static unsigned int crb_addr_xform[NETXEN_MAX_CRB_XFORM];
 
 #define NETXEN_NIC_XDMA_RESET 0x8000ff
 
+static void
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+			      struct nx_host_rds_ring *rds_ring);
 static void
 netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
-		struct nx_host_rds_ring *rds_ring);
+			    struct nx_host_rds_ring *rds_ring);
 static int netxen_p3_has_mn(struct netxen_adapter *adapter);
 
 static void crb_addr_transform_setup(void)
@@ -1718,10 +1721,11 @@ netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max)
 			spin_lock(&rds_ring->lock);
 			netxen_merge_rx_buffers(&sds_ring->free_list[ring],
 						&rds_ring->free_list);
+			netxen_post_rx_buffers_locked(adapter, rds_ring);
 			spin_unlock(&rds_ring->lock);
+		} else if (!list_empty_careful(&rds_ring->free_list)) {
+			netxen_post_rx_buffers_nodb(adapter, rds_ring);
 		}
-
-		netxen_post_rx_buffers_nodb(adapter, rds_ring);
 	}
 
 	if (count) {
@@ -1744,6 +1748,9 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
 	int done = 0;
 	struct nx_host_tx_ring *tx_ring = adapter->tx_ring;
 
+	if (tx_ring->sw_consumer == le32_to_cpu(*tx_ring->hw_consumer))
+		return 1;
+
 	if (!spin_trylock_bh(&adapter->tx_clean_lock))
 		return 1;
 
@@ -1863,17 +1870,14 @@ netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
 }
 
 static void
-netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
-		struct nx_host_rds_ring *rds_ring)
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+			      struct nx_host_rds_ring *rds_ring)
 {
 	struct rcv_desc *pdesc;
 	struct netxen_rx_buffer *buffer;
 	int producer, count = 0;
 	struct list_head *head;
 
-	if (!spin_trylock(&rds_ring->lock))
-		return;
-
 	producer = rds_ring->producer;
 
 	head = &rds_ring->free_list;
@@ -1903,6 +1907,19 @@ netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
 		NXWRIO(adapter, rds_ring->crb_rcv_producer,
 				(producer - 1) & (rds_ring->num_desc - 1));
 	}
+}
+
+static void
+netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
+			    struct nx_host_rds_ring *rds_ring)
+{
+	if (list_empty_careful(&rds_ring->free_list))
+		return;
+
+	if (!spin_trylock(&rds_ring->lock))
+		return;
+
+	netxen_post_rx_buffers_locked(adapter, rds_ring);
 	spin_unlock(&rds_ring->lock);
 }
 
-- 
2.55.0

