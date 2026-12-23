Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.118
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044125;
	b=mrqyd5qqjXcM2W2lla74xyUmCFWP4cx3JvakNHlfsmS9R+45OvQOufAzk5MqfvdafPmx
	 YqdLJKhSQ05qsBRicizVjwkJUp7FXLfhXS0xeRLBcJ4ls97RWq33vDONAHp7VItCE//yo
	 9wYybn81swVy8kQi6urFcmi2gkpmjjDmzzPaDbludlZrd4TE+WaBZSgN4EJi2F5hXTh4M
	 kXwto6X0ZC+zyLGTDGCblZryRPl8uMWzco04BtEgQr+fJao/gQpph8aERIxu9NW9eg9Un
	 gMMg3kNG4Qi8/Lw5k03f/BKtZwQzW2p+0XyMmYoffBOWoBoEUuzcGEdn8fAdyGA9PpA==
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
	bh=SwJS/pVx1WjLdcxSLeAG7+95Lc/7r8VdQlD/sXdrKpA=;
	b=IsO6sjHwzzLgEhgEsN2Pv0BH/VPXhlUhl+G2WMoWOICpLtTupT2UlJVauQUq47O4cMuy
	 cxjd6palRyT91exBmFRqAHGC+hCYGxWyIucBshM0flugzOgzykotDnGr7K5mSoZtzUmOe
	 s78er87kpHLF3HCLxySGLmREYThX1dPv04vexCLyl4ijvKNI55Ndj1wkF80hiYW9erE1L
	 O8bE45xtxPHZI3my7oE3pTxHz9Ur2SshUufjII2msYQ8hT5lNNrEPddRSpFJfPJp8fa0m
	 ewcUQOMhn48JkmxzK7MB1/F9HSVBt0XazCqkpf8V/NPt/GE+NaUVVE7Tv6INktWZvKA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=s+2wLYln;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=s+2wLYln;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.118
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023118.outbound.protection.outlook.com [40.107.159.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28513606A690
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28513606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=s+2wLYln;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=s+2wLYln
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=QuBMdJwTNGHXQeSNsdP/VHvUFoVEDPFjHEzDoU0TGM6RGi0ofIvFkDMDFuNitlz7Q5Kguou0yUXsZvEoFA4z2zQRfZfqLxEmmPHUVOaUaCLoG+IWYoPuoTcbUMGr/FqhEqDAh7Lex7K2jWNEFQcWAtVF5PQwhwphPnzjcSZoyLV4xM4VtZbtj8lBCVK/a4UK7ZxxGbPCIk2Q2zdnTxMncl4ReKxljeOm4pcoFij1LYkjTXnJjgvwhe2D007ehJQvnGubTQBz5daNzP66EJmW/by4gNeObEg/lnfZnpp6CuTy2mJXZRC9VsJ2bQ9LVa940YzgOZhW+CdceJsMwHnITA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SwJS/pVx1WjLdcxSLeAG7+95Lc/7r8VdQlD/sXdrKpA=;
 b=dhkh5cE5Noreijsi9K4zYvJfuLvWm1JdUt9TtmydiCSrlEf/iFMQ0rNlWmHTWg2dmIqAFBqj0jXsC/e0XLN5CWqtGVfPm98Msec7UMm88vPMrUHi6cejgU6L4Opxln2dRLGUWNhYeept5cAH/HM7fAZEgAOposHOsh0zzk2W+h6B9UoWRlonp7+KV6CJPgvRGAFXB8gqw/7BR9IJtK7G2D6mnv2zTUjs8/em+vLmtXA7hiJzgaj2N2Pr0tH1FoDi4QW9qJ/UcikzKHWzW9b3o/P3O9SA0S/UwjAAAILIsAa+xbcsw7Jg4OAClBKM6V8oqlEOWo91bwhCHIbkJvaquQ==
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
 bh=SwJS/pVx1WjLdcxSLeAG7+95Lc/7r8VdQlD/sXdrKpA=;
 b=s+2wLYlny3M0o2UYYlaIqUAUujGtM/ixD6cYw1BP5iahVpSDt26tyArYJ8BM1t7zgluAc1Szi/djel3a8jUBC8zERXMhxnqSez0+HmZWVGK/8Q68KIk2Es2TXmT1K1Xyyv/S9keDDXI+qqN92Mbt8ZAtc61tiQl3BPgI6MmhlsVoAxysD/xosEpumyJa3hALgezBPW+a7JDVjbXoR6LQXsZ+ACRIj+E54PHJmpmcdOtYIwps6SKZMLkwua2YPeByBPYE72FHSO3ddximNIQcK9UIJfOt1kP7e0jomJ+BmJk0UB/mxvCssteEINo0jAYCI+CSJ19dMlDHH9EAV9vbcg==
Received: from AS4P190CA0050.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:656::12)
 by AMCPR04MB12669.eurprd04.prod.outlook.com (2603:10a6:20b:76f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 16:42:00 +0000
Received: from AM1PEPF000C1ADA.eurprd02.prod.outlook.com
 (2603:10a6:20b:656:cafe::28) by AS4P190CA0050.outlook.office365.com
 (2603:10a6:20b:656::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 16:42:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 AM1PEPF000C1ADA.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:41:58 +0000
Received: from emails-432466-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-795-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 78DBF80667;
	Wed, 23 Dec 2026 16:41:58 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044118;
 b=SOQYF5VLcWEhgT5WFuyXsUJ/XIcACzGf9QgcW0pxb5BpYrYYg8sn7n5c0FSpzniba8pWw
 dTbmiEKzqXYh2cejJsM5ZK59vCXGc7t7XfXSWNJCPn002GK14n8H/A949vK+kViwV5hjk+Q
 TAOYfQf3V+dmsP1FatMHwKeOuVUidQk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044118; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=SwJS/pVx1WjLdcxSLeAG7+95Lc/7r8VdQlD/sXdrKpA=;
 b=P5wDMg/uawkeIhA6QCv+3JWOIayPqMCU61DGtlrgV9ozRDXAEw5WIihz3vM1g6QDGiU79
 O791jul+aySpe5W1FwtvDlvLFQMnbnR5j52e1kZIISHjFEvxQZjIFDWxlNqtlMbwpGN/Q4+
 ileoAX0YgQfPXvzbX0QSb3vmXxXSk4g=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SwJS/pVx1WjLdcxSLeAG7+95Lc/7r8VdQlD/sXdrKpA=;
 b=s+2wLYlny3M0o2UYYlaIqUAUujGtM/ixD6cYw1BP5iahVpSDt26tyArYJ8BM1t7zgluAc1Szi/djel3a8jUBC8zERXMhxnqSez0+HmZWVGK/8Q68KIk2Es2TXmT1K1Xyyv/S9keDDXI+qqN92Mbt8ZAtc61tiQl3BPgI6MmhlsVoAxysD/xosEpumyJa3hALgezBPW+a7JDVjbXoR6LQXsZ+ACRIj+E54PHJmpmcdOtYIwps6SKZMLkwua2YPeByBPYE72FHSO3ddximNIQcK9UIJfOt1kP7e0jomJ+BmJk0UB/mxvCssteEINo0jAYCI+CSJ19dMlDHH9EAV9vbcg==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by PA6PR04MB11735.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:46 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:46 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:45 +0100
Subject: [PATCH net v2 05/12] dpaa2-switch: Stop the MAC before
 disconnecting it at runtime
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-5-cd1db8dbac5e@solid-run.com>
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
	MMZPR04MB400504:EE_|PA6PR04MB11735:EE_|AM1PEPF000C1ADA:EE_|AMCPR04MB12669:EE_
client-request-id: 208f8751-3c65-4781-ba73-73afc63ebc42
request-id: e57758c4-d230-4f79-8219-08df6113a20f
X-MS-Office365-Filtering-Correlation-Id: 49a7fbf6-25d3-4656-501e-08df6113a9a1
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|52116014|10070799003|56012099006|18002099003|22082099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info-Original:
 RZqg87/XJcTBIb1LzZ99uIwHBGbmVYpF+6OubNBaUIA54WApIrR4wndCEgfgGrRXnulfXY5bjz18jkDDpQ4IB9nNDN3IkUSAGp2cqI5uP4Z8zwSsGe8+LJvMTZCKmhdg/GQb2flDjp3RaZa6TWCEyE4WTEzyzgmfdET5rDTWRtSW95xq7MK0D4RoRaAi0KAwzkXlsS/j8QTIuWleSEM4jj0wACqAWUHeUhcE3W7gIxpTwfveuWHVtIWn5x+5XSHE8q40Q4gf903gv9rDPO4XZmAI72L6cEUHJnV7UHAMqF/AUr5/KC479DJQ0uBs/8xCcdKF39UIISm2rZ8WoCRuGi26d1ijF8O1EXL8SeN2/sKP4d25BXbNRh3vm+kEWBOBqYG8qOf+zLM51J1RmlpO1uF95TwwMfctJZEjdDQMXU7PDPKZDHHAM9zBcWFf98PDjZFUjCrtKJeToBe8RJEicBG/9gX+68VfyYECU0MJCOdRrjaZoOcypqfaPQcO3TUHNyreWxnH9NM5wwefEpb3QAH8uJ0IozGfVlxFvrA3o4OyURaMZuT5Le3ftbtuLkR7QCIpcEQZgn0XGb2qENNpket4abSS7wvq7ADpVs7jLAte8hPqKmN6Igs+POP9DONlZn3YER7NhMeTDkTc7Tr6BfaD06rrQlZjdW69GoKrlYk=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(52116014)(10070799003)(56012099006)(18002099003)(22082099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 nbd2m91wk2q6pGsQSG8KkI7JY5sAAd31U07yvHOuRyPvO5KhIyMpNczDnEG9/mI7+d4juRFzxLFi7RXR8FfIFBJ6pZzxvw9M2hsDcHcRp2kzLExafUl+LS9ISUhjwJyHYIKaqacCoI4GCwVtD6HkP6X7SDSDJIwD6CAKhSaYA9kcx0UnKS42zRSsrddRTqeciPKzvK+fVTb1ThAI7M99FGMR2DVlwvUnm7H7cjQibt1Mdx/7OnvpyuRUzyM0yGZmiWlP9IgcFmmx6Ybzkb1tLeaIkdSOi+glvb7CHqfl6uOMVFmdt80p+8GlvT8VsyMuYUJhwu6QOc5bWFm7BImNtw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR04MB11735
X-CLOUD-SEC-AV-UUID: cb70356e2df24eb0b540807eac7d9e65:solidrun,office365_emails,sent,inline:59c1a250efdf79ad31da26debe23b10e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tiuKmy9/Hal12B3wfqnde9iUrlzUlrgxi7H+PJiY+ThjqQE33vs7BgJ5N7Zy+TGvaff518vBKZkHEOQur4OVu+yj4Zx3Ix4YDgU60oYxMM0AVno6dtJ3ixgqbYDfgCzekoAql0x2g2OcwZYFBCsyGPW7BEaKAS7V9krXyZFU9h3D7Di3VAHt8C9N1fSNMDyOSw2f9drsWrR3Bx9w2I6wSFaXFQUtwcmwzpJ/sPfdy7XzeR0HUt8lDUzKKTtMmRfqlxQjtjmY4pKVDbffB/aeIyJ3jgzCsoB+wxZeMN/smM53tXZe+6gVUA4benrcCTBCVdvkvlxXcnFJAnNYe/G9yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SwJS/pVx1WjLdcxSLeAG7+95Lc/7r8VdQlD/sXdrKpA=;
 b=hg89YoFDYjbPB8jRVwq0ZuDXr2ry1JFKVZl546sjZVQ9O1IgMPMxiAUxjEqWeEyJ+n8P/uz44pdMn00weHdW8oPqXamvd6aSPRp06l1uLuNWheDDfljBp+04YZiYcTlc+QLkxdovpnjWl+pLxLoIg9ieiDKfJbVTT8rdiHlpRb4ti9LtvntXo6i/lZ3UyaSbdWOEuhQluWSCZ+QeOVd6Kirv7Mu5GyEeadw+uZF68jc/Xy5Bhit+Dvt9gMy5KHxVWvY/p2fmnPVFh3csyHtmLr8JVuj/ZZesTE52XkC4Q/kTk1D0vKcl+aRDkImZp06yDHxKM+X08chc/TbtuXdbmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	e57758c4-d230-4f79-8219-08df6113a20f
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|35042699022|1800799024|82310400026|23010399003|14060799003|36860700016|22082099003|18002099003|261028144727099003|261026121527099003|10067099003|261021121427099003|261009223027099003|261022105027099003|261021123027099003|261102123227099003|261026140227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Aja6zhhxpt4cuUdG2C/vGPPRGMp+Dpuv9AEeDZjCIMitl1s7pJ9PL/8mL12Fsi83fumFRhBVXCyRJMrKj4DvBaOmddMvo4NAfRJ/QuhCMV3oZuSLN9ptRszHf8z+tIX+SjT5dK5ZPgvnMlAlYMliDQTAscOjHth/6Pyuu0XCisucHzLizdmBRLvp3L8UNl9LDNxTfRJqqANleIfAiLCG9S258NYIlrwzmMh5qlx4waij8DQZmBGHnQHzhrGT+0bI4WKH0uujt7QPFa1azWgzpqrZKuMhjwhAAgcoNMHDaYkfXUYZxi4CI3N8rADJUBeaMRJVIAPnUbRPqx0l9Dig2bcoSwxnT6WWls+3vZIpppTIU7JUXplXBk80PRLbnQ7GLcK8nCk4NN/P5NBK2ZVeJON9vbUYDVh5pf3clXVyovykPF+ApQv0NwZvmbH4vl7f4XNwxM78fGq3ud7ZPCXYG3+SkHS3EFskgelh//H0hSdfouaPPgCKOW/pEbIL0fZtS6GUNyPLe7C8C23hIWYvwNNw79PXhlJZC2eqoMG74AVcHSJKGO4HbR+TnDmzPUfY4hr6vklZ1LpgyNvxWSz+sWSpl656Xt5vWnsKUvCIc9UUdwyMJHRnNtRN23cyViVj7iTQORVgpBmcod3hWnlkjsQwyfb48cqSXYjbhoE6stuqarIreLPivLHfJzSQWoUtBg2+QgOd/MJzXHdppYPt5Q==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(35042699022)(1800799024)(82310400026)(23010399003)(14060799003)(36860700016)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(10067099003)(261021121427099003)(261009223027099003)(261022105027099003)(261021123027099003)(261102123227099003)(261026140227099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	L0ziq8NdzRY3hiYnkg06iv/p5WeCr/6PkXkErPtwUCFIQUfuQN1ghC0EUY38UUQm19IX6KrEC/phpZC8mZ0ZS34ptwz7Jdg8G2vHUBRlXPEQuqisi11oPY+NHM5Lpgi9R29pmgK+oCwXzQaEQq1HhmucsJwnrefzQxfkEkaJ/Oy4Ty3lRl/LhEpT6cC5M4nkPxw8XPaWHv5sEldPMs53Xyr9ovNTnoRtJfqgBc//ODAaCsw+CK/Vqt+pClxR+7eH/bIMqpGw/tLgBSQomFcMMRHXWKW237isUZNq06U/zQllvaNXOSIL0jQ54alQA/iM1ENyYRA56e/wmRS2dfAFiKqqkzklu78TwkjLXgE/z2UDVCJFhCzdHVSUqA4+yi3/GldAqpEfShEFyRqKRdamAwsE5W2Wt933cTOFsxvcVZqFEqfrNjLbDHe1LyJVqsr0
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:58.7200
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 49a7fbf6-25d3-4656-501e-08df6113a9a1
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMCPR04MB12669

The "endpoint changed" IRQ handler connects and disconnects the MAC
without regard to the state of the port netdev. dpaa2_mac_start() and
dpaa2_mac_stop() are only called from the open and stop callbacks.

When the MAC is disconnected while the netdev is up, phylink_destroy()
frees a phylink that was never stopped, with its link poll timer still
armed, and the SerDes phy is never powered off. A MAC connected while
the netdev is up is never started.

Stop the MAC before disconnecting it, and start it after connecting it,
if the netdev is running.

Hold the RTNL lock while setting or clearing port_priv->mac and starting
or stopping the MAC. This serializes against ndo_open() and ndo_stop(),
which run under RTNL. dpaa2_mac_start() and dpaa2_mac_stop() must also
be called under RTNL.

phylink only manages the carrier, while the TX queues are started and
stopped along with the link state reported by firmware. Restart the TX
queues before starting the MAC, on connect and in the open callback, as
they may have been stopped while the link state was not managed by
phylink. Without this a port that was up without a MAC has carrier but
does not transmit once a MAC is connected.

dpaa2_mac_stop() turned the carrier off, stop TX queues and clear the
cached link state, so that the next link up reported by firmware is not
ignored. Then read the link state from firmware, so that the carrier
does not depend on a later link event.

Fixes: 84cba72956fd ("dpaa2-switch: integrate the MAC endpoint support")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 .../net/ethernet/freescale/dpaa2/dpaa2-switch.c    | 27 +++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index 8e76e59a54db7..465b32f43f2b8 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -882,8 +882,10 @@ static int dpaa2_switch_port_open(struct net_device *netdev)
 
 	dpaa2_switch_enable_ctrl_if_napi(ethsw);
 
-	if (dpaa2_switch_port_is_type_phy(port_priv))
+	if (dpaa2_switch_port_is_type_phy(port_priv)) {
+		netif_tx_start_all_queues(netdev);
 		dpaa2_mac_start(port_priv->mac);
+	}
 
 	mutex_unlock(&port_priv->mac_lock);
 
@@ -1682,10 +1684,17 @@ static int dpaa2_switch_port_connect_mac(struct ethsw_port_priv *port_priv)
 		}
 	}
 
+	rtnl_lock();
 	mutex_lock(&port_priv->mac_lock);
 	port_priv->mac = mac;
 	mutex_unlock(&port_priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(port_priv->netdev)) {
+		netif_tx_start_all_queues(port_priv->netdev);
+		dpaa2_mac_start(mac);
+	}
+	rtnl_unlock();
+
 	return 0;
 
 err_close_mac:
@@ -1701,11 +1710,21 @@ static void dpaa2_switch_port_disconnect_mac(struct ethsw_port_priv *port_priv)
 {
 	struct dpaa2_mac *mac;
 
+	rtnl_lock();
 	mutex_lock(&port_priv->mac_lock);
 	mac = port_priv->mac;
 	port_priv->mac = NULL;
 	mutex_unlock(&port_priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(port_priv->netdev)) {
+		dpaa2_mac_stop(mac);
+
+		/* dpaa2_mac_stop() turned the carrier off, stop TX queues */
+		netif_tx_stop_all_queues(port_priv->netdev);
+		port_priv->link_state = 0;
+	}
+	rtnl_unlock();
+
 	if (!mac)
 		return;
 
@@ -1750,10 +1769,12 @@ static irqreturn_t dpaa2_switch_irq0_handler_thread(int irq_num, void *arg)
 		 * so we are not racing with anyone.
 		 */
 		had_mac = !!port_priv->mac;
-		if (had_mac)
+		if (had_mac) {
 			dpaa2_switch_port_disconnect_mac(port_priv);
-		else
+			dpaa2_switch_port_link_state_update(port_priv->netdev);
+		} else {
 			dpaa2_switch_port_connect_mac(port_priv);
+		}
 	}
 
 out_clear:

-- 
2.53.1

