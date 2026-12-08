Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693813;
	b=ainkZiwJ0LQEfBfs5KY8Srwc/T1icsx1KNe/IJYC3tqgK0CiqimP4FZ5+FvqfosbFdvr
	 fYb8vyP1XMBA/oYXXFcM/seE8y37lnCAIqRP4E7ds7LhqahvxV3iYZvWlZs8UQfmB63Gn
	 7dOiq6NoZ+1/fx6UcUx0yGS4q1D0ihPW1rV03TmZq9S8MAw7NVqJiPA6ZYSAY3UattEzV
	 Q6HzUe/GZC9wlU3jbPZoxt0uDGZ/eWSmbrtpMZTXwKcCIwv6bwspdZ7K3GNkbCr3wUUYs
	 fMCktlroUfgNa/OmKk9nh1CpGfsXO6kn8BVZchbjcxzvUt8CrrR+Q2VMNTLA/9tQSmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693813;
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
	bh=aU685yrZIgejf2qWSftJ95h/FkBqPL0DkQv0No1qEBo=;
	b=fZhb+g51QmujFJi/uZaVaTN/bwcOecEkufY4yhOtt7tbZYM29XiUu1JIbd43/ehQQxaV
	 /y/hGQF3cqSU8yB+hnaBK4nleCQoTrKS1JkLc1PU7rHTwc3iomrIkY4Lad+W0iUPheXxb
	 Ih1xhm50RmJ0V54ubfu5SL/cGXXs/pW4rNK1UEFWMy6GxW3malK+PkAUTHZCl4SZcpM/u
	 1IC7wvMEtpLm3+Vu7/WXp6UFMpnzYO5mmM8t5qPBG8qJkMkVO3opYS4E90W1HTlpqZido
	 yKo1/yuouUPul9ccPgcib4amY7OLmKVr71yhFHzLpgA7wQlSg/CqvoWr02DIYStCeog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nr/NT28t";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E74D606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E74D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nr/NT28t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796693813; x=1828229813;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=aU685yrZIgejf2qWSftJ95h/FkBqPL0DkQv0No1qEBo=;
  b=nr/NT28t8vnaLlU0HgUr5pkP6canF4iScOsN2kq6DF03+8gQ2x/bxPu0
   wJVRcA9Clw1zuHJpaF/Ltl8izomNPcVGM1rn6SEF4YLRUOspvjtQm++EL
   Zr/ceE9TP8wENhV6+sWvgFQwDfmlZPhKSI08A3KY4N5kIdHGIpwu8lOIY
   eHYXkyY/xMZ4c+RJDv+3lrVd8XkusoVNZTdlA2ms+ufmB6AALbugAsKdu
   JYbAh8qYOgajIemN3hz0dSkQLCxLOi1tRxwZ/dIxgDunuzJp/ays5Yi0A
   56NRqXnHQPgpb289g6S7fVM8ovGTdcEbJAQA7DSM3LJA5hEwnmGwJzdp6
   Q==;
