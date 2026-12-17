Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520138;
	b=UFqt+aKYe23BZbmt+HWBakrYGqUMuDGnqFPmE+CNn9s28uQraW3s7kBoFHsAHXmsIVQj
	 21EuRMDUzKKT292FCpa6K/nv/Qx3+IkxIrfggU1xgWAvu05PBOiroAeCR2lDi9ByUoXec
	 XY4BG9RhIjSdy/yu453owuisECiKG2nDw+62idMsWClR83VDlkOZKtvE0yQNOyqF9s+L5
	 sPxP3D9louZ/nyLZZ6N0YUyoe7rrkglSp7Dn+5SXtHhafSzMIFCn9Y46Dtj3puAH0W4v1
	 WB5X4oz+6mtwr349ZRhuSR6DzCqJZ6ror5fp5TaW3BeEHnqCsM3ARYQjC3Ee91xVhSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520138;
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
	bh=ycOezO9+V6iUcDj4oHRhMZr2m6bLyR5ML9cnfkM3ttg=;
	b=QZPi/2d/ZOjBLH5IfNWg7PO5jO4Q0/VvAuaRruNiTi8+vFaW+QFMZDqFy+opUo85wlKE
	 RKqr7TJ3eU/SRAjLUoueH9iN24GEF38HMj3aZg1sOKK4pnWHg6QmsImLJejZ7HZKvM5D3
	 F+4HCE0Sy3m5r3WjcGDE41jNhkORt1eOCAO5O62C7wjpZ79haD4gshHDJI/TmSt85BICV
	 Ga4fd+YzoONlh6rb2q+NiDEoo19hEovxYVGDD6U35A78MQfBTF/iaFDwIEUn58J5QatOM
	 s7PnPgqu2h+wVbgpEQyo3QoeK32d6+wlNGJRh71hQaPpGDxxMRUkyc4JYP8uWhTj8kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FikcHhMh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.23
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010023.outbound.protection.outlook.com [52.101.85.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA30606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA30606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FikcHhMh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kwBaKBHGjYs3hrVjYTX9ACxpPjrdFl/au2q4grZXKnjcxRuDEE7i3fLpt8BM1UvbuC8uEa/TvdUkBb2v7kd9dlPMDQ082LUHPPTYyEnJN+tZCB+NmDIJNl2aWfXUTOwh6Ql5KE4eycJ1qDjjQq/ypPMkFT+a19ce9ZVqfq1zhGINwaxtGA6X/kC7mWMXHlAFFMxg8UAOLW1h6kwWf9f46vI9HhYKAlKxQ1wc0/6Tj/Vw48160IAN+fb4NHey0XwTofxFXPO+cTZGg3zOrwQIl+8MPyCUEJwf1RlvQHXfgU8B7WJmuz7HOoZZAOWulityrAVHivb6rXTvVxU/P/Ve0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ycOezO9+V6iUcDj4oHRhMZr2m6bLyR5ML9cnfkM3ttg=;
 b=rIdpcu/QlWxAIKYbJ/s4zolaxGpXK4i001cKZwGVcPMTDReFIMoqDBlEijkI+Af+N8wOYaZSgfGe5Je3EXUgC2S0HvrO5d5/eCDQeWYVMIBlZYwLYvuHecg5X270pQ6ecd6rmksPqu1E2V8N2nvCUwEMseNHG7kCLBuMk0lPaJM4KCjYbnCteZSQhU0gLXvEv/AisyBFVqNJtMG/BFpetLH2FU4QXDsVQtD1/AGA7bdO0G9sQEzwy+Kk0cUs4Tu3Q1l8NJRA3/ixGZX1lwUio1SQq0LS5cV5RFI26oBaUehIxPWtt0AwALNK71Zw0TT5SQXdOs6rm38n1h/TT/HlaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ycOezO9+V6iUcDj4oHRhMZr2m6bLyR5ML9cnfkM3ttg=;
 b=FikcHhMhe8oQ8vFWVJJg88VneY4WAbPon/cq6+mgGax1UYVdo9TNhpGNG95Zu+euWIR0if4A9ZJloDnzsq6m+nXx6t2rnTqEBJROGm7TFsY+Mrrj1veJ/5Pe3cVB14CqvxBVrgYsNJJuedrd7JLSdPlhFYpArOrsibpMWc7Cc5KkozNtH+t4mYS+olNwfOp3szcRvIwqQ7Pxp0Qv0Av5L+jy/NSIpr0zO/2X8A4gugQNArwT/XLpxmUFQywqTQEYZWRuqn8V05yGfylRT34tNfAlSeGLglQ57mCw+stYyqKAgMq0CqxXRjGHbd1i++ZNe9niviA8yL0mAGfvY61cFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DM4PR12MB5964.namprd12.prod.outlook.com (2603:10b6:8:6b::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Thu, 17 Dec 2026 15:08:49 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 15:08:49 +0000
Date: Thu, 17 Dec 2026 17:08:41 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Qing Ming <a0yami@mailbox.org>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, alex.aring@gmail.com, netdev@vger.kernel.org,
	benquike@gmail.com
Subject: Re: [PATCH net v2 1/2] ipv6: rpl: preserve the header chain across
 the in-place SRH rebase
Message-ID: <20261217150841.GA2668595@shredder>
References: <20261215134005.64036-1-a0yami@mailbox.org>
 <20261215134005.64036-2-a0yami@mailbox.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215134005.64036-2-a0yami@mailbox.org>
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DM4PR12MB5964:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d92a737-791b-4ea4-72b9-08df5c4fa773
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261022105027099003|261026121527099003|261009221227099003|261022075727099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|4143699003|56012099006|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Y/BvwptD4FZlzD3G0KOQR4j7u3LmZYGrEHbrICMqKmggi+hO9jPKIgK65fy5x15PXhts7dpSt9jdiUgFdvykGwMpAqFMOTIXAouaW5gEdY76rTT1JoxK7YFwH7CE1k6VGPxVN64YfZ9QbKw0itqRwCGhpHYp3QbNjGsOT6ea3Vl57wZaeqCIrwdlIJm5ow2MhXOjf+jgdcjucaO2jHbNgVldwqiDQ8VLov8ObiCyxdvt0i0a427REmhcxLe8lVzLtYJOyCNPiLdcn98oKh3YBww9P9SOrcW9/XUF+E8O0YfF+jefBbykTD63C5RlPQa5SPaWInGvedd1SJh4WiITaLU0Fbxm32M2Y+XsbUS/mojJq6gNfh5fnMyjOBybK43GTsda97oqnQroUhRZLBrp1Sr5w/CqSsZ5HrJ0BgyjculapG2J6h76e2+4E8WW4aIwIzwGZyOswZS1xZwhsKj3gIjsVMRlFXjntbHToePkjNyOr8csOnL0kutR8f5Sv0AHsPTfWCnM4gtsnvQWTIRe5v4U5i3xIrSTFU68sZTOrsG4yww1zo6suxOyFq3AvzKJd7/ZAstoCDe+SH8qCV1cpEDgNhqtAjycTiZJyD6kIlVJVe5Ta1J0Gu9bvXcrs/6/Jaymo66vzvjhCk/HZcKGuPvcS4GrISlLSmD75Fx86BE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026121527099003)(261009221227099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(4143699003)(56012099006)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8dyOaXhuGOHx3jeQgR9ztDLjdkfMqPaNA6H5UCFjR+bC/QiA/RbAqFg2FOpa?=
 =?us-ascii?Q?4TmiSOqAVFaPwbFsA13LY2mlv5jGLpVC/WUB0PzOW0g4xLZAmd/UVa4TZEv8?=
 =?us-ascii?Q?jaMjJmhysuunTdxJ2k3S5BS77DPL4/ISmFvGg7BKzBBkYL/5bDB0xbCByObH?=
 =?us-ascii?Q?gF27h3DtE6UsWNHZKI+IG1U2FUI0XAKQBaNq+OzF4kLe9o2A6DXLRVJk4O9E?=
 =?us-ascii?Q?lFlSTGDygiu1JTHqFYMsIAxd7ZaNuoXIMolyAFExRJa1/jLeWvY6bc31T9w/?=
 =?us-ascii?Q?Y6x2HvtT1MiGfOIwCpcZfrks9EzzRccV7C+M4afcPo+IpFJugCB+1q/a4pjr?=
 =?us-ascii?Q?F8YUWgMSz2/l92+JdpRUdzLej1cHgzvac1ONhalIz1CL484l1F5xBdhtcTjZ?=
 =?us-ascii?Q?j9B/StRq+xekesJBvHg+41iRfz4rmkGIG7a570/v491t4sSE3WuaM2lzhT7d?=
 =?us-ascii?Q?1+RLoejU7Ps1D/Qylh7dBsb14mZGXlB1qmkCpdQdNjGMQf0oez5i3srBM+mS?=
 =?us-ascii?Q?G7VtUXXhEjVJovsvAXugkIxFBtGIOlU0K2vv1Mw3VsrccdFFyVmM7qQ+OZ6B?=
 =?us-ascii?Q?DQtT6w4kKjx2cp+CzgClk/8Ql6P6rmWuxUaqrvEY1KeQ9DxcUo3cidKBWYNY?=
 =?us-ascii?Q?IQBDe/SFBUFTBc+fuXkquk4LYXxXV6eJKT8D1ci+fTNNOgKUem2RxGNJJMFC?=
 =?us-ascii?Q?2yzYrUnvjraeaJNgCI8cYKGfxahgVE6VBoLJEFqyougpy3zDCFuRoF3uL5w4?=
 =?us-ascii?Q?pNC7Eifv5o1GIUxNC0+8ECgXvCmiYW0yHWrLU3nAWpyOPRZon1pGedUsohIS?=
 =?us-ascii?Q?iLCnlTgHYdT5WSUOe98XI9S+9Jv1WwMrolWllqzjFaioEUiWv79npOZsPGHs?=
 =?us-ascii?Q?9Ehqxh8kwzvzLdpDMEb5fhNQkfqiNL1kDqaAL6BhD8vt7f8lwCdztFFtLHt0?=
 =?us-ascii?Q?kww4DiRurM+s8ZvhGGWQkSUKZnlxt83VLRiqWS+q+caS8g41crsk+9w8CaxZ?=
 =?us-ascii?Q?KCJ+sCh79K81h7QFjLVPg9k1dIacoqSQB1ENqiS2/6oAW1nnOlqMxL9L8vle?=
 =?us-ascii?Q?84ZOwyqEMGGGT15YaP0WuYoXJQjF99DK+gQ6cZo2Ysdu1ZvsIQoX+To0I8nJ?=
 =?us-ascii?Q?V+hGKE5Xirf8hsEj9xtjxYEX+r6J93qxN4qcBwmn9cpO/XGLKrZZLW70yFrn?=
 =?us-ascii?Q?OcvuhnE68W30xe8fTfPyPPOWyFGkJcQRAH/ZsDNG+V5ra7phVnNFn04s3aBH?=
 =?us-ascii?Q?BJ5ZNHC80mympluwM50rP5CIfL4kGanQM9VZOib57+qmLh9H4ecbngNk3kAv?=
 =?us-ascii?Q?2gCaJai6Dz+TtHFBa4TF5FhJEtQTWsdn7YnMX9/a25FhO3ahELLjCUNpdVQT?=
 =?us-ascii?Q?kTyMyGMKaAQizohU5izJ+DkcQzpg54TuvtkICgi+TC853RB3ePaXu3VmcVkZ?=
 =?us-ascii?Q?WRrJGtnV6JMsbqyyOMOQ01EAP95V2YUuVWsemC+6mkDBQBT5THvl90HzxvW7?=
 =?us-ascii?Q?cHEEGQz4FFLwWk3qluwpbRWnWakng2svWtsuptIe6rjBvgN30O/rgrEBzTLS?=
 =?us-ascii?Q?nAkUC9ItMaY9aaPj8+IcJY2IaUCgvnXWgLprQCR8KCgUQxS9PSPal6Wf/PHu?=
 =?us-ascii?Q?9FKE/iIweFk1XL1eEGM8Xg+HFtvmFlvU2Hj1wriVOlIwb4KPhjc99N4hKILd?=
 =?us-ascii?Q?uD9w6NuGQWGO5SlpZh/7V4xnSo7wUv4anY5Mlii5flpwxnEV?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d92a737-791b-4ea4-72b9-08df5c4fa773
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:08:49.3995
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DZ64ttnaChYbVPZ0sXAH9jQRk63oG4LILt3YYBhZh8AzyvoAfLMuh2PRFavYazwQObV6rJfWbrfti33iBKvCuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5964

On Tue, Dec 15, 2026 at 09:40:04PM +0800, Qing Ming wrote:
> ipv6_rpl_srh_rcv() copies only the IPv6 header and the compressed
> RPL header when it reinjects a packet.  Any preceding hop-by-hop or
> destination-options headers disappear, but IP6CB offsets still refer
> to the old layout.  With a sufficiently long hop-by-hop header,
> ip6_protocol_deliver_rcu() reads skb_network_header(skb)[nhoff]
> outside the skb head.
> 
> Send hop-by-hop + destopt + RPL SRH with segments_left=2 and
> a local destination on a VRF device.  This bypasses the IFF_LOOPBACK
> re-walk.  KASAN reports (decoded with scripts/decode_stacktrace.sh):
> 
>   [   57.048780] BUG: KASAN: slab-out-of-bounds in ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:423)
>   [   57.052844] Read of size 1 at addr ffff88800489dc08 by task send_rpl_kasan/201
>   [   57.055982] CPU: 0 UID: 0 PID: 201 Comm: send_rpl_kasan Not tainted 7.4.0-rc6-00042-g3caa9b7e43fc #1 PREEMPT(full)
>   [   57.057502] Call Trace:
>   [   57.057510]  <TASK>
>   [   57.057598]  ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:423)
>   [   57.057628]  ip6_input_finish (net/ipv6/ip6_input.c:538)
>   [   57.057640]  ip6_input (net/ipv6/ip6_input.c:549)
>   [   57.057652]  dst_input (./include/net/dst.h:471)
>   [   57.057717]  ipv6_rthdr_rcv (net/ipv6/exthdrs.c:615 net/ipv6/exthdrs.c:696)
>   [   57.057826]  ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:479)
>   [   57.057877]  ip6_input_finish (net/ipv6/ip6_input.c:538)
>   [   57.057888]  ip6_input (net/ipv6/ip6_input.c:549)
>   [   57.057958]  ipv6_rcv (net/ipv6/ip6_input.c:351)
>   [   57.058105]  </TASK>

