Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389671;
	b=dS1kUgr0OwEtaim4hvTLQ90PhwxjfSTIlSInlNKkzWprDvfp6lo3P+ECgC6j6kiv8nZ5
	 gdvbQhzxkH99OQu4bVIld4i3yJGVznvqK2JhMcOH0UmGT0bIcnNvbp7G3gzL/Zzr1qsXa
	 r/gVVOOejhH19Gmw5ABP9Q9JlJ+YKvFQ61EhR8YVOjiP0AkEXVWAnss5vMyuKKMxYiF8i
	 OEgjUfd37UbJkivLxrbvx7Z0O7WgmYtjuwLykgH2QAyv4jOwrHssYDJZDo0u7DScnOdXl
	 Zeq9w8BRhbAUY7LJJeFt+QhYp3W1aZgfiTE7aQFjPH+HPLwgNaNHJy+J0LQHp8NPKHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389671;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=DD0i9Rxkt4eUCvclylyeT3KIBoV3Q2xevEBEpaso0A0=;
	b=qNdjlMZo7HUC2IslNfCin3PMCeTmXu2U4JNkFgyo97k/lHw+wFksAJsZ9ISEgLVi4iNV
	 654BYX+m+Ic69LGLmEY9nTdc4AaF36e+r9bbdiSUSd/LV9K/Pi/mVKIxxAZWmBbrhZx+f
	 7OM82698oKdDbaBw2coImTp9Lzwt6x61f0D6GHH2zMsZ80vmyUStsxpogrF3DnCvSprFc
	 exokJSpGGHyi0ke4U+SXQbto1uo6Pi9D2B+PjHLSwfaG/HjsH4SWsru9L7OYT/xbvMzYd
	 7qpH5D2qaOU+w9UY2P3cpyFptrVIF7ac45b3Dc5TjXSxY6QnEgAu/pX73NZIBmNzisA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q2mhNKE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60E9606A339
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 13:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E60E9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q2mhNKE4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796389671; x=1827925671;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=DD0i9Rxkt4eUCvclylyeT3KIBoV3Q2xevEBEpaso0A0=;
  b=Q2mhNKE4sCkglBvvW/AM8nCdWLPlIUWj1rq/bdfynUrjt4GU8GfNAawY
   ZTUOwQtW2txLzisPuEq2W86dYyx1oUVF2WOmbn7lWdXAGyX/j6ho6tHlL
   24SxRL1W49MiitjFDmvjZ2WBd9Zp030WYJejk3uHVJ6X7nyscoHEG4Urg
   rbduXi9z+w8iyrPcKdDPP9q7EznvE9NFPcJRBwkxxw61UNSx3iBuqiTw5
   3T3qPz2D7pMNHUNVFDRn+8uV+bgskglK/7+yrRNiv+j1CBW0LZYgGb2Qe
   cb2F/14N9161me51AVsQwizIqmHl6j19MdA47ynB7x38QrMJJ260pe+TQ
   Q==;
X-CSE-ConnectionGUID: KmyTgc85TIKnBz+N89ojlQ==
X-CSE-MsgGUID: oulM4jFNTMyKScu5UydCaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5254643"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5254643"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:41:19 -0800
X-CSE-ConnectionGUID: 7vaSmhgpRYWbDXFdDmP+bQ==
X-CSE-MsgGUID: ChxQONFFTMKlzqzM8okDiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13938237"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:41:19 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:41:18 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 04:41:18 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.0) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:41:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u9kvfK9Nypffaruhm0f8AdTT1puxQJTRV7fM1lB1ngqLwi2sPaXv1Arm+0oit5LHPRu4oashWd6qJOfkn8n9Cq+3r1uqWnwszmxWGUq0kOVQBZ7EuCfyfDprL34X2yHBS9/9iqmLfW3DnVzMJkP/jlIYDLXJFPcrjl4j9h0lRurMVTpJBMOVb8y846S+GL2zQc0gDnVZxG2q/kDceTk/V+x7BEP41sbDFGQYM9uBaEMaWsz50cBt8DSkTPy8UF5A2gmcP7iY73mrI7PyHjBUHfFLLcaRixnnDz1h7f0xsriZnKGcwe3EfcyBRryxd/8QKXx3D3J8+dzCL5qgLRozlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DD0i9Rxkt4eUCvclylyeT3KIBoV3Q2xevEBEpaso0A0=;
 b=gQb7DVHsdcVHjSyK97ornoQrqTwsQrnZCpdV+XgSaBEjEkTKJoUfBMkpUuF9xc3gSjZsrCj2wreY5Uigz0SLxzAUP66NO7nyu/i8kxecCsgrZRcSrpGcCHSvauGZwdELpoaKhZJNRvdzzn7E7sXSSttLXwSKZ88GQrDXJgmsjpKnsq/Am6le7MqLesyui6GHY8FvoGg1gUAdHvyE1QCbo+4nXzbdtpf5nYNuyJnQLqaMLzuCnk3kKNwpvG7FrRakWcQ59+hPr9jbVyGJ8fUnxhOysWKsHZjDDq9IBPjV/DkDS/Y2S7K4LprBJKtX9nrXThgAbMNzgC/0gj3aiAGCfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by CO1PR11MB5041.namprd11.prod.outlook.com (2603:10b6:303:90::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:41:15 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 12:41:14 +0000
Message-ID: <17314ff2-9e16-4300-ad5f-cdabf218133e@intel.com>
Date: Fri, 4 Dec 2026 13:41:08 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/3] ice: lock VF config while changing its MSI-X
 vector count
