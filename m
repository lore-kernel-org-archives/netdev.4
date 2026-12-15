Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346561;
	b=5j00y4RKYXVY18mc6j/0lI1ls4s5hZVnC3Ih2+t6H21J4izolTN+bZeO36hCd5FLdKRd
	 8b7Kyvpe7eFSPSDTuVI7Dot/mrBnjL+zJQ4J6E8+jsYXbNBP/4sn/DHirJ0RwgdO2oodJ
	 lswjX2AfZ8cTO3eo7c5bgTVcJoCuc7RFGTS1CiKCinu8HJyxByAJjyZNxoq2hXFFa1VB0
	 fs/cF+ea6tVVRQJ8SPH9EBKOx/cHbKwFk/mRrTWMOpDArsHgUAEgEuNyWDShMk4BZeByD
	 mp+kTuuq72gfvWWN7pxa9jNmUhW46GIcPM1axqLdGTfj+45jj/gjby/3LXps4jVgPNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346561;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=X5HKX5UrFB3+mFUQrzOUSUTkiGYTq43J07qNnL/emZo=;
	b=pR+AUM1nBIWBM9CMSWjmeID84JNzTYaOuhYRVcugTuiP6+qQIHMXnmmCGHH5Qnhc+Udi
	 CcrcCGniSzkXCECGa33CC2i8xcUnyO1iVZsEFoXh1cQQAigt/WnGSzQs9cAg9AxWdbrWU
	 gxRy3kCUnMpy7oLWwvPhQ/IvEbVJgGxBIwU/VgpNxkdVFLHENr0a3c0k9ynuEdrTRQEsc
	 8+L+DOALyXAQqOs/3wQbMXMmxhYtCb/iM0iYNdxvrYd9Knh5ntL5xbGtAvSjsb13iZIEC
	 s3bXRaFNF85oplrsNZOCHIlpx7ttcS9KrBdiH2zhKNuoPgQS9TeYybYu2mzr40nXVZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nd3BSjDV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.56
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010056.outbound.protection.outlook.com [52.101.56.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34C7606A33B
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 14:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34C7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nd3BSjDV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fIC69icEOAEPw2IOTkxXh3oJwqq6gqbkxYGIhhGbKTMs353sXVDaJPxPG5z8fDkzgurP5AVCuVH9D2EvdX7mTNLc7fZmYgXyTxn0ymd+JtN87/Fx0DVQ1MoJioR7QXYPaCZoNnwHt87JWMbQqbkdbDHPnPfJqVg7/JXj5KTji6SLhaTzNqmquCfeUSgRiFHNqoT3dhJzg6yEH5SNRLK3NCu+GEeDAtuHmUieALpwhUYXyKex9EoT7vg55GLeW1NCtmVH12gh7DZBeA8PbXwpW51M2juMUKrDCgFULiHJ9JFTQyVEzqzAM+D492LUqkrDVj9X6dE5tkEC/EmPnRZA6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X5HKX5UrFB3+mFUQrzOUSUTkiGYTq43J07qNnL/emZo=;
 b=hKjcHlnYca0w/7CrB7Az3EJhVVu7UbakM1KdKzTvrvP8jRs6LmBk3owyI3MbrIZzcm22uOt88RfNCGzC5htjlXTghwePJcgjMBEInbZ+qsJdwdQc6OJypOkoWu45lIMBb/xO3YS4xpdEYj5h0/lI33nL8wGqu7ef1sOp7TII0lYpHBhaizHHKOug7pYy3KiEvIpY8SUVklJwm7rz8GKeb1JnzxnFQ8xRZrRb3jXcV7ByZe3R9AtgezzmFrMaZLf8kp99kT23LC/67C7g3KPKRKpyLpz1NcbGJjpxaY9+8fn/iYkuM2QlFN4bBqONzVNGygLGyXdFJV8BdDtnwG2NKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X5HKX5UrFB3+mFUQrzOUSUTkiGYTq43J07qNnL/emZo=;
 b=nd3BSjDVgoIXCE23BzHPD1dYqAAJNoLzmnVo58PkiwR2zynIQ6myieq9jZq97tLEp0CAEnmmyPJF17+y+oltnRncM4lPyktKhEsIOmaCgXM8ELfCmy589qTH4BAYrn0YiApjnWY44EWsYe53HumzLbGuawfG+TxebM/tyU1wTTg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB6798.namprd12.prod.outlook.com (2603:10b6:806:25a::22)
 by CH3PR12MB081100.namprd12.prod.outlook.com (2603:10b6:610:39e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 14:55:55 +0000
Received: from SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54]) by SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:55:55 +0000
Message-ID: <418d59bd-d583-4eff-a109-38e274d9c834@amd.com>
Date: Tue, 15 Dec 2026 20:25:46 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 4/4] net: xilinx: axienet: Fix teardown after a failed
 resume
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 radhey.shyam.pandey@amd.com, michal.simek@amd.com, linux@armlinux.org.uk,
 linux-arm-kernel@lists.infradead.org, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, andybnac@gmail.com, git@amd.com
