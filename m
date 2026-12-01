Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107778;
	b=wQcp5OCj/qmJIbGLr2pz0jYqfvF3W4b/VziNayRU6F8NFD/59oZXQia10G4ePlG2igLd
	 ZZxnnFMq1ku6/Ofh6WMrNwK198ZhOIj/nXFSXoTkDhbh1Yy4pPsrABKRV0zByQWaXk++8
	 xsdPTmfN73NRE11DAXJIr46Jk6Peg2I8YAyfO68yeJ+bKibiRB7Kih3ClnLKQh9cvu6gH
	 5R3XR2FPSpaJZv7ke6oRIzsVD1U0PEwVCg8xHptHrY7hn/BNsxMUaRkaotE0TnGSP/p7R
	 7amyfNckEdWx5jNxy85BIfwMLd9BP5wN/ySBMFQXu8jekmQOmblzCHFlESvCWMgnZhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107778;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-SET-LOWER-SCL-SCANNER:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yiRJMafLfqTeacgL1OBve09RJC+X8vCmy4R80sv6xq8=;
	b=0j7KHSuRQ5/YrAbT9b3hatUxlkOFY1kRf9bugGnNZVVwgmS0e72q8mBXCjR+DbhRheHI
	 ABOYPzPFAHFHeN0Mu4MzCOsMKPmA3I+3kcTlFra658LsIwcd6uS93Ji6Sold1ITqoS3bb
	 9PymrjZApyA8M6vKNNo6jmQS9iTS1FNVh4A7z4ZbJ4/ElKcRrbGHb6s3rezefXNkP9A0/
	 MNbSEmU8iGg2qmiDqutrdIx+g/pVhzjB+9/ujBHjT2yFLrQS3/dcCTSQkPWmPnojD1rIQ
	 vVzTFUY+nYWDh5Bsa/Qv7JerD96r5UPp28qdqW3ZdBE1hcJzFO+SxfUmYI4WWNuLeWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=D2XpWmEv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.54
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010054.outbound.protection.outlook.com [52.101.84.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE8D606A692
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE8D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=D2XpWmEv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QtvaEsUIzMRrrMl2kw3U0G1iSOrupxcLrUuE7SMlF5mtwz68isnPXGciUy1Zp3H7wWlekpr3weZv+fMsADeTrAkDLIUIhuggHwNdIjY4ht2HHskexn74uo4dy5H0zM/IikxqBOJ/ZF9KVi+5akO7grRUZpe/3I7RcZZc475BAyDGZlxTXrbiXZGvUQ4NRp1ZFKpZmo5pIz0L2OQntW6a392Yb4quNAyMmgDBBlxKmyQ5yDOGutK8r5UDFX7EXcI5e3RC6pf+wLaG5qXP77/37r5QkfpfBVl+44RC9p3zpWJXK6hbagVBLnlnhPMdaxoeH/prPZAVdz4eA2foOjZoXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yiRJMafLfqTeacgL1OBve09RJC+X8vCmy4R80sv6xq8=;
 b=hohtRS6grpKWtCkgxHCSni0ztShUeFALM+C2CG48UqTJtHNXfKroZOqXIpYJHLcKd4nV9DEKgJR2II4PyZgf0D0TihewDpFYGxCwhbLLWWHhns06YLawCkr3t4OlRIGmQSVCRYp9M7oTBOtLUhReanxfLZVdGg+kfncz1Y4IfikzIQMUZcOOaS6gJ6Ek3/LNAJRBZBFVDSnwaY+za9FYSlyPIO388yqZZBFSQIjIJ3EXt5+7aWFyRuypf8vi5a9o9kz0jIXu1BUNPxvvgqH1hWcZK1MVVDaCNOVZfQ9f00Vx4Bi5c6JQMeYNlJw4c+7vgMeLX1jUKIXOVS67wDoBAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yiRJMafLfqTeacgL1OBve09RJC+X8vCmy4R80sv6xq8=;
 b=D2XpWmEv1RHCSonnfJSApWtYYwJb4RLSUilWXUqtkK3V9gMZlDKPs2sOjo8EF2AlKhMSP+wpED2D2nfSaLpSbotj6mJ5mUvapsQCd7NrZBXMPakMPMTXeggJ0GICiahqjTyEghOD/bqhIe/1tVwcarK3Bp0oxqfu+XZrbeaX+nQ=
Received: from ZR0P278CA0032.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:1c::19)
 by GVUPR06MB999624.eurprd06.prod.outlook.com (2603:10a6:150:32c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 06:49:30 +0000
Received: from ZR1PEPF0000E6B8.eurprd07.prod.outlook.com
 (2603:10a6:910:1c:cafe::7a) by ZR0P278CA0032.outlook.office365.com
 (2603:10a6:910:1c::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 06:49:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 ZR1PEPF0000E6B8.mail.protection.outlook.com (10.167.241.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:49:29 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Tue, 1 Dec 2026 07:49:29 +0100
From: Jie Gu <jie.gu@leica-geosystems.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Jie Gu <jie.gu@leica-geosystems.com.cn>
Subject: [PATCH net-next] net: phy: dp83822: add EDPD support for DP83826
Date: Tue,  1 Dec 2026 06:49:09 +0000
Message-ID: <20261201064909.2698827-1-jie.gu@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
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
X-OriginalArrivalTime: 01 Dec 2026 06:49:29.0521 (UTC) FILETIME=[1D0CE210:01DD8160]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B8:EE_|GVUPR06MB999624:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: bccd2f80-1225-415f-d9cd-08df4f773f96
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|42112799006|376014|82310400026|36860700016|61400799027|23010399003|11063799006|6133799003|261009223027099003|18002099003|3023799007|16102099003|56012099006|10067099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	eWoGjnVlNM9LbBUptVf1eOgRlHmSY+7WgNeifUrGXxx32cbvVdC2zt+gqnYElJkySrry2JH79OvYUOfHWo7zqD6QpA11XRRBLniUDc3+seTk8UrqssJwQQywO/ckZ4ilRoO3kF9wTdpWNtI3gtG/vLVt2XQzjb0DzayOxlmiPpxNCuBuaDOH0coohmtcXGbK81bE5izia5/so0HbhVOe82JoncADQPjtR0WOQNLLsC1v7NVYSbjdcJq7lIgo6vqzUJTj6Tm7Fah74RMh2Gj/kFpCsHw5i/oip3lqLwGiAaolzGnilavD3JVmLw3xsT4iXAaWyD9faaOpBV6AQBCdDBfNWMrOXdSAvVJrwuJvoUDVlF/fSGQzVo1TLJxqvc+crYV6w5JBu5N3KXrLJkDfo9i6qIicduQlnp7Sf7mNHvt+POfGki9yUmt3eNCgMt2/SVw+mu4sw8tpiYz48bZpuq6tzKaqsMHAfKaeQ8OZEqKqxU4PJcWRFZ9SRB9PU918F6QIvcLRLoLjfwTW+ktau7HO40J4lxbS8Z8vGYoV+gaInvmyYOvh9GsvrEaHcavFAlW0/vc8DMER9JFM08RinXeVsjuSWzO2O8onew9vVnwvBe0RgHP6SOFBkYT3OAZlLfrpxKoeNu9r1nUMtrR/aSy6+DlqTZMg5pLURXWKzEj4X6Kb8/hLNYUQeuAZSTv9C63dVB5521r+ht1Wl40P+g==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ahersrvdom51.leica-geosystems.com;CAT:NONE;SFS:(13230040)(42112799006)(376014)(82310400026)(36860700016)(61400799027)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(16102099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	m4oFoBMIW8SPzOjw3RUTue0hElLTMwl9N3yVlP7yE2Al454I7rhGcwuZnMF7Qv4M5PcBjpDqMoPrRBaYpeCAARJSyfBx8JVvU+fSRXwuATEd3MqLxdNSEc+p6R3n39NSB0mFS+ptXzzCstzk/Kt03bTyC4Ehu6NAYApfFEvb2/Puj/JShVY+AVWu22kYqCiBdBm5+ZUx28clzW8c7lp8PZW8RJL+NXBBXUiV1jEoNkNNGeJ9kVHnVfeCy3JWz6tuTdc85Lh7Bl18XItM0SGFqxX4m3USkACGhjzYp9A7zaVnFIEk6JMB79YO8BG3KkRYFxgIhYe1e1gaBrXF67gyBFQMbOfMo+QqJ0kKMzQS8e/lA84IuRGnufH5PTZlnIgXmq4YaB9rfW6N302nQuvjaq9ak8cBeFQWKp6HuCOfC83iHyMvABquXBrqV5kgDXgd
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:49:29.6333
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bccd2f80-1225-415f-d9cd-08df4f773f96
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B8.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVUPR06MB999624

From: Jie Gu <jie.gu@leica-geosystems.com.cn>

The DP83826 supports Active Sleep, a link-down power-saving mode that
periodically transmits normal link pulses to detect a link partner.
Expose this mode through the ethtool energy-detect power-down tunable.

Program PHYSCR bits [14:12] to select Active Sleep while preserving
unrelated register fields. The transmit interval is fixed at 1400 ms,
so accept either that value or the default interval when enabling
EDPD. Reject other intervals and requests to disable pulse transmission.

Read the configured mode from hardware when querying the tunable.
Cache successful setting changes and restore them during PHY
initialization so they survive PHY resets and interface down/up cycles.

Leave EDPD disabled by default and register the tunable callbacks only
for DP83826 variants, leaving DP83822 and DP83825 unchanged.

Signed-off-by: Jie Gu <jie.gu@leica-geosystems.com.cn>
---
Tested with a TI DP83826 PHY on a downstream Linux 6.16-based kernel.

With the cable disconnected, measured board input power decreased by
approximately 0.11 W. With Active Sleep enabled on both endpoints,
link establishment and ping succeeded after cable insertion. The
observed link-up time was approximately 0.8 s.

Link recovery was also verified with a router with EEE enabled and
a switch with Green Ethernet or EEE enabled.

 drivers/net/phy/dp83822.c | 71 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/drivers/net/phy/dp83822.c b/drivers/net/phy/dp83822.c
index d67ca7e4a7e7..d01221e74b0b 100644
--- a/drivers/net/phy/dp83822.c
+++ b/drivers/net/phy/dp83822.c
@@ -62,6 +62,9 @@
 /* PHYSCR Register Fields */
 #define DP83822_PHYSCR_INT_OE		BIT(0) /* Interrupt Output Enable */
 #define DP83822_PHYSCR_INTEN		BIT(1) /* Interrupt Enable */
+#define DP83826_PHYSCR_POWER_SAVE_MASK	GENMASK(14, 12)
+#define DP83826_PHYSCR_ACTIVE_SLEEP	(BIT(14) | BIT(13))
+#define DP83826_EDPD_TX_MSECS		1400
 
 /* MISR1 bits */
 #define DP83822_RX_ERR_HF_INT_EN	BIT(0)
@@ -203,6 +206,7 @@ struct dp83822_private {
 	u16 fx_sd_enable;
 	u8 cfg_dac_minus;
 	u8 cfg_dac_plus;
+	bool edpd_enabled;
 	struct ethtool_wolinfo wol;
 	bool set_gpio2_clk_out;
 	u32 gpio2_clk_out;
@@ -664,6 +668,67 @@ static int dp8382x_config_rmii_mode(struct phy_device *phydev)
 	return 0;
 }
 
+static int dp83826_config_edpd(struct phy_device *phydev, bool enable)
+{
+	return phy_modify(phydev, MII_DP83822_PHYSCR,
+			  DP83826_PHYSCR_POWER_SAVE_MASK,
+			  enable ? DP83826_PHYSCR_ACTIVE_SLEEP : 0);
+}
+
+static int dp83826_get_tunable(struct phy_device *phydev,
+			       struct ethtool_tunable *tuna, void *data)
+{
+	int val;
+
+	switch (tuna->id) {
+	case ETHTOOL_PHY_EDPD:
+		val = phy_read(phydev, MII_DP83822_PHYSCR);
+		if (val < 0)
+			return val;
+
+		if ((val & DP83826_PHYSCR_POWER_SAVE_MASK) ==
+		    DP83826_PHYSCR_ACTIVE_SLEEP)
+			*(u16 *)data = DP83826_EDPD_TX_MSECS;
+		else
+			*(u16 *)data = ETHTOOL_PHY_EDPD_DISABLE;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int dp83826_set_tunable(struct phy_device *phydev,
+			       struct ethtool_tunable *tuna, const void *data)
+{
+	struct dp83822_private *dp83822 = phydev->priv;
+	bool enable;
+	int ret;
+
+	switch (tuna->id) {
+	case ETHTOOL_PHY_EDPD:
+		switch (*(const u16 *)data) {
+		case ETHTOOL_PHY_EDPD_DISABLE:
+			enable = false;
+			break;
+		case ETHTOOL_PHY_EDPD_DFLT_TX_MSECS:
+		case DP83826_EDPD_TX_MSECS:
+			enable = true;
+			break;
+		default:
+			return -EINVAL;
+		}
+
+		ret = dp83826_config_edpd(phydev, enable);
+		if (ret)
+			return ret;
+
+		dp83822->edpd_enabled = enable;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
 static int dp83826_config_init(struct phy_device *phydev)
 {
 	struct dp83822_private *dp83822 = phydev->priv;
@@ -714,6 +779,10 @@ static int dp83826_config_init(struct phy_device *phydev)
 			return ret;
 	}
 
+	ret = dp83826_config_edpd(phydev, dp83822->edpd_enabled);
+	if (ret)
+		return ret;
+
 	return dp83822_config_wol(phydev, &dp83822->wol);
 }
 
@@ -1225,6 +1294,8 @@ static int dp83822_led_hw_control_get(struct phy_device *phydev, u8 index,
 		.probe          = dp83826_probe,		\
 		.soft_reset	= dp83822_phy_reset,		\
 		.config_init	= dp83826_config_init,		\
+		.get_tunable = dp83826_get_tunable,		\
+		.set_tunable = dp83826_set_tunable,		\
 		.get_wol = dp83822_get_wol,			\
 		.set_wol = dp83822_set_wol,			\
 		.config_intr = dp83822_config_intr,		\
-- 
2.43.0

