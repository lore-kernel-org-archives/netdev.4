Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798704184;
	b=u4R3m1cQwIxnBEqEnqIrTkEPsohoTEBsh7LDTvvQlLSh0SOjvsHlOUpSVcIeLHjBoJbn
	 UD2gh81XAFWlcfXq/7IYi1JqHJib/Q9uXkPRVBRlk2OcBHsVNTE9fJCXoQ70mntiObLt3
	 SqNKblEQiXX9LlLdbtEFilNLvIJxhc3mWkOXXz+LTYz36K12pIL0pCM+CdsFvNArVhKuI
	 zLgW9gITKFloGek+sJ6Tw4G0JqiqbRYkh74OpL2nPLxDgvv9NUSWn1/qlu1CqzYG7sz25
	 8yd05dkMf8UXNldfV90ti75816xg+3S1WUlGvnDFWa5AqAOeV368kBJRRE7PgA+4Rvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704184;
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
	bh=m7IzxAuDHO9mz7ZYxUxrEwqG0vuGo81+NpJyGnqAVLk=;
	b=ppPaZYAml4YkR0ZHJJtK9gbxtrCJvYqN+76RKE/tXSYtagi91oFl2XwQuNN7gAcE3Jsg
	 2BL47oQuvgYy1RAt4aR5p7u/gji50ebrfYZSM7sf3xTMFZdyqseN4a1F5T7nO7wCckx6t
	 K9D/MzFkB8feM8VU7NvdFJByWwkPpXnWzdJhWwE7R8p2gM14C48kqauucl4bVDMbB3Mxr
	 SzT785bKEr+AIGauetujnzrducRlOfYyjYpDE183FXbe/Sx4XYXTtqwOAYjzbEgogsoaJ
	 1Xzsubps3kJU/Y8xQ186hHsNUD+8bso39d8bSDKyO5wG6OqyfrNgkMQW2Wk/o7YYx1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kwl99N6i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.58
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012058.outbound.protection.outlook.com [52.101.53.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED9E606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED9E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kwl99N6i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FUvfotP8uS5TMUQC4U9Dhq/bf5jancNtjwFVGO6dRZ1xNcQqLhSDHAqGklV9m50g8MvNczu6xmtsdHkPH4XoypAfEgCRFI8bh0iJoBfFJJ9Yh/cj2N+CnWgaZxsmuNeGdW5+cyMLSRjTEkdFdlENvNhj0OThN/nez6oeRHoZj+LtZShxDGZjcMCVlATUMKuXjfjIC6dq3HcrPMvCNT1yE6rPEfUASS6yB48UG4PTls9/p1n1SJov/zTX5y5Z+o3XGZMltroiIHbIQqsUam54e7MoYuQe2dAMyLJgxzx5K6qLIcaPZVYChF1yMiAi0qvp6c81tYL6acAYIb7vkmpqjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m7IzxAuDHO9mz7ZYxUxrEwqG0vuGo81+NpJyGnqAVLk=;
 b=QSj706/bIRTVvxwOvLHXBkmWo4ClEh77O4vlRgLtr0UPwmUDOy3/uxuGvJANKafrDJ9MU9j911bSfl9JgfcbjWb8KTbgxT4lr7qo12qevcQgLfrP4IoWjgG/N6uRXWeLy0xVO2fyUqNPhR24V/RQsGwcSOdlpsNNHQDmBOAc/cpNQx/g6sdVmS/TNmu7igeKigcM/BF5m6tZWFJ7Yzm9bCWT5qCTbegEZzIp/rK4eewwqP8j4SwgL/zjMe7if0Gve9l4AUO0tAZSAzbomj00P+NlnPFdP6Zt35+YC6hL7J3IUvFcSF9Lwu24viRKrYzlS0/V7J5l71iPIqL2KnrolA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m7IzxAuDHO9mz7ZYxUxrEwqG0vuGo81+NpJyGnqAVLk=;
 b=kwl99N6ihnBPIwRy6nlxH3UfI7MGhHy9jzbk3TMhThQKH99oM4B2kj86/HvlDfSkDJ/ZVzu1mK0xL3/UvrhONtqTdYPYroYiZ2vlEVtmm/R7WJNEbBr20GjR3NwS44nOcNm+KwJJiAwIiaiUv/Hhm7QTqwbCpvcsz/K/a1InjsZfrcjQ00GCCw5kPjTlKhraPN2lrR0ilet07F+kNolvcZ/Oo/qorRUtZZEyoDeA6YFYJnNIhj05Txx7eaJte1LuSEpqrjSmV7FFTasJeBYeoKOAMEjA93E+C4WsPX6lQNMI1SjOObjF5Pq5wpmiQk/qxD/YBPi/rlfFbvtgcDb43Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV0PR12MB136056.namprd12.prod.outlook.com (2603:10b6:408:3b5::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 08:02:58 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 08:02:58 +0000
Date: Thu, 31 Dec 2026 10:02:49 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: weidongw@illinois.edu
Cc: Petr Machata <petrm@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] mlxsw: pci: Fix MAP_FA error path in
 mlxsw_pci_fw_area_init()
Message-ID: <20261231080249.GA1768568@shredder>
References: <20261230-kbug-l1294-v2-1-8d4a95134fc3@illinois.edu>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230-kbug-l1294-v2-1-8d4a95134fc3@illinois.edu>
X-ClientProxiedBy: TLZP290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::14) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV0PR12MB136056:EE_
X-MS-Office365-Filtering-Correlation-Id: abaa15bf-b358-41b6-a35e-08df67147bca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|23010399003|366016|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261022105027099003|261022075727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	LZ9dI6GXifBe4poeJxEqN3GSEwttT+Gqxu4KxSHiUbTEeLiT18j9ue1YplkvUjbE2KZw5u+NGDHuB/VoDw6cc2tGQaBi+TuMoEMgLjgTwrF8+3jgx8LKo0kL9aahr3myEvQPUiS72hLpJMa7TbGLnaM2HT2Xxh5xPI2TS3OA1HodcD410hVdLpC31VVqHxrdEfK06D61C2BKlA2WdbDcU67cPyj20xObC9h5/4Ow8zZUEWSZbllSOkB1a2vtjjUTj+LOmFMXKHV3GJFvDaacSOMiu4G+RwRihxxPt+lJ1gsVQdN25B+1x5YLmQDI9ydD5XVDYjugVNP8Ri2pl+t3zy7M0iEi46Ru2UW414x+eklTCvgFPDfr2dChBIR05v374KqWy1LS0q3OtPB/pAYdpOFVe9/226jKVU62/hkdiy7q+XOAth2+4Ys34AKrUNsQPQMZ20XMoD8pWqzmFEna8lD4KjFft2K3SXEUyFFlPe+JnIH1xlNig0nsRIXzapCkfvepW6UA4OLwjV9NnHrQKUMAb/DYwtzE/9QjO3bW1dH7tQ6S0QNlJWD8Q5swpc19cxPzY0lstihCKkvKKQJcPuHf5ptp+cz2/H6+DjUzgowz03xoeRgCquzZW+jDvqwBWQ/Afawdknf5Fdr8CsqR69lfAire3+V9PhfBamFu6Kc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?m2QV/WoIw8BrMqKe8Mu8ivVodIqkMWKlqXz5ZZRqH3Itcgp4ci1278VGq0Yv?=
 =?us-ascii?Q?Ecw7K2z5nYdCwI34gLi0oOnIGcpVEiKk5FlNwJo9x1iiCpEUELyiPguVz6ah?=
 =?us-ascii?Q?mJ80ssmZWnSyd+mNfwg0JCGYpqYZn9ZVVBnj99NvffXPhC/fHvWKR9vmVsWe?=
 =?us-ascii?Q?wShlE0I8EoBxsiClMSxtsY5wx0ZoVtxFmZr7VmuC8ymHzd/EBXSvN1/1/TvJ?=
 =?us-ascii?Q?X4HHygYad7MfAeqIxk5gBWVCdy+EhZQFtOkSZZnwZRiLPdfd/rrF2aMgjUuZ?=
 =?us-ascii?Q?Qgg8HtiUJKVY1wmKBMoQMIlOCYkDir9mI/Df/15k9wWQ9JcW+Ix5NXj18ncx?=
 =?us-ascii?Q?DBT5nkFN7BvIbu9t/98KHCtQ0P74rsCR+8SY81GsX+S9YEYo/wSP3xBzqeuM?=
 =?us-ascii?Q?ZFSXBhqZ0L4O3eUt2pWiJucdvKWj8o+msWobyT0gxEy34HJ33DUVU3iu73MD?=
 =?us-ascii?Q?/13zSZpWx8lT87fyZo6vW+NwV6/r4as8llxiH2Z26azm6UQO8IpYhYVFo8NV?=
 =?us-ascii?Q?cEi6BtwkWq2FjylYQRjr/pL6NKAinfMhs7KrL07z79/gMHbtIY75gFB3/ojD?=
 =?us-ascii?Q?YAIspiBBVj5mApXy2A6QWGY7TxUDhdMfBdZJPbjUU63fd4I8jfopxYsus+9c?=
 =?us-ascii?Q?upswFldsdiPuFa/CKMB0UNhfJpcDqSWRHev3CABnUGQoxU4esmCJMFbkAsPR?=
 =?us-ascii?Q?ERiwwgYWLZfF04uUmm7HRy5phYwGRbHvak58c6JeuaEqr7heSeHrzIjgvahn?=
 =?us-ascii?Q?e5bCeDfflyCfp/8qYTco0yyVeNDlhIeRu2gCOZ/+6zfancJP9rNY03sJmWbn?=
 =?us-ascii?Q?rm8rzZnFM/Jle4h9dMDJDekQQRchgsb1gsdMua/OrCC2pUzRBxk6C6c3jdkY?=
 =?us-ascii?Q?lbxMGtnhrkpTuaZg0x3te+Q+uz4QI/YE6NX+PC48z/e2X26Z6BlmhYV5Vwj9?=
 =?us-ascii?Q?EcC5RU3ShWrPeJo7D9yJnUatY/oPAZUOxsjYJHVCJm1v7WLKIygNZyBRKOxD?=
 =?us-ascii?Q?tToIBPQjJngI7KMDZZHKRnryEiWtwnpbOnfvhawiEd0tlPIFYV8gd6ObKg04?=
 =?us-ascii?Q?aq3GqHOnAiKfvsqd2lFmgnupGc+mcBSQCDvPsEZQt/KBDLXX4BQ2wPA7Xs81?=
 =?us-ascii?Q?iztND7ArdC7bV3sfRFOeBxALNjKclB42SDJgAqSPL6hAxA4Wf9t5db8NaLQJ?=
 =?us-ascii?Q?g+SNUFfL8Jo0yTvBQUwgU31L3Z62EYBxZyHWQ+pEvNCv7m1dLJlbH4reytcR?=
 =?us-ascii?Q?TRjWCPyT5g3ow4j+OCzvqrgygsZ4Rb+rGfOMmtNoGS3hW3mDqIPD7VEIjdaf?=
 =?us-ascii?Q?m2pcAqEtK+zM++yga/wEDUamZk+ZwLPaXeJtEa2qSEGjqAjwfrXBmf1taF6d?=
 =?us-ascii?Q?rf6OOWGh0JLW+vZvHMT1RYotDwHxo0ZE3RYL/lihYk4n/lUD3hC3j7GXcU8X?=
 =?us-ascii?Q?oxXTI9ZHRD+lWl8nuol+5sEjfOhridq0wYVY3oMJVTW2qxW4QkCbEU3EJEq9?=
 =?us-ascii?Q?WXgl5Cm6y+OT067oKqmAw19NreRvZ8VQ1xo3hOAfuSh3m4xfb7GpUyIjx+pW?=
 =?us-ascii?Q?mBhB/wfF7u7ziVzdd5eLbOB+qhv0Rl3Cprl6yIPPs1Ki0NoqjXxX3u/rSzOi?=
 =?us-ascii?Q?d9GgOyj/aG9uuwD8D/Qxr3B904Pk6GzGUfhwtK4NlEvmPY6Pm2F4cfZ3wVn5?=
 =?us-ascii?Q?ci7dBU4PD6GH33+ngKJp02FNGlpmAMz6MIQxfrKqSEqfvAyO?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: abaa15bf-b358-41b6-a35e-08df67147bca
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 08:02:58.4921
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OYnK5bfscPURspgq8zSGk9YHMe02BZPTU5l/r6cSgYulNEMhILGLCl7XxRHVhHGlya8IF5P/+HeU6H307LSS2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB136056

On Wed, Dec 30, 2026 at 09:59:15PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> If mlxsw_cmd_map_fa() fails inside the loop, page i is leaked, and the
> pages already mapped are freed without UNMAP_FA while the device may
> still use them. Free page i as well and call UNMAP_FA before freeing
> the pages. According to Ido Schimmel, who tested it, UNMAP_FA is safe
> even when MAP_FA was not called.
> 
> Found by a static analysis tool.
> 
> Fixes: 3e2206da73e3 ("mlxsw: pci: Limit number of entries being sent in single MAP_FA cmd")
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
