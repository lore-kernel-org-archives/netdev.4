Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796413257;
	b=UUiqu6bEHoZ8nQRdDXSa5wxjXdfG4sQqdYZFSVfYIlo52BFCXM3iNN9TN7sbSBPxh5Qa
	 gNb8Z+JCwpvN8ci8s3+/lrc/w361R7k5gFOEzQo6Ami5qnesneBFtEwZh8pjzTKeFBKgw
	 XvLYZ5fWmlIcx+6LdjAOpGDzvaaPG+OZne0rknA7Bmm0Y21l6oi5yH/Sn5v7PwoobCBD+
	 zvaMWwAn9qosjkPGGxJDEBWJtz/6z7e7sQY9R2JnMOK2b/SVrxQBmDkq5sKbg8NA81ahz
	 GcQYUSrijjVJ5ngD0kPWp5tRgUjnBZRKdOdFP1R9Y8Ps5Gkc9ppmiWmd3viYiT0awkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413257;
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
	bh=oD1sObH9E7FypmPOXLVF8LK+xC7rP3TKIj1rEkUlm7M=;
	b=Lqx4gd1dxYnCntdT2LNZM+9KZLV4qmyJqzNCxnB3O7UMUhga/ubTeVdP1yOgCqtJc3Bh
	 YR+d71sAe2mUXttTfvrK+ccNUe5rJ6E1Jq2gItOlfIUztJji8FNerp9/hmTu2DntUj6sE
	 QZFx6/4FPxDeoKDITRdxp2kzCU1A9o+TB262SrGXvCbEZvfMN1o0JDXniME+7kK1aGbqq
	 lEe2YyPlBC0WRHQhWOoUp1NnM4gkxdkUeOPk8mZJNB+0ycMvtaxGpeDMWO+54iDX0H0Se
	 yFnRJ2YEUiyA2sOH/bTp3Y5JkDXJg2Pqhmy8mg0NZUYdIMj0/s2np29EkvykbJ4iiDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W1ioe22P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E88C606A681
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 19:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E88C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W1ioe22P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796413256; x=1827949256;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=oD1sObH9E7FypmPOXLVF8LK+xC7rP3TKIj1rEkUlm7M=;
  b=W1ioe22P/d90diGxGhc7gkRMpgenbY4z+DO4csCT79VfIb4ruFk5982i
   FZ27WseTWfJSmHnWHR10uDX+hD/yzlMzWrkvYDRtHyHBXmmqBCgmnh+4P
   Dg/oUpHvuIgfqBIuFPjaIigauxLzREv388hhyFVEtXt1ZKHVtDdd0npP8
   W4tVJqUwryEN84BDL1xHUClCmoNyRHosMS5LjK8YbNNzMNpLg9+hV26Se
   QXi4GkbGY2OrxRCzZXRR/q/FAqEKZvU3L8H3+Fe4upRXq+v84RobNPBUY
   FxiJ676XCBs+TT9TUDpGLQzyvVWlsejM2719qaidNn1WDQUj/b2JKgNU9
   w==;
X-CSE-ConnectionGUID: bL2jOArLR1SVr5nuoJivGQ==
X-CSE-MsgGUID: 7yFsVqAESrGN635pwNrS/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5506497"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5506497"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:40:56 -0800
X-CSE-ConnectionGUID: /P3cTwq4THu7V4I6PKiCCg==
X-CSE-MsgGUID: RHf7w1/FQsyJieqdySWxlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="15911376"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:40:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:40:55 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 11:40:55 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.70) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:40:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pqoTjn8duq752kUm2SzSFFpZRoy5r25fya1sEI/nrLkpAk6bdtH84BmaOV2RPPaQfFGiVluV7KyYs3Hqj3L536ztIgQdRBPkimaBFJjpL91Gkr3SUokXxHF9KAIf6mSnE21UKlWVfzSNpafaOZeHB+TllrXqr4WwPHx/NKhrln9Cr3X10gA00fYNcbQTvPWFr3+sFPm9o2B/2XhQPCnbuEIz8hCthe67wbBR/q0vnM1C5j2jw0lZ2JTj/2nMdT2ZWpbxWPB5qLStrwl+EcB5BxNua+XUiFuTGDHN67wbhzaDu0jE5j8LnDTkNMvrrf49sJuLEsgGLtqXnzGIPFN5hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oD1sObH9E7FypmPOXLVF8LK+xC7rP3TKIj1rEkUlm7M=;
 b=Cp8iS4dOIPfRYavdcLQYdrLzyopw5elT3U+YWjC3C8oi+YZIuP6dNAni4eDjx+UeAJqHbIuRynNARURlj/2hHlbRzPA65zq0gHQA30JrU1d0iBLZPNq6DNh6ovo8oz1wiePI189GxJ71HPiAGabezUtKptQgxfx91drR3qeGn7/ObbsxHL8Dh9KOJl+XPmQb91O1W90zHZCRi7Fur+fm/QYy0TwgZlYM1FE4b7RaNe7fgcgVGS6oh1DQsvg9eFveQXrWwv4IbYxRjam7D8HmaNaM6YRNhxWj8ixOSIWLHPrWALgSLDr+oFinQ2lXfUeBxN3IyppUsg3xfDOUdsnP4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by SA3PR11MB467332.namprd11.prod.outlook.com (2603:10b6:806:513::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:40:48 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:40:48 +0000
Message-ID: <95a3d1f9-5a75-4f7c-a0fe-40c3d9047b83@intel.com>
Date: Fri, 4 Dec 2026 11:40:45 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/5][pull request] Intel Wired LAN Driver Updates
 2026-11-25 (ice)
