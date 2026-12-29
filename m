Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551966;
	b=oVfkhy0nNjE3MfabKe2r/gT1q10ESss8cauqK5pCA+sG3OyozO4ZXKfmkLKAuiQpMhko
	 Czl+cS3k2khpUVSwzSUsNcD0BU0C66+4EEslYFN6UtCbnWzycNwCKGgzy5HLTcmr4lbQV
	 vQrUVT/6eh18GR3/R5AEgNOSeEGUKKytEVaSPMoE0R2pbt947rRwpz2IYci1t0Wr6q+3C
	 bkf0BZv/dsd1UCjbxv7vqWavUSrhmWFPZhoBKXIjiRgjN8tcVpenrx++UmfyVyjQci1R3
	 Mo3VAfHEJtSVorL5cCipxd7DGBg10cj7Qdb0WxUGwkqLaSJdZU9drn83wCTKxJo3Lvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=DfDmesofQO5ju/HrpdhVJn0IjFFJqGeVe+JIaaiPMIQ=;
	b=qpOlewuAH3BmgCniU3+ALPX4TwZGdK5CcypXNQut71+cGlaWnxkasRUd1ZifZG3ieijC
	 QBU+YyyenuwJe2jcZIk9V5+jYWHvECjQ4tInKcFkSeuNEKXSuOqf5m7Vd2hNVQzYOY80j
	 jNpRaLUSrCTedGbvwcRy8Li/aEGZToyUbXJjs2MRTZdRpqKWHpRj+7nJm5vcZE7lDvMlz
	 ePPNawz0H97jFmUZnIp3SR9bAxjRsFlS2kVmroqXa97pcINqikvgGo4ecaVfaX1d6x8jX
	 EMnTRl84QjscO7SLhtMeEg/tG/WeCOoasPAdh+ktMxsep5mExz1VMt81VjEVezG979w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBXLG7om;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACDB606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACDB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBXLG7om
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1aefd1bf74aso6024595c88.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 05:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551965; x=1799156765; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DfDmesofQO5ju/HrpdhVJn0IjFFJqGeVe+JIaaiPMIQ=;
        b=rBXLG7omVrr5m6TgpxxQsXw+xhDIp/L2K4xdOVTaRuRxi2qAK6en9Cg64FQ9SZ/nRf
         BanNbC/dnwMEGhbsQ9MzAAfwrUDKaZu0NjBKFBvAUDGzF86beyWCr9d7PRkNh87W3wQ/
         BNnqPz34iqsqOhnKnghEgj9835lwa6bx4YtTrr/kHUtckZJ4oeBxhy3EFh78zkNlRmtK
         9qcmsAzc9o+9ixt255SGLWQFhOGS4pRbra1ln+rzzbq8ZEyKNwBlyJlYR8L7jHVQ+kLD
         fnkN3gMoHhl5CsJ6ODtSer98MFn6P9YFbTac2PA7UbkAfUePQq2YFkuCO2NuHZgNyrax
         Hdbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551965; x=1799156765;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DfDmesofQO5ju/HrpdhVJn0IjFFJqGeVe+JIaaiPMIQ=;
        b=DRcEjPuABGV9v5qR4bcyUpvplKkT7tmx4Qpv7xyXr9Iw+EVfUpZR+RtmcoU8rVDFRL
         tOUiUc6N49DpCe3UYjtHbiN1Mlk9H5up5f/RutktAM+kxIaHPHp/TMWxyuSQ0NWwVodq
         dEUhv+KGYYkuIABtSEj1usIKppIKI5/dfjs5JSwDXIGe8BvXz5KvOtEqgMmUB+q2aetU
         O39kAMtXmtmIhG7hWsDMr2rq3nvwnCLeUMzqZSHoTG38OvSscFsQ/8hpXct/rf2EeuzD
         O32q//Q6zGzBiuH6rMDCUcV7aqLqdVukQsk42vPWIhmbGWMtxyLgS1UW/lh33GWC5eIn
         j+HQ==
X-Gm-Message-State: AB4q+uGtQE3prZxJC0pTHPImackvn48dxWT2vA3UGw9+VCkYtT1Fp7H1
	i4/J5u2soGb1F7qtT2zKciGNssBaZbJdHqJ3q76ssTibN8+6+9fcqWTE
X-Gm-Gg: AZFdTZckIM/qeRM3f4FXt5KKsD1mNZR+Hx6xmVa2p4xGc8H/PiMtX28AUyHRgv0DiRL
	lS372lmCaaPWW2sjBugJ1gHqYAMW1AjI9qLmuNX4MRTTeji8+I3zkqXck1lCF8UsSWtV0rqqCeW
	cF+F7X3Og/M+X1E8lzGmyEvehXa4pioUTgvCbGNERAI5L6uYLZZ7n4/6RwjhbP260lXrTSEVqLE
	cfNFf51En3Z57vwoo/0B/vlM55LfwRc6C2nSdfgHj5/MlShVLFnap9hg2AOeAhUOzRrnq7xl0by
	vIFG1H+F10v7QXwesoaLO/71VD9F65BWFyjE22pce3Xd2GKjMafm2kQVLGCvJyRTIFYPjhCC+Fr
	0FDZ3ARqffy4BqfvKkBE5Fokj4j4K386Ve5ByEeDJw/byLGi/552Gwnn9Mn7L3ti5UunGLWJ9Mg
	yFH66T78YmNRYx3lzQTETgFZq5fwqp/wt/keZEsD0WB0N0mDZ86EQ1Rbsgsdl2g/sHf/eLYrtAQ
	HFAxVtd65/Cgi16XlFYlhkY8u93Ug78M7DVEo0EWtHRoT8Eq0ltRWw/WO5ghQ4qYUt0u5LjullV
	pRWBt7o/DQq5LTINJHWxPrW9Ty2SWjTqnf0+aRsmwAyBTR64hVH0VjT2Dcb/Z+C8NJz1
