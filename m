Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546224;
	b=oAerkVCK2FekPpL/eZx/sqd4U3RWswf5vohHFi2CjVnMk2huselVD1YvFIOKs9TeAS+H
	 yiez5kzr+UfkzHssbRIY7MwtOuhxJ4RWHAPwtb59ltCv3XqLCNYqDW9xEeKGbxAkvb2SQ
	 BAagvPgf7RUPCnw+apS/pTwx56ArsaHyrPpwkTjNhqw+25DsNTBzZi/pFjA2/cPs7wrS3
	 1ZlPxN0hzEY67ZKVwfF2DUYDs2O5du2vRbjgTLJDI1GK3H6eAvXEByqVeRZgcPmXVJxys
	 YmjjnTv5iuAHQWlqrMh5E5Rk76p66YX1Qh1kf19EqnvvFVzMIbvN73JfI8a3SSaDs/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ituQ9jO/8YVSf+uGOWOiIxSVzGUxQ5UTvz3XVTjEYRg=;
	b=EekN1dTvJuJ2/6JH62sHz3Y7aujDZ3cXUWGOXp2JL7alVZ1qnP2cWHmlkqUSKKEDKCHC
	 ibYJM+qIkXImOhENw3GWmYB0Hk/h98MrZkh7do2db1CEp1T4ACq7A++5yk3bpPc1OJ1ft
	 vdlcyuhu9NZ3OW5xza4YTbzWudwmYChDLyVklPAhJFVhA+1SYzewxSLrCd9j7lT8TXiAH
	 NERDcl/XNQP6pwg+MJySkiOmwvmIJoj9K5Kx/Wnsgxy0gztTC0NkVLgIREEi4N3lSlpsb
	 ADo1NDMcP4sAxq2fngHSGMbtoE8/QBKECqgEw/TKxooOELvH5Rx7L/Q4cyDhA8AOyMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WyxUDIQw;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64132606A685
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64132606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WyxUDIQw
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1110706a91.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797546224; x=1798151024; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ituQ9jO/8YVSf+uGOWOiIxSVzGUxQ5UTvz3XVTjEYRg=;
        b=WyxUDIQwVLxAGbPu5gJVTfuqmhA+jgABPzm6wLsmKPydl/3eAYi7R5X5u1nQciO9qS
         IFPimpaZ2HConiDhbWiGb7bYXUNOknkGPHunsp6ZfUyo/hzMMhKHwOCn+fgJuZzPAzIP
         CqG5R/n7CT12h3dvm2mzlO7USdbuDLEo2mU3uIi5Ah/4447kEMqfnn9QsHCXQHE3sZbq
         lMM64YM+ZKwk9xNDFXQyn5N6UPSL/rXHmy+B29nKX3X8PDK2bRJ+n2oBoZk75kkCNVoE
         Dlil+ZAXo7Owbhoj3tPa8TjC9Y4Mh3RD5iKhWKYuXp11yaW+RH147VVw641d8XgBTTdT
         IBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546224; x=1798151024;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ituQ9jO/8YVSf+uGOWOiIxSVzGUxQ5UTvz3XVTjEYRg=;
        b=VxPp7gDtIE2CV6LQXUDqkMPe6F5lc81ANeU1wBjeMlzWsfeA8mi1ydAVCAoBbe75Na
         AtvotNjF8kbf61qElEP/4BPWIyvnt7hQECZLoycG42yz4Gy7fi6bRpttVCzS1KcGwqcq
         rrmL/rkhsj3GGeb2j9lyGOt0k9JtN1KeDklrh2qveKp9TezEnjMD8A5Zc4E+ALtG0ryY
         4bjaU1uhuCIvjiame8INz4Rbwx5k66IJ+ZfSqmEyRGZ15hVWVej+WbxFQV5VUohXYd2S
         aPgE3DJ85PvRPnBcwdj/cyaWIeUzWb8FKWbGQXZ0D88t/tc1tqQ1hsmIJFDKLHEBeVmG
         DqnA==
X-Gm-Message-State: AB4q+uF6DoqD0MGL5D9ICu3RIfRG6ADcxsOZMjRpxIaMqm20o/OWXyUV
	a2umB+A6Bpv6VotmxM3JDvJkqgnFBOjaJQfAl7OGqPs4+xwQiPQwYuTpy8ShCYoIxesTsFvwhex
	Stb55PEIa0CJLALecVWs8Id41j3Y4XX6o7/ETkYn4fb17aI1/SjlbmrNXW1bISlZFMHIKwl0zY8
	YmU76d14HhAQbuSamDRshTD6Tt5nl5Tf6AoUhS+DZeauS/t9NgMB3cAALkNBdHOf0=
