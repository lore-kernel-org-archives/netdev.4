Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798658909;
	b=gRYyKMiSFiLOSQO5WTSaPhsvlpmGMbA4V7byyQdEAkzbyqm9yDQumkRrIXYGlM1YF6dT
	 sJ9Nc9pdccZHcY6QSuUbnyPASFIi5JRMi/89X1dml+C7TRlf1LdHbrkQTEEUP4NPXLGqo
	 VE826X0ori2b989OHGJZeYOJp8xiVfQlWrDaHchsVZPdya0DNfyomOWm01S9uqTof2USw
	 9m6Y9Ip/7oSF4/fOal2HCYNPhT97U6ymwN1A+BREFcKOzMyYLZG6GHLdYHWo6qP7ImgIv
	 J+Nr1Yq15yDYi9r0G74RP1cjHVI1nLOC0ggKpPrzLZWOAf05dbyrKIZqEjJYzRtb7SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658909;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:From:Subject:To:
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
	bh=OTIAk2pJO8nNiL8IL6L5Vb/bKYZTPLpe6zQhQnRFH0w=;
	b=EvIAFVGfDcA0A2IkSTeqIxsmOa7aJw+ChQ21mIRBajejUOFK5MeTrTHzt2Jy+Onjj0Bq
	 ySG03FwxiaPWY2KUxGLgMgSVNNJiw36MVWT+YGloF0trngPmKhh0MDAtmxWE8iqBbLJ5W
	 0hWxVLCiO7uRfEQ6rQwZHoJ7tkzi8s0AkDRFRH2xz2q2HEwLPj6mQBVLc5SezhmjxQrHb
	 oY7vJp5uyox+jvgd+RDUmJzIdnpBoYdNpYRtA3yUSP6eZKgn3uWXti0Gjes/N+Xi79L8E
	 j2ZABdgB7NR9h/3RC+YpB77ZOizRiV2f9p6kq3ygDZHvBqw6GY0X0PydrzFFQrXQNvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L7xxhFo5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05F2606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L7xxhFo5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798658908; x=1830194908;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=OTIAk2pJO8nNiL8IL6L5Vb/bKYZTPLpe6zQhQnRFH0w=;
  b=L7xxhFo5RKUx9VT7upAcUTmKI1+GH72be9FIsT3G9S2KvT5vlni/ZKne
   u99b8Qpf8fmD6Tegq6XOLw2tCkoL2zjpJ7df5K6oaiRI2rskRkJqu6i3P
   YQoOV/3drjytglF4+iWu78eGKjUNnIggJ3SGhww7Mc4zLr5HPGpkMsPf5
   xQSD7+GIKlvKu2ESaWZap2eGNFNcpBNaIdWyPMx8KOV3/0Qk8QRgHnK/0
   9TI/v88ZxiLjaCx3BCxaCUHERFdrV4TimSGt6M3Ltcr+ujdHjXWHseuFy
   Rl9BV463lry+wdZ+t4xNvCnUoPtf8aT5zYumAzhZe5WyIsd7HWtxeXrEE
   A==;
