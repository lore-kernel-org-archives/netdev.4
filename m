Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.125
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044124;
	b=Q/uo2vdMicHA4F0142F2xvfwayrmTO7zqmUJQR3n0TLKJVz5KKzy8QEaehlQ3+nZS2za
	 EAvpAN+qJ1DOpk7Cbl5XSnBTNnv9DbM3cS0eK0g69tHjJ0WOqvKV/3FcqVSOurlTnX4hM
	 hIeKCATvS9z+LjypQf4KuL8l2tXPkrt9AxlAWjjLP4wMQTyzQtj1BEQ+Mz7NlBx9eYjD0
	 s6LZYoWKGhtJGeKMiYWH3xwGwy3LhfQPjuv9j5OZJwa4u2REvmtWFIZJPbr10HBrM2ONW
	 ASVFh3CRkpPMLhnPQBjop0+kboSlo9wVi1i76KbND0sPhvo68QPtx0N1asz9PHPiaeA==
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
	bh=qmweyyaRCAY3A/7Q3alYqg5RBBkDjQGtUGz1sDpCpBk=;
	b=Y8UefoqavNrXH7V9pTSpFLPvGGyY5aByGvNzHBLxktMqFdTjjWbvylBf7cbyjkAi5X0A
	 0aCCy0Zd6vinifqrAlPKwCNms3ItKgTKL72/85hTQv7ZOUIhYfvpByH3KJS+LayvlQ85/
	 o7CdVs0Y2WpOWm2eZCdEbSFIYIs+0USGJMbvk07qwGAhNu5CwJtbdxYx0jX8gpwAWZGJo
	 ueQBXd9j0Ra5DEc04P8biaxTvgxhgUAY3GUv7KzFvHJbhvTr0qx70mgZteFotwmc7zirq
	 a8p49h3yKYnATIb78VuViIQTU/5Wt5gdCcz+nmvTlecJvPtdPTS9l8+3mE7KSjEqPWA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=S8aJSdW5;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=S8aJSdW5;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.125
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023125.outbound.protection.outlook.com [40.107.159.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB549606A33C
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB549606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=S8aJSdW5;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=S8aJSdW5
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=kJf9+kwZ86otEVp0bJJGZkGf66dlFymVc4yptUMzM627ODItAN++vg5vOxGYcxDf+ptEfHnjI/c3WIhncG56pObrMmWDxrneRK8c4yAkjewTrL+lsO9U+7prcY+HSY+xEhVFnn1O50E+3iUt8vB2vZdbqs/dlJpBQixCCUSWUPaxg4lFPVDqnImQUIiCVUDw7ErqSGJu5M1EY8jgUMXfHBYu4y/NVJcwrPASrLund8Lxb9BL6v2Vv/Eo+Sa6fF0K8mouu7V48aVXq7w6kM+rqHWFhutbg6vGN08T0qXtE46I5wEtQHWngCZt6tiu1dRVsHQH2hbc2cSvO1hZm2VPMA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qmweyyaRCAY3A/7Q3alYqg5RBBkDjQGtUGz1sDpCpBk=;
 b=evyhvQLhOw2SjqpmuLL+BWgcHZYlO9mukiBprSsCu1OWMfnCiWtd7X4MjbNdA9nFaCLxu/fRv2lvvPEv1b5pKyln6iLAfqmvQK0ui4BwYkm/Agu8QXnA+z1swMPXJCJWobzLexuYH771vTWG1euYMbUBwV4nHncDDc+VwOB/beEYmKLMCTNXSHuFNlGpX0Wfs+NPGoHoxpu6sAUlPPfSIC0fo8QkrM5LJYBvvJyRAPkjJ+T2X27iRRUAiLb+XGRhA1iFHiptg/YPmjG2pXf6CZiyUFPlveUV3mjpQ8W3PoEEqhNpvcGoIAdYX3HgCch2GwGg/oYF19eIWcyJbXmFow==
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
 bh=qmweyyaRCAY3A/7Q3alYqg5RBBkDjQGtUGz1sDpCpBk=;
 b=S8aJSdW59WouV0XmINovEzkkPO4PWAIsK3JQdCDMhCgvnPUnwUOczwS18aND0shTbjeVR6A6Pf1nmfyh/Q3ZDc8bYr0UGS6Nlk1trz0VjnpHXVGSyDIJ8iaqAhZjdg6xJ4kSAwgAiHcdgWGejJFGXiw7iFAA2ylm5CMK2ybkQSeQsueOD6o2taznA5Uh7W0lsogIvTUWHVb1m4PcqsyYsZ6idnN9o7XCr9ZULiVB+6L0KXCZII9T/FI43V/Rf52fVL3UgR925uozAsvn7pB83kwDaDwKctlcRP5ivy/0SfHvjJrRfCy2r1aJN3DWsxPNHgZ0agDjyeeNev1TQvkb+Q==
Received: from PR3P251CA0027.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:b5::13)
 by DU4PR04MB10935.eurprd04.prod.outlook.com (2603:10a6:10:590::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 16:41:59 +0000
Received: from MI3PEPF00008554.eurprd05.prod.outlook.com
 (2603:10a6:102:b5:cafe::4f) by PR3P251CA0027.outlook.office365.com
 (2603:10a6:102:b5::13) with Microsoft SMTP Server (version=TLS1_3,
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
 MI3PEPF00008554.mail.protection.outlook.com (10.167.240.8) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:41:58 +0000
Received: from emails-3493409-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-911-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 7D3F980692;
	Wed, 23 Dec 2026 16:41:58 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044118;
 b=qX8y0c9Xjo9NqXIiXxaX8+OJEtUOVUi15CljO5UbBBkbum/WwpXN39WOUPs5ZFouB15EH
 wmNY0c3x291JZ7Qvf12p/H/IktkULKUc9IzVvLAqfNVzC4LKdP864wpSstxACiOy8IYPuSJ
 zJnz4ySQxg9eXG4TQGNoEODr9SrFwF8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044118; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=qmweyyaRCAY3A/7Q3alYqg5RBBkDjQGtUGz1sDpCpBk=;
 b=qNZKt+BKygVxkazxVJ3ETzja4Ki13jLt7Mh6xl46Ql9so5BFo4XzJWW006MJKTFdgzT0S
 Dd0aUGLMZNEkStyrhuk/cKa+Bf+cL0yvjZqjcZY5z7wcKx0G9/CRtXHbSB0Qs0NaSRnHl9U
 AHXesCS4fkFF/PhcaiUOUOzfLmrhngw=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qmweyyaRCAY3A/7Q3alYqg5RBBkDjQGtUGz1sDpCpBk=;
 b=S8aJSdW59WouV0XmINovEzkkPO4PWAIsK3JQdCDMhCgvnPUnwUOczwS18aND0shTbjeVR6A6Pf1nmfyh/Q3ZDc8bYr0UGS6Nlk1trz0VjnpHXVGSyDIJ8iaqAhZjdg6xJ4kSAwgAiHcdgWGejJFGXiw7iFAA2ylm5CMK2ybkQSeQsueOD6o2taznA5Uh7W0lsogIvTUWHVb1m4PcqsyYsZ6idnN9o7XCr9ZULiVB+6L0KXCZII9T/FI43V/Rf52fVL3UgR925uozAsvn7pB83kwDaDwKctlcRP5ivy/0SfHvjJrRfCy2r1aJN3DWsxPNHgZ0agDjyeeNev1TQvkb+Q==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AMBPR04MB944627.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:49 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:48 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:50 +0100
Subject: [PATCH net v2 10/12] dpaa2-eth: Remove the debugfs root after
 unregistering the driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-10-cd1db8dbac5e@solid-run.com>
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
	MMZPR04MB400504:EE_|AMBPR04MB944627:EE_|MI3PEPF00008554:EE_|DU4PR04MB10935:EE_
client-request-id: 382d20d3-9caf-413c-8813-f5554652d1c9
request-id: 359c6360-257d-43e1-c3b5-08df6113a383
X-MS-Office365-Filtering-Correlation-Id: 23afc000-3127-4bc0-c1ac-08df6113a9bc
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|366016|10070799003|52116014|376014|7416014|1800799024|56012099006|18002099003|22082099003|261009220027099003|261022075727099003|261102123227099003|261009223027099003|261009223327099003|261009221727099003|261021123027099003|261026121527099003|261009221227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 AT4mHcM4JaQ8Zy3wABUjaWigDqN2FBWUBHFdUYQqq54cnQgPoHQbOYy0jt0Q5PcJmNuk2vkvr+R2EL6+zZ121o60zlgKUbq+whia+3yVjKV5HJajpJaFTLrfSF/EDLd3YAQbBxQazG/omwyZzpOoO4r2KHHgoy9X6/EZAnlV5n8j3r4lwo+719dzKwwW+J0rsAh3tOMTJd40VqdMEhWL247lzesCaKiiHee1yS6R2McyGX/cb8OJh9LWLh0xK+9M/Evyd1wJsERDlcXcqUH0WwDgdud3AYN7Np90lu2NQSQk4Bu/oUaAPVAwxrbotnZCSRZlxbpi+vhX/svdIX4x+sK8bCPlOYue8p/5UmK3BM9enPid9ygcb1hY5a+3jGxVIo0suliD2tJ+b1TgHJFcN/4w0VUnvR7RgkvsrRjU4CtHOoDdEc3YqSdDGdwF1xzP7DdHxsRhBpRgm/PTh2bznd0HjZXrZe8cYoi5I2aiLLY2JbsnUhLQhYmNECq+lwxcTli/oYRRRv2sVEgDPThWvd2q3Oyxwfx5phrNEysdWnA4L+QKWbve7wvWvOCiN3gf8PwAgShyI0K88m19eU7q5Bl6InXjjmfBOBTrkm7R3cgm4bP3lj+MN6VNEcr+0A3d8dmj1e07XWUziYAoxDCLH5MuRalP3Bp2EQs1k1KNW1s=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(10070799003)(52116014)(376014)(7416014)(1800799024)(56012099006)(18002099003)(22082099003)(261009220027099003)(261022075727099003)(261102123227099003)(261009223027099003)(261009223327099003)(261009221727099003)(261021123027099003)(261026121527099003)(261009221227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 QjaGmVDKaQLMVhKI2BMChyummm8cUJ5llBatYkxWLNn2w/4R6ud20EqZPW7bXporMNiLM8cymRxQrlR9Y7AcySXaEuINFRXWR4qIGKzY7P8pJp4dCtGGcokTvE/zHwf0pp8QvRthRL6DPxmmE2CZYD3H57CJ+/z/dr4wsrUw5N9pCR3hra25J7vKJbbDjVeEODI0m/q4B8WJB1yeBl4NXvEXt00PWj9IwFyr+6Zu7LA/ICNKxLRA+uhyjraEpH6z/rIzctxE7k/BjdQCgjVwE2WoGjxNYGz0zF4Gj+rcY/UXqcflMK43Jk9jQ6sgDGLiSaxvcln4hEhKtYsxrbJpHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB944627
X-CLOUD-SEC-AV-UUID: 103012fd70434f4a80d1392304bac3d7:solidrun,office365_emails,sent,inline:59c1a250efdf79ad31da26debe23b10e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QL7YHyIGEadgVyMrUHtPOQuG3PXO5DL43ej8NwCeCKw0wiWAaiBq7q+3TxzMrJ5oubYK7YVFd/Jf+hPnpyNJO4TMnXmPgnMGWU++FcnbChoK5CW3x9g3zlfwocAxT5sdjUbwE0xZzSQIfOtImT8fc87cHqZQQhtZBGSH4BijhFcvdfSNIhPCLc8LSYn+RO8wWeH+QTfd22/WjIx8yg3M9IfSfTAe9X8CG3PHq5QrRCBxVpDCoQvzLYS8hs1hLkJ81ns4P+xSUjhyKM8eCjOuRFEFaTiplRqU9BIRwHFVyAYTTikmVfb1FLMVEESOfraqCaAnLOmns2z2F4A+NAC1pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qmweyyaRCAY3A/7Q3alYqg5RBBkDjQGtUGz1sDpCpBk=;
 b=hjuo2dwwtPrDq09HHytdXMM1eO+tPdrlvrbAC/CjcqzICzV75ZWzNt3VbAHgO7XQHy+F3Kjro0bbFH4NVHvjxzzmy2Q2RjJy5RfNR84KghnSB+qOXV2hg1hcmbaTYhSmQtH9tXYITI0gz/47lZgoGgR2fAyc+APD+AF/k23h+6e5hdtSKDwyZNIs/hszrax513YYh981KVKBxpZCQ3S4gcI8wztN1E0nXXA3b155NF+SITlq1EZfVs9QUvlo3T6Fvfdx5pNhGqCRfdHVM94KW+Brkc5xn1X1VmqsJnAcadCqvd3FRgVpSQ4rqcgqHag496w2948ZxmQR/T1eGm81Zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008554.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	359c6360-257d-43e1-c3b5-08df6113a383
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|35042699022|7416014|1800799024|14060799003|82310400026|36860700016|22082099003|18002099003|261022075727099003|10067099003|261026121527099003|261009220027099003|261009221227099003|261021121427099003|261021123027099003|261009223327099003|261009221727099003|261009223027099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	a8FIzjPQ4u4ORYQwqQSofQSb44l4AcMl0LbjX9O1TKQ4DZDZfxvY0jSZvqxWHCxczkqH+Kh88qHnuk/1nHv81hYvLc5k6pZ29+kPRhexIim3EwDDbcTTmeXz1oKlBKW3iwTnDZUBmyCRKv6iu/Wk7AW7+pdD7f56/PFrK+WTrNMTY+bOS39PFF/9DN2n+o8oF3TnQd6ew1SYdwoRoXpM37k7b21eJ1L/h+oYRWySXHtusT88Jrsxkv91m+2QDBF+m0aQBK7KE0IKcFHue1Fvmn0a1YOsWT06h9lJNF0TXTTxgyeVQNXc4OGFXgZ14dGyNQMNcJLxyTVk6y7U6fPCnFT4aJQnoALEABXnmAFEMP2v0U7xRkk+BirDtVw+4nUCf91a7wwabMPtAfzZvB2/lgTb5r7mq1w98XQZVINBXDHzwgZ3Ituq4sywU7TdPinVzotDATvWMWPRMHVP3h/SJNfKgKPObBZOv5ZSaeLB+QbyCz3TRBd8Y3hmJTfBguCgGGULPgMzwJ22JWdtYO+BzrExXkDJx5IAJ5Ojpkoaipy0rUQF6LCDn6//b3TuSMGEM4ZqnHQXUB6nJ3/YqmYweKGrvjN4fmi4uGLoKgsTlfyWVY/lvYvHkmYyqgMmq1fVrUo++pHmEkWmZa3hNMgaCI5cXRPcAsFs5XkCaROgkrMRlPoiwNZnu0mMcv477RJKvuu1y/MKUZBzvhnnq3YUfQ==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(23010399003)(376014)(35042699022)(7416014)(1800799024)(14060799003)(82310400026)(36860700016)(22082099003)(18002099003)(261022075727099003)(10067099003)(261026121527099003)(261009220027099003)(261009221227099003)(261021121427099003)(261021123027099003)(261009223327099003)(261009221727099003)(261009223027099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	icEWF+25b6HjYrUkR2MGBvFwCNR7yMxQ2xhBXxzlUcGkVdFoiWI8mGrj4Id9zcUBIUFCJdqv2KzxyGgh49UrCLvlzio3G/ZO2VRMjdSLTpYoIZPvdrF5I7jpEfpTXGmMO8oTcqF5BJzVHV9veYk81UkIKdlZUE3ATVCUevwL42btphHjIbBRqph8OBku8a5xZUXAZ/pBS+Jw7dmY0WwIBUjgNm7x2EDui9ANMAPXEBRg64ul5r/BGYwDGkRbz2rFijphwSSg4Uqm/GX38a0OB/7oNMBxnryInvq7U7ph3cyB71N47NmpUCBYEHmglVc/gOhVDj4TRPOH0R9Wr7KWxT3ej5UcsakTbgRQTf0U2YuFc5CU69R7BaMl3BJDitv/0RxIPrCtGU/c2wigrZWaHpirHFolTLz7NbF/yfLlkNWs72Ue/fU0PwFk86vg4wLP
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:58.8590
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 23afc000-3127-4bc0-c1ac-08df6113a9bc
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008554.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10935

dpaa2_eth_driver_exit() removes the debugfs root directory before it
unregisters the driver. This also removes the directory of each DPNI
below the root, while priv->dbg.dir of each DPNI still points to its
removed directory. When the driver is unregistered, dpaa2_eth_remove()
calls dpaa2_dbg_remove(), which passes this stale pointer to
debugfs_remove_recursive():

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000098
  Call trace:
   down_write+0x70/0xc0
   __simple_recursive_removal+0x64/0x208
   simple_recursive_removal+0x1c/0x38
   debugfs_remove+0x60/0x90
   dpaa2_dbg_remove+0x20/0x40 [fsl_dpaa2_eth]
   dpaa2_eth_remove+0x3c/0x1e0 [fsl_dpaa2_eth]
   fsl_mc_remove+0x24/0x40
   device_remove+0x54/0x90
   device_release_driver_internal+0x1e0/0x240
   driver_detach+0x54/0xc0
   bus_remove_driver+0x74/0xd0
   driver_unregister+0x38/0x78
   fsl_mc_driver_unregister+0x18/0x30
   dpaa2_eth_driver_exit+0x1c/0x1088 [fsl_dpaa2_eth]
   __arm64_sys_delete_module+0x1bc/0x2a0

This happens on every rmmod of fsl_dpaa2_eth with a DPNI bound to the
driver.

Unregister the driver before removing the debugfs root.

Fixes: 091a19ea6e34 ("dpaa2-eth: add debugfs statistics")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 056e54383cee5..5da0137b7d4a5 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -5193,8 +5193,8 @@ static int __init dpaa2_eth_driver_init(void)
 
 static void __exit dpaa2_eth_driver_exit(void)
 {
-	dpaa2_eth_dbg_exit();
 	fsl_mc_driver_unregister(&dpaa2_eth_driver);
+	dpaa2_eth_dbg_exit();
 }
 
 module_init(dpaa2_eth_driver_init);

-- 
2.53.1

