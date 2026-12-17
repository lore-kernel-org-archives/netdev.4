Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509074;
	b=LEm2E5GYCrs9MV+40hQIjIlwi8VGIKOIYzFqa+hZLWyRJm90XmzxbiEXeBAQpfAPSwzo
	 9r4etRdFH248kYh7NkEcRhumCLuh/EleGKKF92N4pcPZvKjOm1xhKUpnYg7D9ABy5C9Me
	 jDucW5OLHVTzt9JiCe61GGEZ1TIKE9V0DWvYU4wGttwRrb5psum+msFtJ/pSR0DC9j045
	 LcwTXxKgQyQ+fDj84thRKecCj1QCQ3JNaFwIzRDgDkrDUkcGBPGwmDK3DFCuUojdTfNGL
	 dSAfApzrIxg9AYooWRbgqrSwoDeWCUUz+3NEAQc0KWMkl2Q8ag8gr+Xo1ecsAuIpQag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LuO/gvbPNk28oBBurRm7hk1GHWRQRMFH2/ELlWqnT58=;
	b=DsnJSwxPGCrSGQq6wGKfs+RP8dKrCI4SfZ/NnAef17NS9yoeGCpfG//Ta1Z9L2cbtdp0
	 3Qy+OJtk27+4HtbJqwejcVGr0AnqASoEGhLojo7v/JIZDN/QZptoIZTEKtuotsqqpdo3A
	 r34ZORNh/ErIugy/k3CQtK/wkstODGaW19CwTFff51xK+zaioH+G1ZmsYq4GdM1SM/z4e
	 atgabOrDhTXzaVHHTC4P0/yIgPibEz8998nMgpuXkvJVlaSHYLGLvz2m1aKg/kJH13483
	 Hcgu/1b9AdMCft51OOy+zAXRxMH/ywaVxN6Zb9ylPaPBqyBNk8h6Tzu1QOnSgARtU3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="V/xC/JlY";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102AC606A32C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 102AC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=V/xC/JlY
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0634667aaso5660805ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797509073; x=1798113873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuO/gvbPNk28oBBurRm7hk1GHWRQRMFH2/ELlWqnT58=;
        b=V/xC/JlYQ7DUduWs3ifEbZSrA1Gbeuzv86AlLIsMBHRQLKnTw6XQWGg9YEysiT3Pm+
         8TU3RNzaX3Yot8KQgOEBU+iGxOdO9vQHkJD3IQw4MzMspbTjLRkLHtVrgPCifDHOQQSz
         DQ9220c29Yt5ht+4q0f2yZ0i3p8DZYt2GarID+x6dT8CeLulsq490IE091uEfBHJF5AA
         TCZt2B+1X49WVLF6R7JFuJa0rYLVUPK27eYH4InoKsaoFllwC96a/ziogOUwOtGP2/t7
         Wyu3nz3IzFk/n8RPS17YXrozmCUlrxI65JZgfntEfQ8xqwmjdx6b56B0CY6F1FrW6Qtw
         K5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509073; x=1798113873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LuO/gvbPNk28oBBurRm7hk1GHWRQRMFH2/ELlWqnT58=;
        b=LF9XTFtUs+1w4VV0jDELLl2fw+2sumdElpuHyimV+BMvBng64mb4vtauxImiwHjJ22
         YA9Qq640Iz6Kf7HSWws3MRYcxwuXAuo734KKgK29Tatb+cwa6lhW1ZJBMgwGzrnJ4cB0
         Mi8bKouCezehbZHdrnfgaDvcH+ic3C1+DSyoIS+vrDkeDWux9EdNGFA21D/G9uH53PnS
         XaLLLGo51XBfdFYZoU5FWtDXRqdqjY7pGSsBKuXlS6qQltMIAPRvVLHS8S9izzwdu9xz
         vcEHc3GJr4Hi8C9q1JOxKBy/WMPqHjmlkbzVaVnz6ygtFe4WyKsGLqKK8+Z7ELjRfMHf
         D/JA==
