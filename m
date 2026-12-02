Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227388;
	b=uotrlceEAygmQ4BmKgtI2DoSQEG8uEw8S/EDdD/vmmwzXRF9zgj36M1DRU/L+60fdp30
	 l+FCHOI19PT556QQUoNdNBC9bEluop6xcQJTpO6dmBq6HjBv9vpHEkqY/lh/2f2wwoKYY
	 peZkUNYnO376Y9ZQ6FJjg4aKDcen7YA4dgTQEO595QQTdabpsp2it9UkyfZg7w0jJ22kn
	 jg7TIixwXu5MSES9YB+Lzaxs3SkSiqc5OQNelrujDfWi+BWPCQCUrtGiHeG69kAHUl/BE
	 siD9ZQ/81ppV7tf4zegaEFSPB7rWEUQtOumVB3KNnGO2GDcXZjjh2pCjo0lBQzy3Kzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227388;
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
	bh=tmfRczvUcWPOoRMb4oF20ajzVt3wmxVlxYglfpKSXYQ=;
	b=KbjLAtB+zGuBi3/sZmRdCVZmmQ/04CFp0Dv8bjBbXnwUZdGMGhEWh5VOJlwWVgUoMHLu
	 qR/52Sy92RDGy3XLeTW8KT/bBc0W318A5mjoVxjSIF4ULzIyXyEvCeH+Mol0N1sdMBJPC
	 zBTXTEdCXyG5ivtvUqBSXgltQjcLXoo9oZAR6nwVXQL49M/r8E6uQvgLlhtiRdw6L3pVq
	 AXRD9caStnzzX94TvpVNvjJORYwjCGp0mrIzcB3gfxeSXCvocvtAcfQNPy47lSFk+Yp1K
	 hz/iLKeCVxestnflm8jZkFc42ILN/IwJaeNqQVikVCBFZqV630iKbL+jJGFu/i05Niw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aWkIbo7E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.37
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011037.outbound.protection.outlook.com [52.101.52.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE9F606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aWkIbo7E
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RUbqsklAXjsWpIgJCXlqPG9PAA2nesMhtC6SqhYnnCYCv2fzw/C6Od2jqWfiJRs1zMEr5NOeu+ZoNwGluT0fCxqObpzs/Sm6qhUTLyrdybxMirDLZAKoZNY81E0AWnx7j9UOl+T//m+ShV5BZ5YYcOpq1tLiPDASVnLgbbwS4dEL4Y4yDCvgljunq0S8KKdSj0E74zIcTFT6cRJ+qtH14Ua8OQh7Zp8cq8PiDDxAj/rfAG2eRwVb4k8ebw9HVSgDnYvF7S7XkpA+wJYHuhu5ANKQE222IV5ppvIVCDlmbyHAl6+20V/pyqvxosNKuUW65Gaim+ngjL7sGJdzH3pSeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tmfRczvUcWPOoRMb4oF20ajzVt3wmxVlxYglfpKSXYQ=;
 b=utHe7XTDuFcXH89rAZgAtpEeohmYSw3Bh/r1obb6qx3dBGlztW4yTC0JeAAHbcGT6OPilgyC4msN1GG0mIL1/G3raoGgu/ep4hBDQB4Al3CW+WkclDKqRqoGxIadDx485qQHzEbRFqqn2hhRTp3CxlqmY2juvSzHOHy6/icMu+2v3Y1rTU4nOsZUpZ8Oy3fpAsa5lqgDDp47g21+0bEfeGAJ1tdGS+gc4gljqCfkEKDOGGlIqPaBPKChf8S20o+C0PfzOpQ18DCXyHozbhHVO1rlc/SGRDVQzfFNgxiimlQFqA88aeTB8YajbHa3py7kX53Et3ZobyAkTVsS1Pd52w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tmfRczvUcWPOoRMb4oF20ajzVt3wmxVlxYglfpKSXYQ=;
 b=aWkIbo7E1SGp+rFQHd5e873keiiDRZvz4zodtZRnMOEiWExsoogMXkGDeV9fmnPAxgvBltI/WqH0cjzPPlvuaIWvzmGHoWDnJFI9pozo7EhT/m6j+eLbak2BxMvDrMq0iytBqjNXwdP08u3g2qiRGrUvi3eOyoXUSEoM/a5M5wDnRsP0otskpt+Ml5Ttu3gpCMEE3/t5NXeJ04gcBC29rpfDgQYYRI+6PK/zHUIKkLm+J1nV3UvDiiQzRENEAIy2JgpUWm6m+qxWRX6wyCASKDPlD33SyGtDOIrntKAiFTkvGk2eN8mP/u2j/jyyJdcnXCfGDD1eJTBI9G6/cg53QQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SA3PR12MB9200.namprd12.prod.outlook.com (2603:10b6:806:39c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 16:02:59 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:02:59 +0000
Date: Wed, 2 Dec 2026 18:02:49 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: David Ahern <dsahern@kernel.org>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
	ralf@mandelbit.com, ja@ssi.bg, David Ahern <dahern@nvidia.com>
Subject: Re: [PATCH net-next v3 01/13] ipv6: allocate the exception entry
 before removing the one it replaces
Message-ID: <20261202160249.GA2795090@shredder>
References: <20261201174021.7211-1-dsahern@kernel.org>
 <20261201174021.7211-2-dsahern@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201174021.7211-2-dsahern@kernel.org>
X-ClientProxiedBy: TL2P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::6)
 To LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SA3PR12MB9200:EE_
X-MS-Office365-Filtering-Correlation-Id: a6ac53b7-cd77-4cf6-5fbe-08df508dbbbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|5023799004|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	cEt8bhrkIxMiyxJSOR8a+YMp9ABK+UTuuIOnAJofj+BI/tmJ4fBcVbq00+/vgJJDMB38XoHpUCp3iCFk6x7H8VZWOf1ckDviU5E+EA+9WRCNJCv0jBZGjd+h3U9ssBqA1HOUNf+t49CVmi2Zd6Q/Kqt6tN1ApZ8gPbACPtDgjcXZdMwL5Ywn2GmAxMymKa4ZaC8cOIgR2zPVsQpfKocub/K1ABjeYHVKtCDPyWHv8UBs1pmnix6MEQjiszzTvjo/pQP3H8Kch/AnTOml3wd+MBuTXQtmPjf0Wg97k6yIEkfmdWeT/cdPFUDKtGh6yD84+j2yd9HJTgFPnYRdcSXYRV6AANzv8Rg6NMnxjhYmRdQ2SORfFFZ1tOfQ7V3hEx6qpczIca19I2B67w0oPAorKxUY5lF6exhpKF/pfwp4nPeUlrd1/R3JKxkjWStLpVv6XiAIWKFKuv1TB/sF0cZSEkiefN9YUXxNCZytrWROPDZPoQYMSb3SbAYGyRRPPkkf43OrLN5Y9ZR5wtk3ov136KAoh9qoWhl3deYkX54+nswgig5zbo/XbCXLX6MLwqtDpOhHbysl52v2CnKC8MvRDGLvUirSzNCG8HFOPflFQ4dySD/ULeE74SjiH4pu06ER5worUvhaOHdQUsT7SeKTNYP1aUnNphDcfZC1OOx11xQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(5023799004)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZF1gthPA81+isCRR0my+KbYYhDXjgn8cSDubjoRwALv4lW1dCJNTle34YdIQ?=
 =?us-ascii?Q?31LH17ZWAgmDdJzjBD08nMP55tovDtswWyPKNkA6GXGWaL049UOJTWUIY8vc?=
 =?us-ascii?Q?SAXxkId2X5od2oOaTT90J1aRbBnBnw3u+weVX4ethiaXRWG/A/7ZL9nQqswh?=
 =?us-ascii?Q?iqcfeP+TCxXcMDfXQo74OcxugwAoLtVbH36PooIsXX1ZoGj5UCIsrqfOomwj?=
 =?us-ascii?Q?oVVSH4/9zDXHbZrcFYP4bcIlGNWfYnnKHs/kRHdsgW76woa2t7NP4gP33RTT?=
 =?us-ascii?Q?XREOyoUWEIK0duCAho7Ki+rEaIkgcaw49tZckzxgVmQ4v+QAvdLN4mE6ULD5?=
 =?us-ascii?Q?V+GcfmoQvaUr8zboHA9qqZ5zM4AsbIN+sekoxRsH1eOa5IX0BJ5MEGv5DLC6?=
 =?us-ascii?Q?XWffKGVqus3au3EQPQmaHqKrLpU8OZbaX3PDcUqATmg7HjGVyqCVbEY1RLjf?=
 =?us-ascii?Q?O9n33ruAcVyKKunwf+Kwe9blc1Rt9f+pI6g+lk0kViUwCPg2KGI2A3EtEWEw?=
 =?us-ascii?Q?IdQXWUqfblIC2vsTlxDY0h6YtSOVEuhHaxyE246D7EHKpXWp7/aBcY9L2O+i?=
 =?us-ascii?Q?eHKUHpN5oPjLYNt/K4FFwMmE7LBgxEbYiPDpEO4qsnrD9yhFkZhMgEcCl3NF?=
 =?us-ascii?Q?CGY01u4eZVut7OGHUEEBx85Qit36lhWQaqpPqsasKkqwy6sDEW1yyBekxnFz?=
 =?us-ascii?Q?wHspSq6LV/26XADaJ0pawUKk4HBbx9YHeqyA2W0tJQGHBgKvFLOU+werdcXO?=
 =?us-ascii?Q?CJVX4bWh3eDvBPYs9dYreYtDGSPn8k/+4dZsJPlGyWq/ZBpFpqRvk2T4g43F?=
 =?us-ascii?Q?KecfGZhYnIXKqqblgX0m55aVGUXHofcyLU6YeQRvSgbMuWLenJKHAKhAucWu?=
 =?us-ascii?Q?9LYiJTrtKhCKhNhfggIm1qwRmFf2N9T7lhotxP7laEA2eeJgWaBOArz8IXFp?=
 =?us-ascii?Q?Ekg+wQ7RqutJxFFLbWe4vHoMNlSx7EotspumBXLGzho8nXy5mADIDQYpdZZo?=
 =?us-ascii?Q?f5bLN+Ip0rpj+t8nVrBY/B/hCIaCIVhQ+8mYGZaCR5DMhgd9HopeNCa3QkQc?=
 =?us-ascii?Q?4Ewx2e+K5TPdgknxOk2BEHGZNKg6y4UTN3Kd5rJRF75LeLViWLfXQy2LiYBS?=
 =?us-ascii?Q?PMDQRivUZoWtkRTCgRaxlTv+d3F5aYCLadiBabit7N2pSiHJX8wSwFXfgDbi?=
 =?us-ascii?Q?GwcBMAXERn0pN4ANgETtdl1q0mgsILlo6MqKnN09648+UPvXnRSsFOLmVAsD?=
 =?us-ascii?Q?lF8dSdh2h0uTfxFczFbZerEb3uxsY9k7EyYix4CryIJLHNHH6UG2Jf+bnpMe?=
 =?us-ascii?Q?EEPEYoO59KdT/bNlfTn+0sVBuJvkhm1qlh5Mm30uiVhCwaL8EpXPeknXbgKv?=
 =?us-ascii?Q?MN/okUke7p8USTTcuYdftEOfUhj2+WufvGE4/yXD8bVpRobwI9vr8IZ0P4Av?=
 =?us-ascii?Q?2mLDZ9y/gPh7/EksOz4u24Xcvh736PMkqZ/moS8qIvoABBBBikrrDnYq5e29?=
 =?us-ascii?Q?j+2h6lwxKn/hjvpLEj6oUzrxLGkf8kDuARrRFMBSVtCMUPQFGw9pH8IqB1Ad?=
 =?us-ascii?Q?VmstwgBJBSv+hzSDWzWnklglpE7/KQ+bpAzgjJgQrCo3c5HEndb0DI8h3D1C?=
 =?us-ascii?Q?soJAZFKB1GUPMMghcYbX35B5N9/7T/8j5QbzPhcP+potxYErV/azzd3mL0F2?=
 =?us-ascii?Q?+vuZkyGxMbl8SmoiB68B32tnRf/hbq6z4DnztFdlIGEjQB0Y?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6ac53b7-cd77-4cf6-5fbe-08df508dbbbd
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:02:59.1180
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CoUjNvAQOQc2W4DY4d4ePN8fYwWl0ab82iech2GPvySDWlQ+XQB6oJ4zvrZSs6I7x83XRb26kraIXc1hBUsRNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9200

On Tue, Dec 01, 2026 at 10:40:02AM -0700, David Ahern wrote:
> From: David Ahern <dahern@nvidia.com>
> 
> rt6_insert_exception() unlinks the existing exception for a
> destination before it allocates, with GFP_ATOMIC, the table entry for
> its replacement. If that allocation fails, what was learned (a
> reduced PMTU or a redirect gateway) is already gone and the caller gets
> -ENOMEM, so traffic falls back to the route's own MTU and gateway.
> 
> Allocate the entry first. If that fails nothing has been touched and
> the exception stays as it was.
> 
> Fixes: 35732d01fe31 ("ipv6: introduce a hash table to store dst cache")

Fixes tags on net-next patches are for problems that only exist in
net-next. The blamed commit is 9 years old, the likelihood of the
allocation failing is not high and the next PTB / redirect will recreate
the exception. I would just remove the tag.

> Signed-off-by: David Ahern <dahern@nvidia.com>
> ---
>  net/ipv6/route.c | 23 ++++++++++++++---------
>  1 file changed, 14 insertions(+), 9 deletions(-)
> 
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index df843178e5ec..c41c5ca23fe1 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -1721,8 +1721,8 @@ static int rt6_insert_exception(struct rt6_info *nrt,
>  	struct net *net = dev_net(nrt->dst.dev);
>  	struct rt6_exception_bucket *bucket;
>  	struct fib6_info *f6i = res->f6i;
> +	struct rt6_exception *rt6_ex, *new_ex;

Maintain reverse xmas tree:

https://docs.kernel.org/next/process/maintainer-netdev.html#local-variable-ordering-reverse-xmas-tree-rcs

>  	struct in6_addr *src_key = NULL;
> -	struct rt6_exception *rt6_ex;
>  	struct fib6_nh *nh = res->nh;
>  	int max_depth;
>  	int err = 0;
> @@ -1765,19 +1765,24 @@ static int rt6_insert_exception(struct rt6_info *nrt,
>  		goto out;
>  	}
>  
> +	/* Allocate the new entry before the one it replaces is touched, so
> +	 * that running out of memory leaves what was learned in place.
> +	 */

Comment is redundant. Motivation is in the commit message and this is
not complex enough to justify a comment.

> +	new_ex = kzalloc_obj(*new_ex, GFP_ATOMIC);
> +	if (!new_ex) {
> +		err = -ENOMEM;
> +		goto out;
> +	}
> +
> +	new_ex->rt6i = nrt;
> +	new_ex->stamp = jiffies;
> +
>  	rt6_ex = __rt6_find_exception_spinlock(&bucket, &nrt->rt6i_dst.addr,
>  					       src_key);
>  	if (rt6_ex)
>  		rt6_remove_exception(bucket, rt6_ex);
>  
> -	rt6_ex = kzalloc_obj(*rt6_ex, GFP_ATOMIC);
> -	if (!rt6_ex) {
> -		err = -ENOMEM;
> -		goto out;
> -	}
> -	rt6_ex->rt6i = nrt;
> -	rt6_ex->stamp = jiffies;
> -	hlist_add_head_rcu(&rt6_ex->hlist, &bucket->chain);
> +	hlist_add_head_rcu(&new_ex->hlist, &bucket->chain);
>  	bucket->depth++;
>  	rt6_exception_net(nrt)->ipv6.rt6_stats->fib_rt_cache++;
>  
> -- 
> 2.54.0 (Apple Git-157)
> 
