Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796087762;
	b=McHlIwBXgGCqao2qShBsxXcbJmtNB7j9OVTskMCm3E8R6xpZYNowzdqKQTs2+9YPEirB
	 nvgafvYOHlgX5IBkcx8fFtN+5viTNMlPgHukXO15nxqRje16SX2guex7eGURJIiNAmiyX
	 dZBDQLbLWskRCy7k+t3h0ygjssufNw+iSKE326wAeXlimpvkFPf9iK35ufeaDDcRq5oHk
	 mZCvvt2yPiQdVk88KnlAfZUDcx1LaQp3azJryIbe9KFhVOBSZqFbtKoyew3+WX0gFrdFd
	 aRCjTCjfxm03rYKrSnM34fsOqkdknC8hlr9oC0MAGR7tAK9PzRCA94BqOQzcY1rHl3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087762;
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
	bh=VcRPRypYCt3XsSLc+SVrb2hhR6WhvcicIZOqrhAGCVA=;
	b=I8vs/VjfcINPvVM9ICkIkOOkvLOgqQZs10GoWQQ3327/6FflNsNtWsvQNE2p7tQ7+Sa3
	 YXWrxp7T83Ig6OcPBwk5zkouFh0NzuFKharrSvdV3WoDn5xysjtiQXTFqzZh3zeL+BbrA
	 npxnCP2y1olJtDA0i18Yr4uOtkeY3ObSLEi0Iivq9ZhxoWVAfEGg28yXnPe3ZE4XPEoyJ
	 8ZX9uDEwYOf3dlJFgCOMMCHEyB9w3hlGleBfz6tNPOMCCi6sgbf6Ix2jVIxdWxQcJQZmU
	 cnjcK7wH6kVJuTys3ZWjA7NpTAK4nuDU3o04MhoUxxSrN3IZb+2yghmeEXNLLTtnguw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="NvWzxW/p";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430D5606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 01:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NvWzxW/p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796087763; x=1827623763;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=VcRPRypYCt3XsSLc+SVrb2hhR6WhvcicIZOqrhAGCVA=;
  b=NvWzxW/pKIQHi8ed3EeLOnA+CWubwATJwDistlr5biIqtdmO85jNyU/m
   MUy1sXMkmCmEqccKHw010AZfnX/PXls41bqgRC0lsgfsAHxTt1DjEvuLv
   ttpctxELUPhMgOxd2nzR/tPf3fK3/NJlCT7QYtESzweF5/815uQQTgbQS
   9jGr34aF4Vq37Tu9dJDokwdGbytyVdJTadRwmgLXn6Orb9SPdmyarqHRR
   CaL+aIvXiIgRR4520CnPomA6khIFAQ0L6ko6vuFDgUd9fL/NHRB6mRePS
   TgMgx+4JOAhrPIlAm3QmDvBkiTFevDMDU0Inz2n464Pqk/s94vH2l7U6t
   A==;