Please trim the timestamps. See:

https://docs.kernel.org/next/process/submitting-patches.html#backtraces-in-commit-messages

> 
> The doubled ip6_input frames are the reinjection: the outer walk runs
> the RPL rebase and dst_input() brings the packet back in.  The read
> lands 8 bytes past the 1024-byte skb head (kmalloc-1k).
> 
> Copy the complete IPv6 and extension-header chain before the RPL
> header, using skb_network_header_len(skb) for both the copy and the
> header offsets.  IP6CB then continues to describe the packet, and
> reinjection can process the remaining RPL segments.
> 
> On the 1/2-only kernel, the 20-packet test produced no KASAN report
> and entered ipv6_rthdr_rcv() 60 times.  UDP received no packets:
> Udp6InCsumErrors rose by 20 because the pre-existing MAC header overlap
> remains.  Patch 2 fixes that separate defect.

Please remove this paragraph. The info is already in the cover letter.
Also, "Patch 2" doesn't make sense in git log. If you need to refer to a
different patch in a series, then quote its subject.

> 
> This was found by AI-assisted source code inspection (Claude), during
> a targeted audit of the IPv6 RPL SRH receive path.
> 
> Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Qing Ming <a0yami@mailbox.org>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

> ---
>  net/ipv6/exthdrs.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c0..ca0b0148dfad 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -484,7 +484,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	struct inet6_skb_parm *opt = IP6CB(skb);
>  	struct net *net = dev_net(skb->dev);
>  	struct ipv6hdr *oldhdr;
> -	unsigned int chdr_len;
> +	unsigned int chdr_len, nhlen;

Nit: please maintain reverse xmas tree (my bad).

https://docs.kernel.org/next/process/maintainer-netdev.html#local-variable-ordering-reverse-xmas-tree-rcs

>  	struct in6_addr addr;
>  	unsigned char *buf;
>  	int accept_rpl_seg;
