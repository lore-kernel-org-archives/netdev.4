Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735556;
	b=DSfLQKkI5AaL2hpcSPq15pbgdpwJ2Y47jb9K0fT43/FlUQA0GZHjaj0FMnUcAuQ7BKu/
	 b5cADXhj1DUg3Hsj2zAx8/DHelF3dLF52X+p/1lZgrdiKBZHKK2Lzal22iz3tM2+pqw+K
	 w1/axRvwVG9RZeg4geB0ZNATM5JtlSFAvd3IWy4eJ5H5+m+VCsZaE8OLfI4BIBq6Dygf3
	 9NEnt7sEHqnl64VYTV/6sL8Fmp3JfMbo/Jz0Kh3+ZCdTO3OSTCYbzHPfwc/F3CUKSPDPt
	 23dcWlX0nOGR9v84/uU1KXyKiCmNTUgFpElfeW9siIbkEcga6k9c78Ms5DsxEJVFDMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JKu0bM0/CBK9qjWFC8AaHAp7F9VYzpktRVLSgnq+Nps=;
	b=mZ6caVrNvunUDTdvhRK4FgugEX6OiW6DfcUxBfjBiRvim5hrJgw3npKCgP3dSEMWVMQu
	 s6VgOkFQOTFgvAb8fifDnvivuGGdbAQ9coTABvgcBPvV/HkLV4viIabLGUXUDmuP+CJkK
	 fQQsEPVBDVKicNij2ayWo4j7fxWiZAmAy1a9NTD1E1uc/KEGb3Dz31eLsVHhPotoMnMJ/
	 qqvUvk965cxijCBTAueUgzx0ioBKqg2KSqojvrkDn4hcNDrkGVABceGsKdLMhTHIA/ylr
	 BO+NAm21yz9d56BxPfJ/Es61sxFLuD9gT0DpPZNcv7BTHHX5HkwPFjMKkBb9ZdnYPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMTZsnE8;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D89B606A337
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D89B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMTZsnE8
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86579a5c818so1918868a34.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735554; x=1798340354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKu0bM0/CBK9qjWFC8AaHAp7F9VYzpktRVLSgnq+Nps=;
        b=SMTZsnE8cI/kGAyd2dxrK1e8IHKFmsW0AqYkEn8cwDEri+VgbPyW6o8f4K+4eA+fd7
         d62DvvvWvlY3WlBTg5CQvlZqZw9v2Rsd7pt9hi3sholZIZXG7nRmnqJKJQVx4VaDMz5v
         7ivF/fWb/Ro2o+jIEjsulT0613OCkkEERrxswRt8QOOytBxMraht2yEUFk8yGKLFwU/t
         dLi1KzgjCbMBXbvPzDep4StcTP7kQnpKdrVfBgGKf/nwRUqT3DJJOOiqb/Wk0ISfzeGb
         LtAlDJoYrJiarZV6zjj97cQM0anVEeUaOT/ZDqI2EQpS2ZwU3F52LV4lglpPo72Lfxou
         PG6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735554; x=1798340354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JKu0bM0/CBK9qjWFC8AaHAp7F9VYzpktRVLSgnq+Nps=;
        b=rlwntqGkrKFsxWM6ejO5P/w0FSLH77PvVV2pCPloMglpx7erX2/UI8tiFZvMsUXgZs
         ITFq+qBi7Ie2xyVKjbvekI0U8sTRTCEuLRyZtIi2N0ttLsHd7wkAIORfPBCYdQ9MDa7M
         zkOmoGSbu91jXm0tXmF2CQIIlyP1zm6xTRlaxzTWCvW/kq5UXUd49wVKVxD7JrLUUOzN
         xLmslwoUEGm3Ixre5VhytvYh/rbHclzM/pZpjlDbSILwaA1KaONBYEJw7qOBKgY1hQ5j
         2DfsAorDb50+TEWHb0OBas17AkGmnSCx0qir8v580MZF+ZmL7A0QI2Fcbr4Tk3hL4KbU
         vhtg==
X-Gm-Message-State: AB4q+uHjUxM6drbFg6cN3YnCp/E+KDwXjSnSc78xsZIHkpgD7cOoyJ5v
	YM+230ec3Y29LLXQNji9lSDTzHLz1v87ABKiUDTKRr4MrHR/oQvAGbTK
