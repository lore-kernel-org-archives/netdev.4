Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584225;
	b=sXrq/u4OMdPhMKf0NVd/m5nzETwcjOsUY4RuscUnctYMWtRTzaR3SR2AEm27kxoxfNuY
	 LDbeXoHvFSvnx0Yp+Z6b87R+PrrdMQnWMWfbtKakpBvDfqPAYZpxUxn4Jfjoxxo0qfp0U
	 pB/QVcbos/ek+G6LEpp2Onhew1rD9IulfqSJt3VxxsSQ3mHyUP/M782q/yQaxP2GA6TyB
	 j1FYDwGvC188qTHOGzs3YZAR/VUu1QG7VTKNK6RiXb3B9M7IjP6I8aZN6a9Wt7vGMbk4i
	 yGtUkj5PdLvNmHDE4aHhsqO10dpy6LPv8Od399MCO9uGiRJju30Ph0sOatGOIve/dUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hl6rPu7B5QRUWVEOw2DWh4928O45mjSIbW2BAQEXI1U=;
	b=HVlhEcczaX7ZRhFC7Tc2I/sXrQMSUvnd4i0RHgbQ8zKV+M46cafAdO3l2TP1ganpcitF
	 s1Rbbr8rTBv6RNy+iTTeg8oO72K21rVNiGwfTJzw65g2W39XleY/hB3TzT+dXR5LHBNdO
	 V90BXgPAgqPwPIMFQCwSAifwX2Re/CzDsRg+xxjNYGLT52WZ5pkHCcDHnjFda94GP57kd
	 hjexaC7guov0hvOSdilzjDi8DRubXoQaaDXvmwm7dBtghoXolsdSxnOXK2bXPD0eUMHCr
	 GWmNB4mpfn1OpXSX10fO8cqkWVc9711khI1VRsp2uQWaA8Up5qt0RHNZ/D0Iwh6shiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=obTBmIEI;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DEF60A381D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5DEF60A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=obTBmIEI
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso1104028a12.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584224; x=1798189024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hl6rPu7B5QRUWVEOw2DWh4928O45mjSIbW2BAQEXI1U=;
        b=obTBmIEIZOgQqYyVcyRJlHw0UireTlFERoj41DCHllN8boYhAobUanV1Nn0MjmgR2Y
         Fd3jvqDAw6DBqN4IMjfsbYwZZs7fuDQbSG6NGFDDp9sMfvjbkVyQVJQ4hgWwkAVv/pNJ
         t9lTH2N/rPqnM3V3TV6juf0HpJqNnYXnL+dEeWjMA1JN2R5AHV6qF3A8gNQuRtKghfNt
         SgOkVjmMh4ULUkrjlBB90Xb9RNWtmscF6CDlfhmCcQqC4+csfDA67rdMc0PKOeBdCMTi
         shLsB1KbB8w/51irhG/bUS9uymRFtxFrY4uTCggOqq0fTjz6dU4/02YNRoTR04Mddp0q
         x7fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584224; x=1798189024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hl6rPu7B5QRUWVEOw2DWh4928O45mjSIbW2BAQEXI1U=;
        b=ymGWD0sl66lYrWo0Oyuy55npLPLcgjojDDGSa3GlVUk2f+CSWhU6SpnV03wzoBeIPM
         nRpOmxPS2mMS+WU2Bt+yiYV1CMRqYsks+Lv0ps4B+zxG2bio3Cc/JBuSR3mKOUo2yV8g
         gpbxbkEboHyTQD4I0S7sawrSezBcZ3NbxdcbjRdIiSKOTeXLKS/kAk7x5S1JCQ6RA+Sb
         mRYthzYBEy/7zGgHZQDw7aBWQxfjujL5vdyiRijnd2BbJ9UA3XNyk6oy+pF/DdBlQKHN
         eLfYjQzAVrPAmZgcpy4JPN4EH0a5Tq5v0Fz/NneQl4badpDc3QxFxC0FqlHlR0AP3ODW
         Tfcg==
X-Gm-Message-State: AB4q+uF5ytYD+bQDp9+6dGa2j9WKki+te832nyMKrHxaL9UHV9UcvygM
	JMww7iU/UDt7M3UbIDcKg0M/wJw4gVf1S51FLEHuYN01NL5lNAJzkD2PgPuFTIvE8YqJqyYpoat
	oppIL4i4=
X-Gm-Gg: AZFdTZdzDYUh/5uFpZZq9jJSXIP5O+WP/Wdha3E+lgLEaCWJbh/AwP2aE5CS4pePLZe
	Let/58ydVHSGYRPXwpfXSiiFs6Mc1vK43bocwTF0MS7W4fymO0Ra3bAHByDlNKSfOSGX1Qq3kdm
	BHCJxSXA6HkbG/7hofCZxnjeCG9kgkJv8D2xE8uUU1yMuUMh6dxiqcYCC4lTyUmZ7pVbJYFdmts
	4XHFo9L/Bxr0zqj4BHANiZvSBpo2+V9gQdGEDo4e9uIjJDOXxCoLjIAI51XZ2KAMb7TDaD6WDdR
	0DbdsFM1PR13v53KWnHWykyj74V7lkNL1vnDbkcsrRzed60JxUchW7Bf4VrLIX1GI5tBcyCRPF0
	nt7XEB0MORwoysMOl2m542WBjGQj3jGh5Q8C+FxFabo8iBr4ZxiUqJYs+jUHUxEfTAgFx2HJ4AI
	ALeqlRaenckboZsHoWkR2DVKP+1qdBg6HdVEtagBnes75xN6JIWBC7AVp4KIpN+zKROIblfLeA2
	K5SwDnVlTpfZRTLrc3XWQFIHC6EtSkX5cifZmahFCixZkhIaBR+yWr8Svlk0f/GqQZ7tCSKs9+K
	mD2ybGZy4YQ36bt0dlr5iuE54miaXczds49Xfk1JL0sYkPy4oSe11UcbSDMeWeFzN+9uI3BEBjU
	Ytl9//vKSBnhXcSaqF4BJjSCvuKM3L5umirY=
X-Received: by 2002:a05:6a20:3ca6:b0:41a:badd:19bc with SMTP id adf61e73a8af0-429e927bbb8mr5136441637.40.1797584224037;
        Fri, 18 Dec 2026 00:57:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:03 -0800 (PST)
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
Subject: [PATCH net 09/13] net: ftgmac100: Serialize reset against interrupts and NAPI
Date: Fri, 18 Dec 2026 08:56:52 +0000
Message-ID: <20261218085656.3904602-10-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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
 drivers/net/ethernet/faraday/ftgmac100.c | 75 ++++++++++++++++--------
 1 file changed, 52 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 41b6a5e5e4dc6..870fcf8f564d1 100644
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
@@ -1673,19 +1696,28 @@ static int ftgmac100_stop(struct net_device *netdev)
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
 	if (priv->use_ncsi)
 		ncsi_stop_dev(priv->ndev);
-
-	ftgmac100_stop_hw(priv);
-	free_irq(netdev->irq, netdev);
 	ftgmac100_free_buffers(priv);
 	ftgmac100_free_rings(priv);
 
@@ -1696,9 +1728,6 @@ static void ftgmac100_tx_timeout(struct net_device *netdev, unsigned int txqueue
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
-	/* Disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
 	/* Do the reset outside of interrupt context */
 	schedule_work(&priv->reset_task);
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

