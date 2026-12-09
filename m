Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838393;
	b=yRYlGPJF0xiIUIeLZ3u1ap7LNlxg7Jj5qSrDMFNqwTGr0VVj56YYi4lBFObRYuBrtuNk
	 /CiOQL+4FNfw6/6FqNkuz8XlZ/TVQYlGncQ4uNVc9t7RcPMVVUpxYFBFM6de8MBlEDGp/
	 AZT7NP2JRLgf6rwKWmdnArq5jmXccWixDLel7QYlgMmabEovjm13rcGdhShofxH9gNR+c
	 Ys9+9zjQY8wP6QUPLcIA3WhJKTu9gSVtO5zNBGhVKT2iFgtebzBfeFDrHoc5YNwfkQb2U
	 R6Irne87TenWl9/kisaLoj2WbF9l7XOqSmL8a7KTt4YpyMDCcJ9W513x7GlUht2D6Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838393;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=y8CdCpq83pjVZOThA3X1ZlwiajXuHww4vuALLe4w/O0=;
	b=1x2wgYVOBplNuqU3Zy1X0PVTu1DWeS0ggg9O1Wp2FshMQvg8IogWtabm6XGSejMGWI1/
	 0L7wi3PcMx9IO0/cNZpEAypPG6722G1J/5d01YNY3CsOE/NC3YuIx84GRR0j1oy1pg4kI
	 y6BIPHxBm9H05z1DZl4RfSAoawh8ufZll0w0YziFjxajzWxtnhtIeVxe4b3XtNGrcAUqD
	 FQmSGhTitZ+2IameGRvJS5a7SrxgJ24P9QL+bybuY6J55I/UjWWYAdVXsdxpqMI7aWZV8
	 DHTU3QYUdWuw4ylx7XfJgdry1Ii97XkyRnC0Se8wP+ZrN4EDdm/X55UnWUnQlJghIDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xf4n0Dac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.6
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011006.outbound.protection.outlook.com [52.101.52.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680CC606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 680CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xf4n0Dac
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cbRxnVPlDaGDwkszVoLVG4ddTG6gq+U4u1253kE3G16SrFy6wtLGQBONgg9oJJ8ZHbsClPW10INRPSuFvPGejaMukzwlE1zkBqsU5AW/thg2Y0VLqCmtNQ0qSu06wqY6oC1Hzm7LQF3fe1vmy/YQyzmA/WT7/bVAEvq+r++xwxYGqDQHZwQXYfk5FqD+Nens5zkqxgXQ0Mxfn/XdaqpZnFSk5erxBy1ZmZmwrHZnjwP6TNAqz/OtmeWLABe6xCeR3pEnt6mdEI5Cy7BtJQkxi31fwTyvFgG7r9DZVoV5n7IM4pAQtezIc1FR1O9AjpfMQlauq+6yhF4wJMvr/LJcdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y8CdCpq83pjVZOThA3X1ZlwiajXuHww4vuALLe4w/O0=;
 b=IyE8rLjOhTXJfNoT/blqnPjspIgUp8adsz55K1dnJt5T+wSCGIuSv9tdWbbTyhPMSa2+XcllmPDP5Nm/l3v1rUiGCxOUeuHgDmN5Q1IIodHPvtoDSoKyJCV/Co93ExQ3d490VlNzpSYAktF1r11aLJI+vFgqciBYtboD/hV0RSF8IiTFOYC5MNzi4rDkFbbO8DeRfYZ88FMkzHxGtMBjC9ifDgPOyIf+13zsjEKKeQxoARkxe3i2xxqnSKtaB1tyOEOFa4TOom5nbZzm7W/FjQ6nHJv9+KEnS3IMXyN4omA3fNPsZ3/Cp8o8v8+PZSRyx4QLxygzGRMFgWw4hBYVsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y8CdCpq83pjVZOThA3X1ZlwiajXuHww4vuALLe4w/O0=;
 b=xf4n0Dacddiu4tv95KguQ08Yk+Mk7qI5QvT4CJnVGbanPGz2yP3b/7Ygwc3rvQ1W5tq5wDArdquzc0CKFB/ApyOZEkQTTLf+5r5lIgZUZc7HTradyPDpCAwaVq76XHopEredXUk/0ZinYkTyUBIylmj2gvrWjjs4fZ2jHpMaqeI=
Received: from PH8P221CA0060.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:349::9)
 by CY8PR12MB8215.namprd12.prod.outlook.com (2603:10b6:930:77::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 17:46:25 +0000
Received: from SJ5PEPF000001D7.namprd05.prod.outlook.com
 (2603:10b6:510:349:cafe::77) by PH8P221CA0060.outlook.office365.com
 (2603:10b6:510:349::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 17:46:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D7.mail.protection.outlook.com (10.167.242.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:46:25 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:45:58 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 11:45:55 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: <netdev@vger.kernel.org>, <kuba@kernel.org>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <pabeni@redhat.com>, <andrew+netdev@lunn.ch>,
	<radhey.shyam.pandey@amd.com>
CC: <michal.simek@amd.com>, <linux@armlinux.org.uk>,
	<linux-arm-kernel@lists.infradead.org>, <shubhrajyoti.datta@amd.com>,
	<daniel@iogearbox.net>, <andybnac@gmail.com>, <git@amd.com>
Subject: [PATCH net 0/4] net: xilinx: axienet: Fix teardown after failed MDIO setup and open
Date: Wed, 9 Dec 2026 23:15:50 +0530
Message-ID: <20261209174554.547951-1-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D7:EE_|CY8PR12MB8215:EE_
X-MS-Office365-Filtering-Correlation-Id: 490e6a8e-b013-48cc-7597-08df561c58af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|7416014|82310400026|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|18002099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	tq6t+yU1cWEoeUZi6BJ+HC2JHcf4zfJbjWAf/glnQVmXcG39e0XbHvMQR7lzX881sj1ppt1evFuxoKI9Z8YhavVbYod2+HH/TXfgpEfpXBR4xeUCN0Fidc2dKKbQ/atwi39D8bfVz9Sjd5WeBAk04FP3cyAvwu56NtpHdU3E3JyExUgFpoSETxeNWRnsq3cV/Dk2Zm9bwtmn9yJCa0he9SvvEYrsNSiFrrvOiz10Y3L5dOuWE8P2GdOil/axdf1UxD1C+3sCtYzAkJL8j4+vR9jhmAbqJc+/smpDtMgAw3LoOKc3wY7Gz3Zco7n65lLfIWMaZfthUxCSgJlpYn+xjJrXZeVQ85VOd7vth+3pLBPg2YR5pE6BoBfmPBnhfcL8C1iapz/8xA5zdX6CgVwMC3x1Rljli2egnP4SSFW36jpw7wPbQ2jLlPEhA3wjgZUBu29GfPIbJQmoNpSC8aQymIV6GGeCXkauHvy48eUJhvnhFvHZxqx1Z6/816bOH82OR39iJK5YC0EEfXYsI9bKz+uExLFCeRK94podB9wDDC4we0MphqpKaxJUw7a+FWUqDocxGUxPMu1p1+Bp4V5HPTZDKKKoYXo4nOFYSdpzSTA5/rv5bdplSxbOHIVSfu8YDj6JzvsHCvJcXhxrc8qgZGCnJ2Dl1X8A4taEklCtHYI=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(7416014)(82310400026)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yGAnpfSzLUM7VRFHLR0af6tNDBhfjdwgu4Cz1s5zbcVO9NwX0gXqqh+xKBj3VRIE94OBkJud6IvpNJuTU3LlB3FVZh1ia/HrzL7z+wAMx7hkDRev97Q69NB574Hjk0Y8laTeNgS/5tCQZYBDYj1/AX33B/k1NCy1G8KMXPEfI8s1NL68jAbOBq7vbyxN6wIRARJr72mU7tnpptbastRi+mx6cUa6t5gePus+e+/PkyD2IHWH7HqGTFbbTDPOMhcTiaPm2mAtEFFvbFb97/umWldKU4JKMYlhqJCq+pEbDiJpwSmeX8C4EUSAnE5+Axmy6PZs6gzV87h+ls8GWHr/sGgdIA/IGm585D/W2iE/tiDZXyL1+ct53LC/IvGWtW2DZAUmRW+6lWpSbqxHiBccPuQ2FFGRO3jbxQj2RR3vPMb1IDMj3NYRgEZ9/R+2zRj+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:46:25.5463
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 490e6a8e-b013-48cc-7597-08df561c58af
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8215

This series fixes teardown bugs in the AXI Ethernet driver when MDIO
setup, ndo_open or resume fails. They came up in the review of the XXV
10G/25G support series [1] and are split out of it so that they can go
to net and stable.

Patch 1 guards the MDIO teardown in axienet_remove(). A failed
axienet_mdio_setup() leaves lp->mii_bus NULL while probe carries on, so
unbinding the device dereferences NULL in mdiobus_unregister().

Patch 2 restores the check of the axienet_device_reset() result in
axienet_open(), which was lost when the MDIO enable was dropped.

Patch 3 undoes axienet_device_reset() on the open error paths. A failed
open left the MAC enabled and, on the non-dmaengine path, leaked the
descriptor rings with the DMA still running.

Patch 4 fixes axienet_resume(), which ignored a failed open and left the
device IFF_UP, so a later ndo_stop released resources a second time or
hung in napi_disable().

[1] https://lore.kernel.org/r/20261114182947.2908628-1-suraj.gupta2@amd.com
---

Suraj Gupta (4):
  net: xilinx: axienet: Fix NULL deref on remove after MDIO setup
    failure
  net: xilinx: axienet: Check device reset result in ndo_open
  net: xilinx: axienet: Unwind reset state on ndo_open failure
  net: xilinx: axienet: Fix teardown after a failed resume

 drivers/net/ethernet/xilinx/xilinx_axienet.h  |  2 +
 .../net/ethernet/xilinx/xilinx_axienet_main.c | 47 ++++++++++++++++---
 2 files changed, 43 insertions(+), 6 deletions(-)

-- 
2.25.1

