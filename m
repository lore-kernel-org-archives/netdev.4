Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307518;
	b=UaENcOXwaJyTFAbuptKDQpPIY/JVM2eSRTOs6+HO+5XId3ir/HLij64lOgaKB33j8J60
	 jTT0BBO2ix12wfTNHlzx5j16qrqtpzWGaWN32RTlFD8kg47KV/keEtntq2i38vbuaobX2
	 KF+X2ic+/gUrb8C8I4M20AVpwaXBocxEMDWGK6P71F/jnLC4P7ybk5EL7DV/5I5LR5/bh
	 RHlmpCpgYLWCD+nQCPjFa5AycEf5oQDvKuXen4s4SEsJCo7qKedYy4Ffk20hHgfBN1XDt
	 iajRq6oJehxc+fH+Zvxnle9Q4/Nu6mw3IZ13EIwZMM0/NwWB+FbLTeingGnetiNaJNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r745brXIJp0J2d+PTeaJbMEmNfcfHFWs4siXtn0icfI=;
	b=kKvNSSgHnziu62R6Ae3hsMwyi+ygMUtNpEXX730c0Kxi56oMAWGSkNyrOgTvZLK0Rb35
	 Vzu2y9w679w+wqvIaFBIR67FkvD7E7V3M2rBT0d4X8d1k7phIehLL5DgMEl4FvPYx6bxT
	 LYfC/fywFwQAnLHt5z7eDMiuEd96YSy6erM1cFcoGD5ovIjdm54MTwHnRR4Htl/JznTK+
	 MU48TjqWmH86syffY1Uaf6cSqK4Gamqk372E05bDjbIp4F3D/QKaYDsZ8gI5yrDxcACUK
	 T0Px4zYZXxwr8lkGpEVjXuCEG7fsCsotcAjxZsv86VqsY90VBw75MWuU+kGkg0ELq1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Er7mimWo;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D67D60A381B
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D67D60A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Er7mimWo
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso392687eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307516; x=1797912316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r745brXIJp0J2d+PTeaJbMEmNfcfHFWs4siXtn0icfI=;
        b=Er7mimWoXURAbJ0HkFxSurtWumA/9oqmw6nz9Yob19aKWf6CcLt3dH4l9jIBOtdF9Q
         wHamyOOmpJmnFROh35MTDYtWtzyq1C98Sql2l3GBl+K84CHgf8uT/hSfYNTDVLz2wtmV
         bbFfXBq47OULYXcsY3lsnPmpWAnY6p6Tn+Y5e/qBe0B+2iRsj+DFwyWkMutIaIVf6FUg
         deI7SMkQz1a1xn3d1OPAutnKeI6RXCGnIkH/QMc0Hn7BUtQ6BzFoK3wyBeUkiSrDM6uw
         RSsQNUIGFjUaBEozDHkAM9raZQZY2pwKlgsowO/N28qGE32iHw4hsf4bxMg1JMOgZBgw
         2Wgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307516; x=1797912316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r745brXIJp0J2d+PTeaJbMEmNfcfHFWs4siXtn0icfI=;
        b=S4fkIMFaniJTymOS5ZE8rzFhCAquyQgOemMnYlRK/rdPw1d8OXIHeh7FAEa2QOHH3j
         Ndp53OoTSw/H7RVMwzJEreX+Xd4cgZY1XXlE8L8GKQA95MZVUfkUregK0nYeGxI1YWd6
         z0AKI0wF4aoQQu7iOqAceFmVEpMTIG2hPDc5s+URK/tm6j+63jcRGZoeoSJWP+e2wmii
         p15v/0VaiyfyZy0KvO8XKFsp2zkPpOhhNAziFzW7YAN+SQHyU8Vx/o3N68BGIuLTl5nj
         iWP2z5zQgZaIyDR3qnlr50sxcO5i0AnylrP6IItlE1m7vr1v0W4WdqgChpLjBtq4BYVS
         djag==
X-Gm-Message-State: AB4q+uHtPZcNCk5smc3Gx8O1+t0LeqOwHblpZZo/JgOxR4VELKOcfP22
	WTMTDxESqbtj1kjF4KjWa6X2VJDTLilP4ek5YPNzLSQfc/AyQHAqs7o8H6kEtw==
