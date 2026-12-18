Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564528;
	b=5leBcDnqIZ90ukD45kQVCgTJtvl8TgD1gRhtJFhScM17djxiZx7Kv1t0V5kZmLx0DDeL
	 SvcuBVRQ0mQ9hFro19t8qGkiH5OJ9bkXw+vs1K2PK4j9ZN5o4h/klt538AWGoaZG58E91
	 ZSwPvI0hZ8r90pVK6WcY29DHBbijRiH+JXOhnw2ynqnE6zikrbn3qDVyTEX/XfdgHiPvL
	 93g1OJC6+nPlBNPtQnj6pCn84f61wBs1a4o7lezODeewIKPdpfoEFBFRykyQ29O6Fi7vk
	 TCTlE6DMn59xNZEZokfSvICYJMlcsI409RAP7Z3SgtjoSNXmI6scx4dqWyZq4Avyuag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WjA3b9mF8DQX2KCCVgXasm8AmMrUl4AyfQbIzFUB8ws=;
	b=PQwyjIS1/Wk5k7NkQlOZZNSNl7IDFuF52iI1AUCMUwaiKXgIHp9H77TupyIofw2M6SZG
	 SXtOzYfFP+IYDUgWKsKRtkyXdekmPF4uowf6RxjWrBGwfIxPR8Z1YYyF65ztS9iLMfmqi
	 8XNd3cfzRsYwxINa1IAAEh17dCo5xyVEijOUU1e2tTrtnYz8z5sHbenC3a1bVXtTSQD7a
	 QHB77dAz83CQdBifK4JaQwYm9wDaM2DNs393+ENXH8T/gZ6HKrJN/wm9sfy518VMLuCbI
	 b1KypFXU6eOB3TvuxOByMdxUxA/Vhi0GIaTVQ9pbjP4BUqo+nP0CZI3rv4e444HyUrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqSpnJBd;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AA6606A688
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85AA6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PqSpnJBd
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1613254a12.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564527; x=1798169327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjA3b9mF8DQX2KCCVgXasm8AmMrUl4AyfQbIzFUB8ws=;
        b=PqSpnJBd5O9mk3myRTwdSTJcILj+Pcc2r4GN/3p82DPpu4L54wcHmnI+nmqqxxQs3f
         qa5tU5DmyZ56+6+OsQQ1DUEzr977AEgLFoB/hYIAKLtZZtYp8CF7rd/X4D89VYi8BF+N
         SQ+KccUxjC1CIjSxsmCcvupEfAzBTqhuGYAKqnRLSqSyAbUsaAclQPUuEB5N6zHOcsF8
         xoT1txX2vx2NGZepqrwWwLcFt5aS/kXJfBgTOZSix7HQTG7Y0e2Pu02qB087pPTCp9lE
         leVNLEDm3cwNpNsmk2y+yknnyxVjrsseQlMfDwqqu/5njkYYWIN+XJR8TRHi57bV0y1E
         ov/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564527; x=1798169327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjA3b9mF8DQX2KCCVgXasm8AmMrUl4AyfQbIzFUB8ws=;
        b=J+Q5obhpZbX93Kq0/Sl2tMjpiPOvY4XswammgJTeO0XysC2KlH6TIPusM5zYlef2kR
         NqDnvpRwdtKcVmG3e9O4OUZZ13pfFt58k4p+dJVpw14wpMdXcbiQ+M01Infp3K7kg2pB
         L569p0Och3oETTnF7cetO4+/5+g0YuZJ+iLYWTFxLccTyIpB3NrWSNNTC/t6uKoJv8VH
         kJTMUuUg82xZP0MwWWNFZsFO/Z6uzcgRDx3i8LsrgfxBU0wOrDRwTl6qtC+Aj3H1Wojh
         5xo0fCm3u1LLmXarizgJ/db0fgmCtLJNrLZKSUyHkGd5CSrq7DsPEgTTMU2fb0uIAaWX
         PdKQ==
X-Gm-Message-State: AB4q+uEcNCdyX48ggtQxLxKTzzHcLQwCP8vFOA0pfI4tFk/twXES5uFr
	AsuACQ6y5AA33jhVTIYlmteNnfPdsR6HHaVgG0RzhKwKYf7+KXabq4+QWT01FmAbzM4=
X-Gm-Gg: AZFdTZeLlfrUDE7/pUahlhjLAQoQV4Z/1LwgZkplpCuCZTZ0gAtSSekMddGdzDPoyP8
	TIssD8P+ChKng5VXg8ffC6Gr/IzAC2wmMoNvE3rq50njMahct2lPK9mG/Ykp2To+fmoApSsNRCh
	VN/hW3mjOkJ+vMljfGyBe90DYByP7rwHyL6vtlbtbWkX4pvIeNf20pup0ZVzBYkW5vmoaxD+l3m
	6Lm9AsQzQKeGojKkz+l3fELB44dLQ0Y8n3dHIgpZu0iQXjHNzNvv+tsELQmpKawznHXpVdnZtc1
	EMHSUzcPxCkw9lb2DqauScaQ6ZnAagTIP28+GkY31qphBxOLGokX3SvG6E87t1SrLxwgiQUiw0r
	Ju2Aki0KQQIQ3PrnHYGbH2Oc3PdeMaJUTZrljb30yzviTXbkdk6EIUIjPzYUJaApR3nLL5b9HuJ
	Z8LHk+BdCMicQQvDlTNRw6vUiM57qvRCFs/viHLUlzfzktUHhxSvHwT/LYdDiOzX9WzZn00hbDl
	B4QV2AdE/GUHAVNBEXhQrPhlSSuZmbwjqpI83PyoiKsaVOYvSy/GjJSgRBdWaTJQtJy1luWcCXm
	7XiM/7Tp/Ae2qT55/qL7UWHg/TIZBc91PB66hg+FXeKMmdiC8SNS4JSXkDbMLeZKdRdhyD2GXje
	BcMlV8LpQ48Z0glH5P0d8PSQws0LQ/4ONIJgPPTuznAvPfJBbL3P7Sx9JRweEhw==
