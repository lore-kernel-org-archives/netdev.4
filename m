Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.123
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248280;
	b=5dk6uLybTrhpqr5ClXRHcXtzn0N5RtSOSrNuUDxz6qXmWCOCdDnWSMupTynXi5Mgbhqk
	 I51qesidBPwtFsPsIJN808r9l1CFROwHaHhNPENCilgfgp+z+lujX2l9VKPfh/l6U0cbb
	 J+XYE2/jYRG0dM2oYuK2BOTT+dz4zTWMX67827joNlPv/2pZOfY517Uv2ueLgff6yBO23
	 1CPjrmN1B00HzDfy1bqWgcefnknfOHPVgL/vECx0Xq+AQNPejJMFI69/aLHBdx2LnKXTA
	 eGfhCuw2q4jzzMm3V7sI5ck15h4mFNSNZo/zdCWZdgRII2VoHJT30k+4tSqCaTYWM6Q==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248280;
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
	bh=xh3y+h6taXa7UxKwj6yGHatQSG1kB2cnHdZ4JfKvC7w=;
	b=ZuDEDScuXkq/tAj0lqseMldLz2T9zmyO+91z8LfmG2mAPCHC5K53eJbjmdZb5iBCCGSU
	 QK4g4UuKjuuZDceqEzOCIPcUttydlqYSYBP8UwuwqYa3CIHFiTQRve66NWYqwnEm4lLYc
	 NIkCAQjjm1a7saHOdQvQPoK79n4wkIhG0qr3fSf8ZWOyVLjDnS2H3jGqZBKmKjnLikFDE
	 gw66JFv43ieF4BSXuzFC3FQLo1GS24k1xhLR/yN/j673SvhyUDOFJWKAh7nkqufMwBKKc
	 Uzspg+WZDEA9UPUqC/+6+Ih3nItPORwGHAhJtU9E09ABwe8ZqD/ajDbedR9YnZpq4ow==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b="MkrdnLV/";
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b="MkrdnLV/";
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.123
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021123.outbound.protection.outlook.com [40.107.130.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECBD606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=MkrdnLV/;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=MkrdnLV/
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=kdBwBYgMyy2eSTObBFntsD6mZJ4W8+ai9G9A6CciY47VAxqicTDKKzNWOLC4ub2IZV03O7uVcuybzWK383H4fPGZjDBnpNDzryh3rl7a1Gm5abAS8dY+63XOkn2FaHCTVheiEdcCMPEvpGyHTbLVwU7kOmQqc/5kQKD64IG5mTBGE3L8QbkNcJO7U/c2cUteFWFZSOXasvPjsau/tD8ccNTF+0CLmiti/c5bAKGSYiVUYt8uZ/xfYsTgqFzPPXTE/FuRq8H9j82KhyFQqgauEUv2YYvoTH+ExeDa68jwTLSsB/4qzjeBvAQXJgsF5aX5YvWqpmZhA4pzGwLIFpTygA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xh3y+h6taXa7UxKwj6yGHatQSG1kB2cnHdZ4JfKvC7w=;
 b=GBt0BiTuZcWJTJduseNcalBCHI59Fw6Yu5gjNxsP6eMxA+Wp3+otyNRu2qxZrIQEJAMiDw9Hmv553PZmHu+/V41UGn//7URKn9KPzrFUWjpgJBIeb0ejC+pu4PCuKSt2TtsQGydHnlVFmn4vDXE9GJfTku59lL9oLeN2Jh0WkuEGhnC/kcRCLkPRZguyguHFi4hzcv5is6J20EVDMHz8MHzCrVatknvhAWz/d+g+pB3b3V3JNYukE7yJlHz9RPqaKwrbZrm3x3yH6lAR3xa7cMOvM9OELvlsUKGwzIskeMdQaJ4A5Q33/BgUK+X9kfQ5fRNUIe6JR5vzULVV80kB4w==
ARC-Authentication-Results: i=3; mx.microsoft.com 1; spf=fail (sender ip is
 52.17.62.50) smtp.rcpttodomain=armlinux.org.uk smtp.mailfrom=solid-run.com;
 dmarc=bestguesspass action=none header.from=solid-run.com; dkim=pass
 (signature was verified) header.d=solid-run.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=solid-run.com] dkim=[1,1,header.d=solid-run.com]
 dmarc=[1,1,header.from=solid-run.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xh3y+h6taXa7UxKwj6yGHatQSG1kB2cnHdZ4JfKvC7w=;
 b=MkrdnLV/XqGlF1LhdMAcJqyS32HJs8l1Dumsv0b+uBKgWM+gIxyQNiIhWkz9AECKZ2L5ClDM7eLDTWBAaYsTa5+4QVNSlF75u6sENTzhmNvTD8qe3IM2CFq6GYB9T4pIrvwrs+P2NoNnLzhhGoOQjegSxZ97WPWmIxoe1fpPSodm9D5XBKFU6tW9IsuiUv+HA1CJdt1qGJgWaCNtxDovi1tK3lXowG+bq03+iugjBWq9gllvOZuRxEqyaG80jdxL6Y8gx15kMJaJxCsfdyHXPI8D/+SzFC1d8SS6FNK5hh+sd4lUYe7n8OvOQ5p71kcx7+17eeQmjm7Il7bvgEm24Q==
Received: from AM6PR10CA0095.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:89::44)
 by VI2PR04MB10978.eurprd04.prod.outlook.com (2603:10a6:800:27e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 11:37:45 +0000
Received: from AM2PEPF00070CF8.eurprd02.prod.outlook.com
 (2603:10a6:209:89:cafe::36) by AM6PR10CA0095.outlook.office365.com
 (2603:10a6:209:89::44) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:37:43 +0000
X-MS-Exchange-Authentication-Results: spf=fail (sender IP is 52.17.62.50)
 smtp.mailfrom=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com;dmarc=bestguesspass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 AM2PEPF00070CF8.mail.protection.outlook.com (10.167.242.10) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:37:42 +0000
Received: from emails-8434527-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-148.eu-west-1.compute.internal [10.20.6.148])
	by mta-outgoing-dlp-596-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 44D527F428;
	Mon, 14 Dec 2026 11:37:42 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797248262;
 b=IJUxl1jQss1fvKLvakRxCsjzp4xArHG7MFbbyy4g/7a0V0aymdkFfTKUUCUvtj9wRU1/D
 v9WOFLA4ZZXtA5ESRdQkN2yf1viZiCC1Lxkk9bD0kkFqEVYidFkx7TpUuUHI5/1hGxPsQAT
 zuW0IVjzaU9DCugK/X5sGLT19qF2t8A=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797248262; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=xh3y+h6taXa7UxKwj6yGHatQSG1kB2cnHdZ4JfKvC7w=;
 b=iqvGoM6eCEAY5s/haj+FxI9cBPboRWtCSqEtsfq8tUOliBhNwqdqi8Cwvtrl43mGnctGz
 uzZpu4BmW2623ushSD61p6iJO+QaiWoGlDqdzAVs7/qxGaPlsXHAWdaQBHUVSbWbbpmVc9g
 2E1fHYS9s5YhHUfXjqX7s62JhsB0wQs=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xh3y+h6taXa7UxKwj6yGHatQSG1kB2cnHdZ4JfKvC7w=;
 b=MkrdnLV/XqGlF1LhdMAcJqyS32HJs8l1Dumsv0b+uBKgWM+gIxyQNiIhWkz9AECKZ2L5ClDM7eLDTWBAaYsTa5+4QVNSlF75u6sENTzhmNvTD8qe3IM2CFq6GYB9T4pIrvwrs+P2NoNnLzhhGoOQjegSxZ97WPWmIxoe1fpPSodm9D5XBKFU6tW9IsuiUv+HA1CJdt1qGJgWaCNtxDovi1tK3lXowG+bq03+iugjBWq9gllvOZuRxEqyaG80jdxL6Y8gx15kMJaJxCsfdyHXPI8D/+SzFC1d8SS6FNK5hh+sd4lUYe7n8OvOQ5p71kcx7+17eeQmjm7Il7bvgEm24Q==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by PA1PR04MB10723.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 11:36:14 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:36:14 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Mon, 14 Dec 2026 12:36:10 +0100
