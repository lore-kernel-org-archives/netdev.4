Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796924016;
	b=NfJP06lgJIqvY95KiO1GfJO2Kw5PM5cZAr7MAuRi089fn/UYE7jqnqByCtDhBQbvXhN2
	 8Ma3U1GFoxqN+4KoLE+9+b4tqOFpslQZFgBhMWpysBxJDRsq66Tq2fxSqN13C25bgimvv
	 KkKoOaN7DFvAS/TczsN6WzlnkfAnPJ8byvBPoxD/L+ZI/mjGNjOGnEPKwkoXKfBMphX9f
	 KccXJyhyY7INPSpbuu7il5vm7ZrVJ9BeH8zQGLu4pNG6ZuE+eA59alMV3Jjo6uStiHzfq
	 atv/r0BeFBkbu8IXQdlDSsi78jeZi5TLsiK+bAar6ORLnpx850yVAuaxT91C7TWtv4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924016;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=b8ndJ+4I0HmV2WK7DWBnepNgUaLvIYLtc3+7uLt5MNU=;
	b=P0GaoZGPZOY4RJg1cPWYGl9/CIcEofkBOfEadyYpBtz1xHTXm/3V4zuCKB9xW7qRNtwM
	 ZZfLRdKqcq9QiJAyRZhxczX8uu+NkK3p/0JSgli7/oowE36H5OtmEQyJmbNlh7sAO1L4Q
	 ofOtg9SgzrYWM1sFSFUwDZrJTyhVaPHZTdEq2A/Dk7IcRcCk2AL9fzHCXXKvdvjP/VcJF
	 kt9Sp0ZkotlnzP+XC+7H2vIUQOcWr6ty551Z6chzYE+oK+Dfs9aV3kSyxZatIoBBq+Nod
	 QFinwPYlMkESgoky/s2VQi+364md1YhIPvtTtnqrye+2MZV7SVelf+f4pQI6H2SDoGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M3ZCuLKt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFAE606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M3ZCuLKt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796924016; x=1828460016;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=b8ndJ+4I0HmV2WK7DWBnepNgUaLvIYLtc3+7uLt5MNU=;
  b=M3ZCuLKtyMenhN6togzNdomWlUe5PkXhGISOsS/Udt+3lnVGYQTMVoDm
   tK5HY4sZkj1VYk7vD8cMtU0yrQyzjS6ZBpgblghP+90wR0zN/0EbOOWXo
   x2gyOSxZ505Bi9sMN+0y4oyvhRil6rQU/gL7AR1iau3iAzWhxcGl1+s8M
   ihmPoelFY9+o1TXxNWWbwRe3aqwyXRrdDwP5I4aBtqHW/dPzirMoerKDg
   YIgsIRXn47k8asN75rAYz5BMhqIQbYcyIqvsdvToo+kCbrxc5Bujpms+s
   LcZx4J27Q3xJWTv0GZ2wU256ON+gjqyz8hQE/MwyUwvkc+e8af/tWhCTM
   g==;
X-CSE-ConnectionGUID: jxEz5A9VQYy6UU90bcifRw==
X-CSE-MsgGUID: yNZpxqgeS6ml3OZ98CCm5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5836171"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5836171"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:33:35 -0800
X-CSE-ConnectionGUID: 63KA1IueTayIvGoMkhdYwQ==
X-CSE-MsgGUID: XL7rcgqWTguRfkkZBJr9Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7127203"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:33:34 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:33:34 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 09:33:34 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.28) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:33:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KoqRcnatFxs3Z1Gzu7gc0jG6vNRek6bjo73KTgvOuB9b/2W9618LWWD6SQCGbPSBZ/iXT9q+pboo5OPF0FaAobdSr0oKmaIvb3snMdY2t9j3tKNkTeLHz6/zMzerVQ1zmMqjauMAKkX2ZFgw6mLd8oawlazCeauOl2PVI+GeKX/Y0vwRz/pVpNqS30TNdkGZhhl+gxgOECCatVTByqDbSfq92cnLeITpB6naj+V3ubHJ9XFY4WYVTZBLw2Ck6wNGMBUCO31D1kYn+lkpawmROduSbheDB/A+ZheCjndWePf30tuX1byLjt99F0CeCjYX7OK+RUBnFQRj53Lg7pkijA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b8ndJ+4I0HmV2WK7DWBnepNgUaLvIYLtc3+7uLt5MNU=;
 b=tehv8+8Owk0SjLB0CEvgy+BfBYFAHUHgy5TnzyoXOoOwDDa+Qey/if8Ry0YrNDGnd0kPT6+IOJaEUsOCO1YyHuEKpy47AV/o1IRDPVPyg0fTcgUy8HIJxZKkxfGfAsYnpzLpic/AyOwlTzkMvQiWdS7k9KFkgo12mdAm/luOmTO6sdmDitTyGCrxj2IpCqC0GQK+lSagp7tfwlZP3yR4BxI3BmiZXG0mwUzbAn/J+UEpIJHB5r2PG6+vu5oe3mc1eayXWHPU1d70hkKJt+1220Z/gNUZ+3mPkoi9pSbJzc8P5yU8BMZwR0hNUANCTbatAMzuoaoOhcfeCnr7uVBQAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH0PR11MB5926.namprd11.prod.outlook.com (2603:10b6:510:14d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 17:33:22 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:33:22 +0000
Message-ID: <ed7902c6-7015-4ee0-bb27-7963a927480e@intel.com>
Date: Thu, 10 Dec 2026 09:33:19 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/4][pull request] Intel Wired LAN Driver Updates
 2026-12-02 (ice)
