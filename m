Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840132;
	b=QEUhS1zVgDSIl+nnLXxShYR0uvfKZPgzKb0SzCGdAxRpQRY0FgHjE7njLYblEmailWOI
	 r7HsRl39mVfSGuIjgu90u7+eVGzzS02hHMd3oUlur5H8XBdn3hhWwhwirHhNDZVfi2pCd
	 1XFSwwuqym9EvN6Rnfywss4bOfd/O3toGq5eX08kywY9e02MNUAFvUq9ZNL0vtZQGOP0m
	 kkYyC/1hxD0QiVwhlYLBaHn7C7xs7H/0CLSVKJWsQQvrNPY+b1XU8O6lDs2FFtS3QlQB9
	 EFp7FCb9gsj+DATDzcKkWt5HQRR6C54R6J1G2HSZ7fqRGoIeoJ5L8DRsKNeO0SvIEOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=/LiGfaz6IzaXCcubMKWm+Wkj4ANMsOJ6/fBYwSDBz9c=;
	b=dD/GJdTyJHbsapw/u6WvyTHlP8A03D00wRW6KduyC/rTRI65FCALmroVQXB/wkL+qOa+
	 4/Y1kP/R6WRd6T+7isMrjZNSRaXvba68UqCCbzf1H/JIqY/V5fYGoZINpvjZtEGOuEJ9t
	 LwiLoF53/Z4EjaBej9DX+6pa+qAd7ojrvGvM9pt2w6AFuqB811x94u9POjZV6Ch4TkquX
	 tbMX39vs17fHIN3tCR8PQUqF9fTiz9JU+3U26MSVA8hWHZw9OkUASqDNK7u9rJCG8OjBY
	 XkmPfaoCFYWlaJ3TYgec4QV2V0KrZAvhsuR2ZZ6xLbU/RAjKo5wjLoQPVU8PjAH3+1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hpQaV1tq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5047606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5047606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hpQaV1tq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796840131; x=1828376131;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/LiGfaz6IzaXCcubMKWm+Wkj4ANMsOJ6/fBYwSDBz9c=;
  b=hpQaV1tqvs4lqeiZ+b2fq15towqq1tDZEwRqO3An5t3H4ghmbDFiJ052
   ldNvHZx3Ro92FFDj1RNVYgzwmegwHQwMtiXHqH4XAhXbS6dtuV2W4xo8I
   1his10Nvf9Q81p2Bhi6mLUwU3q9Ea1wQZb9u2sy8YCI68ZTs6CxXJADVZ
   JNiaP2PvGHJ6kdyC4onubx6QV1cvflbf69n/BwJ8wRxGCrcWZkftYAyFR
   VPDDe9HUXepvVqRyy0gVB7MxRds4czSvlhDSnYVhvftoAv+MPmcJQBaB2
   tk0BB/cLPygjOAxyjjN2w2HEkGZwStfh6KcJsgAQGH5B4Pw8bQDVR1yDO
   A==;
X-CSE-ConnectionGUID: SA5BsOrmRYuZ0Etv73XrqA==
X-CSE-MsgGUID: kWj1XZZ+SUOVTMdmfn4nTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5727418"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5727418"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 10:15:24 -0800
X-CSE-ConnectionGUID: sMbgXLqGQ2GdoQBZwTbuJg==
X-CSE-MsgGUID: MzPu8BoeTyqkjwTytsjhLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15951491"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 10:15:24 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:15:23 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:15:23 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.54) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:15:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RbXseW0JmpnqWlgkyurvgAQL8aqSXL7rdZuI8mbvhoPepoCYmnnjGdNje3jEeZ0Z+zbVPwdDTnWTwkfh+wh9nhL7QaKQFxYF3AZAGp0/SEyP7EtQIRzBDMuVpHRTyoNnz7L+cc/LAeI0qOp0ooO9CtVh+a1ISV5rwABxkZlgwbG76mire0S0YzEDb8GmAsTFrdaTJFD4EFuu97YmaBTqiWcrV7PA2kP2aKhAiZxh/R8OBYS9RPuYuAl48PGPPOzq30AzvewOzGkZM6so7sajG6UTADAZ1J+jBPImXW6rwinWlRdO+o6fbJRbxdnAVrcPyU1AgaphqFJfdptWRexMLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/LiGfaz6IzaXCcubMKWm+Wkj4ANMsOJ6/fBYwSDBz9c=;
 b=nvdmutjRLlgZbk/lOIRRBUhm4XVbPlsQfakwKp8rzQqaTNw6yRCCuEuy0YgRTlsLfJLxmyOsrKv15wu2otVPquUSp/9k63CWt+wBEhYTm/bZIawkjs53B54PwqyEY8Q0cTBWp6uHm02J83x5GxUTr22UbaIeUfZzLNyNFaF+mHre+jezR7OgOb8BQTioVmJDudaavBj7yoiuvX9j8mHDQhQJU7iVDgVJuFc/S51IBhnyN/LQYkH0sokPavpWLJP4W8Vi+kO/3UFpIO5fwpdJSzfFMAmBiLjBfAWdy2RsH1ozOyYEXjI91Ot2+uj+nQlFqzEq14+eBd/KuKJF+gpeCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22)
 by IA3PR11MB8919.namprd11.prod.outlook.com (2603:10b6:208:576::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:15:12 +0000
Received: from MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2]) by MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 18:15:11 +0000
From: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>, "Nguyen,
 Anthony L" <anthony.l.nguyen@intel.com>
