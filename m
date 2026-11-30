Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057172;
	b=qzQj+LcSBCSKunc6YnhsIvV6RjI56Sm3V1LUYJUtFAGRMubKj5HJcHDoJhIUfdX0PHvZ
	 CCq3kMz/r0zLuEw/UvEjJYzBHI6xUKYhVqjTP5RaTk6gedZdgiqyq2hcsSYTTVW1dHezb
	 PwZKtmG+Iyb+xplzkpld25m8lZ6IGCClVtLs+KbSmf0d9cU7UvOw3PjjZRNYTj6RQ+9my
	 ZeXbt66mkQRIFAkL/RtVBTPqGWn5oUwItpW5PxbXZ1Hhohv44kOT/9lEVoL+xC8+z8mIt
	 2WH36dKha8bbEzqMk/L8AQ44OMF8yDegiUrVjQ5sidsSpOYzWCSwpnAOjA1gWHsktnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057172;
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
	bh=pPul9OaUIHjOX+4jiZfI+svYOTws9cWRfBm6nmmKftw=;
	b=jLK/NNjcg1E/nYHK9KLYgHGKAHPa/6kTPDnDLXuKLlw9cf6v9vxqyW1zW1O8yHFtwvtz
	 n7q+YTm+PK+b4r7x4onJIFXlXaYXDfbB30cB7EldnooOan3lAtc7QzHg9M2JSHJahEIC/
	 JmsEFT+KOVS0To9i5fzdpdZGkXHUekEFe/asxVUAHecPe0C8Mx/+5MH+0ZBT2bo320S6l
	 ptHBDrJ6ZzwedZ7vWDW13LGBpszWJbZp5t6mV30WtIGujYCGZOUVsk1mPoFY8j6EnOzyR
	 OSjZdtfHJE3dh9nUQVoBjspsEXDuvuY0etqCFQh81QqGL8nihRIx+Q0B7u9Key0OJSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C9huUa5e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.50
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011050.outbound.protection.outlook.com [52.101.62.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E4B606A32C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E4B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C9huUa5e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vZtd+fbESnPuJYOOHWDbOdVlXn7t1WVa8y2tym/FqdqJz7B5I+Gz6uPiT4S84PfLQ0FkXPePO4e+bhselE0vV2cFI+rEvxtN6xFaQq08PebqDcZ44ld3reTi0zHSQ/CgVaBnhiniy1eHyLM31MPq0uNUWUClj2NUxJg8qEKZ/9J21tJpbzhd63SBn0r27yBRHtCSQekabwUohlbTRPEMUhnPts2q4Z9PgTCVFTvGAHuHOlnm+FvnYJ9vZkH/tvK0fkfSGpZ3jKPD2m4Y/hb51vWvsZTMUsVuTmtG4sU7iiNYdgt6DsfdQOsSyrMm49TgRFV/LiSr7h1m4Q8k3TXXIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pPul9OaUIHjOX+4jiZfI+svYOTws9cWRfBm6nmmKftw=;
 b=lKR6Jf/up+zkUR5PfbvLkwsJtJyiav/+rPMGwMFM5+FdYuqVydrMgnrowGtjs8EKdvdbqwMBpRD/OZXvtn61XkcsARtxZPdj19BGoOmCga6kXAvEyo4A1R53BN+e6priUK8/hHIOA+rr1zs0KruNsW1NaVoix+P5v7sFUtCRWw53oM72CoZSNveMlxSYKPpe79ESPJrp9puHEfWZd1yxUY8PGOfBC6FYhMyvMDCx6ZpKPt95pb+ulRty100dZzX6GcUPziOhiT3pwN4w6FDxoIQkfEpALJ37hoZLuqjk5bR3H/GpdVPrSSt0KHBb0ulR/hE0fLDCddfL4DKUZ/vNOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pPul9OaUIHjOX+4jiZfI+svYOTws9cWRfBm6nmmKftw=;
 b=C9huUa5eYRnJokxkNPic+A+HtAhX59RiZSzHrbtQ3PEd1Rtjd8gdVZBp/Ut9w3WnrUaf0BScJXzK0KetEA1/W8B0gj/QqVO1YIE8ZzcyZP2AKTeIarK4nmvUuP5YPVlD4c50xp+1kz+auwe2UzLhbF8vf4Bj+pZ6KkZz0kKgkSM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5389.namprd12.prod.outlook.com (2603:10b6:5:39e::8) by
 DS7PR12MB8230.namprd12.prod.outlook.com (2603:10b6:8:ed::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Mon, 30 Nov 2026 16:46:07 +0000
Received: from DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e]) by DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:46:07 +0000
Message-ID: <6ecc4d9a-71c1-4a3b-b44b-90dd18bf7e0f@amd.com>
Date: Mon, 30 Nov 2026 08:46:05 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 4/6] ionic: map the FEC type through a helper
 in ionic_get_fecparam()
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 Brett Creeley <brett.creeley@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shannon Nelson <sln@onemain.com>
Cc: netdev@vger.kernel.org, Simon Horman <horms@kernel.org>,
 "Nikhil P. Rao" <nikhil.rao@amd.com>, Eric Joyner <eric.joyner@amd.com>,
 Breno Leitao <leitao@debian.org>,
 Arun Kumar Prakash <ArunKumar.Prakash@amd.com>
