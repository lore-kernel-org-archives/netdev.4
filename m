Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754234;
	b=JDFkcZzwUFEv5MzRKa97KXjL+QmXJW8kFSHYHsi+QBbFh3jukhFWNuEIiXaciMjvXiJo
	 f+h3d8OAununIm7Idc7vxZgb7rOrEjxeVgH86/WGFV8gIe9j/n9aQqzWf2WCQiuN6dYv3
	 0ml+Fi3vGIyJJnxQcPwv672n/DEyswrQd8bOl5CkFFRMBwuHBiZ/UfaZluk2YS/qqZgY8
	 gWSr6/wcaLIo/FaVUe82BXelylwGnDJDTMa6QGPhFxiH+BaxyVw38d2IYdco1OL4DX7pb
	 De1F1S7FayD1MxL0S5yNCv5OFodjN453buO8PwZI0uKAB4mjg28NLdo5yF8oG5Rx8YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=zHrzroLt1BjprS5ipX6u86fIHeOvmDBNDbjmhmHM7+0=;
	b=V9/9xUt7ooB2l+wOjkOo8LyW1j8emz45SKdROpgMbF7Mcui7fIfMdf148s6R/5ixYUCe
	 PtOhO2x4rdCiVEprV9NEto0f/lVzskO+tpuVO0m4i9TqMcT0ggXoi7GhctV6cZIOJD0QU
	 yB89DJISabVgs9b66R4BUoby4qGik3GURdfpiv7ypysItjW+C7X6Vsm1fTs6/qA485MLG
	 lszTwhZfAerc6R2VLWgC4tbN5rN9Sw1GcbT8Jk7alBnbHlRFcZcFdWtuAbJ1KsNWKvdDQ
	 Hzzb397Jk5JkP4xbQJzZ0b1QC25dqzjX3B4dMXOp05TAzXMjTeQD5AF3MTkRi3LC6bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FMJF//Ln";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95276606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95276606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMJF//Ln
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso86593a12.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:23:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754232; cv=none;
        d=google.com; s=arc-20260327;
        b=exDN5kw21WKIWsUeJY/CxCD/UexI18uSSbGX0bgBWSsU/ilFexXXuEewl18fxHe0C2
         qF91ssgAdNznTMdHA5CDf5Sz5zAyFc7eI2BB/Wh3ZVUVQJmDC3gwSmjCbjhy+CgiWYDc
         io0npXFEKBuEkT2Hj2eLYSrO1lfTBN18RHmUlfu6UpbLYtNEbbqXvfyWmzR24/Wt56bU
         MbnZIX5Q8DNFb6ih130B3uLtSU7cSLFjYzPNkUUAtbuDX6CXFXH0olIlY9DTGO+Mfoxv
         fyR9TFRR3w73R2uXR8FvMd3SqQ/De+l566OJ/FTJX9wkUnNU6jVfhgR0FNaCLadYElsO
         n3+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=zHrzroLt1BjprS5ipX6u86fIHeOvmDBNDbjmhmHM7+0=;
        fh=tgmJ9LipKRNgeuscC3hOobRcXyzXmhN4pizCYqkpWtc=;
        b=PhP7IALGBp0MHte7Lq73vEL9T56lYrNMcmXtoRYenrWojcBiqfLj+Q0Tf+a7KHS1te
         qzj7LpJcRKofF60XFZRmKOysy89eZkLV1yboiI7LWHLc3rAz06S8Fy8qBKX+/h9Ma3Lp
         U4UL+W5N8v6BHCAsSOfkLj9nuDJQXqQk3iZbnqDJB6EqnFYf4g6UHdmhBRHLes4H3P0S
         XlOH3ycHvHJFDBQL+96B1QGQ+GCKvkz8hTzqnvokPqDEZS4KvI5oFpB6YTzh0pzWk/Nj
         xTh+QLRh/FO59S6p4d51vF7vVGQsIr4qVQ9SnBGzyJqJ2ce+iSEBEcRR4978d2RFAydv
         mcRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754232; x=1797359032; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zHrzroLt1BjprS5ipX6u86fIHeOvmDBNDbjmhmHM7+0=;
        b=FMJF//LnW2FXxxLENUH2KEW+PwRD7TfQxFEixh3V8MkavIzltVfyXtGugsVuISYvD7
         y9H/ykzgv6GL4sK4NdG8wophLjPHo6NFh0WAd5+GQH0SFWMj9+z9fYutOD4qoogQH7Lo
         BkdK3jwov8Nor/vtgN3+6HC+zjqRbyEtSMtMA2QtNpPY2f3WbZZiMrHWoy80rEssCFwC
         l5SNo6b09CSMFCglJfGvavFWx7de064lqJUH56PA3xbKGSOrBIA4uUiK2YHq/vfM6apD
         Ws6rC+iZICyQSPWHCgDemz7ZC40kaqGbJf5zOZVlz2FtCTjgiZBh6ZHN0f5u6amDJkQW
         MKyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754232; x=1797359032;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zHrzroLt1BjprS5ipX6u86fIHeOvmDBNDbjmhmHM7+0=;
        b=J4R5qdcM/9RcwKMfHn5RliCA+HgAaOQanU4qtOfzvqg1KZyj/ylWpg4J+yT8JFAYvE
         yl9LEeooaWC0fcF+0KTNGJMutgfX9CbiwTGHQvZTi+OxbTE+BeohN8KSAf1WxNvzju/i
         7UIPN400qgDPj/A2wdyGkdYsSiBTdjFs0veQmcJpaOnmfI7MaxT3NEtyUB7D3nAzm1ue
         NCyFq5F2IY6zQ0Q06yZDvoH5tegJy3rnjAoqiZtYutn7MbxcLgqyalkCUP7b/hmAZT+3
         yFg6lsB5AaDRjhOIhmz2UEdg3oF+AHRrdPl317b7ff3H1/E7V0Cds7qDM5+iM0t8MIvG
         WPHA==
