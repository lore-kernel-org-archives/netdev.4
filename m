Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122072;
	b=Xd6MDS10PkUQLUSqyrAE4GI0xuCLSWXOKFl1F35XNgAXPK9ShNP6hQetzS/pDIdoEbIV
	 +7rxjrLTubGu6n3sVM11ovU7NrOFMYo58kGl7M6xJsgWSsG7xe6HuvGVUlB1HKFbEAo2l
	 bglgVdOKPD0UnKVJONdtdGFE7mkE7lM3r9+hDoLYHltHGrGswVW4+/8jSjK98OXdgG97X
	 LtXUVNSQm5t38qFRhlBRVNG0qvwVp5qNQVX+ZgqQns2YTKSOTAAPeTNa9PpoC71ACgAqi
	 PAgsu0hWVFl54w7CgmK3TMch0/kHHVlqI+pzPZ+klqcUY0YzPWKuc0ntTGwu0lTTzMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122072;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=OT7grGGGGbHXt3CqvzAU2/8tUW1tq0ZVv/6l7qbDv14=;
	b=4Vu4NW4eZyEgdVwn7b4ZzYC+MZ0fq9IC6xG1DCShmB6Dk8+SoTpaIB2bWxZcpZCDJsx+
	 i/3edEUQrP0pChxWsIRGDnIW+vOaAMZ1uCNXjRbexcTP9o2JBn9c57/fBAXFRAYZUeHa7
	 WjHWSFSTSClUiEonNnPwY4sOcacCV7kBLPj94Seenq0jg0hvoKlEEWVlrfFz8q8mKmRts
	 tIHJECy1pEuXc9pc8knYK+ZdQZDKiGLwZUiJ2HOe/bhu4dG4j6z8onN1OLwyFqnCzo6vC
	 Q2KUcoaaALNRMoFf2r5DZNM/1jpbCWlAaS0lmR2ruxl2o72jEhNjaaocoBHnlpPCCSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4Sxy0k9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D96606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4Sxy0k9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7381F00936;
	Sun, 13 Dec 2026 00:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122072;
	bh=OT7grGGGGbHXt3CqvzAU2/8tUW1tq0ZVv/6l7qbDv14=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=K4Sxy0k9SuzSif6TKvUfe2WZ0ivuUbBrkXt5oL/GuwglB6E8tYx6KdqfjjdecyVM3
	 LuHzjJBrCIccqwaLjKmugHUFLOkgsEyAKbYKzMy4USaYYGbhqpE6yyGZsrabKjyC45
	 OwuXVTzhhNaNKymyuS/Mvw4uQzjUwP2rWdTL7GwkcRSOnzK2hoh2Cw9+7qfBhDXD8i
	 lxOEGMK59pqdbGPX2B4W7FFv3hPZA2i2+7p+a0WztDrGiGYZkKPYPKim3jrIyUlK1Y
	 RLVe5iGh++xRjxRGr4V16qua6cALK2BqzbT+liEikyAKHAb56niCBOrQSqwV528sCX
	 8Kw1CodNXj0cw==
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 01:34:21 +0100
Subject: [PATCH net-next v11 02/14] net: ethernet: cortina: Keep ports
 bound for shared IRQ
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
Message-Id: <20261213-gemini-ethernet-fixes-3-v11-2-ecc01681f695@kernel.org>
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

The software free queue interrupt is routed through port 1 even on
boards which only connect a PHY to port 0. Since PHY setup was moved
into probe, the PHY-less port fails to bind and releases the threaded
handler needed by the shared queue.

Publishing the port before PHY setup also leaves a dangling parent pointer
when probe fails and devres frees the netdev private data. Opening the
sibling can then dereference freed memory.

Keep children bound as IRQ-only ports when no PHY is described or when PHY
setup or netdev registration fails permanently, so an unusable interface
does not disable its sibling. Disconnect any attached PHY after
registration failure. Continue to propagate deferred-probe and mandatory
resource errors.

