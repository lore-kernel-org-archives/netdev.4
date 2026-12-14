Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240431;
	b=CbX5L6USFtczcyRSf0GGmFfiFrz7hkD7PtQ0k9BQAt1MyLj1gCRNwWvqJHWIrPxkV5E/
	 RBS2rJlWfgb12aUWolb+zF/ystCHG3NQuSiKLFcLIpZVr6wFUfLgLe/w8M+R21QzshVa0
	 bTE1FvaSrtk9JC7afgeuge3msqxuzerdFQBCXf2NQW+luugP+hVi8VNTmlWk+TrgTriYz
	 hIGmKi8P69+DG/aImtIWvtxE7hlfO/WMSRlSem9B+CxMXHdXdLNSgmKEDIJTDxV9HIIMF
	 mm4A9+uieI6RwvdUqU7xSrUzs+/FzeB3a01mWfXf0B164e2p8VHYkxoyHuOPJsaLbGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240431;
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
	bh=wp78DKSEYrfRwXRbruaHjy3TmTbsZ2ALcCSjjLRPPIU=;
	b=qNXWzqQ/z5hdJTvUyctazagxv787IerAIoayBVYNoVNcTEQg6jGHpzNCcEV6zROj76FF
	 1A+JR2q8W5JBoIrbCxHNKHdaoWUQBWTUEBGPGt0AbVMVJmZwrKqczpBDulZcITfHJMW0J
	 sb/wIDiJPw1sUfCjqkn5pcZxihjwm0sOHXI1zxlKqvRZY4iC8LOCopIvQNXUSwfmEK0Ny
	 sq0x6gXM/HghKV1FgkGiDfwNVAECCD0jPFMlAZFlw/xg5tZf65/zn4OSI2E+PsYGWdzIU
	 civc6+cB/4aOd2mOuEtgtuQ92tmnilJwBb+uoADIeBXY40H/2ZOwOZaSbDVESUHhtiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JiyUr2Zi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.31
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011031.outbound.protection.outlook.com [52.101.57.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493B0606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493B0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JiyUr2Zi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d6NNiqss1XhsJFdqlzMki7IF6RxAyOIu1qxUoue0lupC/HbZRJMep7EyUOSehxm13CbBqfnEae04IcT7xxrdpoeAb1VYBISSoW3mjMGrljifEspaWUHr/CfSnlvapimdgwRWiuLgdtp1ec+ozTX0l2CO8rl3y8HXWGMljJHB5XBIni89AGltkq4qN0wMlEvPSq7ZeQXeoQl31iTiYMnc1BGWnCSZMPScJY+FU9n7UnxzaXbfMm9yYE68IVb4qWWfuMt3QQQfffTWIEYq8ShC3oMbwfQXCYg2dpUqI1T4LaJaaeAu53OTNLNCVIanvlZXufRgp5hLA4XFU3kJ/VciVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wp78DKSEYrfRwXRbruaHjy3TmTbsZ2ALcCSjjLRPPIU=;
 b=DmhtL7OrD9LFquw+PwiYiz382VV8PQVI+0zSUO4rMtZJGd7cQPiobm1RoDkRZEejFVCqYUaSS1zVMjpxl7SN2Bl9J9sEjjHBdiyfcl5tEk8HEtpgOFa2JSLjTslUmsTQr8LVSWoWr8jLsVymq2Ih1Zn2WlD5fyZAEHKN4qSDoQsadeNofovvTMTRTSSXvR1GfZXcSM4qMWEOWSCZSBOU1DvZ2OJKaw38pEVN/BGYAlKSevP5KqsCTnWdwmyAxYy3WXerOboVK6ptXigXxqFeB7whlyCTBxYYjRazMngdduLpQGZxG6lYpF4NfoNte/OafwOjxGgz0OY+13ffS9yRRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wp78DKSEYrfRwXRbruaHjy3TmTbsZ2ALcCSjjLRPPIU=;
 b=JiyUr2Zi+NlhJS3xp5jqX1O2pOsQZikoafu1rdaPghQqE/pU3gwBkrFLYjitoQF32E5+PTCjWemEP8lD0RycuqGjebKwc3CYGzpg+sBtFPXZipd/L2uG0QEej5rXgAniBM4+BdqLCBneVNROGk3EQ7aZrba3Btfb7SfG1+5s8VKU8PVsCP4hfTjtK/1eQpEXHkOuFG+5WepOGOIjAhC6IGULPkxXJ1SZMvferB2Ng7xCj6AemoeQl1l6cBtkAw7kATD2vBpRU9LyAJJtTkY88Gnw5I2NLyZQjekQQDt7qy0ql18V2dB+DhAdtTq7LHZDcJnkBqSRI9OC4PtqIUuxUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by BL1PR12MB5921.namprd12.prod.outlook.com (2603:10b6:208:398::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 09:27:06 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 09:27:06 +0000
Date: Mon, 14 Dec 2026 11:26:57 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Yue Haibing <yuehaibing@huawei.com>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next] ipv6: mcast: factor out IPv6 source filter list
 cleanup
Message-ID: <20261214092657.GA986025@shredder>
References: <20261210023737.120189-1-yuehaibing@huawei.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210023737.120189-1-yuehaibing@huawei.com>
X-ClientProxiedBy: TL0P290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::19) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|BL1PR12MB5921:EE_
X-MS-Office365-Filtering-Correlation-Id: 3965b316-fe7d-4972-22c0-08df59c46b96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|261021123027099003|261022105027099003|261026121527099003|261021121427099003|261009223027099003|261026140227099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ztiHzJlKVEF/zFFsh+1H+4JBZeHN2AiDJA1KMJl89TKThz7opIg3pqkuHRUMERdHrq55D+fjIlHCqPEjOTJs95Z9lOzlMRyVvtVv5gbcuT/beaBztJg8CLBRHZgsxyUy3ZKSTi1OJ18MkDlsLgGkv2g3o/pxOSsLRABxxLAf3iW/gmQHdxUChjmEFDyl+40gf/Fo+s5MpKKMqzrCbvIb1u6QGjLbqyhuLerwDqKxipVrpTVfg8+FHyOlryMmSOL0LNnVG7OZLF9/Pu2QrTFiCgTnI4Yq1dxD4vnjL2O+9oI5RgQXhMZH0uhg6nEl49SLR7G15ddksKcUPM/iItQnSJJU05xpusUpo/ck6Rr2F3iRtQz3zreuaFj/mOAD3DO2BKkpbjYJ3l2/aKhIesPm4Minxdcs6mrSeCO1Of1CTX7SR5Pgm9J6ByWqkxJJVQslTcm+RqjPievxDbtpwXkV3QFsbjJIM6ntouEiXHvsniMOYv2ZImeF0+b+cnHO+EOG+CbqqhcGHDdOi9kPQIUZ4dAfzV9bSXqlqh+Jxr2ZQzKaFz4EPY2BxtVa5vyGaF7siUZjvCabaoP9RTAOFHQfknMLejsEr05MO6yOXMzKpypnHgMNvitbKagd++USD1wpUa3wmKg1mkZujMs69Zpt1dDIaeKfWrL9bK8BPDqDKEk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(261021123027099003)(261022105027099003)(261026121527099003)(261021121427099003)(261009223027099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OUsvd55mVzjU2yhOxrZdmlT1e3WEFmk4jR9ZamOPkmDSbfc0p28jCnRVPUJS?=
 =?us-ascii?Q?zRUQqrxzN1NtRij1PREv0nhgc7cAUB9lpjuD1aKNqwqS5zyc4DEsznEuMyRY?=
 =?us-ascii?Q?0PKe4767g4nPGQrSeBSAurnuyMM1wUardY1IdVOMv1SiQIK0otzMm3vprZFG?=
 =?us-ascii?Q?GZpuxgZdInbe5fOCOOtC8G0RxJc6HbKrMD/9QaVNHPa7ZysttbKGGECjxdmd?=
 =?us-ascii?Q?oz13VgqHsNpBDrsGw3iG+DMYCiwRPrwLyG/EKpIWA7tY3vDWi39oCVaZro9Y?=
 =?us-ascii?Q?ODmgPg6+BNg4tdEB6q1NdfKszrirEXxjtzoUh6IPbjr/FsPSxWy56PF8n9m+?=
 =?us-ascii?Q?X5U8OmuW/F9m9mtnQxqOmmZ5qHeBNBfh0nzHy8xLGT1dGCmuCmqxMYSt3faN?=
 =?us-ascii?Q?Gqip3Y8cFRW67q5oeH0Ko5bPXQQ8qM3LTOStpUXexP6zDmyQ8+wKT6jqQ5S6?=
 =?us-ascii?Q?x9hL8HaQ3IUd+DLZP5SBegT8adT8B1iClucGmvrmHS4GwdiKmo5jDmOu977U?=
 =?us-ascii?Q?CiFDNOaWHxHmwzohTrh+hr0rbo0RLCxLo0WZwQY1vEi+8MOc36PDPv/bdTTT?=
 =?us-ascii?Q?getsYE5x7w9maJNnMx/jymgZQdUucRCsZi07JDX05luUrlFkaeF2drPw2Or9?=
 =?us-ascii?Q?xMnzz9Z8V5CKY0yE4uY/J+aWU9kLM1s5RfHj90yzyM7fbBhgEX6nK0pL3Nw8?=
 =?us-ascii?Q?nUOSkAYdE3ur9JKjLLNfdQLD4Q76oGjdr204ay6PpC5tVc7+k5f72axChSHe?=
 =?us-ascii?Q?uXTtreEoVL53aSfueu4Pb2g5455gHnfoWinURTDCulKqVkSEBqWei72AA/HZ?=
 =?us-ascii?Q?pEiQ5pP+6lNJpvv2s5ZAY+vk2O9Uj4Z64fVMsohnUr+ZbG2VBWWAh+adlyK5?=
 =?us-ascii?Q?qyyDi2w00MBrABmHp3X+xR73ADEgpAc2p1X873yTu1OJDSrGmgmbp3JXschT?=
 =?us-ascii?Q?B0jM3rCYfn+lEqmMvznSa+/HKyefBeyVYjw8pXPwE4b8Gseh3IkmSfzQY6WK?=
 =?us-ascii?Q?vzo9hkQqn5MCeqMAhf2/MMIoZdgPBk0HyXumL4tx24UUW5qW18djw+4qbE4t?=
 =?us-ascii?Q?HUKYiKGeQURz3kSP14XuKFYP4VKrOa2WCnIMnIAG1zUUoZBfQCeZYif091Ic?=
 =?us-ascii?Q?zzuIEqTT0HB99KbC1QqRyJ9RQVM0Il5czzvcqioe3VW/2BqNFYNLxrhCCI2S?=
 =?us-ascii?Q?pewqLlwGoxpMBfoVVVySKQL4/ACMp14VB3CeVl03J8V589l0PG/Hgk9+DceA?=
 =?us-ascii?Q?6nkOE0grnilpz3uUcEtRO8ajVkJfi884B2i/wNBKtDc2xvKnO0YGEtRM1mMk?=
 =?us-ascii?Q?4bnAyGp8uVYG7LnXE9kkGAmNo9+8R5Q6+Qa+Vh54dp29ZawseLVT0oPspiK7?=
 =?us-ascii?Q?a5R2IRBs0/gQyvV6RGBhOqwye/gJ07snIXnYJKe0zyjjn+7G/UB+4tVnJPZ1?=
 =?us-ascii?Q?JbdZYB928A5k8FZqmPYOIQdZceqBEDjqxn473I0u+oQRRs2BtgJFQIaRnbQB?=
 =?us-ascii?Q?137jPKOAxGFYDXH9ugt3RZU0JblvnlCvbzJ7ECAhbLa1zxATqn06ZOBP6nbz?=
 =?us-ascii?Q?HcD4W5Sf3cxz+6MI0sVsOAWaRAW/KnhD7rb4UEa2y/hA9jX9bxew4O9chKka?=
 =?us-ascii?Q?j8Nn3lhoTTgXwAasCeTL3IaEIuebjbX4lNpms7UGlfzUlHVZ0BMJo9lCeomp?=
 =?us-ascii?Q?V/vbvnIP6sJQN8whhxjpdkZtD8eCMV1WzdCnwuEyhER6ZM7D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3965b316-fe7d-4972-22c0-08df59c46b96
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:27:06.4583
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zny9xEK++Uoop/AvAuiEatNgcTdadTMHZERpZ9a5dQiV9hIqhIUTbPmeW+6Q7RcgG6ZRcD0fuSH1QR/t5SVTXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5921

On Thu, Dec 10, 2026 at 10:37:37AM +0800, Yue Haibing wrote:
> mld_clear_delrec() open-codes the detach-and-free loop used by
> ip6_mc_clear_src(), which also freed entries before unlinking them.
> 
> Add ip6_sf_list_clear_all() to detach the list head before freeing the
> entries, and use it in both places.
> 
> No functional change intended.
> 
> Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
> ---
>  net/ipv6/mcast.c | 43 +++++++++++++++++--------------------------
>  1 file changed, 17 insertions(+), 26 deletions(-)

Please read:

https://docs.kernel.org/next/process/maintainer-netdev.html#clean-up-patches

The list is currently flooded with non-trivial patches from author-only
contributors that need careful review. Helping with those would be much
more useful than clean-ups and would make me more receptive to clean-ups
from you.

Not marking as rejected in case Paolo / Willem want to take this, but
I'm not going to add my Reviewed-by tag either.
