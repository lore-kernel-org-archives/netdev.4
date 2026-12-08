Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752975;
	b=db6VO7pqFBxT5o05W3mkmwQE0gXxBkNUe6xdvnQ1aTd6a5BG/u4t7TwXmXxxx9RgmPeK
	 Wu0IYJ8APqsGunyxaQEyfwCsyngtmaqQgOryW+lzem2dMRE6Ue5mAMIJLsFSCf99cjxDn
	 NkQxURS1ZZB+FV86H8PVfmlJpAeJbevAyuaqb44ZLc7URqMaDW8cp2obIPzwDCp+pccHf
	 0xw8gtOFoVvTHeZlahhpastxLs7QqcqTBbqeoAFGtqE/HkJCZPN6hzsE5w/boZOsU95Vc
	 RU6AXjW/sUa+JxmQdWXpNuA9RBubfUKfEZyR3wZCda+47s31TIThN9QdCTMPAFV7/QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752975;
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
	bh=kHgdFsEKpVTzvSl3EbbbX4qXnOpWwtBNnfkIo3hDdfI=;
	b=nonWCB9E18pBietb88EHNTcUWP56wL5ihEr0joKpRab6OI2eC8K0KHMsktehQ9u/kaND
	 8PpTxfA1R1AVL9n5g7HcScMeX5MGEW4aIhMH29i6eQk6uuw5kDPLpkFtS9maCjQnC6K6l
	 vm6A6t/1DKfPixiR+zs8M7F4P7rsoNJflCGK89ebqPsKpz1/DH+LVtNpKFwEF54aIYJts
	 c6P9IIEzR1pDjHmGqf2DsrAz5yFjcUt01+cdjtdYAWmjIhU8zBv1djC6GY/yQacYMVmsr
	 9rTho7f6jkyV56Y7IWwmdWz6GcmXPwayY1712RpfOjaE7YlLPCDAa3PJZg2l3RGhwMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mXn8VBsg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2C8606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mXn8VBsg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796752975; x=1828288975;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kHgdFsEKpVTzvSl3EbbbX4qXnOpWwtBNnfkIo3hDdfI=;
  b=mXn8VBsgfLf1j1ulpp3QCtsVsXRy3htlMbRzShGcZSyyLCKDO9+KQxeo
   mxL0C+ZT0K84zvWMWh7Wz1Vs94FlVGcY4CLEECHbJZX78cDnNPbpOpsgc
   uvJoVieRBIwOhMo/l77ckB1mlw+sH+vASUuxIwe99mIncPpc3IxlezJyO
   hO3XJhsJgJiz2ejuPJDoWIs27orDlKUjiTYrIqF/SSvsww4h/hzPpDp/h
   odWJWcf9brbau4On3Q2f5DDPWeMED9l9lbJf6jO1kQNS8aRqrKpfykqlW
   7JiAEdbCb19TJ7Wz9m7YXcr6M7RLn5t7iW5JjgLzX3GxdHYrfSQn90HLQ
   Q==;
