Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107761;
	b=5rbRQW106wR5hEMaozJDuRDxMXv96X86ReEJcsk+DWLBIS2za60i4kCZwrnYwPr9cx5s
	 e8RusOXIwokZ3l3SuqzZicZOgrLWDmRK9w+u9P9oPsLAjgDVWQibUe7SKKGPhVbXQKPp9
	 BKRt/G/L8drlFLK7SXrSwlf8GuSvTuEYKkHXVqOCC3Vdi9zpnr/ueoy+WqO7v4g9VFS0f
	 hbSL55K/mD/ji/ClTHbCIWFIRt2M4rUojWl+2I89evedUnRaAXuhtCp0lCeM62ApdMNmQ
	 vhGgaA3ijyhUutFFTnxUytMLEsgan/2WTLYE5zyamQ3EiN2Kt8ImHyTA1TYYm7Tj08w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107761;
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
	bh=8DIUGevXN+PjGgNH/rtz/6pmYvrThLkKzZYE7v59OHQ=;
	b=EkEQ8j+m7USI8sfkMzgkuBqa5l93QTPElxFbsdUaoHViLuCyS9dRxcsdYItUzO0LaITT
	 JvGN5vwNWnGZodbudSsPXK5Yd34FYP/C6Q8aknIG6K8A5Rr60wL3eAX5CwMyIKptHzmdd
	 qW75p2cJqTT69kUTP84SSeBFS21n+QyoZrgW+7AqPpXe9ohqov21Jek+CeuQRz2Ig+1M+
	 n+hmOXerpt5LaaU+r484Wk210+VWbTaPPZG3XXMuTgVjYqr1rmM3YsUX1ezeePYmeQFrL
	 S0ldApwF282ztK4pLKa07MdonlM79CKYLJAy/DqMErUmfz8isy6GpPrNs/2gjJLW4Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yBa11wGl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.67
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013067.outbound.protection.outlook.com [40.93.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A40606A69A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A40606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yBa11wGl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AM+vtoaiiaS7hJd0+qrbZ6x3R9Ts3EqCUqXAUyAyNuCWRdeO8oo72KOcgRQy/Qugmpj7gf+AXtURJkiE59Wi5x2LuaKS6BASpFsCe2bxJqXcG6hKTxxqc9Fv2ADex4OSC3V44hRkgAdrsyhVGSsIHPpXrHJPn4btzQcvkxdS/ivooRHRkcd+Oq7jAdSkAVWk2SwxbcK+MiSVerPZOVKm/lWvtEOLkgXGTgRjNeD0jvlLJxySiLF3vLTYT4hWGBF7NnOSKzIyMoOh/7JKacbQ+nE2zNeP0HfTWNxM2HimklJFmbzu4p1kWpLE+gfPlTWpSFDTPv8/Jbw/ezdSou+PGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8DIUGevXN+PjGgNH/rtz/6pmYvrThLkKzZYE7v59OHQ=;
 b=jYF6Pj7LTOWqDLGwKUzq4XOrcA4QH3Q6o0sLgy1P1/yXRwm6vGhy0ocOQIjirJORbjdMGZONqDTM2R9LbIt3CNa1KyLzL+0u7X0/v7UTYi7N0UbURo10mRRy2rZqoAQUbi/NwZjslIhjpBrV3fSJcPVlaqD+yyu/xwV0bJN4ajGhIVdvH62kIASzxtj3Xp9YLwgabKq9GerzpbwjxbqR6uoRQRryPtZgh58XAKfhf+LQ6lKFIVObBe7E8f6io18UGGo+x2qgGyplPoMne/ra0O3muSFcunj1MFZKmj7naOfV6seUD0C/BlXZM7dOYqYR6yAMeXjVHESnBDC/Q1yTVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8DIUGevXN+PjGgNH/rtz/6pmYvrThLkKzZYE7v59OHQ=;
 b=yBa11wGlFDPg4egDemyU7pn50geOaGRB4qRxvXUiHCZem9swQ+fKDLfKOW3BrtxY2ieEIT0uZ39S88RF3+5WuXgD30XWWXG0rygi8REbsBh9rxcMXqSOGq6bpFY3niin4VkvT4y90oVAKVQeZ17KXZMk1B+bm5zTNyZKPuLhyiw=
Received: from CH2PR02CA0010.namprd02.prod.outlook.com (2603:10b6:610:4e::20)
 by IA0PR12MB8086.namprd12.prod.outlook.com (2603:10b6:208:403::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 06:49:17 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:4e:cafe::94) by CH2PR02CA0010.outlook.office365.com
 (2603:10b6:610:4e::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Tue, 1
 Dec 2026 06:49:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:49:17 +0000
Received: from SCSEJOYNER01.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:49:14 -0600
From: Eric Joyner <eric.joyner@amd.com>
Date: Mon, 30 Nov 2026 22:48:57 -0800
Subject: [PATCH net-next v7 5/6] ionic: report the operational FEC mode
 from ethtool --show-fec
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
Message-ID: <20261130-ionic-get-fec-stats-v7-5-730c1672f561@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|IA0PR12MB8086:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d11c1b3-81e8-460e-2244-08df4f773856
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261026121527099003|261021123027099003|261021135927099003|261026140227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	TD1df4QFmWiJ4k8YDOrDq/5476ylaT1vIeHf8HHChOFUUhJDNEHg0hGv7qaOQsPNH/twsM3iXCGgFKamnSyoTUeA1k5Qcm15W9Pv3AjJHNO94bkAGpFttCOYgEsUT4IpWOCtWqE+/oSp0E8MxGkxGO0bvEbEQ4xnPskp4QLKZJgMwJVQ9hZ8eesDICjAaQoO+lsl/3wXdhY6D7obAZEkFhI4Ek4EHEnxWw9zh2L1pvMG+PkQaBWOBe5WXv7f72Xnryo7htqLM7qI+D18qwFOuEm4X6AAEbmZF68IpQnVPb2C2pjtPc59Ia0TPKvJZLYbzI42iq88LXVlz68fC/wOkvmM708bVhORMr/lNi/yJsj4XvCd0Q86oy8YbwQFBP3BWzTGT4n//I6xkFFjvJpTRt+d1i2bn2SkmiiVd97fsAN16lMIenTk9XaFkK0mo0BWnRfIYYt1tPml/CeD6FIPTMnmOGism9wc5hwZYaNnPEdPu3thi8WkS/ztRHCsJ/kjcGlDCAl03+HltGI8G8Elb9XVtAXd5dfhfZ2z9vdzRs55sPo2XyHHRVFVvE6VCYm3mWeaUdXJ+Q0INWu2RqqWIZZFtfIwT/9Y1UB8kHyzS7P1uZUHNyOpD7dsMP+1brmEkVckN9W5CjSARVwMo1v/coixyMvcyfdA1OJ5/psWh0yCppFYefvo/Hhrnl2mXpw3T9732JZjq4p1IBUzzX/53g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261021135927099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	beEAvGGu23OpEAYLR83u0y8mzEGBrc75NXyQEk6Z0Hqv47kd0WF9p//Z0AmSzTx73XL+WN0PAfvNJuK+rA4XWFNWfCqwzL2G59NSTaptdShAeubDSa2vd52Ee07QZxpQTDW0KSj/7G5KxGha8Q1dQwZuJsCQMlCwFfE3+rXKR393CcFaszjk1vYXOc20S1MLnEHyx/XxM0owEQjfNadiWgoKyOjr757nCEP4MudtsOTtd4nulnCPK594zdh4zSdmAVBZCWGAdZo/hKQ99MovQkzzn1uEuWTQHrhczZe7gXsEfm77b34tn4MeO9RMPkNiYSY6z529iFq4aiff3vzHTjTlNHw7e0Qlsy/vwyZQDYdHVcsesTFwcrsqWtO7+ykv/DXddq/9OpaUzxOPMVjfYQ5cEU9fmu4qNx3fJOBNHZQh8MLGz2TCngGPesehSl2J
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:49:17.4224
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d11c1b3-81e8-460e-2244-08df4f773856
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8086

From: "Nikhil P. Rao" <nikhil.rao@amd.com>

ionic_get_fecparam() fills fec->active_fec from config.fec_type, the mode
the host requested, which on an autoneg link is whatever was last
programmed while the link negotiates something else.  On an autoneg
link, read it from status.fec_type, where firmware reports the
operational mode.

status.fec_type was carved out of the reserved area by commit
c4e7a75a096c ("ionic: updates to ionic FW api description"), and
firmware older than that leaves the byte zero, which reads as FEC off.
With autoneg disabled the port runs the configured mode, so keep
reporting config.fec_type there; only autoneg links on such old
firmware report FEC off.

Fill both fields in a new ionic_get_fec_modes(), which reads
config.an_enable once so that fec and active_fec always describe the
same autoneg state.

Fixes: e95f922f4c2f ("ionic: implement ethtool set-fec")
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
Signed-off-by: Eric Joyner <eric.joyner@amd.com>
Signed-off-by: Brett Creeley <brett.creeley@amd.com>
---
 .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 31 +++++++++++++---------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 9f0af298c8db..c25483134b93 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -438,22 +438,29 @@ static u32 ionic_fec_type_to_ethtool(u8 fec_type)
 	}
 }
 
