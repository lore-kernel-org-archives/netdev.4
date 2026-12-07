Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796642971;
	b=XQ6XMeWMOm3fEbWpqavVA/5c7ZM5HkfDqNmB5BtX1TFsx/tVuS62PHG/k/ieHeZiAJ0A
	 /WvxEwYG3dNWiQjGs5K/MJL4jM8CrilQPQPU4qVGg5IeI11SPG+48z/3uMzt30cJ1dao2
	 93GvV4S8aO+Lcn4SKCAf3Vijo4hPVKuO5/ardqG0a9vbVVTxhNf5h59vvqpyVAUJDPT1m
	 kBPVdxQEldycG3LzSAHYJbyx4q/Xfei0LbzqsN1jwTdUdOoxP7FfUmgguUCieOMq8ahvb
	 8sTUabnzLqAYTAdBcCnG2IiUWQg8GsUKMRyyDJrHAQmuzTjcS+e14IH4qIGS0xve2zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642971;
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
	bh=y+Ci8SjpddyI69UPh/JWcVEJZPlpRNUzzVY/xIWQED8=;
	b=Zv/zwy3Id6dEMiNjs3HFs/CdszEpxsmrZ4dGdi+ciILPDchz+i07flpM4mL7+gA4qV3+
	 keMFoLRKRBxlOkZh6OoR4+o8ys90nTTsY45jSrpUyR0sV1VZydkJSL10NueUSunX7eJRx
	 OmtjI2nr4+dmFx2TIE9VZuBwUYoI0YuYdXQHyIrVSoHjjmlvoiDMAyr/6N7F0zlrlE/Hj
	 E51nzB5sXSW55Wn9LXEHma9w6t+DIX7GcEWvjs0askND57B3lZvnBgK9OcUIKQPq60Kgx
	 P5JdyHqQouuLNrz1VZduxXskBljPf7yVcV2CSuKm2VvanymjR500aUKBjU/quOt/63Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LmaDBx5W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.52
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011052.outbound.protection.outlook.com [52.101.52.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6AA606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB6AA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LmaDBx5W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P9fMuiBh64O+T+hGzUNTBS9GDGcBU9R7YkR3ppmq94fY5OYuUS3lZh83BbSC/8qxaniKsX3D2XMY4iV5okdr71Jai4S3JrwgAevdzy0bNAwlsB02JUASJhYkumoOkTZArFYV1c7ACto5v/t1JROYtuPhtojzmvJN/B2dVJHxebYAo8R+kCGmp/A70B9cgruTLnIkYvlmJxUNlERB02+jObKe6qxlVkAakX8KGJsHCDacJ3CHAAkaMPO1WQ29TmZp7TMAyMBFG/p8VrrP1UL9+Ksz4uJoDrxrLPzjnxt2nDE/G9RSpJJ6x7p12cYmwdBEX12N3doXNi/PHX/K+QUxDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y+Ci8SjpddyI69UPh/JWcVEJZPlpRNUzzVY/xIWQED8=;
 b=F3hCEWbRveusPMupQKqhDI4c18wt8QWgTWjv9YN/8DW+Fpj35yhUZ+WDoHB2Q0HIMKsrORaK91Qo9J/zQSz0SeH+lzt4ZT4HnjJzRVEiD2lVRJMawlyBAqgGWTsQ/QQg3/HGYWfFi4+/Ufcqxgn1ClBBFHHdK5TQmVAgDeyb2dWke4M8WCB+UskzrlchzyD8FKyiXqDej+WFs2TyLKKUHoyk+OKeb/Q+oUJP4siHyX1FGfA6S8Eo0smhalIaYa+N5kf7xrK6u6KZ7YeEh1fkfTotNBC4sm/TBBqXyOuLAB46J0EUxWYaBo2XnNghIb8pVV9vQJYOHfmp3e1I6PziCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y+Ci8SjpddyI69UPh/JWcVEJZPlpRNUzzVY/xIWQED8=;
 b=LmaDBx5WBSO3/dQFdwkHXGVG2QnS+lPg8/vN6bQr/J1f2Cw/+LgG1HSkH+y5j6b98KMYNG/5PW2A0eWI3//LUyq/QMmYj1CXrxPtKOf6Pdwy9BKCJn/LL2Tp1qTE3hjsEeN3bdlMKOg9bcOlN3SDbXZXl9f6Iom2iQfELBtIFLX935fPY04EhzhGbSVOWx/XdbgyqJc9eEoOEdZ2DjTW+LbeDt7INAEes3nVTIo4zXg8LO3pHzG9CAPPHmd0ZR6M6TIY20WHh2OtF2/txD12DwP146McG4NjV98+lGzlNJ6VHda2jiZdWvQZJ8JzZLXU2rGfr34sB4XVsB7/37yFKA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MW3PR12MB4395.namprd12.prod.outlook.com (2603:10b6:303:5c::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:29:24 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:29:24 +0000
Date: Mon, 7 Dec 2026 13:29:15 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ruide Cao <caoruide123@gmail.com>
Cc: Ren Wei <weir@nebusec.ai>, netdev@vger.kernel.org, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	vega@nebusec.ai
Subject: Re: [PATCH net 1/1] inetpeer: bound the peer cache across network
 namespaces
Message-ID: <20261207112915.GA426820@shredder>
References: <cover.1795767225.git.caoruide123@gmail.com>
 <56dff40001dac2b78e4d53ff9cdf5991751823bf.1795767225.git.caoruide123@gmail.com>
 <20261206141738.GA106118@shredder>
 <CACveakQBx_jLJvpYV-eZU9kRb_q=Uqdzr3ozU5YSy71GDUxx_A@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CACveakQBx_jLJvpYV-eZU9kRb_q=Uqdzr3ozU5YSy71GDUxx_A@mail.gmail.com>
X-ClientProxiedBy: TLZP290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::19) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MW3PR12MB4395:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c0e1f38-4148-47c6-b8cd-08df545558a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	g0XHbd7yHDkDIDL9jbVEk1TXPJuAx0CH3h4Nb0D/mPjTqf3aR7iYYnQ3kjwTPRUxIC0N2Fm4YJrHgtZ5ESy+JLEL75v5TpcsX33etsXxFBOQqRHgy38zX2YpD9xsLO3vDzgCRex9RFS+woPg9DR4lRS1Al8ZpyakJwWXOA9EAAZ0aL8/Kr+A0F4GNeJmfbg9j0Cjfp0Ka0n+nzB4sH3pHfIGUeZCpkCyB/rmoVQwmARvFNKDGQx0LQX6n+/FsoObuQzszSybtSUZNTau24U4ZS2HyiCFdhBHHvoVLQfTdkgkfDpSVtXgEKW9VmyDxb6ZDr//bHsSAXpj8/AUfOIntB2WVyPNCtvqmtp4csQdh5EOgwReW2iWMmyDohW8qWGDye/hlrqZ2x+q5pwuuMQ6s88rhySnbBJKC4/VRbZ/tqd0wAOchyJwRMc4+YIHyZUekKFjOypkiwT5JSWFavQFm15MkfA/xW5pdWAsa8DUpZpx50WeLXkhouFVIT6g9gB5RbsF4bnTIFrrnbfN8n6qzKp2fGblTzWR4Bl3S4z2HjaY19cg94+xnyexWulJlZRMhFOM4gG+Q8/uXg9lelvHcqk80LIwfeflzIs+3O/NGeK4Rk8Z3V39y0vKTWgM3AFpd6D/TZYEYe0v3hDPATbf/QhX96Pt3drna0oD9uWL8YY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?D3RzRpehKJzIwmfN529RKTabo68/rIVbNVoxkEc2EejVAOqMV4p4qdaCgzd9?=
 =?us-ascii?Q?P6ekz6QOZEeup/U05+atKMpeJTC4h6akjyk7YssCQnK2egJ6ILr3o+ZiN1St?=
 =?us-ascii?Q?G0ZNocCC0Fq7TCN8SAzou5exHaSPbxKI/MfBhaW0tbYowXvyDdjtQnXo5jKe?=
 =?us-ascii?Q?yqbS7dSEjB05RnfTlNsbNFwmWkZ453Hf+/RENTz4lZz9rnUyr4zWdEi4t+Nl?=
 =?us-ascii?Q?fwxNTycRFhRmxwEjl04DYOc6g29i605JJeGA0vM2iXg1xUZ+NxyTlPXQZiy8?=
 =?us-ascii?Q?yOvpQsVYN8ZNfXPBHQ4Ay4DyUaEuiiK81RDhIMZXI4A1am0XwBb7+719+YvL?=
 =?us-ascii?Q?MfVPnLz8twdSAhX4xLpw4QfeEaBxRHwQFVnXgyM3quAPN0/pTyxRSvKo77BA?=
 =?us-ascii?Q?qbHaRrGnkBCITQvixAm+K/LXJ1eQWuSCOmKvoMe9dEZVfmPp2VKQjHjv7sT8?=
 =?us-ascii?Q?v+tbbOnGQPn/pxzePJAMIbcZ1G+S1/AqTY8bwgWrzuNs7zAO9J/ZEk39GlgA?=
 =?us-ascii?Q?rXke1RcWnNY+nUKRe1SsarkO70Qv18G7mVpAnDCoXuaTtFNX/8zP3NrketVt?=
 =?us-ascii?Q?a4uD7VyidZZlr3XhB4saYQDcQRJIxvQMDh4Qtf3korqk33omVykCO9HhTGTI?=
 =?us-ascii?Q?+4F/hEgEWw2RpD06/2sT0UKb+14GYPJCP+8/xrsUTs2xOrF+LnW3RFoqBw7Z?=
 =?us-ascii?Q?NGGoHk/MkpFTGbUGs6S5fLPkrc21sDLZ8RuMEvaspR1yCtquAuObUUQ9G3jr?=
 =?us-ascii?Q?J4NvWMJM6KDLEF3zUItt3WVkgW0BriXRZ2tzEDhLphLwKC77iU0bbpsfubLe?=
 =?us-ascii?Q?wfPhsLrWd0EM3hg4vfZJ7tV+GOU4JrYbQ+azzilLcOu0fQM3PwPimDY7DKWb?=
 =?us-ascii?Q?VbdTtpK627kFJxs2FTIitZDRISLQyiE9kywY52wBSoDbtojp2DV/1zQwqjA2?=
 =?us-ascii?Q?VCju2DmNeL4wLRMo2wd2J5mxh1KnGBuKNbKhiS6jELWnVWjWUDtbdCT4ZMkn?=
 =?us-ascii?Q?J5qFNsxMq9dk04PyFbyDF8emwcS5eqBzvZ2PYhNxoxHuKMJU+yXun2O25L9l?=
 =?us-ascii?Q?f74Gr3F8d0wLg/AJGBE5Em+hCBLOLHD2YzKofMS0L41F8aVj4eg4FdEtbZSr?=
 =?us-ascii?Q?JCvBQC7kS4LApTFijqh5SeSXkQegfmR2ANXluO0jI6aK5YejntBwg8c/IgDi?=
 =?us-ascii?Q?mr/Ugjjinb2aJIc1f04z+6eH//k+x+vWsvPsAreVme0vooUoamndifYcRdHl?=
 =?us-ascii?Q?aJ6+0acMo+GAoZvpw0rZlwM/w0VsHW7uGV62utw1kqDpPiOIjbjsZ462uAWP?=
 =?us-ascii?Q?niqEmhSWIozFUHd8wUNJ7K4L4heEjWaTvBfrO9/P38Y8P5UERfYPex5Pxstj?=
 =?us-ascii?Q?oLUBDVirmqJVVcq6CAogyNElBt4z0ahVPDzEgsLrmUfotZ7uUcoj4XLecemJ?=
 =?us-ascii?Q?lpbTF65qh2LEONJZaZSEI4Pjz6P6ZW2k7ZmjrJf6V/1PLmCaU0eLBDmKA22H?=
 =?us-ascii?Q?wN28QlqUj90CbyUnabUdwASLXfCnMlthd5gWkfYLBcK2i2/rsLgJFwoXzLG+?=
 =?us-ascii?Q?R/0wuePc2kaweBVeJ/lNORv7UbTQ0rYLQisHONOC58Vg8MRkr337uj3pyZCH?=
 =?us-ascii?Q?AIBpOAnxWAA2UarG/8iNCp/4qgzXSNHuw8/AQV5TVIx0EBN1bmKV6cMKPPEC?=
 =?us-ascii?Q?4AsKspHDPbgrgQrWxczzZfmdRHE4sYW/ZjdzyFleWj5NEIPG?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c0e1f38-4148-47c6-b8cd-08df545558a1
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:29:24.7304
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M6L4uWugbCgOJN91KEaqnn0IHls8jW5LIg3ia+UkVrHukx05MUMJ53VTVU+mFtinnu2PH904ZTOo4KS4ChrbzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4395

On Mon, Dec 07, 2026 at 04:35:25PM +0800, Ruide Cao wrote:
> I agree about the charging and the starvation. The try_alloc check before
> GC is a bug in this version. It can fail even when expired entries are
> about to be freed.
> 
> I plan to drop the global cap rather than keep it as a supplement.
> The next version will charge each inet_peer allocation to the memcg of
> its netns, using set_active_memcg() and __GFP_ACCOUNT. It will target
> net-next.
> 
> Memcg charging is not a host-wide bound. A netns in the root cgroup, or
> in a memcg with no effective limit, can still grow the peer cache. This
> includes init_net. Is this direction and residual risk acceptable?

Putting an untrusted netns in a memcg with a limit is up to user space.

See bpf_map_kmalloc_node() for an example of charging allocations from
softirq context to a specific memcg.

Please run local Sashiko review(s) before submitting:

https://github.com/sashiko-dev/sashiko#quick-start-local-patch-review
