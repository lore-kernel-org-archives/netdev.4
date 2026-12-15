Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797376421;
	b=FfmfKF7mnocvAKwXbxM9z8AtljfeBXRKiRE+kGz7JVIx1jMSpukbCHbRVntNSYc9H5NJ
	 h8GD9hF+1muRPY+0Q4zmi2skQ10HRimfpyOEo8ec4gS9ZaT7JhIkpnIvSppsAfWdhFFl+
	 1oeRTJQCs8107r/nf92XMbdxWaqp53wPtmowv2p4Cvk+XUTq77i4e8N0QleFBI2N1ikYO
	 h2RcljZt+//b5yVfF9U24geUvqBiRANGtlHtj11F0aElF2uZdiy4ZpAKXUMAlQk3N2TQU
	 yig9rvtZFkZtRXfkQhDrGsvZLIZEA3xT66WVGLT6YGIAVFCZR+r4h9wX6pjDvm4bS+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376421;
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
	bh=aOW49BO4mi7Wdr8uIfV4vVfVgcAknC7TgyVM0eL5Z7o=;
	b=tr0TNwN6g08xc6uTyuabiBlOpHeQQXVHeWpRq+FrDGhKdwdz1h7E7vvovnoT0IDl9p8Q
	 sV8dV7yvO2jDkwUiQOLojeJ/AJyMMw3518qRDcC0+GEzIeDuYBnETknFNBrhWndRNJQl+
	 hfJxPpS0RoTEOHxzZjgsaWI07JcpN12zGpIVm/5whh5OVlu92X5iPIwIDP+0A7xWzETbE
	 4HHiO+lhT7gmgypFcd2WOHvEIPeMo1kee7/KsYP8SOUr+JmrU68nRbCQ6cBaAjxljOvVX
	 cZCoxdqAeU4/4BP0UBEJgjzjR0xy0g/YH0bWiiArh98qq1rcVoQaPVqOqU6lFW/GjQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QeJg+8r0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CEC606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QeJg+8r0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797376419; x=1828912419;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=aOW49BO4mi7Wdr8uIfV4vVfVgcAknC7TgyVM0eL5Z7o=;
  b=QeJg+8r0n36s00NFKUWr2p3H9jlTl4+buHiLRuj1kqx9A8FkWE6R8YSX
   mDKKyociKnyRG25Mi9aLPRjn+dXph0u2qR+0lCubHUgGYBIpEzcn8BEWb
   2smsdXx+kXfxM1kF+6JdX7gTvdQ69qDrK3DodMs5HO2VLZ5jITc8i3xJ0
   fwgU34ubTsQD51mvkfUJ+7Q3OFR/M/q4+3BpWSQ0OALkUf2wbY6kCo2hl
   0QTbgKLqKTJI7TOx/xCIfsmv+wnYgbOcnZuzRQidElncl1rtgA0QuTGeH
   E/Y95FbWj6Zy4xDH1dkuEOTDFUUrHJA2BJ9LmsQnJqUvZSBxO8iQt+A2f
   g==;
