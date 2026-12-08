Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754352;
	b=RYz79Jr68HGBDCrw8gaPq9BQb8vLxLjZ5oQ8a6P8Zf2qUPC3kEeHtrvZ024TmtvEYp6i
	 e2Ve7fBx7EBSg9yWp1BarUvWCtnBlcw+NJcOYBdQynqtGD/io87jBQ4D2S5u8cf+/7xJ3
	 h66bxXukRZ1lOCxZzl1wMU6BGIw86WMMLzc3PL0YlzMWmLAzPiFgEnhGK5t+6lr5dKwZf
	 7I535fVtjVmty9oV+N+682Sat1yBTa1IpAl1kX4xXC4JC7R+9JOspIAUWZ1A0yA7chTjl
	 h++j9BuSkKvn3RgLxLDWuMP/IvPKPEi0lWIw2Ys4Dj4XAXt/joX1RftDl8fEMN4Mxww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=QNEQ8jz7KHzYz/VIbz7jZ2+hcAzsoZ88BHbgZZyDZQ4=;
	b=bK2OmhX1hFkYHYgH9/m/qsIz4/PCdq1CQ2//813bhgfi7bqniKivvpyggfnJI+7FtsWM
	 wFdUE8gdjIwfGQTGs9FmGcU+G49IhInMK0VQ7aLegLMPjoDC4wxPEQrTHhWsybVa8DvqE
	 DisW2eO/kv9ck8l1IhOqTqlmqMu4z1fpnO9KsckPEjIFMuYJqOflZdIA26LOmWSHEcvYH
	 XkRiRqExMqczfk3LZPIxIu4Nx28ejVUs1HhGAGW6ANmO6xnN8m+NrTyIIH2y0BaV15akL
	 ZRsfXhI1SbQkLUaqVoB4iWMnpkKvK0VnNNymOy6Q8egCAPdpg0NC5/H0NpXFMG6XJJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLovzUcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D50606A685
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D50606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLovzUcd
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so113417a12.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:25:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754350; cv=none;
        d=google.com; s=arc-20260327;
        b=Rw3COMhnpDQhL6a6/1+6/S6d9BhdTzQwFWiX45sPUpCwATglK2NaydHSlqyFuDNVWW
         MurcCZS37f0K3bJpYv31+6IrSOHpBW+HndvxpvFV2ptOTTQmJQgOxkv7u93t99pSZOq/
         PJkxrOWqRFSOSgyA/la0ZJlugEDiP5QiEO6g6FSswZRF/Ru8FSlHeZrPS8E0WBMeJR+5
         yEasUlYYPLV22x5JwoZV3+JYPbvmqDqfpKhP3qnkPCzt3m50wYcG4Nu6ibROP36aGJME
         wJ6kFVVFF6ZIdltijrz9+OIuCAXihfs1AbRR6XmfBVa+J0xwM0pPg6gXKZAD9lS5Nam4
         ohHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=QNEQ8jz7KHzYz/VIbz7jZ2+hcAzsoZ88BHbgZZyDZQ4=;
        fh=xL2NWRE8PZjFJi+w4bGXZd21ffnsPZgz/4IsV264mZE=;
        b=JQ6LbCokvWhb4TiKE67+9TiSvPDvWwl5EZzX6acp48z1gUkM0R3G37FCFGvYOT/qJF
         cuNaF/dNZIIrFADKSRZRZ7zNGK0eTQ3CrRTv/+N8EGmdxMzsBnKJjAfYMnMzpnqCYlFi
         TF1frLcGCAXiwfqnmem1y0Mgftz2DOu1jBc6hP1qBaUB+leYXVLDF5nkIXFHJ10OpNpy
         KgOdTITKdvRsiquvIQHySX1JMV+eL8nl7/ItMCm4b6dW9z2pJslYsyqP/jNzWPjZz1yO
         sWkv9bF5XruFAI2NdtyUaXttygjaSEFzIqBJekyPPdxHT+8aP9qGcv/qdx130MFR/LrB
         FEEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754350; x=1797359150; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNEQ8jz7KHzYz/VIbz7jZ2+hcAzsoZ88BHbgZZyDZQ4=;
        b=SLovzUcd8QuQmgzjv9UYcCvabojd88gUsbva3UHUN+iGICx6wCo8/j/CIce4FECYcH
         DsyNBjilXDsrHFJAEHYZ1y9e2Kqj7/AL0AtxqCD+sAfIxj9UAaZjeoc9F5GKD00Af0MS
         IaAdtNbSftJgKasylYFXlNYcEvyQhJbAZ3cCDCs64BG34h0v9xCS2uCcgDAcznLtN7zc
         itB914XH0rEyhZQ/d82bt0aMCXt4W3er8TXFwJoVaM8+y2qL4itiFfYMtAjXA06a2YXZ
         UfY8ZDuhjx2vUca+nL5dKaAqzWiwLwi02+b+D0zTriDzHfAR3eYluUJ6xmNE/Jvh+UeI
         tznw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754350; x=1797359150;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNEQ8jz7KHzYz/VIbz7jZ2+hcAzsoZ88BHbgZZyDZQ4=;
        b=tq7bI8kW4XPJzFz7JnbaBkhUdqthNb2KS9YHRXStBuWR5CmPRArjhcNikEWe2fWiXk
         27OsN9Fz/ig1jrQdcFxc/CuHmW3JkFyvpEcP3V65JdlHLJRT3IW7oiX4iWXfk92dtcqF
         uouOaJprwh5iO76nvvxQoux2DVgYEk0//4hsUJGnXziLJEM/n5miGTUo1m9yvmPuYZGV
         DH951uOIT4+IOZXzxoEBz/NG9Z5VWC1ndGu9MHHBw5mYBZMw2H4Zu9e99XMDc9KG+/+s
         P4jhkSMj0tdokU3YV3lcxENW8zKN4KLixuRjB/RMlym0w+IOH7I5U1QSTUmcNmlCpSwL
         Lcpw==