Subject: [PATCH net-next 2/2] net: phy: vitesse: don't disable polarity
 correction in forced mdi mode
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-phy-mscc-mdix-v1-2-244db579f20c@solid-run.com>
References: <20261214-phy-mscc-mdix-v1-0-244db579f20c@solid-run.com>
In-Reply-To: <20261214-phy-mscc-mdix-v1-0-244db579f20c@solid-run.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Pawel Dembicki <paweldembicki@gmail.com>, 
 Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR0P281CA0250.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:af::20) To MMZPR04MB400504.eurprd04.prod.outlook.com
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
	MMZPR04MB400504:EE_|PA1PR04MB10723:EE_|AM2PEPF00070CF8:EE_|VI2PR04MB10978:EE_
client-request-id: ef23adb6-3c4f-4b37-8878-1823e3354380
request-id: 83ac4824-0b74-4b80-40d0-08df59d674b9
X-MS-Office365-Filtering-Correlation-Id: f2fcfe11-c148-49d9-e4c7-08df59d6aa7c
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|10070799003|366016|23010399003|1800799024|52116014|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 dPFvZODtieYJSHiwrXjEUaJMWwd4GWK1yqZKGoACFC0i8kvoytOp/mQx6k6iaRSivJMRwDUGCSvP0NvjalIL5IxJMcRRibnnbXOJ30up5gp3x/1U3lVoOSNZMSa/d/L6eno4R61QhXpQPjn77A1IRLsnbR5KipjMb1ZCRfIxy+/eNQaGp+J1gMbBd5Tn98X1AfUC5H64d1TlvG1HsBwAbSRqlJBJWwQx4PMS5v0vCf01/CmnMRSAvnpXWJqZBNwPthk2x4d7+M6Q5uLptWbA8gD6UWTj5xvMeABv/g3Y+8dhT0xZjtaoLQ1N1Z5qiifADStRIHrk3wbe3ETYqJ525wBmDlhS8rv/30qZRNmQS0dhMBpnJjqw3J3EDgiPH81PhYQV9PqYFdIyupN7W/+ycZubnaXcJIvvgmS/uRGoh7cU5g7DWY2EekPnQgphFnSxxXjRcvurJsgfMNE9F3O7axWdZLENkCfKaAsjMXTTOIzF7A7skEF/GvCqmaFJi/kBWjPVk+TB+diSqidC04RdOTCb9YA64v5LE4opA4+INPg0a0Fb0rGAb8OR6K6y1USpvvcaDJJHQRnjPp6p60UjPz9cIiSM6qhK8rneaKu+lrsG9DApwrsYl7LNMdGIeFL+f0UNMGGqqH88AOCAkJqAYuIBcW6sQ6IF5Sa3yUnTVEY=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(366016)(23010399003)(1800799024)(52116014)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 A7SZlM2+m+bG+gv91NMEHNXsGt3KtDo8BQLvKzeiTIbAhYfT406jIH5R7tjlQ4fabOaIHHvXsXba/j3lUNv7UgzkkCC5xnQtd3w0tKja3mpygh4u9t+RlazupJIJGjf9G99nWaBaElelJZRyfmfuVploo7yshzZESVYcodWfJtsOSKhmXMlbnv33OtFpzF+/6NOuSNByBfT0C69HpO8uMN7isDM5Uz63JA1TpEkRRBvKrnN6cFL8fAuzb6UfmRe8l5+4Cr0J8kh+Aruf/EmCCXuOicyvkKnM88bJ7u41va1CbvLzWztVY4ckWZMcfJ3Ig+F3AGxYNMq65iZ4gDBFWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10723
X-CLOUD-SEC-AV-UUID: 3fc47c10d6a54f3898f7f6ba756a17c2:solidrun,office365_emails,sent,inline:680409223744845ca9b0fa46449a7305
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VlUUWSAxZ2acJmhMjFV3U9pR5McqaxPY+7wAIRF5JNZ7WdtSWSxbo/2N5XfeNVweV1KIj5XtIGKg+YT/lUOwGRuLmtDIhl1A4AELGKM75E5AHlpgVjVlxQk6uiryn17BXJ2q/SP+7hWBNmkJBnEU5ktVHIFTf7qZqHoj9lA3rp5k8o316nXUeedo7UXzBNkxmuHtqMym/monb5XJLm2KFNboACvOnO8c7iLbAdyaVdRUeiHQKCnW97vGnfmaCcfDUbK99N6wz+HkukCaeOnh42HN+GpLBBq25iylZGGnDKQmGfXVG+h7TYh+5+aNAqHI69we/XexyZkdZ9HQbl8IQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xh3y+h6taXa7UxKwj6yGHatQSG1kB2cnHdZ4JfKvC7w=;
 b=XPbQLIw2gzTAF9FutkMYt3xreM3zhtuGwhZYxno8UsVPfD0RuW7WgBqd9PLr9v+sBpeBIQGdpBG12GLqX4+SwBgXQynAHjbfp6Qo+Okh4jVYYLXPpvv2ugJnR7Flal8u+GLkx4cayEA7u4DC0QtJ/cZl/sheHKpPrSNxUxAyEhNiAiWdmKcBC9Y1q6TwMhnyBs/S5CF8GoR8iGcQqJqZWtRwr/f8x7Y1bCEcaBtQLxwx9GvqMXwy3JvQW3hBh2difxUs+7h0eUYaerwrjPa7lHjSBLD+bpSuJbI6YloXt6VJjKl4jma0URHvMt863Mf3n8LkaezpUnfFtVhAQ2+xgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM2PEPF00070CF8.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	83ac4824-0b74-4b80-40d0-08df59d674b9
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|35042699022|376014|1800799024|36860700016|14060799003|56012099006|261009223027099003|6133799003|18002099003|22082099003|261022105027099003|261028144727099003|261102123227099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UZd40XIVnn5yvEMXye5dGapcFXLX4CWeLc59VdspiQXky3hy2bCmW72BDf0nDfpOSffkQXhXHOpV6YZYNbgsG0f+bzdUMFSwKQ7B1OFjIAlaEV9owJaxZ30ZnlsXYngu+aHvzR7l45JP5ACppRV2gN1xKXys7psFjgDdu8J7+HojDpnyhNNWyxdCrXcznTJ6XOdEX/cRimY8GDwS5XP+f69lnRiETgHTt2EcvHX4uqgaMBqrCxaZ4i829rbETSplvXzbcjZAI0fVESinignw1MdcNTevGiPd1KLbhziDWbulRA1U4T8YWf59/7kh5KGNJsS97wwwbxedMmbJ9THNhe/5MxXDsdyaEJc3QheoIqJ+afvx+I5bvQPm7MZyl4tuF6HZw40CIgOb+5Q95g7RdOjgAtS6wBnejIbxo5dz93x1Z2vUA3tEQC1q21hgzpgP7zTUnyo946QZ5jiXPlv0GYpQz+vlC1cbneP25KgEVVUazWL2I5Jnm7QqzeipHsRvl82SX+Xg4CsaL5vFik5veQStLsqg5mrMlc7zhehuDxrnHboJgk4SB/k98w+81Ql1jSB6eVDJEYluJJDYqPAfK3vxeO5fsbTUE9OcbNk8nojx+Zo/4Yn9HoyYUOkdAIOnWVZeX1nuPR16ds4Ksclx3cU68xDdSpfm9tJToSphVl/buhrlHdX18UrbD828VIZSYTbDuYe4poJn6B5xA5pcDA==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(35042699022)(376014)(1800799024)(36860700016)(14060799003)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	f1OZXRZgVk/PYPNwq3Lc5D8B0HuPEXaN9wTWMYgpS2RiCRBJq824vt/qZgT0UZlL3IcMDjsd9XWTBBXm4NpG++BU9Ajzksa7wMkltJ5CQbjnK6RFRTj/2/gsnhpQnY93lbsARfgJX0o4jXU6gaC9xe56TsC/B8ADTqpPz+Ys1OLJHK5IHPYp87kgiV3JzbVrOZifxwGS40LGOhKYe3JrXj1EGPHUxq/B47Ryyciq9be9rkGRtOEU0SjrSShCh4px5XhUGbz2P4NIkhDcG6CYJLg1WXWaQOQzLb+GAsg2i+pyDPWASKfSv48ohYBREH9yDp2U/3tXXGwUr6kr+FTuwQe1s4xBdW2wkE0kNKkqX4L0n00Wbgf6GZGTjwScscbL7CBjYVaguioqfaCsCl6IX/ArncCCEIwJ/ql2b238Z1AOMN6YOwsVfWTDNxo0UDWA
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:37:42.7161
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2fcfe11-c148-49d9-e4c7-08df59d6aa7c
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10978

