Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798139003;
	b=yGa8arrnwDrJQNv53zSdlZdAOrHQ2BvJA0u9C0bXhYVbQI6j/gscFFo/NHNNLmm9xT7a
	 bxeL+qjOGOZuP1LYLFeDn9Z7Jx1muouATrO8VkV7pHDpd/jqg3VpnMY1kthhHQgL6jUxb
	 flyzZ07r6TJxq9MnNv/ti3t4zvP5/FY3EtCwSwH9u4DfIMiPuf1Gv74E9WRoS507uL00o
	 Gc+GvKigxbYWc3lwcLqIpf7tdY87iphVKtLA1/4lgHXY1edMiR3sG0cP5d1yNiLoAO6i2
	 /78zURm7+oJwNZtJHG2MdeFW8XoCj9J4cJh5ZAijhJYIYiwm+/djho/FtP9wlajaYcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139003;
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
	bh=6G0w9ct0rNKXFaafR0RyZy7fZKYJC9qDCXCcgFWibTg=;
	b=eCy+OdyzE+C/w4H6kqRncGS7UYXmWPnCE0UjVEniOOSEng5ugkSnVYYfTTD/Xzsf1Jk1
	 NiFqomLIVjCzjj8WL2aXBZyrpsjfJpP7o2MnGlsnFSN6suwGvM2IhrkNp+VXcGlKj0gKu
	 3vEA2yXWucj9rA9Qpx7aQTYxj9aUhTrA1ifUjg94b20/DgzzPIptBEtgJ9HQkv03C/HXO
	 SXfASWdCNy4+ub053vZk36vTgwsz4tWBtFUNXOEgMbCj+bMBP6wp/BEobKF6mm3cy30W7
	 btWK1UbV8np0+gGmiUtcX2MWOXHEuHuWVFYOQFRkPDNd8WoLxW7s/EDbTO0dp70aalQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pIGaDm4C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.45
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012045.outbound.protection.outlook.com [40.93.195.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4093606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4093606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pIGaDm4C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qFvzo0+2kIdrYu2T24oHhLHwBI/MOyPpQi/De3uiXMrwSrZxKUuK468Ec6dCJjA3/ZOAkHISIvv/+SlJZL9W2f/16v71sQezs5iFCCdQpelmA+QtEHbKQNyKRYdzuJWJ8XlI51s91jLd8xR269+bE3VVbnU8alw/QupVpQsPmTlsp3ubjdIxH4PZWu+HXepnp2jw5H+cRxrhiKyMsFhGN6OlfIezFMKzmAUDOB3YLCVmSOe3MJ/RG9e+cGQVcq0XdrlbG0XXLQTn9O+kPrwdbj1T29ZHrN1ylaiTYc3f0L/ofr3yuDWmpqc0eVIyt6LiLEnsNw1FshigzrfDc40tUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6G0w9ct0rNKXFaafR0RyZy7fZKYJC9qDCXCcgFWibTg=;
 b=ZZ8zp2md1B2l9dXO34JsgXF4L/qzihKxNgqHciAEW3gNhj2JBCNs1J6HpSG7cuYqSwV6aaZyFP14J9DougRcj5Iq4I5Z5nRlNKelezAQ4hLZGwFxbTP2oLdgkEGye4fkTCjgz+ypXuHFgy1kJxtDCaAEv2PR5PW3g8Xh0AtlvN4HaRf0A5brLyiHHM0+TwoqOUdjsvp9JECZVSE/0hJq6cxQrOrjAy9xqVGYW7nosiNCqNPLInVRO8jvs1SW36Ds5PZThEXc28KS5+tM4YISqsiDdRx1Pn/Lk+MwQUxHeZZsfBNXEksi8CHuvjabb0YSPuhUU6aj0xQE3vJybRPMFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6G0w9ct0rNKXFaafR0RyZy7fZKYJC9qDCXCcgFWibTg=;
 b=pIGaDm4C+gbDqmC0sC7bvlsspbx9YjEgITdMLiv4QVqoo+7Llj8EITjhSU4cul6tdj1s3RNVokCC5pAWUsqnacMAPK28pjRkRkCHQ28uwr6lBky0gQZn1kEXS7ALsfpeKnafralsDKWYVl83BJqkpY2Uh8w8nDs16HBvSFMlof7aYuOfatQbkJatEMlF5vwfF+hyVjmYbfww7JRMlSa+rAOs8V49JNPbNFIC9bjutJ22mZ2kKLp2Z1zX9Hj6lhcPHuGqANnREKoJJRoqsDyw/JFjNYuO4E5SqXoRg9wZhji0lz0x3lnYa3ukZqGmH+ij7CKFcflqWlgvjEdUL6pKwA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV2PR12MB5725.namprd12.prod.outlook.com (2603:10b6:408:14c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 24 Dec
 2026 19:03:19 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:03:19 +0000
Date: Thu, 24 Dec 2026 21:03:10 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Qing Ming <a0yami@mailbox.org>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, alex.aring@gmail.com, benquike@gmail.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v3 2/2] ipv6: rpl: fix the MAC header overlap during
 the SRH rebase
Message-ID: <20261224190310.GA2776293@shredder>
References: <20261223075054.406709-1-a0yami@mailbox.org>
 <20261223075054.406709-3-a0yami@mailbox.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223075054.406709-3-a0yami@mailbox.org>
X-ClientProxiedBy: TL2P290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::20) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV2PR12MB5725:EE_
X-MS-Office365-Filtering-Correlation-Id: a5ca7d7d-ae8f-4326-6df8-08df61f092cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|261223233116899003|22082099003|18002099003|10067099003|261021123027099003|11063799006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	2KNhWyTJtw6WGQ44tWwbebmYjZhqkTgdH/aK1SmEWk3noAfHHwnWzSCGGUHuDV0bDlt8Ezl3Vc7buPGLZoD3r7TBBEv6lyiRwCl+gk07y7bo9RLyPxzD3XrOH2LNJ7EHfn5bWpP77xWlL4oEOqDgaeI5zokRWStiRvFVNifitb1HXH6HOyP8jBzqn0Ool3NZBvyZuUQUMqQpxbTJgBFaZnRGe1zVV0yqe/2xlXRFzZgd4G+/swaeG1Sog6HnK6hWySFt7GU9Nwm51a8pJqzJSTRSChT/sJ/QDIpyMNSDj0GFl0FUROGDTCz698hoEFlk32CS9qUKawUcwrKw/i6Igx4qqt3a3rDqjMq9fHLq8+gugzhKO0wT5UlH7CzN3t1Uoimxw1mpaEjN8xQYaB+k+0M2iG5ogUglntk/gOQaP2gNQ+7oYptoLsaQb9FcFuLAB1CXCU42LP42dgCXCRIm4BCdMTauW32CCNRKtqS4Gt2gx0DKrDBNDvaSQ2KHdppvBFt3sNX8oipGiSqeqYhMuFR2q5NeLaGRcs9NaewRaUD8napkuRQiYcUOtvow5RVfesSnNllgnY6oQO7pbBXyLbHoYi5YXW07JeKqZYrSVBaTHn/B1zgAxyuX3iGkl70uQLVEiEvBfi01i/HZ/XsrAMsD81fwhkjp2/i8v/YiSD8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021123027099003)(11063799006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EuAff/9ZiiLe8JqBH+NbQLOVpccmCzsyBe0sznQC7uG2EH2NCjhtKH7onyty?=
 =?us-ascii?Q?q/DZKLZGz5ZENu8Uqayzli/wjHLCyaq/77jJW1SKCqHg33LIXq+PunJax2h1?=
 =?us-ascii?Q?LEAQBr8dNAToVjDgE1kp5uo0mnld1s1T+di3AyPPJvpx7Qh/ErOxNY68E6Wd?=
 =?us-ascii?Q?YISQ8ZnWDJf2IXbKBuQtSHbDKMJKUq1x0r946k3dE6aAeWRMtIKS0/sWFBOU?=
 =?us-ascii?Q?WuNUX8b7b4Xr1v60kQwgS8RvT/0M6kD8AM+XYsOn/vuqenadSB8uvHFNE5en?=
 =?us-ascii?Q?zZELm/gDrDRLqDHrsXMjaOVeqIkXmcexXus3lFHkbU8UnY13lUy386G6Hzpp?=
 =?us-ascii?Q?ULlFCk8bg99UBMTMXuI3rYnwoyOfkSiRuNM0bscbRSAWCQgsHLHaoEq18QL+?=
 =?us-ascii?Q?mYBOYMsK1WZ9J9obhuAxo7yavSJj18gc956qjvUHS03Vu+j9U9t+J92f7jbm?=
 =?us-ascii?Q?aTwNsUQ+2zGgPLa1Beb6OpjCdisn1zIfpHA4XrcaSc5EJENYII1wgepYIreU?=
 =?us-ascii?Q?aPiX0GsdJKnkEYyOcsLZuBCODaLfxKeIMiXNI2HSkfkbp1+oIfEmgi/xfH4F?=
 =?us-ascii?Q?UGYJVR2t1ZtFEcyM3vgvadmdpTvftp6cJn0FNvVNwxIhDk28K0dmHsS2Tu/M?=
 =?us-ascii?Q?IeM1d6ftr0LD7hFdE7Cvg0d/1MFZHX6ONnY3ZFBWI3GhiV4LtfDUvh2232jI?=
 =?us-ascii?Q?JNY3GGkfiPM6nkuOP3QwUrcM0fj9lRdCxiab8ASJSqmmGqoyd8NXnmqcvecl?=
 =?us-ascii?Q?fc1+Gdov5Zpt029x8gUUKO14/H4vgFski/s+rBhYIC+TX6zBLuU5rirzdUWx?=
 =?us-ascii?Q?/UbVq0ImjeAd9xQtzYB8o95IIdfPn2qaCymiNhyAOw+rrE5qNair2ECd7pIR?=
 =?us-ascii?Q?MPVu+p4LAHNK/TZGQsJGh1nZESU8C/bHHpsitiricZRTi3qAc4e48AMxMz0O?=
 =?us-ascii?Q?i0uaz7v+lQNzUL2Mf8d/a3kYPOMYYs4YPipyEJmkghB40i48re6QV2xgxX6p?=
 =?us-ascii?Q?17mcA8uqYuXPU8qaSfAIqLEOKUjSMUtwFTF4yeOXSs0V9m41fq3Tt0gB+CAC?=
 =?us-ascii?Q?E0MCOc/w4odNAzp+l4qbT/AaZHdelM8U5aIQzSwlICFR9sqWiLZBf1x0Zjac?=
 =?us-ascii?Q?cPWfgPh9oAOgj4nq6pArKM4SF2O9bU5cCVFdqIopQp8JSV1KBzwJGr72ZEVY?=
 =?us-ascii?Q?EJ2XKqzeT3BTVuD5FLyXDdt+bHd5h9NffhoLS04e4sBmMNMKhSDIdPLE4F3B?=
 =?us-ascii?Q?ks4aYxmT7ujHS2VkzZVRsn2b35VdNy85uScnx9OxGXrW+1sKHD1Fs3HbhpII?=
 =?us-ascii?Q?CZ7hxdp1lGWshKLNWyP1LDNUvnHiOVMIvXnM5Dc0wLfN/nC25XKGVcx4ctPj?=
 =?us-ascii?Q?DKY9sSZ/q6+6LnZV7OdTVrJZi6G8uUxWVLMEZzf4afRVG/dSrsfCRdjb4MdH?=
 =?us-ascii?Q?kSFc2k6YjOPUBeJVgrP7BXYvJAalYhTnRY0niYOEk4stQzj5rAsVKuvtFjaF?=
 =?us-ascii?Q?RJEnHyawuXwXu5cRyo1cpw7K3fwYEfvMrOHT7pFIfEjw8Yc0YXqcI8jbCnXj?=
 =?us-ascii?Q?mhqEukM0L66tySiVQ3P5auQd/boX441gyFFz5RVmPeD57PoQFR2ZUpZdBTZO?=
 =?us-ascii?Q?gOqdwMXOGQZBLMM7dh8OXqjt2+/60SQ5omoDda+dBZYROYAXnnuKCK8kOPcd?=
 =?us-ascii?Q?mYN2Dyz9jasko4ltq+Y3TesiEwnj9dHcVIUk9eUzW1YvVoHTXD3M20YoUeG/?=
 =?us-ascii?Q?gJhmc9a0NQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5ca7d7d-ae8f-4326-6df8-08df61f092cd
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 19:03:19.3950
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wmrFMkiwfY5i7OiY8SIwouHw9e0nwgmBaXyjx89Q6ecWxqNpdNqavZHAcIt2WSVyw5rXcRI9BijKDHp2ivF50g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5725

On Wed, Dec 23, 2026 at 03:50:54PM +0800, Qing Ming wrote:
> skb_mac_header_rebuild() moves the MAC header to just before the new
> network header, and ipv6_rpl_srh_rcv() moves the IPv6 and extension
> header chain to the new network header.  When RPL header recompression
> shortens the header, the new network header lies after the old one:
> the MAC header moves forward and the MAC write overwrites bytes that
> the header-chain copy still has to read.  When recompression lengthens
> the RPL header, the new network header lies before the old one and
> copying the header chain first overwrites the old MAC header before it
> can be moved.
> 
> Order the two copies according to the direction of the move.  If the
> new network header lies before the old one, rebuild the MAC header
> first; otherwise copy the header chain first.  This keeps the source
> of each copy intact.
> 
> With IPv6 + RPL SRH and no preceding extension headers, the old code
> corrupts 14 bytes of the source address and increments
> Udp6InCsumErrors.  The patched kernel delivers the UDP payload in this
> case and when the recompressed RPL header grows.
> 
> The growing case was identified by a local AI-assisted Sashiko review;
> both cases were verified by packet delivery tests.
> 
> Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Reported-by: Hui Peng <benquike@gmail.com>
> Link: https://lore.kernel.org/20260919210618.3028986-1-benquike@gmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Qing Ming <a0yami@mailbox.org>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
