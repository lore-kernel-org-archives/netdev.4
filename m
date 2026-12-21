Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797858950;
	b=ClhTAUEIlwQyVossluCpFnzBXIu4Tyy1BKAgl7+s79o7lPzUGyHZcCsWdFi0bd8JnI3m
	 nl+U979ZNrxmFq8TnWDpfCVorf265/+v4oTTdzeuxDcDASV97O98mHlj3iT4e+TC5fJWd
	 a829Gt+TG/5QlPdw+7wO801FuCbL8XutVHtHkYni5pMaIFKQszDB28AlgQa2i3vc9G2+S
	 qCW6FFVwS6Rwly4XZi+UDeB+EnuvzAaA5S+DIkdHtUq2fDLzivPAwsrSCtu2vfVELwUgY
	 xv8v2yjPKYK4Q1cdtXFpnKbIteorWNzLUlW9Q3GtzA0F8keuB7PfGFXF5LiC0UCbwWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858950;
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
	bh=5wOmBevDzOheXPcTNWokTwtuQi4/M6hP0N2r7MCzEgM=;
	b=hl/v7KwM4fgVDkNeL5IDv1KgjIw+zMiYbfBC01ea6M/0DegFt28zXjHSRe99VWBvnnKd
	 Be/yFUVbsPG2jYFzy4ZKwxTwL3qyROxAXQRrkXHvEs6rZvg72FE7d1Vhqp9zjKu37npWh
	 g9yOoBH1tcftvfGpVcYifnz+pHc71ZzqQFH14A09lBRBKEbDqRt5tF6iCX4HBivBA5NNM
	 syzf8lH17BxL/2oJI6jHpp94rFM2hrRSoQy7h1wVPMGyV+adDFmSZToJW2xj7YxIKbjgj
	 vPa7l9aHAZ0t7CVzF2vQZoV43BmCd7YGVgYUJaO8CFHifsawS9DgonKxC36rmQbmrLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WPH2K5tK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F117A606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F117A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WPH2K5tK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797858950; x=1829394950;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=5wOmBevDzOheXPcTNWokTwtuQi4/M6hP0N2r7MCzEgM=;
  b=WPH2K5tKyevwqXvEbU7fHB5SxIZHp/mGI2qV1dqopZmQDkGwrLAYfyfk
   hFJBKs36WD73e6QPYEGyASKYSb/CildJOskx5m+ilSIRnzF4IvQTavMIU
   PGiqdq0wCVa9dCFHQ/HqpFe/N2xoMYRF9LFZVdRQS4pfsz6odpTZwKlw4
   nPm00BrpcMttkUTbDpXrwm7TLKBJLgm5i/ESRYsZUnapRu4tZ63wFUcp3
   /k0STd/MXWlOvTAoqW82y8cE7po3a7byxeGrrDlkO8qiVXsNLXGYEkM8m
   9t3Nfz2HxdyH8/DtSEY7riKH+9NQ/OqzvO5WZQg4hyj9z0AWOk+ENoZsF
   g==;
