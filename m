Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544349;
	b=iVNr03nrH/nh2YhyT8WdMEnOL6C+LlBCuoqwIAcP/AN5+W193FutRNFMdJqdCEtpGi4x
	 dPNaJbQZ66rjQkyokj3R5JmpqQjPVjmqSztaF5CSilzi9fNMkjshdRjunpZHPTZ3utlMI
	 b/WLIemHQXMLFGwTZfSAmiIHVS6Up6qi4kH2RuJ7Jkk31SQ7nAQLAnt9jWC6FBnYy6koC
	 hWNfuE4AZxexRbUYrct53L7SVpmkJb9I7P9MxZaNQhKgSkQ7wUH7iEWLnUU3AheOVNg4N
	 0Ap3M4ydCk1BihBspxIJqIuQjOnkhUoZXicDZEZjRE+vyGFdL1Lkdx6pY9AEzySf3sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544349;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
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
	bh=+HfFNgORbj+MBdk9gjXjmJPDzXKkiiaByLNoHMu1MfY=;
	b=CocUgREG9KzLxnXHTeRDxIgxLBt2Nuf6ig8VYoRar++/RRtMW5vTsWiHO+5Md5CCLLTc
	 UHkrnsBbFzvP1mvQTfbvt8onM2rOVDe20dMAefY45RdRKgtiVPKfBTNIO27HyvRqX/7ht
	 D/wH6YyNgYp2+Jl8vLOIPF50yhlDZCt2qrHYLuuhhMNd7n/5Icpf6zoi8Vp/6Nf1fiCQj
	 XEDXLwLUlOLPdbokuh6gEZH7wTTyvDugg162O5tz6RCp2bIhsvh/R1TiQ/UuAAx4LKYL7
	 PIcs917l/yUO0mqyWiY60fAzqzEiSgnUtnRgH6BdZ+lMKxlWfiFXLZiy3WU8U5F2ZPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XSuTbJSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.2
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010002.outbound.protection.outlook.com [40.93.198.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922A2606A337
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 922A2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XSuTbJSN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wLSVueCTofwMcirbf3I5OOsRI6h1pFr10Lq9phunGUOypclyrxsBy+rbLQ8IybANUC7Sh0V+rIX5FSWBulihUP7LqkjRIujtELcENUo5DQGsHdZMn1wc+NZ0YmwselHScZVv+1/XefWYCVnQws4BWhzgkk0nnsaCvQbUMxlxGdZlMFOEcbCfrNZ73nGNAbxOUoGJ3NLwYZIaKjAidElXhC0QgKP94N4K0j+ycvTaL7ikBqh8ggSnVJlcGxdi/UlMPXoWYLiNVZxTh/KpJtKyXocpH1EEewcVIPpdGAkDhhmURpV1QycbMJ71n1ZoLGQxO68n1zNytjgYERzFMiLtXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+HfFNgORbj+MBdk9gjXjmJPDzXKkiiaByLNoHMu1MfY=;
 b=oTXoAtPJR1FcCEmtFtKHh6JUdqpGEjv/PiyiAp7bB1ma2C3WcaBkcASEkT8tFoIjYmuSWqn2vPXZD3otnFDzEcfy/+bXvspV85WViao7VMqUjTqx7kMJtS3iTQqa9Vbi5NI219l6hcdUr4DcIayEDUh2uJVvQfdy/FXhDL5KZltviPlPehT5009MtptZz90PQa9kQvMmspPfOwn9GM2kdxkWcFdjgsloQBx/SKvgxkh7rmWIePOv913ZiOqqXtqz9bkD5jOObrSBGnArtg+O/yQ/SEqHX03qpXG7Wo+XeF+vPm9d94g1u0HknTXDRX4qhSTPtzmgG7f9UF4da7DkpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+HfFNgORbj+MBdk9gjXjmJPDzXKkiiaByLNoHMu1MfY=;
 b=XSuTbJSNpfqZ+kkFflKSoyWousHx/nGUdajUbZB1pdGdYjGjJxuXTrOleTJz1wJimuLHzqZ0/A3rC1IdVgb0X+cjEMA0DI/uECZhJ6kFf9pBTqAOCk3wnd2lNYZ8QDj+5KHXYlYyC2/gvxaLpxx5mCq3mGcAUhgRwVDP3w+16GE=
Received: from SJ0PR05CA0100.namprd05.prod.outlook.com (2603:10b6:a03:334::15)
 by MN0PR12MB5713.namprd12.prod.outlook.com (2603:10b6:208:370::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 21:52:21 +0000
Received: from MW2PEPF00014675.namprd04.prod.outlook.com
 (2603:10b6:a03:334:cafe::12) by SJ0PR05CA0100.outlook.office365.com
 (2603:10b6:a03:334::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 21:52:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW2PEPF00014675.mail.protection.outlook.com (10.167.249.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:52:20 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:52:16 -0600
Received: from xcbalexaust42x.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 15:52:15 -0600
From: Alex Austin <alex.austin@amd.com>
Date: Thu, 17 Dec 2026 21:52:05 +0000
Subject: [PATCH net-next 4/8] sfc: annotate lockless accesses to
 nic_ts_enabled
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
Message-ID: <20261217-sfc_extts_upstream-v1-4-ea14ecbedc61@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW2PEPF00014675:EE_|MN0PR12MB5713:EE_
X-MS-Office365-Filtering-Correlation-Id: 668df814-094e-4304-9bbf-08df5c88068f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|56012099006|5023799004|18002099003|22082099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261021135927099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qfF7OlMrqOhn8gxJ6rNc00drzjuQxILxcCapkdf4FUjALtL0b1NOixbK597Z+KdEt0v2KEZqYwNkhks/wA0zPlxzM1YAAADiHOIuZJp63QSyKhXpcFamAqVBBb4VV5ECqzP17mLwzAT5yfnI6Vie9i9fV1BotwFZ3ckpCtYDtTuS9YCqeure3MHJXG6IiGmkuMuSrOEJPZfGXgRhjNqNsGh4HAhodVGIy14myODiaamdaGj/hK78sFYSqOIWl0qSfAYb4Xjc3lZ5Y0HEXAqrZu7RdhNDCX40FHomT6gRFRiyVvIkELkGgf7Q69zHhGl/e7dhaOl67uaUELXvQ51b4qbc0vqbqzQ6eMxKamqd2xhQoNAm2JStKjz4hBjveZMN2usdDFxDOq13sTzSbQt27SYdDd0eqJK56d9iYm2R6B7YCATcSzZMkjhDvlrcwadlBXSg34cGbhkfVp/lNjZgxhRqiXG7g4U5cH06rmVkMx2czHPNWcobe+JlnfoGS5NjNLPpLfaaQNH/RWaFBnRb4q7hwOAUVm7LXF3IvsMUwRYii4glWvTESc5Nth5I/KU/H3gxMUaQSF4qo+2Mg9z0xlVyoOdxuIXGoTKF2ko4M7WPQWptTOqk4OXrMMMo31w7ilLtr26TPCinPBxOlPxLIhlRFNdhBYJjHQI/3j7MLkY3qhMMPe6u6phQKVRDfQ3g
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(5023799004)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261021135927099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	00Z9hv2mCIayxDhxx2n1OgD6SY8Y+gazkjgfkdUn6kQ+VgNfv+MtdPNCQZuMkFl4QLZ0W/7vcSPRO3JD6PkhDvUUZoLxvaVoIU7e81s86ljoLFKu7NrDWFIcCQVpNww+sObsIoP6BTHV0Znl71siPBOKAIUcULA6y/7xfnda1yZ6IMDSulAIR4Y2oiUlQPWYCbW1PkkSEvM46T8MCSuDHcQSwttWPEOH4/cWWgUsB7UU7o1tRMAWdREO+/hDCfHYlWDpWmqtLRF1ZyzNCK5J2kdDSF0V5M2yHc65ryC2OM3l2VQrgu9zI6PGXzFshwupYBUx4320PqPSQmRJgE20BBaNVasJzGYHXclCG/LJQdfSVUMQrEb1O099WEZzFeJ7hca911gMMQjtIGZop0sBCbRBmyz0KMUzl4HosIhS9ousaW71/e5dfHUUoNANBGDi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:52:20.3947
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 668df814-094e-4304-9bbf-08df5c88068f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014675.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5713

nic_ts_enabled is written from the PTP ioctl path and read from the sfc
PTP event processing path. Nothing serialises the two, so the plain
accesses to the flag are a data race. The race is benign in itself: the
worst outcome is a single PPS work item being queued or skipped as the
flag is toggled. Annotate the accesses.

Signed-off-by: Alex Austin <alex.austin@amd.com>
Reviewed-by: Andy Moreton <andy.moreton@amd.com>
---
 drivers/net/ethernet/sfc/ptp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
index 3e4d112ce284..14b8a6b34379 100644
--- a/drivers/net/ethernet/sfc/ptp.c
+++ b/drivers/net/ethernet/sfc/ptp.c
@@ -1975,7 +1975,7 @@ static void ptp_event_fault(struct efx_nic *efx, struct efx_ptp_data *ptp)
 
 static void ptp_event_pps(struct efx_nic *efx, struct efx_ptp_data *ptp)
 {
-	if (ptp->nic_ts_enabled)
+	if (READ_ONCE(ptp->nic_ts_enabled))
 		queue_work(ptp->pps_workwq, &ptp->pps_work);
 }
 
@@ -2245,7 +2245,7 @@ static int efx_phc_enable(struct ptp_clock_info *ptp,
 	if (request->type != PTP_CLK_REQ_PPS)
 		return -EOPNOTSUPP;
 
-	ptp_data->nic_ts_enabled = !!enable;
+	WRITE_ONCE(ptp_data->nic_ts_enabled, !!enable);
 	return 0;
 }
 

-- 
2.34.1

