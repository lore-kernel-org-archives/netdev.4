Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796638694;
	b=i/j8MoWE7DXBRUt6L7UcHddZO+5C7gxoC1utg81zdg3y3w1BEDQDcL7wfc+UHCMNQoFu
	 jK05iv4ceK3sAR8gz1U9LrJ+K8CJoS1YUQRrhTxhrFJwjFwEbqissx/Hu4prWQAt75lJN
	 nSiNPvF+xLeMYKFPVL88KWzGKwgc088XrJm4te1CvKxp1IwwXUolqJ0SEh//2Zvq4P5RN
	 PZHI7/gauItgy9oB4Es2dF7M7HXkM66L7kZe6UuLLrZ3GmRybGWHko8HmVKTgeGT071II
	 WmFbbIRq2UKGIYTHjGYW8VSKulemjNmKMPYrYVQ0VjgHvzLPhqC5daQIogVAxoyePyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638694;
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
	bh=cvamZJ9xxYIucWoybo1cxI96aBMXCWvIH9b7Jz456Ks=;
	b=NtlUMqVaz9Cd3aGyutjZeRt88uN3PXKyzLhM4Zxl3N96d0r1DhZTEjpoGhFpweG4G5MC
	 g5Z+d0xB0XUAWSxuUr6kDjY87dz+ntjGk3VH0gEfw3cSg3znU3jHo1unF7q9NyEkbd7Ry
	 5pGG3DEYNyrc+rQp3iRYO9DOMwqQiLkmmeN4GY3wOdJIWCtOfwdfQj1Fh21RA1LlzKmSk
	 fa0KiO0fajb15e6F1sO5gJlvELvSMB0Gg6mWRrzOjAvM9NriXvpOZwZc3f09ojGGxBMxW
	 xc6EFAjDkT+MsbMVSqtfdQGZ53ucxhUQwQp9D4i3XduqiQqicPF9tD9lCw7eA1fZOXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OH2GQJNg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4517B606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4517B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OH2GQJNg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796638695; x=1828174695;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=cvamZJ9xxYIucWoybo1cxI96aBMXCWvIH9b7Jz456Ks=;
  b=OH2GQJNg+0zmCIKibyjbiTwbQkcJyXa34Mf39gRAm0MMHo6P9BgM/WYw
   r5G/EoImT/mV8pvF+eA5BFcNbxoq6+eXmDxH3/qMGzX/E9s/A1mzwJbkA
   0cWg2HMc75uHby4vgNOYNagLhNOkclbkGc9YCkqxLAgWpxFuoqsCTES2q
   GoAfgLNYHBRpCRENvZvZwv0jKLJPhinnfsQaq/19t8gYmyLobrcmZ49I1
   jefylIHVGKPQdQepnNtsQA7XMpBydwPYKSwQhX8bmrYxFk+dmpZRs3Ku0
   F4vrzZLtjb6IaX6qhONvbUFiLeCndwfWqmO0jKkW2semW04MNVnDzjR3u
   Q==;
