Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510146;
	b=HGHdBcdojXakYW4n11jL+u4Nm0e1Vi+yENkb6p6hEjO+f4ReGqFgTm6xGrHN/csFimSx
	 kYYl0+Mu1G7t+3ZM14VjbdpVM0tnPVHU6ipEc33Lld/u9N+RlaOijh6i5Z5L4U8NvHj/B
	 lU9/wAue2kQA+wj+6yTQKHDsaoQ3rkx0v9Tl6PhenMyGONjH4Bv7k2rXjeSuJbZVRUa1U
	 oL5q4zKd6xcjN/ekTLgmr9+fTjueZRCWGeEtfwtaDOlGZx5VhVMVCSXqrYBTnPhhzLYUU
	 LR3DAVoATEKa5xL19wyJamrYq18L+A7cXakO3rC+eN9xBd8iM7w6DkeuLuO5Ay9sSIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510146;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=OhzP/s5dAxV+39LbyakPZ2MpmOSkPeY17NUPX/SUqfM=;
	b=wLoDvxEg5yDBTlG7xTuC3rkOiX0nbHyd3Xcye31MbRZoi7aBFvwU9lIYkLTE+T3CAQLf
	 lbH7HEdP4a4MLKgJ8Qystk1+A3vOtEg60scp27ZPivEZ+D5sD0thzFD4SUovak335bm5p
	 sdO892Xkdz5mco97WT7w+JinA/SodT0IZe1MqnY6dj17MJhHPHK2RIza8w8kvxWiabwb5
	 gFz+kgXzQFyK3LJ86iwjW0a0q+LM8dksEFEiCcLdHyRgwDqsqEFbAMoje6umgKpD8S7YU
	 4cunRxAhBeZaVMes2hqLUdS22wDkwM7hUZHe4OGFFDajf9WFr/iuDzuE49GbVSA6xww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFITpLnX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A150606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A150606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFITpLnX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797510146; x=1829046146;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=OhzP/s5dAxV+39LbyakPZ2MpmOSkPeY17NUPX/SUqfM=;
  b=QFITpLnXWZ24nOtB8uhHieB7OiNxAxH2szn4pCiMGs/+9b50ak2FP6up
   kPOD8X5TUAJddbYlRdDVQDZ6yaAmdR33fOmHW4bqMLPFaJL08vIjHITgq
   bnyC8L1ypKi9mqmOQp1ZdLn0XuM3XWj4hk4SgsdtAX9WwegvVTalyb6BC
   TB29lCCxIo/oUrxkY8eFUMKIFjvM6RF6D/RRdcRLMi7WGb9jjhfYL3pu6
   7GIYGy0L9zb0UcKLtTKuoVGpJ+5k1pm7IYUzEdpaRQvXbehLSuJDT9CQO
   GzcunQpo4wO+JDHt6g9lIHlDHCQDcVVCWLYMVcAfwPQsElv2oLjhVzcBM
   Q==;
X-CSE-ConnectionGUID: Q+zeBr5BRmaaC9TILR+SVA==
X-CSE-MsgGUID: kneJT8wBRW25wdVz0Q27BQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6623904"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6623904"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:22:19 -0800
X-CSE-ConnectionGUID: h9jSeUcnTqyMg8mIoAmROA==
X-CSE-MsgGUID: SYnJw9dXTbqNUysBohzkow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17637708"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:22:19 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:22:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 04:22:18 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.24) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:22:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HZ4q+IfV8cF1co2Sv3Tv7qlrcKNTwR/t2dyCu816uXpblwabidd31J8b8q2Qx5pj+2HL43HF0sqMUD0nxGvzlnfIzQExH3rkHV88gC6R4Zuy1eSYieNsrgjb9jV/mfoUEQty9xWtqzmn+Zah/5lL/btjEUOTmJooh9Ma1H1G/O+M9m8/75/nzyuzkNUhpT/QFCXyDMgAwqrPX6OEhfXMGpuHQ+FP0xQiCo3EMXu1h/vIUc+zND8rQhXwAmcKVK2HMZnP0BP5fcFtgzfDpdEG//RiarE0XTmxgqZX5Z7yf9R2rlAA3MD7lPQmdMQDjBgaoldT5i9RyMwfKlQXD/MF2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OhzP/s5dAxV+39LbyakPZ2MpmOSkPeY17NUPX/SUqfM=;
 b=eXfaexFUI9YHl69nyPx/25hbKbMP6nIoVMtAkaKh54leBHfU/DgnkrGRjX2o12/T6bLAgnreU4+5lFfLCPvsOw2f4eyiFpF2TCedzGuD5s5qULmFLWHk1pmuUUI0Yx/+T9FPpQNVfu5QqsNkKfbcqwX79p//TrAHTBvj1Ic3xu3uhxa5SsgMpjYYjKxyqLqXykeMZqO+9eadzQjHdHOfw+zte06uuF7PLCcfLQc1DBXglbE1O/VKi2eRQjWzcVDayV7F4tf6CmCtE3+aN4CPPh2wp/pjvMLSlwJX0NsrjG/HKCq1gotU8z9LdSNGXf+N5gHN/LKmEFqk/gagkRaOZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by PH8PR11MB7117.namprd11.prod.outlook.com (2603:10b6:510:217::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:22:09 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 12:22:09 +0000
