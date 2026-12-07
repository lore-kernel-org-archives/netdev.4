Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684986;
	b=Cp3v/CKm12/iE4vgRLSA5iFZ4xv+V1w2yKrZOmrYKlEz6Mun9fTykG33Jd56KZht4B0L
	 CoMor0K5C3ilFTSYL/u2jryxkUIGtLs7F5FcvaTbR8FHTM4PCxaOAJI0Ew80zTOKXkEbp
	 b+WUUgQGa/yBh4tSzrna9yxo2NOi959wi304RlFuJO9GZeUgLgNarSDOk6DGfCyvIK/Vv
	 AnmRGslaaAcnkwlxNsMbhL3b1l14qGstTlV5kw4vzGHI/D+MBC7OXgvfP84xrOZr5Ib1P
	 a7NEba9pCcppcSIHiuNcwUCvDk9qLAS5/x3eT7pFLHNqJTAGavx1PP7ZfKJ0NAPV7Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=c0PVVB49fHCEgGRASFA1bekKgwGoMCGmeuXDfdKGqGQ=;
	b=z3NrMqHjmKAdyf8AGPTMyUC+D292t9cweQBMF0wkKhwpYJueQH3yD8E0yVcV23GAt7BX
	 HEAcQBPf3ihZQCKc5/kEKD0hBleOajXOyrzGHTmsAtXp2euVdhhAAcC9sSNQgeDD22m4L
	 kc1xZyE578Eja+xAKwfqEBnNe7a8+tAFfR35EjlQ7Lwrk9k6SDrkMAQ0gjnsgFWpP/8n3
	 ZYppDw/6YQz5f6HOxZmmjo7ulOMXghHvpwsBjvH//GVtF7jxAzbZ4ePJZJaj8dru+cIEE
	 mm9knjM+SFLMpMjXREkuDFvtJQ3s0oRg2WNScrCNw1d+7EGgCi8NDCScZXWPJ00NHew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJa4xlzE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD042606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 23:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD042606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJa4xlzE
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso4240358a12.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 15:09:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684984; cv=none;
        d=google.com; s=arc-20260327;
        b=N3J9a7NckMKf+mlNi7HFVVZrT3KAaqfM7DhOlmQoNI5OkVb5nRVK/fRSw+46RLNZg9
         6fgvY1u5cDsiHNUWTYVtLElHPn+dh8WB0T++IgY3Hf+iwVxejB3HwmGRzUMdYVpKJY9C
         XT1rbH3354HdVM40QCtveP22c9skQXpeP6ejksXcccO06J6KqSR62RJxdcZs5KJlBqvk
         AJ7imsBNaTlWJ94hCYIkaC4TNFYKe0cTLrC/fYksoCRKJQr84uMlcnz95+bCqRR9PMy9
         xNm6nriq6zP5WMvHxfW7Re6/Ion6RD/Pq2CzDHVX4QtFumx28/Yr9fCXm3t/gNNLOK6u
         CAJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=c0PVVB49fHCEgGRASFA1bekKgwGoMCGmeuXDfdKGqGQ=;
        fh=Imnpid0Jrh4LP2SUbLJK+uMI7U4gYGhfj+djP9qpSDM=;
        b=Tv7YtIhpCwSomYgpD6IXUiBCx4Uzh8dt15AzN/Pbp00kKx5v08j6GVlJJ4YzfTDbGE
         vJBAj0pau0G2nd3BODuC/d9t7tDeL+byEs8R96soB8xv/ak2tdtqPVAmVJ521edjhf0L
         ObRmlgI6q5eLxrrWFM3MEk5JKAQ4Kg8uSn/kJRSQPyzBk42YSbS9PfuTavjcvucCK5AX
         9s+6zS2WOG4MZQ3IX+11gDfdXn2Ucw/rxzMZwmgeOU+GpLlCi9zhVse118JDexuii/K8
         LVQVGM79zVVpph2875U/PCPVSXm4CLpkDxct97iKBHmYM4KoTjH1SruKrBi9386WsgP0
         m2rA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684984; x=1797289784; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=c0PVVB49fHCEgGRASFA1bekKgwGoMCGmeuXDfdKGqGQ=;
        b=bJa4xlzEctUVVafWYyi6ja0Obsi7u2KRTUf0iDCYvdoGMnjcoTy4sj+mK0H6DR15k7
         HXPLAiApT2f4bl0nEUAmVbrShqdvsglw0xPhnCG41MTjoRIV+lauMcgGgSh8WQMB+JO3
         GBfLq9N8AcE2RjPUfslQCDmjVna8AOkhRFaG0YsNeckhbuZOYpt6tcXyI6M/A0Jh6d6z
         Os23nNINfo2DxlBFz2j+WcaIzxwtM6FzV2b/LmDgv89SIfAsTm56zUNE08H+0YgQfFQa
         seXCe3AF33VUGQdEDtt8Muk4Yacwt2ltlxPU3vDy+U3vVJwRYWmt10ehAN88TMB8ZRgr
         MCkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684984; x=1797289784;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c0PVVB49fHCEgGRASFA1bekKgwGoMCGmeuXDfdKGqGQ=;
        b=uPA/HYR0VsGmm8oj1J1r6fwyc9/qBNQ+NV7Wpti1bjvWmHc96bNQh1BfxrjPXdpwat
         dkxb4mELYfjroELv+sfzUQEUv0D7YxmPpir8K7D6X0LW7oINXr6hK3jW1EeNcvJSXos1
         IOuHdrhfcvWXnVQz09tVehBuXwC4JdAWvPCgFT5miQNOxlRMTM5HZ1o+lATGq10+/BOR
         fVWhA5hF/sPeb+KNiDiZW+8BkeOSzSMGNG/byotaKNKoF9bBT7DQVjgL0bDbzpSRNjdz
         nZjvwI36r4AExdpK1nCnxjTvWY8RMzi12vQDTTnp0VLu13c33Oo1tYp6e97rbvY8iuJL
         XV+g==