X-CSE-ConnectionGUID: 1/Mi/qpjS4mMSuSrbrpV9w==
X-CSE-MsgGUID: RgFU2MS8RXaLyLZcMClUVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5482435"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5482435"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:36:52 -0800
X-CSE-ConnectionGUID: 9JgrySo/TB+525DiiPwBzA==
X-CSE-MsgGUID: C0/P/N/NSAO5ZL3SikBDQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14644310"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:36:51 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:36:50 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 17:36:50 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.16) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:36:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FNsEWks3zGx2pon4C7vnEKuhBkDV7RyFU4hF1phLkIjqSquJacbT6VJ+b69Jpe3+SwZ+5Rlsd78rn82ndnfKfTE/q0g7AuLjASWBXvV+N3dXZ9ZwDthJbKLi2aifUOjgSVrKUa/d9o6BYxWh7OrswkPwlrSNFUbJCtyTTrlC5yRiRDaKDVEr3ef8fLyD+FXexBwghVCjWaVkMlzB5cFBLqeX5hjv0Vqz8T8EEGXDHhKmRFDRHOIpUH5dA/VtfJEVS6HqZ8vVDw7/YS+4z6MBCBte7w1k3J+8QQ4fFL9QmEbKnL4pzmHcih9jNxxlVa39lWHoyt61mHblp23OCBGpeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aU685yrZIgejf2qWSftJ95h/FkBqPL0DkQv0No1qEBo=;
 b=LaaJ2OcCWBlWficpgXcs926KAtE2wV1x4XdZj/zW8TTsqtVHrNToQWfix12rUVekv1f8qshwhy7bLUnWf3zzTgfGRRBPGE33qJZbhbjtgqP8kC+R67k6dBxYsWOG/zJw86fe/klVT+pJ9eoSWP1Ku6497E+ux+elMdnw5D/esyklEdl+MSUhShftmc8cAs+IHxkrN6asE5t+NIKXRC77ELU0pHoy5vY6qeQ5ZEPLDNVo/WEErc6/k2TQFn6wUyop2ANVrFBXaAeDvXDF8kZVRIKRCePpQVowH0qBuYWPciERkO7cxrMejVTX+l0DSeUC6qoPci3uGxzMD1TkwECmyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by LV3PR11MB8695.namprd11.prod.outlook.com (2603:10b6:408:211::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:36:43 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 01:36:42 +0000
Message-ID: <c1fa9b49-66dc-4802-bdb8-fd0f4c85b176@intel.com>
Date: Mon, 7 Dec 2026 17:36:39 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] igb: only pull the Rx timestamp header from the
 first buffer of a frame
To: Cyriel Ladriere <cyriel.ladriere@gmail.com>,
	<przemyslaw.kitszel@intel.com>, <intel-wired-lan@lists.osuosl.org>
CC: <netdev@vger.kernel.org>, <kurt@linutronix.de>, <hawk@kernel.org>,
	<richardcochran@gmail.com>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>, Tjerk Kusters
	<tkusters@aweta.nl>
References: <20261127132804.975014-2-cyriel.ladriere@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261127132804.975014-2-cyriel.ladriere@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0111.namprd03.prod.outlook.com
 (2603:10b6:303:b7::26) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|LV3PR11MB8695:EE_
