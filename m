Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651754;
	b=E3m37dV6FoNR+Lwb/fzXZ1KfopshBpa0KJ+BpQnlMX74mSSqQ3ZdmHv+jtZ1cxd6rjUe
	 Ou/TOCSWobgUcNoErJ2VFMJvQNjpBGlEH0fukuGkxROY4jP9tYb5yuW/nBZoBupDrwQcb
	 UrN5KwMLX97lCmmIBDL3W5KurWdvekidButSprOaLOrJxvrUaxtRMEKXrE2IsFA/V81Ox
	 bgBwECu0VLEqb+qtIQbydSlBZm4PESzI4xbaKgaB7yxokmPtS+l4XwEG2lK+turAqEWhZ
	 NbZg8RKTqF0Jez9UixtwD7dvthWrV2XFOAcVrLBWJ4j4cN0DFiO9PJX4i4M4e49gTtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651754;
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
	bh=J5pT6VbbK7J6gv/n3+70SKF20QhTW52yTzcg56S63kU=;
	b=BvFnU8IbPvDYnKvC/fRYrNR/ZAz762Ys5JqHm42OVjodrMiNSRq+irdDPndiVm27/u/y
	 QWdsYTHZXYbeJvtnxPbjfQOtj/8p6AfnxNByI+LLkOpYtcgW5LlSgo+w8mCQvy+Elqb/2
	 cfJmfKBvustWv61kqPUqbblp21sJpnVJSJNaThkTHcWcewQNzyYcD7A0uMU6yxFvvhOVz
	 vezGPhFF0D4UetZWs0LiiW1IjPZrcMV11+dpVTAdure674W/yetoXs4Ad0HvB84So9F6s
	 wKchAL2R5cHKgIZctWtppBSri73ndVU7Z0UJOgvVR1z8cIRqiFDsm6Tkoan9RcmDpYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fqNF0o1U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.51
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013051.outbound.protection.outlook.com [40.93.196.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE128606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE128606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fqNF0o1U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zHMI/fQfZAHNDE0RGyNx94St2iC6aVQZac2Ky8lcBAWKkZeaHz2hlWBwrJyxahOZtyNHXAzsF8qGEE9eRQCMp1jgnPzvHqDtV+E0oa5ikIAaeNwoXoeiy+Z6gWn1Ajf3qnzHyN4ys8UMPNrzeA+/YFEkWPZOLS1rpQms/L5U5IZSZ1+QO2DcZOlLA+1pS2g7mjI8pWqtdn1PzThfMj6U0MbtPcmsMlgtPLaHYRXNCloqMQW3tSMkcLG2D3jtPd+JHzZXRvJ+U14cMi1QQudbBXZwvfUfOmXU7h+AG+d6arC14/+360fC/vyUT80KlKnJc01/BYXFBqls5x6Aupx0hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J5pT6VbbK7J6gv/n3+70SKF20QhTW52yTzcg56S63kU=;
 b=EKtIw2vzbTiriM5bJ/BnvcWG8oKR6f7D9DYdVrw29MZx2p9vbocMKQHJBEUk780wj6twITY2sxPLF8hUlxQMp7msktIuifakEAQNRVGDoquOUGS42837cECRWClQHFH6sXrXlAZdoyJhU+1DKEEFHCkIIK4cDMZi3bfuoLIC3SZkc1VxmFD2WyYXaSfjkRqSwNaxVqdb6bVLqPWIJK1UsrSku5w9rKT4UsSYNPxJ8gB74N/fG8oCM+kAnfpXVe95mbkw6pdenrpLN6DBdElV7X1BroHSHWNfY5zBEf7ppR1M7kXzBut4JiZdGtLVwrttbUd3TLBl3MS+/PK/UHXnVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J5pT6VbbK7J6gv/n3+70SKF20QhTW52yTzcg56S63kU=;
 b=fqNF0o1Uguo33vccpk9PKRmq2hvnONIMvSzySKhj2fiZQbxmUu1ghp06WKYuaZl8AdH+dMPbNqXPxFlrKVXpYscL3LTL6FBVarS/CfaIm5bZ2h5CjN+epy9Verlxixi/n9G8MmD2/mnbVCUQKJ0u7vn2D4rKD8y81r75GddqCHoScsr+u4r5EBZlIYCX2H/XDO7Fabo8Ywq7Uoo03LpbGDO3GyMaIYSCJ4YukuSvlxsrp5xdfoiGlcatXnpM+pVgWlZvoVYfED5Ek+REmk5zSR11SfAawM/vkeFSZhE2LQsiCItIMmfjfhoTDeLCRI360M8+Vj9qY7LGp48xM3Ct5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY8PR12MB7290.namprd12.prod.outlook.com (2603:10b6:930:55::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:55:47 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:55:46 +0000
Date: Mon, 7 Dec 2026 15:55:38 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: zhuorao yang <alex000young@gmail.com>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	netdev@vger.kernel.org, johan@kernel.org
Subject: Re: [PATCH net v3] ipv6: Do not mark temporary addresses as permanent
Message-ID: <20261207135538.GA533861@shredder>
References: <329ac4f0f3d94bbd8d854d3e182794fb@kernelpatch.local>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <329ac4f0f3d94bbd8d854d3e182794fb@kernelpatch.local>
X-ClientProxiedBy: TL2P290CA0028.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::10) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY8PR12MB7290:EE_
X-MS-Office365-Filtering-Correlation-Id: 27bde5b9-b22d-41c7-1125-08df5469cb28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|261009223027099003|18002099003|22082099003|56012099006|261022105027099003|261102123227099003|261021135927099003|261022075727099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	N9Z4Rs+zLUYVaUZ+zyz3ZwxlujgaiYepBbdyufTR/X/qwuvEf1psupaa2Lu4colmhCyOWiZB9Z3KOo0285W9bswGK1C1HtSG8eLSWg6FCBVlKBXqaipclWZ2fJtSvKO00qFxWr94bUv3U39mjAqiBe3mPcfJC0x+EYAt/UtqIjK53rbAIbRqfv7ZU/5CIJQw1aKkRCRz/twTkZjEVpfVnINze/3wWG/csUNJ1ZoHk2/90aUg7k+tnhIRZdI0nG8nPkM0E+5vpo1Xa5D0HSt4f2G0iw7bMzuDRaEAHGGpPsR++WEC05tGEWvFxfHdePkXJQihuzswxTCIkPrSdG13SMSxFvxsHMu30zft2e6E2RKG5Cf0AF1+t79KqGYKLmTheTHPwPqKTmYM6T9vBcJk76Kt6sK2ZpxQb+fxG2LKVz2aRwUC24rm8VslW+9FuiLkz4sttnWuk896MHNLOjDNvpHB7OSYMGqncIoWatibpZ6aUVDJv0EpTpVYco84pjwrbbR1OIcPJdxPYkwScjAxLx+4LGhm/ADRZUbIjn7viZ0TmNsbKfMYf2wwT1df+jIfcvwDZvnvsED7cjc8ExKTLbBX3lPB144LTALvc/ejJgkbeTfdcZwTJ+ejt4oGGG9zL5HEX2RP9qzdKO8QHmjuimnHe9qROunNP4hINAW7/3k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261102123227099003)(261021135927099003)(261022075727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xJy9GeOGWIVSpcfLfwKGAQxH8WqtDb2tTLS9F63wkxFKYniChtn6Tqsfxu2n?=
 =?us-ascii?Q?zlR9zIoGhaanX4/IrVGeAn9U9vjUsWblOuTKAAzo5lWw2Z59u6RfzD/DzALV?=
 =?us-ascii?Q?b6ODXNyvFuz5y7h6cFoqNhzjaiCWVng4aL847BiOGjP5JWTVtcvDpNAB+Sae?=
 =?us-ascii?Q?/QTVSqoEau7Y9SsNUsO52L/0yBLzsIEqqmuyCxajrqd0vw1qQaSL0f2zxfyq?=
 =?us-ascii?Q?mPGeDJBbP1S8fWYyD6uUePbVuRY3FqkV7wrGnJiEIMXH4Q0J7PatnTDhU08p?=
 =?us-ascii?Q?AqONrd/PX44lvPLNRAXsOFVgz9wZbtRhl5q+ktla59mn6cvE1I6+obyHsGkR?=
 =?us-ascii?Q?oAteR5dqeLG0QlhH1S8hIABL8WnbIUYQntHx4pT+xy24+He+O1tmELq2iBmr?=
 =?us-ascii?Q?K+3wML+NEChAzASYVDz5TFjYkHl3zGLbVrq5hXBXae6m8MyDSOXBFJ1b/1/l?=
 =?us-ascii?Q?UtVZseZj5OO27p9Pt9z+oQ2KuQMmzJ+ywOvW6FyNzIstfi4UJ/p5ngW5EUm5?=
 =?us-ascii?Q?A6o7kr38yvlSt+TYiHLltBiuFDYrZUCFG8mmSNexPR19ODyjqLMv/dMaoEXU?=
 =?us-ascii?Q?b/A+EkxlZMShF3dSNjeIkMmwAKzmvukQpZ1ATOqtaRY9LCeAVQVfsesGWJ+f?=
 =?us-ascii?Q?6lfUzTdpCN/iezTVz9qzTA7jW60eMmypwFtm235OhWfIlXsQuZu95oVuSE49?=
 =?us-ascii?Q?E3kD38O2JGkPO2FcX714L7w+wjPXRm1N+DHwvAx+9h9kpvF9/+90ZpU8gb4v?=
 =?us-ascii?Q?BpSKhgwLMHASjoO/XBNtPnPf8zEXgxQu0yBjTv+lKcbaBXLfEY0+zqGGxNTt?=
 =?us-ascii?Q?pf4IY87Ni/mYtIZiZkKbNTcip3w8GKFDsbYrLV8s9HYY4XePGcDQ9yoZUqPO?=
 =?us-ascii?Q?gAcYklr0NHTiVOGHLkkCMx/USbQTtjI9RECaXeBsgEEYmflN6PFMdKTWHe3z?=
 =?us-ascii?Q?TYGYu3Tg21ZcU4WJylvdyDcsPv+v4n8Yq6fDRChfw4fEAQiyoV/ZdQK9A3xv?=
 =?us-ascii?Q?RPFGtM0fK5bHwJ6uOY20s6ITMty0zWkCtQDBWLGqt1MjKv34VjdkqCFSmzQb?=
 =?us-ascii?Q?eCzm1O9WX+pBTR3IzcET/MYtr5o0vxaIJfLPMilopnheH5nXo3qDZSc7WBNV?=
 =?us-ascii?Q?Wpd/2DEXWh6Gq+c+1CG3ysleHvZ1WNgO2MP8SwCt/7yMHIP5hP4tqMN6dS6Q?=
 =?us-ascii?Q?16eVDCZAoCpbmBVCTn48oh4mfiWhu/Qud1xyJ4wLasX/waY3SaS90Jkz9gjr?=
 =?us-ascii?Q?yslAzHskK+yU4kcdeoLedFUNBsRHsU17kbLi2HxhP/AB2C6UFDwFt3jvS4Db?=
 =?us-ascii?Q?CagIQ9DmVc+9wg7/Dt80xylq3H2bFCxBSaCs5sSumAFOGoPRCCDwlbi6/3xt?=
 =?us-ascii?Q?f00bcoC1nuKMcq1b3C5n+2as7ZYiMlDAE7p8YQHUSQzd1jfD59jW5CC1en4d?=
 =?us-ascii?Q?3PYibOuVGBf3GuX5RK4gn/+Kse11/A291mqfrIsRu4lLTW2lXc+Bj0MSXxPb?=
 =?us-ascii?Q?amhGOlG61XDEJTr2A+NN083sBuPxXSHaDZvAjXxRXybEqFt6r5GXuKKly4m/?=
 =?us-ascii?Q?hpamIyPRGaaeca8fQ7mq4UKtdxIamvPOunX0nR3QKWxkW6Wg76S9VZfCkQ1d?=
 =?us-ascii?Q?F4QNmZQbpN5Y0QIcCmDBAmFqauP4CpKMjDwpiTube0j6kAxHeDQPASBDDrTn?=
 =?us-ascii?Q?fxLUF7Mj8f95+P2jaIepb6LRLF25KGUQ4bfw2jXJNn33yD0r6MvaGSiv8ei4?=
 =?us-ascii?Q?oMPCvZdJiw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27bde5b9-b22d-41c7-1125-08df5469cb28
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:55:46.9240
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5Av/TQoDJ5ElrYiBb2HhrL3KKYVuC1QwtSJiyCxA6YxZS1BKOPeZLxn1YLCafUzI0GCGkDZYh56EH578xpkfBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7290

On Mon, Dec 07, 2026 at 03:58:56AM +0000, zhuorao yang wrote:
> This is v3, posted as a new thread as requested by the netdev process.

This is still wrong:

https://patchwork.kernel.org/project/netdevbpf/patch/329ac4f0f3d94bbd8d854d3e182794fb@kernelpatch.local/

Use git send-email:

https://docs.kernel.org/next/process/submitting-patches.html#no-mime-no-links-no-compression-no-attachments-just-plain-text

And read these documents in full:

https://docs.kernel.org/next/process/submitting-patches.html
https://docs.kernel.org/next/process/maintainer-netdev.html

> 
> From 35a35d967cf4a170d171b4bb84d406a69fc57218 Mon Sep 17 00:00:00 2001
> From: zhuorao yang <alex000young@gmail.com>
> Date: Mon, 7 Dec 2026 11:42:21 +0800
> Subject: [PATCH net v3] ipv6: Do not mark temporary addresses as permanent
> 
> When userspace omits IFA_CACHEINFO or supplies a non-finite valid
> lifetime, RTM_NEWADDR initially marks an address permanent. A later
> finite valid lifetime clears that flag before the address is modified.
> inet6_addr_modify() clears the permanent bit on the existing address and
> then ORs the requested flags back, but leaves IFA_F_TEMPORARY set. This
> creates a temporary address with permanent semantics.
> 
> If keep_addr_on_down is enabled, addrconf_ifdown() first removes the
> address from tempaddr_list and then preserves it because it is marked
> permanent. A later RTM_DELADDR calls ipv6_del_addr(), which deletes the
> already poisoned tmp_list node.
> 
> Temporary addresses are never permanent. Clear IFA_F_PERMANENT from
> the requested flags when modifying a temporary address so that the
> existing replace operation remains supported without creating an invalid
> flag combination.
> 
> Fixes: f1705ec197e7 ("net: ipv6: Make address flushing on ifdown optional")
> Signed-off-by: zhuorao yang <alex000young@gmail.com>

Sigh. You removed the backtrace. Use something like:

"
ipv6: Do not mark temporary addresses as permanent

RTM_NEWADDR marks the address as permanent unless the request carries a
finite valid lifetime. When the request replaces an existing temporary
address, inet6_addr_modify() sets IFA_F_PERMANENT on the address,
resulting in a temporary address that is also permanent.

When keep_addr_on_down is enabled, addrconf_ifdown() removes such an
address from the temporary address list, but keeps the address since it
is permanent. A subsequent deletion of the address calls ipv6_del_addr()
which tries to remove the address from the temporary address list again,
resulting in a general protection fault [1].

Fix by not setting IFA_F_PERMANENT on temporary addresses. Do not reject
such requests as they are currently accepted and user space might rely
on that.

The issue was found by an LLM and reproduced locally.

With this patch, the temporary address is deleted when the device is put
down and the kernel does not crash.

[1]
Oops: general protection fault, probably for non-canonical address 0xdead000000000108: 0000 [#1] SMP
[...]
RIP: 0010:ipv6_del_addr (include/linux/list.h:264 include/linux/list.h:275 net/ipv6/addrconf.c:1344)
[...]
Call Trace:
 <TASK>
 inet6_addr_del.isra.0 (net/ipv6/addrconf.c:3163)
 inet6_rtm_deladdr (net/ipv6/addrconf.c:4864)
 rtnetlink_rcv_msg (net/core/rtnetlink.c:7169)
 [...]

Fixes: f1705ec197e7 ("net: ipv6: Make address flushing on ifdown optional")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
"

pw-bot: cr

> ---
> Changes in v3:
> - Post as a new thread as requested by the netdev process.
> - Use the more accurate subject: ipv6: Do not mark temporary addresses as permanent.
> - Clarify that the invalid state also occurs with a non-finite valid lifetime.
> - Remove the redundant source comment.
> - Link to v1: https://lore.kernel.org/all/20261201122605.8080-1-alex000young@gmail.com/
> - Link to v2: https://lore.kernel.org/all/bf54add17e884aa5853605ca2d8ea6f7@kernelpatch.local/
> 
>  net/ipv6/addrconf.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
> index d9d13e78bf13..e8d8fbc9e80d 100644
> --- a/net/ipv6/addrconf.c
> +++ b/net/ipv6/addrconf.c
> @@ -4928,6 +4928,9 @@ static int inet6_addr_modify(struct net *net, struct inet6_ifaddr *ifp,
>  	if (!(ifp->flags & IFA_F_TENTATIVE) || ifp->flags & IFA_F_DADFAILED)
>  		cfg->ifa_flags &= ~IFA_F_OPTIMISTIC;
>  
> +	if (ifp->flags & IFA_F_TEMPORARY)
> +		cfg->ifa_flags &= ~IFA_F_PERMANENT;
> +
>  	if (cfg->peer_pfx &&
>  	    memcmp(&ifp->peer_addr, cfg->peer_pfx, sizeof(struct in6_addr))) {
>  		if (!ipv6_addr_any(&ifp->peer_addr))
> -- 
> 2.56.0
