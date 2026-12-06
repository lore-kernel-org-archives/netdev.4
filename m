Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796546667;
	b=sOSyDH+1o0bIERoYAPafyIt91sooWOcsNxEunK63E7iIIJcWuEXQIlM3zQi/ZZ+gb5cC
	 RStNujRYE2rrP+ATjFm4shGJ7JQwbAWmvvlwcqDFu+KGW8iid8bbJC1i0nw1ng5mnagvL
	 yuKILqoSg3jLncwLkEZcqIvX2yn2bdjKmXtr93moYfRyo0uXgMH5oPMBIclshBe9yx1jC
	 stUb6msVCA7KQ4JGyOz7YkMjTXg2dZdfgz/b0HJRmwi/fSRgXBYD3JdbZCksQZlaXOv/Y
	 Yeu0UVw5ydarbt0/AlzEuiYabsGT/BDKpIJuwUY2jw4M8uHdHVV9KCWErGeWCL1dorg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546667;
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
	bh=n6IYrCoPqAlEUqD7IzDfKgNRgZFgtam3IwLjLUsu8TU=;
	b=fTuENGMjrbVzNmOSvpSiS6eNKIHHqh/ym6dO7hfe8ohh01VnknrPJ1sCorS2wCsDtW6g
	 xg8fS+6zFQb2CFAlPxaJF9RoHXpXMtd9ns+/olm5Oi6aXtdORnGA9g5OucRii6yWpqbpU
	 3tYqYaKaENI3sEso9ghjeI8bWE5hA3PxZRQxsZcc4q14Imil+q/vriYGqc4aIykvBUI2o
	 gcMQgKuRY4FVbN+PeTl6Eyz5qkoeZeS2J1Til3XsUBQrUTnzFvRlNeKdSnM2X0DtbB/3Z
	 ce7Y4xXvKlNrTvfR3Hf/1JOzgBJ4YI+xvQnFBbsn/DpV4MenOah0APARvk7gjVkwLZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MbZMGkB+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62562606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 08:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62562606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MbZMGkB+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796546666; x=1828082666;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=n6IYrCoPqAlEUqD7IzDfKgNRgZFgtam3IwLjLUsu8TU=;
  b=MbZMGkB+dVVVbkvOuL1g0C3gBHroot6QKhp4D9qdkqZ/OpYtIkPJTeAD
   DsG4OaNRm8SfsmAFBgE/JU0wcuj7Rb2hojKF+KGFKbs9SFNCaqXr09b0P
   K+CdJ9H7aeB0A0GIiV3IavXOeQoSYfHg8GX0sZor8MU6cmhi9P7AOakZJ
   ZAyaXxDnh0SJsx22/jbXoIagAdVp5pxd7uQrRd8C/85iHG+elR1cNTcps
   rpxSLuSR6SYclrwg4Fh+7RYTdvdO2DpPHOmFA9LnXis5dK09WYYinXlYT
   mFiS2Jr9KFpAMCLaED8Sb9x6S3YxuKX7dIrQoSlkWMND94DQW6t2kbvKh
   w==;
