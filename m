Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797546428;
	b=zq9rUX3QMKWqj21tBWYEr/v/f94YJIDx4AAwzQgN4eAgRpY18aUte7beSfw6Zte2V1ko
	 xtxq94TaH/dVmL4H3+I7ZYopTFG9sG4FlIo9LbjZDbZmb4+Sh3QWoILzVTvWY3UB7KNjX
	 2y3y/ikmnKLDvYtAg1t8SvWT3QfrgSISZbKHVzDQG4tImkQxtSf69Tj7ZxKWugmVWKlRr
	 ET+TWzYl7HsBbA2UJ9ldDU0kHPP5Z3rt1/FEqpY6+0SmWhmGxbvoD+MuUzgH65ZZw5l7N
	 MZ50iNkqFSXMzwoecLx6BAs8u03HCQnCpdoFDcqMA7/WImGFwnS5AAtRR/+LyO2FTMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546428;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=3fsorgL821a10Z0y7XEO2U8HyQQuG+76XhIHaL0k7jo=;
	b=3KFTfNiLpiljCHZZcH350EGUXDIq38/mDqEO/jDv3UwaSsjiM12hVol0qT3Zs8jD/o8j
	 LbPCwKkPL5P1Cr1YP4qERbeR+6uRnq99NsgM1ThrilIItHkidBieCgQlNW23EUuINg3iX
	 IrsizFY6AT92CPy5kQPfqpENVwPEiLVWoYWaYx17KB8u6IlmFhkkVLtaz0HDEF4S9rhbT
	 rZycIKKqvsdlFXnxyt2mGBKlbPauUVAA4+nIidVXadmZqYoNjfHdkQIBkS9h5PD5gufrx
	 CQY9OGFzlH1KKrc+AQz1Vugegcsmf37zkV7/C+cKUXMh1G5yyLSOYUDm+Zjqc89fkcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lcc1gRfB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F69F606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F69F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lcc1gRfB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797546428; x=1829082428;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3fsorgL821a10Z0y7XEO2U8HyQQuG+76XhIHaL0k7jo=;
  b=Lcc1gRfBlx/1LRQJ2lxE2aIhSqg0Tn7BMwbPMMyvhhHjq39a5B4p6SPe
   xET5bUoHxvmGcJy5P6ZY5DrphP10J6E9Yds2dpxm8zzt5uh1y7OtaVFcE
   ftgQNKZZyoNwdjdDY6t1r6yAiXFouLfc5b4NnDlYANQy2/8ZRkrFnuF7a
   gu55wgASNr3oGsUEVQq8srNunJpLDaSW92N4JxGsqRD643J7vyQhEaPpl
   W72prDq5A+xgxUO+d6sMTVfdExyFHtvguG/5Od+QuqsNLwxcKsUCQjJ44
   0jggGhEKv+5qbrWM0XW3O4aabkfTarTX8/Ys98X/bJVnS6+zf833NJtBb
   g==;
X-CSE-ConnectionGUID: e6MyxigXTLuzqGMKEIwl4w==
X-CSE-MsgGUID: HFqWg1OIQ5eXtE6w+aQ2eg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6562473"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6562473"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:27:07 -0800
X-CSE-ConnectionGUID: YtS/MOz9RdaIWRNuTYaGlQ==
X-CSE-MsgGUID: Ps4rRDJCTZOcURL+c/JDfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19518473"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:27:07 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:27:06 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:27:06 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.66) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:27:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NRRAu6K9KYSEv/D0UNDcp8NGJXJUZZAMiL4uxpUJPqtS9RyuZlDwreBsIHcAyx2Im517MZhIqu4SIYtC/SzjeimyoU/07YJgBal5pHVhgGRnnakxVzPQYs96vMgxqeAyWdhUJZfAl1tqNF9pGOEyC85Krb0nEINIgpp7lS86dPNdxEqKVOHUxLJauJrcRQP8a9v6wez2dmdODNvApAO4cGbMGzMiyYTrCW84C5QMVFxZFTWmFTu5u4AcqWDlyQXxJP+CwcwIem2xJY0smhdF3EwC0Z95RJX4xhBKq02sURFr7fAhzU1/5fAcKfNlA1mBFGjjdv0FlQ2zui+yfFlLPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3fsorgL821a10Z0y7XEO2U8HyQQuG+76XhIHaL0k7jo=;
 b=qs6x81rxWfD7RZQugY0NDVxQyt3CWQY16H05tt5o4PmnDDGFKDmU3SswAOU5y+yiJ0pbWR3T2HgaYgIukqHx68RUVR+ubkHnCQa5kBkXruRZ0B4T/LK8eoAi9/OMGECbekldyMiq1StVHwDSANcS8Vckd7efW70dAxVxdXz58K6sXQttBNPnGIDEcSPDxJTXJ7rWWMFUQmLkCSQfX7rNfsjaGarzABzJkmXzRzly8RYLv9QHlYf2n4LzxKsbDJjvuyueNO1aDA5pDE9DdVj3HNWrWs4nV95JMgavUgRXs4CqZ8vjJSEK+cK2VUE1eLkcDafGXNEFpqmIP6oUb7VvrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Thu, 17 Dec
 2026 22:27:02 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%4]) with mapi id 15.21.0662.007; Thu, 17 Dec 2026
 22:27:02 +0000
