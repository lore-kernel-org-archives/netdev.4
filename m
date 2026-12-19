Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663719;
	b=UC63bGDiJqixaFdRQ2EOtSkf0Rk/LZQOsxNRWCqvMwCgd43MIM++7EhlXsfDc3M1baqm
	 C+BEx8XL1R4234+wnAbuejSxMTPrSA/SMuiI30zruGabfuKz356vlz9bW+H5s+YtasysE
	 61/dFRp4Bz/jCvVqaYMmsFzIJ7SSY5yVTX9i5hMYtz8Rul6zpl+t6fhfnzzVfiBUgd465
	 9qCMnTqVBO7UD+egot4T5lX4OsQp0WfIY5he/p1UkTP7QFepbTf3e0XLPgB7V4STQrBvH
	 TAnkSVA16LioeCCoOOEOnnRt9kVRPev8CBeyyn+jzC36qewJH2S7WWTY2zqre/8Cbkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z345vo7RmUTzfhHha82bgUqYxiqlp90K0Qqc2tj3fiM=;
	b=pesFe6kanTGHGYXnPmIG4OCTnjbWCYE9hYGVVShQZpjimIUj7ofFiHgwjf8VMR4AUg8p
	 GSGfsInhgF1vyE2KVrg3h4B8TK/xL+RYTMQjPKkhhdoowwEwND/PcBspw+eDPXS8CpH7P
	 wja+PWem6q4uEP67l1+Sya7mzXcYU4uWnkV0aQDjZULTqTMERILxX7JUIKx4zFa0CY8aY
	 DtH/YquOg4vZU+VRN0okwQ3V6kr6LvAUiURYZ+52aF6zarNhf8DkcCaDi5c5vJjjMyqaw
	 KrNjk3ONMnZkxvFY5QQ8uXgHz5i0k0jWpR0PWVxIXE5qmSDY+QVfbACgaqgMw+ryU3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MqfEv1Yg;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6478606A690
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6478606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MqfEv1Yg
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f5298ef30cso23773195ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663718; x=1798268518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z345vo7RmUTzfhHha82bgUqYxiqlp90K0Qqc2tj3fiM=;
        b=MqfEv1Yg24rCicUAPOToteW1RU2V6hRUhm/1psfuPaIkDxw/1XysfzamdBH6eWBvwN
         6V8mrAjpbPx4bljcDEuXNhHmHxJLeIgInWHIK7VLKMmJulZHZMgzvLEY/EhFJEcQ6fun
         l+Lp+jFtAuJsVY+I1dwe8Cy9CINI0ndMsdUpQ3rivy8kjeYF0AwTVbI5OsQ80X6rT3X7
         BYyY1UodqjYzsZ6NLhS2b/gSC+c8jbRj1lOGHCVH5B7fCNaHVaFj7ecG6s5JE8flcKUD
         HWIkQ4lneYJMFnxI6VWGfRqOZ6LeYf+0k5baDNVnMQXqX1lyNvrTH16/NfzMsxxDi3f/
         h0RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663718; x=1798268518;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z345vo7RmUTzfhHha82bgUqYxiqlp90K0Qqc2tj3fiM=;
        b=UUDEGnC9ESWAdwHNc5dNYMrrooKYVMu6l/YyUQQRrhvPutDza/C8TurO3hD8zZmY0P
         ZGXKy2lzbfNHJyV2rvoPVBLIptYs6NxhU/K0R1nxNwDAR3AqSgF6i1vKZKweBFwJVPdC
         E2d2eWFLa9pKFWQcweUf/z0MEReirfgrpMotsbwuS1XEMP6XhMNpnk6S8H4F9as8gSq/
         /Cxu2jPMtiCrw6UKdCYQtcDpoGJz1fNs11sZHCYiPWLQ3Kb2kpsACZYp7G6VHu7CGwNz
         LC14kxlc3Vlmlgd1t0x/KuFyNYy7nk7ICf6U8vvhdAKeLI80Tf7eRponQGXCh1i5Lv8z
         7n2g==
X-Gm-Message-State: AB4q+uFEvScPYhdU3h9pMd6ZR7Tgt/NN9rP3W9IRq0o25kgR2YgHKvxE
	mrxxRF9O7ETOkaRN4iRVvWwaLu+SsXd1buTFAOloF2usVNISr7BZXmNkRFqkkXDrelI=
