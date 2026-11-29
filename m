Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795983410;
	b=pngaM4YSnsh2O9asL7xr64Ru+fKw3YI5PKjzty4+f6dR3hnw/A0OxDUoVOf7g5NK9dJ7
	 EC/Rfj/biSImBMTo3fwOiLX8pE++foXUy4TG/1hl7Wco2lpbQZ9pVrUlzF6BUF1PGaK+e
	 NIzpdoBvWVKkLUs1e9nhqdkkVpa1ChdSoSm0gBa1R0K01uH+14tadsuJeJEHwblu1cU2n
	 +0GCB4cE3Ubjpc9BuyRP6aW3PnIfpCR7F4ujPN2nVztPCA+t9tH/q9QJcYL6Y8tL+eFo9
	 Ya07fV97irraJIl3jpOdaE7+Z9lfdZRaPmV/OYmaykqifzI8iJ60Z0WJ4HwysHPXm1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983410;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=aoZTd1huc6kTje4gcD3k95D/PO1xQ9lTDYB7fe8mC4g=;
	b=Jd0z6fK0CwDW/Dj544tpDRnw4A7zz0ksMuvvoUnVbqVeRorw3v6UAE2ieAQbYH3F/VXO
	 6nm05P0Q1lYFYlPUU/vVwfd3R1e+IVM9PsRIi9yLXSmZKd+vpH/BYHxY5h6omnRFTln2O
	 hf9yF8g/MkJnSiPmbHVCRush8cU75bmU96x64LDBuwVx0DuNlAXR0GbVmrUjOXIDZvUxX
	 TqQ3d3bUFSWIOuhdkSJDQFQuzPMmHj2gXgiJr9ItBz+n6iP0J6E1IGqg3mxMTAbdo88Ve
	 RqdAxn63gFGjomaNWi5uS1l7H0zlTQw+MzxsN/2uMdl6zFO9FrEIy7kjrJ1w2c06lGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CbRelE2T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1C3606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 20:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1C3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CbRelE2T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795983411; x=1827519411;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=VMYxFgM6cJcAMVCJkdNpbSB6MPq/y0T0gyWT72sMdMY=;
  b=CbRelE2TVT82znC4732ho48rlYgWbGeS3rc48lwAZLYNa7yVFGN6uamO
   cPjknniIzjCEW/ezUg+y6Nb3l/Fnewza7n6O3JiAHolbM868cbzrHpgIv
   64f2F8asS6pHnO4ht55oIh6I/Iptba+PDXwp73Ez5i4MMNA5izbHIZu0t
   hhT8gB6Eaxny7GlLL/ETEUi9Y5y7A1maJ2tEj0lHk2VUG8Gtx894+LFmR
   86mKCY+oqJKy6ItcQxx42VSYY84ae4TU9XT+IsgALRh4Txf05T04a+df/
   ojhzRMbOXmlCD5qdg1I6vkAfwUFG8y9JVrTQW5M7XCwfLTSlRViOpS442
   A==;
