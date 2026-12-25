Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798216118;
	b=oK+zdEnkg86Q9BEVaEvS18mY+fucJUWRszdiuz1EmP9JN9jIud1EwFAlxMwvVRSBNe70
	 UG8ysgvuFx7RD6iBKx16k0OMlpC+HjFGZhMe1AidFhvBbpkx1PpSriFNeAWWX/dZGgK2a
	 BCTLhPct2afwu10FJ0ICFAd87XWkL4Ws+zfJz9qTazwC2Nrz29AbMnAnMlu+i+ml2mDOy
	 TTHbwEdghu+NYsot5yqj2dAmDXwUVyA0mJm1j3AxqbRr1FO8+nw8WuqqULi0x97nYzkpV
	 8mTjFL6CL516K6bA25BfoiSJQAaL84f6ECq0pwEmacUHfkPmb6wDknmZxV3P5LRzRTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216118;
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
	bh=AY/5e5qitC+EE/lGAV7mOzrljik4Qx6jo5t+nzEzuSc=;
	b=SY/p2L1QtQvkETaLOsm9Ch2Jv4m2iP3rC9C6WnxGbBsxTCBszfFA1To+oW81WxTgPIos
	 ZyVvaOk59VhiYeluyeC0S/OookyxSO5UuP//ukN9YF4f8h6Ghd2vT39wnANGEjbMJ7s+6
	 T2BMLL7SwrtCyuVZZd2B2+B/ewd+Q+8Tbd9yBcAVHUPXcZJFskkKTvfC42A47eSTjFJy2
	 lgg5iJEzfye82z7q5ZMyt9A9wuVvydqYa9zTWVA/WEfRrxGVdqfDY5osrqYkwE9gMeGc/
	 Ky4GG1+SoOWIuqkFeA6CQh8lL1pNDvor3EtN/P5rfULJPvmrfNkPkK4+OgCsPtWCefA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=T9apUjpN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.10
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012010.outbound.protection.outlook.com [40.107.200.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3ABA606A336
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 16:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3ABA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=T9apUjpN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fiU7Ozu3gtdvXjyUzOMpbqgx+UmPK/3PVTsMg89MF0LXScYvb1hY3FYafBFB2S71N3uqj0RKyFcd5GP/aH7kX2pZmvx4qkErmy52vrrfdG9fBrXfrJUpvopYEknCevKcOdleDe8tLFOVWeKJ5x1TWB9kiy6LMO1KgViuKgj4HZRp1SZ/0aQ1KrL1aafqfKHkdcXqLGp7/f6cQNHeSWEdifRN61iXnwPeWEi+kLjKs/bGuqdu63xFr/Pfwouix3WOqgXNCqp1iopYqRMn3J13pBrG86wcBinB8acF2BO35QboWhLarPtEI/xlTnQWP6zyJOo1qgKvp3waPa6Z76xoFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AY/5e5qitC+EE/lGAV7mOzrljik4Qx6jo5t+nzEzuSc=;
 b=rq0i7HkpCamPRZfxMTCDsxntwZtmm845vP9IUWfVxpxq3aNHqIC/vUgUFAGFqzZSiHGrr0ov31So/YpUOOIXJwAieG5aCP8+fhB5xTYMs5fnEXlJGsq3bHpErwyD2xVGYyPJrp4gRicT3y2HRPxKDUTapi2HqcjVL3AKHL6kiC5zn9NFyXmwM8YSE0u/NUwmso7TeOqEAw7YDLqZwdSjSUr8e1hu7wpINpzPT/si4njBCxaRjExeFN2msnKJ24auijKSkKZCKg2IYQOasruvTM09oaBgR1TcJhGh7EYTpKJvEknPrQSKkl3vjk9HPko20rjf041tMPpTYgQzQzklYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AY/5e5qitC+EE/lGAV7mOzrljik4Qx6jo5t+nzEzuSc=;
 b=T9apUjpNqfca0tjToFl+1ZH8dbCBnxJuV/X6IzlyQyKezNT7hrXsM4QGaFeDLVjWhEwgjRCvaMFWe3RQOmDGpfpbwAYUAE/jVCyh7WjUvZemzl/UZjbWmyHlHxi87byrgsqgnCwiaSX0fTYgfIaYi2vNfLEFHt1KkxyuNwjc6ooT92CRIWrPcXcD/bX8IQDaPP/pCEuVLKMYDMkq/IRki2AaDeaCPPA/cfc8OYTUfXfeuyIJCzUAL7RT9HRRAIXrFvEgyoQ2nKb3iyIm3qqK/nH7x/jIUPSgAVhwHeeddNMxTAJRQWHQPUmu/9vF2uezU0+rmadD+VoesD8i0TGeWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DM3PR12MB9327.namprd12.prod.outlook.com (2603:10b6:0:42::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 16:28:30 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 16:28:30 +0000
Date: Fri, 25 Dec 2026 18:28:20 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, dsahern@kernel.org, code@timstallard.me.uk,
	vega@nebusec.ai, zzyy19904204639@163.com
Subject: Re: [PATCH net 1/1] ipv6: icmp: set selectors before preferred
 source lookup
Message-ID: <20261225162820.GA3137163@shredder>
References: <cover.1797827831.git.zzyy19904204639@163.com>
 <3399b09dad4771fa705c6b8488e78dfe7bcfb990.1797827831.git.zzyy19904204639@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3399b09dad4771fa705c6b8488e78dfe7bcfb990.1797827831.git.zzyy19904204639@163.com>
X-ClientProxiedBy: TL2P290CA0024.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::8)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DM3PR12MB9327:EE_
X-MS-Office365-Filtering-Correlation-Id: c0a45025-4ddb-48d9-a132-08df62a41c4e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|261223233116899003|366016|7416014|376014|1800799024|11063799006|56012099006|4143699003|3023799007|18002099003|22082099003|260925021311599003|260925022911599003|260925021911599003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261022075727099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CpeF3x+KUknDWsqnU/VTyK1ezS3UU8zVcUFZZAem2qNjKkFnSNzImY0Qpuzdc4eZX12cs02MfUtsBZtdiA9dRYf8WCLr5/94C2tXvk3y8mKdL6FLP9YFnHeM0WpxkFzdeAuhuy0N41JecIlYi+hYNXPqtScXeRQrKr0PIiBm81wxQNVIXcr7WFuI9/3++ycmjhhh3T7HxXTaedJVtiMDeeVdMeV719Dj20y2zQeh4Cr9e1wmn3AN8YLoj4FIIcasw/c2XYEHAs4dhaaMyZGx5Pxz3HQdCvlFjvzPYk06ElT6AAT0/0j22plQZW3ADo5WiSE08wDdlDVHpwDBQvIoDlUwlvSE8iTIZ8HSX9uWbj3sKiJoNWExL/lU5ZGSULySFmeCXsb0ha/G4uy0Y10gRsGIdOcUIYOoVVg4wGxKcZqPJS08SPgDT9llmEL5ue8xrxpIpAYW7/ZVMsEjqE5Yb0xqfkhKfQRrBBPSIF/bHbfU00T6AZgNemCUEz/V3Ul0C1JMpUnl9R54A31nXHFo4MdNN1iCDV2MN8bMjNDUG52kJTbeIyW4zjfM7PJywVamahmmID3RaLBAVCDQJqo5vNL3A3RdzzXL6x/e84e9Kl/Cg9wldrmUFZiOljJVMQKP+Tm//O/vgQd0Hii316ckVN9tDh8hra0XMfYjXavSBjM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(366016)(7416014)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(3023799007)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cG4xKfhFFDWOIuPR8r8sgOG1RMt0W8VMy46wiU6P4+F/Nf8bi5p0OA5G3QOB?=
 =?us-ascii?Q?muCpXS9NySX46BjvfIOMZxp7o51U1InTMBIazMihmsU/IMZmRqD77dn/2S0L?=
 =?us-ascii?Q?KfoRJbR7I0tjX1tU6GPGXD0o9S6YBblyPt8hSRFjQeWzdzRLC2WeBiwiiDG3?=
 =?us-ascii?Q?lCgSDYzsCRSwzOH3Y6RHfiY52L4wQeG9UPguYKVFlP2tjITT9Jv6Jndb/s3e?=
 =?us-ascii?Q?OpKrC7bb6NFM2qfjmmt2fjOLgUr0I6wZKwwkEF1BQxHWCjp2WnhOEUfeFJSV?=
 =?us-ascii?Q?UvQS/zPuSkfB2p1hXKNuiO4Bqi5ieOSP0oBTUcOmLhSWU3q9qgo3FBmh6rL/?=
 =?us-ascii?Q?0DN4s6+E7xgNLGM2kcDW3leI52tP78a6LMCrCz2mef0SBS99jyO9a8bex8hI?=
 =?us-ascii?Q?ZUwe5Ux8o+/5G322VOGV6p28zMb8fe7cWxIXtu8zi2YNx6lhpAlNuTFtBgbT?=
 =?us-ascii?Q?0NeL74NTNCHvl81oiAmta1swIBzGMCITPkbuWSlQx0lJVxfOSZjnm0L/2YVN?=
 =?us-ascii?Q?eBgS4EcQ/t/gZwLxySYz3vChF1Q5FAtPtF8sabA312Ar3ShFuqntgwfMCIOK?=
 =?us-ascii?Q?tkYQRqDcko+w446IqCe40Qm8LsCLZs2mx1qZaVbIvOkrJ9AEv/wcxY+I7pdL?=
 =?us-ascii?Q?duEvNJy1RJwXffY+Wd2zk7uyoQpyThVBgmL4DP7QubA48H3w5H9iQAF9y3XH?=
 =?us-ascii?Q?Kt7ExyYHiEQmxklVdBnTZ//JoUdrMPoqCewOz1voqvLkE/VeorSc/wFEEPFe?=
 =?us-ascii?Q?9aqkL2zat5OwX9hC5Wcpbn8r6ck0tdOFJT8quLg4cu7FXlrZCRBWkpQhDJJe?=
 =?us-ascii?Q?zK+ppBS0nhGs6XKA6WZ1d3xRuJI/Bhx3DuerGoiXC60/QpPwG8r5QIg0kzjb?=
 =?us-ascii?Q?tvrUvJDPHUli/P7SDklg52a82Ygc2ddeUKODcXzAMhdNxG6c4Q7QrDgl+r9k?=
 =?us-ascii?Q?dF1utOer9bHyx0k4GeE0ShpeHobAy5nR6tnVcP7He2bWYr01jXXCX0R4p3Sv?=
 =?us-ascii?Q?iayrCbd+HKd9kLhzdcitDUoLVQwqp8wZD+b5XxVAvpnn79hlq6QhL7KVhWmL?=
 =?us-ascii?Q?QE27VwgtQWnFI9shqo6OFbCfvVyjSoxml/k3+yRYsLKa4Xp7Wh8DgTz9Hdkn?=
 =?us-ascii?Q?etwOFslqhUlfCpc4BqN+lpfk8QRuxuNq8rSHm4SSeAvN2OSQKmS9tNwH6H/G?=
 =?us-ascii?Q?mTnc5TGly/DPif1OLblFfKVBM4cMBJRt9g20VFuK9hZd5Zz0iiVnyz9IRjwS?=
 =?us-ascii?Q?ScH/pPHaduinpA0lQZPeSIScCi7jvg3/a2XGi8B/WgZu8DceCIY4UbvrCMTU?=
 =?us-ascii?Q?8s8vSeAANLv2eXtSE9k+IYZnke8KcpvOjH+zTEeXyrSrB5wdz+1086+CqJNk?=
 =?us-ascii?Q?/aTvnT2zUr+QJjAgeH4R8pPNI9eFcb21mFNGJtbqMp470wRv/63CxCYi9M15?=
 =?us-ascii?Q?uXS7A/uzwq5+Ig7GipnHeQJaOBatQJeTteHqBMN2uWgYC8CH13m2bo+/rTWP?=
 =?us-ascii?Q?dx99+JvSarei0XsiJ8Rvspu+qyHA6gs1cpWk2lZs3iJ4np2usl1M4tV/MdAx?=
 =?us-ascii?Q?Aco7BZaPEK2P27PwJrgq/HuoTr7tnqauz/MW7mwS+pq6ZAOwpisV5LoX1P2d?=
 =?us-ascii?Q?sMzCinjf+ZQqhlv7GP8OGoww+EY8WlAFqcPJ/Npq0DZsl2EpRm/YXZtrACKQ?=
 =?us-ascii?Q?Lw0PzhWFaK7MlJvovBldEhmBbcOJftnHJB1GM5sf16IcgLS3XFt3UiVIskzI?=
 =?us-ascii?Q?9QfOw7CcCA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0a45025-4ddb-48d9-a132-08df62a41c4e
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 16:28:30.0041
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gBXQHNV2Wf7pB+dgpJv+Gn36dDIRJPJVW7zdzNL/w5QGnNiariBJmET1RCmHvQRECPwolqNVZ+33bcIUNl9l9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9327

On Wed, Dec 23, 2026 at 08:13:57PM +0800, Ren Wei wrote:
> From: Darong Lu <zzyy19904204639@163.com>
> 
> To: dsahern@kernel.org
> Cc: idosch@nvidia.com,
>     davem@davemloft.net,
>     edumazet@kernel.org,
>     kuba@kernel.org,
>     pabeni@redhat.com,
>     horms@kernel.org,
>     netdev@vger.kernel.org,
>     linux-kernel@vger.kernel.org

This shouldn't be in the commit message.

> 
> icmp6_send() probes for a route preferred source before it has populated
> the flow with the reply mark, output interface, UID, flow label, ICMP type,
> and ICMP code. In an L3 master setup this can inspect the wrong routing
> table and then pin an ingress-domain source in fl6.saddr. The later lookup
> cannot replace that explicit address, so ICMPv6 errors can be sent with a
> source from the wrong routing domain.

VRF is not the only failure case. I suggest replacing the last two
sentences with something like:

"The partially populated flow structure can result in the kernel sending
the ICMPv6 error with the wrong source address."

> 
> Populate all routing selectors before probing for a preferred source. Compute
> the multipath hash from the original skb before source fallback, and mark it
> valid even when it is zero. This prevents fib6_select_path() from recomputing
> a zero skb hash using saddr=:: during the probe and reusing that different
> hash after source fallback. Both lookups therefore use the original skb hash,
> including its zero-hash ECMP bucket. Other callers retain the existing
> zero-hash recalculation behavior.

I don't understand the "mark it valid even when it is zero" part. Why
does it matter? If the hash is zero, fib6_select_path() computes a new
one during the first lookup and stores it in the flow, so later lookups
use the same hash. Please drop the FLOWI_FLAG_MP_HASH_VALID flag and
adjust the commit message accordingly.

> 
> Fixes: b93cfb9cd3af ("net: icmp6: do not select saddr from iif when route has prefsrc set")
> Cc: stable@vger.kernel.org
> Reported-by: Vega <vega@nebusec.ai>
> Signed-off-by: Darong Lu <zzyy19904204639@163.com>
> Signed-off-by: Ren Wei <weir@nebusec.ai>
> ---
>  include/net/flow.h |  1 +
>  net/ipv6/icmp.c    | 33 ++++++++++++++++++---------------
>  net/ipv6/route.c   |  8 +++++---
>  3 files changed, 24 insertions(+), 18 deletions(-)
> 
> diff --git a/include/net/flow.h b/include/net/flow.h
> index ae9481c40063..2178c4ba7d38 100644
> --- a/include/net/flow.h
> +++ b/include/net/flow.h
> @@ -41,6 +41,7 @@ struct flowi_common {
>  #define FLOWI_FLAG_KNOWN_NH		0x02
>  #define FLOWI_FLAG_L3MDEV_OIF		0x04
>  #define FLOWI_FLAG_ANY_SPORT		0x08
> +#define FLOWI_FLAG_MP_HASH_VALID	0x10
>  	__u32	flowic_secid;
>  	kuid_t  flowic_uid;
>  	__u32		flowic_multipath_hash;
> diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
> index 9fe95a4774fc..2dbe44d8cf0a 100644
> --- a/net/ipv6/icmp.c
> +++ b/net/ipv6/icmp.c
> @@ -752,6 +752,24 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
>  	memset(&fl6, 0, sizeof(fl6));
>  	fl6.flowi6_proto = IPPROTO_ICMPV6;
>  	fl6.daddr = hdr->saddr;
> +	/* Set routing selectors before looking up a preferred source. */
> +	np = inet6_sk(sk);
> +	fl6.flowlabel = ip6_make_flowinfo(np->tclass, fl6.flowlabel);

These three lines should be removed. sk is an internal kernel socket. It
doesn't have a flowlabel or tclass.

> +	fl6.flowi6_mark = mark;
> +	fl6.flowi6_oif = iif;
> +	fl6.flowi6_uid = sock_net_uid(net, NULL);
> +	fl6.fl6_icmp_type = type;
> +	fl6.fl6_icmp_code = code;
> +
> +	if (!fl6.flowi6_oif && ipv6_addr_is_multicast(&fl6.daddr))
> +		fl6.flowi6_oif = READ_ONCE(np->mcast_oif);
> +	else if (!fl6.flowi6_oif)
> +		fl6.flowi6_oif = READ_ONCE(np->ucast_oif);

Same regarding these four lines. np->mcast_oif and np->ucast_oif are 0.

> +	/* Keep the preferred-source probe on the same ECMP path
> +	 * as the final lookup.
> +	 */

Remove the comment given the flag is going away.

> +	fl6.mp_hash = rt6_multipath_hash(net, &fl6, skb, NULL);
> +	fl6.flowi6_flags |= FLOWI_FLAG_MP_HASH_VALID;
>  	if (force_saddr)
>  		saddr = force_saddr;
>  	if (saddr) {
> @@ -768,16 +786,8 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
>  			dev_put(in_netdev);
>  		}
>  	}
> -	fl6.flowi6_mark = mark;
> -	fl6.flowi6_oif = iif;
> -	fl6.fl6_icmp_type = type;
> -	fl6.fl6_icmp_code = code;
> -	fl6.flowi6_uid = sock_net_uid(net, NULL);
> -	fl6.mp_hash = rt6_multipath_hash(net, &fl6, skb, NULL);

Only these lines should be moved.

>  	security_skb_classify_flow(skb, flowi6_to_flowi_common(&fl6));
>  
> -	np = inet6_sk(sk);
> -

This can stay as-is.

>  	/* Don't send parts of a decrypted skb onto the network, see
>  	 * __icmp_send(): no error about a received skb. Before the rate
>  	 * limit, so that such an error costs no credit. The check of a
> @@ -797,15 +807,8 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
>  	tmp_hdr.icmp6_code = code;
>  	tmp_hdr.icmp6_cksum = 0;
>  	tmp_hdr.icmp6_pointer = htonl(info);
> -
> -	if (!fl6.flowi6_oif && ipv6_addr_is_multicast(&fl6.daddr))
> -		fl6.flowi6_oif = READ_ONCE(np->mcast_oif);
> -	else if (!fl6.flowi6_oif)
> -		fl6.flowi6_oif = READ_ONCE(np->ucast_oif);
> -
>  	ipcm6_init_sk(&ipc6, sk);
>  	ipc6.sockc.mark = mark;
> -	fl6.flowlabel = ip6_make_flowinfo(ipc6.tclass, fl6.flowlabel);
>  
>  	dst = icmpv6_route_lookup(net, skb, sk, &fl6);
>  	if (IS_ERR(dst))

And this hunk doesn't need to change.

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 824f73ef4525..5eb078146cb9 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -475,10 +475,12 @@ void fib6_select_path(const struct net *net, struct fib6_result *res,
>  	if (skb)
>  		IP6CB(skb)->flags |= IP6SKB_MULTIPATH;
>  
> -	/* We might have already computed the hash for ICMPv6 errors. In such
> -	 * case it will always be non-zero. Otherwise now is the time to do it.
> +	/* We might have already computed the hash for ICMPv6 errors. In that
> +	 * case FLOWI_FLAG_MP_HASH_VALID is set, even if the hash is zero.
> +	 * Otherwise now is the time to do it.
>  	 */
> -	if (!fl6->mp_hash &&
> +	if (!(fl6->flowi6_flags & FLOWI_FLAG_MP_HASH_VALID) &&
> +	    !fl6->mp_hash &&
>  	    (!match->nh || nexthop_is_multipath(match->nh)))
>  		fl6->mp_hash = rt6_multipath_hash(net, fl6, skb, NULL);

This hunk becomes unnecessary as well.

Since icmpv6_rt_has_prefsrc() now takes VRFs into account (oif is
non-zero), we need to make sure that it doesn't indicate that the route
has a preferred source address when the nexthop device is in a different
VRF. In this case, the address belongs to a different VRF and
ip6_route_get_saddr() will ignore it. We should fall back to deriving
the source address from the ingress device.

Please squash the following and adjust the commit message accordingly:

diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
index 7bba9d393295..27dba036f398 100644
--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -246,10 +246,13 @@ static bool icmpv6_rt_has_prefsrc(struct sock *sk, u8 type,
 	dst = ip6_route_output(net, sk, fl6);
 	if (!dst->error) {
 		struct rt6_info *rt = dst_rt6_info(dst);
+		int l3mdev = fl6->flowi6_l3mdev;
 		struct in6_addr prefsrc;
 
 		rt6_get_prefsrc(rt, &prefsrc);
-		res = !ipv6_addr_any(&prefsrc);
+		res = !ipv6_addr_any(&prefsrc) &&
+		      (!l3mdev ||
+		       l3mdev_master_ifindex_rcu(dst_dev_rcu(dst)) == l3mdev);
 	}
 	dst_release(dst);
 	return res;

pw-bot: cr
