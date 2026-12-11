Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028480;
	b=snmMXFh5Wr0+pNGv3yENBsggS39Px9F5Z1ur13yHmrlekskpJFS7ZoGxBNvz0TG+/5nr
	 VfQqcI8AXEpBAGaBGCpkHJJ7VzNnAeAqFHPfmGiGzwYwgGSaNPcIGDU+uJXkKtJLhK6Bh
	 8N2BP63zVZe0eWpJ1bfTxnmINDnRULK0HTxh1iB9T2o0qw22T8I0N2ToHkOPWtcOanLid
	 qK6WesWiUL7Fej+Xwxg5pT9K4X9OBHgY/8UC/cU/c//iOnTP3PV5SfUziZQneevkvnH87
	 PYG+w4hCo3QQg2DqB4xPCZ6Vp5cGWfC/Qz2FHObhrhGxpSGTyeX2EIQ8PYvdofD8XDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028480;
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
	bh=6rwL+zv/U5OPpVMugkR630xrYog8Ukiauq4VHcDYQgk=;
	b=RvFXn/lnQ/gQSYDKFzXD9RMmLsqv8TqCqHpWgBmp+ri4s25R8TPjqHLrelsmuFyMldKN
	 eVqd9rwa/doZKnysHZpp/7kPR5J0EuWnRc/a2NvU/pL5bk591IIMOo/fBvpM7fqIKnZwY
	 F+A3YXfB+EbzuHtrF3lhWmunq0oNXzyHQGwoQBMxvVDSe5sy5bDvS08kyrnsqJCld9228
	 ty6km5CNS7MUREMkWQF+jwsgqzYUnXrcV5PYikty77aqN46oNLqNFurQ86NvOyfcBk86G
	 CnlL2llCPCZH+MK+1Jz0a47IOAByu+N2P2nD1gBR1K0Vqk3ShpAPzMqhh/7riAGBoXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ape/NC1/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C2A606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ape/NC1/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797028479; x=1828564479;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=6rwL+zv/U5OPpVMugkR630xrYog8Ukiauq4VHcDYQgk=;
  b=ape/NC1/qnFCj7hbYLdTwSYao6NJRZqYewDi+xgPAd3MFeFbVRRaRtIx
   eyIHLOjZZMwxO7U1lumpudolntdL/1YfYfV+sjR0yD5RSebM89XxpF6HE
   Kd3f2YihNIyOvaV5FOBKSu2BI3K36AkINs/y7BFGhpAVTt/1EHPKqCnJ0
   VIEUcjm7Ck4VvocZDOvDbWEq8HTTF2mCAjZkoY920WWVTwRDxC2g0/gi6
   AZ+o0bYwDoRkzm0OFtMRZeZV+kJjBoQS2zRQIhoWcq0xTO0fumafJg7BW
   l/VvN41FjGObC++ImCPi9s4wmzR6dss4zXt9QbKco3CDv+krn/0H4HKz4
   Q==;
X-CSE-ConnectionGUID: u+JoC5leRueLERwxibaYWQ==
X-CSE-MsgGUID: 6fv4uwiPSA+gqUNCyPA35g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5976588"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5976588"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:34:39 -0800
X-CSE-ConnectionGUID: NtpUbPspTtylU0rUV0nTGw==
X-CSE-MsgGUID: qXPIwMrcQf2Wq5NuRxckNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15990323"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:34:39 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:34:38 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:34:38 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.15) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:34:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=csUleYWx4rD6mblkp6tnSrZ+nUu7cR42wiiDtCkV91A2tbx48YGfvislRGzCMAhOhQ3NYi+sxxq6pnJwj8lIgFiSBNSPwhvTdyT+IkgWaad6C3urpfx/vndMgNnI7mnc5lMBnbU9Bu4DXAPRvyIL1DkXSV5yZC9V0Zgkh9SUGQgxf4bA1/uE4oIh6FM+sBsZvPtUv73SSZWbPyaxgGCvV6lt1C3wclZ25gKDPdeSGPedk8s3+bBUVk8qBw+lZgV/4ct9OY7PZq5/hr5AzUKI/KryfwG4+cJNhpFu4+sAJqVpLM0pEsSbI6StFdriMZPhxeIymNu2QiJu+ma/9YL4xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6rwL+zv/U5OPpVMugkR630xrYog8Ukiauq4VHcDYQgk=;
 b=ce8J5VxA0uqGmmW4yT89WPjqP2gojz39kLyo4w5l/HegOWniPwPl+xT1oUkGxctrHOpi28JJO9FlAfjIfI/56ZEaysbCkodSPuDmBQu5WxSguY9LSviVrZ26z+EcffmVrHXTvDzfJgehFDtxVwnmIUkMELtbtlBerNlqPtvasnRABsxXtSx93PGd0jOoy67agjEFqfIefkNKzeNIC4fRhn7bRrK9t8PQjQVkNWL5VqEuSRnJNXISGXI7Z3T8/VRuNKWSFrxLngKuabe+2x50AIuwOmy6dimF5luDLvWYtCodpW9YqnMDbMwx43oNB3SME6jcfg+KrIfQp4BfHf68ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:34:35 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:34:34 +0000
