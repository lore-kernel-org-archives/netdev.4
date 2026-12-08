Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744189;
	b=eVzVJCuVUSSGwtHcqw9sHrXfgDO9leuRzMO0ItbdQH1cZVfgig4zqex/HSKLgjbHsEas
	 udNuaJUcM7mDM0ydCTUn1YeJxyTRCP0wApOgCzKAiEX7vIauxe8OHxkbTqnHrU1b/ipdt
	 JHhPfsfWs+X2IGNxn5MfpeKjHO2z0S0QVZJjQ39SC7fSilLP/ob0jssODmHIBWBPJpyEm
	 0dicQY1HqBqRBaSsEQyed8YNfC/r73nBv2cP3umRPzb6Ctn0gOXtJjWMV8eG27JAOl2AY
	 thQ1jFZqtdYtC1J1adkJhVSnCGEAMAMAwfyQukr90H1dl0GyM60xCAjElH4sb1sFutA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r5KjB+p52d6hGevjKxYoztZ7zloiDQzsaaXzh8vv8bM=;
	b=qXFF9UyUxhqoZCCv97dcm72EKxyTDIANP/W1dLISLiXCgz++W3iXyt+FQQF8jSuKCebE
	 WbKYiUdSkqbj6tv1yT/3D+DK2SaYklxgxM8HxrltO+K7iOI37BoMcDWx/1xVEtr4OGipH
	 kXX/foX4oObjI3psFfBh/E2qsrss3xbm6S5JcVQQp5UGkPaiTeXexKcgwtGcttcZW8+dZ
	 twQabquM6iEo0kHkUKrv51Aire/T2mpNy+TWkjyNoiC66tCWBo0AnBvgydSuSQxOP71Hi
	 OEaOFL+qr8f2uE59dCcgNI609TXihQk9QG8msJjEDNY1S4rr9R6Sm9VDbZ/QPInsDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Nk9MhtPk;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AD1606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1AD1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Nk9MhtPk
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so304711b3a.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796744188; x=1797348988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5KjB+p52d6hGevjKxYoztZ7zloiDQzsaaXzh8vv8bM=;
        b=Nk9MhtPk8+AHt78A2Z6olq/Fnp07jVAvHWLOeSD4E6zmeZBPAl9aFrZMzYuWUMr7el
         +yvVQWIpNgCTTwTVMja3VT5AeofxRckTuJIdCfxFsgz8Q6U+3c7PlfsQy5smvVdG9W1W
         Esa4Bjv0Eam4+o3o0sFAvaKdxMHiH5zR8rwtgBlba29sxNvKUkTYZBtkwq80ZhlcyRHZ
         kvqIIYag3fXQp3QQquLjoy6dQ3GEX+CZuVR28rwxIQP6tf4m772N+yHJBjwzKA9p/tAw
         3nSgXWKXkdVRccnh647ZBjBSHDbnnvR4CIK4mSlPMTChXLrilmtbSyzZOX98t0mQf/XB
         R/IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744188; x=1797348988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5KjB+p52d6hGevjKxYoztZ7zloiDQzsaaXzh8vv8bM=;
        b=wijBWCdzXCtCD12iHQAZtyAg+r7IORAteDVN3HS/38uxJAFpcNg6JOs4t6r7u+j3Tx
         Q9JO7NyraDmdNyr9FSVpEICOVnP7t6b3FBvfebeh/JwQ60aD9V4yHNNZllCrhiptUM0r
         DEnUKzG7KnjZpMPCKsq3IN0VdAZXvJj/ivj+vMMGrIT5acU0teYQ/DufSdwvCcVf1PV9
         6bKlvHqvXRlJ8BwjnarvDqPtTd4jqXaqfPTEQRrigH5P9ChX5vBg0jIHLYxzCA5WJ6L8
         p5viAbDAUXs7D0dUeav9hxiwnYUZWPPyh6cZ139HUuThveipUMPaqrqlDly18vHZA41o
         w2Zw==