X-CSE-ConnectionGUID: 8wnnxZzaRBKf2mu5TWISiQ==
X-CSE-MsgGUID: mZPtMbudQ8iBAmAwGnNk1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4713736"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4713736"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 12:16:50 -0800
X-CSE-ConnectionGUID: eFrmXesUSs2c5H7slHDXtw==
X-CSE-MsgGUID: nmGbFKe2RJ6GMT6xXExI4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="14460111"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 12:16:50 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 12:16:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 12:16:49 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.25) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 12:16:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KwwYsKJ/nyBmFYkZrHNNLW/Tw+IVrkkam3UWWsGAHrRZOdzYlTQC27S6UCatBgI7KbY7Px3APIOsu2D4peCkq+7wxwwgWdALtnvcGqCdBDpMMBGGXZfxUFKFhBLlR1r8GBEvTynkbTMwRmao5RJg/7hpnjY+y+4AGnffS2qEytvuo7dN9MFyCzXCqARSz1RzhiodiI28vl/ksOQfQQXo2/kvQ6C2/alB1roxIuBP7Yn5saSE7+TPv5FQc2Sm5Q9Q8g/o0PBpE79wi0Hcp4LZOPnZtAtxTjdMzZzJzz5w+jBBvRCFCGcOmvp2on3v/y1b8bzbyH8g+lyguiyxkB6vwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aoZTd1huc6kTje4gcD3k95D/PO1xQ9lTDYB7fe8mC4g=;
 b=FeR4U+XGSq/+3porW4K+mQ1I8Bn2rmRILnNU3zLLV/NIzqeJ6Jco0RgMQqM9hP1ZDGwRqt24iyNgvgynqHEQ/AaUI+KUeXLZehC11rXQRctF4tErnhtVdEvS7fjbAZo9dVTObjCReAAmIvmiBjYAguzsVOFqWp7xm5WQ+719XnYwGisZm+TDchMX1zhA990154gtfE/MHIseAK4MOAOU2SqiSvQrZeakC+gqTYj+jlkX8l1ghGYf0d4OvMVCodDZpur+HgLbKEE5RRrqjoM79GvwmYoCa3tvBJV+Q0cuksS32XX1YuyC9yuMOjwiTUE2mqlxKjXUoTqrWeq84RTOmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by DS7PR11MB6104.namprd11.prod.outlook.com (2603:10b6:8:9f::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Sun, 29 Nov 2026 20:16:44 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 20:16:43 +0000
Message-ID: <02c25973-0749-41e9-89c9-4de1811fa347@intel.com>
Date: Sun, 29 Nov 2026 22:16:39 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v3] e1000e: work around TSO erratum that corrupts
 data and hangs Tx
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, Andre Brait
	<andrebrait@gmail.com>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, "g.goller@proxmox.com"
	<g.goller@proxmox.com>, "david.laight.linux@gmail.com"
	<david.laight.linux@gmail.com>
