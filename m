Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436583;
	b=tsJ5/2OKqIzQ/QJj9xn67X5DjRNqt24IBJAL/1WJf1lNTbRkTtSDlvERq74TY0ZZJKkZ
	 J/wvlvxD0zi8jz4Yh2fnxDt5BKNm7QidABI6z8ZIoVYtZvqgqZCFJZ/Mjv2/20JyXQuIF
	 RSbKC1ARkQkOPUniVFzaHeq4ME2eR4cBXAT0duABSahazH4iVSoMj4/Wkvsd0W5H8H/KN
	 k0lzjSTNahkLSrxUgRzPIOsqRsfLs60bplmL3sZ99QFKWh2DhLgpVXWf1oUCZXCV0kJ0D
	 nuDT8QbTIf74joWgf2JEK7I+ukjreUU/W5u3kAdmCjFmYomNnGe+yVXEEDgTepWixNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436583;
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
	bh=n8KXoKd29i5JyWLA+hmQaUM4sDGlIbxIYqb4IM62u6M=;
	b=CtV/R9NkoCX/Q/wZCHYQVe+18cMsOa91nSCOd2QjTWHVVh5iLad0efUFPEAA1AWMdhya
	 cSLemf2quTNcUL1S0I+jYbyw6DrHcynQa6oQuk3Jzwp0ydM6Y8oS6lZrDojNxc+I1EiCQ
	 Nx5SQl9OWhG5YRKzdPU5yzD5kPn4lPT3f9AVqGbh6MRp8MZR9Dqz8hII3rzLmABZWpSPR
	 7PYFX7jy8SaIStfcJ6eMM0IJaB4xTXFxV8iasLVdhWSwPoKJ8HeRHL/BKYr0r/eabjvC8
	 Up6PBVLbGN211G1sXe6AtOmddkqZ0NgioLmiMDOjcA+XXt9BgPU91jiZ/cVAZCfkQcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EHXmygyW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.54
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010054.outbound.protection.outlook.com [52.101.46.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0AA606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E0AA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EHXmygyW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NNyhKQVj4oXZdTYP5goZux6HZhi3dL2CcKkuUWrDPGy1T6IMpWAqpX5U2ZZuyoTjIt5NeB1gz+TMJ8fCWcw9w7ruxrI1wmKseKd7393LLfcKuLOJxIa02MGlILhJ7KHR2vPH/8GJ7u/EFJxZN5JoF7iZ0stwJ1sPRkQ61kzEkZQPTp2IKquDJMxxOWlqz3jY7gXCl/0iPlVLNk962eul9GanyKOmOSh+VxMHBsqpETNZ55HwhuNutSN0tdq4i72XQIRVhwwqgI8Irc+RRwpU7oRdD1BJ9vYM42rfH88yWRHKmrh3InU4xs/N34CrpqmmdGxeq4kPkK749hBe+fid8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n8KXoKd29i5JyWLA+hmQaUM4sDGlIbxIYqb4IM62u6M=;
 b=hTL1kY/9jSBY7oT8+CSDSmTVmfTDQ7B3MJ7Pl0NhntumyyO1DUpNcvU6PIUJ566FUy5WnUxrqUn/rw/bbm2TXsyITgz5h8GHogvX6ThsXHtm7bsr1j8TfnwYMjVOKoqUyphmdMQwRF8O1jRP03QWXdI0iM5zcpfCurwPXBRDdnVBElHy52noEWAWkDgc3jjNEZ2KJDusxmct44vU2O7dT58JuXgsGs8wXQ9dG/g8y+/4+ucF8QDE8nD0f0+xwIME+bI/fJN6G3dx8XQS1Ar91wMiyj1I84HFrtyjBeHu9DTEmsdK3BREkp9+WngE9wzszJB/lWgBy8Qdhj+/xmvgzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n8KXoKd29i5JyWLA+hmQaUM4sDGlIbxIYqb4IM62u6M=;
 b=EHXmygyWstCAGPcXf/EGMqY5bWG+b9AiW6+ZauHpzbeocRgHaH45Nuu6QbdOeBVbC9nMrScRjXyl3dY599hANdDwJTgtVW5o290+sU4+eLqgu+B46yf/DwcxR3stI7YoupLZUe3vcRCFzY0+GnK0r8zJ1tc9UCcZRaQ0w33W9QM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8817.namprd12.prod.outlook.com (2603:10b6:806:347::8)
 by AT6PR12MB484643.namprd12.prod.outlook.com (2603:10b6:170:111::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 15:56:17 +0000
Received: from SN7PR12MB8817.namprd12.prod.outlook.com
 ([fe80::2315:726d:7ec3:416e]) by SN7PR12MB8817.namprd12.prod.outlook.com
 ([fe80::2315:726d:7ec3:416e%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 15:56:17 +0000
Message-ID: <065594ac-8c0d-4c6b-8922-fe1bd7b694a5@amd.com>
Date: Wed, 16 Dec 2026 15:56:12 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/2] sfc: drop siena support and remove falcon
 driver
To: Andrew Lunn <andrew@lunn.ch>, Simon Horman <horms@kernel.org>
Cc: Alex Austin <alex.austin@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-net-drivers@amd.com
References: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
 <20261216142404.GF192805@horms.kernel.org>
 <7fbfe01c-d534-4b95-bd3e-f02b072a6213@lunn.ch>
Content-Language: en-US
From: Andy Moreton <andy.moreton@amd.com>
In-Reply-To: <7fbfe01c-d534-4b95-bd3e-f02b072a6213@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0593.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:295::8) To SN7PR12MB8817.namprd12.prod.outlook.com
 (2603:10b6:806:347::8)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8817:EE_|AT6PR12MB484643:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c37b3e7-028a-410c-7720-08df5b8d1e5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|56012099006|18002099003|22082099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	O+x6qXayju/NihSrUoVFewaqHlKGD6QBAwm4aXSL9593j4wefc9rP5OJBY2GjBgyDrrsd1mMIjM7IQXYJoszeiXJbEze++uhUuGHvi6ZCfEZuiw7abPaQCKgpaf4l3mwI7jCSHXuEuyOraolpR6ljmM0CRiI2SjsV6fjZzHKYiD2Y6Li7POFlycY7YizHR3cD0k/hiFSq1gt0bf8ZCYJ7ZaAJbC4r5MPI2OPkwyUWULgf504LR8ncrVsnChoaj5nZtEBrbKg2RaZ/gbib6awmWDUg3Vx3fqQX1H9bv7JaWeujXQSZUllTfo/LQOPY74Pf0IqbF5tYjcH0c1DhgQ4i0XQaIQPOCnNI90fm9ZlK6nRjdh25dGns0ZifnnrDsepybwbpcgfS45LfexERsaMqtxN3kKhuckJeUMxKNnktozCAAw+TYQsx7D2fybsKtFWx62/EYIFyMVWUwkRrDeNxoMJryIm4KbC3m1ZI50iWnwUmQ3scHpy0mmsQ7KAyDvezKE6B24NrFWvvj1gUCkaXh+M4hyktNEoDn2RYwHiHz1vH1s93LRRA25i9c+wA9KBJnY2S9NoJ+ZQ7sbwbM6aW9sN8UvHoSajVYWd+0ZG3KgVNCcg/OE/fLmHSWWSZd0AQ9gniu+Vba80AqhusREogv31wFgzWv1nkWnMenAs0yU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8817.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SlFldTFGTVgyS3VsTDk1MWlLL1BBdXY4WkQ1VVhkOTV5V2Uzek5mc2VOMWcv?=
 =?utf-8?B?cHpOQlFYRmF2K1dCVkYyN2ZZZTdRd0hLRHpoOC9YS1IzSUwyRVlqWi8vV25x?=
 =?utf-8?B?Nm5nRFoybysxTVlmZUhldlB6dUV0dnpScmtYNGNMQlo4b2lJQTIvRGtsWitn?=
 =?utf-8?B?ak93MmgrQ3ZQREdWQ3REMjZsSjdHU2dTZXBENWpaZ3VEMnFGQmkxQWV2enpP?=
 =?utf-8?B?UGdaaWpYczVJQXdLYlJTWUJyeWwrbW40ZzNmTDlMRUVrb3Vjck9QRkV6QTF2?=
 =?utf-8?B?QzNibzhTZExsbWtnWmYyc0cwTG9EL3ptWWlWSzcrY2JkQjlrMEMwS3NGZUw3?=
 =?utf-8?B?aEhqWXMvWllDd0pqcTF6UWFiTzdEWExmZllsd1hydHY3ZklLaDVzNStIR29h?=
 =?utf-8?B?SFNFQVh3dTdqalNQUE5jVFArR01BUmYyQndtWE1uYVUrZFRTVkw0QnB2dUVi?=
 =?utf-8?B?SURNek1HVTJZUUJ0TTlBYU1vSkJrTVVUSGxpbHovN0FIczd4c1BTV28wNHIv?=
 =?utf-8?B?T1N5TzgzNmgwN3l5dm53bjRDRkFuVzExLzd2czZxc2czblNidkpYRkJ4bXhm?=
 =?utf-8?B?U0FJRGJxVTB1QytrOUdYNHRIRk9qOXNLNnZmV1dHemZtOHdYNFN5M0c3VXNj?=
 =?utf-8?B?SnZwWnpub1RrRFpvQU9KbDVaTzJYUFZCV3oxRzd3Z1didmM3dE4xOEltMjdv?=
 =?utf-8?B?Tm4zbkQ2TmlxM21zMWFoMUV0UnNRQU5tdzdwSmU4dThBQ0wzWjVyRVNnK3dj?=
 =?utf-8?B?c3hGbjZqRDJxd3V5WUFhV1Y5d3dlWDNra29SdVQrRVZzb1c0YXU0NXZvdGpm?=
 =?utf-8?B?Z25mYmpadjgrWTdQV21oaWM0U0VVTmZiMy8xWDgvUUl6cktPN244Rkd2dGJ6?=
 =?utf-8?B?SFJIeE1FSGtTT1JZdUtKSHZwQk1HYzB4aTlLQTZaWXhmN0V5Yzk3bzlDNFlt?=
 =?utf-8?B?NlZVQWlJdVhsb1pRSWo5R1JGejBsaHYwNVdvVDM4NUs5a01LMlk3MjFSWmhJ?=
 =?utf-8?B?RXQySFFnR3NQOGh5aVFKZUFyc1g4TkYyU0tSVVh2ck9qNnNJQWpYeGFVQnBK?=
 =?utf-8?B?ZjZENGVKVUd5T1psUjNScVp1Z3dQUGVSUGFraUNqQ0NRTDdpVHJFendjbEx0?=
 =?utf-8?B?Z0kvaGNqellTK3hIUVZUM3krWlN1R0d4L0VZUGdBMDRycWgzUDREME9BU3Qr?=
 =?utf-8?B?eW8waTVVSlY1RVY1QjBDUmYzV0EwblBvcWd1RitYVEEvWjQ2NmRibFZidjMv?=
 =?utf-8?B?aVg3VGhmNW1idCtyc092MzJpRlp2Q3FVQ2hybHNoc1ZFUFVxdHlkN2hTaGZB?=
 =?utf-8?B?MXRudmNpQ1VpUVovejhPWnY4bVhLQzM5RWNhUEJ3c0lrVGtySjdmQmo5OVJI?=
 =?utf-8?B?ZG1Dc1JVczREVXVyNDhJODZuNDYvaC9pTVhNMUs2dkZ2NkZVWHlpUmNZQzBs?=
 =?utf-8?B?SlJuRnk2TlNyV2N1YmVxTy9KLzNydVdmbzFxVks4cjFybHBGVVVsM3gxbGRK?=
 =?utf-8?B?M3VzblNhM0VyeXFtQzk5aWZ4UzBiSTdaaDY3MGplclJvQ2ljelgyTFNuWm8z?=
 =?utf-8?B?MVZFR1A0NTU4cHVXalg2NzR2WXZEUkV6elpYajQ2MmlsalhmMXBYSnZBNUdM?=
 =?utf-8?B?OGNGbHpMZTN6MGFKcWN4Z1cwM1lhVVJUWjdYam1wdjRLbTltaUJTVzdiV2ZW?=
 =?utf-8?B?anZJSG9qT1JQdU1oYjgrM3IxTW9vaDlJNFJBV25kNlRGanY1Q3lVRG92Z2VB?=
 =?utf-8?B?NFEwbW8xUGdIMmk5NTFXczNsTnM2U1RUTFRPU2NNVzU0OEp4L1NJVHRVOENi?=
 =?utf-8?B?MVJtY1hIdWFzNm1IVE80YVVPVFBNamk1dzUyRUZDV0Z4aHMrMHdQY1FjTTR4?=
 =?utf-8?B?cDlVdHkxR1ZHQWlDcjdON3VwYmpNc2ZyQUVDVXdDdThFUDN5eEgzQmRrOHU0?=
 =?utf-8?B?eEdnSGkweVptSEkrN1VMRUF2S1FyV2pnb3JxOWt3SHhtZUlCT3VrelNSRUJ3?=
 =?utf-8?B?MUM4cXZUbzFsUVltWVkyMXcvMVhRdWh5RzhTVGIxVGdMZ1JQQWp2NENzNzZk?=
 =?utf-8?B?N3B3SGcwaGxXSUMyeE4zQXR0L283bmV5WHVwTEM0L1daUTJ4NnlXWDM5bTc3?=
 =?utf-8?B?S1N1NXJURXRmcUNSMWtGYlhBUzFMRllLVU5kcXpOQ0tKWlpmYWZPT2JjVkt6?=
 =?utf-8?B?ck1mRzRTOUh2NVNYR3Vac3ViQmVmdzdVeDVRRkEwRllLdlhuVUxjNytEcDZS?=
 =?utf-8?B?a1JOMW9vWnlMTUF6NnFTZTdsaEZIWjlSOE1ZRWQydTloRThKdThrUk1ac25E?=
 =?utf-8?B?SGFhZGx2WU5ZcDAvRTZzYXhKS00zSXNlYUJKbFY4RkZIQWo5d0RDUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c37b3e7-028a-410c-7720-08df5b8d1e5a
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8817.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:56:17.0957
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ht7FZgdLDNazWgNzoQSBKINnJKLJ3tGD3/98Uh+9eh6GPWSfU2BrI4o6akxDVrq1H8wHRIgwln3M6/jvb4t9Ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB484643

On 12/16/26 15:16, Andrew Lunn wrote:
> On Wed, Dec 16, 2026 at 02:24:04PM +0000, Simon Horman wrote:
>> On Wed, Dec 09, 2026 at 11:05:04AM +0000, Andy Moreton wrote:
>>> Vendor support for SFN4000 series adapters ended in 2014, and for
>>> SFN5000/SFN6000 series adapters in 2021.
>>>
>>> We do not have these boards in our lab, and do not build or test
>>> these drivers. Drop support for them.
>>>
>>> The second patch removes the sfc/falcon driver. It appears that
>>> there are few or no users.
>>>
>>> Signed-off-by: Andy Moreton <andy.moreton@amd.com>
>>> ---
>>> Andy Moreton (2):
>>>       MAINTAINERS: drop support for sfc/falcon and sfc/siena
>>>       sfc: delete sfc/falcon driver
>>
>> Always sad to see old hardware get to this point.
>> But time marches on. And the maintenance burden is non-trivial.
> 
> These devices do seem to be available on ebay. It is a cheap way to
> add a 10G port to a computer, cheaper than a new card. So i would not
> be too surprised if they are still used in the secondary market.

5000 series (sfc/siena) boards, yes, but have you found 4000 series
(sfc/falcon) cards anywhere ? We only have them as museum pieces.

> Can we just mark the driver as Orphaned?

The first patch does just that.

If netdev maintainers want to keep the sfc/falcon driver then they can
drop the second patch.

    AndyM

