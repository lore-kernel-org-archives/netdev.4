Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258024;
	b=ppruHu+oL87idNuE2a2LINzwy0DwziP8PlGtyK3QScTV08W4wMQswvQUeNFbk6KyCuRp
	 IUKkfu/outVpYTvpqGSwN0YKgtaq/cF4QSEbDECpN6uVIZ4JgTiYR7KXtxpGqZBwYx2/Z
	 s+7xvkAjNr88PiCEYMyITMM+IjSSP/GpCAVHDX3hP4JKJ2Sn/gHxBO7brfAf73/AFpDuZ
	 ZNvIMySiNVSq/gD+vX0qlpBGZEoKxwZ8Ce9EVp1VYbraUvqG6+H1lsI2/nA5gWJGIEmtl
	 g0YcTZuyo7+EfTV7g2gw8IOXnXLET817G+iqkGcQFxsdtC803aOZ3sm3S1v5AsHZ/MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258024;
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
	bh=viW0syfWFYMEX/FyBWCwXkKRafGiCsujbqcBm4Qu29U=;
	b=AZxlByjcf17fwhqfbyOMTFZlxSCzOe4mGWdyqZ/WE5HKTCFJ1JPUNA9rLIB95Zb5wsY4
	 9ctkDO7UzCH0SSbxHa+7DqyO5MtlyQHPupoxvwnojhmsuvZk42egKvQ5hHFl3GRAPAHTW
	 yhbAaYLnt9mkOicd2xageuqUWMPw2P+Oi/awaXlN6UhMIXiIafI2KKp6MttGk+nCxqVlm
	 sfXIk6OiUe7peS/3EHfmiRpkvCo+fQvE9k19NHk1XKybOjbWILrXOC8tI9tGUlQGAusfr
	 G5RcREF8/Ine23a6uablgBZ7+5nXwbGXGAjh2Kq8EPoEJ0PZwLrwj6pZeqjtrTyOoxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ggLrwQij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C04606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ggLrwQij
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797258024; x=1828794024;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=viW0syfWFYMEX/FyBWCwXkKRafGiCsujbqcBm4Qu29U=;
  b=ggLrwQijtGseMVc6TjlwTq6q5AFFmK/Lyd0CKLaYcLUL+TbFRQmYON+r
   mTPYMF6byvkX5r7dt2I1dZ9rbBi7w62VKVcauUO0L0Ca+YKoqyZhCh4ZM
   5yYcTAosE5pxn4oByXFwdYDvE9UcsKf24FJotGc75rvdetDpW1kzjn4+j
   XGV3mMiYnrc6onTZCWvmJUalKS0qWky/lnv1+gBd4YBKAWTGDIoGnbItH
   Oeev30QyHZdWdroZKQh52jN1EqpwrxeULzsHGDU8iWryfRCU8AMoaiq7E
   G7RPSQY41PvcQLj2UJ02Q9t0c3NJSAPJtf4LUgnsCws81+SqgEfqKdAIn
   w==;