Resolve referenced PHYs explicitly and apply the driver core deferred-probe
policy while waiting for them. Once that policy expires, retain the port
IRQ-only instead of indefinitely blocking its healthy sibling.
Preserve fixed-link registration and PHY connection errors, and release
fixed links on probe failure or removal. This avoids permanently binding
a port IRQ-only just because its MDIO bus has not probed yet.

Publish each prepared port under RTNL, but defer netdev registration until
both ports are published and shared hardware initialization is complete.
This prevents userspace or DSA from opening a visible but unusable netdev.
Initialize RX ring sizing before publication and handle removal of pending,
unregistered netdevs. Registration failure leaves that port IRQ-only.

Keep shared hardware initialization parent-owned across individual child
removal so recreating one child cannot reset a live sibling. Mask
firmware interrupt state before child IRQ handlers are registered, and
use the allocated ring rather than an order sentinel to decide whether
the queue still needs initial setup.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 191 +++++++++++++++++++++++++++-------
 1 file changed, 151 insertions(+), 40 deletions(-)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 8f65097e284c..0dd58e63c171 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/net.h>
 #include <linux/platform_device.h>
+#include <linux/device/driver.h>
 #include <linux/spinlock.h>
 #include <linux/slab.h>
 #include <linux/dma-mapping.h>
@@ -25,6 +26,7 @@
 #include <linux/interrupt.h>
 #include <linux/reset.h>
 #include <linux/clk.h>
+#include <linux/rtnetlink.h>
 #include <linux/of.h>
 #include <linux/of_mdio.h>
 #include <linux/of_net.h>
