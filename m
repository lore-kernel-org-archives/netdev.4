Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796924267;
	b=S4tB3QtdBRzYGCqTzjsoyZ/SQ3aMa08sYwszG5ZIBY9ppvnZgTKJ0HVpUxB/vKyxy+xK
	 dKCGyGEDbRCr4guYDXClDSeWP/SND+tUsfygAeuiFrueqZdgq3IrLK+FOcKbONHX3z2gj
	 zLooWXptzt6C6yuVY4LRE0J+6zIAIhSO39vl3QC0j0IPS3n3LSLUhAv+aeUFsyQxoSk66
	 ZwQozgHDGvGkSa2qFAfkF6RvmyROFPI4JYrdVRhiJ0TmoM21R/G/XATIDS7qNVJT9FVtM
	 NzPCig+Eh6L0HsdQQNfSzPliWWEEXDinN3hTNydIizRYpWrQXaKhho5ALywO5LyXmAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924267;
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
	bh=r2ZkkUrJPdu7FCS6brd0IIahFUXCdGbbf2Fb7SYM+V0=;
	b=GtK4gO8Gm/0dgIXP4JwHjq4OwD0lPIBmcAgtB+ooAm+PIOA/DFvE9JuWIAPf42Qwevby
	 shmyvDg3OW9NaI/Olp9PhmHa7iZ9c4v9sN0uXduT02yU4FUge3KUL7hBjO+3vNLpeUnFh
	 FdSAhyn4YwDo3a8ZOFOp6fo44Ye4BDm7p7g9FYzUO+ri0Z99dviunnUVNiirMGTmRW3ii
	 4ISj6ufbglasf2SghmhwGxDlrnr1hf5jAUR85+qi6GCuie/BgaHgUTI5oAEIyxTY2T52n
	 bzRQ6Zdj/yCOMDJZ6kGLbWZBqN8qm/Tll3KQC4i3aUQPu0xMfrWsuSO9ajlR3FnIU1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bsYDnGhd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B6C606A31D;
	Thu, 10 Dec 2026 17:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bsYDnGhd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796924266; x=1828460266;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=r2ZkkUrJPdu7FCS6brd0IIahFUXCdGbbf2Fb7SYM+V0=;
  b=bsYDnGhdJA95QQ3s9l/95c4ThOU1z9KGOEU2vPCmo7dOfY8PsmV0gyei
   Q6rAUv7YVvOhxLClZD/xZnj4gd/9eiapVLJKCi3pFNqKYf2kszIjjKo+B
   zkTu2xqgxJ/OBoVKIkuO7LtG6CGhTFWbp2c/GRcSFWL22K1HM826xbhQG
   YUrzInHGkP/iURSBYmdicJ26nhyIfqc5rYbXsSUoy+5RXvtoC5rPtGuQL
   xzQiu+GZAOI5K2psxM/TDwCaRNZuiR208eE+LFY/63VHpHV5C/rAPh/SA
   BlL1buVOi4T7nH51/tfHDFVYlYgNZIvGu1b9x3chPQSYRkA2Qs3k75cK4
   A==;
