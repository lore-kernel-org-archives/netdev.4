Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361484;
	b=wWl+nVG4L6e2/Wg4BcnL6tok0WRQkcSrQnbzYefGUe9H7/whSE6cOS3NgFJMsx/Wam2+
	 08e6RWtofIzktzP8Ahg3eND7+2p/7BOfMIPAB5DUUatEDZl5uzTk4sMmQZxGnFLQbzXSZ
	 w6i2Nkyph74r7HYsq+nBzLn1HThINNIERAYkKKddw8rwEjKX3NC75tpFtDzH5llZMDidr
	 63GK/+3S31xih5s3nNrZFRVVXoyY8FvuZbPrjNQvKDquDp+oPXnBenhIUCmkIQS7SdKoR
	 jpJvphpWnl6/NH14uOjJIw67RsVMtywgr4M6L5KWq1Yyic/2h073ack8z0KmHVvnCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=AIMAPBB6XilCqOWukilgNulB3Z0bCiA7ERrbgq1GkXg=;
	b=BXtHMwsca9KErWvGQ5ztrseKyBtdSvcTkHwPkTofXXgyQABjMu4/eDrAG9BEr5faLfkM
	 hJilOfVm3946UslFl1IiqF9Bsda5wWuqQlbq5ClxNaiW/6jIpa37IA2myNHT6EneGO8AL
	 ds/jBkwRYubVlN8UBu9i1yw1WCAMGdT1k5yA07VHpgI0rwz9mKymEs8MGcXzTrzdXWm3g
	 heLRL71CWxPjm3x5YkXiJngQ4pffPldt7arI8kXtaShbUPAhT56PisVnfncJEbGCVCae7
	 /fxfYmm/LFSqvAqlT89ydCU3ylNvKfG//p7gZh2A398r/x8LyCrdW/l41KwwB980l3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9Ue1NRO;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CE0606A326
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CE0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9Ue1NRO
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-865be8e64d5so578329a34.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361483; x=1797966283; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIMAPBB6XilCqOWukilgNulB3Z0bCiA7ERrbgq1GkXg=;
        b=u9Ue1NROMw9yfRewwfoXCbkY7FuoP0t9MYvdxKNRmVnWnYEFwY3UCBUhTTiS5LBR3R
         sjueQQ1wy9NFqzBnLoxYR+76nW/qkTdQhxNljlec4HwZCON49T/UYapx1L3L8n4G7tpK
         PQKdX7Ec2JfYQVOV7UOmtS16JlOn5FXnGya0Htunm/8l0jERPVuo+7J2ClUwU0SsZbQG
         dCq9xw2DdPnEDAOJAljO4GwRegZL+7Ga0l2VGUT+OMzdaMgI3NTieisimp01tlbyCcZ2
         Un8kpeWxkJKhMBzGb2uUDCgMcyLO+tXuCcDiMLIKKFdcgwOKMvzIlB0dv46yiA6hpuDw
         CaSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361483; x=1797966283;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIMAPBB6XilCqOWukilgNulB3Z0bCiA7ERrbgq1GkXg=;
        b=JfZVo+cW97JhTQTN1KbdpVO97Ojq/voaoL57Atf3BijpZWPeJlrDYCl96TMowI2B3W
         oud1KYY7nmzSVbScqwQCpFM4EG3LTD79NeYKnqtBBgHj4jhtUssyrpZalMjueiwwpZjK
         EgV2mT0Kl2Sat5unwK2fKkf815LUMSxo6kfC0p7n0kazxn0CD8kC6efVu41OjuP381N+
         ck7VZHl2WdjWUFUoS3lttT4uWJJ3i0//7BMUX6HFQNR7TEFGErkyYjy+WEPJlfHkK1Zg
         gke304guAzvtJ7Pi0bHAZ8DR8k1ctNOjySsWQmGuh2tLo9pxNrNyBY75RciUTYxIsmIZ
         7c4w==
X-Gm-Message-State: AB4q+uFl0QKkRvZLvfbtK7oU7xIDpuKkwOwiRGPlPKXPAVhKspK2D81S
	a5dg1iAFt1fqo1shXqISg6BcujtlIuyf40IHC0ymi1Fgys9ucR79VR69
X-Gm-Gg: AZFdTZfbY20k7HHIyimELFKJNJQUPNRXIF2La877esrxnyUQDsoDwSQ9ulkp+JDIey4
	VhhG9IAZMji2YRAjssMPEI2629i8oD4v2BVthPt1COdWgjg1sdvFg/LQ66qsKj2UfY7ilG3BVgk
	VFipUm7h0ffB5SsVEqbX5PGiKv4Mk9JN4AKDXwI5gcB4fagBZyr0N5oa+cl2ySCJNMkCGps4pX2
	z5cuTzMk9pTHZ5UBXTP5hogw7g4kAsg/rhqPxG3C6sdbgnSG3QPTUG6jfxQb6CvcY6LMPEZjArl
	Dpp+MPEntZZeoBsuYexuEe2Hw3SBY0j79vsjHefm8w+aUui2Pqy3DztIwlF+xSLDr+dDjKSwC0H
	sAeShhUVSP1+NkMkKFQdYry9MtkGyn8cTrlCxCGH/8huHc7PM8nC542OeJWrcuGU0IXrs6sUxLe
	+EYoe+JAPUIsuOBrYMYJ7zlChoEFQRSKuw2suKlkVEOUYde594PbQdqYUHxhaYrefzxUFvpEY5d
	bgK43TAyg+qSByHsfcu0NEQd7lpu4vja9DR3iFiOUcQkTLuRBpkHD0ShCIbCBPTYMJR+S8mbvup
	sCtSVyGB+SH8v/dEKY70WIxRgWH7i0WXlVgOs90sQH+un1SaF0z1f59f4Z1r3Y34NzMxgMXL0Fb
	8DyaoSHBzFvX0Kl6umtwrpNfWi4k9NimtmSsBrJWMhMhLvU7Zso0yTYZxQCHJoVJsO4HRXddlxC
	1SA1ECl+5JCgEHaOf/gYub56r4NoYbD701bnJR24CQG9WH78MLFLNMPvfrxCDMBWXTVVLrZ+tMp
	+bMcv4m4FKoCJyRihZcjOK/Ug==
X-Received: by 2002:a05:6830:3911:b0:822:b35a:a2c3 with SMTP id 46e09a7af769-86619588d87mr298438a34.3.1797361482712;
        Tue, 15 Dec 2026 11:04:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:33 -0700
Subject: [PATCH net-next v6 5/7] net: stmmac: dwmac-sun8i: serialize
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
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-5-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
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
index add63eea97fa..3ccd84fad2f9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -655,10 +655,8 @@ struct mac_device_info {
 	bool additional_32_addr;
 	bool additional_64_addr;
 
-	/* This spinlock protects read-modify-write of the interrupt
-	 * mask/enable registers.
-	 */
-	spinlock_t irq_ctrl_lock;
+	/* Serializes updates to shared MAC control registers. */
+	spinlock_t reg_lock;
 };
 
 struct stmmac_rx_routing {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 6ca028400395..deb83bc0fff6 100644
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
@@ -768,14 +767,17 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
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
index 66337cfd9824..78eada27ef97 100644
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
index efbe2ec4c213..8a30856b3a79 100644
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
index 0afbd893e010..5dacf0bb8fed 100644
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

