Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797638029;
	b=S18SrpTObFdLPGErgh8ZFr2X2/3hCom2GDDZDJikj/BRWs8M9+lBtxcuXTs9TEo73L86
	 WtgmQG2gf37w9ZMu7F5GH1bARpQpj1+QhBL+8A/xAQuwikHMl95bqh0XYm9ayfmKluDIK
	 oJ3ER5h2mo96cmIugCXdWsKdlvlek8mLgYTcBWe/Ot0C3hwzQkZl+TEoUmDrkCLq0vvf7
	 SCu577IdFixHtu14smc6zHuyjaOFrbiA2ScyU8WWa/bNsWYrM6SILeLl4Uxaj6QzmXueZ
	 AYLJYrDHE9W1HkdCiU2OGr4les2LXcIaOlYHty4LVJFHokcWRaNoaXwiIyVsD7lMffA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638029;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:From:To:
	 CC:References:Content-Language:In-Reply-To:Content-Type:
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
	bh=dNzKCU61mbkZ6Lu5yAjhbddf6mbpkoBxq+p868FWhqk=;
	b=KoCIxpPTSvboEzLYvK5EGW3lWMcCeIHOKhuaTUSkMz/fMTKXgBBhTDss8A2bY62jOQAc
	 y0NfeZzsQr5P60MNvNS64QvvrGFZaMeGxKy8EfrPSYFsSSyy2xKnDdBS3dPp9WAKpCOFe
	 NP5/nBUaAvDiAvQwspEo9byoLWMisiY/CVf6h9doezffKFgSjZww6Np7hmcCNhsc24lSE
	 qk8BkmvmzUtpo0FqLsD8xUCsI9mEQz9V4gd6cdgId4uKHZdUZFFP8r6Ft5eFK2dw/25fX
	 gjIEHL0FaSHbPU9Yt9zHe9nGXqgQ8FRNhALl4L+p+QqcMBo+sJDXAdzfxaCltJKDECQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KanLvUNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EA9606A686
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EA9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KanLvUNt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638029; x=1829174029;
  h=message-id:date:subject:from:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=dNzKCU61mbkZ6Lu5yAjhbddf6mbpkoBxq+p868FWhqk=;
  b=KanLvUNtBz9P8GC0M2ehBoTBEJWm4Qq67QAzy6kW2/WRUDfIxs+ChKDe
   HKIwWMBqVVPVRdsvdLAucptLR0/pHrApFH8pDcjCeJO8EitnRv/+eEGca
   /ywUb6Lb7ZUDdLlWgGtuinN6fyt+DNrFGVQ6hmFovtVn0/Rr1cHF8pNTh
   DaOpz+FyrsbdmuVfUzh8gE1mK7c5sSZxhXRWKe+RU0QCc3y0JbJCtlByd
   9RxilIl0ASgbbfa8ZBSuTZFp/5H7ExcINwq6tCphi15JtKWxZYDLk9Q8L
   C4jIGA49+7XLu13/nrf48Rmlw+5EyS8zoxnn+M9wKVfU0ycbGQffRj7ft
   w==;
