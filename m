Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506112;
	b=5N8GtOngdb5M31TqoCUAMxgOtyqm0axeW7mBqfAkaJoQK02PDBvmvCKPtQyvsh9axYh6
	 l/9S9pkGDrukhlXyPhHt1OrZTSzKEWC5s04iq3vQVWS5jOuFi/t7FsNubF29sD4VeD8x5
	 siOR4MjjpAwSspCx602fm6Sdcb/2ktPM79lp7DYGDiU5whcUg4Y+mQk8ye5JiFhuXIdbg
	 SBW+FVOAjQuJdMi0ZXqUhB8roeN33qpTgE+hI6hcNdFX6dyTA6SNphl6bL+mo8lqvXthE
	 sIoYfMFnQ6xjZtJ1JTraR+OH1UXZYvaT4z7FtrYWCG0jf2DLKCkzBxxWao3+hna3tqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jd1t3N4EfiItT6agSwXg8IP6xhtnKsz+yb58CVR2bsk=;
	b=DF/Mp24qGqo9Wk1pOOSASHWE5oWSjDN6lIeZAJQwQ/ssoAK0sIaNjcMtWN/+PQvVhLau
	 3cb2J89gq4G2Kd8Uuyvm42A7e0+be87bTswks7YkqN8tWAbLbCxDK3413qiAYCF96V1Qr
	 KtJ7awYSB1r954V9CHJH1ELhTOFMUgvt4Ywli0Yfe4y+5thM6fQtsItGEBgY4POYsDVyZ
	 3mABITmU3el9JZHJCnRLkDhaoXCzaW1HcTH6PK7wT8vhQZ3dWFXlRkqGRJrQT0Mrx+w01
	 6AwXBtklal78fm9dWgOo7ULwHnwSP5rpaefwzpj7uboevRvA5aEq2NIq4l+gdW50PTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Go2gfvOM;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18F3606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18F3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Go2gfvOM
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f3f8e00920so3270685ad.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797506111; x=1798110911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jd1t3N4EfiItT6agSwXg8IP6xhtnKsz+yb58CVR2bsk=;
        b=Go2gfvOMQZRjzQCup6bpfiBXaqdFp1a2MFG+wxj4wwIVqWk+BU+54qIV9zty6fPZ8V
         G2kuYYLV7XxTPj98S3A/CYOhtPw4BCrFdO8aU8dEqoGuos6WGXIhb7vZiVe2n+u0Z5e2
         39c1nRQT+xYM985TG4d4fqLHoQYJ1qawwZt/KK3n3k2hT27OUDfe0sgBEPch2sQun98/
         EVed2t3a9FcntCd8V571JQCHPtjNQE3+XafqRxMEK0PatpV5wUeEnYB43AZshR1HD9wj
         PF+MkZBvotDQxHhR/99JokXwH43Y3juWtwJSlltn6Cy/bQ6m0/i/3MFUh1HFv6RW+I9T
         zyHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506111; x=1798110911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jd1t3N4EfiItT6agSwXg8IP6xhtnKsz+yb58CVR2bsk=;
        b=qj7/oC3ksWGMEotn9Nk/n+NL+w8yrfZrwzISMa7cRDZFTLS84CjabhryiOKIaLBKO0
         KpT04Fe/5+Xd8Ij/lzihYu6NUcbYZyqaEBgklF2fKvSBit8dm5Tx3qwkj73ncvodfRMD
         BGSIiXAM4lEmCW2Xoqf69ZQ/IAv4BzruJOSIlQrPUCoUTmPPacBhet8dUTBSxjKX/0gD
         hUIneBTH2NJZY61x519UFrmUJ+/+NxBbyMxfAED3VAsOlugAyJ3fvfCcuXq+MEjxm7NX
         /Vm0phOfTwBQDFT5GXeSW73TjIF8VQSKbFKdr0uXwwSp+jS2wlm9C5QZOGF0PsEHc6xm
         lL5A==
X-Forwarded-Encrypted: i=1; AL+hErGhJnZF4fasfUAvIZUlWLycwXCWLaug4LFDyDYPt0E/7ymlltcIf8hW/DUsFqe6EkxwHHDPV6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3hgcOeaY9guwxdxlh9nsNmf5fw0JGjDhIISIiiAetCty2SG5P
	PjgHs23cAcqkCfCYSqPSCREXi37BTKGj/D1znljBzmKD+6RbkWABuTAQV5+tyMakrQ==
X-Gm-Gg: AZFdTZfDw6bSJrL5+K3Rl9nH+73zukGMC0dOyhfcvbaDHt95FnyLeWRwhgsYf5PApMO
	f/F7DH5oyZVfXyjHJjQ4zdiJDEaoHGyAuUes/A43B6ctNuHv7WIcBJ5xeAtk2yjH8Mbhie7L+9/
	ZXUY1PuVWUUzXj3bWjRCPZasnU9nt5UIpvCZ2SCTLVwfgCOJQYnV9bz1XHyc7Xs4EpeV0eGjf7O
	aIi60JQPUILwkad1DCiZzXheGGgiiLFMlpnL3NaqkYqkNJon8B/axUyDacPhYUPFZ2HoYBNrHI/
	EOhkJg4KNrIiRE2sQdqPk10z6QEKPBG6Y9o9MdCh0IfhdYsLaCyAE68WKGAg7kjP6bpo2JL9vaT
	SyHFKe6EvqIyfIbPDtla7unDeI3m1IdC2gLMagkRAPBW0x4HZgWhRdNSoCcDLzSDtnWn1qz7Bj9
	SHvkeRJLc4EeeSshCzNtPcEP7IvN16ey+OcZlcHKLkstgWAhYP9lv4/Ej3xhGjyGSNZpt4yw7qg
	hUg6UAu2UrbFl56JXn7maSW6bWZukMYmASgdk35rO1Yx/dm9kvuR54q0hFF7NalaMJSGz4PZ9SP
	Bfxh39LqhBbaIjiTm6u0jrjsRWgKu9DbOV5SqBboA93398kjfZjwVNhcp0ENGaHl+u2aninKk3x
	BopIewCz4OfzN78IFAgyhtZqQZJgjF9m/hiicNk3g
