Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529899;
	b=cG7lJC5tiykI08AZz3V8VIfpR+brD0V4gm8pbCp2CPqmONSXFvhGqT/bpWCcvkFKGox0
	 20QWs16kMXOZ7l+EdPBOd/E/ggY0w/Y6STGnn1Yao+hxuJASwCYi8Om0Wau9kdV+ZM/pD
	 nqiIZjgMmwo6ALPntQE279GodTZqi4mY8B+XcM46yzImNUSVIgk887p+U/lbkq2A7m9jx
	 FvVbhfK21rvM0oMvbHjJBMby2Ch3xXR5xTglbOxXevT7bmG0Ifn/yrFxW63Jt5bbO0tQU
	 2XrIP/TBHn/oBNtj6pQbep9ce8QU/3jF9cyMt/XOxhkxwYSnA8XkYTs2t7YaiQh2eew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529899;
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
	bh=kAiqP9WIM1BP2a5ON5OlPpTvpdDV36N101L+JnKm9Zk=;
	b=RYk2uX/qtgXhIIKVlxtoYM75Elc2ebvK3Pkdb5Ue3yVHv5xywtQDC2UI9Tui+cHnji4Z
	 4It2nApSIlqlXKYJA/oeM+NIczdkXcDxkDD6ii36XMIUEuzKGOJb97VGXru0tiPS5ZL8r
	 nvg4DTDUJLHPMLugyw6XDnE6e6g3UyhzpjQjm8eiT1a1wskkHtSOrWMtJM4co+3/pRdMd
	 XGmG2MwV3kyB/+OZa10KTy8k45VK9izozMeuwTkqELo++nt5gUDSN/pOsO0ZubClnPIg1
	 9CoTnEZJ4+k4Vw4eLQw2REKHJZMliGYv/KaykNYS+yRzlEzw4oz0C+b80+AkzJvrqDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VdcSGarv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6043606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6043606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VdcSGarv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797529899; x=1829065899;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kAiqP9WIM1BP2a5ON5OlPpTvpdDV36N101L+JnKm9Zk=;
  b=VdcSGarvVwGWBtvXzWwG9vAgplfJU6Db2VSqsTQisCRHBpEYLf41T0Hr
   Ya2L9+Tl4ALf13CfkhWGvBIlHgeG4EM+5astmbBEi3WFs/MM7KwRkEm0J
   rA0W1u4aSX6IMAUs5hTKs/wXKim0KFctR7fI8wJt2B15Hh8k2NSi4acnP
   l8FbZPB1rAsrCwnyKXh8agyKZEAPNZK3TGausIKcuwyZYM7t61T8E2SOy
   /EdtgQ0E2t0UpKQg+1c2E5MumF7531bkGR6DQo+e12ah3yE4mEoZmOmnh
   pAL9TGb5ilq680jeuZxou7rwtwD1eNlGfQwgesitT2ILrQByuuCt6632Y
   w==;
X-CSE-ConnectionGUID: Bmf3/O2NSRmbkw2klflR5g==
X-CSE-MsgGUID: 6O5XPLnoSZ+8+l/BZlNzpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6685932"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6685932"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 09:51:38 -0800
X-CSE-ConnectionGUID: zFNWPzggQ2iegCk2+cfLdA==
X-CSE-MsgGUID: hSsK5sQyTnWT6m+eda/d9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18014761"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 09:51:39 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:51:37 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 09:51:37 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.25) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 09:51:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fUT1lEvKsIlIu92CPTLTNGuFxxxYzea+HtPyr2N+mQSWZ1/UXzmpOU7O2FG5MsRv+z0e+5qCxcabAhHny5vFaUvBi6dL06Uo1oiuOh/tO0FEJyZ5BLC9fLCy4DUdYOWia53w5od3DnCaFrZrT70x+RwoZRrVkz95Ggach/BlC1xe6iffgA+oa0x2Rr7KLVNU9RJcFmIdOBq/0RNoSVstjY47C+fIWYw7bIHb+yfMoxS/F1RxNpJ8RCyBKhCRy+l/7kzhIU34K/I1yNBa2ZeLLWwnGb/Rsh0ZjK+rTocD/sU4LliKwgiSF4RHnzv4yzbXz4NlrlS2oHmWkCE60ck6gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kAiqP9WIM1BP2a5ON5OlPpTvpdDV36N101L+JnKm9Zk=;
 b=PjswAW+Icr5JMu7gnrWV8m/a9IKfkdWTmMMi6qu/KhIv8913TjTrfCkd+14Xtb5a9q5SZVBS0NeaBVHsKepiCqFf/n6AItg5UxaiMz4qBFuCMPBMejjEJX+A+C9kSHHQrau8QC3VOFfts/z3e6/ZUwLUFaSBPW1oBhh6i1wyMYbmutx3p4BwYHqtaNG581sDFEg25phPlscLRA77V901fV+xDW30vZQ1YSQHN/D15cSM6WxGlg0fbPvqpNt/Slp6RcKMIUNU6MpaCiADWaQxHTv1PL/kOMS6/vwohNxEMoWVGbGtLDG4Vxb3sOfjz1/85Te6jnbmAX2gKnnsHr9oMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by SA2PR11MB5209.namprd11.prod.outlook.com (2603:10b6:806:110::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 17:51:33 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%6]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 17:51:33 +0000
