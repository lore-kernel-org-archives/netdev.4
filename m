Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797546989;
	b=fJSdJ8KclTYtH4nh/Ox6q5Y+XaHKXejf/d05JJMwrJgYXtVlLvdqg/2wqfQeuUYdmNel
	 /H37gasTsfUqIg6wbVNxF4nZ8ak/HKzKxcTYViRp5NMgU8Mm3e50lCRFcsG8QpsZ3bnGY
	 ALATNzb4PkHaKfx3Rkf92u0DBMyBHUXmMJOUbtXUs4lo3YOY4PK9jWaYN+rEKss/rrPZr
	 Nu653TnuGmkUVAFrTN+zT257ds9B2x8p8Pd0AX96w9/5Yn23feSuTQayCEviOnniv4nzd
	 cq+Im28uWHK5unOheWmcimAPiFuMwzB/UNUlWAr3L+ojpUcSo+/Kgqx7kBZLiJDcg8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546989;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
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
	bh=MXnV81NPhLoMSU0Jv6m60M3/h6cvI0ze8GXNEdNzhvE=;
	b=p5fVr8f8J2HgnnDKMpWF9LTfggV0qWKRPo0L7eozeSRp9+aO3gnjsGuLqlEzfIK29zSq
	 HsavDLpztBVvsN/hp9RUujGHR9UmcHvmDZ6+7hdWd3Y3PdiL3DfBlir2ktOca1NXzZBVq
	 XopQd6NGSt+nwhXSUQO+9uMZlOOEIuJhRwfnNCBs5FhvFem/poZn2dZPYhHpd2YuofuSZ
	 y2CpEbHGzJUqJ+xSwDjz3gMni/XxDVrSwTLjHuXdroRky1UqcljK0UBZIOEVcY2RWpevn
	 BVX3gfhcQn5oJdH6yXcg+um9X2Whzlfe28aDu8WqIZ4w8fS7JP57hkjyfCPUqDwPFJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VNm9InSh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE8A606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VNm9InSh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797546989; x=1829082989;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=MXnV81NPhLoMSU0Jv6m60M3/h6cvI0ze8GXNEdNzhvE=;
  b=VNm9InShCkgEkTKruNOeWU6brmvEMguLw40XeVv98x39J+xPrVNzJ/fn
   H2owX6h6yX4mi4RMJG6bNH1WfMxQwIpt4mvU8RqhJmoZYjoLbDVYGsXzu
   Yxtwxf2hojo1Qx4ug9PWvVQz0hU3lwlUFpOe8y+0mgdVzR/6UYai55tSe
   oGnVke2dIkZxCn4bSqtHfbA61yo7h7tWFU4OnMspTiufd0JnE/e8lIH4m
   YqBxPRHhU+h0lhRhA7yLl0x9JBFXMArwhLel7xUcRmOVS/q4e4eptP8wL
   uZ320+VMI5uLvvFi5qne7Q3o2v1z8VfVbeLfumoJWNvIQtNsedrTzLfgl
   g==;
X-CSE-ConnectionGUID: MISzzkjrQ5evsNf/rsVhgw==
X-CSE-MsgGUID: F3Ak67Z6Ru2aizxvBXKaLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6698778"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6698778"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:36:29 -0800
X-CSE-ConnectionGUID: jcUkgnzpTpGz/J75zczmjA==
X-CSE-MsgGUID: JISMqRs0SZ2DEKkrivlemw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17697359"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:36:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:36:27 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:36:27 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.68) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:36:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PpfQxx5nU62lqdxNwpiS7Qz8h7D1Eizl41BRpkDvqnp42uL8uScIpt4sv60Nw5GLg3plywWNdVceViOvggDoq/9rJctB0mx/EnEcFtGOgSdBV0eSIAC1gjGfr+Efgh1yDNkhQWltF67UJJO7TmevX5vJj9tJeZkdhNScKAohhRigSqXE/iwcOcL2vT/72tk7cXNwBTmu66RiC5EsAHLcRCpOMLP88/xEQqxuYGeD0hpox7uwK2Dc8akRtKju5MyB0wynfX3XlopnH10aax+0rS1aM+LaOtfrzgH44ePF+IG05GD6yTS0jSfLhomGz/A/+rfpTAAd/BRETwKR/NBjJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MXnV81NPhLoMSU0Jv6m60M3/h6cvI0ze8GXNEdNzhvE=;
 b=npbYZCySR1B5fPIQnCJfOOdtWSvY5pc6kUhGFeF+2JgPHjADK51Y7J63+wJsxiYbBZD3tu8/dshjVZ+TOMGlgYatQL8dqrd3bNYUSPdtjoMy2uulYfFBhP8Kpxa8+AfhfnR5bXZqUa1eRnaKajYk7UaXcJYiip5wKYwyxGK1b0yUcY7CmQlpMvaEEO0GpJ7TX+ybRaJwhL0N1e/d3B8upnE+BzpE2A1uERWUNh5veInqs2KUC5YGDJ1uc5JbviTJAGEn5y0rJTd4Utf3wWSnlf2K9Oczf3HBVEDvShrKKUxPXV/xskZ9YjZiYRsXAoeiU4kJZkta0FjYtjbNp6YCsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by SAWPR11MB9709.namprd11.prod.outlook.com (2603:10b6:806:4ca::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 22:36:25 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:36:25 +0000
Message-ID: <6a8e0452-d4d7-4276-8b2f-c03e0ff0766f@intel.com>
Date: Thu, 17 Dec 2026 14:36:23 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] ice: Reject short IEEE App TLV before the length
 subtraction
