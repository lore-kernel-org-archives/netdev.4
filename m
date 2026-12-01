Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155395;
	b=I94+5VrTuk+8enfnBz/IdllOJQTZuH8JZBbzUeXVJop6+0VL5F/0/YZAZekGEr69wkOn
	 B2nHlFkASSk8VvFe4M9KKt7fcsHjjkAclXmyNfXU3mfbVggobcbc7mMNUQJ0XCsO39Mln
	 +J/txpwoQ1ybEvXIldqHLu22A9zX1caugJw6aevO7MgzCk7vz/tr3qGB3WH4tBB5O5Ygf
	 6P+tCPWSIRDgzUBCn7mOpcm7g44fF5DubiNAm0zXqLPMLCwDhMwFKOglWVUo4RfUqmhsG
	 llkQ6JO4/ai7zu+te95VLItLX5KtX3Up1liivMR6xOuxvJsLYJxcy4OFdXG9G3Y7dvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155395;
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
	bh=opHWN/wILAJeG8s1NPm1oBTpA9deK9sTBlRVFwAwXlM=;
	b=XzUpYumAQE/jCC+ghH52QMOvtg0DLIZdeNQshMo+QuNbk66SwprZwdTVWcFHUfINRN53
	 8W+WaO1O+MHcu6/SNbFcWMPf2NbB/VHpHK24w1bb+V64CDkBEQ4J80ocQgj9nA4XDsch9
	 g08V1jNslChvYgRZn8tk64FW9W2jRuxLpVZrjiwfrjUUZn6JN1N7XNtU65T3h4pTWxK5f
	 5yrMvHruPzqJNnbfN2rIKPQPyoaJRq6YB8ro10zSL0Ceiz/fp1JINbkJhFTRlJU6aRq70
	 Hy1NvzDtn89OHCpkCTnrV1nfdUyHp2LpX8ydVcm7oULnct72FAQN8dc2zxrYGDB/1QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OWkZOK6L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.53
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012053.outbound.protection.outlook.com [52.101.48.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5D0606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 20:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA5D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OWkZOK6L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bImzck6ijUYRRzhniL4fkTRWaQengn/4aRjS7XJTEJbBwVcAy6LNzRmJF2f5A3LXI7pC9I7YOJR+Pn3CtinzTzkdrgVOrbqBiJr/GEofXHe9wyTyrr2ZCV892iCv0wkbpZP3XPnfL1NDdeFFuFT+ZKZXRPfaCWmitA692xm5GT25qBxWg//IeLsDdcvFdG6qHHXJCB8BhSvL5/vzKe8pKdNfHsI9PK1fPIsn+60FwTJCFCob5bx/qCYP+5ZgM1GpyfC9BN4fBoZmDMIPExwCf43vlLdLZAhnUdGc2EEnVsJUJ3L+EeAJARShKq9ZgHgieEVleCGJlp1bXyhhteLvOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=opHWN/wILAJeG8s1NPm1oBTpA9deK9sTBlRVFwAwXlM=;
 b=gU08Hx7P9t+C/Jpgq0dM9oO4jtVvxdXwHpnrE8+ULANYgRdc9Cl6tqqC1uRAwP5cjWoykplhMUJthD6XJbWHGdLqQPIh2RVFAMQpPba8+z2Hxxpsz9WHzZh7o/BaHfoh22pj12BUWKPU42R/lTJHsnHwvRiXBxTEZyZYup4gSVBgMI3aL5ApeHyR9Y76Sh/EUOHOn357Jo/2z84MuBRGl1+oz4gm4qWQv1sYIKYzbfUhzAahdeykNugEePsSLM9Qqu1BJpH8h5i6/NotjgGjP2EXIttt3+DihI7U2w/6dNqHN8W7yMNmjNzJHcjYQwVjdQX/dnpVs6A3fSDo3Uf14g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=opHWN/wILAJeG8s1NPm1oBTpA9deK9sTBlRVFwAwXlM=;
 b=OWkZOK6LSSvrWW/PVZ1jMuWZZaZHBv0eJJgt/UslKq80Xr8qjpVVX4hZBBLj5ZQXULe40QcNrLhHSHt/pUH3CQOY/u2hbDNcxjq1Wb7Yk+nALyVeOczVQqqXa6mlsPs9AZMGij2PSC6A07hYPCVl5EgvnOh7Ob0ue8l4FbvY6XAH+bR3OwJ4h4TQgKMVQD/JKFWl7I4SuZSSuFQiKTEDDdfogGdzDwBjU8zGWb/IGsI25BdUwOQ4amvT2HYNDk6sgv0GYkSBUY0jayKaOtpC6yX4kC7+xJcHMUG7C7gPN8ZB95/uK3C2AyulxjnU8vE8pu/7n6og1P8nKR5IirvmRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV2PR12MB332773.namprd12.prod.outlook.com (2603:10b6:408:3b4::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:03:11 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:03:11 +0000
Date: Tue, 1 Dec 2026 22:03:02 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
	dsahern@kernel.org, willemb@google.com,
	willemdebruijn.kernel@gmail.com, kuniyu@google.com,
	steffen.klassert@secunet.com
Subject: Re: [PATCH net v7 0/2] ipmr: forward GSO multicast packets
Message-ID: <20261201200302.GA2365323@shredder>
References: <cover.1795882892.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1795882892.git.julius@bairaktaris.de>
X-ClientProxiedBy: TL2P290CA0022.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::6)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV2PR12MB332773:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c1755f3-ded3-42cb-63fb-08df4fe6201d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|10067099003|56012099006|261026121527099003|261026135527099003|261026140227099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261009223027099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	sCyAX00HK7yRb6MA+hOFm9Roca3tzVk4WCEhpdiFRgQaxe3zK9WA7785zDs2D4Ootrz9PZxn9QtK6HgjbqZhQ50iasXXgtOwrlrz0QOQn2E6XqJ49bNuHFUuE8x5jvgLq/kM3foPmm+G6gOfOeoCa534JJ6AQ7fVwm/tKZUw73NjpqsJF9E3l9u0N3/pOJ8r4Qb3OaI6qoKPgby53Y+wZ/DJ2usMzh1DbAV5EMYzP/KudCOpTzJpxK3E/7A/O64fmYDsb0Qz6pgMCcP0a1Kh3CBkJj5rjdotvRGwu+NFizmMON+6VTU8pWRRDRjkH8NwX3H5v8jIuwf/BGjEj+hUBulslacbk0de2QwCnvPUBZrAs5D2060swsIPx6UmnooFQyGaPJJyu6cD1G93/LaqxkdDKwTAqkAJQQ1gq9GEBkUXsXgPC4qoDMBrcSedxyEbM1BHxnn3WT4KRN9Lqc3l9wvWenDCvxMpd07wjjeWNifrsW6u07Hualx+j8ttYwQzAlO858Hs7Mpc0nENMkE//2r4KnId544xxACDMJzQHNqoxKQzayfnG5OasxsBHjFc3Sb8jvsAwwqtXuBWN3aORtscJYr8FFnlRKh+TWdqYs0hVD2/H6w79neaeR/4LYirzlfgkLqGuhMPheaVlyPQN1PbIoJ/ec/ofETgeq0BXAs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026135527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261009223027099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dov6kZspfGHP4cWE0BnFL49jTCRn0M2wrqnY1TS3TELcUVy0qxMkzMJkKt6c?=
 =?us-ascii?Q?NsCpfkepdt4EvTvbJgLtOqkXqJltCeQWB/T6O71I4hbjHe3vYVi2O1LQ6r+0?=
 =?us-ascii?Q?ZdzRgZLBbeCgd51jkOL7xz4WSxPiYI9nJn3YdBB7WCQq+qEjEKsTxjvmxQ/P?=
 =?us-ascii?Q?/+aONxDU7yrRaMkAYnlIaT+XYRHupLnc89MtHehU7lqyU3eOCbKRRlZQ85Lf?=
 =?us-ascii?Q?/zb+zlPZmn2z2Q3CNueVCFoaE6B3GFADhM1jttYKIvM8W0gGUNn+qdEoSzs7?=
 =?us-ascii?Q?CC8jmi9jfOQF+2oHgJXU9tCHcN9ph2NPlI2jT1jiqgqv+k7SPIVKsEMlvP7n?=
 =?us-ascii?Q?VyTyugkytuf2NMNDUT6KutAoIXbMlQtIQlpGfsmqQ50zvn+JyI5bR8qRQRXD?=
 =?us-ascii?Q?hYOjoBf+XL1U4St6ZE0UCk8oZNIXRa1isO9I5rPueGUoPS0NmDLQgrg3anq+?=
 =?us-ascii?Q?siFe1i78vcNIEgp7Ufin3my4YuKsLpyN2eobVeoD8fxqjom7COp0MT8EMFNx?=
 =?us-ascii?Q?L1mfsP9yowB8AUYJHDgpKmzmBtatEYnXgKTEt6ERI1UwkYBzIEzBakelyHZE?=
 =?us-ascii?Q?6s7ajV9vTxuEJjjUOe/3fIw+7W9WRzaadIDR3DdWFeKF3Qt/nhg0pDDMhD/I?=
 =?us-ascii?Q?zlih1I9uyh7k419fth3mJA1nwAqAR3hKtX3lzLOikdLUqg42B2Fl9naZxRRY?=
 =?us-ascii?Q?g1fw42xYbScUbBZ17TQU9aWrikQXC7NLWFxi8eh8UdZELrBzF0gMp7/EozVd?=
 =?us-ascii?Q?TJQNhe/G6KRIIvL7zhhOcjFoFQH1wzRZki+3lUAiQ9JKoZlZ8kIcpPT6T8Bu?=
 =?us-ascii?Q?tZiPNPLJ1cuGk7+UBo/hgNImFPT1Gof5bDTwimkBJorTmD+pxLRmGagIas7f?=
 =?us-ascii?Q?xV1SPZTO83ASt8dB0oKdjvCl13BgLUmcYHgWrla80Uy3hlfJgQSaOeOLgkhs?=
 =?us-ascii?Q?Y1d0XY2rJsDYjYp2anLQdSK4df8O9ppPxVMhfExe/hHkI5EoAWuD/f5aXXbE?=
 =?us-ascii?Q?p8BeOOBUweP4TkryXXuwdyS9aC+5KW2Xw8DNqeagtsNoJFLnQUQHLUNByzRV?=
 =?us-ascii?Q?FDIPB5oVafWDhYUaNaiSnIKQGw1eV8g6l7781nUjOqidOo8TBQkPAk1ZPCp4?=
 =?us-ascii?Q?hSo21xKQ7ix8LNgVCDgDaOuQEt2b9NmKa5zswSGLZpJ06B8ocaVogkbIZ1B3?=
 =?us-ascii?Q?w4I6+GtjKNyKdAGTiACJKuiJHgGnQwyhLm+tOtgyZK0LnE9Av8Wu2b88UjrF?=
 =?us-ascii?Q?5xo8gzwE1t+a/BnbR3WUL6NV5PJCbgfuVO7/xTlpPwmFlNPJIPMYyc01Lmo+?=
 =?us-ascii?Q?dwopz+RG8wDSSCHCfEXehsQ0X05Qg3oPs9sqYpMAEiI1ZtrF+v3Leu13TnzK?=
 =?us-ascii?Q?qDpVmbe2UObiqlvO4YVosf+6oIBfSNlZkSbfVV//DZ0DShEMhZ/vGbnjDyQz?=
 =?us-ascii?Q?Ue9Ok1Q8xYcExtFlE4mUsXNo3tJ1Xr7AujLlXLalbokPuvMQNctlG25aVTS0?=
 =?us-ascii?Q?NCdTwSYto5QEliyjFb4B4Wa9eHWlJ84Dpd2CLfFkJnAkjO6uli65j0+lnth4?=
 =?us-ascii?Q?pXnTYG6tW6ALkgkv4syqdsVaGPeq8LvMOhhK55gCJ6VFvoUyz/iUnI3pZe54?=
 =?us-ascii?Q?ItO8Yotm6SgnmCiVptUmeUh3o9xKuNir3ty3/tup5a+4j0f/eMJbiL3Dy7tD?=
 =?us-ascii?Q?pcNQH79vcDoKHhlvfF2y6ME5uJvI1R0Ue6oWUzF2xxS+IV3U?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c1755f3-ded3-42cb-63fb-08df4fe6201d
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:03:11.1234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4mbosP4bHba3A6tNHkADmsV9/H9NmoqZPp51PXiF9bd+Uzapre6yxcyWl8cQqFtB1TQRGXe2gbBOz3mzojM/kw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB332773

On Sat, Nov 28, 2026 at 05:47:54PM +0100, Julius Bairaktaris wrote:
> With fraglist GRO or UDP GRO forwarding on, a routed IPv4 multicast
> stream arrives as GSO packets. ipmr_prepare_xmit() drops every DF
> aggregate larger than the MTU, and ip_encap() sets no tunnel GSO state,
> so a GSO packet sent to a VIFF_TUNNEL vif is dropped during
> segmentation.
> 
> Patch 1 sets up IPXIP4 GSO state, outer IP IDs and length in
> ip_encap(), segments an already encapsulated GSO packet in software
> before it, as an ipip device does, and completes the pending checksum
> of an encapsulated packet that is not GSO.
> Patch 2 lets DF GSO packets pass when their segments fit the MTU.

Two comments:

1. This doesn't look like net material. The patches don't fix a
regression: ipmr never handled DF GSO packets larger than the MTU, or
GSO packets sent to tunnel vifs. The blamed commit gated the feature
behind "rx-gro-list" which is off by default. It's not like the same
user space got different results before and after this commit. Please
target net-next and remove the Fixes: tag.

2. AFAIU, VIFF_TUNNEL vifs are only used by DVMRP (mrouted), which is
obsolete, and I'm not aware of anyone using them. Therefore, patch 1 is
most likely going to be dead code and not worth the complexity. Better
to just adjust patch 2 to keep the current behavior for tunnel vifs by
not applying the GSO exception to them, and explain why in the commit
message to suppress comments from the review bot:

diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index 836f3f95b20c..4e6bdac403f0 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1936,6 +1936,7 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 	struct rtable *rt;
 	struct flowi4 fl4;
 	int    encap = 0;
+	unsigned int mtu;
 
 	vif_dev = vif_dev_read(vif);
 	if (!vif_dev)
@@ -1968,7 +1969,10 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 			return -1;
 	}
 
-	if (skb->len+encap > dst4_mtu(&rt->dst) && (ntohs(iph->frag_off) & IP_DF)) {
+	mtu = dst4_mtu(&rt->dst);
+	if (skb->len + encap > mtu && (ntohs(iph->frag_off) & IP_DF) &&
+	    (encap || !skb_is_gso(skb) ||
+	     !skb_gso_validate_network_len(skb, mtu))) {
 		/* Do not fragment multicasts. Alas, IPv4 does not
 		 * allow to send ICMP, so that packets will disappear
 		 * to blackhole.

