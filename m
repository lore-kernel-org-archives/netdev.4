Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798140181;
	b=LA6oHnAUzw//hZERfl+fCQVhhXEYQzCXcXC8LJENXto17vTZy5E8lzmN0gS3zQJiaR2V
	 TRj+b7rC+rQ6Y8QjrjnhYrHbyIYTvXIV06JwqavnxEzcE4Ui/o/1ePUGYiFDSCyy0qhR8
	 rFkvpzyQOKP70SYu0156/PcCQwqxYQIXb70xvRq6Ds6MtNr6Q2/PDqPrwJnJNg6maBBOq
	 Q4geqP6SL0VcgzUju94/PNRnLf2sz5f2UUjpZsgouqnJWcmEk5XTJS4qlBO+68CVx90sd
	 MHfdKoFN2DjVHm6/UgFaMVwzZ7HPltsbTmJ8VT2mSi/l66082ftwBlvrBChb83KX8bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140181;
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
	bh=2eqbnsdz3ZDzUCZKoUecf/Dh6idCqwMegHZxIeToNHY=;
	b=BVzB968uBEiYCr5ZFYh1dJpXK/ykFSHrtQQPOubUCG2+EzE3kaTnRNoJv3Zj3Of6GyCY
	 11YSBjXV5SLrO0yUwe7K1ZekGTmFsKHUVcMd6mn0SUmVhR7Nl11BxOj7ufh6hMDadnQ7x
	 XtxGf4BhdWxLm3Q/HtDTVxwO7Cafvh2cjekvOfcjLIhw2zWVTc3uKgBMGep2okqr/bRx/
	 brObCEx5U/MBWmxwbfmrGROTXw6IBfeIImchZVP+NBhzFFf6voqN1VjK+APZ3Lsnxizv0
	 TwMdt4S9xbBkLfjg0HKfbvGr6yg9Q4k/oldNq49EkgCM4zDps7g1lzWXKBdEClIed1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B+WEMPWS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.45
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010045.outbound.protection.outlook.com [52.101.61.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4142D606A333
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4142D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B+WEMPWS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lVEQzBLH8ty/pJ8LZTIvotWRPZ+ujFn7RzGlOmB4lAU8WWc2pLV9s3PZaTb1lEQnHWlcJe13Y6HXdxZ8p6txywKKhavfcMridQ5Jgj7V7vMXrc5Z7jgSlPPCEE6ITkrbRI5kJvv7sDRYdYRm97IVtUFz9k7jSJA14eO79gaMr6nRzRI4pTcyssn5Xgqk8MnJnaZLBhEXFP2840hQL3HIiA7nTvmPGPJa54/m+YlRcOgQi+J5qOC/z07Nskc06Rip1/ZK/c9iiw/SCQjDOXoZ8TudDEuNnbBJxM2D90s4RDqKKX3k7uNQB3hTfTLJCD4I/ORg8jx8T+PCGsBnVgy4wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2eqbnsdz3ZDzUCZKoUecf/Dh6idCqwMegHZxIeToNHY=;
 b=OxVyPDfja2WkCU4IzBpv6SaxFUYP0pCYT6HLk2PbqU6hoZiV81MOYrMB7Y9GKe1rnSRLZU7ml4ayp/Y/MHvfEVkE3YY2eIo8tVFxYBw+blF3yKk53p0Nw8Pb/l/4NzZiGeNLdkkagYamPSZbl9ZZMyNpNj2YFdrU1XkMv+q9djqQp1hTHY4iNk4aErVtTAwa/oc3cvgmzc2zUjT98k1vMYxr+/JTrGuoXoFCw2bgnaeQsc30Wikxb5+J683K6XjgqP841/uuSHaRcYtxWy8P2RrOLnPSUn3TVfy1ZulrGPH/wh0tM994KWyRoVT2+LN4A/MAA+C1jtZZ56niN41iQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2eqbnsdz3ZDzUCZKoUecf/Dh6idCqwMegHZxIeToNHY=;
 b=B+WEMPWS+UFBxn3liyE32GH2g5fVccY9gFQ2qEEWT83Y7qTfOkTV6Qm1dLuBhzNjDjWT3Ucx9ReFJWnHjHtAbavZc2cfsfIHM/oNZ8kOt7RLWPmQIX3u/v7HQ+YN5JCON0hqXCvyPtPId9SVWSK7cJ77MFMm2S07qr6mZbdrq70FImCGXc+A9MIIjFa07SXuHDl5lkgGmHzoxT/AXnMT7PbvGrkBTE2wNd0JjIvdTp9atwdFJeYxufZI5pTszYWbqv7m3rn0gEvZ68zizfCVuRayDcL6OwccrBkx1Z2HlUEcL19AM+N5Zm7+FbotU82p1b49jhzEy11OLeCfZz31ag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS0PR12MB6463.namprd12.prod.outlook.com (2603:10b6:8:c5::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 19:22:56 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:22:56 +0000
Date: Thu, 24 Dec 2026 21:22:48 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: a0yami@mailbox.org, dsahern@kernel.org, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org, alex.aring@gmail.com,
	benquike@gmail.com, netdev@vger.kernel.org
Subject: Re: [PATCH net v3 1/2] ipv6: rpl: preserve the header chain across
 the in-place SRH rebase
Message-ID: <20261224192248.GA2807389@shredder>
References: <20261223075054.406709-2-a0yami@mailbox.org>
 <179813942691.179043.8641864220760109463@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179813942691.179043.8641864220760109463@kernel.org>
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS0PR12MB6463:EE_
X-MS-Office365-Filtering-Correlation-Id: e602c006-655d-4d2b-80e7-08df61f35066
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|261223233116899003|22082099003|18002099003|10067099003|261021121427099003|261022105027099003|261009223027099003|261022075727099003|261028144727099003|261026140227099003|261102123227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	j0uQ+vCLUQm1uVWGAFg/nMfOLj4q3k/YDoCWucKAgD5JnteqJx+cc9RUBwPybdtxF+p40jWJm4fSgv9xvBd2CSD7tVw+9whqa8WkPhvN3uyOnVXIEaISM6j72menrJat46wfpPfSD5jduXFRYHbOqBrh1ecThYt0IndRle39acFSXn8d8aXfRQo+YpB8UFzia24BCFOIjZ5hqZYuEsHAJrbchsWQRxTCtt50AvmBdvnYB/Chzql5XR5pHAQ13goiUE8ustS0m20Fw2nzX4dcOymgdFjYSXJEO9wzVBiEc6sqmmB+UXtlQJmxhxSuxG656lbx1h4oGZ2smQ5GSYxF3qlloo8VX/1W2KRQZqI4HC0RzBKtUSuL4YIl73a2d9XdHnX1L9N2foIBoIvJiTCHFLYjH3i3CIK9AlyNUnSofK1bP+PrYfYOwSVIdJYgcaUE1J5MBZ92A2jmd6ZTMyqdU7K/pPnpvsStOb5gM2bKEx/Hg6yJ3l4BXU/jL29GEALftNAN1DAI9X89agk+ncgxHYiCj/yfytGR4mXH1iI5sBHzug+F6V2JcJZ9aVjH1SfcAnDGxedje7X903MeqERFxUu9oxoEcrQ0HmHOn/3v5c3ruej3l/a9cvOeOcHLzalHUDOLlIDblK8IrPcSU/UXx46E0V/pgTtiwZgcCNk1520=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022105027099003)(261009223027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261102123227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gg4GTKdZunAjgMGvsX5N/SFYOfU9TLz2p//JL5RKBH2zzS3FPoPG1+8Msxki?=
 =?us-ascii?Q?kveenHuBlmREy7wMqPscCIC9bPoiMjH9wvQB+EX1E0eTZoAUyXSgp9LZaWUr?=
 =?us-ascii?Q?t6VHH+bf80OzNlv9LwxZjIzYj7eW9xlydKlokgwm++bxiH0+HmeHdmZIDhtQ?=
 =?us-ascii?Q?kHgmB2aXy13kJDGTAP03wXyWZFax/k177CNMp3vbofSpsueL5cPMego4nbAb?=
 =?us-ascii?Q?so0PBhpqz8AAPc1DvNXPpX9FemDrXLpNXXfUqPloV1qYiutrECMmKbc1sv28?=
 =?us-ascii?Q?82a7UORxmO6JEDeqJw1Wx+L5cdB840/xaVawmyudP6J3ZVV3/B/TyUvUgKnX?=
 =?us-ascii?Q?yMvJITJUHcmACHl1A1crZav5MdEOrNXlJMi7UL/4Gwo2Ypc2u6CBOua19TYA?=
 =?us-ascii?Q?u0ikE4lt/doAGunTptboIrI0Ix86Wzyh/VLpKoZGYlI6JNb00I4TvoPVaqd9?=
 =?us-ascii?Q?QtC8GPubifzxjYHzTvzl1VRlEWynywW9kFDRzZXq+PBX+jCkXECtZ/cYRpFL?=
 =?us-ascii?Q?hxF3fo8vtnakVwbk3pSV77yvjrj4KxT8rGyY+WyQX9B38P4bzeSYBelbs/h0?=
 =?us-ascii?Q?Tv5SJPWwPtH4HujH8+rj0+bWgLlAbOy3GHoUGGMSHkO9+yOrzLgZ7LFPYO8t?=
 =?us-ascii?Q?CylmNugP45hn6xUFugLRntIo5PpC+YWScO+t74OjD9zAE2wWTLlWz+WZjLCq?=
 =?us-ascii?Q?J3cmSJEuxFb14eKv4HXsWlvLlSgUFyg0GMr9uJGacBPJ7j+CudEazmM0EPGL?=
 =?us-ascii?Q?/kGXSoqU3U8BD1N1ItjTxjwdZ+iMB73XeopN36sazIIXiYzFW67OFMkVGLOx?=
 =?us-ascii?Q?hUVLBWcPB+K3Yy7HsEEdpctaHfqtl7/YYuYEMxS0HGZdwtdRTNiViSENcaBi?=
 =?us-ascii?Q?+12168cTwyi3S0dk3LzeGMBMagOSHvkUQ40ZXmZZkVQmUEi0J75uAslcain2?=
 =?us-ascii?Q?iaHeujmDGdNqSRGj6bpNU24OgKrYzvEVRGsYpE1uP0GA9Syq7AldpXlvB4+w?=
 =?us-ascii?Q?q9zXbh9ap+NB+5fXYDhYE0YVpVTCT02AEXw/yLui4+BXNaHuXv9oYAqIBwON?=
 =?us-ascii?Q?QIh4tl6XxFiuSaowbeENIXxY/KS5TNJaZFMQC7U/p49Kuvf/qQ4P4Ms8pK52?=
 =?us-ascii?Q?CQWyTUdj5z1jdngKjiauAVkWOmMw/Ub2NeKGY9rcBw5q6d9HOdFgK7GU88tH?=
 =?us-ascii?Q?IBtgiTAsu3Go2DFNXeYtUpq1fyOUGRy150/4sq1I8oPAmFTy3llCUPen8eD4?=
 =?us-ascii?Q?CiwwJ6mluynhiGIpjJGnRoG45V3xPO3FnKlKfHqNnU8INyeqIlXcFmznhIAj?=
 =?us-ascii?Q?44o4C34kKBiLnwqdnixZH/bUShUlrfpcjJqqnzOMKW7PIB6UEpSkF+avsacz?=
 =?us-ascii?Q?OsWjwq67TlS+v6+QJIrdB+m3tYZyib36zvcX2hj0WsLLjFgkuDY8J3a5w3c4?=
 =?us-ascii?Q?QCo3sB9t9t8JFvsYAV+2t0k26j18LHvvk4c2K2BRhe0yBwLgfiJ6LQ1UnHYf?=
 =?us-ascii?Q?W2R6JtTCCbm1FnAS/uqwFQUsGX5JKKAp53RR0BWi7Zj7thA5MDrAhDHg6PT6?=
 =?us-ascii?Q?NebS68J92MkhFC9gYPScMe5y9+OlvOkZtSXcuMDRYe01Ynk12wDwPmyH2cOP?=
 =?us-ascii?Q?dtpIG0ePHIP6Jf/GJnG8CcIn68NOwiGRy9wDtqPzIW9xfA7HtP91pIpJeGng?=
 =?us-ascii?Q?mYU1F+00xKzIhV/nVp/eXYm+wX/9oeUykiRaB9AGbIvpMmp/?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e602c006-655d-4d2b-80e7-08df61f35066
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 19:22:56.4747
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mSjK9fsFM3r1pKsObSkkGIVZ6ZyjziuxiWh82ah0ErOJEgaZNuy6l1Nz1Hgt40fTgzDxrrIBL057m3k9ScZr2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6463

On Thu, Dec 24, 2026 at 07:10:26PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Can skb_mac_header_rebuild() overwrite part of the old header chain before
> this memmove() in ipv6_rpl_srh_rcv() reads it?
> 
> ipv6_rpl_srh_compress() recomputes cmpri and cmpre from the addresses, so
> the new SRH can be shorter than the received one. One example is a sender
> using cmpri = cmpre = 0 with segments that share a prefix with daddr.
> 
> In that case the new network header lies above oldhdr, and
> skb_mac_header_rebuild() in include/linux/skbuff.h writes mac_len bytes just
> below it:
> 
> 	skb_set_mac_header(skb, -skb->mac_len);
> 	memmove(skb_mac_header(skb), old_mac, skb->mac_len);
> 
> If the SRH shrinks by less than nhlen + mac_len, that range overlaps the old
> IPv6/extension-header chain at oldhdr. The memmove() would then copy
> clobbered bytes, and the reinjected or forwarded packet would carry a
> corrupted header chain.
> 
> The later patch in this series, "ipv6: rpl: fix the MAC header overlap
> during the SRH rebase", resolves this by ordering the two copies according
> to the direction of movement.
> 
> Would it make sense to fold that ordering into this patch, so that the
> header chain is also preserved at this commit?

Order is fine as-is.

[...]

> [Severity: Critical]
> This isn't a bug introduced by this patch, but can the dst_input(skb) call
> that follows this block in ipv6_rpl_srh_rcv() recurse once per remaining RPL
> segment and exhaust the kernel stack?

Being addressed separately:

https://lore.kernel.org/netdev/20261217-ipv6-rthdr-bound-v6-1-e5e891496975@certik.com/

The payload_len and dst0/dst1 issues are pre-existing and can be handled
separately in net-next.
