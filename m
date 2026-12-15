Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797372456;
	b=sksSObpBA4xTtolkXhsUeXPzuVfYiBKgUfu2lgteUYDp5n8+tCLiHjcm4ltm4uhhuLTM
	 uRx9D8gOax5qqtYJbRxIhe58j+nJrzrvH5AVgGM8qYYR2wgrflVayTFiZ1Jjbdm5733wG
	 Zue+3SN4/l625T2wec7RxGiI6pnspg+9tHPDmnOH8Fa61EbifzaVN314uqGFGlxfm044/
	 2cIhr/Q4uN201hO6RM3N5vq/zen9UKi/jx54B+d3PXAgEHlu38gf3irNm4xNsoDjwg0UQ
	 UHYv3Cxs7C+lSh7xO5jsk+gC1XZ9UNYeDHr52EfGkBIrreNcmGrUJGgV9CxKYyOlFYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372456;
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
	bh=EVq6vr/zVhPDGdafbx75gpUIG7J+Js1qBps8YoAoezM=;
	b=C+H2c2tr2t04ZSnmZ24MP/7OjnvG5EhAMxwHpw6s8aYaTD74sbrK4cyjBQTzL1FgubX9
	 Qk20ZeiGRGUw6oUxr+lE/tbVVM2tAlIXKB2Hl72vQrLdLzr5OEM+EUuG4fA9y3kMa7/Ta
	 qYShdbw3aPzpBRK7f2Z1/S1tcBkR5x7aufGOHtn4hAiQ4MfZWfKD3ytWQYlSve4jAAyej
	 KCx3O4il+EHRx46zLIkPENsYUc97VbLm/id+skYGe9WcuuqcZa/U9tiBnGPzZqT2s37gK
	 t5opGIhxqHMwc0TyHZG3X3QkqUSJp5mZ4wGTrds9qpbB7Xm8a+KrJULyIBM3ADD0PBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mZFSI8R5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABB6606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ABB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mZFSI8R5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797372456; x=1828908456;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=EVq6vr/zVhPDGdafbx75gpUIG7J+Js1qBps8YoAoezM=;
  b=mZFSI8R52LWYblBD24liJm1vbn5UwXunDN0w6Ye0mOqVNJ2CRKTmrcel
   heJ08Qb5VGyuKW0ZvyUPuJ8vZLDq7hHWidsGzLk2Jutg5VZ/7+atMtkcr
   D/p0dF60OCqv315TwHi87D/rwNCKdYWWM4B650keaTeG4LxIhUHvvrVin
   Lywht6tiZtIePMI3Wgq+TVDhWDKb4MWQuCtVtDikbCcCPcvymlyP/jMuX
   dVWziwnjt7KOcu3oGZIUL+3CR9ZckZ2REHfpn63Qlj7Tdvxz2P9GeJIL8
   VBaNSvrTGU1Wb5MA+GChMrFVNbu8jA6rvmVzz2IsNwobRglGPXViuu/jN
   Q==;
