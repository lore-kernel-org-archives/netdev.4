Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622951;
	b=vp5cdD1L8JGt81Q/rqPXFrc8qAl6WUjTl/DuTJ5iEuXGe2Mi+WExzS6eV44heyR0Gejy
	 wHJftXJah0XQ2hyfHxCTbtKKtpRuSGGvvxdvdrcG8x8c3Gks03MtM95UhzX3G5DWIonf8
	 BPe8hzOg8OsnWoUpxck4iicHhBFb1wupDtcoIGgA5MOWFwTSW+1FPXJu4ItQ3BDAyyfv9
	 uehsiF+Chm0jlszAuy/2jmgi/7Len8pp5L9TciAs/ebMAzgiP1e88w/UndwlrYToy72Gv
	 y0seYjO9hu91wIbaVYySH8RMHSrXnTVwX83wWX/7lQCVVUUhlgJcxnxqeC3djrwoLNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=max/IjgjrvJCGv7salNJ8D3NpPjwxODRf3u3vW74g0s=;
	b=ualJS2zgjnmuEAZIwmybg1nj5Bug82N9cvq7j7vq5M4yROOxzKBhKdfMo7eh/N3hxHXk
	 qOUS7vemCkcqdhHvC389nkzqlIvcJBm798cr+BQGic5oPfxqsEkYPI6fYaIdQjWwj5if8
	 JYMeyqigJVetGZNLxoc9ypkeGIfzj9KX1JVeL2seE05gHOviL+DpYlJoAD152/4LZvmA9
	 PUifblDzCPwpZwCYkufbeHBVNInG20pWNVJLsaXbYI2k2GmqZtsvnVkqaVQGQq/ZohJqe
	 QE2imZzXPvSjvh7Dk3Ci0oKH0+Y7YrhAaEo0hL4kg7buZ+tyBV8QnHz/CYorwfEJRBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SztYjLMD;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D336606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D336606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SztYjLMD
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso1642653b3a.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622950; x=1799227750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=max/IjgjrvJCGv7salNJ8D3NpPjwxODRf3u3vW74g0s=;
        b=SztYjLMDUCYT8U7kFoeeuPlKC9dEnsrZvKWKMTBEsIm9PPD4UmpmbxZ3ZV2VFDlCt8
         DnT/HWiAHP0bJQWr+10nEQTeav+xwkbChq6qEck88oWTwGSJ+kKP8Bfqs5IisBHHa/sD
         BHqkuqgj05O4mbUNVp5YRK5tXHhztjA0sv6VlVOUXgoj9mizKDtCseX98qfb5OBhw3dd
         auyGEMvgH5pOlFrswFNyR3dPnAMtU6MFGqrS3aZtDl6LaLnZf2YSInaLc8sdbSVUzEZ+
         ZPQJtqT2XLwVXhhaw2kAVyK3AMT0MJBElfwPwvaIsDhVytkjanZ6BzLzHnaBu7HG5SdY
         K/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622950; x=1799227750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=max/IjgjrvJCGv7salNJ8D3NpPjwxODRf3u3vW74g0s=;
        b=Bsu7od/6wmQ1l9IWXC+WQPpVmInSExI85CGUldHJqEiE++1aPe8zZrAoZl8rS8jHVY
         qhvronq13T7VceuFVuqka+N7WGDNkodN2a/oITm+RVgipQUBsu9mjuwMryUdfknnn8uH
         osuUAr7iBVsCKhJX5pOmMuGgtJIs/Ms8d+PDupP9RS2/DMK61NxFj1Wic/2a/NBu/kNL
         60O3Umv1h3CS1wawHLcIdmaz3wHDJ2JEqO2/NIC0tdehUHGAxviyh8jN1fjnpVlLppc9
         zuwDXL3h/Q6+sz2Sn4F71O5f8Hx+nnGZU92WEz1oaLS4QAkFcgT8m/c38C3AvGuIDQe5
         UXew==
X-Gm-Message-State: AB4q+uF2tVRNy7a7QBCx6RMdWEna3OHN09xtOOPyopnqSg0SSCXhUeJe
	g+1nFZUu/qnyQdbe5s+49Cxs1wWQ3tXd6ACT4sJKdlLGqIlKtapPBE/B
