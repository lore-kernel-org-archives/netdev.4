Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750573;
	b=A8hfbSqLKjbcUIWEPqYQPEdyo9LZdsp31/WKmI4D5leAp3QwAesGMzajMo83CKMFPMDr
	 ZmesU1KFbgcMPWCYgSPDNcfEk27mIqsDMX6OemRGauPKpc33srLg7Q3LZGd7SKw1imVqp
	 iUbZHc7DqILE5hKf7HgYjz1HOzDIS0TtZFSjtV+TM4M+RI45g1q0Mb8xCrorXlSjHfb1a
	 SNsv34T2r+LBtxPPsDuDMr5Pg4450frBr/gQ42j+XmC1JXH4SRRmeZ+sRulQZ/2ZLvfzO
	 96couzCu3D5IzW4MvzSZTSuKO8Cu9gE1wv3MkwzcoSs2qFmORnBljLhyiQR2dB9TWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J7OqdV8QfTA9o9omiZqUEcDpo7CNJ1ezWlwW8CsIABc=;
	b=c2YFtZXIKhFKzeHsVcvxC1Fr1HKUSj6DXp4npLTUV1425IMmKMCOROfkYlSQHbzM+Rn1
	 /HA1+qZRSF4mBwFs66IgrKnjjfPnNqtpFvLOoK1qFfz0gDok1PxLsUq0gI9+grBwU0EIx
	 6zjODBRGZ0ypwOyVc14oDZaNRTgdwTRrOcU6fUzSuE9FsEFvK5JmPVG96UtbIjWScNf1F
	 jXyiPVeDWE2ss8Xtt77qoS2kJ7kQ3KefbRdh77Fywm7AuEiZ7ukyqigYsVFFsZryAPPZE
	 W3FbntTSJx3WSrEKoJa7q/L1n+fCTDN9U9r14ehJdjeQrnlDM6uw55mq8rYEVAHKPhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kj8Iq91P;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E289606A688
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E289606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kj8Iq91P
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38af265f23cso18459349eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750572; x=1799355372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J7OqdV8QfTA9o9omiZqUEcDpo7CNJ1ezWlwW8CsIABc=;
        b=Kj8Iq91PxB2JScC3U2H5KBByhvhRGnPOOcAeZl3VVHsCb+YwXXoOWD5a5KqR7YQ7sh
         j8J01eFlSxc0Wr+SxeP+Hv0IOGF2KektyMxwUCg+q0AOSdxKbyqToW2P0pHCkNQBcm1T
         nxryWAmIoXLM6wiClJ7EaN7MS/AvydjYZBPSNrULEKtnB7FhRLQ7kHmPwoxMx74qyNau
         d+SSc6fzga2YpIuWuJcGNoo1cegBDYjAStcTtiPwcSdxy3Fmape+fqj7Z+OTid+dwy7Z
         wQFWISQae4P2WFmF+CqWI5ItWCBFfjdarLR6HIDORbd00KSoLg+JuvFE26C8DlMxMESv
         K+/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750572; x=1799355372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J7OqdV8QfTA9o9omiZqUEcDpo7CNJ1ezWlwW8CsIABc=;
        b=LY+JtdTwELem7msOlnHPZI3oDHiSpW0CljGZ+TFAMZkQEqUWFx7tklPkBREiTSzLtY
         3kfk/ocAe03fxgx7/yT+s0GjZbo3lvPD5mmc7XgL/mHZJbZ1SrfZ2OUspLt6tnA3wamX
         2AB/yTwEaK2lQskaOatZwdgIh9NREDALBnbjgsTMdrZSvegkKnzXf05KHcEzP64CWYiq
         eYZy5q8gvwQMq+ZX+dKdhlDeTytq3IufHnHdTK0SiXHaMzAOxKY9/RQXRKQ+wiUrqly8
         IoQ9nmwL5oibrc4vwIVWZO0+tUZKmsoQiM1o83fkOtileBX0vEZeWKxlkaoasKBTBjS+
         WNLA==
X-Gm-Message-State: AB4q+uFGw5Yqqh12uW0LrXEaYlVMQl8Eko+cScjJfKSSwIHSG/TImd/n
	nR033mD8qsBI7bC50ufk2kmq/pdr75FH9Jk+qpGEJIytY4fs2isGTvMSK9K6eQ==
