Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.66.96
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044124;
	b=bx3nbVxKSpYLnQ1zKAapWzk+zMVgFYXsoAzLRaFug4wV7On0vPOW9xIAUrbpYKA/xjxN
	 eFAlhyEIAzWaEJDV2yicihZa9Q5u1WcWB1sHh5GC/CWujWPAD8oyYX4IPTkXUJG0Rot2W
	 /hEeZMj1daW1DDD4D+Ks6oBbDBUVEfCtIa+zFb2txoNW2EpciUjKAx9H0il6CI06Lx5d8
	 2u2WMc9lE/EIH6UTVlIRfIFtof8ZRX27s/mqPeCpq9orHbLhHNQZu1/ETKBdH4wAbU2yJ
	 WZxTZ5QDq1xN3QQjM0wB9GfLHw6aD/8l1mHQYDWvAWvqVzUNuHfoElnlzkPaavSWmkA==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044124;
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
	bh=H4qxuO5dM+HdC3lz1YYNv2hnbsW6SXBBTkVLRXccM70=;
	b=na+IkrhnGa4gnDXN/WDJYduvLh5tq50m7jW9iFPJ+YrmwNPGZEPU7pUqWX2mVPkpr8Ul
	 G57Xd+L+9/XUiUPQJAxJy7OKlaBI+rddNppbvCDqRtRs/L8vMt/dhhZcBcIfVv9wnW8lw
	 /SRDDJji/v2yXpXgVwl0B2Zq4Xrgxud/reRwYg9/H4dv7D8D36tds8DEfsKJpceTkZ+GK
	 JJovG0n03Ep7uCp7loYUOqBQU/AtnJ0cTtD9Se6pUXQy5fKOdfEcS0GcpXflL1JmEJn58
	 cxLT/OAaMRFN8BvCAV2tGy2w4AwF4JdRag6xWVCDJKm3HSkted69JXewPRixo2VS0yw==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=JszpLe7d;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=JszpLe7d;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.66.96
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022096.outbound.protection.outlook.com [52.101.66.96])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4630606A680
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4630606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=JszpLe7d;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=JszpLe7d
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=In4HIfSBCPNxokqWlO6LXcnA69rmfnTwq+wv+hvEA+17wDuo7NIFRsAIDLTSw9INoSjU4KYUpd/Tq0nSMWEiZRZOpCdeIOyh9299gpdqctWGeuMZ0JeQmZIEvqGrTFcOADkt4EZ0AdcMbfig896EcwGtUrW5XO53F4jZtLWo+wiJfoP5xo6SdQzchoFuPX40lKmjnXmuMDf3CKrXNO/D42z6NOoKI/nTW5edfGLGl/bt6WKJESGkVp0tOTHOmEvfT3fjAYRFQRnvGK4bI+cTYUI8CRQUObbd8Ozh2X5gme6g+jyNoQIAoDZTGfMruu0KRuZrsE7vGmFThPrQob8wqg==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H4qxuO5dM+HdC3lz1YYNv2hnbsW6SXBBTkVLRXccM70=;
 b=gxep3KdkCu/Odk6/qBrdjg/Mh1E+YLhQjoVS8M6EBV7m6MBmaZHU0cpnkDfK6r84dTZgg6PCvTbsTTGlLXzAzt2WP7kcihvkkcL91cY0BcniHGIGNhMlLBGIQwgLsNY2KRDN4n4QTlooIST92jqUQ8NGAoMaL7G8FdID8U01QbsEl0A3FiCLVmmxxWfjNUQ2teb66S6djCPNzbiFLy6bJh7toOOWEaOCu0Ndoph+Tzj5cpIU1p5Bw+o4mkzh07G/UHaRG2TBf7B7tQFv9gYGdhtXilCySw1xfk+EmRlyQlohI74SMrkm588v9YHH3VqSpqQVw/TJpg5cRCovy1NR7g==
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
 bh=H4qxuO5dM+HdC3lz1YYNv2hnbsW6SXBBTkVLRXccM70=;
 b=JszpLe7dsLFT+d3tbz9mF0IenS4IvdWpxqhZOHPw1o3PmkPos8Uahk/4Y49qy7mEDp6lBsuB3sSwRbbEw8krUyAcbZnSRrNqDVApxBY9iI4HSk0eBxM50pNeX36UwUuFdX1jjVyudSQapsMnRkIwdssYESPPfqQouzQDCiDGAX1BbOzJXAnlglu3vhVEUX51oXFKTv6smBoVMyrs3y+en6lus8D38E/vDNC2NASCUPBEcwLBwpxPz2RDf3f3hWq3XZ0CoV92KEHWVK56ouBIzrjCD492YNvf5HmQ/O5uUbQ7DX90zLc2ExfdvGIl/Nr78YdHdVqBRgYb0MN03bv3dg==