To: lirongqing <lirongqing@baidu.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	<intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>
References: <20261212042640.1706-1-lirongqing@baidu.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261212042640.1706-1-lirongqing@baidu.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0163.namprd04.prod.outlook.com
 (2603:10b6:303:85::18) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|SAWPR11MB9709:EE_
X-MS-Office365-Filtering-Correlation-Id: f89f6958-a351-4915-a664-08df5c8e2ef3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021121427099003|6133799003|11063799006|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: Q5BOMTa4lIhxdlmM9iiWFXQ7YIr4reABMlt17+EaWRGXp9ey/THIk5JQ2KhTRoX5hCe/2tXrFzA7R3Z9V7L+bR/azdtFxsJdaBQol6dtvDa4nD2vmBUhnvoMNvQfzI5ukouSmell3hq5HmgM5aSVKYJMvAvkSX/2cYM3wTC3s+UphOY3q1YFcBJgBpypYFBP2Uv3w4GgEi1Y6Y0qsjJvJrI7eoM6a9eSKwnIefzQgQnEovZOz4FHHLqfc46KFb5w+CzLlUUtMXi7nImptHSzc3aHaBu61NdKot3uxOj86XWfNyOMzt8pyrhsa03+xRkWv0Hwf/g7qpf4P1KBwVgN56eT5WDfdWstKg2Y8tWO8cQiWkQ0ZthglH9U7lcHnx5jfA9oFHZYG+Wb57iwmsBmNBeodKMvWjZxlXZjXJFsB/r0GKVRfc+G+oaCyZb42eZNF9Zr53rymOHGf4ljCBuTHeS8p2Gu785rJrlEb9PoXXb0dkyTRcjoTZa81cVCG3umMdkBfOrnu7+Gwap93/CzcEgLIe4N1CCXdhsLB06oNywdaz/v1OtZJvC607Uq9qiR/6WcXCNqJ/PlZMwBCnNsI82U7FcA2vepH3WssYryDa6Q1PiQIdVbEUq1UKYe1uYfbO1N1HGV4BiAq8Bwow8ZKEqWuEF8co8h5XlGRJWpjHY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(6133799003)(11063799006)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eHFsWXphbWhraWRmbnYxbkZaSGwrdFhyb1p6b0ZaWnZJdE9CaWR2RmlSQTdW?=
 =?utf-8?B?YjVSVFdyd1VzbFNqVkdqb1MvSnZLZElZL0JKU3p0THQzNGEreG4zelpqcWo4?=
 =?utf-8?B?OTJKdTExTnJiTzRiUjA3YjFrQ2hqTFFndm1EV3ZNYlVPVWQrVUdoUlVIVkVX?=
 =?utf-8?B?M1lNdERrcmFxK2lZbXBja0hxVkJ0TEtjcmkxTHk3NngwNzBQMCtvMXBWcVlq?=
 =?utf-8?B?L2s2VG9Ebk9pcjY4MlZWV1hMLzdpYVN1YlJTS0o5N3dhZERGdDV4NWV5aEU2?=
 =?utf-8?B?eXN1KzlLaUhrQ2ptTm43WGhHYzF4eGxneFUyQzUxN1dzclRUN3BRSHRHVU41?=
 =?utf-8?B?L0dqNzZRTUJpT1FNN2w5NHU2V3VjajljUExrWUp5a3djQWZQMzR4eVNVdm9F?=
 =?utf-8?B?M1N2K2R3QWhpUEZPa2swNXduR0E3RXBTRVFSSGR5b1VLaG5LSTFkVVE3R21T?=
 =?utf-8?B?WXhOWWlXTkdJTjRDYzdkWEpYQzNxZjhvNDN2OU9sUlJJWDVDeXl4MkFDcGRq?=
 =?utf-8?B?eVQzeG9KWFRua3RPQnpNSjZSM2FSb1hUSXRwUGNlMzFpL2FpTXcrb0xSY2RV?=
 =?utf-8?B?c0FoUVl3blB3anJwODd1dFlQQzRMam1uTDJOTGpmUllwY1EvNHhaZjVFaEtN?=
 =?utf-8?B?R1E4d1FUZm9qSzU3NnFPWldiWW12K1YxOXAvWEFyUHA3T2F1eVpjaXU2UjFk?=
 =?utf-8?B?dHNaeWQ1a2ZwNGZKV2hqb2VWV3hvZ1VSSHRqME51djUzK0p1WThjN3BZeUds?=
 =?utf-8?B?L3NoclZ1cnVKKzVYRVlLOVhUclFreFBGbkZYRC9aeXhRbXNmKzNPMm1jQ3V0?=
 =?utf-8?B?R0dWSHozWnVKQm9qNDBwbW0yVlFOM0lHQnNKMFFOdlJyWHd5eCtFK0FrZitY?=
 =?utf-8?B?RGpnbjNOaHJ5L21Zekwva0M2RWFvcGhtdUZOYUdGeCtJS0QxaEJnM3pJaEZQ?=
 =?utf-8?B?RmEyelZVUjlDeGk1SnhacHIrMjBDSTRFLzJKaDMyVThUdlZVT0ZFQnowMnh1?=
 =?utf-8?B?WmZiS0pRNElmd3ZRcisvcVYwVU94d2Qwd01BRDFIM1pQZVUwVGVSSndRMEFK?=
 =?utf-8?B?QlNKM0RqUXl6UXZJZVZUL1IvNGVYdmVCWkNkMVV5d3BzSGM3ZHFDWG16VVUv?=
 =?utf-8?B?Y2tUYUtDYjMxd1dtQjgyalZBM1EyUWx6cjdSMWFhQnVZVGdLZVJJL2Y0QVJY?=
 =?utf-8?B?dGprbWVOQ05FOElKU1R6Y0VsTWxhdVk4UkVZWWNBbVMrUG5ydEZSMzdoNGVC?=
 =?utf-8?B?ZDd2LzdLR05QZUtjaHJXWkdXRlJTSzA2bVdSRWFQWWtUNkcwdU5jWlNFd0NX?=
 =?utf-8?B?V1NlSjBSRUpuamY0NlRlYlhXck1FaTVwcko3eFhKME4yYlJkSWFwVDR4ZXEy?=
 =?utf-8?B?RE91UWx0TUN5OGRuVnBvN1FRMnFEdVpPL2VJbmhoVHAvTmdiOXJqZGhXd0J3?=
 =?utf-8?B?eXBIUnZpQ0diWTZ0ZFVnaXRuV3d6MVFlNitQL0NBZkRLanU2SzIvMGtySHpU?=
 =?utf-8?B?Rm45ejFRL0VuQ2J2Uklodno0eXR1SGtGdktBNFFFaDEvT0RxUXJpVVQrYVlI?=
 =?utf-8?B?elBrMGFRQW5JSVdtRjRLL1BVQVljRDJSTTloNUI5YURQaWdWbnpSU2RqZjBH?=
 =?utf-8?B?UzJMSDl1R3hhSVk1akU2OUZJWDRVVUhxRlAxM0FhZzhLNlZkYVlBazF6WXo1?=
 =?utf-8?B?QVJwdXRScVZZY3NBOHh3a05hbTN4SktWWEd4RTltSXBjVmd3SGMyQTBqS0V3?=
 =?utf-8?B?T09pYS95dnh3MVBIZEtaQW5mamJPdCszOHJOR1RuRXk5d3ZzaHdUT1dFbW8v?=
 =?utf-8?B?OFVoZDVzMlFIYW9xbjBKNEpOUm9mRUM4NmlQcXRUNURIbGxjN3g0amNMU04w?=
 =?utf-8?B?RE9iMlpBNHYyMUs1SU4xUjlBc2thMVFxN0lrYnhlZmVXR3JlMG13REI1M0FV?=
 =?utf-8?B?eHVielZobW9YMTRXd0YrZVVja2VRemhlK0N1bFFMYmhWWGVmR1d6T01MaGxn?=
 =?utf-8?B?Z0poZ0dkOGhqOWdad3kvZGdXeG9sUU1Dam42aVZtb0dES3BjcWVjR09EY09t?=
 =?utf-8?B?WkFxSGYwYTJoY0VlRENlOVlZUkQyMUZseVVPWFpIR0tTZ0tvbDlsL3F5c0xR?=
 =?utf-8?B?YWZVVjZZYTg3R095MktUSW9mS2JQY2g5M1ZJVWJWaDlkOENwRXlQeFlXUG41?=
 =?utf-8?B?ZyswVjR5Vmt6Zk41RjhJWi9PUEdYTFFONCsrc1oxOStuTmNWSHBXclBsZ2pF?=
 =?utf-8?B?ZmQ1ZWFlU2lVS0NmbW1OL3E3NmszdzcycnlheTNPeHhRRTFYWTFabW9ySVRW?=
 =?utf-8?B?YUlhckZJcnpGdGtXWkNkc1pDYVZhTS80OHlHb2dIdnY3WENTVllhdEszWVhX?=
 =?utf-8?Q?+z6Bd/CXaG2PvK0E=3D?=