To: <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <willemb@google.com>,
	<netdev@vger.kernel.org>
CC: <przemyslaw.kitszel@intel.com>, <aaron.ma@canonical.com>,
	<maciej.machnikowski@intel.com>, <grzegorz.nitka@intel.com>,
	<jacob.e.keller@intel.com>
References: <20261125224428.4126195-1-anthony.l.nguyen@intel.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261125224428.4126195-1-anthony.l.nguyen@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0325.namprd03.prod.outlook.com
 (2603:10b6:303:dd::30) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|SA3PR11MB467332:EE_
X-MS-Office365-Filtering-Correlation-Id: dfab4ed3-eacb-42f2-fe1a-08df523e7ee4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022075727099003;
X-Microsoft-Antispam-Message-Info: 0ekbOlOFYM2X4SPweApki2aNDeTWw4RSbzmWBRwZK0uziplTXHPkA7zwo6FyAnThTmJ5yUE+ekw1lOJV/paBacm0cHEUAqAAnmVB56aQq4v37bP+ifHUgMDhByTUF1j23TAWFlqlvggixvlIf5j6A9wNYzjtg0I9GVCt/4eiJWYxAqdAhtUg5HWliOVf6TUiAwZapzaACC0LfjuG7XszIubipDxYTa1vC3S6gn+vDvJP8URVn6U9TGeMqab7Hm13H48/2X4SjlnKb23C5/zTaV6TwIZGnt5eBSEHncilaAAoKwx8mqneIIKli33w64sDs7r4G7iGx0tU2it5W68u72UXibH+6WmC7Cndm9XtQ5ZaUtS5P3A0hEs4ILdM2eSSyQNTEMSLUOgs965Jeda37uc248U543nW1RkGg+OjOmAHrvuPOC4ALnLdxHKsxEES1PG9xAFRPJiBGPUAZzDATvaETU5xAHVOrzZ4oI+oaX9OhEzTrZqQWiUZKsM9XhixxFmuuwslvIrlqIdvAa5GsB8JemJQl+1NQGLkWKn9wibNrRY7a+i5zSsASw/CbTG/uhM9Hk67RAVpiGqPw1JtUTmRP9+XACbmtr/edHfbUGouwDCWa+E9jMK8XEcETh1QlgBr5729wefIraWaLMetQi/ZoxTgF+Te56h+ayiagCA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NWQ3dnVRSGlaZjViVUhOb2JaYkpXcXBpNzdMT3lKM2RmbTNLZTU5TXpUSWwr?=
 =?utf-8?B?dHNteU9YY3IyYzhVWGFMK0ZKL2ZqWVVBY1VORTNFUmlzSUU0alFFZ28xbmtC?=
 =?utf-8?B?bFp4NTh3dzgvRGlXY3Nsem1CNHRESjkzNkdpT0M5SCtWVE5Sdi9ndHJxZkxq?=
 =?utf-8?B?MXdua2ZaOTAyTjFsQm1Nd2U1WkkrODBSSm5hK0JsSy9mcW9ieEJ2ckFOZkQ4?=
 =?utf-8?B?WWcwRVdTeDdMSUM0b2dyaFVOYXBmcUVLT1o3dmp0bjk1Mzc3dEZWNGxZSVN0?=
 =?utf-8?B?bTk4UHJZRFpIVm0vMlZncVZRR2hEQ01Ub2ZMb29LeGZ6T01BalMxei9xR1Ri?=
 =?utf-8?B?SDI2cUhYRi9YTTltRm9kMzBwd2xLb1huSDIrbEN6VDU2Z2t1YkltaEJnTU9y?=
 =?utf-8?B?RjJGNndnV2pJREg2TkhZMlJSaUlGUmFKdHZzQUlQLzg0VFhkM2dsTnN4aDZz?=
 =?utf-8?B?THNnOUsxK1ExVHFEamdrQTM1aGZ4dnFncHNKd2tKZ2xweENzU3dYQWpPMmpp?=
 =?utf-8?B?eXlNY1FDeDVpaElFeWRINVFBcEtJVXJIMVcxQzVNKzlPRTZEZmlES1NXT1U2?=
 =?utf-8?B?STRreU1abzVubVluWTA3dEJHQ0JLYW1IajEwbnFjRkxrcGtWaGF4Y0VRMDNN?=
 =?utf-8?B?dlVlaTJteHE5ZjNpL0o5TVlyL1VlTzFXMEFQdGIvRWdJR0IrV0R0eVBhUElZ?=
 =?utf-8?B?d21hc2pET1Rmd3I5bjRjeW5pOXFUVmxzS1FxOFExb0NiV0Y4KzdTVjFOTkFp?=
 =?utf-8?B?ME5pdGZnU21kMDI5QWJ3eThwTkMwRy9BYkFGNEFBMG11cnFJZXRKNTF5QUFa?=
 =?utf-8?B?UlpNYkhKY1ljRTZiSnRVc0ZlVFM2VUlXaytUZnVlSmNoaW5CeEptTVhpNDlS?=
 =?utf-8?B?ekQ2SWcxTjkzT2Rxbm1jYWhneHczSlZ5T3VOaTJmRDVvQWhGRGFIUXMydE51?=
 =?utf-8?B?anBUQlVHZUsvQmQvaDNsSWQzeVl3bHlDSG5tTGtWSFVQdTlPOFgvOG1ValNt?=
 =?utf-8?B?d2d4VEhULzVsaDR3WSs5anRTS3MzSlhQanRGeUFUTUFBUCtDTXZxWnd0MGc4?=
 =?utf-8?B?Z1gzMjNUTTlGcFh0ZVpSMk9tZ1lBcFZObk13UkRTcWNWbXlPUW5zTGh1TzA0?=
 =?utf-8?B?S0xzd2pMcVVCamQ5ZzhXK1MrNE9uODUzSWFuTTVMZU5xUG5aQ0c1a2tJZ0Nt?=
 =?utf-8?B?QjluSDNLdFNicXhCazhRZUwrajJEVmVVUDRoeGN6QzJCZDJ5a3BUSXltVFA3?=
 =?utf-8?B?bEZSVlpRVU1hZHZYb0FXeVFtL2k0TCsyVG5CREYxY0FYbmZkeGJORlg2d3lQ?=
 =?utf-8?B?TXM3ZCtPTkV2ZHp6dEszMFE0MHA5RHl5czJVZjhuc1M0YjBrclFzL3JMbk4x?=
 =?utf-8?B?aUhEWi9lTXNycjBRV0g4VUhVOXlVOXM4OEMwc3lDYzdYOEYrR0ZsZ09mVjJ6?=
 =?utf-8?B?VHVpQ0xxSEpIdDVXMXBTTDJZVEJvcGt6dy9NOVdLYmNFVlEveXNLUVozRjMr?=
 =?utf-8?B?ZGNpRWlzandkWFhqeE4rY0JLRFplMG5SS0NxK3Z2UFlkY3p1Wkd4TktYRjFM?=
 =?utf-8?B?cUYvaVp2RGZxSmJLV1BiNURxVFFXbGdydzhBZThLWTdyQjRMRGJweFg5OFA3?=
 =?utf-8?B?Rm95dDU4OXJuRHU4SXUxdUVvKzVWQU9KaUV0V21XaFlOZGJtMnJPRCtpVzB1?=
 =?utf-8?B?RTczd21CRngyVFRRK2ZkSUI0Y3pXYjdMemZvWmozVVVtOVhEZHJhejJyKzAy?=
 =?utf-8?B?aWFQSlVMcUdrQ2RkbGRVMjZxQ08yMUd5Uit5ZzhBZXI0RzhERm81c1BNYmVk?=
 =?utf-8?B?dmM1MXdrMVVQcm5ndzRqb0UxK0RDUEJ3ZjMxREVQU3dubFFYclVoZG1vQUUx?=
 =?utf-8?B?cXNxVWhKcEJLUHNHV2kvcnZvaXBrWGJ5N095Q2locmVtNU5kY25vdHM0MlFH?=
 =?utf-8?B?ajZkb3A0dEZBbXIxTXBJcHpHUmVpZDEyZ21kL3B5SytXSlZFYUFiM1QxZGtT?=
 =?utf-8?B?QzhFM0s1Ykt3Z1BMekRSWTh3bDlNSE5TenhGSEI1eHVQK2RkS2VmbDBVRmhP?=
 =?utf-8?B?ZXd5NmJLOUFLdTJtRGc1SVo2cTg0RzN4aXNxdFBZakp0TThJQXE1OTYvOThP?=
 =?utf-8?B?QTkrT2I5NmhyWFprWHAwNmZsQ3lVcmdYTkpHT3lCQ1ViMG1NVFFZc0FPdmFx?=
 =?utf-8?B?RXozR1ovY09CL1NSbHVLQlJKQW02UWQraUc1WlAyQU0rZ3JQVEV4QVNpaDZO?=
 =?utf-8?B?bkJrVUJ1TWNoNWZLWVN6THV2ckp2T2FvZ0xwajZ6bHlKWERHaEtlR2FyUVMr?=
 =?utf-8?B?VkN2ZFJ1SHM2TlRwMDNtbkxxWWczNlc0akJXZEdnRmhnV2ZVL0VTalcwQjlO?=
 =?utf-8?Q?ETWfZv0DQ1vj10hs=3D?=