@@ -155,6 +157,7 @@ struct gemini_ethernet_port {
 struct gemini_ethernet {
 	struct device *dev;
 	void __iomem *base;
+	/* Protected by RTNL. */
 	struct gemini_ethernet_port *port0;
 	struct gemini_ethernet_port *port1;
 	bool initialized;
@@ -359,18 +362,51 @@ static void gmac_adjust_link(struct net_device *netdev)
 	gmac_enable_tx_rx(netdev);
 }
 
+static void gmac_deregister_fixed_link(void *data)
+{
+	of_phy_deregister_fixed_link(data);
+}
+
 static int gmac_setup_phy(struct net_device *netdev)
 {
 	struct gemini_ethernet_port *port = netdev_priv(netdev);
 	union gmac_status status = { .bits32 = 0 };
 	struct device *dev = port->dev;
+	struct device_node *phy_np;
+	phy_interface_t interface;
 	struct phy_device *phy;
+	int ret;
+
+	ret = of_get_phy_mode(dev->of_node, &interface);
+	if (ret)
+		return ret;
+
+	if (of_phy_is_fixed_link(dev->of_node)) {
+		ret = of_phy_register_fixed_link(dev->of_node);
+		if (ret)
+			return ret;
 
-	phy = of_phy_get_and_connect(netdev,
-				     dev->of_node,
-				     gmac_adjust_link);
+		ret = devm_add_action_or_reset(dev, gmac_deregister_fixed_link,
+					       dev->of_node);
+		if (ret)
+			return ret;
+
+		phy_np = of_node_get(dev->of_node);
+	} else {
+		phy_np = of_parse_phandle(dev->of_node, "phy-handle", 0);
+		if (!phy_np)
+			return -ENODEV;
+	}
+
+	phy = of_phy_find_device(phy_np);
+	of_node_put(phy_np);
 	if (!phy)
-		return -ENODEV;
+		return driver_deferred_probe_check_state(dev);
+
+	ret = phy_connect_direct(netdev, phy, gmac_adjust_link, interface);
+	put_device(&phy->mdio.dev);
+	if (ret)
+		return ret;
 	netdev->phydev = phy;
 
 	phy_set_max_speed(phy, SPEED_1000);
@@ -531,7 +567,6 @@ static int gmac_init(struct net_device *netdev)
 	writel(sw_weigh.bits32,
 	       port->dma_base + GMAC_TX_WEIGHTING_CTRL_1_REG);
 
-	port->rxq_order = DEFAULT_GMAC_RXQ_ORDER;
 	port->txq_order = DEFAULT_GMAC_TXQ_ORDER;
 	port->rx_coalesce_nsecs = DEFAULT_RX_COALESCE_NSECS;
 
@@ -1051,10 +1086,17 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 	u32 en;
 	int ret;
 
+	ASSERT_RTNL();
+
+	/* The software free queue interrupt is routed through port 1. */
+	if (!geth->initialized || !geth->port0 || !geth->port1)
+		return -ENODEV;
+
 	if (netdev->dev_id == 0)
-		other_netdev = geth->port1->netdev;
+		other_port = geth->port1;
 	else
-		other_netdev = geth->port0->netdev;
+		other_port = geth->port0;
+	other_netdev = other_port ? other_port->netdev : NULL;
 
 	if (other_netdev && netif_running(other_netdev))
 		return -EBUSY;
@@ -1065,7 +1107,6 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 		   new_size,
 		   port->rxq_order);
 	if (other_netdev) {
-		other_port = netdev_priv(other_netdev);
 		new_size += 1 << (other_port->rxq_order + 1);
 		netdev_dbg(other_netdev, "port %d size: %d order %d\n",
 			   other_netdev->dev_id,
@@ -1076,7 +1117,7 @@ static int geth_resize_freeq(struct gemini_ethernet_port *port)
 	new_order = min(15, ilog2(new_size - 1) + 1);
 	dev_dbg(geth->dev, "set shared queue to size %d order %d\n",
 		new_size, new_order);
-	if (geth->freeq_order == new_order)
+	if (geth->freeq_ring && geth->freeq_order == new_order)
 		return 0;
 
 	spin_lock_irqsave(&geth->irq_lock, flags);
@@ -2387,29 +2428,52 @@ static irqreturn_t gemini_port_irq(int irq, void *data)
 	return ret;
 }
 
+static void gemini_port_clear(struct gemini_ethernet_port *port)
+{
+	struct gemini_ethernet *geth = port->geth;
+
+	ASSERT_RTNL();
+
+	if (!port->id && geth->port0 == port)
+		geth->port0 = NULL;
+	else if (port->id && geth->port1 == port)
+		geth->port1 = NULL;
+	else
+		return;
+}
+
+static void gemini_ethernet_disable_irqs(struct gemini_ethernet *geth)
+{
+	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_0_REG);
+	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_1_REG);
+	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_2_REG);
+	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_3_REG);
+	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);
+}
+
 static void gemini_port_remove(struct gemini_ethernet_port *port)
 {
-	if (port->netdev) {
-		unregister_netdev(port->netdev);
+	rtnl_lock();
+	gemini_port_clear(port);
+	if (port->netdev && port->netdev->reg_state == NETREG_REGISTERED)
+		unregister_netdevice(port->netdev);
+	rtnl_unlock();
+
+	if (port->netdev)
 		phy_disconnect(port->netdev->phydev);
-	}
 }
 
 static void gemini_ethernet_init(struct gemini_ethernet *geth)
 {
+	ASSERT_RTNL();
+
 	/* Only do this once both ports are online */
 	if (geth->initialized)
 		return;
-	if (geth->port0 && geth->port1)
-		geth->initialized = true;
-	else
+	if (!geth->port0 || !geth->port1)
 		return;
 
-	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_0_REG);
-	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_1_REG);
-	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_2_REG);
-	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_3_REG);
-	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);
+	gemini_ethernet_disable_irqs(geth);
 
 	/* Interrupt config:
 	 *
@@ -2441,10 +2505,44 @@ static void gemini_ethernet_init(struct gemini_ethernet *geth)
 	writel(0, geth->base + GLOBAL_HWFQ_RWPTR_REG);
 
 	geth->freeq_frag_order = DEFAULT_RX_BUF_ORDER;
-	/* This makes the queue resize on probe() so that we
-	 * set up and enable the queue IRQ. FIXME: fragile.
-	 */
-	geth->freeq_order = 1;
+	geth->initialized = true;
+}
+
+static void gemini_port_register(struct gemini_ethernet_port *port)
+{
+	struct net_device *netdev = port->netdev;
+	int ret;
+
+	ASSERT_RTNL();
+
+	if (!netdev || netdev->reg_state != NETREG_UNINITIALIZED)
+		return;
+
+	ret = register_netdevice(netdev);
+	if (!ret)
+		return;
+
+	phy_disconnect(netdev->phydev);
+	port->netdev = NULL;
+	dev_err(port->dev, "netdev registration failed: %d; keeping IRQ-only port\n",
+		ret);
+}
+
+static void gemini_port_publish(struct gemini_ethernet_port *port)
+{
+	struct gemini_ethernet *geth = port->geth;
+
+	ASSERT_RTNL();
+
+	if (!port->id)
+		geth->port0 = port;
+	else
+		geth->port1 = port;
+	gemini_ethernet_init(geth);
+	if (geth->initialized && geth->port0 && geth->port1) {
+		gemini_port_register(geth->port0);
+		gemini_port_register(geth->port1);
+	}
 }
 
 static void gemini_port_save_mac_addr(struct gemini_ethernet_port *port)
