Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861071;
	b=Y5CwvFzdHmmvGhzQBOho02JTxYJDUZyOVrfxLqKM/0lKZOgsOUMOf4Zy2Y7pwQa6WR4P
	 ky75RSW9Mrqw1QkgWQRl42ovoCN7vosMxYqycyWVH/oadJ7H/e4Bpcm1Dku6z8bB4CPxz
	 DJa4VmPeuYX+mmNv//uO1/cRLW9PBMBvBkWJXSwkNmUNyxdxEbCA82sznxDhYcK3lIphD
	 zleqspBoYoGiEcvIo42CUe9AqlTFdXq8XB+7bZosMKuQ3JUji15Y1HY4YkgsaWzdLcgEP
	 s0kdkAEs5kT5GKv0WrXtwwNKjcytSvFkI9K/dmL5xsQXHsALveIhm8ARwcnBvnC7Ogw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861071;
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
	bh=izdrl8O10DIeeXPqpz/pX2L39ry/R5aW7JeVTGlbapo=;
	b=cqgNW/PQvHY9a/CzD7vbLEXW1OXUJd1xK29RiP5phChwEFgXzLw9GiXKkUErJQd7/D/Z
	 yO9zci3nHyY8Q7WAy93fPGnUiJoq7wQwbiF0G9n9TV3fCmZKdTBkGzHwXC4SupHebH/Gm
	 xnxHSyFJ6LIWmsDd3gdxE7m/1TV47NgSy2qk6ZFjkRJHqsarI3bND4MsbszwKFHnVjOAv
	 96UosWVcPFp1So4m15KxH5Hn0FraUDAeu5u2V4VuNcJo8o82fJIvVhJKw9Rs39QgNH403
	 Jdy/7UNrLjmU3KaASHlbCWlOYsk+x/TnMti4pGIz2oxITy5BtzOlT5FGRdlaGUpzGhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EfosbyW3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92552606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92552606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EfosbyW3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797861071; x=1829397071;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=izdrl8O10DIeeXPqpz/pX2L39ry/R5aW7JeVTGlbapo=;
  b=EfosbyW39fH9nLKdYGbEqEkmV/5xtMKpqfv2pVWVKH2H3yX+OsUjakZ3
   Ey8UU9ahbhALkLMLyTKVUWCqvA+h95DJo6DlMoYA/ND8l8vSrdJgvaAj+
   dNPg4oUa6Cln/oabVsGKw5wtCm2BDCelSvN+UY1DfpmrCsqvwJtuGPTnZ
   Jpp8wDH2pMQGuge1KH/6WAFjlizoIFqmJvTyKkOCl2AOdLbysoOqkTx1w
   cwSW05WhGcdhp/4Xc2c1K01DhCOwq9b4AB3F4eY4gAD56BBe13xvGhqJl
   jPD0qI5LJTs8weQZkYicLvyjlfhG1WT/EGzGl5syMGpgbSvpoPtJu8ZpY
   A==;
X-CSE-ConnectionGUID: h/PSYwLsSrauwcZyerhqUg==
X-CSE-MsgGUID: lO0o70PCRCWWOEor3e+ygQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6550043"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6550043"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:51:10 -0800
X-CSE-ConnectionGUID: EP6SkCrNSUKIhp9Mm2Rkyw==
X-CSE-MsgGUID: e7vehXWdTV2pRZGwu8+9Ew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20703848"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:51:09 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:51:09 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 05:51:09 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.22) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:51:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eHYJHuW9hCex/Oqgcxivwc5v8w/FnURxkZ9aLfGrwls1dL4euHPvwfVFjUzf8SRlHv+fyMVjoS7c2F74Fz4coDVcTepmkyCVZhmxu/5CdWUGIAgIvmv6V7xov/mh4VK/UNqYp1dIITf7M6faGKWa4/6+ebby+HiJCSPLSgscmFjwSgcUfLB5DMKbh9P5CCQqRKK0/0GFJ8GFB0fS9Dge4Gps5DThKzYEzuYlyvB4Hq/KDgYYyaOV27/FbdZeu1qjX4i2S+2o896GP7Scpee8uhlN43Nr1mQwXBvZWh8lRSYuTNOYVYUZ8lQGpigqANxBELuFw8ce4GPhh/C3o270Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=izdrl8O10DIeeXPqpz/pX2L39ry/R5aW7JeVTGlbapo=;
 b=bInLEeEOVDUMXedQdluwglWyVvt+5YBNbb1Zo9ELd6BBy6XRTp68F8qoHDqzTPJWFR5VkPOLSkecy83jjHUokRhvrNsWUuXsozewTJaGzWf55ftVZHhCIgEVCalBf2J9EhXMssaa+hMBU2Jj6+X05Kh04rb1lls4vvJM7NwpoTjz+Gbomh4DmTp/3IRgcC1qhLJ4Wahi2/jPriYnvw9Eu2f/8pR0Qyuv4/xtOpn5JCgI68pu3G7DeddPSToTNTb9NdxqNLlGnzgn+bvHurZjmGT9AS1ep2iSXC6Y8wt16e5PbHq0Tk8GCO5JYEDf7Gqn73x5GTS+2ZstaIXLsvTi+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by DS7PR11MB6040.namprd11.prod.outlook.com (2603:10b6:8:77::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Mon, 21 Dec 2026 13:51:06 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:51:06 +0000
Message-ID: <aa2c37ca-6c3c-4d24-b07d-6d33ac02d7d4@intel.com>
Date: Mon, 21 Dec 2026 14:59:52 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 2/2] ice: don't block on locks in
 ice_tear_down_devlink_rate_tree()
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <anthony.l.nguyen@intel.com>, <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>,
	<andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>, <poros@redhat.com>
