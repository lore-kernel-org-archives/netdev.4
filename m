Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544346;
	b=uPmzQwikjDv0xK0/S3wNs72S7TmPatGx9MmtkxENcPhvO1HymsVaUI0AoL2vnUC6X7VL
	 5yiukVOHTbGfyQ7CH004ZqBMsxe9IVrcZVICHjznhrsmDxfFAwdFO9xz7oNQwXX9Stknw
	 CwMsIKitAGah1KQLJ3Jn4HchEeztcCh/RcJP9lZ8cZmY5iygy9vWFtXJdMVPiy6z1UcUy
	 E9L3auswQqTF6U5bHG/4GtB3lkLlj+aZJIBnx3AwC5sbC3DdfurVWP0FxvscgBfLSfgmm
	 r3m/LPDKg8YyNRiS8GEID8li4ajbbSw+ieLmlpZrCwkIsgtOZIT3/vBEqPvFxylTz5w==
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
	bh=M5HhrLcnzz/Y4tCXcFDxTIoZ1OEgC4KCPqroKGU3A4Y=;
	b=0p0lmj7vuzryDu5ti7uuFfN97lq9fwosanRYGTM08DBaNw0OEq2+6zjBhyfdiyTnb1cZ
	 Llo26jn9YN0DN2FiKT/ioRWGH3Z8U357E+PzzzNE+9AcmATr++eH5cYDNP+bBuDG2qUwi
	 NlrV9hK1KCLG94i9GINC/80b8/xdNmZ33uEAtczNA4DFsVVaJ+hceUy6rjZVPYLnPkNiK
	 uFjf+rDIo9m4UsOjsVb3R+hNBfskmzzUoJP1v4hFzztfP9tGNcyOPHb/gSKREqyeYzgqY
	 eS2KkCUzWxGagmZhhyj4Y8DXEsKM4tI/HXT7AiSOG5urJLcTRtdSy0ZVwFOmM0oxt/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Wy6Y00rv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.71
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010071.outbound.protection.outlook.com [40.93.198.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA12606A6A2
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA12606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Wy6Y00rv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MODKV4fmx3TMxa9Cmx4Y8zR+nfngKKgXFGfwWoeoxrtyoeNsrtsGLpHIsgs9ux/WkM4XwXUkJfX+xUfm8Hyx0MF/+HSQhprxmD/LtR4ZmWX6qIMEG3hNppvvczkSKNuK/vB8dRLCYcT+6ASo18nkYnFBM4GtileidBbJTdzXOvahCzc7uxTVKTlUKKL8tMj9IahzxYYLUe1+xtLFSik5MqKbgS15jEmC3xaJ0a+D/3EstNQgY3YsIsoUhfO4zl9Ut1eT2mkqzYQAxyfOwoUzsv6WuwhOTsN2rSJHAjhumNXj2XqxD9WNUoq10Cy05/QThdaWCMnZ/+0ZJRTmM7RfkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M5HhrLcnzz/Y4tCXcFDxTIoZ1OEgC4KCPqroKGU3A4Y=;
 b=YAFGz+/3gn8j11zBmqmuWGUtzODtJjmY6f4X1VGMF6jcExDIz1I9MpNjvAeldD4KEczTMGdky19YFt2uiZ5dKa+omNtqJ36JPERHMGOQ/76Ocx/0mPriOkt40fT9t2v4gNXKXAq334zmL1pGIsbgkP9oJy3letlR6zfSFKwhci+PlGErb6Udwo0ySJEJcBcK9EfjalCvcflzEv+zARglRzHJMSSedXRbC7FppVG9zCmcesMWBvjEqz/HymLl9j2snradEt/oEvXJgLxAz92jn1wC54EpI+eTSbvLHiVF1h9DEVfQJXZ4Rnx2H5UNsYxpRujkBOZoj0PiOHONM3DY7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M5HhrLcnzz/Y4tCXcFDxTIoZ1OEgC4KCPqroKGU3A4Y=;
 b=Wy6Y00rvtmjyWFfCmMKDGU6n6zhZNWntyfD9P9++MBDE1AWWIOFXPrfQHqdAkl8zC6IV8K5cwiaAZLR0vehXgvHhcBMF3ULe6SK43QzktWcq+jeMstkJVK3OOUxlGYETNlg1aKkvD1pnLPWX0cTSPDOGpIR6+4yGmdMm34UyfkQ=
Received: from DS1P222CA0010.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:454::19) by
 SN7PR12MB7228.namprd12.prod.outlook.com (2603:10b6:806:2ab::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Thu, 17 Dec 2026 21:52:22 +0000
Received: from DM3PEPF000265BA.namprd04.prod.outlook.com
 (2603:10b6:8:454:cafe::91) by DS1P222CA0010.outlook.office365.com
 (2603:10b6:8:454::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 21:52:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BA.mail.protection.outlook.com (10.167.23.247) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:52:21 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:52:21 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 13:52:21 -0800
Received: from xcbalexaust42x.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 15:52:20 -0600
From: Alex Austin <alex.austin@amd.com>
Date: Thu, 17 Dec 2026 21:52:09 +0000
Subject: [PATCH net-next 8/8] sfc: implement gettimex64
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
Message-ID: <20261217-sfc_extts_upstream-v1-8-ea14ecbedc61@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BA:EE_|SN7PR12MB7228:EE_
X-MS-Office365-Filtering-Correlation-Id: 86c9c91a-df63-482b-6e2c-08df5c880756
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|261022105027099003|10067099003|261021135927099003|261102123227099003|261021121427099003|261028144727099003|261021123027099003|261009223027099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	VhBtt1pgOiU0EzW5Q2kSk9m9gRFJHvR2666j/GWJH4rwMSESRznCkYw8zOdF4FfDuxIJJKMUT05+zOnKjfERKl36I6nfLSYZtaZ7gZbqgSviL3WgyEtEei1LHtgRX+20x617t3R9T884PyQMSJhUULVWXhmSeWcF73dlNAmXVI8PARuNLSEq257J1T3hb9nKKJmQzNjf3zdw/E7KnmqwOkg1eQgxtd3relAD9daWbvw1oNN5Fxgbfijmq3aRbjCw+Ysx1XLbTuk5gVU1x+cnsYJiRUds/lu4ZfOHuICMf42twNOSe5xyhV9YXqp8nD6p/MsIbGuv5PcaZrpntNtkqvsUygA6ZLpe5IdA9WGUgbOtJjd37vUmrRlla0nb64vHQFDoERnAsIoNv6pXm+PwhU0IjW7xEAsXfymeUl9EZ43BnSZFdN4rcc3n3ysoVBojJf2PPh39JV4hOb+UQZ8vcWRM5Wu06osPeyo8eoUY1rOxDM/4IjozrjUAAw5saYrh03xJDpHMR6naFSHHhUQNthaL+CQ7p5rWdTeC3l8rTO0ORmDg7QFyoOiA6C/QXJppIFCvICaPm97LkRCVFz/wByEqOWBiNbXzSPC1IcQ7uNJ8z4+URIzAcbkoYbtkWoFXaML+Yh8cYfKzzEkjfp0Jp3+c0X19W1IqhM6arSVaWXb1QhFImxYobystgAg8c3Pn
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(261022105027099003)(10067099003)(261021135927099003)(261102123227099003)(261021121427099003)(261028144727099003)(261021123027099003)(261009223027099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ej6S0I4bfEXZdNUcZk+RJdEZzgOArUcUKcYn1Rvk5kzVYs4StQI8IVn4T61ndOobqbBACvoOoQA4G4QY5yzt+CIS/bn59V7/5tQMGena1uy8dxp+pgSD3wSAV+y9kb9UP6VPDt2ZQkPeJLSEOg5TlMsEWyUQuwUIfuGzhOQLSVc7HEDXTBBS2rQ2RF0KpGZKaFf5et7M4rIBJ49WV7kFzQDkQOXld67nQE4DY6prPOt7ftsaQqO3f3uCKqHpAEHAuF/KMCNuKbr5p3RIV9OW7BY5DL2JM+xQJt9WB9eAtk6HPGcAd4j3Jfy0MZbQeLpP4A6Lj2+UUz4h8bDflxN46JAQcF6wy7RWyT7lmSGFiX6lj2DfUauHd+2BGLP5/zDIwPxFMLfvLpEx1pJOpe9SP1yyPkt/4MFiuwp5H7WgwC4l4E757MgTM+of5U3o/K8B
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:52:21.7539
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86c9c91a-df63-482b-6e2c-08df5c880756
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7228

Convert efx_phc_gettime() to the gettimex64 callback, taking the pre-
and post-timestamps around the MCDI call that reads the NIC time. This
gives PTP_SYS_OFFSET_EXTENDED support.

Signed-off-by: Alex Austin <alex.austin@amd.com>
Reviewed-by: Andy Moreton <andy.moreton@amd.com>
---
 drivers/net/ethernet/sfc/ptp.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
index 9c33df719aff..f636aa9a001b 100644
--- a/drivers/net/ethernet/sfc/ptp.c
+++ b/drivers/net/ethernet/sfc/ptp.c
@@ -355,7 +355,9 @@ struct efx_ptp_data {
 
 static int efx_phc_adjfine(struct ptp_clock_info *ptp, long scaled_ppm);
 static int efx_phc_adjtime(struct ptp_clock_info *ptp, s64 delta);
-static int efx_phc_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts);
+static int efx_phc_gettime(struct ptp_clock_info *ptp,
+			   struct timespec64 *ts,
+			   struct ptp_system_timestamp *sts);
 static int efx_phc_settime(struct ptp_clock_info *ptp,
 			   const struct timespec64 *e_ts);
 static int efx_phc_enable(struct ptp_clock_info *ptp,
@@ -1589,7 +1591,7 @@ static const struct ptp_clock_info efx_phc_clock_info = {
 	.supported_extts_flags	= PTP_RISING_EDGE | PTP_STRICT_FLAGS,
 	.adjfine		= efx_phc_adjfine,
 	.adjtime		= efx_phc_adjtime,
-	.gettime64		= efx_phc_gettime,
+	.gettimex64		= efx_phc_gettime,
 	.settime64		= efx_phc_settime,
 	.enable			= efx_phc_enable,
 	.verify			= efx_phc_verify,
@@ -2223,7 +2225,9 @@ static int efx_phc_adjtime(struct ptp_clock_info *ptp, s64 delta)
 	return rc;
 }
 
-static int efx_phc_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts)
+static int efx_phc_gettime(struct ptp_clock_info *ptp,
+			   struct timespec64 *ts,
+			   struct ptp_system_timestamp *sts)
 {
 	struct efx_ptp_data *ptp_data = container_of(ptp,
 						     struct efx_ptp_data,
@@ -2237,9 +2241,11 @@ static int efx_phc_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts)
 	MCDI_SET_DWORD(inbuf, PTP_IN_OP, MC_CMD_PTP_OP_READ_NIC_TIME);
 	MCDI_SET_DWORD(inbuf, PTP_IN_PERIPH_ID, 0);
 
+	ptp_read_system_prets(sts);
 	rc = efx_mcdi_rpc(efx, MC_CMD_PTP, inbuf, sizeof(inbuf),
 			  outbuf, sizeof(outbuf), NULL);
-	if (rc != 0)
+	ptp_read_system_postts(sts);
+	if (rc)
 		return rc;
 
 	kt = ptp_data->nic_to_kernel_time(
@@ -2262,7 +2268,7 @@ static int efx_phc_settime(struct ptp_clock_info *ptp,
 	int rc;
 
 	mutex_lock(&ptp_data->phc_lock);
-	rc = efx_phc_gettime(ptp, &time_now);
+	rc = efx_phc_gettime(ptp, &time_now, NULL);
 	if (!rc) {
 		delta = timespec64_sub(*e_ts, time_now);
 		rc = _efx_phc_adjtime(ptp_data, timespec64_to_ns(&delta));

-- 
2.34.1

