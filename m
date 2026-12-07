Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684322;
	b=BUd3EVeOJk4xC1MLovP8FyqKOg21jI5ZC3z/bORY9aa8wL3jt2yOl9QZYDcSFrA4C7oo
	 2Kcs5SBvWjlvWbTUPnINTGhGRCEe6WTkiUAAeFuCZtLnvxE3ZJmN/t2e+FCz7/ZPfSNIv
	 0tvDIoaH/lffgD5PrEvUnS+AOFQWqsn+NatBUIvj4qiIi9htYnPt8ft4kn3CRej18g41b
	 LtjtB7sP2Y6FAd/M5ZFu9H7oO3luiSW6W4F4P94BNhhJFmTzoUDtcDhl3CPJt62op5mRU
	 AaXow1gldFBkf4G7HinQrOlIBCwe7A4DNtUkI1PbHJwmkYWKwioQjSTFc/aOdcsEdTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684322;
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
	bh=liQRttj8OySnznj0r593wvDbFRtlzhVfIEQpPgxuvGw=;
	b=av3u8MTLWjJ8GZI3ZHX/YQD289XNhUfQG82fdh4H9qnWHyuSnXss61JK2rmacrupmzVX
	 vrJXjh0+ESL8OAPFLw4v1d0npxHuqaKsIZCyOedtQzwBMOp9krBVNi/nXzgXzzDT+RkJc
	 VaC6wYL4upOTJTzlgZO5wzdN3fPSaCbX5KyuSA7sbBvoyVoyH2L8r2wANoMSHbuokjDET
	 3uThLBtMxX5IPhbDVuORGk+8WgTAYhwiyZJHAFGc/7dmy/IlVZhqIAHsFtS03yo6MxtFi
	 QoozPBJ+r0HOp8Dp6NqgDLNSom3XeqCIu7D8gubjtnS9695NXS1AZfgEYihIEtIEjhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZSLpYCDn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26608606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26608606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZSLpYCDn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796684323; x=1828220323;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=liQRttj8OySnznj0r593wvDbFRtlzhVfIEQpPgxuvGw=;
  b=ZSLpYCDnW3rZUJBJPo1hgkQwGsAZSBeZjfW5vkFnAXaBYhD7MDInsIXD
   S2JOGEKyZWzzdBBcmTfCBHEdscxz82jMyFIYv7fN5z9K13uOgok+E0LxT
   5epI3HVFPL3Dni3/5HZCL7hmoicUB6P1PDWRxGPeIQxJBSV+n3MPnp1Cv
   Fts01E1dQ9gS2R/Ij/FuJrOVWWtb76HXpC2mXjQk3nScJHC1XrsSXIdlG
   Lvenx7oq76JsxjfjLKvF9TxAxNZE2fHMy/4W5HOWdvRAqQE7iIo0F75Wx
   3HBDIukF3XYQeU7hrznUPPiBr77sq/QMbmTOdLd8Oige4+gurYWtElee7
   g==;
