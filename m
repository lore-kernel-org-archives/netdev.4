Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798300589;
	b=tbrhyJU5Vd4NDS1wXxvEOPAREP/6lsYuVvQ+8APEW3VVvV+7dW3UGRBEk2R2abYpEtnd
	 gWXh03O8dFmvCv4dZwNvQw7lECsf/N29x380240Vvn2ucyKR703QvQTVaOe7/Pzz9OLX8
	 3rKFKUwGZmPOXcM8kM9idvraAPyQb/Ou2QhwxT/hYm5hRTATYXneycGrln2IW6TZ+FA9n
	 7F45CiKDV2zjoln7P7l+lcx3FV6Ou2yW16EkeGh6AO8Zj6/MnIh6GSHVLx3mSgPl8Q7q9
	 bM8XW5zlE3CDKjhWudxM/wuWx+axwEcYKqnONdSVplihaXByYkusDvXS/zErnWKsPjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300589;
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
	bh=/WnpLyysHpSea7iPa5JCGQWlvn1dhzfQzESzO8YMczc=;
	b=Dlqu4GGYNN2RFIrg0nS9k0Meegxn4CIt2BnrG7VSeshrUu4QanzzpXO9/YVAx6f4Htl2
	 XgYUaQj6ka9PsO9SbW+JSsVmxcgHU/VmYPgoih7bQ6rpkVcaOEo7wtswfVYh4zTCaAWKN
	 ONODYyfps3FZlqQFKsBhNb7x1E3oDhH9EslkXUS1yLBwOfpqeqfmqlkylzmSSUN48u3H7
	 ahoHSVjjuQMEvbScNjm9+pik2I8/8DgKaNUZ0kxEYqP1OiS5MLDC+0dyB9pGHN2nHIQhE
	 ZJQafJBfodg6Uljs9Cxx9g3BaMpQZsnIOUx6r8QZAIS+g4MeETjdpbRJOSPPP8Bu5ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ousvg4qj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.69
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011069.outbound.protection.outlook.com [52.101.62.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C853F606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 15:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C853F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ousvg4qj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ffKlr6S2hjIGT0VhokKXS9XnCLltbl5YC5Hrvnw8BZo7aNqDdfzIkem7Daq+SxKUWrJFeD8DBKGLDSSRc8L4QTlGfZiib9yGeryAwWaxH+/BELN/gS3LiYTCpTHDCsxQG7g0nrjSQ+ipOG8PB7jx+TU3dZvlJ5R2Ma3jzoaInRlRFF4fwtUKOlupASvYnhNVLmkMfljrbFRo21CBEHCsPihbt7ceWfEC6TJdiSYpiW1TUwu+qJ6LTydVo5kKoTVZer3a3hEaO7WO3jizGaVLWgs0M2vJctjOIUYfX5hGnLG2Vh2oA5HHtciabXaqdd2dY6Enj1/SjPiqoSGcrKN4NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/WnpLyysHpSea7iPa5JCGQWlvn1dhzfQzESzO8YMczc=;
 b=ekWFX7bq4txiHoStGf3+tBcvwhqr3VU5WSgEldxU0+KvVyVx/Pb5HX9OL/aYJwtzX/0uGN/M2quOxa7QJiJlkY1MdShTGP7qEbIdWyUBkAnGhvlbwIM76sptt99qBf5HRSP5vZwQMnfd9coPYBhIGhEDWCf+FkcoxEPPVom0CIVh8u/1GJFg4zwBaUZnH+wMsm7yU7VNqRVP+WwzH8RinJj9s13dtwIz3XC71U9k727A/jrivrHE9YucPl+wgRRpSL1dP+Le99ZLyVm6SZJDB7n2NgnYRVCIuq9O4m7detxHqORH0yZdVmuHy0JmZAvxNYxKpBTHniRJtmenx6XLaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/WnpLyysHpSea7iPa5JCGQWlvn1dhzfQzESzO8YMczc=;
 b=ousvg4qjhtlt4QiA5j39z8PUdGxDlcCduE56E3cVFb9fHANbU4ZK3aoHPblYmyMQwoJLtg9aueOiLsMmzEZBeOxYhp/LUOWEA6ivfYK/rPi0tcy9QqI9bknR/xk3Pi3YLY6WZT3fxxVepxp6GreEXyXX2fN6FWFPc/E0VyOguB6hFt/1ipm7L+cI1Q2V81xYHhJ9qkMNQZkLBAG1TiAvW3Bew+hmX1OJAjD0gjJ+D/L9OPNRtC48PV1McXpsLxRpz5XiQuQTqo34emymf9S6ptuizDqxznfD2K9z8sTpkRfLh8VavhVJ6y8agMZUk/Rz9qH21e/uSTPURKGmTqG4wQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY8PR12MB7196.namprd12.prod.outlook.com (2603:10b6:930:58::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 26 Dec
 2026 15:56:24 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 15:56:23 +0000
Date: Sat, 26 Dec 2026 17:56:15 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Yue Haibing <yuehaibing@huawei.com>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, shuah@kernel.org, tom@herbertland.com,
	netdev@vger.kernel.org, kuniyu@google.com
Subject: Re: [PATCH net v2 3/6] sit: apply encap after validating changelink
Message-ID: <20261226155615.GA3580215@shredder>
References: <20261222021017.2722096-1-yuehaibing@huawei.com>
 <20261222021017.2722096-4-yuehaibing@huawei.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222021017.2722096-4-yuehaibing@huawei.com>
X-ClientProxiedBy: TL0P290CA0013.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::20) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY8PR12MB7196:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bd6ea6d-a3bc-442a-f4c2-08df6368ca95
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|23010399003|7416014|366016|1800799024|4143699003|11063799006|261022105027099003|261021121427099003|3023799007|261009223027099003|18002099003|22082099003|56012099006|261026140227099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RWpMdJh78qdoE99tfKGe5Xfx0ORbMVB7V219kxt9sMCiqifaw1aBfSK9Gnow6Rpy0uI4b6ZHSBOqwenw91IJpgeO/v2JY+TYtHIevaR8bdBkATNxVdJwYDlJKjWMo0EfuwmMXax3AfMRnSBX82HJxoBQMJfeTjqsjfS3Wc6BlcR06t0ij9So8BIRVhK5A8uyMTvDoirAIfISeY3PKjrImGi0eEPNOdGzA0dx2B97mnT6eDAcXHh563udwpB2Wg5S/7DcinJmgVxqMYPyIV0L4DPKuQ/V6yELu+Ol082mCSL0R6GFlp2i6QBVkD9+1zNPTNDCi67sctvh0aqKlXZSj65Ry6C7DiBtZohdI+cj04h/XDLt7LZFH+bY1I5txW+AdXoGUCFOwtoHwekr+Jl6Ut4iFYGqL2gZqlw6njnwEYWxhm2N21lofSOeZNxDdowG10zCIfFUw78/R0Jy7Ih6kfZVIpz67kvdd6tq8m8w4QNN8KA+iUfiti26++ZiDpk9YzmLlRO6KuDiIY4H6obDkXGhuRJ0G++Yx7DMP9KE9fHZYw8WPqR9ptSDvMAPXeu6iiQbcZoaehDtzG290C+g0Wo6mgcu+/OAtflNrKUmpYh9Korwkk0swuITi7gTVuYKlcueZbv53uBnMC99TEInHjxM82zBp/er4w/KCo1c8Zg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(7416014)(366016)(1800799024)(4143699003)(11063799006)(261022105027099003)(261021121427099003)(3023799007)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LFD7H5w7S7pzRjNFCeL/AdxCaT2vhaDzUUb1J1Va2XZtgI+vbLKcyQzTkrHw?=
 =?us-ascii?Q?IsacreROzdNlfoioGxyRFZ85tEZ9u9AWt7ac0bM7d05dxXNWJJXOMMv26Emh?=
 =?us-ascii?Q?ynmfBMOadqOESlVfPuv3Rj9k0QFeAuNb+dXAgHQFbL3rM0HG1XM+gU3PBW9v?=
 =?us-ascii?Q?QFc2ycpbpyx8I5m1iGRkXjQNEx9r4gd+XJT+t3cwqG86BqHe+Vw578MrDzX6?=
 =?us-ascii?Q?LWjBnS7dHuAdpRiKbS4AbK+NzQVtsyjzG14bE+zVBdoipvvKKTC1Q5A9JOQy?=
 =?us-ascii?Q?q+bmIgl1AkfxkYm2Y13AydCcmPdltmh8s4nbWANEEMCEr8vG4O3ed77Mqu2a?=
 =?us-ascii?Q?lwa7kiybmBz3Hs473nnWjSESEDUe3spxdOcWY40xWhD15ToxOKk3QIMtNAEF?=
 =?us-ascii?Q?0CyHNPlJkRwaPxVESTRGsl3RtUgOnBAb18Mb6YzEJ/Of/azhPd4goFAbKjkU?=
 =?us-ascii?Q?47xW5FmzFImR+Fyuta84wAFvRypStSiWFI0TcDjCHhiSl9FIpxO05MZpmUk+?=
 =?us-ascii?Q?zbuAeqsNjlJuu1jAQOg65lG/yIUK6pgx8z6nu14Q23viRDOiYJLj657lAcTn?=
 =?us-ascii?Q?8oFyYAeqd+JSx+AEMU1dKPGi4DZVvbcbovKxnrgHtICjVZYVV81urQzhHlmE?=
 =?us-ascii?Q?VJalWFQ0dUrHtbjAu95Zu4tl0nHfThR35oASnrmOewkfrEtAyfZw77PPPC4d?=
 =?us-ascii?Q?dY0DQ30vGDVCqfu82jqx7Ej+JpgvFxN5iVdGBWVStk9ddmkhrLXL69P7goK7?=
 =?us-ascii?Q?8zLDaolC5Mqtyzm4x2A0k21tBl9pLIsuVpyQIGOaMtOs28BdZ84N0UIUfDgk?=
 =?us-ascii?Q?26D8QOqdUiATMhLFxCWMyoQxM4AUGxcjRVXjNtCdIGrq4M2pZhx7mnKHvSiH?=
 =?us-ascii?Q?dHJZXs5v3weyvwLKJ1qtO1hGV7gErMib84XQERZSv+ziNX9zEUG3UoRIywOx?=
 =?us-ascii?Q?BGagtCaixnhpLpcdRrLr7TWZxS5Ik7vYvint0V7oMEdwd/OJ303NHLV/eT7v?=
 =?us-ascii?Q?fQUJCqdFFSam0CdtZ3q+am3nPLaCts7jiZq5X98FUkxo/2o6/XNb1nbclvtj?=
 =?us-ascii?Q?NTIsOU+SeBbUtUrniKecPqYqsHCpyCKOtPvEeqZsPWJsF86OsRlms2k62TbL?=
 =?us-ascii?Q?wx6XOXJkIY+jx0Nottb36fijqUkUssW/8QBzbPi/7z22hhA4NbwdJV0LI5Wq?=
 =?us-ascii?Q?lUigXrbVi0M41eO1Jn//wXAF+Etfwf/kcoM2sAoQJ8M5sxoWHVsobdx539Oc?=
 =?us-ascii?Q?3ekdjJDNj5LiH/MGRKlJfUkO+TFAwbBp6OVGkDbdQqt0CnIjZo3P5HT8zLSS?=
 =?us-ascii?Q?BdLv/V6wEaGglEltxIP6pHXFKtfiVGHsDOTbBCa3qwKFVRYjDldwq+0gspGv?=
 =?us-ascii?Q?rmctrM8V+7LblU9OMNgps4ULw5YRC8wkMgiqo5oC+sPekdj2KR+fnt+FkbR/?=
 =?us-ascii?Q?RREqtx/AMtK8aBZReVpDTk0OMyGhxwOHVsgXR4CMK+J/1htsFJQByIrbJxKx?=
 =?us-ascii?Q?nI+Cg5TL8kiASt8NW8FE7NFNrwxYBzhLnDKj1BEVavZ7kfiGZ6+FYYpxl49B?=
 =?us-ascii?Q?y0li03XtvUwHpul84hM3hnp5g7A/+MWftJqVuiSxNe75p+2wc17QXuOyfAO1?=
 =?us-ascii?Q?XnRWkaf58vNXlPfl4HVTSId7IamHy6+2Pa6G8wMmAv9POCSRq0TgaLuMMWuN?=
 =?us-ascii?Q?VA9qcZn8efQVApseZnIJGpvgqTtBsYVuNCGJ2wl5wlRqPHmLVh3WsK7kX5Co?=
 =?us-ascii?Q?5Dfxq9qlXg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bd6ea6d-a3bc-442a-f4c2-08df6368ca95
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 15:56:23.7555
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C+9NTlV+Ulyr/PZujwvc66S7QXLm6Dx6LAVM+Vc7kGan5t9zCkv03yM2UlKe7z1ZKOP1KEcn8n6A0Cyja099pA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7196

On Tue, Dec 22, 2026 at 10:10:14AM +0800, Yue Haibing wrote:
> diff --git a/net/ipv6/sit.c b/net/ipv6/sit.c
> index 3617f2bb4cd2..6e9a26607343 100644
> --- a/net/ipv6/sit.c
> +++ b/net/ipv6/sit.c
> @@ -1761,6 +1761,7 @@ static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
>  #ifdef CONFIG_IPV6_SIT_6RD
>  	struct ip_tunnel_6rd ip6rd;
>  #endif
> +	bool have_encap, rebind;
>  	__u32 fwmark = t->fwmark;
>  	int err;
>  
> @@ -1770,8 +1771,9 @@ static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
>  	if (dev == sitn->fb_tunnel_dev)
>  		return -EINVAL;
>  
> -	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
> -		err = ip_tunnel_encap_setup(t, &ipencap);
> +	have_encap = ip_tunnel_netlink_encap_parms(data, &ipencap);
> +	if (have_encap) {
> +		err = ip_encap_hlen(&ipencap);
>  		if (err < 0)
>  			return err;
>  	}
> @@ -1790,15 +1792,29 @@ static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
>  	} else
>  		t = netdev_priv(dev);
>  
> +	rebind = rtnl_dereference(t->sit_parms)->link != p.link ||
> +		 t->fwmark != fwmark;
> +
>  	err = ipip6_tunnel_update(t, &p, fwmark);
>  	if (err)
>  		return err;
>  
>  #ifdef CONFIG_IPV6_SIT_6RD
> -	if (ipip6_netlink_6rd_parms(data, &ip6rd))
> -		return ipip6_tunnel_update_6rd(t, &ip6rd);
> +	if (ipip6_netlink_6rd_parms(data, &ip6rd)) {
> +		err = ipip6_tunnel_update_6rd(t, &ip6rd);
> +		if (err)
> +			return err;
> +	}
>  #endif
>  
> +	if (have_encap) {
> +		err = ip_tunnel_encap_setup(t, &ipencap);
> +		if (err < 0)
> +			return err;
> +		if (rebind)
> +			ipip6_tunnel_bind_dev(t->dev);
> +	}
> +