Message-ID: <cb940119-334a-4e2a-a9fc-7d81a648ef58@intel.com>
Date: Thu, 17 Dec 2026 09:51:31 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] igc: return -EBUSY from getcrosststamp() while
 PTM is stopped
To: Nick Hainke <nick.hainke@posteo.de>, <intel-wired-lan@lists.osuosl.org>
CC: <netdev@vger.kernel.org>, Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Alexander Lobakin
	<aleksander.lobakin@intel.com>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>, "Paul
 Menzel" <pmenzel@molgen.mpg.de>, Vinicius Costa Gomes
	<vinicius.gomes@intel.com>
References: <20261217081946.2014243-1-nick.hainke@posteo.de>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <20261217081946.2014243-1-nick.hainke@posteo.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0388.namprd04.prod.outlook.com
 (2603:10b6:303:81::33) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|SA2PR11MB5209:EE_
X-MS-Office365-Filtering-Correlation-Id: 454210e8-251f-4da2-d722-08df5c66635b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|11063799006|6133799003|18002099003|22082099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261021135927099003|261022075727099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3LIxLE4I5qVcDV737a6XfSF8z+9VrGFl3swnB+1INCsWey+42Si24LKtngFJiSgVfA1viGGzGXmlicf3BE+CDIOxCZz7R6Q9OPLiNOnIbEnbINm+jVt9JcEGx+/dRAxECV3hLgFXDpT9hIDsYhYeKaMKFxVEQ2F/uyLlY3pwEBYcnPn0or1ku1I4lmXaZuLn9i/2umYgJXLB0HJE/m+9N0CZ3qquXmUsPXnoCPqxxTtO/BsN6p+YO3IPpgD4MQHJ7ag0bUABu/hC4/GWRmlBPIL7uuXStKIeX3DGNg5IsuhSiADJ3iivesv58j0xl2lDk2drLsj/MXVDq9v69AI4atuRB8DucB7zuXRcvHnU2BbTY2ISklX/L855qga0+sU6Rf6D1XWMi3T7+WyNbUU7IPOZg2rtV2wcIcEjHmA/L1KZLBDISJYlv3bx8HYZAvcT8TK8hac66bDXx6n/6vweSIkAC+5cLAT0Dpf7p7n5zZ/EfFiwptBQ43EiWY8bqHpJCd4EBaCnD6tYBvABmQl1KEUZkB1JB0idNq/uVqSd7070Uteyn3X1Vo0XHyt+zRcYTMEYWNLEcxQenqLedHgW86K76rD9eQyfxtGasH1Z/pziv3+0aEId6DqxVKXT0UMBlT6Yf7Fy05fkTg31PoJTrzdGSBODSJMx+NsrSUTllaY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261021135927099003)(261022075727099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q3lkQzF2ZU1JbGs1Sm14cjFNWVM1QktOS2xXelJOelhSazNtTUgyUDBSWHdx?=
 =?utf-8?B?UkZIMzFmS2I5djgzUzRKSENBaXZXNXI2cWVxOGNVaUZGdjFWUEtpdlVSeVR4?=
 =?utf-8?B?cW5Bdm1DQllmRldaU0lVWWZYdFpYaHd2RlNGNTJNRXVoVDdtNVNjRHNHTGd0?=
 =?utf-8?B?b0RXNm5HWGZYa2tqaXFtcVlwdUtZUlg3M3hNY1ZCRlhrLzZRSzRnaDQwTkJU?=
 =?utf-8?B?cndQcjMwdERxcEZpdnpmajVKUUNzdW00elBTTUxWODh3RmRQUEMvV0JYY05m?=
 =?utf-8?B?RkwzalRnSVgzSUwvRSs4eWhqL3JNcjdYalZkV1MxWFV0SEltZWNWVVdFUFdw?=
 =?utf-8?B?T2ozbHI4TXVBazlpNENKcTM0ZUw0cVJ5RWtHNmJ3V1dneDNLajRVcGhjQ2dV?=
 =?utf-8?B?VlQvK0s4aksxN01CRlFvUnc3RE4rRkZHVHF6b2ZJUXM1RC92S2RZUGdabm92?=
 =?utf-8?B?MDBWdlZBSGpKY0JrajMvQWczbGxaUXJzZDhoVmV6N1gzRnhKYTdKMHo1eFFR?=
 =?utf-8?B?T1p6enNCYzkrMFc0cXhyTVRjUWFFa0I0d3FkMTArUWZaYUg3OXU4WHplRnBa?=
 =?utf-8?B?L0N2cnlieWxFaXhvOUlPMHR6cHdVMGhPMFhpMVdZM2tsa2RQZnE1UWswejlJ?=
 =?utf-8?B?Uys5Qm16QmIwMHpZN1NmanEzeFZ4ZDdWYUV0eG5jTlJLUXJOVnZDMTRkWVUz?=
 =?utf-8?B?UVBxYlZyS2JacmU5dEZWMXdxMFRNTmdjMzRJbS9LYVBEeG4zemVEZy9hL1FB?=
 =?utf-8?B?K1o5WG8rejZQQkc2akJPbFVtVWZxZGczQ3ZDclg3YitHcmd0VjlFMXFQSkZv?=
 =?utf-8?B?WFhwVnk3UitndVQrZUM5eE9kMU9saVZIbEQ0UFNtZGU4WnVUYVFsVXc4Qm1t?=
 =?utf-8?B?UWkyMFFYc1k5T0E4THhNSlhHdDk1YnNQM3dySzBPNXFJa0ZNWG9DSEQ0VHVp?=
 =?utf-8?B?eWRSN1VvV3JxM2pIVUU5M2R5SDkxSWFtVWp2bXQrL2t3Rm9SNGJCMDZBcjFz?=
 =?utf-8?B?UHUvTXR3UGpLUDArMldnL3Bnd1VIVWJnWWp5OWFsUldhbEhHQjRBK3pCNmZU?=
 =?utf-8?B?THE4VGowSitIdFV1WDY1eklobHIyaHVoNnM2TjduQUFuRjJuUGE1WFRmRnFX?=
 =?utf-8?B?akpjQ3EwVm5wUmU0ajV1ODgrWGpLQ3dwU0s0ZWkzWjdxVHphWndhVVZJMGQ3?=
 =?utf-8?B?UmYwSlJwQVpCOTFRa0xXZDZlU000WDlLa0NkdEhIT0hpekRQMmVjcWsrbnI0?=
 =?utf-8?B?MS9oYXpHRVRZNnppdHJnNWNGc2RQc3I4eCtjTzFSWDU4alZ4VzRCZTIzQzFB?=
 =?utf-8?B?ejMwa1ZocUNxRHBFWHdMbjluUnVIMElZaTFDeGh6NjIrRXJpTm5VYUY3WEty?=
 =?utf-8?B?RlJHYTVLNUJjRVVHbkNJUDFkbVJOMkhFcEZGWjQ4Y2Y5N2N0dGhwUW52WXJ0?=
 =?utf-8?B?YlpmMkozKytuMi9XZHZxSnRxS2hpT2ltYStFbm1FRVBVS0JJMFZVay90bTNU?=
 =?utf-8?B?RlBqelJpSHBFeDJWM2kxWWlFaFhkc1NrSjlacWZtNUpoVDFzVGhjbVg1Nndu?=
 =?utf-8?B?NloxVk9iSHdFdFgya1BjbXJCK1dnWXpCRDdBc2REbEtyRGo1WUNsSzJIVHY5?=
 =?utf-8?B?bm1pZEprcU0xUlNKeGpPTlY3UnhvWlNIa25hSGpOWStrL3kvS0tCUHNlK3Y5?=
 =?utf-8?B?QnNVUVI2bEZYUitpRUgvbmhtbG9sYnBaRk4yQzdhbHdPTUlsMDlkOXdScDVw?=
 =?utf-8?B?Zkw4YXlYRWpSY2NKNmVDcFpJUjhjdzgzdkZoUTFPUGdqWmFZdURGNG41Ujgx?=
 =?utf-8?B?TDA5ZjI2UFVRYkhEZEIweFFzcXdIcTBuWjRROVhXTDNseUc5Z2Y2RlMrNk5J?=
 =?utf-8?B?Q003SmdzYkVmb09rbjlDN1l0RmJhMEFjMVp1dCtEOGlYMWlwZmo4QzlaUTlj?=
 =?utf-8?B?WUZRTFdXSTZRc0J2WVRibXBPeHpZSk5rL0dzM2xZZndVL29pakZSV3R3czNw?=
 =?utf-8?B?dmJqZUNKK3dTRVBpS1Ywclhia2hlaEtBRCtmOTRDOGtiMW9Nd2dGSEZqYUIr?=
 =?utf-8?B?M0xLRkY1eHpCTGYvNDI2UTJveDFlbEpWWGsrelk2a3FkbEd4TXhDaWVJUVQ0?=
 =?utf-8?B?QWorZ25HYjl1OENoQ0pQMEJwMjJHM0wxVEVqanFKQlJFY2VBUE5VQlduMGYy?=
 =?utf-8?B?Q2hIdFpXcVU0NUo3c2RHcU5yaXE1NmpuNlZOQWZZaitDTnNvL0w5bHdjTlho?=
 =?utf-8?B?TE92Y3ZINWdoLzNOSEo0bzRoWVdITlBxdnc5a3oweWVJMGU5aDNNSU1CSXc2?=
 =?utf-8?B?TldYK0NRZHR5Z3JhVXVINWdVNGo4Ky9qNFdrY2ljVk5hclBSWXVFaWdVQlFW?=
 =?utf-8?Q?c4XhfaCTPCayofcw=3D?=
X-Exchange-RoutingPolicyChecked: Oi1HVrA0NdDSfTwfU92HX2aUROSlHXB4biECM4g90AscdT+H3Xr8w4TRVjTz6xzgdKqZP/FHL69MOFtB4nJeADG9XnmzrtNUoo7/w7xSiUZ7kO2mkmpX7UfdOFE6P6pdTFRbG9T43nR/wBj2m+zz6AibiqjQ9tuWpKf4ap00IxKLBwI57rHLDFsullFP1gSVkBuroINT9M6cLhLIT/VYXiRFjcORDhA89GjBfH9O43nFCN61fjFzP4vD4xJHgsTJ0s5RQVXP5sHgb6JpLDg5bImHLwGCUuMmsALEuB1ke43GdXAvSu6LBx2yZ4Bac98PQ0cnVyVZ+cQpDY7EnXfXRQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 454210e8-251f-4da2-d722-08df5c66635b
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:51:33.5607
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V/ZSosHHrTjWxO56QgwJ694gtNZUE7KhERlRizYNWUpjAy0AbWAE8tvF409fbPn0P50AEiuqYOOETKlw4h4mY6T22gUJl/U334LLvliWHJM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5209
X-OriginatorOrg: intel.com

On 12/17/2026 12:19 AM, Nick Hainke wrote:
> igc_down() stops PTM before it resets the adapter: igc_ptp_suspend()
> calls igc_ptm_stop(), which clears IGC_PTM_CTRL_EN. PTM stays off for
> more than 10 ms, until igc_reset() calls igc_ptp_reset().
> igc_ptp_getcrosststamp() takes ptm_lock, but it does not know that PTM is
> off. A PTP_SYS_OFFSET_PRECISE request in this window triggers a PTM cycle
> that cannot complete, logs "Timeout reading IGC_PTM_STAT register" and
> fails with -ETIMEDOUT.
> 
> Switching a taprio offload on or off schedules such a reset. phc2sys from
> linuxptp exits when the ioctl fails with ETIMEDOUT. With 325 of these
> resets in about 12 hours and phc2sys reading the PHC of an I226 once per
> second, phc2sys exited 14 times, each time within 40 ms of the "Reset
> adapter" message.
> 
> Record under ptm_lock whether PTM is active, and return -EBUSY without
> touching the PTM registers while it is not. Other drivers return -EBUSY
> when a cross timestamp is temporarily unavailable (mlx5, ice, stmmac).
> Since linuxptp 4.0, phc2sys skips the sample on -EBUSY instead of exiting.
> 
> Some callers of igc_reset() do not go through igc_down(), for example an
> ethtool or MTU change while the interface is down. Stop PTM in
> igc_reset() before the hardware reset, so that they are covered as well.
> 
> Tested on an I226 with v7.3.5 by switching a taprio offload 200 times
> while reading PTP_SYS_OFFSET_PRECISE every 5 ms. Without this patch,
> every reset caused -ETIMEDOUT and phc2sys exited 13 times. With it, there
> was no -ETIMEDOUT, every reset caused -EBUSY for less than 50 ms, and
> phc2sys kept running.
> 
> Fixes: 822f52e7efdc ("igc: Fix suspending when PTM is active")
> Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
> ---

Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>
