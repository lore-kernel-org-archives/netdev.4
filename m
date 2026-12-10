Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927072;
	b=ch9oh9q/HxWplocukqC3BeKpwhNKudZ26kzZDd+4baXgm4iuyYPf6uE9zyeCSo4jwuQ5
	 ILJp28o4Dmb2+iojRb3g8byFbDaMzF7sy0Z/kfFdwBrareKg4AUfGOjxUilKpCpYNt2Qi
	 YWc+Z84BWocp1QS+OYvRqZIiqNP9k2+0QgOohYC44tvY2s8yBS0F4Kjx4ofVyw/El/0v4
	 a2u1GLmmj3UHL0A5jxsOVkZnt5QucW4WYlf0TLIN7b8No8gKcnHGDHjtr3qZo7toqewsD
	 ljXMsQpeR1YhZ1Am844LT3dAtHoO0Xo5FpdyAONqZ2NIq+M62dStrK4B2MVaCJ9AimQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927072;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:From:To:
	 CC:References:Content-Language:In-Reply-To:Content-Type:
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
	bh=g0N9OzaBUtrIYW4PubU55GVcfrbJRK2k/gmDig5Xkx0=;
	b=ggUaQlalXUCaQaQWZZNAJ+RwgNaFBiriAEXydLUi/Q0ACoPu2vpV2Gk7gMaRpO/NtY96
	 JEDUjIgkdToAYdWvkBG70ZMDwjDM+11wwai2cgmH03bpmWKEU5Dop31T3Do9NXcCK0qHK
	 C22be9+1Ls/Dx14id5+Ksxx2kfbYqYX3UNg8RO2fB600DxiFRWPlfIC11RFeuNBKv7ybh
	 D1vh9irkX8Hsd/WhKHVDokuNr2JTUFxtfN21wu43MK074XhL77/0rYWGToEO1xvgifSYS
	 RGQTahKUvBZW0arfFPZPuAkGJ12PePtk+gsQOZ8Z9d28omDGmR9FNYmPFHNqz/ZBoBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SsSl3S9M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D8B606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SsSl3S9M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796927073; x=1828463073;
  h=message-id:date:subject:from:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=g0N9OzaBUtrIYW4PubU55GVcfrbJRK2k/gmDig5Xkx0=;
  b=SsSl3S9Mh4J0NZ8d1ruoFlOV4qgYHzM9udp6LkvFIR5BxmqI6OfjucQK
   Ob6x6/v6kjKeogZ+RPNBhRokqER0uWPPrXWNlmikWmQa21HYJEQSIAyl7
   CsS80lk2QltgOi7Pk/nMwUlpuYy85XLgriPLmKrHMK1zCSkdYCZZZ3Qbm
   ilgy/2qeriWJK7wf+Wp2IzruJF0ZiyIYVUnoB0QUGSUzQTykfoj5GCWkx
   VaUM+jfDHLEb+1N1eJUi/iafXm2K06prJ5JnGCgck01OJjnfmwgCjAw8Y
   fXBwesTxsKsM5CgDVj2gZqXt6zylGf76deWTpD/D84gnVAuAxIjJ7e4YB
   A==;