X-CSE-ConnectionGUID: O74RLY2vTnaYOuLjI33dhA==
X-CSE-MsgGUID: v27O9nRVQ4Cz9G4B4y261w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6170623"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6170623"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:20:23 -0800
X-CSE-ConnectionGUID: EuMCg4yKQUm8Q7WTyXYLnA==
X-CSE-MsgGUID: b81l2TwPS3K1dQXPNadIig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16848251"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:20:22 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:20:22 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:20:22 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:20:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K1WLr45urbQg2qBFR7lx+J6REwerLK6DE+5Kv2T5UEG2QSHEof36Ej75axvp2F7mHYhnFx5NgQhENhOr5EXN+HJlUY75Z1rqvrPCc5SjxxI4H2Fk3MR4aDEhsZaaZVvG+e+5BARJP36bBHN0wzGQb9MkAJPz+FhqHc0JsVsN58Y1Wd0qwPFUQclP/b4iFcn/DYuzYAbnWKGRj2KgvTv+kBa5IEjgqKV2DoizH4ipe6OmW/DufHRKAoUEimamQ1YWnoO0WBmbg46GZRggelwgy2mV9wfRuVxhX2QpQnMXWzmZG6JwGon6r6BAbMKyLqDVlvRGywus+aL8UmwXfB2OiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=viW0syfWFYMEX/FyBWCwXkKRafGiCsujbqcBm4Qu29U=;
 b=YiM5owm7tv8JeprD5Voc9S3EFUVULdEvqr6Yiv9w380N2DVPJbjJv+h6XOdlyMnMvEZlJgPMNM2UcAxeVAkbE+TUl2MnQ2ZjWNuxks/Ea1GudS+EAvSv/BKERXaH3VmRiLMHQ/mp5/EjHJBLxx/44q7EO1nAqtcEUbcVRCJvVZY5XntEwkVz92MkW2vwmpXOm8b0/ar+BTJ5HysAdwGFqpGOJIVUyC8zkWx82eMiS1PsA5ozwlBK3i0cy2SY6QJ6stU9Q2KS9LdOgj+cO0Wk/JemHb99jn3guYVykxey/HEsxPvclpLo9LBe/1fZlLJYU8eHNM/vhIx7o2Oe2Hvp/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by SA1PR11MB8476.namprd11.prod.outlook.com (2603:10b6:806:3af::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:20:15 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:20:14 +0000
Message-ID: <ff8bbff8-1333-4764-ab9e-400ab79d3970@intel.com>
Date: Mon, 14 Dec 2026 15:27:23 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v8 02/15] ice: prepare RSS LUT config for runtime
 LUT changes
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <anthony.l.nguyen@intel.com>,
	<aleksandr.loktionov@intel.com>, <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>,
	<jiri@resnulli.us>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>,
	<jedrzej.jagielski@intel.com>, <anzaki@gmail.com>, <brett.creeley@amd.com>,
	<poros@redhat.com>, <donald.hunter@gmail.com>, <cratiu@nvidia.com>
References: <20261211215053.87951-3-przemyslaw.kitszel@intel.com>
 <179712485425.3136.3132563936911599613@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179712485425.3136.3132563936911599613@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::17) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|SA1PR11MB8476:EE_