X-Forwarded-Encrypted: i=1; AL+hErEtwWRrFfh8HKN45VMrSJVB9JWMOnrrDUnIbzzi+nzT3AcUQLJAftvo6/czAVk5o65zZbsj1Sc=@vger.kernel.org
X-Gm-Message-State: AB4q+uErdmVmbB4A42VSUKdXzU8+M+S67heuNR6UZ9jYhYB7WIV+pL/n
	g//56cymZzYL9jW79X/L35d8X0v/He559xJ9/2yxL8hQO3fZOeEuGes5019IXrZCGRTDiHz/ZP6
	6XDhr/WWRtxcSzF/SInzICfWaNWXfq5U=
X-Gm-Gg: AZFdTZdIYe4zrkgNw/VphCM7km53ILLi2XkjTqD0ui2vYA3WJyhIeSmY/v1+DBuyKrY
	EGWrVSoyKRqMeZx+fEb+Vl/1ZBI5W9cnNdfSOvunGxmo+KkzcpLHRh6mUCskmeXbweClr9YhfB9
	BlGT6zPtoFt72PqObeLQZSzB75BAAIqihHnPHEtQ662yB+RsfqnZcy8cCK8UBr8kzjEpNnSS4qa
	JrTG8CzeNy4ZIs1nOn5eKo8Rv/LJ75Db0M8hPRPmb4WFvpBkXE3IxdnW9/3bU3LoRhDRvzdcaV0
	mPON+RCUCO0hACvDaetm/2WRonMwdP4nWoVnpv6/j33ejmMWs7xanA4U5k5DtqTMiVb7FkBdMwj
	bs7iBf5wEvcJOgxc/9gd5IRDDRJRnUzu5P780ogL8J7SXJvk/Auj93eiUL9UlaN1C7X4Uore7jH
	NijbePuzTZpq6yGKon3fekmOfkC17bs7e4X/vLkAf7LfLSCjqY
X-Received: by 2002:a05:6402:4506:b0:6bd:5e2e:7b40 with SMTP id
 4fb4d7f45d1cf-6bd5e2e82a3mr2766036a12.8.1796754350060; Tue, 08 Dec 2026
 10:25:50 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:26:13 +0300
X-Gm-Features: Aa3M54pzf0nOfAzD4ZyZsxWeglZR0ozGrR2FTVsxFC8PoHlLZ2hxGqpxcFcCFZY
Message-ID: <CAMnMt5YBtp1=C1b0E7UOSmTPGxmMFN+TR5zzxedin+2YO38g_w@mail.gmail.com>
Subject: [PATCH 6/6] netxen_nic: batch RX free-list removal under rds_ring lock
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 04c355f15da0f18f5a6a05f66df24aaf9b027cb3 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 20:24:15 +0300
Subject: [PATCH 6/6] netxen_nic: batch RX free-list removal under rds_ring
 lock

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

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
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
@@ -1646,8 +1646,6 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)
 {
  struct netxen_adapter *adapter = sds_ring->adapter;

- struct list_head *cur;
-
  struct status_desc *desc;
  struct netxen_rx_buffer *rxbuf;

@@ -1709,11 +1707,9 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)
  &adapter->recv_ctx.rds_rings[ring];

  if (!list_empty(&sds_ring->free_list[ring])) {
- list_for_each(cur, &sds_ring->free_list[ring]) {
- rxbuf = list_entry(cur,
- struct netxen_rx_buffer, list);
+ list_for_each_entry(rxbuf, &sds_ring->free_list[ring],
+    list)
  netxen_alloc_rx_skb(adapter, rds_ring, rxbuf);
- }
  spin_lock(&rds_ring->lock);
  netxen_merge_rx_buffers(&sds_ring->free_list[ring],
  &rds_ring->free_list);
@@ -1805,101 +1801,77 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter)
  return done;
 }

