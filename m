Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388580;
	b=j2vgOvKyimpHAwOekbrcYp1Vh/6764TvZJ+MFqW1FnfowxWlOCt+zjbvETABH67yop9M
	 UsKxIyzh23zx6G4gICPgnq63PC+FeXLljJLf5iXf/kdU7DT32lZizdTCAvQOCclRwxck3
	 2zRSCzugVSuj4zAWElVEZHxL60qYT04NFanytoPxDet76bLXLnH0gaZ20ke+nBA4dTCxC
	 dCYhP2YKnw7qywi4aNb6Y60feaMYk/2lQiVlJ75LioA9EqggRRy54bWSiAjQR6vuBxwDM
	 DjMbPWy81hKdWt0R1UATjfPDb+J0JLAR4zO4Q+PkdbgZrHR3/likBrGryXR7d+UAXdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388580;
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
	bh=slF2IvgmfOoaDY7i13BsEYxjZALvPH9Lr5mil4BMWMo=;
	b=Dwy0dkZ68JMU/KMQQvXQZWmv+NDcuyuUZOnbKbSFi3hb1HMeJ8OIwSseiRVRYk53QqCz
	 jrhGmxdW/UR5+FQhiqCRmBB1eVSup6ORqLqARXZX+IFDwSZXwV96ppL6R7W5YO7tLGcM5
	 eohqDb4O+l5SI3rwMW4QeKMZVOFSn7zgjhqDcnlXyMgw8ymRXM/5LLdRPx4UDQcUB4k/Q
	 ycpZD3mafKwqVoIn1lpzpVGXG8/shLE/CB9KBzymHD2b1rB/EgQssyYtxZ2RKPrxe46uq
	 F0uL4bnEd7WW0Bqwbj+LLT5YfZ+fk4Nr0hQUy+14XCC2R+4HwnvGx/rX/ymm74gPW0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jzNfPSR7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08458606A338
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08458606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jzNfPSR7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796388580; x=1827924580;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=slF2IvgmfOoaDY7i13BsEYxjZALvPH9Lr5mil4BMWMo=;
  b=jzNfPSR72t4Hg9zHoIYntI4Tsmw/KX4bF2BKYTd5NDAvvvFCKXCOdelu
   AwgZUUqlb3qosXC7v07KaE4hmgAZTknO2sHzhwLIRvGRPSnli/Od06uB5
   tGNOa2X1Dqn2NyzZGuVmINSkQw7gv9VKZfunImrzyKDWMo8YSRfuBG/J6
   S73VzCB82FRUkC8Blumt0AEyLRlUxyM0SEkUqSDddJ0UBVjAw5z5qbMEP
   9amz5xOvXcwpWfKp7yq1iFz/+pkVCvvHFexDTCria19eMgUInk9Dg4yTh
   3oyNV7zajZVm6LY+Mm9T5039OtzOV/qH7RNTubjK2WdcUlBFzJbgx4Ywb
   g==;
X-CSE-ConnectionGUID: PIaUUSuKR4G3yHcjf7yLWw==
X-CSE-MsgGUID: cLqqXT9KReGsGXOoKqLYQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5375433"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5375433"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:49:39 -0800
X-CSE-ConnectionGUID: eunHm78FTKCWuPSwSrUxIg==
X-CSE-MsgGUID: wtBj2JcZRCSj84ElY+DorA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14277654"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:49:38 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:49:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 04:49:38 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.26) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:49:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xs+i/5qFn4ultwNQZFMIdCkisARaXSwrEEWPe+4IP7PRCr8OBQSNhkUz+WIDqq6aBH90nhRG2T+Tayqo0zdPVwJ+hQs+0R2Ge7Yfr3kFogO3596/TyQ2HJXvt+RvGX5kkz6Xp/wOs12hF/AuoXNkX4GMGvgNKZIxx3RdX4E+/VUagFH+VIUKNcQOBTu384PgbBjWLpe4yb/iFhRtSLB+C+i5B4yVKSkI5mWyvyitR2pvqnR8t+vfWPVLR7UURgyJF1fcznz3Mvn8yHSzikIJi+iJAWhrjkL7Zbs1QmuTSiivyomU+cmqhvAp+HO5AP9fU+YBQ/jIFSl3Q5UuEBGc/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=slF2IvgmfOoaDY7i13BsEYxjZALvPH9Lr5mil4BMWMo=;
 b=Fif/oCxTYSskxkb/TqRVLAUOt0TjUx2sRKQuZfq5QvuJzRw4HS9cyX/dxoQbu5eXWp9BpXOORJmsX5x5nN8xpw+o6xaXPcparV8vGgkEeEo4WgllhxCLPPuSLsk7VE8vquZUE3WiuFTPvFRLOoehoMDk5OiCNL2MOvnULVPMnTciTSL42JwegqBxVC5MAmtHjL3yN26+gHVHhaZrpz77CqejOCafxZKrvlojEeXvUPh2G7mx/7nTvlNeJftUeeoXy6Kdkaa8toaDz1+GG+GeNI0qAiCcDjrPZkUl2oc5L9K58jyzvj6xNXyMuR4xOCF9NzYh9UVi540R1eSnrDrCGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by CO1PR11MB5041.namprd11.prod.outlook.com (2603:10b6:303:90::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:49:34 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 12:49:34 +0000
Message-ID: <b22d244b-8494-44ef-b4c3-b937622970b0@intel.com>
Date: Fri, 4 Dec 2026 13:49:28 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 3/3] devlink: make room for many nested instances in a
 dev message
