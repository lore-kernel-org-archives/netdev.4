Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673173;
	b=3sn5JEQxK4c/K2qkdkIqqLt8PiYxWWA0d7OepcaSwOzCicVJB7ML9cnUIzlwN3N4gpp6
	 gDbXjFMe1EBafHItAXOf9+vsQHLuaS9kpveoeelhDBZC+TuWSXFca/LRhIqpFqFOVBTln
	 1uFvyRgVnWsmKlBYTymA7y93uJeNB5ydAN4SRdqX5vxqGhX5DLl++ZYD5CE7busdXuaNu
	 6e3abb1arTIucwCR52TuKOhqfmUWD9kojLzrg5P9U8IYY5TqH1qoDVgCzG4HTPW0b9Xhz
	 VXEs+tR5dAmbNHaW8wCqyLGojXGfa3aAltMUCIdUypwTlnWrNZ9CQ2lGzZsj9YUW++Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673173;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=pNKOadJ4Nr2V+U5GHaXjumHmsuz0CVXKdLcy7UrvOuE=;
	b=n3P20I3W0U/6Wsu+oTk32FNfvG9GQ9QEBdJt3bWmwR+uT5aKbTknelF7vCl3ferUHjDy
	 a2Zz0VoQBzbGROrITd/MevwZOj0tpdIsUu9jlq/xn7a5POUVQPzzma2EdL0Q7W7yoi7O3
	 cvi6XHkrDNPpHSqizhjnx6+iX8Kb2yUjTQAXkoanxn4AmkajBuWRHBy20SwLb+wAMKLVN
	 Q2YPK6VVEqm61/1LELBGF5fS9mOSu6ByugAlRm1LJOQmppUIF/W5R4TX1j5wb/RKq85cS
	 +yR4XUwVcKxeY2hE9lxpV0oAkaV4PSJietemMtzx4QchENyst7UV8gWewddcTuR7suA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIlnmz3K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29B0606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIlnmz3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2171F000DA;
	Wed, 30 Dec 2026 23:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673172;
	bh=pNKOadJ4Nr2V+U5GHaXjumHmsuz0CVXKdLcy7UrvOuE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FIlnmz3KTK5MxfWg3Oj85T8vP8a5MTa7ZjO3b5mFyPooYwKUfIKvljr9mhlUnWl7G
	 gtx8Wx+dXj8FzblCTVglEchdteD4h6VBG7JkYPhkKjaYb9C4l6kNMP28xCGf/3W9j+
	 Y59vnMHBTQEHVE98dPf69iVQKVw7sc2q89orcWTLmHJPHU9vEWsJ9bcS4TQgQL4ZAb
	 SIAo+pvdclUC0iq+YqKVbzW6rrqV8pHCfsXUgc8V/12smbvONQb/VdKtx1AQVJiVyZ
	 tHoVCllelWZkQ6rwiJ5gzGW3qqXyU60XFU0p2QoZdnHCWbYIjvJN6yfkiHOZuLOmuT
	 ZKXNIQYHhnbog==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 00:26:04 +0100
Subject: [PATCH net-next v13 01/14] net: ethernet: cortina: Keep shared
 free queue parent-owned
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
Message-Id: <20261231-gemini-ethernet-fixes-3-v13-1-b94cbc2739db@kernel.org>
References: <20261231-gemini-ethernet-fixes-3-v13-0-b94cbc2739db@kernel.org>
In-Reply-To: <20261231-gemini-ethernet-fixes-3-v13-0-b94cbc2739db@kernel.org>
To: Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Myeonghun Pak <mhun512@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

The software free queue is shared by both Ethernet ports, but teardown is
not ordered around that ownership. On parent unbind or module unload, the
parent remove callback runs before devres depopulates the child devices. It
therefore destroys the queue while both child netdevs are still registered
and can be doing DMA. Devres then removes each child, and both child remove
callbacks destroy the same queue again, resulting in up to three cleanup
attempts.

Removal before the first interface has been opened is broken as well. The
shared block initialization assigns a nonzero queue order, but allocation
is deferred until open. Cleanup consequently derives a nonzero page count
and dereferences the NULL queue ring.

