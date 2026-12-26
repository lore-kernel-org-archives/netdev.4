Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798284699;
	b=dYIcGiqZnWXipLw73P1kNoa97xJ69sxGtB6Hjzah2q0cwFe/dcO50yuBXCeV43Z1NzXL
	 UPQPglMUHELXzSA7it9ax0PtdXe9Z/BqNnib5jLs2EYOQFAB94K+kjexTX0GegF27XNuL
	 v4xOIxZNw21gXNvMQIx6RxuZ8MsDWvewtMkKIiNbbP4zRrdfk1fTAPmS/ige5vg8XKSYO
	 WlxKP1GZ2WdY6q70D+jKbkREGrKyq9Ld6+ba0F8Z3HqA3vb88u16oJwdJDz/0/lzQ9TD5
	 71ORUe8gqGxYwVt6iGcRAzNA2F1fjKpi6rWpSemkrGfL2ES/ArHWpX5P7z6pR6QJnwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284699;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GFwhFGuu0WVgb2NviVbigYGURYksy9qg8zDPNJTGDuk=;
	b=Izi3sT7N8lnhGtVjg0QQYFaAOmrueYh5G2/vs49IlfUMJfBZ9Wcb1Mx92W2beEl7h2W6
	 Yup+LyLN1kUWHKqBPd3bd9q9yU/R73C+BtVbiWci/gCe5IyBfvrDKX3ZihPRKIWTcbn4l
	 WAbLz2Ci7bcwSKOTVEH3A6baplm3OvYkjjUYuCP6A5uvaspdomZuydX2rD/H2BoBSYt+h
	 GGWBzjHMa4UdsUOxzpJNsazUGLxBKfQBM8UPmQrA4yB6PU9BIVPY3r8j8E+omByTjQK7g
	 QYPv0xJLwTTD96q5Zr+ouVkRVyaFp6/mGoOKzRKzgcGO4em1384wwRGLYFEyPb9itrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=L9KLSdVM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.19
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19010019.outbound.protection.outlook.com [52.103.7.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC9F606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=L9KLSdVM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gALTn9TgF4YscUgr1xeW6Vf3c3PXodYiXaUMO9kKR3Nr8JQDcr7Trq6at+7jJ2t0MvfOORsrbXtA3jEl386FSfcjVcxX9psi6rcwBU1r1dQmlq1zvbCYYyJfXQQnYdreNx1XZvn4oDYoaDzQXysz5kgPxMq6JjuDXKW7rbfM0DDFPIiD3hYKI1VwVthZT9s0V3tx82b5RKDM6akMnJ95shpIlfnTsx1dawdq77Mj5jziv/cvp+kDv9kwvYRafwLbxC47WEHw49naKk/zzkTvcHmlNHcvRYdHZn3P3O/BTObTd977WL+fb+DM78ZHfUcd8iob9oGst6FGM5RF75kThA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=GFwhFGuu0WVgb2NviVbigYGURYksy9qg8zDPNJTGDuk=;
 b=vOoBdBfLfqgP1ExYnMyKcFzuXYDMOYEEavz4zfyEOwDZcFFaUeiCgK4B6yUdUuGXZ75Ujm1Rsc7p+bDK24HokKqih2S82mMAy563z8jvXSZQDeMLzcoBc2YUw1iuxMLk+zMW9EwBsLO1hVFXe+9RINPxj2ycKB7TQ1shuhdL+7emWqz1iJs6iQ74pHEuZHPHnUcc2WdSdz893U6Q/PaJFZ4oUh2VFMloQckYcQpHWXSfC3gotttpoX/GQIFkmz5ff/Hpku8pW0I3hLfZ9FB4yWE8j0pUg1ihKzIUyn4i7YNAkSR0qYeOt6gkoiKG6O4BUgpiS+pA6b9gQd6gOsp9iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GFwhFGuu0WVgb2NviVbigYGURYksy9qg8zDPNJTGDuk=;
 b=L9KLSdVMB/Px42Uej5IMYN+M5MA0mmnhBSqlZ1IuhcYP7Sn/m7dR3QKDnA6SLJRrgo5xG9AT+TYJFwENNh36KyBvZ6IIatcvgNkY3zse8f1aBV6kJ2JTLDsJ1fWxXBQHsqoeCUwTvELxMihXx1J60h7qgp/s6h98tfLgmEqy3do1k1ivBayW8gfhlEVE5JAnWoWF5ZHq6ERYf4I1Vp27joi22qYXazzAH0WKC+DlaHp3LFO+m157wcG7HtAJacnQ0Tf0zf4FWa0Y6EKLYzcuB3lwHUDwT017zdKqcFbzpDoL8v4X0lEfM6S9cMzAO6JhZphmCWwFN7hFNulPpnFdhw==
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846) by SJ2PR05MB9927.namprd05.prod.outlook.com
 (2603:10b6:a03:4fa::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Sat, 26 Dec
 2026 11:31:36 +0000
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb]) by LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb%8]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 11:31:36 +0000
Date: Sat, 26 Dec 2026 13:31:11 +0200
From: Roi Levi <roeilev321_@outlook.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] ethernet: enc28j60: don't read/write ethernet FCS
 as skb data by default
