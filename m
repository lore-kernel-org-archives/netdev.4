Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797837062;
	b=Z71P/5zWoZ5L5cPngcz01pQVaZbcKQYCefI1pnZXkZNw4a29+M/vQNfUHmtd60Hb5u7Q
	 FfaZSwfW5JN42sptyuOqy45BrnKkc56HfPRa/yYp83XpFGv33Y3RZLFPZjI88zDNqRe4q
	 2XWKPJD0rJHAAHfAzGdZAHjbvFjVwz7fFkvM//YLxEqMxEOwp6Kz459WjJsT+ko9fzbU5
	 hujzQ5K8mRky0HkQvUq8oQwHZjZJIFsbqOQpfoDLrFUm8/s33akpX+euRqIVRczlEPkLT
	 FOP7qZwy69HrUkyX8rXTnipjoG+cTXa3g7RyJkmiufdqU5zyJ8p5SbOmBxAjtNh1QtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837062;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pUS3QQ8Ndr7xrnCG/K3bKewS8N7+h4ZUAo54Nk2p5bg=;
	b=N/SMP1xTkIXOvRxgQdP4wIDG8PPI5eYGtYD/AZfwokJ03jQMS1mYtTb+lCDES93tPvSq
	 4XBcxdQK/n4NRHdc7Gg/Mz51NkE7bY/acwEPunwntX/GxIbzM9wtPoQeAewuuJSEDAyeu
	 /FI+Hff1iTIKC5pCvc1MlwDPw7/+SUmjcagaD03Ub4BsZ4QpYIMQAQYi6n9t+bRSwYyHF
	 mezXaab6K77pjPymqDaXVhTjtMYFS2CN8qprz7NbySfmNbrE7QMWfK6cn5k7VlDld9llM
	 moXrnUaDURpPpO+22Bh/KF2I/tKKDsiClU1zFsm2edhAJ6HBFfkvN4p5hQDmohY2MWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WZY+pYrI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.60
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012060.outbound.protection.outlook.com [40.107.209.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16B4606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C16B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WZY+pYrI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LTSsmWdhxYsNihJhdK3Mw30j/XQEDivU0U9W0WfMI2SUFuzh42cZ+3NUJDNNoDLRYDOvv1e2w6RGyIFByTWLnPVLuLIokWiS/BV4H6GAHzYpgLQJ9MZczUF8OSxR5kX2Qb7Jqf5YkYgwR7ktfYQ0Pz3lF3GrjY1bKr1WlA3Q+3PiubhLemzQkd4viOC82QlT/4bbjbTsF3u2oTfDtrxWHkxnm0oiSFcQY4ZeBzobt/aFpcXQX7QyrRR7n9wUJ3aGS6N9lRGTlj5xx/4+oHrcwmt774/yseHPLLdzwXlfa28Ggu00BHFf5AEWmr4qRCYxxI9SjlKjdrUU1oFl1W38eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pUS3QQ8Ndr7xrnCG/K3bKewS8N7+h4ZUAo54Nk2p5bg=;
 b=V3vP71PzNvh8vSYrK1RDzfWUcb2s5KIdR+nk6gkLeDWEn0TuauRQjuNqucJf2UJe2F0k0ndthov2WGIE5sDbCba3RCQAzq96Gv3uDLmP6VskQ/nBnn5/Zpjm5JYhYHGVRfPT3LiMIIHtvJdK3rVT2MjKe1wYdbOZYUxP45A0Zffeche9jOOd4yXaLsaXjCRYk9C1s5JMPnYj5aC69MnODw8etbFFdixSVGU3GLnwgRErX/ZmLR+HwiGMXKC57dtI0XQPsBf1UV2eMbiBbRbZeRZx6l6OC4MOylXooWoOuJLPC8Kb4XTQToKzyZ0BP5BupAdMWTgRmaPNwaHUWXIYfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pUS3QQ8Ndr7xrnCG/K3bKewS8N7+h4ZUAo54Nk2p5bg=;
 b=WZY+pYrItqC4irpcMpeTx8U/BCPMV10ZdEONvgvlqLxVhDd6NUo4PRshfpQ6HPqX4xKlhvZMvTqzwmuzV8p7XIlQX+UMJdqbsZfpTcLPYbfEmDhTrjK8UmHsQGXavJmz7d9FchiMvTVOYlSqT3NkJhrtegiX47aCpfNldSMV5vt204kS36DTGDKCXWJBZIP4xXdH1ujR7vxQQEvHpzVgR8wEgTaShghzlOry24AgsNMijcKmOIEaQkDGhmlxfb55qFaZIujXAdAdMcSmgjqbHLpinRpTXq48sHAFgdcjgUXAjVASuXhPxkhs21c4JIeH41NJWBWEaS2eO+qERRy/5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by CH2PR12MB4294.namprd12.prod.outlook.com
 (2603:10b6:610:a9::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 07:10:55 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 07:10:55 +0000
Message-ID: <98adbad1-192e-44b8-a515-b7d09848746e@nvidia.com>
Date: Mon, 21 Dec 2026 15:10:49 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net/mlx5e: replace smp_mb__after_atomic() with smp_rmb()
 in __flow_flag_test()
To: wangyang <wangyang25@otcaix.iscas.ac.cn>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Cc: Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>,
 netdev@vger.kernel.org
References: <179782992658.3852368.2380872140482444780@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <179782992658.3852368.2380872140482444780@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR01CA0019.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::12) To SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21)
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|CH2PR12MB4294:EE_
X-MS-Office365-Filtering-Correlation-Id: 314310a2-2a74-48e1-87aa-08df5f318e70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	9HEDDr55UNvkYNh2CJCKQUtXn594p++HoJsHKRaw23yPJjmrniiS3jdbmkYvLjmSbWy0+ZzVz92BqUMKC23q7xCrwJGXebedCiIm5RTlrEjzdTzLQ+c/Zs6Mif+zfpWX4HJFRVtzG/oe2qhnznE3MjNU2RfF4+47D3Qww9/lLlw3n/KnC73M/dvrQmG+l9VO3Wp8+NjXuHuNEtr8uJOk2BI0LhZ5yktamzjDFrenzxjz4wt0MJUztGJB61K4cLkGzOg663AOkBK3UwbPimZ8a0LepvXVITN5A7n9PUf+0NcsCJMVpCDjTc4H/CnHUd29m2rn/wRH+AHb/SN7UT+fpQTkMbm6EX7jtArSqq1mm4PnqC0Ti9toBJ+hqpewimE5PTGX79eqF13Th6k9I3OT4Mm9U7al5aUq6UNjjcUPNun7Vrm3QEXfRlnAT7xqf0sALW7jws5Zcgz5RWCnTFR8L/DJ8NpfBeDSh4/rj+e7u4xabP75E23s1darV3peQs0+CRB1BTZ66S/LPvNRyH6UE5sFvxE/QBboSNlDKE9d37gS3G0OcofK+4jpebCnjCRNFjqk04BotqfGvrRmCaMRO/zl7graIHLgGfSdqovYG0Be/2NFwjUTGgWxI7KdzCLL8KUhoee/w1jGAJeNu3r937R09onaPf+QBrkJUQ0lnF0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M1Z0S2hwdEptY1A1SkpMTzcwTUZSTUJkMDBRQVJqczdnZ0RzSFRxMWY3ZE1y?=
 =?utf-8?B?NVcxSmJuU1Q1aXVDQm82dlIwa1MrQzZ5VHcrWC9IY25BNzNIRTdMdlJCdnRI?=
 =?utf-8?B?NGNOSmdwc1o3eWxsT3dMcE81clprRGhubmIrRnVwUnNkLytjd1pWbU8wTUVH?=
 =?utf-8?B?TmlSaDJpQllWNVdDYzFhRTBjU3lVMUc2N0JhUlY3QXUrM2Iwbk9rMHBrSExm?=
 =?utf-8?B?WlBiKzNxcXNaNE4wbDE3OFJHVXhTdmlhLzhXMFpxcmpZcTY1cFRpd000Sm1n?=
 =?utf-8?B?Nkw2YmpxeWU1Z3p1RUVOeGgvTzZDQmZXblc5UzdCcUJIUW96UHB3U2RRZ2do?=
 =?utf-8?B?VFA4QkFQN1RuQTg5Y3NjdHUxNTlIK1dOWURFd0N2U2VSUm5QeWVDTDlrNExY?=
 =?utf-8?B?UW1sSzNBSW9QL2UxQVZqV2NwZkVWYXBNclJRNE9qQ25XYmVzdGxRU1FLWi9C?=
 =?utf-8?B?YnVaTkpTL3RFaUE3dUJoRTlSZElaZTBGUHg2RkxhM1ZNOUx3SW0wTm16Nmh0?=
 =?utf-8?B?SmtEZ21DV1RIYXd4M2NFdEVNbXZkbXo2RytVdmFYMnlEU2F2NGdHNDU2aDEv?=
 =?utf-8?B?ay8rMUVKdm5sbTlXVnowZEd2bkwvNGI4YU8xQk9wbHRkcEhVZk9RbGY2ZFZN?=
 =?utf-8?B?N0lhOUVGNzRPYmJ4c3I1WW5MamdoMGFxdmZiWE1uaExVWXZ1aGxWNm1jS0tx?=
 =?utf-8?B?S1lJT0VDdzVQbjhEcUdvNFF2WFNHeGxjbEdRZk9mNlljVzhwV3BSTlUxVEJy?=
 =?utf-8?B?cHViQ0lFN2FaWGVTRWR5anIwZEZHaC9DOXBqd01aamxQRFFoYzI3REtwY2xM?=
 =?utf-8?B?UkRLVlFsaGJVOUlCeWVvaVFKN2dxSmZHbFBjZXo4TUNVRUpma25DK1lnamov?=
 =?utf-8?B?S21aNk1seHI2Q243UWdYOGwvcENwbENGQWU3NmN2WjlGVGpxOHM3ai90Y1g3?=
 =?utf-8?B?VVV6eldSc0p3QStZK2xwNi9iQUF0dnY0R3A1bWpxSDJMa05UdUpTODR5NzRU?=
 =?utf-8?B?RHcrS3AwV0ppb3VsL0ZIdEp2R2pUNFZaZzlVbWRWZVVGbTFWU1gweHBuanhC?=
 =?utf-8?B?N2hsRUVtN1Q4VVQrTk1LVFg0Z29oYmVzRGpzWk5aa1d1NlgyOXJ2WnUvZ25r?=
 =?utf-8?B?dTMyMW5xVUFKRzI2ekxRYVV4R0s0VXdXYnRTOXp5eUJIR2Q5ZVE2ZXhnWThi?=
 =?utf-8?B?UTltWGlvWkdLSHYvK0J1a3BZbEZyaW9PUXB6RnRwblRPTXNvZFFnSkY3OU16?=
 =?utf-8?B?U2g5d3JSOUljSFlRc3REcEozaXh6R1pwNVpnODd1UDNNWExEU2JIYmNVbE1n?=
 =?utf-8?B?TG1tTDNzRHRWMWUwdUt4RzBOTEVqeG11UW80V04reG5qemlWV0prelZ5ZjhR?=
 =?utf-8?B?aXhHQnhiL0hyYkxiaTJ6SzE3cGhuQlhCQ0Z0Mk5tZnYxMXE2UUlqQ0dBNWJq?=
 =?utf-8?B?UitURnptR1UvdmUrZ3FjSWdLMHNxbzV0K0xJenBKUCtjYkFOb1pjZS9FajNs?=
 =?utf-8?B?cno0cWtTN2pZbVBCVStSeUU4Z2NjVDN2bUZiaWJRaHVzOW5LSzgvRzVNT21I?=
 =?utf-8?B?cEdRWlkwWjMxK01iMmYydlhNajF6R3dVbEpJcWF0bnhvVHFGN3l5eUtndW9P?=
 =?utf-8?B?MTVqcHBCRTZOS09CdUJwU3I5YmxrRjlOTWNoTWdxeldoQ1RzaERHNS9hN3dY?=
 =?utf-8?B?Ri9rd0x0T1QwTDNrUXFoSWtjUmlqK3FmdlZzWGpxSmsyYUY4NmVlSm5PWlls?=
 =?utf-8?B?Y3pVWFh5NUZEeWtDUm1CdXlJb0V5VWJURXZkbmp6cWJDcG0xM3R4bGdPNnUx?=
 =?utf-8?B?aHp6NHRhdmc5aVJuUHB0SDljRXVOaDBKa3BLcVRVL2lGY1ptaUJEZGd5NkQ1?=
 =?utf-8?B?K3lZeXBFbmNuUk54eldOcVJNMk9xTFlLZVRkcTkwZ0VrV3ErWW42TWtFRURT?=
 =?utf-8?B?clJ6MHRzUEtENlQ2TCtXcjBMbkl4NCtXNU1hRzhKeTZUWVJ4Zm1aWDg0VFY1?=
 =?utf-8?B?YndMZm9CWWN2bS9GWWlRTjBJUDJWcHlZaTdrbFpBZDJYVG9HVmJ4Sk1ZY3RB?=
 =?utf-8?B?MENpc3BvcWpBcnhZSktqSlJXVHp4M1ZUUEl0cEw3NFMrdUNUTmVvblN6UUFv?=
 =?utf-8?B?eHY1WVl4NDNqamNNek1OT2VOVkRwd1lKU1Zhak5NVEpxSVFqemxDV3dJbTds?=
 =?utf-8?B?NDU4TkI2RzRuNmZJSm84SW55Zm5PYUVvbUUrNEFYSWN6U2VSVjU0ZUU0dFAr?=
 =?utf-8?B?ckJoV2c0Tnl0T1ZIVFNISUNnZjRuWTIvek4xVVVhUGZxYUlQbmQ3ckxpcWs1?=
 =?utf-8?B?R21OTElDTTFSTnp3Y2F1WDVRekxhWEFNMTl4OE5Ic0RxWUVsL3BJZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 314310a2-2a74-48e1-87aa-08df5f318e70
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 07:10:55.8565
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /ojedFnLb4QgrJCnxTfJeaPCX1bRLffDZsgOVbfdybd9rYgf5hjYqy7oAtWZiaECLL111FHxCr1xDjfF3Q9bnQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4294



