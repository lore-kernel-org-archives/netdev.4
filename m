Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544339;
	b=xNgPrHNC5LK8r+btzH1wsGbkGrWfrbfc1bCsWieR8vBbEXkQOV3JhfzqadksE+4R325H
	 b8yuaENCs+WveKVfjsFO9SmItCEJ4njrSkzgGOEQJjatmfYeyB/SAa5Lh4XEXUsz68oZN
	 +u545aa+49FSomV8FXdx0e7XXxBv13yX18/5Yf/0gj4oIsh0EuCn8oCJoGUDbCretadwu
	 8EQpXsrloXY3+RB9jdQIe7+wb8NAKMbEXvb0D7MSTg+hfnMrVkhHANsFgNxtdTlh3L22M
	 ngg72TtYPVtuLdeeq3ODmuuTTrA2DXvwt3jtAzZKbTst4I9Vm7SOw3AX2k1sdl74nFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544339;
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
	bh=cQTadjE2YoKOwJxg3nFVEnrIMz8UVHehKXD4iUBNzv0=;
	b=Y96yt+Z67YPII+XkeYgrMX7by7A1PuIqu38X3cz1K9F1K0N7x0ZsS1KLcH6VxSAF/E6K
	 VcWPgDZvtAJXeLEWroD1i3wQpYDnr2YfNuLlw7eXEU89qbPh9fTwnRVCAAZn83HGSuIiS
	 oOpdCjJchCTBcdnQ6y1p3yUV+8aPEtGawnoMTMS5lzkgbHfTZXucm5LIldf2ur0s50xTb
	 IbZgW+OxjsqnS0Ry4JVYOnmiGO9NR2eRJx2yaAxKFwurGsfO1zOOEZabigQcPnqhtCl18
	 g9H1HOy3DxWV+Cul3XKM3N86Dpu6pT1vE8oB+XRF8Lr3Jz1iFEM26/Fpo0FfgFcGa6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EBy65r3i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.40
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012040.outbound.protection.outlook.com [40.107.209.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40907606A336
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40907606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EBy65r3i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RTcw+z2O/1n+y3/fH7mXYv6bkH4SXNPf5YEUuy2EHuINU73YrdxBngZKFr9++Oc9+5lmYogJ2QsMmu1q8ZnmYAZQJ++HBSZbTo2kY0VSRG+fvIiWZD0pPsXuiMmONGz8sQ0iKCC1lVC/mHYlM9to/H6eF2ybv6ARj6lk5YIcMckmk4YQoG3+2VTaQniqi5yyHNFH78hCYM+Bwhc6ufy6Uz86QbGqmYmWYmRbowNjR2gmmNkwsATfnfYW4npSM7H4qEWPjYu/mVUUIX90WtVpAybGruWIcCkZBVozOCtZ4GGZVinkFadkaa5In2Lkwf+T5K9+vmEZ/q4H/odCyzeHTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cQTadjE2YoKOwJxg3nFVEnrIMz8UVHehKXD4iUBNzv0=;
 b=HDuL0LZvH6x5rLeGrQ97fNMGbNwCAJDRVkcXH9URhWBvWlsGA75pOYa/jCpgPxCzEzAp0CUbgmyhOdsf2ntovQiC4BJqBTOKk9Fmhu1T0UpLjJbfQcbjemPIeOCUEIdXnADdzq78s+gSagBKuaV8R3VoAoVS6AVV4JTzYLZt+oEsmo9lVSAt26fO4+oTcrloXGv2EdcUylDl0WBYzIXrANxM02TkJY8yvCOZsTuc6PFcGrsPbHQdrpNt38t3Z74BiZRcrMA1Q9QJz1hg2QEzhEzW7znom52F99iUPwx6K3GOhd9xNZwO8w7tYG5dY+dXCTqJdH5W4rLnips96rE7wQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cQTadjE2YoKOwJxg3nFVEnrIMz8UVHehKXD4iUBNzv0=;
 b=EBy65r3iHyvvTpjRHmVExO8kka+dMFN7nYXBmQ24NbY6kEXZHEoBy+ElfY9tEe0RBalruz02Z/yy6NisQcNfoFVAliRxuEyM+e1st4e7Y5wj9nucLIOqu2j9BfWI+ufAMoxK59miAeJmgrmzt7ozHxajwrZERizXRL1CUTZ3tRM=
Received: from PH7P220CA0014.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:326::28)
 by SA0PR12MB4432.namprd12.prod.outlook.com (2603:10b6:806:98::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 21:52:15 +0000
Received: from MW2PEPF00014678.namprd04.prod.outlook.com
 (2603:10b6:510:326:cafe::7d) by PH7P220CA0014.outlook.office365.com
 (2603:10b6:510:326::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 21:52:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW2PEPF00014678.mail.protection.outlook.com (10.167.249.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:52:14 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:52:12 -0600
Received: from xcbalexaust42x.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 15:52:11 -0600
From: Alex Austin <alex.austin@amd.com>
Date: Thu, 17 Dec 2026 21:52:02 +0000
Subject: [PATCH net-next 1/8] sfc: collect PHC registration and teardown in
 their own functions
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
Message-ID: <20261217-sfc_extts_upstream-v1-1-ea14ecbedc61@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW2PEPF00014678:EE_|SA0PR12MB4432:EE_
X-MS-Office365-Filtering-Correlation-Id: db950ed0-51eb-4844-e090-08df5c880345
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|82310400026|36860700016|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261009220027099003|261009221227099003|261009223327099003|261009223027099003|261009221727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	pyXX8mhsCC/s82rlsJebP+U3G0NwBME4gFrJQAv9OwYNahE1vikyFYoiY5euSzNw1QW4NNX+5Cs+o3DD7A7lcOVHUC5g8mW4G+fA4JGwJdIbJaLQZd6Eaeqfma7A+Coj9eRDmJoFKfMivRXx/w9rBByDMOIoKplcJbYsa6YMlidVipOIuq/1afu2GOoDc8etMUlJEMw/U5AIi6M/0JVGInJ+T5ColpB3I+Di4oJmXv9jq8wrktPoJVncu+L/TInv9ehg2ODjqCgtOkI9TW2wMlG2t2Lcco0PtowVRZw/1JNUdVCVbGaJRYIACwRLJ+YSAoCQ7x2VvFrcj+/1zG+dYSBHCDQ/cwlXfq6oc8XX//wERlRXjpR6nLKC86KhOPXs9bYFNBCIdG+oN1OAZRFJhx45+ARidyI1vSAhyTXGE2h5EtZNpgVsZrD4jadpjeZ6ExS2c3tFqnoX1oBfHTWQkeaFtRqhvwIhW6eZaYQ6pSnYdzmjslWbV0XedtN9ClZWRveRF5O8sxFi+VOQWexVHmpDu6f/u/oCAR7m4Zy4xxvXIVGkd8s1/0frzmAZZCeI18In4xbbPS4uN9jZQ/I9AlHyCVMlbqjbCeBUdJHJ7c62miXKXDSlJwVauBkABVXePjnwZNWadmmmE04QLu32/svaLKXoxtVUabJAGaVG9cew35R3culPO84cZVbR/CRyBQC1xk5jpARMKhxf3J3t/Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(82310400026)(36860700016)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009223027099003)(261009221727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TDRRD92dC/d8zxElOsI4w+zTHA9Uaza1BPxSLZ19C+BlqxTAgN2QRs5+YJ6761dMsU8v9ODEOcmgN78V7R0Q4aHCAnyKLpb2PtJwq4QZnI6l8+NedYniWBahL7brxvrffWcqUdvd+EfWuismFZqPQg/mc+HzP5YG3Tmqw7W8a5ceABA5zBXA3HpVgykXqXxCfRq1dn1vtZlLCfOhYI2M85erzFgSSVYvocSzfjaJuUWa0cRf0TSZfuvQaa3jcP5ydZwo5LlHjeKtx0/ZMD6Jr+mloL+lzdV77b/s3Qrwo+tBSgWbJIIwY8yzzsvBhmgc+76AFaUlxlcbR5Ep+u1JXMc3Mb3JMHWqwtBUCl/fQmEE2I549/3LF2vwg5yTv7bTup05uhfm5bctxImGWqWwk4wXfdeU8R/dYbv3U1jcMVfA/3V6JNHiC8/WN+ed3z3z
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:52:14.9346
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: db950ed0-51eb-4844-e090-08df5c880345
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014678.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4432

Move the PHC registration and teardown into helpers, so that both ends
of the clock's lifetime are described in one place. Unwind the PPS
workqueue if no PTP clock, for instance if CONFIG_PTP_1588_CLOCK=n.

Signed-off-by: Alex Austin <alex.austin@amd.com>
Reviewed-by: Andy Moreton <andy.moreton@amd.com>
---
 drivers/net/ethernet/sfc/ptp.c | 70 +++++++++++++++++++++++++++---------------
 1 file changed, 46 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
index ad6a4e7d990f..f31e67cfef27 100644
--- a/drivers/net/ethernet/sfc/ptp.c
+++ b/drivers/net/ethernet/sfc/ptp.c
@@ -1573,6 +1573,48 @@ static const struct ptp_clock_info efx_phc_clock_info = {
 	.enable		= efx_phc_enable,
 };
 
+/* Register a PHC, if this is the function that owns the clock */
+static int efx_phc_init(struct efx_nic *efx)
+{
+	struct efx_ptp_data *ptp = efx->ptp_data;
+	struct ptp_clock *phc_clock;
+
+	if (!(efx->mcdi->fn_flags &
+	      BIT(MC_CMD_DRV_ATTACH_EXT_OUT_FLAG_PRIMARY)))
+		return 0;
+
+	INIT_WORK(&ptp->pps_work, efx_ptp_pps_worker);
+	ptp->pps_workwq = create_singlethread_workqueue("sfc_pps");
+	if (!ptp->pps_workwq)
+		return -ENOMEM;
+
+	ptp->phc_clock_info = efx_phc_clock_info;
+	phc_clock = ptp_clock_register(&ptp->phc_clock_info,
+				       &efx->pci_dev->dev);
+	if (IS_ERR_OR_NULL(phc_clock)) {
+		destroy_workqueue(ptp->pps_workwq);
+		ptp->pps_workwq = NULL;
+		return PTR_ERR_OR_ZERO(phc_clock);
+	}
+
+	ptp->phc_clock = phc_clock;
+	return 0;
+}
+
+static void efx_phc_fini(struct efx_nic *efx)
+{
+	struct efx_ptp_data *ptp = efx->ptp_data;
+
+	/* Only the primary function registers a clock */
+	if (!ptp->phc_clock)
+		return;
+
+	cancel_work_sync(&ptp->pps_work);
+	destroy_workqueue(ptp->pps_workwq);
+	ptp_clock_unregister(ptp->phc_clock);
+	ptp->phc_clock = NULL;
+}
+
 /* Initialise PTP state. */
 int efx_ptp_probe(struct efx_nic *efx, struct efx_channel *channel)
 {
@@ -1631,28 +1673,13 @@ int efx_ptp_probe(struct efx_nic *efx, struct efx_channel *channel)
 	if (rc < 0)
 		goto fail3;
 
-	if (efx->mcdi->fn_flags &
-	    (1 << MC_CMD_DRV_ATTACH_EXT_OUT_FLAG_PRIMARY)) {
-		INIT_WORK(&ptp->pps_work, efx_ptp_pps_worker);
-		ptp->pps_workwq = create_singlethread_workqueue("sfc_pps");
-		if (!ptp->pps_workwq) {
-			rc = -ENOMEM;
-			goto fail3;
-		}
+	rc = efx_phc_init(efx);
+	if (rc)
+		goto fail3;
 
-		ptp->phc_clock_info = efx_phc_clock_info;
-		ptp->phc_clock = ptp_clock_register(&ptp->phc_clock_info,
-						    &efx->pci_dev->dev);
-		if (IS_ERR(ptp->phc_clock)) {
-			rc = PTR_ERR(ptp->phc_clock);
-			goto fail4;
-		}
-	}
 	ptp->nic_ts_enabled = false;
 
 	return 0;
-fail4:
-	destroy_workqueue(efx->ptp_data->pps_workwq);
 
 fail3:
 	destroy_workqueue(efx->ptp_data->workwq);
@@ -1702,16 +1729,11 @@ void efx_ptp_remove(struct efx_nic *efx)
 
 	cancel_work_sync(&efx->ptp_data->work);
 	cancel_delayed_work_sync(&efx->ptp_data->cleanup_work);
-	if (efx->ptp_data->pps_workwq) {
-		cancel_work_sync(&efx->ptp_data->pps_work);
-		destroy_workqueue(efx->ptp_data->pps_workwq);
-	}
 
 	skb_queue_purge(&efx->ptp_data->rxq);
 	skb_queue_purge(&efx->ptp_data->txq);
 
-	if (efx->ptp_data->phc_clock)
-		ptp_clock_unregister(efx->ptp_data->phc_clock);
+	efx_phc_fini(efx);
 
 	destroy_workqueue(efx->ptp_data->workwq);
 

-- 
2.34.1

