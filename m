Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388833;
	b=FN4ON2lVc9+aeXyASLgMB/cnmXUxE1Hm6CQqNFMZnNRu4UTs1+mTiRG1ar3Prpn5KjC5
	 N1Vf2ntPKc1YF+VTQ1XDXWGbdMfEjsnmEMeaoOzZPMNxWQRV9YJxZBul/yFuZhncjRAcN
	 lMgCO1sZ3934SzUhyxPfsmIJiMGuyHuq/lG5ga3AAGz8Ful6LQWfGhCCSnUxH6hwk5e/G
	 tplx24v05lhhZi10Vu1NrfjqTOSDNnVRI7tLpaFsPaA56gXROR1HnsWbAznDPjG4MFeay
	 C/Jmdt9CLAERy4xPhPLMHbIZxln7ukAKCrdnRLeVylYSaMSRSOmX2XBhGHtrQmanEcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388833;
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
	bh=oP8HpuA9ReNkevPdwYe9lcSh3WCDiCaydzTEjGZ3sbo=;
	b=vhILDcebOUUv0dPwrLY//sgRxKa36aYY1DqzT3XDNuMCcoh34AeZ7Pm2+g2b81m1Ka6R
	 c8iX7AtXSvoZTANDwtUAqJ0T2tWWQ4hslYR1yTYFPic6SV8ddWK9/21LYPELJNIo/h2/z
	 bwGMJsOZDsd16AOcWnTAYJ6JFTwbbfuKSU9hVtLMFL0cmYa4wPom+5pwjxI9E+S7u2JnC
	 oJda3LYf5945Maj0YTNPm0IwwqtwlouoelhVpIbiMLQqDqVvVGXnqv3nxZJk3Wd1HkQ59
	 7xzhuItvHOok+0S9nnegeGjulRNUY4rnzVg9xUmuxlHx5eRs/d0+59zWSwTUaUBjujQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N0ntmFKJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F218606A336
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F218606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N0ntmFKJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796388834; x=1827924834;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=oP8HpuA9ReNkevPdwYe9lcSh3WCDiCaydzTEjGZ3sbo=;
  b=N0ntmFKJWY3T48ETeMRvyUw8bWfIMUZOnvIMxD9+bLQNLnrj2due+QmT
   RF4ujSrW4Zarv2TZm795wA8tBHgnyqMis+MzWqxKlOoyvahyMS5slzEGZ
   YWQAjfERZtU0YrDMMkIZCGCq/DYFlGBqFDTgui5bt3dG1HLa90Exf4NOr
   m90pSR4Fz+Zv1relmeGsqNgpNtIr6H7w/Pigc41yRXSMA8K9mJUvNVkIX
   yxKd69bjusGdcgk6+i8OwveJfT7dypurPMB+bEMEgzWMMpvFxMN3v+9/E
   VWA2NiytRcJT3ZhdrMpo6kkZ11LkP4fBY3tr2kRmiM6yH/ZFv/FTkVvno
   A==;
