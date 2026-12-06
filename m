Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596747;
	b=IxrRAYHuqM+zmpWQMJ9MMrQLIMUaRWhKonq2M0Ybz8Wewdlueq1eZl6IQWdNhbRsB+lt
	 Y16vCxxRkt7GhDxiYLw0xixLVJDlv10W3t8wL3/bx88OoLSugSVNBAUsATRLnCMrnT3Km
	 LjYuzNfCNXxpgfE/MckR4b+bC+yNghpsn83VmRorfSooMjR7Fe9rTWNGjJ5O4ixYAG6t5
	 ct1G6P+58YzIJPi2c2uzqFdqFlv9CNgN5mGgKF/yc1h0kHtmv1asxkSVCJ8ZMwuwO14qG
	 1bvqAUyKKOgxcck3EZu7489rabpEZzv9ZmnNQ3iAxOrbJAkn66QcfPpIPrUJYUOHv3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=Id+IxGghesXiJTECQMW72g1sxdHtV9L5ozlm+kc73Vg=;
	b=0hPTXbdIm6uJbo/3u+O0ldGms6Onqstouvk0UnfzLLXC374fABvrVQQjBGhYVXJGcCH+
	 suLc3HJz8gfTrV18ydt3lUbxG2dhyqxLq0GNS+tkM6WI0gvgyMZkhJ9FHifGW+BO7nJ7a
	 UJ7QTnFFyrEpMl3zF7aI3GmPOH5oLl9ugfXwr7SlOewQ3BrNCxgtU6U5K5iP3UOM/5dVa
	 i4jy+iiMjnh2gpNz4wMjM/h7KZqJQ+mtJWsZwUXOFBF6NgSNuVJAHyGnfiI2LqVb27UEo
	 qgiHV3z9+8WpniFRrlO/TKE67JI9QF9qAlEHlQ+HTrkRHg6cMTNxbH0dbJHPbRVB2Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkC9YdmJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079A7606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079A7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkC9YdmJ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso3163104a12.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:39:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596745; cv=none;
        d=google.com; s=arc-20260327;
        b=AIqTvvKzWWi3EL0bWVYUKLvOnScDBjJZwkHsXuccZpGcFll0KzWOiFauf9F2s/K//v
         VQHBM/Zt7YVXVxqdVFGoMHUchbKxPj3tlm2I5AUEDrGJ5iLSp8U50LAvlT/fsHhZdVK3
         ccPAht0q0/z6EbAENTE54dx9BUMuD4RpaWq8zz6XhPAtFFssBMhuaYlrbFKaY11rNHwa
         451gtPPrN4ktW+zRXymeIxDzQZF/fT2di3PZKfSQ+wiZTL/w83uVV+lIJe2yRQvx8Qmw
         AthYXD9FJkVx6zYWkud1+3DRqVAEGcytyxtQx0+4J/YreUoqxL2c3KD64a+axV5kwNEH
         HN/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Id+IxGghesXiJTECQMW72g1sxdHtV9L5ozlm+kc73Vg=;
        fh=zX7U49ndO6zlmZHIh9hNUQKfiTJWop3r4FRixNoa8G0=;
        b=q9BCnj5RezIzdFEKHPKmgqnJq+lBFrFFOAAkMKUbbOZM5HMMV3jLdwSTmHS3T2ejbW
         onruu6h+XXTa+i9qwnIadpMKXm7B5m6e0EvGIhoUAYX2vjI2AUCZ3LGh19fhER+g5rG7
         cD0hcwYVS65oWZJ1A4tIHQNoe0YXu0FHF8GBPH6TrpSRP4EsLauU34G4hf4dDdnoRo+c
         ZLul9pGTq1JSAaAknw1qTtEjf4deKgO9sNNJxdWqFZ1F9wEo+Zml4R8a7Qi5C3IjRbEQ
         HIK0n+Y5elZu8OtLdB1cnFupswIqhczttr00pd6OoWOUnU/AhQBAYF4fdUIitwb7+fmg
         vkgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596745; x=1797201545; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Id+IxGghesXiJTECQMW72g1sxdHtV9L5ozlm+kc73Vg=;
        b=NkC9YdmJ9cqwtCWV4hqEKjMgQvoglDkniCwCdE82DRy1y0JSoD69h4YR4gBfDizWpo
         Q+Dmy0iFqzuJxEPY/uSVJ2VlfJMQSHEWtOl0xUfz9EjW9JqwNoD66PQHJJ1FMN/nuLkp
         bJDx4leAyFw/DdZwreCOOXIXnEIEC8XO++EEGNZhpWlDp3tcSxZA58oDCX0UPhakxv8W
         1obX8bRISv+7PYQPUEaHIIQ3+lADqfLAgY4xDeiQI5E6zosG/U/co6BLLRKu8v5egT8o
         G8jv/LsMZ5UBP+1oAuOtFhXzSKQbQCD6+Y4vB1AcDbXCZv5PXnm4mzjFy6zRW700LykV
         b6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596745; x=1797201545;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Id+IxGghesXiJTECQMW72g1sxdHtV9L5ozlm+kc73Vg=;
        b=uZAoGeJlZ7b5KKfaDfShSduNtRZ7WE2Q2eLmcwx4esq0sYGlM6qHUlRVKF0/L65x5S
         aLTWfhyyELmoq61M94elw+TZYavvaR+slb272pl+r0mk6cReMgr2og8KWBkISANk4GH8
         RopQHAeaqcN5ulxx6vh2GxvyDqrns27QOAfSX3W27wgSTOSN7AJ+M9kXVz6/qxTyvICk
         91b+Dl3bI5MJbylcx2azAvntjYZDh1GgclBFdnOhJPo0LM+G03j3t06H3nwu21x1+bqj
         Jpo1kr05dKTpS1MIgmoNqp1h3Kme5MsgHwFzzd5FVIek87PE1ZjINJOIZN58hr9LqKiN
         wCAQ==
