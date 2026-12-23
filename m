Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.69.101
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044126;
	b=tpf9f9vUYUUgmQQFFyu2QLBxxN7SAKcvR9WLqo+Np20lSFEa9EOU40WctFLPsJ8Cnniu
	 WhhCu4fQViWkXI7r07tEntNARiiabpQ5IfS16W2feyPC3foBT2/eFC1SSPShImzLYD9Nc
	 LB0YUrUByBdojRYqNDYGhL/sZNuD/F/dO/x3y+/TU14ULRTcY5V5fredjeXpuo2X7XQnW
	 f39arJyZSoC3vXZGAly32HUwaxn4WXP8enkiH/j/ApvIVOHVGapKQbE2+W0pmlvJk5ZeS
	 PPv5Bu4YRxaO9AxWUyOMa7XEQRL+MMn8ruHqrb3rIoAGrwLcRDfZrlc+hbvaBz/M9nA==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044126;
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
	bh=KnQ8qmn3U/kCgX3fQWr3fbb/pO5ZJbS6+AFnfWdYCHU=;
	b=0Grgg4GhIHgcBLXN1aAZYrerM6d442wfxU1ncjniYICgTx6RmEgeBOSCfJmXQU7boWCV
	 JswoRb4zjCVQnnqbmQbCQQgYvnWoGmsVyjf388RQa2mwCbUPi5AWLVwtNqX0gWtb7zQm2
	 KA8tYSri51n5oEY+ir9T0oTSQOArFkgn5STOYbhljnwkpobyJM27SnnPvuwXhHaoqoooe
	 LMR86PuZM92mKy7K4Yc21O8kFRINE8skW5f9TjfsJiyboXBfZwYU/HpFtPP8bWWC8WW7I
	 VzveF64hbkZbqwBPTgxyBPMzWi4iP6lPv+tq0rUheZdQs6qzJQc4GWx835PoqbMU9LA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=WVE4wMRu;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=WVE4wMRu;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.69.101
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020101.outbound.protection.outlook.com [52.101.69.101])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1B2606A6A3
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F1B2606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=WVE4wMRu;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=WVE4wMRu
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=xWrqXnmjuKyfs6C8mk8VlhQ50xz7As0QkoF0h0IyoHBYiZDk6vSRUotihVVAQj5zu2WBF23LlGzMjMlbokaKe0NAAzizAnXKQE9UemXRdoR1PtHVEcluMyVQt2xe0e3f74ORCdO2Bl2jzYDmgbeycpRbUqpHpUGl2iM/MPVXPx1UFViFEERggd4vq85iFLY8SwHcDM008/Axx/OilHScxRGPNV72yIn+qvAySAWci444/FCELXHG+WcYAbhh1q80Wx0ZWuR0SkyHqsof0hyc693MWv5144wopenfP4ETmB2iibKE/ofpMm/318rrC/noe3G86rhQZciUVUybdy6sDw==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KnQ8qmn3U/kCgX3fQWr3fbb/pO5ZJbS6+AFnfWdYCHU=;
 b=qHpOEWfYxz5iW/adq1EObjfTFUmzFbls5V2xNYiaiFzu1m/nfHGdzIIIfb7wydTftY1Rof07pqw9LdPXxEw2UsFzQ8eTvYfyVAd7CbBOngfcOy4RE5CFXeSMYx27Eh6O0WzlA7/ZP/APG7FuOOHOqMI3vf6ZJb1wXkxGq4nYE+jhyRsrlN4E++Xd3m2BBkltMrixx5NcFT0jQdBQjgU+5+DU8yNsRkCQ9DT1wgVT+4gUEy6lsqH4YhQohHAdxh9eSCq8cPx9tFaizqHFzLd4Wh42ZMgbha9co1KsCDoHlFKxf8e2thLppeFNN5ythQQ/M4zUoXiFcRv9S05TFaaT1A==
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
 bh=KnQ8qmn3U/kCgX3fQWr3fbb/pO5ZJbS6+AFnfWdYCHU=;
 b=WVE4wMRu1ZsDADyQbIG6QFkviEwr9IEzhExBBKBGGRQx8yMIqsAZzjFjDnZ2dxQMMpHGqY+9yU/A2Z+sc5J/LC/veMr1LKX/yW2k7ZpaCeAaiVm6jyjP+fVxWv4JvJWNM24/2/PxSfkBdAYuEr9qghqgKdk1cgXM1gEkeznLoMihbEuhc3Sl0rcTPAGNrNtdYLlIyMC/+4F5XQOVaZdZJNol0rhvv9R0uKiqLshmZiilh2eeGgTIwRArlGT4AeWKoqSmO1qtgxVocC/BRy0GJlWP4R/ScUbOfvO8wK/m8PzmbLbNHgbQ9UKwQQhdSHKl/ITRwA+XhNXjYzN5JrvjHQ==
