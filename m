Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797321834;
	b=WUcLX60qZb3veDUSesRa5HoKhPAJwu5TpqneHI/VGqBO3NRIWRrWPOhMO2QonIGCRXlV
	 jhvgDCUv3NIxnrNZkut7rzbbB8k9qKecakyrLZYeOsRJsxLnLtugCQMBuYQr2N9/T4pCh
	 rRI6CkNScaL4P2v5Eez/mP/d7sWRsPQuA7WLOnp/H/h4NirHwaoPIsApIhKP5078OHDkY
	 uT9OJsXXWnyK3766ZeonOI2WROwz2W6RdzcJUTNN4zzUZadImno8A5KZR6YNGJoqlJbJa
	 krhi17ZWC2MY480gpDF6BkbO5QOMOhaUCWCNw+rjlFrP2N9If4aFu4Pn/BO5J0p1vjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321834;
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
	bh=gpvXQxFDQI1wKEPWS3WEJME6U0AN3pvkkuNJuQ0sjvc=;
	b=HPSjg+EoOhP/D4kWrJpDPza2fzM/ldKqtpxUsqmTm1i8OyDZc/9I4prZrFmYn6ycZp7/
	 /giSAjyz7sPfxRnJeS5tIwnh85vkMD8R3uiMIO4H2eK8AaTJ0KomI0mMKoIeA7vz6XXpR
	 n/mLtzaMg/wCRuIotT2ltUtCVrdToe4by4LTO7dOuRA6uocybt0RVgWmBD2F4SK/OZZ2M
	 2vq78CvB/E8ICUvGe36ekg2eX/6PlHpFZe6K7mLEoJvFCA0aN9dI/WQGzDLrNGdxJ0Sad
	 y+QGBLeI8RAUAfQTHQbgrnDw9THvqv0BcrES7Tswj6otU4fyeiqrha6TdSBwuZlHBZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KBzhqAk7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DC7606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2DC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KBzhqAk7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797321834; x=1828857834;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=gpvXQxFDQI1wKEPWS3WEJME6U0AN3pvkkuNJuQ0sjvc=;
  b=KBzhqAk7fX1W1xZ5kPPXm5dOWJusmxwQhl9Ltr+udTMVo1RJpgt8pGIM
   FvUZRq+RdnFYsuKest26Fg77Tu7S4410PvYOJQ6meBk59o+KXBZt2dl5C
   bbI+9UPmwauvNgMKwGAyIaSEBHhBwVYbktrY1o0/SJlNnBjsfe1PvwUD+
   2SwNG5+z3zjM7sNY9weo7oMtRVgSW+FtnGq5I2OKHfPLCJAEFypWl+olI
   /ILzO3A6ZXotj31p0aR2Sc7AvgK9t539mehsM78KPN77syFM8wJDs4Wms
   bnS83pOloOe60wt5RGottTrhse0miy4I2H0qTnSZ6BhMRb8pyNZsejBgZ
   w==;
X-CSE-ConnectionGUID: qM/MH29cSbmhzhlGrvnsIg==
X-CSE-MsgGUID: XDC0NDA5TriJW1G7iXtSwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6353194"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6353194"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:03:52 -0800
X-CSE-ConnectionGUID: WKTiuq0PQDiHqy0vdUDc6w==
X-CSE-MsgGUID: nOo1rIuKTyGss333SVzW7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17078748"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:03:51 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:03:50 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 00:03:50 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.71) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:03:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d5nyV9q/g1DVu7zo8pXYCv9vLAdHQn/JW6IsHlXWZg1IbZeITzo8vrz5jrxIcca6tL4yTMD7srfqUh9VPNcXQV60uzwqo/zJ4wPKtKxEGVZoYSdFG7jrtVqiIx42cX33X7KfXEbkbtAWxrn9E/WCn4lQ1MMBy8nUkY6SysM/pmLFJLT+lGSp4trYCKvAR37nKVTcxmAQTA20i5gVTFvY8c0YIUAMxpyP38OQpqTVtwujeHA1O5i6OpqDJDFUCQIylT6tzKJIPTtq4UuUcOQwAf1wg/FvwOrCBm75rForDwIVSOt5Lhfh5hqJ4e7M8VORG8lQ1E/HodxBST+grAvjlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gpvXQxFDQI1wKEPWS3WEJME6U0AN3pvkkuNJuQ0sjvc=;
 b=hmckApCxXwlB7k5g+4HBBOLn8Bj//9O0sjAzGa6JdeVtIbBOCg9n9RyAAz2nwaxrS8ks4DgvyFaTFDWw8Asx7DcaEAtlqrAky8geh5K9CrKR4xNuB15FXOB6aWY5F3p/ATv2O9O/2UAKtSgKxbe6e+GwIhTwkgVG6rIpgt4f40/ZW+hFkf2jAa/NisGp0u2cunbxXD7q5BGha+pariHSQiOXf2lZWGLIsOpb6/rT0BD6S6dYsUDn/OesDmL1N0YqPm6U6uJWCKRYcgGbCcP1e5qNX00EpfrAaJ1qKI+3FJWQEx3gkxui4g7XqBw8mL6aq6SgfdRum8KScqc4TQvabQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by IA3PR11MB9085.namprd11.prod.outlook.com (2603:10b6:208:574::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 08:03:46 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 08:03:46 +0000