References: <20261219043108.70389-3-przemyslaw.kitszel@intel.com>
 <179774363878.3147.2508699465556120148@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179774363878.3147.2508699465556120148@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI5PEPF00000918.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::926) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|DS7PR11MB6040:EE_
X-MS-Office365-Filtering-Correlation-Id: d5ae12f3-246c-4a60-3eb2-08df5f6975e1
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|261021121427099003|261009223027099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261102130727099003|11063799006|56012099006|4143699003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: oQya2YusReTZ4LfoPZt7nAnYZXkY11DNdMOoysAe9ZgE3SnOtvm/JWEHIAAl9vmKRrdamzUhLgIzw9fa0V41sF+S23tRzTjraYG/dGK1jYcWnaM0utLO0Zicjp8vMi9wehkbZnwAqFFDi8lu+1Zz+kFrRXGPlYSPuhgoMKVffwOpOkfI/67f5f18GPkEfHrVLZBjw4FFm6V2QgcZtCjpAKJGPYZ1x+XIzPaotXOjnSMvm8Wv64sOKH1IcWG37x8/LH/aOmPIedOWfOLw5xJjBsC2ar6ob9XApCzNv7dmcg/PKCNo0wG0twCXN++nxqOdhaoyCAUx1lUPAlx+5zFIa4h8o3doytKT5J1HCP+TcWsdTOWxav1yrRhcwbMZnFT2FJit5OvMrh3QWmPwMbfamu7K9HiJMv73g3Ejgjtyn3U0iR/wHgvfzHHj0axp5xp58C3Y0SERPbIXcZKgp6R9Gioo4BRm2CL6PEJKmWx1X6EX8y3Ccf5XkhPeQxGTNRl9dXtilSxh+odLUKugtHdY1b4mDgmwi4P7JT3qxO8ViT5v9oPkTq1qaWzsY5VbJthJH4hiZFws6Ki0PGcKwZe/BRYWmCO08L/ZFoVqIY5SCFrfl+Yb9pJ96/UUVgDunSL7pidUnSuVO7ATuR270pypaYEEMTIyoQjdi/dRCQAyXbY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(261021121427099003)(261009223027099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261102130727099003)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZDh1YXplcERWMDBpNEMzTXA0WHltWlJYMjJGT3lVZDdsd3NYMzMyUHU3aWY3?=
 =?utf-8?B?cHZoWGdGZ3MvU1NvRGR3OHZuWFNLWFh4d3NtVUs4NnFPM0lBdWEyT3I2SU1o?=
 =?utf-8?B?Zk1MeVBVVE1PWTR3Qksza1JzYkxQVWFqK1RpdElvOTd6eDloNUFObXVqVXRF?=
 =?utf-8?B?amlObkNGa0JrcHYxNk5YYnRYRk9aRTN0QXMvcU1YQTF5UWt6d0ovTEVZZ0Rz?=
 =?utf-8?B?Ynd6WmJKT0JnbmkwcFdTOGhxd1A2czdTVFVSL0dvcER1TnkyMmZDNUdzRVRU?=
 =?utf-8?B?czlrU3dnSGhRM3NXckZFdFFaMnkzZzVOclAvTnJyK2ZidFhyd0hONEpSUnlr?=
 =?utf-8?B?bEUrakNZSUY5TElRR3BWSUtYZUtsYnR0RDhPeDRSemtHOHFtSkJsQ2p2cUZ0?=
 =?utf-8?B?ZUNiZktpSU9wWkFTTHFRT3FWZDgvN3NiOW5hMjJGZmpuRVRpNzI2bWNNTS8v?=
 =?utf-8?B?cTk5dlltZkN2Rk9WYXZuVGN3RTlUQU4ycVM5NlRjc2h6MEJzZ0lZeDRZUUlz?=
 =?utf-8?B?eC9peGx4TU53VTgycnBvQis3NmYwMVFIN09sLzh1aVRWeWYyMG5rZ1NQRHlK?=
 =?utf-8?B?SFc1YUp3Qlp5MXY2aHVlWXptdlIyRVZvaHdkemtsUlR0Z3lEWE1EbW5PREtY?=
 =?utf-8?B?RU0rK2VkUmNHaGhaRXBGR2s2WGVhZEhkdCtNSUhTcndsaFZ3VEc4dzJDcU9h?=
 =?utf-8?B?c2duWmFsZkVkZmZEYkFPNEhKM2Jac1lKTTZpSlpsQjdoY2QzTm1hcWJoNldD?=
 =?utf-8?B?ZHMzZ0ppdjQyRU03VWRNbk96YWtXZ0d5OFM4cVl2SmJ6NFRSMmZSTnQyM1dR?=
 =?utf-8?B?NStOYkNrVjB0Mm5qN0lQS2dRbVg2bVQxdkp1VS9CSk8wRTU0cDNUYkxmbWVa?=
 =?utf-8?B?dDRmdm9pNi82NS9pQzU2bFBUM0VsYUorUFk2TXZXaEJMWk5tQkdIYkpURGpy?=
 =?utf-8?B?dGF3VjYyanBBOExZRjVwWTBuMGZBZ0l2V2RZNTJwMFdnR2pKYjJwSm51S1Aw?=
 =?utf-8?B?ekl5NmpIRGlJcWlXQlUxMjNHaGdkMzVsWklBdVJPc0VLWVk0VjBETTlzaWdr?=
 =?utf-8?B?Smc4eXloaS9Od2kzUVJlc2VnY3lrYjdpaVJiaExteWVuT0RUMTFzc1FYbGtq?=
 =?utf-8?B?ZG1XSGZsUENXcys5THpEcEVVNHZnWGI5aU1oSzBpOGYrQ0Y5Z1plSndocVZF?=
 =?utf-8?B?ZjQvVVZGRmIzbGlrRDVRNXUrMzkyOW9iZ1gzdGNlVmo3WmtSRUpIT0tFVHY3?=
 =?utf-8?B?OEhKbUQrTjR6alYyaGozTGpkSmdFNEtEMlcyQ013NDVXTjZyTUpZMnByN0ox?=
 =?utf-8?B?NkIraUZ3MS96YlNjUFNGNlZOdExwNHhpbloyQjc0QTJLRTV0bWRqQmtLTlZI?=
 =?utf-8?B?R0N1ZWtIdGMxRG9tcG1URHBqN3pKcklSOThTUkR6T0FTNEZ2RFkxSjRHTGRm?=
 =?utf-8?B?bTgyVER3aXRMVnVCbXRmUGVhL1NaZ29QZVd2dHNCV2ZLT0JUSEl1UCtyV1l6?=
 =?utf-8?B?dU9vRFNZRTAvQXJEZnJlVldrd21qcXN3cGdzTG9iQUo2cFpoTFJJOUVkL0Zz?=
 =?utf-8?B?TzVaQk1acHgxNGRWVXg0Q1Y2MktLVzJlK0pncVRDMFNYL3RFWkM3NUluQnpM?=
 =?utf-8?B?R3VyeUhYTkI1S09TWmw4WXd1QTJiY0VmR2xlZjNMR2NlUjdQRm41Y0ZIZW45?=
 =?utf-8?B?WVVLVGliS3FyZXVsejRwb1FHUE1BSEhuUHhLVCtHRHBXWEM3NytLRGlPS2VH?=
 =?utf-8?B?MnRIdXRqVFdtVU5xRSt5elo2Rmt1bUtKeFR4UTM0RGlDd21FakZoYW8vQiti?=
 =?utf-8?B?eTlNT2JCS0Q5UWlCU2VHVnN3RTc0OEszRzVWT2RIVDlUVXdMc09aak9sWnZW?=
 =?utf-8?B?UE53cjlxbnRsSjR1M29DOGcvZE4relRKdyt3NERGbzBxSW5MS2tDQkR0Vnk2?=
 =?utf-8?B?OTluNFpyTUhDMmtybWVad0NSR3VYZFBCUFBpSnpiOU1NaStkWVd4emFWSGVF?=
 =?utf-8?B?eXpEK1pVVm5FM2RxQ09MMlJXTTBwWkFHMXEvcHd0NTloejVjV2hXY2JlVmc0?=
 =?utf-8?B?RzI5c3oxcXAzSzNVZEJ6ODdsRWx2U2xYbWl0TGs1S0Y4ZFg5WkxQNE5VS0I0?=
 =?utf-8?B?aTJ0WW4rU1dIbjRMV0ZmaWViMUlSUTA2YXJWN2o1RjV1TVdYN0NhUTI3U0NC?=
 =?utf-8?B?Y2VVYnJBY2tabkhhMU9PcU9wNTZFdEJtNGM4OWJFQ2NKeEJKRjdBVnRHVlpm?=
 =?utf-8?B?MjhkcUU1VHVIOVk3cEJoZElyLzY2cFJkMC9WNklhWnZSaWZadzgzVURzSGRi?=
 =?utf-8?B?UVp0Mmw1K1JkNDA0Ti9Cb3ZFSy9RQWp5K255QkJrUlBydlpQNTVKUWJwRUVK?=
 =?utf-8?Q?MKC6TXNROAZODtrM=3D?=
