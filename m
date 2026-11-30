Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061521;
	b=UjRoFWdhgliyEuNs5KhtX1+fedqcF2Knci+tPNrcdEk32nuLONj9xnOkombXqsAxrqb9
	 V8OyxyBLK4nQcRp0yC+1xFuKosWm69csIoVxRGcOenEWg8Kfcep/6CPjIMeXXb/LTr0aW
	 48FcwA0sLC7DJ49z0MdTiKqTWusXQ9+r5jEjChT72qAbCDGuU214wskM8L8sU2AlyNSHh
	 UgJsDef2znc0aiNNDRgVAsQlyOcV4akAXkbpcr0hQo/potmUny4EtwE4KaKERQTyA8NuI
	 PlS554pxy/sX/qAYKDMsPFV+v6xIrLLzRXIpPySzBtelocH39SqPL148Cc4MQYDtWMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061521;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=7Z6E1tvgVrxWNOwC6VdbAf/GfTahXVA+BkDfScsLL+0=;
	b=mQbRDLKRORGHK+DDVCMVrHln3nsVSLasslyvJ915FY107TsoNfayVpbZnIRyBVC5WAiz
	 Shp5U+TeREmjuy3eo1lyRWb8pqSAsdn43V5GnET1pZjogHwUYFMI9NDnk+gcxgx/ps240
	 78toTTqhrH8UNW2nu0/xzh13S6fxxgEVkXVvf8TayScdaVDFqUGh3uIgO5X+Dbdd/8Fo9
	 Q4WpDF2CgLHVI7alCj922NDIs+wS03y21Wr99ZOzsf4/4LpLoRE4DLpuG3gK9q6VPckIN
	 jtzurGbgPA+VARu+wJXAxmKFixMmBxOuPVYQArXlAQhuME52ePFYimUAnAWMxE5NN5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L1rTPPFZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A18606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A18606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L1rTPPFZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796061521; x=1827597521;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=7Z6E1tvgVrxWNOwC6VdbAf/GfTahXVA+BkDfScsLL+0=;
  b=L1rTPPFZPb2SMgGF5wWPVqNPtxL0tyXmUh+blYC2E4+wb5baqU69fkzY
   p3pET1WDSzdUFf1vpSDF/s/5bTrkjaWChoknpurbLTPXAnXtQZOe5IEzt
   IVasKHaSLFodgn8i3Z/8ZMWwkIyxBgpvFjV2ftHTVVL6LsIEAF0TzL/39
   1eLWjliTVzOGrmcTXdU4JGQkWiqWX1urRPwLn5JLe7GOJZksZJuO24Hj1
   pO7dbmS0GdjcotRkNoG4XXYZD6Glj3+JT/ZbnpHFhFAaytf0nCR08qSjC
   0ROKEZbn2bRc+uT4xZ+RX4VkWhPxlczTD3Z4EWE8J0P0THzV74HkKuTIo
   w==;
X-CSE-ConnectionGUID: 4P9CgUH3T4atzD/j6J7jjA==
X-CSE-MsgGUID: TpewSWS3SVGEJgaYX84Viw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4789549"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4789549"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:58:40 -0800
X-CSE-ConnectionGUID: dsXZv/3oQj2ssuIaxwXKWA==
X-CSE-MsgGUID: OxEijK7SQVm7RRcqLZfhMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="14765196"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:58:40 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:58:39 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:58:39 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.62) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:58:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ce/vxblnS06UHHWI/qJUEvldT16LuvOSyh8Xx5WDvFYn5pEu2Z79XG/42MEn6HsXUNqm3hr9aFhCdfs3qPbPWDZ1MfjiMxIA/pA6g3ybx/RZ23SsfAeXqZvpZ18dn2jdHNoLtQNyvGPahj90DF3nDI0zshIolxEJNQOROSdlA2UAzoY5O3xcNhoz2f6IgHvJeUGaTiKXjqF8MAOYuoBWvLKbIQMp1oSn0ktKqdDk/qhSBoPQBgAc8D6AEZqQsLoFvyLoytckNAnsXj1YB2ER2Uccd0WH7QmP8ZGkxP+8Hj4onCTXj6QhzZFbQqbMAKqHLK5m6PlPHJJsGToK9KacWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Z6E1tvgVrxWNOwC6VdbAf/GfTahXVA+BkDfScsLL+0=;
 b=EMRzy7XCKVts1itqJIDV7RxmzEDZvlJABy43k2fj3W84ZtpQRRTx0bIZvyQwodCngf/ZAIvlQadnpQ2hJgF7mdZoFSA4VoGqkPmWhEuHqlyAg/xBxSkBYfPkB7A8tTDrxZ2yR2T81aqb/lTjpH3d4oNtE+XLHxjCKki69WHflkz84SAx3BKbGB8Fhrom8oH/rlK+GMwup/lT91YJvPQ5uFolJfdkEwXdwY9FYEGNOzit/RADDHFMHLKNbpIovDguVqwbqSO5ys8F1zuNrDsZKdsOmTmfLAVl1fu8/xTfg4NYOLbGVcQPzA4g1628nPcW730JACFhSHl5OxghrACrLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by DS6PR11MB301491.namprd11.prod.outlook.com (2603:10b6:8:413::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:58:36 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:58:36 +0000
Message-ID: <b508539d-0103-41dd-ae0f-befe1f336ccb@intel.com>
Date: Mon, 30 Nov 2026 09:58:33 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/6][pull request] Intel Wired LAN Driver Updates
 2026-11-13 (ice)
