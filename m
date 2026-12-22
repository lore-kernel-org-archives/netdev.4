Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961568;
	b=EHS4rbvZlbdV53YgIJEkCXolbOMTtzwaaH3Uxw6vvbSl2VkycoaK5ajxyW725yt7IbYG
	 BkiPcumATf+DsYheHdrxEyadB48lc+hnNsL6pOaJTcw4iVLoaJQ2yZDdKFlURaJ2hq+ku
	 m5Xiz8HtEUHI3dG7m8YveRrt1hhZUXLS5P5sSLbyA/1PsR3sYT9N/UCSE68JL5nIW7Wxb
	 1IYwzwmWHPmQKmIXF1X0tzIpdCNgIi8K1sGiP8nnKmxGSLrz7FSBOngPnNsYRLhdmDYWf
	 UJ/Rr+lEFRsYIU2r+3jJe9W6ttXEkW4Fxut/MMUD0iQ3rOcgoeTOzD89I9Tgm+YwvyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pgQ8/EMRRRL5fD2t7InuiJLNKudv9zulG9DV7a3USGI=;
	b=C1WFSYOw4zkyPXiYvdiEQjDBKxeH2Xt58ZIjFDY5DiTgGLVNLufd46saxaMIjPHncxPH
	 e47JGTjxLCen/LlPYPn58sBC6pvptS3lfX8tulu8hdC913JeapiL/ET96gZHqEz6uNxqN
	 41qSqPOFC7GfMSWlkg6G91WFI2ERpU5YL4frqRVRn47dh5xIa/Xr27f4TEE6g9fBqkU0u
	 sMKBjNLn9jD9LKuzN6/rXskJ8ziWUWGm2FHZfMgCh/YIDFTARXJRZSq+pyu0rkZp4IfuF
	 nttwpfcP+D5J4BfT1Gm2oJnTS3L1TEXwi6rT0cEcaUMjpKffh40DigLH5H66Lu5HwhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQWBGbzA;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CABB606A33F
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CABB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQWBGbzA
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f9938cso599253c88.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961567; x=1798566367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgQ8/EMRRRL5fD2t7InuiJLNKudv9zulG9DV7a3USGI=;
        b=yQWBGbzAU84v+HSWrdWUbLr2nJ+t8ilpjsu2T9DprrAMKYj/9MI8jXHmAlUrmAnnWo
         WuLRYAHQn7vwyu3QuBkjZvIswOUP7Qht6htNYT6N/wrj1oHrbpuTXYx7kf/nzbZthDzC
         ysU0t3+Ugzmb/yoIfPWKwbI5YEcWd6naOjjSWJQvVx0mzt8y11D6Bt04bJVUqg8B0bG1
         axoaKdPNR0lNsGn2PAJI0V2hcia9UuNvr/DvT/u7qCSvKz8voVLzr7aRrr9ccPluRYEy
         i7vreC0niRgeFxmXDCII5T7YKCq8D+/YikfQ3kWO0dIeHJ96c7nFdUlvhhZhzrrdQdhy
         cs/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961567; x=1798566367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pgQ8/EMRRRL5fD2t7InuiJLNKudv9zulG9DV7a3USGI=;
        b=fwym+hjktXvaFTu0KQ3bm0K90ssTOT+iY8hMIChCDEuFBoS2GZPtOyF7oKDnq8OnmD
         pJHoKk2GOqITGbvmo+ATCX2IAFNXlruub3vFi9nh10EhKMP5vFp3un0RfIx3f14//qV1
         KpH1xUMVxopYGf7VlC5uVn/+3+qSEiT3eRWDsZjOqFcHiwgRYYgYaqpc60qY6MrWB68n
         mLYn022Lys3wLjUwHWk8DBSwlLObrGURVlCUqsTNcLIuc5gPNYY5FWGHQ3Yq+oUEpKA+
         U5/kzH2qyBqFsdXlnprqyyHFM61axJsMo9KjoTZQdj/xOsUnHt2gmD247ia6/dvhMyht
         mL9g==
X-Gm-Message-State: AB4q+uH5fGP30icL8FD54U0m41NhEdVao1PZR48F/DKjlIFBQSafcyHK
	Q4yah79q2Ph1BI/+8MbKHfUs6Fr5E+qO2pUmwlSo4/sK6usquwznqAA3nTLcgA==