X-CSE-ConnectionGUID: 5bA1ST9ESs2R1XEbrbFjsw==
X-CSE-MsgGUID: fQ6xkofgSEut357Lha76dg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5292209"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5292209"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:53:53 -0800
X-CSE-ConnectionGUID: f5pldYfzSIq10bsl7wMsVA==
X-CSE-MsgGUID: W2cL0R1ySa+6k5eeckl8rA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14278144"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:53:52 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:53:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 04:53:52 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.23)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:53:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lNPeLt3QBwYbr9nCx02jW4dWG5611PkBBziZHG1Z979YSeKunoPbbLlF3IfLvvj03drbrdnITWjpO+wDjhC1xjx1Kbb6ZNSHuP6Kq3xzw+t/VHOpNi2sO9goNS4IuaFcFzOb4LD6rzJphk9/mRNfiSSldEd1QE27yHX4Hu6ztf5uc8FlsZLBGNp2qbcFeekaLK4yLEiCddHTRir1RN7SvpRYurL7EP5/WHkuZ5xSOF/DwPJneSHCj4ntPftUhlStXXYcypKbyv0r2wgp+6BKJg7aaYArZsMGTcEZ27WGrLmxjd93tmUnl3U/XcYstW+f0Q5K5SdbJZl7IuJNHfNVXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oP8HpuA9ReNkevPdwYe9lcSh3WCDiCaydzTEjGZ3sbo=;
 b=ZokrOW0kqSqtazWgB2v58MIRGOIb+Q9c068je60+s+Lsjx6y9RtzYm/EU9RwoEnt55Po7xFZRGKnh4tzk0lqsIKBaQU8ELZfoiUh235xVnYEYDI/Sc82YCUEsH0c36KPJ45xNjrOHDBXH25lKYXeEKgXR0sSiDCLMQn5DqKFpHXMGUlrN+DPnMIjZDJjekAoHLHzy1mfzZA9RYo1U+trTK6Q5CktaKBRydvDg263CTo9KgjMosOSVb0BxZu+cnod5TPN/jmK7GyatpDbA/IAkQeu3Jv2QKQ6Dclob0sDunSPI8uMUmmyzRF0t5Gmwv+RuG3AvsHdpjRoF06vXVLqWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by DS7PR11MB6199.namprd11.prod.outlook.com (2603:10b6:8:99::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Fri, 4 Dec 2026 12:53:48 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 12:53:47 +0000
Message-ID: <253241ce-bf42-45d7-a84c-6b7ca3f8d0cc@intel.com>
Date: Fri, 4 Dec 2026 13:53:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
To: <netdev@vger.kernel.org>, <pabeni@redhat.com>, <willemb@google.com>,
	<jiri@resnulli.us>
CC: <intel-wired-lan@lists.osuosl.org>, <anthony.l.nguyen@intel.com>,
	<donald.hunter@gmail.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <horms@kernel.org>, <andrew+netdev@lunn.ch>, Petr Oros
	<poros@redhat.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0069.eurprd04.prod.outlook.com
 (2603:10a6:10:232::14) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|DS7PR11MB6199:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ccab5ab-369a-46e8-3306-08df5205a332
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|18002099003|10067099003|11063799006|261021121427099003|261026140227099003|261028144727099003|261009223027099003|261102123227099003|261026121527099003|261021123027099003|56012099006|261022105027099003;
X-Microsoft-Antispam-Message-Info: FmFhevFmYc1wdyP98yzrU3l5nu+HRs7aw6vyaLU+nVjMsjgu0yhC/NWfVG9dmcwYym8EZVWwmsA674CN7VUlKUCDuWhX/BZDP+gJ1RYPi+bCVwBcmRgiRMk44LHeqrT4sQTmF2rDbS7XsP8Lrq0hboIzyvD9VOTHjteek4AXTTCHuTqkvwhkwQjh5Ki0LK64Dz3/5WB3QoHLBL9rPVBd9HRs9k0HLe60AxDXAqt2Yx87TTk96OSNTfnfvLebUWDIXIxn0RiIBEf1xlEzw2blPIB2VuTmx+MwB2a8/9D0OFbM9vKYoXUTSOvot/oreb5oZn6wndyK19q8U+wOAGD2QruczqLk6Mszw5Voa8RMQO/MarSaD2C+wQsF1sU8b20JzxcxcTNnrB/F3O/iAywBxV8a4x4iy+nF9Avh5gjKkrXo9v3J3AVRy6CBdcCbW9VzuSikC1C23zMaVAVfT9K4w1myf5l/5REqQHqdZHz1YEmDbOeKAsDhV8+ny1NpGtqwONexnyv9u6CQnZxltgyWiOG5nae/vBMJXagEOoV2W2E5ra7XxXqmDCRoLNgUFH6G5agEPoB933q791DXT+/kpCew89Fn3/wHmAaclnBI9MIfDDyHBLZHF0O+hL6G7Wtb
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(18002099003)(10067099003)(11063799006)(261021121427099003)(261026140227099003)(261028144727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261021123027099003)(56012099006)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?blZsejZUak4rZDd5NkFKRkcrS2VnYXhiTnMxUitvL2FHemJvN3JFQ1FoLzJk?=
 =?utf-8?B?UEYrNTB4M0NyRnBNV3FET2RKTFpXbzlZUGRvelppdTdEVzRoY2lQTC82WDU0?=
 =?utf-8?B?eDNRV0xnZjVBeExqM09nelV4dGMwL3dmdDgxaTZlVjB1N0wwaWNacnVYalVi?=
 =?utf-8?B?c0xHMmYwSG1hcEYxcGVvLzlsTUZNTEdwU0hUUDMrNFcxMDRDK0xaZU1jOEt0?=
 =?utf-8?B?eFhUS0NFbEVqVmlleEdidVJxT1pLOHFOY2hnT3IwcjFNdEVpZUZxb09QNWI5?=
 =?utf-8?B?VktHajcwaW9PekZNNkVIRmJzMERuSTBBNzI5OEs4emVmd1p3Y2lZK3RKMHZC?=
 =?utf-8?B?VFh2Q3RmbVEvZzJMZTJiVWV4SWtEb1B4a1pmOGFqUUE0S1A2dkUrdFBlV1Vp?=
 =?utf-8?B?ZENHVmlnN3FrdFRCb0NzcTJCOHVVU2JXQWwrL3orMFoyNDVmbGpCL08rbWN3?=
 =?utf-8?B?RDBzRjY1T3Q2TExJd0dGR2l6ZmdBOXZLalozc0RySEptU0lJUU9vY1kvbUQx?=
 =?utf-8?B?MkdFNjN0cU9QeWdRUzVETVlDSkhVWWJyRE1Ob0xmblNwNWV2MEQxK3VLb2Vp?=
 =?utf-8?B?ZFpLOTlOZ2hqbFZ3cjA3WDBYK0h4Z2pWYnJHZkxYSkUvaHdJYmxtb0s3U3RL?=
 =?utf-8?B?SHQ3UU5Fc3U5QVFCU2FncUtzZ3QrZFdVeVR1QWQrTGYyckV1SklqRmZzNEtU?=
 =?utf-8?B?SnZCK3ErNWRLaHk0SW5JTjd6dStUNEtnU3dIdHl3bW5tZTI5c08wZmJKZ3pj?=
 =?utf-8?B?Smg0aUJGVkE5dVB2VzZpU0hITWI5NGhjM3Z1S2RpWGVBOWhncldveGxXYkta?=
 =?utf-8?B?em5CODNOZ1FqYVl1dHRySnJqSUk5S3lGdEV4WWZGWWloLzU1TzhidGZ5M2Fy?=
 =?utf-8?B?ZjlZRUFJdCtVcjZ4QUJEb29kK1hvc1dwQmNQQUl2R2VqY09MR1pGRG82NTVt?=
 =?utf-8?B?bXV3TjI5NDFTbkFRblZQa1ZoelZLYXhQTVBmOW4yazRYc1dsUE5STytMVGtn?=
 =?utf-8?B?blZDS1NRWWF3SVBFMXArY1kzemhnRWw0OFI3YmROUGNET1hpaDNQd1lrME9K?=
 =?utf-8?B?eWdhS3MyRzVHTmoyMmZGeGltOHBHMGphTHFoZnFLZ1YxcG9WcTUyVFlFMCt1?=
 =?utf-8?B?cWZRVXhlNjVPLzBxUjZ4NjJlelY1Mnc0NFQ4YnNBMUIvaHNxeVpsOE5uYW1s?=
 =?utf-8?B?bmJkSldsN1lJaHJzY09SUFF4YVR1Q0UxWERvZkpwbG4vQzBCMzA4K3JIWUdm?=
 =?utf-8?B?TUZlUlhJVWl6eGxBakU0a3h5ZWpYOFh2Q3U4Ky9kaXdZYTNVajZ4UjI1RUJZ?=
 =?utf-8?B?TTFlSkR0cTFwUW1Uek1JUlNBQlU3Rmx4dEUxaml4YWU3dnIvMmpIWWNieFpu?=
 =?utf-8?B?ODZYZXpGMmpBcGZKaE14NlRQbUVndHM4angwR3AxN1RNRU9paXovZzh6UmJW?=
 =?utf-8?B?enF3QXNXSDRXTHkzVmVMN3JzV0M5YnFOd1JxUGwvZEtqMDdUK3IvU0thY1Vw?=
 =?utf-8?B?VEZiM1gzK2tQU3RIT3hEL3lLVWIrWGZhRXhSOHJOWFJEaUxDU2tsMFJHaWVq?=
 =?utf-8?B?VDZCTUkvcmJJemJOZURBSVJ1bXBGWEhFcHpCbWpxRm1UZXgvWWR6RGUraDBF?=
 =?utf-8?B?UngzUkx3WVZLSldRZU1PcXFqNkl0OVVJYVY2a1RsaWhWeGxhSXNMUW50cW5Q?=
 =?utf-8?B?eW5HNGorNnFEUkk0WHQzZFZ6N1U4d2RKUW5NSjV6akFrd1RWeDdsdmVmK0M2?=
 =?utf-8?B?ZndYVjJUS3Q1cTZxb0xiMVY1N2FUNGVjUll2aXpWRDc1bzk2SEsvV3FTb0lu?=
 =?utf-8?B?LzV6cUJPWFRnY1l5TDk3K0hSbEY0bTVtalBBdEp2aWFlZ2JsVWdYZksvT3U0?=
 =?utf-8?B?UUVJK0VCQlRwWTlxWlR4cklsaTFCdEhqRmZOR2MwQVY1ZndNZUNwdjhnMWM5?=
 =?utf-8?B?R3NlcFQ2bTBub1QzdnFseFA0NWNBVjVoK1QrTnk5ajBWQmYyeTk5QVNUcUti?=
 =?utf-8?B?bHdGYTZsaWpZa2ZYWG1HT05sa1lEeHB5bDZacWZqTXhaL0ZnU3Z5c0FZTXV5?=
 =?utf-8?B?dXdkWEYxYys2UjZ2V2VvWHlnc21tb0wvZkN2VDJUejBFL3NrYjNJQkZEc04r?=
 =?utf-8?B?ZnlXZ2ptVE01WVNRNm04NHg4WjI2Q2czNDh5Y1Y2UkRHdlVxSVdkdWl6Umcw?=
 =?utf-8?B?SExrZE1iZFNGN0cwbUIxSXZPSlh6SWtJYUdVdkxrWXpxN0k4eW1UQmtpUUNm?=
 =?utf-8?B?UWxibUFHQ3FYWjJtaWZXaCt5ZnFKMGN1a0dUODBqNEhDY1dONVlnd21xS2J4?=
 =?utf-8?B?UU9OK2R0Rm9tSWRib09yZ2NGT1FxN1FxRHpldUNtdnZZVG9QV0ZPYzRJNitp?=
 =?utf-8?Q?Lq2Fn39U8qXCOP/I=3D?=
X-Exchange-RoutingPolicyChecked: BRTUEMvRbwT68wvHvnxwSi9eRf98eQ+L3Sb35hUunAtk6GCUH8HJiJo4h0HxDcE/iG2CgBtmJEhabhmOTG2qSqR1MBWPXoTssCr197cLP7qlqYjmpxb2nGceRuwYf5Oc1osCUNlh8PY06jS1MmQacxhDaiBBaB0YB9yFQEBXQ5tsAmDr9GR8fdkR4Lu4TeJfAk+f5zMxfl+IB/pY2fvsUC9qVYsp4c419yOiHrVwNMVs6UHdVnMSGUGFygWi5jDvKZHqOrp9sjJF9Zlb4nbFP2Oekqa9jlmxCrHe+XeP9ouWv3oZh8tYZMktUQ9e7lTYq3bCgVvtUSpf5mty0dXa9Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ccab5ab-369a-46e8-3306-08df5205a332
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:53:47.7792
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4hoqryg8k8M4cDLdooPrP8y4NPNcdG/NChRu2FuB6V7SiJ1rsjnDZBEzWh7xO5zmYq7hAovT9eX3LXC5o1/EIiAgusBUtAVwMZGMMAi5ZLU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6199
X-OriginatorOrg: intel.com

On 12/2/26 1:48 PM, Przemek Kitszel wrote:
> These are fixes for problems that are already there upstream, found
> while working on the XLVF series for ice and iavf (more than 16 queue
> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
> for net first.

summary of sashiko feedback:

ice patches - no/or pre-exisitnig only, please merge as-is

devlink patch - too many bytes allocated for same netns handles (8B),
please let me know if you want v2 of this patch or its ok now
(more precise allocation would result in more code ofc)

> 
> Patch 1 fixes the queue count passed to the FW when ice moves VF queues
> between ports of a bond: only the queues with a valid TEID are filled
> in, but the command got the number of all of them. Reported by Sashiko
> on XLVF v7.
> 
> Patch 2 takes vf->cfg_lock while ice changes the MSI-X vector count of
> a VF, which could race with a VF reset started by the PF and oops.
> Reported by Petr on XLVF v7, XLVF also extends this path.
> 
> Patch 3 makes the devlink dev messages fit any number of nested devlink
> instances. ice already nests one for each subfunction in the devlink of
> its PF, and XLVF will nest the VF devlinks there too.
> 
> Known, not addressed here, as XLVF does not depend on them: the MSI-X
> change remaps the vectors of the other inactive VFs without their
> vf->cfg_lock, and its fallback to the old vector count, after a failed
> VSI rebuild, can fail too.

sashiko has not bothered to read the last paragraph...

> 
> [1] https://lore.kernel.org/netdev/20261121230123.316391-1-przemyslaw.kitszel@intel.com
> 
> Przemek Kitszel (3):
>    ice: move only the valid VF queues on LAG reclaim and reset rebuild
>    ice: lock VF config while changing its MSI-X vector count
>    devlink: make room for many nested instances in a dev message
> 
>   Documentation/netlink/specs/devlink.yaml   |  1 +
>   net/devlink/devl_internal.h                |  2 +
>   net/devlink/netlink_gen.h                  |  1 +
>   drivers/net/ethernet/intel/ice/ice_lag.c   |  4 +-
>   drivers/net/ethernet/intel/ice/ice_sriov.c |  7 ++++
>   net/devlink/core.c                         | 13 ++++++
>   net/devlink/dev.c                          | 48 +++++++++++++++++++---
>   net/devlink/netlink.c                      | 14 ++++++-
>   net/devlink/netlink_gen.c                  |  1 +
>   9 files changed, 82 insertions(+), 9 deletions(-)
> 

