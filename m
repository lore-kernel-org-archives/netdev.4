Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797796309;
	b=yGEg61FlPcAfyW3moA42z5p0oh7y8MJqXCPnptIP0ZtiISwOdPqKuk7aTD+1S3Igavz2
	 hxhWDk0r/NCXtuncMPvABc1G7JDa9b440sAfGqPI98+sEsXgPEGoJ3p778rc8cBIVjf9U
	 snelhP4XPfPx/bx/TCcOSayD9cYBCYmTVhmN2WEIfqVg1Qb3/rFoNg/EJUxNKSQYsP06d
	 qMEJJxSad4fybUuF97ABVzvPHtHTKffyhuDtOZavkGxcmv9r4oOfbmry68+qR08rWXGjW
	 NAstDBAMrb9S0j5cCkHOCq9Y6Z//giIanvbSNiwKKPAhJU9pFvIyWuHmwOMcLZcyL2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796309;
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
	bh=RS3gPaGpbTkYaKWUh442drFekcmJHbQ39qRpZUw9zCo=;
	b=1HIDIS1uHFZ0BrVWHRpgPai/yzHtaPhjDS1PdidomcK4f2zqC6Ihe6eTzcpTUtJHqpy/
	 FPxWRywgKd+YH+fNn5y6Bhmyn2N+3L3FTlCw/j6mOfzfa1o5enWwz2U2/qK7RV9Mb9GEe
	 vAMjNQ+fCi4mJSWm7xiEWbi/JisHIsrPmgskHATrJsyZzfsJm5bazhUh7H2zDcZnjFMRo
	 X23+HgobmLEXQLrELXiGDeQg1COowI4GZ6pQWiZmZXVqxQMS2nYZCmSNeoiyeZ3gNgIJ0
	 Vtu3rUXxe39hUR4a0iHnDcmIJk9s7hjMvFwmHS1MQqYH9sMSJNuWCcfjgWG5vMwHGLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=my1RgSkt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.13
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012013.outbound.protection.outlook.com [40.93.195.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF62606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=my1RgSkt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j9zX+lUidNTX+JlxtZKctGx+1vykbVZiZaSJXGnH84nhmF7n5IcGoxJiVFXk2fj4tWs0YGGnz0acyDK1j0YFeWuo507pmY+4YRV3VH+YiI4uyEJdwHJ7X3CKYFcFZt0RwLDHzoZi3EGFLdIHZCvKmgzVVJPbi6S2z7PqAgZqS03qMXWoinc5itoXDRX+Liw3LGsS0HZGo4DSbHR607gbgqCA8VhnxeBemZWqMQrcYhT1IKIsmnRAVJSB9/rcWnoqZNc9ynzZOOnu+2UQqlylbXGBSKAQoU+jyDqF3hc2IiSoTiCxXCIY2EQZb4GmfNO30HKUV+WIMck6WkOHw8OXfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RS3gPaGpbTkYaKWUh442drFekcmJHbQ39qRpZUw9zCo=;
 b=jdasM8eiuBaTuxJNDj3Aojr1S6p/Jfm+SeBbV9X2qFWjFYpG0kzeEnMD2anCqO9JJDVYHH1qlfu3Cp5Axbx9NDmrjEMkluzfnQqWn0DzffcX/xsW3d5oZA4JfquxKXvuIu3ZMKhVl4lBMgMAMu+XLziV7A1TcwuEutpgn/u5Qd33pC6KAB3NSFn2eHAwK1y6QNwPnOIrYqxTEJW/+Sd0OypTTbB6ZTJ86AR5P0n/isMUPYD8xzV+UV7jW53MFVuEvLaIGQVX++YMhOcGxIATciEJns3czXP/gt3o25iWu+QgqwC0AmVOrQ42P9d6PkCzkC4nk1MDrXqc+Ml2IHW0Ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RS3gPaGpbTkYaKWUh442drFekcmJHbQ39qRpZUw9zCo=;
 b=my1RgSktqNue/wzirALDP8l+pJ7NQVYxe4Zn/ur8d0dWosuK5yD3VlOjDt9SI068p8TapVaC7u3siWXfu4UGIMIqj2IwugP4obvTVE0BAm9oKSpOcun21MNbtcEP778aXFNRH/RaKVnVWq5IzSbi5y9Ag2OjgOyDdskQj4eUmgtZ5t6gvFibC3w2RMTTZ3SSAE8uRSzVEVLHwJxixTsczfIuyu2VjfbLmQxrS28x5QwEFTtR7gSyT7EIs8MPFWv16cqD+fDRpE8MhEthWAJKCBl4sUlj4Jk2hwEJEN5/t/REMVnarC3Pftp+Ebiuz5TRCruLcCap+AXVq4+mgb3PmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SJ2PR12MB8691.namprd12.prod.outlook.com (2603:10b6:a03:541::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sun, 20 Dec
 2026 19:51:44 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0731.009; Sun, 20 Dec 2026
 19:51:43 +0000
Date: Sun, 20 Dec 2026 21:51:34 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	willemb@google.com, horms@kernel.org, vega@nebusec.ai,
	x24n8t@gmail.com
Subject: Re: [PATCH net v2] ipv6: cap RTA_DST and RTA_SRC copy size in
 rtm_to_fib6_config()
Message-ID: <20261220195134.GA642943@shredder>
References: <20261218191836.4000637-1-weir@nebusec.ai>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218191836.4000637-1-weir@nebusec.ai>
X-ClientProxiedBy: TL2P290CA0028.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::10) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SJ2PR12MB8691:EE_
X-MS-Office365-Filtering-Correlation-Id: e038a642-d768-4707-a72b-08df5ed2ac23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|6133799003|22082099003|18002099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|261026135527099003|261021123027099003|261021135927099003|261021130227099003|261021121427099003|261022115727099003|261022075727099003|261022105027099003|261022113327099003|261102123227099003|261021133027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/9BRteDJXRd33970JkR7bV1KOf+sE6a4FEQqsxad9v6yi9Qo7IOqHVwnYIJme0mVPNB7oEnuejgeWLHsnf97mxN3RzoYQPVNu/+n106toSTQY6KUe1zuToE6b0FQRy7xoWN4Obg1x1eSCMprqsMeibNvFKLbUEoTFGlenO0OTw9lvZ75JBKxAf3f5TOZf/l4YaqTxolLWYGsbbSEH9sxKnE/SSh1YO2jfyxq4xVY1OzvKBxUnLhQlJFP5wmPjEl11sbObimd1nquxomUwuD4ZEOd6oEEyZe3uot1weKJKM9ua448scSph8+o1gp53pfzfnbxYH7MZwCjJ/PCMkGpYh5xR3yUOPA29FKWG4pnJG0zAkAeoVDZMktmIAuCbbfFOQazI8AxNJDQmtabhf7GDo3JAetl5M1DSNg0ABB8vrO+X3tKxqGr8+7DLKT7pujfNr5sy++kgumUUP+HX/RBhXT4kmxYWaA3waZsn/qUYPdtpp+F6LHc1mVOCudUos1Z2k6Pb21GAZYviZmp76/JJgVwjuqQ1npP8xFk9WdOz3I+vPgVAaqSTtbbZxlBAf3DBiS7IFkk8Ip384agj3UOIG1brWiDX8C3t0IALSKXsMfPkbJYq33Mxm+4W+gHJ5j2QicpQnyhuNy0jU0k2sWbN25bp4uIIImQKjSjmI0pcm4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(261026135527099003)(261021123027099003)(261021135927099003)(261021130227099003)(261021121427099003)(261022115727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261102123227099003)(261021133027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?i0dhOuI3KtYhup6BnpGqXmSHwGhJagDX/SkUsfBD/FSEMwVUe1FWJE2lMDBQ?=
 =?us-ascii?Q?gRWBeiZYilNsbCnQZe9H0mR6/tUs7i9+YIItNC1goQK4M//hqLNuU5pw3UI2?=
 =?us-ascii?Q?OBxRyDXG/j6oUCBSE15kNJs0WJkMfMvYH8DJ4n4Sa0tDDjQTA5Jg5c9LYTLG?=
 =?us-ascii?Q?BZIF42g+Yo5cKQxWt/tA6haXb+iS3eX/LrrjRjNRyK4V69lcgTWTpb5tWl9f?=
 =?us-ascii?Q?VoEIRI7yollSFH9hqZz4VJdH8DB/YwoGO2vf5ESmbzaxcK/757YskdryWn/d?=
 =?us-ascii?Q?1FkhFltAIo4wVULEIbQ45eHMyWqO7rki4fltHHK2yEOMFrfyJA5He7mas8ci?=
 =?us-ascii?Q?i3gMNZCUm/AiwH+ZaL0CkLeFXrp51Wr6wvBcTfheBUqZDwipAE8XPQx+/jGu?=
 =?us-ascii?Q?3yjBF5xVe+Bnk7ELsCqSpUhGKxokLmE78+H5/MiYwDiVnMw7ThdC9fK9S/26?=
 =?us-ascii?Q?MfYCldhOnbBjImxYgJIG8Qai4JcQN5nMAv8JxSWhXACU26C+S+mDE/PdkMfL?=
 =?us-ascii?Q?/nDkQzUwXyPLIRKpoaj4IuZdGuQHyrAeY3PZq79HfgDRAaQ2sGLsVQBQu42z?=
 =?us-ascii?Q?b8oczLiwIiGF2YZnqBBbf2WpzhnbpBFWaHZKLviLgDaZSWd6n71ND7rOCFcv?=
 =?us-ascii?Q?uNimwuhlnNrNULU/6blAhonppZfFjW4g9vvRDRfC3LXtWKUZAhrp0Oz59B/L?=
 =?us-ascii?Q?uOUleduEXoCrlKUx5DaiZ4rw0aRGMytmw1uHJoZdW5OcAFCijiGC9sCaDagR?=
 =?us-ascii?Q?7oTRNxJQH4vrx0LNhDVBOeyKt174b8KEaY4hgxoDicVBKaPI1FID4CQY0V5e?=
 =?us-ascii?Q?hBDuhBqdKapfYTFsWDpZ8aI4cdct2ul2LWVm1huC0xxy8MsOhpjj2ZoGn/7x?=
 =?us-ascii?Q?9cy22P5Nt82b/JSUI1kwDNC2MmCj7zvDWVc9J8bzDIUplDjAUhn8obrtnWaK?=
 =?us-ascii?Q?cbPYBsGvO82dKcMtYk+aeZrYLOU9J0XTKPJTfJPNidJoFPT5bVQmfigY+RNF?=
 =?us-ascii?Q?HPW7pSIoSO2jtXgjv+dTtTWEUDxjjYX2XlaHZ0YCIza3rEyjfSdStQH8+VZA?=
 =?us-ascii?Q?bYXKGXIaoyVRbEJRBouWH/6E17gI6CZ9BN9ZZVJKmKn9rF+NFAvyFQykdpbh?=
 =?us-ascii?Q?3GMGAKFLnUFa2R1H+Op/sf++7quWYiprMR7wjmj6QSZlAyttphsmMR+6jYW+?=
 =?us-ascii?Q?HfM1nN7EuzGkcQustnmK+V/avATq0wRO0RWMjIoHnk9HdsGhXPeTD960QdqS?=
 =?us-ascii?Q?HEsZDMHelaTHGnG89wVfiQALZapR1v6lSsTSLZD4JLYhFaXVFKn0nvh48JR2?=
 =?us-ascii?Q?VzMVALYuYMNQBarIJMejFDW0lkIXiYwv1+yOoD9X7d3D/KfGC/95yh8KQX1m?=
 =?us-ascii?Q?OP6i/sftORkRTdlN2hLuQIeEHxakPn3a1NlZiZ/Fx/tSBWBAwlNJonOEc/kw?=
 =?us-ascii?Q?x8PwQJauZB/DchKNSqOch98Noj1WUjB/An+uQzStgfnj0J44kV/Uj3eLL08w?=
 =?us-ascii?Q?Q7ZBxF23bJfkHFWVE2TaTRU6gMrrlViJzqgFrLwyNeawuIZttjCjjpwOkxWU?=
 =?us-ascii?Q?5/U3PKMc5U3c/gzxIZkQnI/U0sZoUL0TJm8VrYOAlTlwRcYpTJjcc3B4v5/M?=
 =?us-ascii?Q?n81fYakTGu0ncw8PyB+IU3PPX/CR5rb8aYy7FT/ukd0OhPJbn7IrDj0b9EV2?=
 =?us-ascii?Q?0ubjXOcvTgyTWoENEMlDP2sOvPZYmBq6XTpFRbuErYLXIKyQoXK8+AIDaMAf?=
 =?us-ascii?Q?TvMAIJUUdQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e038a642-d768-4707-a72b-08df5ed2ac23
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 19:51:43.4838
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uv4LwrsPp91qer5gCaqeyRRxL9X+mgA4doVBhcsrkDNiSVrU2IIs98N1lyMWSf+CF2BwZfXSN92qNcjP2XawSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8691

On Sat, Dec 19, 2026 at 03:18:36AM +0800, Ren Wei wrote:
> From: Zixuan Wang <x24n8t@gmail.com>
> 
> rtm_to_fib6_config() computes plen as (rtm->rtm_dst_len + 7) >> 3 and
> (rtm->rtm_src_len + 7) >> 3 before prefix lengths are validated.
> Because rtm_ipv6_policy does not cap RTA_DST or RTA_SRC, a prefix
> length > 128 causes nla_memcpy() into the 16-byte struct in6_addr
> fields (cfg->fc_dst and cfg->fc_src) to copy up to 32 bytes,
> triggering a stack out-of-bounds write into adjacent fields of struct
> fib6_config (including from fc_src into fc_prefsrc regardless of
> CONFIG_IPV6_SUBTREES).
> 
> Cap the nla_memcpy() length to sizeof(cfg->fc_dst) and
> sizeof(cfg->fc_src) instead of rejecting prefix lengths > 128 in
> rtm_to_fib6_config(), preventing the stack out-of-bounds write without
> altering existing RTM_DELROUTE behaviour.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Reported-by: Vega <vega@nebusec.ai>
> Signed-off-by: Zixuan Wang <x24n8t@gmail.com>
> Signed-off-by: Ren Wei <weir@nebusec.ai>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
