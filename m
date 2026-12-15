Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369401;
	b=P4qZ8d0xQrb944/zQRerk1ZX5UrG3PWsmCQZ21aNZvkGDnoE3NWSr/Pbq/NDuOdZGgvN
	 8CqEp41K3PBRhS0+6WuT/e7ZldqWmfAeZUJlESxaWevCecpjcPeRe/cnkVYlEDLLL592r
	 UISxnXPGwEwrDYuaVRpWWS693kQDw1WyzJFTPlG46tbhBf1sO+QWKFy4sS+IkDbDspnSy
	 6Wig1Ri2e9DZBfGXOG0DCZT0oqFv2vqRlGRVQSwF9hxXrckLnkUmG6LhHGp02lGcybn5w
	 XdSJR3EDD8UImduYsQw7XTiKaEu8u8GkmdCk/IpOFJFC221w5VW1TLPyTh+DLhEGTbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369401;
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
	bh=I+3nkCGM2WjGZbQKA/xT1ByOzy6smHOA9Yl5J0qIYHs=;
	b=yyxeqp0kmew6RUfD2oNSknYeYUtVO9guOiY3dN/ngy8c3BbFQ8/N02omxlM2iuqdwdmn
	 KhRqD06bAb0i6U202GgHJQNm67bb3Y6ZnHWIeEBQEf0Q2kZ39xQF0irY5X1snv8DceRwu
	 jdc/QG25b+jMCCbvKoJXz9MXmYrhnhXmnMBD90bCuFYhZGkxPqOYcppHT0TtUIEzBRgDb
	 JUKRLm2fdQPMgdGT0ZfASsex+yDcLtAI+QlQW/JUyBwTrFxv/TflJJqNK5IboNVbonH4o
	 A5CrLaE5vNhMJPOi3PmqcYcEsjSzOuu1KDua0OdGnVSF2dYRwxna2mgAhJSizFurZKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mocTnMQ5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AABF606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AABF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mocTnMQ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797369401; x=1828905401;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=I+3nkCGM2WjGZbQKA/xT1ByOzy6smHOA9Yl5J0qIYHs=;
  b=mocTnMQ5LBIC9rKt0UXT2pqnNF9cfxw7rDMVrf5absndkZmPoj0vstMz
   uWJICW/pahUDeFV/DEIkQAxktAtJ06IqSSQv+pyujpjV5OkrTYYDxr1mY
   y1pQ0za4Ohpp7WTV+whRU8KwubH4EVlVLopgGJoC+psqdVJHjwii4EDRH
   5TafSMQa8RjNgqytrvyVSEE1QCWrYLXfmZO06DNFoAz4+I+i+Fxfn74HJ
   BQnnHzZJXHUHadO25cYYeXOkyeMyGE8uH1QjxY0VsOz4N5y5DEOjyQ8Sd
   +/XMLAxnZ0eHB4N4JtS0NLPEgF4pU5k6wwWEwJqShpjvofs5wed17W6KP
   g==;
