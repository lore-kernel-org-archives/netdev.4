Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596720;
	b=Qilu3BeF9cQGOymV7t4qd+Zvpfs+n777FPzNnSBtN7SbUUHZh8Cy3HMWcE2ZnzEtAKy6
	 aF/tpiP23fYRGwEyO2YGpCq+ZswJGPbQLYkoVj4vI3xXxm34Etf9R/bapE2OwFDYiagCm
	 55gzSoTGfs+WbwBd1ZH0HmX+XmrlBwSK/MBfhrcDC/3xUg/mOIKOa9DoO5H02OVZuLC3m
	 hiAdIMEuKG20hFpChwOmbMnjwH3oGFQ+mewDlCk/P1ljWF1307FV4PVdNNEHS0xvQnrf7
	 /F/aTBv1NPOjMw/Jd6XVrZFdBymrSd9O+AT3czRhatsZRvtvp51MRhV5CMhDbOiQ/bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=z3xTSdrZBZhN4dDomIIRihSGsNom4jYra03XjsfjshY=;
	b=jDc7LqE3pAoHijYnd2IqhXjnNjRM2+Rbzm10qGygypjQoKQnp+KqLotEUN933SJ0zEB8
	 FlPYJOnSdYvh/jMRcdrLmXSXYJ6XuMxttyfwNBi/P3y2Be16O+LJFi0haTyMyVXvZtyQn
	 lgGDF21Dw6BUbUSt2CYjZx8TDgUvrr0iJX3q0R3ILD48x1723I0FoBO8fHDnz6txTx2J1
	 dy+f5ww24wqKX5xuOPArHmNOZucLD9hxXHyYvsutXgG1fiT+JM152w0CGcHuz7AkZqOT4
	 ysK+g+m4Tq8oUksPmpt1fWKPJN+CwrBteSLc9EG8ni15RB34X8h9Q/IGhJwaAwaHVUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmKLHARF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691DC606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691DC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmKLHARF
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3315728a12.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:38:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596718; cv=none;
        d=google.com; s=arc-20260327;
        b=acEozegwpv0zpZSvm23APvJpSmPe4lPdz1MdimYeuxkScF3cDUrEM8NeZJ8fpIHmt7
         mKVwTJq9ZwfKs1Z+IaPSLdoty8KjhsQnvP1AMT4nHQPjODjmXQaWa8PNYd28T1YZQte1
         MDuJoijTm/amRJ8AGPuxe0LcsGcegHrTcsNvUWXIDWJsX2fEBi/8kMzjwm8hz9ouEedb
         EYf8sXbmbR6Xdo8BYWN4OiLOzjBUf3fuSVy6ZK1Epv5XfIzqUkEDLwYun1+TulCe2mLe
         O563T2BrG6WUa76yPaJxEVuI6iuOdyRKLnw3IwBf0tNypxg9R+5n603drE3BgvU9/mdv
         ooAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=z3xTSdrZBZhN4dDomIIRihSGsNom4jYra03XjsfjshY=;
        fh=jcqNAIvguVS9AWYE2yQKdyNyFF28RlfE7ylaEX4Tc4s=;
        b=kx609BZC9GhT5zLbnrPmefHKJr6aC1cq4BPAaAly7iBe3wseupqpZlr/fdfDivwIzI
         F2FFMAoeqlw2y7i1Vrr7pLm5uzN9Z71ytfIETMMC7gUel5EIvHC2aq5W0oyDxN0sqvnd
         CW9P4udaS8d++8tuuRclK4DC2n5XbPiNwBFS5kIZplAjdQQgL4SxrV9VHA1iZBSU7/sS
         4u3Nt/5VzzSGwEX1MfuH6CRv+vpVb8P7bUA29T6VCV1bVfsN+zO4ZeF+y4/jKbkejrlE
         VXmXWKBBniiKXMI1jzhy4lKjBtGKhInnI/+lV2aiAXh/REu1kBgAItcWjI3xKJyO4Yky
         HuJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596718; x=1797201518; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z3xTSdrZBZhN4dDomIIRihSGsNom4jYra03XjsfjshY=;
        b=WmKLHARFHywe4llImIPwfYMKCypHlxONaeTp3wdXr6QOfJBK53I2V15oaN3aJyvx3s
         yP3S0dJDrd5YTrh8HYa/57Y6voY7VhFVLbq4PeD50Q8WPB79M3GwD9go8Aw+HpTwonGh
         NyGwCTFpZsNB9ypzw+EnCzrP/MeroY9mM45j/Zl7FTvHFHYM8b0SU+JuFb2QcO55U8V8
         LDq8l2crpC4Q95W9J7h74/2MFr6sDngnsYS73Hog0EkxrhDF1Lj7bPvc3HuQGWNsedR7
         dEUeSVR1d+qGWIHV3hvzKLVJCn2sEcPnRRQMYxq7a7izhjMYSUjR0yOJ3OqYBnsIG9tR
         NClA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596718; x=1797201518;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3xTSdrZBZhN4dDomIIRihSGsNom4jYra03XjsfjshY=;
        b=2A0kOaivchrIWw2AXhugRINTfMrmVUI0+15YUa934lXU1L+ftcmh0E+zLu2bIuLBZc
         uFbdFD4STi+brABMg8UkDpcFrBS6JkVC9oD4q/ImWduhbeXdJtuHqla1zruGEd6ZxAW4
         u+ZKS1KbHW8w7IFFxNcenWcrNdcDwhQh1m9PkcZaxPgRYkWdOlPuoOSNzAlXCgeBG2Y2
         oQq2+Ab4RAlQRUJWws1zl2xvcl4c11TYMXa0mJrYTWQLVaxenwHFVh3Sf8bmEZOlo/CE
         HjzYkpvICYaJ3IDjmuzSaxtkowN8IU58coMyCF9ChwAe5SDDRBxr9zboUDs+VpRum/Ah
         37KA==