References: <20261024004630.24579-1-andrebrait@gmail.com>
 <CH3PR11MB566895692EE1994E1DB3ADD72AE5612@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <CH3PR11MB566895692EE1994E1DB3ADD72AE5612@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0016.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::18) To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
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
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|DS7PR11MB6104:EE_
X-MS-Office365-Filtering-Correlation-Id: a51b6382-49bb-4ba7-0f38-08df4e55afc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021135927099003|261021121427099003|261022075727099003|261022105027099003|261022113327099003|261009223027099003|18002099003|22082099003|4143699003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: f8wRLBBnQL+vZBDDCLXe1jX416rRcAnPlWY65q2c8izDbEcLSVXRCCnsvjDVtIILQfnuxX8PglfY/rcJPes+O3xWh70L8QUaSZlFbRjXDm5d7sEjvPMqsvLkLKEdDefEIiJ7bJn5sVrYg+qB0sXRBP+Kkin5vs/oCm+aug9YdgUeGKhWJT3PBknIF2t9YCOjgLOnexzcWcvWmlWmvfeHNhQZuwoDspyxXWFTub2lv8k8C+RgG5DwD5jkp70ua9JhLDXjabLN8Qn/qwfvWVJO7st6LllB6C58HmOc4eQN3R97HQYjRy2v6m9YTXdErolDdoK4S9HQULIAw1GtKaeu5J8A97ykuCJgYnEkVJqo5pX5cAcd03DXHE8ggRznupGqdo1bcPwhFWbilkqB1GJ/sD84+gUoo8ECh3IkrniPf95eVkmfGY1tg3o5jQnXeWBsLztjw5VqR+vhkx2Vl/XjlXWryudg5V58mYaFFN0+9vg/vlzfoKhiXo1gsPCV3Z0Y4yQzQMGSosFpBkbeC5ww5DwRL46IuONV5+EcrpFBW2BGbS0N9sOko1INjnfEOa07NVahqbCTSxXCjTVpbZ69z4OKyyF2CL9MH2xKbvRgWjMZUuGJu52jXC6y+3cHPhpA
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR11MB4645.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021135927099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022113327099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eWJvemFSMzYxN3BFa0pGRk1sUTA2U1BsVkhILzNrdkYrM3ZCaHJyNEptRmtw?=
 =?utf-8?B?U0tCbWdUZEh5dnoxd1Z4R0E2UmhiUDhvVUU4MHliK3NnaWtaYkNhUktVd2Mx?=
 =?utf-8?B?R1RSOG90VkZCZnhYS0t1Nmo0aEx3aUYvaTZBUVZ2bDVRenpJNU8zNUxpdnZu?=
 =?utf-8?B?c1RJS21nU1kyRFB3QWVWNUw1b3FUeUJFVkpNQ05BQ2w0V0d1cFJKR3NnMnpJ?=
 =?utf-8?B?bFROSXVCUW1lakkzQUVZbGRXWUtMQWczQTFwQXJXbmhzN2dxOGNERERFUGNU?=
 =?utf-8?B?RkJCZDVNVDM2YlQ5dnpkNngxMnZHUmQwUFdpR2lNbGVNa24wWDBqNFRCcHNQ?=
 =?utf-8?B?bFJjTlc3dHF6UkxHZHkyblZ1UisyTDAwSXY5MFRZcXdNbU5rdlJhSEdtTEo1?=
 =?utf-8?B?VWJERDU4VnRiUXk0ZVp1Zy9WdmUvWHBiZzl6WC8wc3h2dVk0S0ZvZEsxOXVu?=
 =?utf-8?B?ZzVUZEtrYml3UzJCNkw5RWxiSkhzV1JTTkRqdDNsTm1aaHpYck1TSnM3R1hC?=
 =?utf-8?B?TUgxdjNzcHJhOS9rZHY0YmV1RGRKWElwRVJmb3hmUHhVVk9HeG0xSjUvTFJD?=
 =?utf-8?B?dXE4VEcxUGpTejkwRzl1SlE1RW16Qzg5Zm92VmsvKzJyNERlWVNENDRPbkdU?=
 =?utf-8?B?b3hoakloRTBYWDFTUXQ3RThIbTVtMWQ4b1hNS1hkWEJGNytkV0RaTmZldTRo?=
 =?utf-8?B?c1NJME9NSUZyVzhhTC9SbmFRbGRZVzVFdEtiQTQ2RjR6MHJ0dkp6VkN6QVd2?=
 =?utf-8?B?ZVZlOFA3QlpaclYvWEMveWR6WkU1NlJUUFZMWHJWNFBPRlQzUzhNeDAyNnMr?=
 =?utf-8?B?ZDJDRkkzQ2J2aTRVWWsvQ2ZLVVBaOHNkL1ZzdldsaFVjTHhTeTRRMnhPN1po?=
 =?utf-8?B?YWhJUFFBTUIvUVBWaDNEWDdQSjc1NE96U3daQzM5RkxYUW8wd1R1SWJlQU5m?=
 =?utf-8?B?N0RzK1V6VnFpR2ZBR2hBdXBPMm9JaHFURk93MUd5ek5ZSEZHWVFpM2piaW9Z?=
 =?utf-8?B?QjRKQ1IybUx4Slc3TlNmTGVzbkN6VWpqR21XbjFncysyODRaYkpQajBROFJj?=
 =?utf-8?B?K3RjSGNrbmxCM0NKSkRmQ2lLTkRQK1ZLWWJ6UWt6RWNEVzBTWS8zU01wQzZP?=
 =?utf-8?B?aUdMb0l0am4vdlFRM2VMRzlMVEhWbHdPVENBdWxKUFpueXpJZlhES01KKzhj?=
 =?utf-8?B?MFRhV2dpb1FjdFdVc0ZQZFhWd2JUYkNHaWQ1ZHJyYTEyVGtoN05TOXkyYWw1?=
 =?utf-8?B?VEE2SzJPeUF6Z0FmWkhTOS9tUTNobXZCdkZOUjFQMzZNUFNrbGZmSVZUUXow?=
 =?utf-8?B?KzlCNTdHejBQem40ck1yM3k4YXVoM2Z1T0pUWTN0RmJEcEk1MmtKa0Q2NVdB?=
 =?utf-8?B?Zm5DVWhiNmVUc0hpVlhNRkZyYU1uVkUyWjQ2bHBjRTJmdjJJYTZqdFJ0V3ZL?=
 =?utf-8?B?NUVHQU5hY1JpamtMYTlBY1g5NGtIQUJoV3BsZE9IbVdCcy9RQ2gyZDF3cnho?=
 =?utf-8?B?RHlpRDhRQVV3RHhRQmlRa2xmbzRiUjNlWmxwWjFnWVVlSCtzNVZWYnhHcjMv?=
 =?utf-8?B?WE5CeDVkcGRwdjJzNURZdU51Smg4dTJ5MEtiMm5uenh3MkV6YU9Ea1pVYWVi?=
 =?utf-8?B?YjJURnE4NFNxK1RaUnlhTHBTeWVFWHlDc0FZNlR3enZvTVg3WU9La0hUeGlv?=
 =?utf-8?B?WXBLNVJSUnF4bHhnRUFJYzRCcFZMMDUwdGU4UCtJdThuWURSYk44RUwvS0Zx?=
 =?utf-8?B?TEtYL0Fhcis0TEQ2Tklic0NJVXZJQkVZODVYMFM0YkhlWFlZSUM3ZHkrNi9N?=
 =?utf-8?B?cHpOdHpqUDhaZWE5Nnh6SmtqL2hyWkRYd1NkZEZqL3JudGdBZGxzMnhYMlVm?=
 =?utf-8?B?S0JsVVJvUDk4eWxOemszOU9sYjRvNjZvbXY3aS9nNTdlSHJDMERoRmxVMVVM?=
 =?utf-8?B?ZXQ5QStab0dWNEVBMTJkaVQ3eXF0MU5hWWpjSk1DTjBYSGd0YVdvVE82ZHQ4?=
 =?utf-8?B?djU2R3NIeGhYUWdrbUlmT05LNnFlYmZleWNMWGJIVW5WNWlCY0RRQVlhR0pB?=
 =?utf-8?B?bUJvdnBjTjdSMzk5Q280cE1kRDNIWGF0WE1weUVYaTFWWnQxTmtjeU1OeGNK?=
 =?utf-8?B?bEovYlhFK0JFaTZIY0lrVnRSa3NJWW4wcjFVQ0tYY1lYT0lybVFPbERaMVgw?=
 =?utf-8?B?emY0RGJYRzBIbmU5RXZhcUptOGQ3M21RRThPL00wN3gwQUxkUTcrTk0vOXNN?=
 =?utf-8?B?a3MyTlZDdWozZUhUQkpweTZhWGxxWGNZUlNTM3lOQ0VvVis3c0ZHNGVTdUlj?=
 =?utf-8?B?TzBqcGxWQkEvc2lFNlRLTUNKekU5TEVpUTZmNHRnYm5hYkxIV2F3QT09?=