X-Exchange-RoutingPolicyChecked: U9ET3kCsPhKJBOlM1Nf7xDmXj/6fb2AurLxqeKgg807A9bruhvO4KVeCJsXl9tgCRuVYiZwHd1qyR2lbcQD71+man3TMMZ2I7X993raf79Cna7jn5dDWfwut6J4FcQVoSavBJqqFOvkYvsth/3sBXdo3SptwJsWHlnmId6tpskgBEaOczRxzn7UpQVpahmV5RazWlszd82eQ+ZSSg+ytrOwz+jNjzeckH0nyfz0Fie7qlIMe8aX/LUd7M4VPMjMq67fvhUnBZpHv59UOh0irHRUL5IcLB7QNxL8ZrANTTiYm8xpEopLzbL+3fZoQ07GtmJ9ygzHin0GbirvJF1+FcA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d5ae12f3-246c-4a60-3eb2-08df5f6975e1
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:51:06.5778
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MyZBzM1RahAB606/calZCVVssaIQhdk8DITjnRI3WFkIgGpaIcMQqHqSqst6RrkDFmj0zEdWir/rHDbujDHhODoHzo5qcSOxsyoQF0mxGAI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6040
X-OriginatorOrg: intel.com

summary: much better that w/o the patch/series

On 12/20/26 6:13 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 6 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The new -EAGAIN error path in ice_set_priv_flags()
>    (drivers/net/ethernet/intel/ice/ice_ethtool.c) only does…

