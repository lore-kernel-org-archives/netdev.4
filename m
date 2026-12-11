Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030165;
	b=la58GKrzVplMq3qIXZg3oua2JBwNbhFQg2Da6/8bF/mDqawBeEpRPnGWpuIJGRlcv2Z+
	 XVUBDy7vQVDIgLnYcQKKAjo2s2CSmpbtFB5SSfKx0cDWGxdq5KZO7RB//4ycAs+hezR8R
	 1AyUwakwYZTkuvs+zB+vutvzCk0H91Cuol+cw/4hEbRRl+Jz5DD7wUs/Fc6ns9R193eEe
	 Tg4Ap35B6xyeLcILnn8COEh9AEfSK42GRjVTD8pzC7+o7gEeLvW7vTB5t6DFSLnmhmgFY
	 QmY+J9uLv4UK/4ZUlHeCPCD4nVvJhOPjSE9vFqIzp/f9IMa5mRqVBlNIpn7iAgeOLSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pTNTETwEhb219uUfNejZcvpCAEazwbxqM2yarVDh1wg=;
	b=i3V3Rf7gPSL+sBkAeSkkMU5BJs6ueamfgSmPcKCdScWVzqZVKyMf9owyyag19mbz4Ppw
	 RufrZrYxxGLj2lv9je6zY+FVRDBcbHpMvTRyyf8Ucs6cMNUUpmLepQXjGa5kzqprfwFt4
	 4zzVNrhKGBDG3SbiaTxahisr6TYT3lrZPYsswig7LqKaNjOJopUHJDWoAWrj/mODJRjL8
	 pxknd8435vRGJwQDbisnCKMgmylJ5l+VkrXCesB/WRTlS02nm7qnq/UnLUXiLx9Kmazeu
	 ezNFuOimcA//sh1i+MfSAxZ5CNOupGdE4Rx9AO7MKCtovtUWZy6Rxkhi3qKy97ylPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NS/IkoET";
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A370606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 23:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A370606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NS/IkoET
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso690486a12.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030164; x=1797634964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTNTETwEhb219uUfNejZcvpCAEazwbxqM2yarVDh1wg=;
        b=NS/IkoETvPDheQefUokcgdANgeG3WT44vDYjRc9nTLhXJWJHyzFA1vxUFtz496kK5e
         3wkAwnuJR7sue5wbJJ1hu+heJIP8zHVGO2x6wTFmn2fmzrKIXA9Kbn28Yt02Qxn5zcRy
         /oxGSv7ewRfFgVyTp6wt3xCe7bjunPip3dEuM+87fAv4KySyrL3/BxDFGQ3Z1RKhd3gX
         5JCEhBepVURuV3RS23PKqHIKbHIbJy+JGPIew23M0k31LTnQo8VdLnI6qEf62xs81Kmo
         eEiVrbh4q8ncWLgcbDRNAZ4/VYMUxyaq6VZx3ayHWd0bw0LCPgDikbA3K+UVGCIASshG
         mrgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030164; x=1797634964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTNTETwEhb219uUfNejZcvpCAEazwbxqM2yarVDh1wg=;
        b=wr7u03h6jh1xBeB9UwD0W0qpXw7gfeT6AZdkcCrkjpDmaHMr1JcdUO+mWCKwTQdUzs
         FX40VmVCOV4Rus1V5qaKSwYChjVprc6ktC5Tm/4ERKbhMnlvv7qkm/6nsM55F+DyBBEt
         tFWP3mNQtsQWAgG4bqkqfjlXmfPtLNwJM1PBQNci/n2eyeE2ZC+IIi2e5mhfdb9gW/Qs
         Ye+zzn7GZS/6xh+ZvazR+Il103weEC2gFud0odONmN4iHTYRsS3R6+XSWgjdxWVg595O
         CnsR/sjwZZ7G6x57B8ohdMsOQXSkYLhtMZ8gCOATd/ubsuXGgrmGWb0JiTGujwT3aGKv
         D5oQ==
X-Gm-Message-State: APuU4Z/9F/mX14gL9VcRyxVz0wydwa5+lXehrLIudqu2aNJs4t6biWqU
	26tDubrwH0iYJ/J2IbcMW0UkQt7oXdo95WWnUyvMXE0YusJT42hwbLkKKCB54Q==