On 12/21/2026 1:12 PM, wangyang wrote:
> Replace `smp_mb__after_atomic()` with `smp_rmb()` in `__flow_flag_test()` (`drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h`) because `test_bit()` is not an atomic RMW.
> 
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h:190`
> 
> ```c
> 
> static inline bool __flow_flag_test(struct mlx5e_tc_flow *flow, unsigned long flag)
> {
> 	bool ret = test_bit(flag, &flow->flags);
> 
> 	/* Read fields of flow structure only after checking flags. */
> 	smp_mb__after_atomic();
> 	return ret;
> }
> 
> #define flow_flag_test(flow, flag) __flow_flag_test(flow,		\
> 						    MLX5E_TC_FLOW_FLAG_##flag)
> 
> ```
> 
> Analysis:
> LKMM combinator misbinding in `drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h:190` (`__flow_flag_test`).
> 
> Verification:
> Verified directly against the target source tree; full project build and hardware test were not executed in this environment.
> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
> @@ -187,7 +187,7 @@
>   	bool ret = test_bit(flag, &flow->flags);
>   
>   	/* Read fields of flow structure only after checking flags. */
> -	smp_mb__after_atomic();
> +	smp_rmb();
>   	return ret;
>   }
> 
> 

Thanks for the patch.

smp_mb__after_atomic() is indeed inappropriate here, as test_bit()
is not an atomic RMW operation.

For example, the writer initializes the flow counter before setting
OFFLOADED, and mlx5e_tc_update_neigh_used_value() checks OFFLOADED
before accessing the counter. Without proper ordering, the reader
could observe OFFLOADED while still seeing a stale counter pointer.

smp_rmb() should be sufficient for the intended ordering, but why
not use test_bit_acquire() directly? It expresses the intended
semantics and allows architecture-specific optimizations.

The commit message needs a rewrite, though. Please explain the above
in plain text, wrapped at 75 columns, with no markdown.

 > LKMM combinator misbinding

This does not explain anything to the reader. Please say instead how
the issue was found and which tool you used, as the netdev bot asked.

Please target net and add the following Fixes tag.

Fixes: 226f2ca3075a ("net/mlx5e: Change flow flags type to unsigned long")

Please also build-test the change, use git format-patch and include
the recipients reported by scripts/get_maintainer.pl.

Please use your full name in both the From: header and the
Signed-off-by: tag.

Thanks!
Jianbo

