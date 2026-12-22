Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917906;
	b=VUv+g0NgvuuXhSv7CBsFXlWlD2c5V1OeQAfCu34tGSGS3UUBziZsaedFZ7vBNLvUATE4
	 eqPAP5PDrKfuMpsGwfV4ZShjQpetwOGGTb6acALpE0X1omF79W87eDCOrIav2oc9cyoH5
	 k9zekd46ro+4FaZum+QGnb5ZZPBZZKcVoVHCiePP0fzobPFIbbTdLv4YlQ2ZQ952pmeon
	 2UfYHkYe81z3rLP/5eo4NV//8SdPOjEuJSnd/q/gWk0Yi2b0tXH+EDVXhzSfJAjWHkvFB
	 X5mS9Z+taNf6UQL82d0xLIwXMYL46rX8XM/xhcruhOlvGkdDmZ9F60S23SX2LbAEucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917906;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=INoBPG0cPqBh2MWEJEeX1zzyj3QDBXqEFgMOXuvTb6A=;
	b=kQUKpC2iV5A+xaJ4o1nnvGszzWV4JTlZdC/R7hJjg0Kq7PLRpesxFQ5inMtjGlDLh9tu
	 5KUt18vYHNHF/PYtsQraH0z10iczxhbcY3HO2dhdoGQQW1TPImwgApXsD4g1IJibYWflI
	 MXAW5CmRa0lrKuZZhich35zfc8EiUhXR2qvw/AMm3JLyxZAfRCvTlxfUewhzDN7xxv5j3
	 4uGoIBQt1F9Fw3+UWKP2HZS5MG+gXcwnDd7kzxqR0PQhg6j+zTnOcO09QqrKEPVyaOaHg
	 tdvnDLzEiuYBivHxjLYDO5mJq/f0CCCenYsU5axeA/+9xcxmI5CUSmf72ecDl/8d2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jZG13Gku;
	arc=none smtp.remote-ip=95.215.58.89
Received: from mta1.migadu.com (out-89.mta1.migadu.com [95.215.58.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB73606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jZG13Gku
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8HzpeWB1zbrae4AQhcgmjjfX0zPNvkHKV5h0YiSY3NY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797917903; v=1; x=1798522703;
 b=jZG13GkuKKbqvN6nXrpzMhLZr6Gy8difQAbojxcSFGHApQda3GkSDMngi2DutmO9i0DJokqC
 alcfX6d/VKut8CL+Hp+dBsdVtMrfyxm6tvub53yEWmg0FVPhD5BdymSVzwJcW594Celws0XbaRH
 ldU7tUoj2YT3I899Y2j9gw2g=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 184e6b4054604f89;
	Tue, 22 Dec 2026 05:38:22 +0000
X-Mizu-Trace-ID: 184e6b4054604f89
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Ong Boon Leong <boon.leong.ong@intel.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: [PATCH net RESEND] net: stmmac: fix TX ring use-after-free during XDP reload
Date: Tue, 22 Dec 2026 13:38:01 +0800
Message-Id: <20261222053801.145181-1-wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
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

From: Wen Yang <wen.yang@linux.dev>

stmmac_xdp_release() frees the descriptor rings  whiile the netdev is
still up. It calls netif_tx_disable before stmmac_disable_all_queues,
hrtimer_cancel, and stmmac_free_irq, so a concurrent stmmac_tx_clean
or stmmac_tx_err can call netif_tx_wake_queue after the  queue was
stopped. stmmac_xmit() then writes the freed tx_q->dma_tx in
dwmac4_setr_addr()/dwxgmac2_set_addr().

Move netif_tx_disable() after NAPI, tx timers and IRQs are stopped,
and wait for in-flignt XDP redirects before freeing the rings.

Fixes: ac746c8520d9 ("net: stmmac: enhance XDP ZC driver level switching performance")
Signed-off-by: Wen Yang <wen.yang@linux.dev>
Cc: Kurt Kanzenbach <kurt@linutronix.de>
Cc: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 889e3975fe1c..e4d243ada248 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -7354,9 +7354,6 @@ void stmmac_xdp_release(struct net_device *dev)
 	struct stmmac_priv *priv = netdev_priv(dev);
 	u8 chan;
 
-	/* Ensure tx function is not running */
-	netif_tx_disable(dev);
-
 	/* Disable NAPI process */
 	stmmac_disable_all_queues(priv);
 
@@ -7366,6 +7363,12 @@ void stmmac_xdp_release(struct net_device *dev)
 	/* Free the IRQ lines */
 	stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);
 
+	/* Ensure tx function is not running */
+	netif_tx_disable(dev);
+
+	/* Wait for in-flight XDP redirects */
+	synchronize_net();
+
 	/* Stop TX/RX DMA channels */
 	stmmac_stop_all_dma(priv);
 
-- 
2.25.1