X-CSE-ConnectionGUID: kYg2YJRjQOWrqT0GN7/3JQ==
X-CSE-MsgGUID: fDMS1oK/TJqJuo8YFRYY3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6575070"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6575070"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 14:07:35 -0800
X-CSE-ConnectionGUID: 9z2OVWjESkaFm9zRThPXEQ==
X-CSE-MsgGUID: Mrp0TpYhT2mY5Ou2OA1qSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17090649"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 14:07:34 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 14:07:33 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 14:07:33 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.4) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 14:07:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L2L/fJCWz1xe0bdMuWL9L+Umc/i9hVu1F49jvDSRT569aCykvp5Ac4w3s3Wm3wIvi3qeI0gqcgCnOUAftvIqa5NUBvSKHG4dM2yT/Viil9E/chVt0VwBwRrIs9lwIT3KEeVszQm09Dkhm1oOPWGfmHcwzT6OK+HPlPOqi6+/k+C6vx471U7bdpAuSDXl2yZTlMItVkwnNnzJl+5xndRIJbSgIdGwX3ajzU7lYHXNA6RxgtlmENBUchN8vEdj9+72XD1ZV5cAjSRwjd2a/MzrsykDa9TZsZhU8biWpbyfoMngpv/J9JqJZjs169j7VrvupXMBwv+4MEh7Wkijamhf2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EVq6vr/zVhPDGdafbx75gpUIG7J+Js1qBps8YoAoezM=;
 b=QSKhgqou/O4GbcT2yX0/iHeI0hiBphIlo+/z3Ppct0NjDXkUcfsd2iYTBanJB21JqHJRFet46LwbxAWF9IvkToJxNPMT+s8oNk4eZZTzNja/mR6UDH9sC1I20rZ9oDPv7BMDTqQOmvdhKGFMGVX3MuRcQM1emaV8orROSwqIUs8JKvfrA3XvvY6fCvzgdMNDIQ8J9rEPtd16/YlQlJ/g5nSlvy4r/47UTt22EIbQCldBeWgIRR6z7t5J6xW9gLDHxPz+gjOsdWc86flZaA9Kb7fYa2xZMZLQwBVbk3gG3v7+sloo0KmAk9GyQpYH2Fehng8ljHkhNj286JHpIrEbFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by SN7PR11MB7439.namprd11.prod.outlook.com (2603:10b6:806:343::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 22:07:22 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 22:07:21 +0000
Message-ID: <d16f3944-8d6e-44b8-8aa6-37f1d6c3e22c@intel.com>
Date: Tue, 15 Dec 2026 23:07:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v8 15/15] ice: support up to 256 VF queues
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <anthony.l.nguyen@intel.com>,
	<aleksandr.loktionov@intel.com>, <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>,
	<jiri@resnulli.us>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>,
	<jedrzej.jagielski@intel.com>, <anzaki@gmail.com>, <brett.creeley@amd.com>,
	<poros@redhat.com>, <donald.hunter@gmail.com>, <cratiu@nvidia.com>
References: <20261211215053.87951-16-przemyslaw.kitszel@intel.com>
 <179712486996.3136.11895146244345082246@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179712486996.3136.11895146244345082246@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0272.eurprd04.prod.outlook.com
 (2603:10a6:10:28c::7) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|SN7PR11MB7439:EE_
