Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079459;
	b=BdVUdsCR17rmLM00pbXg7FwthLQiKxa2rKx84SC7SCQlDayP1u3vxNWGCgAR+k/vvLF2
	 OGV6JIShDphctEb0kjShW8LIWOySINWrDnlyF4b5B/G+bdw6v6H9YjlHoQOrE71gZ3jr3
	 gckCcxuyNw2EfjOrUGeI63/BzgOWRtn5gTnrU8XqdMfVJdpJel9oopkw1I4AQhMvHFRGt
	 tsqM9Bl7Jyw3tCCFGkEJLaeBM50zw+VjbHRJFgxejUyTOhCIFGTFkmEq8r40LoFqy8I5C
	 bUAn+cbLJo1dsbjQUZqvz7U4MFuLQWh2Qq0hr9/34It4D6hu10V/GlUNc7k7PcIYQGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079459;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zIM3vyT5118q1IiHHyUCN69NnLRQa+LDyvO7QN66+gA=;
	b=o/bax5GHG13cN2jCpuZ+Wb2XecPs6h2H0ECzRYW993j2FZh9jP0rwtcw+R2BoI+Ihe9m
	 LgZVr2nL13jGr+8DyLQaei/xSgei5KlmLIEC6c8HBEnB7KsluqiMKNJoiDx4DT5VrKnq1
	 mDWoXe/pm/Zh1ZY9vTV7bo2uRfAN6VIK6FlYHZ5chVQdq+OoUYbMcdhZJE8zv425ELS0r
	 U3gLbmI7xuy7A4LLOddc0+aYxtLIh0M3ev0b9YUgipkzGfOiqsVVUE1iEvFohq8C+ujIG
	 asuciz2TG4sqGQjid1wmi8PGSPZZz3orLuGFjYlbJAyruC1Kudrmw7fA+uSXysRduig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKWH5wpE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23064606A32E
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 22:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKWH5wpE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079458;
	b=qPZOOYL6YE/xsLdolZFkwfU8RuZG0gzw6v7ht6Rf7IS9OSnIKompcOBxe/cJqEyzk6uf
	 d8SsAdne4xQ70/XwJ7g6bEypMEQ3zn70mLbhhxYFU7ht3KC6BilqapOVSfXugUvC91bhc
	 aVj7tX/b44M3Jf5P1GWA1wDZ7sBI4kPcFd2dihakoXT+gua2LZFgG3pZSTGMGblEHHKay
	 UFIVjFbxmGYLMSoAxTVE1AVeVlHdhqbDF6rbl7yOnR7e6s8EneCoAgi8bib4XtMUjslrA
	 LMY5hsXgE1nj/MScPUX16c5RnIK3ngqc8WLKc/6O7YNyyO3ieFpwnewLQ+D8zKxjlKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079458;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zIM3vyT5118q1IiHHyUCN69NnLRQa+LDyvO7QN66+gA=;
	b=vXJAKKmABfAWrRW2vQaJtp5NWr0duqc4/PkZN4ML0HzQhuNiKBoO/lRIxrw0o+qx7wJQ
	 RrSU26yqYU8kqPeFy/rX6IVeQnlidhqtBV4yKH2FDgcVPOzdeAklvzkRTBu+N0Xsynau8
	 k/U6Y+791a901RG3Cym0SKHE7gmHbqKKCMZqxyW6vBmS/lE9RGa7/tnTZWAVQz/4lvetI
	 hgfAOYMIXEXrY2yB71Lr7GnV4rGv0veAH7ovv05N5+fPAHWV7Yi9WtgRZXyhj+Dlexww/
	 i6X0pq2+I7FncKy/HyflUcd6mx7tmhExWsOsOLlIE5VsZRfJNSlDk8DVX8/Xto2eDqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 747951F00926;
	Mon, 30 Nov 2026 22:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079458;
	bh=zIM3vyT5118q1IiHHyUCN69NnLRQa+LDyvO7QN66+gA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lKWH5wpEQgeeyvo8ohJY5IzENGn71i26RxQ5wXsQjuFJ1DwMEwBO/g2BE2iV90SBF
	 zBHHrxpVWy/9L/dFf3VIrbi02WQRoRejFsF7LmlBAfCLewCn+IB811bzTrq0L7rUDG
	 JrPBs6/DaNA3Qk/Nly7NxsmtVazEkJnPSlWfT6XeSDyU27nJZpNxNuaKlFAitE0Mnq
	 JVBnkjtu3cCe6VD6D47gwEZ208aTrlYUI3xIADzTwErZ36kIHMNJgZC+/rOSBqUzjZ
	 I85QELJ0rp2KcHCQ+SJm455r475v+0EGe+8TAp/k7fa9tAEHQJBXoIFJ/vyIGPHmkP
	 /1Du9Br9GKIrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 016634EAAB;
	Mon, 30 Nov 2026 22:57:28 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:57:25 +0400