X-Gm-Gg: AZFdTZdqpEJ7z9lv0emdJdXXd6sxwvvUidl5yl9hM/YIMjWQp3LiNU0mNQMbaTO/c+e
	phvBrC4QbUFIoTYXW+RyW7jJNsGjIK+llbzDueReXnxhWIkHXjdBxI0RBBcVPU16jUcMkcD4roo
	MlUJLgboqeCfRNgNKjlUB9W/6d7ZqH/TQ7rWD627xxUl5VfZ0KsfuTgE7FAB4CeNPgwQVs9Lr1A
	1w8uUXUIdO1UM6UKrecq4RxdGcmuXVQjCIs0f97iwHXoOE0gP/H5jBNc8PQQ4KybdBPM9q/Fsr1
	lRf5AVUiJbY6LwbNzKprnwb8gd4aHIWV9Uu2OiBujHRwuWUH2ZSUWB53609koSz+6X0HFOSMj+v
	0Ay4CEiWrzaytezyYGWKxSCc0eSRc9UpJp3SFRzZPb8/NrS0H9IxhffLA2H3GEZNHM8CkP5qU+K
	CDZYXHzwLqLauRZNdWnjmlNQCkl2m5WQzhpjpbJoszCew0Rm6in1WgrP0yWvucblP42tZta4/LS
	HByBbWrjswm/amY4qAGdhFC+AzTxcPorPYkKFJGD+Hm9WD8J246+JjbVkPOAMSdMJPobDG/TEwR
	P56AA64h
X-Received: by 2002:a05:7300:80d6:b0:366:83dd:46f7 with SMTP id 5a478bee46e88-389fc94be6bmr10175392eec.17.1797307516050;
        Mon, 14 Dec 2026 20:05:16 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:15 -0800 (PST)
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
Subject: [PATCH net v7 09/10] net: au1000: keep the MAC stopped until the PHY link is ready
Date: Mon, 14 Dec 2026 20:04:54 -0800
Message-ID: <20261215040455.33732-10-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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
the PHY resumes. Fixing the reproduced hang requires both the
LAN83C183 recovery delay and the MAC/PHY ordering in this patch.

Initialize and resume the PHY synchronously before setting up the MAC
on open and system resume. Clear the cached link state and leave RX/TX
disabled until the link-up callback programs the duplex mode. Keep the
acknowledged link settings for watchdog recovery. On link-down, wait
for the MAC to stop after restoring local interrupts.

Stop RX/TX explicitly before phy_stop() on close and system suspend,
even if phylib delivers no link-down callback. Manage PHY power from
the MAC driver so that MDIO bus PM cannot power down the PHY first.
Mark all PHYs on this bus as MAC-managed to cover unattached aliases,
but only operate on the attached PHY.

RTNL serializes each PM callback with open and close, but does not span
the sleep interval. Detach even a down interface to block opens until
resume. Record whether suspend disabled the IRQ and cancel the restart
if close frees it. Only restart the MAC and PHY when the IRQ is still
held. Leave a down interface's PHY suspended until the next open.
After a resume failure, keep the device detached with the IRQ masked
until another PM cycle retries setup or close allows a fresh open.

Add phy_init_hw_and_resume() to handle a partial power-up before the
MAC gates its MDIO clock. A reset or resume can power up the PHY before
returning an error. Invalidate the cached suspend state in phylib so
phy_suspend() will retry power-down. Drop the PHY lock first because
the WoL check can take it again through phy_ethtool_get_wol(). Preserve
the original setup error if the suspend attempt also fails.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/ethernet/amd/au1000_eth.c | 189 +++++++++++++++++++++-----
 drivers/net/ethernet/amd/au1000_eth.h |   4 +
 drivers/net/phy/phy_device.c          |  36 +++++
 include/linux/phy.h                   |   1 +
 4 files changed, 196 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index ec28ed33bf69..7aaf2b7f6189 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -31,6 +31,7 @@
 #include <linux/slab.h>
 #include <linux/interrupt.h>
 #include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
 #include <linux/etherdevice.h>
 #include <linux/ethtool.h>
 #include <linux/mii.h>