X-MS-Office365-Filtering-Correlation-Id: dd68408b-2830-439a-41d0-08df59ed5ed4
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|18002099003|22082099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 496CUi9Ybcy5LnMPx33qlJgrcD5WQKeXZKwCSzPmyR2Uz6KUPexIDPqwCUpFzTW1GKcQDCHrbcqmXr/UBkY92SqzOoRc50jwehzBKby+IMLEajahXDWOzYINccO2BcbQ/+wBOieN2lFWkzUaEnviMcK2PLSY5Ec3bBuRGptmk39cqcsJevo03ZyqUCHCMH7Kotrn1/ez/Orz542ep74v2tLbhOml1Pluqgmbz4EoCDTWt/OTfiKuE2ANX+ODClOYhnoRoTwgiTlr7oophG9U4owIZHpf1QpF+0cT9bRAvCCprM83ucHaox7dPisf2Jkb3pheCVbF6h4hyFoGT17H+KUX4StF6iRC5UK+gcxTKCB30sGvmUS1Ad5LHbnFLf01f/XqYyodvJkG0WaqDxwjJw01GyPpqTUl/6QqoACe7Q3J7JVset2EJAKPG98SgwEWTyhloCa4tgJhxR89B+g3TL3hiFJWEz5xvUF2+kQ8cbYjvh58KXrDSkNbJnNgBOtZaVQRZjPH/dMvVZkZp2cEA/AihbNXQ8T48QZLOmqT4xuB8sm1jsNCqMJ+GIEcXPfrRl69dbdiQLn0/oQkKk++9uZau0+aswtgUurjLcc9ZbFLdjwHlowD9qlKCEZCBwEau19bwOKJG4Kcz66eKC3LVV3vtERTtz1/FbBD+yop6no=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YWp2YlVXaEN6NHIzWEYvcU1sWnNqemxIaGFaczZnS0ZkOG9CSXRLdTZxN3gx?=
 =?utf-8?B?VGpGNWdhaUJyK2RjckVITlF4OWZNRUhpU0FGY1Q5Nk8wWWZwZFZMVEJvNVdq?=
 =?utf-8?B?RW1HcGRkTURSSEFpVWUvY0QwbWlYVHIwbGFLQjV3OStoQyt2NWZ5YW9QZTBF?=
 =?utf-8?B?YVZaNVRYNkZ5N0lVVzBBN1FpYzRRdEsyN1kwZDJOM01Sekt2czI0NStnUGZr?=
 =?utf-8?B?Vms1YkpISmtLYTBKTGtyN0d3OUN0L0x1TDM0Qnozb1FYTzk3NXlJNkRON2l1?=
 =?utf-8?B?R3FYbTc0UEE5cVF6R2pjQ1UrMjZwSjFlZnZkSTZ6eis3VS9YYjZ2c01MSE05?=
 =?utf-8?B?bzBIZ2MvRmxJRmNFcUdKRFVZMXNhZ1VSSDE4VmhBVWN0YzdiblRzY1dTbHFV?=
 =?utf-8?B?MVQ4ZGFGYko0TTVka3h3QS9BVnUzcHVhdnBvbmtINUlUaC9leGNWKzA1cTZT?=
 =?utf-8?B?cG42UUY4SS9rMUMvamErV3A0VFV0amdka2N6OXRpM1lWM0NiRTZQWkpHTHN1?=
 =?utf-8?B?V2poTGpCd2lBaEFiNXN0NEJOUUFzd2tsVlpBSytPT1IvRTdjUmRWOWFQT3Nt?=
 =?utf-8?B?T3MyNGZKN0Z0eEdNelA0MytnTGNra1YwMVcyN2ZnellzU1VlL0hjT3duL3VS?=
 =?utf-8?B?LzB2WGl1STlwcnFSZkJEL3N3aTgwRWJTTEhnditpZllBSmlsUFQ1WENQVCtm?=
 =?utf-8?B?L04zMFEvUG1EYVhrOThZTXVDcllBMndMSER1OGk2cUswWCtBUzBVd1RxNS84?=
 =?utf-8?B?VEZBekp1ejVxOVBCTGRHVnphY0FZaEVwaml2TDkyQitocWlrT3VnN0ZqSnI4?=
 =?utf-8?B?L0VGQWc5c0FhT1VqeUpCN3p6VnVpeSswdVNDaVI4RFNuRXR0dmlWcmFERFF6?=
 =?utf-8?B?S1ByeUFKaVVtZ0YrUUYxZDdXbmI5REFCcmJYdUpZbWxLNU5UODVkQk5jdEU3?=
 =?utf-8?B?UTQvMXZLVUpnQUJyMDdJK09MMzhvZ0VKNFNTOEIzR1hNRTZVUWt5TWQ1ditG?=
 =?utf-8?B?OHFFSVlTRFFRNnVIVGV1Qi9DRVBnS1E4d0NWQlpma3ZzYXUwa2d2NGRJOHo3?=
 =?utf-8?B?TDQzMXNpMnQ4NTJUcGl6c0hDUlM0bGJ3OW1pd1ljY1lJWUdOUzZLVXNEUyt3?=
 =?utf-8?B?MG01cnF6dzNwQkFsbW1vVWNzL0svTUtWbUkyMkNvb2NjZ0loYTBPRkFPWjZ0?=
 =?utf-8?B?Ui8wNklpSk5zMCtoY200eE1sOUxkZW9PMUxzdDlJSDBUMTVYRnNsbWV6aXY4?=
 =?utf-8?B?aFVJWUtpMlVkbzd1SmZlY280QmRrVjNKbktXUStSdkhaVnBBVFBFTFNGSEVr?=
 =?utf-8?B?eGtzYzZ4TXR4QXp2RzVxQmVxNFpmK2dzOUVycGZCVVhUQ2tXc2hIb2djc1Bz?=
 =?utf-8?B?aEJwQXBKWGNuV1RVS2ttT1VuNE5CQXhxTWs4eXJpUngwdGlSbmkwTGsxajRo?=
 =?utf-8?B?MzJLd0k0eXBzeDlXZXBQaWM5YnhVb3ZiY1l2Wk5hVGRGWGRDMEQxbWdkVFV4?=
 =?utf-8?B?bEpuM3ZaUHdNR2JTMTJLMml4Q1lmaTdFUFYrQ25MOWE1SWNKMTJWV0FFNVBD?=
 =?utf-8?B?MjF1dmJ0U3dJanpxRWZVU09aNlowNi8vOHlkUHkyL3NSUG81bEQ5YWtpRUFl?=
 =?utf-8?B?WUl6aWFhR2JvUkpSdFl6RjdQK2xTakJ4Sk1KdTdkeEdnUGVZQjhHWFBzd1ov?=
 =?utf-8?B?MTRpbHZSNDQ1WVNWYklRcVh5WXpvbUVNUnI4S1BtWHI3dDkzNTUybUtpOFh5?=
 =?utf-8?B?L0U0VVFMVkE1OFY5SmZiTTR5T3BGdzhwY1Fnd1lxM3B6T2Iwci9EMmZ0Rlli?=
 =?utf-8?B?dkRxZjdZYjJ0a01mMUFyVFd1UnlvUFV1akhPaXl4SzFPc3l2djFGYWxqZVNt?=
 =?utf-8?B?dTBydmx4N0ZVYi9CbjFnZ2dZRXFvYWZPRG10MUs1WENHUGdKaUhTcWxsaGxp?=
 =?utf-8?B?c0xZdkd3K0dsL2xFdnh6RnJET2N2VHBOcVVJRVZ1K0R6em4yalIxUlZUczZS?=
 =?utf-8?B?cCtEcDNqQkVCZWZSTG9SVHo4MEVOaWEwd2dvWDBlSUNhMTVzbFlxczI4SkY2?=
 =?utf-8?B?SjIzNGE5cXN4RHJqVTRoNmdOdE1LbFRXZkM5ck5DUzY4Y2dxcW5HQ05VVi9s?=
 =?utf-8?B?d1l4OUFYdHJzUVRhaksycDRybFJTR2xaRzEvK2FFZnpsRUJ2bVRlalNUc2ZV?=
 =?utf-8?B?Qm9RanZkS1FHMTlvQ285MENsdXVoMzRZK09wYTJURmtqa2YzSGNXU3ZtVEp6?=
 =?utf-8?B?b3A0djc4a2RpT2wxUXR2N2VYbUdJaHBOTUpZY2taTUp6c2d0QTQxM0ZhVG9T?=
 =?utf-8?B?VFovZ3U5M1NnSVZOMnRoWXdrWDlZbEVWcDZ3azQyTHFZV0R0ajF3OW5TT0J3?=
 =?utf-8?Q?d2ZmHsf/Gda55UAA=3D?=
