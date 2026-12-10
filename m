Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.167.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911044;
	b=turPQlm4BB35PFqML6zHS4PoD7ME+/h0S9m+Z5FEycTS3S5y7I+hmEbwblPNd/B/SWFu
	 AEdFayQPM26m9Ld9V0k0HVDBM36dBaIokNIxztJFkEdRNpKf3N4oO1GHlxJKco5/0mXdw
	 I9Y9AdY5nukSbVXW0xI9V4t207E/nFLE6KXXq9iGxN+E3AotZI4UCZ7Qy38PvztTSUDQp
	 DGKGlmEZcA2s/y9YQq52eIG1RvmNK/ljlZd8kyJgVV0dNmw/TUoikxZz4jkgfp++Tp/BG
	 OzHNcdMLs/XeeXH28Drk/2Ibe8xi9xyrwWsNuJBL6PZXqHEHwzQzXVCHNoBMLryekdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911044;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:X-SEPP-Suspect:Received:Received:Received:Received:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:Authentication-Results-Original:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=U/ufjpPTP9P6yHXtJt+MWkQQQ6Tq8ndOeaR5YnceP28=;
	b=xyUjQ4ga9fhWFgviSBL7aXDsAMZMcY4rzeLomDvQrFKIhLC4zhOdaU0/I9Zg6jpmCaFy
	 5d7qoC/rr2HnzQltNDJ8Oke9+PkdIZ7Ylx2vlc1S5u+Rg1Xt8JE8yN/k+Wx1P9mmqQvDc
	 HGnBY6d/iH7UyWNs0HnSrLz6LqJzc/uDMivWxQbDE6uEwwulq0fng0Rbyi2avqucKzB26
	 jxfSQeaR+MRjep4zGTl4djzB6wq6LAn7nq1XGHxU9RE9ju9qqLCAu8vK+Gn+Ucj+0L8Os
	 WcT3h5s2ei2aH5AYhX5hK6Y4qs+vF4SCPskWPiL6e8dvEsXGTMB5TiydhRFvq0Yf+5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=SloLeZMv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.167.117
Received: from ZRZP278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazon11021117.outbound.protection.outlook.com [40.107.167.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD6B606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=SloLeZMv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PyWmoYRTKAZwZo0eIlq7DQk1K3ca2tAHIGeZHz+2+C7Kc6pwWZbv64CBAbxDmjd0lo+n7BD2axReLIy0R4lLFEFflewHPCQonAITPN75MkkoT4NxnU3e8RcmWzU051IIR3kOoWeurG8viMi9ZOMx73mPoX9B/WpRWLNP55ev4iKxKRjexqHBjE0A9o+w9FyasWn+VcR5xT19wzlUWCBOpqGQ/FhwRWMyXVWhhDT9Xixm+Ftk739+F1cffX0kTaZ1yJ0QUMDYJDv2aAzD8g4pljTfVTgxQjWBzZlQEg7X+AHXEI+YnTrMo2/f8tMf6tl4M8cNNrlV0VZP2ZJJP3lLkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U/ufjpPTP9P6yHXtJt+MWkQQQ6Tq8ndOeaR5YnceP28=;
 b=KRqf9DXKCawl6hLsO9dYaAJtMx7tkClTEuMz+LWTZ31exUf2blPcz50zKh/atoG57sXXXBiv5/r4t6YPUpczQwO/9mO6I/GK21i77e653eoKO6NePXy7iTfxOz2dDIv3o5GTHw8AA5zr0FoTNMR4QF8kclJJrGwQJyFTGscC2uc5FrFt5D8gDL+zSTQopCSc2ybzQpQSwDRv5H+UOKjCLNcTdhdZw+5PM59cTFycqGa4zF7rMLUI3AeCv0Ora2LFvDMOvNAK4GEb0+WBuv9nws17gEVxhrQZufGF+e9RZa1Z/QQfOTZiIvQA1EKpVn3wlAeeIp+JFix0YpRPM8Wv+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.85.30) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U/ufjpPTP9P6yHXtJt+MWkQQQ6Tq8ndOeaR5YnceP28=;
 b=SloLeZMvYpBYd7v1LnUvw1IGqBKaKipf/SMymOAZ++n/rm9tw34lFTX5sbT3SXHr8GfUuThr2mPYEOYFgtBC/q/43bpah4VjQc+zTufie3k68pMtkI3aUG8j/FBvA2rmxJMVjrOJOW1tBDTrm/QDbm/8PK2WhJeHzEuYTzMoVnU=
Received: from AS4P251CA0025.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:5d3::12)
 by GV0P278MB1993.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:6f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 13:57:14 +0000
Received: from AMS1EPF00000099.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d3:cafe::2) by AS4P251CA0025.outlook.office365.com
 (2603:10a6:20b:5d3::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 13:57:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.85.30) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.85.30 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.85.30; helo=ZRZP278CU001.outbound.protection.outlook.com;
 pr=C
Received: from sy-deliver01.de.seppmail.cloud
 (2a04:d480:4400:11:f816:3eff:fe57:da56) by
 AMS1EPF00000099.mail.protection.outlook.com (2603:10a6:20f:fff8::206) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 13:57:12 +0000