X-CSE-ConnectionGUID: SwpygOOURcWTz7OyyNLyAQ==
X-CSE-MsgGUID: ErR7FtZTQsuwV3HOPjybag==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7608211"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7608211"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:28:27 -0800
X-CSE-ConnectionGUID: bOyT7OWdSKeS1ANn7gvKJg==
X-CSE-MsgGUID: PNpAZGp6SL6dqfckImy9EA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22400143"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:28:28 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 11:28:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 11:28:27 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.22) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 11:28:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=roYwS/f9IhxGaVAhFQMv3iCqspSUeAktQj9m0USXrtsdXKgP3PnEG0edW3TrIzPUTFIQjXo0OjEWxeyFX9t9b6l3pPTT1DQ9V8uns+vV2CGs65RRbSnZgPvCDTn9vsUCUp3C6r1iS5WxGOlG2oACC28EyUT7lKR/fGt1rmy7FrDzpjfVSO97+NZw62V/icJwhfca25CUDzX61S0F4myCj7SULalABsaofS9+RZ05gdU526hetEGiRAgJy9/Q1B0i2J/KUABGdCeqIGJCawsVD3X9j6gKyf7+Ai2r9+ViESylvT7i32YB8O4M3nJD9SXKqg+oX3JkSMh7Qf/1kKaR4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OTIAk2pJO8nNiL8IL6L5Vb/bKYZTPLpe6zQhQnRFH0w=;
 b=sY5hw6w/XBctB/GDzp6PhlgSHvaIy4EDzy30x1Ikbeq/db2TBMmc68GY5A92xKg7uyJrCvxVX//AsPIEFpRBATzz+0VCwqfE33BTwmvYvtFycUlHruyWvjHu8Zk9xUf8lAQXc3tRpp9w/pag39rrujeNJLJoRqEAbhu5FTwv3Vx6caWsty5aZjv14OtPZeXcuJX9hfiKmX3XXl3PAHT4+HmSCkemf7OERBh/sjrqHbOrQ8eOICdVnbULuUiqM/quFcSnpwiPWDFjVDk7eRNt0U+AN/Xk+KxWBieSGhWk6CVaJd1Mn8ob5duz94A3mob0jgHQOY+YA3Y4oE4OJj15JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB8546.namprd11.prod.outlook.com (2603:10b6:610:1ae::9)
 by SA1PR11MB9849.namprd11.prod.outlook.com (2603:10b6:806:4d7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 19:28:23 +0000
Received: from CH3PR11MB8546.namprd11.prod.outlook.com
 ([fe80::156a:5c44:2224:3951]) by CH3PR11MB8546.namprd11.prod.outlook.com
 ([fe80::156a:5c44:2224:3951%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 19:28:22 +0000
Message-ID: <8788d322-f937-4ea9-a790-b0909047ad93@intel.com>
Date: Wed, 30 Dec 2026 20:28:17 +0100
User-Agent: Mozilla Thunderbird
From: "Pielech, Adrian" <adrian.pielech@intel.com>
Subject: Re: [TEST] Intel ICE remote seems broken
To: Matthieu Baerts <matttbe@kernel.org>, Przemyslaw Kitszel
	<przemyslaw.kitszel@intel.com>
CC: Netdev <netdev@vger.kernel.org>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, Jakub Kicinski <kuba@kernel.org>
References: <d23dcad2-0829-4a71-b69f-d08207cbbfc4@kernel.org>
Content-Language: pl
In-Reply-To: <d23dcad2-0829-4a71-b69f-d08207cbbfc4@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0018.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34e::8) To CH3PR11MB8546.namprd11.prod.outlook.com
 (2603:10b6:610:1ae::9)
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB8546:EE_|SA1PR11MB9849:EE_
X-MS-Office365-Filtering-Correlation-Id: 73612471-bbdd-441b-c3c6-08df66ab113b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|261223233116899003|23010399003|366016|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: QZRHyry17CV1ctZ9KUE4fqCMy+N/H8+D8KOl1mHcf78TJmQhcqaj9bmXXO8PCZ29qzvcc/xcrpXUt/de8fbKD+xtEp2DNJMPFs19yxydZt+sQpbsmqW2VTf9R2SCUv/AXCLxBaI7oMAsf4vBKzgMkTowbIlWYSOSYePxuK2W9d6pS3awFpIzwGfdBVRmhWOn7fW/R0ABv74mjqiXcysYyoPRRwlLbIXC/omSvl1M3uirTEOIFbVIeBHCNuq7dXJcjEiiRFCbzHSP4rAUDwl57G5d7ur4esaARHps4eSCX1ls8EMnKoybppScHwC+TpQC3sS0C31EeOZdr4hc45MvoiVk3wty7T7OkXWIvw18K89lgrZ0Lo96fVmj056nGPv+LC5koJ7HEqpDdXjv5NSp5JI4ApwaKCNT2f8PYok5QWT4ONHIiWaOX1UYXIkF+7EXXKp0C3SJ/ZVnBu2LNDF8JVApH6EQDoYe29w/Oz9msfY74Ltdj2Bff7YaGoHLRu/bcq2EQsc+yKGwbi4rL2/oiwJxPtwmPUJJHQVOSYrDOtRW5dXU0b+TNnoOe2YAUJVLRAZswP3qDCUt5GkJBFH6PgmO+n9JoWmsGyIvLTF4WCA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB8546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T2tzN0oxdFg2WUttdStxQ0lPQ2lMaXhLYWgwUVg1NGVaTW9UVWtpRVdBK1FZ?=
 =?utf-8?B?WUlVUFNlRzI0U2dCUEhQV3VMZCsvY2pybWNxc2tyeFRIRUY3V3NYMHlJK1NC?=
 =?utf-8?B?L3B5VXdvSlFHdWdSeEhtRStYZEFtbFQ3aU9iaDRsUnNNSWhmN3VqdWdFTXNG?=
 =?utf-8?B?QTdEdTdxRk42WmxoYVJhbHdERzB6YTBuUmxhMFhZa3dLbVc2dkFGUUczdXc0?=
 =?utf-8?B?Mld4aHVSa2VQUFF1bFhGVVZXTGd2KzhwNDM4WTVuY0hiUW9uZlRzSzVTNmpn?=
 =?utf-8?B?RFdMUnRBOGxkTUZ2YUcwS3I2OWx6eXlEVEFPaUI5dy9TMFgxUWFEaExyYm9R?=
 =?utf-8?B?TnUydExCL0cyaVM1WVFQRUZmcjVuWnFLcmpGbnZQa3hQcHc2UzlyWmhRNWcw?=
 =?utf-8?B?RFh3SWZWR2F2NjZGYjYyNjYvcFJxUEo5TXYzWWhpaG8rS1U0Sm81MzBHVUs2?=
 =?utf-8?B?UnlqQll6VkZRVDhxN1NHRGFOaEIyekF5VE5TYVViYksrTmE0T3ZSQlcrWlFY?=
 =?utf-8?B?b1hXZ1doM1Nsd1pBZTFzaHBzcnVodm1uOEFZZkIxTEVaQmVBS1JHamx1VnBj?=
 =?utf-8?B?UTg2NU5Nbll4S0FvVjhIekp6OVNDNExMeHJBbnB2cXNzOHRsZXNyNVZ0TGJU?=
 =?utf-8?B?dUFQWUNmYzFsd3hHTGVLMGx1ZDJSQXVNbG0xdlZzc29XUnNSTE5Mdy8wNnpv?=
 =?utf-8?B?Y2k1M0t4Z0svV0pVQkxtL2V5WFNWaTBOdTlOWmowdkErQ3pnK3pQalFlN2hx?=
 =?utf-8?B?eGJQUFpFUTQ4eCtiNEpmOFJTVC95NVZxS1ArWnJwVFdIV242aUVwaGNiRkw0?=
 =?utf-8?B?Q3prM2ZDYXNJZEZ0TmVGUFBNSUdpbUd1bjNLUWYrdTdNWVZJNVl5ekJYQjFR?=
 =?utf-8?B?a284M1QyNzE1WVF4NVhxOHJBUGJYbmNNbFFwVy91azAwOFMxZEVRNFBYaU53?=
 =?utf-8?B?V3gvY2hvQkQzR1ZMbW1mY0wzbjBPSG5LSUJpYnMvT1hyZVhEb3IxUndQRXAx?=
 =?utf-8?B?OEVXaFRMamdkRWdQU0pGMFJ4OERFbEdyUWxBaDRaelVIcDlVckgyZ0dPUkdJ?=
 =?utf-8?B?Z2RDV283Y2ZnekxNR3YzODByZENQNWgySE9Qck9ER2E4d1BudmJtQ1l0ZzJW?=
 =?utf-8?B?Q3pGMFpzYzFoRGNWSW5LWHNacDBxa0txdWJpVkNLWVFYUTVsUnB5NldVa0Vi?=
 =?utf-8?B?MjJKaDc1SDBaQmRlbi9vT1lkbGFvNGh1TzVnNFByekRGYzVKeGZjWlVqczc4?=
 =?utf-8?B?a2xKZHVJM3oya0hZQUlweC85dHRWYW1BTkRBOTFDTjZ0L2Z4cHJzM2toTGVp?=
 =?utf-8?B?K2xvRDNOdjFXSjhkQm44UUxlZW1FQmxsVjNSaFE2eU1ua3VzdGRNbEV1MkJO?=
 =?utf-8?B?YVJOMDJ4WS9YYXVDVFdCYjd2dlJsNVBGNGJ0bUZyQVQ5ZkhKaGtpZHI1SFNX?=
 =?utf-8?B?RHQ4d2svY3cwWmd0Q2RUaUF2bE9reVMwUFZvdWR6bkJPU2p3NHFrdWk4WEhu?=
 =?utf-8?B?MmdZTnVSTHZDU3dOYzZ1cnhkdXoxTG9SWXVmSFZtL0NDam93SnkyQ0xqMjF5?=
 =?utf-8?B?VGM3T3h2cGF3d3ExVFVEZ1lheTZJOFZ1bFE5UmFkVjJ3M05tenNZcjJ0eG05?=
 =?utf-8?B?R25SaVJ6NjAwQXQ2RXVMY1dVTVVLc1NuR3o2d0FESkxpbEdhdzQ0WTFURytV?=
 =?utf-8?B?TVJQYVRvVVhCNWZhdmZOZnJWUjd0L2tDL2dlRllFM3lOdWtxWW1VM3BjSGZr?=
 =?utf-8?B?bndKY3NDLzlWMEdZcGUvQzlweEpxa3JsRkNkMy8zNkh2QUpGVWhxWHhueXUy?=
 =?utf-8?B?ZkVtWkFVNi8rTVNEVjl1aDhVR0dtS0NkOXFMdG9LS3dIcUIxTVV1QWVkbERC?=
 =?utf-8?B?U1kzQ2I1aWo2NHFDWURWeUMrSkpwdGx6dEN4ZzNmQ3RTbmEvY214OUo1MVFY?=
 =?utf-8?B?eVl5VHhSemlySklDeWRURmMrQWpSZ2VOWWF0VjJKaUJHd2g3WGtvS3NDRHl6?=
 =?utf-8?B?YmZyR0JjeGhPeTU5bGhhcitPV2Mwd1NuVG9lTzNnVDdYK2phdnlnVzc5dGt1?=
 =?utf-8?B?SDBGVll0c3NHQlRSV2RPMXJ2K3h6TTAyUlF0aysvQkdXckFEVWFRa2hiZVZv?=
 =?utf-8?B?TGhjR3hpZUo1bDRJdXhnU2U4QnJKVmtsWUtsd2hGRjhtalNQVVlPTlZhNVdI?=
 =?utf-8?B?MERBdFRoQjJuemZaTzhwZmRFajBoSzFrdzhQSHB4UkFrK01oZWl3dkNCY1Yw?=
 =?utf-8?B?RmlVSWRmQlpsR1Nma0ZIYklGUlJMdm40cG9MRE12MzRGcGU3b0ROQ2pCcEVX?=
 =?utf-8?B?V1BwbHJqck1YL1hJM1k3MW9VWU9wS3lLNlg1aWlUYXh6ZGI4M1pMQT09?=
X-Exchange-RoutingPolicyChecked: WAhcca5QAA73rEDbB5wFEvghiuk0nloJW08bJjbl/BpEgYRarHsGvQWBlN/cMBq2p/2ME+FPcHjNxZqvzcgdnGKNQpWSnHV12lbw6bb5OAaVSPKLXkVhAuau0sNC3mK6Nj2PazraSdmQ/v+oo2NDc5qQm/H02VWJPrRcdA8RQu7DN6VJHa2YSCjLTBQPctI0sS6i+gqyylJScw7ZAXBAntb1CQk+zOGUqBBt4hC5pvxpxX/xgEBwm5ijPEtY17DUZKP4GCS26Q+HuUbcqB3+Ps2a4AtZl4mATqUhmllguNxBWXOsmQ7dZfrvUKUp0VJf85hgGfJJh3gVTw8axpt2Wg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 73612471-bbdd-441b-c3c6-08df66ab113b
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:28:22.8098
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7Fk5UqeneAt+ilb3AJZaOglvexsCAVA+ID4w1aNwm6a/GvScgjW1VIrWTrEXElgZj6o2NpTwkEl4hpuRz+Vi1AEzjiFZxizt3tNZIHBcpnY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9849
X-OriginatorOrg: intel.com

On 12/29/2026 4:29 PM, Matthieu Baerts wrote:
> Hi Adrian, Przemyslaw,
> 
> I hope you are doing well.
> 
> It looks like the Intel ICE remote for NIPA is broken:
> 
> 
> https://netdev.bots.linux.dev/flakes.html?min-flip=0&br-pfx=net-next-hw&ld-remote=intel-ice
> 
> Either a command fails (ip --json addr show to 192.168.1.10) or no
> results are sent, e.g.
> 
> 
> https://netdev-ci-results.intel.com/ice-results/net-next-hw-2026-12-29--08-00/ice-E810-XXV4/toeplitz.py/stdout
> 
> I just disabled the remote on NIPA. Do you mind looking at that and ping
> me when it is fixed, please?
> 
> Cheers,
> Matt

Hi Matt,

It looks like something have glitched in test setup. It should work fine 
again since net-next-hw-2026-12-30--08-00.

Regards,
Adrian
