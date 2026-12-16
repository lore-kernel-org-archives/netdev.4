Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458860;
	b=LYKPSftLhwIv4bfkPSoiVmo4IOEXcXtJVgu9A0xfDJSe7QD7F7E6x3J8hTRZGj3Nvkhk
	 XZbx+xFSv6aOLKxWjz+LixQf1rsaLbJz6tFztly0O3pfaOpbEJUfKzuBsfJMuRg83lJ3z
	 ehQ3ECgSI88kHeA2OAlLhnc026N/MlOifBMDbGpdRURZ2RC5exK3KHHLZxC78rg1zTVrL
	 dMSZTmur/61D/j+z8t/RkuFTdWm0I2W/SbGKfN7xd9hlVCEx1KbxoNZyx9h3GBLZHW88J
	 roLDVRMR5K7qw3yNzdNfNnA03PUO6ecBBCEpBUu6xIKXRRbolRcY04a6DfBJvUSF1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FqWtsMGWiWaacVw6cM8qUaBrKaTkWC1XfWk3WhvOHCE=;
	b=uI/KDCKOhmQoezPmzkKlkC+3JTwGTAjyNTTPKC/EgVAY5WAY9QKGbPllsJnfLij7WLMl
	 j4MTGA6e/vzz4zx6jhvrzl8Q4qegDqG7IAR8CJ5lw9fUewsSqMod08iHCTsm+lyKEZr9S
	 JfkO5hwA6WfZqYpmic/wFMINOSsscQ4t7Y3xnCIsiJLtu6ialn5HVwybP1VOk96X3nxdY
	 BhF1luFzFLwOmWmmnun053s9KsHLfLoFYGTqKKjPgGL/NKgDjrfc0IoAqJ4P4nzGsEuqM
	 vKT/diFKByAFMZP7afMy04M63snIOX0qEzC17i73E0plvIl0WiXQc62wQe1L+++tA1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkeImWqm;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B706606A329
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B706606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkeImWqm
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f53e3f1f92so684855ad.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458859; x=1798063659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqWtsMGWiWaacVw6cM8qUaBrKaTkWC1XfWk3WhvOHCE=;
        b=dkeImWqm2qoYkl4G0gvw5Eu+x3pXkXhpgpYQw4LFWu8+Mo7ggvswvmnA1Ov5XlHuJU
         S07/0UT6GfIiBzcPnvBMYEkh1FhfNhj8AW1YJG2RqTtXDLGuXxqQEkoPafFNJZynaGVZ
         hSIj5RqsSV4WQgfk7nu9pEWixpt/iKTSQvGHETZubeopaB7Fn3o1+BGYsquxTbd3tinF
         R7XCQIDr30MLihtidphSq0GG3kaM8c3WXfvhHQitxZ7A0ZciKekAeZx4GkewdR/U8/C3
         z/oD/vZIrIGDIJ37tGEz5EvQcmluPvT3LPsdPTEDUy8isQVrGgX/RJRDloPkc78/xxp/
         J8aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458859; x=1798063659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqWtsMGWiWaacVw6cM8qUaBrKaTkWC1XfWk3WhvOHCE=;
        b=IXmTMmLrc+ihQMA1UI1NgdNTvq7cgzNbs2mZpEX9/RN9fZA1QIU+u5eL2iYNW7tQ4a
         ffCGjYVXBHLi51cNZMg60dX8x3cdxV9oFlTz+v6gnNhxwoCDJWJhvUhGDQoS/aeDLCNM
         13EzvXAuUJSsEaEY/pf7WjOvvocwPi6aWrSiK+b8hI1ZusTocrXIBn+ORGZmanaiTj6A
         RwoxP2wkD1A2E369MPPMAdGODRcU9VWY1+QyTa5RHdYbTgmmD8VN0a2wiLrXm+nxHUGX
         lb5QlDo/q/ghfFYxt57cRt8lFl0vfmSDhLi0lS3xDUsCKSVyHQ/Wfsjj5oqYYKHB2+GP
         Qp2A==
