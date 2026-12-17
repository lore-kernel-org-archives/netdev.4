Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544343;
	b=ad1sUn9Vfjpg284MZXmmmu1Tg5zc0qErJ9FPwI5uYjraP+/tdko61gYpZb4Our/MDcX2
	 GuU9HSB7eV4LAr52XkRmmxf5qNqF3p3d1bDCYo0VPnP1S6AwgvXuqni8XqyeWVAS/fBTQ
	 BHwe9Bk9b4W0BFK6IeiHtJvaEzuAxrcx/r3CUBC7H7+rnxzr9W4PaEQr1SFHim5jAlply
	 pZ0CpNUyJE8sk1+MzyA1+rBY7Tl8hP14pigDZEXgyhnWN2eDfTaQ44Pf1CvFw+bHRhFrS
	 MCenxWOMzQEJpuwyVOlX1naOtdm/n+yXAKTLLcSl9E9RGb/036Wg8JHLgjYgbW3lQwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544343;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=24Vr9I7arDAfe2dQe+KxoGqwvi6M27DaeOb3bx8gl/0=;
	b=H0mTIePV17EApzSekzoN4dGIeQMx62xtfUgb3/7v4IuG+b8+Kwmd/3tOzw5fhtQ2iR71
	 17dUbGEPany1mP5qYsbyyB7GoK4B79zrEngwfesnrRYK8tMkCBMtuGyuO5mCLHOi+XpXy
	 CTRiVIDiwzT6N6xl4+cwUqupcPYCnN3eGgNns3UGldxildQuBN1Na+io07D+mbFpxyu/6
	 mSllqNlyNLWU6pGxRmP+Uc8ZvT8X4x+MN9W6ie2eBJHZoA/szP+KzgbqSFQxEFGE9HOsf
	 12e8v1ZsC2JMAU48BKoVcs5eEvCD1P3e2JrSYNSPvOK8d+sN0BSY/zoyccT/inztXaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5KXnrCBh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.2
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013002.outbound.protection.outlook.com [40.107.201.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF8B606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5KXnrCBh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O7BvLd11iHM3PEfnZQ/BVFl8cus+TLGkg9SLMY6ZXI7qgrQVsig0IoZlx2+zdW8xZqcdmx6ssKumLV8RuFEMnG+/YgBiXvf+NtzhSznDi5Npz+FFSjeTD/aKf0v18HUFG8ZwtkbPvRRqkw/593ZL1SKSXk26EROu7bS/zOEOBUWoTG5t/6hB4F5Lnqm08XQwxjzHggiLTk153vLwFvPyakiBm3crVGPQ3Tov1lyAtzGWvnOr2uybNAUjMQW2E0fP10Y4QIdGfeQke6wvFfCeNrtnqtIQWI3Oaem/aUM/BEAVWvlBWFTblb7irU5YS56HhsxSckW2ToRQ4w2pN9ZI/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=24Vr9I7arDAfe2dQe+KxoGqwvi6M27DaeOb3bx8gl/0=;
 b=OMxdStEIq9xsrhHXvfAlAXIMnUm18FkXyKL9hJrsLf1MrzsZSHOzGLBPNI7EGn9c/mXI+UR+byyinvy4mfrbj8wXWvRFSXV44XguZacbEi1XU6ehg0iN5LlevUdy3q3jyeR8URIErR2PWWUkeK5jm44qeAEnmr+2qh/wyKrbbwHtAlmeAYIHop6qtSuTtNdGnjaH3JLAAp3z80mtf3iqORCvaIVMKdrd8I1zXlpfDkiufv67O9niF0SqkjpICAxTDtD/NB48PMCCRc/jYtk1te+ie9sL+odkO1tNRAHs1HGdoJOQGag3yDtKyfIQSlbz38JltmOKa3NYsWQiGAVpZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=24Vr9I7arDAfe2dQe+KxoGqwvi6M27DaeOb3bx8gl/0=;
 b=5KXnrCBhMy1EPfrWQAgtzvYns98qv1YUHCNzQrzArfZqfOHFAwzqHSwfkv3nJRFPAE/yz3TFHKNYTYO0XOPi0RnHXQzxcPsp6ohBd1flc0ZUuYpr7VvA0cp/YnWzEvcivPpB88OTqZSJ8r46uPA7trgT7smr8YnJuaJyAA6iAcc=
Received: from SJ0PR05CA0111.namprd05.prod.outlook.com (2603:10b6:a03:334::26)
 by DS6PR12MB613404.namprd12.prod.outlook.com (2603:10b6:8:4f6::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 21:52:20 +0000
Received: from MW2PEPF00014675.namprd04.prod.outlook.com
 (2603:10b6:a03:334:cafe::a) by SJ0PR05CA0111.outlook.office365.com
 (2603:10b6:a03:334::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 21:52:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW2PEPF00014675.mail.protection.outlook.com (10.167.249.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:52:19 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:52:15 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 13:52:14 -0800
Received: from xcbalexaust42x.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 15:52:13 -0600
From: Alex Austin <alex.austin@amd.com>
Date: Thu, 17 Dec 2026 21:52:04 +0000
Subject: [PATCH net-next 3/8] sfc: drop redundant nic_ts_enabled
 initialisation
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
Message-ID: <20261217-sfc_extts_upstream-v1-3-ea14ecbedc61@amd.com>
References: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
In-Reply-To: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
To: Andy Moreton <andy.moreton@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Richard
 Cochran" <richardcochran@gmail.com>
CC: <netdev@vger.kernel.org>, <linux-net-drivers@amd.com>, Alex Austin
	<alex.austin@amd.com>
X-Mailer: b4 0.15.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014675:EE_|DS6PR12MB613404:EE_
X-MS-Office365-Filtering-Correlation-Id: dbdeca4a-12ba-4ffe-528f-08df5c8805f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|56012099006|11063799006|7136999003|11062099010|22082099003|18002099003|261021135927099003|261021123027099003|261009223027099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FLtF+OgCqMV69a8VHeZC6zwE81BUf9uOhq0kfVg9MVE09NjQbQP2Rmi3aLkYpTDY71BguSSnufWT7vFPvtokzNPNHCXqeTt7WurrAP7HwGQy7NUuDzLyAHitnK+SRqJ6sfKVyQTmigjyiVZkH9necBWvXvevP8iRbEDyuokA2Qy3yvaL7I6IvMUHvvpAaiAyLNTM1NkvGEe5jWmEBnVLZ7nCfgwrRCnKiQoy+feAj36gYKL/AlliJEAx82JFhoyD5/c17PgnZkgaqeWYoqUwu2CBT+lLgPow04lfPDxmXBg5JXApJXHNNllWWF1deYNDw2JOwmxJ+l7XpCYRondEwQs6ITtfyLi9qBfuQaVLU5A02gUoFicn4AjLRNqZEAjaY+FDfgMk5NCs4KniQN000UGTLEw/XK0kltp0OLoFQ1lSyjAouRfTQcb38J9YjoQ5djfU75VOQN+c8VCMTQMc/ltKD3UwPpDcU6YATL+EwAyibDe3B0Q1Vuwg8L5WPlAOf4HsReR9BkmQp5JBRMhVGiRHgY8BT1+h9PNbHwzSYBcV7+JIuDVlg1OWSjZCbi1xvC1D/Jrv8tfMYbf0UIRWnYM7RpOGBDrB4d4M37CYrvfhNTxujA7qWQK3fimpGiNtUD0cFENXpnl2rP6kWb+9/0hNDX5i3tfTu0ZKgjzddaQlpBFHsb7+hR1ExWBIpE9B85N5LX1j9yfA5tUJjftQfA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(56012099006)(11063799006)(7136999003)(11062099010)(22082099003)(18002099003)(261021135927099003)(261021123027099003)(261009223027099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sSHz9ITUOO5hcs2iCRkTdq5P9FUgqVbCSejo0+VK/ztwxjEyMrBtTxWFXLbIxE0yfJY7dGphpzPjGfYw+hFb7L0Leo5tL85roNz4mRQlM5596eySsmJiK8OPTbs7WYS/LJkBI/0xIIZSFL4BqSPTLklvWKk1RhljHNgaRQn8i4FfgDZ9cbRfvNTdFh0IdXCKqYit529Yyqyg5g9Ft2R1TvVmHxkKp9CNY/rAwsA1CbdIXX4O/LhiEAKrNv32HlbglWZS/D83UrOlhXRVFPxWyOKcz0S8ymje9vG4lkRfPcWTSElnOcnPj1IgvYOIuxwaSWFsyAzHSGODgM9KVOyLwMf/X464KaXsXimeHHgQZ42IzAvsq9MZmJNzwtaelBUu3nBwkrpBXC2UyLNUIt5fJ0cio+OOTOzDe3plVk3ZK/LgTbTopWA4KVIdpKRUKeIw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:52:19.4250
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dbdeca4a-12ba-4ffe-528f-08df5c8805f3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014675.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB613404

efx_ptp_probe() allocates struct efx_ptp_data with kzalloc_obj(), so
nic_ts_enabled is already false. Secondly, since the ptp clock is
already registered, userspace can issue PTP_CLK_REQ_PPS to set
nic_ts_enabled. Disabling nic_ts_enabled afterwards silently discards
events for a consumer that had successfully enabled them. Drop the
assignment.

Signed-off-by: Alex Austin <alex.austin@amd.com>
Reviewed-by: Andy Moreton <andy.moreton@amd.com>
---
 drivers/net/ethernet/sfc/ptp.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
index 9325d5ff4164..3e4d112ce284 100644
--- a/drivers/net/ethernet/sfc/ptp.c
+++ b/drivers/net/ethernet/sfc/ptp.c
@@ -1674,8 +1674,6 @@ int efx_ptp_probe(struct efx_nic *efx, struct efx_channel *channel)
 	if (rc)
 		goto fail3;
 
-	ptp->nic_ts_enabled = false;
-
 	return 0;
 
 fail3:

-- 
2.34.1