To: Paolo Abeni <pabeni@redhat.com>, Petr Oros <poros@redhat.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, Jakub Kicinski <kuba@kernel.org>,
	Jacob Keller <jacob.e.keller@intel.com>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, Magnus Karlsson <magnus.karlsson@gmail.com>
CC: <netdev@vger.kernel.org>, <intel-wired-lan@lists.osuosl.org>,
	<edumazet@kernel.org>, <davem@davemloft.net>, <andrew+netdev@lunn.ch>,
	<horms@kernel.org>, Marcin Szycik <marcin.szycik@linux.intel.com>, "Aleksandr
 Loktionov" <aleksandr.loktionov@intel.com>
References: <20261113231225.1864810-1-anthony.l.nguyen@intel.com>
 <20261118115915.116177-1-poros@redhat.com>
 <20261125124652.3843638-1-poros@redhat.com>
 <81c519b6-2d94-424e-8cfe-22ed8c1d728b@intel.com>
 <d3555d86-a7a9-4ff8-9e23-04bb3e351de7@redhat.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <d3555d86-a7a9-4ff8-9e23-04bb3e351de7@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW3PR06CA0004.namprd06.prod.outlook.com
 (2603:10b6:303:2a::9) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|DS6PR11MB301491:EE_
X-MS-Office365-Filtering-Correlation-Id: 46378967-7392-428d-271b-08df4f0b8e35
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|10067099003|56012099006|11063799006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: lyJRYiFx4zYVus0w9NYhzauq7yU6YKIJucXTfWYlNsGcKpi2eeum0WaUixzotTDcIzmptEhfyhDBDEchPwjn9CrMEb3jpdj4B5lQHdjnUSeBFzlmC2RNr87d8wgMSjEAYxtouFt3j/qcbb0CB0neSRxXJ5sCw0UtwI0Yzspmfgta9DZrppK8d/maObOJeFiAAFAad6zsDA810jYdyWQFVQQdUJRkb0/2RRO6vtIwxUEVbq3NVk/mA1TADUj+zMmzcrCCew6tMc0u1SOxlx3TBB0kBTm86OEajFHmaLQrB4Jy9+a0jCwVnB7Eaca/WFcTJpTju4fSQeGiZ12iv02I5L6KUpNWYaG2MlTVKM+tYx+bFn9YpVuUnF4O3TT44fHa5Z9aWFFI5pXl4Q0t6M+SVtQO/ciCC4jKOJzPZPA6kEgP4wENxHX/kQ811B42+LguZVt/eNMkOSocsYJmgQTogLa6RnZJEjnf625QinFE5MsIqfiI2zI7L5TvrhVqN5M/2XJViArTVbYkn5sTRvp4BCeKWOG6hZ2L+Isz8FFX5uLMd9Ne5UCyAZzUWEMaU7q83tujBRsrk63/XsPxdteLCbwWjtUvi/BhAFhB6jyFeyR0Tw7DMlKtWKv/a5t+TmkXrBpkptmhWw+oE/s/N65NVg6wvq4/AoR48bCHU9a68l4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UVhoSVl2KzdGc3hoY1NtNGtVb2F6VUYrNGNVSWlZWjZTckJNMjJzVDVzb2Vh?=
 =?utf-8?B?dkhreXhZUkRqT2xyd1dCNFIzUFlSU2htYTFsOHdtcGV2T2tTd3pud0N6U1lh?=
 =?utf-8?B?UGdNQ2JOeUNIV0c2WkR0eUNnUFV4Mng0RXZpbjhyRy9BUE1hR2REUUpmMnM2?=
 =?utf-8?B?aGR3MGtPY2hQbHg0dmxrRTA1elVBTHdBeTBjT1hndGRTbzdpTXZXNUY5R3R1?=
 =?utf-8?B?ZDAvSzZDcGhsZUF4aHZJeDNKUUEwdWV4azE5R2F4ejBWVk1YRGVKclB6Yy80?=
 =?utf-8?B?TGNuakZjTURGcmlYWHlZd1VWUG4rcEJuZkJNMzdjRFk2S05QYUd0OGlHSjZw?=
 =?utf-8?B?T3BQUXZRbXFCNXdFTWRXTGp5THo3YXM0cE1kSGozSFBzdjF1dW82b1J6eVdx?=
 =?utf-8?B?aktDSkt3Um1OS1RrNjcrcEZTa09veXIyNFlsVTI1SVk4dndXWXlYemVoTjZX?=
 =?utf-8?B?a1ZoeHZLVGZka3BUQW9WcnJuL1VpWkZ1ZEJWQm1Qazd2WUd2RXdpbVVBSVUx?=
 =?utf-8?B?RHFKNzBzZkhYV04yZGNTM3ovQW9KclFxSFJ6dndzeXkwakZCTjBnSkpOSGZH?=
 =?utf-8?B?d0ZsTnd3T21wUWVjVmQxeUhFT0pSK2xqQ21XZHNRR29yYWVjRFh6bm5kTlhW?=
 =?utf-8?B?Q1hQaVlUV3FwRWNkR3NJS25KOGpGNzFCK0YxdjhXTCtENTY0Yi8vSkEwTDcv?=
 =?utf-8?B?dmxmVDdYVGthWnk2RjNhUi9FLzg4MUpLVGtwZlU5M2psUFdDNzlacHhJWHBR?=
 =?utf-8?B?TUJZUE1MbEJwbVZ1alFRT2I0R3oxOGdIOHBRZWZUM1FXUC9kWDcxZnp0K3Zi?=
 =?utf-8?B?cTBvNUVOSFJwMFdxbGc0U1lxdXU3L3pZdGdKSng1V0dUVWpzbTlPOG1RZFda?=
 =?utf-8?B?RXV2SXM2dXJLa2dMaVZmdkxrRTdXb3Zab2JudzhkcmQrNUdSWlR4ampEc3lq?=
 =?utf-8?B?dUQrbnVGNWxPeFFzUkJQM3NoS1BUeHRaYSs0VWpUQndPWDl2eWdZRmdSVWZV?=
 =?utf-8?B?UXM4Tkt3dUprc0kyQjJIT3hyTk1lc3NuMjFjWTlmQktnT0F0VGpKTG45ODBq?=
 =?utf-8?B?SG1xZS9uS1djU3M5RjJPQWQ5eFEzK0YwNVV4NlpQNDFESW5laVJLeWdNcXBX?=
 =?utf-8?B?QUFwYnJCaFZOcmFZRTRQRXN2NUQ2bzkvdEpGOC9lRjVPY2VoV0U0Tzd4Z3l4?=
 =?utf-8?B?WUg2UUxFWjh0blh0a3NwcEwzWWNuWWhGUklZSGEzQk16L09KNHVxMjBQeEhF?=
 =?utf-8?B?VXpoZUZvaWk3a2p5Q2VUb2phY0QvVm5FRmx5WXRreHdabGpFS2tZVXpMcTVx?=
 =?utf-8?B?alFHeUlZZnZLOFBxVHJYYk11VFVlT2pGMTlhNEpYbVRFYmN4YW0vSlFKalkz?=
 =?utf-8?B?bEJjUmpkdlowYjdKU3o5RHVyWExkQ0VBdkw1TGY0RUk3TXh1T0lZWUhRSTFp?=
 =?utf-8?B?bWFweDdhekpaQkQ3aFBMZExyN0NtWVpIK3NkSmhZS3RtYkJ2alBiRWxmOU5x?=
 =?utf-8?B?dnRCdVlBQS9kd3k0YjFLbFVtdWE2dm5kajd4NGhGM0dBOW1OMkhzTTB4dG9Y?=
 =?utf-8?B?NXN3cDl4WTJJN0I3dkJVZjZXcUwvUEszSXA5aWRybTNMN2hiSHc5OXVESFFx?=
 =?utf-8?B?MHJOSDhpS09yajhyRjVpMTF0MzVpRDVYMDNRbXZ6N0tJUjFsWFBpR1hSN215?=
 =?utf-8?B?MkYxN1hndnh2ZGI3TGpFby8rS21uY0ZJR1ErZ0NKdXdmcG9sNnM3YTJ5T3dM?=
 =?utf-8?B?QXNmYzRIUEdsdzNkR09VUUdydkdOaG14WWlwV29UTlVVUWNueGxFTFpMK1Y1?=
 =?utf-8?B?UlJhalArdDZxRXBoMnFYVVBCM0hhbjJSN1BTbHBVRzM4UGhXcGJveDFvL2k4?=
 =?utf-8?B?eG9rdkp6L1Rrd05qS2RITjdHOVh5T09HWmtQaXVZRzIwelNSTVJYUkpBMHRX?=
 =?utf-8?B?NERiVTlGbzAzdnJmZTZ6M2RoQ0VLc2dBK0xqYzJzNlRCMndndWN0S1BVS2Jh?=
 =?utf-8?B?RGhkRSswVVBlSEZyM2RqVXZXZ21VTFlCS21xaEU0S0dJQnl3Sy9lckMxYlFu?=
 =?utf-8?B?dDdSTWRnL1NqN3F1QlZSM3QvVjh3czZpMVFPWmtQMTE5OThaTVZNcDFLQTlt?=
 =?utf-8?B?ZkNVMDFxQ0xGZDVNNjdJQzlUaTAyK3FCa3NjVUtwYU9IK1JWLzBhMFhOTWYx?=
 =?utf-8?B?bzhYYXVDQjdDeDRJQkJGRWxqQWJ4RXkzZVFibGxiNXRUSE40NjZ0TUdad3Qx?=
 =?utf-8?B?REFLQm00VEhKVWZCSWZVcDNvME9nZHozeXpDMVNSbjFnd0pJM2dWV0dtdk42?=
 =?utf-8?B?L0pqelQ1WWZWWjhlYnJlckdsOWgrYm9DZnBGVExRWGNMMjNNZUlRWVJwMFM5?=
 =?utf-8?Q?IxkKqgA8Y4+U3In8=3D?=
