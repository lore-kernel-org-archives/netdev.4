Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500404;
	b=GkWBH5xPbTY4JBxgR4TFBQTgQeWZg7yyelPB9YjD1Z3LbL5fphc0bxfQmbIcTc9XP4yO
	 Vb2+qEiL1ze4iN7iwjB1HvSCdHlzR5KyZexzgv2Ut4UeDIMoyDA5A2G2K2M7HsMsLD1aW
	 CzXFai8sGwic2n0pDFD/RCBP01Zs5aCV4ZV+Nii4F99teekSxl5qvWeHt0bMM7DGPKV9y
	 RmIVcb63vF0VY4lCwAmgsfyt8biJZIADeMqN8CFUky+69fgZF1lOAc7Tf1Hm+vm5zD3fx
	 hQqr3WUo+Lym/DvAbmegL3mJjHE273nB3YdosOfsV4UEVU4bVjtMbx0S7xPo5yI5kVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500404;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=HBOX63MZZ3dLBAfMYKAtfi/IYxdUnLm+6ooyoesMdw0=;
	b=gcf/QwsyGvnPSC7NfsyEm5DSYqh5pAqBGTL52RuKqYrrhSNBA9U1Wcd2YoM4cjh3vey3
	 0xH2c/3OfYfw5r18+lBKRD7/kLtWFeeS0riBbflexkuD7v8e2cczY/GcDsRhxvDCypNIy
	 +Ix1lUzNcDExZ1ffrKUnMAGfSI/CrHKpR3SsYAxiUHYp37yVYhH6UCIurvmbX5yjQy2Nz
	 NEgKtMdHszmtIyKVdm1rO+ObmdaHnQZBlf3UeVd2YrDfJMvzX37LyiE2LzXZ4IXZ7q417
	 YevJwkisZcNecLE4ZXO7fWFptR2xZDpgTVOF46XHzQHfU4OGAAm0mjUxen04rM+ej4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWV4hr5P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F0F606A680
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWV4hr5P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3191F01564;
	Thu, 17 Dec 2026 09:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500404;
	bh=HBOX63MZZ3dLBAfMYKAtfi/IYxdUnLm+6ooyoesMdw0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GWV4hr5P3zGifeT9ywvx1U1CK2qWwzf0yAhHloABYpqV5N6YCXsh1DWG42Ig6kYW6
	 NXh0pJiPbOiVOsdRWN6JvgaletMtVdTT0RdOfOgGL4/Co98/bFgs4E9ZDlGy9l7Mjm
	 t3R+BgVKf63Nt8cyytYSfKJkGFTCysNJdbnwnwUuG6Buw1DINnhqTUjU4ItuQSFgxT
	 3BINb3X4Bqp2nDov+kYdvTlFYoyr9/NL8ptlEia7W8GQ8gsiX5VVf6ZUgb2SxWCsnu
	 7srDwDppCcc3OeOtI0OYTUQzpZMbkJN15o/FV+nMLbpSljbiY/G6jwUQFAdlzLbEb3
	 VWMXsleaAo8bQ==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 10:39:30 +0100
Subject: [PATCH net-next v12 14/14] net: ethernet: cortina: Scale Gemini RX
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
Message-Id: <20261217-gemini-ethernet-fixes-3-v12-14-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481@kernel.org>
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
index 308b873009fa..ea5bc136523a 100644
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
@@ -513,6 +515,17 @@ static int gmac_pick_rx_max_len(unsigned int max_l3_len)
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
@@ -2991,7 +3004,7 @@ static int gemini_ethernet_port_probe(struct platform_device *pdev)
 	port->geth = geth;
 	port->dev = dev;
 	port->msg_enable = netif_msg_init(debug, DEFAULT_MSG_ENABLE);
-	port->rxq_order = DEFAULT_GMAC_RXQ_ORDER;
+	port->rxq_order = gmac_pick_rxq_order();
 
 	/* DMA memory */
 	port->dma_base = devm_platform_get_and_ioremap_resource(pdev, 0, NULL);

-- 
2.56.1

