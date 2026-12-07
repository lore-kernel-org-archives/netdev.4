Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667956;
	b=O3B33sr78F+51UAsJHxJzCD+h/c5zUFeDYoMzze6yz3UfWDtlkqBwBe9Y8iYA2rL7Uq5
	 2RyxqFD5N8+dncO/4lZ6QnWpvjQkdtIvxDc6V85zSspdNTPlE0mcYwcUjS0WzZH7ki0VP
	 wdYCcy/XkXA3g87dnaMs8duxmFjoAU4SGZj3qF1s6m+ikx0xtVl7vBy3eo8WVMIxoxtZb
	 3nvEiOgGloFwUd2PV1FYp17XQDBiiIc8kiSIHOqamye4G5nYTvr0AmphAN5D04WLlddBx
	 pgnVUD0LHr4VVXGpPXS6GbJMhdtVOmEqk197QojdfnJ3MV5a/mgAN5OUKMybYg3J4pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667956;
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
	bh=xxoX8wX3WSxjdUPCHjm+zbRVT2nlq0iVz6sq6RryXgo=;
	b=e4/wR/hmkWFk+PbRJ4l6y7BEZMtR6I57WVfot9kU5N1t0OkYIgIacMjoUAm7vnh8w3Yi
	 xp7WCmkWx6JCrruN4/HyuinmE+7t3V+QU1fOD0aRY1b5IFMRe8DovBJVjR5jb+2R0Tk+E
	 ULJhnGPGfoabIu5zTkSgfm7B9V6J8BeJZzPUZz78H6/P92uUubLxVLOtQEkXne3x8RvYP
	 McII1CFRJ2lZn0TrLijIFBf4E+olLGTwph9JLCZNyFaF4OKolUd8FdBp8lF/HANXXcBI2
	 EhGK1A4YSVrbvt3J7jP9cscXbV983dexzaC2bW2M7z3PGyUxTA4/4n2UPZP8YaL0maw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bj4/dsSl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2AA606A687
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC2AA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bj4/dsSl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796667956; x=1828203956;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=xxoX8wX3WSxjdUPCHjm+zbRVT2nlq0iVz6sq6RryXgo=;
  b=bj4/dsSl+mxvvjz8MSZm+JldUujkx44MRVPlS5Jm/+Kv8k3BGQXNr78W
   nU2wgbJU8pm2ogAt2mg9bhNfxGHfucbokAL6WROfbDytYu9TEf/FWDZmV
   xuidv4oj2UGOcGwDSZGWzARLqwj/kwf+MfIPjyatAnR3Y0q2nFSsa1Ccp
   lEbqNWolR98Y+soDG+vzHbQ4u3TdOxU81WVFpAdd5tdwSfuO94ITNOTfs
   K7us1MbFKaG+5UcBgG8YJhmBSey9mkuYen6nKBb3U1aXtmRs3MY7vVZ/c
   qDBNmBrYaHewK6g7DPY6+QXdTbojJlrtlM6oAghzfAdH7qxIrfa2/1Rjf
   A==;
X-CSE-ConnectionGUID: eggszyznRy+3795c02fNiA==
X-CSE-MsgGUID: s5x+63Q5SVaNQb2W3KzSLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5701344"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5701344"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:25:56 -0800
X-CSE-ConnectionGUID: 1UEGPV48S921A2jjcVPejw==
X-CSE-MsgGUID: nIGptpVwRgykHUEN5ypzlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14819436"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:25:55 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:25:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 10:25:54 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.19) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:25:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h/kp+MGJkpSeunb2e1f9+4/eiNsdk7QM71OUKr3qwVGReyDnPXu4josbG7qx0VtOGnskqS3EoGxFjsEVzYyw63JrjyZ14VUH5gvHWUXxPhtb/+CoR4EQbCvTPyevyv2V8ga9JTEvyqTty/5CvrCdNCyXFsyZa6eidmtYJY/NLAFVLY1tRRgN9kkqKYL5adrrc3l3+rQrLi5iSMVX4atFRmKLS9VZELAruXfDE75F+cEtjaN1UsEwydjQn/LFZumeAiAh3wH8NuVrEj6wWjKLKNnd3up5mba+fP1E+P+GmfY6t10aR7Vx8DXtVIorOau3uFRIYDpiMvpuQfDcOsDzOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xxoX8wX3WSxjdUPCHjm+zbRVT2nlq0iVz6sq6RryXgo=;
 b=e3WX9RexQkbweGDg4a7WEAZr2mRYzeZIv/rQi5zfh2d8wqQdF+0/zxK28wAOImBTs3xrEe5/bWWJEozHiAZYOOwCvIYlYhH5hh03nO9cpW9FeZPaEOcUFQ88vcz/0IEp+jjLPUKvGUeWeU4SMQGZSYOn4V48L/igCoKqBHNf0d3GscQ+moiLAQqHK6FGKfHyWJwi6c5onmDMJUVpWkNyieJaYsC0SdXZuCvdP8jGAc5GdpFMru0gU1d3YRlhH/y3djWBnCZRPvT0soSIjbK7wPrM6FuL0jeaOvbxaJfea3JLsqM1W9XY1VoJEYqwBV4Op9aqe+VUrxy1eutiH0wSgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by SA3PR11MB7526.namprd11.prod.outlook.com (2603:10b6:806:31c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:25:51 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%4]) with mapi id 15.21.0662.007; Mon, 7 Dec 2026
 18:25:51 +0000