X-Exchange-RoutingPolicyChecked: evOSdu+zarR32HhNaKGx/iaGd7GS43DtXvUsq1o5pmDNdoaUrrgVdZWx0pJEsQFt0o+MY7IdNiG3yAUxH7cveoWWdrO6te3f4ZX97FgOYMbBRuPg5Z5VGi9Mwg4pspd0+SF2LrJOA5/AtaE+AJgWfTDigtisewrh7SBY4mMG+UlN6v+Y/B+X8VzCURS/vAKFIF1SBm1fjpBWPSBi+6xLMxvbfXp6/GzbXiPbI/zy6wvTnwmjE7UkPiWtLDOSGoRYgp8ds27U4ZP627Z/ZhbicXhf3bFCITaC/2gBUEdAbp4TrYNNOu2RPLNCtJxgCWnnwgsz9F6kqBbc3wRXVVt+UA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 46378967-7392-428d-271b-08df4f0b8e35
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:58:36.2210
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G/zFXmJ8yMWgFaY+2vY+TKc3oKcYqMtT0TKZw7MLbVnPnIuqH+kPk+Rm7gjNqWw+8PBR13FOD0HepG+64SUJtFOMm1swOcnTnyJXKaQcgqM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB301491
X-OriginatorOrg: intel.com



On 11/26/2026 12:51 AM, Paolo Abeni wrote:
> On 11/25/26 22:16, Tony Nguyen wrote:
>> On 11/25/2026 4:46 AM, Petr Oros wrote:
>>> It would also help if Intel updated the MAINTAINERS entry to match and
>>> kept it up to date, so that it is clear who acks fixes for each driver.
>>> Jakub mentioned adding maintainers or splitting the entry, and the
>>> details would be for Intel to decide.
>> Yes, we plan on making updates to that file
>>
>> For netdev maintainers: Is a Reviewer: entry sufficient to be taken 
>> directly?
> Double checking I'm reading the question correctly; let me rephrase it:
> 
> A 3rd party sends a patch/series to netdev. Someone @intel, listed as 
> reviewer
> in the MAINTAINERS file acks it. Can we accept such patch/series?
> 
> The answer is yes, if we (net maintainers and intel) agree on this process
> definitely an ack from intel reviewer would be enough.
> 
> Please LMK if I misread the question.

This is the question/scenario I was inquiring about and, yes, this is 
the process we'd like to do.

Thanks,
Tony

> /P