X-Gm-Gg: AZFdTZdmVAmWIpYHh4Japn4oEMUZepLJSI7avT3KbBy7BSlZGWdWYVGFbfdxrweuLgn
	myK22F83pnjjwc4LZYHZvBSsAcCH8Gs5DWOKpOP7P9U1NKAnhsafDPaotGtCYsRNvW4pv+Krcv9
	ThJzoPTHPd2+hPcDaXOepOQeGgNaZHyw6N2O5eHVplrrWjKNmD0qHEXCf7WAA+KMcz+BD95Q6iD
	Ka4n3uDsK30NHUxA9HXGJeoyu29E8qCy0GgzRBOMtboThvPY1Q6jwCATIs1LTx0I3SWLOwMELg4
	UEEw5A90W+5aYZHIbljAhXghcqCtu36858rSGQkIan3/v6tz9CGco1FV7FnInp7Zx7ZlL0B00Fr
	fCG7m/Qlbw7p/kMn2kRDnosC5lumKgmaRP+aUYRIkkduC1HNdb6Bw/tt1CZhajkJM0LbvbuF4AN
	Pz459bYiq/aDJwMveDMpewG798146gydSeB2+YI+Fwe2eHF5kdmHMCiWUMIrotPOzfrFc761RBp
	cMtQ473cTIXIt2ArJBsdFnOzJWFS/92kdoM+X+jJSdE6x8EQedRpTSLwQCp21E61IMfbN6tZple
	bKTwCyVflT1q4SVMZKvbaHzUsfzGBt/Lozu9ZCO6KhVPWKNUTm+VVaMG
X-Received: by 2002:a05:6a21:3282:b0:3eb:b31f:3558 with SMTP id adf61e73a8af0-41f316764b9mr4063238637.32.1797030163986;
        Fri, 11 Dec 2026 15:02:43 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm2373248a12.23.2026.12.11.15.02.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:02:43 -0800 (PST)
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
Subject: [PATCH net] net: hix5hd2_gmac: fix memory corruption across interface reopen
Date: Sat, 12 Dec 2026 07:01:55 +0800
Message-ID: <20261211230158.1551784-1-mmyangfl@gmail.com>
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
use-after-free.

The reset also clears the station address registers, so call
ndo_set_mac_address() to write them back.

Fixes: 57c5bc9ad7d7 ("net: hisilicon: add hix5hd2 mac driver")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 49 +++++++++++++++----
 1 file changed, 39 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
index 12a5657653f8..3489548d0e87 100644
--- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
+++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
@@ -283,6 +283,35 @@ static inline void hix5hd2_mac_interface_reset(struct hix5hd2_priv *priv)
 	reset_control_deassert(priv->mac_ifc_rst);
 }
 
+static inline void hix5hd2_mac_core_reset(struct hix5hd2_priv *priv)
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
+	u32 done, fetched;
+
+	do {
+		fetched = readl_relaxed(priv->base + TX_BQ_RD_ADDR);
+		done = readl_relaxed(priv->base + TX_RQ_WR_ADDR);
+		if (done == fetched)
+			return;
+		usleep_range(50, 100);
+	} while (time_before(jiffies, end));
+
+	dev_err(priv->dev, "TX drain timeout, fetched=%#x done=%#x\n",
+		fetched, done);
+}
+
 static void hix5hd2_config_port(struct net_device *dev, u32 speed, u32 duplex)
 {
 	struct hix5hd2_priv *priv = netdev_priv(dev);
@@ -843,6 +872,8 @@ static int hix5hd2_net_open(struct net_device *dev)
 		return ret;
 	}
 
+	hix5hd2_mac_core_reset(priv);
+
 	phy = of_phy_connect(dev, priv->phy_node,
 			     &hix5hd2_adjust_link, 0, priv->phy_mode);
 	if (!phy) {
@@ -853,6 +884,7 @@ static int hix5hd2_net_open(struct net_device *dev)
 
 	phy_start(phy);
 	hix5hd2_hw_init(priv);
+	hix5hd2_hw_set_mac_addr(dev);
 	hix5hd2_rx_refill(priv);
 
 	netdev_reset_queue(dev);
@@ -869,10 +901,16 @@ static int hix5hd2_net_close(struct net_device *dev)
 {
 	struct hix5hd2_priv *priv = netdev_priv(dev);
 
+	netif_stop_queue(dev);
+	hix5hd2_wait_tx_drain(priv);
 	hix5hd2_port_disable(priv);
 	hix5hd2_irq_disable(priv);
 	napi_disable(&priv->napi);
-	netif_stop_queue(dev);
+
+	/* Wait RX drained. There's no observable registers, so wait a short
+	 * period of time, as what the vendor does.
+	 */
+	msleep(30);
 	hix5hd2_free_dma_desc_rings(priv);
 
 	if (dev->phydev) {
@@ -1053,15 +1091,6 @@ static void hix5hd2_destroy_sg_desc_queue(struct hix5hd2_priv *priv)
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

