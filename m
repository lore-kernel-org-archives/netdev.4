Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797181121;
	b=W3Se35GuK4E5DvEU8qLSZuXwzJq+uXtu7HQDmtHwdnGUxdVjaxPB9tOeXz+k9ffQ0Fxm
	 8m9ELqtmqSCdDFXQYZk8HDDgqjtoeyFj/WbE2q6FTnPevMToMF0JmxZdVfSVx/9ESKK02
	 VQVFc5gN/lZACQc2BvYVrwF9FjFJVKpnws8moZYiVn6rL8GvCW+P7MQZQ2mgm8J48m7bm
	 Ca4kIJP0nwddvOS/IS4uGxx63UGxGdSIHqtVfRYFxH7LXY04fbUnYB/EK5ukj55Gjs4o7
	 +eR7fBo2QtlxOE+M/BpW2NiRiXB2zPjzFehbKBHsGR+U+V2wUCgUEmXOWZIKxstqcpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181121;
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
	bh=99gfvTGImiZQK6TtIZbf92KpXuFXa9e/8mk11xtWO8o=;
	b=M9FrgvHH+wTNNPPd7i8zIm0P7cE3h8naoD3yt2n25uOdFQhHCpgWEjx9mx2Xi3TI1bbw
	 G4YiGbhMkDuR5gnOKNxDxt41nc1v/suXZNo9lqhrgo03OWgOxl+fRBstafAM3kPosf2Nt
	 iJu/IJ+3OA1XIk1jUjDlKE6Qtpw6xBEi7wUXc4WHqC9rHeSZxTzZL6GmLBk5K61SsrnHV
	 MddCWZsYlll+ggHh4rPag1Y7M+vHG6saBaLZopVY0moVqoapwCfSK5hiMOe6w2R1LiQQB
	 6tBidTFZyHlyh4bAeBtQ5X0eFJJYbzIX4/V7buBfr13NOIDMELoonDtzNnp3+d35o6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NBYMOrm1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.2
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011002.outbound.protection.outlook.com [52.101.57.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6E9606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 16:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NBYMOrm1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r0n52OiQ1fTFPjXPUje6vVAkRLtq7YSYXU4VKgHTRX+K39/Lg998i/05aB72nHtrpoy6NMQuCVrRr+qrq0JZz00AeUuwayjabSTXPXHfmlhC7X+MpWiCnBOwJlBiANIyWUiNBwM4khUnge8sKwEMrZHYnazbKfztOOSCwmQmTCAhQICGD9jjI7a8Ineep6HFGXt3YEVSKOOYlnIXOxm+Sa4I/FEsqTXK2pC4Mbmn3ADgZ7wH0oyhvSlkwXk5B332TfO9hzi7q7twCjqLYN3gCvkJYX9AnWxy3WPuw6WiajKANaqt63EaMvVm1JnYDmLA6T92NMhWxp1hGR73f5LPLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=99gfvTGImiZQK6TtIZbf92KpXuFXa9e/8mk11xtWO8o=;
 b=AzLsxEum/1G5aY2OsXytPDEeV+flkW3UYTkh0g9AninFEdWEMO0xN2nFmll3lKa2y6YL6CKgBwe3S8kDsbw2h07NShxlVzY263lLWzXKcTwOrumQa5I4mKOEouvWo1LCeCc0NCFI1LJxuknNbzO/z/JMh5G2KgbNdc+xHr5xTh9xB/Z3+vWHsOQP2NLwynthr9tjcvMykXIZlLfvNZtdEAzR3/aI1/cG4fwDD99B0b93E5MtTeAHFHZNQBUSrI3mqG8GMNaFpxBdW4RusSC323i4KvmM36wYoUy9zXODlkEXSMIrs1FBYyceX2C+HZ8YC2aih9ybbG4uySHBxv03Dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=99gfvTGImiZQK6TtIZbf92KpXuFXa9e/8mk11xtWO8o=;
 b=NBYMOrm149U5lD1SU6Af/M7DRApmR4LeQGx+tS1vf6QIp401FZ8KidSSsVe100LnEyjRxpoC5ojPhMzhgMmidgjVSFKCfdFFLIRnR69I6Eh7c2j0k+IYjCT3r6qVy+rGI30KUvQRexsVcIyxIOdSx+FYKR4/mgJx3BgPBE5KbhSqoCW/ga6nrYqOe9q6BB3v2cHPTXfMzami1ibupWwgiCi4dgcK65QjWta0yozC1stV1kvyii5KVjJoiEXaH9hq5TcJKPWXsuByIbGFLaVE2QPJ/UyvlePQGrlCtAUinG+1JbP/wLfFFxvm2RwDFdKX5JgUgb2dlqCMPK08RLS3gg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by IA6PR12MB841838.namprd12.prod.outlook.com (2603:10b6:208:600::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 13 Dec
 2026 16:58:37 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 16:58:37 +0000
Date: Sun, 13 Dec 2026 18:58:29 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Qing Ming <a0yami@mailbox.org>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, alex.aring@gmail.com, netdev@vger.kernel.org
Subject: Re: [PATCH net] ipv6: rpl: fix stale IP6CB offsets after in-place
 SRH rebase
Message-ID: <20261213165829.GA758459@shredder>
References: <20261210142959.254926-1-a0yami@mailbox.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210142959.254926-1-a0yami@mailbox.org>
X-ClientProxiedBy: TL0P290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::18) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|IA6PR12MB841838:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f195252-bf0e-4cf3-9c46-08df593a5497
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261021133027099003|261021135927099003|261021130227099003|261026140227099003|261026135527099003|261026121527099003|261026130827099003|3023799007|18002099003|22082099003|56012099006|261009223027099003|261009221227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DBTAhd6n9BJCSOUqWraJAypP1Vx7xw2WMjlvBDQLXVGFtwbQ31/e6XBf+GoyeXexLh6pJXUjEfTWyvfYwEnornqBphSOYl8cZ/4JVrz/y0dMVYthmTCM2D2dC30XiclSTvCAPOqmPqHztIstMedgYZBkdEMC4l/iO/HAj1lZMfi/DIEHIGcyRjDMOjziItZoY63wQhfpYReetmO0s0MJezwtEPGE5Cm3DFLeYuyQEP5a0wJTfWVFmuRCAk91YsFTItpeVQv/QVyjTRrz4SGofndHx7mrh5wvzcajktn3MQJ/ei6srywmD0Cy/lnOLkQbYDXmGC/UCoYcgyoYqgrqqgAUPLpuk/DIMrXWrVNC0B/N+VWXPu5Do/qKYjGW/qt41c6VQ0frAPsxESuNSyzWetodQdOZ0pY/x8vhnFnXpKXMn4IGyWvRklFRQL35/+z3N/+UbqQu4dvPH13L/jWfLNL+bvfUMHasPhleaVGlOs1zXqR5+bizav6R8tuFbqIzeqllvylThQTIYXF3M7dUwnqbMTwB/aATSRmnPAep3CCCuqgc1Kj0PQj1zgo2cYRspqMFb33ZCSRuIGDrBLLCA5nP2RTb39uftxBvj5gmzFO5yOrpOf3vdcWdTqZK3AQuBg0Qd83IOFSCiyZC8C88Uf0fWiqhsQWk8Fdr7YrRZZw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261021133027099003)(261021135927099003)(261021130227099003)(261026140227099003)(261026135527099003)(261026121527099003)(261026130827099003)(3023799007)(18002099003)(22082099003)(56012099006)(261009223027099003)(261009221227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1Q2iNsh+UcuHMlyc+Ru1H3UnkYC+CKQMrLbKckzYpd7JTxADPnjgCrGjqemF?=
 =?us-ascii?Q?nlbumZdk5jn//XFU77UZIdGefx+rRpxPyiuheL4FG0gWQblprwGhKwb8cQT5?=
 =?us-ascii?Q?XHtxmQORgi4/nv9X6+QFHBT2kT/FJZ11pJn9azp1ngHUL10yk3rhGJAdROIo?=
 =?us-ascii?Q?UP0XhffUc9JCEGyUUx74MYC8zZdjkcURFomqU2nJIuFI5pHGRjS4ePs4JL8+?=
 =?us-ascii?Q?s47qP7pj5XAUkqwgEXMK6xqUZN67+yw9TxRQ0W+O7C4WXDP0NOGKsYAagUnK?=
 =?us-ascii?Q?2PzeNFWGfBsfbetotsUjGEXs/QeMkdAdfXQNUsGc7EaZj5M6cuaZrl013O+h?=
 =?us-ascii?Q?ylASO3QqcrZIGQYMz8K94pPcUsK/BxD8krPFj6GEplEh7vh6G/1G4Dj/oWoz?=
 =?us-ascii?Q?t+TkQYBqDBEl2W3otGCWDC0b5RtWBFuzHxgtn571pVkdgUIbXKTgT/4KGvLV?=
 =?us-ascii?Q?qmRh/SJIbQ8KVCdKLcYqRDBjXMvbMUwCkvfPyXb7IyhJeDZ5d8uNOWV1BTcG?=
 =?us-ascii?Q?m6vHrmW7+UE/V0e6icnFrsMp200QtvBy66/IkALHkA+0cVwUp4veQNC0o8W3?=
 =?us-ascii?Q?tPPo344xIfYNB4sH7n+2sT0Q40WGQhgAC8K+0DD28P/XzcxqtmPfo0tQ3B2I?=
 =?us-ascii?Q?S8Fcd5D/3Fl0FmrAW5UmTNx/rRWqX6OXhx9haJp87FgEAKd+ca0+IDPwBdPO?=
 =?us-ascii?Q?tpmoPRV3tToI9webSb8hEygglStxsIS+qpw7JrY/aV5w3QezQH4EEhmH13eh?=
 =?us-ascii?Q?QRLS69kpqdyL4tU7895ROCyFZLflIUgEkxPWQ49jrr2Fgpxd+soL4anMuODy?=
 =?us-ascii?Q?lyeQIskbxO9+lvMqQpzxYmSWKutx2IlcLoAWxOn2yYVQgHmwlMPFm7/Nyciq?=
 =?us-ascii?Q?7C8ihA33tXi78lcxy6d/+rmVQpageQHYJLAh9dLYIreWdoUjguwHTY3qTrTs?=
 =?us-ascii?Q?eKzNzgOYWc3lfuc48foNt9W+v7lF3DkmI2ZAesx/ZTd9hrUbmpLjVgj8ocNa?=
 =?us-ascii?Q?PY9f3Z/PtjzTOWVAKfVGbWgUKT6d7moWhUHd5M4WyqorOKlwphHYkqswn4Oa?=
 =?us-ascii?Q?O2wSnQ3KVIhElBI0sMrjjPAmlV5eEclo4qA2XpmspjkFOCf3Kzcf7vdEhcSl?=
 =?us-ascii?Q?0GwBpihm0BOwEk2BitwRSy+9W74rY+MqNImj8l0EqEcAZ6eoiqkj1SST9I58?=
 =?us-ascii?Q?YFyoO2n4LKNi6YB2jCR4Kcfunwfwz6ruo9C8vHfBKs9nCHsdUHLi4JhbCX3n?=
 =?us-ascii?Q?QkCC+4NthVNGpmeAGb1h2sTZVF+E5+UrXpbuZFX3E6yJbEDxMd6yr3LqXEKv?=
 =?us-ascii?Q?NyBu4hiaRAKloBVQi75ObDXrT+6AiBogdZVLDnnNj3rBs0eIC1B3cMj/p++3?=
 =?us-ascii?Q?yWSfMmNhaMemBF3ftpT/UI3q7nL0w4waV3qHFwVINOnteRKoh7vohAKOuXYY?=
 =?us-ascii?Q?rmJxf+dy3nAJirW8ayHhTu/XsHZoe7KlAJ7UOe7acRy8xBUOJcBnYuYhLStk?=
 =?us-ascii?Q?Mhz+QTTq1zNTHC2N7ekJ3GqEHpsjA3AqmsQgaptRCdwbbvdvSOY2Ov2RCsms?=
 =?us-ascii?Q?r4mhrSMSZqYbVxKkUM8N0139RvbzdpWorRBgfnhFm/TA6n9p2qnZH3sMt1WG?=
 =?us-ascii?Q?f4HwbJq7c0dIdneET9n9LIcDXC5AgcBYEJIooImt/jNytIrc0T1935r4aH04?=
 =?us-ascii?Q?ESYgx7x8wpa44clP+DOcSJoClv4gfMvr33VsNWbj7jXMcqr2?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f195252-bf0e-4cf3-9c46-08df593a5497
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 16:58:37.3384
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lExe94jQ2PEMfc+RVNoGKWj6jhxxFnuR51rhBVpNNktk5bYrt/643JNbIL63aqOX1VAPxObBCHBPDnzv0uH+zA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR12MB841838

On Thu, Dec 10, 2026 at 10:29:59PM +0800, Qing Ming wrote:
> ipv6_rpl_srh_rcv() rebuilds the packet in place to reinject it towards
> the next segment, but the layout-relative IP6CB offsets (nhoff, srcrt,
> dst0, dst1) are left describing the pre-rebase layout written by the
> earlier hop-by-hop and destopt handlers.  Delivery then resumes at the
> stale offsets: ip6_protocol_deliver_rcu() reads
> skb_network_header(skb)[nhoff] one byte past the skb head when the
> hop-by-hop header is long enough, and xfrm6_transport_finish() writes
> the same stale byte on transport-mode xfrm completion.
> 
> With rpl_seg_enabled, send hop-by-hop + destopt + RPL SRH
> (segments_left=2) so the swapped destination lands on a VRF device's
> local address and the IFF_LOOPBACK self-heal, which re-walks the
> compressed header and fixes up nhoff, is bypassed.  KASAN reports:
> 
>   [   49.046030] BUG: KASAN: slab-out-of-bounds in ip6_protocol_deliver_rcu+0x10b1/0x11c0
>   [   49.050097] Read of size 1 at addr ffff8880072ecc08 by task send_rpl_kasan/196
>   [   49.054671] CPU: 0 UID: 0 PID: 196 Comm: send_rpl_kasan Not tainted 7.4.0-rc6-00040-g07aa4b02beee #1 PREEMPT(full)
>   [   49.054697] Call Trace:
>   ...
>   [   49.054814]  ip6_protocol_deliver_rcu+0x10b1/0x11c0
>   ...
>   [   49.054882]  ip6_input_finish+0x193/0x390
>   [   49.054893]  ip6_input+0xd2/0x1f0
>   ...
>   [   49.054972]  ipv6_rthdr_rcv+0x2616/0x4530
>   [   49.055099]  ip6_protocol_deliver_rcu+0xb82/0x11c0
>   [   49.055146]  ip6_input_finish+0x193/0x390
>   [   49.055159]  ip6_input+0xd2/0x1f0
>   ...

Please include a decoded backtrace in the commit message. See
scripts/decode_stacktrace.sh

> 
> The doubled ip6_input frames are the reinjection: the outer walk runs
> the RPL rebase and dst_input() brings the packet back in.  The read
> lands 8 bytes past the 1024-byte skb head (kmalloc-1k).
> 
> Recompute the layout-relative IP6CB offsets once the compressed header
> is in place, the same way the segments_left == 0 path already updates
> them.
> 
> Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
> Cc: stable@vger.kernel.org
> Signed-off-by: Qing Ming <a0yami@mailbox.org>
> ---
>  net/ipv6/exthdrs.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c0..ad82514dd139 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -602,6 +602,14 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));
>  	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
>  
> +	/* the rebase changed the header layout; recompute the IP6CB offsets */
> +	chdr = (struct ipv6_rpl_sr_hdr *)skb_transport_header(skb);
> +	opt->nhoff = (&chdr->nexthdr) - skb_network_header(skb);
> +	opt->srcrt = skb_network_header_len(skb);
> +	opt->lastopt = opt->srcrt;
> +	opt->dst0 = 0;
> +	opt->dst1 = 0;