X-Exchange-RoutingPolicyChecked: cnfhCEY0hYvwo5xAgSm/dNiTHddQ3AcZhvWuM9vatI84qKz0yf6nESJ+mGwKj4zVEUjhp8YmOt82Wx/bx3VNedqIJclpmewWsocxxKkqNlNgxT9T1P8xopKjoiK2AfV5Vv6W3SCukrpB3RVdBeVqQmt2VbaHNH9bQp0YMRoFiSycpSAMX6Syq22jmUM6gPiUfV0uy4XfiKCUNjFWIQoldQY112Em5sfOYP+H7NTcy3JjchLCGL6QvwhZpZs5ppsFSCkO7oyer+io+yfOPIKq1sZmuVxkC6dDZyQ5NMP+sCE34Gkvxt0Y3QaG/IFEB7hPAcX/aW9RSVPdIcW+U2G2HA==
X-MS-Exchange-CrossTenant-Network-Message-Id: dfab4ed3-eacb-42f2-fe1a-08df523e7ee4
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:40:48.2077
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fxtnwNrBLkSFIsuG7vprpC/W3aVm6oXiDXFZyXU5CHn/L1dm7hLQOLF8DgGEjv4CObwZ/OGy3HDUXdH+3NqmDMO0emPEPcegnxXWcufjjRs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB467332
X-OriginatorOrg: intel.com