Message-ID: <d0c32c93-d745-4efd-ad71-75a0b52cd775@intel.com>
Date: Fri, 11 Dec 2026 14:34:31 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000: always cancel the reset task in
 e1000_remove()
To: Joseph Telaak <joseph@telaak.dev>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Joe Damato <joe@dama.to>, Jacob Keller
	<jacob.e.keller@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>
References: <20261203-e1000-remove-reset-task-v1-1-71d6e9464dc5@telaak.dev>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261203-e1000-remove-reset-task-v1-1-71d6e9464dc5@telaak.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR02CA0025.namprd02.prod.outlook.com
 (2603:10b6:303:16d::11) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|CO1PR11MB4979:EE_
X-MS-Office365-Filtering-Correlation-Id: 08cd4379-98b0-46cd-0ace-08df57d6ee7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|261022105027099003|261026140227099003|10067099003|921020|261021123027099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261021121427099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: cd4yf7Cn5YmJ0vjWJlX+pn8/bwM6XVcS61eWD0FXMF9IIPwbgVca1FH/BfWrwb0102ClSNJIfNV9bgVmDMOaR0lfd4mRMnfsDEd00+lAE/9UkUf65TaZfynz0t5nTfZMEypgC2jgQVY74CeO1YvcNrBQc5SFBp1+9hyC1blZT/gEjze6LMOyF0nC6c1m/MunQdXgvospusMBf3zYiWurbN0wAxB+z0IlpV1h4WqivDG6zzWtkr5Tv41jfysqW3QQejGIRwXu5EVKRbWJc7RckiGSs6AN/5kgLEDZqLpNrNzG6EBDUl1umv5H+gh+evPoTx6MH+mpo51YMgWOu4DOMA84ut9+oKU1mNSicB0uLLOH2briKRieGofaXr/iGN1u+aVKEUAc0bWn5s4RzoYcNkGy5/WTxa4OPXWWpG5Y4cvGv0g9UZPrLiWr0jA9LQkkKSMUY5tpPuj4/vvyhS/x+IlOLvFwF1Sc2jeH8SUhObGdxxWtrVyCS4ho1Iu+BoRzMwyEPnyhIDZAPeaXVxYsz8TAAFzuNL037qZT2fAw+c8iIiafFLKIVsO3BKg+6IWVyMkliCFkWv2Ejna+jImflLAp62kt5Y44GBvcyEyJyBBbTKRbuBHAsbOWgWRWEcPeANmRw3jY36HHylNTcynk4GwNnC/Gb3fi1nY2EWDbylI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(261022105027099003)(261026140227099003)(10067099003)(921020)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M3lFUmhTMnoycXBWMXpuMTVjcFpZT1ZZVjJvVmlWM2cwcGs5RmZBWjhYanBq?=
 =?utf-8?B?NlNsdHNSbkxuVm93V3VJM2RjbHEwN1JEZWFqcXpGSENnWFhvbEpxYUlmS0tJ?=
 =?utf-8?B?VFNwQTJQOTdzc2hON0RzQ3JEVkovMmttQ3R1OUFrQkRaNHBBQ0tRKzFJZk1t?=
 =?utf-8?B?NlQ5bmlRZUlCcCsxejlrR0RtdHRxNFhrYTJOeWVnczlrUHhHU1FBN3c3RFVX?=
 =?utf-8?B?WXN3SFlTR1pVOFBhV1RqM2t4SW43RmlRTDVPZTJJNG1reWRhaFNyWnRzMmFQ?=
 =?utf-8?B?UUdFa1dUQ09RUjNkRnZIVWJpVVo0d0kvZ3pXdHhvY3MvcTJqZWppYTZoejRT?=
 =?utf-8?B?dHpEZ2wxb1NZb20yejdYTm1MMk9IN2lTQmlwd3Z2UU5OTUVpZzVJNTN5STNh?=
 =?utf-8?B?cy85NGpIRkZMOFpKS1pzdHRTaW1vQkVnTEZsdHlOMHEwMXpFNVRpc2dZZGtZ?=
 =?utf-8?B?cWRhaE5TZE9yRTFucnNCT2FHLzB4Z2lHVjhWdUIyZHBIUFBaU2NPOTJwNnJp?=
 =?utf-8?B?M216MjVmYkozREZhdnEzUjBUOEtZaDA2eWluSmtRSFR0ajBrZFlUK05nUE45?=
 =?utf-8?B?SEpYZlN5Qk4rcEF3ZWxmTkFJVEdvNXZpTVZpZERxY1NzT2thVkJvK2JuQ2RY?=
 =?utf-8?B?QjdvOXVzeXNSaG9XQTBPY3lpRXovV3Z4d1EzenBYdzc4emVwYmhLV2RZa1hV?=
 =?utf-8?B?a09YSTNzVWtaS0RNSzcxTHZIMWtVc2Jlc3k3ZG94ckV4OCttdmgrY0F6SFFO?=
 =?utf-8?B?SVk3cmtGWXoxU1h3dVdrb2lKRFdrcWwzL3h3elJrQy92OEh4SGQzcktkRTVr?=
 =?utf-8?B?c29PbmRhbVAzRk1zeWNXcjdYZEVWVXhCd2YzcW1JbFdaN2lOV3UxNDkwdHh0?=
 =?utf-8?B?cUpnbzMwbmxtYnVablB3UDg1VFNIYXVPcVdWaXc4SUxTRzA4ODBGVldsYkVZ?=
 =?utf-8?B?UXY3WUYxb3h1eFVrS21mT1VLci85OXhTTXpFV2dYMzdURkNrQ3YzYUVCSldG?=
 =?utf-8?B?MGd2VkYwanVCalRET0kwWU53U3JwTjE5RFVkOWF4U2lGZFBlNnFaUllxVHl3?=
 =?utf-8?B?M0s1ajQ4UEt6Y2IyL3krUEZ1dHYyaEQyNFJ1MHNQamE0RERENW9QZ3J0c013?=
 =?utf-8?B?blFvVEp6emVBR3hWVWNVWVFsNmxVZUUxT1hvV1Y4NDE2SFB0bkthaEJjWlhY?=
 =?utf-8?B?VGZWY3ZMajNmL2NjdWdkNXlxV09Zdmk5RUxwbnNXa2c5OGZxWGliTzVyRXky?=
 =?utf-8?B?U0F0d283c2o1WkZLd1pad2xwZUJZWmsvakU1T1k3WWJWKzhtcys1MWxCM3Jt?=
 =?utf-8?B?Y2F1bXM1cU4ydzY5d2taa2hlbWhvTHcwZENEWFlKZldjNk91akQxRFRRYkJx?=
 =?utf-8?B?SUtrdEMveG5kTmF2UzlEdkFmMTRwaVZkMXZIMHRFNWFVRjFWVEd3bVh0UG1u?=
 =?utf-8?B?NmxLdlRQdzluUmZtWU5RclVWc3ZzblAxeC9ESEZ3QVV2K0F5TXNESDhVUlVU?=
 =?utf-8?B?cnNkV0piNFZ6Mk5MMEwyWXcvQytWSVRJWE9LRVdZeW4wdzlaNFB0M2hwc2hE?=
 =?utf-8?B?OGhkM0ZnYUFGY3RMMVUxVVBWNTNWYXAzclNZclFtMEpDSTUyTlVIeitwbGMy?=
 =?utf-8?B?SU4xeGMzOE1yR3V2aVZzUkU3N0ZORE9BSUJiNCs5Vk5HbGErUTYxRWJ3MklK?=
 =?utf-8?B?MDYyV3pCU1R5M2xBL1duL2ZMOFpPMHpFZDdERVBIUkhEajN1aG1RSDJsOGh2?=
 =?utf-8?B?a3J5VExKVUdrUFBhbFQ5WTROMldVV1JublFwcHY4eUxjUUdlTVFMR3Azc2dy?=
 =?utf-8?B?alFheDl4Mk5hS3pBTkNodmNsOFVjQVFXMkNRUDJLVEZrME9ZT0xUbHdjeU8v?=
 =?utf-8?B?SlJMaUtwVnh2WjkwZjk1OG1pckVrT0JlNUxrKzFoZzE1empNT2FkVHgwVjBG?=
 =?utf-8?B?NEp3QUVPSzRkR25EbUlBNjZlN3p2Z2ZFVmU1djUxL1JmYWFNSUFMR1NncFZr?=
 =?utf-8?B?aFMya29SaXNFMDdUb0piUXVpbkVNLzhTWVRCZk5aejRia3dpVW1jaElnZVFF?=
 =?utf-8?B?OW1RNERLNURDYTdEZDc1WmVNY2Qyai9iOTBqdXhsdVFWYTNpNS9ycmdLRlZh?=
 =?utf-8?B?dS9ZSDgrbVBLRExPN3N1enNiYWxNQ2cweFBXUXpRL0NoZnRYMGlHS2ZEL0lj?=
 =?utf-8?B?eFNOVWx2Z1RucGkwT1FCUEJFeUdMb25kTHhDMll0dGwrSzYvK0xBL0twem5x?=
 =?utf-8?B?aUMzUy91TVllQldaaVo3cktWRHF3a2hRTW1GTExhYllNNitzV05lRWlBRDAw?=
 =?utf-8?B?dFZEakxSNThnUThDbWFsSTQ1dEZNNW51UDlKZVhycktqa2owby9Ndz09?=
