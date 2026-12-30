Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798634935;
	b=tp9KNZ/YslC60GNeXDSt2qWaiyS1HlwbIrTTe1WOAGEjYDh7ocIDfhJrB6RA2tsepMOE
	 lItYYW3GsNOE1+7G89F3Sdw8QsaMwgf/3duX3mXxIb62m8Jr55iU+9E3l3TVmXvjRD2DD
	 p+nnvRrDvjjjfWR4Xnv0civZ8lrJibxFSOkAv+iWrGVcnHbHBR35OWuUOk9hOds8od/G8
	 0RrsLEBKG9x0YiWoC26+lGEBvUIZ+5CDx/h3zD2DJ1azUQaFohIG/LxeEB1jZFbPDJYT9
	 MN7aQ1nSkcJkS/FYZ0PgLUBry00pLvlGDxSP1BFOFNNS7P5wGmurySLj98VKXrsnFZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634935;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=A7GJKbuIN5G6nA9mSJ3su9hpNTFI6G03RFPLh0bJjLA=;
	b=cEiUT9KGKuKNC28+DsGXeqm3R9lqlIw5k/Fnswr++ve9JdecBVYkxuUPQ4GPeBZNSjAi
	 uNgD6C5UwoasIDHr2jsq1puUe6nx33kOQDTTeqAHj9BWzYITxdKDFBDczRDGPJ4p9Wp0G
	 vNuX9Lll64w/6elHyUkwc4GmIWmuLNBGW7MGqsWvKNzFaoVk/MsB/nDUWXlcOW+YxQ/MN
	 EslPOeiPjCGfeBmJZaW9DrnqFvUGCJawFwe9KDwfp5fXgFn8NVo5mT/d9OLwBPBxacege
	 Ezu+Kek8aafrF20gdhppNHto8XcSHKIkPnKotFPPRA1pmM1aWsKcfrRICVU0rto9WgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rEeaPJ2a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.70
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010070.outbound.protection.outlook.com [52.101.56.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3486F606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3486F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rEeaPJ2a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q9HkXGx/saycs3JFPhz6MhkIodW/3BGk1KjWeE369QSTzzfi9DR1ckb33D0uS61pbK1hWmtOK875e02AfpsbLdzIpSp2fxQ2kLeWnZmbcvtupCjr8vhz21N24Kzf/ly2DjibZvJP/z0dTnefqNUDAVlnPxkEmRoGs6USAgu72ieBoWpsjXVNvsHqc8UCjvacGqyFmbGlnw2DWd7UwLGj648nkOg7EOv6Sw9OuzoTOmL7bNJ0X8bKSZr4F15etxYeyfsOSa3F/oCHmlg1uHjQktUqop4lCXBLHQD4+5HQvhNljOBpmaucGEcmHncfOBWCdY50u6RUO4RggkTKadUo1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A7GJKbuIN5G6nA9mSJ3su9hpNTFI6G03RFPLh0bJjLA=;
 b=BhUDQliYsFjbPnN5dqvW5RBq8XmX5WHW46Hn+BzOm9slvnHQwnM/Td/C9ZeXUXmWYUYZIwR+r3wSOeUSbaXZO6bVLmTVuDtQpta8saHRlYcPGx3rleNnWlI4b/1ecn6r1eHV4SCiNZ/XufvSowAGTMsSAn53BxRKvyg2qj+ufaZ7sLcghzG354A1EFOsrSixjaOgZTcoiXXjnae3U62+YnhNk2cKe5FukKVLUMYXHCgql7hmWQHm0DYtV4vFqOpTmGyLasUJR/a2JiCS/dU76PDlWHINBBP8eG6Kq+0fkCLM5IOqy8n5P+PqM5/lPyveBcatei0VjkyDxsEHpps4vQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A7GJKbuIN5G6nA9mSJ3su9hpNTFI6G03RFPLh0bJjLA=;
 b=rEeaPJ2awXoKoYj2dnAdSxbJCUoicFzoRTHQzXvAB7MCr0IPNxnQlH8kyuZb1jk3AEB9zhqdK4tJhQ+9MmsmwMy8bvSSaRTHTihee9HoY+Y7oOR9kZTIeAqMSjCcnoKUH/cF1ui4yKr75+VqQo86gmoQ+2KiHZgUJSK6foXAhHyazqFi1XlSIu5FOeHmGJVSdZbUWwBPW8JiDC8zh+ZMwSO0r5Dv9gBfBjFzFmLShUdoF6j/qdz0XbuROvKYKnZFuYk6dj0iGE8ianshVYzQpcwSet5o6qjyhoOE5pQPi+OKJEo47c3oMe0rUO0zodLpsku+Vacra74tmTebKpticg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB7211.namprd12.prod.outlook.com (2603:10b6:510:206::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 12:48:48 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 12:48:47 +0000
Date: Wed, 30 Dec 2026 14:48:38 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	pabeni@redhat.com, horms@kernel.org
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
Message-ID: <20261230124838.GA1367402@shredder>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261216113212.GA1917794@shredder>
 <willemb.332bb7b19078e@google.com>
 <20261219063938.29ef2848@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219063938.29ef2848@kernel.org>
X-ClientProxiedBy: TLZP290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::13) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB7211:EE_
X-MS-Office365-Filtering-Correlation-Id: 63ce57b2-5d78-468e-9d2c-08df66733efe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|11063799006|56012099006|4143699003|18002099003|22082099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6oev7wxsy6bX7t7Rloj+J7Q/lQAHOjtV+WlxWFBeurdBrzWXGqnVHTEGiwcK+5EuW0eC/aBFGE2Ddj6PnT14orcbDEZN+PZPgyDnljuTFYiWEP7uAOSRVUY+ENUbW8FH2ssxVERvx3VynyCW2tvs0imUD8uYBbXMWuf993lka1Kb2H6tVN5lm6q+Zz87aR7AKVaYmsmVwa8JfK+wBhS1vcjUpab84L7Kv5au4C6xXq8jWkzb/cW6x88Q6CM6G3RJhdZYhBuNsTDOWVvJ36a1tf+tdgeO4IhfS8rrm1J3ncBYu+Z3rpwgJN3j/71GMtdDVnNlfBkeG6Famk1Oh2HrsILKP57urZJL2+7CFUMmvuMC6nBNog+tnTDxqbMkBDdodXgCtURwWwvrjIvsDTTZ40zOfmzDQ9BBKjkzlEnDNHA8GE293ihMzTJArA8yHGVJnPDRJePDC8KSr3vRS/dyujU62ROzHacLyPxeMYeAtacm/raacK6nnaWLlZUiPcAwQT5Z6w/lovOL4kNwBexQ4ax8Nrfe+LvZl1YJHEV86hPUkkdA/Gt0dYcJ9Goi4EDoUCI4GfiijmfsY1/FOg1dUh4js600vuxC5gsDvagsGf9km0aYHKCGSyQj4S5+zh0VbEjYMUyvJ3wNzUud/KsgXBELUQLesN4mI47xZPwsV54=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tBWUavKWDme3XmrsUihQznLQ2b2MUhtV22BM5cvUyZwXx0wXhGxMnX3W4CfZ?=
 =?us-ascii?Q?i+oToMTHcMF/gwQfOwHicFgMGQ9GPKDj/QR37IPmU1+YqZNSx5YMptYts5SP?=
 =?us-ascii?Q?MsxiF5RkbUslqmOzfZd2LNnfEDJCz5BJHfA7YTJcc1p5RTfHKICY2++KFhkS?=
 =?us-ascii?Q?FE0Bq7GxxSturYDupxy8ulg6Us85UpE7A+cqqc49WW2q4+cJv/K7QyvBuBCI?=
 =?us-ascii?Q?JBz2A19RUSw0ZgdZdRpJKtFnQywgCv2D1BPC8gxR2CAny97wBKnOkEdF2iiP?=
 =?us-ascii?Q?VfiAL7SlfFyCdrbhtYdE+apzLc0Bv8mWhrMvY24dp1LdMHDzWrX47/zG6PeC?=
 =?us-ascii?Q?2fJQ07DnEMhWAG3VfmAJte4qrqN3UBg9bwvvxUQhedhRs3T3NrNdlWn8U/DO?=
 =?us-ascii?Q?wO2aqASYBRqyMaXMH8VM/R42MugJfN+acqzXUgWvLdPQKPW7043ijuzBVEuv?=
 =?us-ascii?Q?tCjA1a+JnzxdSV3DbD6n6zZ74jeJMk+CB2yBA8HtgSI8W5XvKL0zQ4imkWwS?=
 =?us-ascii?Q?CGIrWHMztcHia0DXK2+BQm+0tf34CBnjTPTBAXf4qRAAvwgpayMF4UZfx06l?=
 =?us-ascii?Q?tPbUBeRhvArMRkUgxKaK1a5r9WnSmtOusTuUr74UWep/ehg4BUNuPJQmK0P/?=
 =?us-ascii?Q?lVug1lvuHG/Pt10o/Neipy/Ntvs9+Yx+sJWWGYBoFOPDGUBU6pspQ/rX+E1M?=
 =?us-ascii?Q?obIf4MFl7gmvvDhjXeqWcciJMw23f+1ov4kvkNJJUCd0JpxzB9ADOri1/ldt?=
 =?us-ascii?Q?YAn7YP+CRq/t4vvRBx5pjUWhEsR72BGqAixFvx/u29BpClSaynqcxkSDmMTP?=
 =?us-ascii?Q?PunC5wRVhGJoHv/ugFuNQ6smRNKSv6ARUQFl15XBJ94pnNf/B3/sUzaDYyfk?=
 =?us-ascii?Q?a+cBfsPFfRFh7TjBx7+aRU159zzsOkisMmMkoJ5yjKlcb9DgUWoUg59Zwg1W?=
 =?us-ascii?Q?62tEED6FqmibwvqQa9QrXP/LRtlZtUbADln0kJL7zXM9FpBVHidn9NxPBJXo?=
 =?us-ascii?Q?+g2OtVWQzjdcHbMopOXZDruxf2MM0s3Lx7lq0Zc2JE5jDqMOk0Me1y4sSRnZ?=
 =?us-ascii?Q?O6F0DW7VtXeqNkc58XGVUKJTmfWFcs1XbQndvL4GIto+/uglW1lvIIhu3ZQH?=
 =?us-ascii?Q?BrsVYRKL2pKH9f0D3Shde6q9Ow+TGPSVbAhHr0z+g0AlsM9tl2Ii9/IEJYYw?=
 =?us-ascii?Q?LhjCMrsZyVEK1PC7QdGQq2UNPj4sc1xvsSW3asgs1eF/Af+ywYuzT3XdDxSD?=
 =?us-ascii?Q?hheU7Ux0jmxsjOmq7fEWEw3+WxfBJh3TwTKhjM7MxSgNQ+Ovjhl+6O04ma+5?=
 =?us-ascii?Q?VzLPhuGppxK+ApARFCLzmVSSYpgp1nli411qDIdrfXXSaIzJMZta/14v52V6?=
 =?us-ascii?Q?rlyIrklIMiaAaq+a+/PhxnRbicX11COAfMY4rN5IWcb9JIhrr0wYpF3Mix9K?=
 =?us-ascii?Q?mJi3UyRKKN4LOzejG4jhVneNllqM9EdZU6lexMVBw978xa0cvNLceeugR1+8?=
 =?us-ascii?Q?8xkkBnHGqVkhYDqcmKgLkwx1ib+lh961Hs0U5YkKugZpJITT9xzeZaUfOUq5?=
 =?us-ascii?Q?MUprPrKNf6hwiGEKG4E2u+0jacDjrBKV1U7Nc6EwfoA0Io8DXOuFNwDf/Dh/?=
 =?us-ascii?Q?LcK2RW70sMrjHWIW7LMzTTfi3jAllO3kKnX5ymk/hPGltsLgmnxqANtnj3iw?=
 =?us-ascii?Q?Jb36ugqxH6+diCyIChTDI4Y8USaCyU+H/p2fEuFqZIju1g65?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63ce57b2-5d78-468e-9d2c-08df66733efe
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 12:48:47.7796
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0YnTJ8zYUm3HUaFBM7A5uzQ74bSRhFgBl24nPg63IFu8m95pfVajLZrBOAWad8B9x+OHUZbBZLcHIchv62XSLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7211

On Sat, Dec 19, 2026 at 06:39:38AM -0800, Jakub Kicinski wrote:
> Are you both objecting in principle or due to the high CVE count right
> now?

The timing is certainly bad, but I'm objecting to making a change of
this size without proper motivation. The reduction in size is not
significant and Fernando agreed that the number of CVEs does not justify
the change.

We are left with some hyperscalers that "liked the idea" and others that
"raised interest". Yet, after more than 5 months, the patches that
change the core code do not have a single review tag.

> The fact that we support IPV6=n but IPV4 is always there feels
> a little backwards in 2026.

IPv4 is still in widespread use in 2026. If we were to write a kernel
from scratch we would probably make it optional, but that's not the
case.

> Maybe we can set a timeline for revisiting the refactoring? Certainly
> doing this sort of reshuffle in the LTS release would be slightly
> helpful (so v7.9?)

Well, as you know, this would only help 7.9.y. Older LTS kernels (used
by many) would still be affected.

I don't mind revisiting this, but it should depend on users explaining
on the list why blocking IPv4 at runtime is not enough for them, and not
on a specific release.