X-Forwarded-Encrypted: i=1; AL+hErFsltwkFzprcxSKSHkCEUCuWcXJ7QRtAX311r7skmSp4lJUdsfDmAk9l+y1LpXMrgcbr+g6OV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEuUjPfzh1+cVt70eyN7CaR4V0R5qrt/xM/08/Q/E9f9CqBhTl
	iC/wV16Btf8pvkcKgKFr9uPcljvEKhc3qTlqgFad8HylBHGSEY91qaL3n816Yp7cXARALca3zAb
	njp0jSw9M7BujY5HRIuP3wKPL7LDX53A=
X-Gm-Gg: AZFdTZfblTxswHVQFHRitZiwTP84o3xZ+4BWmb/JBXhPw3eEWiKieAoqS9ZxAj/VE7t
	C1O17D1CutDp20I+uCdKhonOUmIP45PjVB4bTf/Ki3490pHwmc+e3tZlQnznRpaoZfxSkOUZs3d
	Yj5vpcUeSe0h1dpMUZOU9v7M+toE3kaRGU8g/x4eQx3LDPBnpwcOl874FHXn9P18yMZinGNNfmt
	Ev0BENi48J26iNUJMVPtA2vsTrsfmGcurfa8bBF1KrY7YomYwTNHzYmOlPfxLdwNbl8UWVhfCw1
	7OnU5LgWJ5bPuZujw04MOffW01CcVGWvKlEBsI9taTmiJpxaN5+4avYx7mJI2T4sTaufxgSPbI7
	0mD17skSiU8kf5C81gUKvfOEp3iXUGcKGZQdLPFmB4Vvb/4BgHXsSxeIj2QPYGzLxW0N7JgHRmc
	kefureiDTDCT2MW/N4W2TiY/B36QdCHosDOr0CRGJH0iVuJTt2
X-Received: by 2002:a05:6402:c745:b0:6b5:4baf:ad96 with SMTP id
 4fb4d7f45d1cf-6bcc1f2a94amr4371824a12.17.1796596717713; Sun, 06 Dec 2026
 14:38:37 -0800 (PST)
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
Date: Mon, 7 Dec 2026 01:39:00 +0300
X-Gm-Features: Aa3M54p8Qc5FrUuvsxk7delMuIAsGQHTsJlXaR0ijlzD1EUv7ZIv_1m4Sxh9FSE
Message-ID: <CAMnMt5b2dEUh+aiQpc6OjyR7qo9K2h90smmRb6db1izxiQYzig@mail.gmail.com>
Subject: [PATCH 2/4] netxen_nic: use napi_alloc_skb, rx_copybreak, and
 descriptor prefetching
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	GR-Linux-NIC-Dev@marvell.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From a8ec122ab3eb57e15dca173150ac5f6f297f7384 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:52 +0300
Subject: [PATCH 2/4] netxen_nic: use napi_alloc_skb, rx_copybreak, and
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