X-Gm-Gg: AZFdTZcTEm4ypJtgxxg+JJdS1ge2o2e7/A0BUXUewTOHDptDNgREKh/Q+Qbe2KbrmIb
	giJ5v1ictwLMb4GSJTFzZWDWLFEjRIIEXmrjSE7Ju2rWBDTJdJHtw5tCsv45E5aP352ZAitepX6
	WYmzl6pXP6bgQH/QDhKMyQtqM2QLao6nqtJtQ0IEgX0v6gtjqOe1Kzb23NcrSmtP9aRoiRvFGEv
	i6mAfaXdgZ5jkcsV0JtC/1POdJMXKDHWpS9kcItlH6ViJn15+FL7UW60S5JGTq+ZGbEq7Z4tZBi
	B0GuFpxpNTOBjeKZuG2MnKlsd1orARjXKPeN/LXGFg1EKgyRxM8a5PwR+VaAyAiJPnAmVkUqX68
	SF2W0Csd83wNSLit339iXuZ0ua+IM5ts2IE4tqXNH4XrnYn34WCTkWWVS5os5ytWVeX3UiVBCmk
	jdlDvwjDjlWUWUQXuUxXz2sl9ID7oB+RXzzVVg9s880N4BFC0Q/6CCeajEFaRyPA6ezkAxtdPof
	+LSECae3WFjmgsNr2jIJkxLjbg0Xe7ARcFc0ZebdSsIXwJYjoHGftjTsaj97x73n09xzb3j7wsp
	nav3V13yCVaS25f1zNKfI9j4U+3lyXqtiKrb0AfaKz3hzI1MjqF4o5STA3Kywl0mC3CRi72Ilt1
	oInWtPF0nzm50RMr6f5MgN651QVkJ32xNCh/D2O3k7k+ItvoJz+wVdZEKP4qXnOOGc13hHVcv92
	dmhhYVTMCDcEhIbP+Se5Ienv3GZMh5rthfZlw5B43vp6430dKJlPC4n1G5YXNsNOwnmAQuZAYXC
	RM=
X-Received: by 2002:a05:6830:230f:b0:866:3709:c57 with SMTP id 46e09a7af769-8664e53584dmr2245991a34.4.1797735554394;
        Sat, 19 Dec 2026 18:59:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:59:00 -0700
Subject: [PATCH net-next v7 5/7] net: stmmac: dwmac-sun8i: serialize
 receive control updates
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-5-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Attaching or detaching an XDP program during link-up can undo the
negotiated RX pause setting. The XDP path stops and restarts the MAC
without stopping phylink. If set_mac() reads RX_CTL0 before flow_ctrl()
updates the pause bit and writes it back afterwards, the old setting
survives even after the MAC is re-enabled.

Serialize the RX_CTL0 updates with the per-MAC spinlock. Keep the
TX and RX enable writes together and rename irq_ctrl_lock to reg_lock
to reflect its wider use.