To: <netdev-bot+sashiko@kernel.org>, <jiri@resnulli.us>
CC: <netdev@vger.kernel.org>, <pabeni@redhat.com>, <willemb@google.com>,
	<donald.hunter@gmail.com>, <intel-wired-lan@lists.osuosl.org>,
	<anthony.l.nguyen@intel.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <horms@kernel.org>, <andrew+netdev@lunn.ch>,
	<poros@redhat.com>
References: <20261202124956.18277-4-przemyslaw.kitszel@intel.com>
 <179630471718.3146.7791163240760595954@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179630471718.3146.7791163240760595954@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0122.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::26) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|CO1PR11MB5041:EE_
X-MS-Office365-Filtering-Correlation-Id: 1dc3518d-9485-45bb-8b2c-08df52050c58
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: hMkDgbVbwxhKDyT/y711MD1ykGX8uV0Is08EYf0gaBW0BM8C6G24jWjk1jVNzM7a9/RB8HHoFDEsjQ7eaORqqRnzoztqh9ZgH6TPvSWwUa4j97FlsjOLMNntE5MwLbVkxw3QbPKQj+V6SZcwVy/zUZRxJvZOWkPas4f3niEB/lCS4H30xygpG/EpGU0lDeAqkGqKmGdRLxcyJ+RHpkt/p7PTOIfKWgWJQA2LI3jRNXlyqiDryDCF+HsDxsavq+vGfdzPwEntUadd3Ibpv2MbpgtW8FsqZQd31kBzTICSxQkDVRfH3xHGJ+2YBkbw4/w2+3dO2kJUVCfWFzQBOjJk26I2Nm4xD1jZI+GXo2g/ZljJHxxAxOBX9nDGp0bg7E34EHbgC6aDHG2DWkjB5UhKZnIp5zzHsKrTdnF3nRJmONTGRbfulmpF2S1dReGfryixNoczT7OLXGBr/Fal56bEkhOMPXbaedcpQ/yaONqbO8PHAFSaKGyICPrTMUhmVy3z2o7kzIK+RyH52PJJfJzaTTFVl6NYyDYzrOvMuKiSkENlwAyoB3WFYLeLlinJMI75f+w6QdzKnGpDTw33FmTu/o6uc2jLhxSPcwsjmHLs3uf59lufNyv5PULymsArTQvbcHVns0KcX8+koEh4C8dqbFbOYRdooNZ5QEgBjAVRrUQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bUt1QXd6WmN2L3VaL1pDR2JhalRIeDZGRFd0UFVFdjdyODhqemVaeEZqQ3lJ?=
 =?utf-8?B?MkY2T0xYZHJyMTdJQ2RaekZSZ044Q2pMWkVXUGx2R1dpdkxaRjRkZGRFZ2R2?=
 =?utf-8?B?N2hLaGdIUW42OFR5ZU9obXZPaitMR0hKajlpTXdpYldpR3VlMC8xKzVZdnFk?=
 =?utf-8?B?VlI3dDkvYnRMUGtpWmk0bi82V1VndTNXai83ckdhUXZmdDFMN25ZVEVwVEZK?=
 =?utf-8?B?ZlpUdXdEN2RhWlFwcmw2QklLQWRObWp1UG41Z1JyZE03MmdyRnY2MHkzdFJo?=
 =?utf-8?B?ak0rcjVNQXNHWlAwT2F2bWN6MlMvNERHaDQwNnhkdHJ5Vk9VVDVmWndzdFRG?=
 =?utf-8?B?TDlRVzQ3QzdCUm5XNHBMRDBMOTNma0VMWkVjYVJJa2s4U2gzT21TZnVTSFdX?=
 =?utf-8?B?VVlFSWNESnlQbCtwaVpMa2IwU29DNDVId0ZZTE5Kc0xMYjRibTViaUlia2Y4?=
 =?utf-8?B?dUY0YnlFUFdNY2hjSXQ0UkZ0V1IyWlRQbUM2amg1eDdtK2Q2TzBzdEF6Z05u?=
 =?utf-8?B?MmJHQW1BeTFLTThGWkxhMnJTdmhZWU03cFdoQjZLWUFmdXF1VVFiS3BzMmVJ?=
 =?utf-8?B?SXYvWnRMSVFXekJPMHp4dUQ3YW16Tm1vMDBxRm5BODlLVzI4MHF5Vi9TYkhZ?=
 =?utf-8?B?Qlk3cU9jcXpwMUExL2lQV1loZGIrMk1kbHBVRDdDcHk1RzFMTXNYMG54Q1BM?=
 =?utf-8?B?RWhDWkFvOHRxWUErREo0OHdMQk00TGZDQ0VGQUl1ODRWS1RsMUw4a3R6ZzhY?=
 =?utf-8?B?OW1qTlBieGtON0JCWldsRHBQZlJCMVc1TmREQUx6Y0VjY3phcUFwSWZ3RDhq?=
 =?utf-8?B?SWEwWHA3SjdFR1FRKzJnSnRBb2hNOHFPazZnanZYOVRHVzhFRkJGcXp6ZVEr?=
 =?utf-8?B?M1E5YXYwZUo3NjIybEMySzlaR3JMU3lKMjNYOHNrQWlGdXY5VURNZnJSbDR4?=
 =?utf-8?B?NmVVb0NDbXVOZ2Zob0VRekpiTGxmWGFHZWw2WndmMHZubkR6L29JeUQ2LzZQ?=
 =?utf-8?B?RzRnTnkwOVlrcGF6SHA1SlJYTGJhMEhjdk8vM1c1VTFYT2FkRG9EZW5kOG9E?=
 =?utf-8?B?R1Fqc3dYaitPQWFZYVZtSnBzMUw3OTZTMEI3aThJenFTRFVWRk1oR01yZTRp?=
 =?utf-8?B?NU81WGZ4Y1ZmTjZwNDZxMzZjTXJMckNkSE5GekZvN2F5VlJNN0xkQWNJTWNy?=
 =?utf-8?B?WEg4RmVzaGtTL2hRNHJpamdFYy9aY2xmZE1RS1lDQVhWQW5MazRXL0QweGF3?=
 =?utf-8?B?L2tpQ3FmZmJvY1lxVEtVMEozT1NoTnFkY2x1bENvSm1zaEtZZHZqV3VoWitI?=
 =?utf-8?B?OEMwNk9aSkUyWUcrY2l6d3R4QzJvTTZNNWFWV2t5KytpSUxoUTVjNzVsek52?=
 =?utf-8?B?bFRSVGNKenNoa3QzRjdjRGxpQ1hBdFIvbGdFOVBDUUFHTVpxUmhTSStVMzVh?=
 =?utf-8?B?cG1BcWFHL1lob1BILzlEZi9pcnFRMkJtc1JKeDdxMTFYeFVCV0s1N3Aza0Q2?=
 =?utf-8?B?VmVNNllQR1FjT0ZyM0RmaDlLWVN1ZmxvWDAyajVRZlU1SDA5M0JnMFNWajBs?=
 =?utf-8?B?WnEzY2FXQzZJejRWMjV0U0JjZnpKYzZ0Z0d6QjlUSzNMZzBEZUZiWlJlaU5t?=
 =?utf-8?B?SzBRb1hiRkJnbEVjWWhoeUkvcU9HYmFMQnAwUnBrVEs5dzVkTHRQd0YyT3dx?=
 =?utf-8?B?NnlGRk9HcjRkbFJycWJYN3p6R1BwTUIvOENvVTBzaFFUVjFOdUVSbDgrWE55?=
 =?utf-8?B?QVJLV2tNSHJ2eWdoRVNiV1VET3RCUjdHUzkwUkpkalJSeG11dkhobk5hNHhk?=
 =?utf-8?B?NUhSKzZWU2NLVURVRW9qNkhIWUhQd1E4YmlMbkpzenkxWGR2cmdtVThjU0VW?=
 =?utf-8?B?MnRnM0xnR0M3WER3QlpOcTZneW5OSmluVjVENGhkNHRkRURzUXh6LzVjWUFB?=
 =?utf-8?B?SCtUWFN3SnNndk1lVUdYNjFkdGxsSTRYcUdoZW8wbVFhSGJVWmFRb0YwaGpZ?=
 =?utf-8?B?M3JzQVF5dDJ3dHlyZ1l3M3diNmRHNlFhR1ZJckg5Z3lFQ3VlTTRma2dRVHJL?=
 =?utf-8?B?cWNXcWdWYVhobkpvdnZCUGRyejVXbnhJWGV0c2dMam15REhSWHQzR3pvZnN2?=
 =?utf-8?B?NlVyTk1mUnZUaXlwTWNtdkVkd2c2MDYyN0lOY0VPNjAranRyeVprODZPc29l?=
 =?utf-8?B?NlBNRDVpaGUxSE1FaU1nK1hza0NYLzkwdm9lYnNvRllJczFuaVcrL1N4N2M2?=
 =?utf-8?B?NG5jYlNyeUd6SGxZWTk3eFpZVGY4NDVnT1g1RSs5K2JYZGhMRTNWZjh0RWZ0?=
 =?utf-8?B?dG5rV3dMa1l1aGpiZlZhL1dOaVZTKy9sbkF2VWorZ1c5V3JUSFVtS2dxVysw?=
 =?utf-8?Q?0gJq4fSha5u0icac=3D?=