To: Paolo Abeni <pabeni@redhat.com>
CC: <arkadiusz.kubalewski@intel.com>, <poros@redhat.com>,
	<david.m.ertman@intel.com>, <marcin.szycik@intel.com>,
	<przemyslaw.kitszel@intel.com>, <willemb@google.com>,
	<andrew+netdev@lunn.ch>, <edumazet@kernel.org>, <davem@davemloft.net>,
	<kuba@kernel.org>, <netdev@vger.kernel.org>
References: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
 <364202e0-0619-401b-8192-b77942e57164@redhat.com>
 <6d250ff5-4144-402c-a1cc-88f62c6c1117@intel.com>
 <27cafb44-9e81-460e-bfe7-346ebcd34858@redhat.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <27cafb44-9e81-460e-bfe7-346ebcd34858@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0118.namprd04.prod.outlook.com
 (2603:10b6:303:83::33) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|PH0PR11MB5926:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c8f218f-35b5-4dc4-3ebf-08df56e3b022
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|22082099003|18002099003|261028144727099003|56012099006|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|10067099003|261009223027099003|6133799003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: HgzkL4PegAxM/Jmbdbe/BwLwS4RpXwL6slq9zYOJNN+GQRd71EwDxkcPVi/cVwxcq90v0a7RG/UAQD8ida2Qfl5C4iWrN5anlZcAvwhyRiHzW83aH8T0p0ZdQkKZzQNXlDno29OgE42YSI9OdNJP2FoMTQWqLczAniun2sd7VoaY5XzSPGJeIiiRxyo+RunTdrHMG3tDlzrLQTiVe8fzLlFKkybDOzy/4QOZrvN54OenQKPU7CHOjpLWiKusX+ou+0nPb0tYDv/NouFbFoN97rGJtqKJD70ZtyjFj6AXZCmMVaplR+9NnYsRp2XO/PkX3Y1beEBTYteeXbJ3YvMUf6s+8Wg1o4ZD8G/FvG+fGhOSM/A172RlfkGbK1+mRLX4ZZIcVxVInCg7mZ5hV4wj9TwF4OY3JKK/9GlOinPcmjyCsNGWt8uTxtWNQHvY1BLQIuBf45wfHxxHk4VJvi0aKWX4S2rxl1iYL4X5zR1ndBfAU9EJtYNlG6Ffxr6G/rglQQ2/VBG1aPNHkqkpcM/VeXyZWEBzgmzI09OW1qxMdwKjxzBMGCcAybwRgUNoPcKty5bok6j3t48ZtOGG8dht1sj2W8Hz6lwp4oHUg+mAdKlT4qTBfCbHloPasDFWB+I4zyMJ6O9fvHkouG1UNu6fRkr8/G0RyuDN3klObwdmJWc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(261028144727099003)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(10067099003)(261009223027099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vjd6c2dOc2gzd21QTTNsWlFuRmZ2NFhxWXRhWEJVeVNMTTEzQS9sVEJtNDU4?=
 =?utf-8?B?Rjd1LzkzaXZQUkUrczErSExzUEEwcDhBNWhGN0Z4aVduSGEveU1qQ3p5VmRt?=
 =?utf-8?B?bk1DejZpZElQc1V6UlBtT1FvQWk1MlltMnAxanlHdDlUbGw3SmZZc2MwOFlN?=
 =?utf-8?B?c3hTb2NPeTVWYWlsUUU1MjBRcElxY0h3MkZmc1FwWjhUS2w1Z2pNNkZnbUZi?=
 =?utf-8?B?c2NacnY3U0pvOGlwNjRWQTJqZFVSWm02dXpjeDNUTHRlUXFidzhSRnRsY29l?=
 =?utf-8?B?NHRGZDdSaUFGRjFNUnoyT2dqNndMZHVSSFZWMVVLSHZyQXBCRkM3SnVOdldy?=
 =?utf-8?B?YW1uK09ZaHZWdTdleTNUWDhLNWR5NE9wMHE0czRhZ05lL2xwSiszOXJhZXl0?=
 =?utf-8?B?M0hmMThsVzJCVFhHbyt1dWNta2VQMHV1ZEJoVkswL3VEZUZQOENZNHRMNDBG?=
 =?utf-8?B?MVRsRUJPaGk5OERKQnh4c1BZQ3B0QW9ZV1RXS2h0R2ZPNHl6YUx3S3dya0ZV?=
 =?utf-8?B?QWdjekRGL29jZFh1c09yeFN2RkxENTlYQ3hhYUg3cHN4cmhmK3hLSFdDTEFX?=
 =?utf-8?B?bXhXektOVDVla1lVckQwaDNJUW90TjN4dlBjOW8vRlp3REU5amd5TFQ3bEJE?=
 =?utf-8?B?UFdIdTVkOHVUd0ppY09rMGpqTld2cnZOWTVrUFZvNUdsQ3ZnUkI1R0UzSW9a?=
 =?utf-8?B?aFk2ZkszMXY1RDNMeWJGRkEzWkxwbktiZmg1U1lwZVBSSVQ5VDEvMWZyZkxD?=
 =?utf-8?B?NzVBZnFiMzl3TGcyZUNTYzRuTEk2a2traHJrZ0tqMGVBYW5WdzdyUzBreUwz?=
 =?utf-8?B?UmNUNVRveVNaZkJyWWtyWit2dGFYdjhvbjU2T0pENTdDU2ZXZGdkclFpVVEv?=
 =?utf-8?B?d3ZUUC9mQmZ2UW5ZMjRRSmVxbFhWQytvZVh5Nlk1MVZSUkJ5RkdnSmRqYzRX?=
 =?utf-8?B?VmZBbm5iOWt3bDhSSXY4Y1J2VzVSMENMMkRRUkFPNE5peWlqTEkwOXdyWHIw?=
 =?utf-8?B?dThyRXA1RmtoaDk3UFBlOHIvNE1lV05FZEF1L0RhUkkrSGh2ei9Ld3BNSm80?=
 =?utf-8?B?TzhLb1FRZGZCTjFIYTIrZnRhS1ZSa1EvUWxxSzROV2l2ajIxUEtyNXZTcW1z?=
 =?utf-8?B?RlB5OWRkLzlDUjBocjU2N04yVHVqUFlndjdsaWhTc0s4Y3BCdzdKVXBHUnpS?=
 =?utf-8?B?cElPeEdOOVlWZmtPY2ZTZUd3RG5Qc0p0QlhPdmtrOHVFQnFJUjlzb3lqOEVW?=
 =?utf-8?B?enJFakRhTFBJZ3JNN2R4N1J5OVpxdlVvSUd0TzgrODI4Y2RtajR0cC9oMDVN?=
 =?utf-8?B?ckcyS2JsL2x0d1gvMEQ1MDVjRy9lWlFjQlJ6UGtQdHF0T3ZTMUNaaFMrRW9R?=
 =?utf-8?B?b21zd1BrOCt4R3VYQk9WZThWUjZMT2JMRzJvN2xWTHFIK3p1NUxkeVZ1SXZV?=
 =?utf-8?B?RW42V09USXZGMmZmVm9vazNzTVN0YjZ1VUxWWjE2N044WUxUY1kvUVh4Wm85?=
 =?utf-8?B?YmI5R3R3eWZTanl1MElRVGdUY1RKVktBWU1hSHJFTHRsdlZIU251TlpjRjBV?=
 =?utf-8?B?cHdVZE9aVHZ0TUg1YVEwZ1lMbWJHK1pQV1BoTVhVK05MNWQvellab2c0UEFY?=
 =?utf-8?B?U3hVRmZQNDdOcmJSV1dqSkNlOEZEVnF4eXNPWGZ1NVlXKzg0SkRjYXJwRWlm?=
 =?utf-8?B?ZTYxblk1UFVJaGV0aUtuOEFDL21LZU1lZXpiNDRSa1ExVHVHQjNKS2ttdVNL?=
 =?utf-8?B?bWVXV1dZbmxVWTVieW9FMFNhaUVqajhRZUM5aHRwdFIrOTBHWm1DZzluZG1h?=
 =?utf-8?B?cVM0NzE3YXU1c0syOU0vQ2UyMnUzczNSamp3Rnl2NlpTd1JHc3B6ZHdRTWZx?=
 =?utf-8?B?RWM0YWZ4bmNKQzl3dFRDM0hubm9ncWovT21MK0k3RFI0VDc4UzdCaklqZGxK?=
 =?utf-8?B?T1RSZWRMNXlySU1BZFJLenR2UCt2MFdSOWJWQmdkVHUyWUZDTWVhNE1sSnZ5?=
 =?utf-8?B?MG9LdGhnZFJYTG9GSThNQ1NCNFVGWG5ScWFBMGhSbG5DVExnWUJyNVVSaW81?=
 =?utf-8?B?aVJqdjFadHJKaTlzZ2pjMFNnbHlXTlkrcEFpMksvSTltRkIyRlM2S0R5cnRU?=
 =?utf-8?B?bEkxeXlpSlZ0VTZ0Nk9ZcVhxQXVDKzlWMDNRbFplNFQyQlczb3ZGZkRjYlFl?=
 =?utf-8?B?dUlySzlSZkZVbkpOUElBNjhDODNsbkM2cVFKa2tQRzFCdXFOWnlpNGtmMVRH?=
 =?utf-8?B?RkhmNUJrbHI2OFdhQTEyQTFETkg2TXo0RDkzcnRMM04xcFp1NjdNYWJZbFJi?=
 =?utf-8?B?dDJiREFhclV2VGp3dlNnTDh2T1Z0OGwzaFZ0Tk9jRThGZmluRUtQQjRvaC91?=
 =?utf-8?Q?xLYsVMijxmQhy85A=3D?=
X-Exchange-RoutingPolicyChecked: dRVV6VpRZ9Wwx2ZxFvZpskfWAUulRjM3lJM1wPSiaZ4A0HVXug+2yUmdtPbq1Tc/DmZFr2f4OpZNq3C1iAweW8NpGYztyCkF4zYrIxFBAjJ43n95fixDv7xq0BUw6wxGiJuKbPdgu/FVHNkc8lq57ONafVv99glqst0IBOUakKfVUQP2KayoHQnU7+A0ljMbWTkMqc9OF39E9bv3U60H1PTQmHCPvKftyiT6F6C7vXEQyErFaXv1gau7PJHA/voDa3HbX/PomXqicWXUKmwqHX96cmwkqvfNyF7SUKfFj9dYWT/b4hB+ax1nDj55o1gH8frkKTWywpkVjPHMA+nfQA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c8f218f-35b5-4dc4-3ebf-08df56e3b022
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:33:22.5130
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ckQLMZ7CRTjeMjvzzODo5WCw84OnrZ27YUGi29auzZEAyZPOwB0gYaV9hHyUVWS4iO7fOLNVq8tC07qYZstY3X7xlUKtO3Zf9yJDSs8lIbg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5926
X-OriginatorOrg: intel.com



On 12/10/2026 2:59 AM, Paolo Abeni wrote:
> On 12/9/26 22:23, Tony Nguyen wrote:
>> On 12/9/2026 4:12 AM, Paolo Abeni wrote:
>>> On 12/3/26 01:22, Tony Nguyen wrote:
>>>> Arkadiusz Kubalewski adds support for an unmanaged DPLL interface on
>>>> E830 devices. Enabling users to check the DPLL lock status and obtain
>>>> relevant configuration information through the DPLL netlink, even 
>>>> though
>>>> the physical DPLL settings are hard coded within the hardware.
>>>>
>>>> Petr Oros improves generic DPLL pin descriptions using firmware 
>>>> provided
>>>> classifications to assign unique, correctly typed labels.
>>>>
>>>> Dave Ertman corrects the driver's reporting of maximum traffic classes
>>>> when it is 8.
>>>>
>>>> Marcin Szycik reduces an excessive memory allocation to a smaller one.
>>>>
>>>> The following are changes since commit 
>>>> c63b67b946fcd4efb24439f70ee081dfa485dc40:
>>>>    tools: ynl: reject missing regen path argument
>>>> and are available in the git repository at:
>>>>    git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue 
>>>> 100GbE
>>> Could you please comment on the sashiko feedback?
>>
>> Arek responded to patches 1 [1] and 2 [2]. We'll need to make changes 
>> to patch 1 but patch 2 should be ok to take.
>>
>> For patch 3, the comments are low but we sent it to net-next since 
>> this was found during our own development and we have not had any 
>> issues reported in the ~8 years that it's been there so it didn't seem 
>> like something that warranted net.
>>
>> Would you take patches 2-4 and we'll send the updated patch 1 at a 
>> later time?
> Ok. Please note that the above implies I will apply the patches (as 
> opposed to
> pull them from the specified tag): hashes will be re-written.

Understood. Thanks Paolo.

I noticed patch 3 wasn't picked up. I wanted to check whether I was 
unclear that I'd like it to be taken as well, or whether you thought it 
should go via net, have a Fixes tag added (for net-next), or something else.

Thanks,
Tony