+static void ionic_get_fec_modes(const struct ionic_port_info *port_info,
+				u32 *fec, u32 *active_fec)
+{
+	u8 fec_type;
+
+	if (READ_ONCE(port_info->config.an_enable)) {
+		*fec = ETHTOOL_FEC_AUTO;
+		fec_type = READ_ONCE(port_info->status.fec_type);
+		*active_fec = ionic_fec_type_to_ethtool(fec_type);
+	} else {
+		fec_type = READ_ONCE(port_info->config.fec_type);
+		*fec = ionic_fec_type_to_ethtool(fec_type);
+		*active_fec = *fec;
+	}
+}
+
 static int ionic_get_fecparam(struct net_device *netdev,
 			      struct ethtool_fecparam *fec)
 {
-	struct ionic_port_info *port_info;
-	struct ionic_lif *lif;
-	u8 config_fec_type;
-
-	lif = netdev_priv(netdev);
-	port_info = lif->ionic->idev.port_info;
-	config_fec_type = port_info->config.fec_type;
+	struct ionic_lif *lif = netdev_priv(netdev);
 
-	fec->active_fec = ionic_fec_type_to_ethtool(config_fec_type);
-	if (port_info->config.an_enable)
-		fec->fec = ETHTOOL_FEC_AUTO;
-	else
-		fec->fec = ionic_fec_type_to_ethtool(config_fec_type);
+	ionic_get_fec_modes(lif->ionic->idev.port_info, &fec->fec,
+			    &fec->active_fec);
 
 	return 0;
 }

-- 
2.53.0