X-Exchange-RoutingPolicyChecked: Q62KZZZp9+jpk4CVoIt7Z+GPvEFU0EdemnhMsiGo5LqDeLWZ0VKoIjynWELVoOsvj8USv7oShVFeqpe931qKzZQmiBHnS3M3TSuI3EISrXX80BaoINa05blomRSH+X2tUztTbpM+KLUzhbl24CdRED36bba6++bgBjaHyn8qHUGqXEfVfkz9RIqcQzIxobOnf4jOWxMuBau4LhF+s3WrhFmvjeuIvAis95lFAEjpYdxTfc5mcyLj1AwRETib5UJFCRfCZ2L+CZv9ZDWp6mrTaE75hY8VyFDeqhAasY2PBWUp8RZTBhyQ+wM9z/lzpy1W+zb3kRLOSTARkofOB2xFBQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1dc3518d-9485-45bb-8b2c-08df52050c58
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:49:34.6410
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W0+ONhUfd1an22abnboIcrrpof/nRU+Gz6B7omBvyGwDeI7+8Fpatm0PzWk2kTG7sYRsAd8seNJjhbQvgmdlS2c9tQZVcXStwwuoQFP1gzI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5041
X-OriginatorOrg: intel.com


> [Severity: Medium]
> Can this make "devlink dev show" fail for readers with a page-sized
> buffer, in setups where it worked before this patch?

Only in a narrow range, when the estimate for the biggest instance is
over a page but its real message is not, roughly 65-85 nested instances.

But adaptive (or just increased) sizing should be added to iproute2
anyway, I plan to add it there alongside my other changes coming from my
XLVF series.

> devlink->index is a u32, so it gets a 4 byte payload.

still we put it in 8 bytes on the wire, so I went with sizeof(u64)

> devlink_nl_put_nested_handle() only adds the netns id when the netns
> differs.

this is the only not needed excess (8B per same-netns handle), but we
get simpler code (one if less), not sure if it is worth changing just
for that

> Given the Closes: tag, should the commit message say that iproute2 still
> can't show these setups?

it already does