X-MS-Office365-Filtering-Correlation-Id: a3834dd9-532c-468e-255f-08df5af7cabf
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|1800799024|23010399003|376014|366016|22082099003|18002099003|261026140227099003|10067099003|56012099006|261026121527099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261009223027099003|261021121427099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: cmWY3KM+PSxaKDRxVwwLrZ2018INmGxhUqX1WnIBEv4yVQKoVIVKat06PJ8VDbsNqhyXxCVk+n9EqEkq3J+kJDPMkQksLXuTWNDi11+BS4Z3ZOdwQluECuDG/rsktUbjT3yaEOMTC6/0FKy9S8BtsgDIzOzxEpfS9PjuTxZ/ZbcoBNMKW14uhZfLqR7kTDkTTcexqAD10Q49BvKhBBP3CitldUg2B7XnRJwrM+6fGBbt7NqKn57kcQ/ITKXNk1R0xi7wYI3l3JVIPUTLkeoaOZpcSV5qduJuMdUxDm5ujX9kRDJBthjsDaqsWBeDvP03bJcUSMETkW1lnFbf3ErDE/dvvXzFLOoJFgimJZ2+NZkI/U2kwN4xyfzIwtkaqTSdHX2KeNZjuvUh4pOrd5iR5+8R799s1HA/FLwgHYo+HgEO5l63MEXibjuRStea9ZETmAnMzJcG7tA7o6eYALD1uKMoteAyySpXdxwF3dWVOvsIYa2o0bB6CcbTAD0E/+iY1ALD/FjzkcQW0jq/c6lgP2C0eydol4AWGjtjf17OXbtyqzb6NorA2eAryygoFsEp4SeGSgNQlWnWNItMz4HZi47HFI2zL2snB+zTMYM1vr+cbegLj1KXKMO7pGRHH0zb
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(261026140227099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021121427099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?clRzc2NsSURYUzVjUW9sd1FCVzgrS1VIcThoQlgwNEt1SjZNSzdOekhZNHBh?=
 =?utf-8?B?NHRxNFgrRWtYd2lnMXdHSWJaVk9ldk85U2hPT0JSYUtvQ010NHMySys5U01Z?=
 =?utf-8?B?bGxCVGJjcEhFcStVRm9vYzdGcmFZZ0pJRFNrZXRud2NPOXlBSG5jeW1DWUU4?=
 =?utf-8?B?b2t4bDJEZlJ1eWZLNmUrcUZOVUgxdCttRTFEN3NtSHdITUVOd2V4RlhwdjFS?=
 =?utf-8?B?VWhGRTBiaThWdW8zNHhxakNQQTc0WUkveExJbEJoNW5RZURKSzVvMnVqRngz?=
 =?utf-8?B?QnhGSktqdGxiU3pNZVcwQ2lRNnpLOUxHZXhheFA5anlBR2htV3hhSHpheUlP?=
 =?utf-8?B?bUd1YVFsWGlNOXJSR1lmVTlwWU45SlgwbXNyQ3B6NzEwdlNlaERtckppaUpx?=
 =?utf-8?B?TjczSlBXQjNQeC8xTzNONm5GSWNEdUxvdVBiZzdkRFRnUDlVUXZPUlgyaStE?=
 =?utf-8?B?K0VlOFNGaGRFM2VsdVZJazZsdU5tK3J2eGtBcVlFT1dVRU10RGw4eC9abkZK?=
 =?utf-8?B?K3lwL21mRmNIWHV3NU9RSVkrMWdjbGR2SS9Xa09pTTgyWXZzVUVTYVdFekpS?=
 =?utf-8?B?elRPeHkranZsclRBQm5MNy9NZDRKN0djbllZK3pnS0lDNTlkeW54ME9IdkFQ?=
 =?utf-8?B?VHJNWDAyOVdOQjZBMmdWWGpPZStrK0JvQ3JpTVptOVVjRHNZRDJRQVAvQzF3?=
 =?utf-8?B?RjViOUFNRWt4WXJhMVJOTk80eFFFWUNMNisrRUJmbDJwRmJIODdPSnVmM2lG?=
 =?utf-8?B?ZnMySnlXandia3JVaWxCbFlhMkR5ZW84NFhqT3o5dXlvcGpWM3gvbExVTzJr?=
 =?utf-8?B?a0RDUS8wWXY1K0tmTmxLUTJEZkhXWEV1UXN6VDRGNzJoU2l2L2VLVTQ2bFRV?=
 =?utf-8?B?YW82TU9ZTTB4aE5Fd0c4V3d6RnNiWktHYi9FUXRXV1lkYUM1cDlORnZ2dnZD?=
 =?utf-8?B?eGNlOCtxelgvb2kvZFVlRjFCcngrK0Rjd1lkL1h2VTd2aXNLSTRMcTVGTmlI?=
 =?utf-8?B?aDY1SnBFYjRhYjZlVzdKbVhKL0d1UXY5Y1p5cmJ1ck0xdVZqcXJPTUZZb2l6?=
 =?utf-8?B?VkdsVEQzVlhtWU0wcytVZThQZ3dBZ2Rxc244aXYrZmhWb3ZoWTJudTZnMFMz?=
 =?utf-8?B?bmt3bXk3eWg2Vm1kMXdyM005TFlqNG9weTFRVjJGRUZxdmVJcGt4eUN3bFlY?=
 =?utf-8?B?T3Q2blJsN1pOVjgzcXhlT1dhNjNya2RTTUczZEVSbGV0V1ZPeFArQVo5VHdj?=
 =?utf-8?B?ZVY2Vzh0aWlvQUplTTRPZjF3VjhEekxiRkRZUkdoZG1ySi9ZV2dZTTV1NUVU?=
 =?utf-8?B?TzZCZzFyQ2VjcmhyQk9iRHc1RWFCV2tqUGhXN3FCQjY5UjhRdHNBdzJNZk53?=
 =?utf-8?B?Tk5ZN1dUSEZBU2RUaDVuMXFwZTR3YVMrY2ZXZjhEZDBuVkJyUVlqR1VucmZs?=
 =?utf-8?B?NklZQVhrWm5QSytWaTZzaWREcjA5SWRBVlgrbHR3QkFHN2I0VG9PWFZEdWxX?=
 =?utf-8?B?Mkg0bGVPRUZFK1ZuR2IvK3hUeENFVlJaMGpqS0lWRnlCRExYOGFKMCt4dVJm?=
 =?utf-8?B?VE9RUU1QalF6MDFYWThwRHdDdW9iRUVHV0ZYWlpCU2ZKS3h6aUNuNzN2Mno3?=
 =?utf-8?B?MlBKd1JsNzN2UXpVTUxvSG1ZRitwVkI5ODNpakJKMnA1eVhMNnBuTWVhbWZx?=
 =?utf-8?B?eTlnNUdFNXVDZzZZVmhYZW9rMDRwN2JNSnFPR2N4ODZDY3pOMDJuNjZPbUoz?=
 =?utf-8?B?dFhPVFJVNGYwL3loOE5SdDRkU0ZwTFRzNkxGTmM1a0x6RllmVnF3VnJxSHdG?=
 =?utf-8?B?azZYM1kzZVltWC9rRXlnaEloNzhhNXRUUVN3aUdIaFVsME10M1dSdDZ3QkMz?=
 =?utf-8?B?YnhKbTZjQVpwbFZwVk5NNmhDbWVBdGl0Q242cGJFQ29oeDhidk1yc3lyTTlR?=
 =?utf-8?B?MGVuVlF0STlVNUhhSzNKRjlPamFGZ2k3NXdlUUhhRFFhODkzWThXQW1McDda?=
 =?utf-8?B?Q3NrY2JRM0JPMDZScjZzQzJCRUZHZ0hrZ1E2V2tNZU0ybTJITmtRQXB1bjFj?=
 =?utf-8?B?K1Uyc1Nkc3BNQzlGK3JVcXp6OU0zenNWRDQzVFRhbWFFL2Q2RVkxNytmTnZE?=
 =?utf-8?B?WU4rRXh5QjRINHBlMUEyaTFudStJQXgrSS9yNWdMcVJPbVhVbEVIbVd3Rnds?=
 =?utf-8?B?Nk5TWHN1RUowTTV5d2pLcVhlZE9uSTZoTEl3Z1k4aXQ1RXp4bi9SZjYzSmQv?=
 =?utf-8?B?ZGJSRzRFM0N3Rkg1RXozc3JEL1BDOTVzcVVtaTZpdmZZWE9aeE4wVzhiM243?=
 =?utf-8?B?VlVJY1d3YmZCTFlhb212L3V2end1dndKcHFvOUw4SzI1d2syak8xNU53c01V?=
 =?utf-8?Q?Q6vemyBxPrYOema4=3D?=
X-Exchange-RoutingPolicyChecked: Ufxd1NgDmk92aP1hOCjZdzsppHQVe485EFK4bnQi915RBY8coZLCRtlY5ETpXcwH0ervzh1rx31zkHTFhiw54rnnQMTl5zKqqLNdZ67fwhqITVKp9Y2FtamuxK1Q2H+AzvYACZ3Y9ORWN+dBGvyKQtut0QD6YDnyvhoME0FXRsfUSickpQhNxtYR7XyL9HqnEEkzz9tCbPEjo+wsFONxFg6RIWmlyx7nF7NuybuyYmACL8EObb4EaPSUmAdGpW3h79vt+tYZrbUX/z2pZW4iQtQwxz2w1ImD+lgXaB4FEdPvjl8Veclo0pfxtF1YhXuQwejE/n+I2hRu3vEJfRnk1Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: a3834dd9-532c-468e-255f-08df5af7cabf
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:07:21.7897
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bScHbMUKMDzBt1RmhIUB2HqF/30kpoMNzSa3aJ62vCR2YDND6+108h/WtwDEGe1S58b/tzbJQGBXqdP1c+L6KJcESF1iOm5kR+epr2quPdk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7439
X-OriginatorOrg: intel.com

summary: pre-exisiting, harmless corner cases and one little fix
squashed into a "feature commit", to avoid making things worse

please merge

On 12/13/26 2:21 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 2 · Medium: 5 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The VF devlink creation added by this patch introduces an ABBA
>    deadlock between pf->vfs.table_lock and the PF devlink instance lock.

fixed by [1], could be merged in any git order
https://lore.kernel.org/netdev/20261210104933.232032-3-przemyslaw.kitszel@intel.com/

> - [High] The commit message says: "When the MSI-X allocation for a VF
>    fails, its vectors are skipped later on, so the registers of PF…

Right, the guards here miss the VSI q_vector setup on the next VF
reset: ice_calc_vf_reg_idx() with a negative first_vector_idx. The
root cause is pre-existing (unchecked ice_virt_get_irqs() result in
ice_sriov_remap_vectors()), and upstream had no guards at all.
I've tried to go down the rabbit hole with fixing that, then some more,
and so on, but scope creep was massive.

> - [Medium] This feature patch quietly fixes an existing out-of-bounds
>    bitmap write and invalid register writes, with no Fixes: tag and…

yes

> - [Medium] The new fallback in ice_vf_reconfig_vsi() undoes the queue cap
>    that ice_change_rss_lut() applies when a VF's RSS LUT shrinks.

this requires admin changing from big lut to small (and the op failing) 
then giving big lut again right after that (and succeeding), so a corner
case of error path, traffic will still pass, and next attempt of change
will much likely bring us to "all ok" state again

> - [Medium] ice_vf_max_contig_qs() copies pf->avail_txqs/avail_rxqs under
>    pf->avail_q_mutex, releases the mutex, and returns the longest free…

Right, it is a best-effort pre-check, the commit message overstates
it. A lost race ends in the error paths above.

> - [Medium] ice: latched num_req_qs breaks sriov_vf_msix_count queue
>    updates

Right, but the latch itself is not new: upstream never clears
num_req_qs either, so once a VF has sent REQUEST_QUEUES (iavf does on
ethtool -L), sriov_vf_msix_count changes only its vectors, not its
queues. What this patch adds is a second way to set it: a LUT shrink
(via devlink, or a PF reset that drops the VF's LUT) caps the VF by
writing num_req_qs, also for a VF that never asked for queues.

Nothing breaks: the VF keeps a working queue count that fits its LUT,
and it can still change it with REQUEST_QUEUES once it has a larger
LUT again. Only the sriov_vf_msix_count write does not set the queue
count, the same as after a VF request today.

> - [Medium] ice: VFLR after failed VF rebuild double-decfgs and updates
>    missing HW VSI

Pre-existing, and better w/ series than w/o.
Current code never sets ICE_VF_STATE_DIS on a PF reset; this patch sets
it for the time between ice_prepare_for_reset() and the VF rebuild, and
clears it on a failed rebuild, so the VF ends in the same state as
current code. There the same VFLR oopses in ice_dis_vf_qs(), on the NULL
rxq_map, and so does removing the VFs (ice_free_vfs()). With
the NULL guards of 06/15 neither oopses; the VFLR goes on into
ice_vf_reconfig_vsi(), which can't re-add a VSI that FW does not
have, so the commit message overstates what a VFLR can do; the next
PF reset rebuilds such a VF.

> 
> --
