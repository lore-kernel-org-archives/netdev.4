Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.72
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044121;
	b=Y3y8bT+rT28UhCLNKiMUPhT7SATtnUESupxjAPrY8NRCVcIeo8LxNv6Frx/SffU8TbQH
	 c+UH3Ld2QJASaxjuJMHuE1Mc43j2IXlxw4iNIFw3KvE9mq4EQqQoXguquZkByW80Z4zGx
	 BSPBuapl3ciuhZ8UB7GGebR2bb93jNDOaYl8qAH1T5rn3+VYwIXutdUzTMDBChw+mF9ek
	 QzOOp/TUBU6QcLOT4WCVA5R1Al14vEY/84SOIVI96801pRlWog7JYDiMeUBptaN6OxGtS
	 UXnKRgKYMnrD+PRIwC59+b+vQ1EiswgFhM4GNKNN4HgAWezRoJTag4Z61GCbcw0aVXA==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044121;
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
	bh=RgfDovczTIEiZY/sH+vwxD9rtl+yNn8Bqe5WFN9Q4iw=;
	b=ETqd/mipJj8tTv68BG+yXUM+UxtTQPfUbTc2aMl7x2SUIaTQ5nPDifSS/CU5XSzpsfWH
	 QEt4o2kq9+gFYvOtSsEZq7ItJXkxpkg8j64MNdk2w3JOs81bOZevw9UYgT2SbXoNSmr/F
	 jkTa3w7bTvQg12/zWsQbtzxjStcqgTMkORTqMcQOxF97bfykb84P0bsRkmEM4U1ZG37Fk
	 PPo2E8SQWHLN6VYtBcApQbKmY5YpJP46BiWMLKf0ANpXtQt9rlIGCfIrQSQ0Xav6/wz8d
	 icp+rhDwkcp70SZC/GqNX+T0KnLWLiJPh8+F6eCqJNM11r22eism7Pd3VXoyZCpzqDQ==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=XIDNTj2H;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=XIDNTj2H;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.72
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020072.outbound.protection.outlook.com [52.101.84.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9635606A683
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9635606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=XIDNTj2H;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=XIDNTj2H
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=sZNmz3pdB3LxUarzlhwwDge5q8oz7eKEoNf1dTzurf6uhyhIh6tdkP5nVDLYsMwILjAMxXQ34D0Ptf/lLVvUGUcrtKHsjIB7FCTsjL5WLZvp1t0Izu+g0L4ulg14ZcUJUcROj+zsKffFxYzOpweN0iQMZ2SSvzDKdYe46KcAPcyLXJNBo7IV9r7B9ybT84qOVQGXN7kr0abwSQcWVtmZ9Am/9FRWzhjpekx7xy71WJ6yMOgIvQUtqhWAVajF3poU7e97bkNB0AIBgue4pvylZwzDMe7yixwUz3QnQmiI+kCZaRABBXpmZOAu7/4SwwCKnDoOgFoBgN7prh+Qk9nrFw==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RgfDovczTIEiZY/sH+vwxD9rtl+yNn8Bqe5WFN9Q4iw=;
 b=TGYSlSKVLt6d3bUW1vPrs58E+UdL9nd+95BOnCPXLivFL+Dxi5b2xgayZEsX6fZ18wFFoAid4oBQxsFjkkLyYOt6WX/2RiTgNj9PkoFMTPVAbtXCUN51NxHPwD5KuiUXI6eNyfc7axMzCrHom5ja5Za/YNbkCK2eHMj295kjFenuXWNgS/FmVgVu6ZEogvtKl1BCfN3SPOZRN4dR69LAY1wCe+qCtzV9wtIj50k+t2LDojLZ7M3BBqLcHqmZk4m/dwpbi9lm76emu0GX5lYpJ4z0NJWvbnZ5dXvYI/ZBhoZUeVupiMakYkthuZWOU8xGyX/q4ni0FKzFWVKWn6h7WQ==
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
 bh=RgfDovczTIEiZY/sH+vwxD9rtl+yNn8Bqe5WFN9Q4iw=;
 b=XIDNTj2HUAwa0Su5BCXo3bimXzLUfcr4D1Anb93reeUdnSI8UJiD4MkWvzPyVtP2WDECo7q+sHxnKufReVUGQAui45BwXzz0zNN5nPQp0x+k59XVOyMQLJoeePN/IKVG1u7aUkrzyoI69fUOQTRKyuODIH2KFYRVrW9di9vCF6zzVGculO7rPttpHjupWRU0b4XSXTDqNG29B3x2oboufofZtJoIJay/XqYT4BQrqpIRV/wDrKi83Vv/ivsB/+W5ogU62iYdwAQLeWje1ULac5h72zaZyuwSOyaoP02sL0GLZOZvuTVLx0h8cEYCSqoXp61xkMUtyRk1wK45/Hnsyg==
Received: from VIVP296CA0006.AUTP296.PROD.OUTLOOK.COM (2603:10a6:800:357::8)
 by AMBPR04MB731851.eurprd04.prod.outlook.com (2603:10a6:20b:788::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 16:41:56 +0000
Received: from MI3PEPF00008488.eurprd02.prod.outlook.com
 (2603:10a6:800:357:cafe::2b) by VIVP296CA0006.outlook.office365.com
 (2603:10a6:800:357::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 16:41:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF00008488.mail.protection.outlook.com (10.167.240.135) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:41:55 +0000
Received: from emails-8967363-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-189.eu-west-1.compute.internal [10.20.5.189])
	by mta-outgoing-dlp-571-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 9AF8580679;
	Wed, 23 Dec 2026 16:41:55 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044115;
 b=IJSd9SgzHSc8JcdSVB/xEWBdZt0zYLTH0rwQhgqfl9H23DNfy8LJ8ELRdDnSg+rKeOehR
 oxugGDMAgFXxzHZngvqBWe08nw0XQTfAYU9Y3Vw3zUuQ3XwyE1rlxxyJNEr0/uYRTn1p+iX
 OfH1U1x4kdJCPYfZB84ykMNgdgnYRyU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044115; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=RgfDovczTIEiZY/sH+vwxD9rtl+yNn8Bqe5WFN9Q4iw=;
 b=PFmYJo63W9KIJ2lN5q+8Fm009Sj6uHnOsE0cSRokQlgN04PsS/0karzMgicsCmFxGkQdE
 eU+w4msU6JsQCYOZ39iszL80ZjDKjlqSlT6wvn8dRjftec5FjByHUs7/tvZJwFmLYTDq83O
 PeN3YqbiqwjwSZ0qpsy4IvWKcXljpL8=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RgfDovczTIEiZY/sH+vwxD9rtl+yNn8Bqe5WFN9Q4iw=;
 b=XIDNTj2HUAwa0Su5BCXo3bimXzLUfcr4D1Anb93reeUdnSI8UJiD4MkWvzPyVtP2WDECo7q+sHxnKufReVUGQAui45BwXzz0zNN5nPQp0x+k59XVOyMQLJoeePN/IKVG1u7aUkrzyoI69fUOQTRKyuODIH2KFYRVrW9di9vCF6zzVGculO7rPttpHjupWRU0b4XSXTDqNG29B3x2oboufofZtJoIJay/XqYT4BQrqpIRV/wDrKi83Vv/ivsB/+W5ogU62iYdwAQLeWje1ULac5h72zaZyuwSOyaoP02sL0GLZOZvuTVLx0h8cEYCSqoXp61xkMUtyRk1wK45/Hnsyg==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by DU4PR04MB10744.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:45 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:45 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:44 +0100
Subject: [PATCH net v2 04/12] dpaa2-eth: Stop the MAC before disconnecting
 it at runtime
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-4-cd1db8dbac5e@solid-run.com>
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
	MMZPR04MB400504:EE_|DU4PR04MB10744:EE_|MI3PEPF00008488:EE_|AMBPR04MB731851:EE_
client-request-id: d04514f0-328d-4397-af43-95579804f758
request-id: 8c19c8ea-fc01-4fcc-f565-08df6113a1c6
X-MS-Office365-Filtering-Correlation-Id: f426dfd6-7644-41b8-68a1-08df6113a801
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|7416014|10070799003|366016|52116014|18002099003|22082099003|261026121527099003|261009223027099003|10067099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 RQrhTryWUG3NiW7kMdwBHRxR5jufYrjhTckZMCpN/6ynDYgj4VAgs4k9VQ8jTVvQTBBbYACvYfo968zI0kF2j8cNQzwAeSFdfx9H9JQqZZrkxkXE4a191mHIN8gGtEDDkrQ3CRldTPmNSENI3nS1HwbflTXFqD5ATQq+tf4W3KKub9IAGnZ2WCPSag1co84lN4mv7gamAkk34jj+q1Y2rU8SqRs63X0jBl2lVYhZ5iQzL3okYmh3P19IDWS0CIssQuZ7envq0O4qMg5yeSH8n17UbOcZ9F+PE1IstoJ9uZ3BsGk7sHjcYDiS1NlEoAX18fMQWigasItUIxDPra5c0+e9I+QhiK4lKLmzeor41SPbeg6zXz2omgBqSe5wKF2GXEnPcsTJB/ikfBsmRv8kRh8G5Sax8YfFQnYH3JUyQvtTiitx76fZPMwEj9a00Liy3nO04Sn1bIrSh57dfT6NF7dXNNlXTNqkexRp5TX6KLqn5IvsANnn8eL9YnkmJJaLeD4tC2K/6kafLYIkVygbTQR7Pk1mCD+IE3X1e7kkrGq/NLGN5ICvoWueKXjkMmExhUJhbbzFI9/KiHHRuxmQL+xQdzfBFxnSV2uHc+NduMO0UoKNep++W77Nj6el+NwGBeqW51nThAiug2Wy49Trz1oIMNZq5RkVhqm4Dk6gH3w=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(7416014)(10070799003)(366016)(52116014)(18002099003)(22082099003)(261026121527099003)(261009223027099003)(10067099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 UO3yQCoFf/eYfk/GWm6BDbOYBCrd1kr4oFak3ZwAcP5YrCVQsmCY9FbTVR9xzLKxpIPPNAg7YpS+/CaCtxvWIl7grlvQLlTpRTmaHBkCZYs6p6YzODJ25xaE7H+WAST9+nq33JoX8RFXTCwpOLT0/eYQnUv28lc8tYqQTH+fl1d1XEmxx97QzNZKPmmShFVCsqvpB2dySHIkH56goydeGo7fYF1KW9kK6VN1Ez7Y8oeSk1kFiRSRXoCYABOo7YkrWWLpr/8fEdTSmJNjoSNgZjzsBNKjC8dHAvOZGvpgAGonmF6Q1vcxzilRLpoq5Ky9dAXNWEVbvcf9iA09OFKauw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10744
X-CLOUD-SEC-AV-UUID: 3ab1172a5101479299f95f1c54319de2:solidrun,office365_emails,sent,inline:59c1a250efdf79ad31da26debe23b10e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QY2KP3a+K6IC42XRiCnYTu5JT5a0GEMTrkUJ8p9K3YcKEoZs/rZrsMokb4sxVLIFkuA8TmpusLCBgLuwUJJRh6FMFgHOHmq1BvwaL502eDklAvg1nRXzxUo80tpEBjuA3QW7KH2cJWgfT0A+2wDCQAflMg0K0bWP4OPWjK0wkWNfLN9HV12c3vFvNI+ixDGIXu5/fVWqBhCsysFw0ong9ln2jzovxu9PUU4QWQHM19nrOn3HpRDV99grvoiYHLtihw3K0nhPKia8mR4LkwamJspoT8mtxdQq6WkfL1pHYNh6D2apqD6x1nlSBZy0JkbeiIpaUcsKFUjIEr6Zw4lSXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RgfDovczTIEiZY/sH+vwxD9rtl+yNn8Bqe5WFN9Q4iw=;
 b=kiU0+kgvSPV8ujnv1nFAB77PdjxMM4eHJZTxHVsUi97e6VoNjf64BPUuaE5bWmsoL8WBLpkR8KkWe1dwRWMjhYh5tQJWVUHqDf9FckGjUZI93T0yVs4jG61b9jYMmSFTd4a/g4X7Y6kdFViOb6Qf5fk4TzHckkEiEIp90foMo3ZUYOjM+VBam1boIV/YevjKR/HoupGhG7vyGzAN1CCF1LIPvqnKnoUaJ6F7yTFb/QxPaz2JUBZdzqO9DrYMnK45fzK8aCOo/300DGljJ50fyvgnSt+OAuLItbzmD+ORAlnqzaBVe7q66M5MgnDAEDRzZ3CmUM9yVwuI/lYL4roHBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	8c19c8ea-fc01-4fcc-f565-08df6113a1c6
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|35042699022|7416014|376014|1800799024|14060799003|36860700016|10067099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	qrRI1r+uYhdlugjOsRGKpkPY1+6xfmrKF0lXLOL2GDjdj4nvL3lgx0NMxU2ti4DY84vHgKg1DDh0hJIqT10p3kRINecNxXVSA9ypkIrOWsSq0k+i5Y8SSQ4XTL7XZG0xdWvv44tMMu2F1fzDMMrKql0+8ylCgrNmSUNQhKJzk65caR/IawWC2edmTq2yx1phhzsuUjGX8ZwVPHTBaPvoAbBwmKtikqDmyAmEeSW5bMsteCxWO8eZaRCc8pGSy2MN9od2Ou0BsGOVN4ODMdl381qrrx6duYkm869oahyjVhy7oWh4X9nRvfyQymwpCMWnwiLGwyPLvZyYQMYQ8WIsTLWwGZRwPKbsVQFVpr1Pps0t3dpWLxXeRGewfbwqvbpLJAgr+wQXDWpn1UV4YypYIdDIBw1SLQj75D5R8tjEYydl+hRmtIzYNBCAau3U/Do5YEo+hJtsx3CS2haKGRxzQ3KjO95NazEByVZR6MVmn19a6bc6hH9KxaoxxEBXAcBHeJCvibxVTYQiYHm76lwyZSHxzjb/T0yHb9PlSU4Kc4o4BRIzVljA+OMwBbE95rfoecJlziWjT55F/6I2T7yxXOGeS1zF4RiP+sbn/+eNeeNM4D8oFwIyp9mBVApFZ6pMqZnv3+0npVm6mRIvFuumlfpyahQnr9E3eWXEgCV45FRF3zy9Zt1relL1mmPDpKsrngHL07tORwWG5AcGOJBsdQ==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(35042699022)(7416014)(376014)(1800799024)(14060799003)(36860700016)(10067099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XgMmDd1YwfDyxH7taCQEPWxdkyvpGsAXuQNdmkmsLPJncZ7R/7Miwmkb47/VKkABxgEm2t6iUUb/L1VnJld7HDyZOswnsTSR2RznnAoad9SAfvv36sDT6KdXHVfXPttMJlMeXUg6m/yFcD/VwSk9+KH41gCbODvug6Svcm/uccjpTDKM4ocw4skzA5XaP1JjK18oPJKUpDnPjMmJBij0jPqmOE7iUyu1LQVk2ySuCrpclD7S2iBKepfhXBwM6Zwl/4gW4At/7PhtxuFTPtVKmVL3cKzPVAU5hImmbrd86XX7mfF0srNypbYht4zFTEM1ezGjrCgO+ktamvWm5uMxoBxgEr4vscaB45h7Vkhx5Bg+DYJDzUNT28DgXVMe08uT95mN+1kh8kj0fck3L5V7sFeLmCUEqSOR48q3p0jFkuB1HAV1S2Kb2TWanzgdx0hP
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:55.9546
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f426dfd6-7644-41b8-68a1-08df6113a801
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB731851

The "endpoint changed" IRQ handler connects and disconnects the MAC
without regard to the state of the netdev. dpaa2_mac_start() and
dpaa2_mac_stop() are only called from the open and stop callbacks.

When the MAC is disconnected while the netdev is up, phylink_destroy()
frees a phylink that was never stopped, with its link poll timer still
armed, and the SerDes phy is never powered off. A MAC connected while
the netdev is up is never started.

Stop the MAC before disconnecting it, and start it after connecting it,
if the netdev is running.

Hold the RTNL lock while setting or clearing priv->mac and starting or
stopping the MAC. This serializes against ndo_open() and ndo_stop(),
which run under RTNL. dpaa2_mac_start() and dpaa2_mac_stop() must also
be called under RTNL.

phylink only manages the carrier, while the TX queues are started and
stopped along with the link state reported by firmware. Restart the TX
queues before starting the MAC, on connect and in the open callback, as
they may have been stopped while the link state was not managed by
phylink. Without this a netdev that was up without a MAC has carrier
but does not transmit once a MAC is connected.

dpaa2_mac_stop() turned the carrier off, stop TX queues and clear the
cached link state, so that the next link up reported by firmware is not
ignored. Then read the link state from firmware, so that the carrier
does not depend on a later link event.

Fixes: 719479230893 ("dpaa2-eth: add MAC/PHY support through phylink")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 27 +++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 573d87a213221..461c6388cfa07 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -2209,8 +2209,10 @@ static int dpaa2_eth_open(struct net_device *net_dev)
 		goto enable_err;
 	}
 
-	if (dpaa2_eth_is_type_phy(priv))
+	if (dpaa2_eth_is_type_phy(priv)) {
+		netif_tx_start_all_queues(net_dev);
 		dpaa2_mac_start(priv->mac);
+	}
 
 	mutex_unlock(&priv->mac_lock);
 
@@ -4698,10 +4700,17 @@ static int dpaa2_eth_connect_mac(struct dpaa2_eth_priv *priv)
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
@@ -4717,11 +4726,21 @@ static void dpaa2_eth_disconnect_mac(struct dpaa2_eth_priv *priv)
 {
 	struct dpaa2_mac *mac;
 
+	rtnl_lock();
 	mutex_lock(&priv->mac_lock);
 	mac = priv->mac;
 	priv->mac = NULL;
 	mutex_unlock(&priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(priv->net_dev)) {
+		dpaa2_mac_stop(mac);
+
+		/* dpaa2_mac_stop() turned the carrier off, stop TX queues */
+		netif_tx_stop_all_queues(priv->net_dev);
+		priv->link_state.up = 0;
+	}
+	rtnl_unlock();
+
 	if (!mac)
 		return;
 
@@ -4762,10 +4781,12 @@ static irqreturn_t dpni_irq0_handler_thread(int irq_num, void *arg)
 		 * so we are not racing with anyone.
 		 */
 		had_mac = !!priv->mac;
-		if (had_mac)
+		if (had_mac) {
 			dpaa2_eth_disconnect_mac(priv);
-		else
+			dpaa2_eth_link_state_update(priv);
+		} else {
 			dpaa2_eth_connect_mac(priv);
+		}
 
 		dpaa2_eth_dl_port_check(priv);
 	}

-- 
2.53.1