To: <netdev-bot+sashiko@kernel.org>, <willemb@google.com>, <pabeni@redhat.com>
CC: <netdev@vger.kernel.org>, <donald.hunter@gmail.com>, <jiri@resnulli.us>,
	<intel-wired-lan@lists.osuosl.org>, <anthony.l.nguyen@intel.com>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<horms@kernel.org>, <andrew+netdev@lunn.ch>, <poros@redhat.com>
References: <20261202124956.18277-3-przemyslaw.kitszel@intel.com>
 <179630471576.3146.16306536090827178112@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179630471576.3146.16306536090827178112@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB9PR02CA0024.eurprd02.prod.outlook.com
 (2603:10a6:10:1d9::29) To LV3PR11MB8508.namprd11.prod.outlook.com
 (2603:10b6:408:1b4::8)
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|CO1PR11MB5041:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f81cb7d-1a16-4255-5632-08df5203e242
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: oJzTEZSaNy1qVSpNAEROVPjhNjWu+/7lhN71OH1IQTWyrql9Ls0KVp6w4Bo/RRQxTNvgI5OedHyVH4nqKpM3EGWr+5I65scJwAwQ1BoNiAbqs8YUqXad/noF8AsJS84ENOPf8Kql5kCWQIwGBjKYSD7hvBvyuWuZehAoQ2dhRc+2eI2ofyD+HGS0904pvclc50K+JeGo/QhBLGuT3n7UjyXsBJyT3qttMXt2bYZIulkOlGnarl8zN6MY2Zw76TxIqpuD6J1FM85Dh0RybH4cABVAgpQHbcgzNRrXixvICxPrvm/HRVsX3vudpg6yVpccdLhNRY+rd8+OwvHfXoV6dZwPgRC5ak4dVp0ahWrdW2JJL9gRP7O6l4Uw+aU2npXKDd+mmon+N661yJHQvdZokoyqv5A3mDynPGXD4uLIkVoO2lMhBakII32znYIZxcm2Ky2+haay2FvX1btQ/uE4YsuWNonU7nls69LniRh8vsdRoyi3iUHjVU1+SqwwM0anCJa4BI8KkYRLzW3SKP4ugYR/SxDBbQ3RoIA+wiir2Y8rhtr8ddBbcTxMm9D1GdoB1nphKgMYg+lAdnBzfH7aX1WT+gRF5JsW4SKcAdTUIe58LAh/6EGF1lj+A+P9l9Q+wrra73OLTwMgQIeIM2djiBEIpo50H6xZOR2lHSBnNvk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZHVuVlRlRzJoU0ZaQkZKZ1N4NklZbUlYeVBQNFFmQVB1UDRpNmJJNEFZTzBl?=
 =?utf-8?B?bHgzcTU1RmZxb0R5akkrYU0vTlpzcHlXbHRMSFpZenZlRjdsRGNWck1XVDYz?=
 =?utf-8?B?M0daOU53S0xCWFR5eEUySjRrQ2RnSUtURTBKL2l3aWJQbU9qa0psWlBCYWlF?=
 =?utf-8?B?YXp4aEVrTCtRZWVHRUxZenBuZ3lJd2ZVeS84MWoxUng2WHg5cGdBOGhodHRY?=
 =?utf-8?B?akRvVjg2V0NMeWNPZFh1aW4zbE93WU5XZ3VXODg3OXk0L2VDdU1uNGNZVXc1?=
 =?utf-8?B?NmFzWE5IdXdZUnJlZFA4OGRTa3M4R2U3WkhpME8veEl4b21GSGRudTF6WGh3?=
 =?utf-8?B?V21qdktqSGxjWHJUR1ByRnhDZDhqVkt5RHR2THMyL2tTSXYrUmNha080bSt2?=
 =?utf-8?B?RHBBWlZIOW5tTGxOdGk4NjEwcGR0N0x4Zi8vM0xHV0RjUWE1TEczYnp5YVQ0?=
 =?utf-8?B?cDBRU0RaVlVSSm4yNFpya3ZlRmYwV21wY0NzOFZGWXVXbjBHenFSU3IvK21I?=
 =?utf-8?B?WmRJN0hwaCtLM3k3OXFmckRGRUdVeDhSZTJwM2swQVlmL0hxNS9adG0rY1JB?=
 =?utf-8?B?U04xSGF5UTdtZzNJbVUzbU82blB4bC9mM1oyMERuUjRyQ2VoTWxidkdnWitL?=
 =?utf-8?B?Sm9VK0NkNjhxWGF6aTFGemVQSFNmWThnNmZTMzFFZjVYWkVXUGxoYVdRaDdm?=
 =?utf-8?B?WG9remliWVBsZ215bmVQYUxjcFBMZjNXT0dHY2dzL0JUTEVnTkRFVmQyT2pB?=
 =?utf-8?B?ZFdrUEgvTm1VeDBQY3E2dENDQlp4dlFydEVKWUdsN0U3NjFia21VS0E5K09Y?=
 =?utf-8?B?VkJyU2lOM1hlUWErVWxFSGVpTkJ1RjlONklMek5DMldtc0pxT003ZE1JZHMy?=
 =?utf-8?B?bjZXdDZ6c3NZbndvMDVlRzlIaWV4NlU1ay9FNUE0S0NGcFlSYlRkQ2lqeXhR?=
 =?utf-8?B?WEYwV0RwRkt4aEI4OExpSURyRitmRUorUmpKajhQbExBNjk1RE5mY05mYXFZ?=
 =?utf-8?B?VUJEemkxNkZ0RTlITEpCY1JWd2tDT0ZDRWhTUWlCS2JyUmFER0pRaExzK29P?=
 =?utf-8?B?UHhMS2gxeklDQVFwZTB2NmFzKzFaVWNyRzVMSytHZnRtZmhUV01uNzlMREFu?=
 =?utf-8?B?Q3lTRkhWNU54bXdJYnBmUzZSc0NCWVFtZkE0V3E5eGlWdUVmL0FqcldlWTZw?=
 =?utf-8?B?U3RnL2lwUnE4UzZ2THd4R0kzYzY1S3dwWDRtbFBkTFhDenQ4bS94d2taWklx?=
 =?utf-8?B?eDlRUmJjWFNQNG4rZm9qLy9DNVdIdnlaUElaQ3BCdThDNDcwV2FFcld6azBO?=
 =?utf-8?B?Y0lDVGFFc01NNXZwbjVLdUpjbEloQ1MxQjVDSXhHNXp5TjVBZ2FHVis0TXRU?=
 =?utf-8?B?cE5lQXdQdjhwdWFDUnlpYTZ4bFBjVFFkRGtaR1FQSmMzaTJNUDc1MXljbFlY?=
 =?utf-8?B?OUtHMUJIL1RHbHdMQzJaM1NQWVZNQ05EbjNHZHVkd3BjMkZiNWZPRDk2SDVo?=
 =?utf-8?B?M3Bsb0s4TmRyK01xTEFqS2xPS3VleFI5bEIzV0lORmxPeGx6bkVQN0lLS1hv?=
 =?utf-8?B?RmtyWXVVZVFkd0kvRFRyUExaa0ZmbkhIZ3l0Q3htcHozK01odGJkZ0RVSVVP?=
 =?utf-8?B?bWJPTFpueDJsL25FcXlSY2ZmbnFCU0tXYmZDQkdxNjFzMTVZNU9HNWlrWFd4?=
 =?utf-8?B?QUF1NncvSEQ4YVBzNlRXQzVvSUFJTzVZRWE2ZWR5UWlINnNZOWRrWlJwdTRD?=
 =?utf-8?B?K1RReXJpRWU1L3NaaWQ0T3RBdGMwZ1VWQmJ0anpkcHltNzk2UGpuYjM5c3hR?=
 =?utf-8?B?djhhRFY0ZmFyQnh5bklyTys0dkVkM25vNEFIK01Za0VMbERxYWVGVjJZYys5?=
 =?utf-8?B?REtBU3NjdUVTN003cnpHR3VYdmtOWmh5MGIzQWg2eFBxNDVQRkdIYTNYbmlR?=
 =?utf-8?B?NitrQjYrYnRBeEVzTkhCRll0WkcvN0pzeFZRUzByM1g1ZmtqaTkzakNHRFpj?=
 =?utf-8?B?TXFicFhoTUN3OFNSdGZUMU5NQlF3b2V3cXBOME9EOFNGNzNGbGRkbXV1cEpB?=
 =?utf-8?B?ejVzYm12UElxODkrOFptKzkrdXRGb1N0amN1U0VvSm1CZWxnMzJla1gyTzl4?=
 =?utf-8?B?QkpodlhLUkJhRlJPNmN6MHRsSVFZUWRGUUdGSU1sV2ZPS2h2cWRRS3YrSGdB?=
 =?utf-8?B?NGwweWZ0b2I1Y0R3TkRFSVduUjVFU21qVUpLeWFRYlRkRGVjVWJmZFpkTlhH?=
 =?utf-8?B?ak1sZ1MvekJyMjBmaDRwb0phRmxnZy8wM0FEOFpBNUpVdEh4KzZJclhCOWh1?=
 =?utf-8?B?ZFNoWFJ6Y2JiVFJpVXMzZk9pejRCb2NYVEFYbUYxRy9maEkvY0lUMnhraEFE?=
 =?utf-8?Q?+xUj+FpJiNu6SI4M=3D?=