X-MS-Office365-Filtering-Correlation-Id: a814fcbc-7a77-4d23-9516-08df54cbb655
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|260925021911599003|260925021311599003|260925022911599003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: jY/gHcxVqtiDJ8wrnkEX5dkF919MlhhneGQHGMHNQJCVNf9FJ2NZjJQWRm6kync1qLcnegqOaNG9k/nLhlM3eM4pQGYe6Pbw/i2mO7NWMZKaBsqfAueDqNDQPJfLz6Pko3G9wa1vXcm61syFbzeZZB/QgDIwr/LDF/gd2RK8LtO3n/tBFBHy+iVb9zTc6YmyZ2voHTM5lo90vM0sFoLGIQqEK7KJI1Be5GSGUSGrrBr+pBdBbR9Hi9V6Bi7CBlwr1jWjaWn3KU/MvsA0wTU/SRCWJsle8B5MBvzm1xSWHy1Zsoq76hQz/KNGnjPTiMA0CN+BqRCXsmmnVP+Nebw+23+F8YR5l29YadlwHRXj4wIb6mFTku4RFE6tLu37Kr8JqBbUBf1BR4AO8OOQcjK+Gh8WJJ7Tt412+6dlx4SmpA9TN5pq4vJNzNT9QffEPD4Hp0JkgYB8iese3sRNP2MMMecnrtYAIwL9d8cdkGtkJRHDcDH+DHAR5UOQUzzN36o8S6zS3MPxtaThHf0OSbxKQX5I48wt0xhpM1vm0mlriD1xGacYZ9wyhzOs4OSCHBVjCJRL/mkMVciQq6svjqmmsTOk3B2Eh1psLqOXqHwbdfZtJ0y+d+mNwKPt7wsDjraS
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021135927099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bFA1bitPdy9ETEphS0o1cDlaRUxra0lsRTZEVVYyK0ppQVR1MVBSUjlLVndL?=
 =?utf-8?B?MTNsTHh5OUcxaWlMdDFqUHg1R1FTODlRZ09aWlpiRVRuVXM5dUQrVjZiblZG?=
 =?utf-8?B?Z3N4cGJMb0tjdGRMMGljYkNENm16cDEyQ0JWbThrOFgrSC9IWkNRa1Zyekov?=
 =?utf-8?B?MWhEWHpYM2RmcDJqdlRCb2dtajlZdkZHNDlFSFN2dGdQcGlNelZ0VzNoamUv?=
 =?utf-8?B?NDQ4N09FRTBGWnRQNks1V3M3U3FGVXIrYllhZGIrbk5ZMzJxeFc0OVkyNHRa?=
 =?utf-8?B?emJiWXhOUUpJdzUycVJZcU1YQ05Tc2Uvdmo5LzY1SWJXcFhweXZSRHFKMUlw?=
 =?utf-8?B?MWNFU3NlSzA0dW9keGE1ZnV5VUxwSkwvQk1JamdWeUpRSDFMQXF0SWd2RU95?=
 =?utf-8?B?ZVZFRXlMeUxxOFdJWVNlV0Z3VmhDVmN0aHRYQ0l6bUdvUWJlVEdlRTdQUXVN?=
 =?utf-8?B?TnFJVmJiYkRXWDNqU2JHNGZRbDFnWk1leWxCUjU3U3dzYTIrUHhTS3UwQzdH?=
 =?utf-8?B?bkN1ZlVXY2pRWTl0M3NtREx6RkJTT3Y3Zlg4Vm95UnJ5VHNtUmFEWVp4WE5O?=
 =?utf-8?B?TlZmQ1dxanJOTVMxNG5OVW5xeVhnMk9rd3ZXNGxxOGQxTzQ4MjIvRHBXSmVE?=
 =?utf-8?B?ZHBvZ0xoWUVIZHpEc0R6MHRTOFgwVC8xbVAwSWoyb0d2V1FZL1FCL1RyWkh3?=
 =?utf-8?B?N1NXem5DVmhMakltbk43Q0RnNTFhNjU2WnA1ZFZPWUwxbjlxUkRMNWJnR3pH?=
 =?utf-8?B?TFlXZytTSmNhc3BlK3ZleUtTbnpKRklRQitxVEc1VXgzZmRRYlhScmJuZ2N5?=
 =?utf-8?B?Q1J2STRNcDhEMmV1d21Zd1prTngrTUFhTkNMR3I2YjBUZW9oUkY5WWp0SmV5?=
 =?utf-8?B?ekhObVBNbjNBbVg0WE5FTGxicjE2Zk8wS25Zc3VXT1MwWm1CakRJN2NwU2tj?=
 =?utf-8?B?eDA5ZVRFZmJsYmZKdnVjMi92aFhka0VwMnBjY25WU1pXRGZ4d3M3NGk1TEZ2?=
 =?utf-8?B?QkN3dmhIbmpVOU9DaDdzWGQ3K29qM0JYZDRWN2NIa2FjcHZUcW5VSE1pMEVt?=
 =?utf-8?B?SzJiNlR0ZHp0QUVOUHpRaGhjdUNmL3FWSFpMd3VBcG1aRitoTnVxcnVTanVN?=
 =?utf-8?B?WUFxNGZieGJvRlgzMnpYejB6akpidyt1ZUt3ODlTUEVQZjQ5d0hWSW1MTnNj?=
 =?utf-8?B?TXpjQ2RiQi9mWUh0R25zOGoxSjlZbW9RMld4UG1ublQ4V2RuaGdWSDFFZGNC?=
 =?utf-8?B?RWNBQmROelNDMENuYytPRzZHd2ZZcUY1TVJ2VzJrVHFWVkxuYXl4MnFCNGZS?=
 =?utf-8?B?czJxYmpNN0ZsYXFkTEp0T01rNm5OMWo1Y3JwR3NsOC9raFcyTFNhN1ZTdU1a?=
 =?utf-8?B?b2ErU0JsdlZ1U1djUkpUbVIrNGlERzkwQ1FZLytDNzFmYVBhTTFnNnhnd3Js?=
 =?utf-8?B?L0EwanF0a3c3TndpTHVsOXdOeGFrT3VuQ2tvZDhlanJUdjMreWpzYkh3VVZ0?=
 =?utf-8?B?aUlRUHZHRG4wTDNZSk9OMGJSSlBNS1VqSWFuM2hKZVd5VnpkSnluUW15ZzFL?=
 =?utf-8?B?YXpLeHBCcXpqRTQ2N1F1bTUxd3kyQkh5VmJIV3FLbXhvblRDZTVyZGU4OWdU?=
 =?utf-8?B?RTVXYmQvekNtL1RQa09uNnloalpja3haYlBYekx6b0d4TkpWVEFTdDMxaEoy?=
 =?utf-8?B?c3ZKOXpETnRuTkN1RFk4NUdqMDF0eEJnelV5MnpYS2h3UUlLYjIrNGZDODBu?=
 =?utf-8?B?WUh6dXBtN2Ntd1dnMTBxY3JMdGsxNFk0OG41THlKZk5NQVd4bU02RnhpZ1NX?=
 =?utf-8?B?aGtvdkx5YzJkR0ptRkNzVm1EMGd3dDhobWNDdjhmbVdEVVIyK2lCclNLYWRL?=
 =?utf-8?B?bjRRcEZpeXVZZTNRcmZNdGdaY2ROM3VWKzJUZEVTcXkzZFRKTmxVcys0c2p2?=
 =?utf-8?B?aysyVTR4ajBGSnRZWVA5VElPZHdkckJYZERFc2NWRkMyNGJ5OHE4em9zRWt3?=
 =?utf-8?B?TE44OGtYcGo4SWJvZlB2dFBiWjhJd1EvN2Y2ei95Z1AvcUN1TXlGY3JBcklK?=
 =?utf-8?B?c3RMUDd6c2lFcitkSy8wd0txSUQ5dnpKT1ROT3ZQVFd0VkFKNElSelF1WEpH?=
 =?utf-8?B?NWE2Nk5obGU2RjNhTFBrSGFEazJGTHlTNzZINTRTaWQ2RDRnL095aGhpZkdq?=
 =?utf-8?B?dE5ZVDc3c0xrZEgyTGJaMkJIV2Z5eGhGSEZwSUJBMDAwSXowbGR6L2pSV0pF?=
 =?utf-8?B?MHlJek5lck44Y04vS0dqYUxqRGdkdHBjRGt2SW9tVTVlS0d2UENOVkJqY3Fr?=
 =?utf-8?B?Ny9qcVB3WTFRSm5SMzlQdmI0VGdueGVBTlExaVZhU0JwT2RtNC9ydz09?=