X-Received: by 2002:a05:701a:cbc1:20b0:1b7:81c7:6200 with SMTP id a92af1059eb24-1c8b6996d06mr24540680c88.10.1798551964379;
        Tue, 29 Dec 2026 05:46:04 -0800 (PST)
Received: from tresc054937.tre-sc.gov.br ([187.65.210.13])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm95739132c88.0.2026.12.29.05.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:46:03 -0800 (PST)
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Tue, 29 Dec 2026 10:45:53 -0300
Subject: [PATCH net-next] net: dsa: realtek: rtl8365mb: decode jam table
 magic values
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
Message-Id: <20261229-realtek_jamtable-v1-1-e99fccc08780@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJC5M2sC/yWMUQrCQAwFr1Ly7YIJUqhXEZFsfdXUuspulELp3
 V31cxhmFirIhkL7ZqGMtxV7pAq8aai/arog2LkyyVZaFulChk6O22nUu2ucEJi5U5U4tLtINXt
 mDDb/lgdK8JAwOx3/prziiN6/R1rXD2cYiLt+AAAA
X-Change-ID: 20261229-realtek_jamtable-1119aa2bf64b
To: Linus Walleij <linusw@kernel.org>, 
 =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Luiz Angelo Daros de Luca <luizluca@gmail.com>
X-Mailer: b4 0.16.0

The current RTL8365MB jam table is composed mostly of raw
register/value pairs lifted from the vendor driver, using magic
constants with no semantic description.

Replace the hardcoded values with properly named register definitions
and bitfield masks to encode fields explicitly.

Document potential overlap in TX delay configuration between
RTL8365MB_EXT_TXC_DLY_REG (jam table) and
RTL8365MB_EXT_RGMXF_REG[012] (rtl8365mb_ext_config_rgmii()).

Update RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK() to use the newly
added RTL8365MB_DIGITAL_INTERFACE_SELECT_GMII_[012]_MASK definitions
instead of shift arithmetic. Return 0x0 for out-of-range interfaces to
match RTL8365MB_DIGITAL_INTERFACE_SELECT_REG().

No functional change is intended. The values written to hardware remain
identical to the previous implementation.

Signed-off-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c | 329 +++++++++++++++++++++++++++++--
 1 file changed, 317 insertions(+), 12 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 6c11c3631eb1..f8eedf0fe7a6 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -133,6 +133,35 @@
 #define RTL8365MB_MAGIC_REG		0x13C2
 #define   RTL8365MB_MAGIC_VALUE		0x0249
 
+/* Chip Debug 0 Register */
+#define RTL8365MB_CHIP_DEBUG0_REG				0x1303
+#define  RTL8365MB_CHIP_DEBUG0_SEL33_EXT2			BIT(10)
+#define  RTL8365MB_CHIP_DEBUG0_SEL33_EXT1			BIT(9)
+#define  RTL8365MB_CHIP_DEBUG0_SEL33_EXT0			BIT(8)
+#define  RTL8365MB_CHIP_DEBUG0_DRI_OTHER			BIT(7)
+#define  RTL8365MB_CHIP_DEBUG0_DRI_EXT1_RG			BIT(6)
+#define  RTL8365MB_CHIP_DEBUG0_DRI_EXT0_RG			BIT(5)
+#define  RTL8365MB_CHIP_DEBUG0_DRI_EXT1				BIT(4)
+#define  RTL8365MB_CHIP_DEBUG0_DRI_EXT0				BIT(3)
+#define  RTL8365MB_CHIP_DEBUG0_SLR_OTHER			BIT(2)
+#define  RTL8365MB_CHIP_DEBUG0_SLR_EXT1				BIT(1)
+#define  RTL8365MB_CHIP_DEBUG0_SLR_EXT0				BIT(0)
+
+/* Chip Debug 1 Register */
+#define RTL8365MB_CHIP_DEBUG1_REG				0x1304
+#define  RTL8365MB_CHIP_DEBUG1_RG1_DN_MASK			GENMASK(14, 12)
+#define  RTL8365MB_CHIP_DEBUG1_RG1_DP_MASK			GENMASK(10, 8)
+#define  RTL8365MB_CHIP_DEBUG1_RG0_DN_MASK			GENMASK(6, 4)
+#define  RTL8365MB_CHIP_DEBUG1_RG0_DP_MASK			GENMASK(2, 0)
+
+/* Chip Debug 2 Register */
+#define RTL8365MB_CHIP_DEBUG2_REG				0x13E2
+#define  RTL8365MB_CHIP_DEBUG2_RG2_DN_MASK			GENMASK(8, 6)
+#define  RTL8365MB_CHIP_DEBUG2_RG2_DP_MASK			GENMASK(5, 3)
+#define  RTL8365MB_CHIP_DEBUG2_DRI_EXT2_RG			BIT(2)
+#define  RTL8365MB_CHIP_DEBUG2_DRI_EXT2				BIT(1)
+#define  RTL8365MB_CHIP_DEBUG2_SLR_EXT2				BIT(0)
+
 /* Chip reset register */
 #define RTL8365MB_CHIP_RESET_REG		0x1322
 #define RTL8365MB_CHIP_RESET_DW8051_MASK	BIT(4)