Depopulate both port devices before cleaning up the queue, and perform that
cleanup only from the parent. Disable the free-queue interrupt after the
managed handlers have drained, since its threaded handler can re-enable it.
Guard cleanup for paths where no queue was allocated.

Hold parent-managed enables on the port clocks across child removal, IRQ
draining and shared queue cleanup, so teardown never relies on clocks
already released by the children.

Port 1 owns the shared refill interrupt, so prevent the children from being
unbound independently. Unregister each netdev before detaching its PHY so
ndo_stop can still access netdev->phydev.

Reported-by: Myeonghun Pak <mhun512@gmail.com>
Closes: https://lore.kernel.org/netdev/20260917192835.58126-1-mhun512@gmail.com/
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 41 ++++++++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 29d94be68701..8f65097e284c 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -1004,6 +1004,9 @@ static void geth_cleanup_freeq(struct gemini_ethernet *geth)
 	unsigned int pages = len >> fpp_order;
 	unsigned int pn;
 
+	if (!geth->freeq_ring)
+		return;
+
 	writew(readw(geth->base + GLOBAL_SWFQ_RWPTR_REG),
 	       geth->base + GLOBAL_SWFQ_RWPTR_REG + 2);
 	writel(0, geth->base + GLOBAL_SW_FREEQ_BASE_SIZE_REG);
@@ -2387,11 +2390,9 @@ static irqreturn_t gemini_port_irq(int irq, void *data)
 static void gemini_port_remove(struct gemini_ethernet_port *port)
 {
 	if (port->netdev) {
-		phy_disconnect(port->netdev->phydev);
 		unregister_netdev(port->netdev);
+		phy_disconnect(port->netdev->phydev);
 	}
-
-	geth_cleanup_freeq(port->geth);
 }
 
 static void gemini_ethernet_init(struct gemini_ethernet *geth)
@@ -2625,17 +2626,25 @@ static struct platform_driver gemini_ethernet_port_driver = {
 	.driver = {
 		.name = "gemini-ethernet-port",
 		.of_match_table = gemini_ethernet_port_of_match,
+		.suppress_bind_attrs = true,
 	},
 	.probe = gemini_ethernet_port_probe,
 	.remove = gemini_ethernet_port_remove,
 };
 
+static void gemini_ethernet_disable_clk(void *data)
+{
+	clk_disable_unprepare(data);
+}
+
 static int gemini_ethernet_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct gemini_ethernet *geth;
 	unsigned int retry = 5;
+	unsigned int clocks = 0;
 	u32 val;
+	int ret;
 
 	/* Global registers */
 	geth = devm_kzalloc_obj(dev, *geth);
@@ -2646,6 +2655,30 @@ static int gemini_ethernet_probe(struct platform_device *pdev)
 		return PTR_ERR(geth->base);
 	geth->dev = dev;
 
+	/* Keep both port clocks enabled until the shared queue is torn down. */
+	for_each_available_child_of_node_scoped(dev->of_node, child) {
+		struct clk *clk;
+
+		if (!of_device_is_compatible(child, "cortina,gemini-ethernet-port"))
+			continue;
+
+		clk = devm_get_clk_from_child(dev, child, "PCLK");
+		if (IS_ERR(clk))
+			return dev_err_probe(dev, PTR_ERR(clk),
+					     "failed to get port clock\n");
+
+		ret = clk_prepare_enable(clk);
+		if (ret)
+			return ret;
+		ret = devm_add_action_or_reset(dev, gemini_ethernet_disable_clk,
+					       clk);
+		if (ret)
+			return ret;
+		clocks++;
+	}
+	if (!clocks)
+		return -ENODEV;
+
 	/* Wait for ports to stabilize */
 	do {
 		udelay(2);
@@ -2673,6 +2706,8 @@ static void gemini_ethernet_remove(struct platform_device *pdev)
 {
 	struct gemini_ethernet *geth = platform_get_drvdata(pdev);
 
+	devm_of_platform_depopulate(&pdev->dev);
+	writel(0, geth->base + GLOBAL_INTERRUPT_ENABLE_4_REG);
 	geth_cleanup_freeq(geth);
 	geth->initialized = false;
 }

-- 
2.98.0