X-Exchange-RoutingPolicyChecked: SvZ1zaDL6MEbNc0FFc+is1XEvFlO4o1baaI+OgQCJfBmoUYkY431vn8ORmQIi0HL0eqO2gTB22kXmgfKsrUY+/51LCazlGedwwRStZJ5t+70Ie7jfXtFE76SAf36F/XiQKnn3PL0k4kkUOAHWIFCvtPg/bYqr8XQxzfL2NATboKdiYTJGnb3wZyku62j8QCgfjSgfCRwXbETs9JxCmfqDNKJkkpJorTuwZOBH//13A3ql52NX7LRRTHplYJN6KznkP4uifHi52x6ZyIrvCf8aW7UvrADpMBeZiHJ72/vFqRe5d72UesTslQnRq9J7bTj9jIT7YSq+Xu1rEnkZeuwIQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: dd68408b-2830-439a-41d0-08df59ed5ed4
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:20:14.5631
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nyA7jXBTGABn/B1o9g90Q7twhCgKN39rvv+F/cWe3vsx8pCFfR9j5wzfEiaL++EGmlMmcWsJH7osOv1qwEYi1E+pGphQmhZkD7eGlmHeHYk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8476
X-OriginatorOrg: intel.com

summary: please ignore

On 12/13/26 2:20 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 5
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message says pf->rss_lut_lock protects "q_opt_rss
>    of the VSI context" and is taken around VSI context writes that…

