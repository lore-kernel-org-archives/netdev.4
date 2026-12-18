Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797637719;
	b=4t4dpcmeD5yAYu+Pq14p7h5xenkmKm66R/6vy5hTBiYJyQVJi1Qydd/1Ec2spYf6Y99g
	 5brWxexzFuf9Q0F/4DUg/hbya0YKdLgi5TFIyvivMww0xpzlMOZEtGMJ5dVPjxTytaOtw
	 VwHduTq5L9W6q6PZfXRfDFn1Y5dBKm2RsrhQUjSy5kMwUx/g4VgUzQh6WGyWYFXtZGhRf
	 whHnmpIH5HIgEOhQTJmUGdsDmDz11YVQAHI4DjqmutrKAmC6lQ0l1xPFVBBU8+pu9AkDZ
	 YHKL51SJFWfNU7znrO7JhKXgFj6dyiMMzZ9UNDXvUAHF090qaktxoCwFewgmkHcZLkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637719;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=U9+wbzcsJWjkJV1ceKfRYf0Ic31KgwntZ10t8VcP3tQ=;
	b=P9tDOGnw2izJSskCY9izzJ5S7EAhIGRpnMKnxin9niKG3HjKy47Y0AQI6xem2ha41xsl
	 ++H99pJbuLFpLcVhZCyxWciW67z34kkd7w/afYMnSUY5iYvAdZW7jHPD2Zk2DUcKl9XS2
	 nRsGKcxf5oufObsh7CmlSnF52WZUhxFYC9IjvTQ3MMEjc8WdZiVDpm8LONYPIUKm4meYb
	 iy5QGs5qePZFMOb8ebwyG6IeITsVjnYNVYmVLkJgNPybAP0RGKYRAjO4RVkEGzlDFydc6
	 MR3HEsUfPPUtHVsi6rKVBLp0BYkNQXHggw1h7sFjWptSjuQ5e6FiUMso8xSuZTfw4lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZbKip7z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F601606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F601606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZbKip7z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797637719; x=1829173719;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=U9+wbzcsJWjkJV1ceKfRYf0Ic31KgwntZ10t8VcP3tQ=;
  b=QZbKip7zEOGtANYOge9GDp28hBVON2rMIMjnwV96PoqjdsBKBv7gk0N+
   2OPfJvWwoZKFW74AXvRjEp5Kwb9qQYwpm6hY4c1Izi/LLkHRzzz2jcYYI
   MkYETgnI5qTeYuSaLpSK5AboPCJYEzNkuOl55kvrv4MNyocxi2Vub6NDo
   juIDxJnVARP5BtdNtjoapVVb8wrHoVpFHl7iqtUXTqZ3jDCNGWpoB+1p+
   6fHxwhL7nLulFipDsIDsoxsy61sXhOYjykRDaQq/B97QP0j9RwZS3QhsF
   GN97ci7ulaCDrxPkBSaD/vU6MjIJdZ5gdm0HcVpmopRM15sywjlk6wG7j
   g==;
X-CSE-ConnectionGUID: yfKaRIlbRn6+mHUyAInznw==
X-CSE-MsgGUID: 1LVG1t4KS9irnLd8WTMVqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6823383"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6823383"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:48:38 -0800
X-CSE-ConnectionGUID: kkDMih4uSCmTq33bVHktCg==
X-CSE-MsgGUID: GTScDMSVQGuxi3efZH7s2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18285572"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:48:38 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:48:37 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 15:48:37 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:48:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UVdtmPCn/OEQdxY0bekb+6OcWf+SSPBTd1REmJaSM7oXjGBdslMKg0PSsRabi92WyCPo3IHpggmpnl+LDG8N10Q4StgNKCaSTP91G1DK2SkPaF9Qc5qlD3p6atLb6R7YD+cbBIJ90CM7NvPpMqr1D9S0XpSvVxrC6NJgF96nGKWMc0SzwI/AR5AB+vCsmLlSbGnn6E2K4Lrf6WF0GXfRjN1p7YfyJi0yN9+55emYJ2Vb6r1m8OBQB+3Zv5EUY0dpl2xrEokKyZci9EwEYKW35nVDU1vCP2NSrGZGBfm8qCIcivN4QFEhJnfFIUqsAugpinM/Tck6ujXJU5qlv8AZDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U9+wbzcsJWjkJV1ceKfRYf0Ic31KgwntZ10t8VcP3tQ=;
 b=pkCLaAPgqNqNXjMmyX+j602GOX1aVU99OwTSuzkHFZnQY9CcEjIWfYaoc1BerA97NliWvpJuLWVPGQBcGcJv9cKN8xSFdHncbxsGjJRrAs1Du6Bc5Ew1jW3oaXBCyKb3e4smcQAaYWgG1pNtDOB9DQbbhqhJE7Exehc7QiGW62ar5TLszdyqREGg36ZPzrNV0oAFSO7VTv6JQ/GFRdwwyuhkow5NmBk9IxHVOar+DEVx8osWhZ3DSyWXd0NS9A9WTJuIPSP6GSFufB0hHqm99zKdUnpa061vXV8Z1eU6KPBY7FP2M1Kj3gIf3l0acLgTBQiVA0Q0rbbQGCkdUSvs6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by MW3PR11MB4553.namprd11.prod.outlook.com (2603:10b6:303:2c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 23:48:28 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 23:48:28 +0000
Message-ID: <4d918a0e-2ffb-402a-959a-0485b188bea4@intel.com>
Date: Fri, 18 Dec 2026 15:48:22 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] idpf: report Rx overflow and length drops again
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>, "Soheil Hassas Yeganeh
 (Anthropic)" <soheil.kdev@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <intel-wired-lan@lists.osuosl.org>, "David S. Miller"
	<davem@davemloft.net>, <netdev@vger.kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, "Tantilov, Emil S" <emil.s.tantilov@intel.com>
