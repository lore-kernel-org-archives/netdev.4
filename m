Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158742;
	b=WI4riq70hgRw0/mGgefsbnxLlkKHr/iUqdrddbpM+bsbUWLLVuYy/zgM0N1lYZ9G9Y6n
	 pGFlToolPUbI3ogaYu9g9vEVX4rH8kFwBCjQOyRedU+I7IyMPlsas/68DMkcl4ecDfqeR
	 yJJgBHxAs2zZWCFZdiD/E9wT1XknT9mFjIAnRfkVYt+BRXbTi99jTBY72of7Uc8HFCUNo
	 KJU+EhzTD3rTB5FyVfETTM8/ZwWuOCCMKRE1aCuli+lFEtqz5ojIRVrT40XN7/zQgh5PT
	 K8vqaq0wJfcyZ4AE0DnpoJoZ2VkvQ8ZizViHwDGoJx1rz5hMnLWhYXMmn3CWQEjL4aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=glVL72V7jAJW0qn2jio9bwm3El8QX+beS/zyKEIbR9s=;
	b=iJJMJu0Fxg6n0qMveLfYePtttxW0bcPlKfVhGOimn5fXnBFOkeL5WgiH8w7WOCbpjJwc
	 my5bBxzpWpK53cA0tW+T/4iSn0fq0jTQDtmn/nlWyJ0jBMtCGXErw9YlNbiqlyy94GMmu
	 ldimw12KkafEFfqGCc+uGFkI0oZ7Xty+K8i52UHcpRDjig0uGgiK2xtxzZHUQz/ZxGYSE
	 lPCx6w1pXg1CTeDdJH+i2rohpQ80BAQE5dFY5wwfT0+MTI248FVoK7lHkShV/CSs+rpPu
	 PkvGabx02r1i4zdc5vOn7fZ3ffNTB0cGgjeEd4sxG1uUcFQJCKpxIvGQdxBQR7vuZ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Osvw3Ejk;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB189606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB189606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Osvw3Ejk
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1106828a91.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797158741; x=1797763541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=glVL72V7jAJW0qn2jio9bwm3El8QX+beS/zyKEIbR9s=;
        b=Osvw3Ejki/mla+Qnig6oq1j3k1KvLi3JA9/Ki19je1npk1EE6JdqWomkiS+8uqnWgF
         PbpG+LZQk4/6WtVKha8JOQ/D60N4cEVeNWNPsuK3RWHquUI2RncsMk0Pw1gHINodsvr8
         shpmC1p2ZTQ/G+pDTvnx2YGEx47PMuPGpsdTyqVFanwico7hK40n4DJ0Gh5SyW6CSxgN
         6tEp+lHJHJthSvmR8uAkAH0nW3IZpC4xgaibJri9z1NoCX8O1WUgW/Bh0hySozQtVTyS
         W//nj1WjvdBv/Lo3Emg0m/xAjYYZCTAGqOLWbFFMJUgEPTJWPDcswn7dtgJPYSnva5f8
         Y33Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158741; x=1797763541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glVL72V7jAJW0qn2jio9bwm3El8QX+beS/zyKEIbR9s=;
        b=StKliaR+Ph3aGuvLM9r97JxedP/5VkmIAi+J7msAUzEaqfz4fPW50HLZmdt+4TCZUB
         2LQlwGxkafnwpT4HiQ1xQ7N2+LVG2XMFHZqTHjZJk19BWrMXES6+qGUY9nBTeLDL+XSL
         ecLel4mnt1nmITUVHkdubsTv141woYRwnm1mtPWMBprSynHaInU3WcTEyTtoQ/i0hEx+
         NB7GKSyfeXSZDA80K5wnwSaErVb+SixCBmU9PH8ced356gTe5DioNBnWptu//FhcB2wh
         nDfx37NsnARE7+gJXQkGwebJ1TKfZ0RP41XETJXzJtTx6ghWzmxhvEDGWUAP4RWVKZqi
         CUHQ==
