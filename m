Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797526831;
	b=mHe/FWWXXsyJJfRn24NGQTFSs2FxBTnio0a7CQ/BF57Dsx7SHWRHRdINCA0HqwRhNqP6
	 8Ze9MsC0JdWQ5Eimg+8MY3o4F3EfoAADHY7uj2iGpZVEIRkAHCNoGGK237paihJQb07ZP
	 fG2ZUjZ9QOzsYrjmqZmZbCgqW1OjFviCa/lE/TTVlTknYVavht6f5Wm77T99du5SJrVMZ
	 4oMOKWrlz/OVuBrVggvru/wXFyvTX3CrpCZAavc2k4HOxwtZPb6EJYIH9UXppPTV/ZTHr
	 JUf25nx/r+9/WteR0U0/6kzITK7IcxrpbMlrmy4otgE4u4Qc3JS1RNdFWxM8tWwPtag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526831;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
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
	bh=BIAqGyDvWD8rEVQ9bEyv1z5zRRaskzFwUuneFr0bXVc=;
	b=QET1hH8NlJTxCeca7GxWtcbmD4JMPpxVd4UT6nfgvUlv6ndk5w4oxxsZmNY/CE8m3BY3
	 EnQUkDss9lkTykQleMpE6zedfyGFgmpRExQWHQNKyFSYmRlo1Rje8qzoZ57hK+1zcd4oT
	 KWU1lM4cNnlVV59Ev5ZqPHMwjHhhOxV+3S9eewf5mF3zf9yqy2Z/w7fkvJiTCGDOEDquo
	 NUvN/gx6bQrbqg7fUAe14rvnUiqkW36qsI9uBG99o3adi4qL4vLZta5DBiHYk7QteADmT
	 hat1uEqs8oq4PL1Ns/HX7LD1Du7YnNMBE5tErp6uzyv37dXvt4sKWk4LruXq123415w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=udrorj7R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.13
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010013.outbound.protection.outlook.com [52.101.61.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B5D606EDFD
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B5D606EDFD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=udrorj7R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TleZbxd1zfsqa75JerOhDV/rLqwwcygau0b/Njd6PU6bTNuIA1sbp1YxNoOpQKF7u0yvrMmkMrwaV6Us8ikqH2WrXRNLlLE1IuE5028bZm1vI7a72kcr5ISnwjOeWx6tw9v6BL3tuVvEBVk6KVuw4KpCCIuaUqkjXDv2O6bPrC4R5+v78i4wzOA5unoPT9/jhM4k+v3r67VHD1y4nvq0GK52qQADpvB1lSiQ4tolv1x1wolSRK3uh2u0zgrjje+nWng4JO9NrVsWfyYqVPKkBEin4d3BmArMxQHkl5fpdN0SP9gIj6fErJhkZna6zVual7vh+vO9uwRFaAbUdGoJHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BIAqGyDvWD8rEVQ9bEyv1z5zRRaskzFwUuneFr0bXVc=;
 b=YhAwldBhhO9k5djktQTyUdeVEKIqtpkKjhdD4glLLtjiSTZS+beboEBogt2qz8LqxejKvG8JhROuj9ortwKITz+v2BvkE/7QVbxKxUZuiZ6foyUA5j31rzKn4np8GHAGWN0iQ4YBerklayqhNGK9xJy3Yf/BHRhDH20PY4SjUw+sj/KVnejNECp9ypQ0byxoe4ybfordQobw5PYjVKpM1IQV3EabhZ+jsTsSSLPu1pSWtnChmf8UO/doLrNQQBc9BLsYSXjxObpkG/GGAVfjCsER1mxdgGoQaGeznX7PY8Sr8XylO3iopoEmaSiBIeuWz76Qdvc4CB0p2G86eRG1yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BIAqGyDvWD8rEVQ9bEyv1z5zRRaskzFwUuneFr0bXVc=;
 b=udrorj7RXOb2W27UJGRcLMwZuwrbgzJ4QoGljjnPEL4difWGquavoUs3uV7ZLLl/4iSReeXojTXyU4JRKa4nI4/bNwZ+EaWDa+DpSspKMDYknQuV3k3pdxdCrujGBpiwPEGzUbKDz79M6HXFmHZoxpJ23AXWxC9EQCDAWNYNczM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5389.namprd12.prod.outlook.com (2603:10b6:5:39e::8) by
 SJ1PR12MB6124.namprd12.prod.outlook.com (2603:10b6:a03:459::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 17:00:26 +0000
Received: from DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e]) by DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e%7]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 17:00:25 +0000
Message-ID: <959843e4-b3c5-46c8-9de8-aee7f6b636be@amd.com>
Date: Thu, 17 Dec 2026 09:00:23 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ionic: clean up NAPI for hardware timestamp queues
To: Guanxin Li <202635561@mail.sdu.edu.cn>,
 Brett Creeley <brett.creeley@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shannon Nelson <sln@onemain.com>, Allen Hubbe <allenbh@pensando.io>,
 netdev@vger.kernel.org