@@ -237,13 +266,25 @@
 
 /* External interface mode configuration registers 0~1 */
 #define RTL8365MB_DIGITAL_INTERFACE_SELECT_REG0		0x1305 /* EXT0,EXT1 */
+#define  RTL8365MB_DIGITAL_INTERFACE_SELECT_ORG_COL		BIT(15)
+#define  RTL8365MB_DIGITAL_INTERFACE_SELECT_ORG_CRS		BIT(14)
+#define  RTL8365MB_DIGITAL_INTERFACE_SELECT_SKIP_MII_1_RXER	BIT(13)
+#define  RTL8365MB_DIGITAL_INTERFACE_SELECT_SKIP_MII_0_RXER	BIT(12)
+#define  RTL8365MB_DIGITAL_INTERFACE_SELECT_GMII_1_MASK		GENMASK(7, 4)
+#define  RTL8365MB_DIGITAL_INTERFACE_SELECT_GMII_0_MASK		GENMASK(3, 0)
 #define RTL8365MB_DIGITAL_INTERFACE_SELECT_REG1		0x13C3 /* EXT2 */
+#define  RTL8365MB_DIGITAL_INTERFACE_SELECT_SKIP_MII_2_RXER	BIT(4)
+#define  RTL8365MB_DIGITAL_INTERFACE_SELECT_GMII_2_MASK		GENMASK(3, 0)
 #define RTL8365MB_DIGITAL_INTERFACE_SELECT_REG(_extint) \
 		((_extint) <= 1 ? RTL8365MB_DIGITAL_INTERFACE_SELECT_REG0 : \
 		 (_extint) == 2 ? RTL8365MB_DIGITAL_INTERFACE_SELECT_REG1 : \
 		 0x0)
 #define   RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK(_extint) \
-		(0xF << (((_extint) % 2) * 4))
+	({ typeof(_extint) __extint = (_extint); \
+	   __extint == 0 ? RTL8365MB_DIGITAL_INTERFACE_SELECT_GMII_0_MASK : \
+	   __extint == 1 ? RTL8365MB_DIGITAL_INTERFACE_SELECT_GMII_1_MASK : \
+	   __extint == 2 ? RTL8365MB_DIGITAL_INTERFACE_SELECT_GMII_2_MASK : \
+	   0x0; })
 #define   RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_OFFSET(_extint) \
 		(((_extint) % 2) * 4)
 
@@ -259,6 +300,25 @@
 #define   RTL8365MB_EXT_RGMXF_RXDELAY_MASK	GENMASK(2, 0)
 #define   RTL8365MB_EXT_RGMXF_TXDELAY_MASK	BIT(3)
 
