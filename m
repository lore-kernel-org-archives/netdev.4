Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009199;
	b=PRAWQ2r/AWh5+bX/ZrNBL1v3N2rpnRmb2myBIDdo2lS0w7nPcNdEaFOdDfYYKdeHMbbU
	 gpoxX6nKHhRWoSl15bIvTZAwbmiYSQNZZpCHpSKrGTjX1n7eeWAUhBF5e4yqFTVH1lpvw
	 jFN2VgPxY3OpSftGfohASTaWbVmI8jQ9fXfv5sijfjQpL1R+mzoBW1+qUGiCr/QcpkgIG
	 eNUpLAA67jf7l2JoHAYrj9jUsMIh8ceCYYRRLHgWCFthDOxoImDsXlhkPoD/bnYoM+HL3
	 KX22BGYJu36O/WQCQ7Ri60kzD7sgWOpIfWxieCVjQRUnWbCnw7obTaY2UNyVFnIPLKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009199;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=j/Y9A2fD6Nt3+U4Lpbch8aZup/WyATzieQ6ueTZ+VwE=;
	b=eB/qqRC/tmDBKiwq582R10F4LrhnR1zvGBcAc2aSUwnYlTonw3Ok4TSUXeJUh1WUstrG
	 OhYjtqAnqhy8ztb5bXAcVFNo1zMLmr7xMfAl0C1LQ9cxCiCUsX6gYrZQE4gUDLFam8Hhp
	 DrPMo59sLKb0Tv+ypHSzsoyTuX2kvk3AV9neAa+FPRLFnVWamKlEssYQdAwkCxZVIE0BJ
	 ej1b0bwixdQf2fgzmNaRQSAHprB092cSHc3C6aHRqg+kHr38j/ta492nzigDr6IXcew9z
	 mKzaKWDJ3C2JLoi/lZGWAQWMekWUHDpjaq/pFlgylJ+pbY+hFAUaZpc4Kfk4tg/M6cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XTGnMl0s;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BF4606A32E
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BF4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XTGnMl0s
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CD9C24E41970;
	Fri, 11 Dec 2026 17:13:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A275660223;
	Fri, 11 Dec 2026 17:13:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0423411ED0CED;
	Fri, 11 Dec 2026 18:13:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797009191; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=j/Y9A2fD6Nt3+U4Lpbch8aZup/WyATzieQ6ueTZ+VwE=;
	b=XTGnMl0sRXtHTI2SnkU+L/8rKVgPLTQF7O9T4Fknx824NnOCGRXfZm5Vs/V+7CxXPrjrEc
	5P23/tYNP81hTAwPyBiluy81fTSpFWPEX1ZtDuiYlb+akD+wB76gXPk1wXZQF9o4Wtzz1/
	5NoBDRK0E+Y23VYll980CBw0bmFEA4V4Y22pCg6GkBkISxhgeK2gs6ac0kporCB3oRJ3Kw
	v+UL3ccq8og3Zp9Un8p3EyVroof/+2mKccpEIS+RV18Te9z1V92SWVA4++6UaqmnsOT6Jy
	CIXU9cFQC+4jqK+kAEo9Xb62RNIHEqK1H+TjBKjhIU2NG90WZdp0pjWiVDAwvg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 11 Dec 2026 18:12:28 +0100
Subject: [PATCH net-next v10 2/7] net: macb: reclaim Tx frames before
 shuffles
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-macb-set-channels-v10-2-c64d63c6c722@bootlin.com>
References: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
In-Reply-To: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
To: Conor Dooley <conor.dooley@microchip.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Simon Horman <horms@kernel.org>, 
 Kevin Hao <haokexin@gmail.com>, Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicolai Buchwitz <nb@tipi-net.de>, Paolo Valerio <pvalerio@redhat.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vineeth Karumanchi <vineeth.karumanchi@amd.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Our shuffle operation is done when restarting the transmit engine. When
doing so, the Tx ring has frames that still haven't been transmitted so
we move them to the front of the ring.

But actually, here lies a bug: we left-shift the ring by txq->tail,
which is the first frame not yet reclaimed rather than the first frame
not yet sent. That means if hardware has sent a frame before we stopped
the transmit engine, and it was not reclaimed yet, we move it to slot 0
of the ring.

That in turn causes a stall when transmit restarts because the hardware
starts with its cursor pointing to a frame already transmitted.

The fix is to reclaim (previously called 'complete') the sent frames
before shuffling. The code for that already exists in function
macb_tx_complete(). It however did more work (wake subqueue on
threshold and LPI schedule); that gets moved out into macb_tx_poll().