X-Exchange-RoutingPolicyChecked: ZsRUZBkpoUfb0+iTxxdKITVRu4Ri3sI4Wv+IvkRY1IItQx31IlmtLhhQyJWuKAdEMFqUrIAtc2fu1AHtJxuSCjIvo+Hx3xpPVX4hVpzXE0kqOZfZ8DQskF4FbAUvqEHnZZEseQK3zl9FD7X6xOREsKXStT1s5vxTrwidxEJiCFLdQXhVHHxnt7qLQ7qz42CAYFVDrrQT25c3JSom2Ux4MhUebTIvhvS32UFeotbNjcxLlUR8vg/cNQrmWE9OkVaY+zlEYKiS97TmMeBq774Af4DKJMAjraoPG+Cp9eE7XuTCc+ujuFCrdhawk9Vwl3G7pgV6x2Ko0K+QRn1F1oRGgQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 08cd4379-98b0-46cd-0ace-08df57d6ee7b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:34:34.7114
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: anvytC4NTdFP/aUKQ/bdvwalzirEGDmUXtTg7xFu0xiOPe4ksqDRZG4j8jAJfSpu3St9KhUci5fp2ZhQcTivyHkA44GcGo4DW+vO5tdaPYU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4979
X-OriginatorOrg: intel.com