Subject: [PATCH net] net: cirrus: ep93xx: fix the probe error path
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
Message-Id: <20261201-s2p-v04-v1-1-23946f9466c9@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSwrCQBAFrxLe2oHpJvi7irgw44u2izFMJ0EIu
 XtGXVZR1AJnMTrOzYLC2dzeuYLsGqTnLT8Y7F4ZGnUvoqfgOoQ5tiFJy9QL40GPqPVQ2Nvnd7o
 gc8T1L33qXkzj94F13QAAha4xcAAAAA==
X-Change-ID: 20261129-s2p-v04-c14ecf1e0728
To: Hartley Sweeten <hsweeten@visionengravers.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Jeff Garzik <jeff@garzik.org>, Lennert Buytenhek <buytenh@wantstofly.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Vinod Koul <vkoul@kernel.org>, Nikita Shubin <nikita.shubin@maquefel.me>, 
 Arnd Bergmann <arnd@arndb.de>, netdev@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079447; l=3491;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=yIs6h82xWHPYHlSNlaGWXQZqFI/Ddq4LG0RvPz7Lh8I=;
 b=e50KUQepIyoF94y3GcE6mgY7aNz8uX8MT7EfwWQuX58pupT8GvyN7Z5E15Eo8xOPx/rg4VoL0
 Sk/nldnJvshBzLOMPtK97A1EpFVz2OEM1leoqQKgeiWznevDmW5TLbC
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ep93xx_eth_probe() maps the registers before it looks up the PHY and
allocates the net_device. The early returns for a missing "phy-handle"
or "reg" do not unmap them. The error path calls ep93xx_eth_remove(),
which does nothing when the allocation failed, and does not unmap the
registers when reserving the memory region failed, because the mapping
is stored in the private data only after that.

ep93xx_eth_remove() also unregisters the net_device even when
register_netdev() was never called or failed: unregister_netdevice
warns about a device that never was registered, or hits its BUG_ON()
when registration failed after the device was marked unregistered.

Unwind in probe instead: release the region, free the net_device and
unmap the registers, in that order and only as far as probe got.

Fixes: 770e709e38bf ("net: cirrus: add DT support for Cirrus EP93xx")
Fixes: 1d22e05df818 ("[PATCH] Cirrus Logic ep93xx ethernet driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by the spec2patch formal prover, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix.
---
 drivers/net/ethernet/cirrus/ep93xx_eth.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/cirrus/ep93xx_eth.c b/drivers/net/ethernet/cirrus/ep93xx_eth.c
index a4972457edd9..8f893ed441d2 100644
--- a/drivers/net/ethernet/cirrus/ep93xx_eth.c
+++ b/drivers/net/ethernet/cirrus/ep93xx_eth.c
@@ -789,18 +789,22 @@ static int ep93xx_eth_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, -EIO, "Failed to ioremap ethernet registers\n");
 
 	np = of_parse_phandle(pdev->dev.of_node, "phy-handle", 0);
-	if (!np)
-		return dev_err_probe(&pdev->dev, -ENODEV, "Please provide \"phy-handle\"\n");
+	if (!np) {
+		err = dev_err_probe(&pdev->dev, -ENODEV, "Please provide \"phy-handle\"\n");
+		goto err_unmap;
+	}
 
 	err = of_property_read_u32(np, "reg", &phy_id);
 	of_node_put(np);
-	if (err)
-		return dev_err_probe(&pdev->dev, -ENOENT, "Failed to locate \"phy_id\"\n");
+	if (err) {
+		err = dev_err_probe(&pdev->dev, -ENOENT, "Failed to locate \"phy_id\"\n");
+		goto err_unmap;
+	}
 
 	dev = alloc_etherdev(sizeof(struct ep93xx_priv));
 	if (dev == NULL) {
 		err = -ENOMEM;
-		goto err_out;
+		goto err_unmap;
 	}
 
 	memcpy_fromio(addr, base_addr + 0x50, ETH_ALEN);
@@ -821,7 +825,7 @@ static int ep93xx_eth_probe(struct platform_device *pdev)
 	if (ep->res == NULL) {
 		dev_err(&pdev->dev, "Could not reserve memory region\n");
 		err = -ENOMEM;
-		goto err_out;
+		goto err_free_netdev;
 	}
 
 	ep->base_addr = base_addr;
@@ -841,7 +845,7 @@ static int ep93xx_eth_probe(struct platform_device *pdev)
 	err = register_netdev(dev);
 	if (err) {
 		dev_err(&pdev->dev, "Failed to register netdev\n");
-		goto err_out;
+		goto err_release;
 	}
 
 	printk(KERN_INFO "%s: ep93xx on-chip ethernet, IRQ %d, %pM\n",
@@ -849,8 +853,12 @@ static int ep93xx_eth_probe(struct platform_device *pdev)
 
 	return 0;
 
-err_out:
-	ep93xx_eth_remove(pdev);
+err_release:
+	release_mem_region(mem->start, resource_size(mem));
+err_free_netdev:
+	free_netdev(dev);
+err_unmap:
+	iounmap(base_addr);
 	return err;
 }
 

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-v04-c14ecf1e0728

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


