Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796312103;
	b=0clMXKq2zyzq2Sa848j2prVzhfXIUvQPkWquEW5pycRQpu5URs4ugYp6HX/Pd7sGWE8N
	 A6xymveA/EXcpAfNqldRMeSFBedlr5CYavb0x+zJjMfh2Rkacv1e5wxX6dH42OhInAdsV
	 8sItXI8vvbJ9Spp/FzdFEAMau8f5SQRo0GoKJv1w95JXItfbp7WDKYQ5Tsj1h1dNL70nC
	 byRvgHNtFGTlmUpT/4E/LTnTBdsf0cBYLDhKsXJky7UVzDewqOlBOcI7738G7m35Du+By
	 Ef4zSaJtzZeZrICCy6Oj/0WI4SJpPx5j9jWT2ozCbweqO7ch1Xmjb6UppPyO4j/3bLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312103;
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
	bh=NjQ6hhY4rZS/1aIaXIdYdURhOF2HgqV7H4dkEWX8Wf8=;
	b=pkpBz+3pinQsuPC9HEcN+LW8KwvWEEtGWAKxAvj8qtJxoyUQtlq8+irH8MD7EuMbhX2z
	 bS8LjDyYOSOhlj+JEYrJ86MTEQY9WaiNtNLVKNzhGy3O/Si6uaVLxjXuxQGvYeRqqEzzF
	 ch/mwP42WLV30FW5x2yQ9yFakekm5IzS4Lyc2iyyv93EKUgki2tC/oVTFRHyjHIZe/bpL
	 yIZ9BR+hf++tg9hGyzJCgw7yP+/HGiQ5BJE68uNEpkxmyO2BrJ2CpYdV2QWv8jNVQ+3cX
	 OamdMFeabI3lHY41Ux8aWoW8ftfDVQG0e8oun8WrCqWdggNg6sNr2V3lPDXzXS2ZoEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A8w+Zh5d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.6
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013006.outbound.protection.outlook.com [40.93.201.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE74606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 15:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE74606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A8w+Zh5d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tCpqsVUhMFSw6zo6BWdXFhekVdWBbsBif8P/eM2s6tw87B7GjV2T9nbNnr6bvFZvr5OQTlfzbhhZCQxs3AwRD+DZJzT721NoDPrsUQblvAZDZlEeiEB5/b4zjag0P9UFGDV0e99mcNLfX5X7zNJwuS4+BdpzH/oKROBnGO5U4w+p9zWPDzQsGLMgbF1GJZfbku9zcdx3uQI4EDR2UwNpHzMMyiG6CH7zEQ0aE+bwc2MoP1MTOnx8F0FeGIrLzz1YxBcB6H64D6ZwQU1G3ODVPK44WwLuOLB+pP2DeoRC4fKRhzKJAQvxlEU6P+ncK8NiCfAWR+X5iR/qJysq7PY87Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NjQ6hhY4rZS/1aIaXIdYdURhOF2HgqV7H4dkEWX8Wf8=;
 b=atgyvDjqyekSklievjmNel0HmD6pZ3u5iZ7PyjBWC98SuCJoi3w1692n+BjVyfVLM+QN/jPcpE8Cd+wiFfqt2Ey6AXUSUy+B4GAzkaMYWbWVWSiqJLUk5+EhTGbpFkAjmY9VqEoNgl5hTZwySIQ3D8s6QrGf+hPtw1oSP98WCx9CVgzf1xy1PJKTVW7VGUbbvghLZemNB92A6C88OAr+c4yhPBu/EfOF4zDA8+2A48TNb9nLXUBUxwFLrM/bVKpHmhxmFDWgcv+0ahnw7I8wpZMQ40VTW8QyP3N9kvypwb1xzlQ0//OFpbWTtKgZ+V3YFYsS2DrgKAkoz/kMpY2fSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NjQ6hhY4rZS/1aIaXIdYdURhOF2HgqV7H4dkEWX8Wf8=;
 b=A8w+Zh5dV5a0mVWS8dSTC+Q5Kvlrc4FjhCgmuocdVbkzXOI0fRtCiCgRxMrINqjf55/HdtZF8RbNJyVhy9Dgm2XDILZiM9YymwY2JI1zr6i/q/vCurUWdUJHTjs+lueiDNm19ef8BUQrppF7YvG4RMjzPZfDwhPPOqihHEdenhZZ9D18ihdnzPISEdnhogWvb7+dkcVMQTIbarEWqO2iiKgjO5aLXvpMfTEYeovrqESEkyJzhMlJxR9XVSHYq/c9+i5whd2irptbs2Lmokh7pWvOrn7acJfgm5GZCspRxlL1QkXh6WWa1Y5JMV+sR4VBEFrfz5S+WGw/qH0jgt90qQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CH1PR12MB9573.namprd12.prod.outlook.com (2603:10b6:610:2ae::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 15:34:58 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 15:34:56 +0000
Date: Thu, 3 Dec 2026 17:34:47 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: David Ahern <dsahern@kernel.org>, ralf@mandelbit.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
	ralf@mandelbit.com, ja@ssi.bg
Subject: Re: [PATCH net-next v3 00/13] ipv6: validate cached dsts against the
 netns route generation
Message-ID: <20261203153447.GA3201592@shredder>
References: <20261201174021.7211-1-dsahern@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201174021.7211-1-dsahern@kernel.org>
X-ClientProxiedBy: TLZP290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::17) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CH1PR12MB9573:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f5bd4d3-3a04-4601-f407-08df5152fbd3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|261028144727099003|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	S/q6M8ul6vcOrkZmtJ1Vpp0E0X43HlwjefLrxe/o1GybV1eUEElZszwdBggANupLgJjI1s/l4v7Vm48gs+rr7gihTVm0nzHPLGkoGw4+ni3S0uoEWeF8aXSzUE38ZKd+MbayJ/Cu3YesnPRnPtX7GTjihXsfGkR9CeYMfznNcpfo3L4eQ9oF7S5urrjn3eBmzg6yptRFGMy1HHJPdNEqT69FVdVPhqHMHzvqiUYjfsn9I72Z+MNAZCn3cNHx6ugXsc4kxpinETx8Pk6nxjHShFI2ugBoVkpVcpVUBIIaFytrfBuTd9IfuAbo9YbQsQTDxsO42cVFOhMyAKJGF9qeWrf1ieMsChUyuwY8UkMEGDaov4LR8l4QvpUbd8nWMxIItxVzrJi4mldyTvmud5Iq2pnMiv9S00XC3OcDspSPNYTTiE4u1GUc623Cnk2oBTRNtAzjYuqQfS/oG9HFR42lcY0J2PlAdIQrEO+hL2M3jb7/5lRPLbTII6c8BvPVBy5agkiHQ9wLTMC1Juwlm85crYcehjHoS01OqtyaVEgq+yGXjL82ykWqUpCu5PFyYDGRtJCaNO3WN9QQtc8bLVoKEnbqd6KrEu+7uynwH0KR1VRO1NQIVNb2aL4t0D3oAQCzgD1J3SNAYf3JGyL2vYrBwWoMQgtle9gf+G+EPl4u8KE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?L9Grr04bifQtD5xz7ygYZ6RAq3uv1n2pADCoE9Zoc6vLEgi4qpp8knZCOG9G?=
 =?us-ascii?Q?HsBI+XjAD1Irr2yAyC+EUpG69ILJC2eymhVjB9Z4ouaSGTpoaR4Qy1c9SBCH?=
 =?us-ascii?Q?E73NuEmarpCm6XEQkVqrnRIvA8oI5uQbnhwzT7vndM0b75/2F9JB/eTeeRvh?=
 =?us-ascii?Q?sCFbzCt35DY/ULXCca9iDLP10EhPpl9kcH6G3oly2JCQa83WKF1ymXfZ7gQb?=
 =?us-ascii?Q?oXteC2dD4fNtSu4B+DSsQRESVCR4ssW8d+v9PQU/Yi5AOrAz1tFobYs9upqj?=
 =?us-ascii?Q?sj/4JiI1x3bS8Qn1y563ZbSCHrK3SDa83CD3rop+AGJ0h8rH4rZsgXTYFwdN?=
 =?us-ascii?Q?6GG6SRR077I4N7mlya7xrV0aXDS6R89YU+rQcJdMxYpATzrHFMmChVap6a+M?=
 =?us-ascii?Q?U+gxHJBCZS+f61T1/dwsJO3EWeBOMc8BLqwZJFxusRFFQlbeqvN9ys1XizQ2?=
 =?us-ascii?Q?CW9BnyKP1ijE2wBkeZrRoLHHRazYwOriYAyWRx6n/KYsc4jCsM8lGEVusyKQ?=
 =?us-ascii?Q?pv4D8okPAt/L4d4phhNussTQ78S5NVO7upCbAujmej3s1mXo/TuZlCk9zfQz?=
 =?us-ascii?Q?02DTWHqRyOOo4Bdydl7IQffd1ZAmEeUvPk/HsrWK0klc5wuiY+1gtXZh87LO?=
 =?us-ascii?Q?J5y1AkFPBKyIoIlTWLjoY1u7SMTWzGib/S0xGm7UD2AoOJcMwh+pbItrIcpH?=
 =?us-ascii?Q?2pZMHAwvOr/v0OCHJACv7JB3FzxzNMgYEPhXYOPJz4Dljkm6Dn0vzNEQRvJX?=
 =?us-ascii?Q?F2cdoJrMyDEr64whvJ8S/bs0i7ccrG8S/I+++1sIr7Y7z8HWEsEe4f6fXYEE?=
 =?us-ascii?Q?D8jMKeOcZdwGVGpBMtLYVa2pC5s67RGROVa1CeiMNyWoBZTwM6VRWqiQ/eTn?=
 =?us-ascii?Q?1y8q8PDxnOrVkmUWJkSXQYkxPu5dB0oeWnzcgUNiaSL0bGXTINI0X29mqzG6?=
 =?us-ascii?Q?vc+Kfm5Jq6MVWuxq8epPZQ3Pl21OJh2Ynn7FiUlcj/i+msjCkuPb0vRSMLBJ?=
 =?us-ascii?Q?cenwSyi80f/E5Oa5TbQ9FV5qYUq5Zn5YYB2oThJk+3ASHuVIdpO61qFTgIxX?=
 =?us-ascii?Q?0vMxL/DVHcMPZjA4Ctckaxq+7K3pREPprlroPl9E7gG2yNH3MqLqe0M/tsh7?=
 =?us-ascii?Q?F1vW3Fzvh9Qf22JEbcxfbhnzEEJqgHcokTUInl8qa+R7neSZ12yHjAgY/4DV?=
 =?us-ascii?Q?7WSobZ5vXInHhmE1YgKz3lSVdQOV6grYdAwKX+Q7/PSWkY9yoDhIe5J6UjC2?=
 =?us-ascii?Q?wN1gb/XOES/P2c3wFx1aZNoQrS+EwzvuHH4TAA8dn0xUOC2jn3FM7aToJt3o?=
 =?us-ascii?Q?2nmFgQ4J9N9iQkCgCss/fe4bzQaQ7UCLnmtJhCYFTwUd0JM/3i7zDbWAYjGk?=
 =?us-ascii?Q?sDedP7kufn3+CbBUgvVsFwXJn4LEG6kut/7SjznwwgWH2gFHMLlv/T0Ojo7q?=
 =?us-ascii?Q?e1zBUhkHitGOVHbjB9plwRBybSCLaw1oY28hh00g3Blw0dVQyltlM7aLEZOL?=
 =?us-ascii?Q?Q+wFuWWGvscJYnO+kHP4atVbCCddswqY3cMQAJICoGnz6CTyTDwe2xoB7eUs?=
 =?us-ascii?Q?0dLPL3pkH9N0jzhQXPKWcWvLbDQkjnTq1RbwXeCO7GVVCNie7pak2HDN1Lio?=
 =?us-ascii?Q?0dlQcnWvzXlNZBZQAOqilGI976yxJj4gs4tRfgQWY0FQCcIyTPeOw8VSEve3?=
 =?us-ascii?Q?Hpna3w2yHk1V4tUWtQSwWtqZ+QrUpeMM8PnNclcncLb26Rz9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f5bd4d3-3a04-4601-f407-08df5152fbd3
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:34:56.5649
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7Yjp4QGGQeGSPtekNd2DXagp/wciJdmRi4HAkFXKIFqHSRmnAjQNz51JllmaRTqr9zDhWMwaPt9zv9PNOTbBpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9573

On Tue, Dec 01, 2026 at 10:40:01AM -0700, David Ahern wrote:
> Known costs and limits:
>  - Every FIB change bumps the generation of the netns, so every exception
>    becomes stale and is replaced by a copy the next time traffic uses it.
>    That is an allocation per exception revisited, and the replacement takes
>    rt6_exception_lock, which is global. The entry and the writable
>    metrics are allocated before taking it.
> 
>  - An exception insert still scans the nexthop's whole dirty cpumask,
>    nr_cpu_ids bits, though it only touches the dsts of CPUs that built one.

Another cost is related to the structural difference between IPv4 and
IPv6. The cost of rebuilding cached dst entries in IPv4 is lower
compared to IPv6.

Legacy / inline IPv4 nexthops are consolidated by the kernel when
possible, which limits the number of nexthops and therefore the number
of dst entries that need to be rebuilt each time. In IPv6 each route has
its own nexthop, which means that each bump of the per-netns counter
invalidates many more dst entries (up to the number of active routes
times the number of CPUs). Today, per-CPU dst entries of such routes are
not rebuilt following FIB changes, so this is also a new cost for the
forwarding path.

So, I think Ralf's v5 [1] is a better approach and also easier to
review: Keep the per-node validation for inline nexthops and per-netns
validation for nexthop objects.

A few comments on his series:

1. "ipv6: stamp the default route node with a fresh serial on link
failure" is not strictly related to the other patches and should be
submitted separately and without a Fixes: tag given this is not a
regression.

2. Invalidating live per-CPU dst entries by calling dst_dev_put()
introduces the same problem that was fixed in IPv4 by commit
5018c59607a5 ("ipv4: fix race condition between route lookup and
invalidation") and commit ae89f2724db1 ("ipv4: route: don't blackhole
in-use routes when retiring fnhe routes").

Better to move these dst entries to the uncached list, which requires
handling [2] first.

3. In patch 3, stamping a dst entry with 0 due to a mismatch in the
per-netns counter is too coarse. Any FIB change in the netns (e.g., a
route inserted into a different table) causes the lookup to replace a
valid per-CPU dst entry whose route did not change.

We can sample the per-netns counter before the lookup and use it to
stamp new dst entries. A dst entry is then valid as long as its serial
number is equal or newer than the node's serial number, and the per-CPU
dst entry is only replaced when it is no longer valid. This also avoids
the second read of the counter.

[1] https://lore.kernel.org/netdev/cover.1795537128.git.ralf@mandelbit.com/
[2] https://lore.kernel.org/netdev/20261202161942.GA2800642@shredder/