X-Received: by 2002:a17:902:d2cb:b0:2f5:3b47:af04 with SMTP id d9443c01a7336-2f548691da0mr10932295ad.0.1797506110798;
        Thu, 17 Dec 2026 03:15:10 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54a95032asm13898865ad.54.2026.12.17.03.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:15:09 -0800 (PST)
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
Subject: [PATCH net-next v2 2/3] net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
Date: Thu, 17 Dec 2026 18:14:54 +0700
Message-ID: <895f5d21fd82e348787a37c901bf5d3cd098f873.1797505982.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797505982.git.jjc@jclark.com>
References: <cover.1797505982.git.jjc@jclark.com>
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

While an external timestamp channel is on, this changes how every
XGMAC collects TX timestamps, including on dwmac-tegra. It was tested
on Agilex 5 and on another DWXGMAC2 board.

Tested-by: Zxyan Zhu <zxyan0222@gmail.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
Changes in v2:
- When the queue of held TX timestamps is full, drop the new one
  instead of the oldest, as the MAC does (netdev Sashiko review). This
  is the only change in behaviour, so Zxyan Zhu's Tested-by from v1 is
  kept.
- Reworded the two comments on ts_status_lock to say what it covers.
- The message says the change applies only while an external timestamp
  channel is on.
- Rebased onto net-next.
- Link to v1: https://lore.kernel.org/netdev/be42fb213842b0e3dab92cfefb8a3a238c559ead.1796744156.git.jjc@jclark.com/
---
 drivers/net/ethernet/stmicro/stmmac/common.h  | 10 ++++
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 54 ++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |  2 +
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  4 +-
 .../net/ethernet/stmicro/stmmac/stmmac_main.c |  4 +-
 5 files changed, 63 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 17cc0dc7e79d..ca66248b2e41 100644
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
+	/* XGMAC: serialises the interrupt handler's and the TX path's reads of
+	 * the timestamp status register, and protects tx_ts.
+	 */
+	spinlock_t ts_status_lock;
+	DECLARE_KFIFO(tx_ts, u64, STMMAC_XGMAC_TX_TS_NUM);
 };
 
 struct stmmac_rx_routing {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d24878edb3c3..e34be83f68ab 100644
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
@@ -1164,6 +1170,11 @@ static int dwxgmac3_rxp_config(void __iomem *ioaddr,
 	return ret;
 }
 
+/* The interrupt handler and the TX path read the timestamp status register
+ * here, with ts_status_lock held. smtg_crosststamp() polls the register
+ * without the lock, but only while no external timestamp channel is on, when
+ * this function does not read the snapshots.
+ */
 static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 {
 	struct mac_device_info *hw = priv->hw;
@@ -1175,6 +1186,17 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 
 	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
 
+	/* A waiting TX timestamp holds the interrupt asserted until it is read:
+	 * read it and keep it for the TX path.
+	 */
+	if (status & XGMAC_TXTSC) {
+		ts = readl(ioaddr + XGMAC_TXTIMESTAMP_NSEC) & XGMAC_TXTSSTSLO;
+		ts += readl(ioaddr + XGMAC_TXTIMESTAMP_SEC) * 1000000000ULL;
+
+		/* If the queue is full, drop the new one, as the MAC does */
+		kfifo_put(&hw->tx_ts, ts);
+	}
+
 	/* Without an external timestamp channel, the snapshots in the FIFO
 	 * belong to a cross-timestamp.
 	 */
@@ -1209,6 +1231,7 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
 {
 	void __iomem *ioaddr = priv->hw->pcsr;
+	unsigned long flags;
 
 	if (!(readl(ioaddr + XGMAC_INT_STATUS) & XGMAC_INT_TSIS))
 		return;
@@ -1217,21 +1240,38 @@ void dwxgmac2_timestamp_interrupt(struct stmmac_priv *priv)
 	 * is also set while it is disabled, for example by a TX timestamp,
 	 * which the TX path then reads.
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
index 889e3975fe1c..ca3dc9f360ca 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -548,7 +548,7 @@ static void stmmac_get_tx_hwtstamp(struct stmmac_priv *priv,
 	if (stmmac_get_tx_timestamp_status(priv, p)) {
 		stmmac_get_timestamp(priv, p, priv->adv_ts, &ns);
 		found = true;
-	} else if (!stmmac_get_mac_tx_timestamp(priv, priv->hw, &ns)) {
+	} else if (!stmmac_get_mac_tx_timestamp(priv, &ns)) {
 		found = true;
 	}
 
@@ -2740,7 +2740,7 @@ static u64 stmmac_xsk_fill_timestamp(void *_priv)
 	if (stmmac_get_tx_timestamp_status(priv, desc)) {
 		stmmac_get_timestamp(priv, desc, priv->adv_ts, &ns);
 		found = true;
-	} else if (!stmmac_get_mac_tx_timestamp(priv, priv->hw, &ns)) {
+	} else if (!stmmac_get_mac_tx_timestamp(priv, &ns)) {
 		found = true;
 	}
 
-- 
2.56.1

