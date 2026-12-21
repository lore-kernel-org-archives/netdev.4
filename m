Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860221;
	b=r4QS7XMY0WG1qE8aCPl3v3/7HbRqJ6cuAv9AeyVSFNUgIsKKOC4g4D4mFyufycUCHK3G
	 bFvADUxKKfZZmbukBL2LGy05DAYM+64bRyDfKEKN3TxhvpABBcn752b4w2JWyahcGimz0
	 /VanmJhUaYaXIz506UKs/U1PYnX8ql7Ubcbc3oEGQg/yD31IwDnSvcrPaT72yUjropg7t
	 J5uy6MOW6LOd81z3D/SJK3xP/ImQcBVmlg8TB6d1UjpjS2Xzylu1U60BxkYaGCeq1ZC2N
	 +G7Y03wna6a5QleApWFK33rcScb6K48Hf8DEcAQoCgG/rNJBKnwYc91IaMt9HJV295A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860221;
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
	bh=oryJNcBeyjRhMHu1j1byT2inRhsdopYpFs09MUe7Se4=;
	b=Ik3oeI3c4pew7OZ8mqJGKIYai1beNqOKv6pDtg2LpTKnTYFub4qTlXoyeOI4NN5tvQw9
	 wXDn8Yvio0fH6wOtBCAjATb09VzJgcFzvGpGhAW/jQa9QtHGh9VjhMAWkquGEC/wDSoSb
	 p1H6/ZJ+6nq6OUV7xJuejAI4nPC/O/Lqrl3YCof5isC4Uab+k8rX4us0EcVfOYKolQlT4
	 W6PhaJguGJth+kR+5fjIMiG8DQDN0TPRJzcsInIRlGIfg57vJ/5xIb5WFuidBOxkP9CSD
	 3xjDXmu+Y47MqvuoLCaU+kUxQSGGgactjxxf+QEeQ9xgGTYlZIZZH3IrrzFZpJu3/Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VMAm6IKC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DF9606A693
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9DF9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VMAm6IKC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797860220; x=1829396220;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=oryJNcBeyjRhMHu1j1byT2inRhsdopYpFs09MUe7Se4=;
  b=VMAm6IKCf9VqyxjaG2g+fE1R0A1EDRUt/LHxjMeedQcDkNrhatooob9B
   gO0ZCLVLfQlaPve4atLorg4XSbkpTHjCb3PqYvwLfbPdPbx22tGs3glgA
   fINgu94Zwh8mA6rsCVOTGm5mrm36qVULzJ8M118Kz+hhvbHj2dso8Axxp
   9DT9jduDmXU5yg35F405j16hCsfS3gfJwqMF+AktqLKg5vSOu5Zc3+Gzb
   qNP6sn6zc9m39JvhD93RZFsOiUK745URUAS+P0619IwMX2tJtycI5RjzH
   7nB0LFEFCm4HfTSHJzTYOXbhdj2MbgwvnrXb9eiRtrbnzZPywrp/ITMNH
   w==;
X-CSE-ConnectionGUID: s1E9zWfUR/mEkQOvvX/73g==
X-CSE-MsgGUID: hAgGSvCDS1iBEwYOkoYOyw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6548939"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6548939"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:36:59 -0800
X-CSE-ConnectionGUID: z2no7vkaTgWlGc6T18M6BA==
X-CSE-MsgGUID: Hq/wryYmSzWTA5C8XIYNEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18967579"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:36:59 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:36:58 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 05:36:58 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.24) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:36:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ThP5V28saXnhg9poFDFwtmUKfPyf7lPDuPu60+h4/rs7zo4DxIHRVPqrSwyojHHmh6i0VhSUnOK+otLdoZ9NNxyHl14EIHrwHd0xLBQ7vd0Z1mFsPY6qMz4UDkI2BId+ZXCmBYHphmJcKjUNkHzryv6YObaaAAtTsFhjjUTkI9+BypqdCDfYrbvFql0EOkqo/QvhyjE5oHqQxnZQ4biowI9MA0Ut8MqaLiF0lVkCtSj7G3HtuahbfJ0xTj80BSvqlymgDqNSjuaHzSa6KdOmRMPEt16YvlpMU0eTOf64CJIz0yNM47QPGXT8P47GLGvRkHtOdZLWGVDqrxTkO4LpwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oryJNcBeyjRhMHu1j1byT2inRhsdopYpFs09MUe7Se4=;
 b=FGqxK6LuK7JvcpFaKeENPKzBT4C+/H0iOVwSvVWnl75FPMISQwpXXxL1hYnZczw1JLTJQCmE8VXAgjAJMG9cmxZtt/vu5htlIxNNmu/n1SagkKfygGBXADZwN/GoABSO94M5ZdmBdLFqVOK7y3dj8ZOodNSXXCjidyeWXwRuFkhV5id23EMKFk2BHQO6wmTdBqNfX7jx7U7ZLcyN6SWl7/ELhPoc018vgBRoKEUya/ljuL4WCbevbtlN8jnrvrweasL0jT7OgxVIrKqxRLmRSeyNMEXlKkfKW2AAGy9k/1Jq/RsdzFOntoiLyc4ZW1eYFIX4m9zyMsJzX6S4yw3EKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by CY5PR11MB6259.namprd11.prod.outlook.com (2603:10b6:930:24::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 13:36:54 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:36:54 +0000
Message-ID: <59a57177-692c-4fa5-9b07-7d25dff8e440@intel.com>
Date: Mon, 21 Dec 2026 14:45:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 1/2] ice: clear stale rate_node pointers in
 ice_tear_down_devlink_rate_tree()
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <anthony.l.nguyen@intel.com>, <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>,
	<andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>, <poros@redhat.com>