Message-ID: <2536a184-9605-405f-9df7-c50e6f21f74a@intel.com>
Date: Mon, 7 Dec 2026 20:25:43 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 1/4] igc: Support ACPI-based MAC passthrough
To: Andrew Lunn <andrew@lunn.ch>
CC: <netdev-bot+sashiko@kernel.org>, "Chia-Lin Kao (AceLan)"
	<acelan.kao@canonical.com>, Narpat Mali <narpat.mali@dell.com>, "Jose Ignacio
 Tornos Martinez" <jtornosm@redhat.com>, <anthony.l.nguyen@intel.com>,
	<davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <willemb@google.com>,
	<netdev@vger.kernel.org>, <paweldembicki@gmail.com>,
	<pavankumaryalagada@gmail.com>, <sx.rinitha@intel.com>
References: <20261203005042.348952-2-anthony.l.nguyen@intel.com>
 <179634646953.3146.945938889144604548@kernel.org>
 <671f03a5-8708-42fd-8ee1-2b63ed36d4a4@lunn.ch>
 <f39721e8-5944-4c90-95fe-9ce0c03636ac@intel.com>
 <a848a83b-68dd-4304-8bea-d9e8ea2a2490@lunn.ch>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <a848a83b-68dd-4304-8bea-d9e8ea2a2490@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::11) To SJ0PR11MB5630.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|SA3PR11MB7526:EE_
