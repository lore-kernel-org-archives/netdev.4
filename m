Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.98
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248192;
	b=hFYC9YfEOgh7KppwNlKue8VZ0RJrmh1DhaV39DaalINQ+fe0MwpPGY2I75LcYXfE2lPq
	 i8zqrnNTYIG+PbVqhqxGB9HLk4MJtRBTwMUxL6S/MDrJDeH/uv4dz9VAAaYqehpCJKYjO
	 /645yTSBr+OU/JGV3nn1SgfJRKY2yw+nLeNRFuiUs6N54WI+NK8xr6gIKsr2ZVD655kiS
	 Fzciq/Hx1uipEkh9ahLlovDvE3I+NyZ9TXLMH6UjMuFSpwwmR4g2Jl+KK52HTJcqCnXyM
	 MltPsN0XJsUPmG+RtQsceUysLpJZOU8ZTWJzM5+HIVuAjP2CIH4HfvRPCp0cIrghQvg==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248192;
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
	bh=F9eDiDtnW6aTUsZLE4Y34AsYKmrO451h9wUmlROKx0c=;
	b=A7ORMlP5Agv4Z2A+5FOhChGM6ymY1lDYaKOb/ZfCr8m868roW7XhHa9k5BX72tATA8LF
	 ACEetYsIKr8N8rm3VQd3JakpcNocCjQiFAsIYiop7zYrIBM4VdSoYUw6L68/2vKlRldCg
	 CqcL8or+6pjqO2Gfk1DbIFt8o8wZB0gKvanKQs5WYyjuR7nNYw/Eq/4tzfWhMiHi87TXd
	 kk7oFWDP0MjRdg8n0UUWk5KT0oiGfSvtSXkI+lVvX2stjwUOX/7hq5U18cgfQ2A7JwRVg
	 gLv/5XKEKWp2MR2LIkTqMm6z6PUcUoTrJG9Z1TiPTo8K66MNdwzjgMfbVRKKs+fPubg==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=TVJ9jEx3;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=TVJ9jEx3;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.98
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023098.outbound.protection.outlook.com [40.107.162.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83115606A691
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83115606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=TVJ9jEx3;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=TVJ9jEx3
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=gYR2Kh6xyabhrhsYbOnNwCA7s0muulMHuqYR1uyyxP6WZPuIwRLH0HkTnadTkmNcO0HntqLys1khonuTJREP2/1MqZ7F74C15iyfqfXExOUqsr4YR6eSg06qHJDDVYXHH3BUG+Vfc272/gW9y9+LLVJHFk/ILBFfdXaRvUQtz0hlqt4pohcXOutN3ViF+6yicu4GQBS25/6JXhQHLbfO87ZY9DTNGYomgdpMYNPcva4JH57U/3vJbLyTJMIIYn0t0pM9WvemTK0bqd7oQeXJCiZSd+xwPDH2mP56IIAHFefNeaxub0blURYitgKtRLD5neU9ox4QTCQro6vFJQCmdA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F9eDiDtnW6aTUsZLE4Y34AsYKmrO451h9wUmlROKx0c=;
 b=W57tlqs1tAuPjh8Gy/49Gh4pl/iWxXyFjVhgSwI+XEyEkXcAw6wjw0Fwd7FXauNRUkjUUosfFKPEX8vYbQdvUyurOZPAf21uoQ0neZEaNHF9wZfsNb2TIkuq0Q3wqMS5JVcbYFPkIdBEE1+QznsZjG6wxVjNQhT6V5j5LkIxWaEW67YtxmAhq/ze4y8/Ks2STDeoTV6NaTxzKHSlIhg/1SDKtH3lG3rlHbdSGWQbGJF8XV6bXpnsxAYpZHHM4uZe64XzBI6AuuzDOXfgsUq4iL2xNwZxjolPVAuYFRFggYEIA1aEkx0il4qQseucbQW/oNRTJcgya3suOHbIDTt90A==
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
 bh=F9eDiDtnW6aTUsZLE4Y34AsYKmrO451h9wUmlROKx0c=;
 b=TVJ9jEx362ym8R3PxBPdV7cxQSwvRQpMhSUI1p1Giejf96l8Yc3G8frhrCpjm7A9peE06UyWOgKAAXqLcNHMcjrgfNXw8+Havrdz+gbOiJ7SUNln1xXwob3KW5U7ibVSIMWxqEYvbxFqXfnhZElwGLfhQmgntiXnwxDpqIOr99BDEh8ejyYbuN/lOu7/GUq8B/yeu4LvqSrL4i/ae8N4CSuQ/04VVrlGHwGHXl4NjV0ZI7t72Bg5w87SxTQsN66J0S0muuhgA2xdCUbMBTA9WByOHzlW+XTAspNsTZcUmAw9TGgeE5RRfqGnqAcdgLc4VPcbFuNi09WimVXtrPQLgg==
Received: from LN2PEPF000202BB.GBRP265.PROD.OUTLOOK.COM (2603:10a6:608:1::5b7)
 by PA4PR04MB7518.eurprd04.prod.outlook.com (2603:10a6:102:e4::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 11:36:26 +0000
Received: from MI3PEPF00008556.eurprd05.prod.outlook.com (2603:10a6:298:1::8a)
 by LN2PEPF000202BB.outlook.office365.com (2603:10a6:608:1::5b7) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.11 via Frontend Transport; Mon, 14 Dec 2026 11:36:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF00008556.mail.protection.outlook.com (10.167.240.10) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:36:26 +0000
Received: from emails-2020930-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-5.eu-west-1.compute.internal [10.20.5.5])
	by mta-outgoing-dlp-20-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id C96887F446;
	Mon, 14 Dec 2026 11:36:25 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797248185;
 b=p4dM8FYQQ8n91Rd/h3fvEOmBNlU54WCau/pwbxA9/wXtdYIS1P340GqOUmChPgeoeNnWg
 aO1Zv6nNGdGe32mdIE6BGhiEYJbqSr+PG7pqze9iDqcP2Y4y2ax01ohxEohRKcXtmlXdPVI
 QN7URB8s3PRR5sgOt0EbhiK/70Urt1Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797248185; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=F9eDiDtnW6aTUsZLE4Y34AsYKmrO451h9wUmlROKx0c=;
 b=bbQvGU86MgMhOv59hhUYxIFHjKiPvY+3CDU5Y1uENMvvNGx2POENqeZ5CJJrr7+9J4mzN
 CI7028ueKEH5g+IGhHQ30g4Xx/Cy5qGaVqjZyK8cCli9LLtrM5EonKZ9oySmKOIm9/P11Yk
 nofYoe4TR4z7501sij4o1EiweDaEHmk=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F9eDiDtnW6aTUsZLE4Y34AsYKmrO451h9wUmlROKx0c=;
 b=TVJ9jEx362ym8R3PxBPdV7cxQSwvRQpMhSUI1p1Giejf96l8Yc3G8frhrCpjm7A9peE06UyWOgKAAXqLcNHMcjrgfNXw8+Havrdz+gbOiJ7SUNln1xXwob3KW5U7ibVSIMWxqEYvbxFqXfnhZElwGLfhQmgntiXnwxDpqIOr99BDEh8ejyYbuN/lOu7/GUq8B/yeu4LvqSrL4i/ae8N4CSuQ/04VVrlGHwGHXl4NjV0ZI7t72Bg5w87SxTQsN66J0S0muuhgA2xdCUbMBTA9WByOHzlW+XTAspNsTZcUmAw9TGgeE5RRfqGnqAcdgLc4VPcbFuNi09WimVXtrPQLgg==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by PA3PR04MB11227.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 11:36:12 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:36:11 +0000
From: Josua Mayer <josua@solid-run.com>
Subject: [PATCH net-next 0/2] net: phy: mscc, vitesse: don't disable
 polarity correction in forced mdi modes
Date: Mon, 14 Dec 2026 12:36:08 +0100
Message-Id: <20261214-phy-mscc-mdix-v1-0-244db579f20c@solid-run.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKjUH2sC/x3MQQqAIBBA0avIrBtILYmuEi3CpppFFiphiHdPW
 r7F/xkCeaYAo8jg6eHAl6uQjQB7LG4n5LUaVKuMVLLD+3jxDNbiuXJCsxhp9TBQ32qoze1p4/T
 /JnAU0VGKMJfyAQhEj+tpAAAA
X-Change-ID: 20261214-phy-mscc-mdix-6a61c388e503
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
	MMZPR04MB400504:EE_|PA3PR04MB11227:EE_|MI3PEPF00008556:EE_|PA4PR04MB7518:EE_
client-request-id: 0fce74e5-403a-4f7a-a0b9-cd0c1baea9c8
request-id: 4c06a01f-dd98-48f6-ee50-08df59d6743f
X-MS-Office365-Filtering-Correlation-Id: f0aa242d-d266-4c53-7424-08df59d67d06
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|10070799003|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 DDDeec7Sb7wOae+tiKoXRCXuFP4YRgLH6S37oID2dIGTxHudTHWXaG00sPUCF0ps0Y1mYLGmnDjWI65gNaykpDG5XkIj2VZ2w5At5iyUzOePgNaBYLvRdN7COKw2aDlmcN5QbxpXGFDGSyePWQxYXJjsmuqVb5tuLgCmvKO4EkzpY+wtm40zTZ4i341jgU/1fICfUWyBMk+CqQ52IYVkOjwK78rqGUz/ifEgTslHdBwEKnYk1Z9zvRRgVYkARaOTjcBTOqNk5M9afcvxAe0W3QbDgNck/Uv6G6mqrjGtp3BXwQK5AcXTuG1HoKxbKkWBX+URjUTF9gN1gglGmoYZyJ0XmTfoxsjozQZVE5js4qroDb9liE6gGNWFP9rj1ymEU/WxIuLAoiijVqMGtuf0ryBDeroadWWLbFae3/2ZCc/DDjMbtLsmVztwLTWorazsoKe9lCwwOAk8iEkDTlfNcf5MDmcOnpPvnfN5ZhHmt+MOe8QaFz1XLzwU1QBRFMw7TdKbCYFk89DB1Y6jLQ59b5ezBtAD/z8jSVoN1t3shI4sLzWbIem5w9JaowIzXa5FXzXjFMqnoU4cB/16b55/LHCPJmZXd9++MfbMTR8VNrWFY/mcjN+vnE7qgD+Go7d7ABrl1cHzQX2Rlmyh2xrGL+3rfs7+YO54IQFCMFyWskg=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(10070799003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 fV0kYDfWfRfTrGc9vD0bpX/Z8Tl8VE0kXibOEZsd7giLC1CSyRZ5UvGf8zBo4/mIdXWuBdKMfkdDa8HqxmmPkJHT8x6FFQPuWZcNlfsvyvqEaqmjXFWF10PNCzSgVWkzrAP2K3HJ3FodNuIRC7Mxdr3fXl1hOPUKN9lY5FQI1ztQbIa2jnlM44HxfPNQwexks7pqRbg7nAWtgUH1rnwj8Nl20NS0oZYHAVOyAhKiWTBN/T4ua3OKjvg812bx8nWd56yutrMTJqsMz6KxrPW6o20NvKf572prHYPZtQLymSu3iENllGb5dtE/UXlQYYcr+nSIZZ3edr7m9ln0O5rJCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR04MB11227
X-CLOUD-SEC-AV-UUID: 06b1bf596502417f9e28aa36d8695f06:solidrun,office365_emails,sent,inline:680409223744845ca9b0fa46449a7305
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mR1QjXA0qWyBHAbrqgS9BX+LVOSTCoQ2wkTd0TEBlW9QCxFIuK0GgRihkQ7bdQsdcR/IKmXnlucNGYQLABoRr9f+xzaApdDfDGKODDoyvoSyNI+4J+lH8O01l2IoZu8wKfZdBFvxNQVFAKOhnzkQc+6rYXJE6Eaawrnu3cCriYvhvv2f0VdSg33EA5rIxLCEkmxcvW/Fwfoaq7JCeLNdcbVHVJrr1hhxNKyGaLa/KXiGDs2V4bzPlSc8zegGrkkyFMzvoAqNeWBvhQUoiYIZcg5UDg/f326edpLOAaVoN8n9N5MzoLhiRCnLk9FDMt9rc9jsXw42jwOXM/8+NMDwEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F9eDiDtnW6aTUsZLE4Y34AsYKmrO451h9wUmlROKx0c=;
 b=xRDiDStGhfrojV8vR2c93HMZiV7IcdFAlsXNu+RM43ULiBZsSBEHUmFheuRKgrahECZoHFozG5k5NHQbT6tA83JI+wRXQmnXG2H0nA0UZ/RDG/NcQadlvrVsKbyiDS0ryRmz016bcudsSIUvnzQGiikG4N5k78QO9MH0fg5u3NK3NFnfBT/6V37pnH4k4KX3ONGKumkAnJmyb6t1xr9RfuKDttQwACzIDRb9RyWYIOmzdvTBm5/Dsag1ux/3+HALQAd8UiM72pTBQUCblBPmSfCL22fhrZoGpmWhneuP8i05/BzKX1E8sV7GSZ0B4QkiJkGZc+gndm9GCRvPeCG69g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008556.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	4c06a01f-dd98-48f6-ee50-08df59d6743f
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|35042699022|1800799024|14060799003|56012099006|261009223027099003|18002099003|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PXjMave52UzZmB3hMAVUp8FpbWsF98fudQNCrVqgJa+dFhAehWkdqqVvImwVEE319cMPKGucMK3h7vYUcbiU5WbflyxbTfr4OIV7WWtsrnSaIdMh79j/FMX90nKyk0+8yGzuwFJVFG4eWEsoQoUrIS2cV4D2/uHNQ8NCBBfs5ApCFVqZw4IcoOwsCO4f7rwm1Wq2G3tAa0XquAXjbZDZm6qSh2+m2QaW1uV9plnshJoZ7FMu/6G9aSfBT/Yl6iLiMpoA+ridSRn/jphxj5vN4DOGTy87WeDe8rPoxA2P/VsB1831JQJjNeSToI0mGuVS/3Fc2uAyxZMG7Xp69+mlUjCiJYwihAGqwaBK1K6oMKtidJuXZAfdgrwsAimUthwOfb6d1NwVHWipUIP6OgIiBtlmO6UGbPLxm/p7No5y01/cYbrBuFCbplvdh+nuJzL+aCbC5kppU7sWIt6mBikunEbRITOwJ0kcEyT1nMhrvctyDkwTZw21y7NStyha469myxnPEpWibtb4puR/vBpPj306xM07fQtN1kTUNbfZib+V1J8Eyv2jDsgrxn6zc5RpjEvCHIsb1Px4Gi00eS8W2bYLl7UQ9t8oNQMln6odQvMI6nekOF8abSSipgvXzmCt1W8cStC6Wg4yS167qRIfB9Tc9Epcjs3XJrSEI91mi9xGVTemllvD64yxxIGGKxIXVFndP46t/D/x74uEXEJrRA==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(35042699022)(1800799024)(14060799003)(56012099006)(261009223027099003)(18002099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OP9X+j18yUvtMomxW5WlFgD+SUbItsvLVp9rhPzSQPKocQjZhiB6kdh83OrBUKGcXV7maUqGOsZyeGqzBMR/Z/d3OsnSgr6SYcCtQby6l4ziMntMDoZCF7FeWSg8mnKqjcT9bgDlLeOZimduDCZoUMm6rjtDpUFn30TC1+91BlrVfhjSWHpCl6qS7PPorSVKA6DBv+5oKuN94731nMMVlzQsIarKQWDXb6lx2kE73+JQdc7CDxUe0Ph/jrzdWD5xMhmrrmNr384ev1ZyzT9Nk1BXjombVyYf0HrHiwOfaHHB9JHdnIJd3wg5j5lfxAn453a+7ciF3jPteafnfN/UUUsI44uvZu7OJx8uMQbXBd+HDs/1+ZaUe3/CZjRYHcyHcTgf7i3cSZ644LBrzgMtafcqaUE7bidrR49rC/+6KRl0/bRifFaMB8whnHYSMIoL
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:36:26.3887
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f0aa242d-d266-4c53-7424-08df59d67d06
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008556.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7518

Polarity correction and MDI-X are distinct features. MDI-X swaps pairs
to correct for straight or crossover ethernet cables. Polarity
correction swaps the polarity within a pair, which is permitted for
1000BASE-T.

The mscc and vitesse drivers disable polarity correction along with
automatic MDI-X when a forced MDI mode is selected.

Drop the polarity correction bit from the MDI-X setting in both
drivers.

The mscc change was tested on hardware. The vitesse change was only
compile-tested.

Signed-off-by: Josua Mayer <josua@solid-run.com>
---
Josua Mayer (2):
      net: phy: mscc: don't disable polarity correction in forced mdi modes
      net: phy: vitesse: don't disable polarity correction in forced mdi mode

 drivers/net/phy/mscc/mscc_main.c | 2 --
 drivers/net/phy/vitesse.c        | 6 ++----
 2 files changed, 2 insertions(+), 6 deletions(-)
---
base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
change-id: 20261214-phy-mscc-mdix-6a61c388e503

Best regards,
-- 
Josua Mayer <josua@solid-run.com>