X-CSE-ConnectionGUID: HLjLc+7sQt61bCjXSO1aZw==
X-CSE-MsgGUID: Z9xW7DG9TmKs4VXeE4jcFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5937187"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5937187"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:37:36 -0800
X-CSE-ConnectionGUID: mjjD3B2iSA6Xqma/i6LvwA==
X-CSE-MsgGUID: MgIqLpqwQeqgc3UgQBiAig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16051200"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:37:36 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:37:35 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 09:37:35 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.13) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:37:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zc41NSkaIQlEUrdSGCqGAy2XfrZQywSoGE8AeYnjQlmBexxibcV6bOWIsoC+lSI6M4oG46c8X2Adx46bnLDS12v3QxokJVRhHm8+0vrPQb6oK4HPinxmfhk2SKd4kHgDJpS1xHr2LqYnY6zB3nZ3MHTQ3wsdHAEEzRkzpeQJLj54nLtxfobwwda9oRoXfH/nglCYXpk8KBwEAS/bECkixukHugc7n3OPnE0O9egiVqad3u6Q1njYk9BXK56+QSQE/rwGkjkxKTZeCS7kiMOnlbm6S21pG9V/isn+c5yBKg6OnnPCN+wmX9mlM3BuNx/ZEKK91Uj/uM2saeCDvZh3RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r2ZkkUrJPdu7FCS6brd0IIahFUXCdGbbf2Fb7SYM+V0=;
 b=D09NWgkcWxC9lX7/wLDO6I08qdVzBO/Ki7M/If5yokrx/KzuPeFMzGuqLmXExFDAHJt2mlO6BhPsb2X9sdMsqR9ltLPM+TXKsdger+CGt8xr17Ab3LhX2i7r2aGJxt32z6k3bmAWzp9Ihis7X3OJiRk4fAo3rT+yaThYIJO2+YcU687gJ+BEL43OlwM4QYp8w433Nl34PNQ/JPq1Q6+0yAGp7TR/CWhMRIg4kkTvubsO63PereGq5EKoqDwKhf3uSrCFqabYnd5wIashalwU28bOkYnJuKmHBqFYuGM95Mb7sb778iIxiFOVVzp0SexG03WxISx2KeYCxslCPdIdqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by IA1PR11MB9494.namprd11.prod.outlook.com (2603:10b6:208:59c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 17:37:33 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:37:33 +0000
Message-ID: <6bd8fd5f-5a49-41a1-8ade-2fac5248a634@intel.com>
Date: Thu, 10 Dec 2026 09:37:30 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 1/2] i40e: move ATR sample rate from ring to
 PF level
To: <netdev-bot+sashiko@kernel.org>
CC: <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <willemb@google.com>,
	<netdev@vger.kernel.org>, <mheib@redhat.com>, <przemyslaw.kitszel@intel.com>,
	<jiri@resnulli.us>, <horms@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<linux-doc@vger.kernel.org>
References: <20261204213811.3397760-2-anthony.l.nguyen@intel.com>
 <179650974303.3148.5822901378203970251@kernel.org>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <179650974303.3148.5822901378203970251@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0109.namprd04.prod.outlook.com
 (2603:10b6:303:83::24) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|IA1PR11MB9494:EE_