Message-ID: <f28f9a5a-8ee4-472e-a7d5-ed0b4a09f6c8@intel.com>
Date: Tue, 15 Dec 2026 09:03:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v8 06/15] ice: bump to 256qs for VF
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <anthony.l.nguyen@intel.com>,
	<aleksandr.loktionov@intel.com>, <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>,
	<jiri@resnulli.us>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>,
	<jedrzej.jagielski@intel.com>, <anzaki@gmail.com>, <brett.creeley@amd.com>,
	<poros@redhat.com>, <donald.hunter@gmail.com>, <cratiu@nvidia.com>
References: <20261211215053.87951-7-przemyslaw.kitszel@intel.com>
 <179712486011.3136.5813648794198857872@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179712486011.3136.5813648794198857872@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0155.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::11) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|IA3PR11MB9085:EE_
X-MS-Office365-Filtering-Correlation-Id: 12d45992-e297-4182-7093-08df5a81f190
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|7416014|366016|4143699003|11063799006|56012099006|22082099003|18002099003|10067099003|261021121427099003|261028144727099003|261026140227099003|261009223027099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: tyGmTO+7ttPLS+JKmFqxJuSNVLTSGW8oi6wHkJxZyR+dOaceOI99AlOrfj/NZlg1/mnzgxcoxt1Agam1zrDFjDOsyWcuP3n3p/TtjmQy8Mk95qU1eQjkgTzw9evBJ2yn3AIjTFRYX1nwqkPfpIMfLvs1/doEKQ2h6+OUmPHMeqDhJmhoZtEZn9TPVSpOzyBsKZR3+41POW3VN+f/9SBmPi4//IwjM9TrwuWXClrQ4OgUKtpldpJmw3nCcLF3ztkW9A84iJECG0o2Y0b9JRllp4viwLdSRryiqMkVFfxMrn4gEH4FZBzHL9nwUy/JjEanbKuZI+Qiv7VbW4YwSHf1wbhkvDeWfv7FCBjJYOtd38xzHBcOpS3H1XykYJEXUnP6s8QYb80bE+q8AXurSFJRUplk3+MpeYfFqFpkWSvvZEkmqB9K4MZvP4mAmhxHiqNmcMerSoeXwk/EZRq170r3vAuN72fJwadYY1Ll1R6QUx1625UQ1ePX4UydDu5B3NubwTuBg/vooiw3hKrIBKgz9UOxanmX1L6C33P3+fQpF4aEojXABeXi+s2wMQf+iRleD/fdiWSur1TnW2ejeXHWE8CjW/k1iuHS4XESwnxx5lGri74qegMSfW8q6eIiu3j2tpcQjvm71SpEcLlb5uQR1rA2zeFTZOlI83xqep5RYLk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(7416014)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(261026140227099003)(261009223027099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U2FnSTUvSzVmeDRiRHAzZG5yRzROUStBR1lQZCtqUlhreTlwNXNoN2dPdkFW?=
 =?utf-8?B?M1p6NmNqY3VxTXBUZGd0eUlOMUVmbGV2M29EakZ4bEw4K0I3WUhSWmZvR010?=
 =?utf-8?B?YURaUmttcXR1cGNwZmhzK0JWU2hKSTJJaXZMVk1uTS9VcHRTZlV3SHlmcXJr?=
 =?utf-8?B?TGVXZGR0SGkwd1AvbFJJWTVLYjRQcTNwWEJ1L2plZUNSTHNORmxlVFg0RURN?=
 =?utf-8?B?dktpdnJRMFp4T01JVjFNSVBSeTRrczM3Uk1ldHY5Z0F1cllPODV1UXlLWGpP?=
 =?utf-8?B?Y1A4ZkcyYnZXdGVNeGU1bzdEbWhkRlZuVm1iaGZQaWlKc2NGUmM0MzRBM284?=
 =?utf-8?B?ajkxQkhpMWkrditmbG5MSHIyK2tORWlzZjFmSVJNTlhQbGE2NjZYRlNvTkw1?=
 =?utf-8?B?Z1NyNDY0WWI0YlMydkJsQTJyZTFOMnpPQmEwK3gzK09pa1RUTDVrNnA1RW5C?=
 =?utf-8?B?RklQbjlMZW5SSUlid2Z0N2I5STF1QzYwa0N5OElITU9wNkNvRDJkZWNTNHla?=
 =?utf-8?B?VVBicFVBVjhpRlM5MDRIbklWS3pqSCtPMWk3dUprUUZBZm40VmQwLzhKY3d0?=
 =?utf-8?B?aXFYR2Zpem1jZldSTmxSd2RaVTV1YTdwMlJkRFZ1RDR1UXpMclFLbW9ZNmhQ?=
 =?utf-8?B?a3BZZFdOcFppbFVXZGFGT2VRRHlvWlRVK25RWEdNYVZWVm1QWUlMMEVCSUhP?=
 =?utf-8?B?a2RPZDNtVzNLWXBrNm1CTFdreERmaVcvREQ1N1N0WVVmZjMxTGdjQmFoVXlN?=
 =?utf-8?B?cUVtbGJjQXlkRGc2bzlWd0wwcWNzN2RBQVRKR3h5eW90UG1hWGRXUHNvOVlL?=
 =?utf-8?B?anhSR242WFVhSnhnQytFbWszZytzNTFOQmxOWTAvcTJJV3UzaE1PRWhBcUJF?=
 =?utf-8?B?U0c5MWI3aDk1SUFmWCtlNktJWkNIeXpFVnJ4RFdHTmcwZFFENitsTzRRYnFk?=
 =?utf-8?B?NU4wVFozaW5DN1Y2b05nV01ZcEVmdVhhOGNTMjkxYUR2OGttaVJVMCs3cFNF?=
 =?utf-8?B?aWZOV2UxdHZQaHhmSGJTM1NZRldNdFpNZVd6Smc1NC8wTHNZQmE1RDY1cTli?=
 =?utf-8?B?SzdCWk1OZU5ydERUY1hlMWgxaHBBT3lNN29sMzNuREQzaUlOQTBkVmw1cVdR?=
 =?utf-8?B?eWQrYnVzVzZWd0ZXWXp4c3RwWlRFbXdBSGF6eXczN3dBWWRWcFUzcEtJVzh5?=
 =?utf-8?B?czBmNmg1NGxtenVUcVBpblZQNEF1SnR0WE9jVXEwWlF1dy9LSHZRN1Z4YVFW?=
 =?utf-8?B?V1RkVEF5TGxpUDA1T2xubklBeFFkVi9QOWRaYmpCRkpXdUQrNGs4dEVpNW9i?=
 =?utf-8?B?MDVkclRyRnJzNk0zMFBGNVBkM25QTnRQVDRHWWtTWS9nbXpVRWhGbTZiQjEr?=
 =?utf-8?B?dHBoK2JKYnVDRW9tY0NZNEEwRVh6RWRkcHV5N0t5QTBhKzVKT2VzL3ZKaDVo?=
 =?utf-8?B?N29ka2NEdUlZZ3BFeE1GbkcraURqUjQ3ZmpKZTVMc3F4ZmxQSE5iUEs0Ym42?=
 =?utf-8?B?ZnJNNXhUSWJHbHFaanQrbHRTT1VBVTlrWlR0MllSWHozNVc5VGcvMHR4UENp?=
 =?utf-8?B?b0diempwMmJ0UHBNM3U0enZYdVl3WGFPZUJDamdoUStFbG93a1plbUVFakNV?=
 =?utf-8?B?SHFRQjU1cFFnN013ZkErT1hlMVlibDBrb0N3ZzNSeHZiMjh5OUhTeVFyY0hq?=
 =?utf-8?B?QVNsYm9RMEIxL3NEZ1d0N2JXUU5IQnJuMjNUMHp0VS8xZnNEMVVQejFlZFRV?=
 =?utf-8?B?NC83NHhjSVU4THZMT3FzUzM2V1g0MTVtZktrVERsNjAyVGErcHlCQ1VHTm1B?=
 =?utf-8?B?ekZKUUd4T01OUjRadmZvaWNzQlBtQWs4REYzazkxdWs1WG9rdE41L3UvWTlW?=
 =?utf-8?B?RVdLaVFrN3RJRHc4TVQzYkVrTnBxN2d1Y2o5bUZXb3VqUEJRUXpVSVpVZTNC?=
 =?utf-8?B?cHh6b25CYWtWa2k0YVFQckF3c3c1UXBwd3BLaC8xbFdwQ0ZtZzMrWVI4clJi?=
 =?utf-8?B?K3lSY3lsS0g4YytIbVFPN2xtY0NFV3FSQTlzS0xzNUM2M2s0Nkxta2tJZmx4?=
 =?utf-8?B?NFpsWXpVSFpwRU5UdEtxTis5LzB1UG5uSmRtSlplWENuL0pyT1hzbnh2b1Fh?=
 =?utf-8?B?L0YwQ2x5MHVKNVE0RmdrYUxWWmRsNW5WbGEzZnkwY0xqMWswUFFNazZVdHlS?=
 =?utf-8?B?a0taT0JDajN4elRrZW1kZzJjeUp3U0o2YVlVRkpmSHU3cktnNkdrUW1VZFVF?=
 =?utf-8?B?eVdzYTYyclNPSDdBNy9JQlhReU1pS3NPbW9tMEUxSnU4Q0IrT1pQaFo1Z05E?=
 =?utf-8?B?SXQyTVFrWGkvb1VJalhYZDZNSk9IUllKNkZmanV6VmtLOGNtbjdCaC80V1ph?=
 =?utf-8?Q?ITy+NEedX43iObHw=3D?=