Fixes: ac746c8520d9 ("net: stmmac: enhance XDP ZC driver level switching performance")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h         |  6 ++----
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c    | 12 +++++++-----
 drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c    |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c  |  4 ++--
 drivers/net/ethernet/stmicro/stmmac/hwif.c           |  2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c     |  4 ++--
 7 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index cc59293fae40..443f45b1a925 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -653,10 +653,8 @@ struct mac_device_info {
 	bool additional_32_addr;
 	bool additional_64_addr;
 
-	/* This spinlock protects read-modify-write of the interrupt
-	 * mask/enable registers.
-	 */
-	spinlock_t irq_ctrl_lock;
+	/* Protects interrupt enables and sun8i RX/TX control RMWs. */
+	spinlock_t reg_lock;
 };
 
 struct stmmac_rx_routing {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 26e49841a446..f01cbf56a537 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -20,16 +20,12 @@
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
 #include <linux/regmap.h>
+#include <linux/spinlock.h>
 #include <linux/stmmac.h>
 
 #include "stmmac.h"
 #include "stmmac_platform.h"
 
-/* General notes on dwmac-sun8i:
- * Locking: no locking is necessary in this file because all necessary locking
- *		is done in the "stmmac files"
- */
-
 /* struct emac_variant - Describe dwmac-sun8i hardware variant
  * @syscon_field		reg_field for the syscon's gmac register
  * @soc_has_internal_phy:	Does the MAC embed an internal PHY
@@ -666,8 +662,10 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 {
 	void __iomem *ioaddr = hw->pcsr;
+	unsigned long flags;
 	u32 t, r;
 
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	t = readl(ioaddr + EMAC_TX_CTL0);
 	r = readl(ioaddr + EMAC_RX_CTL0);
 	if (enable) {
@@ -679,6 +677,7 @@ static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
 	}
 	writel(t, ioaddr + EMAC_TX_CTL0);
 	writel(r, ioaddr + EMAC_RX_CTL0);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 /* Set MAC address at slot reg_n
@@ -771,14 +770,17 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
 				  unsigned int pause_time, u8 tx_cnt)
 {
 	void __iomem *ioaddr = hw->pcsr;
+	unsigned long flags;
 	u32 v;
 
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	v = readl(ioaddr + EMAC_RX_CTL0);
 	if (fc & FLOW_RX)
 		v |= EMAC_RX_FLOW_CTL_EN;
 	else
 		v &= ~EMAC_RX_FLOW_CTL_EN;
 	writel(v, ioaddr + EMAC_RX_CTL0);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 
 	v = readl(ioaddr + EMAC_TX_FLOW_CTL);
 	v &= ~(EMAC_TX_FLOW_CTL_EN | EMAC_TX_FLOW_CTL_ZQP_FRM_EN |
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
index 1630f1072e55..96bbbf9abff0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
@@ -70,11 +70,11 @@ static void dwmac1000_irq_modify(struct mac_device_info *hw, u32 disable,
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	value = readl(int_mask) | disable;
 	value &= ~enable;
 	writel(value, int_mask);
-	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 static int dwmac1000_rx_ipc_enable(struct mac_device_info *hw)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
index 263d6da15c00..c4bda9efe5df 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
@@ -71,11 +71,11 @@ static void dwmac4_irq_modify(struct mac_device_info *hw, u32 disable,
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	value = readl(int_mask) & ~disable;
 	value |= enable;
 	writel(value, int_mask);
-	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 static void dwmac4_update_caps(struct stmmac_priv *priv)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index e0d7c444e11b..72f0d8b69aed 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -36,11 +36,11 @@ static void dwxgmac2_irq_modify(struct mac_device_info *hw, u32 disable,
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&hw->reg_lock, flags);
 	value = readl(int_mask) & ~disable;
 	value |= enable;
 	writel(value, int_mask);
-	spin_unlock_irqrestore(&hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&hw->reg_lock, flags);
 }
 
 static void dwxgmac2_update_caps(struct stmmac_priv *priv)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..df7ce8051ff5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -341,7 +341,7 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
 		needs_setup = false;
 	}
 
-	spin_lock_init(&mac->irq_ctrl_lock);
+	spin_lock_init(&mac->reg_lock);
 
 	/* Fallback to generic HW */
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
index b6b5ef7c8fc4..8b1ad7e1445d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c
@@ -73,7 +73,7 @@ static void stmmac_fpe_configure_pmac(struct ethtool_mmsv *mmsv, bool pmac_enabl
 	unsigned long flags;
 	u32 value;
 
-	spin_lock_irqsave(&priv->hw->irq_ctrl_lock, flags);
+	spin_lock_irqsave(&priv->hw->reg_lock, flags);
 	value = readl(ioaddr + reg->int_en_reg);
 
 	if (pmac_enable) {
@@ -88,7 +88,7 @@ static void stmmac_fpe_configure_pmac(struct ethtool_mmsv *mmsv, bool pmac_enabl
 	}
 
 	writel(value, ioaddr + reg->int_en_reg);
-	spin_unlock_irqrestore(&priv->hw->irq_ctrl_lock, flags);
+	spin_unlock_irqrestore(&priv->hw->reg_lock, flags);
 }
 
 static void stmmac_fpe_send_mpacket(struct ethtool_mmsv *mmsv,

-- 
2.53.0