X-Gm-Gg: AZFdTZe5lMcdU1/5/H7zq7rCYrmMUnxfZADEN62I/AYtJW2gF2/BAPU+VSYpBIfpSks
	RCvwnj7zBt0AboZdOexL6f70dhdTvRgQXdbJLkwnNEgDI8uNdx0xakrojRp5z3AjhXtaWeeQ6Dz
	cuoYEP06sFQhmt6ZEwJ8mYfjV5eoenYmxw8RqU09AwO1b2zlhYw+1KHOPslZr6fY2BB2dSRC9hP
	sajc0fLLbFewITQmgWUgjmLbocLnG3maCm4i8YR/7wntNqwy0+sVs2zNFThyxgqbpdXc/qINk7f
	vZ+AtKmJCKI7aRlweXUdwsLvXnk+LxIQ/zFTr54ix/oE7mQ8GD5zpJnN4zfiJ+exz6BqYxkrxj3
	2YfbqrWmGaxhgpMsdjvc1UT6Lew+jY5Mbc610nJbB8vW5ZCSv4fQvp9aDUXFOblJLCKrN4Jaz4I
	l21fLUHV8ebhlZcgem01zU3F5dmpMsKB6u+4s+A1a+kRiPz+x+LCNqIB7gY53j5zM7hQvPJCBjH
	0VtiWp/4iZsuu2wpdwhMBFlmBxn8aRo9JfWVqD8wtYRo1mY74aQLrE3a983Z+0jo29Os0+7nruw
	sJ2N9h4x5axT9y0QoJmhe+NdCInp/mkVFZ9qKgVcR9KSWa2WIDfK33hTIA==
X-Received: by 2002:a17:90b:4a89:b0:3b9:be45:8265 with SMTP id 98e67ed59e1d1-3bbbb4a3bdamr20619526a91.35.1798622950123;
        Wed, 30 Dec 2026 01:29:10 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm10163171a91.1.2026.12.30.01.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:09 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3 3/3] wan: wanxl: disable and free IRQ before unregistering netdevs
Date: Wed, 30 Dec 2026 17:28:52 +0800
Message-ID: <20261230092852.1505970-4-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230092852.1505970-1-0xbeac@gmail.com>
References: <20261230092852.1505970-1-0xbeac@gmail.com>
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

wanxl_pci_remove_one() unregisters and frees every port's net_device
before calling free_irq() and wanxl_reset(). Because the interrupt is
registered with IRQF_SHARED and the firmware enables PCI interrupts in
PLX_INTERRUPT_CS, wanxl_intr() can still run during teardown and
dereference freed card->ports[i].dev pointers.

Keeping free_irq() after unregister_hdlc_device() also leaves two races
even if free_netdev() is deferred: a cable interrupt toggling DCD after
unregister_hdlc_device() can still queue a linkwatch event on a
NETREG_UNREGISTERED device that runs after free_netdev(), and an RX
interrupt arriving after detach_hdlc_protocol() clears hdlc->proto causes
hdlc_type_trans() to dereference NULL in hard IRQ context. In addition,
free_irq() on a shared line expects the card's interrupt output to be
disabled first.

Mask the PLX9060 PCI interrupt enable bits in PLX_INTERRUPT_CS and call
free_irq() before unregister_hdlc_device() and free_netdev(). Because
wanxl_tx_intr() can no longer run after free_irq() and
unregister_hdlc_device() clears IFF_UP via detach_hdlc_protocol() before
unregister_netdevice() runs (skipping wanxl_close()), unmap and clear
port->tx_skbs[] entries before releasing each TX descriptor in
wanxl_tx_intr() (and clear them in wanxl_close()), then unmap and free
any remaining in-flight port->tx_skbs[] after wanxl_reset() stops the
card. After wanxl_reset(), ensure the PCI interrupt enable bits remain
cleared and acknowledge any pending doorbell bits in
PLX_DOORBELL_FROM_CARD.

Note that this closes the hard-IRQ hdlc_type_trans() NULL dereference
window; any ETH_P_HDLC frames already queued via netif_rx() before
free_irq() can still race with detach_hdlc_protocol() in softirq
hdlc_rcv(), because unregister_hdlc_device() in hdlc.c detaches the
protocol before unregister_netdevice() flushes per-CPU backlogs. That
core HDLC teardown ordering issue affects all HDLC drivers and is left
for a separate hdlc.c fix.

The original free_netdev()-before-free_irq() use-after-free was found by
static analysis and manual code inspection; the linkwatch, hard-IRQ RX
hdlc->proto, PLX_INTERRUPT_CS masking, and TX skb drain issues were
found by the Sashiko reviews of v1 and v2 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings). The cable
interrupt and linkwatch teardown paths were verified in an x86_64 KASAN
QEMU guest with mocked PLX and SRAM BARs (reproducing KASAN
slab-use-after-free unpatched and with v1, and passing 10/10 iterations
with 0 KASAN errors with v3); the RX hdlc->proto and TX skb drain paths
were verified by code inspection only. Not tested on physical wanXL
hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 68 +++++++++++++++++++++++++++++++++++------
 1 file changed, 58 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index 20c05a4..e998d14 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -36,6 +36,8 @@
 static const char *version = "wanXL serial card driver version: 0.48";
 
 #define PLX_CTL_RESET   0x40000000 /* adapter reset */
