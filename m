Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138109;
	b=T5RO3+HTOrdTm4BwszRJhElCoR/i7OkNNajKpZMtCe439C8CBl9pVIqDMSArnDsbLQKR
	 KArbWpOzmnMYhIP57PFeMZeFT1lffoJ+xXRC0smFuPj3Rwq6UHTZ6u4JGL+anaTeEvdQ5
	 uJh8IgGj63X7spUGzx7PZB5/oNIDyuxW+acfGgI/OCIXC7B+KhAkRSuK9kbWypDAT5n72
	 9RCAuzy7bHJ9V9CshJMCAZ/a1AVUqxW6CNHyMs20nDqsPLZMWFiwrUDcoMfcJCZK+QLHy
	 YoACXuoR8Lf7AvVPe/VbW6ZLaHt1piBjUDY2QHRcAVDmyFevnVgZpJxRif3wDIxqbwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138109;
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
	bh=6eupZgCf3re4sKCTQkv8Jc0TsQWkbHNtvSyRkW3UnFs=;
	b=CGdb44a1eGw0/gDHdu589mmx3Uuth9wZ7LFiLkUSLpVyotVl1f5tLcazgijalxXYXdpu
	 +YNc0qV3JJt+Tg1/0KSLUStw7zMvrXojEFE4WMImdg64E0hCuxTjg/kVQvht08B/YSUc4
	 dfSHefpVw+oq77FXUByPGh2sYUDsdr9Cn3gGeFC9LkOWA+SMdMKb91bP+GUEI7EEa6WJ7
	 nKbj2OFhDHe5ghWZWKTWMAt5Xdfwn8HzRGJrOvDupdaW9bIZ5xfy8Azjo5Uog3Ez86Yfm
	 6r5ywYxFMHWje0+2sHr4otmvBzz6qjwu/1GI5DYYenvAAZhZs/5t9qKHX+hTcmFY5/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TrhwYch0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.49
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013049.outbound.protection.outlook.com [40.93.196.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B98606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 15:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B98606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TrhwYch0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=duQcopjKRsAFUYaS9Gywvu9PYliNrGG6YSipxksnia3q+EuplW/w0YxHiE6B25UsXrMlMHiF4RNMm0xxBNetCf1o2R3nUaZ3aT8hXtCX3JnxAxNp8YQtFWAE8EHn2Kqg8KqPlEZGZ3IUcCppFK8ZGOV8VMerqBcScKPHdLPmhBATO3pXha7VO20/azw6rpcmu7eM2T98jBjqbkrY8/gsqIAhDmrDddrMeNRdNqQyz3kDKbq76BC8uVHZeEd6Pi2OkgMmh/ZAIVv/vBKviv1aokslM/nTLSHKr948LC6QWiV9v9FoB4SqJvoRnlikhz/GaskBOp0h9mUZNe7vcnSISw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6eupZgCf3re4sKCTQkv8Jc0TsQWkbHNtvSyRkW3UnFs=;
 b=s6jHo9BvLyd5oYE0nLdUjueG49znS0/8BmJoqbWS2BMP4mkC0LjTvSyyQqt1kG8BTBPKWvOvOt4eJXool8ljG1pgV3afaxCr/q1NaTkFWj/lOgl6fs0FKKyJllYGzfSm8BLjUKbKGtiEZMR02hyMqvgJU0PE455yAECIvr3qSlcxVA0vWjRlkiL6YqMTnCOwQfUjWyCBBPYXR6m6lrlKsgewpdYK7xASz7zeaL6Qw4QmlPrYozd4mzm5rD5OtAXCfSU+KMu9KMCgI4xYp0C7BYGH87UE2FQGn7oOeFVfgMR0iXBQ+7L18xd/+7ilBnO8YmHBZ9zL5CbG2oZpd4qWMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6eupZgCf3re4sKCTQkv8Jc0TsQWkbHNtvSyRkW3UnFs=;
 b=TrhwYch00lqxHPK1aoCRJKV0dL2sRYg233zz2WCfOm+hkRkq3F6KEUWKhHbTqMMW3Ckyh/LOcT6N1rOcuZjiXTYAzMBlGEonME3GQnTa/NXqoJEjFgYa0EG/5umlcH5/ODFlNIsDetItgLmts8s6WKrdqcHnuoGUhQ5Coq2eNHINch3ksZtcCeBUspl5iPkxsUDwareAJMSFWgU1w+paJq9Pqjirz6Hhvlh9k8UZA4bcWgU3ZO6t8qZ1M271HKLjcj2Q/O3wqMbyWZTmQCvN6l+oTfkG7eRPHMDUhT+bs0WAW+YqnNapYLS1lRcM97tcShb1Y7ivcNrcs14c+ibKvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SN7PR12MB6960.namprd12.prod.outlook.com (2603:10b6:806:260::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:15:02 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:15:02 +0000
Date: Tue, 1 Dec 2026 17:14:54 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: zhuorao yang <alex000young@gmail.com>
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net] ipv6: reject permanent flag on temporary addresses
Message-ID: <20261201151454.GA2164524@shredder>
References: <20261201122605.8080-1-alex000young@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201122605.8080-1-alex000young@gmail.com>
X-ClientProxiedBy: TL0P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::9)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SN7PR12MB6960:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a26b959-2a02-4041-624c-08df4fbddf44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|56012099006|10067099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	PBdhm/JNoRazNO0jtCNFVMDY50mXzcJ8YE/oMj1i/Rcj1td1z6+hG2OSKyVw0acEX/wFTKxLHUo0i9eSAwi60f+6FOm4Nsut79IgLk0nJ5ZDPP6iqvJYhplXQGomVpSfm9YMY+ATf1MS+7q550VYrD9oxEm9lviu58lsX+jmmRf2SNMV4IiIozdPGk0qLrX4b7iQ9e0gM0dpHQZkvYXD3jv0STznzOu30c2Vt++je0NZOouTAvLgN9x32G2NOFZw5L5dANcILM5h9zqGg7z589aO1qDtoUEW6pjDWOtP6UwhqK4QvHtwpMiJq/O5cc8MaxJEJmTAAIhlGBuhhVFt6nd92CwSb6TGAk4YBMJgsidXIl9dcqUBodKxcEoIy1G2RlGlJjQYYpZGoA8lu+HxW4F743oWPlpKqdKJ+xIAm3jEcT84DDuELpGXt3BffNF3z++ZOhoeKRAfuyLMVOhPW8PnhiD+sS4CQcK5eYFufyvxFgCeYyq9IxePa8nzIisBTESAf2OEoTuoktA4OSnfGR5mi2jpQdg5ymfHAEywzk7ou7QlbCzL1Dtlt+11WRKU7WexO10gGDxUOZsnYcSrupuHMFLZ/n8NCc6SfS9tnzks8nZRb7QvITbGdUvF44arrnqgN0qV/nLk9q3e4Gfj1MyM1laitEPyMsGyzcQJovI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sbZ1Lo64jG0z0JtmJxX8bVJphEufSj05ZK+NrcJfx1hfaMyn867SkenAOJ2l?=
 =?us-ascii?Q?tQ21jpxxmtEwPYHgVb/sUewIqFwghfPgSJ1l5g6osbV+GX3jqvQY/N4t6mmX?=
 =?us-ascii?Q?zOjXJJUFucnTlftUgiy2DRIT8decidnePdpHhVCht4JsYcFiGHU358nK2OiE?=
 =?us-ascii?Q?UIAR8I+Dvcx4Gr8XskHdr7G4Z+pnU/wqmLg8EopHpxXNvb9Z+NMV1r7yeUhQ?=
 =?us-ascii?Q?JoZauk6KewgH114bi6lsgnjoTRV0i6aDl8/pWxZEggBcp/JOakze56GVXGok?=
 =?us-ascii?Q?Z0DIFiPkQJe7oGHt3Msq08Jjbu6qfOeS2k4WkH0LOsjNljvnq4UTamdXrWhU?=
 =?us-ascii?Q?gDJoQX5MadDdc9WQtX4JCSTqPYtPJP4C27ObvH5cFUUT156HT+zi18iCcd/e?=
 =?us-ascii?Q?3/YQ0olT1BCs9HkXcwCH8E0JWomVqaeRnWuABXz0jn85KBP+dn31O4J/Redz?=
 =?us-ascii?Q?bzWAbYaFAJopRWgnGyUgETrzfeqm8DetyxZONvps7fPBS2O5zWvcOPUN1dzT?=
 =?us-ascii?Q?Zn6SXVQQOTV+AaqWCTe9FeN2N8l2iKCAONmNFRMGvtlp/qajgF4jJP+MVLA+?=
 =?us-ascii?Q?yPSmliCoR5+fWGoa4HMacITfm4+ChW9AK+L6LKhp1Qw9QlLdvpvE978KWij8?=
 =?us-ascii?Q?2Ovih58bvtduB6Hph50rSur/zMwd5AlLEqjHeRYJ6lXY9LlIa+v6y6jyKGrQ?=
 =?us-ascii?Q?HJWw9CyQ9q0A2x1ytBwOX25842aQsTjJKDgFaG0E3ilzfzTQkzNOA5BzyhvV?=
 =?us-ascii?Q?o7nY17cUQBcFCsK8CaH4aT3VeoBVMvEhsx9hopT7GLd6y8OOSKuVkah52s4k?=
 =?us-ascii?Q?neLrRcclU4WVd+FycrJHrI9DGohtYvz+arHY0C2g1FlwWd3wkBZExfOIu8zL?=
 =?us-ascii?Q?jbQ1Xz6m+2P6Lh0plresxxPVKhUnZuDxOXcEPJQHjWHkrQzp3YH0FR3ncK7v?=
 =?us-ascii?Q?yTcbm6vOSvSNOChFKbufPoORdkiCFFDbCx43j+XMgQ8ckKvEWkm2CbDpsHYk?=
 =?us-ascii?Q?Wz7OJDOCNcd9VcO2T0OQmqFZr0rUx0BGdqqFyL16v4wPnirMafEJPQXEzB/4?=
 =?us-ascii?Q?U4A4jSKKzGnllGq1grITNz2Fk1x+1qld27oWTHTCD3QvI7nfUraza0fvAvHw?=
 =?us-ascii?Q?8DcPHTpzlR7tqVtX/OFOuYE8IdeWEGtT737yo+LEhlg79BFa7A6onpmZRDf2?=
 =?us-ascii?Q?xXE+4KbaEPJaa5AYsBJ+F2j17nbbugOOmv8UB76alSIEHGeb3EJIxWYPXmkt?=
 =?us-ascii?Q?0Odhy7LbNyoeJeXMrbNXWgfH1w2zdochKz5iuU5WrHFNB0D1Q7ob6N8mCJjw?=
 =?us-ascii?Q?8l4RPGnHBbArswllwsfKn2hfjuzbWSsmBNFSNOe8071G5xZh04yxaHpaJ6Bk?=
 =?us-ascii?Q?EHzLIhxg9SWVl1IDWeg86Oy/NCFIESzYDNSsTYnaXZYjFnjkzINkAuccwib0?=
 =?us-ascii?Q?Z9axt5lMxMO2Udzu0mG5KkXt1stv6Gn9YxhSpQazLuVawhvclFrbkHJNtpY8?=
 =?us-ascii?Q?AzHDyU/jIQg9o4AC2RtsZI1B+Q5kGoFx2NbKOO2u2quIL0+mvpQuWvDUxRX+?=
 =?us-ascii?Q?tZ7Ic0AmvaoXOrVrcxHp2mNfwXdwR2t6oBbherUhkbpiB1uIkPwj2TtRfz7m?=
 =?us-ascii?Q?R+ulEK3S0zeYrzCuj2zQ1n7IjN2sINK4TMlLES9E6Y73ed4TPFnbWKHr8lMZ?=
 =?us-ascii?Q?Q6ZUMIhlUjNG7N5MRloNu8uez+wM9s6tC5ijngkMQQJjSVSN?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a26b959-2a02-4041-624c-08df4fbddf44
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:15:02.5181
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zJHZdNDYfxFtq9TrkFJwB0VEYOPqSj4b1DElBDdfZbYN6Sos/2zosZagf1H+l+q/yEGwKwWOmqxIpS96ROPaew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6960