X-Exchange-RoutingPolicyChecked: Ux/cfCpvz7800cLsKXuAjq+NcNNc4UwpvlDPFO9PVUdOzsM5FT/FGxLqQRD7dUtUUaJ4GjSjEWHv66Q5IW1Plv/WuV2XqEbmfqquqvd+2TfDJM8ntR9uijH4aIPnY5TFG/1npc4unVpI7PJggYz/1BTwfkEvTqcWM+26Y0eQjQOptsnh1x7+wrHMNggZONp4sz69SPsnIC2c7g12EQLU7q+hNfQuYWVBP9xuz/kBc13FGP1pI5GR6cDvGf3UI3uGoTuKbCEB2FHMH2wfZ92vaW1GmWBZb5+mJ617S6zEyYgcIn57y57yhZiPPOYC6PM/+5a0jzOTwk+fS1wjvv+xhg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f81cb7d-1a16-4255-5632-08df5203e242
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:41:14.6194
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u2/kRtzgtlrqnL6X7VXIrOoc5QPlEetG0rMqxLO7Yhes13uN24W3dwouOaMOcQLUYLXR60mpHWS8r47tsWv8xxl7acBIFF66rKWRgLCyfCM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5041
X-OriginatorOrg: intel.com

On 12/3/26 2:31 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 (2) · Medium: 0 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The patch serializes ice_sriov_set_msix_vec_count() against
>    resets of the target VF only.

Right, that is the scope of this fix: the reported oops is a race
between the MSI-X change and a reset of the same VF. The other inactive
VFs are remapped without their cfg_lock since 05c16687e0cc, this patch
does not change that.

So the issue is pre-existing.

> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but it is a memory
>    corruption bug on the same function's error path.
> - [High] This problem wasn't introduced by this patch, but it is a NULL-
>    pointer oops on the error path the patch now wraps in cfg_lock.

Both are on error paths that were there before, also out of scope here.

I've tried to expand this commit to cover more fixes, but sadly it only
opened a can of worms resulting in "3 fixes in one commit plus 2 more
commits", and local sashiko kept reporting errors on it anyway.

sashiko.dev report on this patch also points a pre-existing bug.

--

Please merge this, as it fixes reproducible problem, that would only be
amplified by my XLVF series.
