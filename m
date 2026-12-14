Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258708;
	b=iJlljW6TBOjcxmn+kfsNNVt5Dd+Z8KPNiHQO/25XcCAATptgpNfB61UFpKa8/2ShGdZQ
	 JxRr2tj9fRP62gEgowP3zV/AdhEQlV9XP88593bM6JrIt0EaGUIf7T0t1PFB/xXWjaF91
	 PSFsnqw5PboxiPPt869uYfNiwBJUzQOAOcmau5d4/9tlxY4FV3Gbq1gel4cdJFxt8XZtO
	 BNz6qLs4W2GRh5JDsqsPvAnKwJoWD27TT/ISI1DmNCpXhJR+bouemiJ8ECe2f6lv0ABts
	 CZQ6ldrePQhhGjsyXSCazg8MvZ34nlAOxsc6LAUFRyVlBtB/fmQJ8vUvw6gYJ8bbvyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258708;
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
	bh=+b7szIYXGN6a5TiGE/HzpX5ox6yq2KuWQdJFHCM6wHc=;
	b=IKeIxxU9mp0Uzg1+trJ6Ntq5zrLk2Tqx5FgFkqoEpjMOfzi5Q0epyLs05vwsCGHGu8Zl
	 pWgajtvfVtqhPALBUzD6cZyYbPxj0wDGGsMtqPpCqbaah09wy0hlppRJLxX0148ylDJqY
	 c5MaS8nWCmnJh3Be9MjI3p0LmJt+yqZq/qx33/tFLyII1vR1K9xfzsVVgQlVu33wU91rk
	 VWpp7BcWOhLkRLWXB2Ma/e0G3tzFm8PNqrmRy4RskmqWE7Co+WD66c9aY+2E1koQfQ1la
	 ZszgS7z+avUrwwb3zd8XZMuoBVYkfQhisK85Z/VhhTEs1MZU0xEJvEsN7Qrvrvc8iEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mzlTddLf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3BB606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB3BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mzlTddLf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797258708; x=1828794708;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=fwYCWkkxOZwIhIPw9U003o0YL4Qbjo8m7iG771rxtTw=;
  b=mzlTddLfDI5vJnLV5yftImkT1/mo17OTeRbuSO75ljsfcau+wS2AM6aN
   A5fG06IHpfywSB3vQhNne3HMc42eLPc+nbBR9KQNgruZ1drREwwKd+VCS
   8ljlaYSLKg6NRpi2x61vex6wJyqi3UdRZUfSztqpaSSOoWT3YDKk3O/gB
   l8rCDY8SfI5MoVD7Q5dJY0BRIYgYHID5bx/4mJr9h9Y+NnR4gGe+jkCG/
   riz5DRSzfQaaaBrtnHBfSrsWpq+4MNu+0sQnS5g++MaoZNl4V0hOhPFy8
   eVipUMz9LmpMmUIQCHbEGavzU0QlGP/zFoZQwHTurHqBClU8SswZ9R/iB
   g==;