X-Forwarded-Encrypted: i=1; AL+hErFpPDPVChQeZ8xpKrcBmodpTQOAu/JNxVCq2mUPZ10YpBm6Fijymhm4aBLRz1tarbgBpDDegTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGCHvzrQ5BC+6avFzpq8rwan+BNgU45Ihf31ZOGU52taUwyFdP
	ZYwPGZ368vhoRpqOof/xD0gjYH7WMnH2wdgECF8sXQQcKQrTKKQWKmjmzp6iGkIQhDMv+z+p/8j
	eFOpqnyynJsenof06HfuMXHC2xh9EPTc=
X-Gm-Gg: AZFdTZcgk3EmMoR6nKrgILMymZamUtujEydQm5KLYUKY8SHw8x+A8ulZEHgroRKNu2X
	o1LTxSSUVIf4Fwpf/Izc1aJdeCSo4wEiS9Qt1wS/qBfuCSOyX/fps3wECa/0lNZ5C8seHTd1pY/
	/pmsOPEFK6sZPE7BvQ45+zhQjRwA6kE9QweD30FAhZ00qRs7xY3gEW9D6owhemzVeSgm1ykra98
	XiZAUk1K2CwqFn09l44Pfvz415cIjcZHShNLatnwxlDmPc5uC+qb905jk2OLQamcyJsSW8VC238
	bvjoPsE8LEB+h9y53gTfi2VEJy2ZjFE5kSj7oELs1HfP1KNmZlOgy9beKYdkVnhtVWqyV8c/I1u
	vZM9JtZZzDOXzM7DaFdxuo7fVzKKXbesd+25lnCsUqIKUnwegYidFbzkO0yh8etmv5nrUcVmMSf
	i/yHJUSNya13drOvtR3GDq1VVqIukpemTfbSW4514Qb7TyNjqL
X-Received: by 2002:a05:6402:1f09:b0:6bc:60a3:3e6b with SMTP id
 4fb4d7f45d1cf-6bcc1d0a67amr4350083a12.15.1796596745344; Sun, 06 Dec 2026
 14:39:05 -0800 (PST)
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
Date: Mon, 7 Dec 2026 01:39:28 +0300
X-Gm-Features: Aa3M54rDhWtprlO5YR5jBalezOmYzOOAqKttPuIxl2cgkF-aUJJwNC8DIhvu4RQ
Message-ID: <CAMnMt5Z8rkRPnNwNc5VUB7zPu_Uzkjc0gHUnAPOXo1ngp0GWSw@mail.gmail.com>
Subject: =?UTF-8?Q?=5BPATCH_3=2F4=5D_netxen=5Fnic=3A_add_DMA_barriers=2C_cacheline=2D?=
	=?UTF-8?Q?align_stats=2C_and_=C2=A0fix_NAPI_rearm?=
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	GR-Linux-NIC-Dev@marvell.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From e2a5194fd52c8d9a04d009edca8c6591d24d9182 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:52 +0300
Subject: [PATCH 3/4] netxen_nic: add DMA barriers, cacheline-align stats, and
 fix NAPI rearm

Harden descriptor ordering and reduce false sharing and spurious IRQs:
- Use READ_ONCE() + dma_rmb() when reading device-written RX status
  descriptors and TX hw_consumer pointers, and dma_wmb() before writing
  RX/TX producer and status consumer doorbells.
- Separate TX and RX counters in struct netxen_adapter_stats onto
  distinct cache lines via ____cacheline_aligned to avoid false sharing
  between ndo_start_xmit() and NAPI polling.
- Check the return value of napi_complete_done() before rearming
  interrupts in netxen_nic_poll() so busy-polling does not raise extra
  IRQs.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.4 (armv5tel, Linux 6.6.110) peer at 192.168.10.1:

  Test (eth2 -> 192.168.10.1)    Before               After
  ------------------------------ -------------------- --------------------
  ping -c 20 -i 0.2 min/avg/max  0.148/0.175/0.233 ms 0.140/0.161/0.242 ms
  ping mdev                      0.023 ms             0.020 ms
  iperf3 TX 1 stream (10s)       329 Mbps (389 retr)  321 Mbps (405 retr)
  iperf3 RX 1 stream -R (10s)    477 Mbps (0 retr)    478 Mbps (0 retr)
  iperf3 TX 4 streams -P 4 (10s) 363 Mbps (510 retr)  372 Mbps (475 retr)