References: <20261126-b4-idpf-rx-drop-stats-v1-1-ac492e92faa7@gmail.com>
 <38ff7d07-08b2-4a26-9781-5cb58d794847@intel.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <38ff7d07-08b2-4a26-9781-5cb58d794847@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0228.namprd04.prod.outlook.com
 (2603:10b6:303:87::23) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|MW3PR11MB4553:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a854359-6ba8-4743-ce27-08df5d61699e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|10067099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|4143699003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: fSzT/u1yVuyhhpKcSZHcs5/At6pqit9onkMKffV2SwnaS4qT1MI9XXVJ+HTkkkNtRuhT4fTLfnniuEyx0etK2WxFLRtkIETzwxWAH53KWeThTff7j+7zLRp/62xh5kTo0jmb/R1Zj2IJP/4+3penjVXxdv8odgdEgcCLmYHK10EtJSV+sl99/EapmjPnbfNv4xl1Do7WKS5Upv/q0b53RBV+pyDgfVNKj2wo8rAbYtapQ9ZCclG6bR4GOlT3ipCEeI3TdhGYUEiM2Zf4MqrjPdwedXvHmcmIODz5lx2mRcNmtsrjh+jqYcRrDYBCGFLv5Isp8YwBGnH6h7m8qCmeiJ3JsfzpLcOcMLwXzjbvi5oM+tvSkopqqBGSAPFVvKfL4/LQkL//efrPvBRkT6ZZ9PsA0oUzUBsqDfSj9Ife7v/3xbiyaTWFwvhkkE+5cdxFu1EJiTmXkdyi2BaM5XKc7XnGUXy747nz9bzWAE1aaaxWcrt3u+qjqcxS9YRqDFtpHB3P/LJUb/JIBoOShcs9gjFHXQrXwVMKuqJKb/1SuNvXVzG1SYDy3mMGNrJ1D00N8wvlSpXuaCwF5ZIAGctQUY16QhL4yBW85ikdg1GyWF53BKIbXokk1VeHT53E2pze4EGb1wp4N9vVIS89rZjHGZdFQ+UD++ybA2WRVVnu8BM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TDBBdDBZT3lCVS9iakovREhVV21jdDNicWZ3cmlxbGdWQm1QdGtCbGRJLzJX?=
 =?utf-8?B?WWhFUXNPQjVuK1ZzMUZCYWQ0aTVyTElZc1N2cFk1b3NsT2xYQmZFaTlJL04y?=
 =?utf-8?B?ZTdGWmVhOStXWjRzTnBBWERMd0w4MzlJSUxvbDNtd0phME45OG1yZkh2NXpW?=
 =?utf-8?B?WjMxamV5bWxOalQ4aFBJbkZBdkNMTUI5MXc5ZTZhRkVGcU1HRUlubEt6TkJk?=
 =?utf-8?B?QjgwTmdwNGMzVkFGRWlvL2x0b0dkenI2YXVMNWVRbVpNMlo2TE91OHJzblVh?=
 =?utf-8?B?bVJnLytaeE00clJEQnpraVVyajhjRUlKWkdJSkxNQTd4STVKQlNwaUlEc0pL?=
 =?utf-8?B?RzY1RDcrYlBXdy9oVTBXZEk2cHgvelRudjR4Ymw5OFk0Q2YrRk5UK3cwOHh0?=
 =?utf-8?B?TnF0aFNnSmQ4WmVmOWRyTVRYL1lqWTV5RHVxWHBiMFhRLzczTGY2bHlqbVNW?=
 =?utf-8?B?TkpSdFBvVjhRc0lSMm1SS3RYRlpNNlk0QkwrZDRxUFZDZXNxZzh3WHpnZHVx?=
 =?utf-8?B?QlVyQ2llWnJoMzFJZmxWdUJlTGN6Z0pZdnh3emt1eWxRUEdVcGJKNzBoOTNF?=
 =?utf-8?B?ckhsenBvYmF4SDBQREFpR0RNMEVtaWxQWStvMDVOVmVOTHB4dnJ0M1E5dzQ0?=
 =?utf-8?B?WFBCMWtMTTJNUnpuMkRPTVNycDNoMXovemFLT0xnMy9ab0VKNFhnajI4KzdP?=
 =?utf-8?B?ZHp1am9uUW9IZS9sNFo3ZlZlU0FDbG5lWitPZXA3MTQwS3Z3SEZYNWpFNmh1?=
 =?utf-8?B?dWlQNjNHcU93dmNNbFZnU2VIb0JRb2NCQ3VtTThid1pvekVXK0VmNG5iNEho?=
 =?utf-8?B?WjN3T052aU8wK0NhZU8reHgraktYL29zWDVmd01FWDVCZkxsTityN0pld2tr?=
 =?utf-8?B?OHhDT09CRjlPYUtvTWM3M285c2JaaEhzbWtCY0JHcHcrV2k3dXRMci9GK0t5?=
 =?utf-8?B?MldUUzQzWWQzSFBKcVhSU0pmMEQvMkJ4dTVpL3FjdFJSK2MrWTFJcVJGbjVY?=
 =?utf-8?B?S1VETyszSmRTOEwxOFc0RjA5SG9lTXRseXZEVmFrYW5KNys5UWh5RS9QdTZM?=
 =?utf-8?B?VngzQXF1a0cxc05xa1JUWndBbW0vZlArR1hWODlMVEg5Z1pCVndERjYvZzVU?=
 =?utf-8?B?MzBlZHBRNmIxelRFY0NCVVozN1MrdFJ3cm9TMXVROW0xYmtEekRrQytoV1JN?=
 =?utf-8?B?dnp6QUhSOG0zNFRrOVYwK1FpUzgzTXNnZEY4bUdmRTdiYjZvSTVFMklqSjdm?=
 =?utf-8?B?WHBpOTNvTzVnSnFOaThTZXh6TzVmb3QrUHZFSjNFZHE4ODU4d2dITHhQVEpk?=
 =?utf-8?B?YXRFMUVRZXlpclk2QkZxb1M2bVRMQTl0TjMrTldzSEJCbWpwNzdJSWIrT0R0?=
 =?utf-8?B?amRTWUNDUSt5UkJpZUM2cUErMC9haVdMbktiU3BtYk1LVjN5NWJESFloTGRr?=
 =?utf-8?B?UlhROFpjOEdKUjh6WXJZMzZFZnFHU1JzWFBZcXptKy9ZMXNES0NYRXRoeExL?=
 =?utf-8?B?QUs3b2l5YjhRNmZJaFZBV3lIdWE5ZkFEMUsxTjIxQnJLMEFuTGdwTUE0VTBO?=
 =?utf-8?B?aEpCVnRidjVlRUNsZXBBM1ZsRU85ZEhHdlpyK1ZrSDA4dGJ5WDFGaGdKeG85?=
 =?utf-8?B?NW9Zd205dWlTNnAxY0JhalF4QTJBanpDbjBSb1JxNkJGRjVvL3dFckx6WkVI?=
 =?utf-8?B?cHZxdCtFSDg0bjRBSTV0ZXhqWVlnYWNweFFWTjBRbUlpZHJESExnWncxaWor?=
 =?utf-8?B?TzBQMzFWNWlKbWhOSDNMcFVkQmxUYUoweG1zNDlJQmZUZ0RxZTNqVnorMUln?=
 =?utf-8?B?TWczbm1ubFpoRU5mdHVlZkhKelhmNzFQUmZRb1VFYzRUZGxnbzhQYVVWbUwv?=
 =?utf-8?B?M2x0NStFVnhld05oeSszTTE1OHB5VTl5S2xld29mcS9XSWFuNkg3bGUweVdD?=
 =?utf-8?B?S1p2b3cwcTgvN2dIYTczNWhJL2JvSGx2MGhJK2NWQjBsYXRsYW1zenFUSDRP?=
 =?utf-8?B?dFVmMTBTeGpkRTVBNHZVbXJmSmdiWk1naGtEYnhMcEdIQlozUlJHTjVSR04x?=
 =?utf-8?B?T1FQWko1OUM3MlArMzdBOEhrUlRxaVBXMGhFRHZtbWtkenN3MUNlV2ZtdXoy?=
 =?utf-8?B?QjBSKzROS3RjeVoreDhHN21ZVFdScXRZZU8vVE1HSjV2WGVvckNjR0tjaHZY?=
 =?utf-8?B?MkFVRGVZNmEvUEdER1lHK1BpdUY2b20rS1pTWWsyRkdKU2d4b29ZRDUvNDNU?=
 =?utf-8?B?NDR1RjdMdFo2U3VabllScnRmRjYxbldud3RKb3hKdGMvc0JVekw0SXgvdldP?=
 =?utf-8?B?empCMTJEb2ZFdDUxZXV2eWM3NFJHaW9XeGR6WGozT2FWRjlYYVFjaVptSUdV?=
 =?utf-8?Q?ED7I06XyzA+sa6vM=3D?=
