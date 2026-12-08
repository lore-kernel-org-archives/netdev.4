Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691908;
	b=q/BCuwh7lZupi91yoR3hIwpRQgUvKGCovsLQbRmLRfq8n6bAw8/weUYwaveZaUESL3HH
	 rPz3+6rsU0KeVzY583RLzqsahWhak1vFAq6rIJM4h1ELgEsM56rIjZu4+52ilEc8fAifB
	 7BdGldhtehvpilLTyrxbop4x5WdUmexdamXwoEVjki5TRi6tWfrSIdM3e3atMCqVycZHk
	 Z2sXkGE/xyYD9hSJi+9mLrC3tgTYxfBBrlwRQwg/aDqdzsK/bYZPoYI523u0eJzqOxMd8
	 H2qhah/k3KmanrCKCw32u3/nBiVUCZ2Hruw2p4EEyiWWfLoFTg+JoNilpQwx2GdDUVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UQ0rQLU5CPtIaPfpHpw5psHcgHVhvbjyNe16FJKPN4s=;
	b=y0iFpDVoMqjOET51ubbqchbdVj+kH8rFqpzhzgSfcpcikfigVIJEsR0UJr8PovOT4j2g
	 rz23fDegSk+jeJcjIY2/sC6Mfe3app/E+nnHmqACqsCxrv3tJKqjX1b5GOR33UvLzqr6F
	 MNdtOlwE0A7nwQ5DJNRH2UM5KMEwmYItyhADz37BTPplug/yIMvoiubd2pdK6L4XqDAs2
	 0MkgY5WTYCyHWbRh4B+YwEkuUtaZMbpGCxRyl9QqoFSEo3g1UQD5eTqEsMjPuWoc9t8PQ
	 OgLCaPk+FNUoABCS+6FkZaCQNyT1eGo2pVikDAc/QDRGo9tVB73ptJ/Fa3yG9icvTIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KS49mqFE;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51D260A6F5F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51D260A6F5F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KS49mqFE
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4630052c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691907; x=1797296707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQ0rQLU5CPtIaPfpHpw5psHcgHVhvbjyNe16FJKPN4s=;
        b=KS49mqFEnpbUQdOjJt7Sx5zU2hsPJzyLZ+f1gzpM+CVpXYDfN4RCVWuygkYTHA+byH
         tk/BvQXq3Geb9788FqplypsTtz8yIJxg8Qk2pMz3LElOVKRgx5JngGLlzP/VprrBzo2z
         YNhKb8Vt1I5dQwqLnl/iHxdstIAo6iI7YeKj324wIq4NYArt83+WTipfJvcKclq1UnIX
         bBtfXQ65O3kjTSn/dM1QTqSsqcn7glgO228jmLREn4ckdL20SxxqragqipQdtE230Xrm
         h5bi1aEIKG5vOYiUGDbJrw6yJlOxm4n2D/ik77ZPESQdsQQ6ABrpKJuxDq419KmbCDan
         1m5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691907; x=1797296707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UQ0rQLU5CPtIaPfpHpw5psHcgHVhvbjyNe16FJKPN4s=;
        b=dfv4GLn9Vou5aVbP9SRd8ecWlTBoMAqCXMEBX58jE6RRZqWxVWp8/JEM3QzAPU26ih
         CCnU1FERJJqBWgmcNGzeSay/fBOKogiI570HbVcIp54XtlVhBSLThI5atM3uOD5Fw5aj
         Kao4tInAzqE+iuT8ufGCx0shtaa64cs2jpIjcmqAd23fqBGv6bdXKCBl5/qoYqLzyLFz
         X3Oxhd5deE4+m2eD5YK30F+xJB6QgEna7h2H4XGS0fhsDvy+jnrEykyIG4gPA4+cs7t8
         e+NFcepVAdh0K7NPa9N0WsFb03zx9upGS2G65SNKXeQNYROUkXc4JALHKpFi2Be5TdBL
         u8rA==
X-Gm-Message-State: APuU4Z+nU4sL4SpKENoal2ZSnHO1SlyjemNfwHOd2vmeHM/UVOIqP1Yi
	znsN8YIywnW42+z1jSKFIwIzGQDpeekaOHw2FM0cChn+bt1f91Z+TfPoWKugVw==