This is too late. The encap setup needs to happen before the tunnel
update like in other tunnels. Otherwise, the RTM_NEWLINK sent from
ipip6_tunnel_update() carries the old encap info and the MTU is computed
based on the old encap, which is why you need the second
ipip6_tunnel_bind_dev() call. I suggest [1].

ipip6_tunnel_update() only fails upon memory allocation failure which is
unrealistic given the size of the allocation and GFP_KERNEL.

ipip6_tunnel_update_6rd() can also fail, but it's a pre-existing
"problem". Other tunnel parameters were already updated in
ipip6_tunnel_update().

Please mention this in the commit message to suppress further comments
from Sashiko.

pw-bot: cr

[1]
diff --git a/net/ipv6/sit.c b/net/ipv6/sit.c
index 2b2148ba9945..27c049932dbb 100644
--- a/net/ipv6/sit.c
+++ b/net/ipv6/sit.c
@@ -1778,12 +1778,6 @@ static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
 	if (dev == sitn->fb_tunnel_dev)
 		return -EINVAL;
 
-	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
-		err = ip_tunnel_encap_setup(t, &ipencap);
-		if (err < 0)
-			return err;
-	}
-
 	ipip6_netlink_parms(data, &p, &fwmark);
 
 	if (((dev->flags & IFF_POINTOPOINT) && !p.iph.daddr) ||
@@ -1798,6 +1792,12 @@ static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
 	} else
 		t = netdev_priv(dev);
 
+	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
+		err = ip_tunnel_encap_setup(t, &ipencap);
+		if (err < 0)
+			return err;
+	}
+
 	err = ipip6_tunnel_update(t, &p, fwmark);
 	if (err)
 		return err;
