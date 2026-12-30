Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798648931;
	b=TnxSTwUsBnpgmSj48mUBzeONFl1LiqLR6tGCQ4lVZnnBcCA8NaqEHhm41CtEzwKYwoex
	 PYL8KFlcnlj2RB2AFdfmmzr80BCZa1FT1X3PyEqckXJrAbwOE2vSHyLFjy6QtEmYFfy+N
	 3vRl8WZdhx+MK4z8b8xxiVDPeKX0XBOopXEXa5065KwJ3EWBM1ZuzuA/9xDcqKLpVr+mi
	 Qz9Ni+bWcs4Ef1I91eosnIsNEEk35H0rxIYbg7Ymj5//yNWkuVVgXGomGAJeOmXkJcISy
	 FvbC5DYLtMVGuu/MLtMM+oYzkU+Dk2h7vMHhV/yRdaPA63UlxvuUrGh+3ls/njNuIFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648931;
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
	bh=EsTlb6e9izRyBHGuWtz7oGCZve+FjmprzcosroaydXA=;
	b=gp06gtA48y4fcphNOv1IGooCBvLhGjBE17WPu+7Jg9lEk3Mnz78wK3uVPp9ofbZhC+DT
	 JVKSRpAWR0hq9dklhdL4owO701mHR6OCaVR+nRJIYqjobktTpEGNzdyOHv96gIe7f8iGP
	 L8j5njVt+RlE/VjeBKGIec4De0iAkuf/a2NkaVpXrSOh+Nk8Z6zepVpS5xIXbtcxdcU5+
	 8+C8mEWkerPotVfkpGR/FXQ2NeHATpB1ToroVaubMBtN83PXoQvxuPvNeZudBIF3l2ndc
	 GjMVQFyPLQkM3Fc9hP994ffJD8PB/8Z9XHnicBs3kDI5MtNP3T0k58xwikfvZCyA95w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bdJeXl5S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.19
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011019.outbound.protection.outlook.com [52.101.57.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49F4606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bdJeXl5S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g4xjxFE7DCd/XVBQCE3Vn5orfnJ+dIwXlnhISh4JZgydFi81Q13V8T5eXvOlAsKG7G7xNzKbQ409ONa1XkREGfQxNuS7xSqsrkUFixBmblqYaMS9JOxCPcUdcZtOr3kxRBYGF8PtgIzzgSO4923lA7d8C3DNufI+bafykkaQ7+goYcOFTlQ40YOnecyFldDbXOPpsPxhgupcyMlrymS6w9UYMqNlFzFTKjiew8VrEeJFKVpWyRqddrMEgWORQN7kNcFn+vsfQFEDeY95YhxT73M8axtA330xR+aH9TQa7ZS3phkGf/m0s5NF+8U7I0sms6VMlHnKGfMtf5hijJtBjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EsTlb6e9izRyBHGuWtz7oGCZve+FjmprzcosroaydXA=;
 b=C/nDinfSWsnJsXnnG40p4SzRQBjRHAUKcOi47Ds99DLwpfZgAHyfHTcZEz1cpkAvL1+r3Id9lzj7Wy46e1eOgnyHlI5oRXOckux423AZ/SKFHqdoPoWdidXElVtJisaU8PBaej8WxhoO8HD9t2np569NTto4bq3F1sOBgSIJtefSeE/VzPV56fKCViES849JFqoodcJur7Pp+o9AVgReJDUegF8LjM3hA9cJdCFCCjeaVQraIk5cwIGf5WvkouiLsxEXobCgPSQr8IquDn+L3FWkmf2Y4K/knCgcN7GlEMSEwSYpps/GuDlxvBLS6ECtfIaAb+0R7SVxM5VL29meqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EsTlb6e9izRyBHGuWtz7oGCZve+FjmprzcosroaydXA=;
 b=bdJeXl5SY/CdNlPTATWCPOdv8qPsZCwNweh71yreLLOsDoAE55DM1rGXxYdP8OI6wML8C45Fa2HIHSjk/i88j4diBDrXpa1xTnbh5Vq36HfhGiJHru1/5RIfB7VYaNAfe/tdsWc2XJ173W/WZmn4cZlj7qxFofVBg1gLVIyVP8vl2LLjueKjI++FNUlZ3vwLLYvhXuRism3I0b9cCLZtMh3tUbVqAs3Ky+25h+3RsK4n/dhl2Tp7QQr4T+OQRBtBfZ5bYsybB7sRl/ul/xcRZ6zLcVJHSD/yY6kU8coF+UDXxEq31E3FVM7IyDIa/l/WgG5O5HrgBvGWQug9zZDRQA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by AT6PR12MB727359.namprd12.prod.outlook.com (2603:10b6:170:116::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 16:42:05 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 16:42:05 +0000
Date: Wed, 30 Dec 2026 18:41:57 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	pabeni@redhat.com, horms@kernel.org
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
Message-ID: <20261230164157.GA1549845@shredder>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261216113212.GA1917794@shredder>
 <willemb.332bb7b19078e@google.com>
 <20261219063938.29ef2848@kernel.org>
 <20261230124838.GA1367402@shredder>
 <20261230070320.04e72f37@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230070320.04e72f37@kernel.org>
X-ClientProxiedBy: TLZP290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::7)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|AT6PR12MB727359:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a4d840e-1ec8-4418-d01f-08df6693d66e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|4143699003|11063799006|56012099006|22082099003|18002099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	g0JnLBSDDq/pmDQEe//PsYWPT3fjdOKrkzpbsMzM9xRnk0vTGV+t1ol0UDdobgj7mU72iNeR9aZJmYV/aEN7eylkqXGkh0ZdlkLMLdcYAv9d8q3q6tcgQeVZtLHSFwpnxGpaY2jd+r1F+NGgDZ3p8rnVkza9wR/XXd0LzDBZJBbg1unowzMgTJKI9hju0Lum3dbUJpKAjM8rzsBdBb7Yu2peXUsU6vlvecHYgrdyecCPByBB5agpzGkq1CUcwJCtXWzreDrcPRb5GVfta8dU7LoWm//KYee64v1GnN2EyFRCIl2j+ehOuPkALmg997rGh7+NrkThuuEuPakKDltR6PKzQQ3aYVXgTPBtUOFPubvibcswArDl8LsengUdlB4nPYynhaX6TMZenPN888aisAX4dM3krNXuO6Z8pMNyhScpzG7cJKpI91pA9T1AZAVRUTeP1tpFkqn/fL3Vl6meFi2ZiHyVZThZWpPb5K1KaXkJ0RR4AEoeD9Wi+onIQUJcHex++DzPHGw3wa2TmeqMSCzlv9gZw98vc0HFsGM7Gb3Nm0D9iDlywkn8boCGSMyncq1FfVX/eP+9fHR6ZSvs1WASsQ2RuPvGpY1CojIU6y//y9GppMFN2H0p5qUhAsT+dlqvYtIMhsTLdqslSf75qMGSjsNlv1lvptksAvVYwmE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sFcsejK1klS9gXvhvVFkYmKlMXhQdjevaqx6vQnnmQjhSPiodkURZZJ/ctCx?=
 =?us-ascii?Q?M/Pi2XwRjQ04VPtL7HMzt2Xcan5vuXG7r374y0TvtQzZtP1frV+l21p08JUo?=
 =?us-ascii?Q?W9jp1FhcvmOS5WqiJUJcoIznvY8J7auNVbzoFgWvw8h0htETZ77jnlvuRP0k?=
 =?us-ascii?Q?sZjT/Q+Qaaa4816yjjTjBDRxd1M4QYuJcExfwEuBeFB8NoouO2r+zooNbohN?=
 =?us-ascii?Q?BsLXSGPl0Svv9rtBP0QW1WxSVAWB4+Z2yPx4YMuAJSJxQJ28nTyPIsukj6r4?=
 =?us-ascii?Q?PUL40AKKl/u8BRnxIg9EfYfgun4FxLHHM5zlckEpKXqjcGGvc6mAlOgMNNua?=
 =?us-ascii?Q?+4n3cuQipOvXI3xuODjR2sSSTl0YDzby/9we3XuxmDMVYMS40PeI/Z+3JoZF?=
 =?us-ascii?Q?oHq9KZV8i97xSRHNSWP55mrXUVwzBRkmioEJs+1gr/JGp7WNPpJa3UXLQzBE?=
 =?us-ascii?Q?OWNJn9sP33rS1rwbDjlZgM1MX6fq8bbQklxHBHNSQv5a8/0GGmp2up8MN3K4?=
 =?us-ascii?Q?mT9ptx4MREUM2xIrzJH+m/BbF0As/iVPgLTE7hfsFjC03RVAWIX/TtG3N6Hm?=
 =?us-ascii?Q?Y9DVKBeCHcEnUvbUnRm4FWUQBAuIHPNSMeLHR4mwPvNvEyurqADNSDpeANqD?=
 =?us-ascii?Q?HmijgcHMko+x7pnlmnWR/8owaP+Q3LUTyt33U8rNMTPmnsAlhoBcGiM308cJ?=
 =?us-ascii?Q?/I9bPHpMzT7b7PBpRjRErewoUrtFO/qdu1Asj2tqhmQm3tU9tDvZX9gvrSv/?=
 =?us-ascii?Q?cNjqw+qpXlPLkSAWQCi0zipVEPegI4Odp8pEI7QKAyHu5LP6MLoGZRWPl4RN?=
 =?us-ascii?Q?2iQQd7KNg/kXzNulUGOjffzrlgc1eUXsBKfgflYaC0N6SmRtW/mcZqz7LRYq?=
 =?us-ascii?Q?fGV9/9PAw46JAkf+upcwRWQiBid9YH+9bi9EeJc5hEF11m4kjnwvYqme9W00?=
 =?us-ascii?Q?o8NrArY2cVwcYrbHukAx/47g6CJf916eG418uLIuhBxDWAc5Lqnvop4IMmF/?=
 =?us-ascii?Q?JGENRRh//w9zeO+lUiUDyILHI7eHYsx1jD98hBpXle/vedHRScobBUoLm1Do?=
 =?us-ascii?Q?Nb7ijPZChICSSDqbGB17Z1WpMUwYFQRUHrFtHto5Hvv3S416x7zqfTOIu/pc?=
 =?us-ascii?Q?OCf41BqF4VXxP0yrBLmZM14CiNU4l6aW2rhc9NT2LshNsA+7yop9jEgjDIuA?=
 =?us-ascii?Q?r1X1TtQ+AShs7+d5sorfby9GHcoRiD2BBEDMgzzfS5QfjuzWH7k9KNPG36M7?=
 =?us-ascii?Q?gzBJcu+uo0vgKDqO3JMcbYs7azRZWcfzJoKAhooK+WPe0rccpXcb+lEdfUwQ?=
 =?us-ascii?Q?PPUd5aWgAgym5c9zX6cja0PDsx6ck8UA46J6KeYJFJB76c58YR6kIg9nL8W/?=
 =?us-ascii?Q?Bc0TV6ypbTrtdOKCG8ZwHJwUhOJZnt+Q+kdOBTnwAiy5MYTIrpABWNS63L5U?=
 =?us-ascii?Q?XXhmtA345P1y13GPzcuKwPID0wBnIvUyC6e7KnvwNoNGZ44R7LMVbV/cld8F?=
 =?us-ascii?Q?mFOLEjQGU3w7SvDHGsX8RV3VkZHV8cm308UrHTE5/oPfu2q1frNGt+wDmWBm?=
 =?us-ascii?Q?kABV6WWbUvsGEMlQ2kkYpnAT0XeR0Q9wiyN0sQ022l1s2ln7XTPhyf8w7fLX?=
 =?us-ascii?Q?75U6rkEI1Z/5OeoYzFpeg44M5wSwzCMQSf88Sqdrjv38LEl8GLVZ/kWuEoao?=
 =?us-ascii?Q?aSAL8lJjszqQW+DzqcP9qhAlVhAVS3JdL5n1ZnZRupwJlkpT?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a4d840e-1ec8-4418-d01f-08df6693d66e
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 16:42:05.5369
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cRCB4J74hAOH1tX/IdCsE5UifxMwqDE4p1eWNEQyUih5MiPPQL1DUGQTYcL73/Mzwfj/fnecJLfS6FVO+xr7fQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB727359

On Wed, Dec 30, 2026 at 07:03:20AM -0800, Jakub Kicinski wrote:
> On Wed, 30 Dec 2026 14:48:38 +0200 Ido Schimmel wrote:
> > We are left with some hyperscalers that "liked the idea" and others that
> > "raised interest".
> 
> If you mean me - I don't see any practical use of IPV4=n within Meta
> today or "known future".

No. I was referring to the users that Fernando mentioned:

"[...] several attendees raised interest on the topic [...]. I also
heard from several hyperscalers where all their datacenter is running
purely on IPv6 that they were using such technologies to block IPv4.
Having said that, they all liked the idea of getting rid of them and
compile the kernel with IPv6 only."

https://lore.kernel.org/netdev/4bc49174-339a-45f3-bcdd-dfd4a10d4edf@suse.de/

> It's more that for me the patch set lines up with the general industry
> scare about security. I'm not sure we're doing enough strategically.

So far nobody said that they are going to run with CONFIG_IPV4=n.
Distributions will keep it enabled, so most users will not benefit from
it. They will only be impacted by failed or incorrect backports.

> > Yet, after more than 5 months, the patches that change the core code
> > do not have a single review tag.
> 
> Maintainers don't generally send review tags on code they can apply.

I meant the users above. If they want this, then I would expect them to
help with the review and explain why disabling IPv4 via runtime
mechanisms is not enough for them. I don't think we should go out of our
way to make it slightly more convenient for a small subset of users.
