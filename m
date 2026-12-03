Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265989;
	b=kfcDfpE0/us8iDrbjJO+VLFeV/6F/TqHMz5JSCL5qg3AaMsTEqDksglJV3TSg5MMOGIW
	 oIWJQ9dbUaoYSjysXylNRt0CLz9RmYJcV0z/TPdyPcXrnh0xZI/IBlci4q2DuYMx1cKrL
	 mmQJVN7ibSXP0JFLh9nKMm1dBeMP+xc0jukFt10WZ2O3cz8Fv1tBV9vfcUUYgBNf/99vj
	 yMePXNPbtAANs62Mx12+KwpPRLy3+KcakMvHhiba4Nb0nevOuM71S/hyCuWDUg+jRKjQC
	 kT4yIXVIyrj8eC+TyuPx0nPfr8gE5qLtiSXhWldvB8kWpnNvXJnhGwxqzVdcLmPVS6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265989;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=VcYD2N8iN02d+qVXno/dNEGXGfPzb0+ZrMyUxbKj2+M=;
	b=xTWTovlucBwgW/5BzzWh/5j0eskniqdlR9WSGXwU95ZSCHhZs9YY23PXRQy9QUTceDJi
	 eAsjtr6/RVXj1mjlLjgHx+mpCL5cXLuNz5QdQxJjImWzepF7W125Vc0gI5H5MmoQS1fJm
	 31SFfmlZylqwuAn3qFf/pxuwIrdq9EhyoxUzrN0iYbGwdLiA6B6dpaqLWe4Nf2za4j6ro
	 51GJW7zs3/6JM9rh6DjRV4/HViypQDLjYSlcDcZ/oKYsMBuNs5iISAgA/ja9X4OdsmK/V
	 o630w9C7fp/mIqBg8NICbpGKH53V12ot2cZ9p9J4WNK7YzyX3wMI2Ulx21J38w1WP9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W8ZWQmqI;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EDC606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 02:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EDC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W8ZWQmqI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Vc
	YD2N8iN02d+qVXno/dNEGXGfPzb0+ZrMyUxbKj2+M=; b=W8ZWQmqITswcgenQ9U
	Xjlb3yvXuVaG94hLlIthm6XZbOl7CMVLsMKWZBR8+PpqxgNTbnp0Fu3Rtwx3QN7C
	d9v9x0xzC2kvSDvPd25zHUt9APyper2uS2kMFmFo7bTH4LSK8A9PRbP/znpaG0hK
	DixD9MvTvYiYRsFZnOzJ8aS14=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnrMzG1xBrc1b6Lg--.33375S2;
	Thu, 03 Dec 2026 10:45:28 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: heiko@sntech.de,
	maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	david.wu@rock-chips.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net-next v2] net: stmmac: rk: Fix clock reference leak on probe failure
Date: Thu,  3 Dec 2026 10:45:25 +0800
Message-Id: <20261203024525.586218-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDnrMzG1xBrc1b6Lg--.33375S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr18uFW3Aw43Jw1rCr47twb_yoW8CF1rpa
	9rAa47tr1xXr1xK3Z8trW8ZFyrA34IkFWFgw1Syws3WFn3CrWUtryqvFWvyF15ArWkW3W3
	Jw1UJFn7Ca1DGrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ue6wNUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QgHpmsQ18h6oAAA36

rk_gmac_clk_init() acquires a clock reference using of_clk_get().
If the subsequent platform init callback fails, stmmac_dvr_probe()
returns without calling rk_gmac_exit(), leaking the clock reference.

Fix this by using devm_get_clk_from_child() and removing the
explicit clk_put() from rk_gmac_exit().

Found it by self-developed static analysis tool and compile-test
passed.

Fixes: fecd4d7eef8b ("net: stmmac: dwmac-rk: Add integrated PHY support")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
Changes in v2:
 - Change to net-next. Thanks, Maxime!
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index a37df5767d84..67561252224a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -1168,7 +1168,8 @@ static int rk_gmac_clk_init(struct plat_stmmacenet_data *plat)
 	}
 
 	if (plat->phy_node && bsp_priv->integrated_phy) {
-		bsp_priv->clk_phy = of_clk_get(plat->phy_node, 0);
+		bsp_priv->clk_phy = devm_get_clk_from_child(dev,
+							    plat->phy_node, NULL);
 		ret = PTR_ERR_OR_ZERO(bsp_priv->clk_phy);
 		if (ret)
 			return dev_err_probe(dev, ret, "Cannot get PHY clock\n");
@@ -1637,14 +1638,10 @@ static int rk_gmac_init(struct device *dev, void *bsp_priv)
 
 static void rk_gmac_exit(struct device *dev, void *bsp_priv_)
 {
-	struct stmmac_priv *priv = netdev_priv(dev_get_drvdata(dev));
 	struct rk_priv_data *bsp_priv = bsp_priv_;
 
 	rk_gmac_powerdown(bsp_priv);
 
-	if (priv->plat->phy_node && bsp_priv->integrated_phy)
-		clk_put(bsp_priv->clk_phy);
-
 	reset_control_put(bsp_priv->phy_reset);
 }
 
-- 
2.25.1