X-CSE-ConnectionGUID: Yjo5tU40QGCNVY3jIcTaVg==
X-CSE-MsgGUID: FAd2Go5yR5iY2SlgiO311w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6344963"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6344963"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:13:38 -0800
X-CSE-ConnectionGUID: WC19btjtRxesLQDSIs7Q7A==
X-CSE-MsgGUID: WbEzriyDS+CjIKa8EuU9CA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17103679"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:13:38 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:13:37 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 15:13:37 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.6) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:13:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gsWQfC7L54mdhnT1NxVDwhxKIm8tf1QVc/I+uCGNVl8LwdTze/YutuR2e8Nd4e55vd04ZJQKTjNluiT8qyo7gwreZbq91kpT7cYgtkHPlPVSVlffGlgzpW50Ff3Hmz82L68BaRxfoG8vNNRb/hpdImaM7QRG28kGbrhQwTAt62Ocq0eaQx/bZRSydDgLs4S3fX5GP1uYTCF3y9D9sR+nJ8SkrFOrrbKk0sZJEQD6EEWvuwbWEtYLKcPLMmswRIaZQvpAOeZMMwdMIty1P2eXSwGTJSlEFOjzSjLnKhzGmSDTKS7A7V+DdoJc4hESAwRKzNUoBR/lhixvnGhW9y8nSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aOW49BO4mi7Wdr8uIfV4vVfVgcAknC7TgyVM0eL5Z7o=;
 b=Ztu2t+ovJxK5yNO2KUtlZ2uEl9O9wP4aP8qiASENcanuzjUjUig8DB7UZp+0tzUkXRjRzKU0IxJzNBI5399PqUB4UocS+5zfTY237QRPmvf14LsIQSjxkWB1ZpjFxLR+TZZp7ktn6o5/5/ok1yP9ugxYZG3CeywdIaG/nQER4gGbbD2wT404oZRxLlpVT5PFiQxTnvuy8HNzLAhw+PYTa9G0Mykc0KMdauUSqmTtNauKkO1kMhxGERBUOmz8fC55I6t/L6SafuVjXNetD2/RRcirJBuLbZ+DQm0ijSwhJPtpoRLXlFzTzjq3R4sOW3FEuke/f3ESY+kXfxyy/ZOO9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by IA3PR11MB9183.namprd11.prod.outlook.com (2603:10b6:208:57e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 23:13:29 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 23:13:29 +0000
Message-ID: <e9645547-a519-4f85-a6a9-bcf942518be1@intel.com>
Date: Wed, 16 Dec 2026 00:13:23 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v8 00/15] devlink, mlx5, iavf, ice: XLVF for iavf
To: <netdev@vger.kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Aleksandr Loktionov
	<aleksandr.loktionov@intel.com>, Michal Schmidt <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>, Jiri Pirko
	<jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>,
	<jedrzej.jagielski@intel.com>, <anzaki@gmail.com>, <brett.creeley@amd.com>,
	Petr Oros <poros@redhat.com>, Donald Hunter <donald.hunter@gmail.com>,
	<cratiu@nvidia.com>
References: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB8PR04CA0005.eurprd04.prod.outlook.com
 (2603:10a6:10:110::15) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|IA3PR11MB9183:EE_