X-Gm-Message-State: AB4q+uHir5MFtBqtgHNTTtYij4Be56bFlJPDz6Ohhbj8EVl6jdsfdWeC
	SiLaVykysIYkJd8zd1VrdC735Zordqbw4IuTqCA8q7PmT6Wnr+BzuY8LJo27Vg==
X-Gm-Gg: AZFdTZd4UN1M3/p1UzLKVjv4g4/jxLFPoPQIKevIS4SQoFlfOqqS6wN9kXrPqB4glgK
	Hz1ShnulV+43jsOxZSNG+zGDuTIOBXmlMgqH2AL9syn4dexGwqigZNdntV0ho0PM6EiZKmlNAAo
	JP63Pf+uAXRT3OYWCrqi593vAYiapmBt8iXAPq8RqaNePshBW23NjP3dEcYTtr8hI/QbPQ1VhHf
	wVXoq8jgYZc0eXS7ACWYFNUBwBnVQP2H0CZS9ahPD4lB6AyUtTcOH5Hp2SgjERKP05TKlJ7MN9c
	klzwJWFlK8o3NPOyKZGUHqw8C55yBW0iNCBRwReUkgEy2Wwzo2ZAYjZVgO8K6u1bLpjQ5rTH1ur
	Z/wNnZIZtl9zat+6cdGWJ/bru5YL1E90ZJSnnlBBvxAAAYrWHk0DtdlxmrW10LZ92evjhARYUJn
	fdr4ULcTIn015061cJweO7fqos290ug89QqsH5JcnPOyKx7iEGHVRx1L7r/NuWXKQjli1IkIEL7
	afaKsGGE8ktMaEYFv5ujjygG4H7oPalSkSitd0Q2oQBqP4XFZwrUj0BQKPfja/0hOT25vV6ex1A
	jvmehs8cdlq1Mk0NNQ6BehYXKEOM3u8843KU1e6lNY2/q8xknapLKet6
X-Received: by 2002:a17:90b:37c3:b0:3ac:b2e6:3181 with SMTP id 98e67ed59e1d1-3b8ea02ca6emr2532966a91.37.1797158740891;
        Sun, 13 Dec 2026 02:45:40 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm11889452a91.8.2026.12.13.02.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:45:40 -0800 (PST)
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
Subject: [PATCH net v2] net: hix5hd2_gmac: fix memory corruption across interface reopen
Date: Sun, 13 Dec 2026 18:43:53 +0800
Message-ID: <20261213104355.1979878-1-mmyangfl@gmail.com>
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
before releasing the RX ring"). Mirror the approach there and reset the
MAC at open. Drain the buffers before freeing to avoid possible
use-after-free. Reconfigure the states that is cleared with the reset.

Fixes: 57c5bc9ad7d7 ("net: hisilicon: add hix5hd2 mac driver")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
v2:
 - read BQ_WR_ADDR instead
 - hold the mdio lock with the reset call
 - reconfigure the phy after reset
v1: https://lore.kernel.org/r/20261211230158.1551784-1-mmyangfl@gmail.com
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 56 ++++++++++++++++---
 1 file changed, 47 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
index 12a5657653f8..0048d444a12a 100644
--- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
+++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
@@ -283,6 +283,40 @@ static inline void hix5hd2_mac_interface_reset(struct hix5hd2_priv *priv)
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
+	while (done != posted && time_before(jiffies, end)) {
+		usleep_range(50, 100);
+		done = readl_relaxed(priv->base + TX_RQ_WR_ADDR);
+	}
+
+	if (done != posted)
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
@@ -843,6 +877,12 @@ static int hix5hd2_net_open(struct net_device *dev)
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
@@ -853,6 +893,7 @@ static int hix5hd2_net_open(struct net_device *dev)
 
 	phy_start(phy);
 	hix5hd2_hw_init(priv);
+	hix5hd2_hw_set_mac_addr(dev);
 	hix5hd2_rx_refill(priv);
 
 	netdev_reset_queue(dev);
@@ -869,10 +910,16 @@ static int hix5hd2_net_close(struct net_device *dev)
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
@@ -1053,15 +1100,6 @@ static void hix5hd2_destroy_sg_desc_queue(struct hix5hd2_priv *priv)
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

