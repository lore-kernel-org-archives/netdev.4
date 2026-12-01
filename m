Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107761;
	b=QNPFI3AIFlZAF7coXUbo9TloKWV/QvD8w5AgrSs7h3vGHpf/zzU0NJM2OHWlK3ejM1Xy
	 u+K2gx7hB/xWcfnMigAe7wn6wpIWSrVjH0HJiNZc5JPTgL1EQKsjvCZLrLr0gHxKS4qV7
	 CxTSvlD3ARcJSfeIoQX1taeoSFOyalCxIy/dHWB3Jg1nRCMlLINXU/4TEo5upQ3LOcOwN
	 ln1Mv6JbT4b2OuAQ+HWQlQttSDfHan355vDhxKaipkmCEbyWlCSNwCC3e6FNFNnY5WyqX
	 weNedgv+cDRPTxUM4ezX62xgzFme1BYhZor8yECHmvngjARHN3rQHKawyCNc8jJRV6Q==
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
	bh=FhmukhMa1D6hoqU/N0YiUdoY8MHzUTITiTCvvNAFsds=;
	b=vFT0heLIlhVTcuupQS/sXGl6VhgiiEghyPngw7HsA8n4zYYEzO0J7+lHJ6BsJ8gvuB0d
	 7UpM9moMM7Kdsh/WeeOuR4Ojx0yuRCObNZgATrWfSeD1dvQL7MQp7kx8NUUzwq4KO9EIQ
	 eEeSz+UbKo5XFD9QKsK1/Ad+RlW/eI7I6kAO8PKw1dxNr1ibciljKNFy0WZEEXFjUyNte
	 46T5AFbUPz2XG+Imk7J2Zepdg52t9EvI/W7eWxVexc2JLeUj4MVrcWbFlqb2HJ4lg33a9
	 w0mBrkeDzwegOo8A4uK2qKfw/8Zs/32ZiMjiIxfKAPDvzL416cAy+jG/VrdJNiMC4LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ie3u+R4c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.55
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013055.outbound.protection.outlook.com [40.107.201.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0E0606A68F
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0E0606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ie3u+R4c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u06kqULUI7wsNIJ/SzlqGYds/MoKiHAukZzzfnbNh5/so65MUWqvglIkkS02U4fOv21ICpj2HIRAbfvFE8xuP8kt1CyCNAbn7kXACXeNNJal56erZs5nRtO6w1XosNsKsxgPsHjmlvhFMIOztMmfYRFYUiZJrsHvP2A+OS4ahf5ob7Q0Q1bxMaxV+eDQ9HYLx8DrbZDzvovkRXjciXY4FqWTpBRklp+PdxGV2ByT9FiYvw1+DMl4sLg/9a842NOFFW+lAZCuG9L4tlVP5bRBoyAU0kv3loMQjNFfKsQJgNlXFWbvN7OjlSC+bRt2XJ9KhRv9f9JRwuQyi1JzvfnpLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FhmukhMa1D6hoqU/N0YiUdoY8MHzUTITiTCvvNAFsds=;
 b=dFD5575AU4J14SXFU+dJW6oRlTp0zcEhok2HBMt7PmqYmxUd8/4ebvyM5/lKmRFUrhRisFuuOQppzIOPfqxS0XJ7eHCmfRYJ45LQT145Ac5ubHFWNkAmiwxwsDGYTyGGabSHLdLbDWF4qxFyzI4bfLpcKf1R+4eMaEega9pyo1p8mG0ZhNuS4UE8UOfkH0BGiFqglwEaLwJJmFc9VLuKr33537fyzaUJQdPAFvMvFAoe/xtYkA9DNrEvRwkSrBtCOVR5cUIMQjlR40gKaGc1eoi6KpdGHV83pahE9j8OHXPhmGLRVkjZ4/TzHrGZawPR+/00hkxgf3W7cjAMkjY+hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FhmukhMa1D6hoqU/N0YiUdoY8MHzUTITiTCvvNAFsds=;
 b=Ie3u+R4ciGSVZyu6n0IxI0KeIWVDQoJvYi4gz+oLqq4Ls03eUKdy7XEGFH9SGtcifC4ofHJE4GVXmDV6dYzeSHR8fa5Z5GKbvOYRfaOYd2HV9yi3cD70hSvmDQEkfYcVc2Qmb1dFIrhLcPOZc1BzyXnBVWB6UzA65iEWNPTydjI=
Received: from CH2PR02CA0009.namprd02.prod.outlook.com (2603:10b6:610:4e::19)
 by MW4PR12MB6804.namprd12.prod.outlook.com (2603:10b6:303:20d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 06:49:14 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:4e:cafe::3b) by CH2PR02CA0009.outlook.office365.com
 (2603:10b6:610:4e::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Tue, 1
 Dec 2026 06:49:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:49:13 +0000
Received: from SCSEJOYNER01.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:49:12 -0600
From: Eric Joyner <eric.joyner@amd.com>
Date: Mon, 30 Nov 2026 22:48:55 -0800
Subject: [PATCH net-next v7 3/6] ionic: report the configured FEC mode in
 ethtool_fecparam.fec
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
Message-ID: <20261130-ionic-get-fec-stats-v7-3-730c1672f561@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|MW4PR12MB6804:EE_
X-MS-Office365-Filtering-Correlation-Id: 65374217-37d1-4505-10cc-08df4f773611
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|261009223027099003|6133799003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	0FAaaJ11gthyOqovTRvAT6c2SUrPEaZFWBtUnwI1nX5K48nZf1tHa7hlm3H6uKyJe4nsBlPDJLRnKtl5IvG4bSYQLlM1OUXQZiQzfORAEK//30DTbZ7Q5BCLFM3FlSeLFgJrv1pbYyH6SNSRV9uUQS1UjBteqCd4SllUHxdjutWBsMZQgu13qJoKXg4EDDbQB6KVscp1cQZiKdP9aOZfZFnHnbqZcYSypduAEfv8Kxi32Zybx8bEwU9Fd4LPE4wJUcl9457/Uvl4B2bTAkgGzaXTD/4SSVZNZDzBEC1mstde4vFce6QWrI1+jD5ebLdpKTsYL6AF6VdtpxRE9NXzazOa09fv9MvG8DpAq+V37s1lmOzE3dQv0BWVmEixQi3+FJolJfzK+/NY04ZfScZQ1mmwTSYN/hg2zr7yGD7Z9/Gq7xb1vFElXQaJoc7OJNt/M2TpNdTqx/5MoLKx9k/kLfzWliqDyDC3oeA2D1IWvkXNVzEOX7fUv7GVBWgULagiREkjh+BmZ67U8aK/jL9/yiUyx5rljI6klJm7u2YJqLX2w3C2FUb6gOztaNtbEbG1f3orls1xG2x4ZG+IJvR0+NrNqSjn8loUoLpj9LHTUj/g3EIRnQQdH4az4C1bsX/pAzrsezg4dHU2/P8AiywioyRo+TvWTZoNTC4gIZWq55DBFJ71ZnmjV4oILjnWygIaZCrbM7VJ/iOMM6eSilIvrA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261009223027099003)(6133799003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FFQ+RDSkwa9oP7e93ffmHHCaBkprika3A46aGThxmEqk/zsLYdUraJBVnGlxE4v0ak44sMkVCl+Ru9Umi+nRxhme90f0P32zFiKs6XNtu6vr4OGkcdCvOHDu+zxOTbtk/U2DjBFjXcm2lwpWmunluDsySLiAn+rnwNJKTTPEt3lmlWP9fHtPSv7+OeTo9y2Xp8hdHFqStNnmqJ6zCB81Ltz4McvEdOMQEOK6bxPvspxxZLOsBxIRctAmirjHfF47X1E0PAjt8JMFB+MnWpFEgEV2nrEvr2PEd427Iuv34IO4OR1aaQWNqpLqlj6VRfXll4QntXjNiWf4Fuk4fizguCB1bIwkMZm5YhQH00FvXTR5a5trbuTAEKA99hv1kAZHX5Tg+uXuMXh8G5zDwc9igwJkxr7gBKqdhPehbMyjoFPmHYCniMEU/2Hc8H4Gmu0d
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:49:13.6139
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65374217-37d1-4505-10cc-08df4f773611
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6804

From: "Nikhil P. Rao" <nikhil.rao@amd.com>

ionic_get_fecparam() fills fec->fec with the constant
ETHTOOL_FEC_OFF | ETHTOOL_FEC_RS | ETHTOOL_FEC_BASER.  The uAPI defines
fec as the configured FEC modes, so a port configured for RS reports
all three:

  Supported/Configured FEC encodings: Off RS BaseR

where it should report RS alone.  Take fec->fec from config.fec_type.
Supported modes belong in ETHTOOL_GLINKSETTINGS, which
ionic_get_link_ksettings() already fills.

With autoneg enabled, the FEC mode is selected by the link and
ionic_set_fecparam() refuses changes, so report ETHTOOL_FEC_AUTO there.

fec->active_fec still reads config.fec_type; reporting the operational
mode is a separate change.

Fixes: e95f922f4c2f ("ionic: implement ethtool set-fec")
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
Signed-off-by: Eric Joyner <eric.joyner@amd.com>
Signed-off-by: Brett Creeley <brett.creeley@amd.com>
---
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index af16b0081e8c..0627e4e171a8 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -432,16 +432,20 @@ static int ionic_get_fecparam(struct net_device *netdev,
 	switch (lif->ionic->idev.port_info->config.fec_type) {
 	case IONIC_PORT_FEC_TYPE_NONE:
 		fec->active_fec = ETHTOOL_FEC_OFF;
+		fec->fec = ETHTOOL_FEC_OFF;
 		break;
 	case IONIC_PORT_FEC_TYPE_RS:
 		fec->active_fec = ETHTOOL_FEC_RS;
+		fec->fec = ETHTOOL_FEC_RS;
 		break;
 	case IONIC_PORT_FEC_TYPE_FC:
 		fec->active_fec = ETHTOOL_FEC_BASER;
+		fec->fec = ETHTOOL_FEC_BASER;
 		break;
 	}
 
-	fec->fec = ETHTOOL_FEC_OFF | ETHTOOL_FEC_RS | ETHTOOL_FEC_BASER;
+	if (lif->ionic->idev.port_info->config.an_enable)
+		fec->fec = ETHTOOL_FEC_AUTO;
 
 	return 0;
 }

-- 
2.53.0