X-MS-Office365-Filtering-Correlation-Id: cc153455-14ee-4df3-ccb3-08df5b0107c4
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|23010399003|1800799024|376014|11063799006|56012099006|18002099003|22082099003|261028144727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ze0gDWQy7YcjSw2nJLGMGiMDrA4IecVodux4KYn3Fpe29OV7urTFDVo0ZvStacvO7uTdTop98Yu/91+Msx3oGZL5Vg+ZOSSPWWbYott6dQryNvEK1kGX0y4ugxAEQwFQcQEI3866+caFmhGPNuSGPfHSy9mCpVz6n1zMi/E4DVaYZkt2BXSx8rwAC/2KaOu8lAaDPBgELg93s6rQcjiZO8JomBWYgYyvo20yn52PksBZKRZ35Gi3aHaXvVX1vYV3AZYZGkLLmXNHvJVjdwYz33M6x7j4xPa7lCM+B+1oaRa2AsFMd9hXBwPgX8tG8G3/q3o7T2E03YX2a9t65jbCHalZK0SpBpWy/GZE/2YhWeu4tsqsWLDnvFbG2hWuGgy5bksJPoeFXQ+z+GNyrzgwaPtJj16keoUAM5eqeXagilQA2tyA/LcD7eteT2Jtf0kh0LC0SUwfG0Ds3dl/p/brIWSKZayP0cOiG6qaGQr45y7ijhKqJt7PaVpeKXJjNMeKWDuqOovHhv2WIE4jf16dTDN3ZBM/9+2CnGZYrM9wxc0jtuSZurRdlgK9ndZmoAT2T9KNhRpwPKqEzrlmWyjfIXm44qVycSeZlGqq+za6O7bi/6g9W9yjAefGa+wTcjVgEnndkE309Madz3+6oc4V+A+GAIbP0US2Q9CC67FR+48=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NWVZanBESUZBUlZ4cCs2N0VQYmViTTlOQmNXSTFJdGRjMUFFbmJFdDFuTzRr?=
 =?utf-8?B?bldKNWxQM2pkYnR2MldVTW9kVVJvTWlJbEptOEU5ZmJwcjJMTUlvYldhU2Fj?=
 =?utf-8?B?N0VKaldCVGJQL1Z0Sk52ZFZCdVR3ZFMwYjBhREIxb0g0bEVmOWpydFdPZUxr?=
 =?utf-8?B?OTdrR0QvRkV6WFdYbU45TmNHMTZka1Frcjd0Z29aeU1NcHdwTFp4L3VYZXlP?=
 =?utf-8?B?Q3BsS3orLzUzV1M0UjVpeU5TS2xBdjRxMzFpN0ErMmlXYjliazU0YVg3eDlU?=
 =?utf-8?B?N3RWT0VXWGVPMW9TSk44ekphbXdwMklaaDMwM2xGL1R2TWF4bjgvUzNsZGNl?=
 =?utf-8?B?SDNma1NQTHZnbXRZSFFXeHNBc0Y1b1FKRFNWTnRNMEgvYmg1TjlDUUlCRnlK?=
 =?utf-8?B?dlRKSHlLUVF2d0NLeG1SWE5xdTZzQUxIcUsvMlp1Y09GTmw0V3FlOVlxVDh1?=
 =?utf-8?B?M0FaeFJpdkdEMHYwbCt3d0tEUW4rM1JTYWMwWjIybmhzblpFaVEwZ2dMUE16?=
 =?utf-8?B?Vk9iOTFFMCtqVG1kM1U1NElaMmtpU3EvNUtWa1JNMlBjWVo0b21XdXVYVmpK?=
 =?utf-8?B?U2dVZUtXaHJacUVQQnZ2ek1JQXBTYjJyTS9UcXRzTFlMWXdDeFc4RVZKZjhK?=
 =?utf-8?B?Y0hQQ3R6YVo3MExTR211VzBjb2pTVFV4OEJmUmJ3NjB0YkNuLytjeGZRWjRq?=
 =?utf-8?B?RWxOYzRpSmdmbDBCTlQvV0FZRHU1OEUxTExreXdmVTl2Nm5WLy9PREM4YUts?=
 =?utf-8?B?a0M4YjJkd29aYnBlZGQ4WnNLUXJTVGtQa0JibUFmbHFpTzhZUHVuZlk2Y1Rl?=
 =?utf-8?B?SzVtNUI1TDhuVmY2S0gxS0pHSEFOeUgxWEc3TkI5WllTUXdUSjY5b0NyU1A5?=
 =?utf-8?B?REFISGtYdHRYYms3aTFRdU1QV1kyOGtuYzFUN2xveEdvTk5pVXlIamMzemtD?=
 =?utf-8?B?S2NrcEFPSXJweVRyR2pUY3R2YTFoNmdUWWhjaWZKQ0pkQTZVK3RsWXZKKzBo?=
 =?utf-8?B?N2xCK2ZLUVZZZi9PNjdzWFYzRktiM05RaFMrRXVIR3NnNzYyTVg1ckRpaXly?=
 =?utf-8?B?NkNRQTRPVFQ2ZlNGY1NZZXRiaEN5bzU0ZWNpZm0vUlREMk5Ldy9uMlRVeUFn?=
 =?utf-8?B?Rm1WS1dmSEZQajhXOG1BblhHK0ZJSUtSUzBPMWtJdEtZR25IcDYyY2RkZkVv?=
 =?utf-8?B?cDExWE92K01sbEtpYmNrWjdWRG8vVmRJU3p2S0NXVjI0VTdFMFN3aVY4STFM?=
 =?utf-8?B?bHdWbStmajBzMkJ4cGxackdhZmJuRTRKNXRRTE5SbkFOc1lNeGozcER5TVJZ?=
 =?utf-8?B?S202Y0NIMjFseVpsSnlJbkM4RjFnK3BhQ2xmR1BJT05KbjZkRk1aQ0hwT3Fq?=
 =?utf-8?B?SjUwL3NGamxkTk1lVGZIaWluWm9qQzF5S1NENE1JWkxaYStmR3VwQVNYSzRw?=
 =?utf-8?B?RnBVa1V2a0VnVTY0RWJZSzBreThubTV2dTVJZC93Tnd1UngrSEp2SkN1RUUw?=
 =?utf-8?B?V0FGQUxQN2FuWDVTeE80eUJWTzlJZS9LUkRJVUJYaUdUbzhMSjhOQkMrMTla?=
 =?utf-8?B?bWNRdkdiUTRMTWRwUU5JNytRTXNYbmdab1NsMy9xenhIcEpYTkc5U01md1dT?=
 =?utf-8?B?b1pldmdOSTZOTmp3dmpBU2czcFRHRzVIRlhlOW1PNmhxaGZYNUJNSkJBcEZU?=
 =?utf-8?B?WTV1NjVyYnFTOTN1cjh6bFRDd0ZlalhVUTVNN2xCdGpTMEZqMU4vSHFFdENq?=
 =?utf-8?B?T1J0c2dENnBpOW9MdEE4Z3B0czdiaWNMV2hTR2QvN1lweC9WWWhlY2VTL2Jm?=
 =?utf-8?B?NGxMM0JpOFVsT0FUWUlKS0lpdmxnamxKZXlqYzQ2TlZsanRrb2xTMjVvN0ln?=
 =?utf-8?B?elE1Ulo3anFMOExZMWV5MThhOXZJRTVoQUtwQVo5V3RPL1pjMkIrTklCVkM0?=
 =?utf-8?B?WEd0L01nWjZFOTJuZ3hHWEE1azZHLzlOWTNLeGpQcW9zeEV0alVYSXFOck1D?=
 =?utf-8?B?bDVFM1diM05QdjNlS0RvR3VGNVVNVm1YZDIycXhIK0RGZWZBZkJKYXdaSGpz?=
 =?utf-8?B?T2t0UkUrRDFnR01pbWZoQjdrU0k2cHZXRXB1YVkyc0pMM3pqZnQyZGg4eXpy?=
 =?utf-8?B?YkZNWlBDZ1B4VzFyS3ppSUxOY3h2aVZsZ1d4UkowaFRHWE9jYnJyQmMyZUl4?=
 =?utf-8?B?NjlPSllMVkM5WVlDdDhZejJYbk1IT1lWM0FXT0ZRUTN4ZWllckNXSnFpN2N2?=
 =?utf-8?B?SExXdHYzT3NnVEJ5b1VUeGVIVmFOUWtMMmRkbUhkUStmWnlXR3dDcnEvYU5o?=
 =?utf-8?B?eFFrVzZrbWwwMmtkZDRzMmYvdVNFSW5USXlGTURzWWw3aHN5bVJacnV4eWxH?=
 =?utf-8?Q?3fH8RjjSWsHufiAg=3D?=
