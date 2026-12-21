Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797857714;
	b=yiCtjVe74Eul3VstucSyu6+KIrVUhIQXQrDbu3EZpmBMjzgiYDdFg80UHaUljRO0gUNg
	 9GGTYIH2AP0LbhAzW0kxPiux2BUTL3c9HRK6PI70RSXu2rwAgDNhcO5eyibPDNvugi8Ge
	 fAI6jm5BZIq5q0ATDv61Gvk+8yx2oo6amZpj9+P/+dcN3r92wgD6gZmpbIuotPgNaoLE3
	 SSghwUwtsG++1KTt7m2vcp3wFBjALpmRm0c8uCtrXkTAFt/JJ79XAZ7VgbYJLQu9hixIg
	 3pAvDw3lEyd2tARbDvTHyVw/WVwd6ZKvL/Gxfv5QAsQeTvNpplcAs+/BgpWFD3h6iDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857714;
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
	bh=h+iEsW2gWIs/q3K2FpF7htbAgiv6julOW6WFwR8s6c4=;
	b=iiMhPburfEbLZWAe+61BTwNqFm8M8GN165qWUZr9JnQsHv3kDuWdvWBjb+GCsoo4b0M7
	 Is0TYVIECo0ULmXvctQ6h1JI0wbOmB65UahHg99jylW3WLcvaU/Q5LRquTUOsR88xkr91
	 vaABx22K+TeB6GWApXIRPh2RbcLbdVnfGGtAp/pNTMj225pC66aXwk3B86mq5c4U22+34
	 X6ng4dA51JV5gNasNaRqFq66JJE6lvqKg04Ty2IXpQLpyq6D0A/ZSi2LLqmP/MObPRktj
	 mLhetQW+W/hNL7LMECBkcJMF5jHbi/gpTRledQ7hDgwH6nb0zMAMF8FhudBptLYzD3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OEheBWuO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1787A606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1787A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OEheBWuO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797857714; x=1829393714;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=h+iEsW2gWIs/q3K2FpF7htbAgiv6julOW6WFwR8s6c4=;
  b=OEheBWuOppd4LK3KXSA6HbJx3Y5mLMS9DVl1Bm1KzhtWw2n0P2UsYN6A
   DAtfD3dM5LD+bd5c8LbTz2tv0HFl3YuDMeSfycnJqrOOC3Ifxm9H6zNrm
   0RU8Lb1dcupy1UkvhTNRqPrdupk9HdXXeFW3Cgd7IuViDgLMB7Jkaxq5B
   jh6G3y+qv926kaIc43TGU1sOOhHKJvq5ravEq3turAnTBH/meAVhyy3Li
   ZDRMUDpu74RuikN1DIX1x65Kwjct1kOwEFZb/i1VQrXDQIMhuSwT3Ur/7
   LW1TO6RAoGJ7I2MZK8Ofrk/+pAv7A+bXQxF4C6fJ4lCdEweAv0x2c47CM
   A==;
X-CSE-ConnectionGUID: TcSo3BBETC2AxUgS5c2TVA==
X-CSE-MsgGUID: JXtKdaLnRdGQaBvOByy9Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947159"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6947159"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:55:12 -0800
X-CSE-ConnectionGUID: heYbdccaTVOJiCpxsJHSPA==
X-CSE-MsgGUID: 80ua9Nf9SyuHH+qwNfhF+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18639852"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:55:06 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 04:55:05 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 04:55:05 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.64)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 04:55:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FaOxlYqK0lNlv3JF8zzFHPMfgxSGhRRicEc5ti0ID36C4+6bTF0iy4ZNh2DaywqD9v1BMMsVq2gx+nbnvn9O/KlHnIPApV6YSyATE/i2a2q7cgbWLCGmOrF6Mp9XAypbd9f/ib94/MuiKmYHe5YhF5CXLzSmUQkZsDWbOcJP0XpTf5PV9QcRvCz9wGUP/HLoO1HE9qov+0aaG8vTOhEK5rJW6oBv1IrgVtmK+T61pKN72/ZkwxQJZI+b3nIuAassfcKsnRBTh6P0o4F0UH5xUecnq5wmVH8IojBKD7jDnNk9Du9g+8N4aPUOIXqGCcLGnmLHcDgzHvMMJPyyI8pufg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h+iEsW2gWIs/q3K2FpF7htbAgiv6julOW6WFwR8s6c4=;
 b=I0UCQMgU6PZljJR2WzyQQMvg2Xjtu6ECLNGWmzhzASW2tnGNwtNCUQFln8BCTzYlNpRGLQumGdI9EmEqyhu9qqfNhxiITmTuB9X0xLZR1moDe2FyLx83hRDjGmK/fXmkFxuiPmyOlYV/28PBMFymHZJMTwpjVO1bx2UaWAkIEV9SBacoBCgpJaDtLQW2AkZ+NoUkOnU85Fc8279v9SFxCphcjpkpZ4CBe8//F9cd/RahGP/pp8BG9bKscQEOdVRxIohyuLcpsTLs43zsm67KtvHJhMO9gaj9x49uOTSAOkcooHom5DCE56YWhWIChRE/w818zHY1cQO8FIm+hL0OKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by DS0PR11MB889816.namprd11.prod.outlook.com (2603:10b6:8:3df::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:55:01 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:55:00 +0000
