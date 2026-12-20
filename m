Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783797;
	b=YsVNZMh4+ry6z9u76RFIoauvm7lyCZqrpo6MEzk25VQ/psyi+eLIJ8YtpKVV/HHhwF39
	 LG6HeOmqe15qN/O252FktUJUnMU/MCTD0LmkQvKPS7iwadwGP3mSQRGr94wVJY/4wk/Y9
	 GC1QykEOwvlmMkj11wrG//VNGgPL15vs+OqRd0tYfI/oV5p85MMFCoyVm3vCTsvBL/gz+
	 1WeTBV3natn6fE0L2EyUI3bHgeJ80fxhgtICW2MhmZ2+Hq8mzNppMUJmKvwhqamCxZ3dq
	 1Ko9hSIaLSbn3G30EAmt0l9gGZ89O+hZsQMrlEl04gDmgiiFfpWdRIV9eSRsdm/ITKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783797;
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
	bh=ktLuM5cnvH8vGgVLYR5eE3ObTo0ZEqcpEKN0EfnG5Qk=;
	b=mzJ71NAa+s2De08ZAtIsg+uSFMqW+dE4/pfEtbPkw7wrvnmd3HPDsJYLwuUyx+StgRxG
	 IByAwIxgkdouauDD0veAMv6Qa9u0WkSIyTWMt+2NQ3EGZykdge7t3laQs1B21TXpyp182
	 eXR+TBjaSIcfmNUAhrGjAwKlCFNazqT+pR9vrscvc3t/XXlB+Alhdy7q9O8V+MhwUaHvz
	 G5nSsLktHa0qdfizZLVp95s0g6HfuH2Vg/ba5HaXQ6qvYSfXQmLPAmNZtGYvF2SXVZICR
	 KtE3Z1w/MG++SGisqlMjOoBhUL5XIyngRnyeDvxcmYrusMnG/sAa/ricySjdEvXaiXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HIN6Hjli;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010028.outbound.protection.outlook.com [52.101.46.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DCC606A336
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DCC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HIN6Hjli
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uksLNP46mOEnpDCKO0UES2k/tCqkJ+6wIQQHsrYKjpKqzkpEbyJi1kzWDQRJmRP+A+5CufjngFDwOSv3SeDV+hJPqiEd/wy+ER/QOR0ltOE2171y8MI1gkymR5TxCZ2ZHW1K0rK5yBaax+Xjc/lQZW2b1SPkxhFFxEtKy4WfH3E87U02wtFZV/7egATmuSDMVOdKzkf12wix2rkckjsziq42av87/Zi9ZB7JxlJELgqeKls1H5Yp26t/Ac232GejozziWBy/9HgK+mrYWq7NQvpj6OQ9f8HIPGwicnlyPmDWftHnsxwNDB4YqY1bkJ+yYHzWzP5FgOPi+rsj9mo8Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ktLuM5cnvH8vGgVLYR5eE3ObTo0ZEqcpEKN0EfnG5Qk=;
 b=fbLfAuQj4l0ejCqCaMTKAsAYMvZ4Gv7n5EQbeV22Kl45USthQSUbcHAtQYRhQPcqAM3CXqBc+2MMApi8eRpZSOo9Pcfg49I92NWj3PfbM9K5K2pjp6aHfU4pEjAVyEADHg8nkKGLhKk27DrLAXqYrqWuZzk9If83sxr6nQjy3ad9R09mDqp8TlhB29fCppiyCuqS/nO1nCeFGXSCPZQlTwyAkSBLEb04/eChWsOKBoMtUC9ae/1EG6aeb1EWo1MzRj7Qt//L33ClIaNxCztA23q98IsfGgCPFg/8LidOWJB44YEjzcycYlUQbvzlza62vmhdJcyyoP8la+x7dpRUyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ktLuM5cnvH8vGgVLYR5eE3ObTo0ZEqcpEKN0EfnG5Qk=;
 b=HIN6HjliL2um/Pekho8uBRlCjbnt0A7O1jqt3O1mfa83JBcqqxX5JFV68bUJsU4RHw4xVdTMk2iE0TIXGBpKwD3hrk82GNXvJoDTqzcNwBcRap48uxPJZpOt87KRByrtvxNdEdHArLPmgkEjEJ75maoipGjV1iUBdjd/g+4wXd6U80ceYx/nVYJ8+rgrQTHEzu9tOmKgohYVbK8MCwJEbW3I8nnT4nEnlBZVnUjddOI+Iv545y/g8y96jbgle2yTODVpPAqQ/Gbcqf69lmd4vmJaRB6yZeVfhhICj7PnRz47qnwZXEyH5K5Vixs6nxDfbtg4HXTSPvubMYC+Ao0m9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MN2PR12MB4390.namprd12.prod.outlook.com (2603:10b6:208:26e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sun, 20 Dec
 2026 16:23:14 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0731.009; Sun, 20 Dec 2026
 16:23:13 +0000
Date: Sun, 20 Dec 2026 18:23:06 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [PATCH net v2 2/2] nexthop: fix NULL deref during IPv6 nexthop
 replace
Message-ID: <20261220162306.GB473753@shredder>
References: <20261220010018.162455-1-jiayuan.chen@linux.dev>
 <20261220010018.162455-2-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220010018.162455-2-jiayuan.chen@linux.dev>
X-ClientProxiedBy: TL2P290CA0021.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::15) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 610b6416-07ff-4b0f-7f00-08df5eb58bc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|261021123027099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|11063799006|56012099006|4143699003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	1RzsES0ujBI8F3MSJlGwyaFY5PYwWBGLbbM2o+hmxnef23REI4lR9bJpp8bBUb6OzVkUqt9SvIs/oxXvsMtN5CdILz/vtI7iuouD/ONxyvqqfHXchSOE/bXN+04nuHlE937Yl53dDMr6Plq6ECXF8l+WxVS/ZhzvUFFVk+Js0EW4/PxCowqSJTB7GSIgLayD2YoegHyR4chdf4JzQYpO2dBxxxx2He1ifISbD+WJql3Fd5hyfIobks82C1V084Z0UmDDSK8QCVGA21P3ooNTNlpXhO9jmZItmy70WsjnCpQ5UIzvHD1QBZCr97rYr2zzAvIIOEoWH4gOoqE8UaojKKHRvg387TdRx/cCY58/85byYP3X1Va6qO8DCD7Il4wrNn6IyRJ/o7ByaDBvG8nYUx4rb58raCQ8RIt4Ta5u/DC5CpfWn6JmJa19j2K79JHlUyy10Z2uGTvdk1tQTZc6W0rleLCtHnenaMF6QVDuSlhUtO1rrFZm/oYUmJj2XLHAAefv83f+dN+HHLD5TEUHNw4OZwuq561TRH2LIYFTzivqp0mo7zhauKC+FVqSWeDfB/ZE/DxNfEBusCPlKegW9/K3Fj0DM1iRc1GzHeGyvE4WXrZ+JZVd/r4FTmRW+XfvzBMADtpfE7Q1JrepSWcV2ZacYrh3oRZ4bwBXwbJVVpA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(261021123027099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KTUmnFQbVaYsCAAYx6Ytu+i1LCUHLA/W+E5gEcalnHJnN1UhKjZ8Pthaw6y0?=
 =?us-ascii?Q?Mt9cq9pINlBUa9ocbMpWORkj/DB3xlyxyQZ2dy11XBkdKkMkNoaW0fB/n8tr?=
 =?us-ascii?Q?hDMbnlDkQU8T/03YKIw6cP6ftOCTc5bXD9a6QCeYpSNJ//IaO7+WrXkpeYe7?=
 =?us-ascii?Q?643Cb06DmFoBomU/G23WB5UTTIuKGTsGf5yXQQbN/5YnTw6FRoZWgyZ4pYBb?=
 =?us-ascii?Q?T5OxGIpbazBX1Tx7kgKvnHtxBZ3nPWYuBn536E9bV2eVmrsBknhZWmWC7/Y4?=
 =?us-ascii?Q?tLaA5UYK5OpTRBUj4P5+tSJyfuXIosVnhcM+Z3JmgEOp5F/yBCTTeAngzQVa?=
 =?us-ascii?Q?S/JzHnNzya9Hj+faD+n+qPRFvlyQg1sWuKqWDudF2MXoyL7z5KkB+AFq3STx?=
 =?us-ascii?Q?4AFrYXFjFcB39UbZvfh/rTWZT24/kMewt+2kHiOIjAdOjek1KS/eASAPdoUC?=
 =?us-ascii?Q?4Gmi+OdY+DywVy2u5pD8mSCj+veOuvNi7ViNezI1/WNbvLFj7YjcTByKhKuG?=
 =?us-ascii?Q?lyByv4y2CRSeo5B6ynVcYfwJ08Xhc/wmhIpHp1+b8dw9WuDveMJBeIqnaFk+?=
 =?us-ascii?Q?A8cmrR7ADBGE3IYSgrPbCq1G10mkOjsBi9M+J0hnQ8P16YDub6j9jnflBUev?=
 =?us-ascii?Q?6hOqIUPH2hJ37O7SBvS+SFq2HvRIV7zvu1Lh2aiF5Jf7HuDnJvEzdsUcKY03?=
 =?us-ascii?Q?ruErKsF85Jb8gqvFhp3+KTqC1SBH3pl8iar52xf2mj3wHsRN4P6oBrX17VoA?=
 =?us-ascii?Q?XQ8/QDffZdP9JLL+oI3krKISIDgAAtvvWDaM6mcysvaWPlOUK9jkg7oc5DUo?=
 =?us-ascii?Q?baIymV766rGOh8x7ghn52moXYTVOlDo8rDjRkwKtr/HlJSDOPhIXr9IOsZvR?=
 =?us-ascii?Q?h1TgueQfLWmhqh20b3aP4e44cWJSxy/+f5Q4vxNuN7yXYZyWroC47TN5yaZB?=
 =?us-ascii?Q?at8aIbkszyXUemEoyaiO4ZFtRo5rPYRa6mdZCCpHN6eCj4zigV4rgq4kSGCx?=
 =?us-ascii?Q?YN60yrHdDjH42WN8ejlq3LiuxyqcAwj6pDt3pFYvzlrrFVoW+GKX4TS/oZmz?=
 =?us-ascii?Q?B+IHnWqG66TKCux9Hp/8aYXKX4CIxQJdpEWUYaaXaGwp4jmeifWEFy4qMwaz?=
 =?us-ascii?Q?vKHp1hPb/GymQoBCiL8AzJRHO0MwKCgDj84W3lTZ3BwPoLg0X1DNYQz6m5dq?=
 =?us-ascii?Q?+B2GahFUo/kTnYlP17C0OysVCHZl1a4ZAipCabiUHt1zM3mApck9Z15Kfynw?=
 =?us-ascii?Q?//XJm9Dkb5FnAYqF0LPEwxLxde47UVwV3RSvX0u+BRucyeEM+e0g9XEYEIVG?=
 =?us-ascii?Q?ksir0C7pKz8Qsk5COwXPKU7v6ag8j20+Bm3FTPD3CltixfwiINfcQ35phyzA?=
 =?us-ascii?Q?dnfg47WUU1i2oef1TPJfj3Kkr5BYQMj2/kbYcH/1PPRvTbMVljl+eQfnsWjk?=
 =?us-ascii?Q?fkozk/TSHkjpwxXF98aOZcZMi0PJsnUKJxsr7GeX4YDc/OJ8paPWm6TsAnHm?=
 =?us-ascii?Q?9KR+aZLZQ/sYoC3hIGmenPoJFI5tlw6G/sIMo//XfCU3LSOoDr2BRMGwIgPS?=
 =?us-ascii?Q?uSnjzZeCecQ5l4GUsrosSmz3Yg1tMAPc2ENX1W9bXvp4Y5xE4SE1+TANTpJ1?=
 =?us-ascii?Q?ezWveE8Zch6ncZtMccX9SLffRQ83Mr9TPplalIEYQzcEjmsZtGbGQaSILqRQ?=
 =?us-ascii?Q?/IwdZN7GiI3mef9ISFTP6YAR3jyZyjKlYCRb8+eP94jJZFJx/ZPliFpAUxxD?=
 =?us-ascii?Q?gPMBRtZKFQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 610b6416-07ff-4b0f-7f00-08df5eb58bc3
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 16:23:13.9152
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W+WSSTwvr1pVSgAdVl+xi0H5uuxLlwrjnqoBJ2YofOxamJcfRTkXLWG+1hsb1MjxXqe2q1SbkTHmd+gOBsbjLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4390

On Sun, Dec 20, 2026 at 09:00:16AM +0800, Jiayuan Chen wrote:
> An IPv6 route being deleted is unlinked from f6i_list first, but its
> nexthop is still read afterwards for the delete notification:
> 
>   CPU0 (RTM_DELROUTE)                 CPU1 (RTM_NEWNEXTHOP, replace)
> 
>   spin_lock_bh(&table->tb6_lock)
>   fib6_del_route()
>     fib6_purge_rt()
>       list_del_init(&rt->nh_list)
>                                       rtnl_net_lock()
>                                       replace_nexthop()
>                                         fib6_check_nh_list()
>                                           // old->f6i_list is empty
>                                         replace_nexthop_single()
>                                           old->nh_info = newi // IPv4
>                                       rtnl_net_unlock()
>     inet6_rt_del_notify()
>       rt6_fill_node()
>         nexthop_fib6_nh(nh) // NULL
>         fib_nexthop_info()  // NULL deref
>   spin_unlock_bh(&table->tb6_lock)
> 
> An empty f6i_list does not mean no IPv6 route is still using the nexthop.
> The delete holds tb6_lock, so call synchronize_net() before the nexthop
> is changed from IPv6 to IPv4, to wait for the in-flight delete.

synchronize_net() is only called when a nexthop is changed from IPv6 to
IPv4. I'm pretty sure FRR doesn't do it and if it does, it's probably
not very common.

> 
> This predates the RTNL removal: a nexthop route can also be deleted
> without RTNL by the GC, e.g. "ip route add ... nhid 1 expires 10".
> 
> Fixes: 7bf4796dd099 ("nexthops: add support for replace")
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