X-Exchange-RoutingPolicyChecked: me7sDw/G9uXNePyLk+hNpmPLnh+ewhSLhxgYcoK0w+HXFtJ1sqGOiVA3j5KVyyufjSNWUAgNGccjmyyaeuV9D+YnlCY+BlJzGVp/8Cx7AAsocQjDeX/j3MfESQd2IvOL53Aw2eFHO4ntvvlHmC/rFEiLVAxE1Vbpu61GjeS8Ad5/vTQck3ztFBCgSXYNBHXShiyiz63lJUa79p2emuxCxIoajiU6LGbof2I97uLbSu9/VJ3PpJ9zMqXg4Icp9hZiwLvysoQuRDYZYxT2ZoWxepuk7bbOfWaoIk4C+KaztQ3esuuAN8oh5vPjgZcmPluoP1LoPv6O9wkmZUwojZnGGw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f89f6958-a351-4915-a664-08df5c8e2ef3
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:36:25.5442
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yLxD4Pj1rN1z0Y5FfNdmczIi6QHR9hfk58EPHvfQWj544NhV/Y/axfSSrbtcevmJ2q4VGcCSLcRDtHkjiT0Vo/+xnqPN/Nn2X7WnmzlYy2A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9709
X-OriginatorOrg: intel.com



