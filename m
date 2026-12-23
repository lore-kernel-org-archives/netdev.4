Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.83
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044124;
	b=gMyROTry0RfWRXV/jRGbOPqqOgvTFtBX4rodC4mq/pqJHvFIYqBZSf1x4Z+gEh//6joq
	 lIYuYXyRb5sPdqQWxhRQXKP/0fSjqSWkOVOtRWtd5Lim4MhGLJd9thlfXNYOwgbbAPybo
	 J8hs4iBNNyEe+035tMCm1+a6mnqEQ+jMjhkB9LQ8qIYdRBYXdEr/LiQyWTC94XQXz3Kpi
	 vDv0KDflqPCJ80fz9VvRtZUogF1bICnicZhSAKAPxJ/YF49fRFjKIczEgbUZa/a74y9UD
	 tPw8mGUBLHl3OEER5Cg6tWU7G7I86PVkk2Wa+rh1tAHRsygNyWFSEeT9BpHyX8noNSg==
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
	bh=3AgYEnFE5T5Kg35l/eyRBg8imF2h9WL+PVQat6Lde30=;
	b=K0txVMyJC9la3bpcQKqqh+b46uXVOH3jj18aqOirfMK8PeMRQU6Pdr1uAPs88d2PkcNX
	 cUuB3s7SmclDBAqhokxKTunihzHr0+KxjkVVx8t3EgoFjhfHl/3Rfw/zuYIgGtpRrMv/G
	 qzymh+WwERs7m41IilShc2FmXbQEkhWvIsxSmsM7yfEYKO30u2SoFF2ZOvXgM31EKHSoH
	 ARGPIpvfR59j9Xy8b6gSlgKbG0/YF5uFB6QcAYX2vuKCYmmt2kKVWJAsBOmt5M9bvQ45P
	 IYCPKGW8kucH7BKifyeY4SNbRt8kkyUsFHzOl/v2UDDshbwLGgIhR1UZAviHSa/+JHg==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=AP5bpuUZ;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=AP5bpuUZ;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.83
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020083.outbound.protection.outlook.com [52.101.84.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC699606A33A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC699606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=AP5bpuUZ;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=AP5bpuUZ
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=ls76xLgbV9cFAftU4QaVCAyGmgCwiJjOSzrVo8N/cnW7xkkP548zx8KZgcU3WUshb79tMffXwwqVbN5ghFzUzSsUjjc+SpF/phEVD+fV7+d0BmBBx4mOilcS5ETv74WruBy1BHBZIdQUqJHlHxoDW0ld75bgutvSJ7b/gfV1hRgvHUHZWQO0gXrXscl5EycOH3Ih2wxwvmuaPrIlY4EJ2FC93PkErdB/DZEASoJsMg8Tp6cV1hFcge3fe3V1wE82tG4UAIJLQYGPQYAZ1IUcNTKQ9TvErc5WEttkTi17llIO5Ti0vr1xvw4TIZJIte3A85t7S97DHwVKrPkWniY6Eg==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3AgYEnFE5T5Kg35l/eyRBg8imF2h9WL+PVQat6Lde30=;
 b=MTSNqO+7NtQsIpPc/6IMZGz8NUMhu1aSkGs8HnweV9iRdZxKZB/CSgiSu43UKSXXIHtue43RADzVTCLBaRD0plf5bAHfL1ddKKMFlcX1clgZ8e/yIVm8iGrnQhcuwqjZAYDxSfJ3mLJNIlPS3sGWA4Dd3DHstqouV5oQoU4afkBIx52guCI4qGARNKvCW6NLYOZSnBHpoqxr5d+wKMIpN1W40vjZwkXPFEeA4Cd0NP7JBp6A99PRXHhJGM/uz6Yv8X7vAGCv+PDtAlaRqQbeSbl+xi63rweVXRZJR1dehdmolnrq1RpPomyRJL3ZAbsViOEkfZWPmp2qBsoCF9r+2Q==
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
 bh=3AgYEnFE5T5Kg35l/eyRBg8imF2h9WL+PVQat6Lde30=;
 b=AP5bpuUZDXU/go6o/4fJQNHrNLgwegLxUa2isuuyZITOmdxwOza813uyv9bQER9H1e/rGcxxrKzgpTZ61cYugXLW/BIhZHIYQqb6TK+PT/lBnGdYrwUj85BGTJywVpNjx4L1Mb/C32kqwV7kNzytJryfmpMcfYmA7qqjQ0qpBtHekT2LtSUdX2qBZPQwcJeS0J/2l6r75JmSduBfWSL2zS6plaLXWbJUlnBt/R/FlvEko0gc0QtoKuq2bxO2EGK4B4x1A9fuCCB+duGXL6Ne0G+/UbJqNIS31CKWS0bZMxicZ8CY9RBhjtMMh7C/r4jg6ElVgRiv2HLFG73HtpCf0w==
Received: from AM8P251CA0005.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:21b::10)
 by AS8PR04MB8248.eurprd04.prod.outlook.com (2603:10a6:20b:3fd::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 16:41:59 +0000
Received: from AM2PEPF00070CF9.eurprd02.prod.outlook.com
 (2603:10a6:20b:21b:cafe::52) by AM8P251CA0005.outlook.office365.com
 (2603:10a6:20b:21b::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 16:41:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 AM2PEPF00070CF9.mail.protection.outlook.com (10.167.242.11) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:41:58 +0000
Received: from emails-3493409-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-571-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 770F080679;
	Wed, 23 Dec 2026 16:41:58 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044118;
 b=YcLpqAI0hLc6fA3omo8bqVsmzuTM4MlI/CLOa24ye0t5jshrfxfgLtTWgp1pGRsDeIdfm
 BK17lVyWELUKNISP88cfTpHiCeQxNsrUs+IOjzaFC/cQ31MpR5qwU8bzAISb94S0ses/p6l
 hFyssLttnTJLFAu8BWOABk6gKtHbnYw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044118; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=3AgYEnFE5T5Kg35l/eyRBg8imF2h9WL+PVQat6Lde30=;
 b=AUxep40vNv3qFjrCiL0f1OU8O0BsnHqzHFbroJIc5otP/piT67j0M8uKOl5m20TfI2Xs9
 xj0/Mu6PiBkdpfMvdh3gn+YsSI1QLiZE+tRd2166N4l9c/9lPVv+475sbubnVSEkQFMeNn6
 0X2ly1qRfphOD4uR9Z3bocw5Ox2uu2k=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3AgYEnFE5T5Kg35l/eyRBg8imF2h9WL+PVQat6Lde30=;
 b=AP5bpuUZDXU/go6o/4fJQNHrNLgwegLxUa2isuuyZITOmdxwOza813uyv9bQER9H1e/rGcxxrKzgpTZ61cYugXLW/BIhZHIYQqb6TK+PT/lBnGdYrwUj85BGTJywVpNjx4L1Mb/C32kqwV7kNzytJryfmpMcfYmA7qqjQ0qpBtHekT2LtSUdX2qBZPQwcJeS0J/2l6r75JmSduBfWSL2zS6plaLXWbJUlnBt/R/FlvEko0gc0QtoKuq2bxO2EGK4B4x1A9fuCCB+duGXL6Ne0G+/UbJqNIS31CKWS0bZMxicZ8CY9RBhjtMMh7C/r4jg6ElVgRiv2HLFG73HtpCf0w==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by GVXPR04MB11042.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:46 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:46 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:46 +0100
Subject: [PATCH net v2 06/12] dpaa2-switch: Clear the cached link state
 when a port is stopped
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-6-cd1db8dbac5e@solid-run.com>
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
 Josua Mayer <josua@solid-run.com>, Sashiko <sashiko-bot@kernel.org>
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
	MMZPR04MB400504:EE_|GVXPR04MB11042:EE_|AM2PEPF00070CF9:EE_|AS8PR04MB8248:EE_
client-request-id: 95b45efb-54db-4524-8f9a-a454a5f165ef
request-id: b91d4361-0333-4a6b-e374-08df6113a25a
X-MS-Office365-Filtering-Correlation-Id: 2ab23f3b-5f1f-4343-277d-08df6113a9a1
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|52116014|10070799003|56012099006|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 UgwJw+BHvcrLnXXbxw0PYsgghlE59paykPocjCiLFJoDbVQPN4CDM4fS0eXFBnqcPn2nG7X6iNbRWqoysNqmvB0JS0jlYIALAiT3DJa1xCZxjLoimo4bJO0AdqpRQ8+9ha+WjnQgVM6hEo2g0lLTjPQcvyRC3UqeOwk6qKFW/jrnEn981YCrkBssP8hKScn8coDqV87BNt4ehhG1wrYe28zxFBW5q0XaDUx5kb560tWKtMixqVNzTKZef72YsdGxaeLc7q4VM2cevidWfgWefL29ZiGM4ZO/ARnmFDwT5dnTj11yH/I2QN5dpwKXm10m+S/q14wVFkpRKTnombhelmxCQjdUF6SyJ09JzhrwvzR1sIbSWct/zRAG/O0NfxtrWAzUkY+w32eZVv+tscNsYYojOnpeyD3G41MsreMrxx8PXTv64rfz4MRV+urhDKEBLjo7MIVNIpPgsmjgN29pNXtHLW1YubICAr7hcURP7jKj6HS/475nWV90ve612MktbJQJOM9Qm0PI4Ro4Ojg7vOzVg3dmLYg+cqmV9GRiApKz2YIW9MYQBMhYeYq15WNnFQoD00JUgh+hY2fpl+FwE2rJuIa6RuBGMWnfVoZWHec=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(52116014)(10070799003)(56012099006)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 Jwg40i8xJn+6f+NUuQySrP9ygwCXjkaBHyL6HjHdCITO0GHSAeSedJbaph7QXpHWaR61uQMEIR2yOPdhyJ/elbFeRpWmnT04HTKHaEvjXpYl9yKmGv5H5ELA541uHDJgiBiZbtwpY8qEub/RJ/z5LRKjRCfp+BYe7oJGfwSV11RkaCyKCg6S35cKGVGsV7ulsJ+gHKFLUwrDWFMehD7l3tA4Qj6sL8c166dmg2478Y6DTPi/m8EEtKFW/KfYjAvFYlTgclpfeuudsQWPQBeNvdQMC4gyKI7xCQ7f75Yghhw8j1O7jX+tDxPMUqPx8ickVMk+h6dMbjwH6lbLcdfdLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB11042
X-CLOUD-SEC-AV-UUID: a14fc2da36c14c6baf1d9c8dbc109394:solidrun,office365_emails,sent,inline:cf74465efc8008815a8eabe94f015d72
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BgVeySPpjcO3+AAisRbL9Otlc5s/1TnlSFvRblhT3KEMmQFE+dD9xtXnFojy88OxudMb00VrMmPXkZvz3/7JYEy4FjzwPj2BRNWvV77rRz8N7/kcDDWDqWBjYEsmCz4NimetouZr8tRNhgm5wuPcVVQ9Xmw/6pBeur30TYnF3KSg5qfc375rb8mfE5b3WmCLpNau+A53GwlN9TpAh/u6y1O4jqwZ3wFPJayZQuyM+2eoGE+NGkHjwfWLD+28rWMIX2zLOKlzr7SyyVQC7/zPVQ2SLxKOWi5gmfbSWElAi+Coo6iOUeLTYXazwQAaqBhcSPjx2ZVNzyvJ57wlTznjug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3AgYEnFE5T5Kg35l/eyRBg8imF2h9WL+PVQat6Lde30=;
 b=lPX9VUZVfdLXJrHBMbTv2xW6GvvaVMlwBsSaX/IMVTp3Sg86n4HLGBTDU5Xu7qjAsR9Q6/AeGwxNW5pUSa4O1fN25uZ5WeuYP1cIu07NcunwYqI0qmht/KxbtMuDUOiK+Y4L/aVMyHDIFNyAlJZzcCdi0P40tjdnL6lbVzJ26ZRuVg4Ix/Gcr7SanFJvvq2lO18qIEFzLDaAFktvpcn+4u8j/6B01vsNNRTG/iB04VDaLw0shz/tSVI+QbVxtoBIKqiD60bhwYRfhsHV51F1toNHw3wsnaGz7xxW8664lY1ySjxRK+4hRGH2PDgF5kx0bUEv/hH6V+dQ2y/5Qj6o7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM2PEPF00070CF9.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	b91d4361-0333-4a6b-e374-08df6113a25a
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|376014|7416014|36860700016|82310400026|23010399003|1800799024|35042699022|261028144727099003|261009223027099003|22082099003|10067099003|56012099006|13003099007|261021121427099003|261026121527099003|261022105027099003|261102123227099003|261026140227099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	jlB7UNjRSuHIgMMfhPcHS61o+dNDVCSt0c+WBmBIaLzIxbncE306O8yYx6zs7HL3ydIWEh4NrCEc/oi6v8Qqomyl4lQf2EctNnTtJUUtMfBWFV8dJWUiZfvkB1a4ilyoNlX1J2i9qSkVAmtxWw9lp5K1etB2XYNjcQwj3Tuljq0jGVD7ff4EKEm5YT8O1EaN3RK7Bj4DXewkcWapjMbNpruJIOanGanHqOR1H2msLvxzeG0LwN2aOjJRA3Rbfj7Uu42lcdmaENJ/3pRbbj+w7BqisGKAoLkzXDcsSwRkXcjGpSKN25ED3JMiCBcGXrPaXR4XbUzsekGXvBBgp55wnfnrz5BqmUEJ9BWneaM3P4fu2rNd4EvWmoCwdMYp7oAkJOW7kYrkxtva4BvpRMfFBJquN7np9ur1rE89slkVgwkA1ySR4rPBY2cHBRb3USf69s+utU6l3my9VvxnaSpksG0Qfu7AaQ2HEGp8H4gbyiJtRvj8gg9cMI4BFIGJPp2bXvnB2wQQO4RhbZ2v9f7mUDx1Qj2PnWkOj56QxLyDwJNem4dvEdQFNaERKQNLeiXowQLYkrDFiXoUy5Y9lKv+pMELZdNkqSEN655xeSBxRg1TfNAIJP9MEygTj6lHO17TBXPCTkftGZVUShUO7284CQ==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(14060799003)(376014)(7416014)(36860700016)(82310400026)(23010399003)(1800799024)(35042699022)(261028144727099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(13003099007)(261021121427099003)(261026121527099003)(261022105027099003)(261102123227099003)(261026140227099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Jx4BuaUuvkX9eybIL7+LJF1/GH6gMTafon1jZzePVYtQyK44k+XRYCbRFQCbI09WGREgcVSV4IO1vpWqtcbfa5Lbbw4L9kYz7bEOe0vjoisNqSrtVn5Bkkw45y/GROTalQoaeGRDh3wgdG8Wx2O08iPyqFbkX7K3pr7Ld8m1LIIjnWjbC5bwTj2Iemo/yjC7j87MrPYBzD+Oj2sWdK0gFWu8D10A5VngX6jQaboXq7ebqNlOdpFIJXevJZLNUvp/X0fP31KSl30+stXmq+9L3+wov9JEVrTTF7HQMwI1fcJe+71Unw3HI76Cy9ROqP1KnaOkDMgRHMuKmiIUsn8212Xzy7CfYBnB2uyNAg8PtdO3tHiAzzqzG/+Gy3LTdcvFUHulKIxgebL2A/BWNWowud88vZxpzg9s6Nf/6heVDYTXQA5PI6R3CtZjSwIravRg
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:58.7221
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ab23f3b-5f1f-4343-277d-08df6113a9a1
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8248

Without a MAC managed by phylink, the carrier and TX queues of a port
are only changed when the link state reported by firmware differs from
the cached port_priv->link_state.

The stop callback turns the carrier off but keeps the cached state, and
link events are ignored while the port is down. When a port with link up
is set down and up again, the link up event matches the stale cached
state and is dropped. The port is left without carrier.

Clear the cached link state in the stop callback. Do this also for a
port with a MAC managed by phylink, as the MAC can be disconnected while
the port is down.

Fixes: 2cde6410c13d ("staging: dpaa2-ethsw: ignore state interrupts when the interface is not running")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/179750657232.3147.9479258148387695895@kernel.org
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index 465b32f43f2b8..658ea3470df36 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -906,6 +906,7 @@ static int dpaa2_switch_port_stop(struct net_device *netdev)
 		netif_tx_stop_all_queues(netdev);
 		netif_carrier_off(netdev);
 	}
+	port_priv->link_state = 0;
 
 	mutex_unlock(&port_priv->mac_lock);
 

-- 
2.53.1