X-Gm-Message-State: AB4q+uHGVTGV2X1dT4lq5VXI/QjNTLBZypveGHeuHXqGSG69A8Vnf0u4
	WQ2ZUi5S9eRypnoCjgaw+0dZ0da5P7LiHSOGTdbW9kgZuJU3kQEoETrymyMcmw==
X-Gm-Gg: AZFdTZdYPyqIdF8gTBYxNXY2pDhYYXH0Ep1FIXvIoUNAclzc5EFdA59vaJBSqR4Q6oM
	1O+vHR2F+bGLjjzsuAn3hhjtUBZcNk2T/bBIeGesaURXUFPjQweQ6nBYBpZcWGI0p6LN/fRHsXq
	c0eilpFr2Rp4sh6iAB7WphYruDWwcBIjaCbWxOrKIFdB2B0MYqePcCyXDYbWe//jynnmLbz30Ab
	M2bYupX+aNc2ugajqArKKqjDtaOQ1idNfZIOouubf2ABrxgZAern0SzL5kykHuIg87nHJ3n1lZs
	hopMiSN7CJsOLk4sUCRA/8rZ4n2J05rTnF+YLIepn9ro89FRVWPNFsYQ2AvICosu3eMQBJDwl4k
	jzir0AGH+0afNWHgnA0oy7l71r65mYah2SKrO6XpcB1ui4T5PVXgRcU178sO+ecxgkWnZvu1Ubx
	03V242XkUis5a9waRu2fzqurch+d1fXU3j81G0drkY0w2U5qNNsqx3OOHohUmfuxqoPKi8IpAbP
	JoVin6bZnwI83Gxfj+6a16sphfWOlJqDp41DstejjyqmloLu439yU53wnC0IpZ0xgJdIDizjRft
	tiyx5yBOdnQxP6TFZXIK62T7+jfPJDNvE6+xTjUlkX4+R9l2yYYZ12sI+un/Xgduit3HXv0SRs7
	e6w==
X-Received: by 2002:a17:902:fc4c:b0:2f0:d976:651d with SMTP id d9443c01a7336-2f51ff5c3d0mr36652435ad.14.1797458859249;
        Wed, 16 Dec 2026 14:07:39 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56039sm54851405ad.27.2026.12.16.14.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:38 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Zhangfei Gao <zhangfei.gao@linaro.org>
Subject: [PATCH net v3] net: hix5hd2_gmac: fix memory corruption across interface reopen
Date: Thu, 17 Dec 2026 06:07:27 +0800
Message-ID: <20261216220729.3247246-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The block does not releases fetched descriptors with
hix5hd2_port_disable() while hix5hd2_net_close() releases those ring
buffers. On Hi3716cv200 the descriptors consumed at the next open
carried the previous session's stamps and the received frames came up as
slab garbage, indicating possible memory corruption.

The sibling hisi_femac had the same defect, and was fixed by
commit d54b21d82430 ("net: hisilicon: hisi_femac: Stop the receiver
before releasing the RX ring"). Apply a similar approach and reset the
MAC at open. Drain the buffers before freeing to avoid possible
use-after-free. Reconfigure the states that is cleared with the reset.

Fixes: 57c5bc9ad7d7 ("net: hisilicon: add hix5hd2 mac driver")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
v3:
 - tell a full ring apart from an empty one
v2: https://lore.kernel.org/r/20261213104355.1979878-1-mmyangfl@gmail.com
 - read BQ_WR_ADDR instead
 - hold the mdio lock with the reset call
 - reconfigure the phy after reset
v1: https://lore.kernel.org/r/20261211230158.1551784-1-mmyangfl@gmail.com
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 60 ++++++++++++++++---
 1 file changed, 51 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
index 12a5657653f8..b023c49812f5 100644
--- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
+++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
@@ -283,6 +283,44 @@ static inline void hix5hd2_mac_interface_reset(struct hix5hd2_priv *priv)
 	reset_control_deassert(priv->mac_ifc_rst);
 }
 