CC: "davem@davemloft.net" <davem@davemloft.net>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "willemb@google.com" <willemb@google.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Szycik, Marcin"
	<marcin.szycik@intel.com>, "Oros, Petr" <poros@redhat.com>, "Ertman, David M"
	<david.m.ertman@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, "Loktionov, Aleksandr"
	<aleksandr.loktionov@intel.com>, "joe@dama.to" <joe@dama.to>, "Holda, Patryk"
	<patryk.holda@intel.com>
Subject: RE: [PATCH net-next 2/4] ice: describe generic DPLL pins from
 firmware pin classification
Thread-Topic: [PATCH net-next 2/4] ice: describe generic DPLL pins from
 firmware pin classification
Thread-Index: AQHdgrx7r3uKrS26mkmr48OwLEzCt7dMBjKAgAkFu/A=
Date: Wed, 9 Dec 2026 18:15:11 +0000
Message-ID: <MW4PR11MB698421D7DF5164D3CDBE8AAF9B552@MW4PR11MB6984.namprd11.prod.outlook.com>
References: <20261203002248.348492-3-anthony.l.nguyen@intel.com>
 <179634387333.3146.378020491996477944@kernel.org>
In-Reply-To: <179634387333.3146.378020491996477944@kernel.org>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6984:EE_|IA3PR11MB8919:EE_
x-ms-office365-filtering-correlation-id: d534a5e7-6816-410e-d653-08df56205d78
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|5023799004|4143699003|6133799003|261009223027099003|3023799007|38070700021|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|261026140227099003|10067099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003;
x-microsoft-antispam-message-info: nBPLgLJc4JOp4O9eZXcSGDZJwwVZYF1wcHdxiiO67wkgDc3xDABoLwNAG7UI5GsbJfAbXaj96e9bZHy4trTgfAQHo/f+EirwwBcZ//F0m7IpGn6GjD/UJDVMG3KUzP1KmR3tKT2NaZ8IQpLnSGZptspe9p8MhrtnHF+ozw8Q0Bs634N82gFxgJbsW8WHQSOJ7y2uXDYeGyyD12REDIFC9Q73FfoGqg0XU0mdvWTLBzfMF7QVO2KS3GXrQHnsD2cRcRZwO7KrzthmxuZIXuSQFjzW1jt/J6FNg+Vsc34Ou5BDibuE4XELmJyklb+V0tipZnuW36so+aozAkuiMV9YOxsz+NgwC87IWfo4vu198C4P6T58v82e1Ys2wnS+KgKIVA8dgBShkEboleqcDIAhHGj7IYO2OpGzlBIqZ8AbQ6MBDOvxbX367Pjv1SvMUEi2MlxgaWvrzOHWWV6oaC3kVAAPhPkvz9CsnerdbBERwAs3IUOUj1pstIPWvCN51avEbdi0qBrggsENViQL8jxrW1s5ayWKpGE7ObIHDRtqPAd5I0GACdJNLMrYiFksmobVavuNSoEKViD7Z8EVTnt8qgjIUYWqrPaqrKBUqj3RbOssbuTfTd3nzpyrsf/llzVjTQCZU6Y/8zOOyclHItDA/AgMSvRJoZkpYHvp8+AWz2g=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6984.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(3023799007)(38070700021)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?K0VyNlRIVXhDQmswM3o0SFJuVEJCUmNvY2FvR0FtUzF1OFJPaG1wN0NhK0lp?=
 =?utf-8?B?YmtnREhmSWJtTzlaN2FmakNTUE5pSmtyOXltL0Fxelk0dXhPSnl1N1dUVE0v?=
 =?utf-8?B?NHpyc2JOT214NjJUUExOQzZSRTVEbTJKZ0xnWk00bjhhUEpXajRXMnJTcWt5?=
 =?utf-8?B?Q3ZOdUEzN054eE5QQVJ0SEd1YThVbGRoMFBxSjc3c1dWOFVkNjRzS2JjWHNo?=
 =?utf-8?B?ZFB6WHNoL2hMLzVOcXJQWVhrSUg2MnlGYUh1cWhGVnV0L1NqQjNQZGFJWFRx?=
 =?utf-8?B?ejA4WmRyVWJ5ZmhLVW5IMm9iL2dkUWZHWXNRRU80Vi8rZGFXVm1CSGo1Z2Zn?=
 =?utf-8?B?c004Yjhia1d5K01jdnpIcXQwb0VORVNoZHp2Wjk2N3hSR2pCT01mbE9Kek1u?=
 =?utf-8?B?bkxXU0RYSEFZaERBVExEc0RnVnNNTk42a0lQTHRhV21HVGZ5M0ZsSTNWbWlR?=
 =?utf-8?B?WTRMdkwvYUZiNmlRUzIwN2QyYi9RRTZiSDk5YUkrWDJDSHhubE9ycUpWaGNP?=
 =?utf-8?B?cmlQc1NqVktyRGlBM1duWTZ5MkhMRWR1RVE2RzBIbUF3UWlzdVhtOGQwSXRi?=
 =?utf-8?B?eER6YWJJdjQ1bmN5dFMzbTFnQmg2WEZCZVVJaTU5SWxzUU11RmIzT0hyU05w?=
 =?utf-8?B?bHhvVmFxSklSYzlYdzRFQ3NML1pvdFpFZnBjdCtsSTlsNUJkenF4cUh4U1BF?=
 =?utf-8?B?cEpLWUMwdmVrVitQMmZqMG5lS0NzSnJpcnkyZWxRNnRFbG9taU53LzZUUitR?=
 =?utf-8?B?NVJBN3dTSG1ud29uV2lybjVidkhjZ3plajVhWS9FUUlEMnRueVFaVHFoOFdF?=
 =?utf-8?B?UzJoeUxabXlJVUgzelh1ckdTU1huRVdoMGNRYWgrMGV3bWtTNSttMTh5ZUtW?=
 =?utf-8?B?aDlwTUlyMUpzeisreVUydVEveEk1bXVGTG9vNjlRTFRtZ0E3VGVGeEVuNndV?=
 =?utf-8?B?RzV4L2tnZnV5WGdmcFFZWDdCTzVtdEd0N0ZIUzVkWVk4bDk0YVljaHZzZ0dp?=
 =?utf-8?B?Nk92QUVXb3NsR2hVQjNhSXpvUkxrV0ZWaHY2L1Q4UXZHTG5CR1R5Y2hmek5X?=
 =?utf-8?B?eUxxa1pnMkFacUhsK3lGaGorM0Q3R0JucXBzb0tubG1SeXpWYXhDeUc3MDd4?=
 =?utf-8?B?dDVqb24zclVSRTBvMHRGazV5cnNySXE3MmR0Z2krSTlEVWIzRVhlVUpwOVZi?=
 =?utf-8?B?T05rS2ZMZGhQSFZ0VHhTQXFJKzhHU1J3Qk1jSlFVWDVlTnBQSHBocG9Ld0dr?=
 =?utf-8?B?bFY1c21NeFNZMzJKTklzUWUrZHZBN3NMdk5RaGNKQkM1M2FVbFlkRDA4c2VK?=
 =?utf-8?B?ZkwyNmRQeVdGQkNwaFJGd0l0OWY1TDFRUWtjNFBvVU5KOXVRck9zSFN0ZW1L?=
 =?utf-8?B?cTB5ME5rdCsxcGhjTXlzNUFCYmlBVjlzRDEvRmRFMnhQaWVtVmhFbS9WaGdP?=
 =?utf-8?B?bUdxVDBLTlJlQm1WbFkybmV0cWRQU0cxNWRnQ2ZycjYwZmpMUzVqaTJZZ2lU?=
 =?utf-8?B?VGtWZFN2OFhvMjhlWFFhbE56djNlM1ZFTlMwcHE4Y3pLRGdGc3pZRGx0ZkxY?=
 =?utf-8?B?UUNzUXpVRmtvVmZBdVFXQ2tSNmxEUjZUOUZRRU5YdWlMVEdRVnF5OXNmcFNF?=
 =?utf-8?B?R3pHZlZDKzhJM0VxWTZ5OFJOZmh4RjlCRWpVOUlnWjgvcllndVM5VktqMzRq?=
 =?utf-8?B?aThneHFvWkdUN1V1bXVRaVdnb3YwQzI3NVVHNHVrK0tlWGNjeGh4U2FHMndL?=
 =?utf-8?B?Z3d4WC9iekRXYkc3djNzOW9BUTArY2tHZEdDbUM1WTFJOVVuOGUxNU4wQXBQ?=
 =?utf-8?B?MWRMUmpDMDhFT0RwZ2d4UEZ2ZmdZRGhTb2tWdGFGYWhnTUs3bXpXY1lzU2dl?=
 =?utf-8?B?N05hVG5WWlp6eW8zNXZDZllzeEJ2ZFZWNnFKT0VkVjBMbjlSamp0Qkk0U2RR?=
 =?utf-8?B?ejVNYkQ3RUlGWTQydWdUNzljWFhWUmJUUnQ4UlQyOHdtQTdrYjZPSTZwR3lu?=
 =?utf-8?B?UmRCMnQzcEc2RmlsSm1lbk5MN0hDalppYkJvQTBXMVV1NWRTOXQ3K2dGWHB4?=
 =?utf-8?B?RFpSay9IeWtRZFBRakdJdWtZdGZSQmIvSXFEbDN1dHRFZ3BtaVB3ZWYvNmp6?=
 =?utf-8?B?RTZ6ZU9PWlIwRFg5bDVUeGk2RWczSGM5SWI3M3E1TUdrYVRIbXo5OG9XZzRh?=
 =?utf-8?B?M2wyeHBZb1d5c3RGYWxJSVp2QU5Dbk85LzNKejRwR0pBN0VKTWQ1bkorbUZv?=
 =?utf-8?B?czh1bVB6ZVNhL3hOR2RJWjIxaC9ocUR4Q2FXdUVlUGtZMzRGczVNTGVrdGFQ?=
 =?utf-8?B?SHhhZkcyYXR6SEJEbUhsV3N5RkV1Snd5T3BCTDVHQnNlMkNKenU5bVNNRll0?=
 =?utf-8?Q?Ipa45qbiUA4nq0fQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: GXMB7D8c7WUjhkNnhjX/FSe4Xys24M+RusZKMS3yuQq2rJ2epCmOc60/KAvdVFkRSLRvbvGSLKcDPB54Z07HvhYRaQ/qgvakvOSKIk6xae+A+arLiFbH0g9Mbo2ISh4YG7ujCWVOy6KCMUeLDIRn8HofaHzx2qlFTCkRUO7NmTiWwGeJgsZA5s24mCwLdM/qL2MVvJbwdd1miK5vDu8SJ81ZOdpDErfBLwCNqGVfDP5L8lAv6OS/l61RAoF9v/Ao+9AYM23hycjPV97JIijYV7tt/EZcx6lkHDL0gcHbt0CleIl4Zb4aldQ8Is22tapO8aNl0FusX79xCwrY4U0UcA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6984.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d534a5e7-6816-410e-d653-08df56205d78
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 18:15:11.6725
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vd1BlnvuOHIn9KklZCmKSAGEsywZ9Vad+vw5dS7zIT96RkN51LReF01mAPR8eSHFzzvPW2eLeWBztccnNhoDgVO8m3SwlCIjwMgDH6xltvA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8919
X-OriginatorOrg: intel.com