References: <20261125-ionic-get-fec-stats-v6-0-1ab49c729c00@amd.com>
 <20261125-ionic-get-fec-stats-v6-4-1ab49c729c00@amd.com>
 <6c1ae0e9-f03b-47d6-b8c7-0e4b2ba225f9@linux.dev>
Content-Language: en-US
From: "Creeley, Brett" <bcreeley@amd.com>
In-Reply-To: <6c1ae0e9-f03b-47d6-b8c7-0e4b2ba225f9@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0130.namprd04.prod.outlook.com
 (2603:10b6:303:84::15) To DM4PR12MB5389.namprd12.prod.outlook.com
 (2603:10b6:5:39e::8)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5389:EE_|DS7PR12MB8230:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c79e353-8123-42f2-603d-08df4f016e4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	VTrnJovK4w7JEDy4O0lEw54VzSjUltyP5ybuYIhRMEzseKi4ncGnmHVoioEtQknI9Wak4TNQZz+FyodR29TjSNw5G8vuztwq9no1gzczrdrNvh4M6Pah5gjMY/xFVBmpxLa+pb1R1Gjk+PfQyraepY1UIjhfyz5hNn0JKsv5fCG955vVDTY+qzDIdHMCERe26t0xCZloAD//qogcgNEVglcKuFqn3JV7FEDjhPSCC/nJ9pdUSfmAtQ7IZ67cY2E6i2h5uwb3BlyTNr2YVyphQ0RDuHAE4lUSOnbwKFslrj5jZCrcJ6tpbFKDRFL/2/JRQ9PRhIjNZZ2QP5sKXrdvT8lF3JovVM0mdD4o0l71zj6I/QuFRqP7URpEq0lgctN0pxYOwfycL5Q2qX5FRZStyVlYJbDteHzP/NevOTpiJVyE1iKF5p4TVUuzSxAiw4fexwrK/OBPq9Id+x/uf+Evymu25P+GLm/KkMwEecrmuj8B+4tqnm0fbnfOUR0satKdF7ECKodxwJAWzBJ8QcJ7l1MSJqcaZQbnCQpwkCxMqT2I2ctvMgWeQj0R5AUnOfqD2/6Lt8te8nHFpxt6fj26SEXN2NZ6l+Toj32WVIp5yWypo19VCQltIL8ly4u39SGHT0qMa2ysxtHwR8dXO3qogobso8VZRSUtFFd6uLUrkCE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5389.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021135927099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QmtZVGFHODlxM2habndwZm55S1B4UXBiaG5IMkYvODlXVWNaWXlBSGJEd0V4?=
 =?utf-8?B?M2xLT1pNVHdNTVFZNUFiUnhORUZvT0xxYnN5S3g1anJ4eDJKOFZEUXI2QmZ4?=
 =?utf-8?B?bVMwL1Nnd2dSUGNmcmttT2d3UnV4Ty8xNHNKSFJ0YUx6WEYrMDV6RDVhKzJ6?=
 =?utf-8?B?NWZnbGdXbW9YVmRuZVZSM3hCb2RzRFpvUTVuT1B1K0hmQzcwUWx3eXI4c2F6?=
 =?utf-8?B?M2hBZ1NqQU5EeHhKMS9qNWVIU3duYSs4TjE2WmxCclAzR2lKMzlSVmJYMzJz?=
 =?utf-8?B?SE5VZ0JJTVV0enIvTndhcjI5aFFGQlUvWHZyUW9COWZqMzlnRlljQkNDdU9R?=
 =?utf-8?B?bGNPaTZ3b21CM1Foa2ZWbUs4Vno0MVN4WTIrTGJGT045d1hPQUw2TzN0VHBQ?=
 =?utf-8?B?NS9mK1ZveWlXQnl3VVNvcUQ4cFVzNitWVEtYbUNxUGgwT0s5SVU1a3ZrT05m?=
 =?utf-8?B?NUpaaGE3MUFSakpqYnEyS2kxbjE5RUdWUnhaV3h2T3lrbW5NOGNHUGwweW1y?=
 =?utf-8?B?OGpEMS81VEZ4a051NmxFZHpzTElkcjQ2UkZscU9QcFh0M1V0aEpEUmd5aWxP?=
 =?utf-8?B?clNxVlBGT0g5S3ZBdTFHZVBUVm5ZNzBIbUpYRkhMd3ZsNi9oWHAyM1VOcGRk?=
 =?utf-8?B?UWRJbXE5Nm1CKzJiUVZrS2laSzltbVV6ek1QL3FZSitoakVsSXVZYW52em5E?=
 =?utf-8?B?L2Jvb1RwdEdVb1NJbkQ0OTlGZWtOdmRieFd2aDdtVHVham9RRlM2WHR6UVlz?=
 =?utf-8?B?dE5CZHkrWHpMcFYrKzA0ZUhpbzNyZHZ4bE1xRm4vTDByaGY4T2RkdHFnME1h?=
 =?utf-8?B?bHJPb0R3Yjh2S0ZLMyt6OXFmNURYNVRRNm0vNnByUlRBTlBXdjNtYmFzNjhX?=
 =?utf-8?B?UXdEMFNZZ3hTa3VMckc4a09zczdYM2U4M2pnTlVBTnU2anA5NzNQeGZiZDJx?=
 =?utf-8?B?RjBNUy9zRVBod0hiWnBsbE52MmVHMkRwWGVkUEpKTTlWM0tMR0dFMDB6Rjgw?=
 =?utf-8?B?Mmx5dHR3VU80YjBMYmNCTDI3RzI5aEhjS2hjUHVUK1djZGlZY0p1d1pJL1JD?=
 =?utf-8?B?UmdVdnlqbjc3ZXdZSkVOSjhMVHZQMU8zVTg1QXlha3k5TXB4dlNoc2dvYmp1?=
 =?utf-8?B?Y08wUFBSVEdud0JXczl3dUN6QnF3SjcvZGJkalVkUmlId1czZGNVL3JROHV3?=
 =?utf-8?B?ZEI4NkZGUTVuWE5SWlJqeWI1b3Q1THdBNitBR1JVT1YvenRCVDQ1dkVsamE1?=
 =?utf-8?B?a1laNmw1eHZWaUIxZThqZ0gvS0JJOUdjRDZwTThuRVgramRYUGhtais4Yyts?=
 =?utf-8?B?b1ZLc2N1cCsxOHJPNHU1QUNZTDlhRkkreHA5VkhXMEV6RExKNlFqemdPUW5a?=
 =?utf-8?B?N0I5SnZxMlEyRld1eTlkR2NRZWRRMTlVSXh1dVZ3V3daa2ZVYWFEWFpjdUln?=
 =?utf-8?B?eTVSdSttVlplZ0Z5bHRudmFhQ09BY3pXZ3M2ditiSWhSdWhYdWVPbTRxeWky?=
 =?utf-8?B?M0Y3ZytCRmNSdndNczh3em45R2FkOUVUYi90QUVBaWp5RDdkVlBNb2lmYkZ1?=
 =?utf-8?B?dHVHajB4T2Z3Tmx4eTIzOGc5VFJpWlp3KzV5Z2p6VWFuTEYwWE5iL3VldGlO?=
 =?utf-8?B?cHZvdnRQUVR5UE01L0JNOUdKN0dBemFlWnRTUjdjK0ttK1N4ellLbVBLTHV0?=
 =?utf-8?B?aGZ5cU83QzJHaHpqWDlCT0oyNllzdGgyNDRrMlk3ZGFEb1Y5ZUNsOFMyd1hp?=
 =?utf-8?B?b2J1U1N4ZkNhSkFENkhBa1M4RU1kUWFtKy9UTEJpcFQvTkZvNEthLzNSa2p4?=
 =?utf-8?B?cE01VkV2OXBQZ0ljWE1LeHYzU0VEV1ArZUVML1NneEhXUWJ3ZnJpbmFpc0Fa?=
 =?utf-8?B?OUpsOE5sSFk3dXhIK3FJb2FmZEN3NWQrZEJNVVQxRldlZlZNR01nMEVndGFZ?=
 =?utf-8?B?bVlUcFlETGpWUUJKT3VsUVZER3RSVGhjbUk5YTRuSEhjQkZUZVNvMHhNWWlD?=
 =?utf-8?B?cGNLclBSME01bWFFdXdMS1FWZGRsMjhrR0dwa3YrdExKSDlQNG9tY3Zibitp?=
 =?utf-8?B?Zmh6TzdaNUJQUjBDUm9EeFdEN0Vwek00SU9CR1J4S0gwbmt1dTJBTFBHWnRz?=
 =?utf-8?B?RGxhWi9peENzV1pxS3RMRUNtZzRneVRONGJvNHpzV2tTdjQwU05nL054RC9B?=
 =?utf-8?B?eE8wb1pHVnN1RDF4WUpPcjJCZDM0bFd6bnVjbzkyMThpTVJkeTVRSTRBd3Vq?=
 =?utf-8?B?L1FaVVJXOXg0WktYeWRrb1NmT3pKeEw0Z1pud3RkcU9YRDFXVDVUaXZkenUr?=
 =?utf-8?Q?kv/HU4a4lg9XptOkyw?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c79e353-8123-42f2-603d-08df4f016e4b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5389.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:46:07.6196
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9GOpy3R2m4HHc1c2U4FgtlgoTi7hPwkuKCY4HPKpgkWWbNuLguvE2xlbK/zjqA9TwLB2k3rmcHx+JRH8xnk3jA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8230