References: <20261213103217.2087141-1-202635561@mail.sdu.edu.cn>
Content-Language: en-US
From: "Creeley, Brett" <bcreeley@amd.com>
In-Reply-To: <20261213103217.2087141-1-202635561@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0178.namprd03.prod.outlook.com
 (2603:10b6:a03:338::33) To DM4PR12MB5389.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5389:EE_|SJ1PR12MB6124:EE_
X-MS-Office365-Filtering-Correlation-Id: ffafc2e2-5f05-49e5-5faa-08df5c5f3ed4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261021121427099003|261026121527099003|261021135927099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|921020|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Osr2P9jMgGzXRpazWqXOq9edlBpfZGhjHjL6TkWKfdddDKUVv7lFCeustGCc1VTV8bDMrhmf7soSkkRz56C578J//12U3hwtPgpjB3Hq+UUL9XXmR7EyiZ7TGdpx4ho4V67+DWlmIWOzJK9h9T4byqWCc2mNzX8zmDOE729zFjJHtfGzfIn3Kg2Lc3fUOjkn8emQvrt+QRZ1w+bYSKqhCRwaAUfds21OQgAvFAZ22XA3ZxI0JLvEzsGDlfbsgqNuDZkXnX4830MkpA02tAYcJuY3YtzZVKrWLYwivaDKfiHZ/5UISCV73eKJ1AiVFkGnAIGrIwks05sW0GGz6YMgVC9wyGShJI3nvuhVAgbF9lS1F0MdaBsWWx0AaSeNB1Pet4SGtMgdMl6W6ZsPS8U/y7Q4k7DM1qVl6izjjMOZuPcgMfOxsEhmjgCc8wdb4fnS9AtYlp+0U8wsGTLVn4C75/LJWZnRGz2xyuhOLGH5fWbyeJBLKsih7VWRwXThsceRfMkw8FgSOfJrnEO2FWLIIH2bCu5mMxEkud9mRx5svuGAq0kAL+PWCe5Y+zHH8YrIGwklTC/eb7n5AQp/hN5PAsM7uL1lB1BmSnkMrSfYdB1T2mFm+FROdGSN+uYp4vbWb9Hs4rBfPRDewakrtEGOOW9F7VvrGBFfEiXi/970qcEzYdZLuKxZ4CVxxapT0GUFEOLll5qmMOpgdDDwpRKldA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5389.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261021121427099003)(261026121527099003)(261021135927099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VkMvc00xT2xJbUg3S1Z4dVFvRVcxWUJIdnArK01wU1YvL1FPeE4yWUx0cGdH?=
 =?utf-8?B?S25pN3NNRzU1eFRiTEpyV2h5TFBWdHNJNitjclZ4Vmd0M1ZPK05ZbjRHWCtY?=
 =?utf-8?B?T0dPdlFUZUxrMUtZdHE2YTlxK1pVSkN2aE1GYXNPTnM3SUJBWDk5Q3lGYzI1?=
 =?utf-8?B?eUsxSDExZFRialcyU1lPVXg5SG5uSm5ZL29kK1M4Y0tISHd0QkRLbDVBVmhD?=
 =?utf-8?B?b0pFeFo0VmVRQmVzam5tK1RwMkRSUmxnb05idEdsQmRzdk1neFBZNTlvOFpm?=
 =?utf-8?B?Rkc3NHBPMWExK3FBbmNHYnRxSW1hMityVWd4cWZiRkpEK2hUZmVqU0dWQ0t3?=
 =?utf-8?B?RlJ1TWsza1hvdFB4ZjAwL0NGaThHYjl0aGtVRVEvd0ppQ2MzRmN6M2FLVzlJ?=
 =?utf-8?B?L2U5V09BaGhGd0QzWHRkaFQyMVEyMUNCeGlHMUYrQlJjNzBYaFluWnZlb0Nv?=
 =?utf-8?B?Vi9TekZ0Z2J2Qm5GdnJvVGhwRDZYdlJTNkZlSis5YllqL1RYY1NINktjelZz?=
 =?utf-8?B?UklQTnJNNTBNK0t3eEdWdE5UT0hhWWxDak0zcTFsUFU0UTltYnZiU0VMZmJo?=
 =?utf-8?B?aTNIQlo5bW9RS1gramdRckJQWlpITURYYXRjSGFIMEUxTndsS1lhNHFWeEFW?=
 =?utf-8?B?R1I0MDhmMHZ2UDhEL3praTVndlZrdkZlalQxUXA2VjV6LzlVWmo2S2ZOd1Fv?=
 =?utf-8?B?eVFVdGhxVTNNZXBqUWt4OGlyeEI1RDI1T0NKd25rTDhOSStUWlE1VjhCZHVw?=
 =?utf-8?B?aTE3L0ZrRGU5b3AvYnFuZ2xNc2xmdXd1Zm5RWDFJaEk4THhsMDZnOGFqRlhJ?=
 =?utf-8?B?N2I4b3E2RXNUQmIyS3ZJTFlscWdYTnlwYmtMZmZRcW5JUk81K3hNRzVFNCtI?=
 =?utf-8?B?WFU2RzhMc2Z3KzFmU2NrclEwNjZ0OUVnZjZjcStCbVFDS21YZ2N0L0lvNWJw?=
 =?utf-8?B?cnlVcis2LzFrRGgxeG9zZ2lreksxM0E2Y05IZURLRGszS1k4QUJYRnEyVjI0?=
 =?utf-8?B?NXpJNXVQakNMeDdPZXNPQVovMWo4UGNaVG8rd1JhWlVhSjlKZEszRU9Id3I0?=
 =?utf-8?B?bjF3N0lNQkkvWnFhTkpsNjdSa1ZQVCtvbll4ZHVoM29sYk1ZSzBOVjlwYjJw?=
 =?utf-8?B?azdPSnN5cU5udUF4T2l5Ykx2VkJkMXA3T2lnTlB2SkVmbm5jUmQwbW9DL2Ri?=
 =?utf-8?B?SEhNQUZJTUYxdGU0NkhJa0ZRVEVXOHlma2NuYStJMzI0N3ZweC9vQ0pjZGJT?=
 =?utf-8?B?OTZBcDM2b1ZSeXhRYU9wRXMwZExMZHhwZmJuVEk1aW02TUpNaWRWSzZ6UjlZ?=
 =?utf-8?B?VWJVTnhSUStyc0JMaGlMc2IydFBGRENzZmlxS29WRFhsYlAwcjFQc1BWaVNq?=
 =?utf-8?B?NnFOcXM3bmZlMUtjbnhvalo0WnNyakxUWklaRXRiWnMrUTFQVVlCeFE5bVBs?=
 =?utf-8?B?bFJLV1RHTUs3WHRzaStjaWFHdXRyUEp2bjNxMzhWSlJTYW9EV0l3SGNhanIx?=
 =?utf-8?B?Vng3c3BYSlRmWlRYMGpCWktoQWtIWHloSm9JNlY1bUpmUFd0NEs1L1h1dHNp?=
 =?utf-8?B?NGRtZ1ViTmVwdTJycTdMQzJ5a2hjT0J0TXArSlhSOWgrVCtwTGZLV0FmSGJN?=
 =?utf-8?B?UXEvTE16VWVRaEYvUDVSdGo5VXFaVE1xSGFjUDIzWEZSM3c5Qnd1cEN3c3Rx?=
 =?utf-8?B?TDlVVUlOYVpLeUFuSWZkbm9iY21pSDRhVGMxRndXSE9nZ2JxNUhhcUFZdUR3?=
 =?utf-8?B?MFgwMW1PdU5vbzhScHNZbE1HNm5UZWduVTJxY0pLeXBHZTRyckRKcnZGNFhF?=
 =?utf-8?B?dnlRVFVtV24rcW9VTVFHbnpzTU1DMmtxajEzY1hYdTRaMG9QejlINC9QOSt6?=
 =?utf-8?B?SWRzREhXMmR5cmdGMmpWQk1ab3NFZzhvUThCY2NUdzQ1SlZYOUVRdmlocUYy?=
 =?utf-8?B?Mkc5SW9zZkxnSWZSNWNWdkk2TmEyYnk2a0RrTXNyRXdSMmhkakk3WjZ2TkpO?=
 =?utf-8?B?c1RnbVY0d0ZZcElHNkFNdW1sNjFRVGZXQjhUZnhXbVN1ZldwMDQ4TnBJbDgw?=
 =?utf-8?B?d3RGRkxoSE10K3ZsaE5nUTFWRVVmQnd0cy95YTlodFpuVnkrSjdQUHdlZGRL?=
 =?utf-8?B?S083QUZQTHZ3NlV1S0taOERhV1lvQVBwYXVwckQyQUV6aG1RV2JxSTRiVXNx?=
 =?utf-8?B?dlpZek9sZ3YzcFAyc3l5YlhzZFc2V0NzWEFpQ1VSYVpySlhRQ25Ya0N0VzB0?=
 =?utf-8?B?Z0JTQmUzR0RHQzU0ZFZoRVMvbUZjTDVmMHFSYTZJY21VbWV2YUNxTFhmM2Jo?=
 =?utf-8?Q?GpNcCMeMZmH4ePdz8Y?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffafc2e2-5f05-49e5-5faa-08df5c5f3ed4
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5389.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:00:25.7535
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AV7BUh1/Huo8wtl9jcTV9+wGsttVJK1mPVFMkw36egXluBNrcM3IBsWdWgdIFIcT2/0yBArC+3O82rBQCb7HCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6124



