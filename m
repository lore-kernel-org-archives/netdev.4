Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122109;
	b=0AiK1jXiaY2EXSZdS0Q9Lb2OQvSlvXVgv7z7cheXCC3qQQ0ShXxq6CCJ+uoUICTW+aK0
	 ZQSI5lYKD//b/vMOd4nUtpItzinqE5wvGzZwYdEcMhEj/abVa3el2ENi9Q7D5OV/6DyX3
	 NNr74ayx1FdN9XfKb0+mOs2L4YRlIRSRNIUCnwXeOQdFtBPsB0V3ASpOvegfYuAkt1ZUU
	 oN4ToVrEjt8Wf4+sl4x+QdE5Bn6Q/luqbP2SST26lLTLU1C/01Q3E5sQCzry9ei9JvTiv
	 oaniblJNRw5jo10FJ7O7kZwGf9a+kgC7tyezNqhoBRnn0v8+/X5SlawysJDEM3q4RaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122109;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=IrGhOjwF2FZ2B5LOmxamWb9Vn9y399glYUAo3zV3PN4=;
	b=PgP4wWjtjTjb07toBycTvj028ytwtdQyCMw0uJfGE2Ef6HyDZ/mAw96pSnXtwYkJv2jH
	 1AGQZMtQbDXMyQiOJc/qV3pBU8KTJsdWSgXC4J4PHtfA00nOGEv0dysQFGtWDLF0yRJbB
	 GNuRjU+myz79QkVjKoXVThshKRArHyihCiiaBfdAxxO7J7+Na3nC7UX5/fekhurZEQJst
	 HR+aTp6MFrXWTMZDTQnSClFxdt23aPCCR2Dr+z6RE7npYOfCBmMA0PEQwDVimjFpE3Sx1
	 eLk+6Lj8zyZXkPQvHxTcGi0E5X77mSIIrvyejXD5cfEjhPfaO4VaWg70t2fqQ9sWDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQ2QWmxl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85095606A325
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQ2QWmxl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56BE1F00936;
	Sun, 13 Dec 2026 00:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122109;
	bh=IrGhOjwF2FZ2B5LOmxamWb9Vn9y399glYUAo3zV3PN4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TQ2QWmxlnl+BMNK4tTReq5DzKeRMwPIyL0jaF8imqayy5b7yEKJiCeXhRNlft4rRc
	 8Bwc4MhcW0XqoGjXfl/4RqSjzZk6ANzWPGkSw/+0xPyXzqETzAfbaa0G4pBKwpT2iA
	 PrCchIwpW6fQztMhJzKjZr+KB1+lBkYl9xrgg6wcKnPK4kJsFBudtJOy5QYcT0k6Pr
	 6YU9wzkK1PFbD9XUnTLNA5q6tnvZwso4fjP6scPCA7Qix7+TrxDNbqxypzre7hOmFM
	 650dEuqIwkg2IAZBYtMsfClxHdjeMN9cLCfmICpCPIPzALkU8AR4H2E5qDNJfjW9i3
	 CgsqsW+SpLFVQ==
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 01:34:33 +0100
Subject: [PATCH net-next v11 14/14] net: ethernet: cortina: Scale Gemini RX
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
Message-Id: <20261213-gemini-ethernet-fixes-3-v11-14-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695@kernel.org>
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
index 12fa3e730189..59ca3abc2358 100644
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
@@ -38,6 +39,7 @@
 #include <linux/skbuff.h>
 #include <linux/phy.h>
 #include <linux/crc32.h>
+#include <linux/sizes.h>
 #include <linux/ethtool.h>
 #include <linux/tcp.h>
 #include <linux/u64_stats_sync.h>
@@ -510,6 +512,17 @@ static int gmac_pick_rx_max_len(unsigned int max_l3_len)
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
@@ -2934,7 +2947,7 @@ static int gemini_ethernet_port_probe(struct platform_device *pdev)
 	port->geth = geth;
 	port->dev = dev;
 	port->msg_enable = netif_msg_init(debug, DEFAULT_MSG_ENABLE);
-	port->rxq_order = DEFAULT_GMAC_RXQ_ORDER;
+	port->rxq_order = gmac_pick_rxq_order();
 
 	/* DMA memory */
 	port->dma_base = devm_platform_get_and_ioremap_resource(pdev, 0, NULL);

-- 
2.56.1