Message-ID:
 <LV4PPF63A47B47A7B157328C92BAD8D898DDD24A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
References: <LV4PPF63A47B47A503F73FA1E41627671D4DD24A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
 <3594a8f0-3a6c-4d6e-a276-29183f3bb1d5@lunn.ch>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3594a8f0-3a6c-4d6e-a276-29183f3bb1d5@lunn.ch>
X-ClientProxiedBy: TL2P290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::15) To LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846)
X-Microsoft-Original-Message-ID: <ay-lf2OfcFTpEEnj@outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV4PPF63A47B47A:EE_|SJ2PR05MB9927:EE_
X-MS-Office365-Filtering-Correlation-Id: b47e288c-9568-45f6-a2c3-08df6343cd07
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|15080799012|24021099003|25010399006|8060799015|19110799012|5072599009|6090799003|261223233016899003|51005399006|40105399003|3412199025|440099028|26104999009;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?XjUCDBTiwqLa2AkY0FuIybFnAtA2eS5bjvH6PrpMDAtptbvqXS0KuqxH9YP1?=
 =?us-ascii?Q?mCvm4ne9fJMLWqvl6z6oXOcIEiNuTiMhj2YzSO8av+Vm6+9YuFyJ5++n5Hx3?=
 =?us-ascii?Q?7IPLhEQCdaPgVYfn1J0iI7Fjc4gLZsdf13ZFqrc7wHUPE/GbT/R0oPGH3PRb?=
 =?us-ascii?Q?KRIyeMSKJ8LtLfJt5B7xWCVCSfh+Q6QObW0/IOAvOWZFCtSrVyFz2VFW2k9J?=
 =?us-ascii?Q?E2zKjk8fzSsRp6vbhUSBDl+fd4GASkE8mTIZ8baFgzx3JU7XzXH9l/3bHqHJ?=
 =?us-ascii?Q?8UiI8/5O8w/eRKadiataOYYpS2+or2cPG8CUucRtc4+gfoi1oAYDQly5WDFJ?=
 =?us-ascii?Q?GpkGAHalIqgKEPNYY1Ng5kAB4IDHFFPz00XcX4B+D1JZsJkgQjHj/iG9bx04?=
 =?us-ascii?Q?RuFSqTN1nklaMrDGURM2bwxnvG+Vs+Y9EF2kOPw8iJ4uplneD1q2QTKg1gwN?=
 =?us-ascii?Q?lSBm9GPBQZRd91I++LjAADAPDPQcP/jcxqRnOpznkiBvMuFcfQTBO58QPQEn?=
 =?us-ascii?Q?WC8RyU2Ay3c3WT3oH4yDNjnKbrZcnuBOXUiLXpGDBbiJcyMMFK8J7b4nk1Ic?=
 =?us-ascii?Q?OcyLhYW4S80trB5baaAWftm6zE/Ia+R1f1jbIwwA9qL378t9KinyHz8S9SC4?=
 =?us-ascii?Q?ym3XHppo22dgU9/y8UeUy2vlqsEsFlewzynClV/ztZImO01/4bEYzDvjbNlt?=
 =?us-ascii?Q?i/c9v4Sr8+sSzWrKi4OQaYlNYbGITHCaorn3nPzMoXPswjl+uR0XFuFvQvK3?=
 =?us-ascii?Q?s9LSvJ22TOmwfUNW/tNhNT7LAmYfTuD8VjWrpvogAWteH/lKRhJQoJLUedls?=
 =?us-ascii?Q?bnblAqRG1zvriG3kjyoGDkW+zdOp62HCxr0FIUPVPOoic+eSKDVa5abEM3Wc?=
 =?us-ascii?Q?x7XAgYiapwUgVNbF9TmrlXtR2fgWINUNkPKdeDExx4yDduRhiwaojVDbYdS7?=
 =?us-ascii?Q?sLNzEGKg4CaxmwzkerQ3bA=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?U5onRTx+Jd6zW30QopesLKdDPwPXUT5NxDrTTxU1qG0OviCT2x+RPjJo7cUl?=
 =?us-ascii?Q?Ex2JeZLR3vw8mD3jTQneKiv+K/X+o0ziaDRiQqvsEj71RaF/Gl5J3+oja8YN?=
 =?us-ascii?Q?Ysugy0RVFTgvV85JEUYHS5yf63b+Y4XT48rvN1UAMV+f15e10olqBsEJCZXl?=
 =?us-ascii?Q?h4j6o9vjosGx57FLoR9S+HzpJbemmtsZdABav6YEFifDmJRkQph9RYylPtu1?=
 =?us-ascii?Q?Khq1VIhEmSNAOGBdWfapKSlCv/U0PvrmCSowmKjb0D3cgpHb+eWXJy+1xZGS?=
 =?us-ascii?Q?DzeBEU2ukFGVHb/e9Ijh0WLhKcIEopG5H4YlQqcsabF06pu495FTQ0xO/pdF?=
 =?us-ascii?Q?61EAjHkxoW/p5vit6bI7nWAT96b42rdlgbir2rI/+TkL+ZmEcV0otae/UgbN?=
 =?us-ascii?Q?vct6B/h2ufjcJQfxOSZyQiMVdenBbGBVBvfGe3Url9WFUxR/PWsH2Tx/9Qrm?=
 =?us-ascii?Q?nmIMiUXzgm44Bflo/ogCMNocTFmyXWZBmJ2efVv6dRbKIcfyu8xdIka6vDzC?=
 =?us-ascii?Q?MulH8X+m7x9EcunvNdrX5UK9kAxD65AmxYd3TkRYQ9F3cnvvDJVcil761YJy?=
 =?us-ascii?Q?+EF3d++m7QbIOWp2klZbZUzZw3v3mdX9fPveQRUNt/IsGnITR3JyNTq2vjco?=
 =?us-ascii?Q?H/kvKlTPjPGND4BQ2pfWIsd1IP1POF0NkXeb7nzyY2nkDSm0J/hj6ogRiTwU?=
 =?us-ascii?Q?K7rrpdcaQeB8GwUSuNqR3IsGl5P1WlIu+2NicSh9IV50tB6GjBWv7VocC0Em?=
 =?us-ascii?Q?E6R3U5PcaKxb8r/Cdpn5KwnISOqsHMj6JLJRIgCyfe6kjB3TeurSNuQ9BUFW?=
 =?us-ascii?Q?8UqnxdIWrBuTOPs967xQJ+RcSwXlapF3zGcTkScga2PWaeAIftotyR79yTOo?=
 =?us-ascii?Q?SOeT3PB2ftDzx7bS/BGHhTpugP/dRGAh073KjsYfDSQ0mUPPlJX82mVPdEZD?=
 =?us-ascii?Q?AgzDQt6xWhIzf7CrKMiV7ucRRDCK7ogtm+8xQYigYi/YfedMwYAqOiLqweR7?=
 =?us-ascii?Q?0ZM40R7U1tcuV0iI6XyHiC0KU5px+FBTQuteVtQGJ0L4UnR411IgbUMAXTkY?=
 =?us-ascii?Q?g4DqUpzaBXJa5E9bc7A8DLCA5uCHg/5jKkTZmqwwwBmeaUbp4FdFD3rRnzG6?=
 =?us-ascii?Q?ludYqix7IPcnVnrAYFggIQjDOEP/MsWKW4IpZleL6SKs/CLdKlQEkSKY3to7?=
 =?us-ascii?Q?QEAY4nbRe34jZ6c3Xy9Nhs6qubGqdamcBs8tME0IQMHKMDcAFbAX2cNSSKaT?=
 =?us-ascii?Q?YY675lkIkBebrpP7S9VnCs7DXD23SBDOYdbpD7FNdlp4fYFDLx/yu7xT7eav?=
 =?us-ascii?Q?0q7ZBumySuTzkMdZpMNGSMoIiuOKSCmWAe7o+lGDUFrFa1hqmGtJSdcmYluZ?=
 =?us-ascii?Q?a4MOm8fCbMEWVrn1f8q8mFcpktcYFiO9OSKgwSuYgALNjd14Y3/oQ3OMy513?=
 =?us-ascii?Q?l/sC7w3Ou5hUabddbRAa4vBHCBVXMSdM?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b47e288c-9568-45f6-a2c3-08df6343cd07
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF63A47B47A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 11:31:36.5368
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR05MB9927

On Sat, Dec 26, 2026 at 11:57:06AM +0100, Andrew Lunn wrote:
> You tagged this for the net tree. Why? 

You're right it should be sent to net-next. I will post there once the
merge window is over, and net-next opens back.

I sent it to net tree in v1 because I assumed it was a bug as I wasn't
aware of the NETIF_F_RXFCS flag of net->features. I thought FCS is meant to
be removed in all cases, and forgot to change trees.

-- 
Thanks,
Roi
