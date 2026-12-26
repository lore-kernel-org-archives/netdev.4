Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798300608;
	b=gEHL1aW0ld6Tp1IxBY8EKBnoaKrxvQMYJ6tstq+32Eu2n4EuCCBqdW8Wwh42FWEDz0oR
	 N3Jj8fK50w3XNZSfA40+0FPKu80cqqB2DyKzg8Uxot3+nNt9Ahxmg0l1wScPgNzhuXjPC
	 w3k6uURNOoTzp7o+ufmCGCLG/yvkp3E5UBLmfSpBgiOSgBdFOQHQpQjYMFP5msOr7krBm
	 g8L2ObLnTnYsSM+AqEMTmUK0C6gSKOAQ0F4apVHOXqZqgNkLqUcl0J0LWmlIlh12jVfrB
	 +8CrEQV2VEbM5K/AVn3GBnKrM/1iA9W3LUsANMM46vL4dPHwlEpv5a5xZj3s6yviuww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300608;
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
	bh=+PRaHruuhJDLjg9lqjpZPueGEA0wuhmneFVAWUVNE98=;
	b=mCO2tbhpljB4G4AjneRyTHdrzEe7Uym+dPLn0BuYv/xU4p48lIXgRexWvKArGQEpTyMF
	 V3+t5fW3jCMeHEZaYEUqMXcXjXDnOfnsrwu8el3WnF92aK1sAE/CFzRZqq9kr2wQGgVK8
	 rkgpA8Rgi4eA8CqXG1L8VlnfqR908zzX7wD8xdkfS3TC8X4V3t5V6losq1Sp92lU//V5b
	 JVp4bEfiW1L/20UdT8LYwzIRL72QSB4COwih82tgdQGKbezPhEBJE2JMGRGU37113tp1i
	 2u+k0VEmq3Ti9LUXSkIGjkEc+uzi4jW2oL8yB+y0ZTNJrmExFek51ngG/ptCpbv/8TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Pt27yFoF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.68
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010068.outbound.protection.outlook.com [52.101.201.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A71606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 15:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Pt27yFoF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MK6LldeYzhKzYJOnltYxoWmTgoRlxcDMkrgR4XVrckTwxOC660SVXKKGXwluNRs0Yvxqc/Pw0YhIs0UoociV56PTn0oLPB/LLUwuJhGoBKIM+aLKI4Y8wE112S0LWQF/S+nsM1QNG/OSvgT2gD48CbRmLc0jIvr6mMOqq3QUxkbWKvd83v/OYZBgm/LuozPzroQU3gYSi895IcVF2Z8tO/SaUCk0lGjRsMhFkwDD0ISL5JD4A1BipA4W9XLHjQGXs19qiOqGUcd/J2iIwv+uihvndVYReN2b6LivWwfKJGQCYRgiHYpM51BLvNXLQt0M8YQBPdx+n+KpoV5NA3tFUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+PRaHruuhJDLjg9lqjpZPueGEA0wuhmneFVAWUVNE98=;
 b=xz5TUvdbJpDZHhhNXEG8cyCa425HtDBtvLscuuwTBswmfDzcRkZb5Q87/xi5yCJfEet0SU2yGItt7zloSGn73U9QCy2cH0AgHpGyFtz9AXsRnvKgksYn6a9BHXnlP6KHVkCF8aph1rtXt7657RBD7PPXjxUfE0/DiKSjxMxBg07J6HJE5SmUEMBpkWdTAzsvXQC8OoaZpQdPFH5qSzRZ1OxOAbiVzOws3yOIC68Ghd/yUnCBeu5+pyVFYgPlhXql72ZIA2N7kq4h7f0qSjwFep0ufrqDHBdVbO64Y6EOdorEVR2k+fx82rEGxe7gR7QrRia8c9Fhv1A0s5lCpZwG3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+PRaHruuhJDLjg9lqjpZPueGEA0wuhmneFVAWUVNE98=;
 b=Pt27yFoF1ni2DLSZ2RBganYq5pHpeE2UtlQ9vhmpLe18M5zQN5e2IEOEmiB+v+DDb5sB1DK0MUVkPiPt0o2hd1LsJX5wdrOAmyOcKbKDprfHtOHnmHz8wGprHI9hc7Np4qmzVgTgm0K5scnLO/20YOJ2POJNToxqI4DFASRmSlxSdYbpu9b6OXR8dlWd3AxapmE9e5PdJ5MuJdjYgNF2v0ylwaIWhpRXXMXK+pVSe/0nv7N8mrdceX2qtBww05yspNs38jb2Cecpjds8OjxGGPSK9FUxKKMvQwBptC0FHsUASCIL1ni38wgnVlsTUWnxQFg8x5Y8tTX5Yg5P/zbXfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY8PR12MB7196.namprd12.prod.outlook.com (2603:10b6:930:58::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 26 Dec
 2026 15:56:45 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 15:56:45 +0000
Date: Sat, 26 Dec 2026 17:56:36 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Yue Haibing <yuehaibing@huawei.com>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, shuah@kernel.org, tom@herbertland.com,
	netdev@vger.kernel.org, kuniyu@google.com
Subject: Re: [PATCH net v2 4/6] ip_gre: apply encap after validating
 changelink
Message-ID: <20261226155636.GB3580215@shredder>
References: <20261222021017.2722096-1-yuehaibing@huawei.com>
 <20261222021017.2722096-5-yuehaibing@huawei.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222021017.2722096-5-yuehaibing@huawei.com>
X-ClientProxiedBy: TLZP290CA0013.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::6)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY8PR12MB7196:EE_
X-MS-Office365-Filtering-Correlation-Id: 8744f5c5-1de7-40d9-89cb-08df6368d76c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|23010399003|7416014|366016|1800799024|4143699003|11063799006|261022105027099003|261009223027099003|18002099003|22082099003|56012099006|261026140227099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nEANK5wVfDuZ6wtVZAesdmYUgvvVNRr918V/cFNthjfGgzhwzN1JXUmvUZhIqnAutviXUrMO7oLJ+6zeSaiTKPExVU3J3xhzYiFiAMwWGuUd9x4osOO2ZKpOgz3wRF1NyQcUHlVFx1Wr5IgbfLjH0b2QSOdMZoiCdje5Ua7nBVaNzDVetcEyWwmjZzKBGlGtsYB3LHc5az9WXDjc7jgL8DknuCGI91gM8dhgku1tdB2gn8h021bpzD/w+fVQR17DzfDAzrhxhZFMMURSvW+136p5yjZWiBl/pMe80nM0awkPAfCiCeZ6Sd3VWpErmRgCifX1VaQV4RFJpHXOn6QBGwBfE4dKJThXugm7LtmFu9AIvFJf9D0SLVj/3SWpTLwl6B0mxNVNtwiwbyTDjGc3lSIn3MyKSJ8q3SE65NLfJdWim4AV8/O0khBNAvh0F96qfcmcinKbKSLWSxLWn5bIeHFrKNx3zkicyT8b2igGJAkDyPopilcIHY5ior0l4wQ+xjrEhhDyC2zr7Yk4z/imjkwOp/BEswuasNqAiH5qeBGOttIruq5xvcSOQeJbhno0F0pyt62y0EBnC6oAM7qxNJHv9L9vOsUoO8U/c+389/vywYh/gzo8aVGbt2sPGWf3QSXzwIFyR7u/DmprhSuUPq8s8TSoOy9EDK+eWNbGeps=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(7416014)(366016)(1800799024)(4143699003)(11063799006)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fPN11uYbdAxBgUm/z4Q+gTpsGedva957xyiUBcIZgo5SfBkIwL1b3XzIY65V?=
 =?us-ascii?Q?Cg2UBaiwjoe39y0PIhH7oUEJDsvLb4jt+OcAKxgmK+bt/MxGfIRXMrM76TDN?=
 =?us-ascii?Q?L0wS1z/rQ2Z1eyNdsWSBZMkH6NtPogIOiPDLaPH3iotkerpPq612iGKOyl55?=
 =?us-ascii?Q?w5hU27Th1hzBaKtcmkZ3HtmLeQSHIiay0vXDXcoKLLk/vAKg1W1UpVXSSJrf?=
 =?us-ascii?Q?2HeisnIld9ACPNMwOypyu6KBdFrOBZi4LuUCGCim5ls5O2vez8zu3NEntq7F?=
 =?us-ascii?Q?nFPaexgcm7drqVRr7VzWvWXE5uBTm/gXeBmJKztU8ua8/FZTRSeZr/gTd4kG?=
 =?us-ascii?Q?SC648eQ4PSNrVa1M0fk5JPmj+IUk3zM8nWXK56sLu4SpYHFX4KQzJzdJpfHL?=
 =?us-ascii?Q?rbEf/1P/+XpTaZ75YAhwItgMWWWwXW6J0FGFZw32TH/unHFvs3O1uyUiPU2h?=
 =?us-ascii?Q?BdJ2D3/diLH5E1YphzmfxVYOpBR+RyYnxtW/7scPziqUCP4WEgy5zS1AIXu6?=
 =?us-ascii?Q?T2fIJJ/KFg4WGKDejNQk5y2KR2hy1xwa3evCc3VSDG1Lm1mz2Laj8wgBIvJs?=
 =?us-ascii?Q?YrApGmTOJN0TFpdSGrqTy6jB7N2H/YU4ITSu41IdKXUhPP5fTIQYTozs1QUv?=
 =?us-ascii?Q?N4exnRCz+DJG80rCqEPTu/MoE1V06zvsDt4PShnZsdifgkBB6MrJRqPa8bxr?=
 =?us-ascii?Q?k9FaK32GeBYatTVHB99VI4A0TjLVuDeeZUodytDLhX62Z4Dcq4vmqkQauXzq?=
 =?us-ascii?Q?I6DgYVH81KH2OvhGb0q6w08dFhFcFgxxT+nNGJNUV4t5cmsOvyfWWVSYGasf?=
 =?us-ascii?Q?BcCveAKpytw09ey0nfmnNASvk1N1GOJCF+OaIGKalnsffvKNHRdKIfFLu/E3?=
 =?us-ascii?Q?ZAJOfwBIhgoFHzo1WOlppLzvpLD+QbEzbqJbufpCU2/VXD2D2PJYodK9h917?=
 =?us-ascii?Q?GMYH/n+Q1v7/ooiywyc1FKR5sZY6WhxeKc+o0qiR2gBrpwKrNVrHahmYvv9m?=
 =?us-ascii?Q?sKhkaiN0RXkPuKC8Si2Npgh9KBi6v64KaO4DlFRYMWfpEiMRBS11qc5PNGqA?=
 =?us-ascii?Q?On+VpGXYBxFOXItP5kUnwQwAcTn4ht/q5oWQfaEyzPZmp+i4nqvpjNiLZXw2?=
 =?us-ascii?Q?H+kmY+aVc8XVvNqrqbP/BupguLKZEV9r9ml2xyX9L0XM4F7qUTytD51gb2SR?=
 =?us-ascii?Q?9Xw3VhiWOCx3fpeu94Fp4MNmpNIDNyA2hDpZGR1PRYLDTTcUvUc7eTrGCO4B?=
 =?us-ascii?Q?BiHX9xyo2RZrs2d3kur2Lu9zpbQq/TpUAUIrPWJwyioGo9KQ2REnBjHfBURn?=
 =?us-ascii?Q?3AGZxgfk3r9EYVC0uD+27jIun+yQIwLDx7A3xLnvBEmOvC/mtysZisP/Woi7?=
 =?us-ascii?Q?GPYwC17WCvuq2lWtczWfVa3XQAMVX8moCXerprgSzsoONBKjjd2ghI7UT38T?=
 =?us-ascii?Q?R9rEiBEokSbm9HpjjzLgzyjNZuM686UFy09e8oaOwtGDAHBg/CMOlNjHQHpc?=
 =?us-ascii?Q?FYabmHfFS4WlzA4RueQiAuWAco5O9vYesU/JXO68brAyMAw9ahAyJ3wfgWJX?=
 =?us-ascii?Q?+cqT0CQybxUgj46raWnPHoTU+HS1Clc2Ri9MCLZP7wYkwq6LFcvEaUfN3IKf?=
 =?us-ascii?Q?O8DWAlftlaSDq7PpmdeYzW5y8+bJ/zwhBYZMQ/9XVsE31WgHfsJpOjMPUGx+?=
 =?us-ascii?Q?R+pBQnSuJFUg63ABDfEvqzYns801UzR3qnmH6/r7GaBu6O0+01J38yfbZ6LH?=
 =?us-ascii?Q?p4lZM50B5A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8744f5c5-1de7-40d9-89cb-08df6368d76c
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 15:56:45.2550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IJ4p24rfpC/FvNO5J4o0Og7u6Ew111Mso7Mri4T2+0DQ7KQjgvTS5amFRkuRy2VWuzxkiPMhnNHK1Vpqmf/I/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7196

On Tue, Dec 22, 2026 at 10:10:15AM +0800, Yue Haibing wrote:
> diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
> index dd2e84302d44..ea1da35828f7 100644
> --- a/net/ipv4/ip_gre.c
> +++ b/net/ipv4/ip_gre.c
> @@ -1522,7 +1522,9 @@ static int ipgre_changelink(struct net_device *dev, struct nlattr *tb[],
>  			    struct netlink_ext_ack *extack)
>  {
>  	struct ip_tunnel *t = netdev_priv(dev);
> +	struct ip_tunnel_encap ipencap;
>  	struct ip_tunnel_parm_kern p;
> +	bool have_encap;
>  	__u32 fwmark = t->fwmark;

Nit: Move 'have_encap' here for reverse xmas tree ordering

https://docs.kernel.org/next/process/maintainer-netdev.html#local-variable-ordering-reverse-xmas-tree-rcs

[...]

> @@ -1560,7 +1566,9 @@ static int erspan_changelink(struct net_device *dev, struct nlattr *tb[],
>  			     struct netlink_ext_ack *extack)
>  {
>  	struct ip_tunnel *t = netdev_priv(dev);
> +	struct ip_tunnel_encap ipencap;
>  	struct ip_tunnel_parm_kern p;
> +	bool have_encap;
>  	__u32 fwmark = t->fwmark;

Likewise

>  	int err;
