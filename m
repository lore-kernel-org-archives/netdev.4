Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265305;
	b=YMl9/Z4E28tCXmWM5Q1Ui9Rtt15U7tOQ1I0KzhZFwSN9VG2nrWpyTVhJZ1Ns1Bvrqvzq
	 VxfO39DP3BdLeSyBmrpQY0ZApxXq+ahV7cDNdIzcolJpJ7o6CW9QQbXTrmt1vUaeOIFIO
	 kCb59IQOYjmoiXtFOg/36LbEQBQMm4VAW2rMCcLZV4UC7HSpwJQUwmjqaXuyJyLMX0qMy
	 y1l+Yk5OP6d9kLpPD8T7fC7m9tRjYCmsuy9ea0v2nFVjG4fWATBYIOUbm4mcbLt+xsBzW
	 QjPQDvGFaKMRTWX5f+/NzeneiV0BlwC6wAGyUKd9UDVxHjvS5bikvx5Tio3GESxBnhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265305;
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
	bh=9Yu3bbu3S+bwxK/6JpnSfrEIBDoTuAATxEky09vwxp0=;
	b=jwtR5dV194C+TgbK8JCBb9l00NTB/7peTlYyjYWGc/lziX3J27NJCjQar4ePyKsqVa/s
	 xcjqJMn3Nkgj8mj/dF1v8pPJBdYcYJpJBHZ+Z242VHUlsczJR5Kxp9DmHJObnPMvTHgoD
	 G2rdKS2FXlLZImbsWbT4CaOlappXW99Eu6JNWG1YQoGarujHqUrKh1rUU9D9j3Vo9itBq
	 6dnV6bVw5OnPg5vCmwKCnuEuv+XPT1v0AFxqnSyQo4lZh2scij/hdUK7imf8eh+l6moip
	 3HyjD5bklljLQMpkEiVo1a9fAkpNHGxb9NaWuQg6FSKHQTWaMRPwcIqqoN4VpQrvi5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HF655LZL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.20
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011020.outbound.protection.outlook.com [40.93.194.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A449606A32E
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A449606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HF655LZL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GtnMDM1nrOsDUJcP1Vc5RfkntDMJjFBNmw8sSMYO5IpHHX7IC2dnHk0KDFZ7QBt6Ji/sGeWUb/is7zicNF0CXm0EEa3ZK16BmOWg5wTbO35WdX6kBq38KXf85TVtEavXxoh55o0H4mR7jWilIYEjzNYjPDAiixyhR0Eg5M6ipY5gmFbvWFZcPUvrT8/c6l0+tznYykepYhoHmt0YvjjnbDJ1F6yhWgu3xigHlPg6IaehSq9PZg4hZ2Fwu1NupdL9awQrJbgN96Oq/42Pv9Xi0CHkwsFWwug3PCXImZQuk6PlBdkdAobN63HUIhUGTwS1cw9J/tuB4ouxt6i/4+3vRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Yu3bbu3S+bwxK/6JpnSfrEIBDoTuAATxEky09vwxp0=;
 b=BjkUfhWBf2SnVOo/KyqEisono3B43KvUsTK2rCjc4jzVhPgQlyCRKjzGqy9svuiBkyTe4tkokcNUqqk/SdOmt9D77RWQUhEsP2t6ZvMxUVCUb/CUxoLk3bcLbS5TsDqeff3fOTD7AOowyZWU4iN9/aHBVDSpI8MQxn5V3VLGiyl8QtMzk+90LlT1FI3FjbzD7heNmka4JlkEBH3gxUsgOWWkNYkmdGT9qaOZgr0FwbD3HZ+pCpRw18wp5qvNC8oWAnUbhFPgrTha33NIoSEZrsJYVmiO/C6FZzBYOAxAwq989IeOGHCWp7zHx+V4FaD81dPfNnBpiU527+/oTx0RgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9Yu3bbu3S+bwxK/6JpnSfrEIBDoTuAATxEky09vwxp0=;
 b=HF655LZL12z7E+XB2smv3FJyfRE6c1HDtcxCUMX23ufQTMONR2BLzpPvdVWsxCV4qRF9pRx6iC30rwT16XqlG5wZan1bPX/S2UOJTTetDCnhppY/Ms/5AU4lMXNDrn82uUpczlOsCwGEbb6qkanDnUZfMefOK2X+mI2BmccXqxk1Htwj/Xyudu5je5EuZCFCszEzdL/Rfyfw2lip1SCcR9rH142gfiuEeKvuMRpA7jdplJZ9YgBQTdqjoEUD1ggefzmtcLI16Rr5cussswMOz+u1I069heqGUH5JU+nOQmjABLwViCAkeEWnB2V9XzZHsysdxgNIyMaR6yY5nglsHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from AT6PR12MB254817.namprd12.prod.outlook.com
 (2603:10b6:170:115::16) by PH8PR12MB7350.namprd12.prod.outlook.com
 (2603:10b6:510:216::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 16:21:40 +0000
Received: from AT6PR12MB254817.namprd12.prod.outlook.com
 ([fe80::c3a8:e25a:4cb5:25ec]) by AT6PR12MB254817.namprd12.prod.outlook.com
 ([fe80::c3a8:e25a:4cb5:25ec%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 16:21:39 +0000
Message-ID: <b6586993-00ef-4bff-bfad-33cc265599ea@nvidia.com>
Date: Mon, 14 Dec 2026 17:21:33 +0100
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net] devlink: rate: Destroy nodes children first in
 devl_rate_nodes_destroy()
To: netdev-bot+sinfo@kernel.org
Cc: jiri@resnulli.us, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dlinkin@nvidia.com, vladbu@nvidia.com, cratiu@nvidia.com
References: <20261214155559.2704596-1-cjubran@nvidia.com>
 <179726413101.3294.11766654512942108250@kernel.org>
Content-Language: en-US
From: Carolina Jubran <cjubran@nvidia.com>
In-Reply-To: <179726413101.3294.11766654512942108250@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MM0P280CA0056.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:b::29) To AT6PR12MB254817.namprd12.prod.outlook.com
 (2603:10b6:170:115::16)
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
X-MS-TrafficTypeDiagnostic: AT6PR12MB254817:EE_|PH8PR12MB7350:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cfe02e4-db3a-4747-4432-08df59fe553e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	41LHzLZkzuVlqnFyaM3WMcJMQc2XgaJivx4lwrC8QK1xnyPMDl4ycdBjVZ+G70SlvICdrTlCiVVt4VL6DjmFARWeZFF9N+3ng4e4txhuNBgvyfq6hbMxDX0Cjm/j7jEYarRnG0YpibpCtiSQSVNEPTxS4vterxGD2GeMsv98JVF3Y/Vv1pu2aH5sXAAo91kYZmFs9HB73XoW8TxgCGeIHzukILzDUIJP72xrJhNWEg+9aG7SSJ2unQHIxpEGRO8OjsSgN/RRv7ebFRpnQ/mkl+MAf4aJ8BpFeWxAkBAPQea7+FTJsRM0VKMe9kjtAHRKDEotlo83nkP/rHXAgac3Z9Bl4Ue3GyQyFBV4YPNfU6cUiz/dnIAtzNo18D+xINlMwkZ/r/vx1UnUL1MZLXIkB3dxKSqGeMe/q5mLoAv7QQ/8GQB9edz7zisJZy/6Z40OcrGxXb+uXejnz+y78sEPas7fGLadNK/UxpVXbt5HTERVSWzEimYEjNXJdEvP9MBNgZDH9ArTe7tb1TtlGWDma76JI1fahA9Z4/Ws0gzQb69wov0gzvKk0tvjKIrA0MYiVpvxvnW6RNImW1j503uPD3Wkb8E8tqlSCH7EFY5SIssN8nOZ6rPJJvm0IBY5NTCr3AVVdp1UCxz9apdpR+dbCFlY17w94OMIHzoE+sF4cHU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR12MB254817.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SmpxYzFSMGY4NlhEL085T2JyOTBnOFg5c1RQTktoUmZWaEE3UEFwOXJGN3Zk?=
 =?utf-8?B?ZGVBT0dwM204UGxRcXYza3ZyaU5IdlZHZFFZRVljK1d5WkhSUk55SWRwRUlE?=
 =?utf-8?B?dzdiL05RUGNIVlBhZmJ6aG85ZUpkSERFZUVmaFpvMWt3RDQxalJhZjZzNXpU?=
 =?utf-8?B?alZVcDQxS1pMd3pvL2dsMTg0SDgzRVlUc25vZlZmbVF6NUxyVll2ZlhZcXo2?=
 =?utf-8?B?T2dZWmIxMUtmSThrUzhhSG1QSk4vQlVxRk9GL1BnTTAyTXFSL3B2c3NOemQr?=
 =?utf-8?B?N29leHZRYkhtbENLajVGMGxSUTQ5SXpvMVovQW9HRkdPV0UzYVh5RFpUS1Bz?=
 =?utf-8?B?cVd6WExFeXZKeCtVb00wdTBwN3dQaHBJQ1pKODBrTnFDcnlwdW5XSUJGTTdw?=
 =?utf-8?B?NlFNdWtueHJBWEh4QldPQzZ6Qk0yQzYxS2haS1dEVlIwTkxZczZNcjhkSTFn?=
 =?utf-8?B?S3RUUEczL1lEcUVkUWRSQ3RXZ3lhNTJTcGRJaHl1eVp1NEtHbXNHN2hFMW1a?=
 =?utf-8?B?VzhWSjJ1RTF2SlJhZUlVSnA3ajM5VksrcnRpU3grNTY1ZXFHNXJQNTIrYmIv?=
 =?utf-8?B?UUtBd3Y3diszTnpQTnlNMk4veXVDVUNWSUdLa2J2NkZQdDNiZWNISkNobHd1?=
 =?utf-8?B?OFpMMDlHY3VxK1haUStBdkR1WWI1VHJQREhpdFIwL0diS05PdXNZcVZob2VR?=
 =?utf-8?B?WHFOc3owaXRQMmdlMS95bGRtWGlibHlUSXBKZ2ZCdEg5TjB0d2wyYVRGSU5w?=
 =?utf-8?B?WTNDYUJDY2FqbjBXR2VERUQ1ZDY5aDVDQ0NLdm5YblAvbXBubE85ZVBDU0xQ?=
 =?utf-8?B?a1pPUWVaakdjTFk4MjFUZXdCTHhrdzRzUU1KcW1TMm9UazNOWjVPdzkyNEM2?=
 =?utf-8?B?T0tQMm9HMGRma3dpaFFNRGE2V3d6eXhHMFA5bHFadDFRc2FWU0R5VU5CZ1Jm?=
 =?utf-8?B?Tk5uYzQ3eFFWNkNWUHF5Umt3dldNTytmZHU4dHpFWXhDK3dlVHg5QU9nOG9v?=
 =?utf-8?B?THZGQW9UTnhtWWE1NTZJaGFDYTI0QUk0S1kvd2RtbWhGallmeTcvUTNneHJq?=
 =?utf-8?B?VUdsc0FNaEFya2pYNWdXN2NCSTRneXR4NTkxK1BTb1l1djZMd01nSmxrc3NX?=
 =?utf-8?B?QmFlc3d4ZHA5WERONUlkVkZaWWZ2eVBIc0IrR3BGRmx6U3dtc3FXaW1PTFFn?=
 =?utf-8?B?a0l6V0Z5dWY4S3E1ZXZDeVZrYVp1K1NlWmhXY0dzbUYwM0NCK1ZYWDBPeHo3?=
 =?utf-8?B?MTFRbXBLMEw3bkNnSGVYQkw0T1JUNHFWQlF5NmhoQ2JtQXRJZnR2VWlycmt2?=
 =?utf-8?B?MWcrbWVLUjJzLy92RHlPQXlmdG1STFNTb1I0M1JoUXNDeERyOE5qcFVKNk9z?=
 =?utf-8?B?ZkpTMUo0NFF3eUJTejRyUDhEVFlOYXhZUG1Od1gydkJUbW5IU2pOSUxsNG5E?=
 =?utf-8?B?dHRnaklUOWVCa3lVV1JlWHFQcEhYQnAzYmJkV0hqdmpWWVRsb0pEbTY5T3dD?=
 =?utf-8?B?VTNJYlgvSzNmMlRodVo0TUl2b2RnL3cyc1J5VCtvQmZFcERxMkRjRE5rN2hP?=
 =?utf-8?B?UTVnZHcxUGIzZDRrSkN4WjRjaFVSQlVIM09nUGlwdlZsWVY5N2FIdzg2ZHV4?=
 =?utf-8?B?QW1xVUx0UVVKZFl4V0xLRy9GVTZrWXUrcytYcjVOMThkUlFsQTg0czBKYno1?=
 =?utf-8?B?RTNWbHVnblRJZWl0d0FBbFc2RklMMnRQTjgvUC90YmZMTDJlOEhvTHljZDdZ?=
 =?utf-8?B?OFhNbHIyVk1tYjMwbXVtNGV5WWFWa20xKzdUR1ZqTWNFaU5CTEFxbWpqdkFi?=
 =?utf-8?B?UytuTjVCUDlNS001U2VOY0FSZTRsVGd6V2hleXVQWkZrQWc2WlJRM0l1bE9m?=
 =?utf-8?B?VEg0bEpDc2Rnbi9salo2QzJLdlJoUktsVjBEeVRlUnBZaDJjMW9LWEF5QmZs?=
 =?utf-8?B?VmNlam5NUy81SGZHSVdnakFBam5GY0RxdjMxN3IyZXpJeWczWE9CUjBsY2JU?=
 =?utf-8?B?UFVnTVVjYmFLSWdTVWFTMU1hMzVya0pNQnptblA5S0wxckNEMnRVZXdOckNI?=
 =?utf-8?B?RVFXdE1PWjdOSFNUd2ZlZ3BpckZkQ1pQSUZhV2ZvY3FwM2MzWGJaS0VVOXh3?=
 =?utf-8?B?aVlJZ3l6MFZ2cCtlUWxMMTcyOHUySlFOa1NCNGlqWTRLNE9taUdvanNEOUdH?=
 =?utf-8?B?VCtQQzJoQnhaeFY1dnh0dTdVTGNhMWRxWlEzS3VNeUlvUzFyRndiNnVIMFB0?=
 =?utf-8?B?U21FOVpuSjFIRCtaWm40RWxSNU1uSTFJbjFuc0tlM1RFa2p6U1lKbVR4anlh?=
 =?utf-8?B?UUx1cklCT3ZuV3FYd3I2bDBjK2FxNGdwR2ZPYWlkMmVZT2REemZsZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cfe02e4-db3a-4747-4432-08df59fe553e
X-MS-Exchange-CrossTenant-AuthSource: AT6PR12MB254817.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:21:39.8099
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 62eVPFXuhEhaQcq07f0Gy5HrhaWMSkFymMwftUiwCADHBFeILA6/QkoRzEvynHGqPByKd9XqMZQ+YUHgIx9xyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7350


On 14/12/2026 17:02, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
>
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.


|The issue was found by testing of nested devlink rate groups on mlx5. 
It was triggered by disabling SRIOV while nested rate groups with a 
vport attached were still configured: echo 2 > 
/sys/class/net/eth2/device/sriov_numvfs devlink dev eswitch set 
pci/0000:08:00.0 mode switchdev devlink port function rate add 
pci/0000:08:00.0/Group_1 devlink port function rate add 
pci/0000:08:00.0/Group_1_1 tx_max 30mbit devlink port function rate set 
pci/0000:08:00.0/Group_1 parent Group_1_1 devlink port function rate set 
pci/0000:08:00.0/1 parent Group_1 echo 0 > 
/sys/class/pci_bus/0000:08/device/0000:08:00.0/sriov_numvfs The teardown 
then fails with: mlx5_core 0000:08:00.0: E-Switch: Unload vfs: 
mode(OFFLOADS), nvfs(2), necvfs(0), active vports(2) mlx5_core 
0000:08:00.0: mlx5_cmd_out_err:822:(pid 31462): 
DESTROY_SCHEDULING_ELEMENT(0x783) op_mod(0x0) failed, status bad 
resource state(0x9), syndrome (0x49274), err(-22) mlx5_core 
0000:08:00.0: E-Switch: E-Switch destroy vports TSAR scheduling element 
failed (err=-22) mlx5_core 0000:08:00.0: mlx5_cmd_out_err:822:(pid 
31462): DESTROY_SCHEDULING_ELEMENT(0x783) op_mod(0x0) failed, status bad 
resource state(0x9), syndrome (0x49274), err(-22) mlx5_core 
0000:08:00.0: E-Switch: E-Switch destroy scheduling element failed 
(err=-22) The failure comes from how devl_rate_nodes_destroy() walks the 
rate objects. Here, vport 1 is a child of Group_1, which is a child of 
Group_1_1. Unsetting the parent of Group_1 fails, because it still has a 
child (vport 1) and mlx5 does not support moving a group that has 
children. The function ignores the error and goes on to delete the 
nodes, so the firmware is asked to destroy Group_1_1 while Group_1 is 
still attached to it and rejects it. Thanks, Carolina|