On Tue, Dec 01, 2026 at 08:26:05PM +0800, zhuorao yang wrote:
> RTM_NEWADDR always adds IFA_F_PERMANENT to cfg->ifa_flags.

The review bots are allergic to "always" and will most likely complain
that the flag is not added when user space specifies a finite valid
lifetime.

> inet6_addr_modify() clears the permanent bit on the existing address,
> then ORs the requested flags back, but leaves IFA_F_TEMPORARY set. This
> can create a temporary address with permanent semantics.
> 
> If keep_addr_on_down is enabled, addrconf_ifdown() first removes the
> address from tempaddr_list and then preserves it because it is marked
> permanent. A later RTM_DELADDR calls ipv6_del_addr(), which deletes the
> already poisoned tmp_list node and crashes the kernel.

Please include a trimmed backtrace in the commit message. See commit
aa1799e93f5e ("ipmr, ip6mr: validate packets injected into the register
vif on xmit") for example.

> Reject attempts to change a temporary address to permanent semantics.
> Temporary addresses are managed through their public prefix.

[...]

> diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
> index d9d13e78bf13..0942bffbae97 100644
> --- a/net/ipv6/addrconf.c
> +++ b/net/ipv6/addrconf.c
> @@ -4921,6 +4921,10 @@ static int inet6_addr_modify(struct net *net, struct inet6_ifaddr *ifp,
>  
>  	ASSERT_RTNL_NET(net);
>  
> +	if ((ifp->flags & IFA_F_TEMPORARY) &&
> +	    (cfg->ifa_flags & IFA_F_PERMANENT))
> +		return -EINVAL;
> +

It's possible that no one is replacing temporary addresses without
specifying a finite valid lifetime, but if there are such users, then
this change will break them.

A safer change is to simply clear the permanent flag from cfg->ifa_flags
when the address is temporary:

diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
index 656bf1ea26da..50e00805e5ae 100644
--- a/net/ipv6/addrconf.c
+++ b/net/ipv6/addrconf.c
@@ -4930,6 +4930,10 @@ static int inet6_addr_modify(struct net *net, struct inet6_ifaddr *ifp,
 	if (!(ifp->flags & IFA_F_TENTATIVE) || ifp->flags & IFA_F_DADFAILED)
 		cfg->ifa_flags &= ~IFA_F_OPTIMISTIC;
 
+	/* Temporary addresses are never permanent */
+	if (ifp->flags & IFA_F_TEMPORARY)
+		cfg->ifa_flags &= ~IFA_F_PERMANENT;
+
 	if (cfg->peer_pfx &&
 	    memcmp(&ifp->peer_addr, cfg->peer_pfx, sizeof(struct in6_addr))) {
 		if (!ipv6_addr_any(&ifp->peer_addr))

Please wait for the AI review and at least 24 hours (see
Documentation/process/maintainer-netdev.rst) before submitting v2.