X-CSE-ConnectionGUID: ZZIpXd47ScKGbUDQSusY9Q==
X-CSE-MsgGUID: cJzF4m/lQ5SpNqD0mUqMaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1041356"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="1041356"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:31:47 -0800
X-CSE-ConnectionGUID: B0nm6BEvSt28afDSF3Xnqw==
X-CSE-MsgGUID: w/5DJid/TxWinTStTXkAog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16684082"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:31:47 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:31:46 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:31:45 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.56) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:31:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wRIRGRwdMk5/6zgi+yC6A7TDF0QNcgOaykTcGs41UCViYLkk+jbgVgvIymj64Eb5EdhrCUBhIfqY2ZgQv32Xx7Ozjbl3vtLWgXzTzvsZ7EJAFVWwoRCKIH5oYSOS0Pbk3sqE0RuhZXaSCaawXcUVFVpeQhb8V4j677TxaNH7IZTrseOUqAQnM8y+cIDGhQ6V3OCJWLCL1MYII0uv3hB1HTlHYwK04zQE/genMCmgWfBuCKrHKN/gv/aPchhSaepOvDcDxicX0B9KijYh4/q8IChIdy4P/zzL7SYgfz9hRi7Bu94FgrZytC5scZOhUk+t/FpjkDAT+zSYRhEpsk8tCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+b7szIYXGN6a5TiGE/HzpX5ox6yq2KuWQdJFHCM6wHc=;
 b=OXvnR+TPUoBR2SZvTbMeFwJFbuS5Hz9FG3BkFtHiPdQqTA8Sl0lK/VRCcfBNXaflddi4gBj1390HuaNU+mGqpIF085r8QopV9eQJEAci/kyuIXJKfjO9Qpc0vJrimkJRQRrFqLwtKtzduCRLDF2eLcEFHpA26eqNyvcU+gCm5ZTvBhZs+ghDjMLL8W9rHxtRRiCGFkuaxwPnrIOSUNYm5xhp/3H7/WX2YXlvTgEq2SDxxlYkjR1ycW2d2sX8Zo8wAOMBxKACAhicp5cfw12yvsTYBlHYm3Ldx14rdVfK4nsgCNB1ofnYdm9iYBfMvNt/WRkmMXkGCroPRMb5lZGDyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by SN7PR11MB7420.namprd11.prod.outlook.com (2603:10b6:806:328::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 14:31:41 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:31:41 +0000
Message-ID: <0a59ba91-c4a3-45f1-9808-6cd5d0aa5d8a@intel.com>
Date: Mon, 14 Dec 2026 15:39:57 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v8 07/15] iavf: extend iavf_configure_queues() to
 support more queues
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <anthony.l.nguyen@intel.com>,
	<aleksandr.loktionov@intel.com>, <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>,
	<jiri@resnulli.us>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>,
	<jedrzej.jagielski@intel.com>, <anzaki@gmail.com>, <brett.creeley@amd.com>,
	<poros@redhat.com>, <donald.hunter@gmail.com>, <cratiu@nvidia.com>