X-Exchange-RoutingPolicyChecked: JZsI/M7RX4CPE6LnAT4ed2Id6+VRsDruHfK+R4LsThlkstOXqZMEt/YXFwaQ2WNuo6VeITgu0bzP5IRK9UfnCxep3nlngXJqarK1YWsAQM7vN4sVKvzX5VjHFAHClHrjWhEdE/0RuWiTU2crU5hXlQKryvpN/a3BZy7Jeeo/w8W+uYlXfxIHLYZ767VK5v6LSEcw8qESqsK1sw1+LTifmMDAtjnL3K8tmzAO7y4P1cwTAwwOiPfv1ZKOLqiRQhhDd0df0RTJyXyH6a9V+Fq+UzwjRA/p0lpR4qfXN5r68wS2fpQwP/O/ev1Hn/eY6wbzvsVNr58jsDOHMpoLFDFDnA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a854359-6ba8-4743-ce27-08df5d61699e
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:48:27.9283
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0knT+rRpLM8Ci3Cfda78P6TlVXrlW4VO+4elRfPS9M005pT0xvDHWvhgDX7CahtQ3NoqWbqKB+WyzzMtaA5ifwVOKAOiAFgMHtjJPOfbNQo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4553
X-OriginatorOrg: intel.com



On 11/25/2026 9:25 PM, Przemek Kitszel wrote:
> On 11/26/26 3:34 AM, Soheil Hassas Yeganeh (Anthropic) wrote:
>> Commit 43b67308df98 ("idpf: refactor remaining virtchnl messages")
>> started copying rx_errors from the VIRTCHNL2_OP_GET_STATS reply, but
>> stopped copying rx_overflow_drop and rx_invalid_frame_length. Since
>> v6.9, rx_over_errors and rx_length_errors are always 0.
>>
>> Add them back. Leave rx_errors and rx_dropped as they are: virtchnl2.h
>> does not say whether the device already includes these drops in them.
>>
>> Tested in a QEMU guest whose kernel was modified to carry a test-only
>> emulation of the device that sets both fields: the counters read 0
>> without this patch and the set values with it. Not tested on hardware,
>> and no selftests were run. A kprobe on one machine (x86_64, 6.18-based
>> kernel) showed both fields of the reply at 0, so we have not observed
>> a drop that went unreported.
>>
>> Found by an LLM reading the stats code while we were debugging Rx loss
>> on machines in real use.
>>
>> Fixes: 43b67308df98 ("idpf: refactor remaining virtchnl messages")
>> Signed-off-by: Soheil Hassas Yeganeh (Anthropic) <soheil.kdev@gmail.com>
> 
> This is indeed adhering to the spec, per comment above struct
> rtnl_link_stats64. And you have correctly picked offending commit.
> There is also almost no risk, as you only bring back two specialized
> error counters, leaving the total rx err counter as is.
> 
> Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>

Hi Soheil,

Could you collect the ack and resend targeting net?

Thanks,
Tony
