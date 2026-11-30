Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006335;
	b=R1+RJfjL66rujMjH1kZulvgtNFN7oTBoYBCtptW09fxIBkq9dr6iqTn2SerTfPvneezi
	 mFSrcPw+B/ZHP5Aoexo/pxIugTboa7HMFdLs6yDMztYflekuN5V+iBaWLHFgp2OZpCQcY
	 rtoxAsJ5QtbO2qQZ5S09Ghpul0KY6hsJmeDS+eishh/Og9CbZ28hHXbuaMJ0HRdlRyvX6
	 G9af8pwcvMxCqBw+gJ4r2OGR6Iy9+lDEESJDveMDEW1lT3AGGOUMooA+ndf6iqbtcmqj+
	 H5ZqADPVuXGnJcwHZaVDoSb5A81wWehrZM5xk0Z6EBltPHn+dbqdERz1FUOEjusEDeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006335;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=lugM6SiQmeKDRj00XX3/WXfNu9Muq2/AvCmp4w659eI=;
	b=af7FKWaiSWcfWtnPNOJBIPd9Hbz4kocHFe/a02GIP8Eywrm/8hGRL+QPuatQj9Z4sY0y
	 PAp0Spk2n+LMUQSLMgtX10MYYwLmtz6f/StIuzDgkc5dh1e5YWBWzTVE3wVfJLNSuB90Z
	 58ofhnYANImB71CFgJIe4bWhevxRm8OsT0COMd9KPMmuqg8ZZ1NEClqMDfWgoHWeM3MtT
	 VBY3QPxNVAiCh2qhzvCprLm9btdOjNMijU4vW5Roai3bBQXEjx3cxPY1J0c4Sb8Bhuaua
	 TCJ1XB3n0HtVXY/A795uoJSvPBV+30GXiEeX+YP3xilCBw+4UmsePU3UffyZABsAJiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nPKubm1w;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6F3606A33A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6F3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nPKubm1w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=lu
	gM6SiQmeKDRj00XX3/WXfNu9Muq2/AvCmp4w659eI=; b=nPKubm1w1J4+Kss2O1
	DJEjr1HirTx4sbt2mCs1r+LgxLcslHhyCBVheHcgaDJPuklnnrFQR5wDFVBEs7SQ
	tT07cGN889wJ0dXaQ1ZuR86hnKksMl58zPc1uWmX8QLCLFWucMku6ny+ljDMcqhM
	Oy0lAI4Bcuhujf4LVSOgdKuJU=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDH7wOH4Qxrij_ZLw--.6755S6;
	Mon, 30 Nov 2026 10:38:06 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: linux@armlinux.org.uk,
	netdev@vger.kernel.org,
	Hans Zhang <18255117159@163.com>,
	Liwen Gan <1006811761@qq.com>
Subject: [PATCH 4/4] net: use dev_err_probe() for MDIO bus registration errors
Date: Mon, 30 Nov 2026 10:37:45 +0800
Message-ID: <20261130023745.820141-5-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130023745.820141-1-18255117159@163.com>
References: <20261130023745.820141-1-18255117159@163.com>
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
X-CM-TRANSID:_____wDH7wOH4Qxrij_ZLw--.6755S6
X-Coremail-Antispam: 1Uf129KBjvAXoWfKr4DKr15ZF43Jr1xWr47CFg_yoW5ur1DJo
	Z7JF9xZa4UGry8ZF97KFn7GFy3XrZrAws3Ga1rCF9Yg34Yq3WYyF18Gw43Aay7Jw4fGFsr
	Z3WxJF98CF4SgFykn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRdhL8UUUUU
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6w55HWsM4Y4GvAAA3z

Several callers of mdiobus_register(), of_mdiobus_register() and
devm_mdiobus_register() log the error with dev_err()/netdev_err() or
similar.  When __mdiobus_register() returns -EPROBE_DEFER, these
callers already propagate the error, but the printed message is
misleading and repeats on every defer.

Convert the networking callers to dev_err_probe() so the message is
suppressed for deferred probes.  This is a mechanical change and does
not alter the return path.

