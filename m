Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797655450;
	b=jTP4l/pbmNPDqyHhd9vLeMloY441BnjyK+7azPtbkipCN+u4CDcve9HhoJmqqewtdORp
	 c9WnKmtqvOFU7qZdt2x92osDEtHF026YtZ9Qtv7aAGd0qHAxCF2sPx5hVx8mpLkIrFU3f
	 wofjlBnRImOhKMQ95BCYkct+QyIeXMuRFoag8VwmuRiL/9fGXdm/sBfz1jYiyay3dDPR+
	 7n1wNAKjAG/kECqANxITl4Y0aMLaifmKKxd78axni3q5cEVGJse+bzYfoEzNRywL7iLEa
	 Hg6gjWqorOWpZptvXhtxuO/Hag60R5yHjE8zRDZQK7ErpVTk8j91SqyK9YgyLtCMm3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655450;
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
	bh=HcryCjm9jYDJYh5Khrf+pGjYySGW+3faMHcX5Ro28gY=;
	b=KjolQuQhTkIMuTeL3n0d5l1zhSzjCE81NG3vcL2bsqumPfF3wVw9OLPvAg3Dj2SJk8qj
	 MSd+gaLbNvVymNpzsoq9x1ut4PN0gl5jBJXo2g2JnzmBCsZPB0GOhAQ/1I8keTzlPIoPp
	 ebTvnbnhgRnzdxEC7oWSP8i99hMHbe1x43KNjOCEuwXLbjARwloY2CIBxMjTuQsFVlr4A
	 YeQz/OvU/o7gZNzHJeUAfF5SiVWuUNYrprJxFyz1ikNjQ1gFMxcL8z3x2GI0qgBf9S9Ev
	 DfqvsbmJUWrg+RzBN3FH1NYhvYb2rGMqYx8u7XMf/HMcrST+QqtTetfnOsDA7jx50Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dQctJLcw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97144606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97144606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dQctJLcw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797655450; x=1829191450;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HcryCjm9jYDJYh5Khrf+pGjYySGW+3faMHcX5Ro28gY=;
  b=dQctJLcwjxhdf/xhwhMBC50eFryePOteYfhNT3VHrObg0hwzRSuIDRid
   csTEeHC9FCwigUeVtoD1Dx2UL1U7liRFSWFjiNSvtB0awI8mmWbbFMgFY
   f4BjFY6+2HRCzB44wblWd8jUkn8uXNthuGx1j1HzWjuQ438zP9iQoMMuf
   eDP+Wfg5rwX6yIfGxLWmB9SdWSWMBGxVaViWA3FVzFKvfGF/FeWx49X5E
   AOlZ5ZPp2YpyM5ib6xXv/3tSsqU2Z4UEbm2h1Sgha0836Rb3TDqiuRljw
   Sb3yPzHIfzk0SroXs8EQsMowfCBiLrS6JeGFxmm2CpGTixhcSbEObf+xC
   g==;