X-Received: by 2002:a05:6402:4442:b0:6c8:e6b9:643f with SMTP id 4fb4d7f45d1cf-6cb31bf1368mr2117660a12.3.1797564526803;
        Thu, 17 Dec 2026 19:28:46 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:46 -0800 (PST)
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
Subject: [PATCH net-next v2 2/6] netxen_nic: allocate ring structures and buffer arrays on device NUMA node
Date: Fri, 18 Dec 2026 06:29:12 +0300
Message-ID: <20261218032916.44339-3-GermanAizek@yandex.ru>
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

Allocate tx_ring, cmd_buf_arr, rds_rings, rx_buf_arr, and sds_rings
on the PCIe device's local NUMA node via dev_to_node(), kzalloc_node(),
kcalloc_node(), and vzalloc_node() so hot descriptor and skb tracking
arrays avoid remote NUMA memory traffic on multi-socket systems.

Also clear recv_ctx->rds_rings after kfree() in netxen_free_sw_resources()
to prevent a double-free if netxen_alloc_sw_resources() fails on a
subsequent re-attach.

Tested on a dual-socket Intel Xeon E5-2699 v3 (2 NUMA nodes; NIC
0000:81:00.0 and its MSI-X IRQs on NUMA node 1) against an OpenWrt
24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (6s):
  Before (Patch 1): TX1 714, RX1 621, TX4 954, RX4 626 Mbps
  After  (Patch 2): PING avg 0.426 ms, RX1 620, RX4 613 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c | 12 ++++++++----
 drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c | 12 +++++++-----
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 8bc4e2b69569..a1e4472161d5 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -162,6 +162,7 @@ void netxen_free_sw_resources(struct netxen_adapter *adapter)
 		rds_ring->rx_buf_arr = NULL;
 	}
 	kfree(recv_ctx->rds_rings);
+	recv_ctx->rds_rings = NULL;
 
 skip_rds:
 	if (adapter->tx_ring == NULL)
@@ -184,8 +185,9 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 
 	struct netxen_cmd_buffer *cmd_buf_arr;
 	struct net_device *netdev = adapter->netdev;
+	int node = dev_to_node(&adapter->pdev->dev);
 
-	tx_ring = kzalloc_obj(struct nx_host_tx_ring);
+	tx_ring = kzalloc_node(sizeof(*tx_ring), GFP_KERNEL, node);
 	if (tx_ring == NULL)
 		return -ENOMEM;
 
@@ -194,7 +196,7 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 	tx_ring->num_desc = adapter->num_txd;
 	tx_ring->txq = netdev_get_tx_queue(netdev, 0);
 
-	cmd_buf_arr = vzalloc(TX_BUFF_RINGSIZE(tx_ring));
+	cmd_buf_arr = vzalloc_node(TX_BUFF_RINGSIZE(tx_ring), node);
 	if (cmd_buf_arr == NULL)
 		goto err_out;
 
@@ -202,7 +204,8 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 
 	recv_ctx = &adapter->recv_ctx;
 
-	rds_ring = kzalloc_objs(struct nx_host_rds_ring, adapter->max_rds_rings);
+	rds_ring = kcalloc_node(adapter->max_rds_rings, sizeof(*rds_ring),
+				GFP_KERNEL, node);
 	if (rds_ring == NULL)
 		goto err_out;
 
@@ -253,7 +256,8 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 			break;
 
 		}
-		rds_ring->rx_buf_arr = vzalloc(RCV_BUFF_RINGSIZE(rds_ring));
+		rds_ring->rx_buf_arr = vzalloc_node(RCV_BUFF_RINGSIZE(rds_ring),
+						    node);
 		if (rds_ring->rx_buf_arr == NULL)
 			/* free whatever was already allocated */
 			goto err_out;
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index c098e9230252..c41f48e9625d 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -145,11 +145,12 @@ static inline void netxen_nic_enable_int(struct nx_host_sds_ring *sds_ring)
 }
 
 static int
-netxen_alloc_sds_rings(struct netxen_recv_context *recv_ctx, int count)
+netxen_alloc_sds_rings(struct netxen_recv_context *recv_ctx, int count,
+		       int node)
 {
-	int size = sizeof(struct nx_host_sds_ring) * count;
-
-	recv_ctx->sds_rings = kzalloc(size, GFP_KERNEL);
+	recv_ctx->sds_rings = kcalloc_node(count,
+					   sizeof(struct nx_host_sds_ring),
+					   GFP_KERNEL, node);
 
 	return recv_ctx->sds_rings == NULL;
 }
@@ -168,7 +169,8 @@ netxen_napi_add(struct netxen_adapter *adapter, struct net_device *netdev)
 	struct nx_host_sds_ring *sds_ring;
 	struct netxen_recv_context *recv_ctx = &adapter->recv_ctx;
 
-	if (netxen_alloc_sds_rings(recv_ctx, adapter->max_sds_rings))
+	if (netxen_alloc_sds_rings(recv_ctx, adapter->max_sds_rings,
+				   dev_to_node(&adapter->pdev->dev)))
 		return -ENOMEM;
 
 	for (ring = 0; ring < adapter->max_sds_rings; ring++) {
-- 
2.55.0

