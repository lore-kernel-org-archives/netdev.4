Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544344;
	b=oTkPlb+dRfp5UMCNinjHvuOf0q7OBKw8Pv2PgirUQlKWZorvL6TGIOzZFusTA1NwnKL4
	 QtZBC8jOJMMvEYL4JdmCS5w7iSKWAaayyE6l6O/sNBnIicif3aQhejWquBJbkfF1ihVVy
	 eLW1IWVkjx2YeqY6rEgV/KiH0yGhTSAhOo8zK/XGKyOai1pG5LHUp40nabmxeBdjYXro0
	 4RAHWuvEdZ3J9H8UlBNvMYrcc1cBcLbKIerpjACcWmeL7vXc75J6vZH8jkcaA/S3A4Aj6
	 /x+h5rWHZWWLNB/CyzCKtR/BVAtczzw9hb1THTd4CWBeXjCibvL9rTxy+ZV2Yo9sDdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544344;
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
	bh=4i0BtvqxOaJFx7kjzLnfa1BJyWxCGcU6V1UCNmHfcts=;
	b=yeY/znhNPr7FvJL8oZhcJ3i4lTVVqcOIIpy3YRx1nOOcSNi+k0KBt/YLYv+g6mwDmAfI
	 +JZfq7oB5eQ+kmL57Ut/O0Hd31KqzyTtMN6TkDcGrCWfyevWnf+f1J87aghnDyZkebACB
	 kY7rt50Ot2BL7yu3H/etZjPPn7zTzxzOHULBV3N3AlCXR+Re8NCTsVDc586dSQuT5rGuh
	 COYUmG4XSFWUXfclLhQmgzSDwtNhfjOlZeLHewT9TgQxnkEMvTqY3xVy5USV5ml9Z3sZm
	 m266cIlCVZx/uHDkd3otSBLFJ83r/5R8hBXU1UOlbRxYf/NE0lV07T7dk2EV4VVxR+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wTM5MNhN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.20
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011020.outbound.protection.outlook.com [52.101.57.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EFB606A685
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EFB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wTM5MNhN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z2N5IGPS8Woyt/bnfzv32CncINSlkaWZnemP8WS8h+adkzHPj1VOjORAOtXx39nK4GcbmYPe284qK9Mz3WDsYp/uuV7pC5wa78sb/dvcPZXHa0hTlkdlkNqXX4LUGRHDk66SPlYLmU+A7qOtnsOmsI+itqVajEw2/4F3DD9F2PUs30cI5X+P9+oPL/Z7bhQ0rbPqpUYv3i2yJqwooylnwNjRCLZggpfCHCP29Ighq862zOxQi4UIjLxF6IaRQgItKPc5mZspckZCJgqIWqmPBfLKAQb5qsuRKlH8s9s0G8jdVm/nx2BP5/rHsrukQH4YWxhPHoVXnRazdo3Fl7okeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4i0BtvqxOaJFx7kjzLnfa1BJyWxCGcU6V1UCNmHfcts=;
 b=LKk4StZ2yyAQQmrJAvyQIFkuvZcwK22G8hBhNeHF7jaOi5xi8J9w1Z02232WtDD5zJZcYazyw412TKhHaFBzSzcCX1S9TF4buKfG5koxjwZxNudgpKSneWS9mCd0wlCQQIA5j5fWJwPiOWlCCbp/pmDVIJxheMvPYGa6OBP5ZbgpIhkdZq/6/GIB7pPoXYfSbfMT54z7DAYFvKmxWlN+OEZJthvgx9jWZJaJqwiqybs6U2w37ZD+UhvazNumyLGeBEqXk4RHkEsD+OVKdglC8S8KSLLCFIzNwHXQWy+hezcrrEF+snpawcvQSOIlZjLDhTvYN6Mwv9RSDifO+y2How==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4i0BtvqxOaJFx7kjzLnfa1BJyWxCGcU6V1UCNmHfcts=;
 b=wTM5MNhNYU3NPZknfQ5ffBrhn5TDQwNxfCMscbL592glQEOaxzoQf+VxHgM8oNWTApZPfk3VeFfwvB6MLYxbDF15ckQyjICDCYkyrnkPzA6BWYbzfGk8QPaH1BDC+HG/FAvq6RgKW4itllX8j8bbCmPDQTOFgBvlOczS5pRD7TA=
Received: from DS1PEPF00059356.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:f:fc00::52d) by CHBPR12MB971693.namprd12.prod.outlook.com
 (2603:10b6:610:340::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 21:52:19 +0000
Received: from DM3PEPF000265BE.namprd04.prod.outlook.com
 (2603:10b6:f:fc02::60b) by DS1PEPF00059356.outlook.office365.com
 (2603:10b6:f:fc00::52d) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 21:52:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BE.mail.protection.outlook.com (10.167.23.251) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:52:19 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:52:18 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 13:52:18 -0800
Received: from xcbalexaust42x.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 15:52:17 -0600
From: Alex Austin <alex.austin@amd.com>
Date: Thu, 17 Dec 2026 21:52:07 +0000
Subject: [PATCH net-next 6/8] sfc: deliver PPS events regardless of packet
 timestamping state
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
Message-ID: <20261217-sfc_extts_upstream-v1-6-ea14ecbedc61@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BE:EE_|CHBPR12MB971693:EE_
X-MS-Office365-Filtering-Correlation-Id: b7876651-3492-4ac1-7602-08df5c8805e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|82310400026|36860700016|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261021135927099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	paI9GwU/HnGsWpL4zy2nkrH1P8QPgzFN+8OhIYP3xT8AObqg7oM3J8/kUj0iCo31rUPPMkdC6bOR17TnV0gKwY4O8RV6PcHyPUlQloOZLK8wILqPB3xsoiM7Dbgnvw2pSuJanav6KGqyTDJ4amQX65q8b6hW2nbx8QJi7VRiyVJZ2kfF1loaN2v42J4mDrmgwFEiwN9q1yksIZtgkbUddTpOFsSohCLAsm7N9xcO2c8KX1NYRp0AklmOUJAWRusJ4jfvh8gIVtEnBlM6+JUJk6BBM2eo30CNowqTGaVc7KfQYXJ3B6j0nWReYFjtwJZM4irhIekZpOkApxxx3IAqzu/dNnXMFh+dCbfzs1EWEXzPjj/OHY0doEBjjftfQe9eptgHh5QL6HqU38InJqWL8DQYMDWoWt1wPTDQhJd6Pza0hnIKjeQ8Q6ZGaymSyo5fZ1IfVi4IYi8QB20O6ReV6sO2GazDE2ZB8knabFhADroVkc/+JJF/YCJYQTpwalkALzo60tvZUKLJ7uqNWulcEJcZfZhzE1AZq9Bwpmizez6P/tDP0O1XTKGdwlvZ+0/iA322Goo9wBq4PlqVmgjG68z8hwfgkJI/LvXuXe5rxZcTBOSF8k8ZYOKQTnNt2OgvrvKfXtsDOTIkk1whsfZTnbljTZtgxxQLKAixuuBuvMD8YmF1p/Y5aJ4d0VEEjmbAaNRxXHDojjSgdeMDlailrQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(82310400026)(36860700016)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261021135927099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	J0Us5brTjvXZmbIVCAWqAsgv9XUuH6BeE7kXpMw9ib6jm072fyfbypSroOdWczLfGf6mmAvoRsvcPQIFuwsJFWP8ym1XjcK/bwagHnA2++yVrP/du6RcAet3O9G5Wk4aHipPbt4XdAH5LPK8rzGrsbwyuZmuVnVFOWQeX5I9wDutTc6rD/Nf+V5AkptlpMooHQ1+5wnl3SAHoA2dlWdctADhLpXnaX2g7F0fmgY0EILKFeyC+cI69qtbA6ruSsWr3S0UApcZ1RqMw/jAwvD2MK+IE/rVrXuuFHLz8UwB3mCg/X90NmiG6Gwd3qrPsI318zLHsOdDPP6Xu2r9sXHL0HgRCt2nJftuopbbNoo3NxORnRxTOJe9geEfNdpIRODtFmd6ygbS2W6WbT6cXvfLwhscSKzR+mDrRG3x3SIZ0vsa/guQVdWBZqd95dD6WXNy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:52:19.3282
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b7876651-3492-4ac1-7602-08df5c8805e4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB971693

efx_ptp_event() drops every event unless a packet timestamping mode has
been configured via SIOCSHWTSTAMP. PPS events do not depend on packet
timestamping. Remove the guard so that consumers of clock events do not
need to enable packet timestamping in order to receive them.

Signed-off-by: Alex Austin <alex.austin@amd.com>
Reviewed-by: Andy Moreton <andy.moreton@amd.com>
---
 drivers/net/ethernet/sfc/ptp.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
index 361dc6d923ae..692a6b14ba9c 100644
--- a/drivers/net/ethernet/sfc/ptp.c
+++ b/drivers/net/ethernet/sfc/ptp.c
@@ -1960,9 +1960,6 @@ void efx_ptp_event(struct efx_nic *efx, efx_qword_t *ev)
 		return;
 	}
 
-	if (!ptp->enabled)
-		return;
-
 	if (ptp->evt_frag_idx == 0) {
 		ptp->evt_code = code;
 	} else if (ptp->evt_code != code) {

-- 
2.34.1