X-MS-Office365-Filtering-Correlation-Id: cb874dee-5283-4655-4650-08df548f85da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|11063799006|4143699003|22082099003|18002099003|261021121427099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 6ZCteKBJzOoBBhxraWUhuJXMEcHFmZdbmE8+KXAVswX3GMF8H/cy2wcEqDasRdCQjA+O5zR227LNGQKNu8lkDwNFZb70AO2aJ++321JFmdPoE5C9uof/mYOvLcYMG8pObvGAjHzLYa6m+szue8jrEHPiaRLzEeh3bLXXkiyvgHhDVmQd4LBQ+N0/VhaEXelz7LT8ZwRhdtFEfYa3eLI33g2rLdugUkZMQHoJeC5T4vIoMgo+e1F12knt23YWAt5lIzCnsfAD/RBrCBCaSUNB0f25aXTMQ9IGQlr9t5WYJALky5lDPOfNiXtx6TG0G+c55OILzq2o8DhF79BiTGxbF/LSoxrIId9GC5+RDKnJ26iuM9O+TyepUxS8GqnJtPbC9xGp1kT+nSj41/Zt1Y6HCoIN7HNQj/J7lWPoLaKGIFTm2V5t1hG2m+IdIoZX61at1KkFMDfdGZXU3tIeMiUksWl4w2DKYtU01M19fG7jtGmIlsBjQ9TTuDF8MXDS9746T3qFgjadvF2cU/954HSgwESc4tczGhPZ0VkHDjuMG8kI3ZU2M7zAHIt8dlRIUp1cf6RIuS940nLwGtNflpHovqYEvehspWB8JC+Eg3g5yt6anLsCt/d2REdXPw0eRxEqE+37xbMn/TZIHe12TmF+CSTbZakjSa++qAeJ2VG+GaM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5630.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(11063799006)(4143699003)(22082099003)(18002099003)(261021121427099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MjhNb0s3b3RydzVqbHltYWtBcTlQWFlxa0QyRnVRSnp1L3lNRXlMSjB4S2h1?=
 =?utf-8?B?dVhSSUdrMzdoVEdEbWZ0T0VQS3pEMFNlT0pCdkdZSWc3SzFWSnU4TkpRTXhu?=
 =?utf-8?B?NnhWbzNiYzZBSG1pbnZKdDEybHQxNDlGZnFFUTlXd2Z0L0pndmNCb2ZXVlpK?=
 =?utf-8?B?Uk1RL043b1c1eXdDcGNDK2paeUVndVlhbDRIQ1pzckp4ZmM1Zld6aWRYUWpZ?=
 =?utf-8?B?Q2pXSUNLdWN1V1lkNXhjUU9ra1czWnpUcXpEbDIvd2pBVHpSdGVsdlhCc1Rq?=
 =?utf-8?B?NFAyM0sveXJxOWFibnlITGlNNGYrMnlPa1dMZ1BpNHRvb2s3UHJocXdoZzh3?=
 =?utf-8?B?cnErYnhJTVZNTm1PczBaQjJ1WEFmT0tmMFFmRU5nb0ZjWmJGQldNTlpBWC9F?=
 =?utf-8?B?SjNxM2tLMkVSWmxUOUduZVFWcGpWTlBmTUEwTUY5dEtIaTgvS1AwaVh5aXg3?=
 =?utf-8?B?T3M1ZWVkUlEzcXZHQ05wNStka21oaVNEUGN6eDJsRTFRNzhXc0QxaVJMbkVG?=
 =?utf-8?B?OXNQUEVra0ZMUVgrS09ZbEIvQlMvdWpPSnhEejl5L3BYdnJRMWU1eXlrWnJB?=
 =?utf-8?B?cHRpL3FndkRsSU9LR3YxaHNoRkJwWnA4bzU1Z3FDaTJKNHJRNmNmUFYySmtv?=
 =?utf-8?B?QXB2TUE5QkVEL0hzWWhPRDZUQXlQSzFNa3JHakprWE1DdVNpTDV2TU42aXU4?=
 =?utf-8?B?c0ExWlJGL25WUnh5alZuRmlTOUQ2LzVrZXhuWGtUc1Z5QWdSQy9lZENBTEJ5?=
 =?utf-8?B?Z2JjbEp0YWN0OGtnMitsVzhJVXIweFZsMFRoWkpvcjlIbG1YNksydWtFdmJ3?=
 =?utf-8?B?UCtkTHFzV1VYYjVHbSt1ZHp4UlhNdzlqcWVrc1RGc3NpY3pKK3laNkMzNVZ3?=
 =?utf-8?B?dm9NWkFsUkJPSUxtNnBtTnFCSTV5ZTVEVStkQlA4U0VXRUtaUDNQTldCbDFt?=
 =?utf-8?B?MkRQRytPOHE0aW5mb3Q1dmhobUVtSTlCM2R0VWltc2VlSkhjQ3Vkb1Q3NDFB?=
 =?utf-8?B?bXBST1BnaHJCVms0RnBidGZlV28xS2xNeGE0RjdtUGMwWjJhRlp6SHowWUcr?=
 =?utf-8?B?RkxybkhaTU5CL3ZwUURjeDZjd2wvRjVLWFdkS1ZyOGNtMjdZK094ckFxQWZ5?=
 =?utf-8?B?cERmMWpJYzNUTzZLWFgyYWh4YW5vdE93NUpOc2J6cTRyMG5ZdHFMdTVlVXJl?=
 =?utf-8?B?d0h2U0VKKzY5aDRzYmNOeEZldHNSZ24wU01aaDcxcGFrZENoSnN6enJyck5Z?=
 =?utf-8?B?TW9XQXhUS29iWTQrMXM0dldVbzBWV1QrWXpQWnV2ZlBkY09qcGZXVUM2N1NV?=
 =?utf-8?B?bXM1dlpubUZzaThvRGR4WHEwSWUwNk4rYWZWSEpha2JvdUtZQ0dCY1BNdWFr?=
 =?utf-8?B?dEhhSnQ0QWlHT0tpcG42eTNJNW9HVGdYMGNqSVVheGNXWkduOExQbUZXd01K?=
 =?utf-8?B?aVkvVjdob0Y1Zi9NY0h1NDVYU2x2cXJxNmdHYlBuRGNUL1UvMWRsL0h0enJp?=
 =?utf-8?B?em9oY1Qxb3pFSzBuNmFkWGpzTlZMOXIwUG5Uei9xZU9UaHFaYzVsVXY1UFRR?=
 =?utf-8?B?Qml0b0k3ZHBBQjF5Tll5R2VabjlTYVJGRnQ2UWpaVVpNcS93RjFPMkUyOFN1?=
 =?utf-8?B?czdQTHZtMXJCa3VTZXhrMGJCWUwyNXBVQXczQUFVVXQ4MDZTOUlidnNNOUdz?=
 =?utf-8?B?UllHYXBTZzRhRzNPQlJZZGNHQjY1dkxsZDRkWW1qSHFJTVZqV0NsVkxOa2RJ?=
 =?utf-8?B?QW8reDFTeXdBeWxUaDYzZzJweGNKcXVkdTc0QnA1OXpRajlIZXZTeGFXc2or?=
 =?utf-8?B?UUZieWdtZ2pReW5HQ1N2eStPa3drZFJzMWJWdzJ4cEpGMHp6b0JabjJQTmo1?=
 =?utf-8?B?UG5GZFhpS0pPa2Z6TDN0dXFPZCt6UDJXZ1hsV00vSUNsQWpnL3pVTUFwS2xr?=
 =?utf-8?B?bjBwRUZ3aVdCRjE1YXVYVGFKdVN3d0tEczJkNlQ1TnpnM3IvbC92RFgyTURS?=
 =?utf-8?B?Wmt2V3dORFhOaUViNnZIU05xM3dHMlRPbDdzVGdzeHBTU2pzNnVhMEVFeEt3?=
 =?utf-8?B?UjRvaThaRVdybU02NnRxTjMwK3ZLM2VDdHVVOXRlem9vd2NrRTJBNlFwTVFm?=
 =?utf-8?B?MjRkVnFMSysyWFVxNmE5Z3Rueit5VGZIR09QY0dNVS9TdXh0Tm9JWWc4TjRx?=
 =?utf-8?B?TEwxZ2tNQzF5ZWRHRUNRalQrYms4SVBVQ055S2cxK3B5RjdMUU1NN2ZXWVRH?=
 =?utf-8?B?VDNUSHN6V3hlYVE3ODZjRGZOR1FpNHMyYjFGa0RhbkllSmJCdXpjQkZGQ2J0?=
 =?utf-8?B?eE1WenR4aUExenZpdzlQV0o0eDFjODF1b01RamtFSUtEczhja0xSdG5DV09P?=
 =?utf-8?Q?hw3wSFamzuVrZ39w=3D?=
X-Exchange-RoutingPolicyChecked: NJYJHVnBsc8hY20YK2s1KTFhTWDu7DEfZZeITpfrwl9Q5zhMhLzS1FPc5HU3GajxAgMDcGzrxcAXZypSctdpLkwppM/E0uaw3eD5nIW3tNc6WAZJIKZtSddTf98nOzN2RIkIbnn2eLbnNif9TVviJGq4eyp5IvJLkcZ0FRGu8jvcoN5KIS8WWHKPfDF+Kk97w0tjGYFnSyUWZNIyW29kLE72wPo7U1bKgc6uoBDTsRpYVlyWqt2KcVH3WXRE0BkSfQWAc8Vuc8L2EEa76xg8Zr/zKTk1Zq3fU7n/bWirXa4CH3liYleRFY+JXy0xE9LP5QJA42x9SBAthTUC5HiXyA==
X-MS-Exchange-CrossTenant-Network-Message-Id: cb874dee-5283-4655-4650-08df548f85da
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:25:51.5423
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xepF4LQJXJP11E0m1WM2ax68Xr/18UIAVd4WKUzu3OhH07RkVtFo5zPbC2vfvnlEuHH59Zyi3SRiu2eddGl1ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7526
X-OriginatorOrg: intel.com

On 07/12/2026 0:38, Andrew Lunn wrote:

> It is actually quite easy. When you add support for a new device, add
> mac pass through in the first patch series for the device. If the
> device was not supported before, you cannot cause regressions.
> 
> Just don't try retrofitting mac pass through to an existing device.

Is this the approach you recommend specifically for mac passthrough, or 
in general? I've certainly seen, and introduced, and fixed regressions 
caused by other features that were introduced after the initial support.

> The LLM has pointed out how such regressions are going to happen
> here. So all we need to do it wait form somebody to report such a
> regression. And then the code will get reversed, unless you can fix
> it.
I understand the point.
What caught my eye in the LLM report is this:
"there is no way to opt out"

"Opting out" on a system level (disabling passthrough in the BIOS) can 
be considered insufficient. So we need a way to "opt out", or "opt in", 
on a single device level, which is configurable by the end-user, and is 
accessible to the device driver during probe. Is there a standard 
solution for something like this? Feels like there should be.

--Dima