X-Forwarded-Encrypted: i=1; AL+hErG3TjTpWYnd7r3ydggw2ihJp/PrVlmzlYaW5MzVmgxHT4AFmRloHIY5IDgPheJaUeynGbiohdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY1fZx8wRj/tyMbs3YZhdl9mvBx/2V3cRC8oLYJGTQapgdHhtz
	V0I6IRPbekLuWWtzC5KByxnmb1Zeby2f7MVS8MHb6LgaxcwKxGUPnfd3laR03kQyM38a8K57Wcp
	EdzBdztSvI7cYb544svxA4nLgT3KC39Q=
X-Gm-Gg: AZFdTZcHe34b+25nkM5xp6GbPaBls2HvEbC3UMWv4kk9ReYA1icbHREcDsvK6Kljlvd
	wQxsuFjQ3o4sgiTPlX9PwiZ4gm7GeGedjsuMW31CfSzHAlcoXmgiO9axfbxH16bqOknQa8XPjcT
	tUzc0uXk46kqrm27dNlG/uTVMDORYmZB9gfEjctZ04fGAIEQVpXcwahdgEHe+VFamXplSlLiMvy
	+Fcefx8BxVHTvIpTsm9L19+QySCi+gZO+MF+vYRoqBxX1LfIMUm7PCZEfV649xSUxf3pD1hHCFs
	D9mZFy7O2IMWfY5Bkjf6Gvp6SV3RZ0PhQ336FAFM6bMtpauG1GEThO3TRNE+AdjDf2piaOsGYGk
	dXhIz3tCdPNLipPiFqqWFpDAn350w11vlyNftvfi974sN2dYiRVKk0IrrJF528fFrxzFmr+Txbq
	bMdfQOtGkqBY1Q5XDvtU4ykcrLHXVLABmJSdskjNSieQVzNS9Z
X-Received: by 2002:a05:6402:42c6:b0:6b2:2339:370d with SMTP id
 4fb4d7f45d1cf-6bcc1163ab9mr6462845a12.39.1796684984040; Mon, 07 Dec 2026
 15:09:44 -0800 (PST)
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
Date: Tue, 8 Dec 2026 02:10:07 +0300
X-Gm-Features: Aa3M54okb_t5znIZr7S75YxM6GB-KSuN0k6FardWuIJvrf7C57RWWLnV1D-AtmU
Message-ID: <CAMnMt5aTbdw7zsVL5AFTFnjua7b40trK0Eo=b79Z2BQvs6_uCg@mail.gmail.com>
Subject: [PATCH v2 2/6] netxen_nic: use napi_alloc_skb, rx_copybreak, and
 descriptor prefetching
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From a8ec122ab3eb57e15dca173150ac5f6f297f7384 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:52 +0300
Subject: [PATCH v2 2/6] netxen_nic: use napi_alloc_skb, rx_copybreak, and
 descriptor prefetching

