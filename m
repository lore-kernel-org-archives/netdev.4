Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.188.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911038;
	b=o5AG0wCDeUQFOdEehthEstrxHPee6/F7/ztgr8mzCnuDHDwOyoMtm0zvXvoEMdpYkD+v
	 E7whjtyFnpOhrs1dVUeZfF2sfr34gMpUA6PHqmh7hkgVDQdE4Q2GFF3HnuKupy8dnY17o
	 Qy854W9yOKmvNM3MaDJP7Gte2DPv+4N6JOv7F1Vv69qAxMOqvFKZfKw974sv0jeK0/L7W
	 ojtslE/deLnlSPbGYAv4sBDUL7AW1rHGZIZd32O0XlnzZJ00zJVhM2plGWUt0zZonibE8
	 YVpzT/S1uJoDaK39G2uPmD1DZSMmrWj26kr7xNTxkKrSnKcrHE0zOrVTKQHGR3ZTNWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911038;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:X-SEPP-Suspect:Received:Received:Received:Received:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:Authentication-Results-Original:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CodeTwo-MessageID:
	 X-CodeTwoProcessed:X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-SEPP-CCCVersion:
	 X-MS-Exchange-SkipListedInternetSender:
	 X-MS-Exchange-ExternalOriginalInternetSender:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-SM-ruleversion:X-Microsoft-Antispam:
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
	bh=FSx185HkzGgCSBChbqA9+n/0ACTyMpSjaGzXwsBg0yc=;
	b=aukZVWwW/djj3OO3O7CH4dGysfnkMLHaVsC08VV8hB8Mejzn3s8eim1sjVvNBHrwQ9DA
	 EZvc2tZ1CnyQhtUh/GHmPSbO7LE89znL2gXBYnbRJndZzOZ6zA1nKiytR0haEWOcdjyDp
	 PGuGIixuohpocIbrQLtd+GEDTNL+/j+q1qdiWgq4P3x47uoWAjeSxK/i8F8aCoruBwVOg
	 7Ewgrs8Tny+FKLICSg2WxquOVu+gZFuDWVgftBvQEi3TS1+CA2WyMDfEmbIori+McKLwa
	 UKaXwWGXwIsWf1nErWHq5ltX3W5d5Ul5YmYeOZxDuqgGevNRwzYCOjNhl0NEs3blPDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=ML+NZvS1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.188.78
