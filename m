Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796396045;
	b=C4BZEF8I/T2ge9Ux+W88Jd2/Mooo8ZF8tEzdjzoo4iWjyt4AbQbBPrcjaBsp0wZHFi14
	 uZNphyn93WWZz5a18nxCkw59FmKLPQMr9wGyYlDpKgUWARSRrpV7rzDk4wu2uVXXq/Y8X
	 cTUQppqn52A6WxUnLahcRR02DOfqYDI7WOK+Bj0zaRknHoAkJhXqY7n2ByszNdKxfBNVo
	 6pyiaxM8Ec41+YE+LHW0Xdiicw6rwNgEb+0BMosPou8YmEN8gMCgBP1x9P6FgJNjET/uB
	 FXeg6reULnVSxtqvvYXKqnmUdtzPFHQXyam4kfr8zHFqVdxCzFkJuT5LBukjLhO7aJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=C42CDwrsP2bI7QTh6sWKgj/YtKPa2yaeWEyHNV+Jo/M=;
	b=P3udo/oVJfIKED2RoxVskrA8ep0n/LZGP0shoZli8TCQ0O78SFcsfFP7uK0pO6waUAXO
	 71g6EVL96Y3V7bY926/ERy/GQYIYI64rCUCDeGUHPTPrXhBwjXJA6K89obg51ScUPUN9l
	 uSSAsmO7e8yngRWCIg7RDP5IOCokqf19VzL1cEEJD9NA9CzrBd74o91e/qJVSFHvE91Vr
	 hWkV+ETneV+18/C3d3V9zcAd3XbDlE1RmgrKdC+JGXWDHSR524DJHJVMCtXqRnp+e0O4s
	 oggdZLbxzlpDl8r/2rOMhDgicZZjjwOSdUwY11coSj9qRgGRgVmBOqskD4gWjFDluoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TNLvUyYN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5975E606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 14:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5975E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TNLvUyYN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796396045; x=1827932045;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=C42CDwrsP2bI7QTh6sWKgj/YtKPa2yaeWEyHNV+Jo/M=;
  b=TNLvUyYNRdJZpyO3l6U2kucF8uMFxKBTrcQMqqibInXzzIrfi/3prwRq
   WIaDUGkmJW5/ag41k8rEl7d7Cyufhq4Ovrgf6aSKN5y530JeAYj0F7DPO
   /Uk0rrpsKxL2uv452eLSFUYj6UD5FIL/0cBNKK4DZuOTXfaHQw+vGSUpb
   1uPIx4o1uL837eIRdfB0+SW+NSV6YiCiP9mspirNSSERf2JO9W4XobtNT
   F+dFGbz9TaB0Ku9aYEcU8b4kJXzLlxQEH7qDoRVgI63RxTz8q/bOn0NWS
   5SBvMUAjdbTBquApj0xfYdK8syUktdFYJxeipwubDDoz2u/L2K7hlAx6T
   A==;