References: <20261209174554.547951-5-suraj.gupta2@amd.com>
 <179719222501.3136.14428943729825043630@kernel.org>
Content-Language: en-US
From: "Gupta, Suraj" <suraj.gupta2@amd.com>
In-Reply-To: <179719222501.3136.14428943729825043630@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0016.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:179::6) To SA1PR12MB6798.namprd12.prod.outlook.com
 (2603:10b6:806:25a::22)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB6798:EE_|CH3PR12MB081100:EE_
X-MS-Office365-Filtering-Correlation-Id: def719c4-c09c-4800-d9d8-08df5abb853d
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|6133799003|56012099006|5023799004|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	DdTeH3NgGpA41Is1ls/PbZTm2Lvs4H5kDKPI/CJ6GP6uXO77DJu9vnczUWdajYi/ToQijHhQZ/0iSpzkr79FgFd4WRp+xVh9qYBy0ZSaHZGeqQmQ6cP1fIghAJj8ArHuk4gwuIcUvABkNeskmOoGc3RSd1fk5FFVs9tqn0yTLyuiW9RUjDR7KCuIYRPe4+0u1y2OR/SABrT2uMrDmg7d1/+YawVr23JQXNBwZjtuCMJhTZ4Ip/YxoieYk5BaEaiOZd3xyH3+lKBUJhn+sOqR3bfUCijBmJSjEdi56pGDzJHM2dTyE7U2AKHCguoo6h/oclHWJyP6iy/d1EnpQE9r33rNT/+Q+iF/7JaGGjd2EuZqdEkALR95Ge0Sxn4t43C5eCLg1cBa9+ih3G+4xUf47Pu/GUQVxG6SFgmXkfpY9muXfzfsEjx4i4EVZbV7RoBU8do9dDU418GROeQD66EbaWryWsV3hIDp2KtiuruAQLh+ULkt/SyGsBX0nl/ClnH+X9LBU9iZelKfOVCDzjLSznsALvoC0umhY+TAmGELY4qmfphUXBhpzB1LSBVlxt1EeC6O+fkHl8yi6ZQJt9HO16mz6pC9q29bTjHh1HfKprx4R3jVBT6+6EWqNpcrKWHhlXaXi/PcDL/TbUibUFaV6ID9KOeLZRHCF9kQWvke4ik=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6798.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(6133799003)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MHh1NUNZSklUU21yNVZXV24rdFlrdGQ5bTNrc0lNUjRkSGhOcjVlZ0VUd3Bs?=
 =?utf-8?B?TG10ZGMrYTFqT3dKNEdybmVNUFRTTTZYYVU2NGRKTy9XL0RXSkdsQWsvS3kz?=
 =?utf-8?B?RVhKLzVXRWZFbFlVbUlrMUpiZEV2dmxnWHN6cFVlaEJFNmtremtEZGNmMFFH?=
 =?utf-8?B?dGJKcUhSOSt1MktXTkhZKysvNHN0SUhqSnQ2NGxGYWdRTitRTW82SDJEWlFh?=
 =?utf-8?B?QkhQNFBOK3dYb0VTdzNSb1dVc0hkbFV1RkRHZ2ZTdkI1UEJXL1Y2MWthVE4x?=
 =?utf-8?B?aW9VanROMUpkTW5RV3IybUkrU0V4eFR4S0czalRXeDlmM1BXWTBxYWlhZGl2?=
 =?utf-8?B?VmJyQWpUZ2JxVVVWMlp6bWhIcHFJS3RONUdyY0t0RDNiUXNlckdSRXdKZ2tW?=
 =?utf-8?B?TzJHUFRlOHJNbVFrYlA0YmRsY0s5aWJjTVZMMFlWTXpBZ1JqN3VJaVlycDlZ?=
 =?utf-8?B?Qm03NXpqQ3F5WUhENnlEK29LWEh3ODVrL29TdU9yNE52ZDNQcC9qYVdSSGRH?=
 =?utf-8?B?MXYwZmVzUXliNjBrcEhiS0J1WWZmZTNpWFlFbkpJOUUwYll4TmQ3ZDNoTlFH?=
 =?utf-8?B?dFMzajA1UEVibG5aRnFOZlpSaUkyelYrUTE4azZRRkJ2eVcrTXhteE1vNk9E?=
 =?utf-8?B?REduQlFiM3owWWZqVlZKaU45TUJhMllGWUdWN20zMEVOVG1LZkllMHMwdVhy?=
 =?utf-8?B?ZlArU2JTZ1JGVUhYMXFzM1NHbjlVNzVJWERndWtEb3NDajB5UUtnbHRJNDVX?=
 =?utf-8?B?eTJMQnNVQjNScUc2NVRPY1ZuTFErK01qZ3E1Unk5NzRBdzRSUklWZmxSYkNS?=
 =?utf-8?B?cXlPVFRHdFF2dGZpMGVCbVZwYURodkN0bVRPTmdpV3hBQnNDaHFiQllFQkZK?=
 =?utf-8?B?T0c0MFBMSjh0ZmFBTldjcEVTc1U5cnRUUVdDQ3lLclU1SzZ5cUpNZXAyQ2RM?=
 =?utf-8?B?Z3RVSjNhVnNmTVRTVzlwNHlkYmZFdEFUYkpHOXd6RjdkS3NibjU5S0wwOG9N?=
 =?utf-8?B?eVRIZkdQeDIyemtPMnBXUmg4a2ZWYlBBVzMva1VJZTlmQm9hUVRSMm5VRTA3?=
 =?utf-8?B?MTJGbWxQMXR3dERXQTNpQjNEblByNHdJd1pTcjlWQU1QTHp1bVk4U0FyZlp3?=
 =?utf-8?B?Ty9RZUJHRkJ4L3B5M1c2Z3ZLa01MVnV4TW9ZdCtCRTBhaHZSY2VPMTNVTURq?=
 =?utf-8?B?S2V6V2JOVUNZMmtmWDFVbGQ2VWxyMkZtdGFGNnNicDJFT2pqTGR3QVUyLzBl?=
 =?utf-8?B?QXkyNEl3TW0wcmJPSTdxMzNWOFBzU2VSQWdvdWVicDJPNDhyMWtHbVZPb0FI?=
 =?utf-8?B?T0QzNXZSbFREWi8vNWNNM1BXb0VEMTZEUExUY1hiMlVSclYrNDhuNGUyN1RE?=
 =?utf-8?B?MEF5SkZPbnd2QVJ1b3c4MUVGZElnV0lUVjZlUW4rc2pEOVEvOWxHVE04c0Uv?=
 =?utf-8?B?QURTM1dVRzc0UEd5NW9XdnFoNVNqLzA4cDFCd1pGZExMSU1vVlJDd1NNVEYw?=
 =?utf-8?B?elNjYjhiTGpUeU0ycFJqSWc0bFVDVHpuNFZGQkp3ZWhzWmMvYXlBOXlTd1R5?=
 =?utf-8?B?MDUrdGJwRFVhai9ZK1ZKbE5Pa0lLTGlIQkZCMzlmREtOTWtkYVY5bUVsNWtx?=
 =?utf-8?B?cWs1MWtXRld5bkkxT2FTSW1tdDk1aXVUZW1acVRtMlpJa3Z4NGxLRFRIYU1q?=
 =?utf-8?B?aTJOV3NLUi94dWlDZnM4MWQwOVoxdWZwZ0ROSEZEcDRCamY3VmQraE94NnlR?=
 =?utf-8?B?ZUZMMEVtbUFJRmhQbFMxVnhqaFBxUzJxQVl5N0VxUm9OY21QVGpXK1U1Z25Q?=
 =?utf-8?B?azlSYmFCWWQ0WXpMSERCeXVJV1ZIQTVnN3A0SHlJcnYybzZ5TldWWmlKOExI?=
 =?utf-8?B?TUNVVWZPRmpWamhrSEZpVVhYRi94dDR3U2RaaC9yYnVNcDBnb2JWUUhiaXpH?=
 =?utf-8?B?aCt1Z0FwOFQ4WFNOaGhOL2NEcFRUNmExejBWcm1rYXYySUtwWTBjZ1MwUXdq?=
 =?utf-8?B?dDlvQjFpRTBtcWk2anQxaGpsVXB6bzVNMTQ0VmY1WHdVaC9jb3VuTmJ0dyth?=
 =?utf-8?B?RkEwYi9waFE1N0JDaVRnMDF1NVJvd0ttQ041eXlMUk5JdU0reTZRV3lUd2VZ?=
 =?utf-8?B?dmE5VmhSMXRaVWw2TEk5YmYwVC9HL0Q5K3EvZVRRZDdTY0lQZ2xZbWEvYlVl?=
 =?utf-8?B?czNpdDhJSHlFbkRxWlI1Q05aTXk0ZDNHU1hHTVk4bXhCc2IxUHFJS0loUnNr?=
 =?utf-8?B?OHcvcjFlM2JoK3dCT2g4dnpXdkJhOUYrMWJ3VHpJL2dHbDE1aE9CM0l5NXRG?=
 =?utf-8?B?M3JHSFpuTS9NeUg0MWpzQUlpZ2wvZ0xuZU1MTUl0dW5HdzRuejEvZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: def719c4-c09c-4800-d9d8-08df5abb853d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6798.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:55:55.4510
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FoN3I2g89Lm6j2md4yrp60rH2jTjAMdySqaNIzY/4BmSz35AJrz8ZeYnjfcpZhAvstJ1lkseRrvcKkrIh12VcQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB081100