X-CSE-ConnectionGUID: 4uOB83LsRuKX3TLt9qwMUA==
X-CSE-MsgGUID: JYVuoXLZTyGMQRf0OyOyng==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5398278"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5398278"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 00:44:25 -0800
X-CSE-ConnectionGUID: NmD+QtItQwepKikHiCdKPA==
X-CSE-MsgGUID: mc2FE/GtT+mvdgmnsl4TEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="16214534"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 00:44:25 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 00:44:24 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 00:44:24 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.31) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 00:44:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yf+dnnDXajgtj8iR6fy5OZMqCANWSLctcEzohAyhqCf8NH7u2S/OHlDOSJLwGuMiH8eaaGwDDruDWe8zkayttihPQaLPvYKbwwjWjGBBVl6ipHA+UDvU+FuMEuMCZ2qr33uxNxPMfoF69ulSffKJPQF1o4qFthvFXlQRcSD/36vTNrmcWcXHxpkmnSSwQnhqhQQ1sC2a5uP8SQYmufOWXIm9O14cmoSLG+Ax4T3xaA1sguubpcOZdHUd/SPRa/x6DnOMPflbDkuPQ7yrrtqDMqASVVK0xA+3+JnVrHthaTRFiH5j8jGqSEAJgaa6H9EjsLd18MvE7rrKJ6uWIFbwOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n6IYrCoPqAlEUqD7IzDfKgNRgZFgtam3IwLjLUsu8TU=;
 b=F8DLCY+pkEyFElXbEeDpYeszX/KxXVZqsqSSubNBQeowGTE7Sv7ZUxPAqO0ghluYDIS+27sBuHG4X/FTpXl4TsJ3HAi+OHI1xLO/T0ahJwUrYR+aS+Do93GKaO9qprp/izEn1S8G+4wykgYdlgxfuL5k8QoWI2fjvw9yXiHfFp60koGTzfe7lRMf85SAwxVaqUAM9CWMyJ5vKTN+GPBfG1b9+/aCkQ3kHL4lfKgMhI2tg0PmUBFXJczrHUvV9zJWqIRIcGzf0L+JWGMfgG7UZQ1yfS5qeiDXc1e5Vfuv5uOr1nEw2qbPRI2y7Hd+yuqFRBJBE9xuJEi9oC70FJ8iVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by PH7PR11MB6055.namprd11.prod.outlook.com (2603:10b6:510:1d3::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 08:44:13 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%4]) with mapi id 15.21.0662.007; Sun, 6 Dec 2026
 08:44:12 +0000
Message-ID: <f39721e8-5944-4c90-95fe-9ce0c03636ac@intel.com>
Date: Sun, 6 Dec 2026 10:44:04 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 1/4] igc: Support ACPI-based MAC passthrough
To: Andrew Lunn <andrew@lunn.ch>, <netdev-bot+sashiko@kernel.org>, "Chia-Lin
 Kao (AceLan)" <acelan.kao@canonical.com>, Narpat Mali <narpat.mali@dell.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>
CC: <anthony.l.nguyen@intel.com>, <davem@davemloft.net>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <edumazet@kernel.org>, <andrew+netdev@lunn.ch>,
	<willemb@google.com>, <netdev@vger.kernel.org>, <paweldembicki@gmail.com>,
	<pavankumaryalagada@gmail.com>, <sx.rinitha@intel.com>