Co-developed-by: Liwen Gan <1006811761@qq.com>
Signed-off-by: Liwen Gan <1006811761@qq.com>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/net/dsa/microchip/ksz_common.c                     | 4 ++--
 drivers/net/dsa/microchip/lan937x_main.c                   | 4 ++--
 drivers/net/dsa/mt7530.c                                   | 2 +-
 drivers/net/dsa/mv88e6xxx/chip.c                           | 2 +-
 drivers/net/dsa/ocelot/felix_vsc9959.c                     | 2 +-
 drivers/net/dsa/ocelot/seville_vsc9953.c                   | 2 +-
 drivers/net/dsa/realtek/rtl83xx.c                          | 4 ++--
 drivers/net/ethernet/agere/et131x.c                        | 2 +-
 drivers/net/ethernet/altera/altera_tse_main.c              | 4 ++--
 drivers/net/ethernet/amd/au1000_eth.c                      | 2 +-
 drivers/net/ethernet/amd/xgbe/xgbe-phy-v2.c                | 2 +-
 drivers/net/ethernet/asix/ax88796c_main.c                  | 2 +-
 drivers/net/ethernet/broadcom/b44.c                        | 2 +-
 drivers/net/ethernet/broadcom/bcm63xx_enet.c               | 2 +-
 drivers/net/ethernet/broadcom/bgmac-bcma-mdio.c            | 2 +-
 drivers/net/ethernet/broadcom/tg3.c                        | 2 +-
 drivers/net/ethernet/davicom/dm9051.c                      | 2 +-
 drivers/net/ethernet/ethoc.c                               | 2 +-
 drivers/net/ethernet/faraday/ftgmac100.c                   | 2 +-
 drivers/net/ethernet/freescale/enetc/enetc_pf_common.c     | 2 +-
 drivers/net/ethernet/freescale/xgmac_mdio.c                | 2 +-
 drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c    | 4 ++--
 drivers/net/ethernet/hisilicon/hns_mdio.c                  | 2 +-
 drivers/net/ethernet/ibm/emac/core.c                       | 4 ++--
 drivers/net/ethernet/marvell/mvmdio.c                      | 2 +-
 drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_mdio.c | 2 +-
 drivers/net/ethernet/meta/fbnic/fbnic_mdio.c               | 2 +-
 drivers/net/ethernet/oa_tc6.c                              | 2 +-
 drivers/net/ethernet/qualcomm/emac/emac-phy.c              | 4 ++--
 drivers/net/ethernet/rdc/r6040.c                           | 2 +-
 drivers/net/ethernet/samsung/sxgbe/sxgbe_mdio.c            | 2 +-
 drivers/net/ethernet/socionext/netsec.c                    | 4 ++--
 drivers/net/ethernet/socionext/sni_ave.c                   | 2 +-
 drivers/net/ethernet/sunplus/spl2sw_mdio.c                 | 2 +-
 drivers/net/ethernet/tehuti/tn40_mdio.c                    | 4 ++--
 drivers/net/ethernet/xilinx/xilinx_emaclite.c              | 2 +-
 drivers/net/mdio/mdio-aspeed.c                             | 2 +-
 drivers/net/mdio/mdio-bcm-iproc.c                          | 2 +-
 drivers/net/mdio/mdio-bcm-unimac.c                         | 2 +-
 drivers/net/mdio/mdio-ipq4019.c                            | 2 +-
 drivers/net/mdio/mdio-mux-bcm-iproc.c                      | 2 +-
 drivers/net/mdio/mdio-mux-bcm6368.c                        | 2 +-
 drivers/net/mdio/mdio-pic64hpsc.c                          | 2 +-
 drivers/net/mdio/mdio-regmap.c                             | 2 +-
 drivers/net/mdio/mdio-thunder.c                            | 2 +-
 drivers/net/pcs/pcs-xpcs-plat.c                            | 2 +-
 drivers/net/pcs/pcs-xpcs-rk.c                              | 2 +-
 drivers/net/usb/asix_devices.c                             | 2 +-
 drivers/net/usb/ax88172a.c                                 | 2 +-
 drivers/net/usb/lan78xx.c                                  | 2 +-
 drivers/net/usb/smsc95xx.c                                 | 2 +-
 51 files changed, 60 insertions(+), 60 deletions(-)

diff --git a/drivers/net/dsa/microchip/ksz_common.c b/drivers/net/dsa/microchip/ksz_common.c
index 78af51c182b91..4241b9cc3e143 100644
--- a/drivers/net/dsa/microchip/ksz_common.c
+++ b/drivers/net/dsa/microchip/ksz_common.c
@@ -2478,8 +2478,8 @@ int ksz_mdio_register(struct ksz_device *dev)
 
 	ret = devm_of_mdiobus_register(ds->dev, bus, mdio_np);
 	if (ret) {
-		dev_err(ds->dev, "unable to register MDIO bus %s\n",
-			bus->id);
+		dev_err_probe(ds->dev, ret, "unable to register MDIO bus %s\n",
+			      bus->id);
 		if (dev->irq > 0)
 			ksz_irq_phy_free(dev);
 	}
diff --git a/drivers/net/dsa/microchip/lan937x_main.c b/drivers/net/dsa/microchip/lan937x_main.c
index f0fb949802612..a577c71abd360 100644
--- a/drivers/net/dsa/microchip/lan937x_main.c
+++ b/drivers/net/dsa/microchip/lan937x_main.c
@@ -755,8 +755,8 @@ static int lan937x_mdio_register(struct ksz_device *dev)
 
 	ret = devm_of_mdiobus_register(ds->dev, bus, mdio_np);
 	if (ret)
-		dev_err(ds->dev, "unable to register MDIO bus %s\n",
-			bus->id);
+		dev_err_probe(ds->dev, ret, "unable to register MDIO bus %s\n",
+			      bus->id);
 
 put_mdio_node:
 	of_node_put(mdio_np);
diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index d5a199293f78a..8434782c9a580 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -2366,7 +2366,7 @@ mt7530_setup_mdio(struct mt7530_priv *priv)
 
 	ret = devm_of_mdiobus_register(dev, bus, mnp);
 	if (ret) {
-		dev_err(dev, "failed to register MDIO bus: %d\n", ret);
+		dev_err_probe(dev, ret, "failed to register MDIO bus\n");
 		if (priv->irq_domain && !mnp)
 			mt7530_free_mdio_irq(priv);
 	}
diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index 425fd2d22c289..bbbe524016077 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -3896,7 +3896,7 @@ static int mv88e6xxx_mdio_register(struct mv88e6xxx_chip *chip,
 
 	err = of_mdiobus_register(bus, np);
 	if (err) {
-		dev_err(chip->dev, "Cannot register MDIO bus (%d)\n", err);
+		dev_err_probe(chip->dev, err, "Cannot register MDIO bus\n");
 		mv88e6xxx_g2_irq_mdio_free(chip, bus);
 		goto out;
 	}
diff --git a/drivers/net/dsa/ocelot/felix_vsc9959.c b/drivers/net/dsa/ocelot/felix_vsc9959.c
index 21f3c75b2e7b8..85c4277fc5c72 100644
--- a/drivers/net/dsa/ocelot/felix_vsc9959.c
+++ b/drivers/net/dsa/ocelot/felix_vsc9959.c
@@ -1012,7 +1012,7 @@ static int vsc9959_mdio_bus_alloc(struct ocelot *ocelot)
 	/* Needed in order to initialize the bus mutex lock */
 	rc = mdiobus_register(bus);
 	if (rc < 0) {
-		dev_err(dev, "failed to register MDIO bus\n");
+		dev_err_probe(dev, rc, "failed to register MDIO bus\n");
 		mdiobus_free(bus);
 		return rc;
 	}
diff --git a/drivers/net/dsa/ocelot/seville_vsc9953.c b/drivers/net/dsa/ocelot/seville_vsc9953.c
index 708ddf759f626..b6072fdf3c37e 100644
--- a/drivers/net/dsa/ocelot/seville_vsc9953.c
+++ b/drivers/net/dsa/ocelot/seville_vsc9953.c
@@ -902,7 +902,7 @@ static int vsc9953_mdio_bus_alloc(struct ocelot *ocelot)
 	/* Needed in order to initialize the bus mutex lock */
 	rc = devm_of_mdiobus_register(dev, bus, NULL);
 	if (rc < 0) {
-		dev_err(dev, "failed to register MDIO bus\n");
+		dev_err_probe(dev, rc, "failed to register MDIO bus\n");
 		return rc;
 	}
 
diff --git a/drivers/net/dsa/realtek/rtl83xx.c b/drivers/net/dsa/realtek/rtl83xx.c
index ad42c05d0a88d..913220827fae7 100644
--- a/drivers/net/dsa/realtek/rtl83xx.c
+++ b/drivers/net/dsa/realtek/rtl83xx.c
@@ -120,8 +120,8 @@ int rtl83xx_setup_user_mdio(struct dsa_switch *ds)
 
 	ret = devm_of_mdiobus_register(priv->dev, bus, mdio_np);
 	if (ret) {
-		dev_err(priv->dev, "unable to register MDIO bus %s\n",
-			bus->id);
+		dev_err_probe(priv->dev, ret, "unable to register MDIO bus %s\n",
+			      bus->id);
 		goto err_put_node;
 	}
 
diff --git a/drivers/net/ethernet/agere/et131x.c b/drivers/net/ethernet/agere/et131x.c
index 4b6a579e9c66d..405a9e69a806f 100644
--- a/drivers/net/ethernet/agere/et131x.c
+++ b/drivers/net/ethernet/agere/et131x.c
@@ -4026,7 +4026,7 @@ static int et131x_pci_setup(struct pci_dev *pdev,
 
 	rc = mdiobus_register(adapter->mii_bus);
 	if (rc < 0) {
-		dev_err(&pdev->dev, "failed to register MII bus\n");
+		dev_err_probe(&pdev->dev, rc, "failed to register MII bus\n");
 		goto err_mdio_free;
 	}
 
diff --git a/drivers/net/ethernet/altera/altera_tse_main.c b/drivers/net/ethernet/altera/altera_tse_main.c
index 9eed0be4411e4..0c72b137c6148 100644
--- a/drivers/net/ethernet/altera/altera_tse_main.c
+++ b/drivers/net/ethernet/altera/altera_tse_main.c
@@ -157,8 +157,8 @@ static int altera_tse_mdio_create(struct net_device *dev, unsigned int id)
 
 	ret = of_mdiobus_register(mdio, mdio_node);
 	if (ret != 0) {
-		netdev_err(dev, "Cannot register MDIO bus %s\n",
-			   mdio->id);
+		dev_err_probe(&dev->dev, ret, "Cannot register MDIO bus %s\n",
+			      mdio->id);
 		goto out_free_mdio;
 	}
 	of_node_put(mdio_node);
diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 8682323d693f8..d2083865af7f1 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1221,7 +1221,7 @@ static int au1000_probe(struct platform_device *pdev)
 
 	err = mdiobus_register(aup->mii_bus);
 	if (err) {
-		dev_err(&pdev->dev, "failed to register MDIO bus\n");
+		dev_err_probe(&pdev->dev, err, "failed to register MDIO bus\n");
 		goto err_mdiobus_reg;
 	}
 
diff --git a/drivers/net/ethernet/amd/xgbe/xgbe-phy-v2.c b/drivers/net/ethernet/amd/xgbe/xgbe-phy-v2.c
index 0a3cd65d1430e..21b0c03f9ff66 100644
--- a/drivers/net/ethernet/amd/xgbe/xgbe-phy-v2.c
+++ b/drivers/net/ethernet/amd/xgbe/xgbe-phy-v2.c
@@ -3717,7 +3717,7 @@ static int xgbe_phy_init(struct xgbe_prv_data *pdata)
 	snprintf(mii->id, sizeof(mii->id), "%s", dev_name(pdata->dev));
 	ret = mdiobus_register(mii);
 	if (ret) {
-		dev_err(pdata->dev, "mdiobus_register failed\n");
+		dev_err_probe(pdata->dev, ret, "mdiobus_register failed\n");
 		return ret;
 	}
 	phy_data->mii = mii;
diff --git a/drivers/net/ethernet/asix/ax88796c_main.c b/drivers/net/ethernet/asix/ax88796c_main.c
index 11e8996b33d77..fe468e1351184 100644
--- a/drivers/net/ethernet/asix/ax88796c_main.c
+++ b/drivers/net/ethernet/asix/ax88796c_main.c
@@ -1010,7 +1010,7 @@ static int ax88796c_probe(struct spi_device *spi)
 
 	ret = devm_mdiobus_register(&spi->dev, ax_local->mdiobus);
 	if (ret < 0) {
-		dev_err(&spi->dev, "Could not register MDIO bus\n");
+		dev_err_probe(&spi->dev, ret, "Could not register MDIO bus\n");
 		return ret;
 	}
 
diff --git a/drivers/net/ethernet/broadcom/b44.c b/drivers/net/ethernet/broadcom/b44.c
index f994636fbd5f1..23525f17465d7 100644
--- a/drivers/net/ethernet/broadcom/b44.c
+++ b/drivers/net/ethernet/broadcom/b44.c
@@ -2259,7 +2259,7 @@ static int b44_register_phy_one(struct b44 *bp)
 
 	err = mdiobus_register(mii_bus);
 	if (err) {
-		dev_err(sdev->dev, "failed to register MII bus\n");
+		dev_err_probe(sdev->dev, err, "failed to register MII bus\n");
 		goto err_out_mdiobus;
 	}
 
diff --git a/drivers/net/ethernet/broadcom/bcm63xx_enet.c b/drivers/net/ethernet/broadcom/bcm63xx_enet.c
index f6595fdc888d1..c00bac70162f1 100644
--- a/drivers/net/ethernet/broadcom/bcm63xx_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm63xx_enet.c
@@ -1829,7 +1829,7 @@ static int bcm_enet_probe(struct platform_device *pdev)
 
 		ret = mdiobus_register(bus);
 		if (ret) {
-			dev_err(&pdev->dev, "unable to register mdio bus\n");
+			dev_err_probe(&pdev->dev, ret, "unable to register mdio bus\n");
 			goto out_free_mdio;
 		}
 	} else {
diff --git a/drivers/net/ethernet/broadcom/bgmac-bcma-mdio.c b/drivers/net/ethernet/broadcom/bgmac-bcma-mdio.c
index 50b8e97a811d2..34fc0fa27a807 100644
--- a/drivers/net/ethernet/broadcom/bgmac-bcma-mdio.c
+++ b/drivers/net/ethernet/broadcom/bgmac-bcma-mdio.c
@@ -236,7 +236,7 @@ struct mii_bus *bcma_mdio_mii_register(struct bgmac *bgmac)
 	err = of_mdiobus_register(mii_bus, np);
 	of_node_put(np);
 	if (err) {
-		dev_err(&core->dev, "Registration of mii bus failed\n");
+		dev_err_probe(&core->dev, err, "Registration of mii bus failed\n");
 		goto err_free_bus;
 	}
 
diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
index 95827df4cf6a1..09dbeb6d29db1 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -1557,7 +1557,7 @@ static int tg3_mdio_init(struct tg3 *tp)
 
 	i = mdiobus_register(tp->mdio_bus);
 	if (i) {
-		dev_warn(&tp->pdev->dev, "mdiobus_reg failed (0x%x)\n", i);
+		dev_err_probe(&tp->pdev->dev, i, "mdiobus_reg failed\n");
 		mdiobus_free(tp->mdio_bus);
 		return i;
 	}
diff --git a/drivers/net/ethernet/davicom/dm9051.c b/drivers/net/ethernet/davicom/dm9051.c
index 59ea48d4c9ded..e5b73a48128f2 100644
--- a/drivers/net/ethernet/davicom/dm9051.c
+++ b/drivers/net/ethernet/davicom/dm9051.c
@@ -1124,7 +1124,7 @@ static int dm9051_mdio_register(struct board_info *db)
 
 	ret = devm_mdiobus_register(&spi->dev, db->mdiobus);
 	if (ret)
-		dev_err(&spi->dev, "Could not register MDIO bus\n");
+		dev_err_probe(&spi->dev, ret, "Could not register MDIO bus\n");
 
 	return ret;
 }
diff --git a/drivers/net/ethernet/ethoc.c b/drivers/net/ethernet/ethoc.c
index e5b7df43e8f61..66d9de2e3f73d 100644
--- a/drivers/net/ethernet/ethoc.c
+++ b/drivers/net/ethernet/ethoc.c
@@ -1207,7 +1207,7 @@ static int ethoc_probe(struct platform_device *pdev)
 
 	ret = mdiobus_register(priv->mdio);
 	if (ret) {
-		dev_err(&netdev->dev, "failed to register MDIO bus\n");
+		dev_err_probe(&netdev->dev, ret, "failed to register MDIO bus\n");
 		goto free3;
 	}
 
diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 6d2fe5c2f3903..9d4a7dbe64996 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1770,7 +1770,7 @@ static int ftgmac100_setup_mdio(struct net_device *netdev)
 	err = devm_of_mdiobus_register(priv->dev, priv->mii_bus, mdio_np);
 	of_node_put(mdio_np);
 	if (err) {
-		dev_err(priv->dev, "Cannot register MDIO bus!\n");
+		dev_err_probe(priv->dev, err, "Cannot register MDIO bus!\n");
 		return err;
 	}
 
diff --git a/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c b/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
index 8facc8bf8693a..bf8d57968d3ed 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
@@ -360,7 +360,7 @@ static int enetc_imdio_create(struct enetc_pf *pf)
 
 	err = mdiobus_register(bus);
 	if (err) {
-		dev_err(dev, "cannot register internal MDIO bus (%d)\n", err);
+		dev_err_probe(dev, err, "cannot register internal MDIO bus\n");
 		goto free_mdio_bus;
 	}
 
diff --git a/drivers/net/ethernet/freescale/xgmac_mdio.c b/drivers/net/ethernet/freescale/xgmac_mdio.c
index c7df633050683..d01a6deefee97 100644
--- a/drivers/net/ethernet/freescale/xgmac_mdio.c
+++ b/drivers/net/ethernet/freescale/xgmac_mdio.c
@@ -430,7 +430,7 @@ static int xgmac_mdio_probe(struct platform_device *pdev)
 	else
 		ret = -EINVAL;
 	if (ret) {
-		dev_err(&pdev->dev, "cannot register MDIO bus\n");
+		dev_err_probe(&pdev->dev, ret, "cannot register MDIO bus\n");
 		return ret;
 	}
 
diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c
index cf881108fa570..c3b8017443326 100644
--- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c
+++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c
@@ -154,8 +154,8 @@ int hclge_mac_mdio_config(struct hclge_dev *hdev)
 	mdio_bus->phy_mask = ~(1U << mac->phy_addr);
 	ret = mdiobus_register(mdio_bus);
 	if (ret) {
-		dev_err(mdio_bus->parent,
-			"failed to register MDIO bus, ret = %d\n", ret);
+		dev_err_probe(mdio_bus->parent, ret,
+			      "failed to register MDIO bus\n");
 		return ret;
 	}
 
diff --git a/drivers/net/ethernet/hisilicon/hns_mdio.c b/drivers/net/ethernet/hisilicon/hns_mdio.c
index 2725e5bc19e0a..04104593ece07 100644
--- a/drivers/net/ethernet/hisilicon/hns_mdio.c
+++ b/drivers/net/ethernet/hisilicon/hns_mdio.c
@@ -597,7 +597,7 @@ static int hns_mdio_probe(struct platform_device *pdev)
 	}
 
 	if (ret) {
-		dev_err(&pdev->dev, "Cannot register as MDIO bus!\n");
+		dev_err_probe(&pdev->dev, ret, "Cannot register as MDIO bus!\n");
 		platform_set_drvdata(pdev, NULL);
 		return ret;
 	}