Right, it needs fw-lldp-agent combined with another flag in one call,
and a contended lock. The DSCP early exit just above leaves the other
flags the same way already.

> - [Medium] ice_tear_down_devlink_rate_tree() avoids the lock inversion
>    with mutex_trylock(&pf->vfs.table_lock) and devl_trylock(devlink), and…

this will be addressed by bigger refactor by Petr Oros

> - [Medium] ice: ice_pf_dcb_cfg() calls rate tree teardown without RTNL on
>    reload

The attach unwind is a real gap, but it needs ice_eswitch_setup_repr()
or xa_insert() to fail for the first representor, and then a reload with
more than one TC negotiated by the FW LLDP agent. The result is a WARN
and DCB off after the reload, where the old code hung on every such
reload.

> - [Medium] ice: stale rate_tree_exported in legacy mode and unchecked
>    mqprio teardown
> - [Medium] ice: TOCTOU and data race on is_custom_tx_enabled and DCB
>    flags

Pre-existing, the window is the same as before this patch, which only
moves the check into a helper.

> - [Medium] ice: ice_devlink_rate_clear_tx_topology() locks destroyed
>    sched_lock

for the rest of the Medium severity issues: each of them is indeed
a little inconsitency, but I've tried hard to avoid scope creep and
turing this into 7-patch series, that will only grow with each touched
piece of code :(

> - [Low] The commit message and Fixes tag miss a second bug that this
>    patch fixes: a self-deadlock during probe and devlink reload.
> - [Low] ice: Fixes tag cites refactor fff292b47ac1 instead of
>    80fe30a8c1f4
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but
>    ice_dcbnl_setapp() (drivers/net/ethernet/intel/ice/ice_dcb_nl.c),…
> 
> --