X-Forwarded-Encrypted: i=1; AL+hErG5pudF2oSsnYJe1T+TgvtNvq6KZmLuV/dsU/ozM/VFJGLzjMHRjtFaH+wgWzA7kDCAgjeDeXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXPS2cW4ql2M/DlDWeO3Moyt0sClf487/etNZEyuSCWFZtqZBE
	yDzZWH+V4pPMOES7TFibaCS9t3fxK6M1L5G1ciVG2cKD6PtMXYFZnifB7H8+eYBFO2rYPVa3xpl
	gF+KnKxpoRrxlhAXPxM+uBO8flN39qeAuBHQg0ORB2Q==
X-Gm-Gg: AZFdTZef7S+W99cGbD+t/Zghg/Et0WFVosQebFWS9VQCaPtny2YuLwZnU/i2DvUhqBb
	a65BCgY51UTJviBPv/v6Lxu7Zhv5f8+GJEfDC2xeREGeAp6QSUhC7FNQYPj2FIpPKqGn5+QLqNF
	6pEcKhg2q3C4GASSBv/Y5oG3bnfi6ArzQqdf1Gah4hqxXDB8lkdWnjqhW9G5MEcUcYx7g6PF+YG
	m/g19oMV9hmoaCxMbuWeAO2iuj7NjoAdo5k7dN5ll1YQIrsyY8o9jBN2THr8I4UT8lClJ2Ztl6E
	REI/a4K2095Q0XLjWC253vkmLLcIDN3HRZw+j/Uq4NcuIpbSCsxw+8fC+PS/EcKQPL++yJ/VPIH
	zKQDNbNDxQ0HRcFoYRAL+nxCqNP7JCz82AuX8Z5wdJ60zZ3n5FoYOQZ9XN/AQetmgLAYreFT+ND
	5T/0NgKb6ALdg8Gn5H0tyUcyWJFbh/YP4wP+ZNqvsZfxuC9/an
X-Received: by 2002:a05:6402:548b:b0:6bc:186f:6486 with SMTP id
 4fb4d7f45d1cf-6bcc163ad87mr7736578a12.30.1796754231959; Tue, 08 Dec 2026
 10:23:51 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:24:14 +0300
X-Gm-Features: Aa3M54rBIS0USpwQblpBWqRZaAPrf5ggkKfttL9ogtdYaxAOa2aBBOTIIKxhXoM
Message-ID: <CAMnMt5b-r6A7o=SLadiHDqacc-u0gVFchofrphMEY-HL14m7Cw@mail.gmail.com>
Subject: [PATCH 2/6] netxen_nic: allocate ring structures and buffer arrays on
 device NUMA node
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 8ab194bfa667c4fdc737f28292312d5b0e7e7ca1 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 19:07:31 +0300
Subject: [PATCH 2/6] netxen_nic: allocate ring structures and buffer arrays on
 device NUMA node