@@ -2496,6 +2594,7 @@ static int gemini_ethernet_port_probe(struct platform_device *pdev)
 	port->geth = geth;
 	port->dev = dev;
 	port->msg_enable = netif_msg_init(debug, DEFAULT_MSG_ENABLE);
+	port->rxq_order = DEFAULT_GMAC_RXQ_ORDER;
 
 	/* DMA memory */
 	port->dma_base = devm_platform_get_and_ioremap_resource(pdev, 0, NULL);
@@ -2534,15 +2633,6 @@ static int gemini_ethernet_port_probe(struct platform_device *pdev)
 	reset_control_reset(port->reset);
 	usleep_range(100, 500);
 
-	/* Assign pointer in the main state container */
-	if (!id)
-		geth->port0 = port;
-	else
-		geth->port1 = port;
-
-	/* This will just be done once both ports are up and reset */
-	gemini_ethernet_init(geth);
-
 	platform_set_drvdata(pdev, port);
 
 	/* Set up and register the netdev */
@@ -2593,18 +2683,33 @@ static int gemini_ethernet_port_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	if (!of_property_present(np, "phy-handle") &&
+	    !of_phy_is_fixed_link(np)) {
+		dev_info(dev, "no PHY\n");
+		goto irq_only;
+	}
+
 	ret = gmac_setup_phy(netdev);
 	if (ret) {
-		netdev_err(netdev,
-			   "PHY init failed\n");
-		return ret;
+		dev_err_probe(dev, ret, "PHY init failed\n");
+		if (ret == -EPROBE_DEFER)
+			return ret;
+		goto irq_only;
 	}
 
-	ret = register_netdev(netdev);
-	if (ret)
-		return ret;
+	rtnl_lock();
+	gemini_port_publish(port);
+	rtnl_unlock();
 
 	return 0;
+
+irq_only:
+	dev_info(dev, "keeping port for shared IRQ\n");
+	port->netdev = NULL;
+	rtnl_lock();
+	gemini_port_publish(port);
+	rtnl_unlock();
+	return 0;
 }
 
 static void gemini_ethernet_port_remove(struct platform_device *pdev)
@@ -2695,6 +2800,9 @@ static int gemini_ethernet_probe(struct platform_device *pdev)
 	spin_lock_init(&geth->irq_lock);
 	spin_lock_init(&geth->freeq_lock);
 
+	/* Quiesce firmware state before child IRQ handlers are registered. */
+	gemini_ethernet_disable_irqs(geth);
+
 	/* The children will use this */
 	platform_set_drvdata(pdev, geth);
 
@@ -2706,10 +2814,13 @@ static void gemini_ethernet_remove(struct platform_device *pdev)
 {
 	struct gemini_ethernet *geth = platform_get_drvdata(pdev);
 
+	rtnl_lock();
+	geth->initialized = false;
+	rtnl_unlock();
+
 	devm_of_platform_depopulate(&pdev->dev);
 	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);
 	geth_cleanup_freeq(geth);
-	geth->initialized = false;
 }
 
 static const struct of_device_id gemini_ethernet_of_match[] = {

-- 
2.56.1

