Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355935;
	b=kQGrd5ZKi1Ay5E5atT/H1f7e8jvmXIiYqIoDn4TWaQUco0VVR8co6YCKrBAuRiZAaC4Q
	 imQF2eQn+xVodxAIRj6J2lm3DH9Skaqs6HftiAzaiQ7idpw0Cb4MbtiVQMrjtHkgOMnIG
	 bode0ExCwtB2axbKBKfFriFpF5P24ojmNmkpyXUKB5NY971K9685DWKWBce4zrX38IOxK
	 mwj3HFy35uksJtgC6qvfWOn+HVGnNndtK2iORVaaDSzEbL/0arXV8wewLjHrB9qY9UZo6
	 +wsmHrsW+rQQqUFKp/cWdqGcurKREDZwZcbqCYYg6HTDdQ0G7fhCn0tFvFfmHQghGaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355935;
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
	bh=r06zlWCkxeurygsf513R2fX71Iobldtt3imFWgUoR2M=;
	b=VGbSkN3vXYGHZccEUOdNek+Oy3hXceTkyfuvOqTJdaRc5n1cJeWWSWWJ9PEFIAFGiKm4
	 BHLtr9FlaDr934Pv6SWz3QYhqPHDfqdDstNs4O1O5AKYnD2kYxjjpaiMfKQOG4WxFIeo/
	 9jNkPVlSSIuKxEA9uJIESUBtWXL4acZ/H843Hp1rU7G8T3ecUbizKJPfjaQx4Bb+EcrLQ
	 chuGksiRbCPg3EiPCUJATdoi45iOVh3rR+LQd/3Hz50qAhrfOBmWciEo0Jx4SulnjMupw
	 8cRvpyMa/VUpZTQerfoeM5+wf3oHYAlZG/SuLqqWAYTjKJkhtrqNENXHMoLdFyCI/kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ysjSNoNQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.13
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013013.outbound.protection.outlook.com [40.107.201.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E67606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ysjSNoNQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LHKdW2+87PBo2BY4lk3vuD0ntSBSqApECEpChUs4sOxLGLh4WVbAYdt66GVNSOHZwcqCiLADzBZJX3Ib2QafwJhAGmffjKyuKdIf+O4mReHQEgddvDUHTIY3ugDgtXHtW0csUjflD8RxosZSkQTxJ4cHpUCjTd6rEJWjvHGrxsjyuirZ8OxICXlCXqTBA/OC/LQVF0S3FSkGt9u++/H15wi3zYA3EAPXImkh2Gi/HiKVUa8J9PCiNLB0vCvWoBdUmkkIqqehJihtyG8vtXNNMTiAE/WnOW3nh8CZmJ8ndx4fkxB+si9wGXiG1TVQgmOJajL0VB3N7drgLrqcryS4lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r06zlWCkxeurygsf513R2fX71Iobldtt3imFWgUoR2M=;
 b=FqWCYvZ2ug3a6oIvs3GPLfdSQ3IHkn4hyYdeDtvVmjNmiwhQqa3vjhqAzAeZpVAGPhdjJViZJFty8Vn2WLll1s5n3OXgeO7CsrX6BB5wbvXqhaOM4gHY0QN8CbGJUIg28ekvDgGUH2SjO3YypFUoxKUMX3GoT9WeH15Nzn59BaCidqceG6PlSgKq87ZgONryXu6m91DuhZ4qEygF1T5XM5/+mJJhMrcghNvG/GOka6OHmnnt3macx0WaIv5bu28DQjSb6o9N++slsIvDIz1HxjVQm+60kuuuAN6JTIBrRqaEieZQU8ExFfRObGwquEj4+YGRdLoEyNcRKHNJH0uLlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r06zlWCkxeurygsf513R2fX71Iobldtt3imFWgUoR2M=;
 b=ysjSNoNQI6ipjKR6+483xdaTG7DPkHRTuy5Xpnmm47C3Z0i5z1aEDIMKNgRTtdquFD218BtQSUS+Rpsd//K0BugQiertt+q8IBygFHqPJQZNMXs9ArG3NUuavJhQkZfK0IJp0nxfcS56rcyMg7SZkMnWxIrleVhMZhEGVVnr8Qg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB6798.namprd12.prod.outlook.com (2603:10b6:806:25a::22)
 by SA3PR12MB9158.namprd12.prod.outlook.com (2603:10b6:806:380::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 17:31:48 +0000
Received: from SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54]) by SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 17:31:48 +0000
Message-ID: <cddcd31d-6f3b-48cc-8416-18e1b4b638be@amd.com>
Date: Tue, 15 Dec 2026 23:01:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 3/4] net: xilinx: axienet: Unwind reset state on
 ndo_open failure
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 radhey.shyam.pandey@amd.com, michal.simek@amd.com, linux@armlinux.org.uk,
 linux-arm-kernel@lists.infradead.org, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, andybnac@gmail.com, git@amd.com
