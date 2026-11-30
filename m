Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079779;
	b=ruh7mm8Jly2NyuWaF8KCDGuILMu2qxnLQQ+Iyv5wD1oweqwFk07uoEW20F5UvgHGYljf
	 zAc+h9/646cYAqS+ZDfIt5xQjtAq+bL9ZmJO24p2Tu8cBckGKKvOzN93UKf/oj+phR/yX
	 fGGyg/YFCfbJ1OnkUSTGkon+hngUAm+SupSZgdk2hknu8ErlK/wjRLjQOMD3mrqqiwJ+g
	 5HoFYI1naeDy3Y/P3tDBGpkZcc0ppPYZrNOmpyrRoFMt5B4972XTBYzjNywueaHXIcYqv
	 JTUikRECeRTkjXszuV0OLIhYj/JY5cUf+7TCAJYJaiXO/O1AgZQrbYvLyzCDXYsb1QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079779;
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
	bh=3FceTMRXitckFVSnY6aVsC/REM+aTW16BEmKh1MZ4UI=;
	b=NCwHJ3+GJu7D3LEuPVYnH+DyEEKpr8ahZ09pfYSzyR9Koplqb0CIDRGJ/HJhcAjDIfoQ
	 zoberEeuFbNhn9XIbEhk9zmFVClmBwZXTS/8uxvHdMV4hNIjTML0MYw+hq0ZZk7TeJRHl
	 2uERWXPDdd4taTV//SXq11P4D9KN2zbbpMyGGLYcI3YTCKXrRb2JJD33xTvZhfKRQ2fKV
	 Ka2SUU/dCKyGmJDmSy6XlfanlpZs7qWLeVNQqZehqcd+NTcWD2QnYNVTLU6yWffLL+S6a
	 4RlPo6c4KvXmSGkQrpl/L/t1PYdYUnjXyECzCrcDRKGUGLWz76gfefKpO1Vyk5WDvOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Q/sk0cP+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C72D606A31A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C72D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q/sk0cP+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796079779; x=1827615779;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3FceTMRXitckFVSnY6aVsC/REM+aTW16BEmKh1MZ4UI=;
  b=Q/sk0cP+D/D/oYM0xDfvdD5iRm+/3dX0x9+aNL6NKclIukeonxVOsZCe
   o8BeG9nH/TC2ncExigaiqQCiLywnVWzJ2FqRGOq3MVyJpQTOrcsBqyI+5
   /z1xKkvCSbMk94u883Ze3GBwkYzWRoE4tU/FfiS5Qkkx2zO4GerkCgj+F
   0uet7p7PQFMFMEl/fPOVH6zCph7/25ihomrml8YdlLG8qtppJS6jzV7Uj
   X/NxxCTInCDFxApYXoG4uAQr0z9pAgI3AE0IBBo1fanbkdhyNHR5LLAIU
   lBWyF+6LWKGDhUCqs+LzEtMZlIkmXQ3bOmXudMR+cAvib1xXS6NuW9r2+
   w==;