X-Forwarded-Encrypted: i=1; AL+hErGEH849zOUdHLLRnVZY/emD3fYUkBYcAnbYBAADynAeOl0oZ/TzAFehGZFOgCtreNDZXJunWv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAOYx0VpkkWL+7GK/u1Fb0hwoU+bjf7cWYHYSa09g3srcjRvQf
	4B74hcfH6rCM/KdCV+dIOvsPqg5QxsfiO7h81YKNPzhd+MoEatUc47F15miDQXnq9A==
X-Gm-Gg: AZFdTZedMRKUPK7vUOFe8FBBTwwY7NqyiA+i8Ne637k71NCMJ289FqdPkERT6a8pOWc
	0JY1FbTU+G+w0BpepwpJ06rXLe+mdEASdI4O705E7JdGvyv2PZQXmDHb/iSvVQ3tbvrwf6lJaHe
	0jOjttGI9Jsx0Y4EmSWl0cF2+joBpVh4cNCSOQFFCQ7mAxmAfAABJdTXu6qiAYeVnApyR/0JhRl
	RfFBAqOZJIB+ZNZLplvjrqf43a6ftzL1vtSda9631pdsRKcSEk7f0ADBdApJH+nkc5BF+VDcQg4
	ObNp0sNxVbWFdTmh+3GkyVEEYBAZPX62ojuHjnI5Cvw+ogc4sCvbuR5tn4gNA6Tk1vGTBq1lvie
	NTrqPUBhuC7AenPqXVU+LsASqOHiIwx1zYY6EYuM73d9SckkJMMTXiM7Dv8I2WOkTHjAIi/Q2RF
	KORtR0ehq9L5r+4jyuTxuRLvXI5CQaUZST8OQ5sDKCk7/OEtQhKKMuGbXxpXuJraZPFUB0kvUPP
	AArUNgm+FkVc2Gd2xYvz1U8ePA/Fd9bXezWZn38InfUbAWEuA2sPLAzqEfDogRIPVDhEc+mfsFz
	qP2E1URWgRznnuhtY7Urhs3GJwU1mChRsFQPhj0RlUDRd+EmkDQiwsPsGOhfR3i/x8fFOuV+qex
	QW3+KafsU0X/cN0eqpStTbw+tHb8n5ZH3J/R02FgpCw==
X-Received: by 2002:a17:902:fc8f:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f548eb836amr13143695ad.37.1797509073256;
        Thu, 17 Dec 2026 04:04:33 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a8esm73194715ad.61.2026.12.17.04.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:04:32 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Furong Xu <0x1207@gmail.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jose Abreu <Jose.Abreu@synopsys.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 1/2] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
Date: Thu, 17 Dec 2026 19:04:20 +0700
Message-ID: <20261217120421.1533890-2-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217120421.1533890-1-jjc@jclark.com>
References: <20261217120421.1533890-1-jjc@jclark.com>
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

On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), enabling PPS
output 1 with PTP_PEROUT_REQUEST leaves it outputting 1 PPS instead of
the requested pulse train. This was observed by looping PPS output 1
back to an external timestamp input.