diff --git a/drivers/net/ethernet/ibm/emac/core.c b/drivers/net/ethernet/ibm/emac/core.c
index 1b95b4d5deff5..1436a3e2ecadb 100644
--- a/drivers/net/ethernet/ibm/emac/core.c
+++ b/drivers/net/ethernet/ibm/emac/core.c
@@ -2587,8 +2587,8 @@ static int emac_dt_mdio_probe(struct emac_instance *dev)
 	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", dev->ofdev->name);
 	res = devm_of_mdiobus_register(&dev->ofdev->dev, bus, mii_np);
 	if (res) {
-		dev_err(&dev->ofdev->dev, "cannot register MDIO bus %s (%d)",
-			bus->name, res);
+		dev_err_probe(&dev->ofdev->dev, res, "cannot register MDIO bus %s",
+			      bus->name);
 	}
 
  put_node:
diff --git a/drivers/net/ethernet/marvell/mvmdio.c b/drivers/net/ethernet/marvell/mvmdio.c
index d59cf332d1ec3..fe8edb5e4a68c 100644
--- a/drivers/net/ethernet/marvell/mvmdio.c
+++ b/drivers/net/ethernet/marvell/mvmdio.c
@@ -386,7 +386,7 @@ static int orion_mdio_probe(struct platform_device *pdev)
 	else
 		ret = of_mdiobus_register(bus, pdev->dev.of_node);
 	if (ret < 0) {
-		dev_err(&pdev->dev, "Cannot register MDIO bus (%d)\n", ret);
+		dev_err_probe(&pdev->dev, ret, "Cannot register MDIO bus\n");
 		goto out_mdio;
 	}
 
