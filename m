Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510598;
	b=rxjf5ss4DHrVQTVT9z1B4rkYQWweNMepun/UrdsVpyRViw7vlqhTTJVOYeuE1y6np4Rj
	 lJTLSm+oC5grwXyi6WrAD+wFoG0afXAJLfxtdz3vkPu+JmHmgfjBsVDSniJLm5KLXD8wm
	 u5NcYnCSejL4WRmAZzYDT/Oqe6iwdUqc7/SAaTqd2Oh5ua0muvqlD8ysyTlhZbMn2dKzv
	 6Z85/Uxa774RDW5BVNPx+qQSCWe2xJtUkpHMCxGU/UAxiZXWUvs0isAPCnA2LyP3gU9IY
	 T9uvwNYSEw+7xd2ad9O434rSky4Mgi6ICJQjNY5K6AjaeI72CybWLfepMukibxQ22Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510598;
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
	bh=9PYBuolCr6RPaG4lLTjSoeB9WqlFH/EZAuiszY/PVNA=;
	b=Z+syv+gUZ7+QaVraoT5sbrfqdUHLKGcwMjMK77ng7wG2fPyKDYyUnKAV585pZV+X5ohx
	 /wDdhqYZisaQe3vq5yFddDPxlZLU6H3s9yDcuikIgnYmivwRhwaczgVuCmcrmSlOn34ub
	 vyzBbXxNWLqt2ByOQVYTe0lpJ1qLepfR3ArevyADAeVJ/t5b9nVxyLU4FPcto+FNA0YhQ
	 aT14CJ/v08nNpHLNnqqyH/2fr1rz7QVjS8jniCGuZpJDPrSBXBiQuJtQCY8hZ/7dYLvcN
	 hoqTkKxmCusulj39NeuqzHuFmimFQE7+X4YHHwCkTy6ij29g4ZOVdI2o/hKbxaxO4aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C35Cp0PL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.16
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010016.outbound.protection.outlook.com [52.101.85.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A5E606A334
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A5E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C35Cp0PL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VxLyMWh8YnuLRLDZ+2xyHr+ilgZ9Vf2h0q8/tirw0MWSaeUtsvLo+923DQ0a482WJiMbzrC7bdlv+btFbf1AvlsaDy2zu4MTrAPPiVHAN3GssorezoyprKP6a99dVvL4atOza9OarnJwXzY3bjJm9HkM4Ib9KW/no8guM8Cr4q2dPO8PO/K8V3k4pzWCFnx1r+ikpcGVX0UkSylURV62TWiNZMlN/wiXwP639QGBPAp9RwOHcaZkwrJPu9MFDkeyqQHnz9nInCZdndQPW+x/PYG3lui5siNLMHp4lPwemABsAMfpwqQVj1mMTqT4bKoYsUWHEHqI+txZ2NOixSBHXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9PYBuolCr6RPaG4lLTjSoeB9WqlFH/EZAuiszY/PVNA=;
 b=f+qPUSgaYK895U1bilrg1y0SNlD6XOkjNy0BTtIUwd7CZ90/xFqMZ7WovVvrPZurdcLRgD/VXTnCTP3rpQWI/27wODcIurcWC9F9Ux2ZGWJhV8/bYiXFezmQfbSAct3ZeYVFeLgXnlip3LdqmWnujcWhWRSySL2oI8+rNCy4iB3x/JjjhCXNLEZH240trDbZJ2HZeqjLJKIruPfD7K/tU5ZxbfuRimyA+dbyJgkV9AH7LxTSYHWYdJrs0+QuEdVncLnTNnV0sHkuVKsPKOmZLk+XwbeL7Dd+aEtGAxairo8p59K1o81a0pVTOWNCSz1ljWac9XhnhJXst7eOIOOlFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9PYBuolCr6RPaG4lLTjSoeB9WqlFH/EZAuiszY/PVNA=;
 b=C35Cp0PLlHXK/Rp4Z9eCIeAXQEe5ZUJkn+yX0L/BSCNxTxk5ZOSikqWuOZJWSruxtsqtter2zPfNaDJlWtzJ/IuaiiPUrJ/fePi6z1Sb2XbUISSQGEsiOY69ZmovfWaC2CK8c6nNEAzXGbzZDTyPwKHxrpj38y8T/1k/n3a1KufH6+48ufxoE3oVxpGuGXyOSwAHfW+uYkOsqV4CcQTU9eIbqVPxU0gs7SY4/+yBvzVjZ55yhECecAJ7FMGkO4DJgUyCTE1MTE+p9Le18u99sk9NuhJYPHoOk2+DrM9qIRFb4oK1vZdfvUBIHQPIXIx252Lr9tDJKzkm5+qjztMaDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB8040.namprd12.prod.outlook.com (2603:10b6:510:26b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 12:29:54 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 12:29:54 +0000
Date: Thu, 17 Dec 2026 14:29:45 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>, Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net 0/2] ipv4: do not let RTM_GETROUTE replies carry a
 stale skb->dev
Message-ID: <20261217122945.GA2592680@shredder>
References: <20261216182437.466120-1-edumazet@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216182437.466120-1-edumazet@kernel.org>
X-ClientProxiedBy: TL2P290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::17) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB8040:EE_
X-MS-Office365-Filtering-Correlation-Id: c566fbae-2f79-4dff-d34f-08df5c3973ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|56012099006|10067099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|261102123227099003|261022105027099003|261021135927099003|6133799003|261021121427099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	z0IYX56oMjzKMN9kGbqJRmtb1VSSaAp0lvcrdVUg0ntdITBCFg6RRmJIVniCVKTX5jdVKOqnfBbTuf+CsY+/suPwPlTlrSZxQaOwXhVN78WbI0F4DjtbGGdYal+YK5M+3cshFbDzyc4R5d7cgZR7bslRr2hpoB3z9DWIL7Z4Gux0IGUhgJliKt/7yCu2z7M5rD9yGPIziZt3FPKMVgaC5p8Q6PzsM5Bje9TCHwnYKdwiyzhHalNKDOz5H452QqHXsclrjqVnXjmU1MBzQ8MnUDYQhuaaTJ8e/v4i2mvWSYtkqgWg7ntJQxL+EjCgAmrVibH/t7xaxh7Cio8nREtxU6vDFINYzLHU+881r8ZBEpTquyVJsSa/cO3Bs+O47MsxwP9nEYTJNa6sk6PydgMFIFfuMPqJdnKS53Jm62GqkZ6yM4H5myuGdaY7rpBYrBVUjDRaOgAtjhKgbFHZWJqYbstPi56YC8KxCHp35vyK2vJVooWoThaEviF+znZ+S7bW254Tb3kyX7tLggZdImErpx1tvnTXGE6Q4zLbcG0xOzn8KIYpMZ5Y9Lnd6kUBIhu29VdGBQwbkh7pzfAX/kEN7F4tCRepBQpZIcNzwh2+Qi/hIJv7FS4PPX3Z782S2XyhnR5ApAGgE5hXs07aE+998HWllHBUZwKCYZNOSpw+CX8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021135927099003)(6133799003)(261021121427099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9MYDhv0RPGSrUaRujqhKNxNZsNHntJXBW/75vJKS+GLDuafYnjn/mzgVvKTA?=
 =?us-ascii?Q?W4vdGOMhjNMBH5FzKD7I3+OpALHzumt1Nz4fK+ZW8Kpwtr6RitYXB2xyHK8T?=
 =?us-ascii?Q?XlK6wTK+jz75yl1CKb/wjMt3dkX1YHRkomfccMFMXVZyvOlbF9hn2uMGvlcT?=
 =?us-ascii?Q?w7x396Q9gal4YfJDjbiSlz/4FoHcU412zD01SLGFcBr+u68o9LLybQZkcs1S?=
 =?us-ascii?Q?/aEeiTIuX49yAwrCTW6yDZtD46g6g3Y1Zkf4nWigAQNp/CCPszz4qPQtrfgI?=
 =?us-ascii?Q?6e5YzR4fHJAvs+3yzNZuIxXCmnAbkUGk8nAGRLEDVaTcQfYQ/ici2/7RaDN5?=
 =?us-ascii?Q?kFVNt67BP9ebmcqpZgUsaaxasH4qDPrDT856O9/YY2nMYslcqPrdN7FEFLcB?=
 =?us-ascii?Q?L2rnUx942ex9QU4nhh7nhCBcgcl5r7rFKGdxsfMZguh3kbSjf9SDQ90XXrK9?=
 =?us-ascii?Q?f7OoR1ryEZfOo3Qc70MECc1QscM9IrWM3y/Q5ZM81jLx8/AExV2t9cFFy79v?=
 =?us-ascii?Q?Rnti8g77o/02SPwy6nKynh+S0dnqcZClLLAeAHEH7MDYvwsjT/wBHVPq/d8+?=
 =?us-ascii?Q?IcEwz1JHUUqoyTUFHtGTPDDI+15S8CgrBr/igWMVolBGGfGc6T+CifpvNFLW?=
 =?us-ascii?Q?9byvJ0eEQeq3nAU0AIbk4GodKSOsFHrAAlhu1XXCsZV+GRqUk+Slr/nzQEPN?=
 =?us-ascii?Q?50M0jdK7hBh1q3C6pIf/2zLC2F/SLmuAUOrPWYWIQzXsEgNCOjq+pVhzarOV?=
 =?us-ascii?Q?IWRtk73MCxqi2DeW84vhL0wy7lxnqGx8wL3qNJEyLF9qssvD7rdG/Dfp29Au?=
 =?us-ascii?Q?2a1puAJcQJbJj/fr1hdiDLKGAIDupBVxR3Tsj9oi8dsQlSyeevvP5P2o9s1D?=
 =?us-ascii?Q?5SNYoLuhtDAfjXkU5yOFG3NzPcQIcDlf6pJAZYdcWe+sa1XGtADfHch4q7lp?=
 =?us-ascii?Q?2G4f1ZiXw6Kim/mjZo7Dm1MID8zolC3EFft9DXc4mmm+6aF/ApxIVm7k0Bgk?=
 =?us-ascii?Q?cX0amVb6WiIe4MsENjpx/atuceI8UfR5nYOHoJl3Tgh4k2nEo2XeD8isefMB?=
 =?us-ascii?Q?37TYquAkgg8BERhhtIFAZMGoT0XMXgzqAHHSIGnIDwB/K+hEij6DkJR7YJQD?=
 =?us-ascii?Q?h27jR89pgI6bvnsUcUhJmcqm06ftxnihmUEgOTT+dPG0XHBOWpAiTWs09+u9?=
 =?us-ascii?Q?K9FZ+87/BUY761vwE5maP5//a+NnbLWa+52z+quMPkwB2a5J1z1Um8xnj/Qc?=
 =?us-ascii?Q?bFvl0sbDVVLcSPMyM6n4OBMh6QBVoY00N0GVajnJyXt/OEkY4+KI8jpDfHGg?=
 =?us-ascii?Q?W+2ukFeSg0YKgct/naGY+t3jgTCMYIlOsMr1udSe5SBI15wmx/vf50SrXxAw?=
 =?us-ascii?Q?j7gjM9JiAlLnXaTIHtyCPTj6m7dqebIOP9dEqozxZKYVVMRnikDgV96zclJH?=
 =?us-ascii?Q?uwhV1HjAwqlc40pr4xweWv/W8juxA0eekG+UHSN9EocZKP6BEvIDzC9IaMcu?=
 =?us-ascii?Q?PMaWttqeCnPiodNw7Ho8c0wTLnL9ie3ySftBiwLNzTgwKgwuaELqHUtkNtCJ?=
 =?us-ascii?Q?+AX8G/OBQWwQX/dU4HKN4EhGswsBB6cQLmPUEo0r4Vo7wn7xFybrvRJ3AmDL?=
 =?us-ascii?Q?+EGisOokNVTRGVCTmBfJFGRHqCqER73WXp6tA9sZpzDmdfTtAOL0Rp+WjpVD?=
 =?us-ascii?Q?FVaqZAOigNT06Poj1cPCLFv4+sV3ILoDwOeplpje+4jOWbhQ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c566fbae-2f79-4dff-d34f-08df5c3973ea
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:29:53.8806
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f2Od0qna4YivFYLEntHC5XvUgblxhDVCtKrc+9/G6Fr4YAa6XngTMIkVeazjU66AMOk7/hd3upGj52862BS+fQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8040

On Wed, Dec 16, 2026 at 07:24:34PM +0100, Eric Dumazet wrote:
> RTM_GETROUTE requests with RTA_IIF store the input device in skb->dev,
> without holding a reference on it. Two paths then hand an skb still
> carrying this pointer to rtnl_unicast() after the RCU section has
> ended. netlink_unicast() runs the socket filter of the receiver, which
> can dereference skb->dev (SKF_AD_IFINDEX, SKF_AD_HATYPE,
> __sk_buff->ifindex) after the device has been freed.
> 
> Patch 1 fixes the reply sent by inet_rtm_getroute(), as reported by
> Manas.
> 
> Patch 2 fixes the copy of the request that ipmr_get_route() queues on
> an unresolved MFC entry, for up to ten seconds. This one was found by
> an AI coding assistant during code review while looking at the first
> report, and was not triggered.
> 
> The two patches are independent.

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

Thanks!