Optimize the RX fast path in NAPI context:
- Pass the NAPI pointer to netxen_alloc_rx_skb() and
  netxen_post_rx_buffers_nodb() so RX refills use napi_alloc_skb().
- Add a tunable rx_copybreak module parameter (default 256 bytes) to
  copy small frames into a fresh NAPI skb via dma_sync_single_* and
  recycle the still-mapped RX buffer back to the ring.
- Extract a shared netxen_rx_csum() helper used by both normal and
  copybreak RX paths.
- Prefetch the next RX status descriptor in netxen_process_rcv_ring().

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
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 81 +++++++++++++++----
 1 file changed, 66 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 1f490a2d75a6..ab5e6f2a33fa 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -9,10 +9,17 @@
 #include <linux/delay.h>
 #include <linux/slab.h>
 #include <linux/if_vlan.h>
+#include <linux/prefetch.h>
 #include <net/checksum.h>
 #include "netxen_nic.h"
 #include "netxen_nic_hw.h"

+/* Small frames are copied out so the mapped buffer can be reposted. */
+static unsigned int rx_copybreak = 256;
+module_param(rx_copybreak, uint, 0644);
+MODULE_PARM_DESC(rx_copybreak,
+ "Copy RX frames up to this size and recycle the DMA buffer");
+
 struct crb_addr_pair {
  u32 addr;
  u32 data;
@@ -30,7 +37,8 @@ static unsigned int crb_addr_xform[NETXEN_MAX_CRB_XFORM];

 static void
 netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
- struct nx_host_rds_ring *rds_ring);
+ struct nx_host_rds_ring *rds_ring,
+ struct napi_struct *napi);
 static int netxen_p3_has_mn(struct netxen_adapter *adapter);

 static void crb_addr_transform_setup(void)
