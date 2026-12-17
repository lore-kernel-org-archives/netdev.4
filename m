Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495151;
	b=DwAkwMDkKyAdrvbMME+wGdJd1pXNGIO6Nz0IvaScyd4LJU7vddflnFq1h6owSRqeDGeL
	 Jb0tsLj9s2Msaa9JDGcB1kcAYGZTxvwZq2Czc+3eiTJ5KAqqPBXstKghks2rdfD75zlBk
	 DRVe/IsBESAXAJHPHQJRu1G75m/vd8IMTb7xVHY+xVFW/m4awXoPiLB6FaGro83Py85ET
	 h8PcBG5UGsBm5csvqCAXx7Lj+6hb7sUW05uh4P3drFTuTNX05KD3iNnG5towoXEltQmUi
	 d/m/P6YYN1eU97d/rloM84YEVII1rBRWKO2EQ+Fc3QIjIjw2e4bSwzFHuyxq1CjeCUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495151;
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
	bh=KQ1n+NozA4epV2PXncrH6iyMRHVisZgujWKsqv8azGk=;
	b=NuxUgOLSrn5PwnmGBmREJmIGUFP/Glw9LqwuFy1uQmkZEEqN/5KcbF8sXpGiU8jbXrsj
	 VusIt3ARtHezv4/ViccAnxOtpnlFXX2a5Lup2xvTQXxHnZjujGuNZtHyxC/1GZj9Q/77i
	 Ndq4hNdpittnUrEHycqaMA/TmB5DCc2AjfDfImmBXsPDjWyBCcmZMbnjVW7qYe2fooEt3
	 UuinZZjeHuynqyzRPjtJWDZdP6WvmM8NjT3BPmGfmo3P0peCTnHaRRpl7ikNQjzYaUh4T
	 sqJaAhBEJtaiFZgtFrn433hAue81shBRxLsyI9cylXMzcR80ApM+cSF2Ul/HriynrQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=plqTx6FV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.15
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012015.outbound.protection.outlook.com [52.101.53.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9966E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9966E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=plqTx6FV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L3dy6mckQx3sHDc1ABiKCHIAg+WhTP8ML628/GUQM1LNZNhUknnfVJWYRoUH4x1snUGn1Tayp0i+/UhAtBwp2GRXAqYCnqG51I+9OkyvJTqboBUsEJYRpnuZDAbwF/rKTAQgiA83j/utbFrTKPOojVgHFyrsODleZnMtIsJvNaMyY2roM4wff/IrYKQ/Atz8uCXEuRzJT0r7Wk3lVq0dXgt0Gs/73MIlV5f6PoEBCVDnHOdbrGgOZ3fOlucePqOfI0GM6TcnTGTekmHfrjgn+wTSNIx8ebolkfhw1JMKE+4mAIhXw0kAt0DLA6jgRoNpaFc8i53ZrBDo0S6y1rr8bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KQ1n+NozA4epV2PXncrH6iyMRHVisZgujWKsqv8azGk=;
 b=GL6iF5BthCJ3zDwbJzJc/3qD5Bz5KO7r3h314DvQDs7LLFXz/AhwMk5kOGGClICheEqs6Y9rKCZXKMIso87f/Vx9Yj4R2S9lD59CrV8/z4EEjellEML6pNv/e7oKICikkYdXsD/vLa3Oiw4LkUx+iICtY4poP0CPlqPK1WrnhGbPKZk6A/w02W2vjq8L4VZoO1fAXTxWI0DPipwqQ9flqowxOJ/DTSKFqyvdcdQIxBoW+ItYORQtslPNGeCXms+EfYRQUtTU5q+WVt4QQlsRGP9eZOuq0RURbCTnWZpRo7kgnGxe1b0GSUm+V0v1VgGR/cnqs8IU/qKrjWZeyYbTTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KQ1n+NozA4epV2PXncrH6iyMRHVisZgujWKsqv8azGk=;
 b=plqTx6FVE2spkBGGKV6bElVnfzR5MM2Fa6W0whCJPvAUMk8X6OUCHgCDJ3+fze/0uTdjOvTaWz4dv+6kP+LwMczWjFn5Gb+OhkJrmsQpH1+2ZDMYAXVFMzwddrLg8se1MvVGuj4jPKeBPfp89C107h7DVOpK5O6WR6jYagTUiGxA7CDY3J27aZGJoCWDe7gvoVsIH7QOhSA+HPhzDwO2zSiSRmMEOBfr7EsJuK6YZBzPNEIHviyDQHFdvW/HPG8hMKzkOPkBh0N6ma45//V6UyO20ZWhq851qGD3ifFG/tXWggcatT429znLP+kXA7BF3KpaMDUwLlfMq28pmL+COQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CYXPR12MB9385.namprd12.prod.outlook.com (2603:10b6:930:e2::13)
 by CH3PR12MB297944.namprd12.prod.outlook.com (2603:10b6:610:367::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 08:12:27 +0000
Received: from CYXPR12MB9385.namprd12.prod.outlook.com
 ([fe80::f8b:8279:83a9:3591]) by CYXPR12MB9385.namprd12.prod.outlook.com
 ([fe80::f8b:8279:83a9:3591%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:12:26 +0000
Date: Thu, 17 Dec 2026 10:12:16 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Eric Dumazet <edumazet@kernel.org>, jiayuan.chen@linux.dev
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>, Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [PATCH net 0/2] ipv6: fix races between route add and nexthop
 replace
Message-ID: <20261217081216.GA2361615@shredder>
References: <20261216194412.603152-1-edumazet@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216194412.603152-1-edumazet@kernel.org>
X-ClientProxiedBy: TL0P290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::16) To CYXPR12MB9385.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CYXPR12MB9385:EE_|CH3PR12MB297944:EE_
X-MS-Office365-Filtering-Correlation-Id: cee740fc-279e-47d1-6de3-08df5c157c9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|5023799004|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261022105027099003|261102123227099003|261021123027099003|261022075727099003|261026140227099003|261021121427099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	TLFUgIiTeMaAuMWUl87h/9jS/jLP1YANSbOadplqSIjzDuw7usUaqkzR7YZSUOm3d26EvWRTf+20Aqq/Hp9ROTg7P81T/hhtglbc/RSSyVu9jQA3oWY8FfZzNLWcrSMLpHIUj0FopP1aHZKfTwUv4w4QQxeFIQ2GYse8a3b7LbhJBPvnA5i9DUwTAR15HShUEAqdfi7EsmmgboXTV8lU3NNYK8bJf1D5yMKDqNOA5Qumq4oRW90Kh3fl5kYhaiXdUbzkiYXPndg4jJt6nN0LxpDRMx53i958D08k4yvvTms9h2+LcnXoHl9kLhEChQonF9VhLbv2SeYoBW7bIajMhkcqNbzp0QKkn/m4PtyXMUkctUpSAw6xm4Nti+/Z/gHEX4rnqsyxwBmB0KTnYKHC3ZwiPAGK910rvGU+Ce9W36jm4LcoHamwps3sDFUrObE5EeA3G3fIsQfS8Ri0dhQDXWyY9f6WEGCUITupxM4GnRSlthxoYasjwADp2/4Ns6vARiztxRc4oQ5dbeqy0c3dWZ3EcwsMZD3mYcwGVQOqF8fUOPSPXxs4e+buhg0u/oho6Xcyx+CbaaW+9HqSmrz60SrGYOromvmbN5q1WWDT592mCoWoHDKAReRhpZeG+HFzXDj9VqFGItaRFYhdxAyVU21kRsL/WGbj2nhhFsU6uH8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CYXPR12MB9385.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026140227099003)(261021121427099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EBHkJLOzU2YB6HmCdZkXIdK50OJZER38TyB/QhRnIxiKBdixnGyDH2SbuMiQ?=
 =?us-ascii?Q?RV4O4tWcR7oTtWZaO3kIHFqaT0NDvWDQPK4zp7veiQUnLPkSidO88ygmLkgQ?=
 =?us-ascii?Q?4EdRQwfcZIxUIV/bN1gE7dvM89fOnP7luqfENvZWnPjq0rwzOxTz90/43wLh?=
 =?us-ascii?Q?uh8zmTyU/sUWzlOxoqIxhNYIPuFZZjUYh/TCpTTbr2MraRW5iKaPMEFDGjKC?=
 =?us-ascii?Q?ElC0LTLCG9HQcxQLTgFLNlLooR2H27S69TlI5A6WyhqbCLHBb3EQFlkXJK4V?=
 =?us-ascii?Q?FfuKzW0Oyz7V4jeZhNvUtsQ6XzXCzY2Ti7zkp3FMgYjIshEDCuKIWBGC79hB?=
 =?us-ascii?Q?O14ot6+CQgxPf7iayvkjovIyQj6uVcjN9CpXCguaTAMoL9lHjKLpfoGZAMRJ?=
 =?us-ascii?Q?ejZbBQcVwQwuovX9TbDkDaxSlmi7hY7xej4VDzS2+8m8hxmNzppZcr8CnobC?=
 =?us-ascii?Q?P/kEcmfDYMz+vPSHor5Viypc9LRdvvGEMKg/4fotoC64vaa4Qb63oaoRuJac?=
 =?us-ascii?Q?XHmbV8N8Nt0V9bX/RoGaF8pNPryqYeIn/P3o8LlaEmVxLLo3UkiAcjYVZc2f?=
 =?us-ascii?Q?ceAt0oG+eNX81ARYiBcLRYJw3k54RnlNn2f01hXjt7LiaL43MrLuAE/uGs7P?=
 =?us-ascii?Q?eC7xGeGMkL1HxcbOQMeek+09Ne7qkjCeA2Os/uHFkgbZiSgEqaHMpDnvNG6I?=
 =?us-ascii?Q?JxB7sJGvS5SuhaRnNyQ0J1EbSiBzwpfHXRwwaitaCGOfzoI9fWn643hAmMzT?=
 =?us-ascii?Q?PpUTOkMv0vxs1+5JTNhHsjajMIQFaxIARz30IEff7Mr0mN19EYTN4jB8QYw7?=
 =?us-ascii?Q?e41tObQXgxJlRgIxLiiUX4b2pxlX73ESAttcVmk6jijMp/ko+6NjSFJ9O54a?=
 =?us-ascii?Q?Lco+M0laNc8Z5bTsH/ymJ7scgkPFvFx4sySqF81ofXJUfsXoWIEGfYG7n/CJ?=
 =?us-ascii?Q?J/nGqYYqk88DFoeGMvQwAHLDFxVEWz3Vp+4PO6MgDI3Iwe25L5AeMJS7yKkh?=
 =?us-ascii?Q?+NVgG9CPic490Rkrw9RIGHy5cJDxd6iHiZo1hoM7YXKrSX1keN/PjN++zJJU?=
 =?us-ascii?Q?5kdt+HasT48e7LuzRJhu0NYcM2ACCG/og+DFDouyfCamFj2Pzj0K337O9axZ?=
 =?us-ascii?Q?LT4qvDiyTE18eV/s5mx1vZ3DSjayA6rSRq4O1F3RUcXZbbarjnzCBSGh+oQq?=
 =?us-ascii?Q?5sJmihVLr3QVdmnXH3oekY1NHm1jnoF+SPzRrU9AfhOlALMkQDNfZVxanmKr?=
 =?us-ascii?Q?FHqGe2yPGbo+T9t0QbhcTHyC4f9Zrb4z6v7KGnslrOql/imN/spv5aEt1Tw4?=
 =?us-ascii?Q?UEtjhjnBrZIyE4h5xM7SThFazeOXhrszk9Vt19i9fmOattwS+WZA/FD//Flk?=
 =?us-ascii?Q?TNsuQAZz/J8wKjiaXPUtufFyvH8B57MsdySWCPhm4wmhOIq2Ckvds0K3FdTR?=
 =?us-ascii?Q?hsN4IEF/TrP1xhJwHRhBOQfz2CyDkwEUy4bnRgX70Dy+d9hrkUpQDSEarvcm?=
 =?us-ascii?Q?yXW9Q0QpP+kPVcszEb3WYPM9tYIjhR1edjnOTHZvDbAxuunllQPgnCwTLR1x?=
 =?us-ascii?Q?xfwkVHn+J/3REi8s5ph9rHadag/fULsEJOsgzzbKxenuki534nHcVZHKyKLN?=
 =?us-ascii?Q?JwPP4zecptzAiZ0ajbrmJL07Eu0OU3lnORZW6DpVU1ZtvkQsEHWj7fuxbDYk?=
 =?us-ascii?Q?qxVGTZwOy7iz+wdUWYlM87AhwlioEl+H9htNcwaUJov0cd5U?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cee740fc-279e-47d1-6de3-08df5c157c9a
X-MS-Exchange-CrossTenant-AuthSource: CYXPR12MB9385.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:12:26.7140
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X6IEz1HwlLmoWuaOv65DaDo3WF7gOmJ8l7D/bJ6yVavCANPshCxk27MRLvULqG4cnkTudozsHE48Rw9YEkjdrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB297944

+ Jiayuan

On Wed, Dec 16, 2026 at 08:44:10PM +0100, Eric Dumazet wrote:
> Since IPv6 route additions no longer hold RTNL, a nexthop can be
> replaced while an IPv6 route using it is being added. If the new
> nexthop is IPv4, the route can end up linked to it, and the first
> attempt to dump or notify the route dereferences a NULL fib6_nh.
> 
> Patch 1 fixes the race between the nexthop checks and the route
> insertion, as reported by Manas. The reproducer runs as an unprivileged
> user in a new user and network namespace.
> 
> Patch 2 fixes the RTA_PREFSRC validation in ip6_route_info_create_nh(),
> which can also see a NULL fib6_nh, and used the fib6_nh after
> rcu_read_unlock(). This one was found by an AI coding assistant while
> working on the first issue, and was not triggered.
> 
> Patch 2 relies on patch 1 to reject routes using a nexthop that
> became unsuitable for IPv6.
> 
> Eric Dumazet (2):
>   nexthop: fix race between nexthop replace and IPv6 route add
>   ipv6: fix nexthop race in ip6_route_info_create_nh() prefsrc check
> 
>  include/net/nexthop.h |  3 ++-
>  net/ipv4/nexthop.c    | 43 +++++++++++++++++++++++++++++++++----------
>  net/ipv6/ip6_fib.c    | 24 ++++++++++++++++++++----
>  net/ipv6/route.c      | 19 +++++++++++++------
>  4 files changed, 68 insertions(+), 21 deletions(-)

Eric, thanks for the fixes. There are already patches from Jiayuan for
these problems (and also RTM_DELROUTE racing with RTM_NEWNEXTHOP):

https://lore.kernel.org/netdev/20261215074219.196856-1-jiayuan.chen@linux.dev/

My preference is to reinstate RTNL for IPv6 RTM_NEWROUTE when it carries
a nexthop ID. Both IPv4 and the nexthop code run under RTNL, yet we keep
making the nexthop code more complex for the sole benefit of IPv6:

https://lore.kernel.org/netdev/20261216163112.GA2149125@shredder/

I tested [a] + [b] from my reply above against the reproducer from
Manas. It crashes net/main within a second, but with [a] + [b] it
completes all 30000 iterations without issues.