X-CSE-ConnectionGUID: Mf81y9UyQx2YIWqJFMFPFQ==
X-CSE-MsgGUID: htTh6KF6RLOr+WrceeDq4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5554286"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5554286"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:18:13 -0800
X-CSE-ConnectionGUID: xPXSWp05TjKjPEVQAc6Pmw==
X-CSE-MsgGUID: XG5+481yS8q5VW7jgRnFdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15138731"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:18:13 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:18:12 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:18:12 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.49) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:18:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rz6GfNYUPdWVw/z9dQ8tWMgoAjhBlpPYkQvRQgC93fy8guDZfk7BF2FjYtOl47otSDWBOcR3UcMqJrhr13tUERQdJ6o+mMa2WQiwm6DNDDiOPCwXYHaXHGirTjrlzWBVOzV2Y3yroRp/tpyrzvp9npQjSND0si+QbLzi/H/tt17Pnq/I4uRkBueeCyfAZ1R/jiZ23hf3oeO+wFdl+ALG4a3/ENmHGcuhxEWyPuJ1leDTjcsQrCybmsGYv2Pfm3CDacIXaTBUK/L89UrNL/zvKrriwbt/glSLG3bqgJ+N4tR3X2Mr0MTVMKYMvYZG5kX1IaYb5fVb0ybHIFsh09tcnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cvamZJ9xxYIucWoybo1cxI96aBMXCWvIH9b7Jz456Ks=;
 b=ic5gyCgCmc6G7pppR0HEMcVxqAKONNRJS6hpe2HfW7MafQ+e6Pihrkf4EmDfH0wo1qeuWq7nV4pwDBgjUdbpJwu0j74QNa3T0FgKRQpd4OUiAFevb+2lfCU0vNVgq/7lUieUdB28YYE8vPlw5Ecn3A+7kCW/5Imu3b0kJb7xT278DXS/Ig6ag6ncltFycqirHHGto02StZ301JEXijmef14RhIuU2aRWcvmaOkFHWxbo+0gGiOFGI+9AsyZClA1HKNyBhKtb/JqL6pBONq2FBnPNXlWP6JH9GGMTBMCSRqsM3wgHz93Q1Wzr6ck203SzkNyAucEH1gpPto5R9T+Ixw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by BY1PR11MB8079.namprd11.prod.outlook.com (2603:10b6:a03:52e::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:18:09 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:18:09 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "kuba@kernel.org" <kuba@kernel.org>, "Hadi
 Salim, Jamal" <jhs@mojatatu.com>, "jiri@resnulli.us" <jiri@resnulli.us>,
	"edumazet@google.com" <edumazet@google.com>
Subject: RE: [PATCH net v4 3/5] net/sched: cls_u32: don't remove old HW rule
 on failed knode replace
Thread-Topic: [PATCH net v4 3/5] net/sched: cls_u32: don't remove old HW rule
 on failed knode replace
Thread-Index: AQHdgya43fvr3X4vcUKDOWzKsh+ygbdM6fOAgAR2n0A=
Date: Mon, 7 Dec 2026 10:18:08 +0000
Message-ID: <PH0PR11MB5902883028620D014E09AF42F0572@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261203124056.547555-4-jedrzej.jagielski@intel.com>
 <179639296163.3146.1203206789038840466@kernel.org>
In-Reply-To: <179639296163.3146.1203206789038840466@kernel.org>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|BY1PR11MB8079:EE_
x-ms-office365-filtering-correlation-id: 61724ab6-07db-4214-bc40-08df544b642a
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261009223027099003|4143699003|5023799004|11063799006;
x-microsoft-antispam-message-info: hEOTClU9oJJvbewlJceUqQrNMqIojtkU2fmBJorqQgJxnlP64kWJ1YSul8l664lN5lqTIrBnqQKMXUG+kXMWqSmT8iQP2ncg5Wf5CMxyFwrb1oODy6Z3YOCgtC2Pz1/z989icrpPdpZZWg8fud+qPys0dJ4lKRP3yI2JZUXaRuNBVpHodxM6pClptFxnFJ4Af0rqwv/4mTrElTLiPkl2hRyUFcBiAZ6Ny+8ewOytUMzlQTBjEHFK1bqytZeWVa3eZG/QXcuIOCGljWYBhlTx9nBXlJ5RBNHzLmpxO6vWkHYcXeRIrndRIqnUlugfYFhfS3ZYNg2qFfaa18OjNmax5Lr2tcS94zB5PikxfedzwRiEQnCREz8tJyROT9Z5lsfm+DeS2x74bV+0gVaZ/UNDAW4XIaLLSLEnkA049Ze/E9+ZjbZPReyR7R5wD9Oby5z7oNiVEwJZfjiIXS/KZkyADUaNGx/RaoRMeYHqGowt1g/cxTi8oBYgB0zSaAGMPv8LTTEUIyWw5AoHwXqT0BF9xNjNrmDhCu2FVSnYieeMhDmCrjBoK22M5xRhjqycypTG3/SCR5Nc2nV4sy7pLOorfwhnxHmzpagA+GkoJOz4sgjLpWgDof9vU8WhR07RQYnHNxzw7DpPCVSnatZwcX9VqFQgk9T8XUHGKq7BKRLF5Mg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261009223027099003)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WjB6RWwwZEdKWS82eEFnS3NxSWRWeXNndGYwNnNHOG9xY1JnNituR2FVTld0?=
 =?utf-8?B?VzAyRGozczVMdjd5eHVlWS9ld0hWNmtGU2REYUM0cHBZZGpVQkxqcnV1SE91?=
 =?utf-8?B?MHpuWGhld2dLOXBGY3lORFQrdDQrcVFKdVZzaVg4MUhadVlWb1krMERHOUVL?=
 =?utf-8?B?TE91RDVONG5hc2Z6QktSc0MzSjUwcFBFNitBVE9sWi9ySnlPQmtSUXJtcktz?=
 =?utf-8?B?NGNNQnUyUUROSmd3YmhkV3ZPalJMaHhpemlYSHBuN283dHFZT0tIVSs5WE15?=
 =?utf-8?B?eXllZmE0UklOWlYyT0Y0aHJ5QjBJZXZmUWVLRERTM3ZhVEtmL3llMGM1RVBG?=
 =?utf-8?B?ejlIK1JaUjZ3U0Y2cUVyQlNnSEh6ZU9Td3ZIVTJQeVlmUlE1bHRSWnJvZE1r?=
 =?utf-8?B?TGZtS3hWTTI5Q0JYWDEvMUllYmN1WVhoUTNwaU9JT3FMMTVOcDMzUVE3bXlw?=
 =?utf-8?B?ZUl1NzFRbllnR2xTMlhGWmxtZWtqR3BkY1VHajNTakxuc3U5T2tpUi9LcjBj?=
 =?utf-8?B?YktuNTlkR0k4ODFYczRRYS9wL2kyYlQ1Qm44ekxyTEx3OGxnZER6NXpReWtu?=
 =?utf-8?B?SU9WWCtmY2o2MWE1OThldW5Lbm9DQ0NOVENkeUtvbUIwWkJpMTEwZWJuNXJo?=
 =?utf-8?B?cUkwcFFyZU44b21UWHB2STZDV2d2YzhZb1k2ZHNPR1RIUXVxOElaWUFEcTZ1?=
 =?utf-8?B?SldzQzBQM2JpZkltdllzd1h1b0orR29HSDhFUWhGUk1DSHUzUEVCOTBlN0x1?=
 =?utf-8?B?M2QwditOcjJqeUwwTWptUFdDdVZpbkxsbEN1TWlRWUZFenFQMEhQN1dXSWM1?=
 =?utf-8?B?ejMrTXNKd092V29ub2l3aXgxTlA3NktqL25KSXllSW8zSUpiVlBUbitCUllF?=
 =?utf-8?B?UkZKRmdHY3VTMlYrQjNIMElTQm1KTGY1ZFZnOEFLbFFkRnVWTXp0V241M2lG?=
 =?utf-8?B?bFBQT0M0ZmNKOU01SnAwanRCdC9KeVRoYmlvZXJybUN6N01neWhtS1l0ZVZt?=
 =?utf-8?B?QkljM01lcDNmZ3JDVXpKNUpjTFNudGFxT3U3ZkRwNW9xVnpxdW1zRmZiMDN6?=
 =?utf-8?B?NzZ5NmhVcG8yUG9tQlEzbloyYWdDQVVxUENPdVZ1YlQxRkdFME5xdkpUMWFn?=
 =?utf-8?B?WitrY3d2a3VHOFpuQm5XN0JiZVp1dGoyWGNnaEk0UWZJTm13M3Z3NGZQZXlV?=
 =?utf-8?B?V0p2UWxlM2tvUjZzMFZYVzYxQnJTOGphRllBVTdFenl0NkZ1ZEZrKzYwZzdX?=
 =?utf-8?B?dVNoRGNiZFFYckhiRUlZVmk1a2FZM1pHVzVPSDU5dGVqeGtXenlESzRJNDkr?=
 =?utf-8?B?SG1UYmhDTmRTVGN1OUVzTEVHcFlkU0ZNMnV0TVptRXVyRUlCM202SkJrYVVQ?=
 =?utf-8?B?WWp2VkFSRnFLRDBTN2hvNlE1c1R1d2xhUHRHUVJtSyszZzlERjU5djBsVkRh?=
 =?utf-8?B?bmFrUlduaDBvbUQ4Ri9zUlEzTTN4d3ZEQlBwZFhzYURFRDk0Y0NRaVN4ekJh?=
 =?utf-8?B?R05Nc1BtVGUxVTdSbU1VMTlkbnZnb2NrWUk2RzRhTUkwNGkzMnhEa1UzWHFE?=
 =?utf-8?B?Qk9Nc21oancxeVplRGo1dDN4ZlkwMG1XZ0dheFl4SW90b283eHN5SElMTHdT?=
 =?utf-8?B?QzVWQ3pySURHbDlWeWtSS3JGVzMybFhnWkVzRlRwYzBwV2VHQ2xFYjQvUHJw?=
 =?utf-8?B?ZmQrMTNvUGdpUzE2NUlLcjBHL3g4aTNMRTVkc1lGTGFGMHB6UE1CMU5rYzVk?=
 =?utf-8?B?bDRHSnF2b1lyTjlIamp0a1V2cCt6L29DemlPenliOFMvMnlxTzRpZi9tMEdL?=
 =?utf-8?B?WEVTSkptNnUvWUkrYWt4K3lDREEwUWJxV0RhQVpkVEw4V2xpdWl3WnArUlZa?=
 =?utf-8?B?dUgxclRNU21TVXF5TTBuYkdFeGxGaWxueVlEaEwxN2JsLzdFYU9hWEVkbnJw?=
 =?utf-8?B?ektoVVhIZTF4TDBMaGlRUmlOMWgzdWd1c2tXb1g0WFdEcDZvem8xajR0WEtX?=
 =?utf-8?B?UXc0cXhWK2s2NHk5ZURUM0t5VER4VVdtNjVMYVNVOGxZVHdjZHRpY0RGYld5?=
 =?utf-8?B?cEdtT3p4bXA0TldNbE53WnFmZEM0RzBYQVpYUjJhS01kZkg1MmxVbldzSytv?=
 =?utf-8?B?MS9sZnJpTDAxRC90NW8wZlFkWDVibk1DMGFxZGo3R1c2UzJlT2JFcW5NeVRH?=
 =?utf-8?B?d2pzTVlnSlV4TW5ycG9WQmNGYmpPQXV2K2dVaG1pOG4yN2dXTmxZRXVKT29Q?=
 =?utf-8?B?U25uQjE3QnlmK0FQRGkrSU9CODRxendMM2R2OWtzbGpMTGFxdWZpNGR3bVJT?=
 =?utf-8?B?UWUwZ0hSbXlHSlZHQ2lxWnFuZmJucEhNeldPYU5lYytPL3JheXlwdz09?=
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
X-Exchange-RoutingPolicyChecked: Y/URrsWnSMt16NdwFyP05GVqCcd9EnMHuWaFG0ghUQ3QT6NxN94F5IySO7i7TpoBjyMJZSaW103iHstcoF08LPZ0YgVkMQy9zWXjTVGBge1dSXbEaisFP0cZohDmul5yr3bfWwYT6HxK/cnMPF4Hve2ly2d++i6kCv0imQw925xIxEYthVKsA657yjhxNRpwmMYynOIUGQ0PLdexnhEfY5ht4ROeukxE6+8MKkXn/cFswqiN5gykXKCcO7UEMHJrUHgbhjuPXxWknHry7XoO95Y4u5oaXh/noiozEsDiA6MXPfkXHjvJ5j3QkRqMcC9nuwAqiXkn5Xwmj/q+ymfckA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61724ab6-07db-4214-bc40-08df544b642a
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 10:18:08.9017
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6Aks/FHXfEc68eTSDy+6aiggctp8OKy+yPQ7tRIkD1KUtQEZ+PelHsvX7m2RHej+29j64QO0iLK2NoMX3PCpmfdDiPZDFj0RLoNPGOpoLXA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR11MB8079
X-OriginatorOrg: intel.com