X-Exchange-RoutingPolicyChecked: o21qdDiILi07COWhijERpkQ+tkMPPHia/0UjJNvcSy10OTJAakGkH6gQICtq6EQxq9H8J7rSAFGHqr3LWfGF592f45tDjdvRUnLocfHo9SbW1atAPJ5ixfcE6ltTyEDchfbF4EDZydvpUUFML6JgclYvQ3uYlwETGn9KTBZCxWBvghmYXL5bxuWQbCRWE/NVKDTSqakAE+fm8OzThAHGL33IRBPRtyI6ZemdHplwUcOBpzcmjLtGE4D042nN4o254+i6bmr7RXyJmFPMvpF4WPh5nR6+SxAmLgME2ydbaNk3pTTCFzaX4L+2/oq8+PWW2ZRGfKzPEgMsnigseQKk4w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 12d45992-e297-4182-7093-08df5a81f190
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:03:46.2128
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fgUwabQcj8XyJy9DnCv5d1mGSTEkpy5dp3pcELDkVhhNUnY+xllS2hqM66ZFKTBq5aP5wPBAyF9NotKvU6Yierea7PQSUtcSEIp7BNCIQJg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9085
X-OriginatorOrg: intel.com

summary: please ignore, despite some fixes squashed into feature-commit

On 12/13/26 2:21 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] If ice_vsi_get_qs() (drivers/net/ethernet/intel/ice/ice_lib.c)
>    fails on the Rx queues after the Tx queues were already taken, the Tx…

problem was pre-existing

> - [Medium] In ice_sriov_set_msix_vec_count()
>    (drivers/net/ethernet/intel/ice/ice_sriov.c), the VF is not marked…
> - [Low] The commit body leaves out user-visible and design changes that
>    appear only in the v8 changelog below the '---' line, which git-am…

// IOW: fixes squashed into feature

a little fix for a problems that were newer reported before AI, but with 
the series would be more likely (still unlikely() to hit

> 
> Pre-existing issues:
> - [High] Before this patch, struct ice_lag::q_home had rows of only 16
>    entries (`u8 q_home[ICE_MAX_SRIOV_VFS][ICE_MAX_RSS_QS_PER_VF]`), but a…
> 
> --