X-CSE-ConnectionGUID: Z96+dySrRgyyy6AUR22KLg==
X-CSE-MsgGUID: zy15GUljQKO/++UJNnv5sQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6786666"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6786666"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:53:48 -0800
X-CSE-ConnectionGUID: 4cUO6qZdRIKL/9V25Ofdcw==
X-CSE-MsgGUID: UB7B6+PSQTu8jgeEXFXHJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18319624"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:53:47 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:53:47 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 15:53:47 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.45) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:53:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v9bk9WNhq+qkAwf9ZXgEJByYSKFeT9WviF5XNksFCUCAsVe+G8d4LfRhLemXkoyHe/J3bKrEFs/UNnjJKYX8+of3cKYMU8iSrrFZpeIn/eKQKWW2ND7usRvTjRF3Rn7X8DFPVzhxYoubRiyb1T4cNwCp/4CmBbqrMPdrE9lmbQB6OvEJCLPb/+J0/lHrIhWJYcVriWU/xbqA51Wx2KPRaT8oeIyYPAjQreeAAmYlYAxbYDuNdSZFGp31lsE+b7/g3O+41S+KrfneC1xK4U02aCRKgfv6WpxEddQCqGjQVDAR3VCBz3hutq0UOajS5B7U/3+tfSZ9AQtonfOoy80LHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dNzKCU61mbkZ6Lu5yAjhbddf6mbpkoBxq+p868FWhqk=;
 b=OeoerMfwuUgzgGq41MgDzlZFDUNlXulu1RQySo+GPJv01S2qERCuHPJ4/yMX2Rb/JD0xTEceOgG4iLiA/hJT920nQgjT6PLvEhgmV9UjPDUMDEQunWWjZWEmOxF8bcfKoHxj4oLxsS89+K5XUrGwP/VkcUZ/n5BRzliNahl0TPwKXRUsi3weFPtdLKS3jeAGJNJyXbfifQeRMTblzagky2mY/zJpZHpCTph0isD5coBoWhJSTd8B5lzLSafRMEK2xujPeUuHP2lAfttEEEwHR/eEjWfHi4mvuz31sLGmD4a91MD81yIQI5jd752FLQvao1/yO5Oq+XvCoL5bPDzwRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by MW3PR11MB4553.namprd11.prod.outlook.com (2603:10b6:303:2c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 23:52:07 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 23:52:07 +0000
Message-ID: <a24300e8-751a-4157-bee1-8f9bf2f88b70@intel.com>
Date: Fri, 18 Dec 2026 15:52:04 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000: always cancel the reset task in
 e1000_remove()
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: Joseph Telaak <joseph@telaak.dev>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Joe Damato <joe@dama.to>, Jacob Keller
	<jacob.e.keller@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>
References: <20261203-e1000-remove-reset-task-v1-1-71d6e9464dc5@telaak.dev>
 <d0c32c93-d745-4efd-ad71-75a0b52cd775@intel.com>
Content-Language: en-US
In-Reply-To: <d0c32c93-d745-4efd-ad71-75a0b52cd775@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0232.namprd04.prod.outlook.com
 (2603:10b6:303:87::27) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|MW3PR11MB4553:EE_
X-MS-Office365-Filtering-Correlation-Id: b8a1fb45-ac6e-4b6d-456c-08df5d61ec68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|1800799024|376014|23010399003|366016|10067099003|261026121527099003|921020|4143699003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: jJsjxd9VMT6/C4PZRBoTopWYZrjQ/riQRki89RCPalOxdpNRyw6sv0upAWoNx3G3oJwkzUI/pa6O6CLcHdG1ThUovB1MkXod4ZBaYi4eJ0ePJLvpLwNQPMzPGntnds6ZJBJeSlrzOJVNC0w1izDHYbBuHpyvcpNAtyatnz+pnbYHxylO0ZmFnkNPH2V5XUhXrzD19vOO3YDyyxPssGT08UuidmxBCRi/gEKt/IYR1OQenKTXK07riEoqOwfzkIPCJHecPXwv22B3d9uyzdAfgchGb6RIh1KqWImgU1bSPAlSOzuLzjIb00k5BRAc1Rzx/CnynlAy5yyTLu8/fI28YOD4XEjWVSPqQQnTLHr50W7YKz+h2B8aNUkxbV9Gzm41AhIZab4NuRNH2DTHP0c+EDvx4etOPI4fLPksnuhsGRt80NTOjciNqLxxYBdGE1OaFuNaERHYkUSwrdlFouL3MP5b1A+PhEQ6ivv7b5HhgsxD2suKnSQCgCiWSxKDZKfJSB0hbxXPh9h2YIXU2m8qfhnq6yM2Tbew5Eb28sdD5aKtpwFTZ3Yv3T3TgpbQhMPeKAcx+ajTENv62QeuW3aGQf/1mMDvC6U92ytYVWV9dhpEYbCPyMs/XWZfJRbewLrnkuOt9v1E/MVgVFCjkUSYhk+AlYr3IazbqwvXiaI3InaVAacien3pd9QQPl+HAppV7NVukM095XuPdpTfkoN38Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(10067099003)(261026121527099003)(921020)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0pEQlRXTWZIb3pHcGp1U0FNZVBxbEFhalJUU2pCVlNwMkMwNUxTRExDOHp0?=
 =?utf-8?B?ZWEvSTYxaW1zek16d2dWLzRmV2R4SFE2MHdPTWpjdWcxMUZNdUxhRVJ0Mm1r?=
 =?utf-8?B?YVlkUk9KR3hHV1ZkSVlQWHoxWXBqcWFoV3BSSGFHUStFLzdFRHRBcjFqbm1F?=
 =?utf-8?B?cWZOWTgrSGhWUzRVWDREcDR1Njd2ZnMwdDNyQkdkTnNydTNEQWNTendCaWRO?=
 =?utf-8?B?RjhLN2YwM2NraCtMb2c3OXF4UVFrcjBuWXZJZ0h1b081cUJXVmdLdjhManVo?=
 =?utf-8?B?Vmd5ZnJsRUljMWpqcHlNUnVoVWpYUnJ6ZTY4RHl5YWszT3ZnM1o1Q0dTUTM4?=
 =?utf-8?B?d2JxVmtWYWxZZ0FhSjQvdi9Ub0szVWpMWDFaaFN0ZEZhV1BkdGtKelpaSVcr?=
 =?utf-8?B?S2dOcHZWN3lFOXZtKzM2UThXL2kvTVduazlOU3JTdjF3Zk1oaG5qTEdxaGdW?=
 =?utf-8?B?RUFjbEs5cVhsK2FSWGxLay90NUVKN2cvT2FBRWEwWG1RT2YrU1pRMUtuKzhn?=
 =?utf-8?B?WGxQaHk2OEMxS1AreTJqaWNqOXF0MjJHMEJkeGxudWtpaUQ3eTkzYktybUdP?=
 =?utf-8?B?ZWw1VXY4MjFiYnJCYlh5R2lLcElJRUkyU0ZBM1VKWDZoRlBNRUtNa2ZSSDFU?=
 =?utf-8?B?R0RlQ1pUN3pKKzB0aUVxcngrbHZaUmlzOEkvNjVpRW9ManlrWUU1WTBCdFVk?=
 =?utf-8?B?TytydW5uTTJRWm1CcGlJUXVrVi9jR1BiRmVnM1Yxc1NRSHhpRWlKUnhEUW1E?=
 =?utf-8?B?VEtLQi9jem5hc1gxdGhJb0JRSXpOYmtSUDUyaU1VbEkzZS9rR2JqVHAvSkVX?=
 =?utf-8?B?N2Q1ZExYNW9RYU5sMUpEbFJDNUpIZUp1UlBiQTZNQ1l5TXI3S2RUSUNPeXFa?=
 =?utf-8?B?OE5iWkFoeFJMRTBCUU5TVTd5bUx3dUJtb3NhWjZMOGhEbWFxSWFkRHN1cWY2?=
 =?utf-8?B?K0xab1MvZFZWQytMNE00YUZScGNHVEk0UlFDTXR0WUcwajNTZ2RNOExySWZh?=
 =?utf-8?B?ZStmU1ZJU25udlZNZ2pIZ3FOcmFYQU9meFYrZEFieWZtTUU1dktHZGRVYUx2?=
 =?utf-8?B?WFUyWkpxT0dLUnVBK2tJTHBwZCt4Yk5PMmc2U2JETWNsZW1jTlFKSjc1T3NB?=
 =?utf-8?B?RnVyVlhlVGZibENpUy9mNFVBMEc2OVZNNGd2K3lEbmpmYVliOU0wdVdPOEZK?=
 =?utf-8?B?dENyalJWWGwrRVdDeEFKcXN1MzgyZ2JnUWJiQnFkTFFFMGlWNUhiZDBnUkda?=
 =?utf-8?B?cURZNjllaldVRnRTNldyVEY2ZVRnbGVwaE1iK0I4UHFZNUdaamFRWVlZajlo?=
 =?utf-8?B?QndzUG5SYlJiNUhvQ1N3Q1FOOHF3SWVMckQ3MTFRN1dlOFpzUlFla3ZVNjlD?=
 =?utf-8?B?aEREMDRFRzVHeFpLZGREdlNTZFJTNitSSitVR1RQWlBYZWxBckJFdktwVTAx?=
 =?utf-8?B?YkZGRXh2cVAyV3puRHltdklaZlZGWWp1RzZaVUNoTkJMNW0ybFN5cEN4bGJJ?=
 =?utf-8?B?QVArRWZzcjVqU0puUmI4OGFkSitmN1VVcFRFeG1hODBxd09ONlhQYTlwTlNJ?=
 =?utf-8?B?STlNQ2ZLaDMvbTBya3JIMmZrakxjTm5xWDI1bC83Nm5VK0taME9paENEMEt3?=
 =?utf-8?B?b2pKcnNUeFFNc0dSU0t6TC9KRjZBWkJJaVVsTXk2VzRiaXltQndxM1JFMjZ2?=
 =?utf-8?B?K1lBb0ZFS09CWUoyWWlmOXVoLzg0M1JKN0hrS0UzODExdFdmK0VUZ0d2RjdP?=
 =?utf-8?B?dWJuZ29OZ3I0TElnNXA0SmxiRkZ0OWhicU4zZml4R0tmc0lkc3ltb21CbVhl?=
 =?utf-8?B?aWJpWFFMaGJMQVE5S3ZiZnM1TUd4MEdIL3VSS0NuRFNtSXZTWkIvV1RaemYw?=
 =?utf-8?B?UWhTYVd3U21Da0t1VXB4SkNscTEyREpOZ2djMXFGUXMyWDFmdkVBQnVtOUV0?=
 =?utf-8?B?Um92NFkwazcwRXJ6eUtHKzdVUHZJa2JWazMzaG9TU21vNVZrN3VqZXY3QnR6?=
 =?utf-8?B?K2RVTm1za2NKdklWK0pPZHBlSGw4d2loakhiUitBL04wc2hrNTlzNHRheCtX?=
 =?utf-8?B?NEVUbkVOM0NsaDNCMEhwN25XcllHSlcrb250OUhDbWtFb3I0NGVGRjM4REVT?=
 =?utf-8?B?TFdXcW8zNkt5V3Q2RlFHVFZwRTBBbHcxb2paZHF0dnpkN1JJSzFINDBQOVJV?=
 =?utf-8?B?eGZ1VStOUGpTdEtTV1A0QTN6eGJJeGRaT2xQWVhOOXRCUTZBc3QzcGt6Yk84?=
 =?utf-8?B?eXNkODY4UnNtL0k3UnZ0Q0hTWUNDMXVwYWtPQVdaaEMvbEtXcndRQXZwVit2?=
 =?utf-8?B?Wm1WNnNvb0FyTWZ6bkxvOWR1K1k1d2tpUlorZzJwOEtSQkZOK2E0QT09?=
X-Exchange-RoutingPolicyChecked: EwzGIdPbrfPz+HElshZ4+8qaiYLlQs9cyPESy+6Op57vN/ul3aXaZYbuPTy0sLtMB56Y5rrPvgQ7TDZR3mv3E5mf3JN2NbqFf67VyLeSwL7tQM982JgobTJyjRZRW1ZiYXzLijFE0WONDve3jK3dZ6rvjtXbyK31PQC/6syjU4MA+m3GpThqzaJUTkTa/yFAuEOpXsJwWLwgzmZGuvXQ6yr09Av1OhGmCbK1pFWqEQfWEHKucLqC2lLZi/f8cOvE7IEk+EASpA0RPY9Wk5jZBrU5LjPTpqnqRvTFT97GB5+AJsQHwmgs1tAYyakEQ+lcCIFxEatJh3vfmLy92CmK1g==
X-MS-Exchange-CrossTenant-Network-Message-Id: b8a1fb45-ac6e-4b6d-456c-08df5d61ec68
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:52:07.3525
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6PILpMy1zpU7ULqcvTIif3ARAZTZXb7Y1mr+XKEfP5yqPDJdOkrzxL9fcLuBCgGQfjFEV8ebSRhnaYISRr8+Ravj/GoH8CJhccqzaXVPB9I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4553
X-OriginatorOrg: intel.com



On 12/11/2026 2:34 PM, Tony Nguyen wrote:
> 
> 
> On 12/2/2026 10:14 PM, Joseph Telaak wrote:
>> e1000_remove() skips cancel_work_sync() on the reset task while
>> __E1000_RESETTING is set. The check was needed when the cancel was in
>> e1000_down_and_stop(), which the reset task reaches through
>> e1000_down(), and it stayed when commit b4a8085ceefb ("e1000: Move
>> cancel_work_sync to avoid deadlock") moved the cancel after
>> unregister_netdev() in e1000_remove().
>>
>> Every other path that sets __E1000_RESETTING runs under RTNL on the
>> registered netdev, so after unregister_netdev() only the reset task can
>> hold it. The check therefore skips the cancel while the task holds the
>> bit, and free_netdev() can free the adapter before the task clears it.
>> With __E1000_DOWN already set the task holds the bit only briefly, so
>> this needs the task to be preempted there.
>>
>> e1000_remove() does not hold RTNL there, so cancelling the task, which
>> takes RTNL, cannot deadlock. e1000e also cancels its reset task
>> unconditionally in its remove path.
>>
>> Fixes: b4a8085ceefb ("e1000: Move cancel_work_sync to avoid deadlock")
>> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> 
> Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

Hi Joseph,

Could you collect the ack and resend targeting net?

Thanks,
Tony