X-Exchange-RoutingPolicyChecked: oLIKrx+14Aj3a7GX8X0UZzx1T9FUaut3blGn2ATnXPnTK9vMzfr/HB3yma2f147piwgV/Q8TtPWk8OZs+hnQDbjYIAgKg8Ud9+pochYf/TcE0fZOLDi2uA4k3sBEOj6OSuOUE5qXZ00w+c2HeG3PiG4AmjSwCcB2GlzKm4law3gb1+YAyJEpyN8McV6DKExiaVDBZG5GPOjsBm+EcAWo3zmwByB1Ppm4qm1l+a5LZNAS9cYTds+YUge+FpyhziOnlnS19gd/TZ1LwJ42jL7qQ3UDzZ7DXFKhZz41PQi7pyvt8qQGbyXUlh+b6lePIHpN41fchLnzGoaInsxgZMstIg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a814fcbc-7a77-4d23-9516-08df54cbb655
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:36:42.5413
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 43mKNtPqt4KFnHxGSlXFIsfDXwG1I1cGWDibwmK1V9qYT8MBD/YhDzewEsIvFxYpH2Dq2NPOT3YRWHdTi8ZnQNtYbOfa3JUgqtkm9D8Ypxk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8695
X-OriginatorOrg: intel.com



On 11/27/2026 5:28 AM, Cyriel Ladriere wrote:
> When Rx hardware timestamping is enabled on 82580 and later parts, the
> NIC timestamps every received packet in-band: it writes a 16 byte
> timestamp header in front of the frame and sets E1000_RXDADV_STAT_TSIP
> in the Rx descriptor.
> 
> Since commit 5379260852b0 ("igb: Fix XDP with PTP enabled"),
> igb_clean_rx_irq() checks TSIP and calls igb_ptp_rx_pktstamp() for every
> Rx buffer, including the continuation buffers of a frame that spans
> several descriptors (jumbo frames, e.g. MTU 9000 with 3072 byte
> buffers). igb_ptp_rx_pktstamp() is meant for the first buffer only; its
> only validity check is that the first 8 bytes are zero. When a
> continuation buffer happens to start with 8 zero bytes, 16 bytes of
> packet data are treated as a timestamp header and removed from the
> frame. ip_rcv_core() then drops the packet because skb->len is smaller
> than the IP total length (IpExtInTruncatedPkts).
> 
> The drop depends on the payload, so retransmissions of the same data are
> dropped as well. We hit this with GigE Vision cameras streaming 9000 byte
> UDP packets to an I210 with ptp4l running: about one 4K frame in 700 lost
> one packet; every original and every resend counted in
> IpExtInTruncatedPkts, and a capture on the interface showed those
> packets exactly 16 bytes short (8994 instead of 9010 bytes). With Rx
> hardware timestamping disabled, or with packets small enough to fit one
> Rx buffer, no packet was lost.
> 
> Only pull the timestamp header while no skb has been started for the
> frame, i.e. from its first buffer, as before the commit above.
> 
> Fixes: 5379260852b0 ("igb: Fix XDP with PTP enabled")
> Signed-off-by: Cyriel Ladriere <cyriel.ladriere@gmail.com>
> ---
>   drivers/net/ethernet/intel/igb/igb_main.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 131df3e09ba1..24be1f37cc6a 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -9068,8 +9068,12 @@ static int igb_clean_rx_irq(struct igb_q_vector *q_vector, const int budget)
>   		rx_buffer = igb_get_rx_buffer(rx_ring, size, &rx_buf_pgcnt);
>   		pktbuf = page_address(rx_buffer->page) + rx_buffer->page_offset;
>   
> -		/* pull rx packet timestamp if available and valid */
> -		if (igb_test_staterr(rx_desc, E1000_RXDADV_STAT_TSIP)) {
> +		/* pull rx packet timestamp if available and valid; the
> +		 * timestamp header is only present in the first buffer of a
> +		 * frame, a continuation buffer (skb already started) holds
> +		 * packet data that must not be stripped
> +		 */
> +		if (!skb && igb_test_staterr(rx_desc, E1000_RXDADV_STAT_TSIP)) {
>   			int ts_hdr_len;

Tjerk has this fix in flight already [1]. Also, from his commit message, 
there's another change (his patch 1) that is needed.

Thanks,
Tony

[1] 
https://lore.kernel.org/netdev/20261120-igb-rx-ts-fix-v7-2-63b03045978e@aweta.nl/

>   			ts_hdr_len = igb_ptp_rx_pktstamp(rx_ring->q_vector,