X-Gm-Gg: AZFdTZcNL+9YAu+27pmNvMa4dK6a8fmSrFEu+Ctr7FaAIZhX6wwEiOGJLhdfZffBoeT
	nofo8nX6p9I8a222YkbvLAW++qGbxSD/TsjRdG3pLwr6DL88y9nKeFl/dBoiUrGi4Lq/PoHJv7Q
	2Z8Ud2my/ICJbrL8fzeY1BMzpFRfK+Vga8rF2QdilyCG1Kgz3oS3oECp56Ek6WnmJovY4JXNtKZ
	Q8murV1M0hvRfEGj1+WMeYKgN8W8teEiddSnoZcPJwD2mfdDmx+9iWIOp9ZwGbX1pnWbB/6MGbo
	I6n2VaFBXYOBZ6g+9Nf6BRVPaLK41Ld1clP8jOqlgbE05EcF7Ckbz2O7vo4WasX21M2JZNx06ON
	joVLu78qUaMJ+HrusEihDcHShc7xQBl11j9VZtN082kF+gYPdX+Pxn0oYcYTOPLWqw89znHwvML
	cs8VK0vYTe4JQBnyJpQMaMGT1/AAxeI+s0Rey1y59ZGjxetCfnfvg28otKoRa/kazg2uOGae4o6
	nAqImLIkltbqRGhqOdtG+pcrMFPJBYz+j94Sfbo5zDLAsH7oxZ9GU5qSaNFrBJEnrwdRwJ6U5Qf
	2zmP/wR+CfCnolMOuE/p7vm9sOQb1Lb0C08fjZADsm6IBBW8feT4cudYls+u9DBXT5A8Ub0fevo
	jNPNw9z0nYvamhpJmlqAENun3t8hIzvQc39g=
X-Received: by 2002:a17:903:1b67:b0:2f0:45a7:5d10 with SMTP id d9443c01a7336-2f58cb3316emr7922455ad.8.1797663717978;
        Fri, 18 Dec 2026 23:01:57 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:57 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 09/13] net: ftgmac100: Serialize reset against interrupts and NAPI
Date: Sat, 19 Dec 2026 07:01:43 +0000
Message-ID: <20261219070147.2228631-10-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_reset() did not disable the IRQ line or mask IER after
napi_disable(). An in-flight hardirq or a concurrent ftgmac100_poll()
finishing napi_complete() could access MAC registers or re-enable IER
while the MAC was stopped, held in SCU reset, or tearing down rings.
Likewise, ftgmac100_stop() and ftgmac100_open()'s err_ncsi unwind
disabled NAPI or stopped the TX queue in the wrong order, did not drain
in-flight MAC DMA before freeing buffers and rings, and err_alloc freed
DMA buffers before free_irq().

Quiesce hardirqs, NAPI, TX, and MAC DMA in strict order without adding
hot-path locks:
- In ftgmac100_reset(), call disable_irq() before napi_disable(),
  synchronize_net() (to drain any exiting ftgmac100_poll() tail after
  napi_complete_done() clears NAPI_STATE_SCHED), and netif_tx_disable(),
  then mask and flush IER and clear priv->need_mac_restart before
  stopping hardware, re-enabling the IRQ after ftgmac100_init_all().
- In ftgmac100_stop() and ftgmac100_open()'s err_ncsi unwind, call
  free_irq(), napi_disable(), netif_napi_del() (invoking
  synchronize_net()), and netif_tx_disable() in order, clear
  priv->need_mac_restart, mask and flush IER, flush MACCR in
  ftgmac100_stop_hw() and issue ftgmac100_reset_mac(priv, 0) (restoring
  a non-random MAC address under mdio_lock) to halt DMA before freeing
  buffers and rings, and clear carrier on err_ncsi.
- In ftgmac100_poll(), use napi_complete_done() before re-enabling IER.
- Drop the redundant unlocked IER writes in ftgmac100_adjust_link(),
  ftgmac100_tx_timeout(), and ftgmac100_open()'s err_hw unwind, and
  free the IRQ before buffers in err_alloc.

Fixes: 855944ce1cc4 ("ftgmac100: Add a reset task and use it for link changes")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 79 +++++++++++++++++-------
 1 file changed, 55 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 41b6a5e5e4dc6..8922dda169a25 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -389,6 +389,7 @@ static void ftgmac100_start_hw(struct ftgmac100 *priv)
 static void ftgmac100_stop_hw(struct ftgmac100 *priv)
 {
 	iowrite32(0, priv->base + FTGMAC100_OFFSET_MACCR);
+	ioread32(priv->base + FTGMAC100_OFFSET_MACCR);
 }
 
 static void ftgmac100_calc_mc_hash(struct ftgmac100 *priv)
@@ -1365,11 +1366,10 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 			return budget;
 
 		/* deschedule NAPI */