X-CSE-ConnectionGUID: XC+JmDwzSC+Ut3Qo7Quhmw==
X-CSE-MsgGUID: rz4aKgRNR9axcEQF/4o+4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5814618"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5814618"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 10:24:32 -0800
X-CSE-ConnectionGUID: kGZaitGzTpWqSsgR4drrAw==
X-CSE-MsgGUID: Wd4CTIAWRWW/jggnYEQR0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17297926"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 10:24:31 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 10:24:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 10:24:30 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.60) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 10:24:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xvHLZZcdDVY3P10Z5ez5TJWln2ndC4J4mI/SrWwta2xxamBY7r4h7rsHzikf9zwfGrEKaaA73/VSKdvG6le1h31B0H+WoDGPqFqwiKOIn6U3PPmnXBU3ILFrUQgK0frcllP5B+p1URhXoEHpxyu74m8QGEYbIYZsPpwECbjlxaUAkFvoVLYEGxRee5FOg/6qvcw5OJMs+FARFaou6ar4o5VigMvTK/7If1nkc6s42VGX0iirheJQGvw4N2Du9UAYZiS2ncw74WIA0YO5MreL6pJY4u06wt3zDL+VQm1qSZmLQEJyZBR6uTC9BA0DCG4SW9pj6O2G9QwUA5KMhgPnVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g0N9OzaBUtrIYW4PubU55GVcfrbJRK2k/gmDig5Xkx0=;
 b=CXEhSF73pj5hbpLdz0Xyu5UV0JQJgOyOlo9LvWDf/6/Tj8TnErY+MEBOYiJfWIkKmtiXb+6POPZleeJen2BXCAKlzHYWrHPPpdH5Q3XqbZCjqYQwEmdw2BtUmEP/DyiU7/ZRTq5rjgvWHsY+5zA15o3U5V0S2+TP82oF8sKK+321XiONpUQuPdm+cV0UMWlLNsvYX/uweRRpwQ63u8jBeKpjrELTbzpEC6ivhqmp0C2xWWMn2Yp6O7fkWFlulSUqUWbToR+7iLubyRkQKKIWhxqS5Icv3HJsSRa419/XKWvoVeqc5F3DDyzDjOjf5sGJpOGje38V0oKjjj3ZeOJBYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by SAWPR11MB9736.namprd11.prod.outlook.com (2603:10b6:806:4cb::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:24:28 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 18:24:28 +0000
Message-ID: <d62fce9b-a08c-4fd9-91bb-cbcf97c5daf9@intel.com>
Date: Thu, 10 Dec 2026 10:24:26 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/4][pull request] Intel Wired LAN Driver Updates
 2026-12-02 (ice)
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: Paolo Abeni <pabeni@redhat.com>
CC: <arkadiusz.kubalewski@intel.com>, <poros@redhat.com>,
	<david.m.ertman@intel.com>, <marcin.szycik@intel.com>,
	<przemyslaw.kitszel@intel.com>, <willemb@google.com>,
	<andrew+netdev@lunn.ch>, <edumazet@kernel.org>, <davem@davemloft.net>,
	<kuba@kernel.org>, <netdev@vger.kernel.org>
References: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
 <364202e0-0619-401b-8192-b77942e57164@redhat.com>
 <6d250ff5-4144-402c-a1cc-88f62c6c1117@intel.com>
 <27cafb44-9e81-460e-bfe7-346ebcd34858@redhat.com>
 <ed7902c6-7015-4ee0-bb27-7963a927480e@intel.com>
Content-Language: en-US
In-Reply-To: <ed7902c6-7015-4ee0-bb27-7963a927480e@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0218.namprd04.prod.outlook.com
 (2603:10b6:303:87::13) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|SAWPR11MB9736:EE_