X-Exchange-RoutingPolicyChecked: b4gGPlfhrthfavAAy2vJ7HMZRdGLZWl1J+NAAcEFTBLye3XrdJtHCSgCf/E0fTn7DL2jtg51MBHKonoXRSgouIw6Ei80SMLhs1qXa+mAcBJBASuYj/IRKpsip/6XlG96y0g1TUYkEtgOhquVlt6CRDdIjsgbp0kaNhBAe+3iC01o2k8pECjrNOggCEArg5lr0ZRMIymn6oOOOGepSgvDD9RGQZINoasa90FMtTUTn214abnID04+HFOwLBKvb1qpfM1xU38HWfxqnYrvcEuy6g2l9C8UviCenHifF5gcExMXnGVQOneLP0KFx4RrgriLGvLaiKaFXC8+0YVdDynpng==
X-MS-Exchange-CrossTenant-Network-Message-Id: a51b6382-49bb-4ba7-0f38-08df4e55afc6
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 20:16:43.9106
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KL56s1lyspCR0pAhapuPS6TarCiqcQgyHpfUv04tRczMWAf679hV+KvF2OP518BK+sCDrEcuXdN2nNcBm4bBwokz0YvxTMRt/yDCad5paSc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6104
X-OriginatorOrg: intel.com