References: <20261219043108.70389-2-przemyslaw.kitszel@intel.com>
 <179774363739.3147.15571738535327453913@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179774363739.3147.15571738535327453913@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA2PEPF0000089C.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::650) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|CY5PR11MB6259:EE_
X-MS-Office365-Filtering-Correlation-Id: e0bd1ec1-ddd6-4f53-7e44-08df5f677a02
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|10067099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022115727099003|261022075727099003|261022105027099003|261009223027099003|261102130727099003|56012099006|11063799006|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: PWoHQRAtbDrkoIseQYvmmpFkmwLW1FYQZjQ/SX8tF5BTAeHeq3iEaSlQk0oWKUwxWKjxwoCjMGrvatwwWmhlOqm71epQ+cbCJgs107PlSmzPNNa21x5VB+G38VOF0szPUjV40rGxF8dXbr3kYayZEDSzCYVnMt/ZO0oJXgaf7r/2cxLt5ipYhCvzrpRrhNKqyTElQU4w89sCnbyQCxdbrrM8KaX5CnFCAYFfbOqYqaAq2/jfH9HNoQ/xZ8HgKJdRs+g+iG7mUdkFC3k43iFTrRSTbao4m7FaySzGgXLMMhHqadC3BYPb7n5/yw7vRifygDBaazeyfFEqybStGaU8ES0pKf1j5Yc6X1sM8D8B9MrrggalEh4kdXKCsuvZNfEZcX5QtGHOcRYQBQFNaNlTPpvxiyRRAci27E3/m99cHj6Zxw7UqhW0N9G29dY/GSF6EdOJK5ePGLzL1RlWiUYKKDPMisW86rkwC/u049gdAlSk0MRDuhj5hb8iYE3EwBvepIR9FXFVC6ODZka9rmtfUscIGbeAKmqnNEbfI4yCfOv/fKYa9AQeC/GdihSwYOTvtDzrUMj3/f/U8QQipe1KkLLNnaA5IquTtkrrvA4Xy59KvhAsF6zJl36W4xchvM9yAw4xGwHz+BOHB8yJ+cUM5l5ryli91ojZCpYdyLUIiSU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(10067099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022115727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102130727099003)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T3oxcm5LRDYxUlhQcy83dW5UYXc0dGpFM2tuV21RMjlQQXkyelI3RjlQUkRw?=
 =?utf-8?B?RGpOYU15RWxiSDlRTmZTSjRtWER6cVdUd0JJVmZuRjlVRFdQam9vc1VFVWhS?=
 =?utf-8?B?UkdrL1Nlcm9DUzNrcXdFOXVSbUJBWkR1VnpvQVFXRnFyY0Iyc3VVTVZ6RW02?=
 =?utf-8?B?N0MyWHhEczQrUnhhekd6b2VDVU93RFgzMHQ4dmhDTTgwcXBSczJ2NzdZRDV0?=
 =?utf-8?B?ZTVWRm42N1ErcGo0VzduemlFSXRZUy9nb2IxeXJLcW9vVlpXbjVYRHhNNkh3?=
 =?utf-8?B?K3U2SGlNSGhSYUtDczNSU2RoZXMzSXUyVXk0OXVhN013Tm1IaVg5RTBGUFhv?=
 =?utf-8?B?S3Vrc25UajRKblFqV2JYYlRmU2ludjI0YTZObWJUcU0rcWFCUzZaaVpoaGI5?=
 =?utf-8?B?ZGJUNlZxU3R6Q0EzUXduNkw1Z2dRTGlpZUhFWlcra0hxWjJzaE5LaGpxSTVM?=
 =?utf-8?B?c015YXJ2SWZHRG5vSXcrV3YrVUpxSlFGUlFhR2NNT1gyanpCQmRQb09sMm56?=
 =?utf-8?B?WnUzWkJLZ2Z2b2lhSzVyWkdCZ0Z3NmtvcmFCb0pudmM3MUQ5WFVDcFI4QkM1?=
 =?utf-8?B?b0xZTVRKWGFlcEl3U2RvNm9yaUx3V2dhODdpSW5QYk50Y0dDN0dBV1BodXZv?=
 =?utf-8?B?R0J3N2t3SDZjM0xOait3bDE1M2o1THIvMjIvSFM3aFJDN3BzOWRuc2dlSnJD?=
 =?utf-8?B?WW1rZ0tSNDExenlUMlhTNUlEcVQyNFhpY3JKOU9iNHppRGJjeVlVQU1FTFRV?=
 =?utf-8?B?UWQwemJBcVJqaGhqUmVVY3V4Y1hwNjU2TGlRK2hWczhBMFB6SHQzZGxpWmNz?=
 =?utf-8?B?QmU5QzF3SHVDODdOcmJTZGgyMUZkekttNEd1c3JBRVUrV0R1cGtudjR4MGhv?=
 =?utf-8?B?STJkVmQ1NjVzekRHL2NvYW9oZGtSZS9qd0tTQVhTd09YSCtWTi9iQ0pVU0RY?=
 =?utf-8?B?ZlAwdE9hVlJvRUpBRUhxa2YzR2JxbS9XTVZncS84NEZabDNCTjJLaHMrS0xx?=
 =?utf-8?B?WnZLZ0dVMGtrc09xMEIyd1g1NWpzalRZN2ZXYjcybU9SYUloeWNScGlWWlRi?=
 =?utf-8?B?MEdmZEo1NVdvV3RJM2NyMHI2d05mcFNUODNtSVNicFJ5SndmNVhQemoyRDly?=
 =?utf-8?B?OE01emJaUUtxYlpYUG9rQWYyc0lWQ0RBS1Q0QW5DTWRNMnY2dE9vbjNOclJt?=
 =?utf-8?B?OVcwaE42TWlmZm5nWXdIZ0Y0ZVZ2VWZlaG5VdUdnQlRQbFZWeXNBQ25UWDVo?=
 =?utf-8?B?MXBtZTFJMHp6dUxxd1UyRUtkVStIZVlrK215Z25xVUxsV0YwRkgwdGlBc3RF?=
 =?utf-8?B?bEpveEhzSGUzVHJZY3BQWXF5bmlvWGFXTFVpY3IyV2JFZ2FDakhaU3ZFOWFQ?=
 =?utf-8?B?N2JnMHVyUHFGZFhtemRuZ0gwN2dCNjBjakFnR1lSOXJpNmRyMDhWSGF5cXkx?=
 =?utf-8?B?WXJJT3QzVFZvODBIZHJTRXh0dTA1clFmL3lRcGloTWpkcXpYaVZSV3I2dFJW?=
 =?utf-8?B?cHFzV3pmYzVsUm9IOW9RUllxNm00b21zeWsvalpwcHNld3ZKclBXbS9mbE4y?=
 =?utf-8?B?NkJORllyT3kvYW1wclMySVFHMDhPeExjN2JGQjZpMi81SEFBZGxkcGcyalZU?=
 =?utf-8?B?b3d6WUVjbWNjZExIM0JqVmczSWdobVNCb1VxS3lKc2ZVbWZmdGNWY3VuSnN6?=
 =?utf-8?B?TVZ0U0pCNVNhMTVPZ1VPd1V1YWwvOU9XcUlJamkzTFhWdmVNZVp0amc5NHZJ?=
 =?utf-8?B?U1NTTUlLNGJVdjhuMEo4b3l3UFFHYy9mTnNlbkUrSHZYd2VSejRjZFdadW9r?=
 =?utf-8?B?czVCLytDZHZSck43cWdGOVFqSENFYXk0L1FSM3BvTFdCMGg3RjhlM3F0eDdY?=
 =?utf-8?B?aHVwMnpZWEdxNzlmRmNnekx3MzJ2SXRydDlBT2haNWhXQnNBMW1WN2ltNkw0?=
 =?utf-8?B?Qmd3b2xBbWdBU2VGSnhWWWtVM2s5T3hJTUx5cFNJVlFyN05Wa3F4cCtEZ1JT?=
 =?utf-8?B?VUJKNG9JaW9KdlltbzZYdFIrck5DZURwbGtocWZIR2FBYmxiajBRVTUwd0lU?=
 =?utf-8?B?cDV0Y0VCQjRKTit3dlRFVnZObjlWN1RYTWU5d2VBVFZjenZja1c1T0VKdkJo?=
 =?utf-8?B?M0VYMjhOU00ybEQwNzB5K29meWpjM0h4MUtKcWRxRER0Y0lWR1hIWkQ3Yldt?=
 =?utf-8?B?cFVMN0N2ZjZkenM4SjVhblNmRit2TEtzWjBPOXhBTFlqYVhBOEJHbWdNSEFl?=
 =?utf-8?B?MGcwbGJjdjh5U0JHTW40TEc2eVJvWWtYdEFxNmx3bVZZcTM4dGo5SDdyZHZU?=
 =?utf-8?B?RGJtLzhoNjFYVWFrYjIwV2F1cUcvS0pjeUxEWEhLeSs3TzJ2N2ROVWNINndV?=
 =?utf-8?Q?UWozd2QuxXbUj4Ek=3D?=