X-CSE-ConnectionGUID: bBVwU+WIT5iCjbJhTHTCKQ==
X-CSE-MsgGUID: rLyp/04xR8SJdeWZk0+/eQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4822094"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4822094"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:02:58 -0800
X-CSE-ConnectionGUID: 0FJkH6FSQZeQMTTr+S0mxg==
X-CSE-MsgGUID: jwe/1YJ5SzuH+G/+RuzbzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13037165"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:02:58 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:02:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 15:02:57 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.25) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:02:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h/7fR1TLIPSR/yWqiAwIQebSBpjdSrryUxll/NoTgoYcWNsPBlRSxFKxNUsBaSgkJWlrGaSbkutCLBXjM5fJoLJx+/hLdeHaf6AwbNDR2Ajx8OmMxgpbiWjzh+StPCABDHW90cC2OfOO48DBAA4Njlz4/L2844Mv4+7a2uLai6EqhXyXr9+uVpudOd1MqLv7RZn1738zpOXDERu6GVm1qfHRrCzQHEZlCPCwDe6/bBTAC/7vJY/d9+jVHzBG7dflscPU2NT6LC+rVCnJt6cRZdaYgOTVWejgtxqEcf45AZMbx/X+G7Ng4rmxCX9WMK9FSLLziegYXX6BPEUhqnVv9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3FceTMRXitckFVSnY6aVsC/REM+aTW16BEmKh1MZ4UI=;
 b=nk1v57hniRqoFXxLqwk4clpclkDQRe3gLu+x02XhWQDQuZvF7M53eSw0RxGQF2YcqVM96x4Undt+scEwcO45dcIXHDuP2O6DrqwLYmvQNq0Z+9FL3pA42j+CZ06oW2iuI60UQPOXh7et1YrdURSJBTfm1bEQ8+TCkwTHJ2QMI9ctqcWLMUh0vvmgZuNDFDfox+hd1iFIlko6jZApGyKk9iJqPArkl8r1C6RyqyPe0uZ3lNtjK6pJ1B4MWVAoYlFyvSphtVG+vM/hP//hOBICMIbgMsx8jqHNMJvwurTr65yypDFj1B571f7iZUeg7bdjFeLL+/9OiDFUfeIIgVxnjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by DM4PR11MB7325.namprd11.prod.outlook.com (2603:10b6:8:107::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 23:02:52 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 23:02:52 +0000
Message-ID: <786a4396-38ad-4e3d-aeb2-333e22c731c0@intel.com>
Date: Mon, 30 Nov 2026 15:02:49 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 4/5] ice: remove redundant cross-timestamp PTP command
To: <netdev-bot+sashiko@kernel.org>, <anthony.l.nguyen@intel.com>
CC: <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <willemb@google.com>,
	<netdev@vger.kernel.org>, <grzegorz.nitka@intel.com>,
	<przemyslaw.kitszel@intel.com>, <aaron.ma@canonical.com>,
	<maciej.machnikowski@intel.com>, <richardcochran@gmail.com>,
	<sergey.temerkhanov@intel.com>, <milena.olech@intel.com>, <horms@kernel.org>,
	<aleksandr.loktionov@intel.com>, <ayush1x.singh@intel.com>
References: <20261125224428.4126195-5-anthony.l.nguyen@intel.com>
 <179573400778.3135.2988543819162963844@kernel.org>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <179573400778.3135.2988543819162963844@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0347.namprd03.prod.outlook.com
 (2603:10b6:303:dc::22) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|DM4PR11MB7325:EE_