On 11/25/2026 2:44 PM, Tony Nguyen wrote:
> Aaron Ma fixes issues around reset; serializing PF rebuilds and clearing
> Flow Director handles to prevent stale references.
> 
> Maciek Machnikowski stops E825 PHY/PHC clock drift by holding the PTP
> semaphore throughout PHY timer startup; protecting shared register
> access from concurrent clock adjustments.
> 
> Grzegorz Nitka removes redundant PTP command programming to prevent
> potential races with other PTP operations.
> 
> Jake Keller fixes E830 ETF timestamp calculation by converting the full
> ktime value to nanoseconds to scheduled transmit times match the packet
> timestamps.
> ---
> Note:
> This will have merge conflicts with net-next.
> 
> Resolution is:
> diff --cc drivers/net/ethernet/intel/ice/ice_adapter.c
> index 8cb61f145d27,01b6d3f751ed..a4261568c8d5
> --- a/drivers/net/ethernet/intel/ice/ice_adapter.c
> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
> @@@ -49,6 -73,8 +49,7 @@@ static int ice_adapter_init(void *priv
>          for (int i = 0; i < ARRAY_SIZE(adapter->cpi_phy_lock); i++)
>                  mutex_init(&adapter->cpi_phy_lock[i]);
>          mutex_init(&adapter->cgu_synce_lock);
> +       mutex_init(&adapter->rebuild_lock);
>   -      refcount_set(&adapter->refcount, 1);
> 
>          spin_lock_init(&adapter->ports.lock);
>          INIT_LIST_HEAD(&adapter->ports.list);
I think this may have thrown off Patchwork; I did a changes-requested on 
the series and it's reflected in the patches but not this cover. Adding 
it here to, hopefully, get the status reflected here too.

Thanks,
Tony

pw-bot: cr