Message-ID: <a2afa14e-30a3-4e4d-8274-de678cadf830@intel.com>
Date: Fri, 18 Dec 2026 00:26:55 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 1/2] igc: restore hw_addr on resume after a failed
 register read
To: =?UTF-8?Q?Fran=C3=A7ois-Xavier_Gsell?= <fxgsell@gmail.com>,
	<intel-wired-lan@lists.osuosl.org>, Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
CC: <netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261205113710.1833153-1-fxgsell@gmail.com>
 <20261205113710.1833153-2-fxgsell@gmail.com>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <20261205113710.1833153-2-fxgsell@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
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
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|MW4PR11MB6984:EE_
X-MS-Office365-Filtering-Correlation-Id: d2b75a07-f904-4068-bcec-08df5c8cdf0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261028144727099003|10067099003|261021121427099003|261022105027099003|261021135927099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261022075727099003|5023799004|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Eww4wMTeGo1IyrpgL9lMdYPtyrCoWhc9gs6dVO9jyUKbPdl0Xv5KHlgxKWgpCwyJhMagILhI8JIJW/DKy0yZJHWpJAVeK3d4CL8pZ65MvLL4tyGhktW1B9AlaiGeTOa6xlh7ORLqO3ykcEc5YpQY6RL/kL8Ry9P3QmZ+0a7ehpPZrjOrnXFsYV445uXgRhq3Bq2Bttgcycqyc0F2PG/W7WEmG9rpp2lrhwLDDYXbI94gA43S4hQY6zmJIwyPjAypmquaR1MbPDrAaesH/ioCqtnmbZsTu1taOtD2HgBkf9lhI20suaRz2w4Mqfj1qBBUYSrBMF4I9fOWx0qRDKVW3zVKIHNM4R+ACgbeaKmTJ8T9X8jNa0b9tggogrztOMF/9+vp6A6CZe8CwCNEKnaPVV0/fmynbssn+qNTfRiY8hh/06XPP8r3TEncL7PlVQf8I52qvBrizUdaqn75TmPISEu6oNesgHBXSxrAjwzX5k1HwjrLCCSKpvcIdPGtDgAiylrzaVt94yx7EosKKawN6ah7LOpA3Ods8V2fH/2B1wboG9G4y/fXiZyZtNq+mh4iLJIsZVkzHvzx19xMPQwqCD0yctYu+VxNJDASEVPXa9sIdNDLXZE1WPJfO8DPzqQVPHFIJXxeJDPGTd9hpqAPcswYj1hH9LPLIWcfZ0DnVaM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5630.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261022105027099003)(261021135927099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261022075727099003)(5023799004)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RWNNamNZV1RqLzFpcWZYVVE1TmdibHZwdGhFWG1mbUtUZ0s1VXFQaGVKYU9E?=
 =?utf-8?B?VU1mbHZaSk9YWW0zSjljTE1MTDdyOEtwdGxYeVdBSE05T3pXUkpIRS91b2Fw?=
 =?utf-8?B?QnhEZmpNYXQybGgvOTRlb2VLQ2tBZGJ4ZHZQWHRTRE5wZzVnVkVGVmZ1dURm?=
 =?utf-8?B?S1VNR2RXUUJ2ZG9uQlUvQnRmMTdNTFplMWg5di9PVmsvR2hRczlmTnJmcVh6?=
 =?utf-8?B?SmVDbkhnOGhqUWNoTCtPT0VvNi83K3hFT1hBVHNuT1djVlUxYVJTSXI5bTZk?=
 =?utf-8?B?MHhia3U5YUd6TzJaRVc5ditSMVR3ZnpiNHhTRnd6eWlnSEMrMlFJQjhsR1hy?=
 =?utf-8?B?VTlRVzVKelNkT2JmSzRscjU1VWZ1ektnNjJzbFREOWdubkVyR05NR2ZIM2pZ?=
 =?utf-8?B?U21xcUk2dzlDT3ErYVlPOGgzb0dZenliT2NocUYxZE5RSXdBaWpxNkJDUFFj?=
 =?utf-8?B?RHNkSGlGbmNreGVEMnFTYzljUlNiUWJmN0ZYREl3MElEMzBmNGdSOFpwRElr?=
 =?utf-8?B?bHBjQ21HeU5yd1JreXlsN3YvWUpnOEd0MG1LQmpaZE1UTWdzRWJNekRoKzdY?=
 =?utf-8?B?ZEtzZ2cxc0wxYUlwQS9SeUxFWGxxaCtEbDFyTFoyWXdLSDZ2UkJkUWVEVTZ0?=
 =?utf-8?B?dVplVXJwbHpIeGpFcXlrSW0xa1NBNEFGc2VhbDV2QnpjZ01JYmxGVDYxUitR?=
 =?utf-8?B?MytZb2N0dlk4bmtmYStJMzJGKy9IOWEwaHRNSjZndG1QU0ZqQmthc1plNDdq?=
 =?utf-8?B?T29VNlovRlAxbWJvenR1TTVBK3orTE82UnhzU0xTNHNWVWk1Njd5ZVRPOWN2?=
 =?utf-8?B?QnRZSURkSUc1aFpXeWNseXIzZnVXVmxYdEEzdXl1Zm5UZ2xibzdNZTQ0ZDA2?=
 =?utf-8?B?Z3U5NkMycnpGblp5SVJJY1pJWlMzbHVGRUdUZHI1K0pPaU9FckIwaXZhVTA2?=
 =?utf-8?B?aWdla0tHcVpaVUtQVThxZUkrdDMzRnRZTlJUaDlYUytmeVFvZit2QWR6bEJI?=
 =?utf-8?B?NVNLbXNSdjRNZ3VselIrQmZMVEs2OURKZVNRNC9lMGFmbExuVnlGWm1HeHRT?=
 =?utf-8?B?N2RFSXZjdW5MTFNocU1pRE5WR0l0THp4KzFKNGtRUmVqZTNNQTduSUhJT1JQ?=
 =?utf-8?B?YjkzY0VyVjVuZTNJdDE1TndFSGg1dlNPeDdpLzdIMS84RGFzMHFMS2kvay84?=
 =?utf-8?B?MGdqVWRYRFpRLy90c0RNTjNZWnhhRzcvRmxoUVZCRlEya2l3Zm94K2FJZmhH?=
 =?utf-8?B?eTBKQTJKZlZjZ2tjSGdlbzZldWd5Um9ncXRzcnVmTWdBbVFkQjFjcEZyKzlH?=
 =?utf-8?B?RlpHRE94SG5VUU1wR2hRdEpIdDZRYnVQcVNhNWtjc213aktIMmhzdnRRYks2?=
 =?utf-8?B?Z01VelEwZWgycUhTeC9vTnM2WHJQclQ3QVYxNk1qa29kWm5kbGlWYTFKbzdC?=
 =?utf-8?B?YkVPRkFtQXNzNDBwQ2Y2bzl0bkhDZmRzRlZXS28rUFpvbUhWUUl2NHowMFRR?=
 =?utf-8?B?MHh1R3JDcjNkNHgva3NoVzdLMEIyLzVEZWdldjI4amlwRmswMXZBZkZQTm9F?=
 =?utf-8?B?Si9INERyNlJLZ2ZwR05BNDJub3JlUE1ac2FFL0ZORjhBSHVTdDh3N1I5Um1n?=
 =?utf-8?B?OXJkSkROWnV3NGVmcndCTEQydjR6KzJkdWJxakhFVVI1R0U3aG1jMWhEMHZs?=
 =?utf-8?B?Q2xQT1VGVXNUREg5ZklTZmRQSy9SMGNQMk4xc1NvaGI5aTQySDZwV056QXB2?=
 =?utf-8?B?M1laQnZwN0hma09IMlNBT3JPUUhENGpHb2RQR3gvdHErUmN2emV4R3YwWW4z?=
 =?utf-8?B?VWxDQ3dpaUZhNUxBTlBKaHh1RHlBcGFBb2ZXbURMdUNYNTkvbXdzb1VyWDYy?=
 =?utf-8?B?MUZ5VUxjQ3pQMGJYdlkxRVJyRW9jMDBPaFlUNUYzNWxHMXZkdTVlOFZRVjRS?=
 =?utf-8?B?MmlLSmpvdXJoRThqNjA0YWhYUTREeWRsUVNFTnlnQjB6aUdKblJpSnluMEtN?=
 =?utf-8?B?M3JrbE5nSFBPekVCbmtTNS8wMytGVk1QeFlITTM3ajZla295ZU5kbGJ6Q0ha?=
 =?utf-8?B?Q3o5SEY2Qkc2aE5qMFhQK1FZakE1MVdOYkNZU2RtdmFwamQvajduUWRMQTBI?=
 =?utf-8?B?WGFITjVnekE5VGYwMThPcHY1aVhNZG1SMG5VZ05RME9BOHhKMHJzSEh3Um52?=
 =?utf-8?B?UnVGWlpsU3ZnTXd3K0pWZGpwUzVaLzJnT1BoNFFyS3ZMTURtQkxqYlZoNGFx?=
 =?utf-8?B?RWU1ZW1YL1poU0VkekRTcFpzelFHUnlEWWtYVXpEemt4dU9kZGZINktBSWtJ?=
 =?utf-8?B?ME9lK3htYjcxNjdaOVZ5SVIzUDFqUHJoL1VmUHlYQmtrTEIxV2Z1UT09?=