+/* External interface TX clock delay register (0x13F9).
+ *
+ * In the vendor driver (rtl8367c_setAsicPortExtMode()), for type 1 chips
+ * (such as 0x6367) in EXT_GMII mode, it sets EXT1 and EXT0 GMII TX delay
+ * fields to 5 and 6, respectively.
+ *
+ * The jam table sets EXT1 and EXT2 RGMII TX delay fields to 2 (leaving EXT0
+ * at 0), while rtl8365mb_ext_config_rgmii() configures RGMII TX delay only
+ * via RTL8365MB_EXT_RGMXF_TXDELAY_MASK and does not touch this register.
+ * Keep this register in mind if TX delay issues or a possible interaction
+ * with RTL8365MB_EXT_RGMXF_REG[012] appear.
+ */
+#define RTL8365MB_EXT_TXC_DLY_REG				0x13F9
+#define  RTL8365MB_EXT_TXC_DLY_EXT1_GMII_TX_DELAY_MASK		GENMASK(14, 12)
+#define  RTL8365MB_EXT_TXC_DLY_EXT0_GMII_TX_DELAY_MASK		GENMASK(11, 9)
+#define  RTL8365MB_EXT_TXC_DLY_EXT2_RGMII_TX_DELAY_MASK		GENMASK(8, 6)
+#define  RTL8365MB_EXT_TXC_DLY_EXT1_RGMII_TX_DELAY_MASK		GENMASK(5, 3)
+#define  RTL8365MB_EXT_TXC_DLY_EXT0_RGMII_TX_DELAY_MASK		GENMASK(2, 0)
+
 /* External interface line rate bypass register - one bit per external
  * interface, indexed by the external port number with port 5 (the first
  * external port) as the base. Other RTL8367 families index this register
@@ -268,6 +328,10 @@
 #define RTL8365MB_BYPASS_LINE_RATE_REG		0x03F7
 #define RTL8365MB_BYPASS_LINE_RATE_MASK(_port)	BIT((_port) - 5)
 
+/* Bypass Ability Lock. Vendor code does not document this */
+#define RTL8365MB_BYPASS_ABLTY_LOCK_REG				0x1349
+#define  RTL8365MB_BYPASS_ABLTY_LOCK_MASK			GENMASK(7, 0)
+
 /* Port 6 ingress and egress rate limiter registers. Each limit is a 19-bit
  * value in units of 8 Kbps, split across a 16-bit LSB register (CTRL0) and a
  * 3-bit MSB field (CTRL1). The chip resets them to 0x1FFFF; see
@@ -280,6 +344,19 @@
 #define RTL8365MB_PORT6_EGRESSBW_CTRL1_REG		0x0399
 #define   RTL8365MB_PORT6_EGRESSBW_CTRL1_MASK		GENMASK(2, 0)
 
+/* UTP/Fiber Auto-Detection Register */
+#define RTL8365MB_UTP_FIB_DET_REG				0x13EB
+#define  RTL8365MB_UTP_FIB_DET_FORCE_SEL_FIBER_MASK		GENMASK(15, 14)
+#define  RTL8365MB_UTP_FIB_DET_FIB_FINAL_TIMER_MASK		GENMASK(13, 12)
+#define  RTL8365MB_UTP_FIB_DET_FIB_LINK_TIMER_MASK		GENMASK(11, 10)
+#define  RTL8365MB_UTP_FIB_DET_FIB_SDET_TIMER_MASK		GENMASK(9, 8)
+#define  RTL8365MB_UTP_FIB_DET_UTP_LINK_TIMER_MASK		GENMASK(7, 6)
+#define  RTL8365MB_UTP_FIB_DET_UTP_SDET_TIMER_MASK		GENMASK(5, 4)
+#define  RTL8365MB_UTP_FIB_DET_FORCE_AUTODET			BIT(3)
+#define  RTL8365MB_UTP_FIB_DET_AUTODET_FSM_CLR			BIT(2)
+#define  RTL8365MB_UTP_FIB_DET_UTP_FIRST			BIT(1)
+#define  RTL8365MB_UTP_FIB_DET_DISAUTODET			BIT(0)
+
 /* SerDes indirect access registers */
 #define RTL8365MB_SDS_INDACS_CMD_REG		0x6600
 #define   RTL8365MB_SDS_INDACS_CMD_BUSY_MASK	BIT(8)
@@ -377,7 +454,29 @@
 #define   RTL8365MB_CPU_CTRL_INSERTMODE_MASK	GENMASK(2, 1)
 #define   RTL8365MB_CPU_CTRL_EN_MASK		BIT(0)
 
-/* Maximum packet length register */
+/* Maximum packet length registers
+ * This is, according to vendor code, an "old packet length", which is set to
+ * 16k at init. RTL8365MB_CFG0_MAX_LEN_REG seems to be the preferred option.
+ */
+#define RTL8365MB_OLD_MAX_LEN_RX_TX_REG		0x0884
+#define  RTL8365MB_OLD_MAX_LEN_RX_TX_MASK	GENMASK(1, 0)
+/* Only 16k is known to be correct from vendor code. Other values are inferred
+ * from previous families and not currently used.
+ */
+#define   RTL8365MB_OLD_MAX_PKT_LEN_1522	0
+#define   RTL8365MB_OLD_MAX_PKT_LEN_1536	1
+#define   RTL8365MB_OLD_MAX_PKT_LEN_1552	2
+#define   RTL8365MB_OLD_MAX_PKT_LEN_16K		3
+
+/* Vendor code increases the limit to 16k to avoid it getting in the way of
+ * other newer limits.
+ */
+#define RTL8365MB_OLD_MAX_LEN_LIMIT_IPG_REG			0x1200
+#define  RTL8365MB_OLD_MAX_LEN_LIMIT_IPG_MAX_LEN_MASK		GENMASK(14, 13)
+#define  RTL8365MB_OLD_MAX_LEN_LIMIT_IPG_PAGES_BEFORE_FC_MASK	GENMASK(12, 6)
+#define  RTL8365MB_OLD_MAX_LEN_LIMIT_IPG_CHECK_MIN_IPG_RXDV	BIT(5)
+#define  RTL8365MB_OLD_MAX_LEN_LIMIT_IPG_LIMIT_IPG_CFG_MASK	GENMASK(4, 0)
+
 #define RTL8365MB_CFG0_MAX_LEN_REG	0x088C
 #define   RTL8365MB_CFG0_MAX_LEN_MASK	GENMASK(13, 0)
 #define RTL8365MB_CFG0_MAX_LEN_MAX	0x3FFF
@@ -402,6 +501,38 @@
 #define   RTL8365MB_PORT_EFID_MASK(_p) \
 		(RTL8365MB_EFID_MASK << RTL8365MB_PORT_EFID_OFFSET(_p))
 