Message-ID: <304b7191-4bbb-45d5-a8a8-bbf28868d6e5@intel.com>
Date: Thu, 17 Dec 2026 13:29:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] ice: make devlink param to configure misc ITR
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>, Tony Nguyen
	<anthony.l.nguyen@intel.com>, Aleksandr Loktionov
	<aleksandr.loktionov@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
CC: Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>, "Paolo
 Abeni" <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "Eric
 Dumazet" <edumazet@kernel.org>, <netdev@vger.kernel.org>,
	<intel-wired-lan@lists.osuosl.org>
References: <20261216235204.2366330-1-vadim.fedorenko@linux.dev>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <20261216235204.2366330-1-vadim.fedorenko@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0168.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35d::11) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|PH8PR11MB7117:EE_
X-MS-Office365-Filtering-Correlation-Id: d28e50e8-bde1-4e9d-a8c7-08df5c385ed0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|3023799007|18002099003|22082099003|261022075727099003|261026121527099003|261102123227099003|261021121427099003|261009220027099003|261009221227099003|261009223327099003|261009223027099003|261009221727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1VHu0x7PmfFMeoWOXVgd7vuiWNgtGbk7xSA+fdihljcycCIjTPunCdwZjHwkQ87MbTHm66jn9m3XQqZlFBl6baW6tPX5khlKg3cPYuTqFPUlXzK7agV1Zs6T35IzAjUVkpSlcAL3SfY2P6hzFzxlXHBswwHian4oOE9NwPVRJslxboArFabxqD3W6C41KkXbXL+k2bu8Xf+Xr3DYtiOnR1/LsERXNSj/jmKH31ZrcAjoJMPVANausMJ2rCfA8KzW5mZym/+mEmnPTbMonPtBU/5ceHGbvID/N1OW5Lxb4/FN9Y2FEVlRw9xT1pXNSF+Zo7yfrmcQ0m1yHApZhjuVBoJxtaEVJgiracPDPrlWMBwGfRm15NdmFKP4WFlxNVd7A00YEhDOJoebMU+BxL1fGCM3M54DYznYBLyxKCWKDpN95Iy6Nk4F6ehdO6qgbb1N+GLmPex2puFQ2B6zx8LQR6BG+V5pqaHZDDBlgg5WGwwjXkeCS1421nS2944m33rg+Xc7K2IPsMKn+vxvpPZ5RYk+dTynS5uj1sc8UGy2WZggIw8mh4UvQRITWXj+q9jZ/qOHFGZx/n3rx+ACHSBjDTUZrgEM/jYeI3Gv21lMyJ94Rk1Y1souk7opxZLK5H3cYNvwrdHx3x55ObG+cqqFcmQHLBGN0vf0xIvKDSSUrj4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(3023799007)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009223027099003)(261009221727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dGV1ejZZKzRTQ0kvUWljV3c2SmN4SHQ5ZGdmNlBiUUx4WDhoOU5mcDRrVTk3?=
 =?utf-8?B?SXdRMDMzZGlyQk5QcGRTcjhTd09IOVA4TnFpRWFMRlczYkREa0dIakJ2RW9B?=
 =?utf-8?B?Rkx4TW5LWEJHQ1AzdkhueEF4TWRoaGJlZUxTa3ZCdkl2ajRXTEdTNkN1bjgy?=
 =?utf-8?B?aHpEWmlxWDlFd3dBcnhJWlVjOUptbjRNTHZlbWJsVHUyTVZleFl1U3E5T1Vy?=
 =?utf-8?B?TUtDK1JVa1NoSkU4aXZGd2hYT1hMNGora1JNSGo5bVZwL2VzV2laam9GdHc2?=
 =?utf-8?B?emZMbWswSHRYWnNTTXFFbjAwbHlRV1hGRUlaN0Q1emNEVDRoU2Q5Q2FFT0k2?=
 =?utf-8?B?MG9PNi9vYURTMnRZN21aSllxT3pya0w0bHE3ZkVTR2FhM3BRQkJHc3oxSGtO?=
 =?utf-8?B?bTVKRUVBUnhZZlQzVzlwY0xOSS9NZFZvaTg0YzljVGI1djl5cG85bTFCZGVH?=
 =?utf-8?B?Z2tSS0xhV0I2cGtHZTFUODJnL0pZaEdTQkFLbTdJZFlEWG5OWnA2Qy9zVGNY?=
 =?utf-8?B?Q2ZXT1NlNjdBcXJPZXoyc2dNOFRUdUQzeXI0aEsxZm83UGZDZWphYlFINVE2?=
 =?utf-8?B?NHI1bERoV2VKRkk0SksyUnkxbmpWbnBScGdmdGJBQWZ1b3Fia05KMUloaE9t?=
 =?utf-8?B?NExxWllTQThtbElZOStVMHJFMTZ4eWpoMEtkeEgxM0JpQmFTYkF6MnJLSHJn?=
 =?utf-8?B?ZWhaZ3ltdnJRWE9lR0FqcnlvajM2d29hTmd6Vy82djJWTGpYSkE4U0l4R2lE?=
 =?utf-8?B?RUlvRnJVLzMvWHk0a2pCaWVBejlTb3BMQXUxOUZyTmpkTTAwNHF0TExJRGlP?=
 =?utf-8?B?QmxYNmZQaXBhRHQvUEhMTHR4clFJR3llb2o0VUpVcVZqNkhNbUlubnZiTFZy?=
 =?utf-8?B?Z0YrOGZDdlBSSU1EK2kxU2FRV1RkT1NKTTNkNk9VVXlQZTNzY202ZHBTaHhs?=
 =?utf-8?B?N09lSndZMGdnbmR1akdBREhSSDVQQ21UbzBvVm5GbUt4aTB4Wjd4S3hmVDJn?=
 =?utf-8?B?azlVRnRpNHUxNG0wVVJMVThqL1NZbmljczlDZVo1MkJwRU9kTWo1SjV1WHdC?=
 =?utf-8?B?bU1WczZ4cHMxcTN1UEc0aUh6U1NjZG1ycEd0ejBOOGErR3VJWk1TMWRma0hu?=
 =?utf-8?B?Ymg3dGRLS1BLKytWSjV0TXo2dE1BVW8yNjRuc3BnRTErN0tIelJJY2FrNGZT?=
 =?utf-8?B?T0c1dlFPYi90UmlJR1FDdjdaV1RJVU1adi9laGNwY0IyUnA1YVBvVG5KMnM2?=
 =?utf-8?B?dlgycXZrQXEwWXVrTmdKY01QODU3NGZoTFFBZ04zcFVsVlpqVHlmbU1TNkF3?=
 =?utf-8?B?OXhISEJOMEE5Uk5naG1LNTBrUGdNSFpLbWs0aDluVDNNNXNEZ2VZeXlEY294?=
 =?utf-8?B?U2UyMDVJQmdCais2bEt4R2dYWE1ueHpBMS9OK1lJWjJrYjhvS3J1OG1uUzRw?=
 =?utf-8?B?ck1aUXRsSjFwZHpzcVcrVmhtWmlOb2U0YlFORVorV1NvbFFWWGhBdXBUdlZV?=
 =?utf-8?B?a1FKVDdNUFFqck9ScjJsazAyeVliMGs2Yi9zWFNKM1grVDFHdmd1aXVMcXhk?=
 =?utf-8?B?YXB6Z0hUbG5PMGNxY3hYM2RjNWk2MXBBSnBIbFJIc2dYOXVYczBSSFNHa0cv?=
 =?utf-8?B?bVdOVDJsTzJCcVkyM1BtTE1LSm1rYzBid2U1R211SU1ETFhMK2Z5Sm5UdEhC?=
 =?utf-8?B?YVp1cW5HYWlvWlhpWW1vQmpYSnBBVGNJNkhFV0FzR3FPeWs0S25lYllFNnZB?=
 =?utf-8?B?R0hTWm5GMjMrU0pwQ3Q2M0h6SkdUdS85Y2F2UlB3KzhCbUFDT0tLSEZPczJz?=
 =?utf-8?B?T1BiZGNPZkJmY1hVT2ZnY3F6akk2UldxRi9UU25xOXJiYk9xYzdFQWVRazRi?=
 =?utf-8?B?WDFVRU9CSURZaUU4ekxoWGdpT2Z5ZGF6eFRoOW9XbmM1UzZLdmVwZDN1dWlr?=
 =?utf-8?B?cmlpSmJMa0dndUxGeFh4d2lKQVgxMFI0RUw2UXVaeVJ0bVI0RFJNeXRtUHMr?=
 =?utf-8?B?enFmYmNhbTVoZ2tYLzd3MFBXNVhqUDRSaTBaMm1ZNmM1NW1uVXhQNEdRTjlL?=
 =?utf-8?B?ZURyTUZlS3dvckVsQTZVZDRWMGVQZUgzd0gxcTA3RGRXNlIxWitqOW5qUjZy?=
 =?utf-8?B?WlVCMUpZNXFnaVZxQkZtbUc3WXo0c090QU9pcHl2NnFCTGNiZlJrdjl5Q1lu?=
 =?utf-8?B?b3FMZmFualE0RkZNejUrK2JSMkZ1WkJTazdOcHJ0M2haellXbjc5Qllab3Jq?=
 =?utf-8?B?cXpYeW1kazlySHc1Y0FKYXd2Ulg1dVAwOStuRy9VZld3dkZaREJDcFF3ZXho?=
 =?utf-8?B?OWY1b2FCRU1LRlBZblhRRkp2dFdHbGNtaWpiV0ZXUHErSVlNdjNDRlI0UldM?=
 =?utf-8?Q?MvTkdD/pSW/X4fIw=3D?=
X-Exchange-RoutingPolicyChecked: QR0hGygbzIV5dxRKGUBYxiqrU+NmDaFVJFNuPFUV50TMyEZlPoLwH4NLzSW3Iexi3aYOwvrktKfIdHpsBOpJGrWk6Xg4eqEF9j7STlBt1fSjVNkyZSL5QhGOU4jfkYPmPy9Pmg/mLlnKyB5YP4sQePuQQAV7Dg0AUQ3k0VynVuSDRjNJ55b5e555lI8IM1/XurkQSrAn+vzAlCxq4Ani51iyBHHjniLEJ0zBnmMPCOGGyX4pWKqABbhrTj/R/A9mbO4iQSdpuIkLxtp8wHBjuxRbCQcyw7NmOatX+SSF7D2pgDr1gIMnS9rstkrU8jCNp0TqHGhACdgqZQuSAndLEw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d28e50e8-bde1-4e9d-a8c7-08df5c385ed0
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:22:09.2247
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z0vJWEZY5183GqQk3lVQAh1auP1RURa27jD8JM2SnOpuTtEQRaBvBeyTx7mGJKbV1DYIKwT+xMUyTKalRX7NawgGn+yEKIW9Ehp4cMJFxZI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7117
X-OriginatorOrg: intel.com

On 12/17/26 12:52 AM, Vadim Fedorenko wrote:
> ICE driver processes Tx hardware timestamps in the misc hardirq.
> At 124us the hardware holds ready timestamps long enough to cap
> the Tx timestamp rate on high pps rates. Make the rate configurable
> through devlink param with the range of 24 to 124 us keeping 124 us
> as default. The low limit of 24 us was figured during extensive tests
> and lower values showed no improvements.
> 
> Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
> ---
>   Documentation/networking/devlink/ice.rst      |  3 +
>   .../net/ethernet/intel/ice/devlink/devlink.c  | 65 +++++++++++++++++++
>   drivers/net/ethernet/intel/ice/ice_txrx.h     |  1 +
>   3 files changed, 69 insertions(+)

looks good, and it is an opt-in, so low risk
Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>

> 
> diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
> index 792e9f8c846a..4b1af6647add 100644
> --- a/Documentation/networking/devlink/ice.rst
> +++ b/Documentation/networking/devlink/ice.rst
> @@ -79,6 +79,9 @@ Parameters
>        - Set the min MSI-X that will be used by the PF. This value inform how many
>          MSI-X will be allocated statically. The range is from 2 to value set
>          in msix_vec_per_pf_max.
> +   * - ``misc_interrupt_rate``
> +     - runtime
> +     - Set the misc interrupt rate.  The range is from 24 to 124 us
>   
>   .. list-table:: Driver specific parameters implemented
>       :widths: 5 5 90
> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> index 5a69f0f8a7bc..141cb317c15e 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> @@ -1639,10 +1639,57 @@ static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
>   	return 0;
>   }
>   
> +static int ice_devlink_misc_irq_rate_get(struct devlink *devlink, u32 id,
> +					 struct devlink_param_gset_ctx *ctx,
> +					 struct netlink_ext_ack *extack)
> +{
> +	struct ice_pf *pf = devlink_priv(devlink);
> +	struct ice_hw *hw = &pf->hw;
> +
> +	ctx->val.vu8 = rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));
> +	ctx->val.vu8 <<= ICE_ITR_GRAN_S;
> +
> +	return 0;
> +}
> +
> +static int ice_devlink_misc_irq_rate_set(struct devlink *devlink, u32 id,
> +					 struct devlink_param_gset_ctx *ctx,
> +					 struct netlink_ext_ack *extack)
> +{
> +	struct ice_pf *pf = devlink_priv(devlink);
> +	struct ice_hw *hw = &pf->hw;
> +
> +	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
> +	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);
> +
> +	return 0;
> +}
> +
> +static int
> +ice_devlink_misc_irq_rate_validate(struct devlink *devlink, u32 id,
> +				   union devlink_param_value *val,
> +				   struct netlink_ext_ack *extack)
> +{
> +	if (val->vu8 & ICE_ITR_GRAN_S) {
> +		NL_SET_ERR_MSG_FMT_MOD(extack,
> +				       "ITR granularity is always %ld us",
> +				       ICE_ITR_GRAN_US);
> +		return -EINVAL;
> +	}
> +	if (val->vu8 < ICE_ITR_40K || val->vu8 > ICE_ITR_8K) {
> +		NL_SET_ERR_MSG_FMT_MOD(extack,
> +				       "ITR is between %d and %d us",
> +				       ICE_ITR_40K, ICE_ITR_8K);
> +		return -EINVAL;
> +	}
> +	return 0;
> +}
> +
>   enum ice_param_id {
>   	ICE_DEVLINK_PARAM_ID_BASE = DEVLINK_PARAM_GENERIC_ID_MAX,
>   	ICE_DEVLINK_PARAM_ID_TX_SCHED_LAYERS,
>   	ICE_DEVLINK_PARAM_ID_LOCAL_FWD,
> +	ICE_DEVLINK_PARAM_ID_MISC_IRQ_RATE,
>   };
>   
>   static const struct devlink_param ice_dvl_rdma_params[] = {
> @@ -1683,6 +1730,16 @@ static const struct devlink_param ice_dvl_sched_params[] = {
>   			     ice_devlink_local_fwd_validate),
>   };
>   
> +static const struct devlink_param ice_dvl_misc_irq_rate_params[] = {
> +	DEVLINK_PARAM_DRIVER(ICE_DEVLINK_PARAM_ID_MISC_IRQ_RATE,
> +			     "misc_interrupt_rate",
> +			     DEVLINK_PARAM_TYPE_U8,
> +			     BIT(DEVLINK_PARAM_CMODE_RUNTIME),
> +			     ice_devlink_misc_irq_rate_get,
> +			     ice_devlink_misc_irq_rate_set,
> +			     ice_devlink_misc_irq_rate_validate),
> +};
> +
>   static void ice_devlink_free(void *devlink_ptr)
>   {
>   	devlink_free((struct devlink *)devlink_ptr);
> @@ -1797,6 +1854,11 @@ int ice_devlink_register_params(struct ice_pf *pf)
>   	if (status)
>   		goto unregister_msix_params;
>   
> +	status = devl_params_register(devlink, ice_dvl_misc_irq_rate_params,
> +				      ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
> +	if (status)
> +		goto unregister_sched_params;
> +
>   	value.vu32 = pf->msix.max;
>   	devl_param_driverinit_value_set(devlink,
>   					DEVLINK_PARAM_GENERIC_ID_MSIX_VEC_PER_PF_MAX,
> @@ -1813,6 +1875,9 @@ int ice_devlink_register_params(struct ice_pf *pf)
>   
>   	return 0;
>   
> +unregister_sched_params:
> +	devl_params_unregister(devlink, ice_dvl_sched_params,
> +			       ARRAY_SIZE(ice_dvl_sched_params));
>   unregister_msix_params:
>   	devl_params_unregister(devlink, ice_dvl_msix_params,
>   			       ARRAY_SIZE(ice_dvl_msix_params));
> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.h b/drivers/net/ethernet/intel/ice/ice_txrx.h
> index 5e517f219379..9d54b69d76d7 100644
> --- a/drivers/net/ethernet/intel/ice/ice_txrx.h
> +++ b/drivers/net/ethernet/intel/ice/ice_txrx.h
> @@ -230,6 +230,7 @@ struct ice_pkt_ctx {
>   #define ICE_TX_ITR	ICE_IDX_ITR1
>   #define ICE_ITR_8K	124
>   #define ICE_ITR_20K	50
> +#define ICE_ITR_40K	24
>   #define ICE_ITR_MAX	8160 /* 0x1FE0 */
>   #define ICE_DFLT_TX_ITR	ICE_ITR_20K
>   #define ICE_DFLT_RX_ITR	ICE_ITR_20K