X-CSE-ConnectionGUID: EpJGiGyKQ86atya5LQ8m0w==
X-CSE-MsgGUID: 1CbLPnjdRieaxys9OSlMOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6365336"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6365336"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 13:16:40 -0800
X-CSE-ConnectionGUID: T7dQkMorQ/yYcIwfUuTivw==
X-CSE-MsgGUID: bBkzG6OvRGWgc/kfzlvh5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="18768573"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 13:16:39 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:16:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:16:38 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.12) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:16:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rfIQD2Ot0aAPQ1UUDCslhM54kKC3YOs9q1wfrdTlQoISvRphHlipRCwJdGzhBQVeVN68Fyr6m4+88Tkn2NTbVsHQesbNhwGNRoW7dvL/WvfNplyRAq0RKKQDfKlSSg1+Gf0x+op+Id+UKq4MZ/nOQuZfE5Wg1apEjHNH58k+oYDtmBBbo/iaRrQRzy87K/8cf0rOJ9Dq0NKckjBKLQwYmOU5ICl40LpcaQ0/Rq2NoFK+sHJ1583vSPZoqHoUQOO9MvtNP/FlwelpgYlyNeZt/paIFBiYwJ/O2Pl7FyWpvoOMXV7mw7AdDmRtMYAYrP9Th2m72sRkw6H1aYsqD8c0hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I+3nkCGM2WjGZbQKA/xT1ByOzy6smHOA9Yl5J0qIYHs=;
 b=rYK5Agt3MSgmhhB9aG/KO8+UIjcxHuA9+JC8rdt8LThDUyzJKQsL/4B+gNQBHqc9o0BXIZ2Ypn0ux4yfGL8PnfFS+cm9+0RHX6E38RZmnHbTNNAOjE/rDn5MwkXDTeNGTzKa9I4cxPDERdOUZsMYWr45SQ9ZYNGdOUCnPWFj/zRMKDuH1VUV140klqy8mZvFCY4yMgh8JqA5frg11NDmRUGL4CTJZpah9/yTQHQ5wpQoNUwI7VMwBO6osClaz+xkIsthxAqSwdjKV0s2VdyrfXkPLcLHu5C+/JhQGKJcs7SltN71+yZBlWhmGXcNmg+Dee942DvbbV0mATJyPmrA3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by BN9PR11MB5260.namprd11.prod.outlook.com (2603:10b6:408:135::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 21:16:27 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 21:16:27 +0000
Message-ID: <cd68bab4-abe5-4395-ab2c-cddf1fa31e61@intel.com>
Date: Tue, 15 Dec 2026 22:16:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v8 10/15] iavf: use new opcodes to request more
 than 16 queues
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <anthony.l.nguyen@intel.com>,
	<aleksandr.loktionov@intel.com>, <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>,
	<jiri@resnulli.us>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>,
	<jedrzej.jagielski@intel.com>, <anzaki@gmail.com>, <brett.creeley@amd.com>,
	<poros@redhat.com>, <donald.hunter@gmail.com>, <cratiu@nvidia.com>