+/* Vendor code does not document this but it is set to 1 at init */
+#define RTL8365MB_ACL_ACCESS_MODE_REG			0x06EB
+#define  RTL8365MB_ACL_ACCESS_MODE_MASK			BIT(0)
+
+/* Vendor code does not document this and only _H is set to MAX */
+#define RTL8365MB_LINE_RATE_HSG_H_REG			0x03FA
+#define  RTL8365MB_LINE_RATE_HSG_H_MASK			GENMASK(2, 0)
+#define RTL8365MB_LINE_RATE_HSG_L_REG			0x03FB
+
+#define RTL8365MB_PORT_SEC_CTRL_REG				0x08C8
+/* This field was deprecated in Family C as we have per-port
+ * UNKNOWN_UNICAST_DA_PORT_BEHAVE_REG (0x09C0) and
+ * UNKNOWN_UNICAST_DA_PORT_BEHAVE_EXT_REG (0x09DC),
+ * currently unused by this driver.
+ */
+#define  RTL8365MB_PORT_SEC_CTRL_UNK_UNICAST_DA_MASK		GENMASK(7, 6)
+#define   RTL8365MB_PORT_SEC_DA_FLOOD				0
+#define   RTL8365MB_PORT_SEC_DA_DROP				1
+#define   RTL8365MB_PORT_SEC_DA_TRAP				2
+/* Since Family C, as it was undefined for previous families */
+#define   RTL8365MB_PORT_SEC_DA_PER_PORT			3
+#define  RTL8365MB_PORT_SEC_CTRL_LUT_LEARN_OVER_ACT_MASK	GENMASK(5, 4)
+#define   RTL8365MB_PORT_SEC_LEARN_OVER_ACT_NORMAL		0
+#define   RTL8365MB_PORT_SEC_LEARN_OVER_ACT_DROP		1
+#define   RTL8365MB_PORT_SEC_LEARN_OVER_ACT_TRAP		2
+#define  RTL8365MB_PORT_SEC_CTRL_UNMATCHED_SA_BEHAVE_MASK	GENMASK(3, 2)
+#define  RTL8365MB_PORT_SEC_CTRL_UNKNOWN_SA_BEHAVE_MASK		GENMASK(1, 0)
+/* Port Security SA behaviors */
+#define   RTL8365MB_PORT_SEC_SA_FLOOD				0
+#define   RTL8365MB_PORT_SEC_SA_DROP				1
+#define   RTL8365MB_PORT_SEC_SA_TRAP				2
+
 /* MSTP port state registers - indexed by tree instance */
 #define RTL8365MB_MSTI_CTRL_BASE			0x0A00
 #define RTL8365MB_MSTI_CTRL_REG(_msti, _physport) \