X-MS-Office365-Filtering-Correlation-Id: 11626142-f64d-44db-aea5-08df56e445c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|10067099003|261009223027099003|261026140227099003|261022105027099003|261028144727099003|18002099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: H5pUaQf3Na8zwr+8Up4u9UjkRHr/T33C1plvWcEf3xrx90yvx1KqciFvlfWneLli1ggIoKsRlXi4mYIIutWklgI1dfZzO4CpJFRq5cOCMZaEYUw3UsW4Q4D/10FyP/oY52z10ZwXOwhgRAduILnZ6z6CI0kWymaQOxuD6MGAK/MhnXWSUTmULNqwMjKvrGvqmgO0+SitXZOL+cMEDg7aXTDm3ze0YBKZf/JsDDgn5bZK0Jib1IgLY7JQMRCvnuGJ862xwfGSpwqBJpPXAmD2MvsZv9AXQvZ3K4+c1xvaWO/XtQURAiC7i7nnJCUS3VPGSiQ2J4JHhFwxgbFgvT9KdrjrH61Zm0YrkC80zK/mo6c3zEYYtfmqhKosPfm7KGUWv6u60Cc6ZRHexMTY/MutGmwBluZ0va3MFtZmVL5z4JYYb5YelUOl81bS3hEczgWWJpQArrPBGKM4CrLqHonbyAdznrds1l74rGGjoTV+FK62RTuJVyh/qyx/VdlmyPKQ3Et+RtntbxSrJd0L1gzlV/k6Ybja5PfiFrhmvaOZS7OaTIKdpK555ghVdi8Wq5WAEU3l8dvZkJ72d+iOZShtVQDICJulA7GI8JK5ARx6tNTxjh7SKNse5yg4JEn/aWCIbc7TTXmDXq1iMcOxrD7R0Xfvh4yoXZC3GpZAP4WzahU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(10067099003)(261009223027099003)(261026140227099003)(261022105027099003)(261028144727099003)(18002099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkZHYzEwWjB0dUVMSG1SbnlkQWlmVWlWZXplUkc2QXlIcHNhcHc2cGx0YnJB?=
 =?utf-8?B?Ynl1U1VuTzNzRU93bWhLQ0JNMlhtd2dVSnNWS0hsMDlPZ0s5M1hBcGhKTnkv?=
 =?utf-8?B?ai8va1VySkl4WExOSTZXNlgwRVV5TC8rZTloZW9hSEhzVU1hbXVNTlNycjUw?=
 =?utf-8?B?a1cwc2hXL081SW5Qek41NkVvWW53YXNQcnQxb01PUWdjbkcvZjRhWmo0K3Rl?=
 =?utf-8?B?WEtiUVFxbjUzeGZOaHMvOE9kc1cxRTdsTDYvbkRBSXE3bkNiOXZUSWZka1hX?=
 =?utf-8?B?ZVMvMHNROXlLdjRxL0syYUM1UW1IRjhIdlpDamI3STM1cCt2TitNRDdpVmFS?=
 =?utf-8?B?L3pzMVFDZGoyQXl2Wi9TU1JJd05veHRvMy94dzhsZDB3R1hlQnNKYkRPYm9E?=
 =?utf-8?B?M2dhL2hXUTc1MHFmZU1JT3BSQ1VCd21FZitRU04vaFAzUFRmUlFVK3A4VXNO?=
 =?utf-8?B?SGJob0l6K3ZRYzBOdytvdXJwVjZQYlU2bGFFZjFjZzgwblo5dGt2anVIV0No?=
 =?utf-8?B?c0l5UWxjQnd5R25EbXJqT0VqdFozbW9kVEZrWU1YT3ZMU01rL2hMaXVrbGJB?=
 =?utf-8?B?b2lMS2pTbENGTWNQZXBFNzJGc0xQNUdsYjAwTUo5NUxZdFRkREpjVWU5SnlP?=
 =?utf-8?B?YXNYQlJ5a1FmZWsxeVRySFVZQkNwSklwc1dKWDB2cGllMldLT0dDQ3hhVlFM?=
 =?utf-8?B?U05CbWsvaE5xSkwzMk9mOFpBMXYzNmRJZ0YrL2FTN3RDcm1KOWlsOUMydVA3?=
 =?utf-8?B?c0c1M3ErZnR5cEZrVFMxRU0zZnd1V1A0S3A3MHdCMkQvYjM2ejlmSTFNWjJj?=
 =?utf-8?B?UVYrSVo5WmptcThFLzNTdkw1TVpQNmU1YzZWQkUrSDNEWS9remFIb05VckUr?=
 =?utf-8?B?dWFaNGwvTU44bFN0VDNpc0w1OFJTcFpNaWlRZ2RiRFBiRGh4ZHdjbWpVMHdn?=
 =?utf-8?B?NC9ZSU4xUkZGQXVxL2ZpMUNqekxxQUFMdU9lMzV4bnlycFBuK0lWczBOZUpW?=
 =?utf-8?B?L3JNbU03bDdCSFRMaG5iRjJrd3NCc3dWd2cxOW5iRk9vejVVR2VLT2Y2RHMv?=
 =?utf-8?B?dmdjaVJUUFo3cTJ2QlVYY0dLQnVvL1Izbml4L252WTAwd1lPampDZ1NSem4v?=
 =?utf-8?B?QmswMW1ZTUhFV2NMYW5HNGllUHozZ1dQMW9NWHVKYUlkQ1dJQVJrYU1OaEIx?=
 =?utf-8?B?YnVTZEFWclpXdU94eFFyWjdNRlF3VG0rRnlPbzdWSllydEFWSHhmZWpmekNF?=
 =?utf-8?B?THNTdC9aY3A3TmdOWkt2M3E5R2NkeG9pWmtzc0NxaUFCeWk5RXk1V0t0aDEv?=
 =?utf-8?B?SHdxclpKaEdtUGhMNm9uaU93VmwwMDVkUXRBKzh4cWg5QVY4dnhWZk8vQXk0?=
 =?utf-8?B?bVdyc1lQcS9uOHoxbzlLbUNIWWpyVVNyNXkrSWNmcmpWYUJ0dGNxcXZNNXRX?=
 =?utf-8?B?c24weFIxL2lFRCszaVJINnZBcmF5b3ptVzVVTlNaMGFBcGhjdTdJUFZhaGxi?=
 =?utf-8?B?bFdNSUZQcVZpMlZ5UUl5ZHl1ZmV2RWRLN0dad3c5UU15YktUcnlaQ2l1VTRZ?=
 =?utf-8?B?U0N6RVJCN3Q1Q2tHem5nQURoU29PM0hQMUZocEN6bTBlVzBUOVBPR1FxWEJO?=
 =?utf-8?B?eTQ1OHhyM1ZNeCs0VEh5c0hUZnVyald0V0d1Vm1IdFdTQ3FuK1VLYk8rQXl3?=
 =?utf-8?B?aGw2MEcrUG5jTUNqUFY5TzlJZDZKQ2JCb0ljNGtaZCtwaGE1c0Y4NlBzSThP?=
 =?utf-8?B?aTd6YXU1K2RPc2dROHFPdHU3VGkwTnFOUWg5dTRtaFdZYVUwbGJvQlV6Zk03?=
 =?utf-8?B?WDc4ekdkcytyaW0wNXhjUlM0Qy9rRG5tZE1zTjhDNmVaOGdGTGNrSzMvamN3?=
 =?utf-8?B?SjR2cHhqaTBScmhRUjZaK2VOdVRwRHN2S0t0Z1NzaC9tTVFybjVjOTdCeXR1?=
 =?utf-8?B?NGVsYkkvY1RxSGJ2WmpCREowSVlwWmkxbVBiZVFxakp1Rm56enNsRGMxUFM0?=
 =?utf-8?B?YjVkMU1RUkdmcXN6cEIrQjZObWJoUnFSK09zL3NTYzc1UFU1SFYvYmtlNnZC?=
 =?utf-8?B?RnU3ZktVUDdpQzA2MmRtMzBybzdEWFo4Q1dhRWtsdUV4ajgwR1VpVHBPelFj?=
 =?utf-8?B?NXVUNnhjaDVOMm54RUlVVEQ3YTRIZ0ZOWVlaSUxLZW9wbk00ODhTTE9XS1hY?=
 =?utf-8?B?ZEw5Qnh5ejZxL1dkNk1Md090MGRUQjBCbWNHVWVtZ21FRjEvUmVFcys1VkM5?=
 =?utf-8?B?WG1zY1ZpZXZqRnRieFhRMXVGL0tzNVBYQXNGMHdtU0g2RkZpaFRvakMyQUJi?=
 =?utf-8?B?TXhDdzF3YXU5UWtrYWJLT3habk1OYjkyT0xONXBLVTBrdUZQanlCVEFURFZI?=
 =?utf-8?Q?Sar53v3nNSPVXh/g=3D?=
X-Exchange-RoutingPolicyChecked: mzNsv23wQk2is1s+MQmgZQeQkr+G2Zlxa3wXEauMyczD4+2wEQEeFNurTK/+bsNhTDMCC/Qu3A7Ziz24UEAnyqV+yM32c/BTSHSGqenAQmiJkpSN9zy9VPvXtTImaOwewN2prhVNqIsIaF3ItH8qsjR1/uYdgQnNBTP+oS253wuQVfYuQoDMy5XMDR262U/4/yGsz6bdQXNy9Wbt1i/ClGdW4FmVNLsX9WkMieMSR/IxhjeeUhATzyQTmB+H7W0NGQhcWI/R1uLRzL9Z9df+7cxkub4c29qPBFNS1DsucDSOQsI7eFoJeltwqimz3cEYFeDQF/7288+IzEv36Dzy/Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 11626142-f64d-44db-aea5-08df56e445c5
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:37:33.5476
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o8FrCqAy89qNfwuIccIuwllLf/vHTUbhf06URQOeaQ7BEiHdUpY2Gt4i6N/SuFtsSWdzPmhWEjGzSl1sTU7aMDJ0RIWbUmAopZzfLLLim98=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9494
X-OriginatorOrg: intel.com



On 12/5/2026 2:29 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).

I spoke with Mohammad and there are legitimate issues reported. He will 
be sending a new version.

Thanks,
Tony

pw-bot: cr

> - [Medium] The new 'reset_needed |= BIT(__I40E_PF_RESET_REQUESTED)' for
>    ATR re-enable can be combined with I40E_PF_RESET_AND_REBUILD_FLAG,…
> - [Medium] The patch removes the per-ring gate that kept ATR descriptors
>    off TX queues whose HMC context had fd_ena=0.
> - [Low] The patch changes the LLDP EEXIST branch of i40e_set_priv_flags()
>    from 'reset_needed = 0' to 'reset_needed &=…
> - [Low] Missing Fixes: tag (baseline decision: not a valid finding).



