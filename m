Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.143
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247282;
	b=BP8wAl+/K6rnEjPPsnFcf45dRP4aHeVLa2V4zit624SoR16XsTYQawSxFapnvyZIYJcd
	 FtXsBnrPOoM2JGwSfY8bQ26OoRNDvh2rT8mKU8BAj00484r4SC1RIoCS1b1JmS/BmE8gb
	 cvo8YujBZ81hmLTfCs+JNglL//PbJ7A1Vxp1vjsmhzdNVC/VwprpHOQAI2n80C3nWilwv
	 Ue17O0suFyQBi1wTVJK64F1abJwtLZCpJGD1PqBMnX8KRS4M6aFCTFrv9OghUBc6QOZt6
	 hoa3cTGc8gwYVCohMLJE4K24fsTwGoro3ARb7CjvLfivfH5pHBUhQ05EDr1ZfUYyVJQ==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247282;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:From:
	 Date:Subject:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-CLOUD-SEC-AV-Info:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CLOUD-SEC-AV-UUID:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	bh=ehBwQ2nj8idDw7ewFtWOjqc41mqJl/DyGocKy4xdEtA=;
	b=OvB0vhX001Ws9YYFRMai7nqz+2kYe6221SfS/mzDs4jnr+3CJrjL/2jeE/wB9075/vXg
	 RU06DhVmJbpoDnsWes3r6VrURojACAcisKTapPzV+YJyq0Vr0o4c4FUPw+IMIwVkCW4Kk
	 Q8hHLF/KWvPPFq4V3cdCFyVWVYeLT51pdNryt3y8E+07P1rRVLPX4XVc6S4CpiHxMGjW3
	 5X7Dji56+qg+R4awV9c0yxEnIN0gDL1D09v+UBhAIKvWLT/CVMOmB4Z4IUyGH1++kKDcp
	 iaGxinz4eEExztghNrp/8beJOUs8+4cvRluc6ODUqx3nUYEgb3xHN3YnDJkJ8cpF2Lg==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b="Tb8WhGz/";
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b="Tb8WhGz/";
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.143
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021143.outbound.protection.outlook.com [52.101.65.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CAF606A6A5
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CAF606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=Tb8WhGz/;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=Tb8WhGz/
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=ER1fFw2yeJtZJOJ7foL1LqqkBDEkMJ1MP2M73EK8i/1DhwqyX/lQYO5gfNBosMy5Yyp/x4918IheupV9f130V7txo6qHC1rtQ2SfzQ41QTxWpy2CGqJD/8ovzJN004mpNujbqg2hUg5zPCL2i/R2XirS3x1IEds8xaIAZ0jfhj/DwjhRABBcrgrwqT74Z7nCEugjdAUOgEBYseQrSDDT5SyjfkH8D3SjWj7TZdsGSb3e9ke+MPiwi+BGKfL4iQx2cN7+utNiNuHZm28coWC3rWeCoB7xIbiqpu39bJotZswhBISOjzj1YRtbGadSbFm7HkD4BxmhB0EqcayiK2Jk6A==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ehBwQ2nj8idDw7ewFtWOjqc41mqJl/DyGocKy4xdEtA=;
 b=XNeIg4xIc3mVcemCEtpcyfDCU6aRoKAH7xhW9fPztYQDLDRWMVpAgjCJOE/TW8ERcaTvTV0WwuUWNJQgE7b1PBQl8CMCxOyha7nLofgKzxmZ8It8ERkewcR9D0X+eYuiEnKVQNlVi8MSICfTPN/+sJ/gID/biWVILbBoN3RTcHF5IG/casBpI8w2Ij4MgKiq8kXPcK8K876KmeOwBNDVI9lkdxl0MsEG+NJY6SH2rIDy1+NLQG/w1uzjMKMlPUTKOEEzpIP4uytOTTHSWfinrDB4sm/7ENMPVcaxCGy7cIp7H4DPAxAKlSYrjyowHvuXuPElNJXN+aibVja+dowssA==
ARC-Authentication-Results: i=3; mx.microsoft.com 1; spf=fail (sender ip is
 52.17.62.50) smtp.rcpttodomain=armlinux.org.uk smtp.mailfrom=solid-run.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=solid-run.com] dkim=[1,1,header.d=solid-run.com]
 dmarc=[1,1,header.from=solid-run.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ehBwQ2nj8idDw7ewFtWOjqc41mqJl/DyGocKy4xdEtA=;
 b=Tb8WhGz/8rDjn/sZ287ctILRwh+/xa85uJFv8hI9kWCGsieNiZf7Ndi79xrlZ5hBJtwUfyR3KfqXLxKDuMOXrMXN2HiLJxnsU4XBMyvG42dqiR21k2Ef/McsyhmVxSSH2EmDvHoQ69VkHMI9iUmgMf6mYx2LsGnjWdHZOI12kcJh9wHHckZDFQejQZipaXib2N0H7gaz4aPJmupu+gansm26anw1oUCcAbdBtjZ36sIu667uNxac05MkU9kJguJRKwU13jkO1ongas7swnzcOoJ2/ZhKGrum9fQJGs6m/wQW1GQLc8XBV/Ob4UbLQGMzJbwdNkg1TI9Ga5wCcYiVHw==
Received: from MR1P264CA0001.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:2e::6) by
 DBBPR04MB7674.eurprd04.prod.outlook.com (2603:10a6:10:1f5::10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 11:21:17 +0000
Received: from MAD0EPF000008BF.eurprd04.prod.outlook.com
 (2603:10a6:501:2e:cafe::69) by MR1P264CA0001.outlook.office365.com
 (2603:10a6:501:2e::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:21:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MAD0EPF000008BF.mail.protection.outlook.com (10.167.241.168) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:21:16 +0000
Received: from emails-8287008-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-5.eu-west-1.compute.internal [10.20.5.5])
	by mta-outgoing-dlp-911-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 995BF7F3EE;
	Mon, 14 Dec 2026 11:21:16 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797247276;
 b=HBFRuBPlrgYDl3j6o467YPPsJeZ+YWZ13rt6/iHphav+TOgYzNjVbO6cG0ssffrLoyr/l
 80rMd4m4jBMLRzsCw26wb/Gd/jgb06i7xCIq7QFSxJH1M6dfc64a10EKEcSNDuZKeQRdsQC
 mCpWcUdvqHtUgwX77a8L/IlhzrM1/G4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797247276; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=ehBwQ2nj8idDw7ewFtWOjqc41mqJl/DyGocKy4xdEtA=;
 b=hJQF8C6DxlF6QhX03UFJv9ntrpF7Xw3Od1T2Maw/Te3KEdoGgtXo3hs4JRO8fQU2h2891
 YFiF9P99zQFbGLg42BumWfHq0Yx7dpnGc0w8NhhvlCUmuXFw0Vq0FzVIP/TpMuILpjX9qzx
 khPGm3b1E69e+Z60HTG43LNsmzE08EQ=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ehBwQ2nj8idDw7ewFtWOjqc41mqJl/DyGocKy4xdEtA=;
 b=Tb8WhGz/8rDjn/sZ287ctILRwh+/xa85uJFv8hI9kWCGsieNiZf7Ndi79xrlZ5hBJtwUfyR3KfqXLxKDuMOXrMXN2HiLJxnsU4XBMyvG42dqiR21k2Ef/McsyhmVxSSH2EmDvHoQ69VkHMI9iUmgMf6mYx2LsGnjWdHZOI12kcJh9wHHckZDFQejQZipaXib2N0H7gaz4aPJmupu+gansm26anw1oUCcAbdBtjZ36sIu667uNxac05MkU9kJguJRKwU13jkO1ongas7swnzcOoJ2/ZhKGrum9fQJGs6m/wQW1GQLc8XBV/Ob4UbLQGMzJbwdNkg1TI9Ga5wCcYiVHw==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by PA1PR04MB10626.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 11:20:56 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:20:56 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Mon, 14 Dec 2026 12:20:48 +0100
Subject: [PATCH net 4/5] dpaa2-eth: Stop the MAC before disconnecting it at
 runtime
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-dpaa2-crashes-v1-4-6e48e8b23bb4@solid-run.com>
References: <20261214-dpaa2-crashes-v1-0-6e48e8b23bb4@solid-run.com>
In-Reply-To: <20261214-dpaa2-crashes-v1-0-6e48e8b23bb4@solid-run.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Ioana Radulescu <ruxandra.radulescu@nxp.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
 Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR4P281CA0137.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::17) To MMZPR04MB400504.eurprd04.prod.outlook.com
 (2603:10a6:190:28::8)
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
	MMZPR04MB400504:EE_|PA1PR04MB10626:EE_|MAD0EPF000008BF:EE_|DBBPR04MB7674:EE_