X-Forwarded-Encrypted: i=1; AL+hErFwEAPSDP6U12yWO2z2oaT2zOAJJMUAYRXeQpjYkAhMLTUeO78MiHrbWPTjkYu3uXMqvira+Qc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hgAjC6Np4pQ2jZaKJXDf1ZeziRUkJYGBo5d9sNn9RSXF/VSzr
	P72BE+9Tsh97Qb5XsVv3vLbWnyeCiliAm/WLKyyfpZ1bD5JH0RDtH1MpskSLf5FzLw==
X-Gm-Gg: AZFdTZd6DKKhAeugCnInKje1vx7SYrodE3Ng38Sx190KGUdlsfeD9Mt1KRMdOhjjURz
	qlYb/9rv1jzgRttUCJzuK/L+3iUN6PC+OTqZKDoyiKYeg/bXzxqqRpPmA0hBuGLwPC9Q30HLtsB
	wFP4EhiuD44QBZx7o28PRdjvqVCteUgOsb3knmqPUcvfFgPTY/vXtYTdYdh9rAxgp6TZ72sjzV2
	fRZFpLo8lw+XriKF/o3dt2inTh9S3M8F5Z6cfP57lW5KDKR0aa67rOCwNmveUFbsodOmmcL62wC
	HNUO7mpei4dldNBoCCb5rYy0cRKWDM0u+MoNcO36mA9qu3fgRn07cL//GshDlhgM07UJHAUeoMX
	AokI8/KfSDPKLNU0bir2zE4fiziTmIelecyJ3IUVW0cVaRKubEWuAe46IU9W4C/C2jReOAzBDZI
	0/cmM+oCmUDO5jspP+wDMUkcWKneO9YAKscM5Renlm68mWex+SXL4fLeMTtMT7zvb2dQJz//g4M
	XPM5CU2/WNZE/Cu7T2WUU82/TrysV84bYTJyGt3pb9UWNNfXiq4ASmEZ97eCSCq5CHDYfM4isoe
	TaMdmZPyu410FhNe/3Qzu2Moy2bqgchsc83NpqKyGtMDzpYjCswXUgfUsaMVHtMGF2WBeeUG8ka
	9DnWSX464NZ+IyMZ/20c=
X-Received: by 2002:a05:6a00:22d1:b0:8dc:7ad2:b91e with SMTP id d2e1a72fcca58-8de2cd40a36mr12103756b3a.20.1796744187890;
        Tue, 08 Dec 2026 07:36:27 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm5393874b3a.56.2026.12.08.07.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:36:27 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 2/3] net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
Date: Tue,  8 Dec 2026 22:36:11 +0700
Message-ID: <be42fb213842b0e3dab92cfefb8a3a238c559ead.1796744156.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796744156.git.jjc@jclark.com>
References: <cover.1796744156.git.jjc@jclark.com>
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

Delivering external timestamp events on XGMAC needs the timestamp
interrupt. But with that interrupt enabled and ptp4l transmitting, the
interrupt fires continuously. On a Terasic DE25-Nano, a CPU stalled for
about 20 seconds and the TX watchdog reset the adapter.

This is because a TX timestamp waiting in the MAC holds the interrupt
asserted until it is read. The TX path reads it only when the packet
completes, and the interrupt handler does not read it at all.

Make the XGMAC interrupt handler read a waiting TX timestamp and hold
it for the TX path. The TX path takes the held timestamps in the order
the MAC captured them, and reads the MAC itself only when none is held.
The TX path's read of the status register can also clear the interrupt
status for a snapshot, so the TX path reports snapshots too.

AMD's xgbe driver, for the same Synopsys IP, also reads the TX
timestamp in its interrupt handler.

This changes how every XGMAC collects TX timestamps, including on
dwmac-tegra. It was tested on Agilex 5 only.

Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h  | 10 ++++
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 55 ++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |  2 +
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  4 +-
 .../net/ethernet/stmicro/stmmac/stmmac_main.c |  4 +-
 5 files changed, 64 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 17cc0dc7e79d..d77628c690a4 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -12,6 +12,7 @@
 #define __COMMON_H__
 
 #include <linux/etherdevice.h>
+#include <linux/kfifo.h>
 #include <linux/netdevice.h>
 #include <linux/stmmac.h>
 #include <linux/phy.h>