X-Gm-Gg: AZFdTZfCQIuBzEE8PpJ8jF8OJAJJWBz8zNu4DqP2A38gx6+VAAk9ouVUkl6V4ZwXFJK
	e4Sruiv7JNruoOVv2diILPlUTFGJ2Yi2Gl7K46ZA4hjCz61GsG9g4/87x8R56TjPBxmLPD/Mnct
	UpGSqc9/OPhk1T61mxgX3fl4tMyEzkShFoOCmKxNtGP4QOyOQPmSa1+QPjF970R35fcyHe6OMVn
	uvoeIoNQmEzvMeh2Lb96b5LaIebjJHbM22ABUMcCMrRjVC7o+RChmSFnFwvlT57liXGdC2ciEHd
	PNegT+VinC8TPz3A87KHY8XnNH8bQr0UwigB7OvgXick8Ah4WRaSmm2HAUXORZfTE5cfOfyhX90
	DyRG39EGw3faoq6hZFykRpZAyqabw48XFvwfnnUpsWO4HgHLEkp4hlIrHYWqdImDmjZYvT3HLsn
	oYmTCFW+yJ1Nk9Dff5XxDmnfiyg0oKsUpIJG5a62BY3cBH28EwEAN8JIu0ttWN/ThKLKFEZgWI0
	T3038JKxoWeInIGFEpZg69bUETq1Sun8Q2j5PeoxaUg4EG9sLuUHrgkh/rPmEp7kgdm7FYeO9NU
	aIWiaxdq
X-Received: by 2002:a05:701b:451b:20b0:1b2:46ca:242e with SMTP id a92af1059eb24-1b5d7111527mr12086467c88.14.1796691906426;
        Mon, 07 Dec 2026 17:05:06 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:05:05 -0800 (PST)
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
Subject: [PATCH net v6 09/10] net: au1000: keep the MAC stopped until the PHY link is ready
Date: Mon,  7 Dec 2026 17:04:47 -0800
Message-ID: <20261208010448.2916600-10-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

Stop MAC RX/TX on link-down and synchronously initialize and resume the
PHY on open, before MAC initialization. Clear the acknowledged link
cache on open and keep RX/TX stopped until a link-up callback sets
duplex and enables traffic. Retain the acknowledged link and duplex
settings for watchdog recovery. Preserve the ordering of au1000_init()
before phy_start() so the PHY worker cannot access MDIO or enable traffic
during setup. Wait for RX/TX quiescence after dropping the device lock
in the link-down callback. The PHY lock serializes that wait with PHY
suspend and later link changes.

Code inspection and review identified the related system-sleep ordering,
MDIO alias, and failure recovery issues. Manage PHY power from the MAC
driver so it can stop RX/TX before powering down the PHY, including
when phylib does not deliver a link-down callback. Mark every PHY on
the MAC's MDIO bus as MAC-managed so an unattached alias cannot power
down the physical PHY early or access MDIO after the MAC clock is
gated. Only the attached PHY needs power and reset operations.

During resume, restore PHY configuration and power before restarting
a running interface. Leave a down interface's PHY suspended and defer
initialization and resume to the next open. A failed PHY initialization
or resume can leave the PHY powered with stale suspend bookkeeping.
Invalidate the cached state under the PHY lock and try to suspend the
PHY before gating the MAC, preserving the original error. A failed
system resume leaves the interface detached with its IRQ disabled.
When closing it, skip phy_stop() for an already halted PHY and
reattach the netdev after freeing the IRQ so ifup can retry.

MTX-1 device-PM tests exercised running, down and never-opened
interfaces using pm_test=devices and freeze. With the interface down,
the LAN83C183 BMCR power-down bit stayed set across the cycle and
ifup restored connectivity. On the board, only address 31 bound to
the SMSC driver. The bound-alias and injected PHY error cases were
exercised in the host harness. Platform suspend-to-RAM was not tested.

Fixes: be9dad1f9f26 ("net: phy: suspend phydev when going to HALTED")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/ethernet/amd/au1000_eth.c | 173 +++++++++++++++++++++++---
 1 file changed, 155 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index ec28ed33bf69..8e769e469fd1 100644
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
+static void au1000_disable_rx_tx(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	u32 reg;
@@ -379,6 +381,11 @@ static void au1000_hard_stop(struct net_device *dev)
 	reg &= ~(MAC_RX_ENABLE | MAC_TX_ENABLE);
 	writel(reg, &aup->mac->control);
 	wmb(); /* drain writebuffer */
+}
+
+static void au1000_hard_stop(struct net_device *dev)
+{
+	au1000_disable_rx_tx(dev);
 	mdelay(10);
 }
 