X-Gm-Gg: AZFdTZfopMm5tZk5j+PVoYDceEqkEntzEMheW5padR9PYvqDnSQhmRKkApcBYxqZzdp
	D5cDp/Om0xGzNouc2fQijjTZ6QrXuP2eLno7zC0Xz7jjRiXGkIFojVjVw7x2sKUPJvN7Al6nWFM
	R0Eq5LqMMkMJeFr3V9kN5Be384d5kseAi7+m6oZLvUd1a2ORrPsThwWJv+IdUy4CU+d07/484EV
	vcBmtaTFGYBUYJZ67zUZ6UQp5laDf7gISO2cM/895zjpwNERrOa8pGTdcLJOBb4C6XApbWeUOzq
	60QQ0a5F31qMKbblOP3nWqhWSgRx2AaMcbL3dg6gOBfz4r/rJiojYPntrF0u/8WXZ2xVEuaUR7a
	UiD+hVUsrA7tgjLw6+VYDVMp9vQz3KEUuMAcF4p+CLERKHFDyBGT/2IJr5By0eSydkhvyL7XidS
	LYuiDEs7eg4uny/m1b7MBjOcmSASVrm0I0z2U5DwKOFirFoQj0VM2e1lvxQGFr0g/O0+npKYH3t
	HSAwIipTZdiOzZoKIe1o9EBdknZ26i4oYeQxk8hP68LyIVAmRMO9OiBOk21kiSIzc2W18zzVHQT
	o1o96Hb/Nj8/gYBwdCXeQ6mXCjTpOtdib7OW7YNQ36PkFzxXdmI=
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1c9b5bfb285mr2327696c88.6.1797961567323;
        Tue, 22 Dec 2026 09:46:07 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:46:07 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v8 10/12] net: au1000: keep the MAC stopped until the PHY link is ready
Date: Tue, 22 Dec 2026 09:41:31 -0800
Message-ID: <20261222174133.2885567-11-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

An open/close/open sequence on a Meshcube MTX-1 can hang because the
MAC runs while the LAN83C183 has stopped supplying MII clocks or is
still recovering from power-down. phy_stop() powers down the PHY on
close, and the driver enables MAC RX/TX during initialization before
the PHY resumes. The fix also needs the recovery delay in
"net: phy: smsc: wait for LAN83C183 power-down recovery".

Initialize and resume the PHY synchronously before setting up the MAC
on open. Clear the cached link state and leave RX/TX disabled until
the link-up callback programs the duplex mode. Keep the acknowledged
link settings for watchdog recovery. On link-down, wait for the MAC
to stop after restoring local interrupts.

Stop RX/TX explicitly before phy_stop() on close, even if phylib
delivers no link-down callback. Reset the MAC after the last PHY
access so that the MDIO clock is gated again.

The reopen hang was reproduced during development on the MTX-1.
Sashiko AI review identified the missing link-down callback case.
OpenAI Codex assisted with implementation and testing.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/ethernet/amd/au1000_eth.c | 114 ++++++++++++++++++--------
 1 file changed, 80 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index ec28ed33bf69..7131f606a52c 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -368,7 +368,7 @@ static int au1000_mdiobus_reset(struct mii_bus *bus)
 	return 0;
 }
 
-static void au1000_hard_stop(struct net_device *dev)
+static bool au1000_disable_rx_tx(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	u32 reg;
@@ -376,9 +376,18 @@ static void au1000_hard_stop(struct net_device *dev)
 	netif_dbg(aup, drv, dev, "hard stop\n");
 
 	reg = readl(&aup->mac->control);
+	if (!(reg & (MAC_RX_ENABLE | MAC_TX_ENABLE)))
+		return false;
+
 	reg &= ~(MAC_RX_ENABLE | MAC_TX_ENABLE);
 	writel(reg, &aup->mac->control);
 	wmb(); /* drain writebuffer */
+	return true;
+}
+
+static void au1000_hard_stop(struct net_device *dev)
+{
+	au1000_disable_rx_tx(dev);
 	mdelay(10);
 }
 
@@ -405,6 +414,7 @@ au1000_adjust_link(struct net_device *dev)
 	u32 reg;
 
 	int status_change = 0;
+	bool wait_for_stop = false;
 
 	BUG_ON(!phydev);
 
@@ -456,7 +466,8 @@ au1000_adjust_link(struct net_device *dev)
 		/* link state changed */
 
 		if (!phydev->link) {
-			/* link went down */
+			/* Stop the MAC before the PHY can remove its clocks. */
+			wait_for_stop = au1000_disable_rx_tx(dev);
 			aup->old_speed = 0;
 			aup->old_duplex = -1;
 		}
@@ -467,6 +478,10 @@ au1000_adjust_link(struct net_device *dev)
 
 	spin_unlock_irqrestore(&aup->lock, flags);
 
