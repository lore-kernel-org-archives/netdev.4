Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673212;
	b=TKJG+HS+b4IelgmHo+/iJbYVrfZ1dy8CbVhip8hsVhznwIgVFfkX6KGwcYrDS555Uajc
	 Ez2Z54mmWDMPzMkYuw6nLqmfZidcyuM13EqmgGs2jOkVbTib9F/9CV5mGSKdp6p3+Xc6o
	 ZYraZjcAodStAzHi1p9sZJHFO8uOl5t/9xnhiQxU/NhNvOciduysD0K6M4dMTY5TgU4en
	 aZ8FXhtmctGwbvBBOoAqqs29Vz12wGXfObmSXBadhPS7n1DeFeBzerWhjcHX4A7GNBNjk
	 hMWhB/yPZ9/AsM+hN2XBcbhO5e3SDvnr7ysT7YmmxSM1CSI3Zfm9rDCYHYgN9IguWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673212;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=S1+qifz8yAyGIrKOg65KuHomp/T06q4BbptDcSkvWmI=;
	b=e8HurIRuajfzg+xpJ7Va5b0lC8CLt45i4kR9A1h6/j/fXLuO2xwHPaGB4NnX32Tweb6A
	 vNXalIXc2CN2Ke/qyRPptNteEtKcgykcA7jrXahygBsdSmTs1pqsdYXV72EJVGk+ej+E7
	 SML1YEwfOOxc0u86o6h/qR6Kl6Mi2dKc7pe9DgX+SGA0lG4gIuPBELXb084xWJVVnvFAQ
	 Fd5p79vZ6fDXz1eHJZWRc2+n9GhJvjHluCDRSsruOgdSplpwxYybt0twDE3atKWrVe6N7
	 5ZCf0dYRHtTIpFtKaxZJ00fkt1H+pRw6fIB5+pqbyX0e9KinOGA4hBiwHd5fvFoUSjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTuH1xaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C36B606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTuH1xaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DABF1F000DA;
	Wed, 30 Dec 2026 23:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673211;
	bh=S1+qifz8yAyGIrKOg65KuHomp/T06q4BbptDcSkvWmI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZTuH1xaRGGi6pH0saMVnQdNlr3+LdMNBt84fU+PXagZRaDTT8knWMu7XQiqMlAe2D
	 ruBzH8eKjfKYARaFIv3diQjY4EtLe2dAdk0NJhFlA5H7c8DX8dw9XIrDoXPRxyJGrH
	 FQrjrKnEbBGA3WInc517iIi2kzN+ozMytOZL4YGvw5v6d2AyGmta9CrJeqJr85PC+H
	 cZEz79UykKIVwhwlXyoISd1LdRXHAk+UckwjS/tSpfc0pfdpRZMR6XnRnmYBtpSK7r
	 +OaBMZbiAnUX1xjvIWPqjccLMYJU5952vQUmv/eSsX/ndtZl4MMe0sUeEBpgiqTSiV
	 E7xfnxlFGVrxw==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 00:26:17 +0100
Subject: [PATCH net-next v13 14/14] net: ethernet: cortina: Scale Gemini RX
 queues to system memory
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-gemini-ethernet-fixes-3-v13-14-b94cbc2739db@kernel.org>
References: <20261231-gemini-ethernet-fixes-3-v13-0-b94cbc2739db@kernel.org>
In-Reply-To: <20261231-gemini-ethernet-fixes-3-v13-0-b94cbc2739db@kernel.org>
To: Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Myeonghun Pak <mhun512@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

The default RX queues contain 512 descriptors per port. The shared
software free queue is sized at twice their combined capacity, requiring
4 MiB of page fragments even on Gemini systems with only 32 or 64 MiB of
RAM.

Choose smaller default RX queues on memory-constrained systems. Use 256
descriptors per port and a 2 MiB free queue with at most 64 MiB of RAM,
and 128 descriptors per port with a 1 MiB free queue with at most 32 MiB.
Keep the existing defaults on systems with more memory.

This preserves the existing relationship between RX descriptor capacity
and the free queue. Users can still override the defaults with ethtool.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 3739636d5919..804938db312b 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -16,6 +16,7 @@
 #include <linux/kernel.h>
 #include <linux/bitmap.h>
 #include <linux/init.h>
+#include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/net.h>
 #include <linux/platform_device.h>
@@ -39,6 +40,7 @@
 #include <linux/skbuff.h>
 #include <linux/phy.h>
 #include <linux/crc32.h>
+#include <linux/sizes.h>
 #include <linux/ethtool.h>
 #include <linux/tcp.h>
 #include <linux/u64_stats_sync.h>
@@ -518,6 +520,17 @@ static int gmac_pick_rx_max_len(unsigned int max_l3_len)
 	return -1;
 }
 
+static unsigned int gmac_pick_rxq_order(void)
+{
+	if (totalram_pages() <= (SZ_32M >> PAGE_SHIFT))
+		return DEFAULT_GMAC_RXQ_ORDER - 2;
+
+	if (totalram_pages() <= (SZ_64M >> PAGE_SHIFT))
+		return DEFAULT_GMAC_RXQ_ORDER - 1;
+
+	return DEFAULT_GMAC_RXQ_ORDER;
+}
+
 static int gmac_init(struct net_device *netdev)
 {
 	struct gemini_ethernet_port *port = netdev_priv(netdev);
@@ -3007,7 +3020,7 @@ static int gemini_ethernet_port_probe(struct platform_device *pdev)
 	port->geth = geth;
 	port->dev = dev;
 	port->msg_enable = netif_msg_init(debug, DEFAULT_MSG_ENABLE);
-	port->rxq_order = DEFAULT_GMAC_RXQ_ORDER;
+	port->rxq_order = gmac_pick_rxq_order();
 
 	/* DMA memory */
 	port->dma_base = devm_platform_get_and_ioremap_resource(pdev, 0, NULL);

-- 
2.98.0