On 11/28/2026 5:26 AM, Vadim Fedorenko wrote:
> Caution: This message originated from an External Source. Use proper 
> caution when opening attachments, clicking links, or responding.
>
>
> On 25/11/2026 23:22, Brett Creeley wrote:
>> From: "Nikhil P. Rao" <nikhil.rao@amd.com>
>>
>> ionic_get_fecparam() maps config.fec_type onto the ethtool FEC values
>> with a switch that assigns both fec->active_fec and fec->fec in each
>> arm.  A later patch gives the two fields distinct sources, which would
>> mean duplicating the switch.
>>
>> Move the mapping into ionic_fec_type_to_ethtool() and call it once per
>> field.  Read config.fec_type once, as the switch did, so the two fields
>> cannot be filled from different values while firmware rewrites
>> port_info.
>>
>> No functional change.
>>
>> Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
>> Signed-off-by: Eric Joyner <eric.joyner@amd.com>
>> Signed-off-by: Brett Creeley <brett.creeley@amd.com>
>> ---
>>   .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 36 
>> +++++++++++++---------
>>   1 file changed, 22 insertions(+), 14 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c 
>> b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
>> index e7262a842eda..312cd3e5e404 100644
>> --- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
>> +++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
>> @@ -424,25 +424,33 @@ static int ionic_set_pauseparam(struct 
>> net_device *netdev,
>>       return 0;
>>   }
>>
>> -static int ionic_get_fecparam(struct net_device *netdev,
>> -                           struct ethtool_fecparam *fec)
>> +static u32 ionic_fec_type_to_ethtool(u8 fec_type)
>>   {
>> -     struct ionic_lif *lif = netdev_priv(netdev);
>> -
>> -     switch (lif->ionic->idev.port_info->config.fec_type) {
>> +     switch (fec_type) {
>>       case IONIC_PORT_FEC_TYPE_NONE:
>> -             fec->active_fec = ETHTOOL_FEC_OFF;
>> -             fec->fec = ETHTOOL_FEC_OFF;
>> -             break;
>> +             return ETHTOOL_FEC_OFF;
>>       case IONIC_PORT_FEC_TYPE_RS:
>> -             fec->active_fec = ETHTOOL_FEC_RS;
>> -             fec->fec = ETHTOOL_FEC_RS;
>> -             break;
>> +             return ETHTOOL_FEC_RS;
>>       case IONIC_PORT_FEC_TYPE_FC:
>> -             fec->active_fec = ETHTOOL_FEC_BASER;
>> -             fec->fec = ETHTOOL_FEC_BASER;
>> -             break;
>> +             return ETHTOOL_FEC_BASER;
>> +     default:
>> +             return 0;
>>       }
>> +}
>
> this added helper can also be used in ionic_get_link_ksettings().
> no need to respin for this change, but just a possible follow-up

There are still some Sashiko complaints. If they are valid we will roll 
this change in as well.

Thanks for the review.

Brett
>
>> +
>> +static int ionic_get_fecparam(struct net_device *netdev,
>> +                           struct ethtool_fecparam *fec)
>> +{
>> +     struct ionic_port_info *port_info;
>> +     struct ionic_lif *lif;
>> +     u8 config_fec_type;
>> +
>> +     lif = netdev_priv(netdev);
>> +     port_info = lif->ionic->idev.port_info;
>> +     config_fec_type = port_info->config.fec_type;
>> +
>> +     fec->active_fec = ionic_fec_type_to_ethtool(config_fec_type);
>> +     fec->fec = ionic_fec_type_to_ethtool(config_fec_type);
>>
>>       return 0;
>>   }
>>
>
> Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
>