On 12/2/2026 10:14 PM, Joseph Telaak wrote:
> e1000_remove() skips cancel_work_sync() on the reset task while
> __E1000_RESETTING is set. The check was needed when the cancel was in
> e1000_down_and_stop(), which the reset task reaches through
> e1000_down(), and it stayed when commit b4a8085ceefb ("e1000: Move
> cancel_work_sync to avoid deadlock") moved the cancel after
> unregister_netdev() in e1000_remove().
> 
> Every other path that sets __E1000_RESETTING runs under RTNL on the
> registered netdev, so after unregister_netdev() only the reset task can
> hold it. The check therefore skips the cancel while the task holds the
> bit, and free_netdev() can free the adapter before the task clears it.
> With __E1000_DOWN already set the task holds the bit only briefly, so
> this needs the task to be preempted there.
> 
> e1000_remove() does not hold RTNL there, so cancelling the task, which
> takes RTNL, cannot deadlock. e1000e also cancels its reset task
> unconditionally in its remove path.
> 
> Fixes: b4a8085ceefb ("e1000: Move cancel_work_sync to avoid deadlock")
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

> ---
> Sashiko pointed this out while reviewing an unrelated e1000 series:
> https://lore.kernel.org/r/sashiko-outbox-245054@kernel.org
> I know of no field reports, and I could only hit the window with the
> test hooks below.
> 
> Tested on a CE5300 board with KASAN and lockdep, using test-only hooks
> that queue the reset task in e1000_remove() and hold __E1000_RESETTING
> in it for a second. Without this patch KASAN reports a slab
> use-after-free in e1000_reinit_locked() from the reset task, with the
> netdev freed by e1000_remove(). With it, e1000_remove() waits for the
> task, and unbind and rebind work with no reports.
> ---
>   drivers/net/ethernet/intel/e1000/e1000_main.c | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
> index a52fff0259a1..d79e7ca69792 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
> @@ -1270,9 +1270,7 @@ static void e1000_remove(struct pci_dev *pdev)
>   
>   	unregister_netdev(netdev);
>   
> -	/* Only kill reset task if adapter is not resetting */
> -	if (!test_bit(__E1000_RESETTING, &adapter->flags))
> -		cancel_work_sync(&adapter->reset_task);
> +	cancel_work_sync(&adapter->reset_task);
>   
>   	e1000_phy_hw_reset(hw);
>   
> 
> ---
> base-commit: 68be40d53028e490d37ff7e754dac4afae2ef421
> change-id: 20261202-e1000-remove-reset-task-f2c8d8518822
> 
> Best regards,
> --
> Joseph Telaak <joseph@telaak.dev>