@@ -624,6 +625,9 @@ struct mii_regs {
 	u32 clk_csr_mask;
 };
 
+/* XGMAC: TX timestamps held for the TX path, as many as the MAC's FIFO holds */
+#define STMMAC_XGMAC_TX_TS_NUM	16
+
 struct mac_device_info {
 	const struct stmmac_ops *mac;
 	const struct stmmac_desc_ops *desc;
@@ -657,6 +661,12 @@ struct mac_device_info {
 	 * mask/enable registers.
 	 */
 	spinlock_t irq_ctrl_lock;
+
+	/* XGMAC: serialises the reads of the timestamp status register, and
+	 * protects tx_ts.
+	 */
+	spinlock_t ts_status_lock;
+	DECLARE_KFIFO(tx_ts, u64, STMMAC_XGMAC_TX_TS_NUM);
 };
 
 struct stmmac_rx_routing {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 08aead998941..d5bdc6637656 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -20,6 +20,7 @@ static void dwxgmac2_core_init(struct mac_device_info *hw,
 			       struct net_device *dev)
 {
 	void __iomem *ioaddr = hw->pcsr;
+	unsigned long flags;
 	u32 tx, rx;
 
 	tx = readl(ioaddr + XGMAC_TX_CONFIG);
@@ -28,6 +29,11 @@ static void dwxgmac2_core_init(struct mac_device_info *hw,
 	writel(tx | XGMAC_CORE_INIT_TX, ioaddr + XGMAC_TX_CONFIG);
 	writel(rx | XGMAC_CORE_INIT_RX, ioaddr + XGMAC_RX_CONFIG);
 	writel(XGMAC_INT_DEFAULT_EN, ioaddr + XGMAC_INT_EN);
+
+	/* The packets of the TX timestamps that are still held are gone */
+	spin_lock_irqsave(&hw->ts_status_lock, flags);
+	kfifo_reset(&hw->tx_ts);
+	spin_unlock_irqrestore(&hw->ts_status_lock, flags);
 }
 
 static void dwxgmac2_irq_modify(struct mac_device_info *hw, u32 disable,
@@ -1159,6 +1165,11 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
 	return ret;
 }
 
+/* A read of the timestamp status register clears the timestamp interrupt
+ * status, so the interrupt handler and the TX path both read it here, with
+ * ts_status_lock held. smtg_crosststamp() reads it only while the interrupt is
+ * disabled.
+ */
 static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 {
 	struct mac_device_info *hw = priv->hw;
@@ -1170,6 +1181,18 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 
 	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
 
+	/* A waiting TX timestamp holds the interrupt asserted until it is read:
+	 * read it and keep it for the TX path.
+	 */
+	if (status & XGMAC_TXTSC) {
+		ts = readl(ioaddr + XGMAC_TXTIMESTAMP_NSEC) & XGMAC_TXTSSTSLO;
+		ts += readl(ioaddr + XGMAC_TXTIMESTAMP_SEC) * 1000000000ULL;
+
+		if (kfifo_is_full(&hw->tx_ts))
+			kfifo_skip(&hw->tx_ts);
+		kfifo_put(&hw->tx_ts, ts);
+	}
+
 	/* Without an external timestamp channel, the snapshots in the FIFO
 	 * belong to a cross-timestamp.
 	 */
@@ -1204,6 +1227,7 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
 {
 	void __iomem *ioaddr = priv->hw->pcsr;
+	unsigned long flags;
 
 	if (!(readl(ioaddr + XGMAC_INT_STATUS) & XGMAC_INT_TSIS))
 		return;
@@ -1212,21 +1236,38 @@ void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
 	 * read clears the interrupt status, which the dwmac-socfpga
 	 * cross-timestamp polls.
 	 */
+	spin_lock_irqsave(&priv->hw->ts_status_lock, flags);
 	if (readl(ioaddr + XGMAC_INT_EN) & XGMAC_TSIE)
 		dwxgmac2_timestamp_status(priv);
+	spin_unlock_irqrestore(&priv->hw->ts_status_lock, flags);
 }
 
-static int dwxgmac2_get_mac_tx_timestamp(struct mac_device_info *hw, u64 *ts)
+/* Take the oldest TX timestamp. Read the MAC only when none is held, to keep
+ * them in the order they were captured.
+ */
+static bool dwxgmac2_take_tx_timestamp(struct stmmac_priv *priv, u64 *ts)
 {
-	void __iomem *ioaddr = hw->pcsr;
-	u32 value;
+	struct mac_device_info *hw = priv->hw;
+	unsigned long flags;
+	bool found;
+
+	spin_lock_irqsave(&hw->ts_status_lock, flags);
+	if (kfifo_is_empty(&hw->tx_ts))
+		dwxgmac2_timestamp_status(priv);
+	found = kfifo_get(&hw->tx_ts, ts);
+	spin_unlock_irqrestore(&hw->ts_status_lock, flags);
+
+	return found;
+}
+
+static int dwxgmac2_get_mac_tx_timestamp(struct stmmac_priv *priv, u64 *ts)
+{
+	bool found;
 
-	if (readl_poll_timeout_atomic(ioaddr + XGMAC_TIMESTAMP_STATUS,
-				      value, value & XGMAC_TXTSC, 100, 10000))
+	if (read_poll_timeout_atomic(dwxgmac2_take_tx_timestamp, found, found,
+				     100, 10000, false, priv, ts))
 		return -EBUSY;
 
-	*ts = readl(ioaddr + XGMAC_TXTIMESTAMP_NSEC) & XGMAC_TXTSSTSLO;
-	*ts += readl(ioaddr + XGMAC_TXTIMESTAMP_SEC) * 1000000000ULL;
 	return 0;
 }
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 5f62f9645bea..c0560109c90a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -342,6 +342,8 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
 	}
 
 	spin_lock_init(&mac->irq_ctrl_lock);
+	spin_lock_init(&mac->ts_status_lock);
+	INIT_KFIFO(mac->tx_ts);
 
 	/* Fallback to generic HW */
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index febf03bae18a..4ab35774b383 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -400,7 +400,7 @@ struct stmmac_ops {
 	int (*rss_configure)(struct mac_device_info *hw,
 			     struct stmmac_rss *cfg, u32 num_rxq);
 	/* TX Timestamp */
-	int (*get_mac_tx_timestamp)(struct mac_device_info *hw, u64 *ts);
+	int (*get_mac_tx_timestamp)(struct stmmac_priv *priv, u64 *ts);
 	/* Source Address Insertion / Replacement */
 	void (*sarc_configure)(void __iomem *ioaddr, int val);
 	/* Filtering */
@@ -486,7 +486,7 @@ struct stmmac_ops {
 #define stmmac_rss_configure(__priv, __args...) \
 	stmmac_do_callback(__priv, mac, rss_configure, __args)
 #define stmmac_get_mac_tx_timestamp(__priv, __args...) \
-	stmmac_do_callback(__priv, mac, get_mac_tx_timestamp, __args)
+	stmmac_do_callback(__priv, mac, get_mac_tx_timestamp, __priv, __args)
 #define stmmac_sarc_configure(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, sarc_configure, __args)
 #define stmmac_config_l3_filter(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 15a3fa41879c..e483959ffda0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -549,7 +549,7 @@ static void stmmac_get_tx_hwtstamp(struct stmmac_priv *priv,
 	if (stmmac_get_tx_timestamp_status(priv, p)) {
 		stmmac_get_timestamp(priv, p, priv->adv_ts, &ns);
 		found = true;
-	} else if (!stmmac_get_mac_tx_timestamp(priv, priv->hw, &ns)) {
+	} else if (!stmmac_get_mac_tx_timestamp(priv, &ns)) {
 		found = true;
 	}
 
@@ -2741,7 +2741,7 @@ static u64 stmmac_xsk_fill_timestamp(void *_priv)
 	if (stmmac_get_tx_timestamp_status(priv, desc)) {
 		stmmac_get_timestamp(priv, desc, priv->adv_ts, &ns);
 		found = true;
-	} else if (!stmmac_get_mac_tx_timestamp(priv, priv->hw, &ns)) {
+	} else if (!stmmac_get_mac_tx_timestamp(priv, &ns)) {
 		found = true;
 	}
 
-- 
2.56.1

