Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079112;
	b=M+EPVCRZGA5h0q53jw/D2dfQJaw3XxYI34F9a3z9bf56BTFEofarI5p8BbrfZR6jjfz3
	 EbpIocXnyFLdoNrS6yLzXLY/w6jHnFcB3ttC9qVGGAsrNkb923Tqk8mBaTb7rRk8e0Td1
	 8FF9WMS1IjHuWTfgFM5hhPIZsP58vpS9+CXVL8i8dOjMazVBysAt0mH/svPx/8yL0BevH
	 5ZVTFs5dTReMntfHiugwVVSblS7iwPkCwTEMeroz3aiPKL5gGUtk7d6lXP4oCKBpj9p7I
	 S7XBMZdN5wXsNuxoR3rPKeeEvfcd/eTulZu7bjD5bIeYGGvOBoqHEyIVV0NXA34rcZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079112;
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
	bh=Iuwp4QcCR3/63ubtJxm65Yi7oHKiouQOP1WgJvd4m8s=;
	b=zqHnkkuQR0ENre3Z7exwfYwEEb9w+hUH1PcXtbkDGj+VKeGOx1kXFjzN7qN0xDvlVCmY
	 z0QoS8x1AXsBt8FFnWDIuG4KOPTNm+E6BUSw15QqRVCt3l/KQZaHOAjsFBe0wycSPU4ne
	 PY5emRCU1+9m5vd60EQc9Pc0F0WkNllaNmVWa9BtutbOLqjm0HvwabE4e0wwM8lGtfRKx
	 ZTrkkI0HAoUBxbq+gB6dRsmkVxvuU9a9xlzH9zzI8PNctpsRNilb4A6BeJTD81jVAUoYw
	 MwQiweunGYyZ4X8vfDGt8hip1F9w7rg5nTJD08EtP/DOVC6QhqFgpImO+EUnYS4KKQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wx8bSm2K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EDE606A31A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 22:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7EDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wx8bSm2K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796079112; x=1827615112;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Iuwp4QcCR3/63ubtJxm65Yi7oHKiouQOP1WgJvd4m8s=;
  b=Wx8bSm2KKpeMUe+q/ZFQGmR2YBLceUejNUdEcKAlVv37A+Gs2UvGjPbT
   Ft1XusWjYS3nduxJ04WQ1vKcJfk7rkHdihdnMau3y8QgS072UWB5a4cob
   o90k26dxd+8HIu/JN+Wuqj59EksuC1GEJQDQye6/xULcBE3MxKdaEjN1Q
   W7RIftSBD5Jii6A+Q6thuKYomSP8Q2OT6STvLiPHZ2B0qtUzRTH4rg6D5
   Vb3NaVffl+0DmwE2Y11hFPWYN1NrdO3m5Dhs5zpnO2YXkXjBn0Ibf0v/3
   Mf2YowIrtCARKpVixCknjRgeUm8efEjsoGxp5vKyGVhljqNq3Z8BjoaJT
   w==;
X-CSE-ConnectionGUID: 8J2pqRkGSAa2Y9yhDi3TQA==
X-CSE-MsgGUID: SXHNLwZ/Q26Dfj9apzmrpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4932958"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4932958"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:52 -0800
X-CSE-ConnectionGUID: KNelb8MxRgy2F0DSbTnHwg==
X-CSE-MsgGUID: cFVeFxGGRmeIjlUvJEOHFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12889180"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:51 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:51:50 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:51:50 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.66) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:51:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YTPFkriZQwhgSnhBg1WhE6fuOHBDe+UnFZdqFwTXLULsCz71UKE2bhPi0KQiNbtu3fOEQfO3yauKlQzzCQ9Ff7l+/2csQiyiVCR9e1JajtC96wSjhkvCQdD8qWEBKjEg51UfwRNksMGMKOUv9eiorM8QN1ZRZJ2048cdiyNkfsFD+sRh2IEp1iC+Lx3gy5LQIBxEATduoKec9J7jxCqjJ4Nwf+vtjQsPU0SaxE5BnevVj1y6c5lvQgoNt1vREylnWR7rasjX7COJQ+CsrVJJ1bHGluy5INNhtNPBwgL9Az3yDsU+JbzNPH4mg49vjgoa4K11oDGDj+Z1VtaFPU9JcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Iuwp4QcCR3/63ubtJxm65Yi7oHKiouQOP1WgJvd4m8s=;
 b=iqXSU6uFnIhLrolkBVKrIjhXoDa7UznV1KP/n8h9SC7YzVa+tfW4eUTRNbvnZv9b9AhmDCSCqIzDHH1+bV4S0pOzgs2lILe4b/RpxLQDNIzKevJAirAL/lj5vGR6Uml1peFGbmeclNTyPWJF0/u5+Q2QSoN5Xgqe3LqzjXrMl1fl2VYq7ItL1bY1i+FpYOxx0HEGDOmZCqFuknL0dRFOaPcP8BnD52xt926ih6yXAkfuGVpvV3hL6Kpu0I9jxj+h5qci9W7r3RVdcYBccENPblZL/VllZpGjC92N1EjCHfU174D0GGOqyOJYWW81JG4A8VVd+QQEpBusZWf9DHXhoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by CH3PR11MB7818.namprd11.prod.outlook.com (2603:10b6:610:129::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 22:51:43 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:51:43 +0000
Message-ID: <c22a65a7-1f34-4aa9-81e6-60d2f87fa15a@intel.com>
Date: Mon, 30 Nov 2026 14:51:40 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 3/5] ice: ptp: serialize E825 PHY timer start with PTP
 lock and incval