@@ -1451,13 +1459,18 @@ netxen_handle_fw_message(int desc_cnt, int index,
 static int
 netxen_alloc_rx_skb(struct netxen_adapter *adapter,
  struct nx_host_rds_ring *rds_ring,
- struct netxen_rx_buffer *buffer)
+ struct netxen_rx_buffer *buffer,
+ struct napi_struct *napi)
 {
  struct sk_buff *skb;
  dma_addr_t dma;
  struct pci_dev *pdev = adapter->pdev;

- buffer->skb = netdev_alloc_skb(adapter->netdev, rds_ring->skb_size);
+ if (napi)
+ buffer->skb = napi_alloc_skb(napi, rds_ring->skb_size);
+ else
+ buffer->skb = netdev_alloc_skb(adapter->netdev,
+       rds_ring->skb_size);
  if (!buffer->skb)
  return 1;

@@ -1482,6 +1495,18 @@ netxen_alloc_rx_skb(struct netxen_adapter *adapter,
  return 0;
 }

+static void netxen_rx_csum(struct netxen_adapter *adapter, struct sk_buff *skb,
+   u16 cksum)
+{
+ if (likely((adapter->netdev->features & NETIF_F_RXCSUM) &&
+   cksum == STATUS_CKSUM_OK)) {
+ adapter->stats.csummed++;
+ skb->ip_summed = CHECKSUM_UNNECESSARY;
+ } else {
+ skb->ip_summed = CHECKSUM_NONE;
+ }
+}
+
 static struct sk_buff *netxen_process_rxbuf(struct netxen_adapter *adapter,
  struct nx_host_rds_ring *rds_ring, u16 index, u16 cksum)
 {
@@ -1497,12 +1522,7 @@ static struct sk_buff
*netxen_process_rxbuf(struct netxen_adapter *adapter,
  if (!skb)
  goto no_skb;

- if (likely((adapter->netdev->features & NETIF_F_RXCSUM)
-    && cksum == STATUS_CKSUM_OK)) {
- adapter->stats.csummed++;
- skb->ip_summed = CHECKSUM_UNNECESSARY;
- } else
- skb->ip_summed = CHECKSUM_NONE;
+ netxen_rx_csum(adapter, skb, cksum);

  buffer->skb = NULL;
 no_skb:
@@ -1537,6 +1557,29 @@ netxen_process_rcv(struct netxen_adapter *adapter,
  cksum  = netxen_get_sts_status(sts_data0);
  pkt_offset = netxen_get_sts_pkt_offset(sts_data0);

+ /*
+ * Ping and other small frames: copy into a NAPI skb and hand the
+ * same DMA mapping back to the firmware. That skips unmap + alloc +
+ * map on the RTT path.
+ */
+ if (rx_copybreak && length && length <= rx_copybreak && buffer->skb &&
+    length <= rds_ring->dma_size) {
+ struct sk_buff *nskb = napi_alloc_skb(&sds_ring->napi, length);
+
+ if (likely(nskb)) {
+ dma_sync_single_for_cpu(&adapter->pdev->dev,
+ buffer->dma, length,
+ DMA_FROM_DEVICE);
+ skb_put_data(nskb, buffer->skb->data, length);
+ dma_sync_single_for_device(&adapter->pdev->dev,
+   buffer->dma, length,
+   DMA_FROM_DEVICE);
+ skb = nskb;
+ netxen_rx_csum(adapter, skb, cksum);
+ goto deliver;
+ }
+ }
+
  skb = netxen_process_rxbuf(adapter, rds_ring, index, cksum);
  if (!skb)
  return buffer;
@@ -1546,7 +1589,7 @@ netxen_process_rcv(struct netxen_adapter *adapter,
  else
  skb_put(skb, length);

-
+deliver:
  if (pkt_offset)
  skb_pull(skb, pkt_offset);

@@ -1665,6 +1708,9 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)
  if (!(sts_data0 & STATUS_OWNER_HOST))
  break;

+ prefetch(&sds_ring->desc_head[get_next_index(consumer,
+     sds_ring->num_desc)]);
+
  desc_cnt = netxen_get_sts_desc_cnt(sts_data0);

  opcode = netxen_get_sts_opcode(sts_data0);
@@ -1713,7 +1759,11 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)
  list_for_each(cur, &sds_ring->free_list[ring]) {
  rxbuf = list_entry(cur,
  struct netxen_rx_buffer, list);
- netxen_alloc_rx_skb(adapter, rds_ring, rxbuf);
+ /* Copybreak recycles a still-mapped skb. */
+ if (!rxbuf->skb)
+ netxen_alloc_rx_skb(adapter, rds_ring,
+    rxbuf,
+    &sds_ring->napi);
  }
  spin_lock(&rds_ring->lock);
  netxen_merge_rx_buffers(&sds_ring->free_list[ring],
@@ -1721,7 +1771,7 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)
  spin_unlock(&rds_ring->lock);
  }

- netxen_post_rx_buffers_nodb(adapter, rds_ring);
+ netxen_post_rx_buffers_nodb(adapter, rds_ring, &sds_ring->napi);
  }

  if (count) {
@@ -1828,7 +1878,7 @@ netxen_post_rx_buffers(struct netxen_adapter
*adapter, u32 ringid,
  buffer = list_entry(head->next, struct netxen_rx_buffer, list);

  if (!buffer->skb) {
- if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
+ if (netxen_alloc_rx_skb(adapter, rds_ring, buffer, NULL))
  break;
  }

@@ -1870,7 +1920,8 @@ netxen_post_rx_buffers(struct netxen_adapter
*adapter, u32 ringid,

 static void
 netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
- struct nx_host_rds_ring *rds_ring)
+ struct nx_host_rds_ring *rds_ring,
+ struct napi_struct *napi)
 {
  struct rcv_desc *pdesc;
  struct netxen_rx_buffer *buffer;
@@ -1888,7 +1939,7 @@ netxen_post_rx_buffers_nodb(struct
netxen_adapter *adapter,
  buffer = list_entry(head->next, struct netxen_rx_buffer, list);

  if (!buffer->skb) {
- if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
+ if (netxen_alloc_rx_skb(adapter, rds_ring, buffer, napi))
  break;
  }

-- 
2.55.0