PkZyb206IG5ldGRldi1ib3Qrc2FzaGlrb0BrZXJuZWwub3JnIDxuZXRkZXYtYm90K3Nhc2hpa29A
a2VybmVsLm9yZz4NCj5TZW50OiBGcmlkYXksIERlY2VtYmVyIDQsIDIwMjYgMToyNSBBTQ0KPg0K
PlRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5k
IDIgcG90ZW50aWFsDQo+aXNzdWUocykgdG8gY29uc2lkZXIuDQo+DQo+Q3JpdGljYWw6IDAgwrcg
SGlnaDogMCDCtyBNZWRpdW06IDIgwrcgTG93OiAwDQo+DQo+SWYgeW91IGJlbGlldmUgbm9uZSBv
ZiB0aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRlLCBwbGVhc2UgcmVwbHkgdG8gZWFjaA0KPmlzc3Vl
IG9mIE1lZGl1bSBzZXZlcml0eSBvciBoaWdoZXIgYW5kIGV4cGxhaW4gd2h5IHRoZSBBSSBpcyB3
cm9uZy4NCj5JZiBhbnkgb2YgdGhlbSBhcmUgbGVnaXRpbWF0ZSBhbmQgeW91IHBsYW4gdG8gcmVz
cGluLCBwbGVhc2UgbGV0IHBhdGNod29yaw0KPmtub3cgYnkgaW5jbHVkaW5nICJwdy1ib3Q6IGNy
IiBhcyBhIHNlcGFyYXRlIGxpbmUgYXQgdGhlIGVuZCBvZiB5b3VyIHJlcGx5DQo+KG9uZSBzdWNo
IHJlcGx5IHBlciBzZXJpZXMgaXMgZW5vdWdoKS4NCj4NCj4tIFtNZWRpdW1dIFRoZSBwYXRjaCBk
ZWxldGVzIHRoZSBgcGluX251bSA+IEFSUkFZX1NJWkUobGFiZWxzKWAgKDE2KQ0KPiAgYm91bmQg
ZnJvbSBpY2VfZHBsbF9pbml0X2luZm9fcGluc19nZW5lcmljKCnigKYNCj4tIFtNZWRpdW1dIElu
IHRoZSBnZW5lcmljIHBhdGgsIHR3byBpbmRlcGVuZGVudCBzb3VyY2VzIG5vdyBkZWNpZGUNCj4g
IHdoZXRoZXIgYW4gaW5wdXQgaXMgYSByZWNvdmVyZWQtY2xvY2sgcGFyZW50Lg0KPg0KPi0tDQo+
DQo+aWNlOiBkZXNjcmliZSBnZW5lcmljIERQTEwgcGlucyBmcm9tIGZpcm13YXJlIHBpbiBjbGFz
c2lmaWNhdGlvbg0KPg0KPlRoaXMgY29tbWl0IGNoYW5nZXMgaG93IGdlbmVyaWMgRFBMTCBwaW5z
IGFyZSBkZXNjcmliZWQuIFRoZWlyIG5hbWVzLA0KPnR5cGVzIGFuZCBzdXBwb3J0ZWQgZnJlcXVl
bmNpZXMgbm93IGNvbWUgZnJvbSB0aGUgY2xhc3NpZmljYXRpb24NCj5yZXR1cm5lZCBieSBmaXJt
d2FyZSBpbiBHZXQgQ0dVIElucHV0IENvbmZpZywgaW5zdGVhZCBvZiB0aGUgc2hhcmVkDQo+bnVt
ZXJpYyBsYWJlbHMgIjAiIHRvICIxNSIuIElucHV0cyBiZWNvbWUgR05TUy08bj4sIFJDTEstPG4+
LCBFWFQtPG4+IG9yDQo+SU4tPG4+LCBvdXRwdXRzIGJlY29tZSBPVVQtPG4+LCBhbmQgdGhlIDE2
IHBpbiBsaW1pdCBpbiB0aGUgZ2VuZXJpYyBwYXRoDQo+aXMgcmVtb3ZlZC4NCj4NCj4+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNlX2RwbGwuYw0KPj5iL2Ry
aXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2ljZS9pY2VfZHBsbC5jDQo+PiBpbmRleCAxYzg1M2Zk
NGE2YmRhLi44ODlkMGU0MGI4YmY0IDEwMDY0NA0KPj4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJu
ZXQvaW50ZWwvaWNlL2ljZV9kcGxsLmMNCj4+ICsrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2lu
dGVsL2ljZS9pY2VfZHBsbC5jDQo+DQo+WyAuLi4gXQ0KPg0KPj4gK3N0YXRpYyBpbnQNCj4+ICtp
Y2VfZHBsbF9pbml0X2luZm9fcGluX2dlbmVyaWNfaW5wdXQoc3RydWN0IGljZV9wZiAqcGYsIHN0
cnVjdA0KPj5pY2VfZHBsbF9waW4gKnBpbikNCj4+ICt7DQo+PiArCXU4IHR5cGUsIGNhcHMsIG51
bTsNCj4+ICsJY29uc3QgY2hhciAqa2luZDsNCj4+ICsJaW50IHJldDsNCj4+ICsNCj4+ICsJcmV0
ID0gaWNlX2FxX2dldF9pbnB1dF9waW5fY2ZnKCZwZi0+aHcsIHBpbi0+aWR4LCBOVUxMLCAmdHlw
ZSwNCj4+JmNhcHMsDQo+PiArCQkJCSAgICAgICBOVUxMLCBOVUxMLCBOVUxMKTsNCj4+ICsJaWYg
KHJldCkNCj4+ICsJCXJldHVybiByZXQ7DQo+PiArDQo+PiArCWlmICh0eXBlICYgSUNFX0FRQ19H
RVRfQ0dVX0lOX0NGR19UWVBFX0dQUykgew0KPj4gKwkJcGluLT5wcm9wLnR5cGUgPSBEUExMX1BJ
Tl9UWVBFX0dOU1M7DQo+PiArCQlraW5kID0gIkdOU1MiOw0KPj4gKwl9IGVsc2UgaWYgKHR5cGUg
JiBJQ0VfQVFDX0dFVF9DR1VfSU5fQ0ZHX1RZUEVfUEhZKSB7DQo+PiArCQlwaW4tPnByb3AudHlw
ZSA9IERQTExfUElOX1RZUEVfTVVYOw0KPj4gKwkJa2luZCA9ICJSQ0xLIjsNCj4+ICsJfSBlbHNl
IGlmICh0eXBlICYgSUNFX0FRQ19HRVRfQ0dVX0lOX0NGR19UWVBFX0VYVEVSTkFMKSB7DQo+PiAr
CQlwaW4tPnByb3AudHlwZSA9IERQTExfUElOX1RZUEVfRVhUOw0KPj4gKwkJa2luZCA9ICJFWFQi
Ow0KPj4gKwkJaWYgKGNhcHMgJiBJQ0VfQVFDX0dFVF9DR1VfSU5fQ0ZHX0ZMRzFfQU5ZRlJFUSkN
Cj4+ICsJCQljYXBzIHw9IElDRV9BUUNfR0VUX0NHVV9JTl9DRkdfRkxHMV8xUFBTX1NVUFAgfA0K
Pj4gKwkJCQlJQ0VfQVFDX0dFVF9DR1VfSU5fQ0ZHX0ZMRzFfMTBNSFpfU1VQUDsNCj4+ICsJfSBl
bHNlIHsNCj4+ICsJCXBpbi0+cHJvcC50eXBlID0gcGluLT5mcmVxID09IElDRV9EUExMX1BJTl9H
RU5fUkNMS19GUkVRID8NCj4+ICsJCQkJIERQTExfUElOX1RZUEVfTVVYIDogRFBMTF9QSU5fVFlQ
RV9FWFQ7DQo+PiArCQlraW5kID0gIklOIjsNCj4+ICsJfQ0KPg0KPltTZXZlcml0eTogTWVkaXVt
XQ0KPg0KPkluIHRoZSBnZW5lcmljIHBhdGgsIGNhbiB0aGlzIGNsYXNzaWZpY2F0aW9uIGRpc2Fn
cmVlIHdpdGggdGhlIHJlY292ZXJlZA0KPmNsb2NrIHBhcmVudCBpbmRleGVzIHRoYXQgdGhlIGRy
aXZlciB3b3JrcyBvdXQgc2VwYXJhdGVseT8NCj4NCj5pY2VfZ2V0X2NndV9yY2xrX3Bpbl9pbmZv
KCkgaW4gaWNlX3B0cF9ody5jIHN0aWxsIGhhcmRjb2RlcyB0aGUgUkNMSw0KPnBhcmVudCBpbnB1
dHMgYmFzZWQgb24gdGhlIGRldmljZSBJRC4gT24gRTgxMEMsIGZvciBleGFtcGxlOg0KPg0KPiAg
ICAqYmFzZV9pZHggPSBFODEwVF9DR1VfSU5QVVRfQzgyNyhwaHlfaWR4LCBJQ0VfUkNMS0FfUElO
KTsNCj4NCj5UaG9zZSBiZWNvbWUgcGYtPmRwbGxzLnJjbGsucGFyZW50X2lkeFtpXSA9IGJhc2Vf
cmNsa19pZHggKyBpLg0KPg0KPkxhdGVyLCBpY2VfZHBsbF9pbml0X3Bpbl9jb21tb24oKSByZWdp
c3RlcnMgdGhlIFJDTEsgcGluIG9uIHRvcCBvZg0KPmlucHV0c1twYXJlbnRfaWR4W2ldXToNCj4N
Cj4gICAgcmV0ID0gZHBsbF9waW5fb25fcGluX3JlZ2lzdGVyKHBhcmVudC0+cGluLCBwaW4tPnBp
biwgb3BzLCBwaW4pOw0KPg0KPmRwbGxfcGluX29uX3Bpbl9yZWdpc3RlcigpIHJlcXVpcmVzIHRo
ZSBwYXJlbnQgdG8gYmUgYSBNVVg6DQo+DQo+ICAgIGlmIChXQVJOX09OKHBhcmVudC0+cHJvcC50
eXBlICE9IERQTExfUElOX1RZUEVfTVVYKSkNCj4gICAgICAgIHJldHVybiAtRUlOVkFMOw0KPg0K
PldpdGggdGhpcyBjaGFuZ2UsIHRoZSBJQ0VfRFBMTF9QSU5fR0VOX1JDTEtfRlJFUSBydWxlIG9u
bHkgYXBwbGllcyB3aGVuDQo+ZmlybXdhcmUgc2V0cyBubyBraW5kIGJpdC4gU3VwcG9zZSBmaXJt
d2FyZSByZXBvcnRzIEdQUyBvciBFWFRFUk5BTCBmb3IgYW4NCj5pbnB1dCBhdCBvbmUgb2YgdGhl
IGhhcmRjb2RlZCBSQ0xLIGluZGV4ZXMuIFRoYXQgaW5wdXQgdGhlbiBiZWNvbWVzIEdOU1MNCj5v
ciBFWFQgZXZlbiBpZiBpdCBydW5zIGF0IHRoZSBSQ0xLIGZyZXF1ZW5jeSwgYW5kIGJlZm9yZSB0
aGlzIHBhdGNoIGl0DQo+d291bGQgaGF2ZSBiZWVuIE1VWC4NCj4NCj5Xb3VsZCB0aGF0IHRyaWdn
ZXIgdGhlIFdBUk5fT04gYW5kIGZhaWwgaWNlX2RwbGxfaW5pdF9yY2xrX3BpbigpPyBUaGF0DQo+
ZmFpbHVyZSB3b3VsZCB1bndpbmQgaWNlX2RwbGxfaW5pdF9waW5zKCkgYW5kIGxlYXZlIHRoZSBQ
RiB3aXRob3V0IERQTEwNCj5zdXBwb3J0Lg0KPg0KPlNob3VsZCB0aGUgZmlybXdhcmUgdHlwZSBi
ZSBjaGVja2VkIGFnYWluc3QgcmNsay5wYXJlbnRfaWR4W10sIG9yIHNob3VsZA0KPnRoZSBrbm93
biBwYXJlbnQgaW5kZXhlcyBhbHdheXMgYmUgTVVYPw0KDQpGaXJtd2FyZSBjbGFzc2lmaWNhdGlv
biBkZXNjcmliZXMgdGhlIGJvYXJkIHdpcmluZywgdGhlIGlucHV0cyBpdCBtYXJrcw0KYXMgUEhZ
IGFyZSB0aGUgcmVjb3ZlcmVkIGNsb2NrIGlucHV0cyB0aGF0IGljZV9nZXRfY2d1X3JjbGtfcGlu
X2luZm8oKQ0Kc2VsZWN0cyBmb3IgdGhlIGRldmljZS4gVGhleSBjYW4gb25seSBkaXNhZ3JlZSBp
ZiBmaXJtd2FyZSBtaXNyZXBvcnRzDQp0aGUgYm9hcmQuIEJlZm9yZSB0aGlzIHBhdGNoIHRoZSBn
ZW5lcmljIHBhdGggZGVyaXZlZCBNVVggZnJvbSB0aGUNCmN1cnJlbnQgaW5wdXQgZnJlcXVlbmN5
LCB3aGljaCBjb3VsZCBkaXNhZ3JlZSBpbiB0aGUgc2FtZSB3YXkgd2hlbmV2ZXINCmEgcmVjb3Zl
cmVkIGNsb2NrIGlucHV0IHdhcyBub3QgcnVubmluZyBhdCBJQ0VfRFBMTF9QSU5fR0VOX1JDTEtf
RlJFUTsNCnRoZSBmaXJtd2FyZSB0eXBlIGlzIGEgbW9yZSByZWxpYWJsZSBzb3VyY2UuDQoNCj4N
Cj4+ICsJc25wcmludGYocGluLT5sYWJlbCwgc2l6ZW9mKHBpbi0+bGFiZWwpLCAiJXMtJXUiLCBr
aW5kLCBwaW4tPmlkeCk7DQo+PiArCXBpbi0+cHJvcC5ib2FyZF9sYWJlbCA9IHBpbi0+bGFiZWw7
DQo+DQo+WyAuLi4gXQ0KPg0KPj4gQEAgLTQ3NTYsMTIgKzQ4MDMsOSBAQCBzdGF0aWMgaW50IGlj
ZV9kcGxsX2luaXRfaW5mb19waW5zX2dlbmVyaWMoc3RydWN0DQo+PmljZV9wZiAqcGYsIGJvb2wg
aW5wdXQpDQo+PiAgCQlwaGFzZV9hZGpfbWF4ID0gcGYtPmRwbGxzLm91dHB1dF9waGFzZV9hZGpf
bWF4Ow0KPj4gIAkJcGluX3R5cGUgPSBJQ0VfRFBMTF9QSU5fVFlQRV9PVVRQVVQ7DQo+PiAgCX0N
Cj4+IC0JaWYgKHBpbl9udW0gPiBBUlJBWV9TSVpFKGxhYmVscykpDQo+PiAtCQlyZXR1cm4gcmV0
Ow0KPj4NCj4+ICAJZm9yIChpID0gMDsgaSA8IHBpbl9udW07IGkrKykgew0KPg0KPltTZXZlcml0
eTogTWVkaXVtXQ0KPg0KPlRoZSBjb21taXQgbWVzc2FnZSBzYXlzIHRoZSAxNiBwaW4gbGltaXQg
ImV4aXN0ZWQgb25seSBiZWNhdXNlIG9mIHRoZQ0KPnN0YXRpYyBsYWJlbCB0YWJsZSIuIElzIHRo
YXQgYWNjdXJhdGU/DQo+DQo+aWNlX2RwbGxfcHBzX3VwZGF0ZV9waGFzZV9vZmZzZXRzKCkgdXNl
cyBhIGZpeGVkIHNpemUgc3RhY2sgYXJyYXkgYnV0DQo+bG9vcHMgb3ZlciB0aGUgaW5wdXQgY291
bnQgcmVwb3J0ZWQgYnkgZmlybXdhcmU6DQo+DQo+ICAgIHN0cnVjdCBpY2VfY2d1X2lucHV0X21l
YXN1cmUgbWVhc1tJQ0VfRFBMTF9JTlBVVF9SRUZfTlVNXTsNCj4gICAgLi4uDQo+ICAgIHJldCA9
IGljZV9hcV9nZXRfY2d1X2lucHV0X3Bpbl9tZWFzdXJlKCZwZi0+aHcsIERQTExfVFlQRV9QUFMs
IG1lYXMsDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEFSUkFZ
X1NJWkUobWVhcykpOw0KPiAgICAuLi4NCj4gICAgZm9yIChpID0gMDsgaSA8IHBmLT5kcGxscy5u
dW1faW5wdXRzOyBpKyspIHsNCj4gICAgICAgIC4uLg0KPiAgICAgICAgICAgIHRtcCA9IG1lYXNb
aV0ucGhhc2Vfb2Zmc2V0W2pdOw0KPiAgICAgICAgLi4uDQo+ICAgICAgICAgICAgKnBoYXNlX29m
ZnNldF9waW5zX3VwZGF0ZWQgfD0gKDEgPDwgaSk7DQo+DQo+SUNFX0RQTExfSU5QVVRfUkVGX05V
TSBpcyAxMC4gcGYtPmRwbGxzLm51bV9pbnB1dHMgaXMgdGFrZW4gZGlyZWN0bHkgZnJvbQ0KPmFi
aWxpdGllcy5udW1faW5wdXRzLCB3aGljaCBpcyBhIHU4LiBXaXRob3V0IHRoZSBjYXAsIHRoZSBn
ZW5lcmljIHBhdGgNCj5ub3cgYWNjZXB0cyB1cCB0byAyNTUgaW5wdXRzLg0KPg0KPklmIHRoZSBQ
UFMgcGhhc2Ugb2Zmc2V0IG1vbml0b3IgaXMgZW5hYmxlZCwgY2FuIGljZV9kcGxsX3BlcmlvZGlj
X3dvcmsoKQ0KPnJlYWQgcGFzdCB0aGUgZW5kIG9mIG1lYXNbXSBoZXJlPyBUaGUgc3RhY2sgY29u
dGVudHMgd291bGQgbGFuZCBpbg0KPnAtPnBoYXNlX29mZnNldCwgYW5kIGljZV9kcGxsX3BoYXNl
X29mZnNldF9nZXQoKSByZXBvcnRzIHRoYXQgdmFsdWUgdG8NCj51c2Vyc3BhY2UuDQo+DQo+VGhl
IG92ZXJyZWFkIHdhcyBhbHJlYWR5IHBvc3NpYmxlIHdpdGggMTEgdG8gMTYgaW5wdXRzIGJlZm9y
ZSB0aGlzDQo+cGF0Y2gsIGJ1dCByZW1vdmluZyB0aGUgY2FwIG1ha2VzIGl0IG11Y2ggbGFyZ2Vy
Lg0KPg0KPkZvciBpID49IDMxLCAxIDw8IGkgaXMgYWxzbyBhIHNpZ25lZCBpbnQgc2hpZnQgd2l0
aCB1bmRlZmluZWQgYmVoYXZpb3VyLg0KPlNlcGFyYXRlbHksIGEgdTMyIG1hc2sgY2FuJ3QgcmVw
cmVzZW50IGlucHV0cyBhdCBpbmRleCAzMiBhbmQgYWJvdmUuDQo+aWNlX2RwbGxfcGluc19ub3Rp
ZnlfbWFzaygpIGRvZXM6DQo+DQo+ICAgIGlmIChwaGFzZV9vZmZzZXRfbnRmX21hc2sgJiBCSVQo
aSkpDQo+DQo+c28gdGhvc2UgcGlucyB3b3VsZCBuZXZlciBnZXQgbm90aWZpZWQuDQo+DQo+U2hv
dWxkIHRoZSBnZW5lcmljIHBhdGgga2VlcCBhbiB1cHBlciBib3VuZCB0aWVkIHRvDQo+SUNFX0RQ
TExfSU5QVVRfUkVGX05VTSwgb3Igc2hvdWxkIHRoZXNlIHVzZXJzIGJlIGJvdW5kZWQgb24gdGhl
aXIgb3duPw0KPg0KDQpudW1faW5wdXRzIGlzIHJlcG9ydGVkIGJ5IGZpcm13YXJlIGFuZCByZWZs
ZWN0cyB0aGUgQ0dVIHByZXNlbnQgb24gdGhlDQpib2FyZC4gU3VwcG9ydGVkIENHVXMgaGF2ZSBh
dCBtb3N0IDEwIGlucHV0cyAoSUNFX0RQTExfSU5QVVRfUkVGX05VTSksDQpzbyBtZWFzW10gYW5k
IHRoZSB1MzIgbWFza3MgY2Fubm90IGJlIGV4Y2VlZGVkIHdpdGggdmFsaWQgZmlybXdhcmUuDQpU
aGUgMTYgZW50cnkgbGFiZWwgdGFibGUgd2FzIG5ldmVyIGEgaGFyZHdhcmUgbGltaXQsIG9ubHkg
dGhlIHNpemUgb2YNCnRoZSBzdGF0aWMgbGFiZWwgYXJyYXkuDQoNCk5vIG5lZWQgdG8gZml4IHRo
b3NlLg0KDQpUaGFuayB5b3UhDQpBcmthZGl1c3oNCg0KPj4gIAkJcGluc1tpXS5pZHggPSBpOw0K
Pj4gLQkJcGluc1tpXS5wcm9wLmJvYXJkX2xhYmVsID0gbGFiZWxzW2ldOw0KPj4gIAkJaWNlX2Rw
bGxfcGhhc2VfcmFuZ2Vfc2V0KCZwaW5zW2ldLnByb3AucGhhc2VfcmFuZ2UsDQo+PiAgCQkJCQkg
cGhhc2VfYWRqX21heCk7DQo+DQo+WyAuLi4gXQ0KPg0KPi0tDQo+U2FzaGlrbyBBSSByZXZpZXcg
wrcgaHR0cHM6Ly9uZXRkZXYtDQo+YWkuYm90cy5saW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0
LzIwMjYxMjAzMDAyMjQ4LjM0ODQ5Mi0xLQ0KPmFudGhvbnkubC5uZ3V5ZW4lNDBpbnRlbC5jb20N
Cg0K
