Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798570271;
	b=dbrHrzi8AMzRg11VOUQBaglv+vyVcwhK25nTpAkuaJdBH+1dUvNUyS2j3B5BNd0/J9L8
	 pP1+g6cYARmlRD0stuVCGvSHKCA5jKUmpKFhSNJZxJhZ6XINxXcAEc3SVYqGtGgI3VdFL
	 /0oCFyJ0UsjnpFX62ugeJ6GCrQnAhRE4LcJfpSWUT+RH6YhsTLRhyHzun7EIYYexkD8Jd
	 YBpvQNlvWACjJAgA6WdW6wI1020Q27EHaWAE2pVEBfSEFYaDnTwFLw8w2px+kxKJKu6XQ
	 mXqAXzJcLKQtwmUHwzPAOY/tovPG3TUKsInyhr2bDTbECE/HwF5VMwPVcYxH+M0rIRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570271;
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
	bh=idDSg55J0GV6MzfWCimLDsO/HQz9IzcmgPnPlWPZZUQ=;
	b=WI2G/6Cb+pfFMG+2OYPoJVfe2eed2dImhnS5NKp8tXLwypFwG7yfcfgqq/hVzyGP3+93
	 of3jKo/3VDt4A7PFa+enrCqfcFXpUdmy8M1f1DgQAHqZqXWXZxeDjLOOo183Y/5v8ojNN
	 +ldrFly+Vtjw0LV6E2+1vVyOOW0Zdz6NG0fWvbVpBrg2Wc1tYbM4Nqd8RpjyHv266qZOq
	 Ww5kupUPeobbF4SlALIL3lZhZsE5VkOiR27OXwqKnjTowqUQKKIISt6HGdH9IUmG25qAE
	 vOjL9tWuxvxNRhZ02BGQi/9o7EMcNrcMmU+8lsMApyFsj1kAsyvjr6MNQGk9JO7whvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J+Y1HgaW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.43
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012043.outbound.protection.outlook.com [40.93.195.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE60606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EE60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J+Y1HgaW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nPw84dO+kBBHpe0fdkDhbtYSJMZsG+QnGRAE5GEuFiu2d91cn4dNByl6peDRhARjMI17S17DVAFKFpd6G1OMHB5u5VyimnG6cmEISvdmoLAhtPOncC6zjAN9ARSqB3XrE3b8SuJbzB/fksESThpxF6AI+YTj9EJrgl64U53RYieSML/HqvC7rf9bSWu4w3bkPLzheOswyOUuFtjq+/AXVhvsX/PDBDZeeGA+ULeYWsm8JPchCKZzBy7z9F66QuOTv8uI6RjQUkX7WQ8eJ4c6jhxvJ+rmVUGBKzMOwHqGF6eqAx2w5eWYvwzhub6tL1Ct19Rxm4A8eABgD/SWjRB4XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=idDSg55J0GV6MzfWCimLDsO/HQz9IzcmgPnPlWPZZUQ=;
 b=TucQo+SelGqkbMqsxxC8o4Nb9AQRC93X0zcmuRVzsi0hgEEJftdErQ8DWoedjJdelQR2r2uT2qKj6FTOnlrXEBvXxUlzZs7lcS2nQJr2q1R/8pS79MrweHWumo2gmU25jdTU9kidGAmfEYWW95LWjgFqKIXYe0GIjqR9X1QG+pSgsVNObN3XCqi3ewoZCwHJOBWqe5ZQ5NckfrdxSf300565F66MmFK3FV/91mhYumZcX6Rl+K+7XXTtvbHjDp5x0UfbFmWRDiM7fN++v/4/VbKcXQYnamtHYjtX/YxXbJAfxUeZI7ggQM1iYWmeD0FKVOZv++AjqwqA/4TRedNjvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=idDSg55J0GV6MzfWCimLDsO/HQz9IzcmgPnPlWPZZUQ=;
 b=J+Y1HgaWo2ruaYArGSWWkbHDja5ybNxjn+RlPwdR3QKJ16bi2v2Lsoi/OgnB9a5vylJ4xj1nb8cmfiNygvtcXY0/m/CyzVjHMuCJsIkv5E3lGJtPbeZHXeEvuvH0Wyf1zwoOVJGTiboamCCTrpuNOt+k5YlopT1lvN/JO7K2dp19nqKvm/AtqlN678fAyVGUHFuO7yavRHX2+SOUM+hDAOA4DZVuc4Zy652+AJHNLLwSIxGByd4+tFD7U3DhwX6xL4NVfxpR/HhTEvby59QZA/5UkhGLs/WJYpmMJWS1i6hROkVvw6MT4BF/l+sXqYsGuioFTotZoMXbNa7ntEiAHQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SA1PR12MB8743.namprd12.prod.outlook.com (2603:10b6:806:37c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 18:51:07 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 18:51:07 +0000
Date: Tue, 29 Dec 2026 20:50:59 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org, code@timstallard.me.uk,
	vega@nebusec.ai, zzyy19904204639@163.com
Subject: Re: [PATCH net v2 1/1] ipv6: icmp: set selectors before preferred
 source lookup
Message-ID: <20261229185059.GA1091895@shredder>
References: <3b0369ef74252f6fb1952d4d998a17455d93f171.1798307349.git.zzyy19904204639@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3b0369ef74252f6fb1952d4d998a17455d93f171.1798307349.git.zzyy19904204639@163.com>
X-ClientProxiedBy: TL0P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::12) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SA1PR12MB8743:EE_
X-MS-Office365-Filtering-Correlation-Id: f403a500-8af0-4f9d-d5eb-08df65dcb262
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261028144727099003|260925021911599003|261009223027099003|6133799003|11063799006|260925021311599003|56012099006|260925022911599003|3023799007;
X-Microsoft-Antispam-Message-Info:
	vHCUwRfvJ3VGavxau22BF60PE8PURXgybu1YdGGQWkv9iUWH0WNTVnolz07+gbEtl1vDzhS2pcfijiA7WvaBs3NmcJexYD3HXwHVxiq4W4PzTU+2FylNZkJS2M4ErDoyTyI3bNCJ631aTnnF/AZI/prOZ3YLt1INVm17fUamdIU2NNXcsIxGtIJfJF5RmC6UbZpLjGLTRC4nV6aZBQ6cW+Y64FsKmCKj+QvPsJUHpS3V4Lf1G2XVy3Vw48bOlyPmZP0eLcpNsRVqC0yDLxadmpuylSkEROisx+iLUwaV1UFlznmPniLl/b7FlVwceXuPfFcHBUg1A7p57Sx/7MpSJvg0oABUBCG7uFnRTCLpQJnXmjqXruHLYpwTQIZnyE9DjlNSd7fwZvAS6DZ/p24mN5N/D+ahUZTrX4kuRsa20S+I/mQxB9h5QwsQfKw5fu4P8KF/PUeV3l55O860bJKDTaN5C2/bL7irJzTV02sbdfLV7u1xqjhbF0XQIB/MPCyynPuyEg+srJFF7TRlBbqusIXblHd0Qc6PP80RqQ8qzNTeY1Iwq1PymPKeIEf7IxvoARPMCv4ibwZe6wCdnAnUgwmbmUiUqcywCjaZcpoU48PGN94gFU9G0Q/GD3bnK0cDetl4AcBAIeVbVH+7r9DACU8kFGr8K9jk50m/j3KB8aw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261028144727099003)(260925021911599003)(261009223027099003)(6133799003)(11063799006)(260925021311599003)(56012099006)(260925022911599003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZtPLi1pMooxNllr2DXcSJV3cJ8qlI/y5T/pqDZrJFiK/b8uaJR1VScgQ6sq7?=
 =?us-ascii?Q?81TSgosdyO+nc40kpjkU5aTHezUnoBOPZZPRZQ5POnKMNYryF1SE65DXfwX0?=
 =?us-ascii?Q?uBuyhvmi4JIDNTB1CJfubs30y3bsWZlhYs8ui+G1kr55vIT0QPy+exUeO8/e?=
 =?us-ascii?Q?s65+q84xq/FUm520+ZEvQThwzFfzVIT5GP4WOGVAORljs6XobkhtUrCnyBJ8?=
 =?us-ascii?Q?hDUmf8qG6V4aXcac0vV1IiChKpbYv9bAccbl8fvjj4MVnhPSlBMYDqDm0+CA?=
 =?us-ascii?Q?GHys9e6wDsXpcYtUOelYt0Pk4oDn+gHJKDWOVYostn9+EafISztjHOWnV3cb?=
 =?us-ascii?Q?bRpMf5L99FhLS8HUvno9Y4aYbuF4vHeMFbYLpNIsPyJtMTO8WjG660RP2VUp?=
 =?us-ascii?Q?Z8xIdSAk7cBNx5v7Xa5iIg72YO4HaQFNRM2aTOQHacGVNLreo+gQ7nFs1GuY?=
 =?us-ascii?Q?8CY6Wff2O25IME4ZgD6nZetZLembdGAOkSW1VFA8ESfYGLWgwif/txn8vxBc?=
 =?us-ascii?Q?hQ7M3P3xATGflZD+YoJu5uh473bAq9Kv+4A3Dtz6CIyV9q2qe2s1Z2knGvck?=
 =?us-ascii?Q?XpyuBkGfzy9urv4rdBwmYQmsgyZJcuVyoNO4kQw5roTAhfAhrRUS+WE3J2cN?=
 =?us-ascii?Q?401tDAiopBRY9kq1/d33GbLbBxh7/aw6m1qoK5Ro0/ZqRQg0fguuhGi1/JM3?=
 =?us-ascii?Q?tkXrdbVxpv9Rrya1fHzl7wR3UCCOXx5chzQF9S2l4HB7lWtvx/PPZ9KDwMqZ?=
 =?us-ascii?Q?FY+ngQSMzhLb5o5/ccMZ1maIGeewXxZHY01ZVa7JydU5JhwKIRLPbHmC/z43?=
 =?us-ascii?Q?op07gZ+HVlYrIaK+I4JspNUIwc91MxeAbZnrmfgkwlalE+RLitPm/jrMKlwd?=
 =?us-ascii?Q?AC7LiVmtGDk7vFRaGcaR2uwRBQ02FELdj8q6yrFGdiTessEhM2UkoZ9MAjp6?=
 =?us-ascii?Q?thdaYF4PSdhA3G7JkQruUJU6NxsB3Pj6Gh2/jw8YgC6B9ZG54YeTonFoe2hF?=
 =?us-ascii?Q?JX/o8rJo4NiMfIsACb6z5CQwYQnTpaTzxZ/sT/85RyQxR0zBIkVWbh+ABNAO?=
 =?us-ascii?Q?4NZzrAQ5jzjUlY08RfZVjHgIh1QnkzLSb9uSdVbAOHpYBIpy6XGKoFEnROVx?=
 =?us-ascii?Q?BH/ajKdxt2hH+C/GlUbQBOTACpGnfkNpUPNvIeReBD7/+mdI//TLA5rBlq9T?=
 =?us-ascii?Q?9EjSwYpUcpRF3U4520Pg7YH28ItPpuI57qADyWlChTS5EGmcN4R6BMv9L8NQ?=
 =?us-ascii?Q?8oKKVKkNE0yfRyU4sFNj4zdao8szAK2kG3GzsAqT6Wu1TITVekn2ei0KSy/q?=
 =?us-ascii?Q?41WBKWWl9EmiD8MRdsa3ElNa9SgXvTuiegpOONdAUbs5SeEXRdRfJwTveTSG?=
 =?us-ascii?Q?a8Ol2enwmfK7c6MGUg6UuF0DtE4oThJjpaVPhauS3k/NFZ54pw1tcctPTbVP?=
 =?us-ascii?Q?0BsIplALQ0GVVr//qa0g7EIGrICHRJTYSQY6kLJytnOv/3F4jL+Zm1dvAcun?=
 =?us-ascii?Q?BbLbBfI37Ru6KBjoOikh7vjKIM5+Vq8qdL4oU0e9PGkaAbz4ONVu/wCtxKtD?=
 =?us-ascii?Q?iL70OrxATSTqoQaCCGglveBwd40huR8nGpBFdsbdLDGDTPfidV7LcZwUW++O?=
 =?us-ascii?Q?C4y4TG8wgYi9rAxgsjrOkVc4uWv8GdNnzxS7BtNcKzCEzez/qIRQcE/zBZ/G?=
 =?us-ascii?Q?D4sSy1yhFCdRqlc3YVkKh/fEWqJig6aRq95dm3LAJpVE0SCDI2MbEA5AHfqP?=
 =?us-ascii?Q?LcKeiOtjyQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f403a500-8af0-4f9d-d5eb-08df65dcb262
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 18:51:07.1372
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0D3LkiVNPYD7guj+7dLZIVupwqd5xbobyYaZPIBFZzZhrslRMwbmFxKXrqotMWFcgyU++wv9yuZKDkswYdepYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8743

On Wed, Dec 30, 2026 at 12:59:22AM +0800, Ren Wei wrote:
> From: Darong Lu <zzyy19904204639@163.com>
> 
> icmp6_send() probes for a route preferred source before it has populated
> the flow with the reply mark, output interface, UID, ICMP type, and ICMP
> code. The partially populated flow can result in the kernel sending the
> ICMPv6 error with the wrong source address.
> 
> Populate the routing mark, output interface, ICMP selectors, UID, and
> multipath hash before probing for a preferred source. If the route selected
> by the probe has a preferred source on a different VRF master, ignore that
> source and fall back to selecting one from the ingress device. Keep the
> socket's output interface and flowlabel handling at their existing stages.
> 
> Fixes: b93cfb9cd3af ("net: icmp6: do not select saddr from iif when route has prefsrc set")
> Cc: stable@vger.kernel.org
> Reported-by: Vega <vega@nebusec.ai>
> Signed-off-by: Darong Lu <zzyy19904204639@163.com>
> Signed-off-by: Ren Wei <weir@nebusec.ai>

Ran this via Sashiko. It had two uninteresting things to say.

1. A FIB_RULE_FIND_SADDR rule can set fl6.saddr during the probe, so
prefsrc is skipped.

It's pre-existing and iproute2 / systemd / NetworkManager do not set
this flag.

2. VRF check can disagree with ip6_route_get_saddr().

icmpv6_rt_has_prefsrc() resolves the nexthop device from the dst entry
and in the case of a route with a nexthop object, ip6_route_get_saddr()
resolves the first nexthop device. They only disagree if the nexthop
devices in the group are in different VRFs, which is an unusual
configuration.

I can follow up on the last one in net-next after my rt->from rework
lands. See:

https://lore.kernel.org/netdev/20261208144734.GA1087364@shredder/

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