X-CSE-ConnectionGUID: m3SpO7AbRHOxvSSTuJpfOA==
X-CSE-MsgGUID: R90GXZCwQSm4As/Bo2QqAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553493"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5553493"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:58:42 -0800
X-CSE-ConnectionGUID: sI3vvoRTRNO5tigUYWj1IQ==
X-CSE-MsgGUID: VRQK5eMMTl6I0pssdqa/OA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6280419"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:58:42 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:58:41 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 14:58:41 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.53) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:58:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xZCLlitU/EAr/a7h7f+nTCHSXX6Pz8mfaLWeWZ0/a1Xi2iRl/YmWm6QyXnDB4bl1XSxEepF+hR5L2qu73YxpYHETbdnjt4460Zm1d2PbunDBbMhcqkk7NCFiQFvwGhCoUyD0zBIzjrLgl3/5aOxeLRTANazS7wRbncWYk/YvLZs5t2zEtcgzH25LM7+CZk1jfPTQXP6OW71ehpJx/d/17hE54mM4jUpcd2LJzRUCixkt0ans6kaDiU3uOMpD8YF+wSH0WX1SyjL7Aed6Lz6lN902T2gQde5FEmJiy7SP1bDSzC9o8evUvS1QyRTXb89uiXtdpjYKz1QSZ0buKYTU7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=liQRttj8OySnznj0r593wvDbFRtlzhVfIEQpPgxuvGw=;
 b=rtIQNKkdFQFWkh42Sm1HrHCpE/Z/O8yAvz1T2LmXZK7XBQv8S6PzAXXhDfujjaN4HCBKR3Lb1GIiestdX8hL+2/SE73tsu4fdX9r5fwuwzg0fKr1/2isv1J2WVjdT+vShlNCXZUyJiwd7BQmx+rCCewXE39l1vAADVILLsBxNBtfGIYejQC6xPCacZYLjzzyxwzWw9GgPcLNb0mqZNbxo0zKTwjT5EZWDmEGyAk715SxHeqKuWSEkvbrhuByhasiMEPBxH82HKDpjaqR+iWGUGtyclj3KGazK8nJa3K5CNyNB83Nay9xfG4+he7SFyfwsVDruLMLbbyM6dvrZ0w0Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB7707.namprd11.prod.outlook.com (2603:10b6:806:322::17)
 by SJ5PPF1A7C623DA.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::816) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 22:58:38 +0000
