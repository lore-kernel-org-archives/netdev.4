Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796318232;
	b=G0RmrruE+Viz9z2BuZTTpfAcLw+7PJ4dVuCr7ZI/8p4iSqUiiVID9B509QuJhj6peeAK
	 uDQV2p3cZ1uDp11TEKu/2cOayWsPxxVWJpJxYzg4IAPeWPj6OP68u9P0w7eA/dVQYma6V
	 vFH9pAS+kWo9SH69kMyoo4md/H3dBRbcS8arazcy3RBheEF6ATdgbTmASEw03r9+xIz2h
	 Siwuyt9HQc3bnq9PrPSgeR3OA864pOPl9GkeUODdA+0M7x/C0id+2E+6Ter1xDEYgDKeK
	 +l+R4Sl0rkkvshzbz0esGsyeqYtSejWqBuFzIjFPjxNp9iRyhm3U86Oj9qLNaw4JZkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318232;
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
	bh=eofDzwChOlXHJzt1nGof7PtLsGazurR5l4RZUFw472g=;
	b=xBU+ZsmWCWTrAX9YC5IiEf5qoMYYNQhTJcDbzi1cS5rfndeSpao5zlZk0TE+zfBA2bOq
	 N1zoeKQ8q9ky9p47AaYiEoB2aBjDrgUwLBf2cny8Z9WcbL2P2ME7c72JNVrsM4WCv94Lp
	 ho9LcY1jWAXNJGmqQ1az6gOrrI38e1eDzFSg/eOSydJVOvdP4fQk9wCTKqgf45I2VnsaP
	 umsFd225UY6/xn4thPDGYc8NgnkX9Ssvx7Q27nHrUoguYpLbjeu0XA2HBPj4NcPPCVNfZ
	 M5PrxvB0RAJB15gbIrTi+5odIqR1l45WxtwwB/jkhyeP6W8wvvqHbuB+lgGBUSyqZSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Iydrg2wF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.39
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012039.outbound.protection.outlook.com [40.107.200.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C27606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 17:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Iydrg2wF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n5xhvao7ZA02ZJdiAQbAZ2wg0fQs+roVwpvI9Fv2MpYXI0GE1RHpCGls5fJjMnOCawOPCvyX6Zl4jg+EMcjkTKNtp3n8e1YTHxuAGTn+dxK0u29r2Cwwbicph8oYooyLU8y8oPRovMByN/pQZC0Cu+Zm2ByZxgyf3lEN4II90VHA43QA2GkMvGwrYjv2d44tc/z6PzEONZ2DGkzbt7Tdj0bB8yuqdVyF7+WvmylL2GzvNGiI4ES3yLuyTsKWmnEfoVCyk/nIWqUzGTk4y7h4PXy8/zpxXO767+9kOZGx6+F/D3i7JdPlIVU92KensxLr21gOGDax2Mx7+7hp7S/IZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eofDzwChOlXHJzt1nGof7PtLsGazurR5l4RZUFw472g=;
 b=k58RtJ7+NNI3kL/e8hMHaFcVLrtKl0ecvJrY8+8DpPQiB3lhSI45L9/rjy7I/cuP/XQfsQc31r4R0hs7lQ40EyqOIHHKnGwX0HiB/R2mL475cM5w0bwV1y5wOJAYa/+iMgZxDuP46Lq5O/GCSYuaDv3SGPRrwb5htQiL+INXbOM4o+u43UqiVcYCmC7xDhxobSFWmSpYMIgpGlLvSYcz6CORAzDCW47kDiZhCeB7ACy2uFMa6UmRxDJ99iQKQFAMybjKtxH2/TWUIDAgJiMDrSu6xBTN8rg0qdxZ8wjCYShQHrnJ7oqQDHwmJLWsjItkj0YKtGeNQue3zbs+R7ECsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eofDzwChOlXHJzt1nGof7PtLsGazurR5l4RZUFw472g=;
 b=Iydrg2wFQvbfc90Bf6/HwlYjjBr+ACkjCjsa8q5edzDdzawohcX5b0UKTzV+g/TX6AUE5qOG5tb7qpRFZSp1ifpFEeUtGzGNtG4gG51xPXJBFVl+m0Z5TiTQz4D+iPMRZEk352sR5ZG+3LKi7A2EtdY+0oJsoxToobjB9bvRddMKmQcZlV/M6agJHFJ60vv5lwD3wxIlATj/bHFlfwBc/CF9y/xGIwJVjCNsajFLxcR7TEBuJ8RheJ6EQmb0ZvESFNz7/nleu1yPsZe3qAguoTIEKDA7OnlJzkoZPzbub4qf/bKskZQr6T/XSsmMA64/Lg5tZKh/YkjblnECLQomFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MN0PR12MB6293.namprd12.prod.outlook.com (2603:10b6:208:3c2::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:17:02 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:17:02 +0000
Date: Thu, 3 Dec 2026 19:16:53 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: David Ahern <dsahern@kernel.org>, netdev@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, horms@kernel.org, ja@ssi.bg
Subject: Re: [PATCH net-next v3 00/13] ipv6: validate cached dsts against the
 netns route generation
Message-ID: <20261203171653.GA3310493@shredder>
References: <20261201174021.7211-1-dsahern@kernel.org>
 <20261203153447.GA3201592@shredder>
 <20261203165528.848776-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203165528.848776-1-ralf@mandelbit.com>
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MN0PR12MB6293:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fe07e95-fb40-46df-bf96-08df51613f42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	mz+NIAsQuNCRUFGX0NDpVtxww3XkqQJgn1hjMi9DEi55fAJUuaD6UXW1gpjLKMULlbq9AcZL7N0gWRiBDG/iWChpLC0SNTOsQ24semjVGi1kFIooxi3S/4Z71nAm90sloNSa/fjTqen0V8GGjYqCaXST5oWB4hVqW4N/8lzVdEQlWxnI4BH0+YHsQ7tuCZ2Go1dOHZ8ZSJ2aXsZtboj6ePKTphxYgnCM4yux2ltChhdOHOX0MWvV7+/F0y5WSoJnpmO1P8NCYBBjrJZjHLbchSZGY2haDdZdfwxGRrO1kVpKxpZDWp8HgLLv3ByrrqvewsOwIaApWMlr8LMzlyesZ34HmOVEwfWstlx7CyC25ZJq24qJkvxBwo7xc4IVzUfrCKaRQ71yaQtIJ9hf1+wZCxWPIofZsEAQieyZKzhYlfMb+XE12qFhM2EOWefS/m7mLa4yPwT6vDzOXwSFoUWJEtlyOQ5dREE9a24JeBRkCzHK3k3uEVQECMvENNry2dxZuekeXRtMu4bHqivtieSJvZUyNw3KKY8gLfIJ0L8DpA/9oJFBmkctTjHoUye59O4RDK/xnUfDw1hd+pxylIrII7m8hlnfJraSGVW/8aKXH2wUQRq1xB0wB4Tgr/qa1L50E4N5DOF3+W8f0mFbF0oRcpUmUn94JNwYv83ZHgf5E7Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hWeLEpwjeY2DGNLTZagY7NuYA8Gw7fqr1BZGzKCBTvDYU17beSTrqLljs4q/?=
 =?us-ascii?Q?3gH1ajE+TJVPMiY9cc+T6fQ6NeVatwuHwpIsAVPl6bQIVJgTyfUKtEZbKz82?=
 =?us-ascii?Q?DoK4S5XDHhwmgAbHvTgzYN+dEr04xvMffqeXyug8Z6vAcQwpO57NcesEixlF?=
 =?us-ascii?Q?RgRkLF94U4z9oUudXr4STwifvWzfwGY6LTuYur+KK0LPu6RmS2AlGHlP0/mW?=
 =?us-ascii?Q?xls6M4ODoujG9LffC4t7kWTiwBM7JMY3gqq6s/8r9CIYIW9Pe2R1FGW3lj+R?=
 =?us-ascii?Q?qKrv8lCq+GJlJCG1TMN/E5/oU/VA8omEKdEjy+lcIcLXZEJ4YlbKDmp7NTPW?=
 =?us-ascii?Q?JnK58AuCQZ6Dsmrf9tz2Qr9pKnACeyn4vbrIW5FjreMjfpHfLahhCpNSgVag?=
 =?us-ascii?Q?HLRtqiA8TaXaq23c/Qt7W9UAboorOMF1amLZjwT6lZtiBzfYJ7RpWKX3Y/OA?=
 =?us-ascii?Q?JmzXzbAy+chAddyWSalN3v9SO2dujBAUGXzF1+bKnX8EutuZ6Hyof28hYeWC?=
 =?us-ascii?Q?GlTRUzHU8fYQOSCvvmi6PdYq9i66IJ6Iq0z9Gz3EiSgW/jWmY25Tkzsaj04U?=
 =?us-ascii?Q?z1kz4WFFdzi1jO7nwlHRu04ysYE0HcKfXCRNjtInJqyEHW4WiEaeFUOuC8zn?=
 =?us-ascii?Q?9M2yKDiI/fVGJW5s/88QZFLxBIqsOk14oTafmWWmXw9ak20YHzhF1MPiRKUO?=
 =?us-ascii?Q?6Qha8wGah/6vXMlDAbsut58BTQlIZNHnI6wVWjPkz0IaQlZJiPF5PGwsCStA?=
 =?us-ascii?Q?90A4GEPtOVzqN/M+JziYqUqa9jTrhbb2GNIZhEcKQ0HBUfdddI3WLx0uwB6L?=
 =?us-ascii?Q?jh47Sf8SOGzb8T3NbL66T2InWcoSBbQNTJD4FqZEBOZQLVCuJh5zqnfYRe7Y?=
 =?us-ascii?Q?sXg3nJ2ZdUCLi3ddUkbXiJeP1apNAn3MV3FnC+5JmJ09lKcyAZC0lW7KaRg4?=
 =?us-ascii?Q?ORoBQIq9yU0E7t3YpvfpxF8fDmpRSOt83ltsPlykSe6dKpholqlo01JFVa+l?=
 =?us-ascii?Q?jPaWgM1h5MbD7s047pCANmdFOLj5XjjVWXZhRJ5QIcJfQn8BHBOUAfzv56Q0?=
 =?us-ascii?Q?Rrg1Sb5HKX2Lux0FlftTU7XBQEQhylve3SagXD6Vs6mtA6YJGcnNy5LuK4Kx?=
 =?us-ascii?Q?Esw8loliMQI5MEGo6Q8OGgydodr3gs0MOZm2lxDL2WzMOV1fKfe06y2mKLOL?=
 =?us-ascii?Q?X2nVGUccIjynmDy6PyVS63mZkJ075ZpWyRYddfcKjKwxQgdup7uOvFTwHksC?=
 =?us-ascii?Q?6+Jm155JTvXJiZhfDYcGWvnZWshDATVWGEjzRoHW5Hy25/DgsK59CmSvL7GW?=
 =?us-ascii?Q?Edsp2fE11AOF74qkUkOG3JcSzK6OkRsPHZKuMT8QNVdOnRrrdvc4d1xtTg+d?=
 =?us-ascii?Q?C62APGw7Pzfko8Ovjl+79UdCCbkWvnHmeUnIlgG5w4aS/eL1sKlDQXhrA5mT?=
 =?us-ascii?Q?yYtcQUy/8aTmWgHuMi8T4q+I3td9wgFeubkE4S+5QzigVttv71MkOdaYfGMw?=
 =?us-ascii?Q?uUIBei+SKy7EVJ2X8ZWizViSPIpJCOuR/oRdBFcgPP/jevU5BGk+nTRROI1m?=
 =?us-ascii?Q?sJkyP01nQzhklZGoSCRWwOz4t3qf2gB1AayYgGLR3QQW9yxnyPyS/18xCXwP?=
 =?us-ascii?Q?7/w87X55yRkITICcm0YfwDkYmYjBERP60gWDI09buW5K0dQAvPzTsg52NJbl?=
 =?us-ascii?Q?Jc1YBqOxobm57h4fis5FY6K2mDIcjabta/2BAaQ4R8vZT2ND?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fe07e95-fb40-46df-bf96-08df51613f42
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:17:02.6306
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KSBmLdtADkuQJb2ScmhISO8ne/UVdlW3KLfC+Qdg/bByMTszAVCI0aHd+CrxvOdiUyN2DQYt7L6hJ07SqqRWiw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6293

On Thu, Dec 03, 2026 at 05:55:28PM +0100, Ralf Lici wrote:
> On Thu, 03 Dec 2026 17:34:47 +0200, Ido Schimmel <idosch@nvidia.com> wrote:
> > So, I think Ralf's v5 [1] is a better approach and also easier to
> > review: Keep the per-node validation for inline nexthops and per-netns
> > validation for nexthop objects.
> >
> 
> Thanks Ido for the review, and thanks David. I'll respin my series with
> your comments addressed.
> 
> > A few comments on his series:
> >
> > 1. "ipv6: stamp the default route node with a fresh serial on link
> > failure" is not strictly related to the other patches and should be
> > submitted separately and without a Fixes: tag given this is not a
> > regression.
> 
> Will do, ahead of the series, since the ordered comparison below relies
> on node serials never going backwards. I'll also drop 2/4, which was
> merged in net in the meantime.

Note that we need 1/4 in net-next before you send the main series, since
the ordered comparison depends on it. The same applies to
fib6_flush_trees(), which allocates one serial before walking the tables
and can overwrite a newer serial. Allocating the serial per table after
taking tb6_lock should fix it.

> 
> >
> > 2. Invalidating live per-CPU dst entries by calling dst_dev_put()
> > introduces the same problem that was fixed in IPv4 by commit
> > 5018c59607a5 ("ipv4: fix race condition between route lookup and
> > invalidation") and commit ae89f2724db1 ("ipv4: route: don't blackhole
> > in-use routes when retiring fnhe routes").
> >
> > Better to move these dst entries to the uncached list, which requires
> > handling [2] first.
> >
> 
> Agreed. I tried putting replaced pcpu dsts on the uncached list before
> posting v5 and dropped it because of the ownership problem you describe
> in [2]. I'll start the series with the change you suggest there, basing
> the ownership on RT6_LOOKUP_F_DST_NOREF.

This can also be sent separately before the main series: first base the
ownership on RT6_LOOKUP_F_DST_NOREF, then David's 2/13.

> 
> > 3. In patch 3, stamping a dst entry with 0 due to a mismatch in the
> > per-netns counter is too coarse. Any FIB change in the netns (e.g., a
> > route inserted into a different table) causes the lookup to replace a
> > valid per-CPU dst entry whose route did not change.
> >
> > We can sample the per-netns counter before the lookup and use it to
> > stamp new dst entries. A dst entry is then valid as long as its serial
> > number is equal or newer than the node's serial number, and the per-CPU
> > dst entry is only replaced when it is no longer valid. This also avoids
> > the second read of the counter.
> >
> 
> Agreed. I considered stamping with the generation sampled before the
> lookup in the RFC [3], but validated by equality to avoid a wrap-aware
> comparison. The ordered comparison is simpler.

Note that we shouldn't cache a dst entry if the node's serial number is
newer than the sample. In this case, return an uncached dst stamped with
the sample and leave the per-CPU dst alone.

> 
> [3] https://lore.kernel.org/netdev/20260901122501.482920-1-ralf@mandelbit.com/
> 
> Thanks!
> 
> -- 
> Ralf Lici
> Mandelbit Srl
