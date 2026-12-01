Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107763;
	b=N+3NHN/GKB6UoLxpC4flodV4WKBxZvI9XbnQc8zE3Aj2oDzEBrAZBhrvgRfLzEtdMPAx
	 Nw+66VdOxJpKoBoneRvRUm6JGAF3VsPakF3Ha4rW9KDVhR3WtOTtCs9f/vNfykMb4A2Pl
	 OsBVp4to2tMhUMkvsUwl3vu6g4w+oH3rhj++ueAmDa11VCMv+RuvfMKV7oto0z7w7NqVq
	 7bww7yrQJRsqL+dYSj8BsJG4h/rEHkfbXkTNhHUduzh6HU4Lcr5/0rAR9np+mQQrf0Gpi
	 MpZ68dSO8DokLklSvHSYGySD8FDhWyOMdbbOG2vqhYyEmWU0f6C88aVFkRzf1mZw3Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107763;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=xT1qmOYymN1GrbVp0dqp4OeSAtf11CWr8S5OyDm0rDY=;
	b=MDeWJaYdZT32kxmmGusF9PQXxGqxxmRrP3Z0RsX+YAeYRDMbKNuR7aXsy7vm0FokBveq
	 4bCV6KQheKu3HQuwWiRtiSpsvhFvxhailbWwVH8hr0No0FtbB9XIJmgRIFFhAALz9v73L
	 Zf0EXJyTfgwLwaIPEqh9tCWmr8yrDbFL7Deh99zx+8QphDzdnDglQdNeyn5L8k/2jFSeh
	 YDg42BpvabFcHXHkYMNMgt6PEHbIzg4d7TBgQ1Pwiivvg4VhDAAS1WeXZ0fCyn26MgzSo
	 BtqlZvFo+H8QWVS4PdppNv4ic23weM6RAuzpnWCYdUMwLqVA/d0d6brcjzcfxzlFRGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sgsPGYQX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.53
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011053.outbound.protection.outlook.com [52.101.57.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842BF606A69C
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842BF606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sgsPGYQX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uvvNBOdziYsJ8zFAq/tfJP2CeaDppjsEh5rMaRWEL31eV6QVhcBg/yaQsv6DrykWKEa8BMB9+JdDE1ap/NLTpsPOFdoDmOWBcxBgjuhlnI3Ne9ul48DYnSoL5EFar51xvgW6Klkg4egHALp/zImpncXnN7CECe3ozkAuY41uL4ZVPlr+HWQaH8CTHeNhpwixdVbK2m93U7J/aRQBNjWCMFIaM3Fa1sJbaa3JzdnkDItYu4caB1nSOU+y1Zd6VGbHKb6OGZPobd+LEmQKlMh47QN/84eRzv0NB+PDSBcQgtjnZwUibhans8lB1AYm2fRcyMdFuQGcDfgoussu5mVibA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xT1qmOYymN1GrbVp0dqp4OeSAtf11CWr8S5OyDm0rDY=;
 b=H7PPYDKDfgwJmwmccI/FiVsB7flwH+BJLY83HoYRXZL8yPDZcaxyqA6xifnY0EX1sPdRaoMcYZzJdztaIfb/AvqY9ge9Vkx55+tYCjvg/bL9GA+tcBeeAbg6Rj6+1yJNnDk1yAceSCGhAV+wRoFDoOhKa3gMn3ZtJ8WuCwWA3yNvM6Izv32iYRmi1Op0vnyLIwNt6WFbqoNzCaSGuftIaHMJqRdD2xzG3aESwcZKKEuy8H4juKTExJApme7GHVyRx8whYqMYnkCMzUstWsGf4Pa6s/8QKpyxfCHBN4BM0dxZfHmILfUJ4GbfTI3vqsxqnCBLzA/hiZ7J5308fn2BaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xT1qmOYymN1GrbVp0dqp4OeSAtf11CWr8S5OyDm0rDY=;
 b=sgsPGYQX0wMwWW1crbz+yXG8xM4rrjdMWmVsav3WSR0dKNEAU3knzo1t3N4zim3GTgbAODrHIlQOg4abSuCtlz7UdQ8CdA496vrnxcfWkkHvecpRmCo63N3hOlZ3hioaku3U5CfbEER7emXKCHTgKmbj9kNdxLosOfnpLGQJSVM=
Received: from CH2PR02CA0004.namprd02.prod.outlook.com (2603:10b6:610:4e::14)
 by SN7PR12MB7834.namprd12.prod.outlook.com (2603:10b6:806:34d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 06:49:15 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:4e:cafe::2a) by CH2PR02CA0004.outlook.office365.com
 (2603:10b6:610:4e::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Tue, 1
 Dec 2026 06:49:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:49:15 +0000
Received: from SCSEJOYNER01.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:49:13 -0600
From: Eric Joyner <eric.joyner@amd.com>
Date: Mon, 30 Nov 2026 22:48:56 -0800
Subject: [PATCH net-next v7 4/6] ionic: map the FEC type through a helper
 in ionic_get_fecparam()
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
Message-ID: <20261130-ionic-get-fec-stats-v7-4-730c1672f561@amd.com>
References: <20261130-ionic-get-fec-stats-v7-0-730c1672f561@amd.com>
In-Reply-To: <20261130-ionic-get-fec-stats-v7-0-730c1672f561@amd.com>
To: <netdev@vger.kernel.org>
CC: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Vadim Fedorenko <vadim.fedorenko@linux.dev>, "Nikhil P.
 Rao" <nikhil.rao@amd.com>, Eric Joyner <eric.joyner@amd.com>, Eric Dumazet
	<edumazet@kernel.org>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|SN7PR12MB7834:EE_
X-MS-Office365-Filtering-Correlation-Id: 6703ede0-4227-4be3-b6ad-08df4f7736f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|261009223027099003|22082099003|18002099003|10067099003|11063799006|56012099006|261102123227099003|261026121527099003|261021135927099003|261022075727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	rIivl8UKSsPYi+VSvtB+tZLkbUZEqbyndn2RGzj4iMtUpCWumWb5JyT7hQboSP8JIsjGNBiyZ11q2UjdLbBgFFA0e6xtYmwF/DZNuPkdvALTnnxh14nxHz1KLmLsZss+rUd7DABHUIhDQOrEXy+a6adv5mjfBEqWXe2OjSF4oQL/TFjDpO7Fhd3rVoONm/cqu2P/MIt2EEcK7/WOTMekEX1J+ssuhXBPemGMlXLQ0KWBXUGXIdjU00LoZybctSNzoa9VKjjJyU46Ke3pqvLIjfDeG+WTTS//KP9p7ZvaEpzMhAZE/85NCydxw4hjabIcbhdShb3Au60rmFYvmbaSpewrE7cJ0dyV1uHMnrA2E1fcg2mB6jBR3TV1lneSBdZlc/caiho7lywVXE3PyM/kMMYix5+mkiq5JiCAGnHPfEZipWrfg1SP94NaxUdRRs7O7w7vyf7vIovy8iNveLdR5/sixcOSUPnoJL78BbTiqHXkTiRC2wovibq1+BVs1eFi95GsqxSVz+uag+G6TjJloGRakisMzbt0HwYj7ZR33ZB3HJ/821fiYlDZez1kv8+p00nxOgDXoLsxTZRmSHykofagenJ6hJ4myxL0btWxtqrVtrp+Ut+MKulPH1KpMdCFO2BpIc1LmsoSOTyIaYOMEv/SH1Sr7A1g0J/O2eYaLyT7uCIyVdus01Oso28rVG+uHfQ1Md5zehh+AQfnYkWngQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(261009223027099003)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261026121527099003)(261021135927099003)(261022075727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8PC4afcBMoNQv31tS+44quEHnxWZVGTvJc+8FlpfANgDTxhgI8o31b5ejozZwdKytjHDxWFl2+ijl88vKRgNWiXCs/YIcc5yf+MuvB/KOXv2KR6uDnXOFEWGezmriPgquX+AuiWcaRTdk3hjwlPiM0yAC50HyHBqS90Bfat9qqhjUS1utR859IPH0OB34sbRCeJKErWrCayqo8t81Ds+Rzzy0ZeE5AmxfrhXD9muafhQmCuFUqH8B1SL2GSN/JNXudZdwCxUUqedq1wvtsfckPtl7RtUM4zkcTp9OCV7BicZ4O7ZyDn9pmKKWhan0F+qrPXzwBpr2YyEMSKyiOriHrHQf0SSLcY7Gg9RRQ63Xh2WWd3aubzb+AyAjwCkKz3l0NmMfwrlN3KXI0fm7cH5nYtj1h88X+xrnsX0I0yn2XbBbpUKAg1e0MVpHtk+zmgY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:49:15.0996
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6703ede0-4227-4be3-b6ad-08df4f7736f3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7834

From: "Nikhil P. Rao" <nikhil.rao@amd.com>

ionic_get_fecparam() maps config.fec_type onto the ethtool FEC values
with a switch that assigns both fec->active_fec and fec->fec in each
arm.  A later patch gives the two fields distinct sources, which would
mean duplicating the switch.

Move the mapping into ionic_fec_type_to_ethtool() and call it once per
field.  Read config.fec_type once, as the switch did, so the two fields
cannot be filled from different values while firmware rewrites
port_info.

No functional change.

Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
Signed-off-by: Eric Joyner <eric.joyner@amd.com>
Signed-off-by: Brett Creeley <brett.creeley@amd.com>
---
 .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 38 +++++++++++++---------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 0627e4e171a8..9f0af298c8db 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -424,28 +424,36 @@ static int ionic_set_pauseparam(struct net_device *netdev,
 	return 0;
 }
 
-static int ionic_get_fecparam(struct net_device *netdev,
-			      struct ethtool_fecparam *fec)
+static u32 ionic_fec_type_to_ethtool(u8 fec_type)
 {
-	struct ionic_lif *lif = netdev_priv(netdev);
-
-	switch (lif->ionic->idev.port_info->config.fec_type) {
+	switch (fec_type) {
 	case IONIC_PORT_FEC_TYPE_NONE:
-		fec->active_fec = ETHTOOL_FEC_OFF;
-		fec->fec = ETHTOOL_FEC_OFF;
-		break;
+		return ETHTOOL_FEC_OFF;
 	case IONIC_PORT_FEC_TYPE_RS:
-		fec->active_fec = ETHTOOL_FEC_RS;
-		fec->fec = ETHTOOL_FEC_RS;
-		break;
+		return ETHTOOL_FEC_RS;
 	case IONIC_PORT_FEC_TYPE_FC:
-		fec->active_fec = ETHTOOL_FEC_BASER;
-		fec->fec = ETHTOOL_FEC_BASER;
-		break;
+		return ETHTOOL_FEC_BASER;
+	default:
+		return 0;
 	}
+}
+
+static int ionic_get_fecparam(struct net_device *netdev,
+			      struct ethtool_fecparam *fec)
+{
+	struct ionic_port_info *port_info;
+	struct ionic_lif *lif;
+	u8 config_fec_type;
 
-	if (lif->ionic->idev.port_info->config.an_enable)
+	lif = netdev_priv(netdev);
+	port_info = lif->ionic->idev.port_info;
+	config_fec_type = port_info->config.fec_type;
+
+	fec->active_fec = ionic_fec_type_to_ethtool(config_fec_type);
+	if (port_info->config.an_enable)
 		fec->fec = ETHTOOL_FEC_AUTO;
+	else
+		fec->fec = ionic_fec_type_to_ethtool(config_fec_type);
 
 	return 0;
 }

-- 
2.53.0

