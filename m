Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544354;
	b=NGlHFEKaf6NDF2kT2kmm/QpfRRZaBlU4XCZNN8wkf8cEHIKIC9L2WeV1DwjRkUAooOn9
	 hvYkVoCB7tYwILXB866blDNXEZLRFWxA4jj+bBr/Z1moEUkpoCuUHEY7L3ruOR73rTupr
	 jWckFDSHUYeC6W0VNdxoVW+gSSjeB18kQLaOOczjTdV8IKn65/XuxZDJV/ZhFhx645/h+
	 etFrZTfNn2jKdLrpyKANKqO+VeVDwD8FDfzu2+rGpRPQl4Y9xom2+/IJUjo5PC2s7QjfU
	 UuPNk6fFVF6jd7MqKH9dcioY54xX8hoicJBP+ROTfNKN4/wwpySXKo+FyHZ+EzelMxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544354;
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
	bh=dyWjfMTZgdCMl/8J/zkLtbLTwX+eCGsa+yyIIKEJ5s8=;
	b=yihg/ro4zFHdlxhSyLBQJ7C5NjagyfZLRKqP5DQOh52Qtx0kUUDbRTJohpkvEVtYOiXu
	 dUejfvAC79mRt/tB7GsbeHlVqTnUfFyuJCit6e67JECKcBqRqCVT7u8pmEQ8vV81w/wyl
	 wcw4Hdx/s3Vs5TgLP/D3oRb/1urEZ2P9iXlwIxVP2yGJvRD8iWPMH1Ox2A+htEmZ/4M5S
	 y2QQwp84Xoj3lkK3rQrIHxggKFer02FglIEtQToExSI8phzk4HGL7T5Vd4FM+Uky83RRO
	 Mrr+9kzJVXQI78pAd6qIewil82P1kF3DRwx6vkjKvIKuO/hG7osOkCFGbqBUcJkRbUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AHug7hen;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.47
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012047.outbound.protection.outlook.com [40.107.209.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CEA606A68A
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CEA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AHug7hen
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yz6qItvvOSZP9j5pl//e+dOTngHLeMyEBtT+wyPuFEHkWMsTA4sVyTqxeD/lASvIeeEo8pdCrNX6soK/6XTawivHC1Hi7TPmDWrRNlXRRMGbTLhF7tDuSePORCQcFHVJ4w6sd+YWvZlPHann/71yeCKj4cy4Jssnz+AvrbP7z3uPZSPQxml7Yl+CpD1T48x94q7tKkhHBOBcMxrDaMOOuTPBgVa7E/dutKoJkOScV+q5ulcYx1jn1d1YSM12OtnWq58efOYsz2LfOqSN5N3cZsUBIjPDJHf6eCW/uIFM3etkMF7Fs2YkDaosM9d5PnRbLXmi6oBOx3wLbNVnzmh10w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dyWjfMTZgdCMl/8J/zkLtbLTwX+eCGsa+yyIIKEJ5s8=;
 b=qQpMymElZ6pKtm/08L5nXmFztiNFCYB/laByhbHdNcLIbPy5CUPSdMUPC6tJ0+oBV+AUd0zLw3rn8FH/JJ/cnkURMdYOwibQYXhT6igRjhINf9Pd8n9eLaWrlPbfhQ6++Izpty4FZybOONJugcgjmp8I5qAP8i1hYtoFpFgSqWSdLDmh9WUdixsKrFfCFgl2LKLtojoFr4No/td8o8Lu8FlL5nIrLS6B3pNd2xkkeZ625ZyrTp8+MbQyExU9IAENUVTffoV2y7jkhHQQVrgImfr3CTc/YzU9g1CTQiJljmRHSuAHSDnTQo6+HaGkoJCthWYBe4BWaNbG2DIGCLu0ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dyWjfMTZgdCMl/8J/zkLtbLTwX+eCGsa+yyIIKEJ5s8=;
 b=AHug7henP/R8zJcIc/bGqEZsK4hQ5r1E97LRzRwJEHx2wfY4nw//N8NfSZlNZ2oNJGhf0I5V8WB3EZeDzp+L3RXgi3gitRFRPKspPIKmzotQD+7/khPbnLEk2+DjgqcjC7Bepssgn0wQY5+3RIevmKwZRTq369Fe1NH4ftfh/RI=
Received: from SJ0PR05CA0104.namprd05.prod.outlook.com (2603:10b6:a03:334::19)
 by LY0PR12MB335920.namprd12.prod.outlook.com (2603:10b6:404:22e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 21:52:23 +0000
Received: from MW2PEPF00014675.namprd04.prod.outlook.com
 (2603:10b6:a03:334:cafe::47) by SJ0PR05CA0104.outlook.office365.com
 (2603:10b6:a03:334::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 21:52:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW2PEPF00014675.mail.protection.outlook.com (10.167.249.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:52:21 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:52:17 -0600
Received: from xcbalexaust42x.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 15:52:16 -0600
From: Alex Austin <alex.austin@amd.com>
Date: Thu, 17 Dec 2026 21:52:06 +0000
Subject: [PATCH net-next 5/8] sfc: remove handling for PTP_FAULT events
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
Message-ID: <20261217-sfc_extts_upstream-v1-5-ea14ecbedc61@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW2PEPF00014675:EE_|LY0PR12MB335920:EE_
X-MS-Office365-Filtering-Correlation-Id: 40a1a73f-fb04-4683-0ad2-08df5c880754
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|56012099006|11063799006|6133799003|18002099003|22082099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261021135927099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7Jdtup93BPVwPLgG679P7WqIpTWY6KBFHDpZLIc2FlB6jSp6RFMgwghfE/doUVJflGibP6OpbmWXYn6WQmwigHzWUOqNWQqKvRnG9sI4QeS971ZChoMQ3dfpzPuV4i2usRX0TibFR8d0JmXrYPfKI99MD9Jtb+AJw2Dn4PgcgDokXC2GiK3HiOFj4IZuuZX39kelnRBEWKcDeRWGwpSKLKNNbjrKkpl9iNSReC6MU2j3OtxHdxTDEoiCaYGz45Z177Gj5cBs7zsNMmyK9+ss3+o9GmSdQmjs/r7kAGAKmW9u0QwnAJbww39dfKX+DEFH0hyBorRQeuxKNotlWZRGyWDf0NnCyDx4sMzvImF0rjsXCMr6PRzbu8KNZum2zVyJtvNeJeAYCclxDnTjlQtxxzQAmNtF7VnP+uSpm55qRXQGnqXDPBmWCZLivH/SU35W3rdMqUWNvZYoIX1pk8PfjOg+z2IFmJu9ej6YA65zUoXN7DT+vrE6nFkaUV6PDafsXCGdi8AYN3Dk1gqnFY8F3GVFfGqz5dXWM69kFNiNL1wLyFwH7w1wBZFvSPmMaH4Nj36ktCr0mE4L3Hnz14DagZIVyb2jvuFC947Q+khTtj8D7+FQiRgduIAA+qvYKwob+TrwKTFPMxHf2hyEbMDdaaKQWo9RXdYbdcqWhmDi7XjkcL/XiMe2QEd6Q7v+/8+v
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261021135927099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kUO4Wjmm5cp4iY/Y+YIgRHkpfiSNVIHf4Ha8ddxQ9fqLE2DfPWBWv3TR/puIfhHDSgtUtXti+hc1XxNQHRKQXb3aQx9uz5DhqzUg8hwD+mM6g4YxuP9ls9txxoJuxJCLPhc/Ou2/Bty5B+o+Ty83/UidFgIU7QK1/AIa+r6t3YmdIDiw4f1fSzlBnCGNpLLMBqTRdrYuv2xRpBwA8uP6yrp/BDYo52KKDTMyFP1By5CEiHH5BNftkZHowgtZAgFceYoFB/lzZs3cLmtlyt1nh5VYgEPKrUEgvWEiWtPheIvBHnSwJcxGy2ffLOcpTdOKNBUEBQA8fu9TKfJmWjo9dYElmMjm/oWwLZdD2oZNukkHhXsgHKvLAVjMEfNQEHwyK35i4HRSF32rQYuYh0S1pn3kTSLnZEMtsCgAUDoaEzEHzNufUAjZBcGXGaqGjNtV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:52:21.6809
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40a1a73f-fb04-4683-0ad2-08df5c880754
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014675.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB335920

EF10 firmware does not send MCDI_EVENT_CODE_PTP_FAULT, so the handling
for it is dead code and is safe to remove.

Signed-off-by: Alex Austin <alex.austin@amd.com>
Reviewed-by: Andy Moreton <andy.moreton@amd.com>
---
 drivers/net/ethernet/sfc/mcdi.c |  1 -
 drivers/net/ethernet/sfc/ptp.c  | 36 ------------------------------------
 2 files changed, 37 deletions(-)

diff --git a/drivers/net/ethernet/sfc/mcdi.c b/drivers/net/ethernet/sfc/mcdi.c
index b806d3d90c42..a8ddacd6b8d4 100644
--- a/drivers/net/ethernet/sfc/mcdi.c
+++ b/drivers/net/ethernet/sfc/mcdi.c
@@ -1336,7 +1336,6 @@ void efx_mcdi_process_event(struct efx_channel *channel,
 	case MCDI_EVENT_CODE_MAC_STATS_DMA:
 		/* MAC stats are gather lazily.  We can ignore this. */
 		break;
-	case MCDI_EVENT_CODE_PTP_FAULT:
 	case MCDI_EVENT_CODE_PTP_PPS:
 		efx_ptp_event(efx, event);
 		break;
diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
index 14b8a6b34379..361dc6d923ae 100644
--- a/drivers/net/ethernet/sfc/ptp.c
+++ b/drivers/net/ethernet/sfc/ptp.c
@@ -231,8 +231,6 @@ struct efx_ptp_rxfilter {
  * @workwq: Work queue for processing pending PTP operations
  * @work: Work task
  * @cleanup_work: Work task for periodic cleanup
- * @reset_required: A serious error has occurred and the PTP task needs to be
- *                  reset (disable, enable).
  * @rxfilters_mcast: Receive filters for multicast PTP packets
  * @rxfilters_ucast: Receive filters for unicast PTP packets
  * @config: Current timestamp configuration
@@ -299,7 +297,6 @@ struct efx_ptp_data {
 	struct workqueue_struct *workwq;
 	struct work_struct work;
 	struct delayed_work cleanup_work;
-	bool reset_required;
 	struct list_head rxfilters_mcast;
 	struct list_head rxfilters_ucast;
 	struct kernel_hwtstamp_config config;
@@ -1451,8 +1448,6 @@ static int efx_ptp_start(struct efx_nic *efx)
 	struct efx_ptp_data *ptp = efx->ptp_data;
 	int rc;
 
-	ptp->reset_required = false;
-
 	rc = efx_ptp_insert_multicast_filters(efx);
 	if (rc)
 		return rc;
@@ -1521,12 +1516,6 @@ static void efx_ptp_worker(struct work_struct *work)
 	struct sk_buff *skb;
 	struct sk_buff_head tempq;
 
-	if (ptp_data->reset_required) {
-		efx_ptp_stop(efx);
-		efx_ptp_start(efx);
-		return;
-	}
-
 	__skb_queue_head_init(&tempq);
 	efx_ptp_process_events(efx, &tempq);
 
@@ -1951,28 +1940,6 @@ int efx_ptp_get_ts_config(struct efx_nic *efx,
 	return 0;
 }
 
-static void ptp_event_failure(struct efx_nic *efx, int expected_frag_len)
-{
-	struct efx_ptp_data *ptp = efx->ptp_data;
-
-	netif_err(efx, hw, efx->net_dev,
-		"PTP unexpected event length: got %d expected %d\n",
-		ptp->evt_frag_idx, expected_frag_len);
-	ptp->reset_required = true;
-	queue_work(ptp->workwq, &ptp->work);
-}
-
-static void ptp_event_fault(struct efx_nic *efx, struct efx_ptp_data *ptp)
-{
-	int code = EFX_QWORD_FIELD(ptp->evt_frags[0], MCDI_EVENT_DATA);
-	if (ptp->evt_frag_idx != 1) {
-		ptp_event_failure(efx, 1);
-		return;
-	}
-
-	netif_err(efx, hw, efx->net_dev, "PTP error %d\n", code);
-}
-
 static void ptp_event_pps(struct efx_nic *efx, struct efx_ptp_data *ptp)
 {
 	if (READ_ONCE(ptp->nic_ts_enabled))
@@ -2008,9 +1975,6 @@ void efx_ptp_event(struct efx_nic *efx, efx_qword_t *ev)
 	if (!MCDI_EVENT_FIELD(*ev, CONT)) {
 		/* Process resulting event */
 		switch (code) {
-		case MCDI_EVENT_CODE_PTP_FAULT:
-			ptp_event_fault(efx, ptp);
-			break;
 		case MCDI_EVENT_CODE_PTP_PPS:
 			ptp_event_pps(efx, ptp);
 			break;

-- 
2.34.1