To: Jacob Keller <jacob.e.keller@intel.com>, <davem@davemloft.net>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<andrew+netdev@lunn.ch>, <willemb@google.com>, <netdev@vger.kernel.org>
CC: Maciek Machnikowski <maciej.machnikowski@intel.com>,
	<przemyslaw.kitszel@intel.com>, <aaron.ma@canonical.com>,
	<grzegorz.nitka@intel.com>, <richardcochran@gmail.com>, Marc Neustadter
	<marc.neustadter@intel.com>, Sergey Temerkhanov
	<sergey.temerkhanov@intel.com>, Milena Olech <milena.olech@intel.com>, "Simon
 Horman" <horms@kernel.org>, Aleksandr Loktionov
	<aleksandr.loktionov@intel.com>, Ayush Singh <ayush1x.singh@intel.com>
References: <20261125224428.4126195-1-anthony.l.nguyen@intel.com>
 <20261125224428.4126195-4-anthony.l.nguyen@intel.com>
 <daa530a5-4579-4cc7-8f60-58f2ca14c571@intel.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <daa530a5-4579-4cc7-8f60-58f2ca14c571@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0207.namprd04.prod.outlook.com
 (2603:10b6:303:86::32) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|CH3PR11MB7818:EE_
X-MS-Office365-Filtering-Correlation-Id: e6b30a85-bcc1-4fa3-9820-08df4f348142
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|4143699003|22082099003|18002099003|10067099003|11063799006|56012099006|261102123227099003|261021123027099003|261009223027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Nbp9UvI7cHK3EQwirmCa2USpp9FzQTOrlrBmwUqbAtlZSrh6/ZUiiiX6QOjE5cRLJGnSdagURTQOQsWEgl/zyJ/PEN8uwqp1x+i6mqE1Z7Av1UFhcj9rMsyg9ayfGIt+RBCr4AK17wGjlGpiAB1nNOcY+pPH+dnMmBpfQviWRqD6cie5KQrydO/ucvdbFEU2XeSvsNTBNmWT1ew21ac1D4FvtYbXW3xWQM70w7ZpCGmIOGER/wbjJCaR7znTUaA+5pY/w0k3qRffT1rZb1fOBbWpsDPrzPXwo06SfljuC8efaclTqM+yiTSnfpvWUnrjbqyjN34VrsYMKeWTmTBJacwz5H7pwnPRMCAP31vYnCfQyXLIZm5bRwP1SATEkJwAShXydSmXDeSdAToP6HWjrmFsJIQ4ea2q5MKAqj+Yu0JUkhJi8EBGlO/7xcnLCYv2sgaSRXrRD+JMj06kR3C8DyPdpdYQs5ffxSZvQK5uumNamCIYIwXGEhnzLXWquf+bKMALk1r9WaU6B358DA55om76F0aJIqjw3SVVkUqPiYDmdn1zsK8XF13+ObXCF+hY394wd6o/KRjJORYeFPdjZnELugzpMHmNqSPtS3u4tWTWu25X70F15XSaZTNA5BjfwiTARDo4hdMRmIbkwMIODQcQScGe8zjI6kzRNWJjup0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(4143699003)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UjZHZ0o2RGc4WlpsOGMwSkFSQXdVOFM2NXpBUEtSRHd6WUJrc1pSK2JHUS84?=
 =?utf-8?B?UDlKL093Zkl5RFJCV3U3OGtFSjFHT3dBSHcrNFExdUtIQlZsRmRrQjNTRjlK?=
 =?utf-8?B?MkNKdS9adDNidHpEOFZOc1B0WG14c2JBWVlGUUpJTDBON21xN3p0enAybnYx?=
 =?utf-8?B?UXNMKzd4Wld5b01ZeHJGTWMzb3pISEpha1I1K0F5MjVjZUI2VmcxUzBIaHJV?=
 =?utf-8?B?MFdqb3BXRFl3K09vcVNuSTIwZUNDZjN2VDNXTldpZ0ZOWVB0YTlWWjhpVDBk?=
 =?utf-8?B?M29WczN5elMvSXVmU1Q4MldscFVMd0ZONXRlamZIMmhkeERtbkNWbjRCWTN5?=
 =?utf-8?B?dWlYa0hiWVNNaFJLb2tWc0RrL3NrLzhiNnZNdDhJOTZrZi80UEREVVErWUh4?=
 =?utf-8?B?SGt2ajlwNVdrVXNmVVJ0WWkzdE5NOTFkdE1wN3BDckEwdlVwbGkrKzBpYjg5?=
 =?utf-8?B?R2l6ZDRHc1IrQndaa0NETUkzMG5nQXBBMCtHN3hYQUR3K01hT3kyWWt1NE9y?=
 =?utf-8?B?ZmpLWFkrTE1IaWwzMU9WVU9Zei9iaUlCMFNuUlNiUXFnK2JMZVFSYnRkNnVK?=
 =?utf-8?B?anNRc3R0M2xIcHByNzNBSTA1b3J6WVNkSnBVMGdWM1dIcndRMFMxTS9JTVlK?=
 =?utf-8?B?dFNTR01mZEhPVm9hTkZpL1dxV096SktzZjNSRzloUi8wY3BUeWFTWGNGU1No?=
 =?utf-8?B?Nktxa0NvS1RXb3Bma1BhTE5RU0tHSWhhUWJMb2tNL1dZT0hnMER1TjloUFd1?=
 =?utf-8?B?cnZJczY1SFVCemhLN2h0MUVGU0JFQ1RtamdaYmkrSnA1M3RzQTh6b0hhY2hS?=
 =?utf-8?B?R1U4TzVpbVNCUitsQ0NkcmVQY29FUzIxUUlIMXMwZGgvOS9mV20xTXRtN2tG?=
 =?utf-8?B?cXZrbHhhRGk2RXhvZTY5YlBwbWE1ZTM2dnVGVDBrTFg2UkUwbUFJMGp6bENo?=
 =?utf-8?B?TkVJbnRTV08xTzE4VVhoQUthYVNFaE1UUjEza3d1UXoyMENmY01lYXV2U0xj?=
 =?utf-8?B?NmVNaEQzdEZKUnkxWnNUQVB0eVBVWGZXSmtJNG9HVHJLOTVyOUhlTENHNlNE?=
 =?utf-8?B?MUFVNHJPMjNsMXhnSjVRS0ppVkQ2Z0pYTlRXNmo0SzZuU2NwOU01U3haUmh5?=
 =?utf-8?B?aGNJb2hKSDZCQmczVW1OcEJqMGNIVitCTUlSZ2ZsenRmLzlHY1M0dG0yNS90?=
 =?utf-8?B?THMyMThBYWZWWHY2RTNieHlDWXVZb0VKMXU3eEprSnYydUgyMXpXTE1OV093?=
 =?utf-8?B?WGZhRWhxTjF3b1lzSGpPdDdwa05Vb0YvMWZYeEpUSjdBdXpMRTVZRGd3ZjE3?=
 =?utf-8?B?NUV4WUxQVEdDOHcxZDlzanNSR2FKT3NDQ0xZelBNVFZmUlBaLzZjUlJ5dVMr?=
 =?utf-8?B?RlBxV2FtbmROaE05ZE1IaUsyZ2w2N2JJSEhJaGhUQ25JdGh2S0ZycVJPczY3?=
 =?utf-8?B?V01acmR0c2dzTUUxclN2YXlORHhQakxla2I2Q1c4cjMxK3U3SXk4UXlnb1B6?=
 =?utf-8?B?UjRzNDN3alVLN3Z6NHdPby9lSUVBaXF4VkhqTmVQZVBZeUhDYXpjM3MxbGpo?=
 =?utf-8?B?anlOYjQ2WkR6T3FJY0hDdzJaL3dwNFVCQVNEc0VOaTFRVWpBL3dncExMQ0tB?=
 =?utf-8?B?WjBrOGpEejUzcngvRHI5TVJaNFg0TGRTaS9PQkFadmtiSk1aN3hVRVJzbG5W?=
 =?utf-8?B?N1BBcG5XWjRsL1BNM004ZWM2T29VT25HNFM4TE55TXJlK25ZOXpkRlNJbWFX?=
 =?utf-8?B?ZGd1QkoxNHRQZVd1bjdzN3lrcFBxL2JiQUlNcFBPV2FPN0g4WXprK3VkbTNS?=
 =?utf-8?B?ZFNBalV3Nk9FcmZUMGd1NnZHVGxqQmZldVFLQnNGRHAxWnhwR2NIWmFRRVRF?=
 =?utf-8?B?T0xFQ2ZqditrZktNWXlUK2MvQlY2Zk5nbFNkMUI5RC9pTXdISHBXejh4OFdY?=
 =?utf-8?B?T1JpRU4xWUEvQURIOVlQekYrMXV0Q0ZmaGlRb0gvaUxCcUw5eHhzWGZIRlJV?=
 =?utf-8?B?akJCK2lpUHhLMEhvbFFiUHdCaDNYVnZDNVFpbk91c1h0ekdyM0ZFdWVkSGo0?=
 =?utf-8?B?R1J3ZG8zKzU3dHdDbFRGSHlobWQzN0UvWk9LK3RHK2ZsSmV4WHl3N3NrQllT?=
 =?utf-8?B?dk9lMUFsQTk0MWkvcWdTbllrZ1NsVjdtUnUyS2N0QlFJckJ6YUlZSFFRODMw?=
 =?utf-8?B?RjJLdFdOakZJUDgxSGZBaFhjeGdWL3NmWkg5d1ZuRis5cjQ4WUJVZFNGUElJ?=
 =?utf-8?B?cGFBWHRmQmFmL3luZjlwRkNjdzZKZnl0ay9JR05XVDJCamFLSUoxMFUvdzRL?=
 =?utf-8?B?OHVoenVDOVREczQ4WlpIMmx0ZjVsM3lSOVNoYmJuUytpNVVDeE5CN1pRNmk5?=
 =?utf-8?Q?gTQLP2/tm2X9p6eI=3D?=