X-CSE-ConnectionGUID: 6fnYyy9WRk+F+0DmTNcTvQ==
X-CSE-MsgGUID: 8aUL3RENT+GSp81LPjCPmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5751988"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5751988"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:02:54 -0800
X-CSE-ConnectionGUID: gcwI+ajOQ1CVAT3MhT8LcQ==
X-CSE-MsgGUID: kXgao5FUT8+USzf+8rX/wA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14845108"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:02:54 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 10:02:53 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 10:02:53 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.60) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 10:02:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i3ce30gw8YtvRTVqQmaYqhcdoKQ45jv5c1Gr1IVV4zscuYTQc8EgCYo7ki8HwV6lDwLkSePjLUrL94oI9Z0oEA7V3VgJ/j4OfnKA82Bt+dQGxSyTOXOtw7cQ2bmugX5DjbCy6k05reeqb20dDS0nGx2n9xlD/YDzc4CKzn3q+rFNKmV7eWBXtkeUhDBNKMlFGJeszEVaTosba9ez9aX+zMY/xKcbAJ8iQr4xUoHqA1ULJZI+PGG+OTuDHEiTkfsJoEvNuZO83A0hzdOC0n2X73CO+CXNUka4TqAUpjqZ0YczCQIkG5CL8gQl6Tm4f3D9yis4LUmQR+o9VxcXecdwRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kHgdFsEKpVTzvSl3EbbbX4qXnOpWwtBNnfkIo3hDdfI=;
 b=cVX/OLj9fvc9geP56BeHLdw6ksoearNsEzMO3FXqjDEXvzdcFcp0EuzK1jeJGLErHN55EBNNrAQEDz9k2Jsbha8uNjR5g2G4XaC6XNacMEDqVlsCJx+nZiiJ0Uvw3vfBs5OwEbQUYYzVYXR/38uaXLaLrJ/ixqW4fnw2hfWroOhtwEbCF7ocgm4Wa41OFV+CATJUH8DtHt7zsVVV3HjIVgANMs0apHT4ve9eHV0mqKEJZMJ5XWMy5gxuReJiwksVGn+BFCco9DJaGRulnPBh/2vE44ciRtpbgUPKB2pCjLOCwd4yu++SrOAyXEqyKNToHKddkgQxBps5563ouYQ8HQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by SJ0PR11MB4797.namprd11.prod.outlook.com (2603:10b6:a03:2d4::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 18:02:49 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 18:02:49 +0000
Message-ID: <e3c74600-54f3-4b3b-afe1-75354636e78b@intel.com>
Date: Tue, 8 Dec 2026 19:02:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
To: Paolo Abeni <pabeni@redhat.com>, <netdev@vger.kernel.org>,
	<willemb@google.com>, <jiri@resnulli.us>
CC: <intel-wired-lan@lists.osuosl.org>, <anthony.l.nguyen@intel.com>,
	<donald.hunter@gmail.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <horms@kernel.org>, <andrew+netdev@lunn.ch>, Petr Oros
	<poros@redhat.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
 <253241ce-bf42-45d7-a84c-6b7ca3f8d0cc@intel.com>
 <17e30043-cb98-40cc-a41e-fa01c302c338@redhat.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <17e30043-cb98-40cc-a41e-fa01c302c338@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0073.eurprd04.prod.outlook.com
 (2603:10a6:10:232::18) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|SJ0PR11MB4797:EE_
X-MS-Office365-Filtering-Correlation-Id: afae20b1-965f-4302-5832-08df555577ff
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|11063799006|4143699003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: zX9of0gMtRFNoAm/onObtxQW+AI9LSHeyJgjyoxgePRymWtCdYaWYVqSNbdt1/yA/asMbbQJTK/Hdl6capdV5A22GhFA2FZiepuVKZ5EeAdPFOWP4nPvC/zuDCjbkUtI/2wa4YIgzyf8sHLiOSyVFtatSAUZdGmVJCZBHGo8uzGfTwVwe7Dpr4ylqXgyRx1D2O5fdIFKJ8NE/2weBiwayV9dWuSlFpSnS9+RkDaf86kBre06WeSKaLIEIeFvuV5sMfcfXyi8/HFqbOYsvbbR3heCAIqnhZiy89VNF5ft9ehOGLw9OJmj3qUjGl1Z3tJWizUz1DMA5A6t9BW/rVS8lhojc/k1uZ9s5hdSqQDjrv2lRNDsjvef/eTNMSxN4Z6z2vkFh8n1GUifjhVhzqXuH0OMZxR3xaUPJNElyuGLukkYF0kzVKfz4IiYv6LlHer2a6jlP9BkNe4jZJelkNDNA65gIZOI1OTljml2T1a8dSjFRSSRSzcZtqOOpFfMx/Lf0tD1sTWZe3q+5Vstefy0mGKFj8yX9jXLNmRksRWlvdJfATY2XRZOfN9Vmlzl1xo3nkc2JzWdFEXyVfyC9OeDvbLYaKEQhokcbSgUu9cd4B7oCZUCe1yfUEbNpngXRHfd9Vj1nm6+D9aMp2V8Z5zJvPLGZi5muNWmLYMasmTQ/eA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(11063799006)(4143699003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Qi9tTGtBUkQxcHlQRUF6eGRDVkVnQ0haMitXeGVlVTk2eWNraWNmZlczNmdu?=
 =?utf-8?B?YnBOR3JtWUU0OXNFT3YzYzdQbWdDd1lReTJuT2g1MUlhVnY5WG00aWt4NTZm?=
 =?utf-8?B?ZFNUc01CY3NmQ1BBa1U2ZHh1bStjT0NPeTZ0ckpmMjF2YTlMSWNBOSt5dE9m?=
 =?utf-8?B?ZTdTcmU3eHFQdDFLaXdKK3NBZnB6T21lN1ZweDVZdmovR0xRdTRxWjJCS25O?=
 =?utf-8?B?VFAyRXlZei9IZmNMMnVrN1dreXVOTzZ3dHE5bzJpWFFHbWNzbGNObjdiUTVl?=
 =?utf-8?B?UDZnMVA3dk85Z0d0SzhxWXBSZHVSSnZaNll3bFQ2SFZrbjFNRjJOUUpiZkxm?=
 =?utf-8?B?YzNTWVhFcFk5VTZEM0FwT2hiR0JwbWtIQnhXQTRLUEp2VStuMzdvNWkwZ1J2?=
 =?utf-8?B?bDYzS3lYdko4Sk51NTVHSm5tdGpCclVFUXNjamlRSndmVDBPcldiYitnaCti?=
 =?utf-8?B?VG1JSXoxRDZhVjRkeTN1bVlveS94WVducUxUcDQvWFo5YWpyaHh4WDdQbmFL?=
 =?utf-8?B?cEdZQjJOalFQWnYzdW5MeUQ3Z1Z0MS8zOGRBeGhmRVQ2L1RnREU3Y2JZbEkr?=
 =?utf-8?B?dTdOeDZJS3lKbm12OUFvSGl6VWhGazhRajZEZC9kdktEbnlPWTNGMmlxMTRr?=
 =?utf-8?B?OTVRdGhadkU0cytTUnJLUFcvQmJFTHJuN3RkTzJTVHhoMlFYTmN6dHFYcjV5?=
 =?utf-8?B?R2d2T3lMdWRaTmp4U01OYlRkNldWbFR2dEJaMnNVWWJBdzUzcUUzSGc4bTBt?=
 =?utf-8?B?cFRUaHZQNU5tYzFCMUtVNXdLeU1laEVxQVA3QzF2S1BkS2krOHdDVVU1Y2kr?=
 =?utf-8?B?TWxmWlBRNjYzZkRMdEhpSEpZdGdZYlNjUzJwTFkwSEk2cVZUa2RGWjY2VHVE?=
 =?utf-8?B?WXp4VWVzUjY5eVFPbkdBZHN6dzMyN29FU0NKcGtMa0hqcEJ4VnFVRnlOdmhL?=
 =?utf-8?B?b1ZGQ2FBUThCQ2RmMmlkSUJieksxcUpXSkdyUkRtWEtCVDVxWHdONmlldU0r?=
 =?utf-8?B?TWFBSGRCNGV4YWM2MVJndFFONHUzazB2UXhNeHRRVm9Rc3R3Z0Q0VjBRUkpr?=
 =?utf-8?B?S0tjZDd1a3lPV210Mlo1VjdkNGg5QXgrN0I5NWlLOEJNdm9QL2hNT2k1M05r?=
 =?utf-8?B?UFZwdnNpdi9PdlJydWdFN25PMUdaUlFpdUswUUtOZnFlemJrM0JTQUdqOW8z?=
 =?utf-8?B?Skc1cjJQcWtodXRmUllnUFA4OUxGUUdqa2pDRHlCNTBNVmZzTmJ6Tm5ZTUtJ?=
 =?utf-8?B?bmJLS0UvUDNqa1hJWEs4YnZyVGJvYWo2N1ZLMHc2YkdYNnVlUDNNVWwrS3BF?=
 =?utf-8?B?RzRQeGFyYk9YdFdOZzJWMnhzbWtVQmI5UFAwWFovcHd0eHNSN2piZ1BBRWxB?=
 =?utf-8?B?bWpIYTNibDRYanF6VnBKczFWZEwyQlZhY0pPc2RkOHJ5VjdqeDZ5V1pNc2xZ?=
 =?utf-8?B?b2VveHg4R3NKQk1qU0FHQXd6ZDVEOGxKeGxaWEZUQ2pxTnduYWY0RVZabENw?=
 =?utf-8?B?WHErY2FCMXBjWWQwVm0rYVVhZGlVM1lrTkJyRndHRjhKSGlPS1pub0VaUGxZ?=
 =?utf-8?B?MFVwZHgyOWk1SlkzdlBUdkhCS3ZEamhMMGNlWVJEZUVxc1Q4SG14a0M1dm9h?=
 =?utf-8?B?cUxBZDgxelo5SWhFUUM4MzB6emYyZjdLWnhIV0E3ZHZzV1N6MjVhaW9kZkZr?=
 =?utf-8?B?NGpYaUZRRmY1dWJMcjM5eVk0VDNqKzFKdUFVTzVVODRrcEN6S3Mrd0tFNVBv?=
 =?utf-8?B?enJ1VWJZcHZrQlJJRFhKZnlYREUweDBPQmZQVGpBeHlqaTNnZTI0M040Y0tS?=
 =?utf-8?B?eDhzL040N1Q5Q0E5dDl5VmRDSEhUSXczWXp3cU8vdTR0Q1Aya1dMOGFURG42?=
 =?utf-8?B?TmNPU3VoS3RFZnJNMVFzSU95bDRFMFNYbGl5d1A2RGNBZjNlZEY0ZFdGRTVm?=
 =?utf-8?B?VVNoNTFMUiswdmdpRzVyZXc2MC9heEZTVUhtcVVHNUlsQ3BseVZvNVJCeEV1?=
 =?utf-8?B?TUg4dWJuUVVsdlZWdnZuTWNrcWFodUtJZFpsQVBsVzl2blV0RjdzcFl4Qmtv?=
 =?utf-8?B?aGdieVlIYXJiVFhyN3R2Wll3TlJmczc4TXdSd3FjejNwdU5HWWIrYXZMSmxz?=
 =?utf-8?B?UVZKN0tyMnBVWlBGQkxMOFFTbnpsZCtWbFBEblFJeFBrL29TRlY5dmtzMlM0?=
 =?utf-8?B?RmNFSUhzczlaR0owK29wbVBSam10QlEzOFRPd0ZuVGZld0kzTW5xNE0xQzVS?=
 =?utf-8?B?RFl1MzhXa0tmRzZ2eXE2WTE5OWljL1RRL3pYMEpRSUYzbVd1b0dzNHlPQjRZ?=
 =?utf-8?B?ZVQzTUc4VUx4WjdyblF3SDhEeTlxZThvN1NicHZyYksxSzNnQnFhRU9hb0c0?=
 =?utf-8?Q?GnTcj3IPlPdCTYtA=3D?=
X-Exchange-RoutingPolicyChecked: ZbOp0LO9ZRLMDhBQx0mzMSE2U/hom52rXSbpPnBe2lR+CGIbkdFY8kUniE/YJ9RqqI1DfypfZtDT3sBZisibaa+tpirPtaB1+1NKMekwa1fS+/uYvpJBksvoJBb68jufXrrHukavaqbjd9agdNc9MPLeXd19JTl+9DrNPXjopYI+cpMhFxbRLhVguM1YiC2y03tdQE52h8PEebIdPQMt5P9gGxKm4yFF/CeX2+YNddWeY/gszYbBDNb/xitSr5fGbZRTpmhNPQBjXgnISoPk6hMEitUVk/2mHD3tg4q2xPs+zbiQu8q9+EfebMjsbaU4hsZqi+knKew26bLe5hI08w==
X-MS-Exchange-CrossTenant-Network-Message-Id: afae20b1-965f-4302-5832-08df555577ff
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:02:48.7456
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F0rnLdUjcLDuC+413abJ653JsiKucSav5UPqHIqpOlLU/0Cm64upKIUICnq9DXrT1qySlRkBDNawdHj6bqXxCSD7tshYQqYNbhxwvgV/dzo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4797
X-OriginatorOrg: intel.com

On 12/8/26 3:27 PM, Paolo Abeni wrote:
> On 12/4/26 13:53, Przemek Kitszel wrote:
>> On 12/2/26 1:48 PM, Przemek Kitszel wrote:
>>> These are fixes for problems that are already there upstream, found
>>> while working on the XLVF series for ice and iavf (more than 16 queue
>>> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
>>> for net first.
>>
>> summary of sashiko feedback:
>>
>> ice patches - no/or pre-exisitnig only, please merge as-is
>>
>> devlink patch - too many bytes allocated for same netns handles (8B),
>> please let me know if you want v2 of this patch or its ok now
>> (more precise allocation would result in more code ofc)
> 
> I don't think a repost is needed for sashiko's sake, but IMHO patch 1
> and 3 should be moved to net-next at this point of the cycle.
> Are there any functional dependency between 2/3 and the others?

all three are independent between each other

note taken for "late in the cycle", apologies

would it work to merge into -next tree from this PR or should we resend?

> 
>>> Patch 1 fixes the queue count passed to the FW when ice moves VF queues
>>> between ports of a bond: only the queues with a valid TEID are filled
>>> in, but the command got the number of all of them. Reported by Sashiko
>>> on XLVF v7.
>>>
>>> Patch 2 takes vf->cfg_lock while ice changes the MSI-X vector count of
>>> a VF, which could race with a VF reset started by the PF and oops.
>>> Reported by Petr on XLVF v7, XLVF also extends this path.
>>>
>>> Patch 3 makes the devlink dev messages fit any number of nested devlink
>>> instances. ice already nests one for each subfunction in the devlink of
>>> its PF, and XLVF will nest the VF devlinks there too.
>>>
>>> Known, not addressed here, as XLVF does not depend on them: the MSI-X
>>> change remaps the vectors of the other inactive VFs without their
>>> vf->cfg_lock, and its fallback to the old vector count, after a failed
>>> VSI rebuild, can fail too.
>>
>> sashiko has not bothered to read the last paragraph...
> IIRC sashiko did not propagate the metadata from the cover-letter to
> the individual patches review, at least up to a little time ago.
> Guidance to sashiko should be provided on a per patch basis, after
> the '---' separator.

from my practice it very often ignores that part too

> 
> /P
> 

