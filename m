Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797962866;
	b=MctELXKsbWq8SNOzeAFN3BFCPqairLj1m5W9JW3DyKGzCrAsCZDwdzqCuB8HkEobFeMv
	 KKYK89jMW/ZTduE/gQH2y0hJ7NE0sIIyWWU83mvGlDP+Kq57UdhQ8J6dB6Y46pUzHPNDx
	 Rv/Qoiibfwm4br1RHN51fUgCv0/6JmyNfF2mpbvdoboxgYx0ahhn7QzZJMsGOa7APdBeo
	 W9ofRDgcu6ltg+OwD3LC95Gfd69Db43WtzaCjSPF0e/ZENxaKG/OkJdG4U4c/iz3Sm76l
	 AJCxGFofRSUVvw477rT9cj0K5We2CKmFZWPH9v2Qt2uFeFQGYYeaAqRlDkV3sJZeiAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962866;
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
	bh=+GR+rufJEmV3UZTbfeaIkGdog4cBA4jg8ngVLW3+aoQ=;
	b=G3QoVAUaC9g4wLj7nDiEI5AS6Y51FdTaZ6gxde/v+Aw0yrBNfXaCoGpoUuYTjXeVdKA1
	 Ms9wacXJLzGsIMlcYEbUwhWFKDtxoPnPJ3JryRIsVAmYkPIwxMZ2FSqr0sF1edOr9zy+R
	 4lIzfBwRWf7eSVfoC6AcEdgMcdBPdVwXlBz8EgUvNmVx4jMoRfLgNS0M5Te/I6arZgxut
	 /WW0L90KzSfYdD/huwz0X7bB4sfeF+2DN2cwr8zh1hsaVqRwfW5i3ZQVL7Q4Hd2o9+xsA
	 jkQt7WBr7erv4HQRPA25/Yp1uQdj+liVEK1yhtCmEzvmTr227fKk4Ivt3Lv6Vwetwuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B2Ror80j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B634606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B634606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B2Ror80j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797962866; x=1829498866;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=+GR+rufJEmV3UZTbfeaIkGdog4cBA4jg8ngVLW3+aoQ=;
  b=B2Ror80jvGPIwLAxQqLxD3KYKjb4GAC9rL31T15GYofqO/8BwcoYy/Yi
   RBtUchsFYYjaBgixNy78jUWtTKtl4M6TMWk2dfhtRDKcS02akWCnQPBfS
   n3KqRdhAWUrwfDn5wxJNGiCKW50lu9NHIfb7bwFboZVB1IR7Z9TQezxkA
   0xu452LiATNCGCbSRTRTrpkXo5bfWYOWt3cmu8h8ZvAzqnzXPIQXYooza
   VkvCSxOS6eZ3H/ZWTSIRqxV5pD/s0ZX6e6xYLx4YOErkPL/IvAdhJOdmf
   VzvF81kPfFI3hMTHzwI/oYLoVnv7uZRxDPSg/EhpB5PtxwhmzVxNOqdag
   Q==;