With that, macb_tx_complete() is renamed to the more explicit
macb_tx_reclaim_frames() and is called from two places.

Can this bug trigger in practice on link-up shuffle? I don't know.
Maybe in system-wide suspend/resume. Bug has not been reproduced.

We fix it here before introducing a new shuffle, done on the ethtool
set_channels context swap.

Fixes: 881a0263d502 ("net: macb: Shuffle the tx ring before enabling tx")
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/net/ethernet/cadence/macb_main.c | 35 +++++++++++++++++++-------------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index 002f4374ead1..004271523fac 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -911,19 +911,19 @@ static void macb_tx_unmap(const struct macb_info *info,
 	}
 }
 
-static int macb_tx_complete(struct macb_queue *queue, int budget)
+static int macb_tx_reclaim_frames(struct macb_queue *queue, int budget)
 {
 	struct macb *bp = queue->bp;
 	struct macb_txq *txq = macb_txq(queue);
 	unsigned int q = queue - bp->queues;
 	struct macb_context *ctx = bp->ctx;
-	unsigned long flags;
 	unsigned int tail;
 	unsigned int head;
 	int packets = 0;
 	u32 bytes = 0;
 
-	spin_lock_irqsave(&queue->tx_ptr_lock, flags);
+	lockdep_assert_held(&queue->tx_ptr_lock);
+
 	head = txq->head;
 	for (tail = txq->tail; tail != head && packets < budget; tail++) {
 		struct macb_tx_skb	*tx_skb;
@@ -982,14 +982,6 @@ static int macb_tx_complete(struct macb_queue *queue, int budget)
 				  packets, bytes);
 
 	txq->tail = tail;
-	if (__netif_subqueue_stopped(bp->netdev, q) &&
-	    CIRC_CNT(txq->head, txq->tail,
-		     bp->ctx->tx_ring_size) <= MACB_TX_WAKEUP_THRESH(bp))
-		netif_wake_subqueue(bp->netdev, q);
-	spin_unlock_irqrestore(&queue->tx_ptr_lock, flags);
-
-	if (packets)
-		macb_tx_lpi_schedule(bp);
 
 	return packets;
 }
@@ -1013,6 +1005,9 @@ static void gem_shuffle_tx_one_ring(struct macb_queue *queue)
 		return;
 
 	spin_lock_irqsave(&queue->tx_ptr_lock, flags);
+
+	macb_tx_reclaim_frames(queue, INT_MAX);
+
 	head = txq->head;
 	tail = txq->tail;
 	ring_size = ctx->tx_ring_size;
@@ -1475,8 +1470,8 @@ static void macb_tx_error_task(struct work_struct *work)
 	netdev_vdbg(bp->netdev, "%s: q = %u, t = %u, h = %u\n",
 		    __func__, q, txq->tail, txq->head);
 
-	/* Prevent the queue NAPI TX poll from running, as it calls
-	 * macb_tx_complete(), which in turn may call netif_wake_subqueue().
+	/* Prevent the queue NAPI TX poll from running, as it may call
+	 * netif_wake_subqueue().
 	 * As explained below, we have to halt the transmission before updating
 	 * TBQP registers so we call netif_tx_stop_all_queues() to notify the
 	 * network engine about the macb/gem being halted.
@@ -2101,10 +2096,22 @@ static bool macb_tx_complete_pending(struct macb_queue *queue)
 static int macb_tx_poll(struct napi_struct *napi, int budget)
 {
 	struct macb_queue *queue = container_of(napi, struct macb_queue, napi_tx);
+	unsigned int q = queue - queue->bp->queues;
+	struct macb_txq *txq = macb_txq(queue);
 	struct macb *bp = queue->bp;
+	unsigned long flags;
 	int work_done;
 
-	work_done = macb_tx_complete(queue, budget);
+	spin_lock_irqsave(&queue->tx_ptr_lock, flags);
+	work_done = macb_tx_reclaim_frames(queue, budget);
+	if (__netif_subqueue_stopped(bp->netdev, q) &&
+	    CIRC_CNT(txq->head, txq->tail,
+		     bp->ctx->tx_ring_size) <= MACB_TX_WAKEUP_THRESH(bp))
+		netif_wake_subqueue(bp->netdev, q);
+	spin_unlock_irqrestore(&queue->tx_ptr_lock, flags);
+
+	if (work_done)
+		macb_tx_lpi_schedule(bp);
 
 	rmb(); // ensure txubr_pending is up to date
 	if (queue->txubr_pending) {

-- 
2.56.1