References: <20261211215053.87951-11-przemyslaw.kitszel@intel.com>
 <179712486404.3136.6993462106348321195@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179712486404.3136.6993462106348321195@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2P250CA0017.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:231::22) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|BN9PR11MB5260:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b1dd924-4c3c-4fa6-d93d-08df5af0ae23
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261021135927099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|6133799003|4143699003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: IHmvXYp0II3jt8u/JhGwUN6pdwyhHD+oIno4JSEyGfv7JlgliZyO6hvi+iJkSF1vDN3TSvCti+c/OKqequ9ocWNIPfrottjjsXXzGAFQQ9FQ2Bf5fXWOWIleTC1rcVE07ij3le7HCSWGRhy46rSfPPaUVXTqfbovBxjfzokBGZPsj5pvvG92UMJ2p7S5WqIk4pDQFaMkT3Z2lydP4/PgZy7MZQTqZoZCp8hJFQjE0zuc5WciMjXVo5WCUI8SrvVn+Yn6+sKrcRS8h7pBUFEdZj2DoyHo0l+ncBMM0uNGCMLUFkGWpNEvDYwOT+lwPbxf2p82f5aI3NVYSNFSFag1GeFGF8+CShnixj9meJTTzcyXQ8ueAeOKDqiyjIw9/FkonlOEIkrhGQJuH2AXDJmfbIaYlEMQ7hQwhqzPYDuJeMzNnYrctMpi8mTf6JiIdbbmMxU+MDdjTe9gcNwAfXWfic99wOowNe4L0i/5VWl9n6H03g4E0V6VJS1zNtNVUOc8ef0XU8MeEJYdk/2YLV0mHB1Ng61eJYylHGSASxJP90PZdKyim4bJVA5XQ/JFgXWVfy4tWTVuurcRc+B0HZifZWEr1EYIohIkUTMqxS2fHI2HsmBEcJTx0I9QIFRW8ShppikUzAXCFLueUbrXHExdis99gQilXgTdSp4i1h16By0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(6133799003)(4143699003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RkpzdFprUVlQTFhadWRjSFg5b2JabEc4a1dZRDQ3SHJUcGZERG04MU1JS3hK?=
 =?utf-8?B?WDZ6OC9FOVBsSUJpSFpCNVFBd0hCVlpmU0dEVlk1MFc0eHVXUXRFZ2N6d2lO?=
 =?utf-8?B?UUQvbGNBZ3E1RStqN2g2aXB3SmxMaUdScWJldksrdHhtMlI4Vk5kMjlVckJO?=
 =?utf-8?B?U25nam9yT3YwQWZrK2RkS3ZhWTFyVmdtRTMzZnNlSlNKcGgrVExQNVV0R2Vp?=
 =?utf-8?B?OWluV25aTnQxcE0wSzk0dzQxWDRScXgxMnRESW90TnU1UHFGaEkyN25aS1lQ?=
 =?utf-8?B?SmdrYUpkMm5YV3J3eDY1SE54bWE0eHFURmlHWGREN1B4UXFtaGdrVUNvYS8x?=
 =?utf-8?B?T2FrRXdkbDJPaUFQWWd5c0xpNW45cVZXdzhDOU8vK3JIQ2R6OHN2WlpibHl1?=
 =?utf-8?B?Mm5xbjZoRVFjeTc0UzNIR1lDeEI0Z0M5Z3JydkFjazZGaXp1anVPTFFPQUFs?=
 =?utf-8?B?ZmpmNlQ0VER4TkRFNEJBbjFlM3V2bzM4V3hEY3dyNDJrNVVnL2J1MndyRVQ1?=
 =?utf-8?B?Z3JDWWNBdjI4cGtsN1BhQTh1emhma3ZnVUtsdHduK2dLUHYwdHBVN0lGU0JO?=
 =?utf-8?B?cFZHcW5JZHcxQXBCdTYzUnBzZUxtT2htTzd2NXVQU3NtaUNFSHZtRkVKKzln?=
 =?utf-8?B?TU9mZy94c2IrQlJ0YjFuMTNoL2RBeFVqN3U0T2YwbTgyODRXM2Z3elZ0TkQ2?=
 =?utf-8?B?SkJqLzJzZzVaRHgxaEJrbFZrMEo3azBzYzhlR3Jpdy85WWRoeGU4WTUzcVAv?=
 =?utf-8?B?SHM2Q3BwaThSS05uaFNYNU5nM0VIVjlTTnhpWHBNNTErN0NkS050c3B1aTVK?=
 =?utf-8?B?ZkV5WnpVbGRwTjhzUUhSd2M5UTRYaFRYNHh1UmVKemU0ZTJVSnhxamFBRzRE?=
 =?utf-8?B?WkNhRzRVM2FpbzJqTm4rYzMvOHVhOE8rQ2NtcVR5bytHZkNuUzBwckJ2Snc0?=
 =?utf-8?B?T1RaYkU0ZUdEOWI4b3JUK0t3MnRtcGxreGxmK25laG5SRnZiWmdoU1phaC9n?=
 =?utf-8?B?RnJNdDBMZHEzd0orRVlWRUVyNmlwNjNZY3M4eHlMbkNkSnpTT1dvaWdhc0Mz?=
 =?utf-8?B?aVAxblhLUUp2WkpHbDRLaDhZcnhoQSsrRTVrY0ZlWFVkbTA0RCs0QVFNV2o2?=
 =?utf-8?B?alpNSW02RlF3aU80MnQ5SHhRcEtJemROVGNGYjl2OXkyOW9RWnI2L09kQmg4?=
 =?utf-8?B?U2h4Qmd2U3dvVXh4OUtVYmVuTEFuMFIvL1FvT3RodFJlVHpvVkcwZUVjdy94?=
 =?utf-8?B?SFQvV3d6NkdDa1JnOGFRL3hPWXJyaHFWalBEb1JDcml5aWNhNEdvOGkrdUpi?=
 =?utf-8?B?UkxnZzJSOVlScVpUUE5neElOVm9xS3IzZjdmVGg4SnI1UWVoUExmSDlOY0M0?=
 =?utf-8?B?UVFMYzliWndTa29BazFJelRCWGhVS3Z6SWFrVFJWNlgxQ2FWRXFYdlFJN2Vn?=
 =?utf-8?B?V090R0VNUTV0SFltYllYSWZTUERnT2J0SnFRcXBiMFhrdkZ1ZHk0cytNQW5P?=
 =?utf-8?B?WFZNb0lyRXpaNlQ1RFgvYmhacVg1eUNvbDdjbWVlK2NZdHl3c2k1elo4Q05F?=
 =?utf-8?B?MCtLZ0xzL3pTbU5XMkhBSmlLclFtQXVxNkY1L29oUDdQdEFaK1Y4Zm5lOHZt?=
 =?utf-8?B?eVNFOU5lalM3NjllWHM2R0dFakdZWndNNHJ5TEx2U3dZRDZkN2lDcTNndTlV?=
 =?utf-8?B?eHB2bFZudlFyMElTaXp5UGRJb3Ixc0ZYbnFnME5abm8wdGtHdUljT2IrTjFN?=
 =?utf-8?B?SEtNUDJtWFlwN253aGV3Sk05ZnIyN3pyWkxqUUZreW8yN29BU0NwSHNKZ1RW?=
 =?utf-8?B?d2VDbVV5UHliT0xjd0YvTnJ3V3dMdDZaZGlkR3FSTUNOZGpJbVB4QTI4bnQz?=
 =?utf-8?B?SVQ1T1hmLzVZNTZ1NEFVRVVxUDlySjg5WGNUNGswU3ZWQTlGRVE3MWtzZ2Yr?=
 =?utf-8?B?QWdadFBHRzhjVXhjbWw0S1kvK1VLeWZXTVhxenhZSmlhQ2pCNkdFZlNpcnBK?=
 =?utf-8?B?MTIzU2krL2VvNHgwTXNOWEVFS0RNUUd2c3gvb05ZT3pwRndiOGVjR1dJU0w3?=
 =?utf-8?B?R2NTTXhjd2oxeDgzTTRwc2w1RGsyMDVLQnVGL2U2eFVWNmI1NnhxUXB6bHlS?=
 =?utf-8?B?QzB2OFpYZ2c1bHBYUkJDazJvUU9HVThyaFlCT3RYck43NWp3ZkFpdUd5THpz?=
 =?utf-8?B?SHk5Q2tBL1E2dWlsbGYveXI3QS96THBYckd5dVlhcERVNUt5Z1dSTHVxcDg4?=
 =?utf-8?B?T0srYkhoR2RSa1lLY1FSWHkwZ2dxbElZUTJiQnRtaEtLZXRkeWFwTjJTRDNU?=
 =?utf-8?B?cWVudmFrUjI2eFV6R1hPS2RHejc2NnFSMGowR1p1eHovU3V4aUhCR1RneWlz?=
 =?utf-8?Q?j08+evp1C/rpVQFA=3D?=
X-Exchange-RoutingPolicyChecked: kAhZWCSZPKu4pMk3RSm5Si8rQsdo2pjFcycAikKG0LgECy15cWefDG6u4trSGA/HEOrOEssYARrgu2DUcyqBWNuhxt3pAyU1sx67bsHeD2Vzf4g19/pkiiEg/7lOw84dgjc967wgiLz9O/+i/Z83YPMiXaOYmwkYD3yGfSxPlmGpJxmn5TxSavOTlLDB96WMTqX4IkEAVtgY7K9UEhLuRnoPkDqMnOCxVMRsGrg//XTgVoDbV4gYVRZCpsRJHTcS9n2vtluL/ANgY/1pAiIhdC8I9kNBpP6hic+FJPn9KBj3sOR5PRP2MW6LFr7fZJPr9guyZqJ6cyJAUCq/1fPFEQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b1dd924-4c3c-4fa6-d93d-08df5af0ae23
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:16:27.3916
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qz92+eGkU2sCdOcHbxacAYp9MFSoR7vlVCgEUY8V9j5j7K+GfVH7E5LDjCqv+JVetXZHu0QaJFS6MFr4hMM/qeKHuxb7OaCfv/mc+hRlO8g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR11MB5260
X-OriginatorOrg: intel.com

summary: two minor fixes sneaked into a "feature commit",
a few hairy corner cases done not the purist optimal way
(I guess touching it would only open yet another can of worms), but w/o
any serious behavior observed even then
one excessive allocation (bigger size of "pre-existing" array ;), but
still counted in KBs.

Pretty please ignore.

On 12/13/26 2:21 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 12 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 7 · Low: 5
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In LARGE mode, the init-time queue request has no limit on how
>    often it repeats when a PF reset leaves fewer queues than requested.

Corner case: with ice as the PF, every round needs the free range
seen at the request to be gone by the VF rebuild, or an allocation
or AQ failure. The first rebuild that succeeds, or the first denial,
ends it. I don't think it is worth limiting.

> - [Medium] When the region width changes, the
>    VIRTCHNL_OP_GET_MAX_RSS_QREGION case in iavf_virtchnl_completion()…

Not reachable with in-tree PFs: only ice grants LARGE_NUM_QPAIRS, and
ice never grants RSS_AQ, so this goes the RSS_PF way, which just sets
aq_required flags.

> - [Medium] iavf_close() copies adapter->aq_required into aq_to_restore,
>    masks aq_required down to IAVF_FLAG_AQ_GET_CONFIG, and calls…

Right, it needs several admin operations in a short window: an
ethtool -L, ip link down, and another ethtool -L within the up to
500 ms that iavf_close() waits for the PF. A request reverted in that
window is then sent anyway, or the same count is requested twice,
with an extra VF reset. Either way the VF ends up with one of the
requested counts, the PF agrees on it, and ethtool -l reports it;
nothing else goes wrong.

Masking it out of aq_to_restore alone would drop a request queued
just before the close.

> - [Medium] VIRTCHNL_OP_MAP_QUEUE_VECTOR is sent in several chunks, one
>    per watchdog run, from iavf_map_queue_vector().

(same as in 07/15)
pre existing issue, prior to the series NACK from PF was only logged,
now at least user would be more likely to see that there are no queues

recovery in both (prior and w/series) cases is the same - a reset

> - [Medium] iavf: incomplete in-flight queue request check in
>    iavf_set_channels()

cosmetic corner case
when admin ethtool -L's really fast sometimes going back and forth to
the same value could short-circut, but at the end the proper value will
be observed (after possible one more reset that needed (from the prev
short circuit, so in total the same))

> - [Medium] iavf: high-order kzalloc_objs() for rings and q_vectors with
>    256 queues

would make sense to change to kvzalloc_objs(), would be nice to be done
as follow up // two order-5 allocations (2 x 80 KiB) at 256 queues

> - [Medium] iavf: queued queue request runs after ADq enable in
>    iavf_process_aq_command()

true, but this requires admin to both use ADQ and race such use with
other commands, for me this is not really a scenario I want to support
OTOH, I'm pulling triggers inside Intel to EOL upstream ADQ :)

> - [Low] The commit message leaves out several user-visible changes that
>    apply when VIRTCHNL_VF_LARGE_NUM_QPAIRS is negotiated.
> - [Low] iavf_reset_step() now clears IAVF_FLAG_REINIT_MSIX_NEEDED after
>    every successful reset, not only inside the `if (running)` branch.

yes, a fixes in a feature-commit, but the problem was not really
reported w/o series, and with bigger VFs it is more likely to occur

> - [Low] The new virtchnl.h ABI comment defines the RSS queue region as
>    2^qregion_width and does not reserve 0, so qregion_width == 0 is a…

nitpick aobut 0 not being explicitly disallowed in the protocol...

> - [Low] In LARGE mode, iavf_get_rx_ring_count() returns
>    min(num_active_queues, BIT(qregion_width)) rather than the number of…

Intended. The ethtool core uses this count for the RSS indirection
table: it checks ethtool -X entries against it, and spreads the
default table over it. With num_active_queues the default table would
point past the RSS region, and iavf_set_rxfh() would reject it. Ntuple
filters don't go through the LUT, so they can still use any active
queue.

> - [Low] The comment on iavf_init_send_max_rss_qregion() says the function
>    'Must clear IAVF_EXTENDED_CAP_RECV_RSS_QREGION if the message is not…

Comment only, the code is as intended, and the same as in
iavf_init_send_offload_vlan_v2_caps() and the RXDID and PTP steps.

> 
> Pre-existing issues:
> - [High] This bug was not introduced by this patch, but the new V2 path
>    inherits it.

DISABLE_QUEUES(_V2) completion ignoring v_retval: pre-existing, the
legacy path behaves the same, and the ice handler of the legacy
opcode is also Tx first. Separate fix.

> 
> --