X-Exchange-RoutingPolicyChecked: MjqxcFKkj+HSyy+Y096Je0OOw/mYUPGxW1EY9dfqZcHwAlk26YkOlfNkpCZzSaZz0xK9CVY1ZEIkLbmfV82YcPWyIv7BN8JiFaG8yru1trXF+yt4c8bjgKgpV0M3XIjaw74UD5CVDBYSJ+h9facpvpiv5vdui93MDt0MD288Ar3Sp6gSvvng7fa5bBUhkxSK8qhAtIsPRRrbPlhN1Y2eqtqUla4MwGgx8EMPtGgbgniuAHN6YS1iGRL6PvqFLDkFodet1AVjC2R9aefITPpsdVangB/bER0E8zzbuY1XN3XMxp8HonlnqxURKcCT+0XvFYFP7HhH3sKsj76t+YFlSg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e0bd1ec1-ddd6-4f53-7e44-08df5f677a02
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:36:54.4252
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oz8+Weq2TbthTsoHesoROYjbGBuf7T4OPOsXMpZosi1Bc0AG7JsuENw1A4ivic5GdDsRHUJsWdea5j6NOjg1CYdIRtTEZwP1tRqeGqI6SO4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6259
X-OriginatorOrg: intel.com

On 12/20/26 6:13 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (3) · Medium: 1 (3) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] ice_devlink_rate_clear_tx_topology()
>    (drivers/net/ethernet/intel/ice/devlink/devlink.c:846-850) now takes…

This needs a dcbnl op with an exported rate tree during a PF reset, or
after a failed one. Before this patch the same window ended in a NULL
pi->root dereference in the set parent op, so this is not a regression:
it turns an oops into a DEBUG_MUTEXES warning, as mutex_destroy() is a
no-op otherwise.

> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the exported
>    devlink-rate objects survive a PF reset while the ice_sched_node…
> - [High] This problem wasn't introduced by this patch, but a user-
>    initiated devlink rate delete can leave ice_sched_node::rate_node…
> - [High] At this commit, ice_tear_down_devlink_rate_tree() is called with
>    RTNL held (ice_pf_dcb_cfg() from dcbnl at ice_dcb_lib.c:372,…

Fixed by the next patch.

> - [Medium] This problem wasn't introduced by this patch, but
>    ice_tear_down_devlink_rate_tree() destroys only the VF rate leaves…
> - [Medium] This problem wasn't introduced by this patch, but
>    ice_devlink_rate_init_tx_topology() (devlink.c:818) dereferences…
> - [Medium] This problem wasn't introduced by this patch, but
>    ice_devlink_rate_node_new() allocates an ice_sched_node with…

the rest of pre-existing problems are not magnified by this series
