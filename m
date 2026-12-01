Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107762;
	b=Nu16PsJt38NzcOk6rrmx61QsoDePbZLPPbvFCVUGqYXdkBQHW0ZfCCHuWRav02ZlCreW
	 9Jsr/gfHxvbLzn4zX4LSJBnENYCOyIXYw/zYduISDnOLJiOpto4QWArXHq5TCRHPK9acv
	 Uk5MgHiFaphXjpfo8lOEA3NZm05wnn4ayv9D3d0Cz1CMlVCu6LhlhRoE9EkPS9FPq/oCI
	 P5+PgS8v1FiddXUT8pdSvFOyOhAmfUix9NO9olbq1HWD2QHQSg9mKgMOmaPrXPrlVz7QY
	 jA80ac8cy5KPj3D8cPbSDqJ+jdycD+JJegrV/tito0e1sm83ENnQcwJzFdvLsYUsXVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107762;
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
	bh=cdgoIVr2zx3ol5/OmUgrTSNJ31YGZ/q9AcybwTHm810=;
	b=JtsBSlyH0rYXB/RIE+G5BU2s3XjQYhiyyClgLXEJUy0J12khT1vZiPgWX2GGRkkOlUD7
	 t8rTrj9WOtywR09G/5ObOIasoTXcA/jtj+5A//u0AITi8gtLKSnPR85kjJk00qG+iiV/Q
	 tV1zVpeY46dWqeEOh7wq/Lz8W+X4gf4Tm61/HH7QLRmpZEiujxSjSu6xQVfmPnhOzqAkT
	 aX9hw9KY3q8m38z1LgKRjGHwjq+ElZys/n8Q81TFWRzis8YiSO6FiutnKyENiNOEDYoTG
	 UPh72w0hj8++KGrvoVinpEde6C3+i2UXC/sRQKrrelwek/UcTDPiU5Q+gUN8nYmLbYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=f6RVLnbA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.41
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011041.outbound.protection.outlook.com [52.101.57.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F03606A695
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F03606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=f6RVLnbA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XjRFWsZqGzKJmBKdZ+0AWSdYphBGYeOViUcKsg0K9vO+uhmuZEv2DcjG6ncP9mZdQjvDlbV7mW/JWvWHujg+irXOzAI1XF3s6UmL0isJ41/kLmLT2HMhoPGbMhY3dn8P4sLIdGnXOwidhbq2WbTqze9cLLYWdWDxSauqwXf7uKh51WszwEZWt5ZlmwcSCNcitEzXHag+frRsAmT1hAxSdMFw5ptYwY+sW5r/dFQPB+CoZI31TmfRHor+SoghhN3CwRZgK9uArq+Zlr9XJUgt9wG31BskCr6CFM5BSSrKGinThS3YYTxWKc5v7zdy7LR6C9aw6tc2b8UPuDmqpQ4WsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cdgoIVr2zx3ol5/OmUgrTSNJ31YGZ/q9AcybwTHm810=;
 b=b+rODIL9vMQA61uOR/naH6a4RW8q2CsjhePA1uQ9vsLTjpzoxr17pw4SpXBJ/3kLU1fffeZDv2FE1uVVFf4Bsfd/dowlYKfXcLUUpdjb8kCbIB3o/RBIDJTdIHr8n2Y9mbSAnqHfnLyOl3piKlcEnCY4jI7M8PLSlsmYS3uEgHZNjbZySJjmi6/8MhJebPbMNOuxeoknX3SPAbE//hSxTEuhSwQu3qGAo/k4eL5AyCCh7jZO5yUMZx90QgPtBPH0YRfBGLgtLeVoyuoQGVRpcIatyz8FQe2SkXIg1WoYpF1zcAa+xzTRs6qG9AO69/o1HMcJgra1+P6Ae8b8iL9JLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cdgoIVr2zx3ol5/OmUgrTSNJ31YGZ/q9AcybwTHm810=;
 b=f6RVLnbABWIENP2fHkzl0FayT52gCy6Wyj+fwSBl6GH8F92JxshQ2sCALtrsok59K6KMRQSrsNk5i9jbDuGFl2RnvQDqJDN+xW8txKfWtvaJEDAf83H+QzwHltKMLUxTJ35ZoTV0ZO0bzgwoM3rxAfJnK/R5MKMc/15o7BW/jkw=
Received: from CH0P220CA0029.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::17)
 by DM4PR12MB5817.namprd12.prod.outlook.com (2603:10b6:8:60::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 06:49:12 +0000
Received: from CH2PEPF00016D4C.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::7a) by CH0P220CA0029.outlook.office365.com
 (2603:10b6:610:ef::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Tue, 1
 Dec 2026 06:49:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4C.mail.protection.outlook.com (10.167.244.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:49:12 +0000
Received: from SCSEJOYNER01.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:49:10 -0600
From: Eric Joyner <eric.joyner@amd.com>
Date: Mon, 30 Nov 2026 22:48:54 -0800
Subject: [PATCH net-next v7 2/6] ionic: report FEC off as a supported link
 mode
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
Message-ID: <20261130-ionic-get-fec-stats-v7-2-730c1672f561@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4C:EE_|DM4PR12MB5817:EE_
X-MS-Office365-Filtering-Correlation-Id: 241f159b-4580-4f25-3356-08df4f773569
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|11063799006|261009223027099003|22082099003|18002099003|261026140227099003|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021135927099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	wCCswSKUSGNHiTfrjGIwED1bkACUtExemtH9X0IHX9ChNYZC0t8l32JLKH5gtDoGXXer8iMQ++Dfu6br0cIL0jSeNzpjgeToGITIQqRkw0u7kbJ0VjUaM5+5yf0+66Ju5/zqeXCNr8/bH/eVmhHg1lGDrEDfOkHmNCm2NKp7duyXMA5C3/QHh6mHt3TZrqQ/Co193LLVlsHTvQVE8+RgT68KpyL73D+kuF56jYqSbmHWvXQjwVsnwCItgJPlrAOVRxTdLVlx1zSg4BIgHay5GdgDZTqKNJLI0caJOpJaG+xPdwEnpjaEZ1yAeQZKEF0OrhALFIM/Tl25bSSNdcH/b+rAe8sSA0iMz6HeL0rYzLR5mIWPQx5h4QFfN3EB7sqbf4Ovc1A/tR/RA5Rsa84qziN9shjxH/jG5DjGmB9wlqToHDnpkAkie4zaiE7duvtFGEeFuGQc+EcMwb0F+soexkr1VUogN1VvGJ80szg36A8ukqC/JXbiustlsIUx32Mb8oQjxtGxwyB85BsAabkvUiP11WsEq42k2hRiNbD/kjsOqyiEuoNtg6YDaECAWWzt7qOurgpPNuqNKGHoGOD9KshUg1L8pK1p+3wv47blCEwWJldobg5yolscMQzmp+HBbKkAcLp/lbV+A727H949d66HUEuaRZo6OHmsIu/EkvFtV+Frq1KC0E3M1MID4A425SCB8H3eoDEjgq7i7fk22g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021135927099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uPJT0hhH6cKFNR+TgH8tJvD2QVewQn3BlhiMA2YV8isL4ekYRFPULbSpdd3LKAYiSacy0+cJ4P3SnM9iCANMKJxDwAjUfJ/Q7W6t+BsZyf77XUfw6t9mIybl+qYtmJrThfdJLM6x4l7kCQoDCAHKmsl6ddpx13ABaBh98MpF+dFiIZRu6Zxk9eB+J97jp+ZrSPvB+eny2ELUKSE5If9Ww+B/k4uskSBJRpE6p2u+kV1OxwBsc5cFE21kv8Hl8wER5KNkSctuaT8rMY2SvAOeGeRuvEPmXkHapM1hBBcHO4iwkW5jMqbVby68ivMw5zFeOG41+0OYgLfQPK9jHV3Drzqa5IQmF298QF8UKKgqbk9KJhBH4TPNuUGqavHuLYSgKzRce/gSrS+z4HoC8vDqZbbfic1/itB8f3XIPzq2oLPTgDvxTb/GhFk11ilx/Mh/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:49:12.5372
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 241f159b-4580-4f25-3356-08df4f773569
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5817

ionic_get_link_ksettings() lists BaseR and RS as supported FEC modes but
never lists FEC off, although ionic_set_fecparam() accepts it.  Add
FEC_NONE to the supported modes, and to the advertised modes when the
port is configured with FEC off.  Read config.fec_type once for that
chain: firmware updates it by DMA, and with a read per comparison a
change between them could leave no FEC mode advertised.

Firmware does not report which FEC modes a port supports: the port
identity has a field for them, but firmware leaves it unset.  So the
list holds every mode an ionic device can use, and firmware rejects a
request for a mode the port cannot run.  BaseR and RS are already
listed on every port this way.  Off follows the same rule: some
devices' firmware rejects it, others accept it.

Fixes: 4d03e00a2140 ("ionic: Add initial ethtool support")
Signed-off-by: Eric Joyner <eric.joyner@amd.com>
Signed-off-by: Brett Creeley <brett.creeley@amd.com>
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
---
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 77d4354f131b..af16b0081e8c 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -149,6 +149,7 @@ static int ionic_get_link_ksettings(struct net_device *netdev,
 	struct ionic_lif *lif = netdev_priv(netdev);
 	struct ionic_dev *idev = &lif->ionic->idev;
 	int copper_seen = 0;
+	u8 fec_type;
 
 	ethtool_link_ksettings_zero_link_mode(ks, supported);
 
@@ -298,11 +299,15 @@ static int ionic_get_link_ksettings(struct net_device *netdev,
 
 	linkmode_copy(ks->link_modes.advertising, ks->link_modes.supported);
 
+	ethtool_link_ksettings_add_link_mode(ks, supported, FEC_NONE);
 	ethtool_link_ksettings_add_link_mode(ks, supported, FEC_BASER);
 	ethtool_link_ksettings_add_link_mode(ks, supported, FEC_RS);
-	if (idev->port_info->config.fec_type == IONIC_PORT_FEC_TYPE_FC)
+	fec_type = READ_ONCE(idev->port_info->config.fec_type);
+	if (fec_type == IONIC_PORT_FEC_TYPE_NONE)
+		ethtool_link_ksettings_add_link_mode(ks, advertising, FEC_NONE);
+	else if (fec_type == IONIC_PORT_FEC_TYPE_FC)
 		ethtool_link_ksettings_add_link_mode(ks, advertising, FEC_BASER);
-	else if (idev->port_info->config.fec_type == IONIC_PORT_FEC_TYPE_RS)
+	else if (fec_type == IONIC_PORT_FEC_TYPE_RS)
 		ethtool_link_ksettings_add_link_mode(ks, advertising, FEC_RS);
 
 	ethtool_link_ksettings_add_link_mode(ks, supported, FIBRE);

-- 
2.53.0