X-CSE-ConnectionGUID: M1vXT1UCSNKJTtU8mra3TQ==
X-CSE-MsgGUID: GlzAgIlpQDGkDWK9tTbMDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4827186"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4827186"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 17:16:02 -0800
X-CSE-ConnectionGUID: a/Ldich7RmOzFfe6vOpk/w==
X-CSE-MsgGUID: /gaPE2vUSDuiH2/WsowryA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12886807"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 17:16:01 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:16:00 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:16:00 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.8) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:16:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=We7XfncXUrxaZD4UMjKRWPHQp9IvErIyNC8Vm3/1MPOwBDEqwJg+c+ayqZVAj1kvh7ZfZeZTtGTYLqi/Oy8JM+i6TIGmuuq/CnS50wv4rcHOuTq5zBYMQwPFBJp2LcLenUVoaiHHDRmcjgooRGmO5YwRtgPujPhGNETYQybYbw1haJYy6arm5QYDeRCRTvLvpu5K8VJr4LmxxFdz23DRE9VOLQgQEAe3waFxAIpyJfuahn49qceSe99KUVTpaOBYqLGftY5Plt7rrqkBWZR2+LVFN3lhQPQDJSNINin/iPFLsoDCoUOrZ9CaiVWR4cw4Ojrnv6hkCvl1gOwK7VRpDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VcRPRypYCt3XsSLc+SVrb2hhR6WhvcicIZOqrhAGCVA=;
 b=C+45NK9a/a69kYhlgUAYEwwkG7EID8vvFU4m18WkbIsbj3iNCkJNipEryL/RAKTOiUIjxdza1KYh3OASFohjDd73qYhnFCrei7wO3ngLAMkTW/hU7t4/E+zqaUOVFu/y+97TqDDnjPGGN1Q7383z2buAEPIQqQDIrAp5R6/ZCYdDCFQqkenkEWtx3LtOIEbTmVEKk7Ca5PeW6E/mp9werN2/ZOj1tmnBAiS1S+cmsonKAga/3+ItlSGw6f1OAnFlv1aHMBJvaGZ7JKV4rt+xSCnW038o6vHEvLWuQ6WuMVwuXShiwcriTw4lgpkgstRWwNj+spK7cYMujL/Qd4WMtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by IA4PR11MB646432.namprd11.prod.outlook.com (2603:10b6:207:10f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 01:15:57 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:15:57 +0000
From: "Keller, Jacob E" <jacob.e.keller@intel.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>, "Nguyen,
 Anthony L" <anthony.l.nguyen@intel.com>
CC: "davem@davemloft.net" <davem@davemloft.net>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, "Machnikowski, Maciej"
	<maciej.machnikowski@intel.com>, "Nitka, Grzegorz" <grzegorz.nitka@intel.com>
Subject: RE: [PATCH net v2 0/3][pull request] Intel Wired LAN Driver Updates
 2026-11-25 (ice)
Thread-Topic: [PATCH net v2 0/3][pull request] Intel Wired LAN Driver Updates
 2026-11-25 (ice)
Thread-Index: AQHdgS5dZ1cOvN0LNUix2sTuu56Jq7dHW8iAgAAC1BA=
Date: Tue, 1 Dec 2026 01:15:56 +0000
Message-ID: <SJ2PR11MB845137A372D8022ACFAA971CD64D2@SJ2PR11MB8451.namprd11.prod.outlook.com>
References: <20261201005258.1323948-1-anthony.l.nguyen@intel.com>
 <179608670781.3305.11947745062084230596@kernel.org>
In-Reply-To: <179608670781.3305.11947745062084230596@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8451:EE_|IA4PR11MB646432:EE_
x-ms-office365-filtering-correlation-id: 3cb9db92-e9bc-4c11-9666-08df4f48a72c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261022075727099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: 81JEu1efiPEkfG6TgXzvrGa8rBaxauBeKezWoy4Ij9vP2fC5PlglAFUGlzAziNd1NYxMORxlMC35qNOvUnLYkynBqgnrnqEQLKWrdMWc2hEbKkzxj/ByNn2tM741QLhJMYohs+SIFkomYGEqf4F5J8kj84aqQBa8beVxWRO/1B82CTHTt5CHl95EPSCxZzazh/GP6CRfnFP5M7XSIlHcbNOv/wU2D8Wttya9iMILc3wJLrRnyiYci7rgdPZPx8yOFBEDkeFY2eCzzcXbqiBUfpeliLH7E3DTwZTMf/JT9Cvbnr7RxzsPlxyE/WHdQLJtHNXsR8/15UJOOdyQF/9r/n7f4q+O5PL28mlmW18Kii28sAiVAPAMWIxZhoImU5CvEdkEdTgv9GqOKyYXMH2hNF6SDyzytaggIAdP9wGlCpmppfc69YYdO2kBckpUw+1Nt4mV0V9/GcpjytwDWI+PXandx/JNCrYZ+iVT9t2bB8JswgOd2ivH92HIV8LJXYMj4xSKWw3wWFAa9K3giU5gWV6fpweFkEwmICer3yMpl1ckqd2jT1IDdZ9uKFkSMxihFFRJdX4+lGDng4gcWDaIsNir5YE9Id5s5XltrHDuY10VkwJs0m328MTeO1b0hxbQRAH206lQg0tHJH9dixMtKarf5yaoZ9J3zf8oQRW7LP7BfINrc5T05sVYm1HU5QvL26J7uh/mBloihshvC9TyDLuW8sF8CYgaSEVuDjzOnFQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QjJvZDR3RE15bnMzZUZRWjYyWnMyZVQ4RHhLVUF1ckh5RHM2YTlhLzZ3NFJS?=
 =?utf-8?B?RjQzMXVKS2Y0ZWg0SXR3YTd3cjRVRm9od0k4TGlZOFZ3MDY4RmViN2loZHJy?=
 =?utf-8?B?OU1xa2ZLbDgyMTNZd1AxaWlVejRaYzBqK0JKWkpkUnFvMWE3bkNybGtPbWk0?=
 =?utf-8?B?TkVHVEZkTENjblJ1aWFzdWRpZGltVWJpaHU2RVNFc3lLV0UvblBWc0x6NFIw?=
 =?utf-8?B?cGYyQ21vL2hqNGt6N05haVFNVHFWbEZaUUFvZ3FVN1N5MjN4RzRFaHlmanE2?=
 =?utf-8?B?UWtmYms5Zm0vSEtHZGM2SlBRbGd2bDE4WFhsbTZiVjh0U3JOb0huSEdEZjI1?=
 =?utf-8?B?Qi9oS2JSVUFnUkdmQUR3SVFFbE9PNHlmWkNORUEvQmVubTd5bm1XL2tDK0RB?=
 =?utf-8?B?VG5maXR3RDNPaC9TTmMwQXdGVjhGeUUxMUpwc0dyYVhzMmhxbjkwQzRhdFln?=
 =?utf-8?B?R2h0Zm9oS0pRV0c4aFVrYkMwWVhxWkR4WGFlK3FSdTZPT3ZDOGtKV1pyMTZC?=
 =?utf-8?B?Zm1KOU15Zkh6R2E0QjhPM2tBaXh3azRkSnNrb3lnNVpjbkRxakpSQ3owK1I4?=
 =?utf-8?B?REJVMm9vZ3BkbGlKckE3ZDU3ajE2Y2JQZzA4S0pMUng1dmVNU3JSNkZhVnYw?=
 =?utf-8?B?Z0lvWnZMdGdRL0gxM0hBK0tUTjdkRElyZ2dJcG5ueWtpYkZCQUtrL3l2VE5R?=
 =?utf-8?B?VGRiZktEcUs4UjdrY1lka0VRa2UrV29pbGFBMmdXcU1RM2RmMXRqWkR2MmZL?=
 =?utf-8?B?dk5KTGpNOUl6VzVvb3BsZjZKeCtyZFhwUUlZb2VTRzB0Q0RxaFJKektvd3kz?=
 =?utf-8?B?NXBPc2pLRkhBM0Z1WGRITUcwS21STkJwZHhIcE95TUwzdFpmdk81bTFoS1JB?=
 =?utf-8?B?RU5aNWQrN0xxdHNCOXNtNXBjemZ3aFdVTmI0a1FDaS9UeEQ2RlVyQXpuTHk3?=
 =?utf-8?B?VnZFYzRrUG1jdDZOUGpMUkIzdVcvSSt0SkFKWktnVjIrY1k1OFZ4MjgvZlNm?=
 =?utf-8?B?bFU4Nk9KWS9Pb2pWeVAxMHlTTTk4dkljV3RnVFhjaVhWR2FRS3l4aGxmNHpU?=
 =?utf-8?B?L3lpdERsbjVhNlVlK2c3elJRcktEcjdNTDZ5Nm1XbkkwNmYwV0NuenhqN0NN?=
 =?utf-8?B?c05xR1BKNjBHZE14djdReU01UVdtMmpGdVJtV3FvMTA4UTRUL1RFR0RCcHh2?=
 =?utf-8?B?eVRWcGtibjFINGU0c05ic1p2ViszakZqcGRST2xEZDdkcmJEZGRwR0g1WW9U?=
 =?utf-8?B?WlFZVlF3SFBCWHN5TXhETEZiQXVjbVo5RUk3blBxZW9Rb2V4dEZEVkVySzJW?=
 =?utf-8?B?dEp1NzNtaHduTUo0WWxmNjdVTDd1ejY0ZWZFZG9MMW1uQnNsaHJ4WWJiSDI4?=
 =?utf-8?B?UEJnVnRMMWoxV1RtNjhoTWF6alIxUGtEZ0NHMmY0Y3ZQTWZHNFVvRmxFc3VG?=
 =?utf-8?B?bWo1NTNjQnF6dzU1UkVGVkhlaDZHYnhxYmd0dm0wTzVqbnB1R1RZbUVFOE8r?=
 =?utf-8?B?ZEZrcDJxLzZUR2ttVnFUdGhmSVp3ZEVvRHhmRXZDWm5lOHd4K0FHT2hxcHg4?=
 =?utf-8?B?S01zTitCbnB0SEE5LzRITmd1UDlKdytud1EvcjhJdHVOTGRQVEZ0eHZJNEEz?=
 =?utf-8?B?K3hSOUVld0N6NzloMDRpbUhMT20rUEJtZFFmY2JYOENxZ0xUUno1QXpqQksx?=
 =?utf-8?B?aDByT0pkUGVaMlpadXVRTkhRMkhTWSsrWVNRdk9sYldPRDQ0RjQ1bXNRU0ZP?=
 =?utf-8?B?YXFtVGtJZDdZY0dvYm9QUS9wTzkwRktxUGh5VnRkWVdPWTVOVUtpbTFJai81?=
 =?utf-8?B?VE0rNnMxTmJ0MWg2dnZoSDZNNzFHTmhKMUhHanJqSjBLRWd1eDcvNFlBeENJ?=
 =?utf-8?B?TEh4TW84dVE2Z2pRdkdia2tiakN1VEgzVFM3V00ybUtqRnZKTzFZRStnREcx?=
 =?utf-8?B?UFpwZlJVeDgwZUI0VFUxcjZ1dmdwdmpsaC84cUZpR20xZldRM2YwRHBvbkFF?=
 =?utf-8?B?TUFSKytiaTl1ZElmNTlKcHFYUVl3RmR0ZllKL1ZnZzI4bUFyck1QWHdtbVB3?=
 =?utf-8?B?WlVLU2xxRW5wSUkyZE5lN3U2Q29LNTFVWTZOa0VBU1hkMm1yL2kzV25qSEQv?=
 =?utf-8?B?bTVyZlhKQnQ4d0lBSHYyR1IvdVlrS0ZXdkdDcVZNcVVXSmkvd2ZHL0h5Z28w?=
 =?utf-8?B?aXI1Zit3eXRwTGZpSFR4T3pPN1RtTjJidnBoU0o5Y0J6NTA0djZ2VWV4ZFBB?=
 =?utf-8?B?ZzRqbUpsQUY3Uk5ZaWx1SG9EckxOY3NDdWJYMXg1aWJyZDB3a29FWk5uQlNK?=
 =?utf-8?B?TjlQRUV1OWhEOXVDOThMKzdHS1Izd2dqWDF4YWhFU2JHN0FqVzM5QT09?=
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
X-Exchange-RoutingPolicyChecked: FZ7COkJFgnex1u2HCkxAIE3STlOsfARmabgbs+uhSVQdI7Z6JXmYKrF/q72wdIGkloTPW5rwAuyX2G+jZuCtMyelaeqJsDN8GzKWJCYJP2SnwLq3iwq5Lc9OGsPBCoWOlikmLTW+AzoftgQ7/hJlQvXGIcQIPaipp4KqIj3U7oDKQ+vM9eyNquCt8snrs7zJlnV4EcXtiJR/tdSeAd7IVgkU99retKuP2mhpbZp+ztgMJxzKMDSDINeFebtMe+ccoFDUuhPpWT0gTASVHenucm3RY4K/J2zkx3wpTXTiyYpRmhbESG5zO5VgkhXKNFKNidc4dIXHGRza6ThFwAobng==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cb9db92-e9bc-4c11-9666-08df4f48a72c
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 01:15:56.9994
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kXZVUZqLq2FN7ATObrO9cBTtM2fKsWuQjKVLgt9kbycj+At2E9gwzd24/Feti3qNQ204Q82YbLNpe7zq/DDlaRb1TjtiHLh8piMsDq/sjfo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB646432
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogbmV0ZGV2LWJvdCtzaW5m
b0BrZXJuZWwub3JnIDxuZXRkZXYtYm90K3NpbmZvQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IE1vbmRh
eSwgTm92ZW1iZXIgMzAsIDIwMjYgNDo1OCBQTQ0KPiBUbzogTmd1eWVuLCBBbnRob255IEwgPGFu
dGhvbnkubC5uZ3V5ZW5AaW50ZWwuY29tPg0KPiBDYzogZGF2ZW1AZGF2ZW1sb2Z0Lm5ldDsga3Vi
YUBrZXJuZWwub3JnOyBwYWJlbmlAcmVkaGF0LmNvbTsNCj4gZWR1bWF6ZXRAa2VybmVsLm9yZzsg
YW5kcmV3K25ldGRldkBsdW5uLmNoOyBuZXRkZXZAdmdlci5rZXJuZWwub3JnOw0KPiBLaXRzemVs
LCBQcnplbXlzbGF3IDxwcnplbXlzbGF3LmtpdHN6ZWxAaW50ZWwuY29tPjsgTWFjaG5pa293c2tp
LCBNYWNpZWoNCj4gPG1hY2llai5tYWNobmlrb3dza2lAaW50ZWwuY29tPjsgTml0a2EsIEdyemVn
b3J6DQo+IDxncnplZ29yei5uaXRrYUBpbnRlbC5jb20+OyBLZWxsZXIsIEphY29iIEUgPGphY29i
LmUua2VsbGVyQGludGVsLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCBuZXQgdjIgMC8zXVtw
dWxsIHJlcXVlc3RdIEludGVsIFdpcmVkIExBTiBEcml2ZXIgVXBkYXRlcw0KPiAyMDI2LTExLTI1
IChpY2UpDQo+IA0KPiBIaSENCj4gDQo+IFRoaXMgaXMgYW4gYXV0b21hdGVkIG1lc3NhZ2UuIFRo
aXMgc2VyaWVzIGxvb2tzIGxpa2UgYSBmaXgsIGJ1dCBpdHMNCj4gY29tbWl0IG1lc3NhZ2VzIHNl
ZW0gdG8gYmUgbWlzc2luZyBzb21lIGluZm9ybWF0aW9uOg0KPiANCj4gIC0gSG93IHRoZSBpc3N1
ZSB3YXMgZGlzY292ZXJlZCwgZS5nLiBoaXQgaW4gcHJvZHVjdGlvbiwgaGl0IGR1cmluZw0KPiAg
ICBkZXZlbG9wbWVudCwgc3l6Ym90IHJlcG9ydCwgbWFudWFsIGNvZGUgaW5zcGVjdGlvbiwgTExN
IG9yIHN0YXRpYw0KPiAgICBhbmFseXNpcyB0b29sIHNjYW4uDQo+IA0KDQpGb3IgdGhlIFBUUCB0
aW1lciBpc3N1ZXMgaW4gcGF0Y2hlcyAxIGFuZCAyLCB0aGlzIHdhcyBmb3VuZCBhbmQgcmVwb3J0
ZWQgYnkgY3VzdG9tZXJzIGFsb25nIHdpdGggb3VyIG93biBpbnRlcm5hbCB0ZWFtcyBpbnZlc3Rp
Z2F0aW9ucy4NCg0KRm9yIHBhdGNoIDMsIHRoZSBFVEYvU09fVFhfVElNRSBmaXgsIGl0IHdhcyBm
b3VuZCBieSBjb2RlIHJldmlldyB3aGlsZSB3b3JraW5nIG9uIG90aGVyIGNvZGUgbmVhcmJ5LiBJ
IHRoZW4gY29tcGFyZWQgYWdhaW5zdCBkYXRhc2hlZXQgYW5kIGJlaGF2aW9yLg0KDQo+ICAtIFdo
ZXRoZXIgdGhlIGlzc3VlIHdhcyBhY3R1YWxseSB0cmlnZ2VyZWQsIG9yIGlzIG9ubHkgdGhlb3Jl
dGljYWwNCj4gICAgKGUuZy4gZm91bmQgYnkgTExNIGFuZCBub3QgcHJvdmVuIGF0IHJ1bnRpbWUp
LiBJZiBpdCB3YXMgdHJpZ2dlcmVkDQo+ICAgIHBsZWFzZSBpbmNsdWRlIHRoZSBzeW1wdG9tcywg
bGlrZSB0aGUgc3RhY2sgdHJhY2Ugb3Iga2VybmVsIG1lc3NhZ2VzLg0KPiANCg0KVGhlIGlzc3Vl
cyBjYW4gYmUgcmVwcm9kdWNlZC4gSWYgeW91IGV4ZWN1dGUgcGhjMnN5cyBiZXR3ZWVuIENMT0NL
X1JFQUxUSU1FIGFuZCB0aGUgUEhDIGRldmljZSwgaXQgd2lsbCBwZXJmb3JtIGNyb3NzIHRpbWVz
dGFtcHMuIElmIHRoZSByYXRlIGlzIHNldCBoaWdoIGFuZCB0aGVuIHlvdSBhbHNvIGhhdmUgcHRw
NGwgcnVubmluZyBpdCBjYW4gcmVzdWx0IGluIHRoZSBQSFkgdGltZXN0YW1wcyBiZWNvbWluZyBv
dXQgb2Ygc3luYyBlaXRoZXIgYmV0d2VlbiB0d28gZGlmZmVyZW50IHBvcnRzIG9yIGJldHdlZW4g
dGhlIE1BQyBhbmQgUEhZIHRpbWVycy4gVGhpcyBtb3N0bHkgbWFuaWZlc3RzIGFzIHRoZSBQVFAg
c2Vydm8gYXBwZWFyaW5nIHVuc3RhYmxlLCBvciBpZiB5b3UgdXNlIGEgc2Vjb25kYXJ5IG1lY2hh
bmlzbSB0byBjb21wYXJlIHRpbWUgYmV0d2VlbiB0d28gcG9ydHMuIEluIG1vc3QgY2FzZXMgaXQg
aXMgdmVyeSBzdWJ0bGUgYW5kIG5vdCBlYXN5IHRvIGRldGVjdCwgYW5kIHRoZSBwb3RlbnRpYWwg
d2luZG93IGZvciByYWNpbmcgaXMgbmFycm93Lg0KDQpUaGUgdGltZXIgY29tbWFuZCBzeW5jaHJv
bml6YXRpb24gYWxzbyBpbXBhY3RzIHRoZSBsaW5rIGNoYW5nZSBzZXF1ZW5jZSBmb3IgbXVsdGlw
bGUgcG9ydHMsIHNvIGlmIG9uZSBwb3J0IGhhcyBhIGxpbmsgY2hhbmdlIGF0IHRoZSBzYW1lIHRp
bWUgYXMgYSB0aW1lciBjb21tYW5kIGlzIGV4ZWN1dGVkIChzYXkgYnkgLmFkamZyZXEgZnJvbSBw
dHA0bCkgaXQgY2FuIGNhdXNlIG1pc21hdGNoIGFuZCBub3QgaGF2ZSB0aGUgZnJlcXVlbmN5IGFk
anVzdG1lbnRzIGFwcGxpZWQgcHJvcGVybHkuIEFnYWluLCB0aGUgcmVzdWx0IGlzIHRoYXQgdGhl
IFBIWSB0aW1lcnMgd2lsbCBiZWNvbWUgb3V0IG9mIHN5bmMgd2l0aCB0aGUgTUFDIHRpbWVyIHdo
aWNoIHJlc3VsdHMgaW4gZmF1bHR5IHRpbWVzdGFtcHMgdGhhdCB3aWxsIG1vc3QgbGlrZWx5IGFw
cGVhciBhcyBzbGlnaHQgc2Vydm8gaW5zdGFiaWxpdHkuIFRoZSBlZmZlY3QgaXMgc21hbGwgYW5k
IGhhcmQgdG8gc3BvdCwgYnV0IGFjY3VtdWxhdGVzIG92ZXIgdGhlIGNvdXJzZSBvZiBhIGxvbmcg
cnVubmluZyBzeXN0ZW0uDQoNCj4gIC0gV2hhdCBoYXJkd2FyZSB0aGUgY2hhbmdlIHdhcyB0ZXN0
ZWQgb24uIEZvciBkcml2ZXIgZml4ZXMgcGxlYXNlDQo+ICAgIG1lbnRpb24gdGhlIGRldmljZSAo
YW5kIGlmIHJlbGV2YW50IGZpcm13YXJlIHZlcnNpb24pIHVzZWQgZm9yDQo+ICAgIHRlc3Rpbmcs
IG9yIHNheSB0aGF0IHRoZSBjaGFuZ2Ugd2FzIG5vdCB0ZXN0ZWQgb24gcmVhbCBoYXJkd2FyZS4N
Cj4gDQoNClRoaXMgc2hvdWxkIGJlIGNvdmVyZWQgaW4gdGhlIGNvbW1pdHMsIGJ1dCB0aGUgUFRQ
IGNoYW5nZXMgYXJlIHByaW1hcmlseSBhZmZlY3RpbmcgRTgyNSBkZXZpY2VzLCBhbmQgd2UgdGVz
dGVkIG9uIGEgdmFyaWV0eSBvZiBkZXZpY2VzIGFmdGVyd2FyZHMgaW5jbHVkaW5nIEU4MTAsIEU4
MjUsIGFuZCBFODM1LiBUaGVyZSBpcyBsaWtlbHkgYSBzZXBhcmF0ZSBpc3N1ZSBzdGlsbCBpbXBh
Y3RpbmcgRTgyMiB0aGF0IHdhc24ndCBmaXhlZCBpbiB0aGlzIHNlcmllcy4NCg==