pre-existing race

> - [Low] ice_vsi_cfg_def() (ice_lib.c:2450-2453) applies the default RSS
>    LUT type and size only when vsi->flags has ICE_VSI_FLAG_INIT.

issue unreachable at 02/15, keep in mind that this patch is only to
reduce the size of the rest

> - [Low] The ice_cfg_rdma_fltr() change fixes a real, user-visible bug,
>    but it is folded into a 'prepare' patch with no Fixes: tag.

yes, but so far it was only reported by AI, aka "theoretical fix"

> - [Low] In this patch, ice_set_rss_vsi_ctx() still derives the VSI-
>    context Q_OPT LUT selector from vsi->type instead of vsi->rss_lut_type…

issue unreachable at 02/15, since 04/15 code closes this "issue"

> - [Low] ice_get_rxfh() re-reads vsi->rss_table_size for its copy loops
>    after scoped_guard(rss_lut_lock) has ended.

protected via rtnl, so no real issue

> - [Low] The patch adds scoped_guard(mutex, &pf->rss_lut_lock) blocks to
>    functions that still clean up with goto labels, which…

comment in the cleanup.h misaligns with my taste


> [Severity: Medium]
> The commit message says rss_lut_lock is taken "around VSI context writes
> that include q_opt_rss". Do some writers of vsi->info still run without
> it?
> 
> ice_vsi_update_local_lb() and ice_vsi_update_security() in ice_lib.c copy
> all of vsi->info into a local ctx, send the admin queue update, and then
> write the whole struct back:
> 
> drivers/net/ethernet/intel/ice/ice_lib.c:ice_vsi_update_local_lb() {
> 	struct ice_vsi_ctx ctx = {
> 		.info	= vsi->info,
> 	};
> 	...
> 	if (ice_update_vsi(&vsi->back->hw, vsi->idx, &ctx, NULL))
> 		return -ENODEV;
> 
> 	vsi->info = ctx.info;ice_vsi_update_local_lb
> }
> 
> ice_eswitch_setup_env() calls ice_vsi_update_local_lb(uplink_vsi, true)
> on the PF VSI. This path holds only devl_lock:
> 
> ice_ena_vfs()
>    ice_eswitch_attach_vf()
>      ice_eswitch_enable_switchdev()
>        ice_eswitch_setup_env()
>          ice_vsi_update_local_lb()
> 
> At the same time, ice_set_rss_hfunc() (under rtnl and rss_lut_lock) can
> update vsi->info.q_opt_rss. ice_rdma_update_vsi_filter() can also update
> vsi->info.q_opt_flags. If either runs during the admin queue round trip in
> ice_vsi_update_local_lb(), the write-back restores the old values.
> 
> ice_cfg_rdma_fltr() now builds the hardware Q_OPT section from vsi->info.
> Could the next RDMA filter toggle then write a stale hash function to
> hardware? That is the symptom this patch is fixing. In the same way, a
> later ice_set_rss_hfunc() could drop PE_FLTR_EN from q_opt_flags.
> 
> Both writers are still unchanged at the end of the series. Should they
> take rss_lut_lock too, or write back only the sections they changed?
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
>> index 910951a179502..d44566890ce14 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_lib.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_lib.c
> 
> [ ... ]
> 
>> @@ -2401,6 +2447,11 @@ static int ice_vsi_cfg_def(struct ice_vsi *vsi)
>>   
>>   	vsi->vsw = pf->first_sw;
>>   
>> +	if (vsi->flags & ICE_VSI_FLAG_INIT) {
>> +		scoped_guard(mutex, &pf->rss_lut_lock)
>> +			ice_vsi_set_dflt_rss_lut_type(vsi);
>> +	}
>> +
