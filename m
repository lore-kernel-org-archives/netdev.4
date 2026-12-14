Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.90
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247268;
	b=IQdCv9SP3hk9efpVuDU6I1kJX8BxQsZ5zDnYk5X+zg3RPm4VHLkLjnUI/poxQzx0UFWK
	 /daeRmAXPl9Di0Qss3DcSci8/ntqWSH6o8Xg3eAteYVuIwronEeolEDlnLyd8vOTJ3hMg
	 jb3qUDz2EfHSO4fax2GTOQ9L7Crh0DGSNqiQHnBB/eb7gbXRrT6nCPGmWXaKKu2rVX//J
	 TmB9l8HyHFplz/SomQVRYTYnJ4BmeATn/5CQNc19cZGELuRdQ3m+tcG3f++TwRFmnlg+T
	 ZoiR9fPraDxEfRweMCgmN/um8JdPweG4RLlAsmJIaC8wrJjkMy/0ea/6sbL/TKhiVew==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247268;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:From:
	 Subject:Date:Message-Id:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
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
	bh=uHlhmA8udNrXr+t6YpzCRjp6zNrKSYw15s74vlhQouI=;
	b=j4u2aHrpNJKWkgbjmK9i0pJFHnrrtFjDBIaUY4vxWhv5bSE1ir6KWW971jhdVq5fLF9p
	 qkATF/GnO76sXRPqUyHTrJ8/AeFqR4YFwlmcy8YJ1uy2g4GPZ/8NIoE2utahl299ZN3uy
	 cgkjbOrElKDLDRuYNAufnVnbOubp2jzYm1h59z8Q6NwIwNR46XYmMld+2LxXkaLjqk2P+
	 NPEwMHX7PnrLSzof9X6HSU8LRXAFnq5ytLTW3omBASmpQK8YbU/0mNN9N05q7lso+EjAI
	 Zd1DkwJF4s/N2pSdSZUcFlMDi7rQVcOnyCAs+xwi6ois/eSSGMxse2QLRMWh+wiiX/Q==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=TWEKxPqX;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=TWEKxPqX;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.90
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020090.outbound.protection.outlook.com [52.101.84.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF91A606A338
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF91A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=TWEKxPqX;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=TWEKxPqX
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=XHPaW0+6cj6fJo9U0Dih3ykTUOQxogIyn4HDS8Iq0cOBRB9paBRVNU+frVBbXpCVyt8VQmvBFyw1prQYAdAgdJ5KY12k8i/Jii+mkHmpe5Z2ZLciUk1qHpBaNo9EjG9i3ltDgiRlRE/RuKbVZrmcQrnkrH6mKJFwV70N5wL8CjZxgR5mijlr9ODrFVRbiGdlTC3c6yTPt7IUHa8DvxrbBMKxV41Ir1kTJuUWkMGJOvDDZrcToVjy4p1T3efgtUAlyDI/dT5+S3vMoVCCdBirZBjCajakADYsdgFUAZRYix9lSIPngegBJJwQRAggW7EccsmpxzYBc+IzGz5Y5Y+voQ==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uHlhmA8udNrXr+t6YpzCRjp6zNrKSYw15s74vlhQouI=;
 b=t6O2e0ikhKo0YIW2vg5tIjJ1smLMqSWMHKCbqZ30s3qrG+O/J/IN+c77dbld/q2+BgpcJ0MEPqmbnUxpQKc4ZTOpZwnFaT432xZb6IeA1VaEO6uTnRQDqRM14WGHmDElNUkEMaCAu7lrXYpokpEx5AUuGfP5OF1CmeuINj0M24dLma5BbTTBqwH080FNDzmYdxTAyfYB5hjj8uU0iGxaMYWz4/YUtvlUgTiOdjtYbLmROdnD7lSr0UkiXqyWF/PTKObAQLa4cEvMnyfsnXGUnAz/jht5gqahj1xF8Lv0vUsoznYBEB8UY21GrShAwtDvBRWfgSnw1j0b1oMcVQRpWA==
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
 bh=uHlhmA8udNrXr+t6YpzCRjp6zNrKSYw15s74vlhQouI=;
 b=TWEKxPqX9yDduiVcqpQk7cdJGnL/BJj1PUFMod3W0siuX3oBRDLcBL0z6+qQn04nMZttoTe0fVO8/+xQjPYF/eu3/2jRO5YKeroxE1i5hIHCyG+UI+WXnN2yRYUg3BEJVIN4HFQ4FNRHq7JOdKu6sQJ/g3NCgfKbhoksU8WrbCZbAgOqMUnly9l+rY2lKgLBQyp4MppWELnDlhKzXWROhNdmtdYg+HqF8cGCFRZwo6u7regEcZAKnFWY2LsIPoEBGmXim/+YMlV0AwNRPnlbIL2CqaIrPDQOgNXzoRrQZ6xGKlgbPPHW6TrXB6r01bLI1iHgT+dPEDibHRdZ3joB4w==
Received: from PA7P264CA0338.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:39a::29)
 by AMBPR04MB12566.eurprd04.prod.outlook.com (2603:10a6:20b:77a::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 11:21:02 +0000
Received: from ZR1PEPF0000E6B2.eurprd05.prod.outlook.com
 (2603:10a6:102:39a:cafe::ac) by PA7P264CA0338.outlook.office365.com
 (2603:10a6:102:39a::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:21:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 ZR1PEPF0000E6B2.mail.protection.outlook.com (10.167.241.89) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:21:01 +0000
Received: from emails-2644160-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-5.eu-west-1.compute.internal [10.20.5.5])
	by mta-outgoing-dlp-795-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 70F957F410;
	Mon, 14 Dec 2026 11:21:01 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797247261;
 b=qIzv/q7lHEg9TEI2gvJufYjI7lAVHd+623Q9pctB46HJUavCp3aljJfv+VtWRUkHq8p5j
 Rkjn69w75c6k8ZyNwdYf1iKZM6SVGSuVSFZifkpSWSgx7xv/BA5H3riXUDfjrs/x9QjrXZF
 yJy5o8IF/vwAMR6Eh0QNIJOA/Jwv294=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797247261; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=uHlhmA8udNrXr+t6YpzCRjp6zNrKSYw15s74vlhQouI=;
 b=BzHEucWXlrHZLHL7ocXM2KHYwhFXWxbnUInkUoDrDg+FghKZij00U837s+FLLfphiCm8g
 iWcNbYeeWzMaS2ByNdQNZSyPzX6AB1rr6weECEfO2uYIkznNzKLHzKeuwfgzOfp4tLQEFFr
 t4hmbMHK5a6L95V6Ddham6eJRthooAk=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uHlhmA8udNrXr+t6YpzCRjp6zNrKSYw15s74vlhQouI=;
 b=TWEKxPqX9yDduiVcqpQk7cdJGnL/BJj1PUFMod3W0siuX3oBRDLcBL0z6+qQn04nMZttoTe0fVO8/+xQjPYF/eu3/2jRO5YKeroxE1i5hIHCyG+UI+WXnN2yRYUg3BEJVIN4HFQ4FNRHq7JOdKu6sQJ/g3NCgfKbhoksU8WrbCZbAgOqMUnly9l+rY2lKgLBQyp4MppWELnDlhKzXWROhNdmtdYg+HqF8cGCFRZwo6u7regEcZAKnFWY2LsIPoEBGmXim/+YMlV0AwNRPnlbIL2CqaIrPDQOgNXzoRrQZ6xGKlgbPPHW6TrXB6r01bLI1iHgT+dPEDibHRdZ3joB4w==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by DUZPR04MB9824.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 11:20:51 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:20:51 +0000
From: Josua Mayer <josua@solid-run.com>
Subject: [PATCH net 0/5] dpaa2: fix IRQ teardown and MAC handling on
 endpoint change
Date: Mon, 14 Dec 2026 12:20:44 +0100
Message-Id: <20261214-dpaa2-crashes-v1-0-6e48e8b23bb4@solid-run.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAzRH2sC/x3MQQqAIBBA0avIrBNyEKmuEi1Mx5qNhRMRhHdPW
 r7F/y8IFSaBSb1Q6GbhIzeYTkHYfd5Ic2wG7NEZNFbH03vUoXjZSbSJNkWH6xiGAVpzFkr8/L8
 ZMl2w1PoBInVg92QAAAA=
X-Change-ID: 20261214-dpaa2-crashes-1d4fd62b9c88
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
	MMZPR04MB400504:EE_|DUZPR04MB9824:EE_|ZR1PEPF0000E6B2:EE_|AMBPR04MB12566:EE_
client-request-id: 247fb6fa-da4e-4cfa-9287-c26e3284d7bc
request-id: 447128a9-32aa-4737-7f1c-08df59d44fc5
X-MS-Office365-Filtering-Correlation-Id: c7b1e925-d075-400b-941e-08df59d455e5
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|52116014|366016|7416014|376014|1800799024|10070799003|56012099006|261009223027099003|18002099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 7jCQa/Myo1Z30HY8MKEQTeb6QyGyQd9h8CNsonXkPmEuKfvyglhwTvTAyWTOLzlSV6sdwTj/LUTs0GBDCteFjFJrRoEe5LwSX/uAqC3rI58HNW8WSFwXjGjEIvTicK/CwkcD8UlEIqRTZNvyuOz2DIwMTzWz/+ukz3tUWpWx893SlGKdvIsHdur+lHux8ENEjRY9nPAmE6DR20NVC9t9zzg2jsNJMydjXVf2ziQ+OX+vhMTQ4qlo34uksWiaF5+kLr58FiyACF8pnLho8JV7lkf+EQCFVLowkle6L3TaA2qRU6Xuk4djObEE0R5/RoBDwhuSPO5mRfztHu5i1y7pQUKrIL46sxZgMHgEC/rTM8DNwx/QNr6/smXRqVdb4SqduQ0t8ozMI6UUgXziGm1ncVHoyW9HR/7KUsayD6vCHyN/lRHMIcXkh1jTduRC8g100JY2Bk0OzEFo0H2v5VbeRRAgiMmpaw+8uDErIr2IKzlF4RaI9qKL3zP6z2mNmG11WFuW3uptp9P1McK/rXij9+DCrJf/cTa/3vaOXiCo4j042RsPM0UUi8vCHl7f459a1T/0hHLXNkUwFhXUlS9FRi5ZjhSdGt219+VkV7a/8d1lv4R1OtgPLqF6crsPyN6F0RQRQOlv2hWUA6AyYStCTQdafMsrjpAnB+FgU5J+7uw=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(52116014)(366016)(7416014)(376014)(1800799024)(10070799003)(56012099006)(261009223027099003)(18002099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 nyuKcSvV4tSsTiyxb5AnbY0lB5TvJirAdPTibI91MRlNNiSn4KmDS6zVooC4rUTZr2Mq0zeGZ8ngRTmtbsmumQp1yZTYpiWSsk52Zh8oRHErD9kcB3OFejYrNpIMR1fSKWLnnJv2xM3abGyu1ONH8UrqiRqL1fKlESC/v93b+8z2MPPIclfBF1fjINlL+EotEUpLk95BEf5gRDPJRa3nq97SF9ZhEnzz89qPTgevG9I7mPsNEgu2r6f4xGOPizRhQo6jtwiFcwqZMXEKivMANhG1DSOhzg+EpAs+fFWR6nlt0k5CjOIB01QiJFYwqfZf60603BuchqmHLqFo02c7sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9824
X-CLOUD-SEC-AV-UUID: 5640d87aa9c446f68e59271f6afe18e4:solidrun,office365_emails,sent,inline:3d4066483fac8d74367a95fc04c40b3b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qlRTKpzEVzyh+Eu0YeK0BZm37vteSfylBti58iNwfsOOLjUJKijHl9TaPr3JGukbJLvRK30OLq4llHoIwv9yhm3QivEZmsbr/W5gQiHDhyB/ujSKs8bPptbY3sMZFzxzOMs8rowDxqSM/Zt7nIvU/A8IN3XqgREc3OezLRhWy4xYz8D6CNU5J4nrro8+1ngiPCDVql8oMOhEbI4kNZqq9W4lP2mNN1k0dkyZ80lA0e3FW8+azT959XNL4Q3LMmVvNq3L2242JeUdMZ/AiDUR57ViNf0v4qL72KFNEd+QF6alk60XoeZk1EdOrkGAQDnK1KyIBIdI/5I14Ha8sCsxQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uHlhmA8udNrXr+t6YpzCRjp6zNrKSYw15s74vlhQouI=;
 b=Q7byvwX05d/93g58D2Jbe6ufiNab01pW+WZSFypIwuDXq3FutLQhzLRCnB2wuFTw+rZPzLtOSJmAmGVhnUtTsL+Fb5Oflw+UWDGJ4Ho5mp8UfrQ5SB3d1j9IqwPeN/36pmUMDAw0RcLFUtbfvfQ9LOSaX9fEDaEYvjY0dTcwocXRZbiTpjyxxnRLw8/IlQUqvEg+0AihYz7kuXCMpy3K17Vvmg/wQR0Hmt6HGlc6Gf6jSS0EpLHMoU7hdB7AYZRz8W0M6aubqBdW5dzV2uHlL/z5SxqSw9WB8bi5NKxVwkW7C133bYii1UeUvcQaOmgUWEMY93zUCBEQvxxhcIgWsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E6B2.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	447128a9-32aa-4737-7f1c-08df59d44fc5
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|35042699022|7416014|376014|82310400026|36860700016|1800799024|14060799003|23010399003|56012099006|261009223027099003|18002099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GY+oiF1hUc/j7DmYK6/EuJBij2WOHjjLd1UnXOKzZnm4maZ5gCOdwF2aJiT1UXGmZBvbnbMRZSOP9YePhKInnzVYb1N0Q/PqHFkeAItPmwSp6BkTUq3n0P/wkEwolhUr2X4WlvmJ/QLn0NXFNd4wVC4oD0iV9JANIweRSn7Gyn2AdeW6NRTQNHI/bTK+RR6ePG23rmS0WSxSC0AtLRwcyc6nJHlRGRpFgaFtQdLe5yLeFSNksbZ/hMtEaLnq13HtBBzQ7+GH45CIOnoHzuxZA7hetmlYLcryn3vPkR6hyclofDJDt0803aSNTtDLYacQupdFRZgQrvpY0cZhEijHwnoxCzkxH2fKcA6xSKd8tcX0iHFpdJY0IVHu3dXZmG5NerIRQtLIBKjJJkGtccYmBYEmVaGsO0AktsuiNtjuQlWF88hOh+JzDCQnlGNNvPfzyaUVdUkZfSfxcGMP4AjKb0azQeDGygHiHoyh46b74t3egd+uJWKI+l3z++IdKvknWcunUb0f+OEvQM0Hkuw5TxL6Ud29O2ovTGWwDAjtn/CEPgK2UGmhOJjRjdwQvijFtNSmLmdY4KdhRXjsV7vrx1LXXm187AHf1J27ti6LJf9rI1k2i1itIqLHIYYO6bIJq3em3RnvALW5IXsq256W3kdhqT335kVCsua1VDky7arOr4ivf4YRL8DdiMSgllAZxog9su7Hovodx/Rv/uIixA==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(35042699022)(7416014)(376014)(82310400026)(36860700016)(1800799024)(14060799003)(23010399003)(56012099006)(261009223027099003)(18002099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5QySHNQ7oSg3kcZHN8lVlBQgvY6nSBezqw8IA225wNb4BMZRvJBCRcl02LcAbNZ4nwTbTzHuLgsBRyPy3FkZIw0snPScJJzMtmVOUTq1jDyb/waIlI2mymJ9JaCOpj1RLUI/xdzEcFjgpCAsDSSa0/HKIEHj98/iJNkQ0ae++6tNG/4p0kT7Iv0aWD7JRBd2oEuuRuszgOF4U8Z7NriALHraF2Jg2jaLEmlL8HrFz9+zbUxjjzEr2TDAsJk3QqbOV8PQoEONVEzcvwAIFiHcIZ8j7AdXUlmwzk7pbCIm8KphCoFn88gUC70CdQjpuRgZASGmnlf7zlSwhfdsLslxf8hbCCRORVmWOrfdCkxzBmEVuNR/TNTjBnXWmIsHDKZIHIppQCmfL7tNynXIJLlIuzGaANjmeK2+E+aEXVPZKMW5xfQ5faIZsDhhCRNOxTo3
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:21:01.7724
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c7b1e925-d075-400b-941e-08df59d455e5
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B2.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12566

This series fixes use-after-free and resource leak issues in dpaa2-eth,
dpaa2-switch and dpaa2-mac. They were found on LX2160A while repeatedly
connecting and disconnecting DPNI and DPSW objects to and from DPMACs
with restool, and while unbinding the drivers, with the netdevs up.

Patch 1 releases the SerDes phy when dpaa2_mac_connect() fails, and
calls the missing phy_exit() on disconnect.

Patches 2 and 3 free the devm-managed IRQ before its resources are
returned to the MC resource pool. The handler could otherwise still run
on remove and on probe failure, after the netdev was freed.

Patches 4 and 5 stop the MAC before it is disconnected by an "endpoint
changed" event while the netdev is up, and start a MAC connected in
that state. Previously a phylink instance was destroyed without being
stopped, and a newly connected MAC was never started.

The patches were tested on LX2160A on top of v7.1-rc1, and were
compile-tested after rebase on net.

Signed-off-by: Josua Mayer <josua@solid-run.com>
---
Josua Mayer (5):
      net: dpaa2-mac: fix serdes phy leak on connect failure and disconnect
      dpaa2-eth: Free the IRQ before releasing the MC IRQ resources
      dpaa2-switch: Free the IRQ before releasing the MC IRQ resources
      dpaa2-eth: Stop the MAC before disconnecting it at runtime
      dpaa2-switch: Stop the MAC before disconnecting it at runtime

 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c   | 24 ++++++++++++++++++----
 drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c   | 18 ++++++++++++----
 .../net/ethernet/freescale/dpaa2/dpaa2-switch.c    | 12 +++++++++++
 3 files changed, 46 insertions(+), 8 deletions(-)
---
base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
change-id: 20261214-dpaa2-crashes-1d4fd62b9c88

Best regards,
-- 
Josua Mayer <josua@solid-run.com>