On 12/11/2026 8:26 PM, lirongqing wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> ice_parse_ieee_app_tlv() subtracts the OUI subtype and reserved byte
> from the u16 TLV length without checking it first. A malformed APP TLV
> shorter than 5 bytes underflows len to almost 65535, and the parse loop
> then reads buf[offset + 2] far beyond the LLDP MIB buffer.
> 
> Return with no apps parsed when the TLV is too short.  Found by code
> inspection and only compile-tested.
> 
> Fixes: 0ebd3ff13cca ("ice: Add code for DCB initialization part 2/4")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>

Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

> ---
>   drivers/net/ethernet/intel/ice/ice_dcb.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_dcb.c b/drivers/net/ethernet/intel/ice/ice_dcb.c
> index abea84f..e13527b 100644
> --- a/drivers/net/ethernet/intel/ice/ice_dcb.c
> +++ b/drivers/net/ethernet/intel/ice/ice_dcb.c
> @@ -292,6 +292,11 @@ ice_parse_ieee_app_tlv(struct ice_lldp_org_tlv *tlv,
>   	/* Removing sizeof(ouisubtype) and reserved byte from len.
>   	 * Remaining len div 3 is number of APP TLVs.
>   	 */
> +	if (len < sizeof(tlv->ouisubtype) + 1) {
> +		dcbcfg->numapps = 0;
> +		return;
> +	}
> +
>   	len -= (sizeof(tlv->ouisubtype) + 1);
>   
>   	/* Move offset to App Priority Table */