On 27/10/2026 0:08, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Andre Brait <andrebrait@gmail.com>
>> Sent: Saturday, October 24, 2026 2:47 AM
>> To: intel-wired-lan@lists.osuosl.org
>> Cc: netdev@vger.kernel.org; Nguyen, Anthony L
>> <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
>> <przemyslaw.kitszel@intel.com>; g.goller@proxmox.com;
>> david.laight.linux@gmail.com; Andre Brait <andrebrait@gmail.com>
>> Subject: [PATCH iwl-net v3] e1000e: work around TSO erratum that
>> corrupts data and hangs Tx
>>
>> On I219, a TSO packet whose first buffer is long and has a 4 KB boundary
>> just after the TCP checksum field makes the NIC send corrupted data and
>> then hang the Tx DMA. Forwarded VM traffic (tun/vhost-net) produces such
>> packets, so hosts bridging guests onto an I219 hit it within minutes:
>>
>>    e1000e 0000:00:1f.6 eno1: Detected Hardware Unit Hang
>>
>> Right before the hang the receiver gets TCP segments carrying data from
>> 128 bytes earlier in the stream, with a valid checksum.
>>
>> This is the erratum Intel documents for the 82571/82572 (#76), 82574
>> (#17) and 82583V (#7): if the first buffer is larger than
>> 3 * (max_read_request - 4) bytes and a 4 KB boundary falls just after
>> the headers, a read is repeated, wrong data goes out with a correct
>> checksum, and the Tx DMA hangs. e1000e never implemented the documented
>> workaround.
>>
>> Apply it to all e1000e parts: limit the first data descriptor of a TSO
>> packet to 3 * (max_read_request - 4) bytes (372 on the I219, where
>> pcie_get_readrq() returns 128). The rest of the linear part goes into
>> the next descriptor, and the NIC still segments the packet.
>>
>> The split can take one descriptor more than before, which
>> e1000_xmit_frame() already reserves: it counts one descriptor more than
>> e1000_tx_map() uses, a leftover from e1000, which spends it on a 4-byte
>> TSO sentinel that e1000e does not use. Comment that count.
>>
>> Tested on I219-LM (8086:15bb), v7.0.14, byte-verified traffic:
>>
>>                                          unpatched        patched
>>    packets placed inside the window [1]  hang <12m        no hang
>>    guest traffic, TCP timestamps on      hang <27m        60 min ok
>>    guest traffic, TCP timestamps off     hang <7m         40 min ok
>>    guest traffic, VLAN tag from stack    hang <20m        40 min ok
>>
>>    [1] 785-1013 packets at each of 10 offsets, 54- to 70-byte headers
>>    "hang <Xm": every run hung, the slowest within X minutes
>>
>> Unpatched, data was corrupted at every hang. Patched, no corruption, no
>> Tx timeouts or drops, and hardware TSO stayed in use (26.5M segments).
>>
>> Developed with an AI coding assistant (Claude); details below the cut.
>>
>> Fixes: bc7f75fa9788 ("[E1000E]: New pci-express e1000 driver (currently
>> for ICH9 devices only)")
>> Assisted-by: LLM
>> Signed-off-by: Andre Brait <andrebrait@gmail.com>
>> ---
>>
>> Notes:
>>      v3: incorporated the changes David Laight asked for in his review of
>> v2:
>>      a comment on the spare descriptor in e1000_xmit_frame() and a
>> matching
>>      paragraph in the commit message. The code itself does not change.
>>
>>      v2: https://lore.kernel.org/netdev/20261020230211.75665-1-
>> andrebrait@gmail.com/
>>      v1: https://lore.kernel.org/netdev/20261018203215.77371-1-
>> andrebrait@gmail.com/
>>
>>      The investigation, the test results and how the AI assistant was
>> used
>>      are in the v2 notes and at
>>      https://github.com/andrebrait/e1000e-i219-tso-hang/tree/3764faf44ab6
>>
>>   drivers/net/ethernet/intel/e1000e/e1000.h  |  1 +
>> drivers/net/ethernet/intel/e1000e/netdev.c | 14 ++++++++++++++
>>   2 files changed, 15 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h
>> b/drivers/net/ethernet/intel/e1000e/e1000.h
>> index 63ebe0037..704284188 100644
>> --- a/drivers/net/ethernet/intel/e1000e/e1000.h
>> +++ b/drivers/net/ethernet/intel/e1000e/e1000.h
>> @@ -219,6 +219,7 @@ struct e1000_adapter {
>>   	/* Tx - one ring per active queue */
>>   	struct e1000_ring *tx_ring ____cacheline_aligned_in_smp;
>>   	u32 tx_fifo_limit;
>> +	u32 tx_hdr_buf_max;
>>
>>   	struct napi_struct napi;
>>
>> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c
>> b/drivers/net/ethernet/intel/e1000e/netdev.c
>> index 834a5b888..cb3b530d6 100644
>> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
>> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
>> @@ -4143,6 +4143,15 @@ void e1000e_reset(struct e1000_adapter *adapter)
>>   	adapter->tx_fifo_limit = min_t(u32, ((er32(PBA) >> 16) << 10) -
>> 96,
>>   				       24 << 10);
>>
>> +	/* TSO erratum (82571/82572 #76, 82574 #17, 82583V #7, also seen
>> on
>> +	 * I219): when the first buffer of a TSO packet is larger than
>> +	 * 3 * (max_read_request - 4) bytes and a 4 KB boundary lies just
>> +	 * after its headers, the NIC repeats a read, sends wrong data
>> with a
>> +	 * correct checksum and then hangs. Keep the headers in a first
>> buffer
>> +	 * no larger than that.
>> +	 */
>> +	adapter->tx_hdr_buf_max = 3 * (pcie_get_readrq(adapter->pdev) -
>> 4);
>> +
>>   	/* Disable Adaptive Interrupt Moderation if 2 full packets cannot
>>   	 * fit in receive buffer.
>>   	 */
>> @@ -5632,6 +5641,8 @@ static int e1000_tx_map(struct e1000_ring
>> *tx_ring, struct sk_buff *skb,
>>   	while (len) {
>>   		buffer_info = &tx_ring->buffer_info[i];
>>   		size = min(len, max_per_txd);
>> +		if (!offset && skb_is_gso(skb))
>> +			size = min(size, adapter->tx_hdr_buf_max);
>>
>>   		buffer_info->length = size;
>>   		buffer_info->time_stamp = jiffies;
>> @@ -5905,6 +5916,9 @@ static netdev_tx_t e1000_xmit_frame(struct sk_buff
>> *skb,
>>   	/* reserve a descriptor for the offload context */
>>   	if ((mss) || (skb->ip_summed == CHECKSUM_PARTIAL))
>>   		count++;
>> +	/* spare descriptor: e1000_tx_map() splits the linear part of a
>> long
>> +	 * TSO packet to keep its headers within tx_hdr_buf_max (TSO
>> erratum)
>> +	 */
>>   	count++;
>>
>>   	count += DIV_ROUND_UP(len, adapter->tx_fifo_limit);
>> --
>> 2.56.0
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