-		napi_complete(napi);
-
-		/* enable all interrupts */
-		iowrite32(FTGMAC100_INT_ALL,
-			  priv->base + FTGMAC100_OFFSET_IER);
+		if (napi_complete_done(napi, work_done))
+			/* enable all interrupts */
+			iowrite32(FTGMAC100_INT_ALL,
+				  priv->base + FTGMAC100_OFFSET_IER);
 	}
 
 	return work_done;
@@ -1421,11 +1421,18 @@ static void ftgmac100_reset(struct ftgmac100 *priv)
 	if (!netif_running(netdev))
 		goto bail;
 
-	/* Stop the network stack */
+	/* Quiesce hardirqs first, then NAPI and TX */
+	disable_irq(netdev->irq);
 	netif_trans_update(netdev);
 	napi_disable(&priv->napi);
+	synchronize_net();
 	netif_tx_disable(netdev);
 
+	/* Mask and flush IER and clear any latched restart */
+	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+	ioread32(priv->base + FTGMAC100_OFFSET_IER);
+	priv->need_mac_restart = false;
+
 	/* Stop and reset the MAC */
 	ftgmac100_stop_hw(priv);
 	err = ftgmac100_reset_and_config_mac(priv);
@@ -1439,6 +1446,7 @@ static void ftgmac100_reset(struct ftgmac100 *priv)
 
 	/* Setup everything again and restart chip */
 	ftgmac100_init_all(priv, true);
+	enable_irq(netdev->irq);
 
 	netdev_dbg(netdev, "Reset done !\n");
 bail:
@@ -1502,9 +1510,6 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	if (!new_speed)
 		return;
 
-	/* Disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
 	/* Release phy lock to allow ftgmac100_reset to acquire it, keeping lock
 	 * order consistent to prevent dead lock.
 	 */
@@ -1647,16 +1652,34 @@ static int ftgmac100_open(struct net_device *netdev)
 	return 0;
 
 err_ncsi:
-	phy_stop(netdev->phydev);
+	if (netdev->phydev)
+		phy_stop(netdev->phydev);
+	netif_carrier_off(netdev);
+	free_irq(netdev->irq, netdev);
 	napi_disable(&priv->napi);
-	netif_stop_queue(netdev);
-err_alloc:
+	netif_napi_del(&priv->napi);
+	netif_tx_disable(netdev);
+	priv->need_mac_restart = false;
+	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+	ioread32(priv->base + FTGMAC100_OFFSET_IER);
+	if (priv->mii_bus)
+		mutex_lock(&priv->mii_bus->mdio_lock);
+	ftgmac100_stop_hw(priv);
+	ftgmac100_reset_mac(priv, 0);
+	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
+	if (priv->mii_bus)
+		mutex_unlock(&priv->mii_bus->mdio_lock);
 	ftgmac100_free_buffers(priv);
+	ftgmac100_free_rings(priv);
+	return err;
+
+err_alloc:
 	free_irq(netdev->irq, netdev);
+	ftgmac100_free_buffers(priv);
 err_irq:
 	netif_napi_del(&priv->napi);
 err_hw:
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
 	ftgmac100_free_rings(priv);
 	return err;
 }
@@ -1673,19 +1696,30 @@ static int ftgmac100_stop(struct net_device *netdev)
 	 * anything special to do.
 	 */
 
-	/* disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
-	netif_stop_queue(netdev);
+	free_irq(netdev->irq, netdev);
 	napi_disable(&priv->napi);
 	netif_napi_del(&priv->napi);
+	netif_tx_disable(netdev);
+	priv->need_mac_restart = false;
+
+	/* disable and flush all interrupts before stopping MAC */
+	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+	ioread32(priv->base + FTGMAC100_OFFSET_IER);
+	if (priv->mii_bus)
+		mutex_lock(&priv->mii_bus->mdio_lock);
+	ftgmac100_stop_hw(priv);
+	ftgmac100_reset_mac(priv, 0);
+	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
+	if (priv->mii_bus)
+		mutex_unlock(&priv->mii_bus->mdio_lock);
+
 	if (netdev->phydev)
 		phy_stop(netdev->phydev);
-	if (priv->use_ncsi)
+	if (priv->use_ncsi) {
+		netif_carrier_off(netdev);
 		ncsi_stop_dev(priv->ndev);
-
-	ftgmac100_stop_hw(priv);
-	free_irq(netdev->irq, netdev);
+	}
 	ftgmac100_free_buffers(priv);
 	ftgmac100_free_rings(priv);
 
@@ -1696,9 +1730,6 @@ static void ftgmac100_tx_timeout(struct net_device *netdev, unsigned int txqueue
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
-	/* Disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
 	/* Do the reset outside of interrupt context */
 	schedule_work(&priv->reset_task);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