@@ -405,6 +412,7 @@ au1000_adjust_link(struct net_device *dev)
 	u32 reg;
 
 	int status_change = 0;
+	bool wait_for_stop = false;
 
 	BUG_ON(!phydev);
 
@@ -456,7 +464,9 @@ au1000_adjust_link(struct net_device *dev)
 		/* link state changed */
 
 		if (!phydev->link) {
-			/* link went down */
+			/* Stop the MAC before the PHY can remove its clocks. */
+			au1000_disable_rx_tx(dev);
+			wait_for_stop = true;
 			aup->old_speed = 0;
 			aup->old_duplex = -1;
 		}
@@ -467,6 +477,10 @@ au1000_adjust_link(struct net_device *dev)
 
 	spin_unlock_irqrestore(&aup->lock, flags);
 
+	/* phylib holds its PHY lock until this callback returns. */
+	if (wait_for_stop)
+		usleep_range(10000, 11000);
+
 	if (status_change) {
 		if (phydev->link)
 			netdev_info(dev, "link up (%d/%s)\n",
@@ -688,13 +702,11 @@ static const struct ethtool_ops au1000_ethtool_ops = {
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
 static int au1000_init(struct net_device *dev)
 {
@@ -729,12 +741,12 @@ static int au1000_init(struct net_device *dev)
 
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
@@ -744,6 +756,10 @@ static int au1000_init(struct net_device *dev)
 
 	control = au1000_rx_mode(dev, control);
 
+	/* Only use link state acknowledged by au1000_adjust_link(). */
+	if (!dev->phydev || aup->old_link)
+		control |= MAC_RX_ENABLE | MAC_TX_ENABLE;
+
 	writel(control, &aup->mac->control);
 	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
 	wmb(); /* drain writebuffer */
@@ -916,8 +932,24 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
 	return IRQ_RETVAL(1);
 }
 
+static void au1000_suspend_failed_phy(struct net_device *dev)
+{
+	struct phy_device *phydev = dev->phydev;
+	int ret;
+
+	/* Initialization or resume may have powered up the PHY before failing. */
+	mutex_lock(&phydev->lock);
+	phydev->suspended = false;
+	ret = phy_suspend(phydev);
+	mutex_unlock(&phydev->lock);
+	if (ret)
+		netdev_warn(dev, "failed to suspend PHY after setup error: %d\n",
+			    ret);
+}
+
 static int au1000_open(struct net_device *dev)
 {
+	unsigned long flags;
 	int retval;
 	struct au1000_private *aup = netdev_priv(dev);
 
@@ -930,13 +962,24 @@ static int au1000_open(struct net_device *dev)
 		return retval;
 	}
 
-	retval = au1000_init(dev);
-	if (retval) {
-		netdev_err(dev, "error in au1000_init\n");
-		free_irq(dev->irq, dev);
-		return retval;
+	spin_lock_irqsave(&aup->lock, flags);
+	aup->old_link = 0;
+	aup->old_speed = 0;
+	aup->old_duplex = -1;
+	spin_unlock_irqrestore(&aup->lock, flags);
+
+	/* Restore the MII clocks without starting the PHY state machine. */
+	if (dev->phydev) {
+		retval = phy_init_hw(dev->phydev);
+		if (retval)
+			goto err_reset;
+		retval = phy_resume(dev->phydev);
+		if (retval)
+			goto err_reset;
 	}
 
+	au1000_init(dev);
+
 	if (dev->phydev)
 		phy_start(dev->phydev);
 
@@ -945,6 +988,12 @@ static int au1000_open(struct net_device *dev)
 	netif_dbg(aup, drv, dev, "open: Initialization done.\n");
 
 	return 0;
+
+err_reset:
+	au1000_suspend_failed_phy(dev);
+	au1000_reset_mac(dev);
+	free_irq(dev->irq, dev);
+	return retval;
 }
 
 static int au1000_close(struct net_device *dev)
@@ -954,7 +1003,7 @@ static int au1000_close(struct net_device *dev)
 
 	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
 
-	if (dev->phydev)
+	if (dev->phydev && dev->phydev->state != PHY_HALTED)
 		phy_stop(dev->phydev);
 
 	spin_lock_irqsave(&aup->lock, flags);
@@ -969,9 +1018,91 @@ static int au1000_close(struct net_device *dev)
 	/* disable the interrupt */
 	free_irq(dev->irq, dev);
 
+	/* Allow ifdown/ifup to recover a failed system resume. */
+	netif_device_attach(dev);
+
 	return 0;
 }
 
+static int au1000_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	int ret = 0;
+
+	rtnl_lock();
+	if (netif_running(dev)) {
+		if (!netif_device_present(dev))
+			goto out;
+		netif_device_detach(dev);
+		netif_tx_disable(dev);
+		disable_irq(dev->irq);
+		/* Do not depend on phylib delivering a link-down callback. */
+		spin_lock_irqsave(&aup->lock, flags);
+		if (aup->mac_enabled)
+			au1000_disable_rx_tx(dev);
+		spin_unlock_irqrestore(&aup->lock, flags);
+		usleep_range(10000, 11000);
+		if (dev->phydev)
+			phy_stop(dev->phydev);
+	} else if (dev->phydev) {
+		ret = phy_suspend(dev->phydev);
+	}
+
+	/* The final PHY MDIO access may have enabled the MAC clock. */
+	au1000_reset_mac(dev);
+out:
+	rtnl_unlock();
+	return ret;
+}
+
+static int au1000_resume(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	int ret = 0;
+
+	rtnl_lock();
+	if (!netif_running(dev)) {
+		/* Open will restore PHY configuration before starting the MAC. */
+		netif_device_attach(dev);
+		goto out;
+	}
+
+	spin_lock_irqsave(&aup->lock, flags);
+	aup->old_link = 0;
+	aup->old_speed = 0;
+	aup->old_duplex = -1;
+	spin_unlock_irqrestore(&aup->lock, flags);
+
+	if (dev->phydev) {
+		ret = phy_init_hw(dev->phydev);
+		if (ret)
+			goto err_reset;
+		ret = phy_resume(dev->phydev);
+		if (ret)
+			goto err_reset;
+	}
+
+	au1000_init(dev);
+	enable_irq(dev->irq);
+	if (dev->phydev)
+		phy_start(dev->phydev);
+	netif_device_attach(dev);
+	goto out;
+
+err_reset:
+	au1000_suspend_failed_phy(dev);
+	au1000_reset_mac(dev);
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
@@ -1105,6 +1236,7 @@ static int au1000_probe(struct platform_device *pdev)
 	struct au1000_private *aup = NULL;
 	struct au1000_eth_platform_data *pd;
 	struct net_device *dev = NULL;
+	struct phy_device *phydev;
 	struct db_dest *pDB, *pDBfree;
 	int irq, i, err = 0;
 	struct resource *base, *macen, *macdma;
@@ -1267,6 +1399,10 @@ static int au1000_probe(struct platform_device *pdev)
 		goto err_mdiobus_reg;
 	}
 
+	/* Unattached PHYs, including aliases, must not access a gated MAC. */
+	mdiobus_for_each_phy(aup->mii_bus, phydev)
+		phydev->mac_managed_pm = true;
+
 	dev->netdev_ops = &au1000_netdev_ops;
 
 	err = au1000_mii_probe(dev);
@@ -1311,8 +1447,8 @@ static int au1000_probe(struct platform_device *pdev)
 	dev->watchdog_timeo = ETH_TX_TIMEOUT;
 
 	/*
-	 * The boot code uses the ethernet controller, so reset it to start
-	 * fresh.  au1000_init() expects that the device is in reset state.
+	 * The boot code uses the ethernet controller, so stop it and gate
+	 * its clock until the driver needs it.
 	 */
 	au1000_reset_mac(dev);
 
@@ -1417,6 +1553,7 @@ static struct platform_driver au1000_eth_driver = {
 	.remove = au1000_remove,
 	.driver = {
 		.name   = "au1000-eth",
+		.pm = pm_sleep_ptr(&au1000_pm_ops),
 	},
 };
 
-- 
2.53.0

