Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.73
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044125;
	b=i9nl81FT1urfDt19PVHKZWs4zsFWnGLWefq5vM9raGoXbjkuE5ocOEvdRVHX6EssmJlf
	 iYBZn9moEvONgZPvfDbJQxfErErwRyoSgUcPR9uMpR9SKFioXcsqA9E6k/vGowsbB1nTE
	 scBmBfKifKrPvMFLvnumW4MRK66qix1vrl9uLAZXPJChR4QgbMwTcfrhHKZythbHv6Rec
	 soVTwY5mQPLdPinjZYyMMNKRXMVHEkmhe2AX1oVqb6dga0Liw81XCjNq1RLymouTap6D8
	 0LNyVjkqNeR6hFwXbhZufmv01K8FrqSAYBX/YZ5g/5CMxYiT1OpiaiZC7C1Sn7ox40g==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044125;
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
	bh=a2pV95muUNpTG86xucZywDmvS9pDkOnLRfHg0+ybSJs=;
	b=YlkQozsR0C1HiTBlS9725La2o9Avh9+SljFct24ex4XSowpdSJcoYnLdVr6ihDzudjCp
	 1SLDxFph+7RT4f5mYmU4PMvgUnNck/ZacCsWOE+WCFE6pl77ySUh0LenZ7y8XurXhkYAZ
	 a6ekUHG0z+yGFDTWN9iUTsWVAWVTGjVrjzURWX3noxswFQnBcOczUVFELbUeFX1QsKhC2
	 VuIehRjLkFNLg+j6aplWSsA1RsS/LvhuL9ZocBhFoJzZeVBHOZOeDluXrprIjaY81vqHG
	 xdvNK9/8gwWL2D0SxAJVxKxodDwSHK5ylcoMJQaOkovMNqwEg8k23LqAAxVCkeGw8Tg==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=GeDMsqR+;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=GeDMsqR+;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.73
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023073.outbound.protection.outlook.com [52.101.83.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5630A606A685
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5630A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=GeDMsqR+;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=GeDMsqR+
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=RwtZ6Ln1DRX8bifMklEXQaDUrOQ2bMImMO1scmsDC6+SUki1uYGJs422NfOA6uzCValFYlPRlgTUiNMeQNLsLguvBWdJpKQ1nh/zrg72gUdqgxADLjqHJtaYv5MBnrqyYE0SBiVwMyXMvOJaK9lmTdO8kdNpmcOjcdZ4azkrf7EhruftgqpGj2B8EvAJS9kbbY2dd+qP/K1Hnh2kGLZBnU9dWmhlDPmm4gODoNK88xXUSMxUrbR+srI3cfb8p7Qpn/t/1V/86DMibZCDts45UNRuBbua9Uc7bYogO8qm5OvaXPT+zTweDDvWvy/6Von4J8lc11bEXJUBtRB7iwBqnA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a2pV95muUNpTG86xucZywDmvS9pDkOnLRfHg0+ybSJs=;
 b=f/Zr7cZZqrv0GuxBQ6oMWKmyCBh7+DIcKVT/y6CotsPzH5FjZSPIq9+9S+rDftjXLqyCxhWyH2e2QR1IW0hidsH1JHhGe5ShNDFdQWE0JhQG9iN4/0LTVz2FGFT9vD0j3jjSi0HjF6r+daHd+53tCMsld7xfLLm16kwqqm3NyFR1EuhxITUv7FGGV8anZJnjrmsS3Ji2NN5/dTK+VBZ9j/DfKT755sFcyNNG4hpinWvihSdQ1T72NY9rPoVBXp4XHUBnslhGfs/Ck7fVUBiLOuV2XdE7laK2vJgmVvsvmSuisbB0r6DB+xEnor9dRQS4ePClmilnHR8RdKvoAuwEsw==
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
 bh=a2pV95muUNpTG86xucZywDmvS9pDkOnLRfHg0+ybSJs=;
 b=GeDMsqR+JFU4xP0zyGmzSD/+kNKOh9n81oWmeG2T3Z2TYkWTHBNEzt+EE6E+qEZjXKuXA3HGL4/OjkjHWBOturKIcItVT0G4ST0NU1ViBCNIal9Z32nMQDfgvooeFXcRpYh0vwxQBiikSfhyHeE2oqMo+JD11ZURw20jx6jBvc3JnYsJGxEYAq9QbFvRiv79TUxTGblkRJeFM6ImbF5DiO7XM9x/a//z1IhXDooBTOueRc4ZisTLvqrYFnjVzVtdbe7OF2vnddqTFbG1CFKdvNSv0qJ6nnzAsx6GWPfpV7kJlAOl+rMF3lkfRVu9Q3FZmaDSsIrcF9sih4wyVfsoOw==
Received: from DU7PR01CA0017.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::19) by AM7PR04MB6917.eurprd04.prod.outlook.com
 (2603:10a6:20b:109::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 16:41:59 +0000
Received: from MAD0EPF000008AF.eurprd04.prod.outlook.com
 (2603:10a6:10:50f:cafe::3) by DU7PR01CA0017.outlook.office365.com
 (2603:10a6:10:50f::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 16:41:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MAD0EPF000008AF.mail.protection.outlook.com (10.167.241.184) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:41:58 +0000
Received: from emails-8749469-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-20-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 1D1897EF81;
	Wed, 23 Dec 2026 16:41:58 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044118;
 b=VtbLlCChF8hrtTKWRjRD9kYji0if+xjmMLKN59KHK9VAuw3/sun+M5njE8kkayuyYgfBL
 ttgch4xbY6c58W3jTAQmhfyHQK4EFmfe+iFHZtvYqYROTzhKrbtbp8R0wc8N0wEzJURMFPe
 fHAkbQ3mAmLHcFbWZCvKkCtE7J7Ydic=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044118; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=a2pV95muUNpTG86xucZywDmvS9pDkOnLRfHg0+ybSJs=;
 b=oyhiK8YTW0lmGhQJvYqh6GkJdKOuMI0VwtuynEjeZeS8FXDMO08gpldRL6JsBvXodl+oI
 Z+vWEX17iEecItj2/1pvc3EmyxekA1/g935arSIepV9Gmci8N3yj23vxM6A6zHKQoS199Y0
 rICZ51FQlrNhLJPUjIg03n/LuMVSRt0=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a2pV95muUNpTG86xucZywDmvS9pDkOnLRfHg0+ybSJs=;
 b=GeDMsqR+JFU4xP0zyGmzSD/+kNKOh9n81oWmeG2T3Z2TYkWTHBNEzt+EE6E+qEZjXKuXA3HGL4/OjkjHWBOturKIcItVT0G4ST0NU1ViBCNIal9Z32nMQDfgvooeFXcRpYh0vwxQBiikSfhyHeE2oqMo+JD11ZURw20jx6jBvc3JnYsJGxEYAq9QbFvRiv79TUxTGblkRJeFM6ImbF5DiO7XM9x/a//z1IhXDooBTOueRc4ZisTLvqrYFnjVzVtdbe7OF2vnddqTFbG1CFKdvNSv0qJ6nnzAsx6GWPfpV7kJlAOl+rMF3lkfRVu9Q3FZmaDSsIrcF9sih4wyVfsoOw==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AM0PR04MB6770.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:48 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:48 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:49 +0100
Subject: [PATCH net v2 09/12] dpaa2-switch: Connect to the current endpoint
 on an endpoint change
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-9-cd1db8dbac5e@solid-run.com>
References: <20261223-dpaa2-crashes-v2-0-cd1db8dbac5e@solid-run.com>
In-Reply-To: <20261223-dpaa2-crashes-v2-0-cd1db8dbac5e@solid-run.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Ioana Radulescu <ruxandra.radulescu@nxp.com>, 
 Robert-Ionut Alexa <robert-ionut.alexa@nxp.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
 Razvan Stefanescu <razvan.stefanescu@nxp.com>, 
 Bogdan Hamciuc <bogdan.hamciuc@nxp.com>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, 
 Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR4P281CA0327.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::11) To MMZPR04MB400504.eurprd04.prod.outlook.com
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
	MMZPR04MB400504:EE_|AM0PR04MB6770:EE_|MAD0EPF000008AF:EE_|AM7PR04MB6917:EE_
client-request-id: aa15ad7e-21b3-4683-a1e5-94c313a5d16b
request-id: ad3226d7-5259-4055-9620-08df6113a338
X-MS-Office365-Filtering-Correlation-Id: b19446e7-aba2-423b-8b28-08df6113a97f
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|376014|7416014|52116014|10070799003|23010399003|10067099003|18002099003|22082099003|261009223027099003|261026121527099003|261021123027099003|261021121427099003|5023799004|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info-Original:
 a89eYix21Fc5stwnaXJfhnpNgkJHWucSZRndWVaHdheEgazuJyu5opivGo41hgQrfvKHa5ylQE+VHzxH6pT71vk1wV93q/SJgvv9vp3Tl8dqucC3cz//RKWJeD2MGkj+m8YRh+wPKRGyZl0sSei7ZlJLCDtK87WtKbvlh2dN8HI8gzj7/kpjiWvDB2aG3BrgjTHYtt1/Vx5xmkfLuLp/v4vZ3HgDHZPy3CuaTWXVjCTaqCrZObkQIhVHvubSaSl9Po62e3YwqJWyf3SA4feoOtU9ZM65y0QYv9qeGHLRDcSxqmmJYsyCuXUDOA6r2KrU6XFpV7T6cPg0f9LQHxddpgtSR6VTLlGBcJ6Qe7oLIlezZ+2DhlSsqImb8mIYrLg8107koOP1VqXTu3UcovrvM0eBL9fJrTHN/P9OMjc6Zmr1YyQBg+cCHxdmib39V49Nyl2JnjyEZfhYldeqXLlPCFCxEenZ47A4rIMaW6O8GkzEyRYLxgVsRI1pltdxPpfdkm+Zaxv2zwBkRw8Z2p1QjeTVzOTnYpUtE+9lqN9LwfOC9YxJ4ZfLM20UUW2vaZ6mBOGNMjO7mSNT6182HqtQLloWVbaThwKas2Q1kfFWXH1VaxkW7HHJ3ajSMhLJD+K+dPk/pZjobp8ul+QSiZWYasal5Yr8yMFDYOCcZI28Jbo=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(52116014)(10070799003)(23010399003)(10067099003)(18002099003)(22082099003)(261009223027099003)(261026121527099003)(261021123027099003)(261021121427099003)(5023799004)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 QW/X9JFULsGeQuBH3SpNzdh4IVdc7JGE7yD7akbwUGRM5Hen+zLU+yUzrbwnp5zLv9AVUjF0hYQZqdFl0cv3OzMhkbqpuQztmoOfiVojXzk0q2r/Nbr71KoJELs+kHSsyOxSehOIpC51DDsT+l6WArBMUjZAKEapupwNMe0B8qXY9Cc2pI/fsZ53z+qpEqLtZzVk+a3Sgax8HKVoR+SGa4fgNi3fbKeqYMpEZhm4P61SKAzy+GyHAYMq0L5taWsviFKA+yzjU0UaD4ym4hfb7BGi6nSH7MpkrO+ODjsw4cdsr5ijnzmmVvywwU5zxjqBrmCIcxvqroMPM3EQE420/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6770
X-CLOUD-SEC-AV-UUID: dc8445b695f74b5fb1ad8034f6b260df:solidrun,office365_emails,sent,inline:59c1a250efdf79ad31da26debe23b10e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jb7TUiNvn6C6e8PjaX4XDkCc4Lsv9WHqiYbxmVwquHrztKsanyoT7VEEjgdG9phvvgXOd6kRYAT5vIpN4vRYiq8sdDwwVTXj63dsMBbXUNQeXkTvfCLnS7jBGwRP3q2uPuezfc5HbnzI7M1ZZbTotML4uA/ZjrjRR4e135D/0+lpXAyDZ6fQKEi5mswp3iEbo6M7LNcOZzsjqrltTjki9bfnpPaEGXfr51b8yIRHlMHOFgwRnWVckZGvNoez8jCiaufUPDnUV0wLDaxtFqTrC3uqYqF7loMlvsrFvLX3WVgAq3bZ5mJ+1S/sM8X9nberUJuX3mRY66cGNvbNqLeqbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a2pV95muUNpTG86xucZywDmvS9pDkOnLRfHg0+ybSJs=;
 b=TZwEaI1s/udA0itWskWrYjH4aZFRxAOSgupirCN3wGsSRrEDOYQR9usCezwlpoEjZn4DppVnDToE6RO01kUqJUUVD4JJVdnHh4UC+Mg9Moj1VzA/ao6xucfKe/tvZ5jY/BDfyzh7BrNjWsfFerW2U1KVbYwX8E5xbQ6xJUQDNOmbRvAFKBxV2hptKdR+gpCkTmUMX7Rg4f0/TpMT7aX79NBE0FiJFXtTrYkgHyydMd+TMcsVdQy2KcaJ10sKZJtfMe4ZIzDYigellHOPb//gnDEkg0qOsW6N5ZZ4Sdr2vWXHi3++npFdM0ntiXqfOkosGkP4QiDaMr4V6ZAYRfNCEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008AF.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	ad3226d7-5259-4055-9620-08df6113a338
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|35042699022|23010399003|14060799003|376014|7416014|36860700016|82310400026|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	kn1DwD4UYwJQT5E8W8dRecePVGihIJAUmYLxTLxBVvQ0XoEWtH8uTNhl03ZFmGzG3+1nRvbBRmvyKebvYQhHX9janfPsRVmN7s4RRqurDab1Ki23pTmQ/+mGeCXNedKwKASV+zgFGkO05+DbH8bZV7FxoE+wEGVsG2NLLjrpsbQCH15SeVd6mKwa0U554iJ0jBqa8jiqs4c5WvBGE5gPPB47YDUpgBPh23h2q1zxcAy93EvJMWCZMFgIudz1qytf1912AxAxhJmD5M7fnYJEzgoziYZoUKveWT9JQq8G06ACbczxlGvkQ8j4wbfqK3tB5M4o0ELReTmW3SfqGoDCwGM8UZLbGi5W0SWJVNUjIFUKfUp3lmYtOvEkpJZ6PH6eQmfRrgO+46MUUiNVhf8OeUYOVz3VD1I/OXJCIvK6sZq2DRietb1B4xEIi03F7o0l27IZYSNDefcQszQKmk/AXidA2XimaOq4CqjA2CEP2+8dI08lIVzoWAGgSQtgFNbSutYhD9kvSjhqGoQVx9xXKjmroAO7W4OK1H4Sxeu6ZW9NbHDBqnIAOzaEh/esee7OYEMB31MduLYUzY0oDrR6GmVOmJoc6//zoez3imz2OZKjQHYlK3ZujsfReJwnRt2y+Q6viMPQEjK7F5QkYliEl5N+45RFNZA8LS5W90TAsm4VJHIsl0txA4IerXXreGd5/SgRVlUBizGCcC9cDepwFA==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(1800799024)(35042699022)(23010399003)(14060799003)(376014)(7416014)(36860700016)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(5023799004)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HhFXk2h39uCD2tlb1zxEvSoij04pTgoyDlTev/VFzicnasvNCmm6lHpafSFCX+nqt4De2gl5pRUkUhqjbrIWbMRe8iUsgsC7sMzbUlPGnbLpfioJvamohJvSFlAGZ1QuopeR0CQBI+Q4sZdTFmkmpKEK4q8BH5i4qeMOnkyBOm0rMIL+nWtKkFlrMxMrzZ0dOVt7SdiJS1wrMxeGWB9GDx164G4Q3Nlx1qxGLdxkWGqCkT2uLjvMl0kq1OvAcIeQ6mwUUqk3lhP7Gvi4bK5Ap34YnAXoZvNStYt17jjrWMbI7uA+jBJQLe32ZZWj/iNHFRBNP160UNrZHtcTc/xzcLT+aAfOfnZH2Ztr79yc3RsHpPwaq3Of1iBf2J1irBgMu9YwdRH6OJOikfBf4KnWQOxAejzUZ3UW5uxPZNu0WipzrSo1p7gj2BEtIeHk2vNG
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:58.4520
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b19446e7-aba2-423b-8b28-08df6113a97f
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008AF.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB6917

The "endpoint changed" IRQ handler toggles between connecting and
disconnecting the MAC: with a MAC it disconnects, without one it
connects. This assumes that the handler runs once per change and sees
the endpoint as it was after that change.

When two changes follow each other closely, such as disconnecting a
DPNI peer and connecting a DPMAC, both can be done before the handler
runs for the first one. dpaa2_switch_port_connect_mac() then already
finds the DPMAC and connects to it. The handler for the second change
finds a MAC and disconnects it: the port is left without a MAC while
firmware has it connected to the DPMAC.

Disconnect the MAC if there is one, then connect to the current
endpoint. dpaa2_switch_port_connect_mac() does nothing when the endpoint
is not a DPMAC.

Fixes: 84cba72956fd ("dpaa2-switch: integrate the MAC endpoint support")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index d1ff9779c4e4c..a520e2ca00ce6 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -1743,7 +1743,6 @@ static irqreturn_t dpaa2_switch_irq0_handler_thread(int irq_num, void *arg)
 	struct ethsw_core *ethsw = dev_get_drvdata(dev);
 	struct ethsw_port_priv *port_priv;
 	int err, if_id;
-	bool had_mac;
 	u32 status;
 
 	err = dpsw_get_irq_status(ethsw->mc_io, 0, ethsw->dpsw_handle,
@@ -1768,14 +1767,14 @@ static irqreturn_t dpaa2_switch_irq0_handler_thread(int irq_num, void *arg)
 		/* We can avoid locking because the "endpoint changed" IRQ
 		 * handler is the only one who changes priv->mac at runtime,
 		 * so we are not racing with anyone.
+		 *
+		 * Disconnect the old MAC and connect to the current endpoint.
 		 */
-		had_mac = !!port_priv->mac;
-		if (had_mac) {
+		if (port_priv->mac) {
 			dpaa2_switch_port_disconnect_mac(port_priv);
 			dpaa2_switch_port_link_state_update(port_priv->netdev);
-		} else {
-			dpaa2_switch_port_connect_mac(port_priv);
 		}
+		dpaa2_switch_port_connect_mac(port_priv);
 	}
 
 out_clear:

-- 
2.53.1