+#define PLX_INTCSR_PCI_EN	0x00000100 /* PCI interrupt enable */
+#define PLX_INTCSR_PDB_EN	0x00000200 /* PCI doorbell interrupt enable */
 
 #undef DEBUG_PKT
 
@@ -179,9 +181,12 @@ static inline void wanxl_tx_intr(struct port *port)
 			dev->stats.tx_packets++;
 			dev->stats.tx_bytes += skb->len;
 		}
-		desc->stat = PACKET_EMPTY; /* Free descriptor */
 		dma_unmap_single(&port->card->pdev->dev, desc->address,
 				 skb->len, DMA_TO_DEVICE);
+		port->tx_skbs[port->tx_in] = NULL;
+		/* Order clearing tx_skbs[] before exposing PACKET_EMPTY to wanxl_xmit(). */
+		smp_wmb();
+		desc->stat = PACKET_EMPTY; /* Free descriptor */
 		dev_consume_skb_irq(skb);
 		port->tx_in = (port->tx_in + 1) % TX_BUFFERS;
 	}
@@ -443,11 +448,16 @@ static int wanxl_close(struct net_device *dev)
 		desc_t *desc = &get_status(port)->tx_descs[i];
 
 		if (desc->stat != PACKET_EMPTY) {
+			struct sk_buff *skb = port->tx_skbs[i];
+
 			desc->stat = PACKET_EMPTY;
-			dma_unmap_single(&port->card->pdev->dev,
-					 desc->address, port->tx_skbs[i]->len,
-					 DMA_TO_DEVICE);
-			dev_kfree_skb(port->tx_skbs[i]);
+			if (skb) {
+				port->tx_skbs[i] = NULL;
+				dma_unmap_single(&port->card->pdev->dev,
+						 desc->address, skb->len,
+						 DMA_TO_DEVICE);
+				dev_kfree_skb(skb);
+			}
 		}
 	}
 	return 0;
@@ -479,6 +489,15 @@ static int wanxl_puts_command(struct card *card, u32 cmd)
 	return -1;
 }
 
+static void wanxl_disable_irqs(struct card *card)
+{
+	u32 intcsr = readl(card->plx + PLX_INTERRUPT_CS);
+
+	writel(intcsr & ~(PLX_INTCSR_PCI_EN | PLX_INTCSR_PDB_EN),
+	       card->plx + PLX_INTERRUPT_CS);
+	readl(card->plx + PLX_INTERRUPT_CS); /* wait for posted write */
+}
+
 static void wanxl_reset(struct card *card)
 {
 	u32 old_value = readl(card->plx + PLX_CONTROL) & ~PLX_CTL_RESET;
@@ -496,17 +515,46 @@ static void wanxl_pci_remove_one(struct pci_dev *pdev)
 	struct card *card = pci_get_drvdata(pdev);
 	int i;
 
+	if (card->plx)
+		wanxl_disable_irqs(card);
+
+	if (card->irq)
+		free_irq(card->irq, card);
+
 	for (i = 0; i < card->n_ports; i++) {
 		unregister_hdlc_device(card->ports[i].dev);
 		free_netdev(card->ports[i].dev);
 	}
 
-	/* unregister and free all host resources */
-	if (card->irq)
-		free_irq(card->irq, card);
-
-	if (card->plx)
+	/* reset card and free remaining host resources */
+	if (card->plx) {
 		wanxl_reset(card);
+		wanxl_disable_irqs(card);
+		writel(readl(card->plx + PLX_DOORBELL_FROM_CARD),
+		       card->plx + PLX_DOORBELL_FROM_CARD);
+		readl(card->plx + PLX_DOORBELL_FROM_CARD);
+	}
+
+	if (card->status) {
+		for (i = 0; i < card->n_ports; i++) {
+			struct port *port = &card->ports[i];
+			int j;
+
+			for (j = 0; j < TX_BUFFERS; j++) {
+				desc_t *desc = &get_status(port)->tx_descs[j];
+
+				if (port->tx_skbs[j]) {
+					desc->stat = PACKET_EMPTY;
+					dma_unmap_single(&pdev->dev,
+							 desc->address,
+							 port->tx_skbs[j]->len,
+							 DMA_TO_DEVICE);
+					dev_kfree_skb(port->tx_skbs[j]);
+					port->tx_skbs[j] = NULL;
+				}
+			}
+		}
+	}
 
 	for (i = 0; i < RX_QUEUE_LENGTH; i++)
 		if (card->rx_skbs[i]) {
-- 
2.53.0