Received: from GVAP278CU002.outbound.protection.outlook.com (mail-switzerlandwestazon11020078.outbound.protection.outlook.com [52.101.188.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231F7606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 231F7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=ML+NZvS1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aLAD8VDCXeqGQXrU3J8/kk0m7zbCcXgr1U5kkqjjshh75V/3iP/aXHjKGyXLAQ8bEm1W8ts3wnBbgeF/uOGNiPciZn6vEsFogtUPZbYaduaSfLGE/xGcGGv0y2QITk1NSk/A1HlY82aJtxwaJxK9r4CfIcaFzZ9wMt0/QVXYxVWuruM6jHS405tYEWM7R7amgXRBTcBcjUeldCiSG5KOzMwIHqN8C1dIPnCJ+g855svyKsahS16gUy3F4oTNtw1uLyFd/XauvFzo3BCRzw9bJzgILM9yEBrK6Asl/KqdPk/ktYeRgKucIdvidf2XjD07cmva3RwrQ9MBL6MUpdswiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FSx185HkzGgCSBChbqA9+n/0ACTyMpSjaGzXwsBg0yc=;
 b=jCuVlP7hUqxTlhBV27eCA14XLv9JB5Fk8lWNQOynVBPbtr3LELDcFFXfoAeMjx0Wxs9fdSfBvkTtd9W2q3vpln0f1S3wu/35+g/aOMD5du7N8rlejma5L5uJUljxboqJ6Qz+1tje5HneROSqaQMoPpsGOlo9n3mrZwP90iIoc1bXJMoy+2PeOs2eoM2H2HyM2WWVpeIgm4+keVR/pHEv3JoGBnrc3t5URhcnqsyDj/1mUuDe0OnotR1YlOVXQV+NtBNxq8cCg8lpI7ioohxan8SVCzY44xttT/SjcgTosZYP5Rm0otExS9qf9q+ki0z2TISpew/8Gvrry3Xn2fYYIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.86.4) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FSx185HkzGgCSBChbqA9+n/0ACTyMpSjaGzXwsBg0yc=;
 b=ML+NZvS15gs4/02X3lackMs7jIO4j9twflg1FRUKwq8F7yr1H4G3LQEI325DpcBK595llvRtOe23d5qInRdIAuQjXVbJZ9xUeOJyoKjLdGQ2VP2qfq+rVmF7WJcygYZtapzwM6piV7WChr8/ETwcRo73vSbgBEh9hyzzgkkaJgY=
Received: from AS9PR06CA0239.eurprd06.prod.outlook.com (2603:10a6:20b:45e::35)
 by GVAP278MB0835.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:56::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 13:57:11 +0000
Received: from DB3PEPF0000885C.eurprd02.prod.outlook.com
 (2603:10a6:20b:45e:cafe::aa) by AS9PR06CA0239.outlook.office365.com
 (2603:10a6:20b:45e::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 13:57:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.86.4) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.86.4 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.86.4; helo=GVAP278CU002.outbound.protection.outlook.com; pr=C
Received: from sy-deliver01.de.seppmail.cloud
 (2a04:d480:4400:11:f816:3eff:fe57:da56) by
 DB3PEPF0000885C.mail.protection.outlook.com (2603:10a6:18:3::607) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 13:57:10 +0000
Received: from hz-glue02.de.seppmail.cloud (unknown [10.11.0.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jlZ5K5mm8z2ykx;
	Thu, 10 Dec 2026 14:57:09 +0100 (CET)
Received: from hz-glue02.de.seppmail.cloud (unknown [172.18.0.6])
	by hz-glue02.de.seppmail.cloud (Postfix) with SMTP id 4jlZ5K4yWxz22Qx;
	Thu, 10 Dec 2026 14:57:09 +0100 (CET)
X-SEPP-Suspect: 8c41baa91b9b4493986e2b59023ecf2c
Received: from hz-scan04.de.seppmail.cloud (unknown [10.11.0.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by hz-glue04.de.seppmail.cloud (Postfix) with ESMTPS id 4jlZ5K4BjDz1wNT;
	Thu, 10 Dec 2026 14:57:09 +0100 (CET)
Received: from hz-scan04 (localhost [127.0.0.1])
	by hz-scan04.de.seppmail.cloud (Postfix) with SMTP id 4jlZ5K3lKjz6qt7;
	Thu, 10 Dec 2026 14:57:09 +0100 (CET)
Received: from hz-m365gate04.de.seppmail.cloud (unknown [10.11.0.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-scan04.de.seppmail.cloud (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 14:57:08 +0100 (CET)
Received: from GVAP278CU002.outbound.protection.outlook.com (mail-switzerlandwestazlp17010004.outbound.protection.outlook.com [40.93.86.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by hz-m365gate04.de.seppmail.cloud (Postfix) with ESMTPS id 4jlZ5H27kXz1xn7;
	Thu, 10 Dec 2026 14:57:07 +0100 (CET)
Received: from DU6P191CA0046.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53f::20)
 by GV0P278MB0179.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:35::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 13:57:04 +0000
Received: from DB1PEPF000509EF.eurprd03.prod.outlook.com
 (2603:10a6:10:53f:cafe::a6) by DU6P191CA0046.outlook.office365.com
 (2603:10a6:10:53f::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 13:57:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.220.33) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.220.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.220.33; helo=de1-emailsignatures-cloud.codetwo.com; pr=C
Received: from de1-emailsignatures-cloud.codetwo.com (20.79.220.33) by
 DB1PEPF000509EF.mail.protection.outlook.com (10.167.242.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 13:57:04 +0000
Received: from ZRAP278CU002.outbound.protection.outlook.com (40.93.85.18) by de1-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Thu, 10 Dec 2026 13:57:03 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZRAP278MB0525.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:2e::11)
 by GV0P278MB0993.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:4c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 13:56:59 +0000
Received: from ZRAP278MB0525.CHEP278.PROD.OUTLOOK.COM
 ([fe80::f383:28c1:ea22:fb29]) by ZRAP278MB0525.CHEP278.PROD.OUTLOOK.COM
 ([fe80::f383:28c1:ea22:fb29%7]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 13:56:59 +0000
From: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
To: netdev@vger.kernel.org
CC: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
Subject: [RFC net-next v2 0/1] net: ethernet: add MEN Z087 driver
Date: Thu, 10 Dec 2026 14:54:22 +0100
Message-ID: <20261210135423.51961-1-dev-josejavier.rodriguez@duagon.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: MR1PEPF0000EF6E.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:508:1::70a) To ZRAP278MB0525.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:2e::11)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	ZRAP278MB0525:EE_|GV0P278MB0993:EE_|DB1PEPF000509EF:EE_|GV0P278MB0179:EE_|DB3PEPF0000885C:EE_|GVAP278MB0835:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d53ec73-2e56-4b4a-a6fc-08df56c57c37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|18002099003|38350700014|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info-Original:
 t/cl7XgscQJ6fpyMkpE68ABLVSrzNPM2l96zgBN0YE+uWbmeKrVLOonqOGtwJQNRQua/1NItw093F/4IGB4Il47u97TnvDORfgkIolPCOcWNtTEjXXF8fzyHBjsRQrNJqmp19ylOFUuFAf98IjG2HjLHU6hDU0p+cy5TytLeDNySICNOjspvARL8/u/7/aDNnkZMesWKYkBL5zs4Op1vbboQECuAlr9LYAZldD54M41TFPucmsKniL0QXK3o1PIXb7PSgT0gDCK8e357X9ZmsrczceJNhRqhN2srWP189Us76jySk2N98L/p7JDAiqatkdfq4Rch74ZvrfO33k2WM1I/RCJV0dU3f1o4a0IrNkpH2eIGTfe0FO9imBLnm1KiBDIKL8xRvmlAAjMmOfr2/+zdKN5Bl9EGy8dX57eBF6jX6sI3lxTTdDfVt3kqtflAGVs9D7n/tHl6TE3xp9vRhmpnnrhiExAdnLAz6y+NdWwBFUPiAoSxJtlwwdJnueUcXOMwprNzAZnyRTkTJV94qMnNgVpAhAUtxYD1/MWg6zDWNSH33UUJw/FU6T6zhK6e+0qyWnpYDpl+Y0hIH3l1liQ8CWd98AwRvKX345M/PfFuCjwTiXL/5uop8DBnzdWwRYllND6FsBy96/sA1GC8pnWcJMxFRSFkFULLBe+RS2A/QotVSu2jmD9ApnH0RBCvuXp8VeryZFyVmDzKT0lgGygFHcVbnR4IIDkGPNLfP+4=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZRAP278MB0525.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(18002099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: MMmNzCnF9kWSIfUlLTUgQG5iPQR2Bd9O0vcn8M/vxS/IxRY8qHgnQH3TBpq2VKoE6yYo7D4+SczR1MXM7SAjhERYNmyv7hDg5pnTqqBgm4s+5EO9ghGhKCTfaHOFEA8+UOPZ3r1y+n75rT2g7mcqsuoMgB47XjNys2biaarrM3xdUlHkVPn+2nTB3QDqF1lLQ9T0mnHiX+tBh6SbSMzXWAuGYLHLhCCZ5OXnQ9+En//kjGBabj3gttKkmSpims1dQORtt0ZC/pInuu1SI1xLUzvScN79crLX8ElTGj1ZlQ/aGdANxdVEiYGhgqXCcmgTIJIC5peQ3BeKXfZbJ9Ul7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB0993
X-CodeTwo-MessageID: cc0db4a1-5d5a-4e16-94f0-fde0b6d123b1.20261210135703@de1-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509EF.eurprd03.prod.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 03cfaa16-d079-41e6-dd9e-08df56c575e2
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|14060799003|376014|82310400026|35042699022|36860700016|1800799024|23010399003|11063799006|261009223027099003|6133799003|18002099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 qGgzr2ACbxE3juWv/BfSnCefhlYTwPEu67hIlPdGA+8zIRiCT0VE3bDZC3WHzLFgHqezFr8/vRm/i9HQ1cmJ38dhowLBC9Pt/nEsZRvjSdFA0GbS71YYKXSJZf4tID/mYcqgkoL9l/MTnRlbBWnXmEb9hKLV9iU+yFU9xLDilo00ydM1Lz3wIw9hqyprZN//xh8qvqfct52nnylK0Z3sHjz1YyFZvtAzWvqe6rU4GdoXeXV2/MUzkytmpblHGtoLkuEtYIDTKfzQF9o7nlvLU+ppJOQerq7g/+imYlb1Sw7gCI1GefscCudgv4xM5H6qWAdxORy1lL8Pt6Ail68/HqiNNc2gqMSqjLziDmS6wFUBXPDg6RVdni2qIjpI0gED5B4zkBSda79ey1eeeCV3A4wvKpoq2GhKY3Tfwo3jRuXn4c/+srsQ465j0RTnY8q78dqJazlqfk4q4Y++/2DapBQu2rCJ0jB6ZWKMXzCS8Om5GG1eb2JbgcIvoBg+FmjeHHArm7lAVOgRcRCAw1GHXN5+sy+1BkLb1MELmB4f/DCb7roAuR3KwRZWNLhdXoLvTyyWAsafzqYnYqZM6uU5ysDKmrKqHd/jEa4qzwUdQz7vrQbMUIwoaVnIpQ3pTCm3djls4E+JTYjXGcl3CqLhj94mWp0/xuhyYOB96HbMv5xBBWFu9LvjRXiTzOg3BmJZwbYii+yd2Q4Ysc3bWpZHdA==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.220.33;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:de1-emailsignatures-cloud.codetwo.com;PTR:de1-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(14060799003)(376014)(82310400026)(35042699022)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(6133799003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB0179
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.86.4];domain=GVAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.86.4];domain=GVAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB3PEPF0000885C.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	70ad30d4-dafe-48a8-9651-08df56c578a3
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|10070799003|36860700016|23010399003|1800799024|376014|35042699022|5063699009|56012099006|11063799006|6133799003|18002099003|261102123227099003|261026140227099003|10067099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	GJXY9f02Dvq+dU1U6c1ZuU5gAurNXySa5yN26GIG9n/Pv9Q4AL8GaeIqmW2uOWJbTVhqpbrLDsatQ71cEDYs/XbsJh/RYjaCxKnqMcsoICYMiXOXyXsYo9QNsFpFb+/mNjE9a/Jv8wEOKYJL6IwjeA8RSEaeCeBO2CEcZrZWbMhS8r2VJGk11xxOtxRHyVbesBL0/HGrd5ioGMlqSre/ACpPxDFwczdNWWIJpeimCa62koOguv6A+9y8U46CweBq26fMBz3s/qtogtmfqQ9HIejS19getEz+MDhigffneS9JSTH6FBJvyoegZRWRZVrcKFGCAekURg6Rs8pbNILWTZj4ZdKroPNKOtUnkyMeHoP9R5D+yXVuSkwm0XvEhXbr6zP8+aoD1VaJwktQTDEk5euxHhhOU4HTuJe+cVFjDK8FvGDZtxLzj4AH1zDHbTT6yji7M3eGZ2YuK3BAdGVk1vnhq2C5EdgzsKn7ED5ypdCLv1GK8y740yhdjkZ9m2fw+P8AvElKfsLMWJAnKlOtdP94sCwVW/rOn0mzgTQ7XYJAZTuHPA5tcf94ws+x+G9OmzsC6bThEIIUU8MfybAzjLhHcOlpqnXe3qkHsbcGRdV/FotH9zc6Sm8nNXdSBrgMCP2zKx3KkEHbEuV8zLg/MUKWvOo2e69c+jU0B3TeJxuKE4LWziy5QBQNTcmjTzXcTAIHJWe5hK/z868VBrLeE//iIMLXAsV8nT/JRTG41K/cxfM1d/CzBzrwSNGa3zJmJtZNFKgySa69DiFEipV0t8F73kxqJ65WEoiWQFqsrs2vAet28opsSWlyIji6zMBPr9QmUX6HVniFaaAfnOrLGvD8jLaKdX6BOzD/HJylNbuw7lSoys0oSCqnIFpYmlj0Gqj7Jw2UukDXLDO1Ft0fk5XVHPYqPm5JB746oXl1gWI/9Q7bBl0Kvs286EkXo3mk
X-Forefront-Antispam-Report:
	CIP:2a04:d480:4400:11:f816:3eff:fe57:da56;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVAP278CU002.outbound.protection.outlook.com;PTR:mail-switzerlandwestazlp17010004.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(82310400026)(10070799003)(36860700016)(23010399003)(1800799024)(376014)(35042699022)(5063699009)(56012099006)(11063799006)(6133799003)(18002099003)(261102123227099003)(261026140227099003)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261022075727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yJXi2VT8vUA/VOhgGUGQe0RTJVUwLoCMIf5FrE2iT0CuYJCvAHOtboFJqkBkpv+2eIUVD/lz/G+SOI/7ZfuQTRu2bRI4zbPgKzzsshepEdPdxvMFGz6r42XDIWT/fmqSdXvDnyViAdnNXx01VeMN8Z0jkbm1/ynkV2xfehNql+JSckWplocMAV/oovAdxeFOIUWfVBivlTSx0c7CRz0mTVoEDU3MFcyu06U7Kc9iTGKNoBtLWRTuSRRK+g9hcyIa/13DbTSVgnZloTf6zQegjm3UGJa31PC4aMcpAnxik93Qn5VN/2/mA3XxFBafnGmKuNovVpEwz1xIFezS2eXhX+gR3g4onjEv7EqGHcE86aNpvtx/k5/47QoXywkhise69BZ9LIPlSHSGZ83zxpxL2KLnrP86eBWFJ5FOWkw1YaEm20ZKEK+QWQledav3XRXu
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 13:57:10.1357
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d53ec73-2e56-4b4a-a6fc-08df56c57c37
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[2a04:d480:4400:11:f816:3eff:fe57:da56];Helo=[sy-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885C.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVAP278MB0835

This series introduces an Ethernet driver for the MEN 16Z087 IP core
integrated in MCB FPGA devices.

The MAC implementation is inspired by the OpenCores Ethernet design and
connects to the external PHY through an MII interface. The driver
supports 10/100 Mbps operation and half- or full-duplex modes, subject
to the capabilities reported by the MAC. PHY management using phylink.

The driver also retrieves the interface MAC address from EEPROM
implementing an I2C adapter.

Thank you Andrew Lunn for your helpful and constructive comments on v1.
They were really appreciated. I decided to move LED management using
software nodes so this v2 won't have got LED support. Some changes
are needed on phylib to support it and I am working on a solution
for that.

All comments/suggestions are always welcome.

Regards,

changes for v2:
* Reduce driver verbosity to only 1 line on probe
* Remove supported board dependency
* Move PHY management from phylib to phylink
* Remove PHY dumping on dmesg
* Remove PHY specific accesses from the driver
* Remove unneeded memory barriers
* Remove unneeded defensive code

Jose Javier Rodriguez Barbarin (1):
  net: ethernet: add MEN Z87 driver

 MAINTAINERS                                   |    9 +
 drivers/net/ethernet/Kconfig                  |    1 +
 drivers/net/ethernet/Makefile                 |    1 +
 drivers/net/ethernet/men/Kconfig              |   33 +
 drivers/net/ethernet/men/Makefile             |    5 +
 drivers/net/ethernet/men/z87/Makefile         |    7 +
 .../net/ethernet/men/z87/men_z87_ethtool.c    |   73 +
 drivers/net/ethernet/men/z87/men_z87_hw.h     |  217 +++
 drivers/net/ethernet/men/z87/men_z87_i2c.c    |  233 ++++
 drivers/net/ethernet/men/z87/men_z87_i2c.h    |   17 +
 drivers/net/ethernet/men/z87/men_z87_main.c   | 1220 +++++++++++++++++
 drivers/net/ethernet/men/z87/men_z87_main.h   |  118 ++
 drivers/net/ethernet/men/z87/men_z87_phy.c    |  229 ++++
 drivers/net/ethernet/men/z87/men_z87_phy.h    |   17 +
 drivers/net/ethernet/men/z87/men_z87_regs.h   |   94 ++
 15 files changed, 2274 insertions(+)
 create mode 100644 drivers/net/ethernet/men/Kconfig
 create mode 100644 drivers/net/ethernet/men/Makefile
 create mode 100644 drivers/net/ethernet/men/z87/Makefile
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_ethtool.c
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_hw.h
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.c
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.h
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.c
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.h
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.c
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.h
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_regs.h

--=20
2.56.1