Polarity correction and MDI-X are distinct features. MDI-X swaps pairs
to correct for straight or crossover ethernet cables. Polarity
correction swaps the polarity within a pair, which is permitted for
1000BASE-T.

Drop the polarity correction bit from vsc73xx_mdix_set so that it is
unaffected by the MDI-X setting.

This change was only compile-tested.

Assisted-by: LLM
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/phy/vitesse.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/vitesse.c b/drivers/net/phy/vitesse.c
index 1a430e832f66e..5b6d08b704dd7 100644
--- a/drivers/net/phy/vitesse.c
+++ b/drivers/net/phy/vitesse.c
@@ -384,8 +384,7 @@ static int vsc73xx_mdix_set(struct phy_device *phydev, u8 mdix)
 	switch (mdix) {
 	case ETH_TP_MDI:
 		val |= MII_VSC73XX_PBC_FOR_SPD_AUTO_MDIX_DIS |
-		       MII_VSC73XX_PBC_PAIR_SWAP_DIS |
-		       MII_VSC73XX_PBC_POL_INV_DIS;
+		       MII_VSC73XX_PBC_PAIR_SWAP_DIS;
 		break;
 	case ETH_TP_MDI_X:
 		/* When MDI-X auto configuration is disabled, is possible
@@ -394,8 +393,7 @@ static int vsc73xx_mdix_set(struct phy_device *phydev, u8 mdix)
 		 */
 	case ETH_TP_MDI_AUTO:
 		val &= ~(MII_VSC73XX_PBC_FOR_SPD_AUTO_MDIX_DIS |
-			 MII_VSC73XX_PBC_PAIR_SWAP_DIS |
-			 MII_VSC73XX_PBC_POL_INV_DIS);
+			 MII_VSC73XX_PBC_PAIR_SWAP_DIS);
 		break;
 	default:
 		return -EINVAL;

-- 
2.53.1