X-CSE-ConnectionGUID: 0vldGwUsSgucMdxka5gI8g==
X-CSE-MsgGUID: Owqp8PLTSvC+OBq/Fzh8CA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6966915"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6966915"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 10:07:45 -0800
X-CSE-ConnectionGUID: r3oDiwefQVyq98FKXJuLww==
X-CSE-MsgGUID: EUtnd0HoS8ihx5r5BHAGEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19268986"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 10:07:45 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 10:07:44 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 10:07:44 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.9) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 10:07:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TIaEMvg0ub1LXEJqyuy7Fiky5HxXiSGbp4rCsLXXZeNko8JETOvQDxq/gIVbskyTvapDm7eNkdnVFiyQDVltIpmJPOLadV4HQzX8pn1t0vw+1ibgw2GCQZLMjyrpH+NNkZMVDImQgXSTnZhM4O6M/GQkq3yiD8x0K86tOiZUgKHCqQwZJ3ZWDebihkKL+3GckM1HDt4kOEY0ILaQqvKZpMAGr0XWA9WkRUr/LDCwBMfGWW9ct4G8ucFiERO6OC5rvfz7q/BXqBUXCFSeNZRVZ8cg/kWILBKvwSXyHim9asEI2T9sRW+3LTil7siL24cGqq1H1V7lzTTD8BhKKgqRTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+GR+rufJEmV3UZTbfeaIkGdog4cBA4jg8ngVLW3+aoQ=;
 b=T4OtFVUG/oqRITiT2xXOAwb62u65xBfYwIhA+LJeXERYNIdX3ePTSyFu7GU5gKPi273R05Z+cana/m/+Gw45cgYMiDgOhqJ2/oKEYeWU2HAKDuSErTfdGVmJwPMu3dYmiz2qlufoOIvnDugyEEga5ELpgR5IbDDzbFNAutFtb556b1FwrTuIYzmPHxssdqwdiqvou53ZJqesZlOzmuzZUO1vYpRpWNeMjUjRSwHtGx2cZcFwsX3e6fV61bIIRjqf1Qi7QT51cwO9mldv7cc37l8CgF120KbmqWx4eITf6Do14SLvR+JgqG/gV71U7jRn0+LyKAu4XEkL7oVfirnKQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3SPRMB0044.namprd11.prod.outlook.com (2603:10b6:208:57b::20)
 by CO1PR11MB4867.namprd11.prod.outlook.com (2603:10b6:303:9a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 18:07:40 +0000
Received: from IA3SPRMB0044.namprd11.prod.outlook.com
 ([fe80::346a:b587:2920:6b1a]) by IA3SPRMB0044.namprd11.prod.outlook.com
 ([fe80::346a:b587:2920:6b1a%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 18:07:40 +0000
Message-ID: <b9a22dc4-2b8b-4778-bf30-e5f1045b3841@intel.com>
Date: Tue, 22 Dec 2026 10:07:37 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000e: add Dell Latitude 5450 to disable K1 list
To: Ivan Fedyunin <ivan.fedyunin@gmail.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
	<intel-wired-lan@lists.osuosl.org>
CC: Dima Ruinskiy <dima.ruinskiy@intel.com>, Alexander Lobakin
	<aleksander.lobakin@intel.com>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	<netdev@vger.kernel.org>
References: <20261222062300.62173-1-ivan.fedyunin@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261222062300.62173-1-ivan.fedyunin@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0338.namprd03.prod.outlook.com
 (2603:10b6:303:dc::13) To IA3SPRMB0044.namprd11.prod.outlook.com
 (2603:10b6:208:57b::20)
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
X-MS-TrafficTypeDiagnostic: IA3SPRMB0044:EE_|CO1PR11MB4867:EE_
X-MS-Office365-Filtering-Correlation-Id: ad371711-2143-460d-a907-08df605677a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|11063799006|56012099006|5023799004|18002099003|22082099003|6133799003|10067099003|261021123027099003|261009223027099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261021135927099003|261026121527099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: UwTyL4Nm4Ke91kLI0eiTSeh2lD2knbZ34dvbgyTMlFo67MCdhH2nz4SwJMTrcqHmzkqtjSAdJIf1d2np2ggciZs3OoyOexdMdQJztRTdnltxeGuSP3hfKZy368PBt4CwN0IUE3SgmZQYhpLx9yPXlRAuI0A5FhMLQkdYJiy8YxKJgM8Wwqra2b11dX/LykaPHTgRsSnNJZTooNQLMfkb0POQw0TaFb9xHTVWZAgnntEE4S6d/Lzyz1z2Zkgk+f4Dr6BfhXq9GhXcvFqwZPTzXnPnjvRfKM8dzTOiUkCIAw19w8Vp0nlOSvvz330QRWhiPNdl0E3kEUQM6ZOVIEUQQFLlFo9td5DePY2/ItdKh0oXefmIGnf0/FLlQbYkX0zjsQNGn9X9RGLOBHj1B5PsukEg9GdunVKe955Cs10TI3Xe+OASLhVP3SKWPO44Y5bPKvR79Lud1bIDRWySPH7ispFQwasO/bKqFMdZh54RN663ZSO5RBnaJ5fW1UOJS2sqSvX3Ibmri7v2Es6cIaCtIyixocUraVHFEPHqwOp4OPFJWN8A/JJSU7ZTl4LrKoF7f8FFME0NC/2J6rKFpX9gB59liFb/NAvbN2uEA8cDO8Cbe9IUztD7y1uqhhv7WpHUTxOkyT9xYVl587MmKfT1LnhtjZ2xj4VOeBEGtBl47m8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPRMB0044.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(11063799006)(56012099006)(5023799004)(18002099003)(22082099003)(6133799003)(10067099003)(261021123027099003)(261009223027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261021135927099003)(261026121527099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eHB6aDgrTjRuUU5rdGhzY1N5dWowQTZsQjVUSmkvUmZDMzcyU1lVa1AvTld6?=
 =?utf-8?B?bjhMTjJUbERHS1VNeDNhMkg5QTlnRTk5VzRUQ1h5N09oallYU3k2RjlVSmxh?=
 =?utf-8?B?Z2ZzRllWcUhhekZMRUNyM0pVU25abVpPQ1FpeTNQMS9SYnRHU09KVWFZR2wy?=
 =?utf-8?B?Nm1obThqUHZZWlVFKzhRTUZZaFpCcWo0SGNJV3VqVHg5VldNTFVqbUJhL2ZR?=
 =?utf-8?B?eXFQb3Q0Q29Ebmc3REtaY3IyNHlaZjlnV1RZMXdta0lkYm9weE9yd2lZdDZE?=
 =?utf-8?B?b0lkS2ZhREhlbUNOS2Y0MHVuQkZ2T1JCdUVIN0dFQVJLSUlNU0E0WmZZYitt?=
 =?utf-8?B?SFdLYXVzNmU0dlgxUkV1eld5QmdCdExRRGdvcmdsOGdJVTNzd2JwQ2lVblhD?=
 =?utf-8?B?Wm9JYnpnYjBTV2QrR3NrV0JsSHgwNUhENFM1WXp3NGRYRENuSUxLOHFydGNP?=
 =?utf-8?B?ZXBWNkJ4N3cwbkNlTzc3REROUjRUNkZwckZFcU5pRTBMbVJXRDlvbHFmNmtM?=
 =?utf-8?B?NUJnU1p2anFURWFob0d1eDFJM2gvNm5ITUQ0Z1djYTRMTlNmckNBVGRBM0cr?=
 =?utf-8?B?Q1lqanBJMUZPcXNLN2drRFExNXBad0xrTDJOOFBGTDA3M3ZSbi9VMWJNVFZI?=
 =?utf-8?B?cWh0SG9aVzVkNUxWMUp3QWFOa0p2WHpTSjZwMWRxcFFJMlJvQ3hGYjFRa2Ex?=
 =?utf-8?B?SVAyQU9JMUlSQWtyUG9iMWM0T0hIam9kaW9IZU8wZmRJUmQvK21GZEx5TmlT?=
 =?utf-8?B?THc3MVRBTXNzbXV6cGgxY1QvcTJCVHlpY0o3azdueGwvZEVlMEFML2NJVXNW?=
 =?utf-8?B?SzNYRzNVZGNjT1d4alJLb2ZEMmFzK3dFZ2Q0Uk9WU2FrK3hqWFJlYlRTV1RX?=
 =?utf-8?B?Ymk3dkJNUjFMMXJGclRYZFlKZ01DTEdMUWhaL2lUYlFHa3NGVXZTM3ppajJZ?=
 =?utf-8?B?eXRGZTVkOVUrVWxvSzBYL3ZsNWZzTStneUtqZkFuY0ZEMDdCZDU3aVJVRXVm?=
 =?utf-8?B?SW9YcEk2RFA3U3lTdVF2VFJ6MHJGODcxNHF0VnAraXpsY3k2aEJ6cWpaelZG?=
 =?utf-8?B?OU5SSy95OEhGTDh4VUgraFpSQjF0R2dSa3NUZ2xKZWZTaU1HUjhoRi9XY2pU?=
 =?utf-8?B?VHZVOFFJRTIxNHlLYnpaR3J0VXZqWmdCcG9YcE9mcmRvdThIcFd3M0VwVEJv?=
 =?utf-8?B?Z0MyclhCN2JPN2ZsMXJWYnNvVzNFRFdKSmpGeDFEaVgzM28rNnh5S1F0NnhY?=
 =?utf-8?B?TTNhdVBKYzluSDhHUUNRSDQ3aCtwNm0vZG12SWl5SldKOUQ5NnFveklDUnZP?=
 =?utf-8?B?OEhBSjhyeU1IU2V4eXFIM1lwTXhwc0ZodVd0YW9FQ0s5QzcyaWpSQnpTSmRT?=
 =?utf-8?B?dDMzdFh5U3pMM2JhSVZMRVhKRXU1eVljbzBKZUhNZFI1WWNJcjkrNWI2WDNJ?=
 =?utf-8?B?aEUvQXJjSk56amVpQlgyMjdNVmdnSm1wZXRpNnRFcmZVUDUyTjVFODA3VktE?=
 =?utf-8?B?UVdFUWxJZWQrNDRRbVFmQ2JGa2lNdnQ3aElCMzQyNmlYUEp1Tk9BNzdKUll0?=
 =?utf-8?B?ejNZQ2dQSlZwbFBIQlVDT1pVVWFOY2JrcXRadm9zQWE4L08rQ0xSZkNLb3lk?=
 =?utf-8?B?THZQZW95SDF2OU9pUUl4Q3lxTEdLTkJlZEJUZ2tNV0JNK0dyQmN4YndHM29G?=
 =?utf-8?B?VTVLU2VlczM2UVZsNlQ0U0FvTkVpNy9PV3pJa2U3bXNhZVRSU1YvZGRBR1M0?=
 =?utf-8?B?UmhxTStqajMvb3VZalB1TjR3UTBTZVkyc05zdGI5T0JTa0JsQVlUSldKTFVR?=
 =?utf-8?B?UUMzV3h0amZITXR3V0pjNThzNCsrWXlTVjYzU3BNdjdXZEZpcGNnWGxxeEJn?=
 =?utf-8?B?SG5ralpRTk41d0lSVEYvWUs5Y0N5U2llcWdseEZQcDl2VUMwaklVa014c1V3?=
 =?utf-8?B?MGhvWFF5S2tsc0E1TmxlN0JKeUExRWNkOWhzcEFQU09KWkNzL3h5SnBZaThu?=
 =?utf-8?B?Mkd6ZmJYWWw3a1BFbUZLWXR0TzlMM1NFZklWc2l1NHhwMjVHRU1GRWU2cHh4?=
 =?utf-8?B?ME0wRlJpVmVDOGdUb3pNU3dWZ2NibUVxUit6TjhtblF3M0s4SlpSYnBzeGd4?=
 =?utf-8?B?UlEvOVdOdGNXNWkxenBnMTgxVHNuTHZMU0F0YVVPdEl2TTdUSlR2VkxGNTlw?=
 =?utf-8?B?ajFjRE1aaU5SMjFlRFBWU09wYzNYQkE4VUFRcVBHUjA4a3d2eXprajlYNkhS?=
 =?utf-8?B?V1FXODBUa0FNQ0diUjAxTUVBQUszTDBMSThBOWVZdTRQazdla2dsczN0bVFW?=
 =?utf-8?B?K0QrZERPUEVCelRpQXFIT1VLazdOejRqRm15SHBEU216ZkJjQU5SSklZbE55?=
 =?utf-8?Q?mgtLvw/LmhHBbElQ=3D?=
X-Exchange-RoutingPolicyChecked: mncGBjpIRYs6hDYQGJCpxD/wI+VghUsT54RF5TfXwvIHNVV1IeJg4iFoWdC9WM/hUt8Cu89IWoyRYSHTPfDEOgHhm6twG6nUIF+wZP5ygfkDGV70L1NOX+7ewDqGnA1HzNx84f1wGw8nkTmPSO1dY9ajMA/aMKhSjWCgoDkvjDn16RMdQV1Ido6JhF4NBef3MEAWcw0Y3zNDhxjned+0g543HGYmjlsYkN/9UaarijbmpaOXGkZqvD8mD3NzvSie816jIbPbvENt8Po1/ylTLuLhd6ht0mnPoYkD2j4IsP+IWEXauK0GvvZMd1H2fHf/OFiZU3iDDjKJHBJiM4eyBQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ad371711-2143-460d-a907-08df605677a3
X-MS-Exchange-CrossTenant-AuthSource: IA3SPRMB0044.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 18:07:40.2605
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b20FkRttAxsjfwKqHkh8gbYe2qmQR/Wd6Fq379pm5FNR9NO7KBagUR+T6SagUyyLAYB10utOvKsnN9QsIdKo+waZ9do7220eCBUy8vBl9yE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4867
X-OriginatorOrg: intel.com



On 12/21/2026 10:23 PM, Ivan Fedyunin wrote:
> The I219-LM [8086:550a] in the Dell Latitude 5450 silently drops about
> half of the received packets once the link has been down for ~25 seconds
> and comes back, until the port is reset. Drops of ~2 seconds do not
> trigger it.
> 
> Packet loss after a 25 second link loss, on 7.2.12:
> 
>    K1 enabled:   42-64%
>    K1 disabled:  0% (0 of 2500 packets)
> 
> Disable K1 by default on this system.
> 
> The problem was diagnosed and tested on the affected laptop with an AI
> assistant (Claude), which also wrote this patch and changelog.
> 
> Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ivan Fedyunin <ivan.fedyunin@gmail.com>

Thanks for the patch, Ivan. I have a series I'll be sending out with 
another addition to this list, so I'm going to bundle this patch with 
it. Just wanted to give you a heads-up so you know why you'll see it 
submitted again so soon.

Thanks,
Tony

> ---
> BIOS 1.16.2. When it happens, the link comes back like this:
> 
>    NIC Link is Up 1000 Mbps Half Duplex, Flow Control: Rx/Tx
>    NIC Link is Down
>    NIC Link is Up 1000 Mbps Full Duplex, Flow Control: None
> 
> Disabling EEE does not help. Same loss with two link partners
> (AX88179, RTL8153).
> 
> Built and loaded on 7.2.12: K1 is off by default with the patch and on
> without it.
> 
>   drivers/net/ethernet/intel/e1000e/netdev.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -61,6 +61,13 @@
>   
>   static const struct dmi_system_id disable_k1_list[] = {
>   	{
> +		.ident = "Dell Latitude 5450",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Latitude 5450"),
> +		},
> +	},
> +	{
>   		.ident = "Dell Pro 16 Plus PB16250",
>   		.matches = {
>   			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),