+	/* phylib holds its PHY lock until this callback returns. */
+	if (wait_for_stop)
+		usleep_range(10000, 11000);
+
 	if (status_change) {
 		if (phydev->link)
 			netdev_info(dev, "link up (%d/%s)\n",
@@ -688,15 +703,13 @@ static const struct ethtool_ops au1000_ethtool_ops = {
 static u32 au1000_rx_mode(struct net_device *dev, u32 reg);
 
 /*
- * Initialize the interface.
+ * Reset and initialize the interface.
  *
- * When the device powers up, the clocks are disabled and the
- * mac is in reset state.  When the interface is closed, we
- * do the same -- reset the device and disable the clocks to
- * conserve power. Thus, whenever au1000_init() is called,
- * the device should already be in reset state.
+ * The PHY must be resumed before initializing the MAC. MDIO accesses
+ * during PHY resume may have already enabled the MAC clocks and released
+ * reset; au1000_enable_mac(dev, 1) forces a reset regardless of that state.
  */
-static int au1000_init(struct net_device *dev)
+static void au1000_init(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	unsigned long flags;
@@ -729,12 +742,12 @@ static int au1000_init(struct net_device *dev)
 
 	wmb(); /* drain writebuffer */
 
-	control = MAC_RX_ENABLE | MAC_TX_ENABLE;
+	control = 0;
 #ifndef CONFIG_CPU_LITTLE_ENDIAN
 	control |= MAC_BIG_ENDIAN;
 #endif
 	if (dev->phydev) {
-		if (dev->phydev->link && (DUPLEX_FULL == dev->phydev->duplex))
+		if (aup->old_link && aup->old_duplex == DUPLEX_FULL)
 			control |= MAC_FULL_DUPLEX;
 		else
 			control |= MAC_DISABLE_RX_OWN;
@@ -744,13 +757,16 @@ static int au1000_init(struct net_device *dev)
 
 	control = au1000_rx_mode(dev, control);
 
+	/* Only use link state acknowledged by au1000_adjust_link(). */
+	if (!dev->phydev || aup->old_link)
+		control |= MAC_RX_ENABLE | MAC_TX_ENABLE;
+
 	writel(control, &aup->mac->control);
 	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
 	wmb(); /* drain writebuffer */
 
 	spin_unlock_irqrestore(&aup->lock, flags);
 	netif_addr_unlock_bh(dev);
-	return 0;
 }
 
 static inline void au1000_update_rx_stats(struct net_device *dev, u32 status)
@@ -916,25 +932,48 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
 	return IRQ_RETVAL(1);
 }
 
+static int au1000_start(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	int ret;
+
+	spin_lock_irqsave(&aup->lock, flags);
+	aup->old_link = 0;
+	aup->old_speed = 0;
+	aup->old_duplex = -1;
+	spin_unlock_irqrestore(&aup->lock, flags);
+
+	/* Restore the MII clocks before starting the MAC or PHY worker. */
+	if (dev->phydev) {
+		ret = phy_init_hw_and_resume(dev->phydev);
+		if (ret) {
+			au1000_reset_mac(dev);
+			return ret;
+		}
+	}
+
+	au1000_init(dev);
+	return 0;
+}
+
 static int au1000_open(struct net_device *dev)
 {
-	int retval;
 	struct au1000_private *aup = netdev_priv(dev);
+	int ret;
 
 	netif_dbg(aup, drv, dev, "open: dev=%p\n", dev);
 
-	retval = request_irq(dev->irq, au1000_interrupt, 0,
-					dev->name, dev);
-	if (retval) {
+	ret = request_irq(dev->irq, au1000_interrupt, 0, dev->name, dev);
+	if (ret) {
 		netdev_err(dev, "unable to get IRQ %d\n", dev->irq);
-		return retval;
+		return ret;
 	}
 
-	retval = au1000_init(dev);
-	if (retval) {
-		netdev_err(dev, "error in au1000_init\n");
+	ret = au1000_start(dev);
+	if (ret) {
 		free_irq(dev->irq, dev);
-		return retval;
+		return ret;
 	}
 
 	if (dev->phydev)
@@ -947,27 +986,34 @@ static int au1000_open(struct net_device *dev)
 	return 0;
 }
 
-static int au1000_close(struct net_device *dev)
+/* The IRQ and TX queue must be quiescent before resetting the rings. */
+static void au1000_stop(struct net_device *dev)
 {
+	struct au1000_private *aup = netdev_priv(dev);
 	unsigned long flags;
-	struct au1000_private *const aup = netdev_priv(dev);
+	bool wait;
 
-	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
+	/* phy_stop() need not deliver a link-down callback. */
+	spin_lock_irqsave(&aup->lock, flags);
+	wait = aup->mac_enabled && au1000_disable_rx_tx(dev);
+	spin_unlock_irqrestore(&aup->lock, flags);
+	if (wait)
+		usleep_range(10000, 11000);
 
 	if (dev->phydev)
 		phy_stop(dev->phydev);
+	au1000_reset_mac(dev);
+}
 
-	spin_lock_irqsave(&aup->lock, flags);
-
-	au1000_reset_mac_unlocked(dev);
-
-	/* stop the device */
-	netif_stop_queue(dev);
+static int au1000_close(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
 
-	spin_unlock_irqrestore(&aup->lock, flags);
+	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
 
-	/* disable the interrupt */
 	free_irq(dev->irq, dev);
+	netif_stop_queue(dev);
+	au1000_stop(dev);
 
 	return 0;
 }
@@ -1311,8 +1357,8 @@ static int au1000_probe(struct platform_device *pdev)
 	dev->watchdog_timeo = ETH_TX_TIMEOUT;
 
 	/*
-	 * The boot code uses the ethernet controller, so reset it to start
-	 * fresh.  au1000_init() expects that the device is in reset state.
+	 * The boot code uses the ethernet controller, so stop it and gate
+	 * its clock until the driver needs it.
 	 */
 	au1000_reset_mac(dev);
 
-- 
2.53.0