network_header[nhoff] should encode the protocol number of the header
that the transport header points to, but with this patch:

network_header[nhoff = 40] = RPL.nexthdr (e.g., UDP)
transport_header = RPL

The bigger problem is that the RPL code doesn't preserve the extension
headers between the IPv6 header and the RPL header. So, if you had an
HBH header, it's now gone and IP6SKB_HOPBYHOP is still set in the
control block.

If we preserve the layout of all the headers between the IPv6 header and
the RPL header when moving to the next segment, then the information in
the control block no longer needs to be reset. Please try something like
[1] (and run local Sashiko review [2] before submission).

Wait for the AI review [3] before sending v2.

pw-bot: cr

[1]
diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 843f78d2c6c0..ca0b0148dfad 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -484,7 +484,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	struct inet6_skb_parm *opt = IP6CB(skb);
 	struct net *net = dev_net(skb->dev);
 	struct ipv6hdr *oldhdr;
-	unsigned int chdr_len;
+	unsigned int chdr_len, nhlen;
 	struct in6_addr addr;
 	unsigned char *buf;
 	int accept_rpl_seg;
@@ -580,10 +580,11 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 	ipv6_rpl_srh_compress(chdr, ohdr, &addr, n);
 
+	nhlen = skb_network_header_len(skb);
 	skb_pull(skb, ((hdr->hdrlen + 1) << 3));
 	skb_postpull_rcsum(skb, skb_network_header(skb),
 			   -skb_network_offset(skb));