X-Exchange-RoutingPolicyChecked: PKYEqn3l5Ryoo/xOK1yGZPuDFhHTPop7WlPPjoXpa5pH2ucE1ZKGrRicnuW/sBxApXmF4g958Xs8SBdm7/jOgJ66hazamk0XGH5AuwvLw2n57xb2ni5ZrkPCklsdLGhgvw5H3FbU8OJkkQpw0Yat/4Yg8uXbVERzDxkRPhRV8laJm/rBu7SOOHFczKHe4opIWLbgc4vh61KAd+8uFYM+Jb06Z2tkjtmiAiGNmu1RsVC2f0g4kzSRSpLIF++ZcTM+WyPAeYCtkhg6M5QrN2dyzb+eT6l846AEi8X1XcTqxkh8OCQY4thd+yuof+8eTOEIVRppOo9cGP3oCjZjuHPe3Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: cc153455-14ee-4df3-ccb3-08df5b0107c4
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:13:29.4797
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p4WKiCCWEDE8xUKsdxMZTOTYbRxx7vABp8pfeuW/ZhDNLt/BROHR3jNpHcK3vKXKNdaPGui3szbHpm5rt8m07rK6s+DszJ7FWDszQ2pHnEs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9183
X-OriginatorOrg: intel.com

summary of vs sashiko battle:
I've replied to all mails with at least one non-pre-existing non-low.

summaries in patch 10 and 15 cover the most "controversial" of my asks.

summary: please merge.