X-Gm-Gg: AZFdTZe0/+b8XHOsV6SJHvRFQDGQi7Dt5iREe0vL/xpXP4Ve9D62Jn/XrpXV9EEV7D+
	s10SYWJ5LBkQGRfq4a4GNt5VIowZapVywnjC27O4vs5BbwbuE6Nb1eRGDR7SS8JBJfR/DSipCHC
	UYZuZzKytltPjLGFD5hBbxEViPV4p+WZvkGMX8NpKt+A3lZhugIJLOoHeOEhCoSdMFJvkcXxsFa
	6S5BHCoFxpu7DW5bwVlVSe3ODXeNTOU9PMZ8w7kwhhpi4HiMb3lHTPkYm60LZRF4lA7Aa7fzkSG
	7jPNfMfgPglI7sohAM2LTi5SAkEULChtKjpgF4OK9+U0J+4yeWzvtTgQRU4JvgFkjDTZ5QncG/N
	pl2PR0u0TQFF6iSwETF5Sg8P1puiU+Sj3lOLezEVkM0kJwjWF6kIHv8keQq8qv+tVIBl4kP5snw
	GYZe4WS4oBBVt+raTYMj5ke13Lkb8HLYCsU8qBaoj2KC1nw6xnCptg0voEr7nCTw5esNx/aML53
	QR+wWSA247fATDrEAxmkqkDR281WmngS7HBCGeGfvxj0EvxP7IPSjwt9RTyLMXV+YwyMJeEZ9g4
	54KBgiMnBdlorffw/7QGGpZiBUHvwg==
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id 5a478bee46e88-38d013b2501mr42777905eec.17.1798750572028;
        Thu, 31 Dec 2026 12:56:12 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:56:06 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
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
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 13/15] net: au1000: keep the MAC stopped until the PHY link is ready
Date: Thu, 31 Dec 2026 12:55:17 -0800
Message-ID: <20261231205519.1376908-14-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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
close, and the driver enables MAC RX/TX before the PHY resumes.

Resume a suspended PHY before phy_init_hw(). A reset can change the
PHY power state even if it fails, but cannot restore driver resources
such as clocks. Resume first so that an initialization failure can
be unwound with one matching suspend. If resume itself fails, leave
the driver's error handling intact and return the original error.

Only the dynamic search path attaches a PHY, and it uses polling.
Require PHY_POLL so an IRQ cannot restart the halted state machine
during setup. Start link management with phy_start_resumed() after
initializing the MAC so the PHY driver does not resume twice.

Leave RX/TX disabled until the link-up callback programs the duplex
mode. Keep the acknowledged link settings for watchdog recovery.
On link-down, wait for the MAC to stop with local interrupts enabled.

On close, hold the PHY mutex across the disable and the entire
10 ms wait. Otherwise the PHY error worker could observe the
cleared enable bits and suspend the PHY before the wait ends.
Drop the spinlock before sleeping and the PHY mutex before
phy_stop(). Ignore a final link-up in between. This also stops
RX/TX if phy_stop() delivers no link-down callback.

This depends on "net: phy: support MAC-managed PHY startup and suspend",
"net: phy: preserve the link state on a failed status read" and
"net: phy: smsc: wait for LAN83C183 power-down recovery".

The reopen hang was reproduced on the MTX-1. Sashiko AI review
identified the stop race and the IRQ and reset error paths. A host
test reproduced the early suspend during the stop wait. OpenAI
Codex assisted with implementation and testing.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/ethernet/amd/au1000_eth.c | 143 +++++++++++++++++++++++---
 drivers/net/ethernet/amd/au1000_eth.h |   1 +
 2 files changed, 128 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 3ec130d1e47f..b6cac062d16c 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -375,7 +375,7 @@ static int au1000_mdiobus_reset(struct mii_bus *bus)
 	return 0;
 }
 
