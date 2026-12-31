Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798727519;
	b=VVtMqjeFq0CPQleLUUfSPrqtX4OiDeVi5XLVvKrbNVe+K4nEjnNNTQ/1P7h0LuYafcEo
	 aV7Xyx3jUDiACDjOB4UqWd2EmBrP9rppeiT7e6YzwtTchtPJrE5aM/OQr4lr6tZ7TqzcK
	 JLvytwBaI5Lgju9oUYwm6zxMW2ePwP9YkyKkUGd+BA8makVN70MCkC4j64/gOu/yvym5j
	 5qsfzWhAtnHMDiYDwQA4JBTWFSW4KsL6DdnWiwXFTTjuObicUUN2QuH0X/NQu+SsMs0xf
	 zWzgkW/slmwNMtGr0XmTpZ/rmRKsfEfi85ZolG2FPQKSa0mkvt1dS7aDZsz4shzdCKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727519;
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
	bh=6xmI5427JdHEW8wuG4QtQ2WUjXg6Wb0Nycn5wp97Wzk=;
	b=eg3AOiwbRHJGSVZj0BxZGmey5mh/x5kH+xjLke0KBkHwkAeQABKhxVnZsAovg/+aXwlo
	 lUppTCxnMk+jPM70zA+DN2SgMEpQVMargsbKN+eSq8Jykj//oy1xZib9F8kAz8Geni2h4
	 KA8cCNLQQzIZQyx3rnLYUcwbAxHhfp8K2MHJ0KKA8n9xHoHfx70SDCFBUOTV+VISYOTkl
	 htUwVIethkMeDXWNGLvt/62JdARZx2ocMqiuMOhcVVnAoPgwt5zaPuwk26FJbw6nfvvIa
	 EHUJolqRBUw2sD3WEZRMW4qHfoNTDa6CgJDvNyrQORhujLVjUC4lLUa1dxsYAlXu1YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NVFv+YCG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.15
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012015.outbound.protection.outlook.com [40.93.195.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A44B606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A44B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NVFv+YCG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uLtr597v96UZUnMQKfPQZIufJPN9jf37/qQoaLR8satEQJjuoDlQ1jtV3HrYuve1guPpB9MhLblsG/NvYo7CGKHAugivwvoHZkn4abVCwLMxI1NFwVwr28Zs1Ewb5D6HC4BHkT4PJGK1P+NZg5DAplBrWB3YQvvpWxXqxg+pAAXBUTBA1fQHwN39WgpsDX5V3jeFalO2KMMJwENa6XZ/R+6LRnvV5MbIY3/x0/AscNfxebRd3wsC0RZUYCNYhiPJLppRicJJCQOf1qoimRsIeVA1Quxkq8kwbz0Ot+6J2OYWRM0xCMIgOfxTE+Kl8GzrdRz0Ie5KVZ2vqkjU5L3XfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6xmI5427JdHEW8wuG4QtQ2WUjXg6Wb0Nycn5wp97Wzk=;
 b=lo+tSpSZ2qxeZrxKZqqNy0ezUm/KHhnf7eYb9+kPZsoupJZecW952lCXQLFNxj/sN1tXmgxJWBsk67CLwbq5cpYmGpyaIj6HpSVD4lUlycDH8F2XiHI2w51hmEU34VF88XNZXjBNT/rj2AvsHxqXvSYmbX14T4ZyG5TsbRWei3k9QmPg/uOWeeqczoZ4qWthVBDk5FHTNGdBGqDK6Z+Gyp0qzXmA1vLpy9b1BaiVegmbfDdFKfwPGSQ+YRCo/zbecmPvnJlyXBxjlLEyLXaq00RuccXcRz9MgoZGBEs6rJuv9T1aQxwyAUB8C4PHVoouQzGI4JWqLf0kxfZGCaaFNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6xmI5427JdHEW8wuG4QtQ2WUjXg6Wb0Nycn5wp97Wzk=;
 b=NVFv+YCG/+xIj6ALxKxTx8FZiptc2m3Pi3N80vS5Q+1qjd3qUpAlcHGOYKIzT/39wzpJpH5XVppyogeStlJ5J8hIyUjM9FWFZa8VnH4xyoK5oKGbgnicaw4EeL2ZBQdxTCcsJFcqMwf8dqwhF1Wrlx00TMhQYxntjitvwIaWdqHkrhwYBRW0gmD6Cg3Mhjh9ZdWzftIn0hgP3kZ2F0gZMGmZR2scqkDyEAqKgSNNJMQ7qMUNJjSgqfh5ZOHohaxm3scuW1ciBGEg6jSBPWW0328p35OBVvZF8hnEIjVK+j9QbWzJlxub6O9jNhOgLemXKfXo2DoYACOxAQnT0tq3Wg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CH3PR12MB9097.namprd12.prod.outlook.com (2603:10b6:610:1a6::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 14:31:51 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 14:31:50 +0000
Date: Thu, 31 Dec 2026 16:31:42 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, justin.iurman@gmail.com, nhudson@akamai.com,
	andrea.mayer@uniroma2.it, mboone@akamai.com, alex.aring@gmail.com,
	vega@nebusec.ai, rakukuip@gmail.com
Subject: Re: [PATCH net 1/1] net: ipv6: rpl: isolate dst_cache by direction
 and flow context
Message-ID: <20261231143142.GA2107207@shredder>
References: <cover.1798598102.git.rakukuip@gmail.com>
 <0f73c1d3f895b68be0b374b3c66e140bae242cf8.1798598102.git.rakukuip@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0f73c1d3f895b68be0b374b3c66e140bae242cf8.1798598102.git.rakukuip@gmail.com>
X-ClientProxiedBy: TL2P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::12) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CH3PR12MB9097:EE_
X-MS-Office365-Filtering-Correlation-Id: d399c532-f290-43da-9f61-08df674aceff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|261223233116899003|23010399003|366016|1800799024|11063799006|56012099006|4143699003|6133799003|3023799007|18002099003|22082099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PePxnLoDfE/LUEUjqPXGZf9u+ddh79t7L9cxJEjv+i5DUlcQJsGwn80QvVIup4Bx5/WbweYToAyoZrXFNNv8VXbvBTEfEwCw4C4j4cNiHXH4fHlqom7K0R9JvWBJcrwM/LQNZ5ADYh2UxUJgROrR+084lNwYJ/XqAsFYexGaj+omi2G2am7ZA2wPC+JtoXTZz9ayRV67YPGCjjs3xK3w2677aUO0SQkxtRwyrrcsKshsCfkNrLquO3AA5xdGEDB35lzwNhV4ADvG24JhOUwhIuuXJmt7t41dYUC1mf7aVvZ9FPt2pGXS++f1NOU+NT5I986uWaVxe7ff/R3PsfN9ZFcWdoEU+GWipHT1bmhLnGNaD1PR9tAYse+YXXBhkXq6uuxaCWo+S5hUMUn+PY2pFw23FeiY6wjxAQtE7lYLaXAKlr8WOPsrsE4xoX87AnSYmzajUnxnCzXYx7pyAwjmOSmH0rV1xOrChVENL/TmmSumtifH6q5stpaYd6W+1N1TAPioZL9T5muOynmU7BV0EOIoIkrqgSkNq0jOiN2TX8BJNVv8sdQ7Gau0DDiq+EPH2F+wbJvN64CNCFxnGoqLbxs78pi3ZlNSOqTmQ+WI8xd2ArU1sUIZ2sIhMxKSk/fXq+Ypp2MZ9Mx/l0g+0aaavLwHuLzd1BOiMe7C6T6pgnA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4UVpIBG0ZXYZCP+xAQd4huQTWe6hoKTSM2hLfRtg2Q/DBkGe0E8PhhitZK0w?=
 =?us-ascii?Q?qgL/W4f6nUsyMdQHswbeWJX0ZJU6grH9Ak2jFJL+NzURJww7I5s6PAfBqECd?=
 =?us-ascii?Q?y0cizMEHE/HL6/5DZMde07m52W0Wu/piOII+zJ+WirZB9VMweKTbhwpleZFn?=
 =?us-ascii?Q?t2VqLmbJoGUavq4YgGmh1tLgF1PAyBk86O7Gfan7gunr8t7dku7typYRiZfU?=
 =?us-ascii?Q?r0qRK8TGhFu87utCxuzVJ7N1RoGr4pa8nAzIFv7ydcO5t0wFK5G2VTZj3j7C?=
 =?us-ascii?Q?1Ib6T0PtPyOAxhjys6mU6nyxvIXvcujQyF3BNV3oiQOnv1dW1EMPgSsL/OZ6?=
 =?us-ascii?Q?B1MxECwMGAotJnYREi/zwUSwUogf9SfoXTie0A1ijzFzzL7Tj8psH6jhFvhh?=
 =?us-ascii?Q?Qbp8jIDiRJt0b8J4JU+//5GQm6LG4v1S5w5Zczld/+1qK7L7fY/4Y5i43PT4?=
 =?us-ascii?Q?3jQFab1cDd5q9JekQiHpOwSoIDMByyyC184zhbBIatSFK5FCe9yXIXHZRMmc?=
 =?us-ascii?Q?p6JRB29e2DxtWmO4yYA/Szfu/gtMsfncYuUsZBGsqwMz4L23/EuWDwQT08tl?=
 =?us-ascii?Q?lq6KpnAZX17V3aJcw+dqpPlIQOLbMXexLFL7TUNhdiSRJZr2mfzzk+9daQ8h?=
 =?us-ascii?Q?rnHv9WeIAXC9KIpNBIegHBiqFm5AGAOO9C+2mtnY4Dpl1ubKsHCWLiqsqmFt?=
 =?us-ascii?Q?a0ri4z+fjgvSK6sUkdOupZcpHSZX7AxtF8pjUedlC8ssPTRtC/alpoEuXnCN?=
 =?us-ascii?Q?BZ6JDt29fPhWjWiDlLLaJ/F2obxscUrJyxuDZymSlV6+fHU4XYBC8HHB50JB?=
 =?us-ascii?Q?MCtp6B81qMHgJaQ9GZVQ0grb6dIcN0yJfxEgxwb/GK+hU/Fpn2qv7ybbp/UM?=
 =?us-ascii?Q?/l4hjqT6AUYUBejSw/zF8gX6pKARaox1AO/KfAv7IRRFYBKN8oMnoMCmVLP3?=
 =?us-ascii?Q?GvUzEp9osX/pagfb4tBMGt9DjrvXj7AtSh6CFlW694WL6YMMvbrxEcvM3NDw?=
 =?us-ascii?Q?H/oarEHQqsTmSn9QThS8oMCjZpoOpNi5suBnZmZHNhYCPdrXTcJsYBVePvvH?=
 =?us-ascii?Q?YDo7JWs1VGw2zIrHqWQAgCnbVb0E5Q8vHzlz0Dg7ZMnrzrzIMNvU3uFiBuar?=
 =?us-ascii?Q?VYUI2p73W36n7V28XtfGV/V089zg4BrgBH+ul+cVEnZibSGrJ3I4tqnR+VhQ?=
 =?us-ascii?Q?HCZsblD04OaoDydzWGvhVc9Cji2VLudcOlXObo7O1oUdBPU8gpInEwnAMeiJ?=
 =?us-ascii?Q?KMaY54clZ+rPOtbS1oTzEHwy+aC+JOuOphKo4TIrUyyEoy0ZqsyDqSatXKLx?=
 =?us-ascii?Q?5vKvbXGLBUbyqYUV6aoG02ID5TesJATT8hHuY9LSspBDB+9a9FJ9CV31o4Rg?=
 =?us-ascii?Q?LhCwGiZy4XMulAkWpKWk9eF+bEvBDYWSNA1C5dRu+Iy+WVD2JJ/Kn7OoaeaM?=
 =?us-ascii?Q?i7ZaDsD6gsEmEFBQVfuBshToj1kRzd160u9kpj0hKffa4yIZZ6fH60M3lIul?=
 =?us-ascii?Q?MaP3bMM0m3cn6XYX54HNcT/cHh0ZruuVSaSGXgko0lTV7S1Bjvm50url4ldt?=
 =?us-ascii?Q?1H1bbUdWEtVrTgyKJ+2j+cHdacMpf0ZIEc3bED2TEoyqwxMk3gkpxTWo98yH?=
 =?us-ascii?Q?St2I1Vi5d4bpO6BDJSYGGKxRc/EN+J7+KtsuzqRLD6e2mkkaGhBl0H32EDqu?=
 =?us-ascii?Q?pNriw4KWX3rThAaOQpDeKH1GTpO4+/EGXYRM4YK+Qun66kGr?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d399c532-f290-43da-9f61-08df674aceff
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 14:31:50.9185
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sknPHN7mYIoNBIxuyY0rM3W+/ubQzpoxNW+250VDA2IvSsKT7cge9dPDj5g3JX+DcEi3Gj8NDbShpt9krgXUEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9097

On Thu, Dec 31, 2026 at 01:29:20PM +0800, Ren Wei wrote:
> From: Luxiao Xu <rakukuip@gmail.com>
> 
> struct rpl_lwt maintains a single per-CPU dst_cache (rlwt->cache) shared
> between rpl_input() and rpl_output(). After rewriting the destination
> address to the first RPL segment and inserting the compressed SRH,
> rpl_input() populates this cache from ip6_route_input() while
> rpl_output() populates it from ip6_route_output().
> 
> Because ingress forwarding and local output can resolve the post-encap
> segment destination under different routing contexts (e.g., ip -6 rule
> matching on iif or VRF separation vs. local output in the main table),
> whichever path executes first seeds the shared cache and the opposite
> path blindly reuses that cached dst_entry via dst_cache_get(). Moreover,
> even within the same direction, a single per-CPU slot without flow or
> context validation allows packets with different ingress interfaces,
> source addresses, marks, flowlabels, custom policy rules, source-specific
> routes, exceptions, or multipath nexthops to reuse an incompatible dst.
> 
> Fix both cross-direction and same-direction cache confusion:
> - Split struct rpl_lwt.cache into separate cache_input and cache_output
>   caches (struct rpl_dst_cache), initializing and destroying both in
>   rpl_build_state() and rpl_destroy_state().
> - Record the per-CPU flow context (saddr, flowlabel, mark, iif) under
>   local_bh_disable() alongside each cached dst_entry and require a match
>   in rpl_cache_get() before reusing a cached dst.
> - Bypass caching when fib6_has_custom_rules(net),
>   fib6_routes_require_src(net), or (on input) rt6_need_strict() applies,
>   and avoid caching error, loop, RTF_CACHE, or multipath dst entries.
> 
> Fixes: a7a29f9c361f ("net: ipv6: add rpl sr tunnel")

So this never worked and it's not a regression? If so, why not target
net-next when it reopens next week?

> Cc: stable@vger.kernel.org
> Reported-by: VEGA <vega@nebusec.ai>
> Signed-off-by: Luxiao Xu <rakukuip@gmail.com>
> Signed-off-by: Ren Wei <weir@nebusec.ai>
> ---
>  net/ipv6/rpl_iptunnel.c | 187 ++++++++++++++++++++++++++++++++++------
>  1 file changed, 161 insertions(+), 26 deletions(-)

From the git log it doesn't look like anyone is using RPL. I only see
tree-wide changes and fixes for bugs found by audits / LLMs, not by
users.

Given the above, why not just remove the dst cache instead of adding
more complexity to code that nobody uses?