Received: from hz-glue06.de.seppmail.cloud (unknown [10.11.0.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jlZ5N3c6Wz2ylG;
	Thu, 10 Dec 2026 14:57:12 +0100 (CET)
Received: from hz-glue06.de.seppmail.cloud (unknown [172.18.0.5])
	by hz-glue06.de.seppmail.cloud (Postfix) with SMTP id 4jlZ5N2QcDz1yRB;
	Thu, 10 Dec 2026 14:57:12 +0100 (CET)
X-SEPP-Suspect: e78088198226488a93b338866080df02
Received: from hz-scan10.de.seppmail.cloud (unknown [10.11.0.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by hz-glue02.de.seppmail.cloud (Postfix) with ESMTPS id 4jlZ5N1Nlsz1xTT;
	Thu, 10 Dec 2026 14:57:12 +0100 (CET)
Received: from hz-scan10 (localhost [127.0.0.1])
	by hz-scan10.de.seppmail.cloud (Postfix) with SMTP id 4jlZ5N0vZzz4hDT;
	Thu, 10 Dec 2026 14:57:12 +0100 (CET)
Received: from hz-m365gate04.de.seppmail.cloud (unknown [10.11.0.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-scan10.de.seppmail.cloud (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 14:57:11 +0100 (CET)
Received: from ZRZP278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazlp17011030.outbound.protection.outlook.com [40.93.85.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by hz-m365gate04.de.seppmail.cloud (Postfix) with ESMTPS id 4jlZ5L4ZHsz1xn7;
	Thu, 10 Dec 2026 14:57:10 +0100 (CET)
Received: from GV3PEPF0001DC03.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::316) by ZR0P278MB0185.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:33::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 13:57:05 +0000
Received: from WA1PEPF00009B3A.eurprd05.prod.outlook.com (2603:10a6:1d8::118)
 by GV3PEPF0001DC03.outlook.office365.com (2603:10a6:158:400::316) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.688.15 via Frontend Transport; Thu, 10 Dec 2026 13:57:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.220.33) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.220.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.220.33; helo=de1-emailsignatures-cloud.codetwo.com; pr=C
Received: from de1-emailsignatures-cloud.codetwo.com (20.79.220.33) by
 WA1PEPF00009B3A.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 13:57:05 +0000
Received: from ZRAP278CU002.outbound.protection.outlook.com (40.93.85.16) by de1-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Thu, 10 Dec 2026 13:57:03 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZRAP278MB0525.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:2e::11)
 by GV0P278MB0993.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:4c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 13:57:01 +0000
Received: from ZRAP278MB0525.CHEP278.PROD.OUTLOOK.COM
 ([fe80::f383:28c1:ea22:fb29]) by ZRAP278MB0525.CHEP278.PROD.OUTLOOK.COM
 ([fe80::f383:28c1:ea22:fb29%7]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 13:57:01 +0000
From: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
To: netdev@vger.kernel.org
CC: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>,
	Filip Jensen <dev-Felipe.Jensen@duagon.com>
Subject: [RFC net-next v2 1/1] net: ethernet: add MEN Z87 driver
Date: Thu, 10 Dec 2026 14:54:23 +0100
Message-ID: <20261210135423.51961-2-dev-josejavier.rodriguez@duagon.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210135423.51961-1-dev-josejavier.rodriguez@duagon.com>
References: <20261210135423.51961-1-dev-josejavier.rodriguez@duagon.com>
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
	ZRAP278MB0525:EE_|GV0P278MB0993:EE_|WA1PEPF00009B3A:EE_|ZR0P278MB0185:EE_|AMS1EPF00000099:EE_|GV0P278MB1993:EE_
X-MS-Office365-Filtering-Correlation-Id: b532cce0-615d-47ad-2f7c-08df56c57db6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|56012099006|261102123227099003|261022115727099003|261022075727099003|261021135927099003|261021130227099003|261021133027099003|261021121427099003|261021123027099003|261022113327099003|261026140227099003|261026130827099003|261028144727099003|261022105027099003|261026121527099003|261026135527099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 RCp2gLyMwj7mmXFZdR2VY/fGZRB0RVDdXbyF2dhyUFzNWA84wuGfcO8oZSAMAWlw17jFy5k9TpzvTfIiup0P/Ui0la8k+RxeAAqalL5jZGK2NQv+LLu0HK78MsPnHpqs5QUVvTYbEpMAzRfo01kvXnduhOWrj5NCrUt1G4LAF0R9Al2s9VRYLztbWNRf4uOHpV/2ixTIonEBuBVl0BxG/Nlb7ws+XN0UXGrp336Pz/WB2eDTu7ynnyjQexwvJbo3dDN2Q0+zR7vO2kzfQ+PDNa5qxfF2ayQm7NellEQEM2IIIbcbH2XTpW+bNdNvCocjpjCbNme+BNap9TTp18r7Hqae8n7dvQv1YWHaL6LqBQ4Zkrs9eoq1ckqaeYicYlg08nes5PfSAxe/n7LA+ZIJZ/tWLyG7LbJ+CdI5trRb//XDjjPjz9m272RRwqqQ2v1Qll/t9VxMt37bu2Xxiu3gOy64MncvrDOnZDbFtYRDzD5i3eSlLYg4BowK+jwiwWRIc8jQcgjWZzaLkv0uLPtovnWb79dz0jz1TjxZJu26hisR4akccI2hPwulEOTLduxUUYdil5kyyufwzyCmFownmpm/AHvvyvmc519RwlUBDs2CFPzvloTQV+91HIYYOH48+sZkI5vYQwNM6ofLXcjXJCFrH71qnDF1n/PrH569yGLVFN9oIlvScK/XQUlnp4A2/Yjcan92j4kDPe1YyPY3Vznxz1WPFkBEys5ZKinl26I=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZRAP278MB0525.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261022075727099003)(261021135927099003)(261021130227099003)(261021133027099003)(261021121427099003)(261021123027099003)(261022113327099003)(261026140227099003)(261026130827099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026135527099003)(261009223027099003)(6133799003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: X3GMxxFArWqXPe2DTatjQFPCLfp4YePEma1tDAAZmBkQVI0AbUT4+UoCpnBMZxAuG0Trd4M1KvAD4IWBDbARN4R7Elo3sMHZaPcn8nb/yokMOb5LMnmB8e023H6S5t/+jk0N3lth0HbvVlRXdAcn6Oy5170JbVapL36oS0zTPsIJqUVMWT1GzQHTfsZyvqKl5Y9lfIx12vb2XCxj6KM61+BLpDahUFsd1hu1NBDklALiyIToRtWdoPQ+gfG4OkolQNN8gWDWSC69EwAv6juqsZGreaaCFNgJK0y3jFmC2HSXBTYKKK+1Z2Y1fl7Am+g7NERrX7EW63Ij+RxmX+AFzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB0993
X-CodeTwo-MessageID: 94b0795a-fc88-4bbd-a81f-41efec2c22be.20261210135703@de1-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 WA1PEPF00009B3A.eurprd05.prod.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 38ca19c0-bbb7-4c2c-78db-08df56c5770f
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|82310400026|14060799003|36860700016|1800799024|23010399003|376014|35042699022|56012099006|11063799006|6133799003|3023799007|22082099003|18002099003|10067099003|261026121527099003|261026135527099003|261026140227099003|261028144727099003|261026130827099003|261022075727099003|261022115727099003|261022105027099003|261021135927099003|261021133027099003|261022113327099003|261021121427099003|261021123027099003|261021130227099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info-Original:
 JgCxwdrYDpH9pe6w/DuQOsDaNOT7UpHebb+nBelUCy0AurTSFiE6jPKDhSTa5OC8oJJ5TG5hmNIykMFv5XQA1SiD8I4HKHFyykIaZjVomhiPDd8+I+Sw6qPqnIoA+FLJAyrikcB7PZmF0jLjRtckK4eCNL26RkHgnnWErdobxV1pEHnmI6nUpMEYK6JUT/rVMA7OYCufSpGPGCYiLM5gKc6+ccrtutPx0QtkVo0BsUlcs1gZl4T2cNOa58xS6BGO7K3ejQ55G34ZziK7ndPWfCCIY+x4W2czgSZVJq0KT941TysgCt5mR1DV9aah1Ho3MxTPGCtjU01QgYQqUHgMl/zJ9GzpGKWXWuX53KPdDbvJjycQfhP5GeSKLd3CgXRtGIr0IS0ZfJo/tyR8noRjzEIQj4fRwEn+OJNi7upt2lQ5dkK2CjMhDHCNYfJK7lNNlEiVUvXXsyqbGn59+9v8U6iYqEPU8g+FpWeZIaOIb5MbWvMHbiSMupD9vqQ6+iXcCKck/tQem/XJHdLNpH8b9a44T+cdr63XnHP/Zo1HB+XhD+ZlC4CTfeK4/aFHfsHnKOgHFKd+gTOPL8LnvmjbRj+vUwb7s+lrNhgS5gkaNpriLjs2m5qXH0IrA5MYR6OUnWf0OE0cCAnZcE/qzTeOeDG5A/ckziS7DZhMAfS39DtbJAkbI8tSWQCPoBVySCNWbYgniPcvZi5ZvRSS0jkLbA==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.220.33;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:de1-emailsignatures-cloud.codetwo.com;PTR:de1-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(82310400026)(14060799003)(36860700016)(1800799024)(23010399003)(376014)(35042699022)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026135527099003)(261026140227099003)(261028144727099003)(261026130827099003)(261022075727099003)(261022115727099003)(261022105027099003)(261021135927099003)(261021133027099003)(261022113327099003)(261021121427099003)(261021123027099003)(261021130227099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR0P278MB0185
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.85.30];domain=ZRZP278CU001.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.85.30];domain=ZRZP278CU001.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AMS1EPF00000099.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	d8f71636-1d49-4216-cf9b-08df56c57943
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|35042699022|376014|10070799003|82310400026|18002099003|22082099003|10067099003|56012099006|5063699009|261021133027099003|261021123027099003|261021135927099003|261022075727099003|261021121427099003|261022115727099003|261102123227099003|261022113327099003|261021130227099003|261022105027099003|261026121527099003|261026135527099003|261026130827099003|261026140227099003|261028144727099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?60bIUnzeUctFHaSeHrm2ywo6+zykYVnAq1m/cXFxOdAWzDH6WYTND8h+Cw4x?=
 =?us-ascii?Q?OyIPr22sHPrwasQbjWuQtJ7dcE35vEHx7ebVUCwGxW7rympTT5sJFAlQPCAM?=
 =?us-ascii?Q?Vg0oCVQZNtMvK6NQaUqLcOsAGAuMVxJGgX40rlj3StYYyowadrdtowqlGrip?=
 =?us-ascii?Q?hunD9dgzEONBvnYUtZGeep86UsfB3HVBgu00wyzGqMbooQzrmw+J7vEc/9pW?=
 =?us-ascii?Q?4fES1PkMFCCosOsH0yVMvN0SVzBuDB0m9ooWwujLNIXHpjgyOfgbDmbhqjK4?=
 =?us-ascii?Q?eEQjHnaIpIQFpZyOjCVUqYHobRlAacpjP2JPdh888dE3rot+VLZr2Bprxqj6?=
 =?us-ascii?Q?eeVICjF7Q0MnXmDpbtSZZmq6Z7DWZDddw2nzdz2/5tuqYfD0wm6OWhuo0NhE?=
 =?us-ascii?Q?5wiolwr5XTJs7nAxc57gQB0F8VYZod2GdDYV2cyyoxzuuCKVjQt3CjMt89px?=
 =?us-ascii?Q?Pd/Xmp7NLBO5QrKuW5T07ygv6ZPYXkA4s/vL0Hgf1qAMESSfuoBv/VEs599G?=
 =?us-ascii?Q?jN38N8/v//yRwjbikCmLtNJCBL3cLqFKfXYdQNPM+yIIBXneuyXqJl08F9Ln?=
 =?us-ascii?Q?N+AGgGjd9Rp8cOSnxND0ZNs0VoKqTUJqOT3dYMIcmABcUKh1otksP/sXce5S?=
 =?us-ascii?Q?Hj/xSw3vtGVvD1dIhyLP/AZFEAxowFxYIrZo6rK0yuJuxLeqXkvstAeZ/hou?=
 =?us-ascii?Q?VRVWymTURinRXmzdYPaFAO+sGrXMv5gCcn1QBx3b6oBqA5uO7yccDx7jr5cs?=
 =?us-ascii?Q?tlAqjtjdrRQ1Md3rzwk4SLm5bxTNkK7PtFMDErQeGvNUjyKif4XvXpgL/ecz?=
 =?us-ascii?Q?RRQ+YcPSNowJ0c8ffYMWRTCVYkihMO+jSZaRvJbummJxGO0sI4XdBlasTj8h?=
 =?us-ascii?Q?jZjEoMlBPHQejYcZ5CrCz4X9SF5FoIpUqj4/4EH3kD9k6HgrfaUmmdzuS2sx?=
 =?us-ascii?Q?o+0h2mhYzn3yZA9/tj52bMUDQW+We1CK2WlKtrDGrwgys6cNzOj3U7qXdTNQ?=
 =?us-ascii?Q?BHkL?=
X-Forefront-Antispam-Report:
	CIP:2a04:d480:4400:11:f816:3eff:fe57:da56;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZRZP278CU001.outbound.protection.outlook.com;PTR:mail-switzerlandnorthazlp17011030.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(35042699022)(376014)(10070799003)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(5063699009)(261021133027099003)(261021123027099003)(261021135927099003)(261022075727099003)(261021121427099003)(261022115727099003)(261102123227099003)(261022113327099003)(261021130227099003)(261022105027099003)(261026121527099003)(261026135527099003)(261026130827099003)(261026140227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5nfV1za7QZ4M14Hy3WLW1N0hwCeUJF7UC5gYi3Vfq83LSjkT0iYtTCuRf2tMKhcV4OI0lqel6Lhn2Nmy0TelXjpGuDbT8IEcGp4UzNZTLjSinTUMTQvNDDaKRJM4nRA+v/TqV4fZ/yJQ7z0/2KKPAhuMx3apFTlKCGzyTd4R+FqW82hoUFBCFvT+v9pc6isJzISOZIdz5ZXQ+4gaA6lXlXj8oDGiXEbz6x91S98q+F6I8hvX2f12jGUSj3SF8hAAiO1Y3cIm0VnkZksiR4LHYUqxKeQK8CVDWK1XGF1Y9oozs9uKXTVRoqJNIBCHOYVQ3wNYlURmZUaLxvoAzUqXJSAe78+FR2fE+GuQaBGtMIz6+N/yC/JYAadS3Iwzob1onIelZhXJN05ffEzlGuG2stPt4uHz2D041HaN5HJwg9RSQSK0hgiS1Na4W3fM3aU9
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 13:57:12.6866
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b532cce0-615d-47ad-2f7c-08df56c57db6
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[2a04:d480:4400:11:f816:3eff:fe57:da56];Helo=[sy-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000099.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB1993

Add support for 16Z087 Ethernet core on MCB devices.

The MAC is based on the OpenCores design and connects to the PHY
over MII. It supports 10/100 Mbps operation and half/full duplex
with link management handled by phylink.

Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@dua=
gon.com>
---
 MAINTAINERS                                   |    9 +
 drivers/net/ethernet/Kconfig                  |    1 +
 drivers/net/ethernet/Makefile                 |    1 +
 drivers/net/ethernet/men/Kconfig              |   34 +
 drivers/net/ethernet/men/Makefile             |    6 +
 drivers/net/ethernet/men/z87/Makefile         |    8 +
 .../net/ethernet/men/z87/men_z87_ethtool.c    |   63 +
 drivers/net/ethernet/men/z87/men_z87_hw.h     |  217 +++
 drivers/net/ethernet/men/z87/men_z87_i2c.c    |  233 ++++
 drivers/net/ethernet/men/z87/men_z87_i2c.h    |   17 +
 drivers/net/ethernet/men/z87/men_z87_main.c   | 1229 +++++++++++++++++
 drivers/net/ethernet/men/z87/men_z87_main.h   |  118 ++
 drivers/net/ethernet/men/z87/men_z87_phy.c    |  229 +++
 drivers/net/ethernet/men/z87/men_z87_phy.h    |   17 +
 drivers/net/ethernet/men/z87/men_z87_regs.h   |   94 ++
 15 files changed, 2276 insertions(+)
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

diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..8ca64c2670dc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18070,6 +18070,15 @@ L:	linux-watchdog@vger.kernel.org
 S:	Maintained
 F:	drivers/watchdog/menz69_wdt.c
=20
+MEN Z087 ETHERNET ADAPTER DRIVER
+M:	Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
+R:	Filip Jensen <dev-Felipe.Jensen@duagon.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	drivers/net/ethernet/men/Kconfig
+F:	drivers/net/ethernet/men/Makefile
+F:	drivers/net/ethernet/men/z87/*
+
 MESON AO CEC DRIVER FOR AMLOGIC SOCS
 M:	Neil Armstrong <neil.armstrong@linaro.org>
 L:	linux-media@vger.kernel.org
diff --git a/drivers/net/ethernet/Kconfig b/drivers/net/ethernet/Kconfig
index c2b0161d0bec..15ccaa66a3d4 100644
--- a/drivers/net/ethernet/Kconfig
+++ b/drivers/net/ethernet/Kconfig
@@ -110,6 +110,7 @@ source "drivers/net/ethernet/litex/Kconfig"
 source "drivers/net/ethernet/marvell/Kconfig"
 source "drivers/net/ethernet/mediatek/Kconfig"
 source "drivers/net/ethernet/mellanox/Kconfig"
+source "drivers/net/ethernet/men/Kconfig"
 source "drivers/net/ethernet/meta/Kconfig"
 source "drivers/net/ethernet/micrel/Kconfig"
 source "drivers/net/ethernet/microchip/Kconfig"
diff --git a/drivers/net/ethernet/Makefile b/drivers/net/ethernet/Makefile
index a306dae23bcb..84cdd52cb1eb 100644
--- a/drivers/net/ethernet/Makefile
+++ b/drivers/net/ethernet/Makefile
@@ -58,6 +58,7 @@ obj-$(CONFIG_NET_VENDOR_LITEX) +=3D litex/
 obj-$(CONFIG_NET_VENDOR_MARVELL) +=3D marvell/
 obj-$(CONFIG_NET_VENDOR_MEDIATEK) +=3D mediatek/
 obj-$(CONFIG_NET_VENDOR_MELLANOX) +=3D mellanox/
+obj-$(CONFIG_NET_VENDOR_MEN) +=3D men/
 obj-$(CONFIG_NET_VENDOR_META) +=3D meta/
 obj-$(CONFIG_NET_VENDOR_MICREL) +=3D micrel/
 obj-$(CONFIG_NET_VENDOR_MICROCHIP) +=3D microchip/
diff --git a/drivers/net/ethernet/men/Kconfig b/drivers/net/ethernet/men/Kc=
onfig
new file mode 100644
index 000000000000..7c318291ac5a
--- /dev/null
+++ b/drivers/net/ethernet/men/Kconfig
@@ -0,0 +1,34 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# MEN MCB network device configuration
+#
+
+config NET_VENDOR_MEN
+	bool "MEN MCB ethernet devices"
+	depends on I2C && MCB
+	help
+	  If you have a network (Ethernet) chipset belonging to this class,
+	  say Y.
+
+	  Note that the answer to this question does not directly affect
+	  the kernel: saying N will just cause the configurator to skip all
+	  the questions regarding MEN ip cores. If you say Y, you will be asked
+	  for your specific ip core/driver in the following questions.
+
+if NET_VENDOR_MEN
+
+config NET_MEN_Z087
+	tristate "Z087 ethernet devices"
+	depends on I2C
+	depends on MCB
+	select PHYLINK
+	select MII
+	select I2C_ALGOBIT
+	help
+	  If you have a Z087 ethernet network (Ethernet) card,
+	  answer Y here.
+
+	  To compile this driver as a module, choose M here. The module
+	  will be called men_z87_eth.
+
+endif #NET_VENDOR_MEN
diff --git a/drivers/net/ethernet/men/Makefile b/drivers/net/ethernet/men/M=
akefile
new file mode 100644
index 000000000000..e1a926c34758
--- /dev/null
+++ b/drivers/net/ethernet/men/Makefile
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# Makefile for the MEN MCB network device drivers.
+#
+
+obj-$(CONFIG_NET_MEN_Z087) +=3D z87/
diff --git a/drivers/net/ethernet/men/z87/Makefile b/drivers/net/ethernet/m=
en/z87/Makefile
new file mode 100644
index 000000000000..7a8a2158af88
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/Makefile
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# Makefile for the MEN Z087 network device driver.
+#
+
+obj-$(CONFIG_NET_MEN_Z087) +=3D men_z87_eth.o
+
+men_z87_eth-y :=3D men_z87_phy.o men_z87_ethtool.o men_z87_i2c.o men_z87_m=
ain.o
diff --git a/drivers/net/ethernet/men/z87/men_z87_ethtool.c b/drivers/net/e=
thernet/men/z87/men_z87_ethtool.c
new file mode 100644
index 000000000000..8b8ce7809866
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_ethtool.c
@@ -0,0 +1,63 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#include <linux/ethtool.h>
+
+#include "men_z87_main.h"
+
+static void z87_ethtool_get_drvinfo(struct net_device *dev,
+				    struct ethtool_drvinfo *info)
+{
+	strscpy(info->driver, KBUILD_MODNAME, sizeof(info->driver));
+}
+
+static u32 z87_ethtool_get_msglevel(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	return READ_ONCE(np->msg_enable);
+}
+
+static void z87_ethtool_set_msglevel(struct net_device *dev, u32 v)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	WRITE_ONCE(np->msg_enable, v);
+}
+
+static int z87_get_link_ksettings(struct net_device *dev,
+				  struct ethtool_link_ksettings *cmd)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	return phylink_ethtool_ksettings_get(np->phy.phylink, cmd);
+}
+
+static int z87_set_link_ksettings(struct net_device *dev,
+				  const struct ethtool_link_ksettings *cmd)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	return phylink_ethtool_ksettings_set(np->phy.phylink, cmd);
+}
+
+static int z87_nway_reset(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	return phylink_ethtool_nway_reset(np->phy.phylink);
+}
+
+const struct ethtool_ops men_z87_ethtool_ops =3D {
+	.get_drvinfo		=3D z87_ethtool_get_drvinfo,
+	.get_link_ksettings	=3D z87_get_link_ksettings,
+	.set_link_ksettings	=3D z87_set_link_ksettings,
+	.nway_reset		=3D z87_nway_reset,
+	.get_link		=3D ethtool_op_get_link,
+	.get_msglevel		=3D z87_ethtool_get_msglevel,
+	.set_msglevel		=3D z87_ethtool_set_msglevel,
+};
diff --git a/drivers/net/ethernet/men/z87/men_z87_hw.h b/drivers/net/ethern=
et/men/z87/men_z87_hw.h
new file mode 100644
index 000000000000..b52a6068ac7a
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_hw.h
@@ -0,0 +1,217 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#ifndef _MEN_Z87_HW_H_
+#define _MEN_Z87_HW_H_
+
+#include <linux/io.h>
+#include <linux/netdevice.h>
+#include <linux/bitfield.h>
+
+#include "men_z87_regs.h"
+#include "men_z87_main.h"
+
+#define Z087_TBD_FLAGS_MASK   GENMASK(15, 0)
+#define Z087_TBD_LEN_MASK     GENMASK(31, 16)
+#define Z087_TBD_LEN_SHIFT    16
+
+static inline u32 z87_mmio_read32(unsigned long base, u32 reg)
+{
+	return readl((void __iomem *)(base + reg));
+}
+
+static inline void z87_mmio_write32(unsigned long base, u32 reg, u32 val)
+{
+	writel(val, (void __iomem *)(base + reg));
+}
+
+static inline u32 z87_read32(const struct net_device *dev, u32 reg)
+{
+	return z87_mmio_read32(dev->base_addr, reg);
+}
+
+static inline void z87_write32(const struct net_device *dev, u32 reg, u32 =
val)
+{
+	z87_mmio_write32(dev->base_addr, reg, val);
+}
+
+static inline void z87_set_mode_flags(const struct net_device *dev, u32 fl=
ags)
+{
+	z87_write32(dev, Z087_REG_MODER,
+		    z87_read32(dev, Z087_REG_MODER) | flags);
+}
+
+static inline void z87_clear_mode_flags(const struct net_device *dev, u32 =
flags)
+{
+	z87_write32(dev, Z087_REG_MODER,
+		    z87_read32(dev, Z087_REG_MODER) & ~flags);
+}
+
+static inline void z87_enable_irqs(const struct net_device *dev, u32 mask)
+{
+	z87_write32(dev, Z087_REG_INT_MASK,
+		    z87_read32(dev, Z087_REG_INT_MASK) | mask);
+}
+
+static inline void z87_disable_irqs(const struct net_device *dev, u32 mask=
)
+{
+	z87_write32(dev, Z087_REG_INT_MASK,
+		    z87_read32(dev, Z087_REG_INT_MASK) & ~mask);
+}
+
+/* Generic BD accessors */
+
+static inline void z87_bd_set_addr(const struct z87_private *np, struct z8=
7_desc *desc, u32 addr)
+{
+	WRITE_ONCE(desc->addr, cpu_to_le32(addr));
+}
+
+static inline u32 z87_bd_get_addr(const struct z87_private *np, struct z87=
_desc *desc)
+{
+	return le32_to_cpu(READ_ONCE(desc->addr));
+}
+
+static inline void z87_bd_set_flags(const struct z87_private *np, struct z=
87_desc *desc, u16 f)
+{
+	u32 flags =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	flags |=3D FIELD_PREP(Z087_TBD_FLAGS_MASK, f);
+
+	WRITE_ONCE(desc->flags, cpu_to_le32(flags));
+}
+
+static inline u16 z87_bd_get_flags(const struct z87_private *np, struct z8=
7_desc *desc, u16 f)
+{
+	u32 flags =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	return FIELD_GET(Z087_TBD_FLAGS_MASK, flags) & f;
+}
+
+static inline void z87_bd_clear_flags(const struct z87_private *np, struct=
 z87_desc *desc, u16 f)
+{
+	u32 flags =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	flags &=3D ~FIELD_PREP(Z087_TBD_FLAGS_MASK, f);
+
+	WRITE_ONCE(desc->flags, cpu_to_le32(flags));
+}
+
+static inline void z87_bd_set_len(const struct z87_private *np, struct z87=
_desc *desc, u16 l)
+{
+	u32 len =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	len &=3D ~Z087_TBD_LEN_MASK;
+	len |=3D FIELD_PREP(Z087_TBD_LEN_MASK, l);
+
+	WRITE_ONCE(desc->flags, cpu_to_le32(len));
+}
+
+static inline u16 z87_bd_get_len(const struct z87_private *np, struct z87_=
desc *desc)
+{
+	u32 len =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	return FIELD_GET(Z087_TBD_LEN_MASK, len);
+}
+
+static inline void z87_bd_clear_len(const struct z87_private *np, struct z=
87_desc *desc)
+{
+	u32 len =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	len &=3D ~Z087_TBD_LEN_MASK;
+
+	WRITE_ONCE(desc->flags, cpu_to_le32(len));
+}
+
+/* BD offset helpers */
+static inline struct z87_desc *z87_tbd_base(const struct z87_private *np, =
u32 n)
+{
+	return np->tx_desc + n;
+}
+
+static inline struct z87_desc *z87_rbd_base(const struct z87_private *np, =
u32 n)
+{
+	return np->rx_desc + n;
+}
+
+/* TBD accessors */
+static inline void z87_tbd_set_addr(const struct z87_private *np, u32 n, u=
32 addr)
+{
+	z87_bd_set_addr(np, z87_tbd_base(np, n), addr);
+}
+
+static inline u32 z87_tbd_get_addr(const struct z87_private *np, u32 n)
+{
+	return z87_bd_get_addr(np, z87_tbd_base(np, n));
+}
+
+static inline void z87_tbd_set_flags(const struct z87_private *np, u32 n, =
u16 f)
+{
+	z87_bd_set_flags(np, z87_tbd_base(np, n), f);
+}
+
+static inline void z87_tbd_clear_flags(const struct z87_private *np, u32 n=
, u16 f)
+{
+	z87_bd_clear_flags(np, z87_tbd_base(np, n), f);
+}
+
+static inline u16 z87_tbd_get_flags(const struct z87_private *np, u32 n, u=
16 f)
+{
+	return z87_bd_get_flags(np, z87_tbd_base(np, n), f);
+}
+
+static inline void z87_tbd_set_len(const struct z87_private *np, u32 n, u1=
6 l)
+{
+	z87_bd_set_len(np, z87_tbd_base(np, n), l);
+}
+
+static inline u16 z87_tbd_get_len(const struct z87_private *np, u32 n)
+{
+	return z87_bd_get_len(np, z87_tbd_base(np, n));
+}
+
+/* RBD accessors */
+static inline void z87_rbd_set_addr(const struct z87_private *np, u32 n, u=
32 addr)
+{
+	z87_bd_set_addr(np, z87_rbd_base(np, n), addr);
+}
+
+static inline u32 z87_rbd_get_addr(const struct z87_private *np, u32 n)
+{
+	return z87_bd_get_addr(np, z87_rbd_base(np, n));
+}
+
+static inline void z87_rbd_set_flags(const struct z87_private *np, u32 n, =
u16 f)
+{
+	z87_bd_set_flags(np, z87_rbd_base(np, n), f);
+}
+
+static inline void z87_rbd_clear_flags(const struct z87_private *np, u32 n=
, u16 f)
+{
+	z87_bd_clear_flags(np, z87_rbd_base(np, n), f);
+}
+
+static inline u16 z87_rbd_get_flags(const struct z87_private *np, u32 n, u=
16 f)
+{
+	return z87_bd_get_flags(np, z87_rbd_base(np, n), f);
+}
+
+static inline u16 z87_rbd_get_len(const struct z87_private *np, u32 n)
+{
+	return z87_bd_get_len(np, z87_rbd_base(np, n));
+}
+
+static inline void z87_rbd_clear_len(const struct z87_private *np, u32 n)
+{
+	z87_bd_set_len(np, z87_rbd_base(np, n), 0);
+}
+
+static inline bool z87_rbd_is_empty(const struct z87_private *np, u32 n)
+{
+	return z87_rbd_get_flags(np, n, OETH_RX_BD_EMPTY) !=3D 0;
+}
+
+#endif /* _MEN_Z87_HW_H_ */
diff --git a/drivers/net/ethernet/men/z87/men_z87_i2c.c b/drivers/net/ether=
net/men/z87/men_z87_i2c.c
new file mode 100644
index 000000000000..506c90e74047
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_i2c.c
@@ -0,0 +1,233 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#include <linux/i2c.h>
+#include <linux/pci.h>
+#include <linux/bitops.h>
+
+#include "men_z87_main.h"
+#include "men_z87_hw.h"
+#include "men_z87_i2c.h"
+
+#define BRDID_EE_I2C_ADDR	0x57	/* CPU EEPROM I2C address */
+#define BRDID_EE_NAME_OFFSET	9	/* board name offset in ID EEPROM */
+#define BRDID_EE_MAC_OFFSET	0x90	/* begin of MAC(s) in Board ID EEPROM */
+#define MAC_EE_MAGIC_NUM	0xB0	/* MAC EEPROM MAGIC number */
+#define MAC_EE_BUF_SIZE		7	/* MAC EEPROM buffer size (6 + 1 for MAGIC Numb=
er) */
+#define MAC_EE_I2C_ADDR		0x50	/* Device MAC EEPROM I2C address */
+#define MAC_EE_ADDR_OFFSET	0x00	/* Device MAC EEPROM I2C address offset */
+#define MAC_ADDR_SIZE		6	/* MAC address size (in bytes) */
+#define ID_EE_NAME_LEN		6	/* length of name in ID EEPROM */
+
+#define SMB_REG_SCL		0x01
+#define SMB_REG_SDA		0x02
+#define MAC_EE_LEGACY_PARITY	0x00
+
+static void z87_set_sda(void *i2c_priv, int pinval)
+{
+	struct z87_i2c *i2c =3D i2c_priv;
+	unsigned int tmp;
+
+	tmp =3D z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
+
+	if (pinval)
+		tmp |=3D SMB_REG_SDA;
+	else
+		tmp &=3D ~SMB_REG_SDA;
+
+	z87_mmio_write32(i2c->base_addr, Z087_REG_SMBCTRL, tmp);
+}
+
+static int z87_get_sda(void *i2c_priv)
+{
+	struct z87_i2c *i2c =3D i2c_priv;
+	unsigned int tmp =3D 0;
+
+	/* Read SDA */
+	tmp =3D z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
+
+	return (tmp & SMB_REG_SDA) ? 1 : 0;
+}
+
+static void z87_set_scl(void *i2c_priv, int pinval)
+{
+	struct z87_i2c *i2c =3D i2c_priv;
+	unsigned int tmp;
+
+	tmp =3D z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
+
+	if (pinval)
+		tmp |=3D SMB_REG_SCL;
+	else
+		tmp &=3D ~SMB_REG_SCL;
+
+	z87_mmio_write32(i2c->base_addr, Z087_REG_SMBCTRL, tmp);
+
+	/**
+	 * Seems to be a bug on certain hardware while trying to read
+	 * the byte on i2c_inb() placed on i2c_algo_bit.c
+	 *
+	 * The solution found on other driver also works here and
+	 * consists on moving SDA line to high after the transition
+	 * of SCL from high to low immediately. This only happens during
+	 * the bit reading cycle.
+	 *
+	 * The workaround:
+	 * drivers/media/pci/pluto2/pluto2.c#L171
+	 */
+	if (pinval && i2c->i2c_bug =3D=3D 0) {
+		i2c->i2c_bug =3D 1;
+	} else {
+		if (!pinval && i2c->i2c_bug =3D=3D 1)
+			z87_set_sda(i2c, 1);
+
+		i2c->i2c_bug =3D 0;
+	}
+}
+
+static int z87_get_scl(void *i2c_priv)
+{
+	struct z87_i2c *i2c =3D i2c_priv;
+	unsigned int tmp =3D 0;
+
+	/* Read SCL */
+	tmp =3D z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
+
+	return (tmp & SMB_REG_SCL) ? 1 : 0;
+}
+
+static u8 z87_calc_mac_parity(u8 *ptr)
+{
+	u32 len =3D ETH_ALEN;
+	u8 parity =3D 0xF;
+
+	while (len--) {
+		parity ^=3D (*ptr >> 4);
+		parity ^=3D (*ptr & 0xf);
+		ptr++;
+	}
+
+	return parity;
+}
+
+struct z87_i2c *z87_i2c_alloc(struct device *dev, unsigned long addr)
+{
+	struct z87_i2c *i2c;
+	int ret;
+
+	i2c =3D kzalloc_obj(struct z87_i2c);
+
+	if (!i2c)
+		return ERR_PTR(-ENOMEM);
+
+	// Initialize z87_i2c stuff
+	i2c->base_addr =3D addr;
+	i2c->i2c_bug =3D 0;
+
+	// Prepare i2c adapter
+	i2c->adapter.owner =3D THIS_MODULE;
+	i2c->adapter.dev.parent =3D dev;
+	i2c->adapter.algo_data =3D &i2c->algo_bit;
+	snprintf(i2c->adapter.name, sizeof(i2c->adapter.name),
+		 "I2C adapter at %s", dev_name(dev));
+
+	// Prepare i2c bit-banging functions, parameters and private data.
+	i2c->algo_bit.setsda =3D z87_set_sda;
+	i2c->algo_bit.setscl =3D z87_set_scl;
+	i2c->algo_bit.getsda =3D z87_get_sda;
+	i2c->algo_bit.getscl =3D z87_get_scl;
+	i2c->algo_bit.udelay =3D 10; /* Recommended for SMBus */
+	i2c->algo_bit.timeout =3D usecs_to_jiffies(1000);
+	i2c->algo_bit.data =3D i2c;
+
+	i2c_set_adapdata(&i2c->adapter, i2c);
+
+	ret =3D i2c_bit_add_bus(&i2c->adapter);
+	if (ret < 0) {
+		dev_err(dev, "unable to create i2c adapter error: %d\n", ret);
+		goto end_free;
+	}
+
+	return i2c;
+
+end_free:
+	kfree(i2c);
+	return ERR_PTR(ret);
+}
+
+void z87_i2c_free(struct z87_i2c *priv_data)
+{
+	struct z87_i2c *i2c =3D priv_data;
+
+	i2c_del_adapter(&i2c->adapter);
+	kfree(i2c);
+}
+
+int z87_i2c_load_mac_from_eeprom(struct z87_i2c *i2c, u8 *mac)
+{
+	u8 msgbuf[MAC_EE_BUF_SIZE] =3D {0};
+	bool legacy_parity =3D false;
+	struct i2c_msg i2cmes[2];
+	u8 parity;
+	int res;
+
+	if (!i2c || !mac)
+		return -EINVAL;
+
+	msgbuf[0] =3D MAC_EE_ADDR_OFFSET;
+
+	// Write offset in the EEPROM
+	i2cmes[0].addr =3D MAC_EE_I2C_ADDR;
+	i2cmes[0].buf =3D msgbuf;
+	i2cmes[0].flags =3D 0;
+	i2cmes[0].len =3D 1;
+
+	// Read magic/parity + 6 Byte MAC
+	i2cmes[1].addr =3D MAC_EE_I2C_ADDR;
+	i2cmes[1].buf =3D msgbuf;
+	i2cmes[1].flags =3D I2C_M_RD;
+	i2cmes[1].len =3D MAC_EE_BUF_SIZE;
+
+	res =3D i2c_transfer(&i2c->adapter, i2cmes, ARRAY_SIZE(i2cmes));
+	if (res !=3D ARRAY_SIZE(i2cmes)) {
+		dev_err(&i2c->adapter.dev,
+			"unable to load MAC address from EEPROM. result: %d\n", res);
+		return -EIO;
+	}
+
+	dev_dbg(&i2c->adapter.dev,
+		"Read from i2c. Magic [%02x] MAC [%02x:%02x:%02x:%02x:%02x:%02x]\n",
+		msgbuf[0], msgbuf[1], msgbuf[2], msgbuf[3], msgbuf[4], msgbuf[5], msgbuf=
[6]);
+
+	/*
+	 * Check the data read is actually the MAC.
+	 * So check in offset =3D 0 the magic number.
+	 */
+	if ((msgbuf[0] & 0xF0) !=3D MAC_EE_MAGIC_NUM) {
+		dev_err(&i2c->adapter.dev,
+			"Incorrect magic number. expected: 0x%02X found: 0x%02X",
+			(msgbuf[0] & 0xF0), MAC_EE_MAGIC_NUM);
+		return -EINVAL;
+	}
+
+	parity =3D z87_calc_mac_parity(((u8 *)msgbuf) + 1);
+	if ((msgbuf[0] & 0x0F) !=3D parity) {
+		if ((msgbuf[0] & 0x0F) =3D=3D MAC_EE_LEGACY_PARITY) {
+			legacy_parity =3D true;
+		} else {
+			dev_err(&i2c->adapter.dev,
+				"Incorrect MAC parity. expected: 0x%01x found: 0x%01x\n",
+				parity, msgbuf[0] & 0x0F);
+			return -EINVAL;
+		}
+	}
+
+	/* Accept legacy parity without rewriting EEPROM; the caller validates th=
e MAC. */
+	memcpy(mac, ((u8 *)msgbuf) + 1, MAC_ADDR_SIZE);
+
+	return 0;
+}
diff --git a/drivers/net/ethernet/men/z87/men_z87_i2c.h b/drivers/net/ether=
net/men/z87/men_z87_i2c.h
new file mode 100644
index 000000000000..691ac3c96f86
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_i2c.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#ifndef _MEN_Z87_ETH_I2C_
+#define _MEN_Z87_ETH_I2C_
+
+#include <linux/types.h>
+
+struct z87_i2c *z87_i2c_alloc(struct device *dev, unsigned long addr);
+void z87_i2c_free(struct z87_i2c *priv_data);
+int z87_i2c_load_mac_from_eeprom(struct z87_i2c *i2c, u8 *mac);
+
+#endif //_MEN_Z87_ETH_I2C_
diff --git a/drivers/net/ethernet/men/z87/men_z87_main.c b/drivers/net/ethe=
rnet/men/z87/men_z87_main.c
new file mode 100644
index 000000000000..c1b61debe86d
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_main.c
@@ -0,0 +1,1229 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/* men_z87_main.c: MEN Z087 ethernet driver.
+ *
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#include <linux/mcb.h>
+#include <linux/dma-mapping.h>
+#include <linux/device.h>
+#include <linux/etherdevice.h>
+#include <linux/netdevice.h>
+#include <linux/workqueue.h>
+#include <linux/interrupt.h>
+#include <linux/spinlock.h>
+#include <linux/if_ether.h>
+#include <linux/if_vlan.h>
+#include <linux/version.h>
+#include <linux/module.h>
+#include <linux/kernel.h>
+
+#include <linux/skbuff.h>
+#include <linux/types.h>
+#include <linux/fcntl.h>
+#include <linux/delay.h>
+#include <linux/errno.h>
+#include <linux/sched.h>
+#include <linux/i2c.h>
+#include <linux/pci.h>
+#include <asm/page.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/crc32.h>
+#include <net/netdev_queues.h>
+
+#include "men_z87_main.h"
+#include "men_z87_hw.h"
+#include "men_z87_i2c.h"
+#include "men_z87_phy.h"
+
+/* common driver defines */
+#define MEN_ETH_ID_Z087		0x57
+#define TX_TIMER_INTERVAL_NSEC	10000
+#define ETH_SA_DA_MAC_HLEN	12	/* combined length or source and dest MAC ad=
dr */
+#define Z087_IDLE_POLL_US	10
+#define Z087_IDLE_TIMEOUT_US	10000
+
+#define Z87_DEF_MSG_ENABLE	  \
+	(NETIF_MSG_DRV		| \
+	 NETIF_MSG_PROBE	| \
+	 NETIF_MSG_LINK		| \
+	 NETIF_MSG_TIMER	| \
+	 NETIF_MSG_IFDOWN	| \
+	 NETIF_MSG_IFUP		| \
+	 NETIF_MSG_RX_ERR	| \
+	 NETIF_MSG_TX_ERR)
+
+/* MCAST defines */
+#define MCAST_MULT_SHFT		26	/* bit shift to calculate hash bin */
+#define MCAST_HASH_MASK		0x3f	/* pass up only lower 6 bit */
+
+/* IRQ defines */
+#define Z087_IRQ_TX		(OETH_INT_TXF | OETH_INT_TXE)
+#define Z087_IRQ_RX		(OETH_INT_RXF | OETH_INT_RXE)
+#define Z087_IRQ_ALL		(Z087_IRQ_TX | Z087_IRQ_RX)
+
+static void z87_save_mac(struct net_device *dev, const u8 *mac)
+{
+	z87_write32(dev, Z087_REG_MAC_ADDR0,
+		    mac[2] << 24 |
+		    mac[3] << 16 |
+		    mac[4] << 8 |
+		    mac[5]
+	);
+
+	z87_write32(dev, Z087_REG_MAC_ADDR1, mac[0] << 8 | mac[1]);
+}
+
+static void z87_load_mac(struct net_device *dev, u8 *mac)
+{
+	u32 mac0_reg =3D 0, mac1_reg =3D 0;
+
+	mac0_reg =3D z87_read32(dev, Z087_REG_MAC_ADDR0);
+	mac1_reg =3D z87_read32(dev, Z087_REG_MAC_ADDR1);
+
+	mac[0] =3D (mac1_reg >> 8) & 0xff;
+	mac[1] =3D (mac1_reg >> 0) & 0xff;
+	mac[2] =3D (mac0_reg >> 24) & 0xff;
+	mac[3] =3D (mac0_reg >> 16) & 0xff;
+	mac[4] =3D (mac0_reg >> 8) & 0xff;
+	mac[5] =3D (mac0_reg >> 0) & 0xff;
+}
+
+static void z87_hash_table_setup(struct net_device *dev)
+{
+	struct netdev_hw_addr *ha =3D NULL;
+	u32 bin_pos =3D 0;
+	u32 hash0 =3D 0;
+	u32 hash1 =3D 0;
+	u32 crc;
+
+	if (dev->flags & IFF_ALLMULTI) {
+		/* Every multicast hash bin must match in all-multicast mode. */
+		hash0 =3D 0xffffffff;
+		hash1 =3D 0xffffffff;
+	} else {
+		netdev_for_each_mc_addr(ha, dev) {
+			crc =3D ether_crc(ETH_ALEN, ha->addr);
+			bin_pos =3D ((crc >> MCAST_MULT_SHFT) & MCAST_HASH_MASK);
+
+			if (bin_pos > 31)
+				hash1 |=3D BIT(bin_pos - 32);
+			else
+				hash0 |=3D BIT(bin_pos);
+		}
+	}
+
+	z87_write32(dev, Z087_REG_HASH_ADDR0, hash0);
+	z87_write32(dev, Z087_REG_HASH_ADDR1, hash1);
+}
+
+static void z87_set_rx_mode(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&np->lock, flags);
+
+	if (dev->flags & IFF_PROMISC) {
+		if (!(z87_read32(dev, Z087_REG_MODER) & OETH_MODER_PRO))
+			z87_set_mode_flags(dev, OETH_MODER_PRO);
+	} else {
+		if (z87_read32(dev, Z087_REG_MODER) & OETH_MODER_PRO)
+			z87_clear_mode_flags(dev, OETH_MODER_PRO);
+	}
+
+	z87_hash_table_setup(dev);
+
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+}
+
+static inline int z87_tx_full(struct net_device *dev, int idx)
+{
+	if (idx < 32)
+		return ~z87_read32(dev, Z087_REG_TXEMPTY0) & (BIT(idx));
+	else
+		return ~z87_read32(dev, Z087_REG_TXEMPTY1) & (BIT(idx - 32));
+}
+
+static inline void z87_tx_doorbell(struct net_device *dev, int idx)
+{
+	if (idx < 32)
+		z87_write32(dev, Z087_REG_TXEMPTY0, BIT(idx));
+	else
+		z87_write32(dev, Z087_REG_TXEMPTY1, BIT(idx - 32));
+}
+
+static inline void z87_rx_complete(struct net_device *dev, int idx)
+{
+	if (idx < 32)
+		z87_write32(dev, Z087_REG_RXEMPTY0, BIT(idx));
+	else
+		z87_write32(dev, Z087_REG_RXEMPTY1, BIT(idx - 32));
+}
+
+static int z87_set_mac_address(struct net_device *dev, void *p)
+{
+	struct sockaddr *addr =3D p;
+	int res;
+
+	res =3D eth_prepare_mac_addr_change(dev, p);
+	if (res < 0) {
+		netdev_err(dev, "Failed to prepare MAC address change\n");
+		return res;
+	}
+
+	z87_save_mac(dev, addr->sa_data);
+
+	eth_commit_mac_addr_change(dev, p);
+
+	return 0;
+}
+
+static int z87_alloc_rx_bd(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	u32 i =3D 0, failed_idx =3D 0;
+	dma_addr_t mem_hw_dma =3D 0;
+	void *mem_virt_dma =3D NULL;
+
+	for (i =3D 0; i < Z087_RBD_NUM; i++) {
+		mem_virt_dma =3D dma_alloc_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
+						  &mem_hw_dma, GFP_KERNEL);
+		if (!mem_virt_dma) {
+			failed_idx =3D i;
+			netdev_err(dev, "Failed to allocate Rx buffer %d\n", i);
+			goto free_previous_rx_bd;
+		}
+
+		np->rx_bd[i].addr =3D mem_virt_dma;
+		np->rx_bd[i].dma =3D mem_hw_dma;
+
+		z87_rbd_set_addr(np, i, mem_hw_dma);
+	}
+
+	return 0;
+
+free_previous_rx_bd:
+	for (i =3D 0; i < failed_idx; i++) {
+		if (np->rx_bd[i].addr) {
+			dma_free_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
+					  (void *)np->rx_bd[i].addr, np->rx_bd[i].dma);
+			np->rx_bd[i].addr =3D NULL;
+			np->rx_bd[i].dma =3D 0;
+		}
+	}
+
+	return -ENOMEM;
+}
+
+static void z87_free_rx_bd(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	u32 i =3D 0;
+
+	for (i =3D 0; i < Z087_RBD_NUM; i++) {
+		/* Complete any pending RX for this BD */
+		z87_rx_complete(dev, i);
+		z87_rbd_set_addr(np, i, 0);
+
+		if (np->rx_bd[i].addr) {
+			dma_free_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
+					  (void *)np->rx_bd[i].addr, np->rx_bd[i].dma);
+			np->rx_bd[i].addr =3D NULL;
+			np->rx_bd[i].dma =3D 0;
+		}
+	}
+}
+
+static int z87_bd_setup(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	int res;
+
+	memset((char *)np->bd_base, 0x00, Z087_BD_AREA_SIZE);
+
+	/* Alloc Receive BDs */
+	res =3D z87_alloc_rx_bd(dev);
+	if (res < 0) {
+		netdev_err(dev, "Failed to allocate Rx BDs\n");
+		return res;
+	}
+
+	return 0;
+}
+
+static int z87_dev_register(struct net_device *dev)
+{
+	int res;
+
+	/* Tell the stack that the hardware handles the FCS */
+	dev->hw_features |=3D NETIF_F_RXFCS;
+
+	/* Tell explicitly the stack not support SG, FRAGLIST, and GSO */
+	dev->hw_features &=3D ~(NETIF_F_SG | NETIF_F_FRAGLIST | NETIF_F_GSO_MASK)=
;
+	dev->vlan_features |=3D dev->hw_features;
+	dev->features |=3D (dev->hw_features & ~NETIF_F_RXFCS);
+
+	dev->watchdog_timeo =3D WD_TX_TIMEOUT;
+
+	/* Tell the stack the maximum number of segments for TSO */
+	netif_set_tso_max_segs(dev, 1);
+
+	res =3D register_netdev(dev);
+	if (res < 0)
+		return res;
+
+	return 0;
+}
+
+static bool z87_rx_bd_errors(struct net_device *dev, unsigned int idx)
+{
+	const u16 rx_err_mask =3D OETH_RX_BD_OVERRUN | OETH_RX_BD_INVSYMB |
+		OETH_RX_BD_DRIBBLE | OETH_RX_BD_TOOLONG |
+		OETH_RX_BD_SHORT | OETH_RX_BD_CRCERR |
+		OETH_RX_BD_LATECOL;
+	struct z87_private *np =3D netdev_priv(dev);
+	u16 rx_err_flags;
+
+	rx_err_flags =3D z87_rbd_get_flags(np, idx, rx_err_mask);
+	if (!rx_err_flags)
+		return false;
+
+	if (rx_err_flags & OETH_RX_BD_OVERRUN)
+		DEV_STATS_INC(dev, rx_over_errors);
+
+	if (rx_err_flags & OETH_RX_BD_INVSYMB)
+		DEV_STATS_INC(dev, rx_frame_errors);
+
+	if (rx_err_flags & OETH_RX_BD_DRIBBLE)
+		DEV_STATS_INC(dev, rx_frame_errors);
+
+	if (rx_err_flags & OETH_RX_BD_TOOLONG)
+		DEV_STATS_INC(dev, rx_length_errors);
+
+	if (rx_err_flags & OETH_RX_BD_SHORT)
+		DEV_STATS_INC(dev, rx_length_errors);
+
+	if (rx_err_flags & OETH_RX_BD_CRCERR)
+		DEV_STATS_INC(dev, rx_crc_errors);
+
+	if (rx_err_flags & OETH_RX_BD_LATECOL)
+		DEV_STATS_INC(dev, collisions);
+
+	DEV_STATS_INC(dev, rx_errors);
+
+	z87_rbd_clear_flags(np, idx, rx_err_mask);
+
+	return true;
+}
+
+static void z87_tx_bd_errors(struct net_device *dev, int idx)
+{
+	const u16 tx_err_mask =3D OETH_TX_BD_DEFER | OETH_TX_BD_CARRIER |
+		OETH_TX_BD_UNDERRUN | OETH_TX_BD_RETLIM |
+		OETH_TX_BD_LATECOL | OETH_TX_BD_RETRY;
+	struct z87_private *np =3D netdev_priv(dev);
+	u16 tx_bd_flags;
+
+	tx_bd_flags =3D z87_tbd_get_flags(np, idx, tx_err_mask);
+	if (!tx_bd_flags)
+		return;
+
+	if (tx_bd_flags & OETH_TX_BD_CARRIER)
+		DEV_STATS_INC(dev, tx_carrier_errors);
+
+	if (tx_bd_flags & OETH_TX_BD_UNDERRUN)
+		DEV_STATS_INC(dev, tx_fifo_errors);
+
+	if (tx_bd_flags & OETH_TX_BD_RETLIM)
+		DEV_STATS_INC(dev, tx_aborted_errors);
+
+	if (tx_bd_flags & OETH_TX_BD_LATECOL)
+		DEV_STATS_INC(dev, tx_window_errors);
+
+	DEV_STATS_INC(dev, tx_errors);
+	DEV_STATS_ADD(dev, collisions, (tx_bd_flags & OETH_TX_BD_RETRY) >> 4);
+
+	z87_tbd_clear_flags(np, idx, tx_err_mask);
+}
+
+static int z87_wait_core_idle(struct net_device *dev)
+{
+	const u32 idle_mask =3D OETH_MODER_RX_IDLE | OETH_MODER_TX_IDLE;
+	u32 status;
+	int res;
+
+	res =3D read_poll_timeout(z87_read32, status,
+				(status & idle_mask) =3D=3D idle_mask,
+				Z087_IDLE_POLL_US, Z087_IDLE_TIMEOUT_US,
+				false, dev, Z087_REG_MODER);
+	if (res)
+		netdev_err(dev, "Core idle timeout: MODER=3D0x%08x\n", status);
+
+	return res;
+}
+
+static int z87_core_reset(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned long flags;
+	int res;
+
+	/*
+	 * Clearing RXEN/TXEN resets the RX/TX areas. Both IDLE bits must
+	 * be set before the Wishbone area can safely be reconfigured.
+	 * Pending descriptors need not be consumed while reset is asserted.
+	 */
+	raw_spin_lock_irqsave(&np->lock, flags);
+	z87_clear_mode_flags(dev, OETH_MODER_RXEN | OETH_MODER_TXEN);
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+
+	res =3D z87_wait_core_idle(dev);
+	if (res < 0)
+		return res;
+
+	z87_write32(dev, Z087_REG_BDSTART, 0);
+
+	/* Flush the descriptor-table detach before releasing DMA memory. */
+	z87_read32(dev, Z087_REG_BDSTART);
+
+	/* Confirm both engines are still idle after the table detach. */
+	return z87_wait_core_idle(dev);
+}
+
+static void z87_clean_tx_ring(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	int i;
+
+	spin_lock_bh(&np->tx_lock);
+
+	for (i =3D 0; i < Z087_TBD_NUM; i++) {
+		if (np->tx_bd[i].skb) {
+			dma_unmap_single(np->dma_dev, np->tx_bd[i].dma,
+					 (size_t)np->tx_bd[i].skb->len, DMA_TO_DEVICE);
+			dev_kfree_skb_any(np->tx_bd[i].skb);
+			np->tx_bd[i].skb =3D NULL;
+			np->tx_bd[i].dma =3D 0;
+			DEV_STATS_INC(dev, tx_dropped);
+		}
+	}
+
+	np->cur_tx =3D 0;
+	np->dty_tx =3D 0;
+
+	netdev_reset_queue(dev);
+
+	spin_unlock_bh(&np->tx_lock);
+}
+
+static int z87_chipset_init(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned long flags;
+	int res;
+
+	res =3D z87_core_reset(dev);
+	if (res < 0) {
+		netdev_err(dev, "Failed to reset core\n");
+		return res;
+	}
+
+	raw_spin_lock_irqsave(&np->lock, flags);
+
+	z87_set_mode_flags(dev, np->features);
+
+	z87_write32(dev, Z087_REG_PACKLEN, Z87_PACKLEN_DEFAULT);
+
+	/* attach BD desc table address to hardware */
+	z87_write32(dev, Z087_REG_BDSTART, np->bd_hw);
+
+	/* initialize all 64 Rx BDs as empty (ready for hardware) */
+	z87_write32(dev, Z087_REG_RXEMPTY0, 0xffffffff);
+	z87_write32(dev, Z087_REG_RXEMPTY1, 0xffffffff);
+
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+
+	/* set management indices */
+	np->cur_tx =3D 0;
+	np->dty_tx =3D 0;
+	np->cur_rx =3D 0;
+
+	return 0;
+}
+
+/* Retry quiescing a core that failed to stop; release retained DMA buffer=
s on success */
+static int z87_hw_recover(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	int res;
+
+	if (!test_bit(__Z87_HW_DEAD, &np->state))
+		return 0;
+
+	res =3D z87_core_reset(dev);
+	if (res < 0)
+		return res;
+
+	z87_clean_tx_ring(dev);
+	z87_free_rx_bd(dev);
+
+	clear_bit(__Z87_HW_DEAD, &np->state);
+
+	return 0;
+}
+
+static int z87_release_tx(struct net_device *dev, int idx, int budget)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	struct sk_buff *skb;
+	int bytes =3D 0;
+
+	z87_tx_bd_errors(dev, idx);
+
+	skb =3D np->tx_bd[idx].skb;
+
+	if (likely(skb)) {
+		dma_unmap_single(np->dma_dev, np->tx_bd[idx].dma,
+				 (size_t)skb->len, DMA_TO_DEVICE);
+		bytes =3D skb->len;
+		np->tx_bd[idx].skb =3D NULL;
+		napi_consume_skb(skb, budget);
+	}
+
+	return bytes;
+}
+
+static void z87_reclaim_tx(struct net_device *dev, int budget)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned int tx0, tx1;
+	int released =3D 0;
+	int bytes =3D 0;
+	u64 tx_reg;
+
+	spin_lock_bh(&np->tx_lock);
+
+	tx0 =3D z87_read32(dev, Z087_REG_TXEMPTY0);
+	tx1 =3D z87_read32(dev, Z087_REG_TXEMPTY1);
+
+	tx_reg =3D ((u64)tx1 << 32) | tx0;
+
+	while (np->dty_tx !=3D np->cur_tx) {
+		unsigned int entry =3D np->dty_tx & (Z087_TBD_NUM - 1);
+
+		if (!(tx_reg & BIT_ULL(entry)))
+			break;
+
+		bytes +=3D z87_release_tx(dev, entry, budget);
+		released++;
+		np->dty_tx++;
+	}
+
+	if (released)
+		netdev_completed_queue(dev, released, bytes);
+
+	if (!test_bit(__Z87_DOWN, &np->state) && netif_queue_stopped(dev) &&
+	    (np->cur_tx - np->dty_tx) <=3D (Z087_TBD_NUM / 2))
+		netif_wake_queue(dev);
+
+	spin_unlock_bh(&np->tx_lock);
+}
+
+static int z87_hw_start(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned long flags;
+	int res;
+
+	res =3D z87_hw_recover(dev);
+	if (res < 0) {
+		netdev_err(dev, "Hardware still not idle, refusing to start\n");
+		return res;
+	}
+
+	res =3D z87_chipset_init(dev);
+	if (res < 0) {
+		netdev_err(dev, "Failed to initialize chipset\n");
+		return res;
+	}
+
+	/* setup the Tx/Rx buffer descriptors */
+	res =3D z87_bd_setup(dev);
+	if (res < 0) {
+		netdev_err(dev, "Failed to setup BDs\n");
+		return res;
+	}
+
+	napi_enable(&np->napi);
+
+	raw_spin_lock_irqsave(&np->lock, flags);
+	clear_bit(__Z87_DOWN, &np->state);
+
+	/* clear any pending spurious IRQs */
+	z87_write32(dev, Z087_REG_INT_SRC, Z087_IRQ_ALL);
+	z87_enable_irqs(dev, Z087_IRQ_ALL);
+
+	/* tell hardware we are ready */
+	z87_set_mode_flags(dev, OETH_MODER_RXEN | OETH_MODER_TXEN);
+
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+
+	phylink_start(np->phy.phylink);
+
+	return 0;
+}
+
+static int z87_hw_stop(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned long flags;
+	int res;
+
+	/* already stopped by a previous failed attempt (napi disabled, phy stopp=
ed) */
+	if (test_bit(__Z87_HW_DEAD, &np->state))
+		return -EIO;
+
+	spin_lock_bh(&np->tx_lock);
+	set_bit(__Z87_DOWN, &np->state);
+	spin_unlock_bh(&np->tx_lock);
+	netif_tx_disable(dev);
+
+	phylink_stop(np->phy.phylink);
+
+	raw_spin_lock_irqsave(&np->lock, flags);
+
+	/* disable all IRQs */
+	z87_disable_irqs(dev, Z087_IRQ_ALL);
+	z87_read32(dev, Z087_REG_INT_MASK);
+
+	/* clean spurious left IRQs */
+	z87_write32(dev, Z087_REG_INT_SRC, 0x7f);
+
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+
+	synchronize_irq(dev->irq);
+	napi_disable(&np->napi);
+
+	/* reset the core, leave DMA engine idle prior to freeing buffers */
+	res =3D z87_core_reset(dev);
+	if (res < 0) {
+		set_bit(__Z87_HW_DEAD, &np->state);
+
+		/* Do not free DMA memory: hardware might still be accessing it */
+		return res;
+	}
+
+	/* reclaim any completed Tx BDs */
+	z87_reclaim_tx(dev, 0);
+
+	/* clean and free any uncompleted Tx BDs */
+	z87_clean_tx_ring(dev);
+
+	/* free all Rx buffers */
+	z87_free_rx_bd(dev);
+
+	return 0;
+}
+
+static void z87_reset_task(struct work_struct *work)
+{
+	struct z87_private *np =3D container_of(work,
+					      struct z87_private,
+					      reset_task);
+	struct net_device *dev =3D np->dev;
+	bool queue_stopped, tx_full;
+
+	/* On contention, the next watchdog timeout calls us again */
+	if (!rtnl_trylock())
+		return;
+
+	if (!netif_running(dev) || !netif_carrier_ok(dev))
+		goto unlock;
+
+	spin_lock_bh(&np->tx_lock);
+	queue_stopped =3D netif_queue_stopped(dev);
+	tx_full =3D z87_tx_full(dev, np->cur_tx & (Z087_TBD_NUM - 1));
+	spin_unlock_bh(&np->tx_lock);
+
+	netdev_err(dev, "%s: NETDEV WATCHDOG timeout! (queue %s, %s)\n",
+		   dev->name,
+		   queue_stopped ? "stopped" : "running",
+		   tx_full ? "full" : "empty");
+
+	if (z87_hw_stop(dev) < 0)
+		goto unlock;
+	if (z87_hw_start(dev) < 0)
+		goto unlock;
+
+	spin_lock_bh(&np->tx_lock);
+	DEV_STATS_INC(dev, tx_errors);
+	spin_unlock_bh(&np->tx_lock);
+
+	if (netif_queue_stopped(dev))
+		netif_wake_queue(dev);
+
+unlock:
+	rtnl_unlock();
+}
+
+static void z87_tx_timeout(struct net_device *dev, unsigned int txqueue)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	schedule_work(&np->reset_task);
+}
+
+static inline bool z87_rx_bd_is_full(u32 rx0, u32 rx1, unsigned int pos)
+{
+	return (pos < 32) ? !!(rx0 & BIT(pos)) : !!(rx1 & BIT(pos - 32));
+}
+
+static inline int z87_next_bd(int pos, int width)
+{
+	return (pos + 1) % width;
+}
+
+static void z87_pass_packet(struct napi_struct *napi, unsigned int idx)
+{
+	struct z87_private *np =3D container_of(napi, struct z87_private, napi);
+	struct net_device *dev =3D np->dev;
+	struct sk_buff *skb =3D NULL;
+	u32 pkt_len =3D 0;
+
+	if (unlikely(z87_rx_bd_errors(dev, idx)))
+		goto out_err;
+
+	pkt_len	=3D z87_rbd_get_len(np, idx);
+
+	if (unlikely(!np->rx_bd[idx].addr)) {
+		DEV_STATS_INC(dev, rx_errors);
+		goto out_err;
+	}
+
+	if (likely(!(dev->features & NETIF_F_RXFCS))) {
+		if (unlikely(pkt_len <=3D ETH_FCS_LEN)) {
+			DEV_STATS_INC(dev, rx_length_errors);
+			DEV_STATS_INC(dev, rx_errors);
+			goto out_err;
+		}
+		pkt_len -=3D ETH_FCS_LEN;
+	}
+
+	if (unlikely(pkt_len < ETH_HLEN) ||
+	    unlikely(pkt_len > Z087_ETHBUF_SIZE)) {
+		DEV_STATS_INC(dev, rx_length_errors);
+		DEV_STATS_INC(dev, rx_errors);
+		goto out_err;
+	}
+
+	skb =3D dev_alloc_skb(pkt_len + NET_IP_ALIGN);
+
+	if (unlikely(!skb)) {
+		DEV_STATS_INC(dev, rx_dropped);
+		goto out_err;
+	}
+
+	skb->dev =3D dev;
+
+	/* 16 byte align the IP fields. */
+	skb_reserve(skb, NET_IP_ALIGN);
+	skb_copy_to_linear_data(skb, (np->rx_bd[idx].addr), pkt_len);
+
+	skb_put(skb, pkt_len);
+	skb->protocol =3D eth_type_trans(skb, dev);
+
+	/* tell network stack... */
+	dev_sw_netstats_rx_add(dev, pkt_len);
+	napi_gro_receive(napi, skb);
+
+out_err:
+	/* clean processed Rx BD nonempty Flag */
+	z87_rx_complete(dev, idx);
+}
+
+static int z87_process_rx(struct napi_struct *napi, int weight)
+{
+	struct z87_private *np =3D container_of(napi, struct z87_private, napi);
+	u32 cur_rx =3D np->cur_rx;
+	struct net_device *dev =3D np->dev;
+	unsigned int rx0, rx1;
+	int i, frames =3D 0;
+	u64 rx_reg;
+
+	rx0 =3D z87_read32(dev, Z087_REG_RXEMPTY0);
+	rx1 =3D z87_read32(dev, Z087_REG_RXEMPTY1);
+	rx_reg =3D ((u64)rx1 << 32) | rx0;
+
+	if (rx_reg & BIT_ULL(cur_rx))
+		return 0;
+
+	for (i =3D 0; i < weight; i++) {
+		z87_pass_packet(napi, cur_rx);
+		frames++;
+
+		cur_rx =3D z87_next_bd(cur_rx, Z087_RBD_NUM);
+		np->cur_rx =3D cur_rx;
+
+		/* are we done ? */
+		if (rx_reg & BIT_ULL(cur_rx))
+			break;
+	}
+
+	return frames;
+}
+
+static int z87_poll(struct napi_struct *napi, int budget)
+{
+	struct z87_private *np =3D container_of(napi, struct z87_private, napi);
+	struct net_device *dev =3D np->dev;
+	unsigned long flags;
+	int npackets =3D 0;
+
+	z87_reclaim_tx(dev, budget);
+
+	npackets =3D z87_process_rx(napi, budget);
+
+	if (npackets < budget && napi_complete_done(napi, npackets)) {
+		raw_spin_lock_irqsave(&np->lock, flags);
+		if (!test_bit(__Z87_DOWN, &np->state))
+			z87_enable_irqs(dev, Z087_IRQ_ALL);
+		raw_spin_unlock_irqrestore(&np->lock, flags);
+	}
+
+	return npackets;
+}
+
+static irqreturn_t z87_irq(int irq, void *dev_id)
+{
+	struct net_device *dev =3D (struct net_device *)dev_id;
+	struct z87_private *np =3D netdev_priv(dev);
+	u32 status, mask;
+
+	raw_spin_lock(&np->lock);
+
+	status =3D z87_read32(dev, Z087_REG_INT_SRC) & Z087_IRQ_ALL;
+	mask =3D z87_read32(dev, Z087_REG_INT_MASK);
+
+	status &=3D mask;
+
+	if (unlikely(!status)) {
+		raw_spin_unlock(&np->lock);
+		return IRQ_NONE;
+	}
+
+	/* acknowledge interrupts */
+	z87_write32(dev, Z087_REG_INT_SRC, status);
+
+	/* disable interrupts */
+	z87_disable_irqs(dev, Z087_IRQ_ALL);
+
+	if (likely(!test_bit(__Z87_DOWN, &np->state) &&
+		   napi_schedule_prep(&np->napi)))
+		__napi_schedule(&np->napi);
+
+	raw_spin_unlock(&np->lock);
+
+	return IRQ_HANDLED;
+}
+
+static int z87_open(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	int res;
+
+	res =3D phylink_connect_phy(np->phy.phylink, np->phy.phydev);
+	if (res < 0) {
+		netdev_err(dev, "unable to connect PHY: %d\n", res);
+		return res;
+	}
+
+	res =3D request_irq(dev->irq, z87_irq, IRQF_SHARED, dev->name, dev);
+	if (res < 0) {
+		netdev_err(dev, "*** unable to get IRQ %d.\n", dev->irq);
+		goto disconnect_phy;
+	}
+
+	res =3D z87_hw_start(dev);
+	if (res < 0) {
+		netdev_err(dev, "*** hardware start failed!\n");
+		goto release_irq;
+	}
+
+	return 0;
+
+release_irq:
+	free_irq(dev->irq, dev);
+disconnect_phy:
+	phylink_disconnect_phy(np->phy.phylink);
+	return res;
+}
+
+static int z87_close(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	cancel_work_sync(&np->reset_task);
+
+	z87_hw_stop(dev);
+
+	free_irq(dev->irq, dev);
+
+	phylink_disconnect_phy(np->phy.phylink);
+
+	return 0;
+}
+
+static int z87_start_xmit(struct sk_buff *skb, struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	dma_addr_t dma_hndler =3D 0;
+	unsigned int tx_idx =3D 0;
+
+	spin_lock_bh(&np->tx_lock);
+
+	if (unlikely(test_bit(__Z87_DOWN, &np->state))) {
+		netif_stop_queue(dev);
+		spin_unlock_bh(&np->tx_lock);
+		return NETDEV_TX_BUSY;
+	}
+
+	if (unlikely(np->cur_tx - np->dty_tx >=3D Z087_TBD_NUM)) {
+		netdev_warn(dev, "tx ring full, stopping queue\n");
+		netif_stop_queue(dev);
+		spin_unlock_bh(&np->tx_lock);
+		return NETDEV_TX_BUSY;
+	}
+
+	tx_idx =3D np->cur_tx & (Z087_TBD_NUM - 1);
+
+	if (unlikely(skb->len > Z087_ETHBUF_SIZE)) {
+		netdev_warn(dev, "tx frame too long (%d bytes)\n", skb->len);
+		goto drop;
+	}
+
+	if (skb_put_padto(skb, ETH_ZLEN))
+		goto unlock;
+
+	dma_hndler =3D dma_map_single(np->dma_dev, skb->data, skb->len, DMA_TO_DE=
VICE);
+	if (unlikely(dma_mapping_error(np->dma_dev, dma_hndler))) {
+		netdev_err(dev, "DMA mapping error for tx buffer %d\n", tx_idx);
+		goto drop;
+	}
+
+	z87_tbd_set_addr(np, tx_idx, dma_hndler);
+	z87_tbd_set_len(np, tx_idx, skb->len);
+
+	skb_tx_timestamp(skb);
+
+	z87_tx_doorbell(dev, tx_idx);
+
+	/* Update net statistics */
+	dev_sw_netstats_tx_add(dev, 1, skb->len);
+
+	np->tx_bd[tx_idx].skb =3D skb;
+	np->tx_bd[tx_idx].dma =3D dma_hndler;
+
+	netdev_sent_queue(dev, skb->len);
+
+	np->cur_tx++;
+
+	/* congestion: is tx ring full now? */
+	if (unlikely(np->cur_tx - np->dty_tx >=3D Z087_TBD_NUM))
+		netif_stop_queue(dev);
+
+	spin_unlock_bh(&np->tx_lock);
+
+	return NETDEV_TX_OK;
+
+drop:
+	dev_kfree_skb_any(skb);
+unlock:
+	DEV_STATS_INC(dev, tx_dropped);
+	spin_unlock_bh(&np->tx_lock);
+	return NETDEV_TX_OK;
+}
+
+static int z87_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
+{
+	switch (cmd) {
+	case SIOCGMIIPHY:
+	case SIOCGMIIREG:
+	case SIOCSMIIREG:
+		return z87_phy_ioctl(dev, ifr, cmd);
+	default:
+		break;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static const struct net_device_ops z87_netdev_ops =3D {
+	.ndo_open		=3D z87_open,
+	.ndo_stop		=3D z87_close,
+	.ndo_start_xmit		=3D z87_start_xmit,
+	.ndo_eth_ioctl		=3D z87_ioctl,
+	.ndo_tx_timeout		=3D z87_tx_timeout,
+	.ndo_set_rx_mode	=3D z87_set_rx_mode,
+	.ndo_validate_addr	=3D eth_validate_addr,
+	.ndo_set_mac_address	=3D z87_set_mac_address,
+	.ndo_get_stats64	=3D dev_get_tstats64,
+};
+
+static void z87_load_mac_addr(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	u8 mac[ETH_ALEN] =3D {0, 0, 0, 0, 0, 0};
+	struct sockaddr addr;
+	int res;
+
+	z87_load_mac(dev, mac);
+
+	if (is_valid_ether_addr(mac)) {
+		memcpy(addr.sa_data, mac, ETH_ALEN);
+		goto end;
+	}
+
+	res =3D z87_i2c_load_mac_from_eeprom(np->i2c, mac);
+	if (!res && is_valid_ether_addr(mac)) {
+		memcpy(addr.sa_data, mac, ETH_ALEN);
+		goto end;
+	}
+
+	eth_hw_addr_random(dev);
+	memcpy(addr.sa_data, dev->dev_addr, ETH_ALEN);
+end:
+	z87_set_mac_address(dev, &addr);
+}
+
+static int z87_probe(struct mcb_device *mdev,
+		     const struct mcb_device_id *id)
+{
+	struct net_device *dev =3D NULL;
+	struct z87_private *np =3D NULL;
+	void *mem_virt_dma =3D NULL;
+	dma_addr_t mem_hw_dma;
+	struct resource *mem;
+	int res =3D -ENXIO;
+
+	mem =3D mcb_request_mem(mdev, dev_name(&mdev->dev));
+	if (IS_ERR(mem))
+		return PTR_ERR(mem);
+
+	dev =3D devm_alloc_etherdev(&mdev->dev, sizeof(struct z87_private));
+	if (!dev) {
+		res =3D -ENOMEM;
+		goto err_mem;
+	}
+
+	dev->tstats =3D devm_netdev_alloc_pcpu_stats(&mdev->dev, struct pcpu_sw_n=
etstats);
+	if (!dev->tstats) {
+		res =3D -ENOMEM;
+		goto err_mem;
+	}
+
+	if (dma_set_mask_and_coherent(mdev->dma_dev, DMA_BIT_MASK(32))) {
+		netdev_err(dev, "can't set 32bit DMA mask, aborting\n");
+		res =3D -ENOMEM;
+		goto err_mem;
+	}
+
+	dev->base_addr =3D (unsigned long)devm_ioremap(&mdev->dev, mem->start, Z0=
87_CFGREG_SIZE);
+	if (!dev->base_addr) {
+		res =3D -ENOMEM;
+		goto err_mem;
+	}
+
+	dev->irq =3D mcb_get_irq(mdev);
+
+	SET_NETDEV_DEV(dev, &mdev->dev);
+
+	dev->netdev_ops =3D &z87_netdev_ops;
+	dev->ethtool_ops =3D &men_z87_ethtool_ops;
+	dev->min_mtu =3D ETH_MIN_MTU;
+	dev->max_mtu =3D ETH_DATA_LEN;
+
+	np =3D netdev_priv(dev);
+	np->parent =3D &mdev->dev;
+	np->mem =3D mem;
+	np->dma_dev =3D mdev->dma_dev;
+
+	raw_spin_lock_init(&np->lock);
+	spin_lock_init(&np->tx_lock);
+	set_bit(__Z87_DOWN, &np->state);
+
+	/* Ensure core is in a quiescent state and IRQs disabled from the start *=
/
+	z87_disable_irqs(dev, Z087_IRQ_ALL);
+	z87_write32(dev, Z087_REG_INT_SRC, 0x7f);
+
+	res =3D z87_core_reset(dev);
+	if (res < 0) {
+		netdev_err(dev, "unable to perform core reset on probe: %d\n", res);
+		goto err_mem;
+	}
+
+	mcb_set_drvdata(mdev, dev);
+
+	netif_napi_add(dev, &np->napi, z87_poll);
+
+	np->dev =3D dev;
+
+	/* set the default features for the Z87 device */
+	np->features =3D OETH_MODER_IFG | OETH_MODER_EXDFREN | OETH_MODER_CRCEN |
+		       OETH_MODER_BRO | OETH_MODER_PAD | OETH_MODER_RECSMALL;
+
+	np->phy.hf_supported =3D z87_read32(dev, Z087_REG_MODER) & OETH_MODER_HD_=
AVAL;
+
+	np->msg_enable =3D netif_msg_init(-1, Z87_DEF_MSG_ENABLE);
+
+	/*
+	 * get a coherent DMAable memory region for the BDs to have
+	 * the 64 Rx/Tx BD static in sync with IP core
+	 */
+	mem_virt_dma =3D dma_alloc_coherent(mdev->dma_dev,
+					  Z087_BD_AREA_SIZE, &mem_hw_dma, GFP_KERNEL);
+	if (!mem_virt_dma) {
+		res =3D -ENOMEM;
+		goto err_napi;
+	}
+
+	/* store for dma_free_coherent at module remove */
+	np->bd_base =3D (unsigned long)mem_virt_dma;
+	np->rx_desc =3D (struct z87_desc *)np->bd_base;
+	np->tx_desc =3D np->rx_desc + Z087_RBD_NUM;
+	np->bd_hw =3D mem_hw_dma;
+
+	/* clean BD Area */
+	memset((void *)np->bd_base, 0, Z087_BD_AREA_SIZE);
+
+	/* force new interrupt behavior */
+	z87_write32(dev, Z087_REG_COREREV,
+		    z87_read32(dev, Z087_REG_COREREV) | REG_COREREV_IRQNEWEN);
+
+	if (!(z87_read32(dev, Z087_REG_COREREV)
+		  & REG_COREREV_IRQNEWEN)) {
+		netdev_warn(dev, "%s: Couldn't set to new IRQ behavior\n", __func__);
+	}
+
+	/* init the process context work queue function to restart Z87 */
+	INIT_WORK(&np->reset_task, z87_reset_task);
+
+	/* Initialize i2c core */
+	np->i2c =3D z87_i2c_alloc(&mdev->dev, dev->base_addr);
+	if (IS_ERR(np->i2c)) {
+		res =3D PTR_ERR(np->i2c);
+		goto err_dma;
+	}
+
+	z87_load_mac_addr(dev);
+
+	res =3D z87_phy_register_mdio(dev);
+	if (res < 0) {
+		netdev_err(dev, "Unable to register MDIO bus\n");
+		goto err_i2c;
+	}
+
+	res =3D z87_phy_register(dev);
+	if (res < 0) {
+		netdev_err(dev, "Unable to register PHY\n");
+		goto err_unregister_mdio;
+	}
+
+	res =3D z87_dev_register(dev);
+	if (res < 0) {
+		netdev_err(dev, "Unable to register netdev\n");
+		goto err_phy_unregister;
+	}
+
+	netdev_info(dev, "MEN 16Z087 10/100 Ethernet controller (%pM)\n", dev->de=
v_addr);
+
+	return 0;
+
+err_phy_unregister:
+	z87_phy_unregister(dev);
+err_unregister_mdio:
+	z87_phy_unregister_mdio(dev);
+err_i2c:
+	z87_i2c_free(np->i2c);
+err_dma:
+	dma_free_coherent(mdev->dma_dev, Z087_BD_AREA_SIZE, (void *)np->bd_base, =
np->bd_hw);
+err_napi:
+	netif_napi_del(&np->napi);
+err_mem:
+	mcb_set_drvdata(mdev, NULL);
+	mcb_release_mem(mem);
+
+	return res;
+}
+
+static void z87_remove(struct mcb_device *mdev)
+{
+	struct net_device *dev =3D mcb_get_drvdata(mdev);
+	struct z87_private *np =3D netdev_priv(dev);
+
+	/* disable reset task first */
+	cancel_work_sync(&np->reset_task);
+	unregister_netdev(dev);
+	z87_phy_unregister(dev);
+	z87_phy_unregister_mdio(dev);
+	netif_napi_del(&np->napi);
+	z87_i2c_free(np->i2c);
+	mcb_set_drvdata(mdev, NULL);
+
+	if (z87_hw_recover(dev) < 0) {
+		/*
+		 * The reset could not be confirmed and no hardware reset
+		 * mechanism is available through MCB. DMA may still be active,
+		 * so intentionally leak the DMA allocations until reboot.
+		 * Release the MMIO reservation so a later probe can retry
+		 * quiescing the core before allocating new DMA memory.
+		 */
+		dev_err(&mdev->dev, "Hardware still not idle, leaking DMA buffers\n");
+	} else {
+		dma_free_coherent(mdev->dma_dev, Z087_BD_AREA_SIZE,
+				  (void *)np->bd_base, np->bd_hw);
+	}
+
+	mcb_release_mem(np->mem);
+}
+
+static void z87_shutdown(struct mcb_device *mdev)
+{
+	struct net_device *dev =3D mcb_get_drvdata(mdev);
+	struct z87_private *np =3D netdev_priv(dev);
+
+	cancel_work_sync(&np->reset_task);
+
+	rtnl_lock();
+	netif_device_detach(dev);
+	dev_close(dev);
+	if (z87_hw_recover(dev) < 0)
+		netdev_err(dev, "Hardware still not idle at shutdown, retaining DMA buff=
ers\n");
+	rtnl_unlock();
+}
+
+static const struct mcb_device_id men_z87_ids[] =3D {
+	{ .device =3D MEN_ETH_ID_Z087 },
+	{ }
+};
+MODULE_DEVICE_TABLE(mcb, men_z87_ids);
+
+static struct mcb_driver mcb_driver =3D {
+	.driver =3D {
+		.name =3D "z087-eth",
+	},
+	.probe =3D z87_probe,
+	.remove =3D z87_remove,
+	.shutdown =3D z87_shutdown,
+	.id_table =3D men_z87_ids,
+};
+module_mcb_driver(mcb_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("duagon Ethernet IP Core driver");
+MODULE_AUTHOR("Thomas Schnuerer");
+MODULE_AUTHOR("Javier Rodriguez");
+MODULE_IMPORT_NS("MCB");
diff --git a/drivers/net/ethernet/men/z87/men_z87_main.h b/drivers/net/ethe=
rnet/men/z87/men_z87_main.h
new file mode 100644
index 000000000000..71a8c6b922e0
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_main.h
@@ -0,0 +1,118 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* men_z87_main.h: MEN Z087 ethernet driver.
+ *
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#ifndef _MEN_Z87_MAIN_
+#define _MEN_Z87_MAIN_
+
+#include <linux/netdevice.h>
+#include <linux/etherdevice.h>
+#include <linux/ethtool.h>
+#include <linux/skbuff.h>
+#include <linux/mii.h>
+#include <linux/phy.h>
+#include <linux/phylink.h>
+#include <linux/i2c.h>
+#include <linux/bits.h>
+#include <linux/bitops.h>
+#include <linux/i2c-algo-bit.h>
+
+#define Z087_ETHBUF_SIZE	0x1000		/* size of 1 BD, PAGESZ aligned */
+#define Z087_CFGREG_SIZE	0x800		/* all from MODER to last Rx BD */
+#define WD_TX_TIMEOUT		(5 * HZ)	/* 5 seconds TX wait timeout */
+#define Z87_PACKLEN_DEFAULT	0x003c05fc	/* packet length defaults (without =
FCS) */
+
+/* BDDEF Buffer Descriptor defines
+ * Buffer Descriptor defines. ETH MAC can maintain up to 128 BDs in total.
+ * (0x80) BD location =3D base + 0x400 - base + 0x7ff ( =3D0x400 )
+ */
+#define Z087_BDSIZE		0x8		/* size in bytes of one BD */
+#define Z087_TBD_NUM		0x40		/* default number of TBDs */
+#define Z087_RBD_NUM		0x40		/* Z087_TBD_NUM make both equal	*/
+
+/* BDAREA address defines within one Buffer descriptor */
+#define Z087_BD_OFFS_LEN	0x2		/* offset of length within  BD */
+#define Z087_BD_OFFS_ADR	0x4		/* offset of Tx/Rx frame within this BD */
+
+enum z87_state {
+	__Z87_DOWN,	/* block TX and NAPI IRQ rearming while down */
+	__Z87_HW_DEAD,	/* core failed to idle, DMA buffers retained */
+};
+
+/*
+ * TX/RX Buffer Descriptors
+ * located between z87_base+0x400 and z87_base+0x800
+ */
+struct z87_bd {
+	void *addr;		/* pointer to buffer (cpu addr) */
+	dma_addr_t dma;		/* dma handle from dma_map_single or dma_alloc_coherent =
*/
+	struct sk_buff *skb;	/* pointer to skb for this BD */
+};
+
+/*
+ * z87_i2c: structure for i2c core
+ */
+struct z87_i2c {
+	unsigned long base_addr;
+	struct i2c_adapter adapter;
+	struct i2c_algo_bit_data algo_bit;
+	unsigned int i2c_bug;
+};
+
+/*
+ * z87_desc: structure for a single buffer descriptor used by the hardware=
.
+ * They are located between z87_base+0x400 and z87_base+0x800.
+ * This structure represents a single buffer descriptor used by the Z87 ha=
rdware.
+ * It contains the flags and the address of the buffer associated with thi=
s descriptor.
+ * It is used by the driver to manage the transmission and reception of ne=
twork packets.
+ */
+struct z87_desc {
+	__le32 flags;	/* flags for the buffer descriptor */
+	__le32 addr;	/* address of the buffer */
+};
+
+#define Z087_BD_AREA_SIZE	((Z087_TBD_NUM + Z087_RBD_NUM) * sizeof(struct z=
87_desc))
+
+struct z87_phy {
+	struct mii_bus *mdiobus;
+	struct phy_device *phydev;
+	struct phylink *phylink;
+	struct phylink_config phylink_config;
+	bool hf_supported;		/* half/full duplex capability */
+};
+
+/*
+ * z087_private: main data struct for the driver
+ */
+struct z87_private {
+	u32 cur_rx;				/* current position of the Rx Bd */
+	u32 cur_tx;				/* next Tx BD to be filled */
+	u32 dty_tx;				/* oldest dirty Tx BD */
+	unsigned long bd_base;			/* start address of BDs in RAM */
+	dma_addr_t bd_hw;			/* DMA address of BDs in RAM */
+	u32 features;				/* feature flags for the driver */
+	struct work_struct reset_task;		/* process context resetting (ndo_tx_time=
out) */
+	struct z87_bd tx_bd[Z087_TBD_NUM];	/* Tx Buffer Descriptor address */
+	struct z87_bd rx_bd[Z087_RBD_NUM];	/* Rx Buffer Descriptor address */
+	struct z87_desc *tx_desc;		/* pointer to Tx descriptors */
+	struct z87_desc *rx_desc;		/* pointer to Rx descriptors */
+	raw_spinlock_t lock;			/* main lock, taken in hardirq */
+	spinlock_t tx_lock;			/* lock for TX */
+	struct device *dma_dev;			/* the device we belong to */
+	struct device *parent;			/* parent device */
+	struct z87_phy phy;			/* PHY device information */
+	u32 msg_enable;				/* debug message level */
+	struct napi_struct napi;		/* NAPI struct */
+	struct net_device *dev;			/* net device */
+	struct z87_i2c *i2c;			/* i2c private data */
+	struct resource *mem;			/* memory resource */
+	unsigned long state;
+};
+
+extern const struct ethtool_ops men_z87_ethtool_ops;
+
+#endif /* _MEN_Z87_MAIN_ */
diff --git a/drivers/net/ethernet/men/z87/men_z87_phy.c b/drivers/net/ether=
net/men/z87/men_z87_phy.c
new file mode 100644
index 000000000000..9e968b70b4c8
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_phy.c
@@ -0,0 +1,229 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#include <linux/mii.h>
+#include "men_z87_main.h"
+#include "men_z87_hw.h"
+#include "men_z87_phy.h"
+
+/* timeout to wait for reply from MII */
+#define MII_ACCESS_TIMEOUT	10000
+
+#define Z087_PHY_IDLE_POLL_US	10
+#define Z087_PHY_IDLE_TOUT_US	10000
+
+static int z87_wait_status_busy_change(struct net_device *dev)
+{
+	u32 miival;
+	int res;
+
+	res =3D read_poll_timeout_atomic(z87_read32, miival,
+				       !(miival & OETH_MIISTATUS_BUSY),
+				       Z087_PHY_IDLE_POLL_US, Z087_PHY_IDLE_TOUT_US,
+				       false, dev, Z087_REG_MIISTATUS);
+	if (res) {
+		netdev_err(dev, "*** MII Read timeout!\n");
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
+static int z87_mdio_read(struct mii_bus *bus, int addr, int regnum)
+{
+	struct net_device *dev =3D bus->priv;
+	int res;
+
+	/* wait until a previous BUSY disappears */
+	res =3D z87_wait_status_busy_change(dev);
+	if (res < 0)
+		goto mdio_read_out;
+
+	/*
+	 * set up combined PHY and Register within Phy,
+	 * then kick off read cmd
+	 */
+	z87_write32(dev, Z087_REG_MIIADR, (regnum & 0xff) << 8 | addr);
+	z87_write32(dev, Z087_REG_MIICMD, OETH_MIICMD_RSTAT);
+
+	/* wait until the PHY finished */
+	res =3D z87_wait_status_busy_change(dev);
+	if (res < 0)
+		goto mdio_read_out;
+
+	/* fetch read Value from MIIRX_DATA */
+	res =3D z87_read32(dev, Z087_REG_MIIRX_DATA);
+
+mdio_read_out:
+	return res;
+}
+
+static int z87_mdio_write(struct mii_bus *bus, int addr, int regnum, u16 v=
al)
+{
+	struct net_device *dev =3D bus->priv;
+	int res;
+
+	/* wait until a previous BUSY disappears */
+	res =3D z87_wait_status_busy_change(dev);
+	if (res < 0)
+		goto mdio_write_out;
+
+	z87_write32(dev, Z087_REG_MIIADR, (regnum & 0xff) << 8 | addr);
+	z87_write32(dev, Z087_REG_MIITX_DATA, val);
+	z87_write32(dev, Z087_REG_MIICMD, OETH_MIICMD_WCTRLDATA);
+
+	/* wait until a previous BUSY disappears */
+	res =3D z87_wait_status_busy_change(dev);
+
+mdio_write_out:
+	return res;
+}
+
+static struct z87_private *z87_config_to_priv(struct phylink_config *confi=
g)
+{
+	return container_of(config, struct z87_private, phy.phylink_config);
+}
+
+static void z87_mac_config(struct phylink_config *config, unsigned int mod=
e,
+			   const struct phylink_link_state *state)
+{
+}
+
+static void z87_mac_link_up(struct phylink_config *config,
+			    struct phy_device *phy, unsigned int mode,
+			    phy_interface_t interface, int speed, int duplex,
+			    bool tx_pause, bool rx_pause)
+{
+	struct z87_private *np =3D z87_config_to_priv(config);
+	struct net_device *dev =3D np->dev;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&np->lock, flags);
+	if (duplex =3D=3D DUPLEX_FULL)
+		z87_set_mode_flags(dev, OETH_MODER_FULLD);
+	else
+		z87_clear_mode_flags(dev, OETH_MODER_FULLD);
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+
+	spin_lock_bh(&np->tx_lock);
+	if (!test_bit(__Z87_DOWN, &np->state))
+		netif_wake_queue(dev);
+	spin_unlock_bh(&np->tx_lock);
+}
+
+static void z87_mac_link_down(struct phylink_config *config, unsigned int =
mode,
+			      phy_interface_t interface)
+{
+	struct z87_private *np =3D z87_config_to_priv(config);
+
+	netif_stop_queue(np->dev);
+}
+
+static const struct phylink_mac_ops z87_phylink_mac_ops =3D {
+	.mac_config	=3D z87_mac_config,
+	.mac_link_up	=3D z87_mac_link_up,
+	.mac_link_down	=3D z87_mac_link_down,
+};
+
+int z87_phy_register_mdio(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	struct mii_bus *bus;
+	int ret;
+
+	bus =3D mdiobus_alloc();
+	if (!bus)
+		return -ENOMEM;
+
+	bus->name =3D "men-z87-mdio";
+	bus->read =3D z87_mdio_read;
+	bus->write =3D z87_mdio_write;
+	bus->parent =3D np->parent;
+	bus->priv =3D dev;
+
+	snprintf(bus->id, MII_BUS_ID_SIZE, "phy-%s", dev_name(np->parent));
+
+	ret =3D mdiobus_register(bus);
+	if (ret) {
+		mdiobus_free(bus);
+		return ret;
+	}
+
+	np->phy.mdiobus =3D bus;
+
+	return 0;
+}
+
+int z87_phy_unregister_mdio(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	mdiobus_unregister(np->phy.mdiobus);
+	mdiobus_free(np->phy.mdiobus);
+	np->phy.mdiobus =3D NULL;
+
+	return 0;
+}
+
+int z87_phy_register(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	struct phylink_config *config;
+	struct phylink *phylink;
+	struct phy_device *phydev;
+
+	phydev =3D phy_find_first(np->phy.mdiobus);
+	if (!phydev) {
+		netdev_err(dev, "no PHY found on MDIO bus\n");
+		return -ENODEV;
+	}
+
+	/*
+	 * Address 0 may be a broadcast alias of the PHY, which its driver can
+	 * disable at attach time. Prefer the PHY's own address when present.
+	 */
+	if (phydev->mdio.addr =3D=3D 0) {
+		struct phy_device *next =3D phy_find_next(np->phy.mdiobus, phydev);
+
+		if (next)
+			phydev =3D next;
+	}
+
+	config =3D &np->phy.phylink_config;
+	config->dev =3D &dev->dev;
+	config->type =3D PHYLINK_NETDEV;
+	config->mac_capabilities =3D MAC_10FD | MAC_100FD;
+	if (np->phy.hf_supported)
+		config->mac_capabilities |=3D MAC_10HD | MAC_100HD;
+	__set_bit(PHY_INTERFACE_MODE_MII, config->supported_interfaces);
+
+	phylink =3D phylink_create(config, NULL, PHY_INTERFACE_MODE_MII,
+				 &z87_phylink_mac_ops);
+	if (IS_ERR(phylink))
+		return PTR_ERR(phylink);
+
+	np->phy.phydev =3D phydev;
+	np->phy.phylink =3D phylink;
+
+	return 0;
+}
+
+void z87_phy_unregister(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	phylink_destroy(np->phy.phylink);
+	np->phy.phylink =3D NULL;
+	np->phy.phydev =3D NULL;
+}
+
+int z87_phy_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	return phylink_mii_ioctl(np->phy.phylink, ifr, cmd);
+}
diff --git a/drivers/net/ethernet/men/z87/men_z87_phy.h b/drivers/net/ether=
net/men/z87/men_z87_phy.h
new file mode 100644
index 000000000000..7e172679dfad
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_phy.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#ifndef _MEN_Z87_PHY_
+#define _MEN_Z87_PHY_
+
+int z87_phy_register_mdio(struct net_device *dev);
+int z87_phy_unregister_mdio(struct net_device *dev);
+int z87_phy_register(struct net_device *dev);
+void z87_phy_unregister(struct net_device *dev);
+int z87_phy_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd);
+
+#endif /* _MEN_Z87_PHY_ */
diff --git a/drivers/net/ethernet/men/z87/men_z87_regs.h b/drivers/net/ethe=
rnet/men/z87/men_z87_regs.h
new file mode 100644
index 000000000000..88e93669daa2
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_regs.h
@@ -0,0 +1,94 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#ifndef _MEN_Z87_REGS_H_
+#define _MEN_Z87_REGS_H_
+
+#include <linux/bits.h>
+
+/* Z087_REGISTERS */
+#define Z087_REG_MODER		0x00	/* Mode control */
+#define Z087_REG_INT_SRC	0x04	/* IRQ source */
+#define Z087_REG_INT_MASK	0x08	/* IRQ Masking */
+#define Z087_REG_PACKLEN	0x18	/* Packet Len (min/max) */
+#define Z087_REG_COLLCONF	0x1c	/* Collision/Retry Conf */
+#define Z087_REG_CTRLMODER	0x24	/* Control Module Mode */
+#define Z087_REG_MIIMODER	0x28	/* MII Mode Register */
+#define Z087_REG_MIICMD		0x2c	/* MII command */
+#define Z087_REG_MIIADR		0x30	/* MII Address */
+#define Z087_REG_MIITX_DATA	0x34	/* MII Transmit Data */
+#define Z087_REG_MIIRX_DATA	0x38	/* MII Receive Data */
+#define Z087_REG_MIISTATUS	0x3c	/* MII Status */
+#define Z087_REG_MAC_ADDR0	0x40	/* MAC Addr[0-3] */
+#define Z087_REG_MAC_ADDR1	0x44	/* MAC Addr[4-5] */
+#define Z087_REG_HASH_ADDR0	0x48	/* Hash Reg 0 */
+#define Z087_REG_HASH_ADDR1	0x4c	/* Hash Reg 1 */
+#define Z087_REG_TXCTRL		0x50	/* TX control */
+#define Z087_REG_BDSTART	0x5c	/* Startaddr of TxRx BDs */
+#define Z087_REG_RXEMPTY0	0x60	/* RxBD[31:0] empty Flag */
+#define Z087_REG_RXEMPTY1	0x64	/* RxBD[63:32]empty Flag */
+#define Z087_REG_TXEMPTY0	0x68	/* TxBD[31:0] empty Flag */
+#define Z087_REG_TXEMPTY1	0x6c	/* TxBD[63:32]empty Flag */
+#define Z087_REG_RXBDSTAT	0x70	/* RxBD count and status */
+#define Z087_REG_SMBCTRL	0x74	/* SMBus bitbang interface */
+#define Z087_REG_COREREV	0x78	/* core revision register */
+#define Z087_REG_RXERRCNT1	0x7c	/* Symbol/CRC errors count */
+#define Z087_REG_RXERRCNT2	0x80	/* # of rcvd Frames/busy Err count */
+#define Z087_REG_TXERRCNT1	0x84	/* FIFO underrun/Late coll. count */
+#define Z087_REG_TXERRCNT2	0x88	/* # of sent frames/TxBD full count */
+
+/* TXDB Tx Buffer Descriptor Bits */
+#define OETH_TX_BD_UNDERRUN	BIT(8)		/* Tx BD Underrun Status */
+#define OETH_TX_BD_RETRY	GENMASK(7, 4)	/* Tx BD Retry Status */
+#define OETH_TX_BD_RETLIM	BIT(3)		/* Tx BD Retransm Limit Stat */
+#define OETH_TX_BD_LATECOL	BIT(2)		/* Tx BD Late Collision Stat */
+#define OETH_TX_BD_DEFER	BIT(1)		/* Tx BD Defer Status */
+#define OETH_TX_BD_CARRIER	BIT(0)		/* Tx BD Carrier Sense Lost Status */
+
+/* RXDB Rx Buffer Descriptor Bits */
+#define OETH_RX_BD_EMPTY	BIT(15)		/* Rx BD Empty */
+#define OETH_RX_BD_OVERRUN	BIT(6)		/* Rx BD Overrun Status */
+#define OETH_RX_BD_INVSYMB	BIT(5)		/* Rx BD Invalid Symbol Status */
+#define OETH_RX_BD_DRIBBLE	BIT(4)		/* Rx BD Dribble Nibble Status */
+#define OETH_RX_BD_TOOLONG	BIT(3)		/* Rx BD Too Long Status */
+#define OETH_RX_BD_SHORT	BIT(2)		/* Rx BD Too Short Frame Status */
+#define OETH_RX_BD_CRCERR	BIT(1)		/* Rx BD CRC Error Status */
+#define OETH_RX_BD_LATECOL	BIT(0)		/* Rx BD Late Collision Status */
+
+/* COREREV Core Revision Bits */
+#define REG_COREREV_IRQNEWEN	BIT(8)		/* Enable new interrupt behavior */
+
+/* MODER Register bits description */
+#define OETH_MODER_RXEN		BIT(0)		/* Receive Enable */
+#define OETH_MODER_TXEN		BIT(1)		/* Transmit Enable */
+#define OETH_MODER_BRO		BIT(3)		/* Broadcast Enable*/
+#define OETH_MODER_IAM		BIT(4)		/* Use Individual Hash */
+#define OETH_MODER_PRO		BIT(5)		/* Promisc Mode */
+#define OETH_MODER_IFG		BIT(6)		/* Min. IFG not required  REV01:NA */
+#define OETH_MODER_EXDFREN	BIT(9)		/* Excess Defer REV01:NA	*/
+#define OETH_MODER_FULLD	BIT(10)		/* Full Duplex */
+#define OETH_MODER_CRCEN	BIT(13)		/* CRC Enable */
+#define OETH_MODER_PAD		BIT(15)		/* Pad Enable */
+#define OETH_MODER_RECSMALL	BIT(16)		/* Receive Small REV01:NA */
+#define OETH_MODER_RX_IDLE	BIT(17)		/* RX Idle Status */
+#define OETH_MODER_TX_IDLE	BIT(18)		/* TX Idle Status */
+#define OETH_MODER_HD_AVAL	BIT(19)		/* Half duplex available */
+
+/* INTS Interrupt Source Register bits description */
+#define OETH_INT_TXF            BIT(0)          /* Transmit Frame IRQ */
+#define OETH_INT_TXE		BIT(1)		/* Transmit Error IRQ */
+#define OETH_INT_RXF		BIT(2)		/* Receive Frame IRQ */
+#define OETH_INT_RXE		BIT(3)		/* Receive Error IRQ */
+
+/* CMDR MII Command Register */
+#define OETH_MIICMD_RSTAT	BIT(1)		/* Read Status */
+#define OETH_MIICMD_WCTRLDATA	BIT(2)		/* Write Control Data */
+
+/* MIISR MII Status Register */
+#define OETH_MIISTATUS_BUSY	BIT(1)		/* MII Busy */
+
+#endif /* _MEN_Z87_REGS_H_ */
--=20
2.56.1

