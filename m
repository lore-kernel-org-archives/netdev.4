Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851397;
	b=ovDQvwuSNqWTcmIDIFc79t3HaLuoAm2BRJVh0w0pI+K1VaHu9whopxNhiU0YK8ZCq4oO
	 77PyH2CdIT4zXs5yVphLg8mxhZzMlIyt2e8IaiZ3eRPXoB3WwYiFLLN6yIZp3BnA/7YoC
	 WDccZDcg2G4hSGzA793yRHOME/+5yh9mJz/CDSADmHnAZhu4+kSDRmtqp/oMkle9NIMKA
	 RuuqHOW7E/atCXvxG4c580O7UluqOeltaqf3j+CC97UspE70NlJSd64Wjp3bC9RVrIm4z
	 VlpmP+3sxyWn+4S50pFWeuJLmdioZMpchR3rylT4/QRtjVToCwItQL3NsU80rUyn6Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851397;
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
	bh=pAfizZFyljed0WA2Imh2Crkn7IHVgfTCwC46mfSGESA=;
	b=W0HL7IT4l7bnwPbel1z+2xP0SxRbQ6d8UOtEJYUUiWHSRR3IEZQ1GBmGzTQIVmnmbev0
	 GwoUTphz1FbE1NPMX6ycBhVtGBoOIGnp+0buZWKfQeuHwOTT+9qtccCYkVM/bQvxRW30U
	 sYwStd2s+dH7ovLbdACrUga0cRLiQ9eZ7cpli4omWeiAz81TeQ/6K70Q5wsSOl5aYsTqD
	 P/5wDsuT9IINEVS5dbJsfYqQuwBT3RiWBfW2AP4HIjkjbs7NOeS1rzk/S6pN0hez4VetL
	 QSdS6HXrIirH9u5Vd6fir8O+HMD8X1JhMlVWw18sq32QT4AMi5GZpcM0djcm3QW//zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P2YpREAA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31066606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 21:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31066606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P2YpREAA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796851397; x=1828387397;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=pAfizZFyljed0WA2Imh2Crkn7IHVgfTCwC46mfSGESA=;
  b=P2YpREAAEd57hQ/FYz/7UuI9Rco/RLTXONSIE6MTCuQ+inT+6itYrbdo
   HO2LIz4yVtYd4/jI2Q3G9l+TXXSSsqY8LzkBP5rVqawaTqcR2dQbmE0Tj
   wp4amkGW0nyOmJr/9nQLqEbXLlLtfvyvpTYSww3BUVEgnVFIX6dvYlj6E
   Wm39bngctTpdzMzjcGjl6Ck+P3/JPRDU/fET3GsSr0hBSv2ruDwRMPXaM
   MY4WNk4xtY7gnBwmTzY+45XSUeRMKnW5uBi0+QVzjGry0hsa71iOa7527
   hzlHYYMWEjTm1ipWDqq5EDmIgUnlc5J/BTRreQaI1mGLYhfuz/+LHbzYt
   Q==;