X-Received: from pjbiu18.prod.google.com ([2002:a17:90b:4512:b0:3b8:cf9:88fd])
 (user=hramamurthy job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:f945:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b98f6ad5bemr79122a91.36.1797546223445;
 Thu, 17 Dec 2026 14:23:43 -0800 (PST)
Date: Thu, 17 Dec 2026 22:23:33 +0000
In-Reply-To: <20261217222336.3587200-1-hramamurthy@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217222336.3587200-1-hramamurthy@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217222336.3587200-4-hramamurthy@google.com>
Subject: [PATCH net-next 3/6] gve: allocate mailbox receive buffers and post them
From: Harshitha Ramamurthy <hramamurthy@google.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ziweixiao@google.com, willemb@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, maolson@google.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Allocate and post receive buffers of size 4k to the mailbox
RX queue.

Allocate the receive buffers from a DMA pool which lives as long as
the mailbox. The buffers are allocated once in gve_mbx_init() and
re-posted to the ring by gve_mbx_start(). The TX buffers added later
use the same pool.

Reviewed-by: Willem de Bruijn <willemb@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
---
 drivers/net/ethernet/google/gve/gve_mailbox.c | 105 +++++++++++++++++-
 drivers/net/ethernet/google/gve/gve_mailbox.h |   9 ++
 2 files changed, 113 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
index 1f153f732f32..bb95e11810eb 100644
--- a/drivers/net/ethernet/google/gve/gve_mailbox.c
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.c
@@ -9,6 +9,14 @@
 #include "gve.h"
 #include "gve_mailbox.h"
 
+static struct gve_mbx_desc *gve_mbx_get_desc(struct gve_mbx_queue *mbx_q,
+					     u16 idx)
+{
+	struct gve_mbx_desc *desc_ring = mbx_q->desc_ring.va;
+
+	return &desc_ring[idx];
+}
+
 static void gve_mbx_enable_queue(struct gve_mbx_queue *mbx_q, u32 tail)
 {
 	iowrite32(tail, &mbx_q->reg->queue_tail);
@@ -23,6 +31,79 @@ static void gve_mbx_enable_queue(struct gve_mbx_queue *mbx_q, u32 tail)
 		  &mbx_q->reg->queue_len);
 }
 
+static void gve_mbx_prep_rx_desc(struct gve_mailbox *mailbox, u16 idx)
+{
+	struct gve_mbx_desc *desc = gve_mbx_get_desc(&mailbox->mbx_rx, idx);
+	dma_addr_t pa = mailbox->rx_bufs[idx].pa;
+
+	memset(desc, 0, sizeof(*desc));
+	desc->flags = cpu_to_le16(GVE_MBX_FLAG_BUF | GVE_MBX_FLAG_RD);
+	desc->buf_len = cpu_to_le16(GVE_MBX_BUF_SIZE);
+	desc->addr_high = cpu_to_le32(upper_32_bits(pa));
+	desc->addr_low = cpu_to_le32(lower_32_bits(pa));
+}
+
+static void gve_mbx_post_rx_bufs(struct gve_mailbox *mailbox)
+{
+	struct gve_mbx_queue *mbx_rx = &mailbox->mbx_rx;
+	u16 ntc = mbx_rx->next_to_clean;
+	u16 ntp = mbx_rx->next_to_post;
+	u16 last;
+
+	if (ntc == 0)
+		last = mbx_rx->ring_size - 1;
+	else
+		last = ntc - 1;
+
+	while (ntp != last) {
+		gve_mbx_prep_rx_desc(mailbox, ntp);
+		if (++ntp == mbx_rx->ring_size)
+			ntp = 0;
+	}
+	mbx_rx->next_to_post = ntp;
+
+	dma_wmb();
+	iowrite32(ntp, &mbx_rx->reg->queue_tail);
+}
+
+static void gve_mbx_free_bufs(struct gve_mailbox *mailbox,
+			      struct gve_dma_mem *bufs, u16 count)
+{
+	int i;
+
+	if (!bufs)
+		return;
+
+	for (i = 0; i < count; i++)
+		if (bufs[i].va)
+			dma_pool_free(mailbox->buf_pool, bufs[i].va,
+				      bufs[i].pa);
+	kfree(bufs);
+}
+
+static struct gve_dma_mem *gve_mbx_alloc_bufs(struct gve_mailbox *mailbox,
+					      u16 count)
+{
+	struct gve_dma_mem *bufs;
+	int i;
+
+	bufs = kcalloc(count, sizeof(*bufs), GFP_KERNEL);
+	if (!bufs)
+		return NULL;
+
+	for (i = 0; i < count; i++) {
+		bufs[i].va = dma_pool_zalloc(mailbox->buf_pool, GFP_KERNEL,
+					     &bufs[i].pa);
+		if (!bufs[i].va) {
+			gve_mbx_free_bufs(mailbox, bufs, count);
+			return NULL;
+		}
+		bufs[i].size = GVE_MBX_BUF_SIZE;
+	}
+
+	return bufs;
+}
+
 static int gve_mbx_alloc_desc_ring(struct gve_mailbox *mailbox,
 				   struct gve_mbx_queue *mbx_q,
 				   u32 reg_offset)