References: <20261203005042.348952-2-anthony.l.nguyen@intel.com>
 <179634646953.3146.945938889144604548@kernel.org>
 <671f03a5-8708-42fd-8ee1-2b63ed36d4a4@lunn.ch>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <671f03a5-8708-42fd-8ee1-2b63ed36d4a4@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0026.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::13) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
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
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|PH7PR11MB6055:EE_
X-MS-Office365-Filtering-Correlation-Id: db5da4f4-916f-442d-4e6d-08df53751a34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|10067099003|56012099006|261022113327099003|261022075727099003|261021135927099003|261021121427099003|261022105027099003|261009223027099003|261009221227099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|22082099003|18002099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: GllcuA0kKg0hBC1v40ToN4w7y7XtX4Pw8oMKIeB079q1uvZVYbjO46EntnqO1JXyijq4AYQ73+cfCD7qQsXhqiGROujJqk57I77YwNOKiEcWzkrOrdKA/593Quq+IGGhah0TkmGt27yE6tr3v1XPwb9KaEGo5DKd0L58ED8cJbG12lO96fYrzvYmxW7kwPjzwhKJEHAhivp/JDbjgMtwe/F9z+tCQEnQHS7dwvsRpv04LLZTcImhJ3UeBwNleaMlsb6f3xk+KL0v7KTrzu0evsdcXICpgD/UQ80wQWhkCx8/DCqL6tAi+QwsGJG/Em5HKgqGVlL0Xe8JrJGRw7aROkPLj/13+4jvBErdzbCVPLEuKXx8hkXr3kmUd/4wiQQdi/sUQ/KFPU86txNJ1/RCogWhj4xCtkdFkbgujDS2pwXGEcawQSlVfWEqM2tT8reYop80TxHiOhLI+FTMcTbT1XWyGaSLXJuD6iGtPEZkaBXUqziAeDr8O11cg/+y67wJ7V07+O9bhICL0IYl3FMnp4BvH0dT98ZvlyYxBKiFgJ+ds0Smx5ez9AVkemGVe1U90sXYi/bOUwLeTHX3EghbVIndEDiBtMN38Xfm/LOrJBBD82g+jyLoxgTImRrOppdLI9AqZrlbaKw9Tyr4a7w0Okwdzn6gsWfo2p3bcy8jc8U=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5630.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10067099003)(56012099006)(261022113327099003)(261022075727099003)(261021135927099003)(261021121427099003)(261022105027099003)(261009223027099003)(261009221227099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aktDTVpYSHdUSE94TDIwdm13Yi92NkZvZXV1dDljeFhLeFdJc3BYT2NKR2RI?=
 =?utf-8?B?dTlsdXpoQWJic2R4NHVjRTRna3ZRYkJFdU5UdTN3TlhReWdvMUdoT2VzOU0x?=
 =?utf-8?B?VVFNZnJaM1QyQ1F6Q3dQWW9iTkp2L3ZRRGEySTR2L1dlM2grd2FpY21RUGJi?=
 =?utf-8?B?cFUrSU0rS0tFcUExNk1MVkNkalJtbVZRWVA4c0NzRXlCWEhiNWtFb2gxbmp2?=
 =?utf-8?B?b0luZ0hzMk9hQ1hCaE1POTA1RXBEdFpoM0V3QllIbHRDcDhzVW9HTFh4amtu?=
 =?utf-8?B?U3JsdDJOYmhCUWFnMzlaODFLdVdOQ2V5MlZpQS82djhrc09ZeWJEdWp1ZElq?=
 =?utf-8?B?MXJrZTlEUDExOGRzdFJINmFkWkJvakI2RTQvNWlCaUhiczBrMTdsVWM1aXR6?=
 =?utf-8?B?NTAweFFzeUFKeHc4d29CMlhJYk5DSDhqTkhSOGVxMlZXZjM3NFR0dWpwcktZ?=
 =?utf-8?B?aTl1bVdqNHl3SE82VmU5eEYxdGpJbzJONVdYS1hORkcyai9STGNtNkMyajE3?=
 =?utf-8?B?M2t2NXVEdW0va2NlZkg3bEthZWl1UUtaRDdMd0VrazJVNW9mQVFybDlYSkN3?=
 =?utf-8?B?YjJvYzQ4Qy9vZnJ5OFY5eW9vb2tjTitVbXI3TXhHVGJqK3pybFJZc21vUkxJ?=
 =?utf-8?B?V2d3czZ4eURDM2NIZmxCV0I3SzlPdGRINkdvM3JWWkZ0RWZzVHBQRUpWNC93?=
 =?utf-8?B?aHNzczFkcXZVNHVxaWVxR2xZVStER21jWFR4WHVuV09WWnVwa3NtOVdXdjhi?=
 =?utf-8?B?OUkvdTNHdWd3ZTl5TkF0cFRBdDRURVVnTE55clBpYmNDQTJYS0NxY1lEdmd4?=
 =?utf-8?B?blVBckdzWHF3MzNaUlhqbFdFRXgrUXdpeTFaTmUvNnFuc3FuTW84anhrWFVK?=
 =?utf-8?B?bTdEcE0wdmJaSXdNSUNOaFl0akpoTVdDRGFHT1Mvc01SV3ZaTFlYSG5BS2hB?=
 =?utf-8?B?K256VEduR3ZqUVlBc050U3RVb1pGRDNjTllpOGNHeFNuaFNkT1AyYnh3WVRr?=
 =?utf-8?B?MS82Zm5tOFd3a2o5dVgyQmp4aEwvcGZVZWtibXVZYkNhMHZGT0Q0T0dQbkNN?=
 =?utf-8?B?S0lkMHpGcG5tbHlUVU9Ta05Kak1oTUdFc2VCZFQ5dUxWQ2NrL3RHTUI1bFBY?=
 =?utf-8?B?cmt0OUNHMmRmTEwwRTJ5eXR1bFY3R1NDcDVsRlVNOHFSMnBrb3lYMmowT2FG?=
 =?utf-8?B?aGVXWGxlUlJCbUI1MlZtbGt6UzkxNkZZdkxEZEl3RkJEQVNZQUNSSm5xRFZn?=
 =?utf-8?B?STBMWTF1N05mdzBlaGtOS0ZkMldQSVVHM0RCMUY3ZExVanB4SXhDM1R1YzM3?=
 =?utf-8?B?aVNGSTI5ZDUzRk9UTWJzWEFKNFN0VXhKM1ZoN0JQWURiQUZUeTJaMEd3VmpY?=
 =?utf-8?B?a0l3cVJwUkVMTGE2TzBTV2dzRE1wYzRKUWRFdU5WWTBPTXQzL0FBZ2NFbEs4?=
 =?utf-8?B?aWlPbkNRWHRuZjZ2aFNnb21wK3Z3bGdoSzFrY2xONUN0VHNPRFA2QmM3aGIw?=
 =?utf-8?B?VkQ2dDFXS0RucnF4cGVXUFlNN0crR00rSFBSYlpmQk1GTERiZTNLMnpWUG9Q?=
 =?utf-8?B?S2k2aHlrYVZPQk1IN3NwbHFoL24vbzRkUWQxaXI4NjFvS21TU2RjQktuOWhu?=
 =?utf-8?B?akZUZ0hHeWRTSnhVK3dMekNLOElIZ0pkYVRKdHdWRXQzaXgyM1RKbTd6eno4?=
 =?utf-8?B?b3ZCSEl2Tm1PZFZtcEF1c3dBZ3lFZjhva3hWQWp4UEh5eGFsOTV6bU1XZjU1?=
 =?utf-8?B?aHVQUnJtdEhwUzBSOWdzb0RXVGhsMGErblRnNy9RaC9CY3p3QWEvTlRabzZ2?=
 =?utf-8?B?bS9GVkpnaXB0UWtQOWtRS1pibXdZSzEwU0xjc2R2R01RS3ZMWTEvQnJyNytn?=
 =?utf-8?B?dTFWcWViMlYrRmt5STUraEVNZ0ZYYnVTSHdHaE9NK29KbTdwZHFPcjZlODFC?=
 =?utf-8?B?VUNsaGJnVk9oWmxnMCtzeXIwTml4VkFaMWVIN0J5b2NWcU1Pejg2dDc4dUI3?=
 =?utf-8?B?UllkZU8zUnVnK3BSTE1JdXVnY2JWVklvSG5qemlwQzNwWlp3ZFNkV0JKMnhC?=
 =?utf-8?B?Q0N4eHdlYlZWWHlBSXhXWnV0bnVYRG0zL0pnOFRQWStqNFFISzhDOUJiVGRx?=
 =?utf-8?B?M0N1Uml0bnZ5SUpVZjdXNWVpSFBZMjJTKzNGTEdQQUxRejRZa3RFMXFpYW0x?=
 =?utf-8?B?bUdhdlQ2MWVSU3V4R0U0V2Y4ekk1NDNZeThQcFdlL0NhS2hXMTFTZ2Uva2M1?=
 =?utf-8?B?K2lDUnJmRC8xM3pnRDRxazV2YlNuNk1HZjZRY3dVTG1KczJPRjl3SytvWTNF?=
 =?utf-8?B?Z3hNUmRYdG1rMWxCRyttVE5LWThEU2QvZ1JWK2hDWldCZGhienpJUT09?=
X-Exchange-RoutingPolicyChecked: MXtZT6Rs0xWGR14BJ4jP6FFNUqEfRiYfzNnGCPdTx2l0eyIIGInphihnNH7mdPUGSQvPzao0tvnDFMyzU4y1nBTj7SZn5dR6iZb9v2TG7ufIIKayYHp5pzYBzYNDpW+gUbcf523ZS+noJ4HaqB45oZFm/qoOer1Oe2/h69NqdesTtYXLoUdsLx1yKHLiutobNbAJ6o/vfTPoHJHFv99ys4QRjLRMTb3PvnUtJP6aTFyw9opgM9grf/Zezs7tMZhaxZLdGKVj75Pz7SDOuPnL85qJ+7IoVy0pHot+nIW2BejpzoRUR7nxUcUibJMapOwbkbBOo6fhBwOCVa6z8HX2bA==
X-MS-Exchange-CrossTenant-Network-Message-Id: db5da4f4-916f-442d-4e6d-08df53751a34
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:44:12.8793
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GAWYq+zJOuTUL3WQKLzth6TUgsVKs6H1UT5WumdkOKWhok8lcwoONS5eXkOeYY1Ot8nE/SQltXrmYZ6AQ0E30A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6055
X-OriginatorOrg: intel.com

On 04/12/2026 3:28, Andrew Lunn wrote:
>> igc: Support ACPI-based MAC passthrough
>>
>> With this patch, igc_probe() looks for a system MAC address in the ACPI
>> \_SB.AMAC or \MACA objects when the I225/I226 controller is
>> Thunderbolt-attached. If it finds a valid "_AUXMAC_#...#" MAC, that MAC
>> replaces the NVM MAC and the netdev is marked NET_ADDR_STOLEN.
> 
> MAC passthrough is a big can of worms with all sorts of corner cases
> breaking systems. In general, don't do it. If you do do it, expect it
> to get reverted at least once, maybe more times. That is what history
> shows.
> 
>>> +		if (pci_is_thunderbolt_attached(pdev) &&
>>> +		    igc_get_acpi_mac_passthru(hw->mac.addr)) {
>>
>> [Severity: Medium]
>> Can more than one interface end up with the same MAC address here?
>>
>> igc_get_acpi_mac_passthru() evaluates a global ACPI object with a NULL
>> handle:
>>
>> 	status = acpi_evaluate_object(NULL, (char *)sources[i].name,
>> 				      NULL, &buffer);
>>
>> So every caller gets the same 6 bytes.
>>
>> Nothing in igc_probe() ties the NIC to a specific dock. Nothing records
>> that the MAC has already been claimed, and there is no way to opt out.
>>
>> Every probe that passes pci_is_thunderbolt_attached() gets the same
>> dev_addr. igc_reset()->igc_init_rx_addrs()->rar_set() then programs that
>> address into RAR[0] on each device.
>>
>> Some setups where this would happen:
>>
>>    - both ports of a dual-port I225/I226 card in a Thunderbolt PCIe enclosure
>>    - a generic Thunderbolt-attached I225/I226 adapter that is not an OEM dock
>>    - daisy-chained docks that each contain an I225/I226
>>    - an igc dock NIC next to an r8152 dock that also does passthrough
> 
> See the worms wriggling in the can...
> 
> 	Andrew
Hi Andrew,

Indeed, my experience also shows that MAC passthrough is difficult to 
get to work smoothly. That is because it tries to balance ease-of-use 
and "seamlessness" with generality and "not breaking systems".

After trying many approaches, we narrowed down to this particular 
implementation as one that balances these requirements in a way that 
seems, to me, near-optimal.

1. It is driven by a user-configurable BIOS setting stored in the ACPI 
tables. This gives the user (whether an individual or a corporate policy 
driver) full control over it on the system-level.

2. It is tied to a system setting, and not a controller setting, which 
is how it should be for the seamless experience. The goal is to be able 
to connect to any docking station in the environment and retain the 
system MAC. If every LAN controller in every dock has to be explicitly 
primed for it, it defeats the purpose.

3. The ACPI tables have been implemented in this fashion by at least two 
major OEMs, who are the ones driving this request. The igc driver can 
thus piggy-back on an existing infrastructure (same one used by r8152), 
without "reinventing the wheel".

The can of worms you refer to is indeed real. It was spotted by the AI 
at every step of the review. :) Having considered it, I have still 
decided to go forward (with the appropriate limitation of checking 
Thunderbolt docks), mostly because of point 2 above. I just don't see a 
way to protect against every possible corner case, without making the 
feature worthless.

The rationale is that it is all guarded by a single setting in the 
system BIOS. If a user is connecting their system to multiple docks, or 
docks that have multiple NICs, and intends to use several at once, in a 
way that MAC passthrough becomes an issue, then the user should not 
enable MAC passthrough in the BIOS, or else should configure custom MAC 
addresses for specific NICs (which take precedence over system MAC).

I am driving this patch not because it is some cool new feature I came 
up with, but because customers have asked for it, and I understand why 
they want it. I hope I succeeded in explaining why I think the existing 
protections are sufficient.

Thanks!
--Dima