Received: from DUZPR01CA0217.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::11) by DU2PR04MB8536.eurprd04.prod.outlook.com
 (2603:10a6:10:2d7::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 16:42:02 +0000
Received: from MAD0EPF000008B2.eurprd04.prod.outlook.com
 (2603:10a6:10:4b4:cafe::5b) by DUZPR01CA0217.outlook.office365.com
 (2603:10a6:10:4b4::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 16:42:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MAD0EPF000008B2.mail.protection.outlook.com (10.167.241.134) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:42:00 +0000
Received: from emails-5604203-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-596-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 064BB80650;
	Wed, 23 Dec 2026 16:42:00 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044120;
 b=PS0YrEF7MrA53fX6Ep5Y6/QmCAsbF2U1J8VjsSjjEGi2ZLhLiTEhGmqFjtTeaHE2q/VZ5
 9I5YdVW3Axx7p8HSG3AzpoElM+OaLHME82+mX7mwNcoCjFVbU573oti7j4njky7vmLw7J3t
 Z3NvaoOCpR9ThJuXmSEcmyu29F/gV8w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044120; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=KnQ8qmn3U/kCgX3fQWr3fbb/pO5ZJbS6+AFnfWdYCHU=;
 b=IOXffSHL5IFGTT2+grUnazl1aXOuTH01vT5NXVpymY6bHHj5O7SKYnGJzP16OKdLZcBP+
 TU6xrb5n/kgAIGimzihyX2oh4GuOWYbCvvZC/Y1ijn8jkptDhaOCJnIgbsA31l2f1Td4MXe
 S2zNgvEYwOAKgUlhcT85PXIs0d5s8pY=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KnQ8qmn3U/kCgX3fQWr3fbb/pO5ZJbS6+AFnfWdYCHU=;
 b=WVE4wMRu1ZsDADyQbIG6QFkviEwr9IEzhExBBKBGGRQx8yMIqsAZzjFjDnZ2dxQMMpHGqY+9yU/A2Z+sc5J/LC/veMr1LKX/yW2k7ZpaCeAaiVm6jyjP+fVxWv4JvJWNM24/2/PxSfkBdAYuEr9qghqgKdk1cgXM1gEkeznLoMihbEuhc3Sl0rcTPAGNrNtdYLlIyMC/+4F5XQOVaZdZJNol0rhvv9R0uKiqLshmZiilh2eeGgTIwRArlGT4AeWKoqSmO1qtgxVocC/BRy0GJlWP4R/ScUbOfvO8wK/m8PzmbLbNHgbQ9UKwQQhdSHKl/ITRwA+XhNXjYzN5JrvjHQ==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AMBPR04MB857968.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:49 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:49 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:52 +0100
Subject: [PATCH net v2 12/12] dpaa2-switch: Disconnect the MACs before
 unregistering the netdevs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-12-cd1db8dbac5e@solid-run.com>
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
	MMZPR04MB400504:EE_|AMBPR04MB857968:EE_|MAD0EPF000008B2:EE_|DU2PR04MB8536:EE_
client-request-id: 3f91c41e-572c-4699-9baa-22527be1b697
request-id: cf002e76-9dd6-4f65-2181-08df6113a418
X-MS-Office365-Filtering-Correlation-Id: 01dad08f-6a72-422f-60ed-08df6113aaa5
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|7416014|52116014|366016|23010399003|1800799024|10070799003|261028144727099003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261026121527099003|261022105027099003|261102123227099003|261021123027099003|261026140227099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info-Original:
 Af6/tSZpFmUZ1FYfc3hGcuLhjAufaIqtmTIrX4aSMvxmhvh2jhgCNv2/L9jQTwSgbQaZW/DRpNuNHnZgx6JNrw8rjDXMl0TBjkTplhdlw1wpam9qTc8KVD3cFdoEX4wm0bSB5FqrYVLVgY9pnIJLmxJsAqXu5X650z8FgZtoud1KfsKxzsa08ANP5IjWTJ9Nq2w2E2IU8gj2yQM5rDhpjCQri0J+avP+qJGOQaAp7Tz3AB+cxdyXdGbM9DVRbknByOD79PMwlTRnh7r8ch4ZXy9oI7x77cAT41HGEVuo4zBCm6uYmxtDrmeaA8Qk5AhSQ5ul6RzO35TWcB7Fakw+vd9LVF3sUVQBYDbhi3MUPi3y7TRPQGhnKEoK5Y11E8fsg7cFXslX5JWANhCmSRKjcQ3BLvsyK/sw70sel703nNiKTWbTpbG5Al0YH+8a7GF+CzFQtDm8Rczuf9U8MH4mnykOvVBj498UKwaVDr0L6J5lmSITA0jouafLLjDJwHwC9iqbQfmAgWxMt+5fLiXmOopC2M9AEu0uWhewgxhkyDvpVrUtd6nK9xwvNrMax3OTM2eUkFfqpUF4t8/MPO9nunGCpB18+1MHQ0bbrfV5KoiOpG+Ssq/v50BCx1A2wpgCHCo3y9dkes9vt8ks70hM5mY3C82H1aknphZgHYDXx9U=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(52116014)(366016)(23010399003)(1800799024)(10070799003)(261028144727099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021123027099003)(261026140227099003)(6133799003)(18002099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 afasg8HGBFx+3P7lEIN7hfsHmTaw89lTsYlhBLNm6lKHyhjiJ8YJdHfrwx3dNGIwa7/+zCQLjS45iPPYlIu3kmKCyhn8U6ecD5vRAnvGgf7VmZscnUge04Zzkprmpsr/k9FADJ+pNKSSO+1nkDLQTraiMevnsXNl6e72ujsejhgyzsqUOMfIt15AhopQTEsISGxdasAnRiSsmHXaQc/+Qhg3CZ4mUlUWatqyyp6SvWD3QmMce9/s/VdUgCwfPU3ef2Ytv3esmUqr5UcNpoYcBDOo9onB3VZ14Z3WJ5hDv0QV4s9VOUSMYxDczknOjkJ6n+4zMRG/s9dfHpjIdh2ZwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB857968
X-CLOUD-SEC-AV-UUID: 0f11211000bd4bbaa45c292551a154c2:solidrun,office365_emails,sent,inline:59c1a250efdf79ad31da26debe23b10e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CMezNJLru4I5ytA/FVlTN8aPH7fO9+GAkUzWtNJSFYPbgsTS8AbF8eG8a4fMtbknd3YvTAZlq5/bQkDcPixpQZIsSqhcza9pQVRU6WxwtczqfXtzbJP1qMfnYQ8kzqb1yGY3lBz2nKde3lP894/DRtxHIozSn4Bc4UcpG/Bvlyl5AUqHBMKEtG9BpwAnqT+MoXB6yM4t6Z/EqVDqFLmnPp9bx04UQlPR2RWfqe/s/n54Gp1GgduJQkhuGnb9e4sKYg6us1ar1d0azaG18IwTnh7SpCVyaz8tYFHHqTXOVvL5N81vZk9rBLZ1R0xmSqHROKiPvjhpShK6L/LfbVKrgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KnQ8qmn3U/kCgX3fQWr3fbb/pO5ZJbS6+AFnfWdYCHU=;
 b=xjo/FZ8psHWKAdP60qRNx+Z6yKkxAYQnBBcL13aPidIYEnB0Gmw1YAaGDtDXO3+nRdiKKv0EZj6b3iAUwsXbmq5ILjiEAGRU6O04Tlx71jmRtG84krJjqYNlzspdiURJE1d8m3OtM2ANhSVvxBBlMmvBeQBr3MgnFhyf/Rp+2LbpCQxqtqdPzbenPrsmaPvlUvV76bNTrnORkoI1lCsz/lUoWuQx/9JrRqgESXl+i4vjRBoUadvxYKyshNsaSaKpYRzrH2eJUI9bydEoFobNT2wkoL7IJEmQj8+ge/WRO3aVARpB87ZZKxnp1bZUzRZ71SHHyZgv1MSK0UDXP2itzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008B2.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	cf002e76-9dd6-4f65-2181-08df6113a418
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|35042699022|7416014|1800799024|23010399003|36860700016|14060799003|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261026121527099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	mKIIqGTGNnrHU+JO+EacQEBcuoMD0RTyIzOfAkQ6JqCN8WziATzhO3yQQ13T0ZhFhVeO9qImgaNDHR/wRa2tb/6Zt7lVNtT4QLGxvfnKcNbrkKzq0VddXKgUrFSevr6bljcSTs+qCelAjPFHUKBkCsv3uGVu9oR9MLb2gpEQGAdSRpzLZhKl+aqTrIFI1SB9J36RFTUjF3l0/ZHByTOrQ8jlVYiCbnRbN3yGdwdWsu2sidLE8MSPlU3Jb9YXFLmPClp5f/ugTcYDID+jn2r/b2/MecBQXPyM2/7kgsTKw4gTxUQTj4z4IShV/6EXDJ1p0TGkIILcnFSAZNGDdpV5Ghtiv5z58NBJLg/355VuFGKg4fgvVHZO2DCUQSW5B+rLIB9YWHu7sT6EwDVzqg7qKd1qgEXvEVgVqqbVLIbsnQpdL5+I81gPyaZFrWXyks4oT2gdbMtuW0QSAePqn0suM+U+3uuP1fvRF3CoapDfvkQXVpemjZas2zfhNvCygfHZd1kbw7v/9eLKtLvunjIeKrYP1wECNa96Kle6wQ3n8mkzi0yXQi3RuCDbxZOIO8MQPnQm+E7rHCo5PSWsFGBCLZtgESrLqTk/8DbIAwquZFd0KdWiZ7jiP5LfXlxtb4SzvHYYIMxCi16oCTGVyLzmaL8M0l3A5CWzCMzN9ZzW5F6m0qCqOIlayawbJQWZsFuDt44CTJhsvGBQa+KV4A9Iqw==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(35042699022)(7416014)(1800799024)(23010399003)(36860700016)(14060799003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QmVop88sSOAljsDOaPr0a1poZRhxWzg2kU1KIs9UbqyBLD2d3N7qbAQWG1jXtwx/UfrF7TxunLHfBDRRp/ughG4/xy90nrvFKFyZdGFq/MXvuEQooPk18gxCZOEviVm2tuFDut/G0RxNnQsAH8Zt+fJVyOvXCOBLrfSj277x3TtQXGADrVG1A5nZoIYButrrSilq6344K5ujg/9ayNsGoNgfPJCGasqDsQFpUBoWCoDZc2tbFK0zGhl7KG8Vh8/KX0ZR53P2qDBmkV2BoiSkVqAdlrKZT5Bx7/evl7Pt6kDjR8v/v5Q177sV0+RZLDiKwtgjWBdqn2Karw6oTfkplDdH9BLIJ7vx9fTIFL5cXI61vykZN0B39CBgOl8oyYvdP+oB0F4WsAUJKBOjCnUfrjoZ8Ghvraluz2pHKNa4ERz9/G0yUUhGNTg6Cofe2Zjt
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:42:00.3730
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 01dad08f-6a72-422f-60ed-08df6113aaa5
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B2.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8536

phylib creates the "phydev" and "attached_dev" sysfs links when a PHY is
attached to a registered netdev, and removes them on detach. A MAC
connected by the "endpoint changed" IRQ handler has these links.

On remove the port netdevs are unregistered first, which deletes their
sysfs directories. The later PHY detach then triggers a warning:

  kernfs: can not remove 'phydev', no directory

unregister_netdev() calls the stop callback, which stops a running MAC
before dpaa2_switch_remove_port() destroys it. This is no longer needed,
as dpaa2_switch_port_disconnect_mac() now stops a running MAC itself.

Disconnect the MACs of all ports before unregistering the netdevs.

The probe error path has the same problem when register_netdev()
fails, as the IRQ handler can connect a MAC to a port that is already
registered. Tear down the IRQs first, then disconnect the MAC of each
registered port before unregistering it, in the same order as remove.

Fixes: 84cba72956fd ("dpaa2-switch: integrate the MAC endpoint support")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index a520e2ca00ce6..e4f98194037e3 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -4001,6 +4001,9 @@ static void dpaa2_switch_remove(struct fsl_mc_device *sw_dev)
 
 	dpsw_disable(ethsw->mc_io, 0, ethsw->dpsw_handle);
 
+	for (i = 0; i < ethsw->sw_attr.num_ifs; i++)
+		dpaa2_switch_port_disconnect_mac(ethsw->ports[i]);
+
 	/* Unregister all the netdevs so that they are brought down and the
 	 * shared NAPI instances gets disabled.
 	 */
@@ -4206,9 +4209,11 @@ static int dpaa2_switch_probe(struct fsl_mc_device *sw_dev)
 	return 0;
 
 err_unregister_ports:
-	for (i--; i >= 0; i--)
-		unregister_netdev(ethsw->ports[i]->netdev);
 	dpaa2_switch_teardown_irqs(sw_dev);
+	for (i--; i >= 0; i--) {
+		dpaa2_switch_port_disconnect_mac(ethsw->ports[i]);
+		unregister_netdev(ethsw->ports[i]->netdev);
+	}
 err_stop:
 	dpsw_disable(ethsw->mc_io, 0, ethsw->dpsw_handle);
 	i = ethsw->sw_attr.num_ifs;

-- 
2.53.1

