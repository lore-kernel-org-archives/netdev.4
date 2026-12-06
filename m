Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796558884;
	b=Khsr0mFbwWWuZ5T31GJUjpy9FH+3KAVC6uH+DaXtiRyd+9KxP/CkatEVSTnXwPyjNL17
	 /4b+faGp4G2n/OUyPiYekxErrfZJByTgZ34U2ZjKWMeOOROnevBFUtBIVFXLGRMH4VmBQ
	 XmMm4z0TZMcFOtBsE4+6B3tAxjflIKkynCbTN9t7Iu3uKs8yUItpTcqjr0/7euV0yC61T
	 suW+mtfQ+1DEtLbZUVHVUQFtSa5RGAYjk5bldsKR1RRLZaEUqRqnaL7NWIVfbux25Xf25
	 AXrlGR6ArwCS9KNOChhMGnSy2YH89YnHBSi8EpmhDAY3YIwawwghejS448l4I/HP8tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558884;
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
	bh=BFwfRpN52GGmcaFVsBw3phVKAWJMjSHoxxoXYYVDrSs=;
	b=hEtcU0OyQag1ICJLVrxsPjWCu/a9/WXcBicC5TaIhC5nWcyD5ALmffSI7JwHqSVf3qO9
	 Gy+cwCem/B9sNpMSke3f0eEHvd1XK99Scj0em0ansqTHwwpR7rnSRrojJY2IsyTJ+1zNl
	 yaeg7ybCi1L23VfIEnMXCHsg53sEQ5f91WiiprH44mY26+Y8xDhO4uP/FEuOwQenD4fLf
	 +waig6S+0CFOCgKV342L14au31XjmprVpgFZYt4SRdT+Dt2BB11EdOsji1ufiAZyH4Y86
	 hix1rHhIcIAusNtkzLkH2bC+6Kx3L/j8cA7la82Eu6WBLZCxz7hwS4PgUtHe8tPuhnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tS+Y0rlL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.8
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012008.outbound.protection.outlook.com [40.107.200.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5328606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 12:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5328606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tS+Y0rlL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Su+tI7ow/PPyL5RonzCQgL44eFInye9y4Ywn8j8loQWn45IjaeyGL2Ftv5J7tIpAWmmFiI9j8dneHl5rrF496z2Y6WpVsnmDgqfgHCMCj0ViSG0eICZSMWHdJXXzIi98ugcdkLEZX0xTExIkhNaLCV1MHQLKXtG2OVQLDh7Wm2DBka5KQFFCHyKDAhWC+DynrWIXuiaXHz2udR5k//qiEpblUkOyxPoZ5a8VrweokJk6Z+c0pfe903eiR0i9kHbpuP3u7rzVmP2O8w0ohGs4wkNMySc0Sg2bgc8BZhiWzyem5L+foLnO7OGikzZcVDwDA/FGiAnPKToCm36Dcj9nnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BFwfRpN52GGmcaFVsBw3phVKAWJMjSHoxxoXYYVDrSs=;
 b=UU38QAr11gS1CFF1LjxhFd8y1KsMJz1ymYAn/W9mUzH36zjitnnTyoxxDrrSjL3uBv6Zk86zT5xVEyM0TqTcHPWzqq4EN2j+xMX1e5tARjhQzWGNNUAwME+fjrHu0+qXCd8KyqFkjlsGutAdDzYXbVSOh2F1DC7wWO+E7aVDM1encYHVVnXw2x6iiaFgw9k2xjeWYFFvnDiatPRhBoB/HrX0y/GAXpFop4t4ZWmurgRFY9epf/lqEc1yzV2NQefSsYMoFNGq4lbMJWgQ1lTdZha65mydXwishdzoWzep4kQFxkRK1cDt+k/piLDhB77Kp2lFHqjMAWHYcKDLE2bbQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BFwfRpN52GGmcaFVsBw3phVKAWJMjSHoxxoXYYVDrSs=;
 b=tS+Y0rlL2hOep6YW6INTk5FSV5pslQoDxGNBxYVdPf1MS1XBMkmhbej5Kj00tHSluL68YR5Phj5gYlueNgivAqI+UlhNKfT/k0/8MMakki5r9nzR0xCDz4OtxGrCbt6KbUhfVZB6D/h1IH+1Jv4LmmO3nzt+i9GnkhSYprrfpUc5Xv5Re7RgFHyvo+eBRY2w3mWBmybGW/2NI0IDlOSAG02rD8K5Yi5bAUvI2X7I/2yvmCTXer0yv7lwUOCQM5GxycUtpSjzqUr2VeNiGKOeyjls92ejpFG2Ho43fXf8G+ioSASJZgENsIomYDU12+xk0nT685YooW1yZ2cBMAG6yw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CYXPR12MB9385.namprd12.prod.outlook.com (2603:10b6:930:e2::13)
 by DS6PR12MB324412.namprd12.prod.outlook.com (2603:10b6:8:498::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:07:58 +0000
Received: from CYXPR12MB9385.namprd12.prod.outlook.com
 ([fe80::f8b:8279:83a9:3591]) by CYXPR12MB9385.namprd12.prod.outlook.com
 ([fe80::f8b:8279:83a9:3591%3]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 12:07:58 +0000
Date: Sun, 6 Dec 2026 14:07:49 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: zhuorao yang <alex000young@gmail.com>
Cc: johan@kernel.org, dsahern@kernel.org, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] ipv6: reject permanent flag on temporary addresses
Message-ID: <20261206120749.GA12698@shredder>
References: <20261201122605.8080-1-alex000young@gmail.com>
 <69abf63fb4834193b3cea20ee57d2151@kernelpatch.local>
 <bf54add17e884aa5853605ca2d8ea6f7@kernelpatch.local>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bf54add17e884aa5853605ca2d8ea6f7@kernelpatch.local>
X-ClientProxiedBy: TL0P290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::17) To CYXPR12MB9385.namprd12.prod.outlook.com
 (2603:10b6:930:e2::13)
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
X-MS-TrafficTypeDiagnostic: CYXPR12MB9385:EE_|DS6PR12MB324412:EE_
X-MS-Office365-Filtering-Correlation-Id: b0d535d2-209f-4ab0-df1c-08df5391912c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HoNHlNsk1ZDcvVezO3mUkrZYu+GcoFgas+t3GmfpebDshhF60N20c31lKCwNyK5isOPJczz4RadSyKW2hjREgzZbxjb5SvDHI8d0cLlP0MBvhe9CjXZzoBJFBawWcgJANH8pUTYHjmV0njRJMaUUHnU2nOQXdJ/Q/IKolDb6Q2ay2vhFjci89XC5xRvWYOb103AR4dPENUSNMhy22sGfg9sEcVWVshcxq1hlfZxTqZ4iQfFAfdB48Q7dWKskFPQl/eOCCMHngFu6E81jP1XFAiLEKRT3IT0Ou7qn9lDzgI4OaSGZcLNer9yTEgdawmWuG8Aernn2ZlrFpIQEs9puSdgWlKQyvHfV3eXMS1+bM7DITREGG10cdhSCwIOvXiLHkk5baYR5ZcZ8V7bgjGsTXpJzDkQv5+N4MwZmb4s+uDUjKp5nvG8HxJrLSvhXkCDG1TgpjdTnR9oUPcl2SjppLe3RXBORwLun/C3NAMLOMYTByr1Fd4MvYwmC3KdvqjrQhT2lE81gpEs1n84K9HtkKUZU/AR1BdlKOfmJU02I8YLvaE29Br8mh0QlB+Yfsm9zC473AVhzlFqx6LXVVPiuZxwqoqRI9xW/Ztl5l1hHqncgVHnWv2hR1KzHyr0H3/L7MO/HlKZGimtevRWvdET5niDWndwxfF8oyr+Cf0dkclY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CYXPR12MB9385.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Tnsclo7Sbqv7LBRXLz4qUVolwHBK6q6uYfAtT2KXh6v7yRnvlQbRIB59VP7B?=
 =?us-ascii?Q?LH1aW/tUchCTotcXRAnBQAYGlW5N+sivaOpljYKYsMLrnDyd5IpLMiKs8mPF?=
 =?us-ascii?Q?PErm6AiT9tzu9ntCpYpfML/A8vdn3FwePyRPaaKFnXcAu/GhVnuwL/+w2lps?=
 =?us-ascii?Q?DkqFs2EyCCMx+hzfzf1qRO6DFny0BWqhLJGP061IfPuH81XAsptJI+LTht1q?=
 =?us-ascii?Q?1CVetGDqa3JtnHWunZefzVQ+8fCPGwv99NqFebD/eLw7nYkE1PFpi4rZt+Ix?=
 =?us-ascii?Q?BRCBBqOD/0Jwnj8X/L1oPFnxni4wkEW8ZxuY3b2yOdANtxVKYAmWT0EYqjgz?=
 =?us-ascii?Q?1ssZN8kKYQOHYSCSSL7UoUVkoxnKmTlowE4Z88v9XzKXr7p+5nizQgwUXSNb?=
 =?us-ascii?Q?0B8YkZyivZ+iSckjZoKX5kPZGUF7+nPU+L5g8YGxw3J7UjN/MbzNrhBbi53I?=
 =?us-ascii?Q?9Tik0JZ0S86RBEJtFolpgCECyYaY4WEuUdo1O7iTjxHOfHTurBkshHy9K+sw?=
 =?us-ascii?Q?OiwjZs/WCdx+25FjQjdbA3NElckRd8AxBf67wtPyvbUVVCVEJcQKoho9dwb1?=
 =?us-ascii?Q?rqw3VKEOKAeMSxikfb06S3MA3yE2jNAetWmZL1iVrl9GwyCBufGxjq3qkaCJ?=
 =?us-ascii?Q?J1RafJe62RHQLxnLOVIQ+I24hAVITLBEnHsZVf5U2/r/3vSompsI2POLyWuX?=
 =?us-ascii?Q?qxkKKrk4gm5D8H4AiHBP93Zyt8H2P1ExveLFbCFvyLZGLBK0Ypki28Ej0NGa?=
 =?us-ascii?Q?fvKWSr558nfsLJuAl8LSH5rI4EnCxFfNVhVz/XkxFhorIKFWeKkpBVd9c/ke?=
 =?us-ascii?Q?FMNl9M9MEYKrlP2DT7F5ci9SCaZYhHaAZ7tn6KVy0arpiYf0uaxVPtHjPLLa?=
 =?us-ascii?Q?Oa54MGV0L44i9/xfHRLB5uffWPcZrxNJVWQA1nbEIbR8zHMrNWivsBLjlAG7?=
 =?us-ascii?Q?Hx0m4s3veOPJjUIcZe00o3zbkDdrhoCDHPwnWbM9CuZqHnZKzNTav6ytwrl8?=
 =?us-ascii?Q?SybVZoAiszNWDXLtIBm4GaH/BZ0kh8t1x5GtPUi4DcZ3Wy22ycb7+keoAnFW?=
 =?us-ascii?Q?sNKdR1lje1RIgvjxWHSt/7yqZejCf/u/TQd2fh88x91mjNH3PUJnd5/jdy7C?=
 =?us-ascii?Q?3iIrvsIVy0PbaI+tykA305zHzfHhD/FAKLMv4QWCi3pHBExqlcDvzLXlxL7R?=
 =?us-ascii?Q?doWhkFVgjf64sTTfE/Wk72neWwfqSXAUKa3LavQErqc3R9JeKACMrJMad/qX?=
 =?us-ascii?Q?+GUzfja8jp8TCnlKI9rR1m7CRirTP3GKvaRlCEtQ7Y0D4wg3glGzPOnhvZwl?=
 =?us-ascii?Q?ROrZnL0ZJkS87ichwnHnAz+Ll+qP9b1QpUZmFQ+FJLXkSj8dLOaZyTNO40br?=
 =?us-ascii?Q?UyCqaJRgOUEofeLcUVGePqKE0ehYYNRnTsbW8xD6k/mJr/9FfueolljJ3MxV?=
 =?us-ascii?Q?Bq7IZpshxOHht1u6Plr1qwEaGDons3EVuhwVivYh9C3ts3HuRYXQYPfDRaQV?=
 =?us-ascii?Q?NpCsr68qd5F0vHOUI0hzmoIUJxDQQwKxyD1n+VkwwsEArbiKUT40fV9nujM5?=
 =?us-ascii?Q?vGGb9dv5UM+UNvIZrykrxAfsPu594ml8rPUgTuhlDLR5YqL12Y2wYsC1x68A?=
 =?us-ascii?Q?N0XFEj7ZH9vIUUSwuW7kNcm2q1N12Ft4ylkzyprZIYAfloT95/ZS1DSSyL3W?=
 =?us-ascii?Q?BZqgBhpXo/exyRAE2P1MPg6OmYJrNO2RoFRW4ymvlMFBadJe?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0d535d2-209f-4ab0-df1c-08df5391912c
X-MS-Exchange-CrossTenant-AuthSource: CYXPR12MB9385.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:07:58.3364
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BJxt+5zOsC6JJj4HzGvEtBYMCjcff163XsYvTvlhUSQTY7FME0p7+7mN0PJghxZs4h4rYXSlHeQZegW2ZFXwQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB324412

On Thu, Dec 03, 2026 at 06:27:22PM -0800, zhuorao yang wrote:
> Hi Johan,
> 
> Sorry for the mistake. v1 was already public, so v2 should have stayed in
> the same public thread and included Ido and the other maintainers. I
> incorrectly sent v2 only to the security address.
> 
> I am resending the v2 patch below and will keep all follow-ups on this
> thread with the original maintainers and lists Cc'd.

You need to post v2 as a new thread:

"The new version of patches should be posted as a separate thread, not
as a reply to the previous posting. Change log should include a link to
the previous posting (see Changes requested)."

https://docs.kernel.org/next/process/maintainer-netdev.html#resending-after-review

> Thanks,
> zhuorao yang
> 
> From db6f7539c0976c8199553890603d8bd39adc09e1 Mon Sep 17 00:00:00 2001
> From: zhuorao yang <alex000young@gmail.com>
> Date: Wed, 2 Dec 2026 15:02:22 +0800
> Subject: [PATCH net v2] ipv6: reject permanent flag on temporary addresses

Subject is no longer accurate. Use:

"ipv6: Do not mark temporary addresses as permanent"

Or something similar.

> 
> When userspace omits IFA_CACHEINFO, RTM_NEWADDR initially marks an
> address permanent.  A finite valid lifetime clears that flag before the
                    ^ remove the double spaces. Same in other places.

> address is modified.  inet6_addr_modify() clears the permanent bit on
> the existing address and then ORs the requested flags back, but leaves
> IFA_F_TEMPORARY set.  In the no-cacheinfo case this creates a temporary
> address with permanent semantics.

Not only in the "no-cacheinfo case", but also when the valid lifetime is
not finite.

> 
> If keep_addr_on_down is enabled, addrconf_ifdown() first removes the
> address from tempaddr_list and then preserves it because it is marked
> permanent.  A later RTM_DELADDR calls ipv6_del_addr(), which deletes the
> already poisoned tmp_list node:
> 
>   BUG: KASAN: maybe wild-memory-access in range
>   [0xdead000000000108-0xdead00000000010f]
>   Oops: general protection fault
>    ipv6_del_addr
>    inet6_addr_del
>    inet6_rtm_deladdr
> 
> Temporary addresses are never permanent.  Clear IFA_F_PERMANENT from
> the requested flags when modifying a temporary address so that the
> existing replace operation remains supported without creating an
> invalid flag combination.
> 
> Fixes: f1705ec197e7 ("net: ipv6: Make address flushing on ifdown optional")
> Signed-off-by: zhuorao yang <alex000young@gmail.com>
> ---

Missing a link to v1 and change log. See:

https://docs.kernel.org/next/process/maintainer-netdev.html#changes-requested

>  net/ipv6/addrconf.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
> index d9d13e78bf13..8d7c316f3eb2 100644
> --- a/net/ipv6/addrconf.c
> +++ b/net/ipv6/addrconf.c
> @@ -4928,6 +4928,10 @@ static int inet6_addr_modify(struct net *net, struct inet6_ifaddr *ifp,
>  	if (!(ifp->flags & IFA_F_TENTATIVE) || ifp->flags & IFA_F_DADFAILED)
>  		cfg->ifa_flags &= ~IFA_F_OPTIMISTIC;
>  
> +	/* Temporary addresses are never permanent */

Let's drop the comment given it's unnecessary.

> +	if (ifp->flags & IFA_F_TEMPORARY)
> +		cfg->ifa_flags &= ~IFA_F_PERMANENT;
> +
>  	if (cfg->peer_pfx &&
>  	    memcmp(&ifp->peer_addr, cfg->peer_pfx, sizeof(struct in6_addr))) {
>  		if (!ipv6_addr_any(&ifp->peer_addr))

pw-bot: cr