Message-ID: <a9f8aef7-edeb-43a3-8054-f43a5c193001@intel.com>
Date: Mon, 21 Dec 2026 14:03:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v8 12/15] devlink: add cmode to resources
To: Jakub Kicinski <kuba@kernel.org>
CC: <netdev@vger.kernel.org>, <pabeni@redhat.com>, <willemb@google.com>, "Tony
 Nguyen" <anthony.l.nguyen@intel.com>, Aleksandr Loktionov
	<aleksandr.loktionov@intel.com>, Michal Schmidt <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>, Jiri Pirko
	<jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>,
	<jedrzej.jagielski@intel.com>, <anzaki@gmail.com>, <brett.creeley@amd.com>,
	Petr Oros <poros@redhat.com>, Donald Hunter <donald.hunter@gmail.com>,
	<cratiu@nvidia.com>
References: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
 <20261211215053.87951-13-przemyslaw.kitszel@intel.com>
 <20261219081521.4cc0803e@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <20261219081521.4cc0803e@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA1P291CA0002.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::26) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|DS0PR11MB889816:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c0bfcd8-e0f9-4fd9-e661-08df5f619fa7
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|56012099006|11063799006|4143699003|5023799004|6133799003|261009223027099003|22082099003|18002099003|261102123227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: XjkxPajxb0ewONE8n/lZ/1IQRpsm+HBMOCLsLlHgb9Btl3GVKB2cCYRilQ78uB4g7HlGqnXgh+Gz5S9Pv7ymqsouW7Ai1sHC3cGCoz+Cr7XrUxyLOmw/YjSo+SZmbuWyT4rIWm4BhVLez8IJGZ0cRV8tTNwXQQArHl1PJbAHKjJ4PfaKz/VkJFVB4LKV9qIxl0rQQaB+09MYH38buvyhndMdxnBv+/RR2XLs5jYorJVzMZSBySf+RS8OhLhU4G17A215/b2c9n8KwCHOKEOvsFX4ppkhnAYZrQPKOdjKewSk+H/wgo/1y7gHgBRXdgEbBZ9hYkoG0MugPKxOM2mldedAR5uFCf8BZLvxJjKxWERjRLZOy/Ru16Zb/mvsRGXcSr270z4NYCVxVVHQOa3IzAol4Nl1ZKWJKh0RJMr9y3SMruREsOrz11q9u9Iki1oNfE7gojpC1LMVmUhu/79XSZP5eLRHRJsmWQC9pDy7SUAUJPPJq5K1F6D3+XQhj9h2KCOb8LWggKkp8aOQj7l2mAA+RSt7KNApxG7X6yriolOhuItjnTUnZNop8mT3g+Sp/1SdQblMMvSjwEFDASVKJ+beyNYCg/fjhS37+rkbmGnbhM7WWmJ79nodevP3YEflh14GSHgQDBZHSozw4pijePIq9qT3NoXepsS+y3y/LUY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WG1oSDBBU2RPMnQwV3oxRnZDVEdYL2lOaVYwTVVCcStYTDMwUE83YnkyK3JW?=
 =?utf-8?B?SkQ5c2YrZ2hzRHR5aDhpejlSNGlRdWtYTXlxV0FrNUlKbkdFL3FvV1ltN0dI?=
 =?utf-8?B?K0VLYWZ5VUlNM2RiSW9qQy8vZS8vSkZPSXVBcm1OS0o2Y2VBRjBHWFZEU2dQ?=
 =?utf-8?B?dGhsMnV3VGRJMEpPL25DVnZkRFFKQytQaks1SWVPZG9lbFQxdCtKeThaNm5I?=
 =?utf-8?B?ZkxsZldkNXg0TEorR1QycTZrYm9OTXR6MHoyTVZ3dVF0RDY2MlJXTGU2ZjJJ?=
 =?utf-8?B?a1daZTYrY3Z2TWxENFNvSmo5ZXRRK21xT0xySjRKSXRsUVY0b1ZPRXVxdnFo?=
 =?utf-8?B?emhqZHNOTk5XeFZwdDhoOEkyeXhNV1FJY3NIcGcyN2VOZHFEMXArOGc4a2tT?=
 =?utf-8?B?VTFCOTV6WWdvWXl2T1ZGVTdJbXVSQTBXVnFOL1cyLzZZU2xkUFhXSnlzS2Vw?=
 =?utf-8?B?aEFvYkUxbXFieDloT3I4OWFaUjZNNnhzV2R4VE4rVkY0L1RVUy9QMVZxZkJr?=
 =?utf-8?B?KzVVaWU1aWllZEY0UDlPVjFoOGpDWC9YdjBLZlFObXBIWmQwcFY5RlVGMEZZ?=
 =?utf-8?B?R08yUVpaVTFQV2phSkhCL25pMG84NkVDZFQwbS9TVDZBYndEZDV2YUJLZnI4?=
 =?utf-8?B?MVhkd3djRkwxcHFVblFIMklVS21SWGhSczFScEllTFRlcG56MkhjTVNiK0FJ?=
 =?utf-8?B?T0RzTXc3V1VEN2lZckRXaDhqcFRheVBtUUlrQXg3S3l3YlVXVFBtM05qdkpk?=
 =?utf-8?B?VGIrMHE2K080L0VRR3lJQit4UHVpSzUrSzd1cmJValJML2pjcEtPZGhuY1NS?=
 =?utf-8?B?QVdlckpNL0cwVDlaK0VPamExcWFyU2JLS0p3K09sYVpaWDZlRU5MdGZrcVhs?=
 =?utf-8?B?VENKU2tRYWMxRXVobjJqRjUzT1h6RTArR3I2S0JkUU9Zd1ZmS3Y2QkRrRWtX?=
 =?utf-8?B?YmhabU1IZlM3ekU3WmVkeThKS3VxV2xKUS80THFHQUIyY3pwT0lQQWhOUGl1?=
 =?utf-8?B?VElpQnprWVpoaC81WHg2cXNIWUlCR1B4bUxmQWsvN1VRZm5nWEFjcUNUd3N6?=
 =?utf-8?B?ZHE2TVJWMW1LajVYOXNmZnJLK2laN015UmdxSHdzRHcvdFlmbnl2dkhiVE16?=
 =?utf-8?B?RU9DS01zN3pvYkFXQ1pYOG5zYTMyMFhSamxyb1ZaM05OS0ptMzdmSVJka0w4?=
 =?utf-8?B?WGgyUnVwZ2N1RlBqUEUzRFZ6cUhydGtLWFUyTld6NjExOTRjaU1NMVhJVmJo?=
 =?utf-8?B?L3UvUnZrREZ0Y0J5WXAydkY5dGhYWFF0dExDcDBwU1VubzdneXJYdDluTFJr?=
 =?utf-8?B?S3FBaXZTRlhwQkxtL1FTcjZpUzA0blBYZ1ZOZGhxbVpaQ3h2a3FvZmdpbWgz?=
 =?utf-8?B?bmRpVnFpb1piaGhlb25GbEg3bVVwVlFocG90UmR0dEMxb05ZRWtpNWpLYVhT?=
 =?utf-8?B?bDFYQ1Nyb3JOSUYwNkpYazhTRkppSm90Ky9ueVhyam1PQUxBdExNT21rYXVs?=
 =?utf-8?B?QnpHVmRmb0Zva1FZL1E1WmExZUpNWW9CWFdFbmNyelV3ME9xQ2Z3ekJILzVD?=
 =?utf-8?B?UU11K3ZRc0tuMkVoRTRmUkJTSDhRdVkxZWpqVzJ3V21CWkFyTFFuVWpoZDJo?=
 =?utf-8?B?azN5RUdZdktVTXRyQkw5ZGRYNmNWbjlZVzdmMnNRbmlsNjA4Y3hRTWM5OGZz?=
 =?utf-8?B?SkR4OWxUK0hqSzZkVVdqbUpxK3N0TW9nWEcvR0x3dnpORkV2SHBtYXE2M0hT?=
 =?utf-8?B?WEpXM2hqNlg2MlFCYW5qRHRyalA0SzhDanlvTUFyS0xqVkFCdVhmYTJlWkY0?=
 =?utf-8?B?MVRLc3c0SmhOWm42NmN0YTk1bGlnMklTSUZYcGlZMHNZb08zUTBkM01FMU9J?=
 =?utf-8?B?WkRTU0liaTlYMnF5c2xOTjZrMDVqNnBXS09DNjdBSnppdlFNYmFEM0xNRjlU?=
 =?utf-8?B?RjRFaXRBLzMyR3dDdk83SUdZeWpFMUg1OExtV1VRQjZXZkdyckdvQTk4bDlh?=
 =?utf-8?B?NnUrVlBRM2ZsN1k4a3BSTFVSTGRqLytodGxRNlN5UFZxNHd0alJMallMT3dQ?=
 =?utf-8?B?MGhDVWVkM29oL2dna3psNjRBYkEzRjk0ejk2aXVnUUVvTHJGakYwdlh3K2Ex?=
 =?utf-8?B?QUkxTVVsRWoyejgvVkRuajVoVDdxOEJGeE9FVS9IbzBMdkxSQ0s1RC9PWWVw?=
 =?utf-8?B?cUw2SDBud3hZdkpWMDYrbHdyR09XQVp5TUloL3E3UVpNeWMyakF5UzFicXBU?=
 =?utf-8?B?SFFiR2R2TkJCOWRQcjhYRlhIWVM2YndiRFB2YW1jaWZnQUYwN0pmZktuZjVp?=
 =?utf-8?B?ZTlXR0VESTIrUHYvN2xWaXpiUWtyMmZNMG13NlF2SFZkYlFQVUJRRzNzQ0xW?=
 =?utf-8?Q?zyVw1sO3mE+DfjeM=3D?=