X-CSE-ConnectionGUID: 0d+PZrR2TMOvoSPvjScXNg==
X-CSE-MsgGUID: hi2wzPyXTE6zVhE1/ujRNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5914713"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5914713"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 13:23:16 -0800
X-CSE-ConnectionGUID: yrk/n/85Q4CPUcm1jKo2vg==
X-CSE-MsgGUID: 2uLya3YoR1G6ik0f3qXIZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15173148"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 13:23:15 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:23:15 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 13:23:15 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.14) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:23:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tswM6utfogWm/diZcIxQ8PIcGbV820rMAVZDctmYGXzuQgs3rNaA06XZCC/ccl8Cvk7c0mz7OHsWKw/qOxJ1NAm8TGjMws/wp8vbVi/voVnG4HNS2XxcRe2piBiAoG2iP2O+SMTxumPPqDWdAR7yscs5ZPaZadHWzqwag/Qj6n+MG3OBZ8NEfO1mtNfFouEdZdb3njgsoQ2j75V5BGVWETaN95RVb8V8pyEzMLyYlPWMx2w8H0wrUedT+B9tRWhBFnD+wtEdzCQRsVT6xsTKgDCKxnsjyixacXp1ZwlQz9LQE4bGxU4pKKKlFV+K4j5Qtas4nAVHwBiG3PFKmxPA8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pAfizZFyljed0WA2Imh2Crkn7IHVgfTCwC46mfSGESA=;
 b=WIraBm6DOgt7+M1zrvUclR9W1a0SPqZoBbQN0T1J8ZvJCuv6yojSit2ejFrlQ00EVceI4k00a3WG8V6k1EpWlT5jvmcF8P4xzGtiJnMl+46vURY1NZ2pJovkFmm6d4uSRnNnf65DfcBMYARVVjNvqRNNBdKPueGpQI2YKp7EiLCHQThWpZg6P7iLNbqcGXIB7rDfKy3IYov3UQtJmqkYz2OKr/Gjm6k2jX4gX7qsAt/cwOJAItccjU7hyWtnvgWZl0UPT2CogU1m+wm8l0LPR3vbJ2FY64J7ed8PIVLS51kq1uYA14eMriyBNtGdM1/V6LaRKqM6PY6cDSsyeNmCcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH7PR11MB7962.namprd11.prod.outlook.com (2603:10b6:510:245::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:23:05 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:23:05 +0000
Message-ID: <6d250ff5-4144-402c-a1cc-88f62c6c1117@intel.com>
Date: Wed, 9 Dec 2026 13:23:02 -0800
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
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <364202e0-0619-401b-8192-b77942e57164@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0130.namprd03.prod.outlook.com
 (2603:10b6:303:8c::15) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|PH7PR11MB7962:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b843cf4-5356-46b3-fded-08df563a9d11
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: rVa+CVuSJP71NI+m/X41x+ER9sQ4BStuuYktWj8H7BU64Ov9Gkt9YkF+H6qH+M9Awx/CgIbq7wsPXy3VBIfcOBvsiUhJ/NuUEe44QFp1Cbcdu8sqnsDZ2sz0eVz05KQZV43VaCrkYEDpwYzGsKkVgiSXojiD6ZQdjIk+ewBFfVjV37F+AvRBcjY6jUColsnslLWE4gUCJHHlsUqrX7FFEmkGCu+q2hstQIMwdNRxvP6Z80pKtYOBKbbPnQI0cg2CrKe5PItzd9CZVTvmZs1SjMXkh5rsIQZ2cYx/6UdnVQZYzU1b6RWnJ++S9NiyPBo0TtX6ALUtErgdcjKGUBKEru6bfFR4O57nzp7wlIQbxOh/TKz1KiqtH7aKOzclBx9/yJoojrcJ+frY8A6OAT/oGaDD8Xd8mDZxNar90jDkkumDEx+L2LG1J9H6OILck0worDvvreBhu0025G4yCfvMNovt0TG+6lytUYWFJSR/hlrl9aE/Z5UdHPwH5uADzEc3NuoUD7oTcXlJ2G147TGRTjlYiD3zfc9XyZFt4nBDtSdRJose9midiMKa3ijciIJmNHHeMHHk8mi4+b/VqeWmO6h7yTR+xmxmf1CL/unBkldc6vsEuE9m8929h1rdum2P
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YWVFcWdybVRtZzE0Tlp3STc3YjNzY1JyVmxaTmtwT2F1QkR5Tm5QcnV4ZlBp?=
 =?utf-8?B?a0c5K1lvN1FKbDlMcGk1WFhnNHBDb0tvRFE5bGhaMGVrd21xMU1kdFZMNCs3?=
 =?utf-8?B?RHpPeWdKblVXK2pxNnZsWlpVWDFBMFIzS01sdGN6UDZ1R1p1TEU1RzIxS25p?=
 =?utf-8?B?Z1VlUXBKdSsxVFlsbzI3QUl1OHJDNE1nck9KY3l1YnkzdFdVcmhNbEVFeHF5?=
 =?utf-8?B?V3ZZcWtLYUF2QUp4SjdHdTNKYVJBTTBPNllVYkhTVHkzSHY4YnRqQ1U2WHpE?=
 =?utf-8?B?QVZEQ2plaksrSTM0SlF3RXFwck1MVkVObVdnMWdteW5yaTFzdFBLZTBIUi84?=
 =?utf-8?B?SFpzZ1ZmY0VxWmhUbnArMjRad3Z5RGhlMDh5UWlpT3BQSmF5SXpaVmVRclQr?=
 =?utf-8?B?QUwrcjZFaEM1UEp2TlkyOThFZG9uSHBqa09BaURZSTJlLzZoVno2QVVUSHpl?=
 =?utf-8?B?N0pxZWFwUTNzanJMQTJtRWsvSHQ4WXJzajgvVFp3WENidkFVdUpMR3VHOGhT?=
 =?utf-8?B?bmdXT3VscHpCcEw5SVFHZFkybUlvcVBTZTd6eXJjSnVtSVI2S1N5SUUvVjA3?=
 =?utf-8?B?VkdpQm1sbjdsZlNibjRxcHVTeExsaXVNMVdLMmFXY1RMK1ZsTzA2ejhibHJC?=
 =?utf-8?B?cUlyN2VDVkIvVHg0RWhkTmFTYi9hczliWSt2OTVxZCtQUzJvWHFrZEhRQ3pP?=
 =?utf-8?B?VE5DTmJydWpObE10a1dlVkt2SjlwSWZ0RG4rS3BtenJUZE9qTTFSRnBUWWFW?=
 =?utf-8?B?akdiNW5WU2hocHBxTUJteE1mMVhweUtLeXh0aWRPSGMzbUZqRzFoS1NvbjNh?=
 =?utf-8?B?Y09qRjFsb1dwZHRvUktyWVhjZjQreGhTaWREajV0V0JRSXlDZjVGZFFFdVRu?=
 =?utf-8?B?RndVVndvZDU2dW1VLzBmcHhicFluZkJ3U3JRTkFpTVVtZXVTdUp6YXkxeE1n?=
 =?utf-8?B?dUJTdC94Yk11VGovaDhxQTl6WWxmVlNBdTRnc3diWEgzNEZEd1hZai9oU3p0?=
 =?utf-8?B?aFRBWE02NDZOb2hLNHlyQ1JtQzFqMVF6TXNiUmZWUFBtdDVqTFM4UlpJdW5F?=
 =?utf-8?B?eG1ZalpUak5vbFQ5MkJubVNETzkwYVd0Q3kraThxOG5raFhvRi9CS2FJd25o?=
 =?utf-8?B?TDArVFVlTXVoUG9vWWllWVF0ZWtreThhYTFJYWhtUFk1a01QVTB1cXRpYnZp?=
 =?utf-8?B?YXVuQ1BDRlFFdWRkb29Mc0QrRmZCMmdBbFg4dVFYOFd3MnRYWE1obk1FY1VW?=
 =?utf-8?B?ckxENjNBWHVOWllzcExaSWRuV2xnWDZiQ2ZxRENId0ttUldWR1c2RHFGNklW?=
 =?utf-8?B?SlV5YklPdTM2Y0JVMkdwRExFdHhTbDhOL2hKZ0pXYlNUNWwrRnh2WHN2VDdr?=
 =?utf-8?B?WDNoNTRSNXQ5RUVRYzNkeGNtRWZkQjJIRm5YQ29YMTFWR2hmQ21pVUhNZGNV?=
 =?utf-8?B?SWFEcGtHa0k2Q3ZYcHE4dU15UXU1VjREU0MrR2hON0IycVNIOWFPTEx6MWNq?=
 =?utf-8?B?WG5NWGIyUFEwS0pjQjlPSXF3UXgzOXR1MUZjRkt1R1kzZ0I2LzdoWU43QkN1?=
 =?utf-8?B?QTEzalVnKzZoUDhOVitmZjNFblBRNG1qTnU5RkZqdnlFM1JhZlhiSFNIK3I4?=
 =?utf-8?B?YkhVMUNxTXhhdTZIOE4wemV0UVhqSVhRdjFVc2VkblhBYUNTTjR5Q1RGMnJx?=
 =?utf-8?B?a1NkM2dKazZxdzlLSWNmdnFtTTNqbStnZW9xRHltNlJSTFA4dFIwVEk4RlBo?=
 =?utf-8?B?WTdhRXJadFFSR29LVVJqZGJ5Y3U0WTNkRVQxNHpGSXpWRGQ1bEVGb2FGTmJ4?=
 =?utf-8?B?TTlxTDBjY2hFSk1qSmxYcTkrMXdSbmZ6ZHlsRHdzR0t5S00wVisveG96b3l6?=
 =?utf-8?B?SjZrV25QWm9hQmJOeVN6akQ1SHBuOWNTSEplazN4a3p0M2ZNdURXRCttVmZr?=
 =?utf-8?B?VWdFalBqSFZYck5qSVcrRGRWM1VHTVJQMW1ONGVrdTRyVXloOFVITjhxSHRD?=
 =?utf-8?B?ZkMrUFpMVkRSTkNvcUJnWkJ1UXpZZERrM3A1YkJoTXBpVkludkZKRXloUFFT?=
 =?utf-8?B?S1lYZ3F2a1RzZHlpcTluNy81ejFGVFBQYnZ0RnA5U2dlblFlSXRpWUVvck1Z?=
 =?utf-8?B?OEg1K2NxNSt6M1JUa0Y5UzNQNmNEeHVMNDQ3MTFtbE9MKzdlV0lhK096VVlm?=
 =?utf-8?B?NEs1d2N6cTNSazAyUzFHRFpnYnE5b1kwYlVEUW4zNUhhRTI0eS9HNytiUXFS?=
 =?utf-8?B?L21lMnR3L21GR3JvREEwTG9TYTR5WTVWakwvTFlPVnNxb0dwUDU3Qlp5TVYw?=
 =?utf-8?B?NGpjNWpFQTF2Y2tLQlFEL0dvTEV6SjhDbVRHN3RBdHlQeVVoa3FZVmtEMWJk?=
 =?utf-8?Q?YRId2lC0UNZRvqZE=3D?=
X-Exchange-RoutingPolicyChecked: gLcxhie1rSkPbf/xsYzQ7Hd1wQ9sSWvpZ0IwdTzMIDR+uJx0y9JBobDr55+TGJrYgOnMU+hlT0MITsrqz+qF2b771Gptc6YlnQBQVqamrfGnMNHxdeOgWcCjugIaLyCS37Jtyl5KBT7HjlvYwrosd0e4PAZNHW14HV77dfLuVTRsl+ap6EbJdrytSp5vDvHbOn2zr91sr9lbhh8hDi0FX7esBepGQzaO/3PtzJqVsz8hbX71wrT6UCcbGpBcT6hxs46JmxURU+aGeP0tkCGH0Ven0Lipy3Mr/L78n5+wj6S9a7MiXBD5RRnqiw26tZ/ulIIeCiFhf294AncPinNIJw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b843cf4-5356-46b3-fded-08df563a9d11
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:23:05.5225
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J15ar396k/MpxGXnHiSVMhSNWPlpJfxKykIxFKf++MRIXCRACesvA7SEONb7amb1wHd4zCc3iJ+7uik5XC9gMcUeRisyeLAPOjrns8Ck3lQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7962
X-OriginatorOrg: intel.com



On 12/9/2026 4:12 AM, Paolo Abeni wrote:
> On 12/3/26 01:22, Tony Nguyen wrote:
>> Arkadiusz Kubalewski adds support for an unmanaged DPLL interface on
>> E830 devices. Enabling users to check the DPLL lock status and obtain
>> relevant configuration information through the DPLL netlink, even though
>> the physical DPLL settings are hard coded within the hardware.
>>
>> Petr Oros improves generic DPLL pin descriptions using firmware provided
>> classifications to assign unique, correctly typed labels.
>>
>> Dave Ertman corrects the driver's reporting of maximum traffic classes
>> when it is 8.
>>
>> Marcin Szycik reduces an excessive memory allocation to a smaller one.
>>
>> The following are changes since commit 
>> c63b67b946fcd4efb24439f70ee081dfa485dc40:
>>    tools: ynl: reject missing regen path argument
>> and are available in the git repository at:
>>    git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue 100GbE
> Could you please comment on the sashiko feedback?

Arek responded to patches 1 [1] and 2 [2]. We'll need to make changes to 
patch 1 but patch 2 should be ok to take.

For patch 3, the comments are low but we sent it to net-next since this 
was found during our own development and we have not had any issues 
reported in the ~8 years that it's been there so it didn't seem like 
something that warranted net.

Would you take patches 2-4 and we'll send the updated patch 1 at a later 
time?

Thanks,
Tony

[1] 
https://lore.kernel.org/netdev/MW4PR11MB69844220AEB8AF3BF31D74D39B552@MW4PR11MB6984.namprd11.prod.outlook.com/
[2] 
https://lore.kernel.org/netdev/MW4PR11MB698421D7DF5164D3CDBE8AAF9B552@MW4PR11MB6984.namprd11.prod.outlook.com/

> /P