References: <20261209174554.547951-4-suraj.gupta2@amd.com>
 <179719222366.3136.4310379565420130807@kernel.org>
Content-Language: en-US
From: "Gupta, Suraj" <suraj.gupta2@amd.com>
In-Reply-To: <179719222366.3136.4310379565420130807@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0001.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::14) To SA1PR12MB6798.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB6798:EE_|SA3PR12MB9158:EE_
X-MS-Office365-Filtering-Correlation-Id: 462d6491-447a-4844-4cc8-08df5ad14bf0
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|22082099003|18002099003|261022105027099003|10067099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261026121527099003|4143699003|11063799006|5023799004|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	jiU6TKl6FlOotwdrVtaz/3iHjy/Sil/L8uc6qcA8gWCbbelmU5Pl/QBZQUnF/bd3deaymEpwHMyYCwXfsp2ql3ERPDcgzRCpzA9Bo9b0K9rIewfAjsnRP0/cozV/Dm+gm6io8d7kFRhi6N2zjSK7cC/VSI5fGrnzkNWvPKBmJPwO59IrInFazeNZsj0XYucYF0NjvgY0z20b+dwKsp1cM7zIvzRmSmrAl+AMZlxZO/pwE5zaAIHm/RWnan+homM4K/7H7O+aXfahfWLWAXgbnOUbfwHIP3HwyVeEINE0/uMZGg5pGDyPr1PDp6aTRkEYaqCxG08P5HEQuxfRMJokWVIFR9knn0mBA/s02kd++gHxiWXkrSov8LfUXwHRLZyhF7JzLnVl1ElQ+x5zVCy9+iyW2BToTMCeFgvawAGfUvUY4FuJBILkjiJOvl+rscY4xoB8oWtuoOczpD2bNFo5jxI4iHBqnhJOKJVkcVACJ3Prn2rupMUEhjLlsBdopmUqfQs68DCZGw6/thr64xs8Cq3HvxetSIdNHwyyAjYEnTLjY34CX4CevVp3UOGC2a8PT5fA0aCEt+0OiqG5A9fVwaBnNmIt8M2Z6/b9F9kEkZzoEVfPT+4bs3dbpiG0vSrjFJR5KwzbsKGF2Vum6nh1xzlW3/KRjmufT08RRL7cWqU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6798.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(22082099003)(18002099003)(261022105027099003)(10067099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(4143699003)(11063799006)(5023799004)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NWNoK3FFRVFaeUdPb1d4MFlCdW9OYWZmcnFMbnVFQkY4VWdKNVpxVWcwc1VR?=
 =?utf-8?B?bHpXZjNmejFxRUtBQmU1d0x0ckdWcHV6SExlNG5YTW1LRVIyQWkyN2crc0Z5?=
 =?utf-8?B?bTdFYW9idmcvQVhzaERtcS9scHRWcXRTbGVzSmhyYlEyaHdDUkQzRGdEOFVN?=
 =?utf-8?B?bXZ3S3ZuUG5GdFJsQXZQVFgwUTQzUVdNVmk0cTJ2eEdrb1VjTS9SenU5bUhn?=
 =?utf-8?B?MWlBbkd1NDZXQU9iZWVBS2pQbGt2Q0dhM2JEZ0tSOGQ0amp1b0dodTIvempI?=
 =?utf-8?B?NEhJRlM2TjEyZ2R0TTl5TlcxZHdPNFA3N002SjU5a1huWTdsanQ3TU5YRTRP?=
 =?utf-8?B?TTh6RHk5cW9oYXlpOE0rWUNTbXFUZmFYMXcwZ1lmTVAyV1c3Mkl0aEJWK0RK?=
 =?utf-8?B?Rmg1V25LZHpQR3pHdER0RXlReDhzT0hQRGFYV0s0R0FGczEySFRoRWpnZ215?=
 =?utf-8?B?VG83STRPcUJmUHNxVWlZMmxSYXpWUWg1SXNoQ1RPVFFFSGlGL2dZbWdzOWIy?=
 =?utf-8?B?Ulo3eGZZSlVWckZHQ2ZnVkltbzF6SWY4azM1RkRxL21VZjlWNnBtcE0vWW1n?=
 =?utf-8?B?SGtzL3hiU1Qrb0N4YnJjSUtKT0JiZUM5dENyZ2txL3c2NmVvdjl3Ly9hK0dM?=
 =?utf-8?B?UmcwL2kwak1pV081L3JaTEw4eHhsUFlBK1ZhQTNXWTRHUjZOMEkxZ3A5SWRp?=
 =?utf-8?B?SVhEZWVIUHBaRnNzU2pRWlpaRGNOZ09OWDR1QmhOd0lGZDRHdVI1cFg2UGV4?=
 =?utf-8?B?TEVISWRGWEpiZ0dCWS9vbnFrSllkVmh4TEMvaGtvSFowRXduZ1AzOWlSUHlI?=
 =?utf-8?B?MlFaZmV6QXVVWHYwUDQ4QmFUWE1HVmgxVzlTb081ZDhPR1FVU2lRZEJUSVZp?=
 =?utf-8?B?eEhKWm0zQy9yMzRESVZTc00xL1cvK1NFd1A1Y1pGWGpYN2ZnMy9jdjVMWGJQ?=
 =?utf-8?B?R2FxL25aYW5LYUlGNWhBdFJ4ZzNuQlh5ZVZoR2d2QnppQUpuajRqWDZXQjV3?=
 =?utf-8?B?ckVCb1N5MWtFeGVhYnJaeFJPVk5JcGgvbEhMaGgwRzY3dkt5TnRJRitVbnIv?=
 =?utf-8?B?NU1JQ1RPTHY1NjFoTU1wRkR5a1NDYW5GOThhZTdWWFVuVlk5OFMvVnBuZXVp?=
 =?utf-8?B?YlpjSmNYQ2dTczV2emxuS3FHV0xVSlNEc0gzd0lhZW5CTmFzVjdabldRQ3R2?=
 =?utf-8?B?dk84U0FNNVZYZFJVSE03QlZoVDdzTUl4U1d2cnVyMW1GVGlyU2FORHllbmNZ?=
 =?utf-8?B?cDlxK0N6QzJlQ0NDY3VCdTNraFNhd055TDh4MVQ0MUlEb1ZBRE9hSnFzYzlJ?=
 =?utf-8?B?c1o3NlRhUTBudGZibHB1RFJXV1pxcTR5ZE9YSGV0b0tmM0RPb0FBejFIQURU?=
 =?utf-8?B?cGtkNURwUmhJTEh0SWZVUDZBOEZaeWxRR0ZFa2ZGQmxjOUhwUXphUm9ZVGxP?=
 =?utf-8?B?cjlxLzBwNXVBejZDbUFCYTRtN2JFZGJlSmExOTNHTHRRZUFGb28vdG5RYk1Y?=
 =?utf-8?B?RGFHZ1FBU3o2R2V3RW5kMFM4c2R5WUJicVJtTVlkUllsR2gvRmlRdy93am1M?=
 =?utf-8?B?UE5iRUdjVWtnTWNBb2U3RHNlU2VxNXVHTXJuQklSMm1NbWVIeXJncTZOYXM3?=
 =?utf-8?B?Y3QvaWU3M2xoR1oxV1NhQS9zYzlwQmlNMDFVSEZkTmFTMzRrell0dnNzd1hh?=
 =?utf-8?B?VEpFK3BIVGFnUWRaRW9VbSt0NjJWengwV2MxemJNMmN2OFJEdTZuZVRWc1FU?=
 =?utf-8?B?Uk9KWmtkcDA1bmZuaGhIQlNncnJ5czFuT2dFUmp1c1JKbUd2Sm01YnpoaDRD?=
 =?utf-8?B?Qm5RdmRqell4c2ttbHgvK2ZZRzQwZTR0VUtqTWNSZ0s2ZXdHYjNZeERzbnRG?=
 =?utf-8?B?OTJBY0FOc0xPZkVDckROZFFxQXQzRGIvMVlOVFRBTitJMHhXR3NXV1BWaEQx?=
 =?utf-8?B?TGVBTGlBdEx5OHIvaFVid3dJQjVFTEV0ZUNZdE1XSWU0cTI1bUx6UUFBMDRr?=
 =?utf-8?B?V2Zsd1d1SlFrR1dxYUxQaGNza2EzTmk2emlVeVdvSjNCTWxJSlBCbFpyR1ZX?=
 =?utf-8?B?L0ViZGZmcGFxRTJXUEUyaDNJVE9mbjNYREtXUnY0enZERzR5am9ZcWFBVHoz?=
 =?utf-8?B?ZENIYTM3RmdoVk56V0JaL3ZvR3ozaUUzRy9WNVMvNXNhUTFZWHdBaXJNTGx0?=
 =?utf-8?B?MnNUQk1vTElyY2F2TXpaUHJEUGpSZm9wUFRMYWZGVm1qWENuak9UY3ZaSXgz?=
 =?utf-8?B?L3o3clZpNk5wWHQrUTA5dnVVZEM5YkhTZDB3NFdyRUN6WXd6bUVLNWRsWWtv?=
 =?utf-8?B?Uk1FaS9kSS9veXJNanNRQk8yZFJqV09lZldpWlpVVWlLa29maXhuZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 462d6491-447a-4844-4cc8-08df5ad14bf0
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6798.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:31:48.3292
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FCj5c5bUG8myrujQoKX0PQdODq9An34B9M8nTjLtkYZoEd0rkFyzWk9Y32YJkHdZWSZ9s5aC8q4uagWpptltbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9158



On 12/14/2026 1:33 AM, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> On the non-dmaengine path, does the MAC really stay disabled after this
> unwind?
> 
> The TXEN/RXEN clear and the XAE_IE_OFFSET write happen before
> axienet_dma_stop(). axienet_dma_stop() then ends with a full reset:
> 
> axienet_dma_stop() {
>      ...
> 	/* Do a reset to ensure DMA is really stopped */
> 	axienet_lock_mii(lp);
> 	__axienet_device_reset(lp);
> 	axienet_unlock_mii(lp);
> }
> 
> The comment in __axienet_device_reset() says:
> 
> 	/* Reset Axi DMA. This would reset Axi Ethernet core as well. ...
> 
> If the core reset puts RCW1 and TC back to their hardware defaults, the
> TX/RX disable written just above is lost.
> 
> The driver suggests that the receiver comes out of reset enabled.
> Both axienet_device_reset() and axienet_dma_err_handler() clear the RX
> enable right after the core reset:
> 
> 	axienet_status = axienet_ior(lp, XAE_RCW1_OFFSET);
> 	axienet_status &= ~XAE_RCW1_RX_MASK;
> 	axienet_iow(lp, XAE_RCW1_OFFSET, axienet_status);
> 
> xilinx_axienet.h also documents XAE_OPTION_TXEN and XAE_OPTION_RXEN as
> "Default: enabled (set)".
> 
> The commit message says:
> 
>      On both paths, axienet_device_reset() also enables the MAC transmitter
>      and receiver and, when the core has an interrupt, its error interrupt.
>      No error path disables them again, so after a failed open the MAC keeps
>      receiving with nothing to service it.
> 
> On the legacy DMA path, the MAC would still be receiving after
> phylink_fwnode_phy_connect() or axienet_init_legacy_dma() fails. Only
> the dmaengine path, which does no core reset here, would end with the MAC
> disabled.
> 
> axienet_stop() clears TXEN/RXEN before axienet_dma_stop() in the same
> way, so this order seems to have been copied from there.
> 
> Would it work to do the axienet_setoptions() and XAE_IE_OFFSET writes
> after axienet_dma_stop()? Another option is to clear XAE_RCW1_RX_MASK
> and the TC transmit enable after the reset, as axienet_device_reset()
> does.
> 
>>   	return ret;
>>   }

Right. Per PG138, the receiver and transmitter enable bits in RCW1 and 
TC reset to 1, so the core reset in axienet_dma_stop() turns them back on.
I'll handle it in v2 where the err_reset label will stop the DMA and 
release the rings first, then disable the MAC transmitter, receiver and 
interrupts.

Thanks,
Suraj