X-Exchange-RoutingPolicyChecked: D6DIN7s1trgUARmNWdbHQGFdcKOI/RgwV2Es+yEdTwgFRdkqxdtwpKtDvI+FTzLPQlQEAXUj3/jbbIPygvZ6GWlePKuDUuMyXANhSewANt2zLDcAWJZucQ42sYmfQeQ6eMkfYOV9CsVX2v3Ag5vh5wSFgL3HHw980yYLiur7RQdaNG4DG9mOxNlSlcZPbkLJ7YwB0xVUhuJH4Xc7LEfYYTmv5lA7gXaNWH87+BGMfhmXVGbdWrAs3jvJBPG546FVkMlMMC6yl1jzdqZ2f0JPsKvoV/yy+AiIXex0HClABslyQ0MgIYcODkL/k/erHBkG/9I0WUJ/dSs5SUahkHWlKQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c0bfcd8-e0f9-4fd9-e661-08df5f619fa7
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:55:00.6276
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TKFRDyamIZuHe4npY/05/eRhjGANiUUPNCTcAn7iZniU3OO2xfJv3smqUPWwYVZgxpBLX5pCnMPyUzmNOq6cycwsCT0T/iw9jx+x06B9HaU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB889816
X-OriginatorOrg: intel.com

On 12/19/26 5:15 PM, Jakub Kicinski wrote:
> On Fri, 11 Dec 2026 22:46:20 +0100 Przemek Kitszel wrote:
>> The size of a devlink resource set by the user takes effect only on
>> the next reload, until then it is reported as size_new. That does not
>> fit resources that the driver could change right away, like the RSS
>> lookup tables, which ice hands out to its PFs and VFs.
>>
>> Add a configuration mode (cmode) to resources, reusing the values of
>> enum devlink_param_cmode. Existing resources are "driverinit". A driver
>> may make a resource "runtime" with devl_resource_runtime_register(),
>> then DEVLINK_CMD_RESOURCE_SET calls its .size_set() callback with the
>> validated size, which applies the change synchronously, or fails it
>> with nothing changed. As for runtime params, the driver owns the value:
>> .size_get() reports the size, so it stays correct also when the driver
>> changes it on its own, e.g. when a device reset restores the default.
> 
> "driver reset restores it default"? That sounds like a odd thing
> to support. If it's something you expect to happen routinely the
> user config should presumably be kept. If you don't expect it -
> re-register the resource on reset.