RnJvbTogbmV0ZGV2LWJvdCtzYXNoaWtvQGtlcm5lbC5vcmcgPG5ldGRldi1ib3Qrc2FzaGlrb0Br
ZXJuZWwub3JnPiANClNlbnQ6IEZyaWRheSwgRGVjZW1iZXIgNCwgMjAyNiAzOjAzIFBNDQoNCj5U
aGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAx
IHBvdGVudGlhbA0KPmlzc3VlKHMpIHRvIGNvbnNpZGVyLg0KPg0KPkNyaXRpY2FsOiAwIMK3IEhp
Z2g6IDAgwrcgTWVkaXVtOiAxIMK3IExvdzogMA0KPg0KPklmIHlvdSBiZWxpZXZlIG5vbmUgb2Yg
dGhlIGlzc3VlcyBhcmUgbGVnaXRpbWF0ZSwgcGxlYXNlIHJlcGx5IHRvIGVhY2gNCj5pc3N1ZSBv
ZiBNZWRpdW0gc2V2ZXJpdHkgb3IgaGlnaGVyIGFuZCBleHBsYWluIHdoeSB0aGUgQUkgaXMgd3Jv
bmcuDQo+SWYgYW55IG9mIHRoZW0gYXJlIGxlZ2l0aW1hdGUgYW5kIHlvdSBwbGFuIHRvIHJlc3Bp
biwgcGxlYXNlIGxldCBwYXRjaHdvcmsNCj5rbm93IGJ5IGluY2x1ZGluZyAicHctYm90OiBjciIg
YXMgYSBzZXBhcmF0ZSBsaW5lIGF0IHRoZSBlbmQgb2YgeW91ciByZXBseQ0KPihvbmUgc3VjaCBy
ZXBseSBwZXIgc2VyaWVzIGlzIGVub3VnaCkuDQo+DQo+LSBbTWVkaXVtXSBJbiB0aGUgZmluYWwg
c3RhdGUgb2YgdGhlIHNlcmllcywgdTMyX3JlcGxhY2VfaHdfa25vZGUoKSBpbg0KPiAgbmV0L3Nj
aGVkL2Nsc191MzIuYyBubyBsb25nZXIgcm9sbHMgYmFjayBoYXJkd2FyZSB3aGVuIGEga25vZGUg
cmVwbGFjZeKApg0KPg0KPi0tDQo+DQo+bmV0L3NjaGVkOiBjbHNfdTMyOiBkb24ndCByZW1vdmUg
b2xkIEhXIHJ1bGUgb24gZmFpbGVkIGtub2RlIHJlcGxhY2UNCj4NCj5UaGUgY29tbWl0IGFkZHMg
YSBuZXdfaGFuZGxlIHBhcmFtZXRlciB0byB1MzJfcmVwbGFjZV9od19rbm9kZSgpLiBXaGVuDQo+
b2ZmbG9hZGluZyBhIHJlcGxhY2VtZW50IGtub2RlIGZhaWxzLCBpdCBubyBsb25nZXIgc2VuZHMN
Cj5UQ19DTFNVMzJfREVMRVRFX0tOT0RFIGZvciB0aGUgaGFuZGxlIHRoYXQgdGhlIG5ldyBrbm9k
ZSBzaGFyZXMgd2l0aCB0aGUNCj5vbGQgb25lLCB3aGljaCBpcyBzdGlsbCBpbnN0YWxsZWQuIElu
IHRoYXQgY2FzZSBpdCBzZXRzIGEgd2VhayBleHRhY2sNCj5tZXNzYWdlIHNheWluZyB0aGUgaGFy
ZHdhcmUgcm9sbGJhY2sgd2FzIHNraXBwZWQsIHVubGVzcyB0aGUgYmxvY2sgaGFzIGENCj5uZXRk
ZXYgdGhhdCBjYW5ub3Qgb2ZmbG9hZC4NCj4NCj4+IGRpZmYgLS1naXQgYS9uZXQvc2NoZWQvY2xz
X3UzMi5jIGIvbmV0L3NjaGVkL2Nsc191MzIuYw0KPj4gaW5kZXggYWUxYjY0NzZmOTIxZC4uN2Vj
MDU2MjllODYwNCAxMDA2NDQNCj4+IC0tLSBhL25ldC9zY2hlZC9jbHNfdTMyLmMNCj4+ICsrKyBi
L25ldC9zY2hlZC9jbHNfdTMyLmMNCj4NCj5bIC4uLiBdDQo+DQo+PiBAQCAtNTc2LDcgKzU3Nywx
MSBAQCBzdGF0aWMgaW50IHUzMl9yZXBsYWNlX2h3X2tub2RlKHN0cnVjdCB0Y2ZfcHJvdG8gKnRw
LCBzdHJ1Y3QgdGNfdV9rbm9kZSAqbiwNCj4+ICAJZXJyID0gdGNfc2V0dXBfY2JfYWRkKGJsb2Nr
LCB0cCwgVENfU0VUVVBfQ0xTVTMyLCAmY2xzX3UzMiwgc2tpcF9zdywNCj4+ICAJCQkgICAgICAm
bi0+ZmxhZ3MsICZuLT5pbl9od19jb3VudCwgdHJ1ZSk7DQo+PiAgCWlmIChlcnIpIHsNCj4+IC0J
CXUzMl9yZW1vdmVfaHdfa25vZGUodHAsIG4sIE5VTEwpOw0KPj4gKwkJaWYgKG5ld19oYW5kbGUp
DQo+PiArCQkJdTMyX3JlbW92ZV9od19rbm9kZSh0cCwgbiwgTlVMTCk7DQo+PiArCQllbHNlIGlm
ICghYmxvY2stPm5vb2ZmbG9hZGRldmNudCkNCj4+ICsJCQlOTF9TRVRfRVJSX01TR19XRUFLX01P
RChleHRhY2ssDQo+PiArCQkJCQkJIlJlcGxhY2UgZmFpbGVkLCBoYXJkd2FyZSByb2xsYmFjayB3
YXMgc2tpcHBlZCIpOw0KPg0KPltTZXZlcml0eTogTWVkaXVtXQ0KPldpbGwgdGhpcyBtZXNzYWdl
IHJlYWNoIHVzZXJzcGFjZSBpbiB0aGUgbXVsdGktY2FsbGJhY2sgY2FzZSB0aGF0IHRoZQ0KPmNv
bW1pdCBtZXNzYWdlIGNhbGxzIGEgdHJhZGUtb2ZmPyBOTF9TRVRfRVJSX01TR19XRUFLX01PRCgp
IHdyaXRlcyBvbmx5DQo+d2hlbiBubyBtZXNzYWdlIGhhcyBiZWVuIHNldCB5ZXQ6DQo+DQo+aW5j
bHVkZS9saW51eC9uZXRsaW5rLmg6DQo+I2RlZmluZSBOTF9TRVRfRVJSX01TR19XRUFLX01PRChl
eHRhY2ssIG1zZykgZG8gewlcDQo+CWlmICgoZXh0YWNrKSAmJiAhKGV4dGFjayktPl9tc2cpCQlc
DQo+CQlOTF9TRVRfRVJSX01TR19NT0QoKGV4dGFjayksIG1zZyk7CVwNCj59IHdoaWxlICgwKQ0K
Pg0KPnRjX2Nsc19jb21tb25fb2ZmbG9hZF9pbml0KCkgcGFzc2VzIGV4dGFjayB0byBkcml2ZXJz
IG9ubHkgd2hlbg0KPnRjX3NraXBfc3coZmxhZ3MpIGlzIHNldC4gQmVjYXVzZSBlcnJfc3RvcCBp
cyBza2lwX3N3LCB0aGF0IGlzIGFsc28gdGhlDQo+b25seSBjYXNlIGluIHdoaWNoIHRjX3NldHVw
X2NiX2FkZCgpIGNhbiByZXR1cm4gYW4gZXJyb3IgaGVyZS4gU28gdGhlDQo+ZHJpdmVyIHRoYXQg
cmVqZWN0cyB0aGUgcnVsZSBhbHdheXMgaG9sZHMgdGhpcyBzYW1lIGV4dGFjay4NCj4NCj51MzIg
b2ZmbG9hZCBkcml2ZXJzIHVzdWFsbHkgZmlsbCBpdCBpbiB3aGVuIHRoZXkgcmVqZWN0IGEgcnVs
ZSwgZm9yDQo+ZXhhbXBsZToNCj4NCj5pYXZmX2FkZF9jbHNfdTMyKCk6DQo+CU5MX1NFVF9FUlJf
TVNHX01PRChleHRhY2ssICJMaW5raW5nIG5vdCBzdXBwb3J0ZWQiKTsNCj4NCj5jeGdiNF9jb25m
aWdfa25vZGUoKToNCj4JTkxfU0VUX0VSUl9NU0dfTU9EKGV4dGFjaywNCj4JCQkgICAiTm8gZnJl
ZSBMRVRDQU0gaW5kZXggYXZhaWxhYmxlIik7DQo+DQo+VGFrZSBhIHNoYXJlZCBibG9jayB3aGVy
ZSBhbiBlYXJsaWVyIGNhbGxiYWNrIGFjY2VwdHMgUkVQTEFDRV9LTk9ERSBhbmQgYQ0KPmxhdGVy
IG9uZSByZWplY3RzIGl0LiBfX3RjX3NldHVwX2NiX2NhbGwoKSBzdG9wcyBhdCB0aGUgZmFpbGlu
ZyBjYWxsYmFjaywNCj5zbyB0aGUgZWFybGllciBkZXZpY2VzIGtlZXAgdGhlIG5ldyBydWxlLiBU
aGF0IHJ1bGUgbWF5IGNhcnJ5IGENCj5saW5rX2hhbmRsZSB0byBhbiBobm9kZSB0aGF0IHNvZnR3
YXJlIHN0b3BzIHJlZmVyZW5jaW5nIGFmdGVyDQo+dTMyX2NoYW5nZSgpIGNhbGxzIF9fdTMyX2Rl
c3Ryb3lfa2V5KG5ldykuIFNvZnR3YXJlIGtlZXBzIHRoZSBvbGQga25vZGUsDQo+YW5kIHVzZXJz
cGFjZSBzZWVzIG9ubHkgdGhlIGRyaXZlcidzIHJlamVjdCByZWFzb24uDQo+DQo+VGhlIGNvbW1p
dCBtZXNzYWdlIHNheXM6DQo+DQo+ICBVbmxlc3MgYSBuZXRkZXYgc2hhcmluZyB0aGUgYmxvY2sg
aXMgbm90IG9mZmxvYWQtY2FwYWJsZQ0KPiAgbGV0IHVzZXJzcGFjZSBrbm93IHZpYSBleHRhY2sg
dGhhdCB0aGUgaGFyZHdhcmUgcm9sbGJhY2sgd2FzIHNraXBwZWQuDQo+DQo+SXMgdGhhdCBzdGF0
ZW1lbnQgcmVsaWFibHkgdHJ1ZSwgZ2l2ZW4gdGhhdCB0aGUgbWFjcm8gaXMgdGhlIHdlYWsNCj52
YXJpYW50Pw0KPg0KPlRoZSBvcHBvc2l0ZSBjYXNlIGhhcHBlbnMgdG9vLiBpeGdiZV9jb25maWd1
cmVfY2xzdTMyKCkgbmV2ZXIgc2V0cw0KPmV4dGFjay4gSWYgaXhnYmUgaXMgdGhlIGZpcnN0IG9y
IG9ubHkgY2FsbGJhY2sgYW5kIHJlamVjdHMgdGhlIHJlcGxhY2UsDQo+dXNlcnNwYWNlIGdldHMg
IlJlcGxhY2UgZmFpbGVkLCBoYXJkd2FyZSByb2xsYmFjayB3YXMgc2tpcHBlZCIgZXZlbg0KPnRo
b3VnaCBubyBoYXJkd2FyZSBzdGF0ZSBjaGFuZ2VkLg0KPg0KPkF0IHRoaXMgY29tbWl0IHRoZSBw
YXRoIGlzIHN0aWxsIGRlYWQsIGJlY2F1c2UgdTMyX2NoYW5nZSgpIHBhc3NlcyBmbGFncw0KPmlu
c3RlYWQgb2YgdXNlcmZsYWdzLiBJdCBiZWNvbWVzIHJlYWNoYWJsZSB3aXRoIHRoZSBmb2xsb3ct
dXAgcGF0Y2gNCj4ibmV0L3NjaGVkOiBjbHNfdTMyOiBmZWVkIHUzMl9yZXBsYWNlX2h3X2tub2Rl
KCkgd2l0aCBjb3JyZWN0IHNldCBvZg0KPmZsYWdzIi4NCj4NCj4+ICAJCXJldHVybiBlcnI7DQo+
PiAgCX0NCj4+ICANCj4NCj5bIC4uLiBdDQo+DQo+LS0gDQo+U2FzaGlrbyBBSSByZXZpZXcgwrcg
aHR0cHM6Ly9uZXRkZXYtYWkuYm90cy5saW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYx
MjAzMTI0MDU2LjU0NzU1NS0xLWplZHJ6ZWouamFnaWVsc2tpJTQwaW50ZWwuY29tDQoNCnRoYXQn
cyBpbnRlbmRlZCBhY3Rpb24gdG8gbm90IG92ZXJ3cml0ZSBkcml2ZXJzIG1zZyAtIHRodXMgdXNp
bmcgd2VhayBtb2RlDQpmaWxsIHRoZSBnYXAgd2hlbiB0aGVyZSdzIG5vIGFueSAtIHdlIGhhdmUg
Y2VydGFpbnR5IHVzZXIgd2lsbCBiZSBpbmZvcm1lZA0Kd2l0aCBzb21lIG1zZw0K