X-MS-Office365-Filtering-Correlation-Id: a4617eb0-e1fe-47f0-3a4b-08df56ead382
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|56012099006|10067099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: y0ERjPxOZpoFIEshyytLQo+gcQqmUTLrcm4Nu6uzY5QvvQ4YNSU8fOD+eA0Ox6nOqJWoJe0agmOaYsuv72BQcmyEX3vm2spV6ytVmiU/8bkfsHrTDaRYpJTUdWb6+dl/FRT1K01O51T0kfDxzLiTU+pKNwiIcjGPo+zUkxl8+OgAr52d1z6ChrAs3PBn+vsbFo3fK+41/BeZI6WvnZaus7krIAEXhAqDvlPG5vwa3wm6KQdYmu0d54DtOm2QObtZzg0t/Xg89jRptRAzX3/HAn9u3+kwX5Cefcr6RBt4uQVfpHZ9P2aahAxF9+GJMAbAp4JN3DSe/PsWwUVoMvm9S68p3pnhV5xxfx/z3UXRZyOQ1o06sAetsR9bl5QG2zQePgiCcX3LVY7qcPEi0osChnZMZ+sJazWfZSpr0Hj/2suJ/2TLaxnExxnOeniTuSj5HjiqlBhqMFUhnfEj5wM2PTi2FP+KQ9e2Jwn5RwDPPfqx56lFl8Y/mn/5OaUSTJ0WEMt1jS2uDiXfSkGvy/uf/IUpIk8XKYRL/PTGzQRq5zwmAYf837RnEz0DaltiYCEJ6UDEblmWRqOMzph4h7gZ4BbSp4SrYaEvq7qTUiJahiDPdUWGqeQh/XskHtimbTnJKju/Ds6IQbijM9HD31tXsb+4TwC50bkAjwEeuxdLXRE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(56012099006)(10067099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TVJyQ3ZDZUtXUGdYc3NZSUpCb1Ftb3pEUG9yZmJRZWxReDJQSzZySytkNHVw?=
 =?utf-8?B?Z29EVkZQdlZZdkY3UVVhaWJKNWlCaXYwbUF4UVR0eHR4ZmZ1L0drOEtaaGc5?=
 =?utf-8?B?U3hiMEs0TFdyaDBiV3ZBS2J5UHNocDd2dHhzTTZRMU1zdGk5RzJORXZrVjY0?=
 =?utf-8?B?NE4zdjBlM01nRFpVQmtyRFFleXBrS3o4YkJ2dGMraTRBQW5GNkxLRHc1YTU1?=
 =?utf-8?B?Nm13c1Z3c2dsMEQrRG1xY0xuRVc1czBsSjE1M1AwNlI1Mmt0am9xMXVkL3JT?=
 =?utf-8?B?eVd2S2FDT0pjcWdjVXhMUk1YZVRockRCMkdhdUJ4cFFDalBqdEJCeU83Z3p6?=
 =?utf-8?B?alNFQ05HT3Fuc1ZHTjNRNkZxNjdhb0ExSTgxT0lIalRKMVl4ME14SXcvcExn?=
 =?utf-8?B?ZkFlMEJKTG1PRlFxUENsVy9LNEhpZU9CK2xnUXhGVDlrN3dwM2dTNGZYRUV1?=
 =?utf-8?B?Q3c0a2FqMUFPT0tjZ1BSSnV6ajJuZHkxNVA2cnJoekVTVmdwK2tsMTJrMElm?=
 =?utf-8?B?ZjF4MWpLMzE2dHRlVURGY1V0S3d4UXJmNzd6aVdlTFg1bkRwWmpIVE15M2I3?=
 =?utf-8?B?VTBKcGlBd0FBNitaL1c4aXQwQlFWaTZhemhMQjZjUmhwSXZ6a2tma0xZTnNF?=
 =?utf-8?B?Zk5hdFk3TWNFWXdTbGdaMzVSSzZsSHZRRDNzWEVOQXhQaGxZdGpEdjlYemhs?=
 =?utf-8?B?TkpoWEdDUjdTT3VPdmU2d3J6aFF4R2IvZktHcHpQNW0vb2xGWU80WkNsY1M0?=
 =?utf-8?B?QTZWdmJpT2p0MHQzaEJYQU1UdGd6SnB3ZVAvNmxRY05ybFVtdlVmNVhNUUpJ?=
 =?utf-8?B?RFBRTG1jL3g3c1lrYmhLbThqYW5jWm1MSVNsWnRpaHduMlFZc0w4MGJndmo3?=
 =?utf-8?B?SUpJQXpuMDVFSWZacW41RUo0bmlFcTc4UWhoSU9ETFRiSXIvaVYvZ1Y1UDI5?=
 =?utf-8?B?eVFGNERpbmFYS1JtSzVsbU55VCs2ODdHVkE2cGUvcWpicjl6UnJsbGd4ZjFs?=
 =?utf-8?B?dmo2Q0JJNFA4MEtJSWUyWG5YL3BnTVgxdlhpcXl5MFg3c0hmLzdvaE0vMHU1?=
 =?utf-8?B?NHROYzI4Z3I0ZVRvYVhaYnIxUDh1S1JNWDdQd09ic2NpNTc1QlUrR0p2MS9N?=
 =?utf-8?B?dGtKQWRuZTE1dnhaNjJjcXJuemdYbVh4d01RcWR6ZEVhUkNYQ1NrS3d1b0c2?=
 =?utf-8?B?TXMreWlINWs0RXRsSWtlUlV4LzBQdEtQNnhlYnhySExzRW5uR2gvdEh0Y08v?=
 =?utf-8?B?ZVVDWjlqSkp3YTZtak0xREJWaHkxRXdpZkNvTGZPS1JKcVh1Ylp5N3Jrd1h1?=
 =?utf-8?B?ZVB1TFRGU3hlT2FCZzE0Q2oxazQzb0tsQjVvbFgwMmdNeDJXYnZFTGY1VkFR?=
 =?utf-8?B?ZjFpUkQ4MVpBZkJUbmVzdzN0bVduU3pQVlRMNzUxZWxhUTZtY0QrWlF6c2pE?=
 =?utf-8?B?WTdMVzNTVVpKT3pVVUljSWZVaFEzcmc3dnp2UnBOY0NtVWJsOUJzckpLb1NZ?=
 =?utf-8?B?WlFOZnBuVkdySnZ0cUl6ajdEbmdCZjU2SHBjeXUvU2krdTlJbkxBdTRxME11?=
 =?utf-8?B?dnIycmZuVDdGdlZ1NSt5b2pPeEVxSkQyQmFWZU14eWgxbnZveldTTm45RTV5?=
 =?utf-8?B?UlBkMUhMdUpBdWlIK2dRTFhOaHRVNk13TE0yd2h1VXJvVVZYNExyTnFsRkx3?=
 =?utf-8?B?cE9vV3NWMWxDRkMzT1Q1N1U4amh6VEd2dlB0eTJFbVY4UW8ySkd6WTlleHRL?=
 =?utf-8?B?VWhXVkJPeFZtZ3UydktjeXVtK3RIVjMrQUZGRUF6RGhVaDd6ZWplQkt1dEU5?=
 =?utf-8?B?SE1BWGxRSTF4SHNablNKVjY5MEtYQllUV29vVE10YW9saUNxc0tWNHI2NXdu?=
 =?utf-8?B?MGhvcGI1aW9aUk5Ed3oyU3hUeXdQeWRJc2hOSE9KTmFzZFNnWHRYSXZFK3RI?=
 =?utf-8?B?RXYzY3E0WWU0ZHRZR0swOHlSblh4S2JiTEpuZ20relFUQzNhQkovMUFNOS9S?=
 =?utf-8?B?bGRTZk05ajFKemdaYTRaQW5la1JMTVdQVjA2ckJjR1Zaa0N6WS8rbDNnQVJZ?=
 =?utf-8?B?dU1lVW9ZZ1oweDlIUWtUNGV5MlNSRkROOUdsNmE4WXg0bTNnT3ZEMVhqb045?=
 =?utf-8?B?RUJYNHhCbkVqaTFPaWlrY3JReFVBY0VVLzIwK3pHTDJYVW9RVmRPRXY1cE5p?=
 =?utf-8?B?N0E2WnBuWWZrc1RDZk93RnJTQmdPWGg4SGhyL01FQmVSQnNwSS8xT2h2NHVy?=
 =?utf-8?B?cUNwWEM0aG54R0FTQ3EybFhURmtjU2lDZ1l1Y2hZclZFbnBGRmVaNmVxYXR2?=
 =?utf-8?B?M2NFNVVWZnYvNVJLbmdNSEVIb2NQRk5OMlE1Z29McmtSaGtyOUtvNGFTREpG?=
 =?utf-8?Q?Qu7e4/BnApxrdK9A=3D?=
X-Exchange-RoutingPolicyChecked: jnwOj15LzBRPudhpqwxnlrcx9Ynv+T4uZOuw2k5vtL96hQSFh/CFe1S2zYB3wgrqd02i4fhhJK4+BaiQmOzoKVLjweF2JtMv3455LHcgtML2wFwryqNJthQvaQLsyfAnZlp3+8lilEzJkYvSYO/hza2cxDQTEsrwBdbNB3Yrj9iPu5lLxCBQiVl9xb6n8d51ob59BAEqbnJJOo+JV2Tm3M1UW8pAm/NvHIVtOSYW/Khvh7ceP2MJOPkIlAQxfMVPpuIm/9mdganThleRTUdSLHEVOiDamICCluyF2yrrz4jdQ6DkGaSdnN02Mb7HFNsnTmKG9eUIUl/g5nJlNzJYGw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a4617eb0-e1fe-47f0-3a4b-08df56ead382
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:24:28.2722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dOSXtjczG1NMkAnq/COXW7YcclGyxlaX+E3DtaKhUUnUGecpH/B9YkCu3VUTQX5KYK6qVrW7cVC7g/GxcbiRxnBmZ/FzQdP5izSDK1p4YQU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9736
X-OriginatorOrg: intel.com



On 12/10/2026 9:33 AM, Tony Nguyen wrote:
> 
> I noticed patch 3 wasn't picked up. I wanted to check whether I was 
> unclear that I'd like it to be taken as well, or whether you thought it 
> should go via net, have a Fixes tag added (for net-next), or something 
> else.
You can disregard this. I didn't see the commit on the patchwork-bot 
notification, but I see it did get applied to the tree.

Thanks,
Tony