client-request-id: 326d976e-8602-419c-909c-4074bb4dbfd6
request-id: 7773627e-8d10-4565-c894-08df59d450ce
X-MS-Office365-Filtering-Correlation-Id: d5cf9a32-28e0-41c9-cb42-08df59d45ef2
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|7416014|366016|376014|52116014|1800799024|23010399003|56012099006|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info-Original:
 GM0lGCXq0Xv23tm5BKcvM9s22T2dmPttN9Y2gj89hGSCDJqcQsfxWoN1rHPItbWDxp3j2VOKangWbZE7qeCXplZ+XF1KcnFDyanD8kVE/txVm8kK47Y0/s6ooBf7o4iyDe9eu1fzPcIyZfMCX8V+2vc+x/xKZeeoMFPOD9NdmMOfJZlYq3T58xWt4ogTP5E+oJS/68Hf2fbkwCHSamYoXBbva7kg2+hL1v3ZfSWRLeOfNmlSUY7L5I75H/Bnq9EsOGXL84CFBsJNWhMy7z7euglymdG2GYkpN1Bat/FK3ERvCxlG7MCvTlAqAeI/NO1n3oOj6h2byrIB6WLDYiHYadui2sThnzBiAtsuHKeGNXQNDKJ+PTpRZJBRrSd+7pLaUnV1JBkFnBn561vdhZdLKbHIXDSNRJ0qS+41aA0t8nP82DPdMtjhRTEeV5c79CNG+zBkC71hHE/BHq2W0FsSRck40B+WlMRjLaBIYkhHo+8eWMlny6ZRWo5dCOMU1mwuq6Ujq7Xu2HlOVlYcTYVJH/W7xijDS1dqLgha/XekF7Tko1grUWvnQ9SHzF6T/UnYFcub7yhBAcoeQWyEsR8NMYfk6P58fVZzq9w9K1QrTkTZSGkKrEDkCfD9kh9DyiyrE3Q79RDIa/bJ7o1zOrwFjcp6Hfd+1NXYNkU9pXBnQEQ=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(366016)(376014)(52116014)(1800799024)(23010399003)(56012099006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 mgAHW3dCunrjRGLLZX2K/msUOU78IG6wNzdL7tucB++LVL3wCy+GETqij+CsN7QvQrhLH/lbhWjND+UVPOOzJitADFC7mScaw0mPZfQwYF7ZyFsPebnq+EdMvtheDVLAHMUWi+ICVKOxbTxYxbuRNwJC5wsaFem4wlo3dCpCVFVcDXkwBCCyq7gIFiNWxFj37HNIzG+M+MVwCZTz4jqVc2wCupbCyvpfXONK4SotjtXDuxeIQ5zjLEvqFH7lUI1pM1Gdnrp30GWab76YSwHWUwEgCoiBt2k6T/33hSX9OZTKOVz0bGALZ5gSGfAMulqbq6NhWabjGur7sDgkQihOPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10626
X-CLOUD-SEC-AV-UUID: 79d8d74db1184dbfa86222e0dd197882:solidrun,office365_emails,sent,inline:3d4066483fac8d74367a95fc04c40b3b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gtTYqBMrh7UjyHBPRc4xBACRbXdXeAWB3DvKHGhylRGn35KBLkcRsKBnX0IoaOQmdNN2mzzXPTDV1m/c3DKAo5BGtCTqjUrbU7ho6UtfA7hjN4toj9nBjgvZC1Te+9jxtve1CXMgwYzraYh8y+i2q5uWyN9XigbSvJkzazgAo2IkwBqDXkzYl1iiQseo+17m9XB65a+vpKKZPeoxcCkecWyyterAmN/opTN7XNw6chrGqC5mXRctV1gOyn1G53HrJipABzZr/d4mCbB8l0EzJ9JYTlY9At/2YY59Qg9WOHNN9cbX6vxAYzC0NQIGXjCMKHHubKhnuUTn3VoXJDtxyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ehBwQ2nj8idDw7ewFtWOjqc41mqJl/DyGocKy4xdEtA=;
 b=PJsWg78Ay08W0p9xzbRdiIzIwXLGIPHZzscOaRx/5112t7BhvlSJEq8GGTinGQp7kRr4pMMnVnLJBIv4r1v+eQs789wVSO5cMhNVnzn7gG7o4cKNacZ7HbtcmNmEl0Se6S149Ldz1oJGJb8+HnlBN2bSwsttrQde8cLRaRRlc+ymbDnfA05DF5ONkxDUv4pmHOxhHjTka4rnMmatM1fbb0Or0DOaquJunKvwEbtgWDu/mA7CxBpKKnuH5MOGsLkspYVMP5F7w0BPM0MJjsN4ZEAWOrnMnqUKr7gviXsi5YEBsgEKAu8hLiDvEkTsG+RN7RkqK4nw5Py/ujhRarHxnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008BF.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	7773627e-8d10-4565-c894-08df59d450ce
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|35042699022|7416014|14060799003|82310400026|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	tDkTeqpBsLMBC/m2yzNP5Rc4c86majISnv98/4ddGXLtp0QjLJ4AHdpycw51/Qd7Lx5E6fygAPHzdmqjhb6ssA8b2YP17eF9C7OVGY6A1QzLBxmrJLfYRbLptFbpnCZnyQrC6O71+x2tkR8meEayZe2/RMZwiCNKUaDbjFWDmC4BlXG0PFB8Y4Tvs6QUjvW4INhECZ2z6A1+5gY3w2yjoQ/BFwxkytVzMpqe8o9WxT1rGNZI57GCLdmtsbz1jEy38muWam7yyHEoaiU/7uzX4JHWbxXBJAvwmRNQuXZQTbOL8nmDaE1H2yKoP3i9Y6oMlqeELQBijq7Aiq70mztsH2QjHdQQSND3127YSPv4PXszv4kha7gRFxaJ+doGrxVzkPcG1/y/ZJPJqkyW2JkdExfRhibJ28474VzJx+gYOiC1cmPzGz52N2W5X/cC/fKesUqmTewfmG4CuysR3RKF6uA8rct+9jqAtMGzOWtuPuo5ojlpmYG3txgYF2pAt2s1HIiinGIA9mbAyeeeo8ov0Z9Ec76yPJ6yZQOzSRcVkBl79Ipwn4uo31UlyE7jcegatPoGxFhhZ9EsqaEqkIaj+gShYTGmtyxY20tWDEI2yZthNKNiicL/aa1/ae4o/E+AcBKUaf+PhvTn3ESZ4WyFXnX2I+2yoLZCZbl596NoKi/9z7AVNntt6wJXbSwMPrafwpf8GPjhlGYOYAttIyLLpw==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(35042699022)(7416014)(14060799003)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4SCdmoWjWsVM0lopD9hUYWG2eUWiKOF42EDuyb8hi9dPcErebYP2NcX93KDV8nJ54BxriFjJpM7EBEQfLT4apEIusi+XxPfaSOyhgv7b+5DYtGu3NHYzcC+VAeZ3DrsOH8RO7OUCPXHGJMDzm1G/JasbKtOApz3XQaywObj2VsDOWdWh7QKoTJSOWXgaTQNewNHyLzSwRX435kF0IyfbnW7aKKM6pR3sOHTGL55DAcGcVR/zt29elHA8slmtdJz78inyKBFFO0QxvvPjM4V9okFpQiQAcPtQ+wrIpzTOASgsnYY1rGr/TedCDczgDwMmwnsfqjPz3yFYUTr3JicO++hDoc++wTrcWMZmfvbEeihILwSvQY6nE02BFcrZjxM5TO6i0mdHfsYywPKUsrs+p6j46K7cetoJmJo81ehMvyJUelSuAU7I+BNvt+d3ad7q
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:21:16.9761
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d5cf9a32-28e0-41c9-cb42-08df59d45ef2
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008BF.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7674

The "endpoint changed" IRQ handler connects and disconnects the MAC
without regard to the state of the netdev. dpaa2_mac_start() and
dpaa2_mac_stop() are only called from the open and stop callbacks.

When the MAC is disconnected while the netdev is up, phylink_destroy()
frees a phylink that was never stopped, with its link poll timer still
armed, and the SerDes phy is never powered off. A MAC connected while
the netdev is up is never started.

Stop the MAC before disconnecting it, and start it after connecting it,
if the netdev is running. Restart the TX queues before starting the MAC,
as they may have been stopped while the link state was not managed by
phylink.

Fixes: 719479230893 ("dpaa2-eth: add MAC/PHY support through phylink")
Assisted-by: LLM
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 19427e16df114..0ee0b566be692 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -4698,10 +4698,17 @@ static int dpaa2_eth_connect_mac(struct dpaa2_eth_priv *priv)
 		}
 	}
 
+	rtnl_lock();
 	mutex_lock(&priv->mac_lock);
 	priv->mac = mac;
 	mutex_unlock(&priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(priv->net_dev)) {
+		netif_tx_start_all_queues(priv->net_dev);
+		dpaa2_mac_start(mac);
+	}
+	rtnl_unlock();
+
 	return 0;
 
 err_close_mac:
@@ -4717,11 +4724,16 @@ static void dpaa2_eth_disconnect_mac(struct dpaa2_eth_priv *priv)
 {
 	struct dpaa2_mac *mac;
 
+	rtnl_lock();
 	mutex_lock(&priv->mac_lock);
 	mac = priv->mac;
 	priv->mac = NULL;
 	mutex_unlock(&priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(priv->net_dev))
+		dpaa2_mac_stop(mac);
+	rtnl_unlock();
+
 	if (!mac)
 		return;
 

-- 
2.53.1