X-CSE-ConnectionGUID: hCMaZMX3QgijwiAr8jxakw==
X-CSE-MsgGUID: LXpamwOLRT+fufA1pnQIfw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6989341"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6989341"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:15:49 -0800
X-CSE-ConnectionGUID: 2olyjCBOTPSsscdxTG0DTw==
X-CSE-MsgGUID: RxcRA+tDTiC5eJCkawfFVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19458152"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:15:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:15:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 05:15:48 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.17) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:15:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=prIrzIr261tb0aCcjMBVPfk60uaj3EhvXalOhEJAysZ3zzpm5aGZjg40Ted7ys+Q9OB7rp3Xuub3csnhZe2/tNHMINOTFFPG50rr5YzK6v8T+E77BYOZrp/tlUS2EN+OAmedlKR6h+ex4D9flziKu89OJHrsa58PYcLirqYmlso8wuxBQw9sT70K8JqfVDNsLTZA3uEHYS7IiOk+PWJxwZYKqmIqOTaQGTJwKAj5elALAUUXfhr0xl0+16aEvdc29zjxKSY8OCkR7UeZCjiEcWTtNnhR7ac+xRek7+1KV5LwZ0Oto3niV4PKXjz0G+6QiKfMtR+zoPhL48eREXB0lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5wOmBevDzOheXPcTNWokTwtuQi4/M6hP0N2r7MCzEgM=;
 b=m6BJNg4yKXqkJ2J/2qwO6MRuP0HRy+YLLAY9OtyX/vBJp+ALWz5GObUTDrQo3YEyB3Nq0P7NB7UJfz1WgWaW77RwkY6GFP1qN3cZCXBp3HhjlbY3/l7qumhgrt0L/V9nMb089of97BkGgpxtV0BsCiqNHJaYi5P9li56xhzDQJJFiIuf7A2+o+MqJidERWwc04n67IZOKOprRQhcmq+9E7CV0iYVoC/C4LRpPxyMhpgjTRxneJ3HCNhYUfAFnMAoNL7H5ocvp+PXG3c3F/mHy3o1c/HTlbtyl+/NyosOeo4MUJdtByjwdASsbAXZuliif/vr+vZSwvbs8JVlta7bAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by IA3PR11MB294782.namprd11.prod.outlook.com (2603:10b6:208:716::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:15:45 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:15:44 +0000
Message-ID: <d3d24113-b534-4b71-b5e0-ec14c707ef13@intel.com>
Date: Mon, 21 Dec 2026 14:24:29 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v8 00/15] devlink, mlx5, iavf, ice: XLVF for iavf
To: Jakub Kicinski <kuba@kernel.org>
CC: <netdev@vger.kernel.org>, <pabeni@redhat.com>, <willemb@google.com>, "Tony
 Nguyen" <anthony.l.nguyen@intel.com>, Aleksandr Loktionov
	<aleksandr.loktionov@intel.com>, Michal Schmidt <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>, Jiri Pirko
	<jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>,
	<jedrzej.jagielski@intel.com>, <anzaki@gmail.com>, <brett.creeley@amd.com>,
	Petr Oros <poros@redhat.com>, Donald Hunter <donald.hunter@gmail.com>,
	<cratiu@nvidia.com>
References: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
 <20261219081734.45f553ed@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <20261219081734.45f553ed@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA2P291CA0037.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::17) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|IA3PR11MB294782:EE_