In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
While PPSEN0 is clear, every output carries the fixed mode signal set
by PPSCTRL0 (1 PPS after reset). Since commit db456d90a4c1 ("net:
stmmac: xgmac: Enable support for multiple Flexible PPS outputs"),
dwxgmac2_flex_pps_config() sets only the requested output's PPSEN bit,
so outputs 1-3 stay in fixed mode.

On XGMAC cores before 3.20, if PPSEN0 is clear when enabling outputs
1-3, clear output 0's field in MAC_PPS_CONTROL, so PPSCTRL0 is not
taken as a command, and set PPSEN0. This stops the fixed 1 PPS on
output 0, and output 0 stays stopped until it is started.

Pass priv to the flex_pps_config callback in stmmac_ops so
dwxgmac2_flex_pps_config() can read the core version from
priv->synopsys_id.

Give dwxlgmac2_ops its own flex_pps_config callback that shares the
implementation but keeps XLGMAC's existing behaviour. It is not known
whether PPSEN0 switches all PPS outputs on XLGMAC.

Tested on the DE25-Nano: a 0.5 s request on output 1 gives pulses
0.5 s apart instead of 1 PPS.

Fixes: db456d90a4c1 ("net: stmmac: xgmac: Enable support for multiple Flexible PPS outputs")
Signed-off-by: James Clark <jjc@jclark.com>
---
Changes in v2:
- Passed priv to flex_pps_config and checked priv->synopsys_id instead
  of reading MAC_Version, giving dwxlgmac2_ops its own callback to keep
  XLGMAC unchanged (Maxime)
- Noted in the commit message that starting outputs 1-3 stops output 0
  and that XLGMAC is left unchanged (Sashiko)

 drivers/net/ethernet/stmicro/stmmac/common.h  |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c  |  4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.h  |  4 +-
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 47 +++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  9 ++--
 5 files changed, 48 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index a972bee66504..53f70dc76490 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -40,6 +40,7 @@
 #define DWMAC_CORE_5_20		0x52
 #define DWXGMAC_CORE_2_10	0x21
 #define DWXGMAC_CORE_2_20	0x22
+#define DWXGMAC_CORE_3_20	0x32
 #define DWXLGMAC_CORE_2_00	0x20
 
 /* Device ID */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
index f1bb981cab7c..22f8f2c8da70 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
@@ -517,8 +517,8 @@ int dwmac5_rxp_config(void __iomem *ioaddr, struct stmmac_tc_entry *entries,
 	return ret;
 }
 
-int dwmac5_flex_pps_config(void __iomem *ioaddr, int index,
-			   struct stmmac_pps_cfg *cfg, bool enable,
+int dwmac5_flex_pps_config(struct stmmac_priv *priv, void __iomem *ioaddr,
+			   int index, struct stmmac_pps_cfg *cfg, bool enable,
 			   u32 sub_second_inc, u32 systime_flags)
 {
 	u32 tnsec = readl(ioaddr + MAC_PPSx_TARGET_TIME_NSEC(index));
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
index 00b151b3b688..b4b2aaae20f2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
@@ -90,8 +90,8 @@ int dwmac5_safety_feat_dump(struct stmmac_safety_stats *stats,
 			int index, unsigned long *count, const char **desc);
 int dwmac5_rxp_config(void __iomem *ioaddr, struct stmmac_tc_entry *entries,
 		      unsigned int count);
-int dwmac5_flex_pps_config(void __iomem *ioaddr, int index,
-			   struct stmmac_pps_cfg *cfg, bool enable,
+int dwmac5_flex_pps_config(struct stmmac_priv *priv, void __iomem *ioaddr,
+			   int index, struct stmmac_pps_cfg *cfg, bool enable,
 			   u32 sub_second_inc, u32 systime_flags);
 
 #endif /* __DWMAC5_H__ */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index c43e8c597a09..49c9cd44aaab 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1154,9 +1154,10 @@ static int dwxgmac2_get_mac_tx_timestamp(struct mac_device_info *hw, u64 *ts)
 	return 0;
 }
 
-static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
-				    struct stmmac_pps_cfg *cfg, bool enable,
-				    u32 sub_second_inc, u32 systime_flags)
+static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
+				      struct stmmac_pps_cfg *cfg, bool enable,
+				      u32 sub_second_inc, u32 systime_flags,
+				      bool ppsen0_global)
 {
 	u32 tnsec = readl(ioaddr + XGMAC_PPSx_TARGET_TIME_NSEC(index));
 	u32 val = readl(ioaddr + XGMAC_PPS_CONTROL);
@@ -1181,16 +1182,22 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	/* XGMAC Core has 4 PPS outputs at most.
 	 *
-	 * Prior XGMAC Core 3.20, Fixed mode or Flexible mode are selectable for
-	 * PPS0 only via PPSEN0. PPS{1,2,3} are in Flexible mode by default,
-	 * and can not be switched to Fixed mode, since PPSEN{1,2,3} are
-	 * read-only reserved to 0.
-	 * But we always set PPSEN{1,2,3} do not make things worse ;-)
+	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
+	 * read-only reserved to 0. PPSEN0 selects Fixed mode or Flexible mode
+	 * for every output: while it is clear, PPS{1,2,3} carry the Fixed mode
+	 * signal of PPS0 rather than their own pulse train. So set PPSEN0 for
+	 * any output, clearing the rest of the PPS0 field first so that
+	 * PPSCTRL0 is not taken as a command: PPS0 is then stopped.
+	 * Setting PPSEN{1,2,3} does not make things worse ;-)
 	 *
 	 * From XGMAC Core 3.20 and later, PPSEN{0,1,2,3} are writable and must
 	 * be set, or the PPS outputs stay in Fixed PPS mode by default.
 	 */
 	val |= XGMAC_PPSENx(index);
+	if (ppsen0_global && index && !(val & XGMAC_PPSENx(0))) {
+		val &= ~XGMAC_PPSx_MASK(0);
+		val |= XGMAC_PPSENx(0);
+	}
 
 	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
 
@@ -1219,6 +1226,28 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 	return 0;
 }
 
+static int dwxgmac2_flex_pps_config(struct stmmac_priv *priv,
+				    void __iomem *ioaddr, int index,
+				    struct stmmac_pps_cfg *cfg, bool enable,
+				    u32 sub_second_inc, u32 systime_flags)
+{
+	return __dwxgmac2_flex_pps_config(ioaddr, index, cfg, enable,
+					  sub_second_inc, systime_flags,
+					  priv->synopsys_id < DWXGMAC_CORE_3_20);
+}
+
+/* Whether PPSEN0 switches every PPS output on XLGMAC is not known, so leave
+ * it unchanged when starting outputs 1-3.
+ */
+static int dwxlgmac2_flex_pps_config(struct stmmac_priv *priv,
+				     void __iomem *ioaddr, int index,
+				     struct stmmac_pps_cfg *cfg, bool enable,
+				     u32 sub_second_inc, u32 systime_flags)
+{
+	return __dwxgmac2_flex_pps_config(ioaddr, index, cfg, enable,
+					  sub_second_inc, systime_flags, false);
+}
+
 static void dwxgmac2_sarc_configure(void __iomem *ioaddr, int val)
 {
 	u32 value = readl(ioaddr + XGMAC_TX_CONFIG);
@@ -1499,7 +1528,7 @@ const struct stmmac_ops dwxlgmac2_ops = {
 	.rss_configure = dwxgmac2_rss_configure,
 	.rxp_config = dwxgmac3_rxp_config,
 	.get_mac_tx_timestamp = dwxgmac2_get_mac_tx_timestamp,
-	.flex_pps_config = dwxgmac2_flex_pps_config,
+	.flex_pps_config = dwxlgmac2_flex_pps_config,
 	.sarc_configure = dwxgmac2_sarc_configure,
 	.config_l3_filter = dwxgmac2_config_l3_filter,
 	.config_l4_filter = dwxgmac2_config_l4_filter,
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 8ae95e91a36a..b625cfe96bb1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -388,9 +388,10 @@ struct stmmac_ops {
 	int (*rxp_config)(void __iomem *ioaddr, struct stmmac_tc_entry *entries,
 			  unsigned int count);
 	/* Flexible PPS */
-	int (*flex_pps_config)(void __iomem *ioaddr, int index,
-			       struct stmmac_pps_cfg *cfg, bool enable,
-			       u32 sub_second_inc, u32 systime_flags);
+	int (*flex_pps_config)(struct stmmac_priv *priv, void __iomem *ioaddr,
+			       int index, struct stmmac_pps_cfg *cfg,
+			       bool enable, u32 sub_second_inc,
+			       u32 systime_flags);
 	/* Loopback for selftests */
 	void (*set_mac_loopback)(void __iomem *ioaddr, bool enable);
 	/* RSS */
@@ -477,7 +478,7 @@ struct stmmac_ops {
 #define stmmac_rxp_config(__priv, __args...) \
 	stmmac_do_callback(__priv, mac, rxp_config, __args)
 #define stmmac_flex_pps_config(__priv, __args...) \
-	stmmac_do_callback(__priv, mac, flex_pps_config, __args)
+	stmmac_do_callback(__priv, mac, flex_pps_config, __priv, __args)
 #define stmmac_set_mac_loopback(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, set_mac_loopback, __args)
 #define stmmac_rss_configure(__priv, __args...) \
-- 
2.56.1