Received: from VIXP296CA0014.AUTP296.PROD.OUTLOOK.COM (2603:10a6:800:36c::17)
 by VI1PR04MB6800.eurprd04.prod.outlook.com (2603:10a6:803:133::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 16:41:58 +0000
Received: from MI3PEPF00008497.eurprd03.prod.outlook.com
 (2603:10a6:800:36c:cafe::14) by VIXP296CA0014.outlook.office365.com
 (2603:10a6:800:36c::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 16:41:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF00008497.mail.protection.outlook.com (10.167.240.182) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Wed, 23 Dec 2026 16:41:56 +0000
Received: from emails-8789717-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-20-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 7B9CB80693;
	Wed, 23 Dec 2026 16:41:56 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044116;
 b=MBQHnhmCMmDVcC4ZeYFjTGHMRgguBRGX+KfaAwcipmMPKd197YU2Jj7SqSoOF6Egwq2WX
 g+xieakVfsOyZUDDpWbKbPC+b5/qghALmbenl27UnD52MVgawW5rk6/lonB09mel31tMZz1
 AeuiP8LNAdqB5U11eBHCr/gzhb42jAc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044116; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=H4qxuO5dM+HdC3lz1YYNv2hnbsW6SXBBTkVLRXccM70=;
 b=cC7J0F2in/7hSg1kxocPHx3+9t65W7ukaBk4d66yGS0+n8jnj4DLDIeqM2wmUxlen8ZJS
 QOhUqykoAY6nL9zXJuAtZgCs6ziVhTz1EauZXWmceOAYBbjdmq3JpFkfDgYmm4elXbQBJQB
 aUm2F6OjNIS8EbIbr+/3xlU8c0cipJs=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H4qxuO5dM+HdC3lz1YYNv2hnbsW6SXBBTkVLRXccM70=;
 b=JszpLe7dsLFT+d3tbz9mF0IenS4IvdWpxqhZOHPw1o3PmkPos8Uahk/4Y49qy7mEDp6lBsuB3sSwRbbEw8krUyAcbZnSRrNqDVApxBY9iI4HSk0eBxM50pNeX36UwUuFdX1jjVyudSQapsMnRkIwdssYESPPfqQouzQDCiDGAX1BbOzJXAnlglu3vhVEUX51oXFKTv6smBoVMyrs3y+en6lus8D38E/vDNC2NASCUPBEcwLBwpxPz2RDf3f3hWq3XZ0CoV92KEHWVK56ouBIzrjCD492YNvf5HmQ/O5uUbQ7DX90zLc2ExfdvGIl/Nr78YdHdVqBRgYb0MN03bv3dg==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by BR0PR04MB695743.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:44 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:44 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:42 +0100
Subject: [PATCH net v2 02/12] dpaa2-eth: Free the IRQ before releasing the
 MC IRQ resources
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-2-cd1db8dbac5e@solid-run.com>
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
	MMZPR04MB400504:EE_|BR0PR04MB695743:EE_|MI3PEPF00008497:EE_|VI1PR04MB6800:EE_
client-request-id: 2f7a8010-d1c0-45d7-80fb-1ed244fe3c8d
request-id: b57a2ad9-5224-4dbf-9152-08df6113a133
X-MS-Office365-Filtering-Correlation-Id: 369f2825-1e55-467f-ba96-08df6113a88a
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|10070799003|52116014|1800799024|366016|7416014|376014|261102123227099003|261009223027099003|10067099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261028144727099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info-Original:
 X0Ep3tsE6vijrssDGqYtwtDb5dpX2quUhsHmgcnVOB5sluCGZS4rslc1Oq1ajOqdQB8xhQxiv//Lr4FpbBi6MBXCh17qpf07WAK6eMsVxECH/czJKlSrgFjB1YXjQUtTP//9kKHGUsXlCF+EHqfaaxmMXXvxzkpMwjU1/kFv71dzlchpFJSThsqOGqloLCqorxDxPQmaLKxWy6FUQOTeGA3vDuoPZUKfu/NHcm3PpmRsxsoEIZAPFB8+L/lDvfpB5GpEijHe1edcUBNUHQgHpYp0wJeU0ZZA28ycVu20P6D7DaE536T/tVBPUVnsE92SjR52dw/sZd+fg8YL4uMoniOZ86KohczDv3NA0Pv3BZXHlfToE/qzGgUE4zZ+S8n5ZMa5t2/u8S0ziK7pxCObNTZvffIK7qKulRuTGQo4+TgCi2k5OlIYEHRmXqpmiumGyFhGRWVzhZ6lijG4rzytVocJJvhEkDDrFJSZkmGoGRj20lJIUIgAEUY4qy6JCe5J31ul77L5JrI46IcXVkk9tB7Al7BGq0HMKmJ/KkwzjrCuhhQWdekboHsPyGw8HotTxnMqiB7Js0q+89bkwViF/UTz5gK1V7mDrd/Qs43ZWLq4k2aYv2T4Sshx9cavsGNv4n/Obj3VqVwusPFQ0S7uGoAcvvjTZOkHlq9E7JahusQ=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(52116014)(1800799024)(366016)(7416014)(376014)(261102123227099003)(261009223027099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261028144727099003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 cnvRDvNuE0z4FWXo3JK/2vRrgHlgA9IEjekh3KF4yvG6yCVPNZqjaBlAXnJQo+Za/H/1jOW0dpN6eU4C+8SCLfYy3/6VCwrYXiYzb1JmkdXrfq5Jl4duzJfJLwjOvcNVAFVK2ewgFbypei0xUt9FjddpRtIlbeIl8IuFMjbEwQ9P0B+r6U1nCjbC+a+FqsgcUPnPKt0KhV8vS860cGOPzqdCw/neLecKVxtdXUFcf9GxIUeB+7WyVORKBYIHfXBsv/nWdpwcY3R4xaJ5B4A1l4v/3Y0C/g3qB3yWFT0LeVXz3bKtdjGAjf4lu/f/ECuImjiSS6ghCvEM01V/x+8Y/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB695743
X-CLOUD-SEC-AV-UUID: dc0b4f2886b44fd794bc72f1fc61587f:solidrun,office365_emails,sent,inline:59c1a250efdf79ad31da26debe23b10e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rTC7wz2g02kizWCF+LqSnWZ38sFoPq6km2Um4Qtp0ogSabHJ2nHvWVd6f7HUWdudZ/MzkqOS+UzTyX8Uyreo3F/e+o10y3YbOBKPGsJPR0nwQVs9qOfZqRihYvm7RWNB9ERCUDIyzaMTazDuGW1dYzdM0jmBQwsoqcP1kryh0RpmWhcM3dxL9C7PZH9VmP5FLtYxUtPHyihKSYoUTZqHYEoSl4KUM6q2+rKdCwifIjv6H9Ru41boEiR+9fgKNZEcikYZnEhyvK9bsIwNNCKJeI8+5gsvRqBDe/69azS0UpRbVbVczVwlzTHn9BoxlEjeRUMb/jotVY49i96WAhCNHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H4qxuO5dM+HdC3lz1YYNv2hnbsW6SXBBTkVLRXccM70=;
 b=L6bWxAjdzYN3PKzD5cIWoDmKnFB1Ep0WpSbAeKyBVT2+LblwZWKsCcgxlp5f6ansxSDaVi4Snkbpv6rXjX9/Jr972b6Pgj2Y9xdNCpIyU8UKLG/0BqoQZnlzkCgCHzXHUo3a2tKyUinx2oMsGRyJwIeQcKxgPAaJdHihQuN/IdrhBGTSkXlH0axijNRtgHdkV7ECQ5FHW+PKJEaBFHZlhhknf6kr+ZlJQhKdFIL6+T6j8vCRoFVHXiP61Fo796NL9SbA+aJRWHcA9er6+eHs/yX8AfnQ+/p+wOpWBTNbLemtSvkVuvwiPVcqIBCYpIoWBQ0yQXVNp670pQaaoFBvgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008497.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	b57a2ad9-5224-4dbf-9152-08df6113a133
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|35042699022|36860700016|7416014|1800799024|376014|14060799003|261021123027099003|261021121427099003|10067099003|261009223027099003|261022105027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	AxhFQGkSC9NXJY3ooORuAtFV2q8JxZM2QfHSLsEzY3nngcQjeKFdZHRXiFLuDSk21vvFklT5H00Rji9zppRtfrp6iObL+ZDgq6+QxanSq3IbnV4hvPZ4uYlJCe1f9twkkedko/q7G2oxOQSOsQYic6MODQcq6cgnEcZ5N41qaXLIPpk1e06AxeAIjv1wBdmWMtaO+QUo+3UMgssGYMGBWDroELxNpbYJtMTbj+DKG0f/um9JYMtlyTMwUq5+osZKxSRjRzKcrayg/y2GS1yjxdEUfhRdOqphEEwO7TLib1qXEO4bX+VS9iKe6Yd1XMYhnEDaawwzDXZhXS60l5L8S6WyB2Wf8gNV4NRQAbST8uROY54pn1luMLweKv34rMDkV3NwvK4y9qLd7itlPKjbkBFXVZnShFv94vuGHXgyop66o3wWfzYPX/0VyITO2X+/y30lXdlsRu8Tzq/CMUsHD0znd1uLdxsrlUPpd1eucFOouTyPKzzxjsNp/iDzFmSf814b0X6Xuvu6X9QW6XENcM47C8AjsS/IdvUXJoK20TxRkzlhggVu12ZDuJUPzYGrZ5NWNGT9uevsgO21qZIPLj1iNOBZVSbadWyVrQAgnnUJM9+E66zqOkZ/XQ9BAFsc3XNB0mNTp6CC5GgasCpbGt57eNYCiE3HMBcGBKuGAuJ/bv30/Yc583W9WmBixirnk21+6tk+8xiBmPgCLPJIyw==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(35042699022)(36860700016)(7416014)(1800799024)(376014)(14060799003)(261021123027099003)(261021121427099003)(10067099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iXWpK2XZj+xwmUoyTQUnm37nEbeV6Xtt+1XXAj8dTVu8CNwZ7YZ002ien/ZBxoISTg8nGT4LlkaDfSfwYDmTMkuaEgkXnETzUgmdvZY3tCXKP0v3d/Kq2m7rLGAdnD9JPlP5WrMKzxEiWZrBKwiqGZKtfOoAxCs/yPAewMIrFRZLSX+gIDVPH2TNZeh7nVYqRaq+d0BMxkqvxC/gBABD7yG/L0e5hjLSBn/8Om34lTHsQFsCBe26Bk2lmkmn/QOSy9LK9Rufg7F8DIigyrDRlr+W9mOFE9cz2mM9fsKXc/7ptnYXmYU+vrhbSE1rtZELBTf9BS342bcBzHjK+WGINlHhtfC+5P+jJjyIPHxxRsf6Bs1tk+xSKAGyfk75VwV2u2gQPOxmbJWm4U/SL/W+Uyj0R1Wu815fD57tm9vFxqS664CYKl/QXCMXhKFgFMEr
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:56.8535
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 369f2825-1e55-467f-ba96-08df6113a88a
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008497.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6800

The IRQ was requested with devm_request_threaded_irq().
fsl_mc_free_irqs() returns IRQ resources to the MC resource pool without
freeing the handler. An interrupt can therefore access the freed netdev
before devres releases the IRQ. The IRQ is also left enabled at the
DPNI.

Add dpaa2_eth_teardown_irqs() as the counterpart of
dpaa2_eth_setup_irqs(), and call it on remove and on probe failure. It
disables the IRQ at the DPNI, and frees the managed IRQ before returning
its resource to the pool. This also waits for a running handler to
finish.

Fixes: 6e2387e8f19e ("staging: fsl-dpaa2/eth: Add Freescale DPAA2 Ethernet driver")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index bb3c55d84d89e..573d87a213221 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -4819,6 +4819,20 @@ static int dpaa2_eth_setup_irqs(struct fsl_mc_device *ls_dev)
 	return err;
 }
 
+static void dpaa2_eth_teardown_irqs(struct fsl_mc_device *ls_dev)
+{
+	struct fsl_mc_device_irq *irq = ls_dev->irqs[0];
+	int err;
+
+	err = dpni_set_irq_enable(ls_dev->mc_io, 0, ls_dev->mc_handle,
+				  DPNI_IRQ_INDEX, 0);
+	if (err < 0)
+		dev_err(&ls_dev->dev, "dpni_set_irq_enable(): %d\n", err);
+
+	devm_free_irq(&ls_dev->dev, irq->virq, &ls_dev->dev);
+	fsl_mc_free_irqs(ls_dev);
+}
+
 static void dpaa2_eth_add_ch_napi(struct dpaa2_eth_priv *priv)
 {
 	int i;
@@ -5039,7 +5053,7 @@ static int dpaa2_eth_probe(struct fsl_mc_device *dpni_dev)
 	if (priv->do_link_poll)
 		kthread_stop(priv->poll_thread);
 	else
-		fsl_mc_free_irqs(dpni_dev);
+		dpaa2_eth_teardown_irqs(dpni_dev);
 err_poll_thread:
 	dpaa2_eth_disconnect_mac(priv);
 err_connect_mac:
@@ -5099,7 +5113,7 @@ static void dpaa2_eth_remove(struct fsl_mc_device *ls_dev)
 	if (priv->do_link_poll)
 		kthread_stop(priv->poll_thread);
 	else
-		fsl_mc_free_irqs(ls_dev);
+		dpaa2_eth_teardown_irqs(ls_dev);
 
 	dpaa2_eth_disconnect_mac(priv);
 	dpaa2_eth_free_rings(priv);

-- 
2.53.1