On 12/14/2026 1:33 AM, netdev-bot+sashiko@kernel.org wrote:

> 
> [Severity: High]
> When axienet_open() fails here, doesn't the TX queue stay stopped for
> good, even after the interface is brought back up?
> 
> axienet_suspend() calls netif_device_detach(). That clears
> __LINK_STATE_PRESENT and runs netif_tx_stop_all_queues(), which sets
> __QUEUE_STATE_DRV_XOFF on the TX queue.
> 
> On this error path, dev_close(ndev) clears __LINK_STATE_START before
> netif_device_attach(ndev) runs. netif_device_attach() only calls
> netif_tx_wake_all_queues() when netif_running() is true. With the
> device already closed, it just sets the present bit and leaves
> DRV_XOFF set.
> 
> When the admin later brings the interface up, __dev_open() calls
> axienet_open() and dev_activate(). Neither of them clears DRV_XOFF:
> 
>    - axienet_open() never calls netif_start_queue()
>    - axienet_stop() only calls netdev_reset_queue(), which clears the
>      BQL __QUEUE_STATE_STACK_XOFF bit and nothing else
> 
> With DRV_XOFF set, sch_direct_xmit() never calls ndo_start_xmit. That
> means no TX completions arrive to call netif_wake_queue(). Neither
> axienet_netdev_ops nor axienet_netdev_dmaengine_ops has an
> ndo_tx_timeout to recover. Further down/up cycles don't clear the bit
> either, so TX stays wedged until the device is rebound or the system
> reboots.
> 
> That defeats the stated goal of letting the interface come up again
> once the cause of the failure is resolved.
> 
> Would it make sense for axienet_open() to call netif_start_queue() (or
> netif_tx_start_all_queues()) once the datapath is up, paired with
> netif_stop_queue() in axienet_stop()? Moving netif_device_attach()
> ahead of dev_close() would also wake the queue. However, it reopens
> the window this comment is trying to close, where the stack can
> transmit on a datapath that open has already torn down.
> 

Addressing this needs further changes to the common open/stop paths, on 
top of the stop-path change this patch already makes. That goes beyond a 
resume fix, and I'd rather not grow a net fix in that direction without 
validating it across the supported DMA configurations.

I'll drop this patch from v2 and handle the failed resume path in a 
separate series later.

Thanks,
Suraj
