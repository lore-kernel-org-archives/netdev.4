Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798631902;
	b=lCq7LpiA+htlnWssaSLGWLMevHkTQSanuGBOvgBmGEpOapoGmVYqar0As7qN9lZoiAmu
	 mZdNBfaHmluruqp2Awcou8NDlbOYI5bsrRrdtAY/2Kc9vdqjk30O0i8Sk3AjHRFLYDu+1
	 QrsZ7YhLGVLKG3S8g8kxVAG+4m9hsbxaSh/LpSA+mhOJOaEyFh17jTRh6x5iNP48XFVM6
	 lyz0/PZ75lNzTDHCnB8EUct1HDP7UdCt8mn5XItSQm8pEjqThO3Itdg+7QGHTnj26u48A
	 ukpk+4mJwDjWWOOffjO0Tz033ba5WWD49OAHgfymQFRB40kBfbkP5s2Y/9TEnK8vHyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631902;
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
	bh=lKF07WE/Vr69xtxwfY/9ArSWiD1Vbo66ePVLhgTjuoE=;
	b=FTVILzvoZAlzZgX6libpvqVtuHzJaPmvIuKT0pNe6FtnFw1S3o7y417ChJXRT82m5vMB
	 ONCUP9j2qw1WykSZbZJrFiX4cFecMsVE+NoXppDGfvy6W2dA1yc2zM7SGrE9Btb41g5Kh
	 glBAmd99cJwSL5X2tbyJQVwoJCeaQFBo7KD7KeeOPKSOZFGSV8t6MfYq16nwCfg4Yfazu
	 2poKks7BDzKDz0nBo83eTnHvhmci6S8VC4BIxtyczgjLyDQGt8bPMgMMx6GuHDGDLn+yE
	 P1CMmPb2RHs3WsDwbgNYzUsc9PO6LPVyYZoBqnIQ3mAqdGg+BOJEZx/ZVVa9A/38Wng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jqNHN85r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.46
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012046.outbound.protection.outlook.com [40.93.195.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDABD606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDABD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jqNHN85r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aqzvkLkHiHpevJRbUrO/7jvr9NP3WpRSiVL0vGh2QOyM5h3VPMmaocFfCPfgVN8bCPdAEfpwWVvqfPCsMRh621mkBqzW8Kv93KOz41Cuy3buoVZTkkAkSlb721cQPv5ZVUG+W8a7yu7tRJ7g0Na/wDTn5elq6ddHJEPCQ3CD5Cd1rR3beocNLOxw1gSjCGQAH7j6DgAHIs7Kfgz95NFQGyaBu/gGCaR3vlWxoK5wGmWp+k0ctJu18oz6zfId/VDEJyS315BBKCzL3mk9WbOl0vvxgkaGM68uztpA9wEAp8t300RnS7AeelVlB8ed9y3LfYFXuFPwcpK63xHa6jCkrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lKF07WE/Vr69xtxwfY/9ArSWiD1Vbo66ePVLhgTjuoE=;
 b=KwAgT1utUFJ8juva/1wG+SzUjCnMtqX3oiG092IrcU/tLFrKZNA0oiws+z4UNAEG5nvk5Dp/2qX4VKWX5dP9tgbhky/InJsHoX3BV1CfBhsa1w6K6P6n62VhipbAZ0RijdPYoAzESZQW7+ivHOLpnWXM3iPenC9/X9IirrJsdnamDSWqeDupFoQn2ux5PNJ+dtNr+fwFrfolqQ07gtvUWko2zf02onYkILKE7PQvtpTVzvLpqy01Vmrwg1gPb7J/ABRTw9T3sK/f8iQPLuFC+BMP5UQtLvpJuZ7zQH7DpRcAUJqbM0CNlhxbFnJRV81CWvu7UxMYVJTUEFrfsAZ8rQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lKF07WE/Vr69xtxwfY/9ArSWiD1Vbo66ePVLhgTjuoE=;
 b=jqNHN85ru+JFkpCU29TJe8WeJmVYgaxJ+TOMZBlTagJLjgIYcZdEAcQJR0GTrbm8zIUnUjJrpdnPiz2UUMo0sRqzKJSNQoPOh0CT63riM2lPxa2VDRLySuIPTbHqOD9nWo060L/UgMrZoqQhXe3idwBN0rZO6y+ypCIDYAfhzsFvV7i67TasSBoKcPlp9HmADHYQE6OFb5C8XEBwdP8MsRepGUFyQZjrvk/e8ZT6panLi7eNQyhbU9KR7B6NHgiKT1TJwaxqaK5edJh5f/jwHTZzA+S8LLx7gaD1BsRFDMlfhsLHOwIWtO6z8VaUP6+qhVyMUvVwXEOnvwIGHiijAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB5784.namprd12.prod.outlook.com (2603:10b6:510:1d3::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 11:58:18 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 11:58:18 +0000
Date: Wed, 30 Dec 2026 13:58:08 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, willemb@google.com,
	horms@kernel.org, dsahern@kernel.org, alex000young@gmail.com,
	patrick.difa@gmail.com
Subject: Re: [PATCH net] ipv6: Do not mark temporary addresses as permanent
Message-ID: <20261230115808.GA1347786@shredder>
References: <20261229091217.664217-1-idosch@nvidia.com>
 <179862386746.2435140.5541671249215775726@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179862386746.2435140.5541671249215775726@kernel.org>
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB5784:EE_
X-MS-Office365-Filtering-Correlation-Id: 14b8fab1-09f1-4c2c-00a0-08df666c315a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|366016|7416014|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	waQPNdzxOs09QZmqcrzFH4RCaicY+pT/reNf6N0iZJDdBVTxPJds8vujmyzdku8SRqtkEFswXC3luL+kPt4Dj63nE88sRxVdP2olEbLeewpIUtceVFfTPQU4BAaHaDxmIKRcCVQ987ce/9TnNp/9M5zFtDL/y4FQEECwRehVzHJuJRfR/iaiFkG0pAGcifT1djM3rZFkKO+WGzdAaxdMghERfitrenNNccZaouOtbjAoF8309iQ1+Eao4pl2Wnk8YElVCD8YmXBNJISDyCX66UlMoD0THLdvOKGayIPaPxjLFN4pSoDOTc3NC0dROjfoeMCKAG7JYI/02zlKIaJQhP0fpdIiyXCdcx4/8fyl1iReieX45lA/JD0B4sNBqSmgXtvpyPpKzlEEvxqOZi3svofG17F7PnuGmcdAEbu3XcWkUhD+nL/pZOYc/TM2gM2p8G3LsqUwl2x3+FENg7go9JCRwVoK8PT4tom+yqsvoXbv7E4Ph+nNNfL1PigNykYK4yisZVarGPJTspQ4nCH7dFzN9lNvN9FzbfH9qJGEA82bajaT1qsXsauT2LhP9PqKxAn0O+1nSalv0Nw2u46hO+vYwNvHLG5FwlUbwfilersj0ap78/7wpv+GEqGfjr2DpL8+D8xD+/0OxEmBzGz1+wATLBydg4DjGgWkwT4oFiQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(7416014)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QXvQOo9EHbcQWgBv7IXJHBD/4eFoyp0vgriLS7nkYSgTsT+XJTouy2mCXlY0?=
 =?us-ascii?Q?XJu3rq/l+tAl4FrSUYFTZyb8Y3YNffhdnpjgutimJcVMlJ7gs8LYhK3eBuFQ?=
 =?us-ascii?Q?HvBtQsV8J5/nvYVr/hVfKHKDYceuHP/CiAcN67ZWXGinw1a9pBcosJZQX5yo?=
 =?us-ascii?Q?/6P8yhhFsb4Q9QIyAu7u52D7f6MuwZep74KeTxZ83giG+sqL3bSAtm38tlz3?=
 =?us-ascii?Q?ACxFwtxzYRxjl3Thh07n5NIvY65/2nHMy6iKcq7lVQ7vBFzNvGwuXGbjlw4o?=
 =?us-ascii?Q?fNEqx4f/LsZ5cKhivvTYWZsHmvVAh/jHsdfissYlfSXyOM4O0Xtvy7lghrki?=
 =?us-ascii?Q?5+sLN+vnnMLpXL96uFx60xqvvIr25W/QFUPfC7pJyrBMUtmogwHIDnev3/Ks?=
 =?us-ascii?Q?HOoySMWpkSMCF6C/AIejCXAETRoB9bvsK+uzi2B+cnxYgQwO8zRWUFHHXWVn?=
 =?us-ascii?Q?qQkYhsQpNRA6g7n9EY94k7fQFOXWLshSlom+FcfTMOvUJA3cuUJjNSto5Zvn?=
 =?us-ascii?Q?16PcLhbasI9UiJ3ln5P7+Blhi10Gn9napmhaw/178/awK0LRIQNy5seowVkK?=
 =?us-ascii?Q?lu6sPVmzW3pKHxBI4PupBp0LCnKdZGYB2RoUSB9KVx5LSgROaruw9phGZS5Y?=
 =?us-ascii?Q?fj2jjrX31HOkHY3p40g76kHgHOvaoggkGrXwX2pgbr2tvjApYD+gdkBi0EOf?=
 =?us-ascii?Q?U9tvLgzdeuzCkpikJcK7FE2kES13d8MC1dfNMEUebNV2iKqcPuE3mNsuLwLy?=
 =?us-ascii?Q?WWOW/Ijsjq109wIPuTy15lH/V5SqcjBdqgfgXufgEJgh8Ob6Qd4cYgUOOiGD?=
 =?us-ascii?Q?JSb20o6oyzO9r6FsSLQxhI82aHJMVQA3ZsFPIZbhEYxVnnDwLGf2YvvoGq8e?=
 =?us-ascii?Q?6mUXO7bF/FiqD5TAkslo/cVU4JLeDCyaQYQlIeJpTWRXnTbcjZ+VVmFC8vlw?=
 =?us-ascii?Q?a6F4iI0J7eo6iPYLDr43+VCvhQu4xgofpsSutAZdNJ1i8z37UwRyDd5cOvfJ?=
 =?us-ascii?Q?MebLgehquJJWQQ45A9dFklB8LQvobP9ffgieFXPqnvWGLBbxanPQLw34Qt06?=
 =?us-ascii?Q?7xEoJAuK8RZFDZwiT7CIBRhTni3bWcw/oQvZOQqqKlXSfbHq9v3Q33zIrk6A?=
 =?us-ascii?Q?sW7D6AzHnXCnbxgkvaCvhRxbw47KYqC6+tjnv8l0COuTlH63hmjF8xilI4z8?=
 =?us-ascii?Q?AUEG9VSckW6d8S92pbFvhfWCFZQffRtU5YZJHIhnb7WEGwhbUS54HUgC3znn?=
 =?us-ascii?Q?STBbNzC660GhAqThK8eQGhzUi5avUiq9aBkP5ApObR7V0Z6WnmGUZXwxqwqP?=
 =?us-ascii?Q?fG06zDDoxq+8PMVWzS4I6KFTeyjVb9Gb2KVIRoyaov1CL8V9zkbC3jId0Nqz?=
 =?us-ascii?Q?cb3I/pr4+XE+gC8wO82gniLLuxbIUtkUTFLebT0h5/UEBHQ5iD+k/RNRcaxj?=
 =?us-ascii?Q?Y1ru06syQ1WsEm6BJvovEwgKvfwuqC7LHjoX/omXLDMr1roDc+111bmU4x+6?=
 =?us-ascii?Q?WKYbxi9oEfHxeO0mSQCw1cEM2PhGRFEmAJ9+viXcRjFoVL9exNBF+P38pZOD?=
 =?us-ascii?Q?U1bU8uiheFN87+SebTo8yJ4MDbF8gfAW7ONxBJAhY+UVrRKaRPaRxKKVAiqQ?=
 =?us-ascii?Q?Rxjjn7DvNq2fqbe2dPZpn2eK5jait3PNS1AtjW8iCz0klZ+4TvMMUTsVTTCc?=
 =?us-ascii?Q?G96MpKxgtBpAkCdco8vDXcCJSoAeN1E0uuYlts9Kwh0doO7Q?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14b8fab1-09f1-4c2c-00a0-08df666c315a
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 11:58:18.1991
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gn9mkdhPepRi2utt2ILS1FrXiZVV/l/KPBuAVCQ7Dq7Sd3c7+Fgpq0rYLx/46C34wKPKqpRpvhTBaTt5VaPkYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5784

tl;dr - patch is fine as-is.

On Wed, Dec 30, 2026 at 09:44:27AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> This isn't a bug in the tree under review, but could the commit message or a
> stable annotation name the prerequisites for backports?

The Fixes tag says how far it should be backported.

> The Fixes: tag points to a 2016 commit, so this is a candidate for older
> stable trees. The new check in inet6_addr_modify() in net/ipv6/addrconf.c
> produces non-permanent temporary addresses with valid_lft ==
> INFINITY_LIFE_TIME and a non-expiring prefix route.

Yes, it "produces non-permanent temporary addresses". Does anyone think
that it makes sense to mark a temporary address as permanent? What is
even the case for replacing a temporary address?

> ipv6_del_addr() handles that route on deletion because c7dc5b522882 ("ipv6:
> clean up routes when manually removing address with a lifetime") dropped the
> IFA_F_PERMANENT requirement from this test:
> 
> 	if (!(ifp->flags & IFA_F_NOPREFIXROUTE))
> 		action = check_cleanup_prefix_route(ifp, &expires);
> 
> If this patch is applied to a tree without c7dc5b522882, would deleting such
> an address skip check_cleanup_prefix_route() and leave the non-expiring
> prefix route behind? The unpatched code on that tree would have cleaned it
> up, because the replaced address was permanent. c7dc5b522882 has no Fixes:
> or Cc: stable tag.

Come on. This requires replacing a temporary address with an address
that has an infinite lifetime and then deleting this address.

[...]

> [Severity: Medium]
> Can this leave a stale or wrongly non-expiring prefix route when the same
> temporary address is replaced a second time?

Was this mentioned in the notes? Yes it was.

Does it make sense to replace a temporary address that was generated by
the kernel? No. Let alone twice.