X-CSE-ConnectionGUID: fkF+ib4cRNa53j6rIzJr9g==
X-CSE-MsgGUID: 2D+gf0eoTN+bs1Fu+jbYKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6950594"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6950594"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 20:44:09 -0800
X-CSE-ConnectionGUID: duLuFHVQQTCHmZNTZ+Zkkg==
X-CSE-MsgGUID: sbdwhnPRTuiubwmBCHF3wA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17966749"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 20:44:09 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 20:44:08 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 20:44:08 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.43) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 20:44:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L/CScFAo5TvLipmNYq1g6iwbNwbRrR5RRcjJPf8NjZT5E8mLXB0JW9qMf9IN7wbqLWSTw6hVTJrdJWabFUg5Rmb8VsGXq8zDFQ+AEotqRBw5CnBYJHP+0uZo7SaKHeUqYBMvZhodjbGrRdHTpaeIIh2ZC8PKzGdiN5wNyX/t9/pmyxLPBW+G5w7i6ELaKM8hqJJkUmGCYbUWlGPTdJPy03D0NAOXgb4YzrtxjrcHdN3tVHHtiaVyER9zRRUzYPw3DJ6Wi5OblFgyOTy2ZAi6YQ9YNaDNAnx2pXzmYnbv/fN11Lmk0RBBxULXw88Qf/lW+Ut/J95cgE/vLCCx6JoIRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HcryCjm9jYDJYh5Khrf+pGjYySGW+3faMHcX5Ro28gY=;
 b=Jfp78ZT26eIZaKKQdNymh4uys5aDNjXGgiCp89JSLT5+6K3GXq/JzeaT5P7O+fJPCwE8OJcu2osFBKBGV65BlnTagmiEUHDbJ55CixH9f4Q2TN5wUwEloQ4Qb9DtIcMwoMJyAxG0iyzu6yDzIin481e1AxUopB3cKGtu4BEXqIrtbddab+yOS36V0lB1CWTAHJncdLT9OIHkU2Uui0cx1DnMg/JiAIIRL0832YSzC434hNblp+p0BNGTF02LSaevUtv9KvfK3xBNpMDB2ZcdzPib/OxncOxYU/UIPMmCyWd4DmhqFTNAgEgcImuw5NNZC9Rwvd6Xv2sJqGH+6kWzKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by PH8PR11MB6777.namprd11.prod.outlook.com (2603:10b6:510:1c8::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sat, 19 Dec
 2026 04:43:59 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 04:43:59 +0000
Message-ID: <3d438cc2-eba8-45af-ad7a-664fee6fb0c4@intel.com>
Date: Sat, 19 Dec 2026 05:43:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [net-next 2/2] ice: don't block on locks in
 ice_tear_down_devlink_rate_tree()
To: Willem de Bruijn <willemb@google.com>, <netdev@vger.kernel.org>,
	<pabeni@redhat.com>
CC: <andrew+netdev@lunn.ch>, <anthony.l.nguyen@intel.com>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <horms@kernel.org>,
	<jacob.e.keller@intel.com>, <kuba@kernel.org>, <poros@redhat.com>
References: <20261210104933.232032-1-przemyslaw.kitszel@intel.com>
 <20261210104933.232032-3-przemyslaw.kitszel@intel.com>
 <willemb.23c48c57f7029@google.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <willemb.23c48c57f7029@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0197.eurprd04.prod.outlook.com
 (2603:10a6:10:28d::22) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|PH8PR11MB6777:EE_
X-MS-Office365-Filtering-Correlation-Id: ef08a31f-b850-4775-2309-08df5d8ab27f
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261022075727099003|261102130727099003|261026121527099003|261026140227099003|261009223027099003|56012099006|5023799004|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: cephyPb5DBCnT9HcwqO7IJWikMBTAnyB2xEw+rtZli5hm1lH6giW+VRwHjCUnfENab0ZS35PXRu6bi2yjOzJdOFaReTGnkyfAEUGX5baluyTcWikrgf5W1z23lb4Fhrq74TTmcH+8GUVMz+nDUu9Fbgs0wfDUEldXbMLzOTSN+HgzRq726NFu2ll4cZD6d2Y11oA1SzhDYxYvt5qPSJGgEgb5NyWsU8wT8ZcxMnkIpFVm2yuJYsQ2GF/PRyJa5I/pmOJvw5tKH3hz3uY/Y4bF+n2S9o/AaGrNBOqmAo1+XxH49cKjTIK72h1YAk96zaE5475WCqz7ZWn3yekyOlLDYlBA749wk2L7VG/6Hh52UVYuQkj6FxdVgYGpRFUylFYw2Z1w7twTdbaD/xhAqNvu3xVhFKtOeXWIdNpw3DYhIpS4wtrtVd0y/k5IwyoXddbTSnfAllpBT8suWcRE+tiZDwILuHEus35BXZulAMcTD4yQovGN29ZVOzO2Ir5Aq7VrgMC0j3Qno6UE2rjS8rotHeoyFWEz/F+/8Ew1tWLSE8Pasl0Uot5py2JTPr9cWSTx6VpxQzV/2hYIed+2wGxAhn7puEEW96pKzWmiuiozlX5PfZZiIfnt4BFzTuscI9X
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022075727099003)(261102130727099003)(261026121527099003)(261026140227099003)(261009223027099003)(56012099006)(5023799004)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OHNZNFlLTjA4bWdSZ1UxaEVLa0VBQ3BYaHEzYUQrb3ZjeWtNRW9kdDJYeXdj?=
 =?utf-8?B?NWZEL0pvYjNWUFlXRC85Rk1ZU3JKYXdmMXVrSk1nUnB5d2JOMHdBenBYbnNL?=
 =?utf-8?B?aUpQcjVuT3JJeEF6UDFScm9WY0RLWWFWTU9zUllDaXRaV1ZuYk5NOE9sL0Ri?=
 =?utf-8?B?Z21tSXdRSklvSVdxcU1IU1k0T3NqNCsxcmdhNkdySlREbzdNTjRkOS9rbTZZ?=
 =?utf-8?B?VEt0L0ZJM0V4SFFUa0lwUVlYMGIxZTkrL3R3eW0weXYxRDdVUXpwckFGYURM?=
 =?utf-8?B?UWgzbk9LSUlONG5VQkFrM0hOckRKRmxYbHN4RllJaDhSWVFXMUV6SFZKQjlx?=
 =?utf-8?B?MzA4ekt2eE1qWHpjOVZRK1pyNE9LSGZEWUU2RFNCSDFvUmJQbkh0WmpVbkxu?=
 =?utf-8?B?UFgyNEV6L21WTkRSVmtobm9PV21XVGVLWW5mdldJUHoydjJiSjdwV3dsbS9i?=
 =?utf-8?B?Z1pKWTNDWHlvOVoyZUFMb1h0UkVWTnNqaTY5R01Ta1k0RFEwVytuc1ZCWnEv?=
 =?utf-8?B?bU5xbGJXZVFpd2NvQndKbDhySFdRRG0wOENNRDlxa3VoMnMwNEkxMzZFNitZ?=
 =?utf-8?B?NTZ1UmZ4RGNyRXBHSGpWY3JTOUhrRmRDb1FoaGtqQ2dmcUJTdEs0QTlqY0Vv?=
 =?utf-8?B?cGIreWRTWk9PTFpSdytVRTA4UVM0c3B0bG1BZWhHRXJ1cVh0b1lyY3FKS0Va?=
 =?utf-8?B?OG9OM2pvZWZCbUdrSGY3Mlh2ZjhHWVFoelBnMXpXTzNUYXFFa0pZcytFOG1Q?=
 =?utf-8?B?eHJKWkRwQmN2KzBrcnNTanI3Q2lPMkFLRU03ZjUvSUhMQXlXSUtIWnNKM2p6?=
 =?utf-8?B?amhwVWpvVnVCLzBPSTk4TzgvV29YcHErTUFObWdkU0tqVTgwejZVaTBMeW1o?=
 =?utf-8?B?OHJsSmQ1aWJNbkFxaTlKRW01a25meTJmdWJEMXVDUmxBZXNRWE5lSTdLOWFD?=
 =?utf-8?B?bFdsbHhDMHJIbmRaeCsxVHRZd1hseTM1RlpNYk1LMjdYT3lBRUI3MUZBZ1lt?=
 =?utf-8?B?VTNtODBiZ0U2WTE2Z0lNZmlDenBuanQrREtKRkVIOWk2YWxBUmtzbGV6a3Vs?=
 =?utf-8?B?cHpBT0JkNGFva1hkSW9TRUVCWkhDR0lPa05zczVOUG9Ba1ZMM3VudWlERkpy?=
 =?utf-8?B?Sy9oNTdEMW53TG5JQkk2TFNHQjBZdlM4cXFBNHdnSk5SSGpzam10RzdrUnpL?=
 =?utf-8?B?MzRMcC9rNWV5SnhDbnJTWUFKeDN2OG5vQjJ4ODduTFJ3YTFPMk1qYjFpZWl1?=
 =?utf-8?B?STd6Q056YUZyZDhmR2Y5RkgxZXlvNGhiRzAvN2JGNzF1NjFyd2dDS0dnQnF4?=
 =?utf-8?B?b0p4TDltbUZhd0haSjVJYXNJRWNQbHZhRytVMXFGZ1E4S2hZcjlvZFhCYVgv?=
 =?utf-8?B?KzJDV0Y4amV0a2wyMEttaWl2alRHNXhKeXRaY3NoS3hWZ1pLY1M2bDZLb2V3?=
 =?utf-8?B?eTF6eHBlNmpzd2UzcHRWTHNqdm9oSCttN3MxWU5HbFdFOVQ0SSs1dVZ4bG5o?=
 =?utf-8?B?Q2Zmd3FzMTRzVm9zY3Bkbk9FdEhERGV6blFkYmMzTkVFOEQ2Si9Xd0ZiR2kz?=
 =?utf-8?B?YXVneHNaODEvUmVLc0xaT2VFVEhoaXdFZzlodkhRbngrOFI2RnlNbFBMdDJ6?=
 =?utf-8?B?c25aQWR3bWwvSHk3MzMyeWY4U252M1ltRXdMdm1yeDVheU0xVVBUN0RKYXB5?=
 =?utf-8?B?cHBzQ3JPbzgwVWx3ZDZMMkRRd2RNeEJ5RWozR2VqeGVnRENGOTQ2U204NzFl?=
 =?utf-8?B?VjJlb3RpMnQ3ZnlWWXR4bEpRZnFud2tEdDZiVFlsWkg1aHdIUnVJcFJTWjlz?=
 =?utf-8?B?Q2Uzajg1YUN5MUg0YmdWVHZaNytLTG9mRzgwOVRqZlBCZUx1YmNwWTZYWkg5?=
 =?utf-8?B?VzJzOHEvUStKZUlRa0JIWHJ4b0E0TGV6OURBTGNaekhQMit5MzlaZUQrK3Bh?=
 =?utf-8?B?WXYwNkNpVnN3WkJWUE9aSFowT2JQZWNCM0xqTmVBWEk2TGVoNmNJSEZIcVFj?=
 =?utf-8?B?czhOaWZVQUJtNlByTXZFYUJDdC9QTVFTOGJma0NLYWloY1NvVDlKLzJRdFpW?=
 =?utf-8?B?WVlMd3RtNlJSa2pmVDE5dGRMVXg3MGR1UHBMZEJmcCtSZlBSeHM5SERhd1Iz?=
 =?utf-8?B?RzBKeFFjTzZ3RUVsTG9VYk9aRnNyWlhPK1UvRk40T3ZhanEyci9oc1BEdDB0?=
 =?utf-8?B?MDVxdVg4RkU0MFFwSm9pNkFsSCtCbzNod3lweWg1MzRmZWxxanBKSkxVQTN2?=
 =?utf-8?B?N0tST3B4YXhmZzZyaTJrdzVxN1FmbGIvMnBzai94d0lIYStQZndtSzlodmFD?=
 =?utf-8?B?MmZybWxoUGtHak50eTJ2aVpCMEhIMlA3QytJaEF0L2I3S0N2TmxEY0lpV2dJ?=
 =?utf-8?Q?H2j1ElAUhJyJ06QY=3D?=