X-CSE-ConnectionGUID: nqnT+xzbQ+uUL/R+JVbBYA==
X-CSE-MsgGUID: FeCvGgkhTKeLcv5nRpVhvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5384827"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5384827"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:54:01 -0800
X-CSE-ConnectionGUID: Ayhge7++SZSUxPmHVec+ig==
X-CSE-MsgGUID: MpHNRZRvTrOU/uMTrrNLyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14152618"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:54:01 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:54:00 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 06:54:00 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.34) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:54:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mm+z9Jzl5GRSMhW9GCEuNR6ys4YMDx9lvfqa0butWD4kCfKyRMpq5IhxYNZ5hTeds5y55jrVYotCdQn0gkBVm3kc4nBszlQe6kRcQnFGEb0BN2wuCL3P/pfOBvC8WtNU59pdSsX1q7ptCcR7GT5p4PclbreI/sYcjRhp6ZrImriK5miDz1cU4n5zWs0D/OsZElMIKeQS8jvnrjjnNjlrzy5V4ASGzG3l/YW8pVImdkUeET/eezpRw4+83/4tXo3gBKnKp0K16iNAM3eKRf5o4QgiYiRnh3yTAVz8k+iBz1LUxUcjMSaNhJajAGSbzlvi2lyIb55QBryn0OrvPXi9Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C42CDwrsP2bI7QTh6sWKgj/YtKPa2yaeWEyHNV+Jo/M=;
 b=f58YHQojFr1pzkoBQplT2FSn/gP7YGGFww6gS5bvSDACXRtzzx804PRcADtT6hrUoGgsc7YsXkUVoqHlPmkDrNHD5JSSMKm+6FLbGLBMkfHXjIChMMbncBdFesaf4XtIMVfPwxCHa9AdoKHLdXQcryT8d6QKd5JNsmYvdl7QEU/4/qB3l2l3scgl3gsEA3eH2wmEsHJm0Lc7rHhzJqV1hHS/3pNbaqDAOs53suzjySxzzv0fbj7PdHSgDtTftzdtyMba/d0J4S2BwF+lftv5SQ+dtRfoe6evz5NTdF34Cn/SLh5N4P3Ra9CUPAzy9O0vjVhlYHKA/t1xYUgDcb4org==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by DS4PR11MB666656.namprd11.prod.outlook.com
 (2603:10b6:8:50f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:53:44 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:53:44 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Ye Shu <hello@shuye.dev>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Vitaly Lifshits
	<vitaly.lifshits@intel.com>, "Ruinskiy, Dima" <dima.ruinskiy@intel.com>,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: RE: [PATCH] e1000e: add HP ZBook 8 G2i to disable K1 list
Thread-Topic: [PATCH] e1000e: add HP ZBook 8 G2i to disable K1 list
Thread-Index: AQHdg45uXujvtTav3ECw0euYFvFOrrdM91YA
Date: Fri, 4 Dec 2026 14:53:43 +0000
Message-ID: <CH3PR11MB566895C1B2304D2D33EF10A31CE54A2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261124022233.1234651-1-acelan.kao@canonical.com>
 <20261203-e1000e-hp-k1-v1-1-edb3eeab8bdc@shuye.dev>
In-Reply-To: <20261203-e1000e-hp-k1-v1-1-edb3eeab8bdc@shuye.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|DS4PR11MB666656:EE_
x-ms-office365-filtering-correlation-id: 4cfdd6cb-d4a9-4c08-b4b4-08df52166495
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261009223027099003|921020|18002099003|22082099003|260925021311599003|56012099006|260925022911599003|260925021911599003|10067099003|261102123227099003|261028144727099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: +J9MXz1yP0toEeLfGckZBBaExm8Kcv40RhAjdfjtOF8UrOK32AqyHxCF6H9R5YrjSNdEM+loebmu7bKYPrCadXlcn1WVyfS/CaL4i5WIydOa4f4FbaI7d6FBwfIlvMgQ/YrklIHC583NzQUBbWO4ADvY6THhLpfoDRnsPG5pN5otDVz61cW86urBMieUniAfcCIwu+a1fM55cpYdT3qu1gF9dOvjHoCbG1ueX7U6aDGR9qUCPJs8mx0vG9H7kPDSStsEm1pfuXefCsnY5lHSdO15Kawtif2BnQSsXjBvYiaQEu8+2Ipa7i8sJ6voUTpTVuTwDda7M/F2+oefxnDuLpz6N0mbry4j4PPACJEJ+GeQ3T48q4nGXL8AIky7roeZ4iD1WrIbCUZMqJA5L7OVNRxcbBq/UTk1F772KZQyun3P7OvoanjtTEcAZcfIVSp/moiBZpgAzwe3lmRFCiVbyuyIsA9r/zdfir1pTyVAbmqAZ6E9b8aZPaTqSL0Pq9UvLc0eAN/HbK+gkodftvXhwLUAEKaM5hcgucWgWTqOcgfXAaDSgDVa0QIuJplitA0g9I3QF0NkMwNIbgiEcuhD4ij+kyXNa3d+2LUC/rJCYhzq63VPmZJ8dowIWzJZuSHSiDLS30uWB76p/xhIc/PH0Bf2naE5SkW1rt02xj/mLXJg/NV7z4i+p9K788Q17KSZ
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(260925021311599003)(56012099006)(260925022911599003)(260925021911599003)(10067099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?U0R4dVpsQjFBdzhNYnVVOWZENEd2MGg0TWlYUTN3WDZISFIwWkpLZ2czZVEw?=
 =?utf-8?B?TVk0OE9RVEtJZjhXNm1PWk9OWGhaWmRGdE9URStsbEVzUTBlQlNCOXdRN1Fh?=
 =?utf-8?B?VExLOXNkMGUyeHdSTGV1dDRWREd2MlJzejg1NWFvYk8yRTB4ZEZGQllnV1FY?=
 =?utf-8?B?TWx5RmdFenpPMlNvUjlTRm9XeHMrVXNjd1JiSEZtMnRxV3doMldsMU9MSmlJ?=
 =?utf-8?B?UGhhcEZHUVdaY1N1ZEMvL2lzbkdKNEtyUGNFUU14WCtvZURrMmxYa0lEL2lj?=
 =?utf-8?B?NU10cjhrM3g4T1Zmd2dUQlo4OFpONEZoa1QrLzljQzdEYmpVMkN2RmtBK1JV?=
 =?utf-8?B?YXMyZk9PK1RQWDJhUUVqdzVERzM1OUJSZTY2elRwZHEzSkgxZEZMcnUvMDhk?=
 =?utf-8?B?WEhoMVF2VmlPZThadXlQcjE4OHZ0MmEydTJWb3lCRStJYjJiOWYyYnNibzE3?=
 =?utf-8?B?MFl2ZHlHMjlyNWJRelo2RlpXRmRpY0wxZ1hKdEgrVzZWOTc1dmRhTG93dkhp?=
 =?utf-8?B?bUlQMTJ1Lzk5ZlRINnBtaUNJNkJVOWFITW92a0EybWdKcEZqTVlpcWhiYVRo?=
 =?utf-8?B?WkVjM1YzeWJTR1ArQTdMR3ZWZkhtbGFoMGhRc1dSVVdkbGFNazhocXlRTG5q?=
 =?utf-8?B?citxbnBhMHR5aW8vK091NjNXQzlLQ2NRcVQwZE5hYmRqa3JjVTRzeEVSZk1q?=
 =?utf-8?B?blBPaThqV2VKWjFBdkxPdzdOcTVESUVyS2JyQ21wSlZISjR3VHgzYTNoR3hC?=
 =?utf-8?B?U2xYdU1rZWhIK3R3Und5RXJCSkpUU3k5TUYwT1VRd0FEWlBkVXJIeEQrZ1ZJ?=
 =?utf-8?B?OHF5MXhVTlh0T0lwTEpLSU50WU1wOWF0L0lRWWlHUHdDSS9ubnovVExvejlS?=
 =?utf-8?B?bTBGR1NNSzdQV3Y0UUUvS0t4RG15aUc2WWM2MUlHMThsUFNad1BGVGU3MUFQ?=
 =?utf-8?B?djJJRkNFTG1EM3hWNzFQUDFpdHZoVFRtSW5uWUhwM2hTVzFTZzJBSitRL0N0?=
 =?utf-8?B?YXlqdzB6SXhxZWdOTjNVS283VkZBQlB4ZzFkOCtJYmJoeU1BT1RVK1ZpMi9N?=
 =?utf-8?B?UXdUdzJaWENKUkZPRnNxMEFyTFIzdjM4TnIyemVQSTVOK1lpMHFTTnVHblNQ?=
 =?utf-8?B?UVJhQjY2QnpGUnRKMEM4V1NlZXZRc3VYLzRNaUNEYSsrM3hqeC95QkdsVThp?=
 =?utf-8?B?Q2JQNnI1T3g3bTV0VGJTSnplcExJeEJpVEJtL0lrTmQ4YjJmZ245SUREQzNx?=
 =?utf-8?B?WFErMjl0TVVWVEJSTVhXMmVRc1ZqQU1IMmxIMzZMMkd4UTZIeC9LRGFiYXBO?=
 =?utf-8?B?cThXWWRTVk1DcDMvNjlJdC9JL1hOU2xmVmczd3RHcHYvdlUyZzVQaldFMXlB?=
 =?utf-8?B?c1VDWDl1ZjJtb3ZiNy83bXR1UEtuYVpWSmVwN2M2ZGtCV2V3NSszNjdYWCth?=
 =?utf-8?B?QmtxeVE0VjQ0WmhJdk5IK1M5dThLcTR1aHNnNGlLQTR6R1NEVmVvUnM2c1hu?=
 =?utf-8?B?ZTRPZ09DVFdLL3E3c1d1M0xXUVFxQTUzMnpnanArcnJDUVBDOUVQcndkU0tI?=
 =?utf-8?B?K1hvUjF0YU1GelJIRFZ1clYrckRXNEVmTE1sSHFuMEpxdzUxL2c4TFNhWHc0?=
 =?utf-8?B?SXVma2VTU05WYnBZUGZwNFVWUzdRMWdWcmxuK1ljc29MTFh4MWVPd2hnMFhM?=
 =?utf-8?B?Mi9qRHJteU1wT2dFdXFFdnJ5UGdKTHE0VGNMTEQ1KzdIZGxCTDExTTJvWWlV?=
 =?utf-8?B?Mlk2WUhQSFV4cVZZTGJMYzNWNmQ4bGxLTVhFaFphOGd5ZG1uSmx5R0p2cnNY?=
 =?utf-8?B?NUxXbk9zRU95eElYNTRPc0ZqK1A1R1dRczNubVVBaUpSK1JnK1ozdjRYQ0Na?=
 =?utf-8?B?SElXVTIwRXF3QjlNUy95cUd5UWk2WVdnaFBSRFNhcUUzZnJBK25xM2lROGVG?=
 =?utf-8?B?RThydThKVjVXQ3RzQTNGVGphN2hkL0JieWFGT2VMRlNzMURtTXFBcEdjc29r?=
 =?utf-8?B?bWpBRDhjK0NzWGx5OUV5OEVnK0dNSXhTL1M5U2U1b2tSVFUvUFpYWjNXYmVJ?=
 =?utf-8?B?QnZjK2l3dDJqK2F3eGNWVXp3TkRoNk0rNUNtTnp1dUc5dDltSjlFSEtiaDRG?=
 =?utf-8?B?KzZqaW5mSFhYU1NpTDUwZk1GTFFpZ0J5MWhLdThVT3FpV1hlTTZjVVZzSVVT?=
 =?utf-8?B?Y2VFZVdOVTM2ODRQNU5DMTMyUWRObC9KK014aDZnM0xDMGNacGQyZm1VbXgz?=
 =?utf-8?B?T0JDU2V6S0dIVWpRN2pzektkZEgzakp5MmNyU2wxWWhxVlVvd1NWUnhNZG1x?=
 =?utf-8?B?ZEQveWhpV0JBUk9nY3d3Q2FiSnAxejRLN1hQL3Jpa2Q0dy9lTWR2UT09?=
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
X-Exchange-RoutingPolicyChecked: FlVfSwaNjL/Uf/0OcrsKc2iPT19LJZStWPwPCxdTwUS2vjc8LhTBrg81Rhe+OcmaY8rQTBprKHsDvrNS+auONPZbo8Eeu9VLuLvMou3mZR0mwoGpPijUS5pqw/vUiArxxI+1IeICdTedI8xIh43d5jOo1m8wyiRAoxQPikQQ+XFdbqmu7Sh2enpPP8NtpkwT10NpD1zWvjo1Xxz1ZNvy2rRt25vwfroAfu7LefKKi8LUhFhzip28V+xB90JKhvL9E+0x6k+Kts8sKbVXasyxAtPFldUF8+jy6We7iypeQ2V/Xk3ml4r4YBUx3VLMzdCS4mtQjbptOkAuH0bOeRpyAA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cfdd6cb-d4a9-4c08-b4b4-08df52166495
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 14:53:43.9686
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +vFR04vv7Mx4XEt327cHzfZ3YznTWgCSLoes6zpyhsrXIIq+2pmJMtnu6P6GNO3coFpJnrcW+qfs2BDltu8cdpKBUsochgFj3c2xRMxpbH8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB666656
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogWWUgU2h1IDxoZWxsb0Bz
aHV5ZS5kZXY+DQo+IFNlbnQ6IEZyaWRheSwgRGVjZW1iZXIgNCwgMjAyNiAyOjA2IEFNDQo+IFRv
OiBOZ3V5ZW4sIEFudGhvbnkgTCA8YW50aG9ueS5sLm5ndXllbkBpbnRlbC5jb20+OyBLaXRzemVs
LCBQcnplbXlzbGF3DQo+IDxwcnplbXlzbGF3LmtpdHN6ZWxAaW50ZWwuY29tPjsgQW5kcmV3IEx1
bm4gPGFuZHJldytuZXRkZXZAbHVubi5jaD47DQo+IERhdmlkIFMuIE1pbGxlciA8ZGF2ZW1AZGF2
ZW1sb2Z0Lm5ldD47IEVyaWMgRHVtYXpldA0KPiA8ZWR1bWF6ZXRAa2VybmVsLm9yZz47IEpha3Vi
IEtpY2luc2tpIDxrdWJhQGtlcm5lbC5vcmc+OyBQYW9sbyBBYmVuaQ0KPiA8cGFiZW5pQHJlZGhh
dC5jb20+OyBWaXRhbHkgTGlmc2hpdHMgPHZpdGFseS5saWZzaGl0c0BpbnRlbC5jb20+Ow0KPiBS
dWluc2tpeSwgRGltYSA8ZGltYS5ydWluc2tpeUBpbnRlbC5jb20+OyBDaGlhLUxpbiBLYW8gKEFj
ZUxhbikNCj4gPGFjZWxhbi5rYW9AY2Fub25pY2FsLmNvbT4NCj4gQ2M6IGludGVsLXdpcmVkLWxh
bkBsaXN0cy5vc3Vvc2wub3JnOyBuZXRkZXZAdmdlci5rZXJuZWwub3JnOyBZZSBTaHUNCj4gPGhl
bGxvQHNodXllLmRldj4NCj4gU3ViamVjdDogW1BBVENIXSBlMTAwMGU6IGFkZCBIUCBaQm9vayA4
IEcyaSB0byBkaXNhYmxlIEsxIGxpc3QNCj4gDQo+IE9uIHRoZSBIUCBaQm9vayA4IEcyaSAxNCAo
UGFudGhlciBMYWtlLCBJbnRlbCBJMjE5IE5JQyBbODA4Njo1N2IzXSksDQo+IGVuYWJsaW5nIEsx
IGNhdXNlcyBpbnRlcm1pdHRlbnQgZmFpbHVyZXMgdG8gZW50ZXIgUzBpeCBkdXJpbmcgczJpZGxl
LA0KPiBkZXNwaXRlIENQVSByZWFjaGluZyBwYWNrYWdlIEMxMC4NCj4gDQo+IEZhaWxlZCBzdXNw
ZW5kIHJlcG9ydHM6DQo+ICAgICBpbnRlbF9wbWNfY29yZSBJTlQzM0ExOjAwOiBDUFUgZGlkIG5v
dCBlbnRlciBTTFBfUzAhISENCj4gDQo+IERpc2FibGluZyBLMSB0aHJvdWdoIHRoZSBldGh0b29s
IHByaXZhdGUgZmxhZyByZXN0b3JlcyByZWxpYWJsZSBTMGl4DQo+IGVudHJ5Og0KPiAgICAgc3Vk
byBldGh0b29sIC0tc2V0LXByaXYtZmxhZ3MgZW5vMSBkaXNhYmxlLWsxIG9uDQo+IA0KPiBBbiBB
L0IvQSB0ZXN0IHdpdGhpbiBhIHNpbmdsZSBib290LCB1c2luZyAxMjAtc2Vjb25kIHN1c3BlbmQg
Y3ljbGVzLA0KPiBkZW1vbnN0cmF0ZXMgdGhlIGVmZmVjdGl2ZW5lc3M6DQo+ICAgICBkaXNhYmxl
LWsxIG9uOiAgIDYvNiBzdWNjZXNzZnVsICh+MTE2LTExOSBzIGluIFMwaXgpDQo+ICAgICBkaXNh
YmxlLWsxIG9mZjogIDEvNCBzdWNjZXNzZnVsICgxMTgsIDAsIDAsIDAgcyBpbiBTMGl4KQ0KPiAg
ICAgZGlzYWJsZS1rMSBvbjogICA0LzQgc3VjY2Vzc2Z1bCAofjExNS0xMTkgcyBpbiBTMGl4KQ0K
PiANCj4gVGhpcyBmaXggYWRkcyBhIERNSS1zcGVjaWZpYyBleGNlcHRpb24gdG8gZGlzYWJsZSBL
MSBieSBkZWZhdWx0IG9uIHRoZQ0KPiBzeXN0ZW0uDQo+IA0KPiBDaGlhLUxpbiBLYW8gcmVwb3J0
ZWQgYSBzaW1pbGFyIGZhaWx1cmUgb24gYSBEZWxsIHN5c3RlbSB3aXRoIHRoZSBzYW1lDQo+IE5J
QyBkZXZpY2UgSUQuDQo+IA0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiBGaXhlczog
NTc4Mjk0YjhiNjBkICgiZTEwMDBlOiBSZWNvbmZpZ3VyZSBQTEwgY2xvY2sgZ2F0ZSB0aW1lb3V0
IGFuZCByZS0NCj4gZW5hYmxlIEsxIG9uIE1ldGVvciBMYWtlIikNCj4gTGluazogaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvci9jNDgwMWZmNy03ZmY2LTQ1N2UtYjBhNS0NCj4gYzJlNjMzZDM1YzU5
QHNodXllLmRldg0KPiBTaWduZWQtb2ZmLWJ5OiBZZSBTaHUgPGhlbGxvQHNodXllLmRldj4NCj4g
LS0tDQo+IEFkZGluZyB0aGlzIGFzIHBhcnQgb2YgQWNlTGFuJ3MgZXhpc3RpbmcgcGF0Y2ggcGVy
IHByaW9yIGRpc2N1c3Npb24uDQo+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9h
YzU1MzdkZC0yYmQ0LTQ2OGEtYjM2Yy0NCj4gMmU5OWUxYjcxMGUwQGludGVsLmNvbS8NCj4gDQo+
IEkgaG9wZSB0aGlzIGlzIHRoZSByaWdodCB3YXkgdG8gZG8gaXQsIGJ1dCBpZiBub3QsIHBsZWFz
ZSBsZXQgbWUga25vdw0KPiBob3cuDQo+IC0tLQ0KPiAgZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50
ZWwvZTEwMDBlL25ldGRldi5jIHwgNyArKysrKysrDQo+ICAxIGZpbGUgY2hhbmdlZCwgNyBpbnNl
cnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwv
ZTEwMDBlL25ldGRldi5jDQo+IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDBlL25l
dGRldi5jDQo+IGluZGV4IDdlY2QyYzllODUyOC4uMTE1OWM4ZGYwYjNiIDEwMDY0NA0KPiAtLS0g
YS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9lMTAwMGUvbmV0ZGV2LmMNCj4gKysrIGIvZHJp
dmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDBlL25ldGRldi5jDQo+IEBAIC0xNzksNiArMTc5
LDEzIEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZG1pX3N5c3RlbV9pZCBkaXNhYmxlX2sxX2xpc3Rb
XQ0KPiA9IHsNCj4gIAkJCURNSV9NQVRDSChETUlfUFJPRFVDVF9OQU1FLCAiSFAgRWxpdGVEZXNr
IDggTWluaQ0KPiBHMmkiKSwNCj4gIAkJfSwNCj4gIAl9LA0KPiArCXsNCj4gKwkJLmlkZW50ID0g
IkhQIFpCb29rIDggRzJpIiwNCj4gKwkJLm1hdGNoZXMgPSB7DQo+ICsJCQlETUlfTUFUQ0goRE1J
X1NZU19WRU5ET1IsICJIUCIpLA0KPiArCQkJRE1JX01BVENIKERNSV9QUk9EVUNUX05BTUUsICJI
UCBaQm9vayA4IEcyaSIpLA0KPiArCQl9LA0KPiArCX0sDQo+ICAJe30NCj4gIH07DQo+IA0KPiAN
Cj4gLS0tDQo+IGJhc2UtY29tbWl0OiA5MGFlNDA0MmJkOWYzNWE5MDk4ZDE0YjFhMTJhNDNkZjli
MzI2ZTJiDQo+IGJhc2UtdHJlZToNCj4gaHR0cHM6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xp
bnV4L2tlcm5lbC9naXQvbmV0ZGV2L25ldC5naXQNCj4gY2hhbmdlLWlkOiAyMDI2MTIwMy1lMTAw
MGUtaHAtazEtOTAyZWIwZTk0NzNmDQo+IHByZXJlcXVpc2l0ZS1wYXRjaC1pZDogYWY5MzUyNGQ3
NTBiNDhjMDhmOWExYWJiZGI4NzIwMDhkMjEyZGU1YQ0KPiBwcmVyZXF1aXNpdGUtcGF0Y2gtaWQ6
IDYwYTRhOTc5OWM4MjA1OTIxODczZGYyOGU2MjNlMDdjZTI1NzMyOGENCj4gDQo+IEJlc3QgcmVn
YXJkcywNCj4gLS0NCj4gWWUgU2h1IDxoZWxsb0BzaHV5ZS5kZXY+DQoNClJldmlld2VkLWJ5OiBB
bGVrc2FuZHIgTG9rdGlvbm92IDxhbGVrc2FuZHIubG9rdGlvbm92QGludGVsLmNvbT4NCg==
