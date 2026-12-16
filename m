Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438698;
	b=YVUBxnGEE/6pCHqH9TTd924nPhEuEqO2/7a/Eru+xrYkUAnXsOTQyChgSLw4hP2W+Fdo
	 en12Kwhhw62Gv6Am7Cq9G70zLfzllG5u+4VuOB9XEcsXMjSq/sgFJ1xY3m1ervVZB+qR6
	 3E5InM5VYKsTFEkrUAS20gfxZra1aTJyl2qguFWsQR/MI9miZW/ebf6m6voYG36Bu/mKW
	 Iw0xdZY2U2XcDDvJyGjjbkVIlHriZrLPg9ul+9BDRtmmuveJjQNUskVmpzKoHPa6de1pS
	 t6O0gBXoIwPHnyaySXYhBfh6lR8JlMLQgb5hjAo/zLGt8QOCq+OFvv7/flWhUPMYAkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438698;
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
	bh=+DMKE8JkYqpozaMWOmE/6JY5BTjJXYNnOFrxfuW1mzI=;
	b=jLmg//+QdbPViQaO/IZx1D6ijdMw4d3B/il2Ry+djkWfrgKxTHVL86cvy2Io4aA0+WLc
	 08ZvjKeCJr9huAyLMxXnxbBiq1FFhKHNlHpgB9qxsVS4R0NB0YuYxWmrdtaTJe5BN2tao
	 vHJV9YEU9HTlWmWiXpjOyGWFFeb34flSiNwAIGs6yx4pzeVy6Cy46h4UNb2bl2vGL8Zcw
	 G1eM1sybnHRtEktVtsE1nP/t+IRK4VggYv8PzLp3ZyV2g7bWvpfb2CVi1G9sOytubhRf6
	 ipVL02KTZjfTW7T/OeCWERUgFseOad1LuAPQFL4Ok7J0UQLZ9vG55VGEpkRXLnM6VOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TnMUa74V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.68
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013068.outbound.protection.outlook.com [40.93.201.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF3D606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TnMUa74V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wgmusfsyN1IVg1zpNMOE0K0UnI1Q+PILPkLAWdj6YJbcxKJwSEZNtNZfcPFmpeJAtpMMqu6eUIPmv6UA6U7jVi2ofM/ELid3hwwNrHd+pRUQeurdDHJ72Jz9uFq42ys8MqXbmJcoSoNCM36RV9dWpiAhzymdFy1RIwpVyqB9EzlrKErefIjbNjmmuGR5PwFcgp56zLh1rWEcxPBkuzgfv5Ctkeved/VP3+2Qt0tL4eTjaWf99jbYLJsbppQZ9a6sswE+V87Jd7rXKt6g7cEl6SP4W89cfA21XNvDiNyl8b9H1v5hxzMij293wxZoVZLzITaOu3ud6R8vTVA6o9mfAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+DMKE8JkYqpozaMWOmE/6JY5BTjJXYNnOFrxfuW1mzI=;
 b=lb3TmeDgvzXRjPall7iv7EHtziY5BIbYprXkt6kdQwCEo1yOAFeOkg2buOhfYDgPO59GTblXAjKf6ImtTiHBDqwtncFGzD69INLPjzQDKKjGkxo54hO+QexFpT5FuKAyBDorzYKmT+vbVwAtqGKjH8prHR7rIuT+GtuNmbLtmhcvsoa/hA2FA8JwnUSr9FANoEc2cWEhE7eAaue6U3f+YHB5bioux+ySsu6yD3tej+/U4GbPtxup3WfMmca8QtJGHE0uA7T0h9AP1zgzEoajV7S2Nug9H3Ak4nPgPpE0Q2Lyt6Qnul5eF1J1zxCFcqWkL7NgZlTrk2/rO5j+VvWSsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+DMKE8JkYqpozaMWOmE/6JY5BTjJXYNnOFrxfuW1mzI=;
 b=TnMUa74Vgj+87eix3bcED2510M47UL9QKHJmy2SP6IyC+5rfx3mDYLrNINUrhO2s5aP58U8DGyRVgGfJhKTWdPgaJlP32N5PH4VwKhZ2/9wmVtUhkXWdeFxAnAhJ2LIUuTx6WY7t9dGjcukGhlvDD91mM4tvvzeMCnwEygJ2QwnPvXOzcv2Hlwos39EFyR86v/at6EcptW9/rudm5sOWJORoC923mwsdVUybCqIgkD4YAr2fHLgG7/yZ05lCV2Ok4+mNyyRfSAvBwTe15LpJglpIKgeHXXOm7qUaZE8IVtumFfKy6mrghIDZi9h88fWO19+HrqS7QPFXMJ7/VXA5QQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by IA0PR12MB9045.namprd12.prod.outlook.com (2603:10b6:208:406::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 16:31:24 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 16:31:21 +0000
Date: Wed, 16 Dec 2026 18:31:12 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>, razor@blackwall.org,
	kuniyu@google.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [PATCH net v1 1/2] ipv6: fix IPv6 route being linked to an IPv4
 nexthop
Message-ID: <20261216163112.GA2149125@shredder>
References: <20261215074219.196856-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215074219.196856-1-jiayuan.chen@linux.dev>
X-ClientProxiedBy: TL2P290CA0030.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::16) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|IA0PR12MB9045:EE_
X-MS-Office365-Filtering-Correlation-Id: eef01684-0de1-46b7-bbb9-08df5b9204e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|7416014|366016|10067099003|261022105027099003|261102123227099003|261021121427099003|261028144727099003|261009223027099003|261022075727099003|261021123027099003|261026140227099003|261026121527099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	wixvefahxqx9kpBordI5QCl8NXkzhQBVDXlERi7d58eCDskwdhExgmvrN8v2z/wpCPzTNDHaj3atS0nRdsBhiAuLk7VFHUsnmnUEG5frSomuNQfeMzl2M97DYjenNOulkDL93en2TjQCku2tIlV05I0j+M5aoBiRvOUmcWhk8bSUA/0EIwlovnpqtyyY7bHqw5JPxrMc/Cu0fgUeysZ9bor5csS8pdNsmUkZGvlCxxqJp6zdhY36hwylT8+oZxOR745e6/0x2NH8pwNkE6AWs4HwYGVgRIEtOwAjxeENU0UWtFmXk92c9snDFO+s0OPQDMM2aummCpu+Ca8LNr0AnMcb4R6jpc+9X8X8o0Oc0dplg1kllS1BoRJ+j4+ykFYUlqXnuS8kvF6KZ6lZMI8M+ZkADFHUhW/Yir8LiYlCYdTf5ujRCDFucwz/Ag5TBmDa0uN0ah372+kR5wUugzgB5M1sxbq4aWIiY5XZFpJuXmCiu7P7+SJvs2lf7ugc8xNG/HENscj295wk3tbWSNiru5R+Pm+MV0Vwg58GfCxXPmjPjyy+62ZKSEGNVEpLGu7MrKQL022WnXfpldkGep7WRqljg/Zi8+yuMaF0qRkUa677yXMMzpBKia063qD6NSKr19pGDX+CF72H5fyr9E7qTFZe2x9OUsqWdWlTobbYrQs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(7416014)(366016)(10067099003)(261022105027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261009223027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f9kdLZQQK289hgYsZTCKrM7wAJkUOFqW4aQQljBtnt6GtXgncWsrGp/6HXsb?=
 =?us-ascii?Q?ftH7w9Qjo7sLtkkWXhfuZrL2VBBeuAnnZhGs1Wy2gl9eOol9M87NJmYQCfWu?=
 =?us-ascii?Q?+foMlbyjMOAGIDBedajg9WELNqsM5p6hEbYThuYnok27W2KK88t//dm8Kh2F?=
 =?us-ascii?Q?LoR6r0OkaUv/z891rn2O29GFLj6VeGrmrg7ToYmofb349EG1Pnj9IkZRDirp?=
 =?us-ascii?Q?nYxZ6pZkXkHvGnuIe10vQgWlGVLLQK8jhn8VKcpgqLFQFh2jAC+TWMasAj9g?=
 =?us-ascii?Q?0a5oI+MbkG1abPTgREnL5BGpULTRG9TZFu5YCQvO5xw+DVV8R4t1wkKMe0Ys?=
 =?us-ascii?Q?D8LLaxtCUQM3HPrpLzTtZFQlfl28LW2iCneRSHWrZ7FVWJkR+UVIKFFP8vTb?=
 =?us-ascii?Q?DS2ydO0zfZzc+NohBGjYUUPFTbZwkih0BFqKfjZprvcA8Qqq8qdxe6AboX1q?=
 =?us-ascii?Q?jq8szoNeBarY9rYMQ+wabazOl7uJgYFLjj5xzA68+3uE9Yz3LkMwIWH2se5B?=
 =?us-ascii?Q?MjTiRa/2wonGXTSugXYeplDq6GB0pM/1Z6n8ucUScKSUvzwDfoGCW2yLHSW7?=
 =?us-ascii?Q?RSaRVJJNvgUmul+UoqSPC+qCIB7xHQ7IxC2m+bU1AtqHJKbZonKocxO2rUwj?=
 =?us-ascii?Q?ff9Zm9KpCPx5wsCyZVrwBhP/41dkEP00fr+BWKtr4yllDe4d06HHWzbr40XL?=
 =?us-ascii?Q?tUtuLZd9VbgSJ8sVrYnYDh67/wlZh37EWio1ErNUeX+aZ6xMIBrr0nRmmLxt?=
 =?us-ascii?Q?M/nMYvp0rBwsmX6Rq4WWSmVDz2DJfcr6EIB8GeMK0/rSPrzRoVaLx3IsDRiu?=
 =?us-ascii?Q?jrJGj7IhMKpvbf2OW+Y4JaDtljVfHeih5oP9ULBc6g0CyARRMBflYuxYlPGk?=
 =?us-ascii?Q?b3hi+XvICUdjNavO5Kx55bOzV4dtpykzNPPF7WNNvOacBqbYPcFsFxpYhfUv?=
 =?us-ascii?Q?dZZ3kA5wDPRVJzqqgOAGcx2TX3L8sknRfALH6cDG4GaX0uDkcsjijpnRA2X4?=
 =?us-ascii?Q?pgIzXTKWWTAdMKkQd2PSEExMph/Qu8nBac1xDixMo7hSmEIlEBEXczyQ7Rkn?=
 =?us-ascii?Q?/WJEuuOi+HD2yCSAluzRgeENXVaS+TuiSYUD60KjGu+Usox2U2ZBopdpnC84?=
 =?us-ascii?Q?WZBwMUiTY7m3Ka8/q1y0irW8lCyvsni1RuRyGW6QCwFJ+/7OIXxA46DBUAII?=
 =?us-ascii?Q?t7msaxFYd+GI8vkUu4Xx0ZvKN08ohtht/eqUmp4kcI87pzX3FC1iJxj2SaDB?=
 =?us-ascii?Q?ZBCcUeVbctkftxIyqYkt4vjpvnXG1IW55wQD8lX29qPe4B5GCEEd0WEppQFS?=
 =?us-ascii?Q?75CUwQCpNJhP92i5w6mEDorCpnzxiWeTBkPcgowcFwJB/c4Ydm7I0pieq/LC?=
 =?us-ascii?Q?m5n+834T2wx+SmChYwAyZsBOakqtBjbWRFWsbW4q5QeNnJcnCrsssqj1XRed?=
 =?us-ascii?Q?J9gILtiMw1+mTJzBjGM+v4Qdzc3sxnEoBbqGRXUEh/CEnV+vzaYzoQNVV7p2?=
 =?us-ascii?Q?0JwQRPbHVkOcID2xBhnr1AlhKojynK40V3SULU0P6wMxHLS0lcsX1QXkO/7z?=
 =?us-ascii?Q?YQ4hB37ApUjlhtNAnA78K2Jt4xXhs+24+yYGeEPM2sz69WCVU0ThgXDHd87w?=
 =?us-ascii?Q?x34MV7YgwXjYfDILnNLTwR+heBXwxzKMVIPfGCC8eNCyUfYnlNBYKLRlHTOY?=
 =?us-ascii?Q?PDccckxJIG2NvhO9nPCEXTj70kD98+OItvhCfRAdifHZnEyX?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eef01684-0de1-46b7-bbb9-08df5b9204e4
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:31:21.8264
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s3J/E1De7JGxYHDniEycN88N/z6Y4ErJoInnJPpnMWjt/oZW34LBvGfq0yOPmx0JEOGOUAA2OZ28C+J4iiWclQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB9045

Thanks for the very clear description!

On Tue, Dec 15, 2026 at 03:42:14PM +0800, Jiayuan Chen wrote:
> syzbot reported crashes which are consistent with this race [1] [2].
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
>     spin_lock(&nh->lock)
>     list_add(&rt->nh_list, &nh->f6i_list)
>     spin_unlock(&nh->lock)
> 
> The routes are linked either to the replaced nexthop or to the groups it
> is a member of, and each of them has its own nh->lock, so there is no
> single lock to hold from the f6i_list check to the nh_info update.
> 
> Add a no_v6 flag to struct nexthop instead. fib6_check_nh_list() sets it
> under nh->lock when no IPv6 route is linked and the new nexthop can't be
> used by IPv6, and fib6_add_rt2node_nh() rejects the route when it is set.
> 
> The flag is cleared once replace_nexthop() is done, so
> fib6_add_rt2node_nh() also checks the nexthop again under nh->lock.

This adds more complexity to the nexthop object code for the sole
benefit of IPv6 (IPv4 and the nexthop code run under RTNL). I would like
to instead reinstate RTNL for IPv6 RTM_NEWROUTE messages that specify a
nexthop ID and avoid this complexity. Something like:

[a]
diff --git a/net/ipv6/route.c b/net/ipv6/route.c
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -5693,6 +5693,7 @@ static int inet6_rtm_delroute(struct sk_buff *skb, struct nlmsghdr *nlh,
 static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
 			      struct netlink_ext_ack *extack)
 {
+	struct net *net = sock_net(skb->sk);
 	struct fib6_config cfg;
 	int err;
 
@@ -5705,8 +5706,15 @@ static int inet6_rtm_newroute(struct sk_buff *skb, struct nlmsghdr *nlh,
 
 	if (cfg.fc_mp)
 		return ip6_route_multipath_add(&cfg, extack);
-	else
+
+	if (!cfg.fc_nh_id)
 		return ip6_route_add(&cfg, GFP_KERNEL, extack);
+
+	rtnl_net_lock(net);
+	err = ip6_route_add(&cfg, GFP_KERNEL, extack);
+	rtnl_net_unlock(net);
+
+	return err;
 }

Nik, I vaguely remember that you mentioned a problem with nexthop
objects and IPv6. Is this it?

> An empty f6i_list does not mean that no IPv6 route is using the nexthop
> either. A route being deleted is unlinked from f6i_list first, and its
> nexthop is still read for the notification:
> 
>   CPU0 (RTM_DELROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)
> 
>   spin_lock_bh(&table->tb6_lock)
>   fib6_del_route()
>     fib6_purge_rt()
>       spin_lock(&nh->lock)
>       list_del_init(&rt->nh_list)
>       spin_unlock(&nh->lock)
>                                       rtnl_net_lock()
>                                       replace_nexthop()
>                                         fib6_check_nh_list()
>                                           // old->f6i_list is empty
>                                         replace_nexthop_single()
>                                           old->nh_info = newi // IPv4
>                                       rtnl_net_unlock()
>     inet6_rt_del_notify()
>       rt6_fill_node()
>         rt6_fill_node_nexthop()
>           nexthop_fib6_nh(nh) // NULL
>           fib_nexthop_info()  // NULL deref
>   spin_unlock_bh(&table->tb6_lock)
> 
> No new route can be linked once no_v6 is set, so call synchronize_net()
> after that and before the nexthop is replaced, to wait for the routes
> which were just unlinked.

This problem is actually older than the RTNL removal in IPv6. Apparently
you can do:

# ip route add 2001:db8:1::/64 nhid 1 expires 10

And the route will be deleted by GC (no RTNL). Not sure if anyone is
actually doing that ^o^

Anyway, my point is that I agree that we need this synchronize_net()
(which should rarely fire in production) so that we wait for IPv6 route
deletion to complete before changing the nexthop from IPv6 to IPv4:

[b]
diff --git a/net/ipv4/nexthop.c b/net/ipv4/nexthop.c
--- a/net/ipv4/nexthop.c
+++ b/net/ipv4/nexthop.c
@@ -2617,6 +2617,10 @@ static int replace_nexthop(struct net *net, struct nexthop *old,
 			return err;
 	}
 
+	if (!fib6_check_nexthop(old, NULL, NULL) &&
+	    fib6_check_nexthop(new, NULL, NULL))
+		synchronize_net();
+
 	if (old->is_group)
 		err = replace_nexthop_grp(net, old, new, cfg, extack);
 	else

But the Fixes tag should blame commit 7bf4796dd099 ("nexthops: add
support for replace") instead.

Assuming Kuniyuki and you agree, I prefer v2 to be two patches ([a],
then [b]). The second patch in the current set is no longer necessary
with [a].

Note that we need [a] before [b] because in replace_nexthop() we rely on
RTNL to prevent new routes from using the nexthop while it changes from
IPv6 to IPv4.

Once [a] is in net-next we can simplify the code further. For example,
by removing nh->dead given that IPv6 RTM_NEWROUTE can no longer find a
nexthop that is being deleted.