X-Exchange-RoutingPolicyChecked: XS/mGhKxY8RSJRaShOcKbOCXaFfWF5rfUTVPnd2U8Q/iZOWYPKzz8FDOf2yKpnigBZw2xXh6e1NPXKfrCPAC55/GzgSkCjghYoP+l/ffYROE/egD4brY4aMife8/mIk5UkaV7vtJTUUsGVWeQNYd+OXykyrghhP2BzIuQ1qXmD7rwIHKbz9LoFVV9g99M8qzTd5Dpr1C5w7xD0D2wfVkXDDAtAdudZlxnCtQKBPywWdIGg1RQh+b/4m43gSmRv1wZqEc520rNjLpH4yH7ircEd5afe/uHc9t/kH5AM76bc4ut9ta+04WKh4Ljk4I4Gs/uMVmVr0r9kyFZmuWHRkNdg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ef08a31f-b850-4775-2309-08df5d8ab27f
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 04:43:59.3568
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9fHzTXN8SPGGdO+NrnHS2bLiVAXa95VZHizWJWAQNHzKe9fxHDg2v0yxPRSHpHsnd8RspyQ3z7KEk9KOVN8W+afkBF7T8jCoEEN2M2Zfj5A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6777
X-OriginatorOrg: intel.com


> This and the previous LLM review is largely unfiltered, can be wrong.
> PTAL.
> 
> Bypassing `mutex_trylock(&pf->vfs.table_lock)` / `devl_trylock(devlink)`
> via the lockless `ice_devlink_rate_tree_is_exported()` pre-check opens
> two correctness bugs:

thank you for reporting, I have confirmed that you are right.
Esp. the 1st problem would be worsening some cases.

Since the v1 of this series is net-positive, I have delayed replying
until confirmed (with both tests and local sashiko) that my v2 is better
https://lore.kernel.org/netdev/20261219043108.70389-1-przemyslaw.kitszel@intel.com/

this was already after hours for me, so didn't noticed the netdev
closing email :/, apologies

anyway, the v2 is almost the same in size/scope/code, just better :)

would be great if you could take it

> 
> 1. Race with first representor attach breaking DCB / devlink-rate mutual
>     exclusion: in `ice_eswitch_attach()`, `ice_eswitch_enable_switchdev()`
>     sets `pf->eswitch.is_running = true`, then `ice_repr_add_{vf,sf}()`
>     calls `register_netdev()` (acquiring and releasing RTNL), and then
>     runs sleeping AQ setup (`ice_drop_vf_tx_lldp`, `ice_eswitch_cfg_vsi`)
>     followed by `ice_repr_set_tx_topology()` while holding `devl_lock`
>     (and `table_lock` for VF) without RTNL.
> 
>     If a DCB call (`ice_dcbnl_setets()` or `ice_dcbnl_setapp()`) runs
>     after `register_netdev()` released RTNL and before
>     `ice_devlink_rate_init_tx_topology()` populates `rate_node`,
>     `ice_is_switchdev_running(pf)` is true,
>     `ice_devlink_rate_tree_is_exported()` returns false, and
>     `ice_tear_down_devlink_rate_tree()` returns 0 without ever trying
>     `devl_lock` (which the attach thread currently holds). If the attach
>     thread has already checked `ice_is_dcb_active(pf)` before
>     `ice_pf_dcb_cfg()` sets `ICE_FLAG_DCB_ENA` (or while
>     `ice_dcbnl_setapp()` is running `ice_aq_set_pfc_mode()`), both paths
>     proceed and the rate tree is exported on top of active multi-TC DCB.
> 
> 2. Skipped teardown during (and in SF-only setups, after) a reset: when
>     `pi->port_state != ICE_SCHED_PORT_STATE_READY`,
>     `ice_devlink_rate_tree_is_exported()` returns false even though
>     `devlink->rate_list` still holds the exported nodes and VF leaves, so
>     `ice_tear_down_devlink_rate_tree()` returns 0 and `ice_pf_dcb_cfg()`
>     enables DCB without tearing down the devlink rate tree.
> 

