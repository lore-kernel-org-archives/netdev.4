Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205904;
	b=A3v2p7QlEL2A5J6qFGWdh6LEDaKaHx9h8zEUOFsUVhpu49UOcHR9biz7ddvjtjXoRqtN
	 f+YacSGIAUh84y33R1WgV0Y0X2j4o68Hyw0Zrnq3X/pydyHW8son1G5JEqCwYKJHKGpSi
	 bf3k758QEnPE/ELJ7pI8EuhG9y5rPTpRg2zB4Hkxafz6NwTb0lQpny8myit8ucULrWlTL
	 05EZN7S3Ik0eI0eZSNJWZphWn+EPzSWgzSIdLmXEC+zBfmcjA9R0wpDAAjHH6AMvd6jBt
	 zCaazYRUUUGcLHn9PYO+M2ARI6JEWc/Tc5JffPt+LclT8wAP+ENfMUCeph2Fxfbu3Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205904;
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
	bh=LtqBgTuKFHVEF9FXWJ8XJuCrn2/s2gsFkY2sFghHgKg=;
	b=vvnbJqoHxL/artS0TAkAK14ERdqIYVKO353rHmxy9+PjfrxxCWp3HghGlH+sOpb6SyXk
	 +uaByRLKUMwMx9tOs6rS2wLDOdtMQlf2YgSjh7ce+Q2zuYvPj0aTbnRG4+kp5vVN04yp9
	 JlvC+gX/PY6jebqMOAstg7tDHNIZJj5UugGhVcQTcoNS1SauT/AHFfdsxQOCaNw8UUwnM
	 IApk1IcXwJ64G922rZXheLTUcyCK5HVpsjf+3RbPpJMpdEWbdnVEEzHa6JXL8N8tCTKKf
	 6muTbcA8HIKc5rBghxKryElppfzKPwY4tMrRZcdCJZqmQelpzrNVVxIavCpwV6dYhxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KCwLPQs5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.21
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012021.outbound.protection.outlook.com [40.93.195.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C690E606A32E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 10:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C690E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KCwLPQs5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VIuo83nNN0881yLS7aJ+WZ4u9yuPsu0I7ymqVjLhIizNImL87F+7d8IzsgzMg7HOdAIHjE4K+IMDjcmTn+IBiNBAhUi/42Ja8gntLYr8LIIVTxVavSBta/BPIWJj7+TdkmJ2WPqiuPd+bidiSP6+R5LV9Xo78O0BaZNCODNfSbxpPbXVa3BXq0g8Qpn/7jUX9AXxl7QVIl+iPPEjRhybr2gCklGyoBjCOY/7fuoALLrPEMwOZ/vvBvVzs5CDpQu928qfOgc8V3qAClhynBm1oHF+AvuqsGlYw5uvaiNSdGzoo3y3yRPGeHBUnvRZxfG4BPaWNXROdnblm8lp2nyYdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LtqBgTuKFHVEF9FXWJ8XJuCrn2/s2gsFkY2sFghHgKg=;
 b=ACPDpendqQc0WoerlFnh+CkWwf6LIOP6HkI33NZ5WM+pICSeMArenxKmU0vvwSbdlrAfZ9JuKXnZeqQmPn+/dmBvGpcrQcPXKX7NIkUZ8RvDtmvsRofY4seJPbo0d+1r+pD1B0FHpk18fCNmQUpsfj1HmpEehKa0GRv0aSe4QN2pmacn5nCpyqfsglyXrGQm8O5VtvTDIxvGjm+ay77HVEiON1LyXmxF7wkFvsB4tz2+F/SXFODxi4DCcF3IuUtsxrlmW7YDOJ/JeOCK/c2dNOz76UCM0w8ncHO6hNSfhl7sIAJuoewVJQFK1H1Iq/xtsdxvPpBcAC89NdrfOQ1dPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LtqBgTuKFHVEF9FXWJ8XJuCrn2/s2gsFkY2sFghHgKg=;
 b=KCwLPQs5eQxEP89gX4y4LmwzYxwHSxlffCM2HLXhMVV1QwqAVxG7VCMJNMsra+7MSOamH1b8Ctg7sNcsbr2JswOS1ivLJi0c70ICWWT1UmLiJsZNZ2ZDL7kuak4VM2peaveyI/wqn2eqSYhKaZOKbp+tL9arFPRweyiiASgaCBYd9UUZAI7vKpzX414cxUZLBcYzkjkLugzEiU2xbwvmXFG9n9ec762YG5LPT0lszQMCWNYY9Nvq7e3FVr0uSvWqr2ZOQFN45hIzOIC171t7zVGJNlKgb6BgDy13dqCuOOXR/g+Stt9Gto30QargwokkRCzetMdyKeAAULAWjsmtZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY5PR12MB6036.namprd12.prod.outlook.com (2603:10b6:930:2c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:05:00 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:04:59 +0000
Date: Wed, 2 Dec 2026 12:04:50 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: David Ahern <dsahern@kernel.org>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org
Subject: Re: [PATCH net-next 0/2] ipv6: remove dst_ops gc handler
Message-ID: <20261202100450.GA2543004@shredder>
References: <20261202015529.7846-1-dsahern@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202015529.7846-1-dsahern@kernel.org>
X-ClientProxiedBy: TL0P290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::17) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY5PR12MB6036:EE_
X-MS-Office365-Filtering-Correlation-Id: 03529864-fbc1-4621-fef5-08df505bb960
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	uWhMLJr25SdaocU9daArC/UziAvwkGJn2T76azz0woz/BFWZn1FGAuUgXb3xSQq+WLSkgP5OXRugfNaD/+db0tMmOx6QZwcRBFAvDyHdLa1v/09VbB02pjz12pYAwHfZ4mpnK5nklu92qHicyvO9s6rIOTvhJ7iRnND9HfqLKVXcw1nFWkp9/aeXjuc2OK910ZbIvIucwJyE31dAitFYDj3BmQKLqHXwLsI7MHFScxm73NGug9EC6SJlPLee1qW3rXollAUymXcejJYKEejbrLd43rZKQxDh8CrzeRHJOzsxUhyhcQi1jOEewL5xxvBnRu693/ChK/7sEc0OaWRZKcrRCTw8S0G0IcltjdErsyJZCwWubt5p6SW91nsavFsXdQRYM5xPqOqX2z0IVL6ENd42TA0rs3bxZzzzl8VPcD0URBTkYN0A2Ekiek083V3jo+mwGxCO8ta/a8B2IMnyxxr9mIpo5gnVjn/bM8A69UOb5dX1gvjH7LTt98hce6YgPtvtuKmP0A1JtJppS7fyugjfVblKVcU8YBkiTUjIOw8sME96xKdCCGdlIUMhB3wm81bBCAbuK/Ur7jaINKT99kSl8W3LtlT4Yrj+fXtai/1vNW9EhaGVsbAePP2+SogeTeyFnJKNpVFtAXj0TweEaY0GqMHkwVQHTRumVmslGB4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xaQenYJSrHC036OhQv2hl7TwFkFYYds2oHGJSsI56xJfOtJnKHbkOypOIhPy?=
 =?us-ascii?Q?id0xNGoDYwS8q3zOZK85L+W0yrmn3e+afIUxgD1mpDgwU1ch3aaHd5eVX1Us?=
 =?us-ascii?Q?NBkqQK2ca4QaZ8FZkEdGEtOs6MAElLnVzFM+xIvKIkpzTBwdtZ9Z9LI5qw5+?=
 =?us-ascii?Q?mSB1U6wMDNDQ80aKB4fW2UTnIH58bILmgyWIBQUY4cWpQuYxxAQf7jSTVtNy?=
 =?us-ascii?Q?9c0KUH2TNiiBV/a4QHF7Psg/JucvHpJnRd9AR8fSfZPWPk5coRZHjn61wDLI?=
 =?us-ascii?Q?vhoIXkGhQlMWmQ/DbYu6LQE5qo/NOKlvy/JidozYPZ3CNPGWsgPRwM+i5R2r?=
 =?us-ascii?Q?6esi72KsycQT/tBkY60CQKozBBfXmgVFkqA+mgh9LcOigWBynm4GAQvl3xYH?=
 =?us-ascii?Q?NqBKt8Rm1dKd3Vsibgfy76L799uDMxcbiCyU+7LWYbCZlPEYex3LP6f7e9IZ?=
 =?us-ascii?Q?OvpmvR9Pvr/PmZYEUtlxDWqRH+wL+sb8wO2SCiH/LrFt2hvgdjlbpmW6ns/s?=
 =?us-ascii?Q?KzSRL2OHrCXGGsQlZeN/cjo2TCkaEAhi23s5u3UMfoyRoWB1X69mHmhh2Rsh?=
 =?us-ascii?Q?LVgFukjQDOnJwfV8xmcw2xtyQSDBL7RifzVS92JBZ4Vg85FvbMlkGnu7Po4s?=
 =?us-ascii?Q?h59wKktK7D9AYPM4JTtDvprA17aUm1bLQXgclrULrGgIhLxOj9DSVLn1yYqW?=
 =?us-ascii?Q?95HsT9gX2+NfynFXOoRF5ttNi0tSRnFv3/AWA7eCBDqflcj7oXnot7+fk8Mj?=
 =?us-ascii?Q?obs4TndocAHYfcYFx9wMBV0zpdXJpuuk/LejM7c7LHaUwTrqTUlMhoRUTFjV?=
 =?us-ascii?Q?Kk9cJ5swR1PqSHvQ1M+GxR+sru3Wby/yTvSGCARfwuHcv/aqZyYHiL6dW3z1?=
 =?us-ascii?Q?0DoWxmzqTxmv8MSGeNR17qtkFvNz1tTtKbnWZ8x7VW/u5CP+xmgkEPu4MqpU?=
 =?us-ascii?Q?GCYpkhIwuSkXO/HhvJKtJkF39WQDfQiC3NfB4myQ9JBKppNXAkvzEv85i4Et?=
 =?us-ascii?Q?IJ3oAoXXLf/bDR23j+sb7hcTjWHxfK8qy5adVa5QgsAhuwqDJbn/UJ6YpfLL?=
 =?us-ascii?Q?HnouFZVYaBmK6VSD/N+twdB9JWa4rC/Pyr3EcWrbD+rbnlUxMsNzkpH/vndS?=
 =?us-ascii?Q?ysFNpEo8g7J929/Nt0wF8gToL1vhuvx7hj1w6vVwzbvO4yoLH1Fof01Uc5ME?=
 =?us-ascii?Q?HtyIuiBGNKv7a8urR2Nz1jjEdNEjXEM6URnKx4bFEVK887kabP+DyOTq5sjr?=
 =?us-ascii?Q?Tw/zoYoc01a12SXdJQE4joZo8V9MUR3jup0w70Hpl+GzoMQXiBvELsGQlYK5?=
 =?us-ascii?Q?PYyAshZtYW4eHvBygPavA5mj3NlzPk64YdcpncUNVXH8ywPsV/K/hpfvcdEs?=
 =?us-ascii?Q?iEmPTDwndf/p3xvi4bb42cYmxuDoe6rzd58Og1QYWaAtnrPV7QcfiJ4JM4WG?=
 =?us-ascii?Q?yoFjyltIBa9Jm54MLQqX6Fjpuroy3TjZWi2qG+q0Orx+8xLZsI6IMKMb9biJ?=
 =?us-ascii?Q?wMNpKHO6iex9pENSI4hIqevydfUgd/T23QsHqgopwytu6/GfbNfVJ5zcGCnJ?=
 =?us-ascii?Q?YE1PYvphFESx9DsV+BBT66Gq9fXlxIeYlalMSfy+OzIkNG/Aei9XHMtKlGrt?=
 =?us-ascii?Q?rWVXNmZNPK/zOcD5kqiHadWbjP33A9kaGVNkKpCMtgCAy285wCVdfv2H8qPc?=
 =?us-ascii?Q?vGVvHsLcMFM9SNgGRZ4s9udRhjouaA2k4WYYzNeTepWzOiFb?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03529864-fbc1-4621-fef5-08df505bb960
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:04:59.5056
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dZVT0FZPsRDmlWhS5/K6XIn6AxaHTnc/wXCJJagfNP5mhFxP0KwL4E8U0bG6BFAayzCBGZd/mnDJRm/k2/+WjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6036

On Tue, Dec 01, 2026 at 06:55:21PM -0700, David Ahern wrote:
> IPv6 is the only address family that still uses dst_ops->gc to
> limit dst entries. ip6_dst_gc() runs from dst_alloc() whenever
> the entry count exceeds gc_thresh. It never fails an allocation
> (max_size is already INT_MAX); it only forces a fib6_run_gc()
> pass. That pass can free expired exceptions and expired routes
> on the FIB6 gc list. It cannot free uncached dsts, which are
> held by sockets and skbs.
> 
> Remove the handler and rely on the structural limits that
> already bound the dst count, the same way IPv4 does.

You will need to repost this after Willem's patch [1] is in net-next
since both submissions conflict.

[1] https://lore.kernel.org/netdev/20261201015652.38202-1-willemb@google.com/
