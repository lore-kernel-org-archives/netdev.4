Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741876;
	b=bJECiV5AnSP+tokjccI04grV/BQDB6F1aCnlokoewB18FDjkOIIivBCJCySN7ZyRO5f0
	 1rA03b8sZ9LgDkBYqaNwZYN7dYedVSKfLhsroVvrqqWjrgcBEvL7bLCTzDgYodH3Q0rPd
	 K1ajUi+mNUpL3ZglsmvICbNVhI0wp1t9MDRtKJ6wtLhA5Rs8IA7/xMJVFzis7a9VLuEdW
	 gCYO1Uhnuk2sDDkNFBDq8dEkbYRHTbZvuycd+oYeeSouTF8ZLNgX+g3T6DAt+IIHnKuqb
	 tG+mBSUik7sFcn5Ify7KqBNRDv8Dm8sg/520z7hUEoyrBeLzDlZooorzSGe8AGqJYEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vbPozrZV28VLNJoveG5gSYcZY+Hez4sq0c1KK+HgF5E=;
	b=OKYe4lO6crbzStRWV0PolmdtUas8E78Tk6n81VolJ0Bz7FkcM6mPklSzWNJk+L91i7UF
	 NdpxZEFncLdeMnZ0MDI+LMFo3uj+78QEVHaPoeBijXV1QHAaQYueLoTZs1p9TWtw6dw5I
	 wVQSEg0liEFLcVJhPmza/ErA0tfk82h1EnIPkL1YHwBY5hRdwBha0mSNRZCHL/avgy3TN
	 Myoara+pMFjwC3dDoFTyGYc7bQ9jqJKFPi5PMh2ppytx0geHjkgEbWsq1FEQqC8sIg1CJ
	 Ua+OeFx3ZNyLannRmtfqF++Ez7Qj9xeObXAzFpM8uAd5qg2CNneA7k5RoGwWkerT59w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Btz3Aum/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7A860A2623
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Btz3Aum/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84A41F00A1B;
	Tue,  8 Dec 2026 14:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741876;
	bh=vbPozrZV28VLNJoveG5gSYcZY+Hez4sq0c1KK+HgF5E=;
	h=From:To:Cc:Subject:Date;
	b=Btz3Aum/3061dzyn4Qi1HjwJdMRlA6u18NR6TNgJ4yvq3W5svW4tx3hZGb5xAcvQA
	 T5AKEjsiIJxKdnakoETfNq7UmuJ0hfROdsl3vBRbmnwxEk2yo1Pwo3hyDW/WdNzGnw
	 ZMGJ4OxS38Ent1qLun3bd5G72yekS2nMKzXI7SJ1qkNmOUqP71NewSCpybO9Db+laA
	 jHKZrypAH1PhmxEqiRFF4xQXuiQTomGxNRhGQax6IaroisLib57frU/ItZ7qA6dzN/
	 xD74oQ/9xRhzzDaiTsV2LWAW2mKNkOdPNpg5/SmRVEjxZ7PZX2vu5sMfE0mlPKDCzk
	 lGHaEHVfbrfvA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Christian Marangi <ansuelsmth@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net] net: stmmac: update dev->mtu before reopening interface on MTU change
Date: Tue,  8 Dec 2026 22:57:47 +0800
Message-ID: <20261208145747.2358314-1-wens@kernel.org>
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

When changing the MTU on a running interface, stmmac_change_mtu() tears
down and reopens the device via __stmmac_open() before updating dev->mtu.
__stmmac_open() calls stmmac_core_init() (e.g. dwmac1000_core_init()),
which inspects dev->mtu to program MAC jumbo frame control bits such as
GMAC_CONTROL_2K and GMAC_CONTROL_JE. Because dev->mtu still holds the old
value at that point, jumbo frame bits are not updated until the interface
is bounced down and up again.

Update dev->mtu before calling __stmmac_open() and restore the previous
MTU if reopening fails.

This patch and commit message were drafted with Antigravity (AI coding
assistant) under the author's direction and review, compile-tested with
W=1 C=1 on arm and arm64, and hardware-tested on Rockchip RK3328
(ROC-RK3328-CC, DWMAC1000) and Allwinner H616 (Orange Pi Zero 2,
dwmac-sun8i) by raising MTU on a running interface.

Fixes: 347007968744 ("net: ethernet: stmicro: stmmac: permit MTU change with interface up")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index b3524d46863d..f1000259475c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6386,6 +6386,8 @@ static int stmmac_change_mtu(struct net_device *dev, int new_mtu)
 	 */
 	if (netif_running(dev) &&
 	    (dev->mtu > ETH_DATA_LEN || mtu > ETH_DATA_LEN)) {
+		unsigned int old_mtu = dev->mtu;
+
 		netdev_dbg(priv->dev, "restarting interface to change its MTU\n");
 		/* Try to allocate the new DMA conf with the new mtu */
 		dma_conf = stmmac_setup_dma_desc(priv, mtu);
@@ -6397,8 +6399,14 @@ static int stmmac_change_mtu(struct net_device *dev, int new_mtu)
 
 		__stmmac_release(dev);
 
+		/* Update dev->mtu before reopening so core_init() sees the
+		 * new MTU when programming MAC jumbo frame limits.
+		 */
+		WRITE_ONCE(dev->mtu, mtu);
+
 		ret = __stmmac_open(dev, dma_conf);
 		if (ret) {
+			WRITE_ONCE(dev->mtu, old_mtu);
 			free_dma_desc_resources(priv, dma_conf);
 			kfree(dma_conf);
 			netdev_err(priv->dev, "failed reopening the interface after MTU change\n");
@@ -6408,9 +6416,10 @@ static int stmmac_change_mtu(struct net_device *dev, int new_mtu)
 		kfree(dma_conf);
 
 		stmmac_set_rx_mode(dev);
+	} else {
+		WRITE_ONCE(dev->mtu, mtu);
 	}
 
-	WRITE_ONCE(dev->mtu, mtu);
 	netdev_update_features(dev);
 
 	return 0;
-- 
2.53.0