diff --git a/drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_mdio.c b/drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_mdio.c
index 02c3c2204f18a..9d2475e00bee7 100644
--- a/drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_mdio.c
+++ b/drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_mdio.c
@@ -332,7 +332,7 @@ int mlxbf_gige_mdio_probe(struct platform_device *pdev, struct mlxbf_gige *priv)
 
 	ret = mdiobus_register(priv->mdiobus);
 	if (ret)
-		dev_err(dev, "Failed to register MDIO bus\n");
+		dev_err_probe(dev, ret, "Failed to register MDIO bus\n");
 
 	return ret;
 }
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_mdio.c b/drivers/net/ethernet/meta/fbnic/fbnic_mdio.c
index fe3a4ce88413c..ae9ca65e40476 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_mdio.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_mdio.c
@@ -272,7 +272,7 @@ int fbnic_mdiobus_create(struct fbnic_dev *fbd)
 
 	err = devm_mdiobus_register(fbd->dev, bus);
 	if (err) {
-		dev_err(fbd->dev, "Failed to create MDIO bus: %d\n", err);
+		dev_err_probe(fbd->dev, err, "Failed to create MDIO bus\n");
 		return err;
 	}
 
diff --git a/drivers/net/ethernet/oa_tc6.c b/drivers/net/ethernet/oa_tc6.c
index 8e86cfde6d1c8..16b567d1674dd 100644
--- a/drivers/net/ethernet/oa_tc6.c
+++ b/drivers/net/ethernet/oa_tc6.c
@@ -564,7 +564,7 @@ static int oa_tc6_mdiobus_register(struct oa_tc6 *tc6)
 
 	ret = mdiobus_register(tc6->mdiobus);
 	if (ret) {
-		netdev_err(tc6->netdev, "Could not register MDIO bus\n");
+		dev_err_probe(&tc6->netdev->dev, ret, "Could not register MDIO bus\n");
 		mdiobus_free(tc6->mdiobus);
 		return ret;
 	}
