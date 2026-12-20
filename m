Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783582;
	b=WXM3gtLdx00Pr3Aw/GEUAH/ryN55+RLpb2MHKoYJuxkDpcY3u1O+43B1hmf1JFPL+ArK
	 nuGXAioZU5DRp9fxvrzRVU2gSXnN8DH7fTUMmfz5VBvke0IxOPq5m8miYH8r9xEZlj6MF
	 2daQ3YuG8ZL9FTibkgZYuNzorqAm4rsyZE1WRtd+h3wCkJJpbIzqOPxcIYgiElrHtSDZn
	 LddsvHE7GStAuojC4KMrnq808eTR+wDuAUEojbbnLRWE5GVhmitjwD6LHxbfawAKMEIrk
	 XP7aOsA+aQroynKAGF+8kvxuR3KEfTUayTf7nGEHs8GJhk0b0jL0CXQIHywDRamDHfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783582;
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
	bh=3oFgIjUauiJRI/d9h4BH6bxshtpo+wTI/avuMvJVe6M=;
	b=Fj5ukifxRjgkK2f7DnKrxISjCcSC/mzUJajoBFwjFdpJ8mR/cw2pAENSPYxRpw0AuwwA
	 dJKbXgafYoXAaUaPuiySMgmC+WGWe4dm1CdcedCjA9J9UtjvlyMstYXVb2DwY/UjWPyRA
	 Nd34xF0+Cj2GiB7+w3d/xyWvDDz8YY7yDLsYhUgU1qD5l8tyGURUr6V1YDXS3WMqw5juj
	 hsNNr7kpKeOmqJmv7Nohn+TF/kPFNEtfuP/zzA9R/hpZZJ1RPA/zGvqAVNG0sDonHeNu4
	 vk87coOuehQTWyn8Mk/gUA/HjOIz66XYN11xKRaM04GlTW79MHbLKuivtj/K8HUwPnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A6k0iSjr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.12
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011012.outbound.protection.outlook.com [40.107.208.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DD6606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A6k0iSjr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fom+qZ0CURibZKQJzOLD26yGJk4ykjsadFEUGJNFaKFUHhM7+2M1H2eR98iDLUC1KHrkYU2atwY6GmKBmhMp5RKroS3tnTMan3kUt58h0eRIcamnXDlYyPz7gCmOf2Cht1YPewlzRx2A+qNyl8tI/lSFWVsmWp3OopB5BuD1h4rIq/Z4Nw0ycXg40w95TqTeGTdEtOxXEAYb32jp05uUdJWj1LW/B6cazZOkyI+YL02p6VxVQXwaM0BQJbNK/Q3rdf3TBtJdVeNVaGzO55rq6bNB1VmUb1w+891rbLLMvWln7+Sil0oQldNaL8k9ZRVgrMbHZpm0Vr5jTlkDM3pHTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3oFgIjUauiJRI/d9h4BH6bxshtpo+wTI/avuMvJVe6M=;
 b=QIXyHAcDpnmagreNxaTgopy5oMz7F4slQkNmj/d/pXNooSoniAoIE9P31hcejlVg6HT5H2+gqLZnOK04DlDal5NZ5+zuHFA2ohxwJCFK01ILWUJbn/g5hrXgPV7sWJFJtRuAKQX4TIgVPb46hBErJTtxzf34c1F6nw/MxlWRJTHk4jpYRlqthaxdn8T4bvVu+jxWBCNCbLLtGwEfUYOxytB+LkFMd3ptCwqdGI/X+342+zwiJ8njKCrvaImMZll7lr+2c/OdfcaD11HD8a14atp14LEW4mMh2VKqAHR9nUge5wxLXNw2VxYKfPN1kkno8yAkISbIIsDiNiR/Ew/uHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3oFgIjUauiJRI/d9h4BH6bxshtpo+wTI/avuMvJVe6M=;
 b=A6k0iSjrmEKPGZGF4eBtSnORQEVO8axdTm7IVvJ9QfbyiV8OGLLXlQ6pNsP5//+oSIEQg6E5OiqHQ21D9fWr3JrEzIr4/5YmMl0kqM0U7g756aIzeOc7SGq+ZyD0O8naMdEQNP61wfUVdq+78NptZ3h2jknvpS+rlKIjigCKrRKB7+pbVwVmO3cNKcY3rf7kw155nQzKJuNSHSkiYLF22PbZ5dQ18XK/ufugFPj11H98UsBJVJL1RA3MJzqBx14bpxbJ7BL5nxCh4OEwjOVBqIifpshBgjHMsmh2B0Mp8aPUikTElQ/IrQRHC9ja2IWznXAmpe8MJoTotK3rSyC8ZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MN2PR12MB4390.namprd12.prod.outlook.com (2603:10b6:208:26e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sun, 20 Dec
 2026 16:19:37 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0731.009; Sun, 20 Dec 2026
 16:19:37 +0000
Date: Sun, 20 Dec 2026 18:19:28 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [PATCH net v2 1/2] ipv6: fix IPv6 route being linked to an IPv4
 nexthop
Message-ID: <20261220161928.GA473753@shredder>
References: <20261220010018.162455-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220010018.162455-1-jiayuan.chen@linux.dev>
X-ClientProxiedBy: TLZP290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::11) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MN2PR12MB4390:EE_
X-MS-Office365-Filtering-Correlation-Id: b7c9df09-d3d8-4e57-8586-08df5eb50a80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|261021123027099003|261021121427099003|261009223027099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	JugNg82ouZJXVG5oCWWrC2CAt6NDCS1Gn0kTDQm8DOkWu0/dJIG6dPnzrzANkKqwz/Lf6JF18LghynOPCPN7oPeYNFGisUNp41/ET85t48RcWC2CRmTxVKGgVnv8HlOIUrP7wYO0drJ39boruV9R6Tpsctioz6YPDTN9oL+iApJkvIxmyRgNJ89n35yJJZnh3TQudU6uCl9xzK51Q6qLGzSt+juBSuFN75TVXf5zD/FLKEhVjnLyPMxJ096qECjfe+8N/igOXIoOuq+ZL7JX3aDxBvxIgNZc5DoqLK4HFjwgDjXv40F9Ukmr4KxIq7JArtrbCapkEJaqCAZKpn+uTBMWKWCStF52l2YDTFPpvgrDInVU6IDmxHbXZnNf5asLeaLsORzdlE/G+ezgHcaAJyfsrMAbMxRYFxBlmR5rUvmYWbPRZR7qyV3wFuY4ieqELo0+A+7RB9ELHFsvuW5zCJaTFjI7ltZ/ZDX+CqbX5ZOtswBL4w7S4/mX9WuOg1kcxqKu+CRk17tRSrKSmV/NnAgSQ75RqEfa8o7NQOdQ4AEvy3V/lDlGPU6awYYOO/PIgv/kQgl9Loo2+oPv5YM0zDlmNAN7ULHKbZsAHAdurTcWOV7wf7XmwSTtXYEGGGY317F6EXcKCNhHnmhiYDjVd1QnPMlf+WvPKQY8gXM4iMU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6tGMlg58oEZlQdD61nmLO0chr/S5/r3b6M+1EnLZsJApWPfgNsoHkkW4vptK?=
 =?us-ascii?Q?4q9e5q/+tLT2zi9wTN1nlrlpEPg/4t+07P0J5D5j/XhVjEslpfRRqU+v0jPu?=
 =?us-ascii?Q?U2hV9UtaWvYPuLqy7SkH+9UofutRFWNUF21r9Fh4EJtlllbESLwiRNK4FBL2?=
 =?us-ascii?Q?p9mXRFXpaCMmsiZ+yjJN7f1TDVUYhYKKS6b8uZKyF8l0ZuN+uUHSawB/PgN9?=
 =?us-ascii?Q?nkeyayEywTjhcaV1pa2EL4ud7DWYUjb8mVzuPxTwnHbcL9tqrDw2zjawMqS9?=
 =?us-ascii?Q?TYWfwpxR0o1l7/5o4A/3hflpv6QdqubM8Nr5x8AD1o6cw8z2+w47rJSqPno5?=
 =?us-ascii?Q?nKSip1DFdU5UWmdAXrpJa8n6FGYpuuyvKAjM1IFJ7a9EhxU8ZoVpeSTebian?=
 =?us-ascii?Q?R7IqKZKyvnhlo1qwrgepXa9apIBsCXOXwoSftTvniP6ao3fiukGUqi7FYugy?=
 =?us-ascii?Q?unrsi34nFP56nAPk4gDLf31eKKQ0QF/Ra9w5hU02xc5sZj9qnMOzmcKDULr0?=
 =?us-ascii?Q?yAXWUzfAm4ve0Pf+lS/KwNg9+btEmh0Jw5/z/E9oTbTo5RKBkRBtm3TV7dGi?=
 =?us-ascii?Q?xkN1Q2h9BpqegsRAQx/k7HHRhbqxlsthCMjKTsaa06r4lDn+kAAgaeSE77w0?=
 =?us-ascii?Q?QUJ0ELTou7JBceT62Bs+nR6HqgRP/8iIqo+C1ucAchilMRqUl7JnoVZCuzzh?=
 =?us-ascii?Q?Mqaq01jF1iSWRgxy2bEiK2S3xmQuYrJdBUDAyn7HPi9q44S3IbTxBePqHUd9?=
 =?us-ascii?Q?FlUAAIpEz+iUfOU0FHu9vtcFJxJ8Bsuklc75eLRrfqxKBJa6bP5EUaZ+pYBo?=
 =?us-ascii?Q?0WLMdRJlkAelR9Fnermie3fF0lKvEBy/Jnvzt+8b62YSba8QQqCGalfvW5Je?=
 =?us-ascii?Q?VIWsVS17hGGJsUc+mXeVK8oQSf+teNYd3f8c1klaYJQEI3bOPyQxoK3J10Ex?=
 =?us-ascii?Q?pI3F5SCs6sTHy1XMcz/pukHn2LGdq0wFhscuY/Xizys8VebO02jFcX1CAvoe?=
 =?us-ascii?Q?t1stl405pjO2os2lDXNbaB1vb9+GbArrtls4kKS02e4QwI+EAQBXiwv5INm+?=
 =?us-ascii?Q?IVsTRxBnr0ecZDVh/K3AH/Cd68TboHK22fPysgKneaiOxO6wIR2jF+M72RkO?=
 =?us-ascii?Q?iq7NmyECyknBhLRn11YTpGjI8JhP4y5Qyqso8Zi7kZi5gqHoAGvw+Q4BeIp1?=
 =?us-ascii?Q?zEwzYtyyVnwEq5/QOpH0DKc4MNtntBLT6ZEYBZAZfBOigedMrFBi+C2ROQGo?=
 =?us-ascii?Q?nz825yTH7c2qzpvSAfNoat68jWiuh8DejQeYMH5DO/dhQrbjfn2xhN7/z56a?=
 =?us-ascii?Q?Qjo6ZategpS28Hbwue5NZ7ZHG5rd51wWpzFwpa+PGpMbSyxo3L3kkEOhr165?=
 =?us-ascii?Q?Ts7uAiUXbg+POS40GmyWIHjX1VJHVXC7Dhuq41o5zJEivbxinVJGKiJXQY4C?=
 =?us-ascii?Q?nCnR+ef9pMdp82Xgbc0Nsp07DmwSTFvHGYiopL7xBQZEVsC8y9fheHsNGaHf?=
 =?us-ascii?Q?6P9WBqQ+gl0w44hvhc3gpctij40sXzzAYzuJ2Y2UZick7a1kSLNf8DJfVaJB?=
 =?us-ascii?Q?qzrjbFwhOTbrIag/uLXLGvkbHpVziTcJT0MDY+5Fiu1IlUpq0PKbOkVRU7Ki?=
 =?us-ascii?Q?UCi0YGuRU8tyQ2N9wNFNecWoe7CQLFqjDmIF/dAPgMmgJZDnyVTJ4e6lY3Wx?=
 =?us-ascii?Q?FUUZNIVvokDHAuZ5wwBHAau06/aVdNAvRxWsqkj3y+PrZHFK?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7c9df09-d3d8-4e57-8586-08df5eb50a80
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 16:19:36.9449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kJP7xq5pp+OkZMlPF7hczNzoH7N20KIXa7NZ8kHNjFdlgfTQSyK5YHkPUcT3d10FK/6GZNJZVj1mr5nE5MFdaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4390