Allocate tx_ring, cmd_buf_arr, rds_rings, rx_buf_arr, and sds_rings
on the PCIe device's local NUMA node via dev_to_node(), kzalloc_node(),
kcalloc_node(), and vzalloc_node() so hot descriptor and skb tracking
arrays avoid remote NUMA memory traffic on multi-socket systems.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (10s runs + 40-packet ping):

  Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-5)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg/max  0.461/0.602/0.701 ms 0.452/0.531/0.720 ms
  ping mdev                      0.068 ms             0.040 ms
  iperf3 TX 4 streams -P 4 (10s) 905 Mbps (318 retr)  902 Mbps (485 retr)
  iperf3 RX 4 streams -R -P 4    649 Mbps (9 retr)    656 Mbps (12 retr)

Back-to-back 6s single-stream comparison in the same router window:
  Stock: TX1 619 Mbps, RX1 389 Mbps, ping avg 0.627 ms (mdev 0.135 ms)
  Patched: TX1 650 Mbps (+5.0%), ping avg 0.527 ms (-15.9%, mdev 0.041 ms)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c | 11 +++++++----
 drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c | 12 +++++++-----
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 8bc4e2b69569..006793d8d72b 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -184,8 +184,9 @@ int netxen_alloc_sw_resources(struct
netxen_adapter *adapter)

  struct netxen_cmd_buffer *cmd_buf_arr;
  struct net_device *netdev = adapter->netdev;
+ int node = dev_to_node(&adapter->pdev->dev);

- tx_ring = kzalloc_obj(struct nx_host_tx_ring);
+ tx_ring = kzalloc_node(sizeof(*tx_ring), GFP_KERNEL, node);
  if (tx_ring == NULL)
  return -ENOMEM;

@@ -194,7 +195,7 @@ int netxen_alloc_sw_resources(struct
netxen_adapter *adapter)
  tx_ring->num_desc = adapter->num_txd;
  tx_ring->txq = netdev_get_tx_queue(netdev, 0);

- cmd_buf_arr = vzalloc(TX_BUFF_RINGSIZE(tx_ring));
+ cmd_buf_arr = vzalloc_node(TX_BUFF_RINGSIZE(tx_ring), node);
  if (cmd_buf_arr == NULL)
  goto err_out;

@@ -202,7 +203,8 @@ int netxen_alloc_sw_resources(struct
netxen_adapter *adapter)

  recv_ctx = &adapter->recv_ctx;

- rds_ring = kzalloc_objs(struct nx_host_rds_ring, adapter->max_rds_rings);
+ rds_ring = kcalloc_node(adapter->max_rds_rings, sizeof(*rds_ring),
+ GFP_KERNEL, node);
  if (rds_ring == NULL)
  goto err_out;

@@ -253,7 +255,8 @@ int netxen_alloc_sw_resources(struct
netxen_adapter *adapter)
  break;

  }
- rds_ring->rx_buf_arr = vzalloc(RCV_BUFF_RINGSIZE(rds_ring));
+ rds_ring->rx_buf_arr = vzalloc_node(RCV_BUFF_RINGSIZE(rds_ring),
+    node);
  if (rds_ring->rx_buf_arr == NULL)
  /* free whatever was already allocated */
  goto err_out;
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index bea714563a07..62a265f577bb 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -145,11 +145,12 @@ static inline void netxen_nic_enable_int(struct
nx_host_sds_ring *sds_ring)
 }

 static int
-netxen_alloc_sds_rings(struct netxen_recv_context *recv_ctx, int count)
+netxen_alloc_sds_rings(struct netxen_recv_context *recv_ctx, int count,
+       int node)
 {
- int size = sizeof(struct nx_host_sds_ring) * count;
-
- recv_ctx->sds_rings = kzalloc(size, GFP_KERNEL);
+ recv_ctx->sds_rings = kcalloc_node(count,
+   sizeof(struct nx_host_sds_ring),
+   GFP_KERNEL, node);

  return recv_ctx->sds_rings == NULL;
 }
@@ -168,7 +169,8 @@ netxen_napi_add(struct netxen_adapter *adapter,
struct net_device *netdev)
  struct nx_host_sds_ring *sds_ring;
  struct netxen_recv_context *recv_ctx = &adapter->recv_ctx;

- if (netxen_alloc_sds_rings(recv_ctx, adapter->max_sds_rings))
+ if (netxen_alloc_sds_rings(recv_ctx, adapter->max_sds_rings,
+   dev_to_node(&adapter->pdev->dev)))
  return -ENOMEM;

  for (ring = 0; ring < adapter->max_sds_rings; ring++) {
-- 
2.55.0