Throughput is CPU-bound on the armv5tel OpenWrt peer; average ping RTT
improved by 8.0% (0.175 -> 0.161 ms) and 4-stream TX throughput improved
by 2.5% (363 -> 372 Mbps) with 6.9% fewer retransmits (510 -> 475).

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic.h   |  5 +++--
 .../net/ethernet/qlogic/netxen/netxen_nic_init.c  | 11 ++++++++---
 .../net/ethernet/qlogic/netxen/netxen_nic_main.c  | 15 ++++++++++-----
 3 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index a8100bf19108..839c2ce1eab9 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -593,13 +593,14 @@ struct netxen_hardware_context {
 struct netxen_adapter_stats {
  u64  xmitcalled;
  u64  xmitfinished;
- u64  rxdropped;
  u64  txdropped;
+ u64  txbytes;
+ /* RX counters are written from NAPI, TX counters from ndo_start_xmit. */
+ u64  rxdropped ____cacheline_aligned;
  u64  csummed;
  u64  rx_pkts;
  u64  lro_pkts;
  u64  rxbytes;
- u64  txbytes;
 };

 /*
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index ab5e6f2a33fa..08aee0eec01a 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -1703,11 +1703,12 @@ netxen_process_rcv_ring(struct
nx_host_sds_ring *sds_ring, int max)

  while (count < max) {
  desc = &sds_ring->desc_head[consumer];
- sts_data0 = le64_to_cpu(desc->status_desc_data[0]);
+ sts_data0 = le64_to_cpu(READ_ONCE(desc->status_desc_data[0]));

  if (!(sts_data0 & STATUS_OWNER_HOST))
  break;

+ dma_rmb();
  prefetch(&sds_ring->desc_head[get_next_index(consumer,
      sds_ring->num_desc)]);

@@ -1776,6 +1777,7 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)

  if (count) {
  sds_ring->consumer = consumer;
+ dma_wmb();
  NXWRIO(adapter, sds_ring->crb_sts_consumer, consumer);
  }

@@ -1799,7 +1801,8 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter, int budget)
  return 1;

  sw_consumer = tx_ring->sw_consumer;
- hw_consumer = le32_to_cpu(*(tx_ring->hw_consumer));
+ hw_consumer = le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
+ dma_rmb();

  while (sw_consumer != hw_consumer) {
  buffer = &tx_ring->cmd_buf_arr[sw_consumer];
@@ -1853,7 +1856,7 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter, int budget)
  * There is still a possible race condition and the host could miss an
  * interrupt. The card has to take care of this.
  */
- hw_consumer = le32_to_cpu(*(tx_ring->hw_consumer));
+ hw_consumer = le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
  done = (sw_consumer == hw_consumer);
  spin_unlock_bh(&adapter->tx_clean_lock);

@@ -1896,6 +1899,7 @@ netxen_post_rx_buffers(struct netxen_adapter
*adapter, u32 ringid,

  if (count) {
  rds_ring->producer = producer;
+ dma_wmb();
  NXWRIO(adapter, rds_ring->crb_rcv_producer,
  (producer-1) & (rds_ring->num_desc-1));

@@ -1957,6 +1961,7 @@ netxen_post_rx_buffers_nodb(struct
netxen_adapter *adapter,

  if (count) {
  rds_ring->producer = producer;
+ dma_wmb();
  NXWRIO(adapter, rds_ring->crb_rcv_producer,
  (producer - 1) & (rds_ring->num_desc - 1));
  }
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 03e20b0defd4..9293874b8251 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -102,6 +102,8 @@ void
 netxen_nic_update_cmd_producer(struct netxen_adapter *adapter,
  struct nx_host_tx_ring *tx_ring)
 {
+ /* Descriptors must be visible to the device before the doorbell. */
+ dma_wmb();
  NXWRIO(adapter, tx_ring->crb_cmd_producer, tx_ring->producer);
 }

@@ -2358,11 +2360,14 @@ static int netxen_nic_poll(struct napi_struct
*napi, int budget)
  if (!tx_complete)
  work_done = budget;

- if (work_done < budget) {
- napi_complete_done(&sds_ring->napi, work_done);
- if (test_bit(__NX_DEV_UP, &adapter->state))
- netxen_nic_enable_int(sds_ring);
- }
+ /*
+ * napi_complete_done() returns false while busy-poll still owns
+ * the NAPI. Rearming the card in that case raises an extra IRQ.
+ */
+ if (work_done < budget &&
+    napi_complete_done(&sds_ring->napi, work_done) &&
+    test_bit(__NX_DEV_UP, &adapter->state))
+ netxen_nic_enable_int(sds_ring);

  return work_done;
 }
-- 
2.55.0