perhaps the wording was worrisome
I would like the driver to keep the value (own the memory), not devlink,
as it needs it anyway.

The driver still should behave reasonably, what should result in what
you said - keeping the value over routine reset scenarios (like iavf).

> 
> The size AFAIU is user config, we shouldn't lose it, and if we do
> there should at least be a notification. Odd stuff.

In principle I agree.

For ice reset is not a routine operation, merely a rescue option.
I also agree that we should fix the stuff while touching it
(IOW start keeping some value instead of wiping it off on reset).

Will update the rest of the series accordingly.

> 
>> There is no size_new for runtime resources, and occ is still the
>> current use. A runtime resource must have no parent and no children,
>> as the sizes in a resource tree are validated with size_new.
>>
>> Report the new DEVLINK_ATTR_RESOURCE_CMODE for every device resource,
>> like params report the cmode of each value. Port resources can't be set,
>> so they don't report it.
> 
>>   typedef u64 devlink_resource_occ_get_t(void *priv);
>> +typedef u64 devlink_resource_size_get_t(void *priv);
>> +typedef int devlink_resource_size_set_t(u64 size,
>> +					struct netlink_ext_ack *extack,
>> +					void *priv);
> 
> The priv should presumably go first? I guess these callbacks don't
> get a devlink back pointer because the resource may be owned by a port.
> But still, priv is the owning object most likely, should be first.
> 
> Since we're adding 2 more callbacks it may also be the time
> to create an ops struct..

both makes sense, thank you for looking!
