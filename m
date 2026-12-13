Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132849;
	b=iuA92sHugzEV6z6hhDiP0ehRD2qKIBFCPhf4/ttZ2wHnbBluzLSj02cLGGvog30HF5Wj
	 UR94Tldi92KLCbd5/GX+iaOxUurh6YKkRN+HmgSeYyCSSWiIC4A6svnZFyK0DEnFfFk7c
	 T7I0YLy7T9pb6SqilNw06EYKvtwXjeBVouMwl0vsQGVEL8aIDDyQOluHkOr/mtQWKRVC1
	 WaL5Z1C/Wz65rNj/Uo8lx00cyqj2lQ2aSquHxfYnwtch5T1iuvsp1Y94pp1asNTdW/DOV
	 mOXvAs0D6BJ85ql7B1sopIEdHK9F4ayD2KTHAlpuQ6cN6kfSQam9jJYEhzeqOHXAwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132849;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=InJ+/hSwXGm5Qx3unxJAxK7hhgEchpTBGEfLPYLRpDk=;
	b=Shs1TuH0/FsRPSCoRuuHHs/hsmUj0aTSHsnuFxfvWXmEjy0VJOSz+KwahTM7cj2kZ3Po
	 3QActVkO6RUFN8G85eRXCVN8bIrrHDEvAQt14sH4Sq3Vo9ID658dzDiO+ANfpt7QtxypW
	 5tjCagEsTC1YVWzw7ZeQ+CkIABLmGlXRVYbiUCzB8ZW4BQhV5wSJMMXkcY3d9ndUcf8k+
	 eZEhGp4Vylu4mHuC8i4aX6/ffRVdwhqvA/Glp7HSbyK2fqLcx4B2vQc+FZTaX5xNsePhv
	 mFYIe1aF/sRiJD6age2gEnh1pKIAp08pAJ2sI57dLLiB5wIP8C7JsI6tbXqeQI+1Sxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rxp0+s00;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B38606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 03:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rxp0+s00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=In
	J+/hSwXGm5Qx3unxJAxK7hhgEchpTBGEfLPYLRpDk=; b=Rxp0+s00WS24x+8RNo
	fSbKvTvcVBSUrMgzj2JgVibUIHJrAokf9CZbQERi95QZCtB4mptoq6j9rlwUidSd
	IpY0kgFdJPZWClZ8LISkR0NIfdzkayaN5CA7JbBlIajoPwYX9aSgx4MLfaeT9us5
	7vU4XThjbpTSyxEjoSaA+ZgKo=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnmn_SER5rZIktLg--.22288S2;
	Sun, 13 Dec 2026 11:32:36 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: maxime.chevallier@bootlin.com,
	heiko@sntech.de,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	p.zabel@pengutronix.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net-next] net: stmmac: rk: Fix PHY reset control leak on probe failure
Date: Sun, 13 Dec 2026 11:32:29 +0800
Message-Id: <20261213033229.799892-1-fuwh1120@163.com>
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
X-CM-TRANSID:PygvCgCnmn_SER5rZIktLg--.22288S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1UZr13Kr13tF4ftw13urg_yoW5Xw4kpa
	yDAay29rWxXr1fKa1FyrWkZFyrAw1IgFyYgr4xKwsa9FySy34DJFnYvFWFyryrArWkWa43
	Jw1jyF1kuFsrCr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U1OJOUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hbbe2seEdYnewAA32

rk_gmac_setup() acquires a reset control from the PHY node. If
rk_gmac_clk_init() or rk_gmac_init() fails, probe returns without
calling rk_gmac_exit(), causing a leak.

Fix this by using devm_add_action_or_reset() to release the reset
control and removing the explicit reset_control_put() calls.

Sashiko flagged this leak. Code inspection confirmed both error paths.
Compile-tested passed.

Fixes: fecd4d7eef8b ("net: stmmac: dwmac-rk: Add integrated PHY support")
Link: https://lore.kernel.org/netdev/93e351e3-5a91-4725-bfa8-1bd0920964e6@bootlin.com/
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
This follows up on the review of the PHY clock fix in commit
ad34f9a4feae ("net: stmmac: rk: Fix clock reference leak on probe failure").
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index 051f338bb71f..c9f9eebb8a6c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -1347,6 +1347,11 @@ static struct phylink_pcs *rk_select_pcs(struct stmmac_priv *priv,
 	return xpcs_to_phylink_pcs(priv->hw->xpcs);
 }
 
+static void rk_gmac_put_phy_reset(void *data)
+{
+	reset_control_put(data);
+}
+
 static struct rk_priv_data *rk_gmac_setup(struct platform_device *pdev,
 					  struct plat_stmmacenet_data *plat,
 					  const struct rk_gmac_ops *ops)
@@ -1463,6 +1468,11 @@ static struct rk_priv_data *rk_gmac_setup(struct platform_device *pdev,
 			if (IS_ERR(bsp_priv->phy_reset)) {
 				dev_err(&pdev->dev, "No PHY reset control found.\n");
 				bsp_priv->phy_reset = NULL;
+			} else {
+				ret = devm_add_action_or_reset(dev, rk_gmac_put_phy_reset,
+							       bsp_priv->phy_reset);
+				if (ret)
+					return ERR_PTR(ret);
 			}
 		}
 	}
@@ -1487,7 +1497,6 @@ static struct rk_priv_data *rk_gmac_setup(struct platform_device *pdev,
 	if (ops->init) {
 		ret = ops->init(bsp_priv);
 		if (ret) {
-			reset_control_put(bsp_priv->phy_reset);
 			dev_err_probe(dev, ret, "failed to init BSP\n");
 			return ERR_PTR(ret);
 		}
@@ -1718,13 +1727,9 @@ static int rk_gmac_init(struct device *dev, void *bsp_priv)
 	return rk_gmac_powerup(bsp_priv);
 }
 
-static void rk_gmac_exit(struct device *dev, void *bsp_priv_)
+static void rk_gmac_exit(struct device *dev, void *bsp_priv)
 {
-	struct rk_priv_data *bsp_priv = bsp_priv_;
-
 	rk_gmac_powerdown(bsp_priv);
-
-	reset_control_put(bsp_priv->phy_reset);
 }
 
 static int rk_gmac_probe(struct platform_device *pdev)

base-commit: 80aae0ee2c1cdd80d8233030a9f08f4a3aae5d3d
-- 
2.25.1