X-MS-Office365-Filtering-Correlation-Id: 0873d75e-fdb3-481b-e8be-08df4f360fae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|56012099006|10067099003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|5023799004|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: BfIkvAR5bU/BmrUVyBqYscdmVP4zC00/Ij9KzRYfVWNg6jy1U4jFLs/rYkvx/WcugNMfr/ZYlnsQ9EjNjYi0uq/6qRlnvJrCU6Yo5/Bk7P1Gj3hXojkQlPOJfsbfZ1KeHhAXm20iKMwE1882NPkRAgbF/qOFDAITIWG0mUECXWaQcDoGJqDaa0rifS8EDMVV9ehls0Q2QCbpETi+vD4lMjLAL7W/6pBL2JuvMGEy7OxUXpUGj6cltL2t4Yl09chfyjYLh1f3SSZxoWVjxLzVn1V0ZxEvHHI+1Ih8oo7XW4d57YlOFQVKK7Mr7RqO226rWJzfgoY4G3C9cEQ7bXUgw8x9LajvVeiIekaLi5b5mLvG4tqPh8jNeDw21QaHmNAJhpl8sV2MI9NP8lJn5NFa4rUb6M2c2gqqSWLSR/Sj+NdmwbHNWqWUCCmmcTIRgO2mTYLm/1ZWnfyUnubSJF2EZPQQ9rFu7RuE3hAW6Il/u/LUDdg2hINVsm028BU++0SXjgE6om/oqnSR8NFixSn6vX3gBvRkSv2vhZn8p2dLTiRIaJly4WniOJ5pSnvPY2ddo30XZ2eifNIuBL102Q2NhGP/tGcMmT8oWe3JgiM09yv+OG+osYk2qOMUZbkH/VaDboW+fsvoqhOt4Roapbw48QuSFAxvPBMXSSdAbefTlSY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(5023799004)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WWFpOWVVVkFiS1BBQUs0RmNhU3VoTEcwT2NQcTBOSENaWkZ0SkNiQ3c4Y1gx?=
 =?utf-8?B?cnRTc21zOGxxYnI0N0FuNlZmamJzdnF5c2RtUURZVzk1R3RIRU9oRGxSMmVy?=
 =?utf-8?B?YThwemd2WmN0UEZIa1ZRNEJIT2k2ZWM5S3p0YVJFckNmTWlrNDBodFBLVFVz?=
 =?utf-8?B?OG84OThCVXM3cGVka1k5NjlUcXQzMm5GK1g4MUp3MURLdzczZFdtdDJtZHRR?=
 =?utf-8?B?ZU1yUUxoaUFYQnhRN285aGtXcFpkWTZoUytCbTkvam01VGNWdjUwL0oyeEVK?=
 =?utf-8?B?RUVMR3c5c2s0NzlzeHI1bzliYUo2KzIxSDNaRUxvMk03bXhuUlIrbVJVa21h?=
 =?utf-8?B?Vm5pd08veUVzNjBCQXB5RmgvT3lMbm1OTkZFeXJEYkdVcklrVjFOci9nQmR4?=
 =?utf-8?B?b3UzZlF6a0dJUC9aL2EveEtvazB3MDN2NkFOdmJ3LzlIaU5VS1dtZkhlR3RR?=
 =?utf-8?B?UncrR3FzaU9XN0VkRjhhVUc5b2N5M1M3QllzWlA4cFZwbEFHc2hGNDVmaFhn?=
 =?utf-8?B?YXl2SlB6NVh5NjNSYS83RVdhdk5hKzU2dTJUeUxFcUNUQkZLNUUybVlrN2Vl?=
 =?utf-8?B?Y1hkNnJSL1FhcmZQeHZtQSs2TEJMVmtaM05JQWJ5Z0tJdTNSYnJ4RmtNaWJB?=
 =?utf-8?B?eXNVVThEdFY1YkdaMU50WEk3U2hxWWYvUFJOM2prTlJGTnYzdTh1enVPVGla?=
 =?utf-8?B?Kzdpa3pQSHFSWXNpWHlFcGJvaDZDSUZEZTVHenhteDExVXpNcTVLcFYzWTd4?=
 =?utf-8?B?Rm5CMVNOZEZCVks0b3RjditDSjc1MHJMZ21mbnFiZ2lzdE5FL2FnWWhVYUQ1?=
 =?utf-8?B?MSt3VHdLMGRQME0yT1VGdDZ6MG53VjkxbHdxc216UGRCTUowNk10cHlIQkZO?=
 =?utf-8?B?Z2o5VXJUSXdYa0oyaVg5RklBVEFuTFFnN0VLU3p3bEtSYTIrTmNyUURBeXlk?=
 =?utf-8?B?eXNYMCtDUDltQlRWc0Z4aVdaaWtuMXBKTzdjRnJFcDFrcmNEOEF2dkZiRmw3?=
 =?utf-8?B?TjFRbm5rcnpScmh1dGZPZVBEelI1bXd1anNYOEZvbjc4anpaYS9JSUJuTHBH?=
 =?utf-8?B?V1ZCQ1FhazRuSUIzQVBEek1wdEtZRkhTcmgvR1JpRjRPamx2NDBOSUFaMWZq?=
 =?utf-8?B?Z2c4NVc0YjlRclhkaXRZYUlYaC84RGRYMmF3OWpJVVptcC91SWZGQ3ZQZEJU?=
 =?utf-8?B?MmtJWlp3RTVNU1luSnFEVTNXUFFMZTJteWRYZ0huSEl4T2FtK2hramU2S280?=
 =?utf-8?B?cG9uOGx6SnpKd1lRT1U5UjB3a0ZXNGJNdkRLdnlOZ3dqYlMramlRMkYwMkdB?=
 =?utf-8?B?dXViNEljWlVIcDhzZDNodW92WGZKR0ZGQ05RR0cxeW5DLzVuTFRjUndQVmVD?=
 =?utf-8?B?dTBucE1tUm1FYUtLTzJia1h4ZmxmOHN0RFBTUU1nSERCaTBLY0N2NkdFNTEw?=
 =?utf-8?B?djlRN3JBU0I4VGJCekFmTWtQYWtZTGkvRy9wTzRCV25pRFU0YTh4cEg2R1U4?=
 =?utf-8?B?ampyZzU3S2hoclhmL2Rlb2txWk9QdFNoWmNVQ2YrbVU4a2Zjc3cwT3gxeHZ0?=
 =?utf-8?B?WHh6aVB3cFpFSVU1ZTRZUkZYM2c1VzcwV2hVcC80Vm40M1dlMkw2TmpWeXpl?=
 =?utf-8?B?eStmcUhFVTVkRHVqNE5VNFN6MFhvUjA3QUVYZjloU2VjVnRuMG5hbFVoNHd1?=
 =?utf-8?B?c3gxVENTcWowZTVZYmphckYyUk4xMkdpOVZ5WmJkUWtsRVVZN0E4c0lxUlg5?=
 =?utf-8?B?VHNSMTZYbmRyU3FvNHo2MWJsODMrL2RZSTVSL28wMnNNVmk3RGNlYXhXWi8v?=
 =?utf-8?B?QUVJU0h3bklmNXJJem1RRWxqdnlvYjJWUFFWTldveHVWTFlvam9pdkpwVFc3?=
 =?utf-8?B?aWJvMk9POUt2L05sYWIraVlCVkdGNkQyOU42NTVMQThad1BwTWVwaEUyVXhQ?=
 =?utf-8?B?R1VaVGMxWDV5b0V0U2VOaDFlTlJuNFNUTW1sYkU0dVlGc1lDRk81UmtPdE40?=
 =?utf-8?B?NFNPZVFLZlFBbTN3VmhXWGFnRVYrOVRYLzBZZmlwWTlPNUphTTRXaXFXdm0z?=
 =?utf-8?B?SXFQREJTaStaMW1mMHgrYnFyejBMR2lqbmxDM2NpbVZqOHlRc2hXYVRzdzFh?=
 =?utf-8?B?TWZDTDlWSDNxZnJITVgrQ084MEx2dkozcEZHS1BBMnY2T055UHhBKzlMeWI3?=
 =?utf-8?B?TWNudlZqWnlHcFplYXBpZ0orcVN5SkdOQXZmbW16TUREQWxHTWF0MWJOY2pj?=
 =?utf-8?B?ZDlNVTJIME5xUTdXK0NWMzJjY3YyUTdkRk42Q0RSQVVmK2VOS1FsODlNTnZU?=
 =?utf-8?B?TlVKUVZlbnVTbEZMd1FsZGsxczAyMWVDUDZjRHRTUTVqODNRWGx1UT09?=