On 12/13/2026 2:32 AM, Guanxin Li wrote:
> [You don't often get email from 202635561@mail.sdu.edu.cn. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> Hardware timestamp queues share the admin queue interrupt. The timestamp
> RX queue registers a NAPI instance, as does the timestamp TX queue in
> split-interrupt mode. If ionic_qcq_enable() fails, ionic_lif_qcq_deinit()
> skips NAPI deletion because the queue lacks IONIC_QCQ_F_INTR. The error
> path then frees the queue while its embedded NAPI is still on the device
> list. With threaded NAPI, its thread can also outlive the queue.
>
> Check NAPI_STATE_LISTED before deleting the NAPI instance. This covers
> both timestamp queues and skips the TX instance in combined mode, where
> it was never added. Keep interrupt masking conditional on IRQ ownership.
>
> Fixes: f0790bcd3606 ("ionic: set up hw timestamp queues")
> Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
> ---
>   drivers/net/ethernet/pensando/ionic/ionic_lif.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_lif.c b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
> index 339a3c4c5b43..8e75de33f2d1 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_lif.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
> @@ -393,11 +393,12 @@ static void ionic_lif_qcq_deinit(struct ionic_lif *lif, struct ionic_qcq *qcq)
>                  return;
>
>          ionic_unregister_rxq_info(&qcq->q);
> -       if (qcq->flags & IONIC_QCQ_F_INTR) {
> +       if (qcq->flags & IONIC_QCQ_F_INTR)
>                  ionic_intr_mask(idev->intr_ctrl, qcq->intr.index,
>                                  IONIC_INTR_MASK_SET);
> +
> +       if (test_bit(NAPI_STATE_LISTED, &qcq->napi.state))
>                  netif_napi_del(&qcq->napi);
> -       }
Hi,

We are working on a fix for this locally and will push some changes 
upstream soon.

I was concerned about accessing napi state like this and Sashiko agrees 
in its latest response.

I am going to NACK this patch as we will have a proper fix soon.

Thanks for finding the issue.

Brett
>          qcq->flags &= ~IONIC_QCQ_F_INITED;
>   }
> --
> 2.43.0
>

