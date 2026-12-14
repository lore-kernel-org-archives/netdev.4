Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268296;
	b=umTfnYUj/Yz7pY7bl89cSisQ67EpxPaHu1o9n6qtb46G77f+5gYOyby4qCQUpTcLWX3a
	 Y9W3zxhMu0ua37waNmRevWl7fg5j7gzezE4WXw+p7+6mHCFVsqYVhJxW7GrshYEoac3bq
	 hvKFig/QC1lrqjBlO7X7QSuxKXBlQlfHk3Vgoce9HnmdQYSgUm+Qpgg5LOTAoU/lrcSG3
	 QO8iYHlMjylgTsEJ248UZHsWb0Nv4zP8VzNUTxvBZsG0o2X5mHVd8dfwt+4hseoUaUp8d
	 H3zIl1B4bsSp4id4OK2Q7oCzHTQbD8ltC8gXn5Qbf2GwXGkVE2dmC+wBtFVHPTTRmoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268296;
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
	bh=sieUc+/ZTYF1ax4GyUmfYBayfRhbp8DSWraUmc3soPQ=;
	b=230MiXqligPe6i71hJl5ot+hJpB6ptQ+NzKA2mObcLtG3j7+oInd3A2bqOufQQ2VABOi
	 dy978bi9xKOb3SHLdy0SZWvtT2UA74SPFxNzMyGebDiMqpBa/+zhlg2umB+Yg2as0ee6f
	 yKQVRtGKDWIX9pwTZ28fDXqZcDi1OfUkc1l05jTPha30SBTW5a1zCeHia8WysmqbKfFgO
	 eBP3N2fgUnxhQCBdEsTk4Y0/pJMlHjTLNocLXyfrILrYk7Nl3umveTgz9qwnTI0BvQ50Z
	 myvj8IGjHSBUqxUGF9qQvx2YousG4Jslk8WlUJA4BxGorrZbQMBJOhHngse6e6YskaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m2WqjAyg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.0
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012000.outbound.protection.outlook.com [52.101.43.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B918C606A32C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B918C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m2WqjAyg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F44bOS4wuz2sgPUg9Mk0T8/ouYXUcVwkd07gxmQJ34Nb2WE9tF69naVS2jxsjxdpem8m/sPKXEXQetBbPAhX1KLXZbW08IVhlIiFFWo0DyTdS5wzyJwH1zWkGGIGFPvl9e3GdVMLtUM+JxR+wufE83mUiiwU/xq7cfj0PsstlLw8oJBHVSIZcdKdp8NrJkMOrZgKW+/N+ASoAK9A7URR2ca8FTTFLUyQw5fXwB4TEnwO5F2GmoFzAR3u2Xzvj0JXK28u9uY0yVwXYSgSFCbqXRk0xeg1zlQDJIEitPH57uVFijUhWiVIs/hjmP5sD23rtGQeSzBpMroCZPQLdshiFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sieUc+/ZTYF1ax4GyUmfYBayfRhbp8DSWraUmc3soPQ=;
 b=LxNyfPQLW9VXiIIau19oUdAaWnyb2p6mFy3/k3u0rkn1zpopuQWZAUc2zU1i2HM+jmvnY8b9OuCIjstoqihpk21EuHG8b6CRhyCVKSb0sKJtaRo/FnDyq4HLO4LhQoMj1iuQsqAWD6n2nFYZctll6uOfWkmHiXluQ6S/wiwsO3Co6xzP1nl/5yJ0jhPuzPKvACFA8n+i7M7tdnxlMVrwnSzwc+4ZXqfrR3ZFM0/GcRFXBQ+/fUqmjua4WA3t/Jxr7F0T/D1AvkoWwKPJ/4fmW5iO/8VZu7eXSGOuFGKlXLmaHjOfCyAVgr8+fO99BFxZOmfZMfkA7bI8xBByo6A3MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sieUc+/ZTYF1ax4GyUmfYBayfRhbp8DSWraUmc3soPQ=;
 b=m2WqjAygtew9I1oXUO542XEKHcsdSAtu1MUmOGlp+Fxh3b33kRXRyfi0cTkB7CmFROv1gc1gQqAjmqZwKQF29dJ7s3nvqNuVXCBWLe5om0ldk9bHlV2hiPHeD1On8ANCOGF/8dRMcQmBRWwVpJuAsTugkSBxaWUjiXJJdsObn1Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CH0PR12MB5387.namprd12.prod.outlook.com (2603:10b6:610:d6::17)
 by CH3PR12MB8459.namprd12.prod.outlook.com (2603:10b6:610:139::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 17:11:30 +0000
Received: from CH0PR12MB5387.namprd12.prod.outlook.com
 ([fe80::caa2:e846:62b3:33d9]) by CH0PR12MB5387.namprd12.prod.outlook.com
 ([fe80::caa2:e846:62b3:33d9%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:11:30 +0000
Message-ID: <44198161-66c0-4a1c-b517-1a61c7a33472@amd.com>
Date: Mon, 14 Dec 2026 09:11:27 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ionic: clean up NAPI for hardware timestamp queues
To: Guanxin Li <202635561@mail.sdu.edu.cn>,
 Brett Creeley <brett.creeley@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shannon Nelson <sln@onemain.com>, Allen Hubbe <allenbh@pensando.io>,
 netdev@vger.kernel.org, "Joyner, Eric" <Eric.Joyner@amd.com>,
 "Rao, Nikhil" <Nikhil.Rao@amd.com>
References: <20261213103217.2087141-1-202635561@mail.sdu.edu.cn>
Content-Language: en-US
From: "Creeley, Brett" <bcreeley@amd.com>
In-Reply-To: <20261213103217.2087141-1-202635561@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0028.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::33) To CH0PR12MB5387.namprd12.prod.outlook.com
 (2603:10b6:610:d6::17)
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5387:EE_|CH3PR12MB8459:EE_
X-MS-Office365-Filtering-Correlation-Id: c371ae2e-cfa1-4831-fdac-08df5a054b83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|921020|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021135927099003|261021123027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	fdG8FRMM4fwFfQGenoWeK4W8jtVTY9UD8NGmfYyde3XjmTDETObrcf327zfTi8gjL/BwPUWeXuZvkoUF1HV6UeABWC0yRJ3WzjIxmQ6pCB/4iBdhjtgT8jBvc+6/MxQE8PnZ8kmwRWyJXA8bJH2u+6QQ59jMZuDreJiQKc+mQc2GEfGC7Jkp/T50VfOLCdAjfVNyZNgOm6Q2jEDFcRpC+WI2d+A3btvXlLEVEjUDSfmmyCYQ8SCFjs4psGB0/xm5omXjSbWfobdwEgWrunHFzqxgK54GeZXzoqvTbUk+ph+zSA5P5e4hdPyF5VFb/ko1aWANf/NEEBFBilRa+GKfkmg+Brcm5SJ6UQlUr/EB9QVzB1o9kuDLBfVsHtIkZij0PUxnm6wOk4kTUmtHeyBKD5DDaUGluj9HG4hnmIwF4nmdHKWQ7H7FcaGSWdgpwCxuLC7hXWYR+TGMwIi547cfAgMhbxj6xIVmvwkNFtVzG/RImjKkfKaNRc8e+RFbNDjOUDh6FQZDiQZ4+3kRw9g2lYa7yDHQf4hcLBfUX9wmnca2Macbdg3/kRaQCdn8vgcf9/VXrRXRx7+6tJgfnVw5nFYsZbwxCHH/1+DNOylcfwdjf6r/o3snCb6wRPd4hgV2lS219KO2HTcGiMe3GTOAmVa3OW8jn6uXfWAeEp/TeibWUGV0KjQxw0Ld4YE/dd4zKg3tPhlO1OpZa6yT4RqIKw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5387.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aUkvOGRiazVRWmliQTBoOTRLZE90UVRQejl5TnczQjV4RWNLa0VBajExdlRF?=
 =?utf-8?B?NW5jTzhtRlZTRUpxaEhKZHNhV2VBc0xsZU1MZUtybzhzNUVubys2K1Joc2Ry?=
 =?utf-8?B?cnhWUGc0NmtVVmFUa09VWVU1dDRSZlJPSm1UbWdrVDlHNGI1ZW94U2RiS1pk?=
 =?utf-8?B?ZWNvMkFHNE1HcSsvMlNaTW9jOER3UGdQSGZrMzFwSlZaL01sWHY2UnpjYVBI?=
 =?utf-8?B?Q21qUk12dWtnZ2VyT2Rjc2Y4NVFBeXY3dUtWM3NuNHlSZm1NL0EyalhDMWdu?=
 =?utf-8?B?S0JoQUJmWkZQL2FYanVEeU5XT0p1TGp5UnR2cnhUUk4zOHY0ZWN5K3R0dDNq?=
 =?utf-8?B?bm9LdGdWOU82dHlJRnQ4ZEZ0MlVIVjdheVVGMTYvVUdTVktRT0dLU0lIN21m?=
 =?utf-8?B?NVZmeEFyMFFCRzhqYUhGZjI0T1F0aS9tZlAzWjUzeGlURnkxa2tUWEdGc29y?=
 =?utf-8?B?Tjc2OHljSjBqTTNDOFhUQnZtWlh1dXFRRjJHbmZybkhJWXU4VEVDaG5TTnBT?=
 =?utf-8?B?OXNnUUpTKzhrQnFyTHp1NXNRWXdDRDc5WFA0TWdhQUJoVGFSd1hDcldTRGNW?=
 =?utf-8?B?VnRqRlh3WGlIazIwdjQvVW5pMWpOZEVtVlZmaFBxQnBua2VGaFZrKzIweEVh?=
 =?utf-8?B?VlBoYXZzalZzczBvemxFWlRxY1BaK092VkgzMStuWUhpaFJtaHN1cFBBNHpP?=
 =?utf-8?B?V3p1RmFjMXBuaytRM1RIaUVUeWZBdkNvSm03dkJuaHVrQ3FPVTZmVUt5MDdp?=
 =?utf-8?B?NmFQK2FKZVRkdGVHTTRKNXVmZzU4RlRwWXZvMjZCeGZtSUFadmlxOUlQZVRp?=
 =?utf-8?B?M1NCa0c1NlRZS0F0aWZpQXNSNWRkSFZtOWhyVnN1ZHNMUG50OWJTd3VBeThS?=
 =?utf-8?B?WXMydEZXdWpmMjBlYVhrSEcwZjZ5d0hPZE5ZSUl1MVVmejJxTkRDZGg5eTdp?=
 =?utf-8?B?MTIzbFk1VnVMa3RVbXU0TzNuOGFsM1UxNTdULytyNEFJQ1JhdEtKUk5NRVFk?=
 =?utf-8?B?aElzYThVSStnK3RUZTV0WURRdnpXbXpLNGJtcTBUeGxaZHlXU3FscVZUMDV6?=
 =?utf-8?B?OU01dlhpVzMvemtnTGp4ODRNc2hYUGZJNk82eGp3eGFRV01kNDBNdUY0UXI0?=
 =?utf-8?B?NGdtNHdUVkloaTdhWmFoWTdkcjZNWXU5UCs1bVVPUHFhRmlVVkN3R1RUQUd6?=
 =?utf-8?B?VzR0ZGMvWFhDTmhPQjdIaFFVSjU3aUxnbjRrV3RCOVZjbUx1NjVucGZnN2Zi?=
 =?utf-8?B?bHlOZzRCMEFiSkRjaHZDbTZwUHhTSlVxUXZvZ2ZKVXR1TXBjQW1nS0lxM3N6?=
 =?utf-8?B?U2VBTkl6MGxYNVc1alFVMTFVOGdwNXdUcE1Iekg2d0dveFRLS05TK3V6d2hS?=
 =?utf-8?B?QmNmcS9JVHd3ZFVKeXhkYkxpZFBEcXFxc2Nhb1lYTnNXU2V4enRkMVE3ck9w?=
 =?utf-8?B?eFZNRDVlRE92elNEZXF5SEdTTk5hN3BhZ2MvN0Zmd3RtekxncTl3cmdHL1k5?=
 =?utf-8?B?TkFBeGxWSC9PN0R3bDRwNlIrVUJIVDljODJmeWw0cjFuai83QjMrNVo0UG5G?=
 =?utf-8?B?bTA2NFU3WnFaVS9rdWMxZTR1cU4raFdXV0Q5OFl2MEZ2djhCblB6VHUvWU12?=
 =?utf-8?B?UUtvWnM5NW5FRkJpM1RGRTBGaGlqM0M2V1IzdlRhODcydEhpdWUyd2FUZU0x?=
 =?utf-8?B?QXdTY3ljZzNPdWllZ0g0OGo4Mi9vSFd1RzV2dEtaWTVCMnYzeENPN3hnd2Nv?=
 =?utf-8?B?TGZwT0lwcG0wb3AwUWh1NWszWDRxUis1OHZhcU9wczF1T2hVTVZhR24ydWVv?=
 =?utf-8?B?Rmd2Yml1L0pnb3RNUytTNFVlQkZ6QWtqUEU2dGNlVm9TM3crTkJpK2ZKUWxL?=
 =?utf-8?B?eTZaVmM2cTdlREtnNVkzS2JXTEhPWTg0ME1TLzI5S3REQ0JUVi9saGZEaVZS?=
 =?utf-8?B?dTVSMk1NRFV5TWY5dCtrRjl6MnVocDlvOER6V2JtMW5mVnFTb2xHREpCU1FN?=
 =?utf-8?B?WmQ1SXRhNFdxL0hvRklqRXhoaUhJMlBlZnZvenNqMnVnR1BKZnpLeXZQS0RJ?=
 =?utf-8?B?UE5xVlE1bkZqOXZrL1l6RmV6QzFGUCtFOS8wd0JZN01rWkthdHZ6QjExMGg0?=
 =?utf-8?B?UDZXVjB0cldEUW9qRW1wRWRWVms4dmhQcTlHSlhQYkZzdi9YdW5udHpqN2RK?=
 =?utf-8?B?cFlFc1Y2N2RzL2xBT2oxbjlwYnVlNm9QV2YwTStUTFVHOWlYK0E2WHVKUFdL?=
 =?utf-8?B?b0ZJZUEwNllzb2NqWUpGTHRLdUE2K3orYzBxNFRwNFd3QXhrSkVmcnFtSnFj?=
 =?utf-8?Q?yj8wxItRdDwsta+J8d?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c371ae2e-cfa1-4831-fdac-08df5a054b83
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5387.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:11:30.4822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uNA5m8+qV7cRro9vEXoY8cu94a6SZmeJSJ5HjiZZg8+awvnCk6nO96lm3cskO0lU3TH7eRKcQavVY1rk6io6Cg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8459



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

Hi,

+Nikhil/Eric

Thanks for the patch. We are doing some work internally to clean up the 
driver and fixes for hwstamping is included.

We will look at this issue and make sure it's covered when we submit fixes.

Thanks,

Brett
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
>
>          qcq->flags &= ~IONIC_QCQ_F_INITED;
>   }
> --
> 2.43.0
>

