Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113861;
	b=4a7x52CfdHFPe7JnNHw0FLMO7awIoCfBiyYS7WSteDverfZ1ih5xF76mB5sBBGoxVmyC
	 gF9OVSZx27peHIVQmNBS7JfDfMlCEe3bHy9HKms7Wc9tWD6WKW2GJcJI/y0TiMUMXId/o
	 TbW0np+Y1SocJgfveCGsEZHnX7R6hbL1f76E8/uNrmORf72y9zFhsIr8f96VG/Xg3/ymv
	 hL4ZbCvncwmzgWYT+EdTeMaw8yZ2m95d5fXGJzDdHNg5Hgv8s3u+z0BC82U/bgyd+GVW+
	 1WmC7OYu+ZYUr2LcFy5FbMfsBb5SOmR+d3aeGgzDdPHwhX6lWpZxKfMqQtS9z6wUzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113861;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=hAam+TiwawQwuC/ujk2Q7G1jfo4L54vnjJWiVsK5QBc=;
	b=2F1Yd4XeZeHoUuibKYreQGw8FkTiKxzHSCI3TTfeVPZF+BFoEvTSQy2m7SVHjrVKalTV
	 3QJYdJww9siNgVBDCbvnR89D/F4DUAyMs8lGK9d8T/upGjKiglzTY5eQzkr+uTcY7X/W/
	 DhNKfNoHUEcpvZi4sfTDaMCaSPlTtfqqg1CAMRhjBVEtsdBB6AKBGDBOtlG5Tkh/b6W09
	 M3D4DNRHOj5OOVeIsQf0N8nNQcMQJsogI1/IpgWHjmii6HvPq6hw4hC21N2Di3WusF19e
	 oQDijJ6IanzEoghwqH+jZUanTAmcJI9rkxUj4jJBo4plpEZl9qGALThDtZla2NMpFOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LKikZqcC;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C7C606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C7C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LKikZqcC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=hA
	am+TiwawQwuC/ujk2Q7G1jfo4L54vnjJWiVsK5QBc=; b=LKikZqcC7bGTrjpXPA
	MNUHzJErgguqBz7+bNKQlwrNXLkAgQ36Sf+giz5lw11Yho0rrep9wvysKkE0DVzq
	zYNlMUGVjp3avqBNqZ+7bNj5YAPWu9LITO6PuP66k3PAnvEV3jvsWL2hvu7ABd+2
	Km+8QmnxZSns/j+M8LpZSL62Y=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnj9FyhQ5rP3nVMQ--.47674S2;
	Tue, 01 Dec 2026 16:29:40 +0800 (CST)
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
Subject: [PATCH net] net: stmmac: rk: Fix clock reference leak on probe failure
Date: Tue,  1 Dec 2026 16:29:32 +0800
Message-Id: <20261201082932.3199297-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wDnj9FyhQ5rP3nVMQ--.47674S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr18uFW3Aw43Jw1rXFW8Zwb_yoW8Aw43pa
	9rAay7tryxXr1xK3Z8trWkZFyrA34IkFWFg3WSyws3WFn3CrWUKryqvFWvyF15ArWkW3W3
	Jw1UAFn7C3WDGrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U1OJOUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RTcfGsOhXRbGgAA3M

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
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index a37df5767d84..82aed5df1eb5 100644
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