+static void hix5hd2_mac_core_reset(struct hix5hd2_priv *priv)
+{
+	if (!priv->mac_core_rst)
+		return;
+
+	reset_control_assert(priv->mac_core_rst);
+	reset_control_deassert(priv->mac_core_rst);
+}
+
+/* Ensure no pending DMA transactions before resetting, otherwise the
+ * interconnect bus will immediately take the whole system down.
+ */
+static void hix5hd2_wait_tx_drain(struct hix5hd2_priv *priv)
+{
+	unsigned long end = jiffies + msecs_to_jiffies(100);
+	u32 done, posted;
+
+	posted = readl_relaxed(priv->base + TX_BQ_WR_ADDR);
+	done = readl_relaxed(priv->base + TX_RQ_WR_ADDR);
+	/* done == posted also matches a full ring; consult the software table
+	 * to tell it apart from a fully drained one.
+	 */
+	while ((done != posted || priv->tx_skb[dma_cnt(done)]) &&
+	       time_before(jiffies, end)) {
+		usleep_range(50, 100);
+		done = readl_relaxed(priv->base + TX_RQ_WR_ADDR);
+	}
+
+	if (done != posted || priv->tx_skb[dma_cnt(done)])
+		dev_err(priv->dev, "TX drain timeout, done=%#x posted=%#x\n",
+			done, posted);
+
+	/* Despite the function comment, there's nothing we can do on the drain
+	 * timeout before interface down, resulting either memory corruption or
+	 * a system hang - let it be.
+	 */
+}
+
 static void hix5hd2_config_port(struct net_device *dev, u32 speed, u32 duplex)
 {
 	struct hix5hd2_priv *priv = netdev_priv(dev);
@@ -843,6 +881,12 @@ static int hix5hd2_net_open(struct net_device *dev)
 		return ret;
 	}
 
+	mutex_lock(&priv->bus->mdio_lock);
+	hix5hd2_mac_core_reset(priv);
+	mutex_unlock(&priv->bus->mdio_lock);
+
+	priv->speed = SPEED_UNKNOWN;
+	priv->duplex = DUPLEX_UNKNOWN;
 	phy = of_phy_connect(dev, priv->phy_node,
 			     &hix5hd2_adjust_link, 0, priv->phy_mode);
 	if (!phy) {
@@ -853,6 +897,7 @@ static int hix5hd2_net_open(struct net_device *dev)
 
 	phy_start(phy);
 	hix5hd2_hw_init(priv);
+	hix5hd2_hw_set_mac_addr(dev);
 	hix5hd2_rx_refill(priv);
 
 	netdev_reset_queue(dev);
@@ -869,10 +914,16 @@ static int hix5hd2_net_close(struct net_device *dev)
 {
 	struct hix5hd2_priv *priv = netdev_priv(dev);
 
+	hix5hd2_wait_tx_drain(priv);
 	hix5hd2_port_disable(priv);
 	hix5hd2_irq_disable(priv);
 	napi_disable(&priv->napi);
 	netif_stop_queue(dev);
+
+	/* Wait RX drained. There's no observable registers, so wait a short
+	 * period of time, as what the vendor does.
+	 */
+	msleep(30);
 	hix5hd2_free_dma_desc_rings(priv);
 
 	if (dev->phydev) {
@@ -1053,15 +1104,6 @@ static void hix5hd2_destroy_sg_desc_queue(struct hix5hd2_priv *priv)
 	}
 }
 
-static inline void hix5hd2_mac_core_reset(struct hix5hd2_priv *priv)
-{
-	if (!priv->mac_core_rst)
-		return;
-
-	reset_control_assert(priv->mac_core_rst);
-	reset_control_deassert(priv->mac_core_rst);
-}
-
 static void hix5hd2_sleep_us(u32 time_us)
 {
 	u32 time_ms;
-- 
2.53.0

