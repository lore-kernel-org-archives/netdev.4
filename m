Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814325;
	b=lLZXkzFdkIVLyriaPVVYGXOfhLYYdJGQ9tBG4vTL1CiBCN7v9i7UdNX0VW4iRl6CHT6o
	 KRBa9yTWZ0HhF/dTMhE8w5bVnhNcrXHxBp8KdnmYMS6DlIiIJYLnF9ZaIqOf44RZqc1EW
	 IlCNDD5/6pe7/LJopss+bSCqy7C0gGu8uK805hYxOJyTy8LvnT9TLaHnT+7zW7pGHlzof
	 DoT8OYsfalf3UDfWo4GQk/sPpWmz/mzuTIHjjY78kzD+rauyY/7Y1q/PXFDcbayAgVnYj
	 1EL2kZB1sZJFBuizLBwthPfpQHCMSqmLP1fvgydmnse1sdUM3xRN5IH9gdg7W4kNBfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814325;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=hSkR2Pa6NFkeNucjXIWI3kQB1kf5sfP0ahyNEMzYDVg=;
	b=XB5njSH8ZiMl7L9We0UliY+5d/M27q1RS2vIFPge/BRJc45ahuDfXqLlwYhmetvWhGIz
	 irU78KR11B3PvEUEwhMYH54xTMj9DLkUufQ/+4rIEyAZjVCBqHysBPdhd0yP0EPP6iV/J
	 lFYFrJiDu60PAh2TO0YEcjcMoMzSQiKY5tkVji+bYllfr9r7naNvK8Nrq1ZYnG1RCHhdh
	 NeR/rogHCTqHi9xs8/Fvx7cpeJ9rvRK757pmEkiLHu57xKEH1s16h9Dv1/LfwmB8L1Zji
	 d6X+lLC4opp5AKKTULlrHMGtkji9ZDU5APOA2EQ1SNSidr5yQA7cHPIDJMtHgISCwUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GQCzGBwx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.20
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010020.outbound.protection.outlook.com [40.93.198.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC45606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GQCzGBwx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dVgk1V5voHQ0E5OLVHigYXb63/ZQ4r1mCXqBINbddEwVXpbhWWN0sxD4Vevqjm8uUPFysVO4kyQwk7yhqMlI5lEyElbkQ0FPGXj8lgTwI2ygdCevBid2hbK8G5erJ0gY4Rn4ecNwfY1DIo69J5b5BZsCr6EpXZDMgm/MD2r45+ikFDgspkhHwynI/uSdUfJfmpYqdxYRv4AdU7PfL4vPqWKgTfe6MrtUO2AZrqBbb7WIy6f8X4mSNYgj2qESKE3TeDJ9n0nTy1RMuK426sGp7fevTutf0tLkr3UyuuYCokafKFJqYf/3k0tvM0Hhy8p7nTq7Ulh1zUHu0FzZX1walA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hSkR2Pa6NFkeNucjXIWI3kQB1kf5sfP0ahyNEMzYDVg=;
 b=vsnuAhB2MubO3zd7tdW3NWLJ1Ei6PTPmejCAvrmTT5C1KvLs1poCyTegbrOw5+W3cV2nuoO74r6Kqr2XYLoM87LJj1FDvaW/5QXpMbMVKGYY6y/lFGNkfx9J1xL8ir1SgKMy0JnArdzXny0bSFWxLnS2GYxE4tb4B018AOOp+6+wHWBm3v2PhpNjSQPrME91ND2WbaW0GWqYgl4v0QWiG6TqeKrBxeQllG2ohukCTQ0B3KiBTnHR7DXft8ekrFR6lxeULidh8wVLj97xxFHUlRWG2BHcLFuqhwbANNjnkKK0LAizvxmt6xw1g39IKdI6drZbPWk2TCXnnPIJBThEUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hSkR2Pa6NFkeNucjXIWI3kQB1kf5sfP0ahyNEMzYDVg=;
 b=GQCzGBwx0SIohMIZSeuYQfwpvg58b0DoLF5GG9dkTc8TQxZs2hBfIIJ+minOGiKiZM99FEhZnI0En8ovI+QAN3T8eZVRcR+ydkHBCxOZa09mL/M0FGDexMKsUDpIxoO7makDBxdiQGZAJJsIxHRVBWjC8n2uqsThhO6KrxECHmo=
Received: from MW4PR04CA0264.namprd04.prod.outlook.com (2603:10b6:303:88::29)
 by CH3PR12MB9281.namprd12.prod.outlook.com (2603:10b6:610:1c8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:05:19 +0000
Received: from SJ5PEPF000001F4.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::81) by MW4PR04CA0264.outlook.office365.com
 (2603:10b6:303:88::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:05:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001F4.mail.protection.outlook.com (10.167.242.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 11:05:18 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 05:05:18 -0600
Received: from xcbamoreton43x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 05:05:17 -0600
From: Andy Moreton <andy.moreton@amd.com>
Subject: [PATCH net-next 0/2] sfc: drop siena support and remove falcon
 driver
Date: Wed, 9 Dec 2026 11:05:04 +0000
Message-ID: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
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
X-B4-Tracking: v=1; b=H4sIAOA1GWsC/yWM0QrCMAwAf2Xk2cBWYVv9FfGhpplGJB1NlcHYv
 6/Ox+O4W8E4CxtcmhUyf8UkaYXu1AA9gz4YJVYG17q+c+2IMacZp/CmpGjCGrAn7/1AcRjjGWo
 3Z55kOZ5XUC6ovBS4/Y197i+m8lvCtu39EQO0fwAAAA==
X-Change-ID: 20261208-drop-falcon-siena-6c9997cd78d3
To: Alex Austin <alex.austin@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <netdev@vger.kernel.org>, <linux-net-drivers@amd.com>, Andy Moreton
	<andy.moreton@amd.com>
X-Mailer: b4 0.15.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001F4:EE_|CH3PR12MB9281:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d76fdef-5ae0-42fd-c73d-08df55e44f8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|261021123027099003|261021135927099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rBVyY7LPdSFly0MpZgO25arctAbnoZtZyrsa5pZ6/GEvfG9066qN4IOkehjzwFOQemhMsdTlTua065CfH3lPCzHLA8P4GGutqtp370ykDxn0I77R436D7tX/LcfMdcUC75aqAd3RLBTfLNihwbZzRyYdmX/2xN1HN6cA1JJqTRYy2vA9K1xm76gLX5WPm7Uca1xC5YbVoKLgcX7edFZ9yB4F3lNz9sdmuJMV0dV88lFAjeNs6DL8P47pEDEbdiwotaHWTEhPmvInQ0r7oMYMkhgDJAq1IzFCH9f29Tbn3EL2Jj6ulC09vixthSryZHkk7ObdBXaPOXMx51ufx8BoAiuXMC5yTLtZYwFAtnpAnF15sMTG19Aj3KfjQ1gJhBGF8CVVirT5fsrWtyf4MkpGJPSC71/D+q3ROfM0hwS0tuGmQmwCvlI9HILKcAOX1D4WbxrdzrGwwHogf6V3CwzDsXHIi9VklLtbh1xBvtADKTCMu9twcigjUFMatQtBDZjGYYEnAmWPO2v19LBDLpfoGntXLrWCJOm9bRrGTSJQejmVYo+8DGjb8gBLZUR+Nw1oeUDJxgJ5ggnBolTlxCOxk48oWqUgHepkJ8l5FE+kqkDMTOzFakM0rwwywSDsLrDk7vN/hIrFcDCua29oyGqSGQ1CzGSW8hULVRWHz/QbyZUx//T2YpD2XsFbTY/q9RgaU6OFqHDrdSpmGknhzTkMGw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(261021135927099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lLf2fg28hOsFDW8H+LpAIZr4f7XTLx/Ya3xU+f8PhNaAbW65/D8DyoXtJVo+BbRqIqCLnQARGp5G4yN/EM8Ck8vlGb7b0SOtd08UDcF3YsN8j2rfVt9VafhtWyi6aSSaUhTegbAHTn6yxOE8h3WP9Yvf9poFnJwXy+q9gI51ZsNbsMXA3MaEMumnYKuYhnxjzG0wDnLHfPZodEcfQ7nYUsOr5wv6lQ3PAPlyOoGpFFhXz5yVvGpV7fRdHRdUyBPq1wgjHMxBlRrWBOnvUgyfPf0XN7I7q87fXCNmibKGuEqMe2hyXLuwI13ZBcskhrRi3Wmi418xdyZ74E4qUb7k5MeLjfcTw4gqnmj/4NBXEvchAfBIRk9ZWry359KIi34nvQk2wNztWf74F06puS/elx+78qfgvs1F4NXAHPvA0Kq6DIEzehuvtL0TU/aN3/lm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:05:18.4317
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d76fdef-5ae0-42fd-c73d-08df55e44f8b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001F4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9281

Vendor support for SFN4000 series adapters ended in 2014, and for
SFN5000/SFN6000 series adapters in 2021.

We do not have these boards in our lab, and do not build or test
these drivers. Drop support for them.

The second patch removes the sfc/falcon driver. It appears that
there are few or no users.

Signed-off-by: Andy Moreton <andy.moreton@amd.com>
---
Andy Moreton (2):
      MAINTAINERS: drop support for sfc/falcon and sfc/siena
      sfc: delete sfc/falcon driver

 MAINTAINERS                                     |    5 +
 drivers/net/ethernet/sfc/Kconfig                |    1 -
 drivers/net/ethernet/sfc/Makefile               |    1 -
 drivers/net/ethernet/sfc/falcon/Kconfig         |   22 -
 drivers/net/ethernet/sfc/falcon/Makefile        |    7 -
 drivers/net/ethernet/sfc/falcon/bitfield.h      |  539 ----
 drivers/net/ethernet/sfc/falcon/efx.c           | 3203 -----------------------
 drivers/net/ethernet/sfc/falcon/efx.h           |  273 --
 drivers/net/ethernet/sfc/falcon/enum.h          |  167 --
 drivers/net/ethernet/sfc/falcon/ethtool.c       | 1363 ----------
 drivers/net/ethernet/sfc/falcon/falcon.c        | 2903 --------------------
 drivers/net/ethernet/sfc/falcon/falcon_boards.c |  761 ------
 drivers/net/ethernet/sfc/falcon/farch.c         | 2859 --------------------
 drivers/net/ethernet/sfc/falcon/farch_regs.h    | 2929 ---------------------
 drivers/net/ethernet/sfc/falcon/filter.h        |  269 --
 drivers/net/ethernet/sfc/falcon/io.h            |  285 --
 drivers/net/ethernet/sfc/falcon/mdio_10g.c      |  332 ---
 drivers/net/ethernet/sfc/falcon/mdio_10g.h      |  108 -
 drivers/net/ethernet/sfc/falcon/mtd.c           |  121 -
 drivers/net/ethernet/sfc/falcon/net_driver.h    | 1336 ----------
 drivers/net/ethernet/sfc/falcon/nic.c           |  510 ----
 drivers/net/ethernet/sfc/falcon/nic.h           |  507 ----
 drivers/net/ethernet/sfc/falcon/phy.h           |   47 -
 drivers/net/ethernet/sfc/falcon/qt202x_phy.c    |  493 ----
 drivers/net/ethernet/sfc/falcon/rx.c            |  978 -------
 drivers/net/ethernet/sfc/falcon/selftest.c      |  815 ------
 drivers/net/ethernet/sfc/falcon/selftest.h      |   52 -
 drivers/net/ethernet/sfc/falcon/tenxpress.c     |  491 ----
 drivers/net/ethernet/sfc/falcon/tx.c            |  645 -----
 drivers/net/ethernet/sfc/falcon/tx.h            |   21 -
 drivers/net/ethernet/sfc/falcon/txc43128_phy.c  |  558 ----
 drivers/net/ethernet/sfc/falcon/workarounds.h   |   41 -
 32 files changed, 5 insertions(+), 22637 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261208-drop-falcon-siena-6c9997cd78d3

Best regards,
--  
Andy Moreton <andy.moreton@amd.com>