@@ -39,6 +40,7 @@
 #include <linux/crc32.h>
 #include <linux/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
@@ -368,7 +370,7 @@ static int au1000_mdiobus_reset(struct mii_bus *bus)
 	return 0;
 }
 
-static void au1000_hard_stop(struct net_device *dev)
+static bool au1000_disable_rx_tx(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	u32 reg;
@@ -376,9 +378,18 @@ static void au1000_hard_stop(struct net_device *dev)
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
 
@@ -405,6 +416,7 @@ au1000_adjust_link(struct net_device *dev)
 	u32 reg;
 
 	int status_change = 0;
+	bool wait_for_stop = false;
 
 	BUG_ON(!phydev);
 
@@ -456,7 +468,8 @@ au1000_adjust_link(struct net_device *dev)
 		/* link state changed */
 
 		if (!phydev->link) {
-			/* link went down */
+			/* Stop the MAC before the PHY can remove its clocks. */
+			wait_for_stop = au1000_disable_rx_tx(dev);
 			aup->old_speed = 0;
 			aup->old_duplex = -1;
 		}
@@ -467,6 +480,10 @@ au1000_adjust_link(struct net_device *dev)
 
 	spin_unlock_irqrestore(&aup->lock, flags);
 
+	/* phylib holds its PHY lock until this callback returns. */
+	if (wait_for_stop)
+		usleep_range(10000, 11000);
+
 	if (status_change) {
 		if (phydev->link)
 			netdev_info(dev, "link up (%d/%s)\n",
@@ -688,15 +705,13 @@ static const struct ethtool_ops au1000_ethtool_ops = {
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
@@ -729,12 +744,12 @@ static int au1000_init(struct net_device *dev)
 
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
@@ -744,13 +759,16 @@ static int au1000_init(struct net_device *dev)
 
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
@@ -916,25 +934,48 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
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
@@ -947,31 +988,105 @@ static int au1000_open(struct net_device *dev)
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
+	if (!aup->irq_suspended) {
+		netif_stop_queue(dev);
+		au1000_stop(dev);
+	} else {
+		/* Stay detached during sleep, but allow ifup after a failed resume. */
+		aup->irq_suspended = false;
+		if (!aup->pm_suspended)
+			netif_device_attach(dev);
+	}
 
 	return 0;
 }
 
+static int au1000_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	int ret = 0;
+
+	rtnl_lock();
+	if (netif_running(dev) && !aup->irq_suspended) {
+		netif_device_detach(dev);
+		/* Drain TX after the last IRQ that could wake the queue. */
+		disable_irq(dev->irq);
+		aup->irq_suspended = true;
+		netif_tx_disable(dev);
+		au1000_stop(dev);
+	} else {
+		/* Down or still stopped after a failed resume. */
+		if (dev->phydev)
+			ret = phy_suspend(dev->phydev);
+		au1000_reset_mac(dev);
+		if (ret)
+			goto out;
+
+		/* Block opens until resume, including on a PHY-less MAC. */
+		netif_device_detach(dev);
+	}
+	aup->pm_suspended = true;
+out:
+	rtnl_unlock();
+	return ret;
+}
+
+static int au1000_resume(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	int ret = 0;
+
+	rtnl_lock();
+	aup->pm_suspended = false;
+
+	/* A close during sleep may have freed the IRQ. */
+	if (aup->irq_suspended) {
+		ret = au1000_start(dev);
+		if (ret)
+			goto out;
+
+		enable_irq(dev->irq);
+		aup->irq_suspended = false;
+		if (dev->phydev)
+			phy_start(dev->phydev);
+	}
+
+	netif_device_attach(dev);
+out:
+	rtnl_unlock();
+	return ret;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(au1000_pm_ops, au1000_suspend, au1000_resume);
+
 /*
  * Au1000 transmit routine.
  */
@@ -1105,6 +1220,7 @@ static int au1000_probe(struct platform_device *pdev)
 	struct au1000_private *aup = NULL;
 	struct au1000_eth_platform_data *pd;
 	struct net_device *dev = NULL;
+	struct phy_device *phydev;
 	struct db_dest *pDB, *pDBfree;
 	int irq, i, err = 0;
 	struct resource *base, *macen, *macdma;
@@ -1267,6 +1383,10 @@ static int au1000_probe(struct platform_device *pdev)
 		goto err_mdiobus_reg;
 	}
 
+	/* Unattached PHYs, including aliases, must not access a gated MAC. */
+	mdiobus_for_each_phy(aup->mii_bus, phydev)
+		phydev->mac_managed_pm = true;
+
 	dev->netdev_ops = &au1000_netdev_ops;
 
 	err = au1000_mii_probe(dev);
@@ -1311,8 +1431,8 @@ static int au1000_probe(struct platform_device *pdev)
 	dev->watchdog_timeo = ETH_TX_TIMEOUT;
 
 	/*
-	 * The boot code uses the ethernet controller, so reset it to start
-	 * fresh.  au1000_init() expects that the device is in reset state.
+	 * The boot code uses the ethernet controller, so stop it and gate
+	 * its clock until the driver needs it.
 	 */
 	au1000_reset_mac(dev);
 
@@ -1417,6 +1537,7 @@ static struct platform_driver au1000_eth_driver = {
 	.remove = au1000_remove,
 	.driver = {
 		.name   = "au1000-eth",
+		.pm = pm_sleep_ptr(&au1000_pm_ops),
 	},
 };
 
diff --git a/drivers/net/ethernet/amd/au1000_eth.h b/drivers/net/ethernet/amd/au1000_eth.h
index 2489c2f4fd8a..4e3c1c582a69 100644
--- a/drivers/net/ethernet/amd/au1000_eth.h
+++ b/drivers/net/ethernet/amd/au1000_eth.h
@@ -85,6 +85,10 @@ struct au1000_private {
 				* (req. for mdio)
 				*/
 
+	/* Protected by RTNL. The IRQ stays disabled on resume failure. */
+	bool pm_suspended;
+	bool irq_suspended;
+
 	int old_link;          /* used by au1000_adjust_link */
 	int old_speed;
 	int old_duplex;
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 06c5a8c8cc2a..09fc1c22024f 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -2141,6 +2141,42 @@ int phy_resume(struct phy_device *phydev)
 }
 EXPORT_SYMBOL(phy_resume);
 
+/**
+ * phy_init_hw_and_resume - initialize and resume a stopped PHY
+ * @phydev: PHY device to bring up
+ *
+ * The caller must serialize this with other power transitions and keep
+ * the PHY state machine stopped. On failure, try to suspend the PHY again
+ * before the caller removes access to the MDIO bus.
+ *
+ * Return: Zero on success or the original setup error.
+ */
+int phy_init_hw_and_resume(struct phy_device *phydev)
+{
+	int ret, err;
+
+	ret = phy_init_hw(phydev);
+
+	mutex_lock(&phydev->lock);
+	if (!ret)
+		ret = __phy_resume(phydev);
+	/* Even a failed reset or resume may have powered up the PHY. */
+	if (ret)
+		phydev->suspended = false;
+	mutex_unlock(&phydev->lock);
+
+	if (ret) {
+		/* Checking WoL in phy_suspend() can take phydev->lock. */
+		err = phy_suspend(phydev);
+		if (err)
+			phydev_warn(phydev, "failed to suspend after setup error: %d\n",
+				    err);
+	}
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(phy_init_hw_and_resume);
+
 /**
  * phy_reset_after_clk_enable - perform a PHY reset if needed
  * @phydev: target phy_device struct
diff --git a/include/linux/phy.h b/include/linux/phy.h
index 21afc2082b17..df14467eb62f 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -2190,6 +2190,7 @@ void phy_device_free(struct phy_device *phydev);
 void phy_device_remove(struct phy_device *phydev);
 int phy_get_c45_ids(struct phy_device *phydev);
 int phy_init_hw(struct phy_device *phydev);
+int phy_init_hw_and_resume(struct phy_device *phydev);
 int phy_suspend(struct phy_device *phydev);
 int phy_resume(struct phy_device *phydev);
 int __phy_resume(struct phy_device *phydev);
-- 
2.53.0