References: <20261211215053.87951-8-przemyslaw.kitszel@intel.com>
 <179712486216.3136.3004147401794540480@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179712486216.3136.3004147401794540480@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::12) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|SN7PR11MB7420:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ca98975-7e56-4a07-8b3d-08df59eef802
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|5023799004|11063799006|6133799003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: mEbuNNCeY8r177y1WiIbM7xl9g4/dKaeVkqOSA2jZmj4m9rI6OVxT3bSIH3Cp4aHTadchOWtRB6nFYbwh5WPagCSyDfbTC2OKjNOkdeShAp6Q4ojix6JBcS8kr72DljMYdBCc2ZVyk+3RRO0fxK0240oK54M6fSOeIDpoweKA6ybHkZSDQ/gkNl/DB8STCLOdo3/vbVvMp/xdwcV18WQZzBNz77FGbtRupEVp1T1Z9oFbPHEYeQeXpZjdurrdGKqINGAMlpOnvCxSr+oa7MWx5iGVLadsbLpzrIrfr/K1LrIKzNjfogAn22WiuNKPdTpzqxQg9xz3jHgGdMTAEYNqrLrI4zUrY2W/w+v5js6O6ts0H5pSbiyrWgFq4hlTBVP1F96cjKHhoH24R/h2GYBOU2n6cCcC65mWEJeUKOJN+8kqt7j+6a+hABM3TEz4eIaWb6DfyWRsgGQ2bnzrijOaX90Z2zDevLRVLmj9nBlnMoJYQCuCQPeaZDhYfaz0TEH+lS7WwohTbsPriSedoDvZgC6uZ+urkqafsp/d04/z1kgmEXRRQ4C6fsfhByGH30sZeGyjyLAt15BgC2+54IoeTs0F9lD5S/6oWDXYOaoAXvam4AvZDmc5u1lzZsR0TFpdeclCk1nSCd+l77HW/360DN9AW6xOfTGHju+j3RHcL8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(5023799004)(11063799006)(6133799003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RWFmUFpyRllaNzRQTHdGYmJsM2l2TlNhbmFiSVVRWUhIYm5BVWNkdjU3TWVN?=
 =?utf-8?B?bDFuaU41R1NKNkZwN2N6NzhQaVd6ejh0dUJaNXQ0ekEwNmFqSHl1WXBLZlFX?=
 =?utf-8?B?Q2ZLWGJUT29FVmwrZzZsb2pDOEYzUmpGaVFkNTQxTWYwUFloRFY1ekZobThG?=
 =?utf-8?B?Y1lCWDhNRDI3SFBDaEhYNklrL2hXNmhkdmtxV0pFdHFGYmRDdkpmQUhxR0dQ?=
 =?utf-8?B?YTF1bW1wNXhSbk4welhNWWR2cGNVakd2Y1BoWjdXeThzS0RudThKemFBcFFq?=
 =?utf-8?B?NjMvd1V6UjVGZXlJTHRxUlA5WG1BZGtLZy9kU0dOUGROSGFIYUVKUk5hcnJY?=
 =?utf-8?B?VnA0L0xoNHhLZE1jYW5JZVQ3Zy9sQ1JtdWpQVENUS2xxVjhZME51N3dhbllr?=
 =?utf-8?B?eTZZcGR2bHR1dGo0QnI4K2ZiVnk0cjMxT0lCbXhwUjR0Y3kwbVhQWXBuak9s?=
 =?utf-8?B?ZE4rR2F0OHQzYStxRXhDSWtSWEZPRDF1TXN1Q29zT3I0NkhlT2wvZXhlRkxD?=
 =?utf-8?B?TmNkcERienRwK3BJeThkeUdjb0dIMGV2Z054bmxQb05nUGlaV1RFL1VLKzV3?=
 =?utf-8?B?Z093N3NwVkNNTEp6N3c3WVk0Q0hhbE15c0k3UDIxeVVpeHpHd2h6SWhwN29p?=
 =?utf-8?B?MmRYYUFEUmpWYyt1bk1HamRlL2l4MWl1ekVyK2VhaFNwdlpzZ2puemUzanlI?=
 =?utf-8?B?U2ZKZm1ONkN5VkVYUVc5V043V3NzbzdjcEpTNHNMd1dNMkRGNnhRSkRLaGZJ?=
 =?utf-8?B?Q3Y2dzZaTzlIcnBKV2h1a091Vm9nczdFQ05aNkg5WDZiN1l0Q1JKV3ZRaE81?=
 =?utf-8?B?RncwYTcyRUFqb0pYTEF6T3BraGtNQ1JFeGQ0aEdXb3QzcEVKdDRNa1lSekto?=
 =?utf-8?B?RHIrVWh6VGNXTDlrZkVqSmJ4VHcwRkVHOXZQbUpia1BCTEhGbzh0UlRnT3pL?=
 =?utf-8?B?ci9rbXFoZU13a0xLUjdCTmZsbjZjK1dlMkhUQ3U0YjJld25Hemt0cjJmSWZr?=
 =?utf-8?B?S1NNVjd1VjBNU3B0VHc5TEJEdVg0cTcrKzBPNzNGdTBXbHdTMTkwRzB5ZFhv?=
 =?utf-8?B?SFdGOWFqVmxjc1E1TzM4V3E1M3R1WGtwNzVLckJ0SDVBOHFpZkd2VTNaU0Fw?=
 =?utf-8?B?RnlRK3JqZGVrQkNCdHlJSU9jV2RZZFl2NW15ZUNwS05iM0dDSzJBdVNQRFh0?=
 =?utf-8?B?Uy9JRERjYVh4VXhiL2VMcFdleENtM1cyOUdrSUtNbHBOb0xIbE54WnRPNXdp?=
 =?utf-8?B?YlFpVk52Z3Z4QXRxRERYZmdUaEttOFJLYVhFUmlyY1YrVFlLTDZnSk1UWU1N?=
 =?utf-8?B?OWllTmJtZUdTZ1JpYW9WVTUwa0FpZVN3UjNPeW1ZSU9zMkJLZC8yV1pnYlpP?=
 =?utf-8?B?MEJSeTI1dE1ON3VacmNuL1NOeStLamFEckpxN2VTcVBhRWFvTVk4SEMwVVFO?=
 =?utf-8?B?cGg0UFptK2hBcmxqRDlRYm5mTTExaVRSSWJ2RTVsYzJTZDdLaUJVelFJM25r?=
 =?utf-8?B?TWJrYTFVVVdOTzFwTXpDRXYvYWF6VnZ0OUp6SnRVcGV3V210dzYwbVRpQU11?=
 =?utf-8?B?WkF3K0VFR0g1Z3RrUDNrS0VjclRaamhmRDQwY3J2ZTd0UWd4eVNyb0VNS0x5?=
 =?utf-8?B?VzZ6bmFzaVhJRlpCLzU0VWk2aSszTjl4V0gzVE9ZL1hpT3hVY1Y4aVdwc2JT?=
 =?utf-8?B?MEdIaHBtUkpvVkNHYlRNU01JMXpnaDNwT2h0WlQ5V1kvWTdIWjhFekRwZE5q?=
 =?utf-8?B?RUJ2aDRScVRFWTd3UEpmb1NBSTFaVG11NnRSUEcyRWQvcEkvaFRUdC9UWDZr?=
 =?utf-8?B?STM3ekd6d2RoVXg3TWI3NTBURmFQYkVWTUE5TXl6M21ieXo2eDE4NktzOU9E?=
 =?utf-8?B?d1dOM2RQcVlJMmtUK1BJbGFsQ0lxbm84ZG1sYXZ4Wm5PZE9MZkRUcm45Y2RV?=
 =?utf-8?B?L0VBRTZqTnA5cU9vWktSSklUeEFDNEN4L1hCTUVCazl3VG5QamJXVy9Mck9C?=
 =?utf-8?B?TE1PQVcrR1kxenEvRXJWSVJnVktsNThWM2I3ck9WMzFzZ3duOVB0QlNBOFFF?=
 =?utf-8?B?ekErVENVakRhWGZiVlA2Z2poM0x0SzhWTERSKzNFVkczdnpobmNyQkhPV2Ft?=
 =?utf-8?B?Nm5HV2gxVXVaOXZ1bXlhd1hVekc0UmthcERGZ2tFOGdCYnZNMDFQUSt4eHhL?=
 =?utf-8?B?SHNLQTVWRnJQQ0s1L2M0dnV5SEZkNzlWU0paOUJiVWt1Nm9WbGFIQWd1SVlY?=
 =?utf-8?B?c09FSG11aHl1U3cwSEJFaXF5NTdoTEhmbG44MVVieGZOT3JPajU0SEVxaVZm?=
 =?utf-8?B?ZkxjZ2N4bWJlcU9HT09RUGRWVWNCV2I4bFpObjZ3NVhFdjRQaVo0M0FreUZi?=
 =?utf-8?Q?9DrUNeFAYfwKfoeM=3D?=
X-Exchange-RoutingPolicyChecked: kLm9LVi9n3QsxZoTYLSujb7La5BP4xsATMUor5DYEr1RWzBYHjWz+P0UxjXzdxSuTsgu+jD3si2S2x62F+5O31bCpWDG9fXfkNudGzZv1QadEZ9BSNp5KG8ObU5OyB6Clb/h1R1gJBiVk6/vwOojJEstr0nHoQtfrtMX61zTYAYcLKOcMKuiJnA7hPcaur0QTTBxfCGRnBdHDoTDuvN8vWdC88PFWoFD1ZboO/S/gyUzZtqWRlmg8vrjxCtnxppJPaLlGxKwGudwzbZVdHIQgEX8ld3usDBDH/NIPT2yg9eLXq7iylyTpR1xQUf37QPP4M3eWHpsCJ7UaFJnqvWc9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ca98975-7e56-4a07-8b3d-08df59eef802
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:31:41.0733
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ImBPti+UpsFmrCIyD8TnyDg0IzYM7idW0RtYEbpeALtYqqA8k2Gp6vMtCUl9nWngNwgmY4M6qDI9Yhk4II+8z1z+RsZvCK10XwKxKvh9LYA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7420
X-OriginatorOrg: intel.com

summary: please, ignore

On 12/13/26 2:21 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The new `VIRTCHNL_OP_CONFIG_VSI_QUEUES` NACK case in
>    `iavf_virtchnl_completion()`…
> 

pre existing issue, prior to the series NACK from PF was only logged,
now at least user would be more likely to see that there are no queues

recovery in both (prior and w/series) cases is the same - a reset

> [Severity: Medium]
> Can this leave the VF in __IAVF_RUNNING with no enabled queues and nothing
> scheduled to recover it?
> 
> By the time any CONFIG_VSI_QUEUES reply arrives, iavf_open() or
> iavf_reset_task() has already called iavf_configure() and then
> iavf_up_complete():
> 
> iavf_up_complete() {
> 	iavf_change_state(adapter, __IAVF_RUNNING);
> 	...
> 	iavf_napi_enable_all(adapter);
> 
> 	iavf_schedule_aq_request(adapter, IAVF_FLAG_AQ_ENABLE_QUEUES);
> }
> 
> iavf_process_aq_command() handles CONFIGURE_QUEUES before ENABLE_QUEUES, so
> ENABLE_QUEUES is still pending when the NACK arrives. This new case drops
> it. It does not schedule a reset, send DISABLE_QUEUES, or set
> IAVF_FLAG_QUEUES_DISABLED.
> 
> What happens to chunks the PF has already accepted? Suppose chunk 0
> (queues 0..61) is ACKed and chunk 1 is NACKed. On ice, ice_vc_cfg_qs_msg()
> has already programmed the chunk 0 TX and RX queues with the VF's DMA ring
> addresses. Its rollback only walks the failing message:
> 
> ice_vc_cfg_qs_msg() {
>      ...
> error_param:
> 	/* disable whatever we can */
> 	for (; last_valid >= 0; last_valid--) {
> 		q_idx = qci->qpair[last_valid].rxq.queue_id;
>      ...
> }
> 
> So those earlier queues stay programmed on the PF side.
> 
> On ice, the PF sends its link-state notification right after it handles
> ENABLE_QUEUES. Without that message, carrier stays off on the iavf_open()
> path and nothing triggers a reset. The interface stays admin-up with no
> datapath, and the only trace is the "Failed to configure queues" message.
> 
> If the physical link changes later, the LINK_CHANGE handler only suppresses
> link-up when the state is not __IAVF_RUNNING or IAVF_FLAG_QUEUES_DISABLED
> is set:
> 
> 	if (adapter->state != __IAVF_RUNNING)
> 		break;
> 	...
> 	if (adapter->flags &
> 	    IAVF_FLAG_QUEUES_DISABLED)
> 		break;
> 
> Neither condition holds here. The handler therefore calls
> netif_tx_start_all_queues() and netif_carrier_on() over queues that were
> never enabled.
> 
> Would only a TX timeout then force a reset, which could hit the same NACK
> again? Should this path schedule a reset, or mark the queues disabled and
> undo the accepted chunks, rather than only clearing the flags?
> 
> The commit message only says:
> 
>      Stop sending on a PF NACK.
> 
> Dropping the already scheduled ENABLE_QUEUES is mentioned only in the v8
> changelog below the --- line. It also changes behavior for the
> single-message case. Could the commit message describe this?
> 
> The partially applied multi-chunk state needs more than 62 queues per VF.
> That becomes possible later in the series, in "ice: support up to 256 VF
> queues", and this handler is still unchanged there.
> 