X-Exchange-RoutingPolicyChecked: JDblSih/aPeTbenDO+vVPvomRIFJIM2s/lskmkEv8tK3LvtlqiA87OjU/P1sGTKLbYX5WQAK1Dy7Zm39/YDnK8Im/Rk/rwHhyTYviGNuglIFE5h2fs4x5mASq0+WY6DEQE93tmnSZ3L5ig6ffx2OGgpTTSbUF+/ZfWzaL6mlJlvwvgqaMbedRECuNyt03mowgWCMWq7tE0I5qOVrWoHiNNrj3Xw8IoQUQMuqbROrjUsxT+urwbf6PA3XUc1xRXUW5xgj2OPitzpa80zHtch9U4iFakS75ML2sHydeuYUQpyOKoE1WzkLWwiqPExhvSHrODJeGJzpS9lqBh1t8BhfNg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e6b30a85-bcc1-4fa3-9820-08df4f348142
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:51:43.7267
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: biia2dHeHnW//lhbPl+ALx1HsZwUY3kJJf37xZ+dRPLL0DjgsBS2HOituk6pafat6fhonEVaK0QIpXDFyzO677HBRR7pb3XV7tTg9/lcLBI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7818
X-OriginatorOrg: intel.com



On 11/25/2026 4:03 PM, Jacob Keller wrote:
> On 11/25/2026 2:44 PM, Tony Nguyen wrote:
>> From: Maciek Machnikowski <maciej.machnikowski@intel.com>
> 
>>   drivers/net/ethernet/intel/ice/ice_ptp_hw.c | 48 +++++++++------------
>>   1 file changed, 21 insertions(+), 27 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
>> index 3a41c711e751..16333d4a34cc 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
>> @@ -2028,7 +2028,7 @@ static int ice_read_phy_and_phc_time_eth56g(struct ice_hw *hw, u8 port,
>>   }
>>   
>>   /**
>> - * ice_sync_phy_timer_eth56g - Synchronize the PHY timer with PHC timer
>> + * ice_sync_phy_timer_eth56g_unlocked - Synchronize the PHY timer with PHC timer
>>    * @hw: pointer to the HW struct
>>    * @port: the PHY port to synchronize
>>    *
> :\ I don't like to do this, but we agreed on IWL that this rename is
> unnecessary since there is no _locked equivalent and it is somewhat
> confusing since the context is still locked, just not acquired within
> this function.

Oops, obviously, I missed that. Will get that corrected in v2.

pw-bot: cr

Thanks,
Tony

> Strictly, if this merges as is, it isn't the end of the world, but I'd
> weakly prefer that we drop this postfix rename.