@@ -476,6 +607,88 @@ enum rtl8365mb_vlan_egress_mode {
 #define RTL8365MB_VLAN_EGRESS_TRANSPARENT_REG(_p) \
 		(RTL8365MB_VLAN_EGRESS_TRANSPARENT_REG_BASE + (_p))
 
+/* LUT Configuration Register */
+#define RTL8365MB_LUT_CFG_REG				0x0A30
+#define  RTL8365MB_LUT_CFG_AGE_SPEED_MASK		GENMASK(9, 8)
+#define   RTL8365MB_LUT_AGE_SPEED_FASTEST		0
+#define   RTL8365MB_LUT_AGE_SPEED_FAST			1
+#define   RTL8365MB_LUT_AGE_SPEED_NORMAL		2 /* ~260s */
+#define   RTL8365MB_LUT_AGE_SPEED_SLOW			3
+#define  RTL8365MB_LUT_CFG_BCAM_DISABLE			BIT(6)
+#define  RTL8365MB_LUT_CFG_LINKDOWN_AGEOUT		BIT(5)
+#define  RTL8365MB_LUT_CFG_IPMC_HASH			BIT(4)
+#define   RTL8365MB_LUT_IPMC_HASH_DIP			0
+#define   RTL8365MB_LUT_IPMC_HASH_SIP_DIP		1
+#define  RTL8365MB_LUT_CFG_IPMC_LOOKUP_OP		BIT(3)
+#define  RTL8365MB_LUT_CFG_AGE_TIMER_MASK		GENMASK(2, 0)
+
+/* RMA Control Registers */
+#define RTL8365MB_RMA_CTRL00_REG			0x0800
+#define RTL8365MB_RMA_CTRL02_REG			0x0802
+
+/* Mirror Control Register 2 */
+#define RTL8365MB_MIRROR_CTRL2_REG			0x09DA
+#define  RTL8365MB_MIRROR_CTRL2_REALKEEP_EN		BIT(4)
+#define  RTL8365MB_MIRROR_CTRL2_RX_ISOLATION_LEAKY	BIT(3)
+#define  RTL8365MB_MIRROR_CTRL2_TX_ISOLATION_LEAKY	BIT(2)
+#define  RTL8365MB_MIRROR_CTRL2_RX_VLAN_LEAKY		BIT(1)
+#define  RTL8365MB_MIRROR_CTRL2_TX_VLAN_LEAKY		BIT(0)
+
+/* IO Misc Function Register */
+#define RTL8365MB_IO_MISC_FUNC_REG			0x1D32
+#define  RTL8365MB_IO_MISC_FUNC_TST_MODE		BIT(3)
+#define  RTL8365MB_IO_MISC_FUNC_UART_EN			BIT(2)
+#define  RTL8365MB_IO_MISC_FUNC_INT_EN			BIT(1)
+#define  RTL8365MB_IO_MISC_FUNC_BUZ_EN			BIT(0)
+
+/* Schedule WFQ Burst Size
+ * Vendor documentation does not provide semantics for 0x0301.
+ */
+#define RTL8365MB_SCHEDULE_WFQ_BURST_SIZE_REG			0x0301
+
+/* Flow Control Thresholds
+ * Masks are 0x7FF for a threshold literal value representing the number of
+ * buffer pages. Must be lower than 0x600.
+ */
+#define RTL8365MB_FLOWCTRL_ALL_ON_REG				0x121E
+/* Besides the common threshold literal, this register has this extra flag */
+#define  RTL8365MB_FLOWCTRL_ALL_ON_RLDPACT			BIT(12)
+#define RTL8365MB_FLOWCTRL_JUMBO_SYS_ON_REG			0x1233
+#define RTL8365MB_FLOWCTRL_JUMBO_PORT_ON_REG			0x1237
+#define RTL8365MB_FLOWCTRL_JUMBO_PORT_PRIV_ON_REG		0x1239
+#define RTL8365MB_FLOWCTRL_JUMBO_PORT_PRIV_OFF_REG		0x123A
+
+#define RTL8365MB_FLOWCTRL_THRESHOLD_MASK			GENMASK(10, 0)
+
+/* RRCP Control Register 0 */
+#define RTL8365MB_RRCP_CTRL0_REG				0x122B
+#define  RTL8365MB_RRCP_CTRL0_COL_SEL				BIT(14)
+#define  RTL8365MB_RRCP_CTRL0_CRS_SEL				BIT(13)
+#define  RTL8365MB_RRCP_CTRL0_PBVLAN_EN				BIT(11)
+#define  RTL8365MB_RRCP_CTRL0_RRCPV3_SECURITY_CRC		BIT(10)
+#define  RTL8365MB_RRCP_CTRL0_RRCPV3_HANDLE_MASK		GENMASK(9, 8)
+#define  RTL8365MB_RRCP_CTRL0_RRCPV1_MALFORMED_ACT_MASK		GENMASK(6, 5)
+#define  RTL8365MB_RRCP_CTRL0_VLANLEAKY				BIT(4)
+#define  RTL8365MB_RRCP_CTRL0_RRCPV1_SECURITY_CRC_GET		BIT(3)
+#define  RTL8365MB_RRCP_CTRL0_RRCPV1_SECURITY_CRC_SET		BIT(2)
+#define  RTL8365MB_RRCP_CTRL0_RRCPV1_HANDLE			BIT(1)
+
+/* Chip ECO Register */
+#define RTL8365MB_CHIP_ECO_REG					0x13F0
+#define  RTL8365MB_CHIP_ECO_CFG_CHIP_ECO_MASK			GENMASK(15, 1)
+#define  RTL8365MB_CHIP_ECO_CFG_CKOUTEN				BIT(0)
+
+/* RLDP Control Register 0 */
+#define RTL8365MB_RLDP_CTRL0_REG				0x18E0
+#define  RTL8365MB_RLDP_CTRL0_TRIGGER_MODE			BIT(14)
+#define  RTL8365MB_RLDP_CTRL0_8051_LOOP_PORTMSK_MASK		GENMASK(13, 6)
+#define  RTL8365MB_RLDP_CTRL0_8051_TRAP				BIT(5)
+#define  RTL8365MB_RLDP_CTRL0_INDICATOR_SOURCE			BIT(4)
+#define  RTL8365MB_RLDP_CTRL0_GEN_RANDOM			BIT(3)
+#define  RTL8365MB_RLDP_CTRL0_COMP_ID				BIT(2)
+#define  RTL8365MB_RLDP_CTRL0_8051_ENABLE			BIT(1)
+#define  RTL8365MB_RLDP_CTRL0_ENABLE				BIT(0)
+
 /* MIB counter value registers */
 #define RTL8365MB_MIB_COUNTER_BASE	0x1000
 #define RTL8365MB_MIB_COUNTER_REG(_x)	(RTL8365MB_MIB_COUNTER_BASE + (_x))
@@ -639,19 +852,111 @@ struct rtl8365mb_jam_tbl_entry {
 
 /* Lifted from the vendor driver sources */
 static const struct rtl8365mb_jam_tbl_entry rtl8365mb_init_jam_8365mb_vc[] = {
-	{ 0x13EB, 0x15BB }, { 0x1303, 0x06D6 }, { 0x1304, 0x0700 },
-	{ 0x13E2, 0x003F }, { 0x13F9, 0x0090 }, { 0x121E, 0x03CA },
-	{ 0x1233, 0x0352 }, { 0x1237, 0x00A0 }, { 0x123A, 0x0030 },
-	{ 0x1239, 0x0084 }, { 0x0301, 0x1000 }, { 0x1349, 0x001F },
-	{ 0x18E0, 0x4004 }, { 0x122B, 0x241C }, { 0x1305, 0xC000 },
-	{ 0x13F0, 0x0000 },
+	{ RTL8365MB_UTP_FIB_DET_REG,
+	  FIELD_PREP_CONST(RTL8365MB_UTP_FIB_DET_FIB_FINAL_TIMER_MASK, 1) |
+	  FIELD_PREP_CONST(RTL8365MB_UTP_FIB_DET_FIB_LINK_TIMER_MASK, 1) |
+	  FIELD_PREP_CONST(RTL8365MB_UTP_FIB_DET_FIB_SDET_TIMER_MASK, 1) |
+	  FIELD_PREP_CONST(RTL8365MB_UTP_FIB_DET_UTP_LINK_TIMER_MASK, 2) |
+	  FIELD_PREP_CONST(RTL8365MB_UTP_FIB_DET_UTP_SDET_TIMER_MASK, 3) |
+	  RTL8365MB_UTP_FIB_DET_FORCE_AUTODET |
+	  RTL8365MB_UTP_FIB_DET_UTP_FIRST |
+	  RTL8365MB_UTP_FIB_DET_DISAUTODET },
+	{ RTL8365MB_CHIP_DEBUG0_REG,
+	  RTL8365MB_CHIP_DEBUG0_SEL33_EXT2 |
+	  RTL8365MB_CHIP_DEBUG0_SEL33_EXT1 |
+	  RTL8365MB_CHIP_DEBUG0_DRI_OTHER |
+	  RTL8365MB_CHIP_DEBUG0_DRI_EXT1_RG |
+	  RTL8365MB_CHIP_DEBUG0_DRI_EXT1 |
+	  RTL8365MB_CHIP_DEBUG0_SLR_OTHER |
+	  RTL8365MB_CHIP_DEBUG0_SLR_EXT1 },
+	{ RTL8365MB_CHIP_DEBUG1_REG,
+	  FIELD_PREP_CONST(RTL8365MB_CHIP_DEBUG1_RG1_DN_MASK, 0) |
+	  FIELD_PREP_CONST(RTL8365MB_CHIP_DEBUG1_RG1_DP_MASK, 7) |
+	  FIELD_PREP_CONST(RTL8365MB_CHIP_DEBUG1_RG0_DN_MASK, 0) |
+	  FIELD_PREP_CONST(RTL8365MB_CHIP_DEBUG1_RG0_DP_MASK, 0) },
+	{ RTL8365MB_CHIP_DEBUG2_REG,
+	  FIELD_PREP_CONST(RTL8365MB_CHIP_DEBUG2_RG2_DN_MASK, 0) |
+	  FIELD_PREP_CONST(RTL8365MB_CHIP_DEBUG2_RG2_DP_MASK, 7) |
+	  RTL8365MB_CHIP_DEBUG2_DRI_EXT2_RG |
+	  RTL8365MB_CHIP_DEBUG2_DRI_EXT2 |
+	  RTL8365MB_CHIP_DEBUG2_SLR_EXT2 },
+	{ RTL8365MB_EXT_TXC_DLY_REG,
+	  FIELD_PREP_CONST(RTL8365MB_EXT_TXC_DLY_EXT2_RGMII_TX_DELAY_MASK, 2) |
+	  FIELD_PREP_CONST(RTL8365MB_EXT_TXC_DLY_EXT1_RGMII_TX_DELAY_MASK, 2) },
+	{ RTL8365MB_FLOWCTRL_ALL_ON_REG,
+	  FIELD_PREP_CONST(RTL8365MB_FLOWCTRL_THRESHOLD_MASK, 0x03CA) },
+	{ RTL8365MB_FLOWCTRL_JUMBO_SYS_ON_REG,
+	  FIELD_PREP_CONST(RTL8365MB_FLOWCTRL_THRESHOLD_MASK, 0x0352) },
+	{ RTL8365MB_FLOWCTRL_JUMBO_PORT_ON_REG,
+	  FIELD_PREP_CONST(RTL8365MB_FLOWCTRL_THRESHOLD_MASK, 0x00A0) },
+	{ RTL8365MB_FLOWCTRL_JUMBO_PORT_PRIV_OFF_REG,
+	  FIELD_PREP_CONST(RTL8365MB_FLOWCTRL_THRESHOLD_MASK, 0x0030) },
+	{ RTL8365MB_FLOWCTRL_JUMBO_PORT_PRIV_ON_REG,
+	  FIELD_PREP_CONST(RTL8365MB_FLOWCTRL_THRESHOLD_MASK, 0x0084) },
+	{ RTL8365MB_SCHEDULE_WFQ_BURST_SIZE_REG, 0x1000 },
+	{ RTL8365MB_BYPASS_ABLTY_LOCK_REG,
+	  FIELD_PREP_CONST(RTL8365MB_BYPASS_ABLTY_LOCK_MASK, 0x1F) },
+	{ RTL8365MB_RLDP_CTRL0_REG,
+	  RTL8365MB_RLDP_CTRL0_TRIGGER_MODE |
+	  RTL8365MB_RLDP_CTRL0_COMP_ID },
+	{ RTL8365MB_RRCP_CTRL0_REG,
+	  RTL8365MB_RRCP_CTRL0_CRS_SEL |
+	  RTL8365MB_RRCP_CTRL0_RRCPV3_SECURITY_CRC |
+	  RTL8365MB_RRCP_CTRL0_VLANLEAKY |
+	  RTL8365MB_RRCP_CTRL0_RRCPV1_SECURITY_CRC_GET |
+	  RTL8365MB_RRCP_CTRL0_RRCPV1_SECURITY_CRC_SET },
+	{ RTL8365MB_DIGITAL_INTERFACE_SELECT_REG0,
+	  RTL8365MB_DIGITAL_INTERFACE_SELECT_ORG_COL |
+	  RTL8365MB_DIGITAL_INTERFACE_SELECT_ORG_CRS },
+	{ RTL8365MB_CHIP_ECO_REG, 0x0000 },
 };
 
 static const struct rtl8365mb_jam_tbl_entry rtl8365mb_init_jam_common[] = {
-	{ 0x1200, 0x7FCB }, { 0x0884, 0x0003 }, { 0x06EB, 0x0001 },
-	{ 0x03Fa, 0x0007 }, { 0x08C8, 0x00C0 }, { 0x0A30, 0x020E },
-	{ 0x0800, 0x0000 }, { 0x0802, 0x0000 }, { 0x09DA, 0x0013 },
-	{ 0x1D32, 0x0002 },
+	/* Set Old max packet length to 16K */
+	{ RTL8365MB_OLD_MAX_LEN_LIMIT_IPG_REG,
+	  FIELD_PREP_CONST(RTL8365MB_OLD_MAX_LEN_LIMIT_IPG_MAX_LEN_MASK,
+			   RTL8365MB_OLD_MAX_PKT_LEN_16K) |
+	  FIELD_PREP_CONST(RTL8365MB_OLD_MAX_LEN_LIMIT_IPG_PAGES_BEFORE_FC_MASK,
+			   0x7F) |
+	  FIELD_PREP_CONST(RTL8365MB_OLD_MAX_LEN_LIMIT_IPG_LIMIT_IPG_CFG_MASK,
+			   0x0B) },
+	{ RTL8365MB_OLD_MAX_LEN_RX_TX_REG,
+	  FIELD_PREP_CONST(RTL8365MB_OLD_MAX_LEN_RX_TX_MASK,
+			   RTL8365MB_OLD_MAX_PKT_LEN_16K) },
+	/* ACL Mode */
+	{ RTL8365MB_ACL_ACCESS_MODE_REG,
+	  FIELD_PREP_CONST(RTL8365MB_ACL_ACCESS_MODE_MASK, 0x1) },
+	/* Max rate */
+	{ RTL8365MB_LINE_RATE_HSG_H_REG,
+	  FIELD_PREP_CONST(RTL8365MB_LINE_RATE_HSG_H_MASK, 0x7) },
+	/* Port Security */
+	{ RTL8365MB_PORT_SEC_CTRL_REG,
+	  /* Delegate control to per-port registers (0x09C0 and 0x09DC) */
+	  FIELD_PREP_CONST(RTL8365MB_PORT_SEC_CTRL_UNK_UNICAST_DA_MASK,
+			   RTL8365MB_PORT_SEC_DA_PER_PORT) |
+	  FIELD_PREP_CONST(RTL8365MB_PORT_SEC_CTRL_LUT_LEARN_OVER_ACT_MASK,
+			   RTL8365MB_PORT_SEC_LEARN_OVER_ACT_NORMAL) |
+	  FIELD_PREP_CONST(RTL8365MB_PORT_SEC_CTRL_UNMATCHED_SA_BEHAVE_MASK,
+			   RTL8365MB_PORT_SEC_SA_FLOOD) |
+	  FIELD_PREP_CONST(RTL8365MB_PORT_SEC_CTRL_UNKNOWN_SA_BEHAVE_MASK,
+			   RTL8365MB_PORT_SEC_SA_FLOOD) },
+	/* LUT lookup OP = 1 */
+	{ RTL8365MB_LUT_CFG_REG,
+	  FIELD_PREP_CONST(RTL8365MB_LUT_CFG_AGE_SPEED_MASK,
+			   RTL8365MB_LUT_AGE_SPEED_NORMAL) |
+	  RTL8365MB_LUT_CFG_IPMC_LOOKUP_OP |
+	  FIELD_PREP_CONST(RTL8365MB_LUT_CFG_AGE_TIMER_MASK,
+			   6) },
+	/* Set all RMA fields to zero */
+	{ RTL8365MB_RMA_CTRL00_REG, 0x0000 },
+	{ RTL8365MB_RMA_CTRL02_REG, 0x0000 },
+	/* Mirror Control */
+	{ RTL8365MB_MIRROR_CTRL2_REG,
+	  RTL8365MB_MIRROR_CTRL2_REALKEEP_EN |
+	  RTL8365MB_MIRROR_CTRL2_RX_VLAN_LEAKY |
+	  RTL8365MB_MIRROR_CTRL2_TX_VLAN_LEAKY },
+	/* Enable interrupt PIN */
+	{ RTL8365MB_IO_MISC_FUNC_REG, RTL8365MB_IO_MISC_FUNC_INT_EN },
 };
 
 /* SGMII SerDes tuning parameters, lifted from the vendor driver sources. The

---
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
change-id: 20261229-realtek_jamtable-1119aa2bf64b

Best regards,
--  
Luiz Angelo Daros de Luca <luizluca@gmail.com>

