Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798655844;
	b=m17K/WhZ9V1xiaSRhatCkVu1Ax57DcSUQx+rc5oUa+Ij2kUJY9JjktP/8M3In9F5MQHG
	 CrD2DBaE0hm5xHXJ3ttrGm0Ov4dcs+ZCN/gP2wWQdoayZYbT1Nw7XqXpTW7n58AQ6w0KX
	 GtA9NZNgrl06rNzt/UQh9uEC8YIu+nFHlal3IY7SdSBLfs7s/E/Wc3dPigJ4gc9X2HwZz
	 IyIJO5/h1nfCBrya83RBtaw7PwpeYSxuDwHzZz/9aHoi8nTBgZ+LoOW+T4s8GE/mkuU76
	 VZia2Z9Ie+dRgcGnYsnQcdE2yj9tF5pYUvhwcoOXDKnPIIZ/FnHWP+J7I8nUJs2HvIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655844;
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
	bh=qV1J8HmyXmum3slGoTLI3tdZoHlvTciclp+BPnDrDfY=;
	b=UgbxbRaNTGUrNwxSy/vdcluSU2HZ8m/vw8gs/OsqHA69CkASSbxxc/RVHt3EOgmANe7e
	 JZwB9+ZgQZSCCPXCdOG/y60CeV6vL0shs5HuViMgn/e9kWqAdr7afR8bJ0gz5+0+reuOW
	 3dCe9yRCxW4BkNI1vySYLJsbAkMiriB6066HAmqR5A6acrB+ksMsy7bxATE3wvigJrauq
	 D3AzIsVr37ZZy7JZNX8daNBeVWZE/sdEnZoRMJAC7NgwuOthUFsTpa63AmyJPNEaJXpDD
	 vGYWr37EzCDheFRIcbGvO37F3FHRFGNc90ppdAWjn350Zq0P4xFFLURWCf8uSCNdKLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=htlG3LjQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.71
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013071.outbound.protection.outlook.com [40.93.201.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDC5606A685
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFDC5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=htlG3LjQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ycAk/DwNvQWXr8hSuoBZ5UOocRmPgnJBo/dXbN5ODwFJmUI62NJ7jy0ezYP0/g71qAI/bghiwiQke0TVVcEi9WWFb7H/Aynh5Ltl8qQdl03i5b3ooNspn7dUbY5gV67a/s+0i/rpq2dzpso1tIvHfdTpNl2rEfZiRU/wHpyJHTNg/8oOB36KyAe7CUsXeI1PSl80xskNUvxtN79a0DgQmiptLdXA406YSoelRH6y9Kfvmf49W4UUYuetbcjv5hdxULmbOSIZvsoB7hBR999A0sNSsar00IISD8CUB1iUcS+bIiA2+r78FIpEC7nayyuFGHWBrDZmSpufvWzRjKjoug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qV1J8HmyXmum3slGoTLI3tdZoHlvTciclp+BPnDrDfY=;
 b=oDOxA5fJn4m+XfGqurIC8yuGzTPCESz7IZV8d8QO3bss4LlgCGpp4dRyaZ4o16IPjRTJmYc3qQnMzgFkERx/cL33Yu0zrigdrYHaPOIp4z9VObKPilb9qHR8ACkjsfQsVG9agnol0fuAEi3dBI6MZ4lnC2ACDHgMljd3vDG85YQjSe+ZfPE9VEYlHgrN7oDpRTvPK1FkdGgR7lnu5ikez0H+FQ2hT+zMIQDe8kyo5X9aatHFW4/A8VncXQRCCumlMPAK7Fs8aAhlcxiqRzuVNbAFopfgga6HLTnO/c4xF3BMqIPiIROb96ek0kP3Yp/hoYC/A1nUAk/og7jkqZsg8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qV1J8HmyXmum3slGoTLI3tdZoHlvTciclp+BPnDrDfY=;
 b=htlG3LjQugppHyzIVohMhG2BVq9oV4/Rfez0DRkfdJ8t4Dhz3eUh37Bm4vtKqpwQSsX4uOYdTECs8/l4e5Rrb4X5vNYo0OCFSXp0PwyNDE8e0ysMtEoNq9OZD8WhAgvxa9BlX1IoaGHfzl/BEc1E9B4OOvb5eV1Bf9eWNE5ME50hLvTwV08rwA4mNxUHQZDnro2OGnq6AmbhfMU/v48SOvCnCztShzREfvfjjv0X3e1VFLBtwdwbAgyQES/Te0pn3EspApAfXaU8NreHnxd5skU1CTOs7BZM0natyFdPH8PPtl7FxPAJTWQ6rSFbffag58bTsJ9gytqD504NyqcbJQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by IA5PR12MB999301.namprd12.prod.outlook.com (2603:10b6:208:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 18:37:19 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 18:37:19 +0000
Date: Wed, 30 Dec 2026 20:37:05 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: weir@nebusec.ai, netdev@vger.kernel.org, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	code@timstallard.me.uk, vega@nebusec.ai, zzyy19904204639@163.com
Subject: Re: [PATCH net v2 1/1] ipv6: icmp: set selectors before preferred
 source lookup
Message-ID: <20261230183705.GA1657902@shredder>
References: <3b0369ef74252f6fb1952d4d998a17455d93f171.1798307349.git.zzyy19904204639@163.com>
 <179865289300.2435140.16655826646337563324@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179865289300.2435140.16655826646337563324@kernel.org>
X-ClientProxiedBy: TL2P290CA0030.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::16) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|IA5PR12MB999301:EE_
X-MS-Office365-Filtering-Correlation-Id: c92f9015-9d06-4fa2-b008-08df66a3ef52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|7416014|376014|1800799024|23010399003|11063799006|4143699003|56012099006|6133799003|13003099007|3023799007|18002099003|22082099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YrUn1OzBRHxjfKTCqe8RKWOU4KBQE2+QRMwodrJxq7yfmqZrKWhl75NYoLV8WJErnsbGU1aBEJZajQX9GiAJveRtHCd6hKSoH/y/yQAGhgO2APG8Mfcjz8n0cxjTWax3rTsf867ms4sCXN+NNMEmzHGi86lEctKXcazHj5d6Ed9H/NmtMOWPDAPVFr8oR9gT6vyuU/vZvPBH9xBI6fQy7BxpwoS8JbLNPuwoPMuDmrcdaE1idHbk1H0sePqyYV4B8CknFdwKg9CWHZzUH6JAk5sA1bj8QpkhYZxKMNy/gWBqbZTXrQ8rZjYRA0mqRdd9eFdqi9/SZCU87iREtuiHHOkvcJR9RBA/dVexEugYv1MSJWp/0CRV1Kp9OhZx2F7zcTU3iWqG/c8cyHAzl3STapoMjk+KfvOuSsXcTOtPZrXvLYWixbIiXsGiXuMTB9ue+ndSYRI/pn1eICG5H3/XkiF9Dza/bM05Od2c+tlB+LWQMPQxEO+bxCFrKhh+wZFNiBPhp7dCoj0z6u9BhK2xmAxASrTY8iCA1ZPJUi0PX+NNkIRRen0Ij9gLFMAiB0OXdYtwdFhqV23Umd5x+Ut1+IDAffRGcr5f08yjR/KJyHEhsuDJ/uv0uM58LXxYNqFk2IFx0IJY6zYXYiFl67qf3X/hwYwbPeg+UvI41mieiTE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(7416014)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(6133799003)(13003099007)(3023799007)(18002099003)(22082099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9aaBn0nIlmi1VDt/1vWzx/cZJf9DJ7+0xH55YR/NuZ2VABEoaOdeVtZGNd7V?=
 =?us-ascii?Q?JzBNKL8IrkFBEEDGRhLKSbKHFEOAwe92+wtSiDCjP4M92DUT6vUUn2/GVACM?=
 =?us-ascii?Q?9kbqpFXAq1jcsex8y/IxEDIjQSr8ioYg4ymliB4W/b1q30g+qxMJuBPTvubw?=
 =?us-ascii?Q?AnavVk4xS3R695c70vwta49vMYn3pi7umjbrhfB7e3Z8zdIYHlkFIzCnUzZW?=
 =?us-ascii?Q?VX8BATx2C232ZHSltO3DID0Uzs4yK/THttovBDMPRWu7/R0s+qhTizJp0wdJ?=
 =?us-ascii?Q?xAtvb+pKWGwqF2jKMq1qFLQqSl6WHARj31Hp86NbTnICOWXYhOaEulCysTbQ?=
 =?us-ascii?Q?1o+APnXPHpHi4SFNF3Tf2tX9AJ0szAR3pXLdfwHTkmTGiEDMbm/22QhsjyEn?=
 =?us-ascii?Q?46HxOwyaNcM2/sl1WZX7dJ1wF3nzJWldHaF/uUuVFY2ogyqbURWA+Vo2u8P5?=
 =?us-ascii?Q?F6Tzf5YEBmiuUe+gFo/9/+1UcCDHXrcs/pX2RFeA/TUpwCL0ntB/TUvDfh4r?=
 =?us-ascii?Q?pPnFGpknmQgRZXyzjHHphgpt50upl24sL4txNVd/MvcgNupADGPsnb9bLPRf?=
 =?us-ascii?Q?VFOnXp5Xm5MAgmRy5YlY9SGlZObe0mw5YdcktcBEZztv+3UAgDSJ1qNAlezj?=
 =?us-ascii?Q?g715yQ9j0K5ZD81h14988+G2fbf6O7oehfE2CJ1gXvmh31IZ/dosbwrBhhdY?=
 =?us-ascii?Q?AAQJ4WBUYAAsG4jhQJEaz3OUrlX5ZLA9neTuKSVclBw55+lRGMtZfL02ugym?=
 =?us-ascii?Q?VrHTjKDuBlHMyEeH7v4sHN+muGBn3DiLKaNm1uRSrt8zt4vtk0j61jQkg+Lc?=
 =?us-ascii?Q?LI7VStHbXTRK6Z4Dw9IGNxoydrL8mHAQRcd4440DL7/RZvaGjtfiG3TlFhRs?=
 =?us-ascii?Q?UGt4ChEpIt154Tne9pEfKJcHHNGb5Qmf5nhAje7/xWz6S1M+sXhzXA98/csg?=
 =?us-ascii?Q?ByL8aDn6sZSo5B4/Lj466ECLrLhjxfD3h2BGxVE4Iof4DeC8Jyv4UKizMeh1?=
 =?us-ascii?Q?14e3d5D8zeQBj/+C0YucmsEEQL0uHX9znlCxaVmRBjLwH7RZ5k7rRffwwsAC?=
 =?us-ascii?Q?e2lfhp4YYNUXDMFIIrNDHU4+uFrfjWa7SC7/peX+3u4oDr9q4bz9YXgFNM+2?=
 =?us-ascii?Q?GTyqAN+pOWH7fLUbc+5GY/NVMGKECdM/mvN0Bn7PruUFK+2aoXD+Q01AZw0C?=
 =?us-ascii?Q?HmLX2yBh6yFcSbjXz0z3txiq7C4azfbR+LuIvW7HOlF0XNlALSJdbGKy8RXj?=
 =?us-ascii?Q?G9VU7Yrqn9WhF7Rm5NL5KmGZUCc+ZiSUnIaoahj+LDvIPAJ13UQ15BQhokA5?=
 =?us-ascii?Q?0FR0OIMd140lTuPwauxMvxbZBM0OMLnEX+ZT82VxXxRWm+DfM1C8qKnqwd+W?=
 =?us-ascii?Q?MpZCIsz69GHZ0xGZS6OdW7e8ETgnWS6htv6dzrSM/5K6ACNQT2penLjsOUGX?=
 =?us-ascii?Q?aY3FxKEIuYO+3+SlS/MnmCXEEpGkOMb7R2RC8sBArKzkmH9GYPvNYAfJA+5/?=
 =?us-ascii?Q?BGrC/0VBNhfkEGKP+CUana7/lcAmITrHvTzIBp91O0/vp/eG0Iui6P6irhkE?=
 =?us-ascii?Q?pVbCnwcxEkQQmfDZQSc1vRK0xBa3XQOCVSox9qSnOR9q0nM505/UL8O6skH1?=
 =?us-ascii?Q?rSuJBlZNnSVtyaZ3BmbGnl8TeQadO+0fBA/g4GvYHoA1bdwqZliUdcmr24iB?=
 =?us-ascii?Q?/Mnzrtte2DE3O8ZR6O0Zb76k6Jp0Y2SC2Zmt10Gli/6VSOqb?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c92f9015-9d06-4fa2-b008-08df66a3ef52
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 18:37:19.1717
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pOXhHp43XW/lazu4tVkp46MOQ/DduW5MyBYgqA8v+GsEFp3GoPxcdRNF3+3PxpyNcDZt26g/bvSorDRUGjfIPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA5PR12MB999301

tl;dr - I think the patch is fine as-is.

On Wed, Dec 30, 2026 at 05:48:13PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can this accept a preferred source that has already been invalidated?
> 
> When a preferred address is deleted, fib6_remove_prefsrc() in
> net/ipv6/route.c clears only the prefix length and leaves the old address in
> place:
> 
> 	/* remove prefsrc entry */
> 	rt->fib6_prefsrc.plen = 0;
> 
> rt6_get_prefsrc() copies fib6_prefsrc.addr without looking at plen, so
> icmpv6_rt_has_prefsrc() still returns true and icmp6_send() skips the
> ingress device fallback.
> 
> ip6_route_get_saddr() then rejects the same preferred source because it does
> check plen, and selects an address for the egress device instead:
> 
> 	if (f6i && f6i->fib6_prefsrc.plen && same_vrf)
> 		*saddr = f6i->fib6_prefsrc.addr;
> 
> This would happen after adding a route with "src X", deleting X while the
> route remains, and then triggering an ICMPv6 error for a forwarded packet,
> such as hop limit exceeded.
> 
> The plen mismatch predates this patch, but the rewritten condition adds the
> same_vrf half of the ip6_route_get_saddr() test without the plen half.

This is not a new issue. icmpv6_rt_has_prefsrc() called
rt6_get_prefsrc() before this patch and never checked plen.

It will be addressed in net-next as part of my patchset with the
following hunk (will need a rebase):

diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
index 7bba9d393295..6884938c445a 100644
--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -239,18 +239,14 @@ static bool icmpv6_xrlim_allow(struct sock *sk, u8 type,
 static bool icmpv6_rt_has_prefsrc(struct sock *sk, u8 type,
 				  struct flowi6 *fl6)
 {
+	struct fib6_result fib6_res = {};
 	struct net *net = sock_net(sk);
 	struct dst_entry *dst;
 	bool res = false;
 
-	dst = ip6_route_output(net, sk, fl6);
-	if (!dst->error) {
-		struct rt6_info *rt = dst_rt6_info(dst);
-		struct in6_addr prefsrc;
-
-		rt6_get_prefsrc(rt, &prefsrc);
-		res = !ipv6_addr_any(&prefsrc);
-	}
+	dst = ip6_route_output_rcu(net, sk, fl6, &fib6_res, 0);
+	if (!dst->error)
+		res = fib6_res.f6i->fib6_prefsrc.plen;
 	dst_release(dst);
 	return res;
 }

[...]

> [Severity: High]
> Is dst_dev_rcu(dst) the right device for this check when the route uses a
> nexthop group?
> 
> The dst device comes from the nexthop chosen by the multipath hash in
> fib6_select_path():
> 
> 	nexthop_path_fib6_result(res, fl6->mp_hash);
> 
> The check that later decides whether the preferred source is used is in
> ip6_route_get_saddr(), and it takes the device from fib6_info_nh_dev(f6i).
> For a group, that resolves through nexthop_fib6_nh() to member 0, whatever
> the flow hash:
> 
> 	nh = nexthop_mpath_select(nh_grp, 0);
> 
> fib6_check_nexthop() doesn't appear to require group members to share an L3
> domain, so the two checks can disagree for a route in VRF red.
> 
> Case A, group {nh1 on a default VRF device, nh2 on a red device} with a
> default VRF preferred source, flow hashed to nh2:
> 
>   icmpv6_rt_has_prefsrc() sees a red device and returns true
>   icmp6_send() skips the ingress device fallback
>   ip6_route_get_saddr() sees the nh1 device, rejects the preferred source
>   and selects an address using the VRF master
> 
> That is the situation the commit message says falls back to the ingress
> device. If use_oif_addrs_only is set on the VRF master and it has no eligible
> address, ipv6_dev_get_saddr() fails and the ICMPv6 error isn't sent.
> 
> Case B, group {nh1 in red, nh2 in the default VRF} with a red preferred
> source, flow hashed to nh2:
> 
>   icmpv6_rt_has_prefsrc() sees a default VRF device and returns false
>   icmp6_send() uses an ingress device address, although
>   ip6_route_get_saddr() would have accepted the preferred source
> 
> Could the probe test fib6_info_nh_dev() on rt->from under RCU, or share a
> helper with ip6_route_get_saddr()?

Addressed in my reply here:

https://lore.kernel.org/netdev/20261229185059.GA1091895@shredder/

Requires a very unusual configuration of a nexthop group object with
nexthop devices in different VRFs. I will look into it after my rt->from
rework.

[...]

> [Severity: Medium]
> With these selectors set before the probe, can icmpv6_rt_has_prefsrc() leave
> an unintended source address in fl6?
> 
> The probe passes the live reply flow to ip6_route_output(), and that lookup
> can write to it. If a rule matching on the mark, for example, has
> FIB_RULE_FIND_SADDR and a source prefix, fib6_rule_saddr() in
> net/ipv6/fib6_rules.c does:

Also addressed in my reply:

https://lore.kernel.org/netdev/20261229185059.GA1091895@shredder/

Checked iproute2 / systemd / NetworkManager / FRR and they don't set
this obscure flag.
