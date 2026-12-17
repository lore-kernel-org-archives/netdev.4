Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544353;
	b=UWBMuCnJn4GCl33S853Nb9JNeGycFgqZ4a4bvh/F9MPMRBwDlzigY2T0wWwi1EjF0Owf
	 Ht9fS1L7ZXZzN2+FahyHmKKlEYMon9LFwZl9RZlwqqGKm1+yVe66xlnzwBOqKlaFu5DhH
	 t0WK86YgRecNY4b+4x+rbPYpwA9iYzW+2T+5YZdV87TPkQscBNHzeV40IRdo9Jqf8vQ7i
	 +WMlmr7rtTEJ3GRnJGluWIKgOWyBBHPPrAr+1yCJlN9b06FFv5oLUP217l2cyQmeiFpbR
	 +U1SB1Jdk9QnyEhxXVC98Yv6nohCvogj01V8EavaBfWlWyAlGL+fiVIC12GI7xDTDHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544353;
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
	bh=o8bckMfV2KoMx8aIsT0ilsgu3gsMivN30+Ffn/tYqoY=;
	b=n/4rLSi15//+CoMkHC/YLe1Z/+4rQVHieDLYbfuBJzkh7CSTJoFSn/2zzQAt9OmrZGLL
	 h+6eDEubmmPAiuJdMoLnXxaBx5kFpvXRGGzi5yPH7+e59UktAfwFX2u3dvV/UcyS32BHx
	 foPQj8Te7tnpN8HRJckzBrWhM5p1jB1AedGMXFkdMbf78aBYkOmTn8OP6xAcEGw4RV9qq
	 2uCl4+oT06j2ct1oMPpfcrkYJpcyz8Sixw/bsYGAhR1pCXGiSM3afeL7M4Gwaf6Nppctm
	 6/KqRWcG7F98R7z4ggHvMQyTf64Zz7ky+p+cHGW8bSj4L7dCUJI2vS5DBsXDx9frANw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ra0zKLhE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.65
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011065.outbound.protection.outlook.com [40.93.194.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30462606A69C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30462606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ra0zKLhE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KB2zXS9BJGmJ9W4//bzIzIq5qPp3EbA9Sj/AlSkqieeWSRpyvh1xCyCUgliI6wVte90v+6YJjSUlsVXfttTnJiFYAEOE0Xwg7PvXtKtYu7QqIbtA0lOey9xKJOh9SYKOljBGsOtg65O/a52d8GIirTxXmrJGerTt9QVN5XP8CRRVWggbyafZCGSAnZ7Hwjdzrv9BWPz6g6K8M49pAvDBJpwYp78n4PTRGIfa0/xyuFqz7glW294GRjw47QKsloEfjZDw+qeWXWkR4nRslnzzbM2uX/olaQFj+yb+5yEJdX28Kpbo10xlEIVeLmQgSZa3qplOjaozMufRyEFzTz+NbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o8bckMfV2KoMx8aIsT0ilsgu3gsMivN30+Ffn/tYqoY=;
 b=xzdsmkUG+/QIV/nGP5Ssct4ZsYMnmtzE9KllAkDsFSXsFcc3pSZFOiPS9yOqJZufcK3yx6bhtBi0GlQCMDy2gJ0tWmVBdCFmwz0MGAtTxVIZiEnv0WzQJBlcS5swPSKVisr0VdnbtPnGH9QN/WviQvXWsVhNp2XHh4uCAW99vwlK6HT75Tezvmgac5dAVK+oy8Moo8IYDmxYajVBZltZ7UPADT4GOtH+YGwxjos3RiIt0uiCj6KsEw0SkXIRnSSRqnybrb39qbIBe0mLZN55RcunCbdnI9RsoTiLQ6Hu9HN9YhpvzI7wuqz2Vu9oIQDR6v9rmbaMNjrV/DdGBjffvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o8bckMfV2KoMx8aIsT0ilsgu3gsMivN30+Ffn/tYqoY=;
 b=Ra0zKLhEPZQ6aN9E6w0UpNlk41E/VqN8m2LnnJva1IQplMx9zPlQQILu46+Xs5Fo5JULPbqyMN32cf2LTjHZcvvtuNmXrXvWlZpM+4xnxgA23NGAYowVgPkHRQzkAGUpbDdQXfV+Ta22Sk7iaKgKfl2jSKpSvc5PPJ9eNZqiGu0=
Received: from DS1P222CA0009.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:454::15) by
 CH2PR12MB4198.namprd12.prod.outlook.com (2603:10b6:610:7e::23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Thu, 17 Dec 2026 21:52:21 +0000
Received: from DM3PEPF000265BA.namprd04.prod.outlook.com
 (2603:10b6:8:454:cafe::1b) by DS1P222CA0009.outlook.office365.com
 (2603:10b6:8:454::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 21:52:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BA.mail.protection.outlook.com (10.167.23.247) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:52:20 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:52:20 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 13:52:19 -0800
Received: from xcbalexaust42x.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 15:52:18 -0600
From: Alex Austin <alex.austin@amd.com>
Date: Thu, 17 Dec 2026 21:52:08 +0000
Subject: [PATCH net-next 7/8] sfc: support external timestamping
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
Message-ID: <20261217-sfc_extts_upstream-v1-7-ea14ecbedc61@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BA:EE_|CH2PR12MB4198:EE_
X-MS-Office365-Filtering-Correlation-Id: fc4a7533-8e50-4200-2516-08df5c8806a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|56012099006|261009223027099003|6133799003|3023799007|261022105027099003|22082099003|18002099003|261022075727099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9m66BDcA8lgi8j2hx7pRI9BO0dz6kmruNPm+5AkSj40z8qyLU2Kzf0xGLTteZYNOwCzBGlq0+brdQmSjxB1omNjKY47ITACtb4QDB+mPGw83N+59J0FID+jFf+s7cUbYzKnBNIQfgYrPJrlA52eDmg7Z9VzgFp3OR/kcLPY6LpQuHwsjH1VtVrhNdnenPGIu6PwKD9yM64m9wApLMF5wR5fWeGp1cNuzV+4ONrwG1vp5HK6L5R1pK3/7kPCto5xKIRPFGcpv2jueCZjZvCg/7+wMq3G6RwQXHb3ot3VELGHUcanwhY/gEQYRLrHmwWYOxe1sm2+Tv4SvOibVVIySKfIMN7jY8qfulwlHEQgDjA2fBV7uoMe4lLXAB3ZBC7veOmzh+8Ow7h6edNWNQ0OjOX6Nov9Z16/Q2n3nPHvLl5Js4/w9LkbaRrfDlZYNUuR1kKXQzERWb7h9AdibQNlj1AgOujT9rBvll286kYI6FlhG5dnl7JwMu0u8c0cv+j5k3Vvmab5yplMqVnrmzeLub1Ca3KMqSUpLkC+ciNdPOJel32spp6FiFBRwsP7o7cRXHYFOpD7JJebO4D9+PyhdpYSaIkINitNj/LOmysY+ADwkPqbJ1OQB9FCGVDUMWDCx+DxdSkUCjISG2GzG+o9ncPqlucnWwH+vyGfaCyFz0f/+xlAsUnMUoEzWtRWPlTU6fhSEgXZPMExNTc5Cu9rpJQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(261022105027099003)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	escLzWaM8acvQktyVqCr6yJ6oYEDUXsUilnd4w5NKRdtZmNoxxu9R0/uck1qBHCIVEckHNvvY4NRfRxDT5xVQevqW/VlOoszSKDvK3xVhJ52NT32wgZhiOTC/cZV0XtaYRbNDQC8/HIqSfa0itYnAuAhKVHehb0C1Nnhv1rAN6PWcvbSMXl3sDFEbgtoKmrvJBXUECuAW0jsrdbsgb1zn2tFCBBekXCnrLGRu6Ky63DhO3RJwFqoYuQmBWDht0xe5p2zyokHt3PAV/i21j8rPUtvm+N5iM27pW+oxnng57XphOS8TJ1jJCMP7rHBQBxmhwPww13I3ods7/8UabN7B2G9OR90zoYEstUPucGGbZAsSo+VlDMptCM8Hs8gPRg7Vf31jRy/wG3zGzw/Fb6tiDp4qU5MhCDyqKiv3e4+pieZ6NRcP5+SdZq5/td+eegx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:52:20.5725
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc4a7533-8e50-4200-2516-08df5c8806a2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4198

Add support for the external timestamping pin. Support EXTTS enablement
and pass HW_PPS MCDI events to the PTP core.

Signed-off-by: Alex Austin <alex.austin@amd.com>
Reviewed-by: Andy Moreton <andy.moreton@amd.com>
---
 drivers/net/ethernet/sfc/mcdi.c |   1 +
 drivers/net/ethernet/sfc/ptp.c  | 147 +++++++++++++++++++++++++++++++++++-----
 2 files changed, 131 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/sfc/mcdi.c b/drivers/net/ethernet/sfc/mcdi.c
index a8ddacd6b8d4..afb0b225ea62 100644
--- a/drivers/net/ethernet/sfc/mcdi.c
+++ b/drivers/net/ethernet/sfc/mcdi.c
@@ -1337,6 +1337,7 @@ void efx_mcdi_process_event(struct efx_channel *channel,
 		/* MAC stats are gather lazily.  We can ignore this. */
 		break;
 	case MCDI_EVENT_CODE_PTP_PPS:
+	case MCDI_EVENT_CODE_HW_PPS:
 		efx_ptp_event(efx, event);
 		break;
 	case MCDI_EVENT_CODE_PTP_TIME:
diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
index 692a6b14ba9c..9c33df719aff 100644
--- a/drivers/net/ethernet/sfc/ptp.c
+++ b/drivers/net/ethernet/sfc/ptp.c
@@ -272,9 +272,11 @@ struct efx_ptp_rxfilter {
  * @phc_lock: Serializes PHC commands and synchronization, and protects
  *	      @current_adjfreq
  * @phc_clock_info: Registration structure for phc device
+ * @pin_config: Description of the pin exposed through @phc_clock_info
  * @pps_work: pps work task for handling pps events
  * @pps_workwq: pps work queue
  * @nic_ts_enabled: Flag indicating if NIC generated TS events are handled
+ * @hw_pps_requested: Set when EXTTS has been requested through the PHC.
  * @txbuf: Buffer for use when transmitting (PTP) packets to MC (avoids
  *         allocations in main data path).
  * @good_syncs: Number of successful synchronisations.
@@ -330,9 +332,11 @@ struct efx_ptp_data {
 	struct ptp_clock *phc_clock;
 	struct mutex phc_lock;
 	struct ptp_clock_info phc_clock_info;
+	struct ptp_pin_desc pin_config;
 	struct work_struct pps_work;
 	struct workqueue_struct *pps_workwq;
 	bool nic_ts_enabled;
+	bool hw_pps_requested;
 	efx_dword_t txbuf[MCDI_TX_BUF_LEN(MC_CMD_PTP_IN_TRANSMIT_LENMAX)];
 
 	unsigned int good_syncs;
@@ -356,6 +360,8 @@ static int efx_phc_settime(struct ptp_clock_info *ptp,
 			   const struct timespec64 *e_ts);
 static int efx_phc_enable(struct ptp_clock_info *ptp,
 			  struct ptp_clock_request *request, int on);
+static int efx_phc_verify(struct ptp_clock_info *ptp, unsigned int pin,
+			  enum ptp_pin_function func, unsigned int chan);
 static int efx_ptp_insert_unicast_filter(struct efx_nic *efx,
 					 struct sk_buff *skb);
 
@@ -814,6 +820,34 @@ static int efx_ptp_disable(struct efx_nic *efx)
 	return rc;
 }
 
+static int efx_ptp_hw_pps_enable(struct efx_nic *efx, bool enable)
+{
+	MCDI_DECLARE_BUF(inbuf, MC_CMD_PTP_IN_PPS_ENABLE_LEN);
+	struct efx_ptp_data *ptp_data = efx->ptp_data;
+	MCDI_DECLARE_BUF_ERR(outbuf);
+	int rc;
+
+	lockdep_assert_held(&ptp_data->phc_lock);
+
+	/* The function that registered the PTP clock owns PPS input */
+	if (!ptp_data->phc_clock)
+		return -EPERM;
+
+	MCDI_SET_DWORD(inbuf, PTP_IN_OP, MC_CMD_PTP_OP_PPS_ENABLE);
+	MCDI_SET_DWORD(inbuf, PTP_IN_PPS_ENABLE_OP,
+		       enable ? MC_CMD_PTP_ENABLE_PPS : MC_CMD_PTP_DISABLE_PPS);
+
+	rc = efx_mcdi_rpc_quiet(efx, MC_CMD_PTP, inbuf, sizeof(inbuf),
+				outbuf, sizeof(outbuf), NULL);
+	rc = (rc == -EALREADY) ? 0 : rc;
+	if (rc)
+		efx_mcdi_display_error(efx, MC_CMD_PTP,
+				       MC_CMD_PTP_IN_PPS_ENABLE_LEN,
+				       outbuf, sizeof(outbuf), rc);
+
+	return rc;
+}
+
 static void efx_ptp_deliver_rx_queue(struct sk_buff_head *q)
 {
 	struct sk_buff *skb;
@@ -1544,19 +1578,21 @@ static void efx_ptp_cleanup_worker(struct work_struct *work)
 }
 
 static const struct ptp_clock_info efx_phc_clock_info = {
-	.owner		= THIS_MODULE,
-	.name		= "sfc",
-	.max_adj	= MAX_PPB,
-	.n_alarm	= 0,
-	.n_ext_ts	= 0,
-	.n_per_out	= 0,
-	.n_pins		= 0,
-	.pps		= 1,
-	.adjfine	= efx_phc_adjfine,
-	.adjtime	= efx_phc_adjtime,
-	.gettime64	= efx_phc_gettime,
-	.settime64	= efx_phc_settime,
-	.enable		= efx_phc_enable,
+	.owner			= THIS_MODULE,
+	.name			= "sfc",
+	.max_adj		= MAX_PPB,
+	.n_alarm		= 0,
+	.n_ext_ts		= 1,
+	.n_per_out		= 0,
+	.n_pins			= 1,
+	.pps			= 1,
+	.supported_extts_flags	= PTP_RISING_EDGE | PTP_STRICT_FLAGS,
+	.adjfine		= efx_phc_adjfine,
+	.adjtime		= efx_phc_adjtime,
+	.gettime64		= efx_phc_gettime,
+	.settime64		= efx_phc_settime,
+	.enable			= efx_phc_enable,
+	.verify			= efx_phc_verify,
 };
 
 /* Register a PHC, if this is the function that owns the clock */
@@ -1575,6 +1611,13 @@ static int efx_phc_init(struct efx_nic *efx)
 		return -ENOMEM;
 
 	ptp->phc_clock_info = efx_phc_clock_info;
+
+	strscpy(ptp->pin_config.name, "pps_in");
+	ptp->pin_config.index = 0;
+	ptp->pin_config.func = PTP_PF_EXTTS;
+	ptp->pin_config.chan = 0;
+	ptp->phc_clock_info.pin_config = &ptp->pin_config;
+
 	phc_clock = ptp_clock_register(&ptp->phc_clock_info,
 				       &efx->pci_dev->dev);
 	if (IS_ERR_OR_NULL(phc_clock)) {
@@ -1946,6 +1989,35 @@ static void ptp_event_pps(struct efx_nic *efx, struct efx_ptp_data *ptp)
 		queue_work(ptp->pps_workwq, &ptp->pps_work);
 }
 
+static void ptp_event_hw_pps(struct efx_nic *efx, struct efx_ptp_data *ptp)
+{
+	struct ptp_clock_event ptp_evt = {};
+	u32 nic_major, nic_minor;
+	ktime_t kt;
+
+	if (!READ_ONCE(ptp->hw_pps_requested))
+		return;
+
+	/* HW PPS timestamp needs to be reconstructed from two fragments */
+	if (ptp->evt_frag_idx != 2) {
+		if (net_ratelimit())
+			netif_err(efx, hw, efx->net_dev,
+				  "PTP unexpected HW PPS event length: got %d expected 2\n",
+				  ptp->evt_frag_idx);
+		return;
+	}
+
+	nic_major = EFX_QWORD_FIELD(ptp->evt_frags[0], MCDI_EVENT_DATA);
+	nic_minor = EFX_QWORD_FIELD(ptp->evt_frags[1], MCDI_EVENT_DATA);
+
+	kt = ptp->nic_to_kernel_time(nic_major, nic_minor,
+				     ptp->ts_corrections.pps_in);
+	ptp_evt.type = PTP_CLOCK_EXTTS;
+	ptp_evt.index = 0;
+	ptp_evt.timestamp = ktime_to_ns(kt);
+	ptp_clock_event(ptp->phc_clock, &ptp_evt);
+}
+
 void efx_ptp_event(struct efx_nic *efx, efx_qword_t *ev)
 {
 	struct efx_ptp_data *ptp = efx->ptp_data;
@@ -1975,6 +2047,9 @@ void efx_ptp_event(struct efx_nic *efx, efx_qword_t *ev)
 		case MCDI_EVENT_CODE_PTP_PPS:
 			ptp_event_pps(efx, ptp);
 			break;
+		case MCDI_EVENT_CODE_HW_PPS:
+			ptp_event_hw_pps(efx, ptp);
+			break;
 		default:
 			netif_err(efx, hw, efx->net_dev,
 				  "PTP unknown event %d\n", code);
@@ -2203,11 +2278,37 @@ static int efx_phc_enable(struct ptp_clock_info *ptp,
 	struct efx_ptp_data *ptp_data = container_of(ptp,
 						     struct efx_ptp_data,
 						     phc_clock_info);
-	if (request->type != PTP_CLK_REQ_PPS)
-		return -EOPNOTSUPP;
+	int rc = 0;
 
-	WRITE_ONCE(ptp_data->nic_ts_enabled, !!enable);
-	return 0;
+	switch (request->type) {
+	case PTP_CLK_REQ_PPS:
+		WRITE_ONCE(ptp_data->nic_ts_enabled, !!enable);
+		break;
+	case PTP_CLK_REQ_EXTTS:
+		mutex_lock(&ptp_data->phc_lock);
+		rc = efx_ptp_hw_pps_enable(ptp_data->efx, !!enable);
+		if (!rc)
+			WRITE_ONCE(ptp_data->hw_pps_requested, !!enable);
+		mutex_unlock(&ptp_data->phc_lock);
+		break;
+	default:
+		rc = -EOPNOTSUPP;
+		break;
+	}
+
+	return rc;
+}
+
+static int efx_phc_verify(struct ptp_clock_info *ptp, unsigned int pin,
+			  enum ptp_pin_function func, unsigned int chan)
+{
+	switch (func) {
+	case PTP_PF_NONE:
+	case PTP_PF_EXTTS:
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
 static const struct efx_channel_type efx_ptp_channel_type = {
@@ -2233,11 +2334,23 @@ void efx_ptp_defer_probe_with_channel(struct efx_nic *efx)
 
 void efx_ptp_start_datapath(struct efx_nic *efx)
 {
+	struct efx_ptp_data *ptp = efx->ptp_data;
+
 	if (efx_ptp_restart(efx))
 		netif_err(efx, drv, efx->net_dev, "Failed to restart PTP.\n");
 	/* re-enable timestamping if it was previously enabled */
 	if (efx->type->ptp_set_ts_sync_events)
 		efx->type->ptp_set_ts_sync_events(efx, true, true);
+
+	if (!ptp)
+		return;
+
+	/* MC PPS state is lost across a reset, so re-arm it here */
+	mutex_lock(&ptp->phc_lock);
+	if (ptp->hw_pps_requested && efx_ptp_hw_pps_enable(efx, true))
+		netif_err(efx, drv, efx->net_dev,
+			  "Failed to restore HW PPS events\n");
+	mutex_unlock(&ptp->phc_lock);
 }
 
 void efx_ptp_stop_datapath(struct efx_nic *efx)

-- 
2.34.1