On Sun, Dec 20, 2026 at 09:00:15AM +0800, Jiayuan Chen wrote:
> syzbot reported crashes consistent with this race [1] [2].
> 
> Since RTM_NEWROUTE does not hold RTNL anymore, a nexthop can be replaced
> with an IPv4 one after the route checked it and before the route is
> linked to it:
> 
>   CPU0 (RTM_NEWROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)
> 
>   ip6_route_info_create_nh()
>     fib6_check_nexthop(nh) // IPv6
>     rt->nh = nh
>                                       rtnl_net_lock()
>                                       replace_nexthop()
>                                         fib6_check_nh_list()
>                                           // old->f6i_list is empty
>                                         replace_nexthop_single()
>                                           old->nh_info = newi // IPv4
>                                       rtnl_net_unlock()
>   fib6_add_rt2node_nh()
>     list_add(&rt->nh_list, &nh->f6i_list)
> 
> The IPv6 route then points at an IPv4 nexthop, and a later lookup calls
> nexthop_fib6_nh() which returns NULL, leading to a NULL deref.
> 
> nexthop replace runs under RTNL. Take RTNL too when adding an IPv6 route
> with a nexthop id, so the two are serialized: either replace sees the
> route in f6i_list and is rejected, or the route sees the replaced
> nexthop and is rejected.
> 
> Routes without a nexthop id stay lockless.
> 
> [1] https://syzkaller.appspot.com/bug?id=e17283eb2f8dcf3dd9b47fe6f67a95f71faadad0
> [2] https://syzkaller.appspot.com/bug?id=fe3672b290333aced7f4fbf0d3af5dbe7a933878
> 
> Fixes: 169fd62799e8 ("ipv6: Get rid of RTNL for SIOCADDRT and RTM_NEWROUTE.")
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
> v1: https://lore.kernel.org/netdev/20261215074219.196856-1-jiayuan.chen@linux.dev/
> 
> v2: reinstate RTNL for routes with a nexthop id instead of the no_v6 flag;
>     drop the second patch, no longer needed.
> ---
>  net/ipv6/route.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 795a449f57b8..2c6a06968be3 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -5713,6 +5713,7 @@ static int inet6_rtm_delroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>  static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>  			      struct netlink_ext_ack *extack)
>  {
> +	struct net *net = sock_net(skb->sk);
>  	struct fib6_config cfg;
>  	int err;
>  
> @@ -5725,8 +5726,19 @@ static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
>  
>  	if (cfg.fc_mp)
>  		return ip6_route_multipath_add(&cfg, extack);
> -	else
> +
> +	if (!cfg.fc_nh_id)
>  		return ip6_route_add(&cfg, GFP_KERNEL, extack);
> +
> +	/* A nexthop can be replaced from IPv6 to IPv4 without RTNL. The
> +	 * replace side takes RTNL, so take it here too to not link an IPv6
> +	 * route to a nexthop that is becoming IPv4.
> +	 */

This comment is not accurate: nexthop replace runs under RTNL, it's the
IPv6 route add that doesn't. Please drop it, the commit message already
explains why RTNL is taken here.

With the comment removed:

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

> +	rtnl_net_lock(net);
> +	err = ip6_route_add(&cfg, GFP_KERNEL, extack);
> +	rtnl_net_unlock(net);
> +
> +	return err;
>  }
>  
>  /* add the overhead of this fib6_nh to nexthop_len */
> -- 
> 2.43.0
> 