-	chdr_len = sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3);
+	chdr_len = nhlen + ((chdr->hdrlen + 1) << 3);
 	if (unlikely(skb_cow(skb, chdr_len + skb->mac_len))) {
 		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
 				IPSTATS_MIB_OUTDISCARDS);
@@ -597,15 +598,14 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	skb_push(skb, chdr_len);
 	skb_reset_network_header(skb);
 	skb_mac_header_rebuild(skb);
-	skb_set_transport_header(skb, sizeof(struct ipv6hdr));
+	skb_set_transport_header(skb, nhlen);
 
-	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));
+	memmove(ipv6_hdr(skb), oldhdr, nhlen);
 	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
 
 	ipv6_hdr(skb)->daddr = addr;
 	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
-	skb_postpush_rcsum(skb, ipv6_hdr(skb),
-			   sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3));
+	skb_postpush_rcsum(skb, ipv6_hdr(skb), chdr_len);
 
 	kfree(buf);
 
@@ -635,7 +635,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 			csum_replace(&skb->csum, (__force __wsum)old,
 				     (__force __wsum)*hlim_word);
 
-		skb_pull(skb, sizeof(struct ipv6hdr));
+		skb_pull(skb, nhlen);
 		goto looped_back;
 	}
 
[2] https://github.com/sashiko-dev/sashiko#quick-start-local-patch-review

[3] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210142959.254926-1-a0yami@mailbox.org