-static void au1000_hard_stop(struct net_device *dev)
+static bool au1000_disable_rx_tx(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	u32 reg;
@@ -383,9 +383,18 @@ static void au1000_hard_stop(struct net_device *dev)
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
 
@@ -412,11 +421,18 @@ au1000_adjust_link(struct net_device *dev)
 	u32 reg;
 
 	int status_change = 0;
+	bool wait_for_stop = false;
 
 	BUG_ON(!phydev);
 
 	spin_lock_irqsave(&aup->lock, flags);
 
+	/* A final poll can run between the stop wait and phy_stop(). */
+	if (aup->stopping && phydev->link) {
+		spin_unlock_irqrestore(&aup->lock, flags);
+		return;
+	}
+
 	if (phydev->link && (aup->old_speed != phydev->speed)) {
 		/* speed changed */
 
@@ -463,7 +479,8 @@ au1000_adjust_link(struct net_device *dev)
 		/* link state changed */
 
 		if (!phydev->link) {
-			/* link went down */
+			/* Stop the MAC before the PHY can remove its clocks. */
+			wait_for_stop = au1000_disable_rx_tx(dev);
 			aup->old_speed = 0;
 			aup->old_duplex = -1;
 		}
@@ -474,6 +491,10 @@ au1000_adjust_link(struct net_device *dev)
 
 	spin_unlock_irqrestore(&aup->lock, flags);
 
+	/* phylib holds its PHY lock until this callback returns. */
+	if (wait_for_stop)
+		usleep_range(10000, 11000);
+
 	if (status_change) {
 		if (phydev->link)
 			netdev_info(dev, "link up (%d/%s)\n",
@@ -694,7 +715,13 @@ static const struct ethtool_ops au1000_ethtool_ops = {
 
 static u32 au1000_rx_mode(struct net_device *dev, u32 reg);
 
-/* MDIO may already have enabled the MAC. Force a reset on every start. */
+/*
+ * Reset and initialize the interface.
+ *
+ * The PHY must be resumed before initializing the MAC. MDIO accesses
+ * during PHY resume may have already enabled the MAC clocks and released
+ * reset. Force a reset regardless of that state.
+ */
 static void au1000_init(struct net_device *dev, bool restart)
 {
 	struct au1000_private *aup = netdev_priv(dev);
@@ -732,12 +759,12 @@ static void au1000_init(struct net_device *dev, bool restart)
 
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
@@ -747,6 +774,10 @@ static void au1000_init(struct net_device *dev, bool restart)
 
 	control = au1000_rx_mode(dev, control);
 
+	/* Only use link state acknowledged by au1000_adjust_link(). */
+	if (!dev->phydev || aup->old_link)
+		control |= MAC_RX_ENABLE | MAC_TX_ENABLE;
+
 	writel(control, &aup->mac->control);
 	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
 	wmb(); /* drain writebuffer */
@@ -918,25 +949,80 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
 	return IRQ_RETVAL(1);
 }
 
+static int au1000_prepare_phy(struct phy_device *phydev)
+{
+	int ret, err;
+
+	/* An IRQ could queue PHY_HALTED work before phy_start_resumed(). */
+	if (phydev->irq != PHY_POLL)
+		return -EOPNOTSUPP;
+
+	/* Restore driver resources before a reset can clear suspended. */
+	if (phydev->suspended) {
+		ret = phy_resume(phydev);
+		if (ret)
+			return ret;
+	}
+
+	ret = phy_init_hw(phydev);
+	if (ret) {
+		err = phy_suspend_for_pm(phydev);
+		if (err)
+			phydev_warn(phydev, "failed to suspend after setup error: %d\n",
+				    err);
+	}
+
+	return ret;
+}
+
+static int au1000_start(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	int ret;
+
+	spin_lock_irqsave(&aup->lock, flags);
+	aup->stopping = false;
+	aup->old_link = 0;
+	aup->old_speed = 0;
+	aup->old_duplex = -1;
+	spin_unlock_irqrestore(&aup->lock, flags);
+
+	/* Restore the MII clocks before starting the MAC or PHY worker. */
+	if (dev->phydev) {
+		ret = au1000_prepare_phy(dev->phydev);
+		if (ret) {
+			au1000_reset_mac(dev);
+			return ret;
+		}
+	}
+
+	guard(mutex)(&aup->mii_bus->mdio_lock);
+	au1000_init(dev, false);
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
 
-	scoped_guard(mutex, &aup->mii_bus->mdio_lock)
-		au1000_init(dev, false);
+	ret = au1000_start(dev);
+	if (ret) {
+		free_irq(dev->irq, dev);
+		return ret;
+	}
 
 	if (dev->phydev)
-		phy_start(dev->phydev);
+		phy_start_resumed(dev->phydev);
 
 	netif_start_queue(dev);
 
@@ -945,6 +1031,33 @@ static int au1000_open(struct net_device *dev)
 	return 0;
 }
 
+/* The IRQ and TX queue must be quiescent before resetting the rings. */
+static void au1000_stop(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	struct phy_device *phydev = dev->phydev;
+	unsigned long flags;
+	bool wait;
+
+	if (phydev) {
+		/* phy_stop() need not deliver a link-down callback. Serialize
+		 * the whole stop with adjust_link() so PHY_ERROR cannot
+		 * suspend the PHY while the MAC is still stopping.
+		 */
+		mutex_lock(&phydev->lock);
+		spin_lock_irqsave(&aup->lock, flags);
+		aup->stopping = true;
+		wait = aup->mac_enabled && au1000_disable_rx_tx(dev);
+		spin_unlock_irqrestore(&aup->lock, flags);
+		if (wait)
+			usleep_range(10000, 11000);
+		mutex_unlock(&phydev->lock);
+
+		phy_stop(phydev);
+	}
+	au1000_reset_mac(dev);
+}
+
 static int au1000_close(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
@@ -954,9 +1067,7 @@ static int au1000_close(struct net_device *dev)
 	netdev_work_cancel(dev, AU1000_WORK_TX_TIMEOUT);
 	free_irq(dev->irq, dev);
 	netif_stop_queue(dev);
-	if (dev->phydev)
-		phy_stop(dev->phydev);
-	au1000_reset_mac(dev);
+	au1000_stop(dev);
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/amd/au1000_eth.h b/drivers/net/ethernet/amd/au1000_eth.h
index 2489c2f4fd8a..bf384756707c 100644
--- a/drivers/net/ethernet/amd/au1000_eth.h
+++ b/drivers/net/ethernet/amd/au1000_eth.h
@@ -88,6 +88,7 @@ struct au1000_private {
 	int old_link;          /* used by au1000_adjust_link */
 	int old_speed;
 	int old_duplex;
+	bool stopping;
 
 	struct mii_bus *mii_bus;
 
-- 
2.53.0