X-Exchange-RoutingPolicyChecked: mPi9bpXQ3hBiLnbKBnhwQ+XKxp03TpNze7+xI4NkBf3EjEpBdtrzw/xCEqzVJaXcmmO1bML5feaEHmxKo4770yt2zf9fbqoa9SNda2PnAXU6y6cRCd261bSbjDvhsw7iu6CYNH7Uy8vuHIJj7rueD7Vj+hxvTNGgG5WYC9OFhf0MtuY9bmO5GS9EeZem941EV7hUX+JPV6uaYtPitgmwuO7138Tm+JjmG0hJovYHOd32OVGpjKNTl1Gx+TER6eOKa0Wfu3ao0dNlPjUtEOl6JrTcSJZ+woQS1AbfK1zjvFONUwotE7KAuqMjCqmw8yPgJQcqyjrJplYrRPWxs7TpVw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d2b75a07-f904-4068-bcec-08df5c8cdf0b
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:27:02.0011
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1CTu0V6dgr40fWEXdjpHl1bXAEcXI+69CZEnfO4HS3anmZQ5yeXLA/Hft354N14uHGYbwqMJ0gYVwUNdHPP35A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6984
X-OriginatorOrg: intel.com

On 05/12/2026 13:37, François-Xavier Gsell wrote:
> When igc_rd32() reads all-ones from a register it assumes the PCIe link
> is gone, sets hw->hw_addr to NULL and detaches the netdev. From then on
> rd32() returns ~0 and wr32() is a no-op. Only igc_io_slot_reset() puts
> hw_addr back, so recovery depends on AER reporting the error.
> 
> __igc_resume() restores PCI config space, resets the MAC and calls
> netif_device_attach(), but leaves hw_addr NULL. After a suspend/resume
> cycle the interface is attached again while every register read still
> returns all-ones. The driver then reports a link derived from the bogus
> STATUS and CTRL values and runs into a Tx hang:
> 
>    eno1: PCIe link lost, device now detached
>    igc: Failed to read reg 0xc030!
>    ... suspend / resume ...
>    eno1: NIC Link is Up 2500 Mbps Full Duplex, Flow Control: RX/TX
>    eno1: NIC Link is Down
>    eno1: CTRL            ffffffff
>    eno1: STATUS          ffffffff
>    eno1: Reset adapter
> 
> The WARN shows pci_device_is_present() was true when the read failed, so
> the device was still on the bus. The only way out is to remove and
> rescan the device.
> 
> Restore hw_addr once the device is known to be present, as ixgbe_resume()
> already does. If the device is really gone, the next register read
> detaches it again.
> 
> Seen on an I225-V (rev 03) behind an AMD 600 series chipset switch, which
> loses MMIO access roughly once a week without any AER report.
> 
> Written with the help of an AI coding assistant (Claude Opus 5.5),
> which found the bug and drafted the patch and this message; reproduced
> and tested on the hardware by me.
> 
> Fixes: 9513d2a5dc7f ("igc: Add legacy power management support")
> Signed-off-by: François-Xavier Gsell <fxgsell@gmail.com>
> ---
>   drivers/net/ethernet/intel/igc/igc_main.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
> index 1fb5f3cbe93c..3dd2ee9a9011 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> @@ -7549,6 +7549,10 @@ static int __igc_resume(struct device *dev, bool rpm)
>   
>   	if (!pci_device_is_present(pdev))
>   		return -ENODEV;
> +
> +	/* A failed register read may have cleared hw_addr. */
> +	hw->hw_addr = adapter->io_addr;
> +
>   	err = pci_enable_device_mem(pdev);
>   	if (err) {
>   		netdev_err(netdev, "Cannot enable PCI device from suspend\n");

Reviewed-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