-void
-netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
- struct nx_host_rds_ring *rds_ring)
+static int
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+      struct nx_host_rds_ring *rds_ring)
 {
  struct rcv_desc *pdesc;
  struct netxen_rx_buffer *buffer;
  int producer, count = 0;
- netxen_ctx_msg msg = 0;
  struct list_head *head;
+ __le32 dma_size;
+ u32 mask;

  producer = rds_ring->producer;
-
  head = &rds_ring->free_list;
- while (!list_empty(head)) {
-
- buffer = list_entry(head->next, struct netxen_rx_buffer, list);
+ dma_size = cpu_to_le32(rds_ring->dma_size);
+ mask = rds_ring->num_desc - 1;

+ list_for_each_entry(buffer, head, list) {
  if (!buffer->skb) {
  if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
  break;
  }

  count++;
- list_del(&buffer->list);

  /* make a rcv descriptor  */
  pdesc = &rds_ring->desc_head[producer];
- pdesc->addr_buffer = cpu_to_le64(buffer->dma);
  pdesc->reference_handle = cpu_to_le16(buffer->ref_handle);
- pdesc->buffer_length = cpu_to_le32(rds_ring->dma_size);
+ pdesc->buffer_length = dma_size;
+ pdesc->addr_buffer = cpu_to_le64(buffer->dma);

- producer = get_next_index(producer, rds_ring->num_desc);
+ producer = (producer + 1) & mask;
  }

  if (count) {
+ if (list_entry_is_head(buffer, head, list)) {
+ INIT_LIST_HEAD(head);
+ } else {
+ LIST_HEAD(done);
+
+ list_cut_before(&done, head, &buffer->list);
+ }
  rds_ring->producer = producer;
  NXWRIO(adapter, rds_ring->crb_rcv_producer,
- (producer-1) & (rds_ring->num_desc-1));
-
- if (NX_IS_REVISION_P2(adapter->ahw.revision_id)) {
- /*
- * Write a doorbell msg to tell phanmon of change in
- * receive ring producer
- * Only for firmware version < 4.0.0
- */
- netxen_set_msg_peg_id(msg, NETXEN_RCV_PEG_DB_ID);
- netxen_set_msg_privid(msg);
- netxen_set_msg_count(msg,
-     ((producer - 1) &
-      (rds_ring->num_desc - 1)));
- netxen_set_msg_ctxid(msg, adapter->portnum);
- netxen_set_msg_opcode(msg, NETXEN_RCV_PRODUCER(ringid));
- NXWRIO(adapter, DB_NORMALIZE(adapter,
- NETXEN_RCV_PRODUCER_OFFSET), msg);
- }
+       (producer - 1) & mask);
  }
+
+ return count;
 }

-static void
-netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
-      struct nx_host_rds_ring *rds_ring)
+void
+netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
+       struct nx_host_rds_ring *rds_ring)
 {
- struct rcv_desc *pdesc;
- struct netxen_rx_buffer *buffer;
- int producer, count = 0;
- struct list_head *head;
-
- producer = rds_ring->producer;
-
- head = &rds_ring->free_list;
- while (!list_empty(head)) {
-
- buffer = list_entry(head->next, struct netxen_rx_buffer, list);
-
- if (!buffer->skb) {
- if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
- break;
- }
-
- count++;
- list_del(&buffer->list);
-
- /* make a rcv descriptor  */
- pdesc = &rds_ring->desc_head[producer];
- pdesc->reference_handle = cpu_to_le16(buffer->ref_handle);
- pdesc->buffer_length = cpu_to_le32(rds_ring->dma_size);
- pdesc->addr_buffer = cpu_to_le64(buffer->dma);
-
- producer = get_next_index(producer, rds_ring->num_desc);
- }
+ netxen_ctx_msg msg = 0;

- if (count) {
- rds_ring->producer = producer;
- NXWRIO(adapter, rds_ring->crb_rcv_producer,
- (producer - 1) & (rds_ring->num_desc - 1));
+ if (netxen_post_rx_buffers_locked(adapter, rds_ring) &&
+    NX_IS_REVISION_P2(adapter->ahw.revision_id)) {
+ u32 last_prod = (rds_ring->producer - 1) &
+ (rds_ring->num_desc - 1);
+ /*
+ * Write a doorbell msg to tell phanmon of change in
+ * receive ring producer
+ * Only for firmware version < 4.0.0
+ */
+ netxen_set_msg_peg_id(msg, NETXEN_RCV_PEG_DB_ID);
+ netxen_set_msg_privid(msg);
+ netxen_set_msg_count(msg, last_prod);
+ netxen_set_msg_ctxid(msg, adapter->portnum);
+ netxen_set_msg_opcode(msg, NETXEN_RCV_PRODUCER(ringid));
+ NXWRIO(adapter,
+       DB_NORMALIZE(adapter, NETXEN_RCV_PRODUCER_OFFSET), msg);
  }
 }

-- 
2.55.0