@@ -57,6 +138,8 @@ static void gve_mbx_free_desc_ring(struct gve_mailbox *mailbox,
 
 static void gve_mbx_free_rings(struct gve_mailbox *mailbox)
 {
+	gve_mbx_free_bufs(mailbox, mailbox->rx_bufs, mailbox->mbx_rx.ring_size);
+	mailbox->rx_bufs = NULL;
 	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_rx);
 	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_tx);
 }
@@ -83,8 +166,17 @@ static int gve_mbx_alloc_rings(struct gve_mailbox *mailbox)
 	if (err)
 		goto free_mbx_tx_desc_ring;
 
+	mailbox->rx_bufs = gve_mbx_alloc_bufs(mailbox,
+					      mailbox->mbx_rx.ring_size);
+	if (!mailbox->rx_bufs) {
+		err = -ENOMEM;
+		goto free_mbx_rx_desc_ring;
+	}
+
 	return 0;
 
+free_mbx_rx_desc_ring:
+	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_rx);
 free_mbx_tx_desc_ring:
 	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_tx);
 	return err;
@@ -142,8 +234,10 @@ int gve_mbx_start(struct gve_mailbox *mailbox)
 {
 	gve_mbx_reset_queue(&mailbox->mbx_tx);
 	gve_mbx_reset_queue(&mailbox->mbx_rx);
+	gve_mbx_post_rx_bufs(mailbox);
 
 	gve_mbx_enable_queue(&mailbox->mbx_tx, 0);
+	gve_mbx_enable_queue(&mailbox->mbx_rx, mailbox->mbx_rx.ring_size - 1);
 	return 0;
 }
 
@@ -166,10 +260,16 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
 	mailbox->pdev = pdev;
 	mailbox->reg_bar0 = reg_bar0;
 
+	mailbox->buf_pool = dma_pool_create("gve_mbx", &pdev->dev,
+					    GVE_MBX_BUF_SIZE, GVE_MBX_BUF_SIZE,
+					    0);
+	if (!mailbox->buf_pool)
+		return -ENOMEM;
+
 	err = gve_mbx_alloc_rings(mailbox);
 	if (err) {
 		dev_err(&pdev->dev, "Failed to alloc mailbox queues\n");
-		return err;
+		goto destroy_buf_pool;
 	}
 
 	/* The device must be reset before the mailbox is started */
@@ -185,6 +285,8 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
 
 free_rings:
 	gve_mbx_free_rings(mailbox);
+destroy_buf_pool:
+	dma_pool_destroy(mailbox->buf_pool);
 	return err;
 }
 
@@ -201,4 +303,5 @@ void gve_mbx_teardown(struct gve_mailbox *mailbox)
 		return;
 
 	gve_mbx_free_rings(mailbox);
+	dma_pool_destroy(mailbox->buf_pool);
 }
diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.h b/drivers/net/ethernet/google/gve/gve_mailbox.h
index 2b795b2e7e50..e8530a184242 100644
--- a/drivers/net/ethernet/google/gve/gve_mailbox.h
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.h
@@ -25,6 +25,13 @@
 
 /* No. of descriptors in the MBX queue, max the HW supports is 1023 */
 #define GVE_MBX_RING_SIZE		64
+#define GVE_MBX_BUF_SIZE		4096
+
+#define GVE_MBX_FLAG_RD_S		10
+#define GVE_MBX_FLAG_BUF_S		12
+
+#define GVE_MBX_FLAG_RD			BIT(GVE_MBX_FLAG_RD_S)
+#define GVE_MBX_FLAG_BUF		BIT(GVE_MBX_FLAG_BUF_S)
 
 struct gve_mailbox;
 
@@ -79,6 +86,8 @@ struct gve_mailbox {
 	void __iomem *reg_bar0;
 	struct gve_mbx_queue mbx_rx;
 	struct gve_mbx_queue mbx_tx;
+	struct dma_pool *buf_pool;
+	struct gve_dma_mem *rx_bufs;
 };
 
 static_assert(sizeof(struct gve_mbx_desc) == 32);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

