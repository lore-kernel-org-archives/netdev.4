Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814326;
	b=syCKm+He2Ev6ZjUtVAZ+QhK+eAc971wZrk90nLOcaKNXu5r1tCNvvyxlR1d9/ojgBLOv
	 dHBwHqOz9xasUJaiIiCqYkoTLBr6Z5D6Hfu0Gp2O4F6DWCpbcRIwwyG/YgFjXFl6JriNw
	 rMYBRBk/kdhSCENnBLxT8Nfr6ecrqRDuljjg8DH+QMr/blJh3Lb138UVvwpIgySbKkNyD
	 Po2a7t2qSRZF10NQ8MzYvtew2w5qp1S6FDOQD3IENr1Wf+FCYfDyEOhbItN/yqgqnlITD
	 YLsKUUSItb2V9gUqzpzkE4muzD3q3wL/XsTxFCvzYVyz1CM+5Xqi6i12x8PiD+HD1jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814326;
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
	bh=g6MkNI1WPJZg5gltaN3j3WxoRNJ0ld5WALPO++elRYM=;
	b=NugP+us6MwzG/5IR4SgyKdnH5bakjJs+dM6DVpU0iECyNGbdz98+GOa9/v7dAGOg6QLj
	 A+upwewVXbFx7W2hcpRwGpCICcjLXarVgod37D1i0DDsx2z4c91ajnAc829B36Wtg8Av1
	 XRie57scq87RnVYV12FemBaUZQp2FLnxNTpR3mml+70kWW2BLK0cBFiXrBie5tkGb63v1
	 iFNsMktLx+FRCGH/QPZszxLreKWZLVeP4TkRqgbAnJywgq0iePMkeHYJAgXpbHM9jSi7W
	 hJVgxhJbP7AfWUzGUXNpWwieevm6u0gmC2MnFQibPtEgpIiX0lai3NKIyQq1iSc3yBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NNqBG3lZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.45
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010045.outbound.protection.outlook.com [52.101.85.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD09606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD09606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NNqBG3lZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m3bW0KNReOHKQ2UgLuv+nM8q673cJwR31JBM97JzrOkoI16GwIMDpYxQwWtyz67j52YiNRZO0/LkTJixKHt7WhB6X9r+9RFTnrdO0omluTB2ZJ/GWpF/RjwJgVBQL/ousttHcMn2seGV8JDFGpa96N7+H1Y5tiMe0IkvpEZFvDduZWVwabfX5AQIN0QlzVJu62NWq/oz5581ZdNDhLiPk44u3HZ7BhclT6Wps8UjqmHpIPxRafkIREwo6hpDgcMgOBBzTwAJruOxQu4S32Fgyo33TlqdV3cx/f9Y5H5W8SnrEu0M9ipxya5DrRkpvx2AWcMatV8R4r7sgkGXsfZwRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g6MkNI1WPJZg5gltaN3j3WxoRNJ0ld5WALPO++elRYM=;
 b=Yi6wLeaJyEaISrZucWv8yOSrbody3PrfgpXhnFhesfzpPV5QzFJ9DRYjpGuf1lGvyp55mkgr0Uwu0bA+TbEcAnHPVQg6VvXzFKn0ppEcuMbWc2IOHkoAXRphdGNFeyErzcjfeYQQGPSTZQakmOfy5U1aPTzQdxZgrU1A2U7CdLfEzOOoCL3KkQ4GioqImtaIJAxYnFkD5jGbhtQgYL79UnbEgtIdkJnCMjVygTZvkcfN+umsfELCFf08rAsqbonvwEdXXMDx4aydHst27Fd2wPRi0o2tlF78tTA8biPnvefTOqKXUPynKrNOd+85CpFC3tWmo6Pvl5Nz87ynuhV1ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g6MkNI1WPJZg5gltaN3j3WxoRNJ0ld5WALPO++elRYM=;
 b=NNqBG3lZO9w7xjo9nQj+hcLW75LBTr6PbrgRhno+2/SCEIGQ3AqJ27XJGL8g6tTaLsBtOAmypL1fDjEOiFJhoA9s4KkRSKXFB9O15Ozm//wFGC4TBDBvTV82e1MtVplq5sJTKULzkKNcGD/6PuuhjGQMVpTWH3Q5BYDpfrpD56w=
Received: from MW3PR05CA0004.namprd05.prod.outlook.com (2603:10b6:303:2b::9)
 by IA1PR12MB7517.namprd12.prod.outlook.com (2603:10b6:208:41a::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 11:05:20 +0000
Received: from SJ5PEPF000001F3.namprd05.prod.outlook.com
 (2603:10b6:303:2b:cafe::99) by MW3PR05CA0004.outlook.office365.com
 (2603:10b6:303:2b::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:05:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001F3.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 11:05:19 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 05:05:19 -0600
Received: from xcbamoreton43x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 05:05:18 -0600
From: Andy Moreton <andy.moreton@amd.com>
Date: Wed, 9 Dec 2026 11:05:05 +0000
Subject: [PATCH net-next 1/2] MAINTAINERS: drop support for sfc/falcon and
 sfc/siena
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
Message-ID: <20261209-drop-falcon-siena-v1-1-a3b0aeaa04e0@amd.com>
References: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
In-Reply-To: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
To: Alex Austin <alex.austin@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <netdev@vger.kernel.org>, <linux-net-drivers@amd.com>, Andy Moreton
	<andy.moreton@amd.com>
X-Mailer: b4 0.15.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001F3:EE_|IA1PR12MB7517:EE_
X-MS-Office365-Filtering-Correlation-Id: d182fd36-84f6-4c4e-3f89-08df55e45041
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|376014|36860700016|11063799006|22082099003|18002099003|10067099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|56012099006|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	GYNVulrdB8qzZtakVHabCnTnDWNPw7zwoU6sEGbqk7NMJjDMlLaCp7Z7EY0DtnHXj19DIq+fnvDXfNeL0yumCdRdtGbZOhxS2ButeOsOXwcILs86iQZaczZr+EGnJFWrXrNh7x0BycehjyjCnb5JFjPKSKHaLejWbiMm/kofWZiIL9CwG136uq/OSVat8/zHZ6sAaDTglBW1x2tbMMM0MvDOypOob2R0IMV3RmnbixIWOlYun9YzabLPWTp6O0+pcwWwrA4DPKFJfAr/yA8pmG7DDzPu9J1EppXwQWoHgx1s6grMBPSn4EPC9baJ75ZkYyiVMHeATOAYBtKfLXElTwGcSBom5e0IoL8iWNly3vW7NYY0DxO0Zt+F7PkP5XaDtMM/2indenMuDoMEHucrqJgu5kHtsx2I1Y9RyuQWKWa/EV1mislMWPEx/UUA++2GTgLqt4NaZX5o3q00hRqVdtpgo1mSLUDjljvsw/YlEFYNUUpzvjRTLFxsMtT+KD7KKFDuOeKWovgTqbLqdDNmOfBK2v7rwWf8qZJOwU/HKvGDBajhhcMbNJ9K3/1m11gFkqhWB+1b3YE6ySVoKg5ogOpd3VQ1jPk7k222rUEeRA16/VNYE5ZZjdhYQaTUE9PG2XNjO0M5N5NBuX2i3kHlt5ahe94t/NIKqxpL9f3I4FxpHF60yAwfcsTTHXMvZRbJesyAApDSvT+u5Eudh7EP1Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(376014)(36860700016)(11063799006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(56012099006)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OEOeIXTDJtK2J7PYL/SdXdyj/ewzXEtK7M46K+3KfHN2jQNy2hs3Eyq+OrGQYA/tP4psrj0Ys05PIxrGoLnep69z5qLK3cWO/lf3McZfzZ/2wRzDesWx5YBGHJ2ltn68CsjOLX5fEM1i/i/mkhpWin6s0Oxje2k2lOMqbR7h5JavduycPnd1t96O4w4C4qPIn2eevCkW6fvZJGNCcG82A+cNCdO47Xu3j17dvGx0OMUquGql9AhFSm0I3soG1600fnSzs9h21mPQLgdBxsjl5gXnC3SfQ+eed3loFBeVupI2IlIEb8f5B2BuBYRKwY/8DPLMfTpubE7jgyih85v4mz7I5dBg+A0kYrN6/hxd1mNWE8esLr5yQ6ZNgYDAAKgzMHavfEQxKYJ7C/reXwcIK5iMfo/Kdn0Pu5tMT//A2nVNnJ62XU533Nz/eV+XHwqa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:05:19.6249
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d182fd36-84f6-4c4e-3f89-08df55e45041
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001F3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7517

Vendor support for SFC4000 series adapters ended in 2014, and
support for SFN5000/SFN6000 series adapters ended in 2021.

We do not have boards available to test these old drivers,
so drop support for them.

Signed-off-by: Andy Moreton <andy.moreton@amd.com>
Reviewed-by: Alex Austin <alex.austin@amd.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..4ed0fc59a7f9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25573,6 +25573,11 @@ F:	Documentation/driver-api/slimbus.rst
 F:	drivers/slimbus/
 F:	include/linux/slimbus.h
 
+SFC FALCON NETWORK DRIVER
+L:	netdev@vger.kernel.org
+S:	Orphan
+F:	drivers/net/ethernet/sfc/falcon/
+
 SFC NETWORK DRIVER
 M:	Alex Austin <alex.austin@amd.com>
 M:	Andy Moreton <andy.moreton@amd.com>
@@ -25582,6 +25587,11 @@ S:	Maintained
 F:	Documentation/networking/devlink/sfc.rst
 F:	drivers/net/ethernet/sfc/
 
+SFC SIENA NETWORK DRIVER
+L:	netdev@vger.kernel.org
+S:	Orphan
+F:	drivers/net/ethernet/sfc/siena/
+
 SFCTEMP HWMON DRIVER
 M:	Emil Renner Berthing <kernel@esmil.dk>
 M:	Hal Feng <hal.feng@starfivetech.com>

-- 
2.34.1

