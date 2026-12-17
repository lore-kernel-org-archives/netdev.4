Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544346;
	b=myrr1fO/T0jl+uTEeLe6aaBqLg7geUCQiqeZxhrTYqI/eDPZUCx91ntatJYis0vJens+
	 KDsXuOAJ2406XFxvHwRuJJKVL9+z9z44YtdPH+LopKLu8hl8D/Z0S2sN0+utjs/alSNDl
	 /oULbbE6rDgTaOrYfJ44gsYAjWnZ1/8SnvKZ8uQl9n40E1n0/fzJi/qmDrxk5aDlN6+46
	 zXtxbswgC3M6vpOtzceZqYlcGYocNgjkaKAQtT2IY3zf5I+DWmCLUJpDwQO+A/7/CWXmn
	 5dGFEPMtUaqQ5i68bK1ECcF1nmZP7pRfJ3SR5huh80nQMBGFpFFSH/Yc2lcnYDBLyng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544346;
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
	bh=bduSMJ6fe4fcvOQtHBd/tJ0tHMI45E/jI4ewvorN1nk=;
	b=tjZf+S4PShc00Lpnreuykv1ZmyhDhaE0lljrFkPRp0lKrG1EsQ5LEAEdaimiKBRl1tJ/
	 ax2D5JsMbJtZ+Z8Sm/+glE7LHpMDb6x3OTeCKYAed48x56Rj6mrMT5QuW0QNDM71dYnV6
	 PIJ0MSwuqMxt97qUGil+ZdqaXjp7gToXBCLE6N4x6ZGA4pF5PSEUs/cq+cksEl2iYBh+S
	 21H+GYmWrpDDivC516gAzbUdiseuQozYTy0GaVkGyThHceJKxOHU782TqS6yzGol0504j
	 MJ381rN3sN9gaQYHVgQslGkBo3oyYvhnG6SdGzIZPDlxw0ex84qTL5ZTxoUe7t/qNlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4pXLDFss;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.63
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010063.outbound.protection.outlook.com [40.93.198.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4430B606A683
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4430B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4pXLDFss
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fREd1m+7VeWDbrMMcjn5XMaHDYzKRUAYa8Haxi1Outdqh/787MWyUZp6YVuGrTka8vhiy7mSWQN71k6mmqIUOOJpPDIIPkVbCVVSfZIK9B0tGlteyxqHyKDU0dYYRSqIWE5DAhgNYEEyWcby3ktOHbhELTXBUFutpnHXUeDhFJnynTn5itHsrzh10sqawyq0zycdXlQRmWqD0903UIdEQ0R82KoqJINi5NeFLQpKuC/KySbUGQkayuCVBPVjoROaz+pvvhlEZaO7wDQJqcHrH7Wmhk6sOucUee2OBdysIrVsiBt5j9L8oJH4n1rtJEGq3st8nvxTMQysCqTdYTgJBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bduSMJ6fe4fcvOQtHBd/tJ0tHMI45E/jI4ewvorN1nk=;
 b=mHlXcdu31xFaZ01x5G1loSJiEFma8v1nu4fyyO2QsbuXOZuWAIwmydrbMtYPvMzXO8RDUmwXwV4dy9s9uBWF1bL393r3fp1lx30KQTbyBLDwEeXdshU0moGTjkhke1418UH3NtMenGKWMvRFCv8jEdCAMLTfKyude2ooEhDE2aEwtxRG0bMHNpnRtSp/tk3vN1iDW2sqPsnQb7wEgMz7lW5lJxRUDmNs4+w3Yu9FYSb7PUeIaUfvA5FjPGF25YEw/pk3l/oONPyGb5PE3lPGqKZdajJP4XqZ8YJmVt6qWIwDYyue8DKiOldJy7hOYuSkqo0ci8U4XYGMUduAASE1eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bduSMJ6fe4fcvOQtHBd/tJ0tHMI45E/jI4ewvorN1nk=;
 b=4pXLDFsskbMKU4uQeCpIAWu6ek96coMB22zX46B3Kcwe0eAZVjBaUNoa9OyQdm1+sLrAkql2umX7O1Qw+uifq6Bp2m9uONj80KJ6jsCLvNdxJtPGspNBYPifQV5GBg2MGplUorbM/9UxRV6po3FzN1EpSlI5aVEEiJACTzCEP8s=
Received: from SJ0PR05CA0114.namprd05.prod.outlook.com (2603:10b6:a03:334::29)
 by DM4PR12MB7551.namprd12.prod.outlook.com (2603:10b6:8:10d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 21:52:16 +0000
Received: from MW2PEPF00014675.namprd04.prod.outlook.com
 (2603:10b6:a03:334:cafe::70) by SJ0PR05CA0114.outlook.office365.com
 (2603:10b6:a03:334::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 21:52:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW2PEPF00014675.mail.protection.outlook.com (10.167.249.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:52:16 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:52:13 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 13:52:13 -0800
Received: from xcbalexaust42x.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 15:52:12 -0600
From: Alex Austin <alex.austin@amd.com>
Date: Thu, 17 Dec 2026 21:52:03 +0000
Subject: [PATCH net-next 2/8] sfc: stop passing a queue ID in
 MC_CMD_PTP_OP_ENABLE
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
Message-ID: <20261217-sfc_extts_upstream-v1-2-ea14ecbedc61@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW2PEPF00014675:EE_|DM4PR12MB7551:EE_
X-MS-Office365-Filtering-Correlation-Id: c80935bb-c15c-4a36-b3cb-08df5c880430
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|376014|56012099006|11063799006|22082099003|18002099003|261009223027099003|261022075727099003|261021135927099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	g6ExEr3/r+zxVyu3QnuQVTyIfJGBzkDKjiaURtiL4/UJUdfcSQ3xxx4bxChx6cPFIGIYcniS+zt7Efye2omQVW3Ha77etipHeP5qcJDHGd8zLtYc7Sz1WrnpE02bdXhhseYS5i1FcmVKR1RR1qN7Z4uC49W1w6CNQij58bpOqOXQHicZBoIHXoQlzY2rKbDpqDL+NKP6RqDIQm2Fo7N4AYEiNielGVs0lJrtb6kpROE7VQdqTlizCBxRM9jev+CDT3SHy+tEyHvffWIqYuJrbtUvrH7R8JrYePtQlf3FD+qTadxvS69yLcQoUOEjyNHedihmaBIKTUuxTiv/niUHmqSLUk+FEFkrg9LqE/9QNT/ihPH8wBlH+PczBiEK8ydZOr7uhcD0YoMLKRpBrq+5PRiSGB8/c0Xu8TFrpRGJO/JgPuVBRNmv+m71h8TlDG5bbvtCopPYRVnhtSzkkvDIzmKQncs80Cp8oNnX8Rj0yxo5QJYmbpGt8gUrx6fequFmueu2m7r4IXTdgAw79Yqndp3V1QVYgaDBfjO7rrNUptl5RcdErDFRNfC1ldBDhBlp2kIAq25T5sdOVPKrIVwVg0TqVwZLbhRTYWojNhQvDLbsd7ZGTQ9FW0NIlgmnNDtK4ElDqq+8drbZweFZ1sTJYuPAJAKXMCS9JQXGvi5Iumx5nxaUHL6vjyvPAE8WmaiB
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261009223027099003)(261022075727099003)(261021135927099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QhtpoSpq4tt0jm+FAg1uJ7PDq47YXPYJLnqOrVkBdaqcqDbqgahhtjyNNMZz3sxSO23unuKqUy7LRSmg/o4NoS397bKHGqDGWruBpDmETRpwIhbwPBWacTpjKifEmtwgAciiEkqr849mLMPnAIzH40Qg/lweob/3OFNHNm3gL0lpU+ezrvLSxTJFTDczaTedcDRpiWxwlHLXRfT36IA0ER3xpSLhPiktRMKlQXnHFrMwb0dZH3Cy5F3Fi17rhyC3IIELtfIKpnPHxuUyXGxts0crVDypiZzPA+fl93RHmxeJs7qBR0qB3L+jHOLyUdYSxPLN1IKB69e1pnuVYQ2mdYG7yAofqb+1HDo3jKidb5+V13pzOTiMq35E1H7UtjAlw2k5xd4U8XSg5/QCqfU6Dd56LFRuVrBU8g5F/QoDYWeqS6kX4CmiblJOi4vGXVvM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:52:16.4708
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c80935bb-c15c-4a36-b3cb-08df5c880430
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014675.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7551

The QUEUE field was used by 5000/6000 series (siena) firmware, but it
is ignored by 7000 series, 8000 series and X2 firmware. PTP_PPS,
PTP_FAULT and HW_PPS events are sent to function relative queue 0 of the
primary function. Stop passing redundant queue ID to ENABLE. No
functional change.

Signed-off-by: Alex Austin <alex.austin@amd.com>
Reviewed-by: Andy Moreton <andy.moreton@amd.com>
---
 drivers/net/ethernet/sfc/ptp.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
index f31e67cfef27..9325d5ff4164 100644
--- a/drivers/net/ethernet/sfc/ptp.c
+++ b/drivers/net/ethernet/sfc/ptp.c
@@ -777,9 +777,6 @@ static int efx_ptp_enable(struct efx_nic *efx)
 
 	MCDI_SET_DWORD(inbuf, PTP_IN_OP, MC_CMD_PTP_OP_ENABLE);
 	MCDI_SET_DWORD(inbuf, PTP_IN_PERIPH_ID, 0);
-	MCDI_SET_DWORD(inbuf, PTP_IN_ENABLE_QUEUE,
-		       efx->ptp_data->channel ?
-		       efx->ptp_data->channel->channel : 0);
 	MCDI_SET_DWORD(inbuf, PTP_IN_ENABLE_MODE, efx->ptp_data->mode);
 
 	rc = efx_mcdi_rpc_quiet(efx, MC_CMD_PTP, inbuf, sizeof(inbuf),

-- 
2.34.1