X-MS-Office365-Filtering-Correlation-Id: 43ab9d0b-1c9f-4a58-2e3d-08df5f648520
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|6133799003|261021121427099003|261102123227099003|261026121527099003|56012099006|4143699003|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: O+GS03eiVvXzYDIVbhDmeJo04gqXVseGLFOToDp/q2fsYNtGsizt83wMiYp9r8A7GE+9o3syOLgKy1jZHX+/V5LSu4uRG7bFIlTXFayac/V9G9wCmNEj6UbntaLJxMfvwMAoE7Bpnt41UQeK7NsXjpkI9NKVZUa3DcHun2GN1JKaaP/f+GkmOyZ4C2wRNDcR4XGVKfDIYP0yhWzO4VCjFoSiPkKkiFCeXUm0THdGy7FEzMbXZHkhWgR1xHPh9YBml/QrU0XOC8JNY7vgZ6+jLqe7EsItzY+zRoaeaYvGk4SN6ILX3Y/VUBpa1xdjvnqjoaQylDhg4BCfGbrojjny8J5k1vjyf+Dmh7EuuDjZuvi6S9OJn4bKb+kVyXKeKm9ZFJinFV3TgV1dysVIuajbFnmh26IsIAEjywmEEgUSMfRMYkNAHZJkSnO964v0VaqFUrC0FImfPLaxneaI1KexB2EEwLlVSSX8OkzH+kIv+nXcF2fMGYeDwRjnVtr8tTPaFq9mXAVsRj1s3WeZwmI1NZ8v5ItpU97HBvgHyfQgPt8EEmVbirTFXOmHEkE8o6Wv/VJD4p+0MRC6m4WzURgRSmeM6Xlga5b6zq3gkC/OYfzz+cED6QKW3IsCQLm88+91ftoRvDbnv1dwf9FmXzRkV2QqmmW+41S6okBVd2RHpXo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(6133799003)(261021121427099003)(261102123227099003)(261026121527099003)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a2FsTk5zTUkwVGR5aE42aWZKZjlyOE0ybUR5RHBNdkh3RjNwRGNVMDlLU3hz?=
 =?utf-8?B?YXR5SVdlRVhjWUtiQUhrYjcwZ1RyU1dhQmFmM29YcDVSMk0wbGdxZzRVeEZT?=
 =?utf-8?B?K1VIS0ZHMERhRVhkMHZlWm1nTWltOGdta3VuMjZoTjdSZDcwSnBld0xHb2Y2?=
 =?utf-8?B?dVMzcm03b2s5YmdEampoVWM5V05CM3duUXg2SlRSdFp3bmVPczFENHU5dUxu?=
 =?utf-8?B?Tm81ZkMxOUJqdnlmSG5mWUFmZlRJS3lhL3dWcVFrNFU2dklUVFh3ZXRDYVMz?=
 =?utf-8?B?d2VMcUxhcjZxUmtaRnZLQmxTQ3U1QTV3YVFxS3FGcU5NWFN0Y1JqdTcvNHQv?=
 =?utf-8?B?ZVA0bUZ5NEdxdXZhVGZkQktiWU56aUUvY3FXTGtYL0xlT0ttVk5nRkNuNXh0?=
 =?utf-8?B?QjM4T0xSRG41R29TbUw4RGpOYzVVU2lHUDRGR1V3bG5KVkU4UUpUcDFtN0Fu?=
 =?utf-8?B?OWRFVGtqWUIzV0VrMHdVVmtKRjh6OUxGUXEzYmM2b2NCME5PS3gvakJPU0ZX?=
 =?utf-8?B?UXExUjErOEU4ZHVLSzFiU2xCUy9JN3I2aHpUOXlDM3lWRC9tclJ5cFEycHh4?=
 =?utf-8?B?T3BOZUl2YXFaUHg1VExnbFA1SSt4aVlqWExwbENzZWJjejBxK0Q3a2ZTLzEr?=
 =?utf-8?B?Wlh0cFFGYmpIeVdHVFVlZ3NBc0ZzYzBHaytTVDJNai83OXhqTkxTVWtBZ281?=
 =?utf-8?B?MUE2dXNLM2Z0U3l4UmtBV0UyT3ZnamxtcEZIWEUwazR5ejE0QWlIOVNnV3VY?=
 =?utf-8?B?STNQU2dYRkRCNkF4a1BHaUFodktGNERRM0dnb0tJa0REWGd2elRMSlNoSWFq?=
 =?utf-8?B?Z0drOC9rczBJc3R4bmtEZkREL2w2UGtIOThPMUlzQldDeC91RnlXQ0lGY1hP?=
 =?utf-8?B?MyswR2ZaMktaR3NMNDA1MTF6bndraWhmNC9ZSUJGeXdtT0JHTnI1WnQzeElV?=
 =?utf-8?B?MjlKc2Y4dTYzYktwSFJNa1Bxa2V6NUdOeW1Sa2lPV3V1M2NDWFpwazdpNUlS?=
 =?utf-8?B?My9GeVJCbDVVSklVYWxEVHhIdFc1L2ZIanhZeG9QZ09jWDUxL0hhZU1oRCtx?=
 =?utf-8?B?WEhYQXNadWx6SXRzZnRXSWZzSlM2MWhiNjVVTWRWRHp5YWY5V1NLN0JmSFRJ?=
 =?utf-8?B?UmpkdDNjWHJZYm1vdG9uSTBhZWE0eDdRejJBMjg1bUc3MVkyWUE1WjVvaFRa?=
 =?utf-8?B?aHBTaHBwcHFQQUl3VUgzeXc2OXRXU3IzL3o3THlEazZvek9leSt3WEd4WC9M?=
 =?utf-8?B?Tk92ajZLYTNxcm5FSWdiZ3lCNlNqYXQ5R09pZDVaK25Ca2lLbDVwWjNDMmtB?=
 =?utf-8?B?Y0d2Z2dyOHBzb1l3Nm9uNEowQjVxZVNKa3FzdHpJQ0Y0dlJXVUl5LytVeitJ?=
 =?utf-8?B?TE1Jb2ZZamFaR252NElHazNpRWxJNUVaOEpybUMwajJ4dHBuVWpscHNjUkVI?=
 =?utf-8?B?dlNTcHorOHJTOHhFMTlhajlDUlBEOHRZK2RLMHJIU1FTcjdKZnZGRXJHMDhC?=
 =?utf-8?B?NGxDenhLU3FKOTdXa1lEMXlpK2swbW5zdUdXOGE4VDBIelRWeTFDd25hK3NK?=
 =?utf-8?B?c2k1SEE2VStYcTVFMnk2a3VjZ1lPbDQ1aC9qeHlWUkRWWGU5UXpTWm9UUm42?=
 =?utf-8?B?ZDhTWC9NM1hiYlN2V2R2N3o2dEdCNGhxaUhWRCtjZ0NTK3V0d0JxRHZkNHVY?=
 =?utf-8?B?UWk5bXJMaTBGZ3RPSkZDOVVOWENuQTFjT3lIUHl0blRYcVpVUXdhclpueDJz?=
 =?utf-8?B?QjdwQjBReDFHc3JHYmg2TGx0SEVEZnQ4WnRjUUgzT2pRQVI4QnJ4eC9lRHdt?=
 =?utf-8?B?SUIwNkJKZ0JGSXhaUC82SXFPWThESGVDcGpZMnppMHdpRjA3STMzR3dhM1Iy?=
 =?utf-8?B?TnpSNUtnK1RLclY2ZmdMTlVoMXlna2J3UmJCYkVPWnJBWUhKK09ta3dIRGZs?=
 =?utf-8?B?Zkl2NGZxU2dTNis5RzF1ZmpscWtlZHd6bGxWcDVDTGI1NXZOREJoaHNNMndF?=
 =?utf-8?B?VHZvVkxYelgxdFFBT21qbWM5d2lXM2NOSmt4UDhpMy9LNWRFK0hqa1M0SWVO?=
 =?utf-8?B?UHFyWnJPTGk4VWN2T3FOUXdIUy9aSldCYkFycjErT3pPVDQvZkROY1BVcE1L?=
 =?utf-8?B?b0Q1d09kb3lrOFB1M2U0VVBxczQ0dVlYYzBGakhsdDVYQ3JuOG9HNnZkeXdu?=
 =?utf-8?B?ZGhXM1N6a0RqN1IwSmtIdlZ4VHF4aG9pMTJZRGQ3VVMvTzRrQjBMbDJHWW1m?=
 =?utf-8?B?TFBNRnA3d1ljRWxFWVd0TEVsMGhONE1yTWNRWVVRMFlzeTBvdStIY29FdS92?=
 =?utf-8?B?NTNLKzZRaDdtSUJpNGNER2lPUll4c2hjZlI3QW5RdWlWMUljdng1bVJ6ZEVm?=
 =?utf-8?Q?Smjh6XjNbKkt6Z8E=3D?=
