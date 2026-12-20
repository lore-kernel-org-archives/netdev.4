Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795932;
	b=PWWIymor85i1lthxTGmWquMXQHeWKc8Ksc3QOePuYSCDEGdWl1mg9BrR1DfJyx0pJ/at
	 83upznTc8uQrv5N3eLe7ievB9MMYgIZ4lADymE/Ky+BJH8fWvegl1mQtb10wx9zWC3hF1
	 Vno7a6WRULfH9zu8AnyVcSoqL6nfKNgLIDsKr91YETrBgt6Co5RP+qw72ZgtM7SOGIhZC
	 p6530rGwqFPHdg3Um4hp4/AclDY5G6rrdhpw6ItmQUUcsaBnlQ+aB3swTvLfDLo641TIK
	 55o2UwxUYIf/H5sohRx8VfdyXKkZFILVDifPqS/oh2wxlNsuIC2JdDZibUw8AXfgxAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795932;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZH65hx2pibjWo/XzubAeWpa5AL4JGtgxDhWMOQxyOkI=;
	b=jh83YnZyJNKRBQnfgahUY1jepMeCQDLtQeish5IN2w+8hP1k9mPBOEcp27vklACSRQA5
	 7gdC/g2RByPyOFqhh6kDBkqqiZduTm9gWef92GMZNDCstrz7wVIKhv/vqKQTJmqDBQjAR
	 7czP+/4l0/mLPQtbegAeqKS1vQJvQQcRnkJI+d3NJHXiC6VyXrhHJHTIYW48AD5eELaqI
	 C+0FF6OlmhDZ/lhAOt+qxYQ+wjixqLPQmCG7JyPHgr6XJaRcUiQQm9nspDrI0mDCl6xCB
	 H5ZiaV6o9y2UxtD20HIFRHjsP5z6wzNLcdGVbsQB1uSo6USUyGQP3ycJieKxBlCEfiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GEFV4pta;
	arc=none smtp.remote-ip=95.215.58.234
Received: from mta1.migadu.com (out-234.mta1.migadu.com [95.215.58.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A6D606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A6D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GEFV4pta
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cgi0+lZbgudz7GIuYS9QnoxLyl76rJlPJz9i9Z1FNTI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797795929; v=1; x=1798400729;
 b=GEFV4ptan5c/Tk6KMNOlkclc+QvfFG20733ZNanOti9ytODnccXcS40GfyNTHCCOgUFXXQi6
 DtOLkIq/uhEVmTeGFtYtGN6t9Fi5rG8FBklONFbwz7HrckZPx3UlTaBa+6YzUBzhQld7asXuQTw
 aCv+FDlrDfDaFHV5a+ZiaD3M=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 9d66fbee3eee07b8;
	Sun, 20 Dec 2026 19:45:28 +0000
X-Mizu-Trace-ID: 9d66fbee3eee07b8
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
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH] net: stmmac: fix TX ring use-after-free during XDP reload
Date: Mon, 21 Dec 2026 03:45:15 +0800
Message-Id: <20261220194515.141565-1-wen.yang@linux.dev>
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