Received: from SN7PR11MB7707.namprd11.prod.outlook.com
 ([fe80::4f8d:df4d:ca31:37f2]) by SN7PR11MB7707.namprd11.prod.outlook.com
 ([fe80::4f8d:df4d:ca31:37f2%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:58:37 +0000
Message-ID: <451f7062-fdf2-4f3a-8c00-064ab1d44022@intel.com>
Date: Mon, 7 Dec 2026 14:58:33 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 2/3] ice: remove redundant cross-timestamp PTP
 command
To: Paolo Abeni <pabeni@redhat.com>, <davem@davemloft.net>, <kuba@kernel.org>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <netdev@vger.kernel.org>
CC: Grzegorz Nitka <grzegorz.nitka@intel.com>, <przemyslaw.kitszel@intel.com>,
	<maciej.machnikowski@intel.com>, <jacob.e.keller@intel.com>,
	<richardcochran@gmail.com>, Sergey Temerkhanov
	<sergey.temerkhanov@intel.com>, Milena Olech <milena.olech@intel.com>, "Simon
 Horman" <horms@kernel.org>, Aleksandr Loktionov
	<aleksandr.loktionov@intel.com>, Ayush Singh <ayush1x.singh@intel.com>
References: <20261201005258.1323948-1-anthony.l.nguyen@intel.com>
 <20261201005258.1323948-3-anthony.l.nguyen@intel.com>
 <2b90e066-68aa-4cbd-8b25-60f3d426e2ae@redhat.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <2b90e066-68aa-4cbd-8b25-60f3d426e2ae@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW3PR05CA0026.namprd05.prod.outlook.com
 (2603:10b6:303:2b::31) To SN7PR11MB7707.namprd11.prod.outlook.com
 (2603:10b6:806:322::17)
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
X-MS-TrafficTypeDiagnostic: SN7PR11MB7707:EE_|SJ5PPF1A7C623DA:EE_
X-MS-Office365-Filtering-Correlation-Id: 4bde700f-8c55-4cb3-082e-08df54b5a040
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261021123027099003|261022075727099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: E8DQ8hsOPsSJ5B8+u/83bNKcpw/xdigg5/9FbiMzGDgdeHKYP7F3asj14Dl7WGtno+ATMMqJP8aV7B8nPu3zsdDQvkNbZPtBf1+DRqAdZa1+lWoiGWt7Ri2904AbI0gIycueqgsBDcbGY+ucxpfgFQlkiM9eQaynuRmZXCgTmUPTJ2W+L+3+ftxG/I+8s9cxsDxd2BneI110cDw0JI9xjbj1Aq876nFCANGOn7vJ2JggVFb8ImvR036F6piV72dTkPJnwc8rlkjS6/doiigSULzSx+UWQ9qmr/XGtRP3gu6Y4cY0YynNRyF9ujBmJ32y9AZE9jhz87qDZz+KjVHcajvTJXciAL3e5F9FGLptH4bdUfegQqIurGjlOgRzcVJLq3EVRdxCdCWPBiftsU1QgzCrb2r18FRjE1uaBa4TOKlalxQPmhjCUfwFWqkjkX3YaVnSWn3/jn2xyyMxEm9VqtAaxh1uaVX+oxIvwj18FxI9sgi0p/32g+4zLOjPdnOdSSO5KeQbXM7/1vaRBTzy7tes1Be8KF1CMjCwt7+yyxn8puWsJ0Uyby6w1yeRcl7rKUom2op1jCF7CkfflcAYHIRs5RVpdKichwQBxO7OgDxEyYZwKOHXDgL25lGGov6Ri58A2wyDykeaZl8PlfGDmXunjdZTQBjB4BlcSbXYZJM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR11MB7707.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVNySzg4VWtOZW9HN0dRbkRXYVhlYnFKc1hBSktISnltTUlTc1Q5ZUNLSmpq?=
 =?utf-8?B?T1c4V25MNzFlQ09ETndtN3U0bkM1WFhoQnhycks2OFk2TGZmblphejlUM1Fo?=
 =?utf-8?B?WmprRDk1K1FiRmFLQ0JtdnRiREM1MkJ5T3pKQndEc1dDT25SbFdOOFJlMEZs?=
 =?utf-8?B?YWttS0JLWDVCTmZYVzhtTGVZZk9jWVNOYmtmd0ZQNG1wS0NXRlVKa0Rkb1U0?=
 =?utf-8?B?aGRGNHRtdUdJRFBJYWJqK2dXOFp4ZVNiWnM1Zk4rVE9pekNzdVBhYUh3akFE?=
 =?utf-8?B?cDloNmpDbmxnWUJFcEwybjRmdmRYREFJc3o5cVM2N2NVSmd0UlBHRnIrUE0x?=
 =?utf-8?B?K2V2Ti95MG5JblVXdnpOV0VYOExjRWovaHpXMGhlZU03ejN4Y3FlVUpESXlD?=
 =?utf-8?B?TWJoeFFneGNPelVMdHJVQjBmSUhnMWd1Mnc1U28xWHFaWnhROGtwVkZxNGF1?=
 =?utf-8?B?VDA5eUdvNkRldXJuOU4yQjFPMm44VzN1ZEZhZzNyRHdycVVsV1JwYU5nSFlz?=
 =?utf-8?B?bFhNWEhEcW9ZNS9oV0s1aFc2UmFUb2gzN1o5WU5xMTV5SlVJWnJwb2hQTW5u?=
 =?utf-8?B?SElSSWU4SllmZndxSlhzd0swVmZYa3l2Tm1kbzBTVjlJVW9nQkJqN0NEKzU0?=
 =?utf-8?B?YkRwY2F6ZzhncWE3RXFGbXZwNFFrcVNkV0ZJT3BTbHNJbFJqb1ZNME1JTlMw?=
 =?utf-8?B?UjdkWk8rSGp5amtleWRNVS9RR0FpOUVtbFhpa0lWaENEMWJhNHJXYTRySy9V?=
 =?utf-8?B?Ny9sd1YrYVNzK0o3UzcwWlQwakgrYVVpa1owQXR5c1BKOXYzeTVaS0llaDlK?=
 =?utf-8?B?WTNGcUZPYWN3VGpBYWdFN3ZpbDQrNjY5eURXWU1qdGt2cFFIZFBUMzhzd0Vw?=
 =?utf-8?B?WTlURWdxbGZYbHp3TGxDTDBqUkI2YTEzb0w2ajFENkc0WkZNMWVQeHUxQnNk?=
 =?utf-8?B?RVpDVy94R1lBdlc0RGRaMGdMUE80VjVKOStiQUNpcmRuL3JFbEcvMkl2NFVq?=
 =?utf-8?B?blB4Y0h2V2xuK0hsTXRHeTN3OVZtcVpCRjkrMFdpYlJMRHJFTGQ0R3BWUFVF?=
 =?utf-8?B?WTFLOThwbDNSeXZpeW5Ud2p0cHZkVisrVzdVSU1yV3pqT05WZlE5eFhwK2E3?=
 =?utf-8?B?bUtYeXdOOUVRbm5zblBoeGZxRkVGbUF6bjVrc2J6cVIzZTZldThpM0pHSEpE?=
 =?utf-8?B?N1pucGZRaFVpbHBhWHVZMm1GMTlOMnlhUEtDZStVQjl6MVNPclRndWgxUmpr?=
 =?utf-8?B?eFlKQ28yUVBkbkFIcnlFMGFJenVWQS92RFhwaFVmRTlEQkdlZVVjOEFIUXI3?=
 =?utf-8?B?ZTRweml4ajMxRERQZ0w0R21mdklRNGhWN09Qd2tRcXc4TkZ1eXE5ekJZMGRM?=
 =?utf-8?B?UDdOY2dqaU5nNld1dzRCcGNreUc5T1VMZ3JYTGJXbkdTUVlHbnNDejdpeHVR?=
 =?utf-8?B?QzlrQisvazI3U0ZiUkhLTVIxdlhIN203azBvSm9GTWFrdGw3VzJ1SmNRSkNL?=
 =?utf-8?B?Q0N0SjN4L3d5Z0duaGt5cFFzdXZad29FM0lXdFdoaFBEMHFjVUdSMnJCcVN0?=
 =?utf-8?B?R25UMXYzeFVhaTBrRVZCSUgyQ0laSjRScGlFODY4dE0xZU5JZ0JhdlJXZklP?=
 =?utf-8?B?UmU2Q2V5a1lvMUpHWHp2WnNDdW4ybC9ReUUxNUhjcDFVdFNJNjV6azhkUS9o?=
 =?utf-8?B?NE12S1dzYlowN0lWNWpad1hFdGVJbmx3UVNSZUNHRGJwV25vOTByVDh4Q1FQ?=
 =?utf-8?B?Ym1JL1lJWTNUbHhHVEh6T3o1QkZtUnZOanlmNHljVkZPblZSRXhZSWNUY0RF?=
 =?utf-8?B?Q3VOQlRBUnovYzJiWno2N3BMSUFqdTV4ckZla2xhdU1ibndUemx2Yk1vb2NG?=
 =?utf-8?B?dE9ZbnhDSmhnYkZXaDBUYVpybVg5eXk1dVFMbFZpUWFybjNIY1pyaUFOVHVY?=
 =?utf-8?B?bllNQUpYNkVvVk91cjRia0NwQk1RYTZPVFlDUHRoejZsanV2WVgwY1dZLy8y?=
 =?utf-8?B?WHVVZHZTMnBHVWFjMEtST2F0RlJUcFA4OWE5ZWtuWWJCV05QTXhtK1ZIbmZp?=
 =?utf-8?B?NVJTZDlsdU5FM2VXVm53cC9YSVZVbWoxMVNtNGdFM2N3bklvTEYvekZzakN5?=
 =?utf-8?B?S1dlL0dlMnpRVnlUcUF1S1BqckhKSnNvWXJzV3JibUQ2cEhOZ3BhSnJ2SktS?=
 =?utf-8?B?T3hWVHhMTjhnTEZJVitMNnMva3lJTTZUVTRRSDhYZkVtdlBHMmFGM2JuemR1?=
 =?utf-8?B?anJwSUdEK2ZCb3JzNXcrQTdJc1Nsb0NJQnFlVlVHblJPN3pmZ0piSUgvMUhR?=
 =?utf-8?B?MzdmNkFUb0x4L1l6K3Faem0zYWpYeTQvSVFSQVd1anNnNGdUZFdCZXNQVTU2?=
 =?utf-8?Q?IelM9B1E8YWxuAKc=3D?=
X-Exchange-RoutingPolicyChecked: Ojv7HTbazbm+f66BaDKDkQlw2rbTAOuHLaiSuxj/KbBDUCo7xUSD0n6ZaT750heDDLwaU4BUcU+VYL+m1H8siHNquSpbabdOOoggCeSK3sP1tYukHsnJt1VTOisZqQThmE6e125VI99pZM1id/0wtJ4ou7z0q65+3mn4OHs93faSX7KOJI33Xxm+XWmhWcQ7RWi9XV0HrK8eskdBxEDCEotxhNPPpjlSP3xsAzXTUI/8msoxJHGpla0hetFt4c0BLJ3afbPYJTKjfBrMm8OtsnJ1ae1ihxYTsIKt2GyFDJA+bjRKcjoPCQY5ziFIAhvvUF+WxkIIocqFvxNTKy1n/A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bde700f-8c55-4cb3-082e-08df54b5a040
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB7707.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:58:36.9185
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sA2pj4sCobDNOcDcUDrdnhqwl2mK6LoHLlqHmoU2RkFPBIEvQB9NdO2S66pLa9ThtHClumzrsKSKrQPnT8HrxhTl44zjYRi1cdDASk0xBvA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF1A7C623DA
X-OriginatorOrg: intel.com



On 12/7/2026 2:09 AM, Paolo Abeni wrote:
> On 12/1/26 01:52, Tony Nguyen wrote:
>> From: Grzegorz Nitka <grzegorz.nitka@intel.com>
>>
>> The cross-timestamp capture path programs GLTSYN_CMD with READ_TIME 
>> before
>> starting the ART/device capture and clears it with NOP afterwards.
>>
>> Since GLTSYN_CMD is shared with other PTP operations, concurrent 
>> executions
>> will race and cause desync across PHY timers causing PHY timestamps to be
>> incorrect and resulting in faulty PTP behavior. Remove the redundant 
>> source
>> command programming instead of adding another guard around it.
>>
>> This was found on an early pre-production stepping of a device, and it 
>> was
>> assumed that it would be required for all E823 devices. We discovered 
>> that
>> this isn't actually required on E823 production devices as originally
>> believed. The only device SKUs that actually require this are
>> pre-production and have device IDs which aren't supported by the driver.
>> We tested this across a wide array of E823 silicon steppings.
>>
>> Testing hints:
>> Verify crosstimestamp path, for example with phc2sys tool, on
>> E822/E823/E825/E830 devices. Please note that the phc2sys tool performs
>> cross-timestamping by default when supported by the hardware. This can
>> be observed when the reported delay is 0, indicating that the system
>> time and PHC time were latched simultaneously.
>>
>> Fixes: 88c360e49f51 ("ice: Support cross-timestamping for E823 devices")
>> Signed-off-by: Grzegorz Nitka <grzegorz.nitka@intel.com>
>> Reviewed-by: Sergey Temerkhanov <sergey.temerkhanov@intel.com>
>> Reviewed-by: Milena Olech <milena.olech@intel.com>
>> Reviewed-by: Simon Horman <horms@kernel.org>
>> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
>> Tested-by: Ayush Singh <ayush1x.singh@intel.com> (A Contingent worker 
>> at Intel)
>> Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
> FYI: at this point of the cycle, this is borderline material for 'net'.
> Things broken from day-1 could/should target net-next, unless critical.
> 
> Please consider the above for future submissions.

Ack. There's one more net series that's in flight but I'll look to limit 
the late cycle sends to major issues.

Thanks,
Tony

> /P