X-Exchange-RoutingPolicyChecked: IZ9Kyegfnz5HdfiAU8hCuDfbBSnAE5TSPpWPvnNUZfScuEwjyjgNF1/8okddjJQvo7PCrbl9dKwXkpcVoBTggPnkRriklcI3wHZq+tkugUxZbrCXnxdciDmgBpSmaW/oznnKNLqMzZ1Pb5dJg1YJb/u8VGc/XJ2H9oqpeKZnMVUGLHF+eS9t/YpuM6bsWDQHNM6MVPseGnEg2liPdiD3afJ6TS6EE8s5gCkAn7XNSBXDaBfgKimq4h+5YFdhpZb59203Q2PYKZ/DWCL3NxGJzKkUbNUYYgpvluWt55CGoeMQrvUMtBtBqnHpSzpQraYEhG++w6cCzoZTN6W+7YXnMg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 43ab9d0b-1c9f-4a58-2e3d-08df5f648520
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:15:44.6356
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dnWQC0UUO1vkXcq7dgHoBWZlBxXZXcvQhzaulhx0/CK4obzsn5igpJmKxS4x8CRk3YVsfE/DApowWD7A9EINorUpxlljWdXLpayxm4h3ulo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB294782
X-OriginatorOrg: intel.com

On 12/19/26 5:17 PM, Jakub Kicinski wrote:
> On Fri, 11 Dec 2026 22:46:08 +0100 Przemek Kitszel wrote:
>> Each PF and each VF has one "rss_lut" resource, the size of the RSS LUT
>> it uses, in entries: 64 (VSI LUT, VF only), 512 (GLOBAL LUT), or 2048
>> (PF LUT). The "whole device" instance reports how many LUTs of each
>> kind the device has (size), and how many of them are in use (occ),
>> read-only. On a card with 8 PFs:
>> $ devlink resource show devlink_index/11
>> devlink_index/11:
>>    name rss_lut_512 size 16 occ 0 unit entry dpipe_tables none
>>    name rss_lut_2048 size 8 occ 8 unit entry dpipe_tables none
>> $ sudo devlink resource set pci/0000:18:00.0 path rss_lut size 512
>> $ devlink resource show pci/0000:18:00.0
>> pci/0000:18:00.0:
>>    name rss_lut size 512 unit entry size_min 512 size_max 2048 size_gran 512 dpipe_tables none
> 
> I'm really not loving the extra instances.
> Makes the topology so much harder to grasp.
> Can you not register devlink ports in legacy mode?

the same number of additional instances as in eswitch mode
(probably I should just reuse those in eswitch mode)

will think more if I could just migrate the whole feature to eswitch
(not promising yet)

> Some kind of explanation of what you considered and why it doesn't work

will both rethink current approach and restate what does not fit

> would be good, cause patch 14 clearly proves IMO that the approach taken
> isn't obvious or clean.

yeah, it felt cheat-ish to me too