X-Exchange-RoutingPolicyChecked: LSNsrUXf0rzPqGaWeBg1DMxSyJU8mSgpDoavBzTxkECvabLNYnwcJpaEgWw2AqblGatcftSii4j38UWxNX4XNQXkzqoyTgCtMS8k5jzV752362M+r+t+Gqc1AsDOJ5oc9SW5ivykmt0KZ6e/mVs8n9D/9/a0WEqm1K6G0XipY/K8zG6dvRUhnKdfo1TiaTe4LYCOOm19ZVbBTMJvS8YbWqJWKkUN3pEeGS2v+n9j1nYEEAx27s9n+glr4zsLmMy4+7hbKyPl6ETQbS+XoaSGVzuMwc/hPzXLpk5Um4OZhSchztZwINlkRKgNk6UctmuoXDPf8GkeulgKfaFIXWvwsg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0873d75e-fdb3-481b-e8be-08df4f360fae
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 23:02:52.2425
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xmwatD9pREASRjWxwmJ9kUtplKXyOU/9fnu4jfwtEi8XetJ7i07oLYultj/N1Bj3wU74V4Vqwjet/6N4y8s1P+bI6IhVDafVFih50iJ2gLY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7325
X-OriginatorOrg: intel.com

On 11/26/2026 3:00 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In ice_capture_crosststamp()
>   (drivers/net/ethernet/intel/ice/ice_ptp.c), the patch drops the…
> 
> --
> 
> ice: remove redundant cross-timestamp PTP command
> 
> This patch changes ice_capture_crosststamp(). It no longer programs
> GLTSYN_CMD with READ_TIME before the ART/device cross-timestamp capture,
> and no longer clears it with NOP afterwards. The commit message says the
> hardware never needed the READ_TIME step, and that writing the shared
> GLTSYN_CMD register only adds a potential race.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> index 8908b4f3db353..db1d0e42ae52c 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
>> @@ -2183,9 +2183,6 @@ static int ice_capture_crosststamp(ktime_t *device,
>>  	/* Snapshot system time for historic interpolation */
>>  	ktime_get_snapshot_id(ctx->snapshot_clock_id, &ctx->snapshot);
>>  
>> -	/* Program cmd to master timer */
>> -	ice_ptp_src_cmd(hw, ICE_PTP_READ_TIME);
>> -
> 
> [Severity: Medium]
> The commit being fixed describes this step as a requirement seen on
> hardware, not as an assumption. 88c360e49f51 ("ice: Support
> cross-timestamping for E823 devices") says:
> 
>     The GLTSYN_CMD register must be programmed with the READ_TIME
>     command. Otherwise, the cross timestamp will always report a value of
>     zero for the PTP hardware clock time.
> 
> This commit message only says:
> 
>     It was assumed that this change was needed for E823 devices, which
>     turned out to be not true.
> 

This could be slightly clarified. This was found on an early
pre-production stepping of a device, and it was then assumed that it
would be required for all E823 devices. (Hence the original fix claiming
it is required for those devices).

> Is there a datasheet, erratum or firmware/NVM detail that explains why the
> earlier observation was wrong? Was testing done across all E823 silicon
> steppings and NVM versions?
> 

We tested this across a wide array of E823 silicon steppings.

Since the original "fix", we discovered that this isn't actually
required on E823 production devices as originally believed. The only
device SKUs that actually require this are pre-production and have
deivce IDs which aren't supported by the in-tree driver. In principle,
we could modify the code to acquire the PTP lock to block timer commands
while doing the PTM here. But that is more complex and unnecessary since
the supported hardware doesn't actually require this.

> If the requirement still holds on some E823 configuration, the capture
> would still look successful, because ctl_active clears. The zero PHC time
> would then be returned without any check:
> 
> 	ts_lo = rd32(hw, cfg->dev_time_l[tmr_idx]);
> 	ts_hi = rd32(hw, cfg->dev_time_h[tmr_idx]);
> 	ts = ((u64)ts_hi << 32) | ts_lo;
> 	*device = ns_to_ktime(ts);
> 
> ice_ptp_getcrosststamp() selects this routine for ICE_MAC_GENERIC,
> ICE_MAC_GENERIC_3K_E825 and ICE_MAC_E830, so every device that supports
> cross-timestamping goes through this path. phc2sys uses
> PTP_SYS_OFFSET_PRECISE by default when it is available. A PHC time of 0
> would show up there as a very large offset and could make it step the
> clock.
> 
> Separately, this patch carries a Fixes: tag and will probably go to
> stable. Could the commit message describe the user-visible symptom of the
> old code? Right now it only calls it "a potential race source".
> 
> The race looks real. ice_capture_crosststamp() holds only the
> cross-timestamp semaphore (PFHH_SEM / E830_PFPTM_SEM). It does not hold
> the PTP semaphore that ice_ptp_lock() takes in the settime, adjtime and
> incval paths, which also program GLTSYN_CMD.
> 
> So the old READ_TIME/NOP writes could overwrite a prepared INIT_TIME,
> ADJ_TIME or INIT_INCVAL command, and a clock adjustment would be lost
> without any error. Could that be stated in the commit message for
> backporters?
> 
> [ ... ]
> 