diff --git a/drivers/net/ethernet/qualcomm/emac/emac-phy.c b/drivers/net/ethernet/qualcomm/emac/emac-phy.c
index 5c94af7bb6b65..e7bcf91cbaa41 100644
--- a/drivers/net/ethernet/qualcomm/emac/emac-phy.c
+++ b/drivers/net/ethernet/qualcomm/emac/emac-phy.c
@@ -112,7 +112,7 @@ int emac_phy_config(struct platform_device *pdev, struct emac_adapter *adpt)
 
 		ret = mdiobus_register(mii_bus);
 		if (ret) {
-			dev_err(&pdev->dev, "could not register mdio bus\n");
+			dev_err_probe(&pdev->dev, ret, "could not register mdio bus\n");
 			return ret;
 		}
 		ret = device_property_read_u32(&pdev->dev, "phy-channel",
@@ -137,7 +137,7 @@ int emac_phy_config(struct platform_device *pdev, struct emac_adapter *adpt)
 
 		ret = of_mdiobus_register(mii_bus, np);
 		if (ret) {
-			dev_err(&pdev->dev, "could not register mdio bus\n");
+			dev_err_probe(&pdev->dev, ret, "could not register mdio bus\n");
 			return ret;
 		}
 
diff --git a/drivers/net/ethernet/rdc/r6040.c b/drivers/net/ethernet/rdc/r6040.c
index f4d434c379e7c..5cbf2d6d290e9 100644
--- a/drivers/net/ethernet/rdc/r6040.c
+++ b/drivers/net/ethernet/rdc/r6040.c
@@ -1145,7 +1145,7 @@ static int r6040_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	err = mdiobus_register(lp->mii_bus);
 	if (err) {
-		dev_err(&pdev->dev, "failed to register MII bus\n");
+		dev_err_probe(&pdev->dev, err, "failed to register MII bus\n");
 		goto err_out_mdio;
 	}
 
diff --git a/drivers/net/ethernet/samsung/sxgbe/sxgbe_mdio.c b/drivers/net/ethernet/samsung/sxgbe/sxgbe_mdio.c
index 0227223c06fa7..ec215f50ea1b1 100644
--- a/drivers/net/ethernet/samsung/sxgbe/sxgbe_mdio.c
+++ b/drivers/net/ethernet/samsung/sxgbe/sxgbe_mdio.c
@@ -229,7 +229,7 @@ int sxgbe_mdio_register(struct net_device *ndev)
 	/* register with kernel subsystem */
 	err = mdiobus_register(mdio_bus);
 	if (err != 0) {
-		netdev_err(ndev, "mdiobus register failed\n");
+		dev_err_probe(&ndev->dev, err, "mdiobus register failed\n");
 		goto mdiobus_err;
 	}
 
diff --git a/drivers/net/ethernet/socionext/netsec.c b/drivers/net/ethernet/socionext/netsec.c
index 79a0a324c921d..e755dcac33cf6 100644
--- a/drivers/net/ethernet/socionext/netsec.c
+++ b/drivers/net/ethernet/socionext/netsec.c
@@ -1960,7 +1960,7 @@ static int netsec_register_mdio(struct netsec_priv *priv, u32 phy_addr)
 		of_node_put(mdio_node);
 
 		if (ret) {
-			dev_err(priv->dev, "mdiobus register err(%d)\n", ret);
+			dev_err_probe(priv->dev, ret, "mdiobus register err\n");
 			return ret;
 		}
 	} else {
@@ -1968,7 +1968,7 @@ static int netsec_register_mdio(struct netsec_priv *priv, u32 phy_addr)
 		bus->phy_mask = ~0;
 		ret = mdiobus_register(bus);
 		if (ret) {
-			dev_err(priv->dev, "mdiobus register err(%d)\n", ret);
+			dev_err_probe(priv->dev, ret, "mdiobus register err\n");
 			return ret;
 		}
 
diff --git a/drivers/net/ethernet/socionext/sni_ave.c b/drivers/net/ethernet/socionext/sni_ave.c
index 84cb2f4f06484..8f9a0af79d004 100644
--- a/drivers/net/ethernet/socionext/sni_ave.c
+++ b/drivers/net/ethernet/socionext/sni_ave.c
@@ -1203,7 +1203,7 @@ static int ave_init(struct net_device *ndev)
 	ret = of_mdiobus_register(priv->mdio, mdio_np);
 	of_node_put(mdio_np);
 	if (ret) {
-		dev_err(dev, "failed to register mdiobus\n");
+		dev_err_probe(dev, ret, "failed to register mdiobus\n");
 		goto out_reset_assert;
 	}
 
diff --git a/drivers/net/ethernet/sunplus/spl2sw_mdio.c b/drivers/net/ethernet/sunplus/spl2sw_mdio.c
index c8ef17e34f3ca..859db4b747779 100644
--- a/drivers/net/ethernet/sunplus/spl2sw_mdio.c
+++ b/drivers/net/ethernet/sunplus/spl2sw_mdio.c
@@ -105,7 +105,7 @@ u32 spl2sw_mdio_init(struct spl2sw_common *comm)
 
 	ret = of_mdiobus_register(mii_bus, mdio_np);
 	if (ret) {
-		dev_err(&comm->pdev->dev, "Failed to register mdiobus!\n");
+		dev_err_probe(&comm->pdev->dev, ret, "Failed to register mdiobus!\n");
 		goto out;
 	}
 
diff --git a/drivers/net/ethernet/tehuti/tn40_mdio.c b/drivers/net/ethernet/tehuti/tn40_mdio.c
index fb1a4a2e4dbc5..8e7df61128619 100644
--- a/drivers/net/ethernet/tehuti/tn40_mdio.c
+++ b/drivers/net/ethernet/tehuti/tn40_mdio.c
@@ -203,8 +203,8 @@ int tn40_mdiobus_init(struct tn40_priv *priv)
 	tn40_mdio_set_speed(priv, TN40_MDIO_SPEED_6MHZ);
 	ret = devm_mdiobus_register(&pdev->dev, bus);
 	if (ret) {
-		dev_err(&pdev->dev, "failed to register mdiobus %d %u %u\n",
-			ret, bus->state, MDIOBUS_UNREGISTERED);
+		dev_err_probe(&pdev->dev, ret, "failed to register mdiobus %u %u\n",
+			      bus->state, MDIOBUS_UNREGISTERED);
 		goto err_swnodes_cleanup;
 	}
 	return 0;
diff --git a/drivers/net/ethernet/xilinx/xilinx_emaclite.c b/drivers/net/ethernet/xilinx/xilinx_emaclite.c
index 4719d40a63ba3..8c24690f26b56 100644
--- a/drivers/net/ethernet/xilinx/xilinx_emaclite.c
+++ b/drivers/net/ethernet/xilinx/xilinx_emaclite.c
@@ -862,7 +862,7 @@ static int xemaclite_mdio_setup(struct net_local *lp, struct device *dev)
 	rc = of_mdiobus_register(bus, np);
 	of_node_put(np);
 	if (rc) {
-		dev_err(dev, "Failed to register mdio bus.\n");
+		dev_err_probe(dev, rc, "Failed to register mdio bus.\n");
 		goto err_register;
 	}
 
diff --git a/drivers/net/mdio/mdio-aspeed.c b/drivers/net/mdio/mdio-aspeed.c
index d6b9004c61dc1..c21a9e09ae5ef 100644
--- a/drivers/net/mdio/mdio-aspeed.c
+++ b/drivers/net/mdio/mdio-aspeed.c
@@ -174,7 +174,7 @@ static int aspeed_mdio_probe(struct platform_device *pdev)
 
 	rc = of_mdiobus_register(bus, pdev->dev.of_node);
 	if (rc) {
-		dev_err(&pdev->dev, "Cannot register MDIO bus!\n");
+		dev_err_probe(&pdev->dev, rc, "Cannot register MDIO bus!\n");
 		reset_control_assert(ctx->reset);
 		return rc;
 	}
diff --git a/drivers/net/mdio/mdio-bcm-iproc.c b/drivers/net/mdio/mdio-bcm-iproc.c
index db289de77ec85..3b9289368d9cc 100644
--- a/drivers/net/mdio/mdio-bcm-iproc.c
+++ b/drivers/net/mdio/mdio-bcm-iproc.c
@@ -153,7 +153,7 @@ static int iproc_mdio_probe(struct platform_device *pdev)
 
 	rc = of_mdiobus_register(bus, pdev->dev.of_node);
 	if (rc) {
-		dev_err(&pdev->dev, "MDIO bus registration failed\n");
+		dev_err_probe(&pdev->dev, rc, "MDIO bus registration failed\n");
 		goto err_iproc_mdio;
 	}
 
diff --git a/drivers/net/mdio/mdio-bcm-unimac.c b/drivers/net/mdio/mdio-bcm-unimac.c
index 80fb3b5b52ab8..9f121f47ad67b 100644
--- a/drivers/net/mdio/mdio-bcm-unimac.c
+++ b/drivers/net/mdio/mdio-bcm-unimac.c
@@ -301,7 +301,7 @@ static int unimac_mdio_probe(struct platform_device *pdev)
 
 	ret = of_mdiobus_register(bus, np);
 	if (ret) {
-		dev_err(&pdev->dev, "MDIO bus registration failed\n");
+		dev_err_probe(&pdev->dev, ret, "MDIO bus registration failed\n");
 		goto out_mdio_free;
 	}
 
diff --git a/drivers/net/mdio/mdio-ipq4019.c b/drivers/net/mdio/mdio-ipq4019.c
index d9a94df482d9f..909b588d480be 100644
--- a/drivers/net/mdio/mdio-ipq4019.c
+++ b/drivers/net/mdio/mdio-ipq4019.c
@@ -369,7 +369,7 @@ static int ipq4019_mdio_probe(struct platform_device *pdev)
 
 	ret = of_mdiobus_register(bus, pdev->dev.of_node);
 	if (ret) {
-		dev_err(&pdev->dev, "Cannot register MDIO bus!\n");
+		dev_err_probe(&pdev->dev, ret, "Cannot register MDIO bus!\n");
 		return ret;
 	}
 
diff --git a/drivers/net/mdio/mdio-mux-bcm-iproc.c b/drivers/net/mdio/mdio-mux-bcm-iproc.c
index bbbfdecf1f384..ecd41dad9a227 100644
--- a/drivers/net/mdio/mdio-mux-bcm-iproc.c
+++ b/drivers/net/mdio/mdio-mux-bcm-iproc.c
@@ -264,7 +264,7 @@ static int mdio_mux_iproc_probe(struct platform_device *pdev)
 	bus->dev.of_node = pdev->dev.of_node;
 	rc = mdiobus_register(bus);
 	if (rc) {
-		dev_err(&pdev->dev, "mdiomux registration failed\n");
+		dev_err_probe(&pdev->dev, rc, "mdiomux registration failed\n");
 		goto out_clk;
 	}
 
diff --git a/drivers/net/mdio/mdio-mux-bcm6368.c b/drivers/net/mdio/mdio-mux-bcm6368.c
index d8f4aae0a8eb7..a21c786d62c6d 100644
--- a/drivers/net/mdio/mdio-mux-bcm6368.c
+++ b/drivers/net/mdio/mdio-mux-bcm6368.c
@@ -130,7 +130,7 @@ static int bcm6368_mdiomux_probe(struct platform_device *pdev)
 
 	rc = mdiobus_register(bus);
 	if (rc) {
-		dev_err(&pdev->dev, "mdiomux registration failed\n");
+		dev_err_probe(&pdev->dev, rc, "mdiomux registration failed\n");
 		return rc;
 	}
 
diff --git a/drivers/net/mdio/mdio-pic64hpsc.c b/drivers/net/mdio/mdio-pic64hpsc.c
index 28be77ad6cf75..6851bfdaf2a9d 100644
--- a/drivers/net/mdio/mdio-pic64hpsc.c
+++ b/drivers/net/mdio/mdio-pic64hpsc.c
@@ -163,7 +163,7 @@ static int pic64hpsc_mdio_probe(struct platform_device *pdev)
 
 	ret = devm_of_mdiobus_register(dev, bus, np);
 	if (ret) {
-		dev_err(dev, "Cannot register MDIO bus (%d)\n", ret);
+		dev_err_probe(dev, ret, "Cannot register MDIO bus\n");
 		return ret;
 	}
 
diff --git a/drivers/net/mdio/mdio-regmap.c b/drivers/net/mdio/mdio-regmap.c
index 8a742a8d6387d..9c691b700b141 100644
--- a/drivers/net/mdio/mdio-regmap.c
+++ b/drivers/net/mdio/mdio-regmap.c
@@ -80,7 +80,7 @@ struct mii_bus *devm_mdio_regmap_register(struct device *dev,
 
 	rc = devm_mdiobus_register(dev, mii);
 	if (rc) {
-		dev_err(config->parent, "Cannot register MDIO bus![%s] (%d)\n", mii->id, rc);
+		dev_err_probe(config->parent, rc, "Cannot register MDIO bus![%s]\n", mii->id);
 		return ERR_PTR(rc);
 	}
 
diff --git a/drivers/net/mdio/mdio-thunder.c b/drivers/net/mdio/mdio-thunder.c
index aea067658de2d..a77381f84e871 100644
--- a/drivers/net/mdio/mdio-thunder.c
+++ b/drivers/net/mdio/mdio-thunder.c
@@ -99,7 +99,7 @@ static int thunder_mdiobus_pci_probe(struct pci_dev *pdev,
 
 		err = of_mdiobus_register(bus->mii_bus, node);
 		if (err)
-			dev_err(&pdev->dev, "of_mdiobus_register failed\n");
+			dev_err_probe(&pdev->dev, err, "of_mdiobus_register failed\n");
 
 		dev_info(&pdev->dev, "Added bus at %llx\n", r.start);
 		if (i >= ARRAY_SIZE(nexus->buses))
diff --git a/drivers/net/pcs/pcs-xpcs-plat.c b/drivers/net/pcs/pcs-xpcs-plat.c
index 2a6a9a7712c32..e76d1884e37b6 100644
--- a/drivers/net/pcs/pcs-xpcs-plat.c
+++ b/drivers/net/pcs/pcs-xpcs-plat.c
@@ -367,7 +367,7 @@ static int xpcs_plat_init_bus(struct dw_xpcs_plat *pxpcs)
 	 */
 	ret = devm_mdiobus_register(dev, pxpcs->bus);
 	if (ret) {
-		dev_err(dev, "Failed to create MDIO bus\n");
+		dev_err_probe(dev, ret, "Failed to create MDIO bus\n");
 		return ret;
 	}
 
diff --git a/drivers/net/pcs/pcs-xpcs-rk.c b/drivers/net/pcs/pcs-xpcs-rk.c
index ad187fba4e9d9..44376b389b946 100644
--- a/drivers/net/pcs/pcs-xpcs-rk.c
+++ b/drivers/net/pcs/pcs-xpcs-rk.c
@@ -424,7 +424,7 @@ static int xpcs_rk_init_bus(struct dw_xpcs_rk *pxpcs)
 	 */
 	ret = devm_mdiobus_register(dev, bus);
 	if (ret) {
-		dev_err(dev, "Failed to create MDIO bus\n");
+		dev_err_probe(dev, ret, "Failed to create MDIO bus\n");
 		return ret;
 	}
 
diff --git a/drivers/net/usb/asix_devices.c b/drivers/net/usb/asix_devices.c
index 2729b8def9d44..85a3f1215d3ec 100644
--- a/drivers/net/usb/asix_devices.c
+++ b/drivers/net/usb/asix_devices.c
@@ -686,7 +686,7 @@ static int ax88772_init_mdio(struct usbnet *dev)
 
 	ret = mdiobus_register(priv->mdio);
 	if (ret) {
-		netdev_err(dev->net, "Could not register MDIO bus (err %d)\n", ret);
+		dev_err_probe(&dev->net->dev, ret, "Could not register MDIO bus\n");
 		mdiobus_free(priv->mdio);
 		priv->mdio = NULL;
 	}
diff --git a/drivers/net/usb/ax88172a.c b/drivers/net/usb/ax88172a.c
index f5036451f0869..682f579659577 100644
--- a/drivers/net/usb/ax88172a.c
+++ b/drivers/net/usb/ax88172a.c
@@ -79,7 +79,7 @@ static int ax88172a_init_mdio(struct usbnet *dev)
 
 	ret = mdiobus_register(priv->mdio);
 	if (ret) {
-		netdev_err(dev->net, "Could not register MDIO bus\n");
+		dev_err_probe(&dev->net->dev, ret, "Could not register MDIO bus\n");
 		goto mfree;
 	}
 
diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
index f7126d802b4bc..295aadce4a615 100644
--- a/drivers/net/usb/lan78xx.c
+++ b/drivers/net/usb/lan78xx.c
@@ -2134,7 +2134,7 @@ static int lan78xx_mdio_init(struct lan78xx_net *dev)
 	ret = of_mdiobus_register(dev->mdiobus, node);
 	of_node_put(node);
 	if (ret) {
-		netdev_err(dev->net, "can't register MDIO bus\n");
+		dev_err_probe(&dev->net->dev, ret, "can't register MDIO bus\n");
 		goto exit1;
 	}
 
diff --git a/drivers/net/usb/smsc95xx.c b/drivers/net/usb/smsc95xx.c
index 130a460c1f546..7147ce5d696f5 100644
--- a/drivers/net/usb/smsc95xx.c
+++ b/drivers/net/usb/smsc95xx.c
@@ -1241,7 +1241,7 @@ static int smsc95xx_bind(struct usbnet *dev, struct usb_interface *intf)
 
 	ret = mdiobus_register(pdata->mdiobus);
 	if (ret) {
-		netdev_err(dev->net, "Could not register MDIO bus\n");
+		dev_err_probe(&dev->net->dev, ret, "Could not register MDIO bus\n");
 		goto free_mdio;
 	}
 
-- 
2.43.0

