Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012073;
	b=RkeNZAv25Eqz4QEt0utx9wb/KAPxJLEHhJvFWuO37Ta0EUkUn5s1Zr1sNWLy9GDGq5k0
	 OS7x6gb+41VM53eXuz0+a7dBySZoBh0/NwcSgDwhOa3i/RiIriAxKYx7uRq3tuI92VAbz
	 yihEaIbzjfTGRFuJKekkAWvPl9T+IJGioWc6I8fAYj0jAOym8OcqalWIjdfTZSPDSGN11
	 Op6LjN74vFhED5fUxMeGAgWRIyyEvJEgEhwyOhvBWAIblDDc1oGN2xVH2ZP3dVgAlBLVv
	 VC8iDAkBVYyBFszPRnuR75SMDmo8rgcMTr1ec+sDp+guSTw5DNBVwm80l2AgvsWAsqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012073;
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
	bh=UT12Ylw+3Y2ajTD5sLsymYAOlzd2VUl7UX45/g2/agM=;
	b=pbNcTxt+x10IX/mFmVHBiPTMBcjh4OyT3npOGSm/CWJ/RbDrfdg5SA8ca9ygA+0tN/Oz
	 +FxdRxoQjhkSiGJYzoDUGmLAfu1m4kU+pOVieXGy/akRaw0aLoInP4JjnwjCfTiu19LnX
	 QHshAZnVgHzl/XQEu9L4Pd2LnOU+VNjJcVwr1RQRQ+7X6zz5dnRBZI9liLyn7YXPG6AaE
	 9EDaG8jfd+s/OFpQYoZfYkWTBunBMB2/ls/DUcVazndIT1cvj66+8b5A/DDHY6KE/j8Zw
	 MiM7MLJZ/zxgSZkv9At+nhT6VqQdpBj8ZewKWvKQ9dCrN1c46wDCgv8wQ0w+PSjKnLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ih0CnuIx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32F8606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ih0CnuIx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798012073; x=1829548073;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=UT12Ylw+3Y2ajTD5sLsymYAOlzd2VUl7UX45/g2/agM=;
  b=ih0CnuIxR/iKYA5uyh/hA9YwuXaDBvY7xQ/NJ5ytkMoW64ju5igAzpFs
   RYOliRDdPxjnhD6yihfyTAgZ8bxKy4Ly0wnM5uBfdPeIvS1Oxe0gn84jS
   O3Mz5ZRAto1v/1JgjvDq+/7QwE+wRpCKhGWRBxubnW58VkO3928UHvc0/
   kYPDZEs+WcVzW+1ceSL8uSzeQaXh7eEmyPGhzwQzE358V8xQPvgYar905
   yVyX7r6hGPAlj1zMoeJvsibz36YhBSD3jggJtncND1os1TCEwaLwEC4ZQ
   di0oRMOeOII9PTI9+PWawNbeeUPo/6D641fm0QSPXNhazPl8v0ET44+GY
   w==;
X-CSE-ConnectionGUID: xt50s3gSRA2XPNWBDdomIw==
X-CSE-MsgGUID: k9Wyqnq2Tv6vSLBscm18yA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7052535"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7052535"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:47:53 -0800
X-CSE-ConnectionGUID: lrhLTqFLQvSrR/PdfhSjAA==
X-CSE-MsgGUID: BHBTShbDSK2U/ASjSAic3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="15890607"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:47:53 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 23:47:51 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 23:47:51 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.13)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 23:47:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fCRkfYS8ieCZvld46j6yZ6ceBrd8J00yJJz2Hut7Fml6AtzcuyE+WRM5OaPv+pZ6a/BGHY0TwMArsSlPQxgmN5OirIO92cd3rt6hWL6uLnQVfRt7KzzpicIzf3NUBYKHKGpJ67O96YL1ghraB3ZF/fYtasZDeZz+0psB1yJsFjFFwYg2kdIfgiC9HMxCsqfgdolYvuRjv4qhzyJNYdaY0pmLKS/ZFKVLf65msw5+/ds64Db0OEAHgNsEJBqMb6Y4m4C5fTFcwahqO32lpnCUFJVvoo6jdLmpYncxMdP+ww5OhlH/d//y0ieH3KfR0lP8HBvTls1Ev3wtzugVmxpKuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UT12Ylw+3Y2ajTD5sLsymYAOlzd2VUl7UX45/g2/agM=;
 b=kBS8urgWswINPRghn3PNkblDtbwNLwfiugCfG3GQ6JVxLRIVG3kbMu/jPz89M3QHA//0gjy01jZmMN+Bk0Ad//enVPw/pzgOuuAiFexefnfJLaL96Ongay2oEOkwq0YskBsVHs7CRkB97vMgWoYBIG+gNnqnBkR8ZQVFpscmDqQ0qVMFK3QjNdqEEBb5kNTdBeDboQ5lJlLuaZXVOA2Z0tNncY9SknypSOBmGT0f0T8HknDpK2UMRCRKbb2GMZnsU4bcB03m/63u1G0n/xh5dCmo8tMd9E39466ze3cjNId0Ms5BmYGPT4O6NoL+jBw0ZKi7bN9EjTCEw3nVMqsYHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by DS4PR11MB423842.namprd11.prod.outlook.com (2603:10b6:8:50b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 07:47:49 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 07:47:49 +0000
Message-ID: <b7d54e6b-f165-4081-95fd-f098535612c3@intel.com>
Date: Wed, 23 Dec 2026 09:47:41 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/6][pull request] Intel Wired LAN Driver Updates
 2026-12-22 (e1000e)
To: <netdev-bot+sinfo@kernel.org>, Tony Nguyen <anthony.l.nguyen@intel.com>
CC: <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <willemb@google.com>,
	<netdev@vger.kernel.org>, <tactii@gmail.com>, <andrebrait@gmail.com>,
	<ivan.fedyunin@gmail.com>
References: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
 <179796687869.3287.17495111411129652472@kernel.org>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <179796687869.3287.17495111411129652472@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0013.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::20) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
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
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|DS4PR11MB423842:EE_
X-MS-Office365-Filtering-Correlation-Id: 7566a3a9-2c74-4d39-5579-08df60c90aa0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: DD/F+rK/1Sj3XbaCVVe33En9B928d3OuZFaj3pHzBfXjjWhFB9cFcmElyNwkkU9g/JC7IzweClHVQDJTCW43wLW/KMcMhU6VuZlGif9k3Zl0YqJ56MQegzE96octPqyHBmwrQcVpqWnUX0ZSKLXL6Q3I59F8o2mL82//TjCbp3aZRDiLeUHNZPwsUuFbK2bnY5ZFDzy32YvirGjgPBY/xo02P/eO24g1vhE22ak+M8CeJFQh3LiPtTRKbuBlCdyyntLSNKPHBAezaK8E3ngGBTSPSlg64DOKDIokwdxcW2qgp8jD3ZunhFqG/ED9/NlVGbYOppw98ui0W0ZS6lQxsf8qumG/xiedwRkzJPoLCNlFK4olxvfcgz6tQVg53jVp/5v3XXiH7enttZbFlv/GYtUF8l4UPdZldP1qO62QHhJBs5UNUGl6JAvcEXE1hI8qGk1YSeRdTL9yWVtgmXMvS3mi8Xt3xCaX6VaW3RT3OLlhfM+dCxAEQPZkNNFFgPxmPJ2Zisa3+yKK2ycqKF0u11DY+c7qBzhI+2I3tIsQ5oK5twijoPc8Lc+g2Fi+vcoo2eqIkvizG/J8iNfcy6yW4poDb/nizwotWEKnlyaUi+sNcmpm5kiEUI1k7+izyzw6/1TsXWwesO9HokIIENUt2g==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5630.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YVY3QzZkK21yOGlmd0xBREdLTmVsV1RGY2QyWENHVWlCa0JRNlVYclhZaER4?=
 =?utf-8?B?aEg4enpZQUtBbWJwLzY1Z2NwVVFiQW9zeVFWVVE2dEpnK1NRZmJPTDJOMEJI?=
 =?utf-8?B?VkZXQ21rYk5SYURkOWpFTy84aUlXOGhzS3dGOTllRXdxQWt0Y3RiL2V5V3R3?=
 =?utf-8?B?anExN3hBdjJnVjVXTWxkbmljaDRPUTN1L1o1dEJqOE1kSXQwK3ROSkFKMlFS?=
 =?utf-8?B?TWJsYTgyM0taWGpjdkZyY01qd0FWc1BuMm5MaXhTSE9GYjQ1ZWtqUDZKZFl3?=
 =?utf-8?B?ajhRMGFVbTk1OTdsUWpVM0tCanpaa3lQWTFWM1ZPV1ljT0Nsc3Y4UXd3NDNK?=
 =?utf-8?B?ZytvZ043b205RTVFNk5oV1ZKREYzZStQMFFoTHJjQ09LSy9UU2Z3dGYxUkY0?=
 =?utf-8?B?ZlMydWc0YmxJNy9UVm5TQ1NkekJBVzBUQ3FVOWRzalZIVFB0QmxMQzhsQmF3?=
 =?utf-8?B?aEVUR2RmS0trK3AyUTlPWlY0cFA3emZXbUMzWkU5VDdYTmE3aG9scWlXS0xv?=
 =?utf-8?B?YTBmVzYrQldTYmsxbVNCN2JlK05ZK0hlYkF2SE9UWmdUZ25aNkNjcFREQkUr?=
 =?utf-8?B?RmxMbXo2cVhIVXBvbFJUY2dBSHRFdW9nMU8vUDBWcHhBV25mRmN2K3VjYnQr?=
 =?utf-8?B?N0lEbC9aaUV4V0w0N2kxWWhRSWdZYkcyaHNTcWdXancyRjNobUNqZDFtVHNR?=
 =?utf-8?B?OU5heEVkUFFESGU1ekNwemlpUEJoeGl5VUF0NkJrN3A4WFFmVHBnL24rMHNI?=
 =?utf-8?B?OHUyayt4RTgxS2pydEZVTnJKbWc0bVdtRjkzT0tlekVNcDBYTG1xRjE0Wm5v?=
 =?utf-8?B?NGwveDZ6Y2xXSHhSYXh2NU5LcVgzM2I0eGVveGlkZ2hQREJKQ2ZiZUZIRmRr?=
 =?utf-8?B?NEpjV2tYR1NURUlibjVwUWU4akh0b0krK0NnVzZISmhGQVExaWtzWXBVZ0tm?=
 =?utf-8?B?cHp3TEpZMmk5dldwVklENEJSQkhsN3pBZU9lSkZ0dDlJdGkzVk5yMzdyQUtp?=
 =?utf-8?B?anhiTjhuc1NkNm1DRWdSNXh0Mk4vRnlDTUl3U1hMZGpwV0pMbjNOdnp0a3hr?=
 =?utf-8?B?SmNPR3dZSDF3OVBvbGd3SGs4SlNzcUNnaUk1Y0VHWW40eVpMWUNvK0duYWVE?=
 =?utf-8?B?WmJSSUdtOVhBR2Y3U3NZUTUrRmlUZjRCUlN0Smg5NEFyZE9GSEIrTVZZQks1?=
 =?utf-8?B?cTNXQ3A1OHVyL2FxclZqVGI1Y0RjL2VMV3dPVDZETGdhZENhMXlZeHpLdkVY?=
 =?utf-8?B?dU0wMUZxWUttWHBVMjdxTFJLNXRkZU54NHcwT1p0ZDhWQlJvNXBHR04yU1Vt?=
 =?utf-8?B?MXg3RnZSM29qcWtqUERicnJiT2NLT0ZoSmpRaS9nWUlzalhvY00wUk1Kem5h?=
 =?utf-8?B?akJCN3JqQkMxdWVwbE95VXY1V0hrMXF6ZUt4bGo3Y1BXcjlINGJtQ1FoSXRv?=
 =?utf-8?B?VVluR2pDNmFWcjBXQVZxRUtvS04vS05ieGFYWFlrZ1Y4d3RUc2JITUo1L0F1?=
 =?utf-8?B?S2I2NzJ0dElLb3R1Qmk5UW43ZjVicnBBZFV0UUtXTDdtajlxV2E5Q2hKTnlR?=
 =?utf-8?B?SEc3T2xReHlqYXVzR0xDMU5PakM0eEVUdEFIUTZGSHUySDhZSEtnODJocVJB?=
 =?utf-8?B?ZEFiVDJVR3ZqTzV5Q2lpRlUrV0FoVkxBemVMWWhvdnFNVDhaMVN0dU50cC9q?=
 =?utf-8?B?ek4zUlMxMWJKVHY3SkZ3ekVDb2JNQWdMZFJhaTZSWHJFSGU4emxMSHM3TTIw?=
 =?utf-8?B?cjBNaDZab1pGSGNDZm9kVUczZFVEMFk4TTBLb0NpYkJXK0srT1JPN2k1a1FV?=
 =?utf-8?B?aDVTSllJSm1KTHRtRm5XamhpVmNZQmNROU14RmtOTmZ0UVAzdEcvZmN6QXVV?=
 =?utf-8?B?RXRVdXJzM0NLbS9YSUt3NE8wN0VOODF3czdKaFVoSEFuYldIZGEwQWlEZmQw?=
 =?utf-8?B?VzExWHZaa3lKS2xOdkFIa203clRwSnEyVWpkaThkN3lNeXN4Wksrc3BJcnFt?=
 =?utf-8?B?ekZ4TWFHVkpsK2R5dG9VbTdIMEZWbHdZcG82MnFRWjBTTEhsNEU4VWZDUUZw?=
 =?utf-8?B?Q1BwVVFjMjF5d1lwVTZ6NjlaNm44NzJuUmxzWDZkM3lzRk5FQ3BIVTdRTXZX?=
 =?utf-8?B?b1hjQkFNZy94bTc2TXlVUFBPYjVRMzNqK1FCVUlJN1R4VGhlR0dZSjJrYTNV?=
 =?utf-8?B?a0J3RWE5S2VXTS92aWV2MzJLZDBjNUJVWk9jb0J5dFI1TjdHb1JsV0lkNERp?=
 =?utf-8?B?S3UrTzFyN3FZU1NuTTJJdktQVnIzVFhjN3plQWQ3MWphODhzTmZmeDAxdXI2?=
 =?utf-8?B?V0w4UTZodDNqK3o1a0hwWVlZbzZDbXVUcGNKS24vQWtrUjVxRnI1dz09?=
X-Exchange-RoutingPolicyChecked: WGwdrkMZCOIgij2OCNGqcv789aXcoMr5TUIEurm3nqPdoO0I2sRqn8ArC4bIYKvIk0k0Njipu3ATrCEC3evkR2lyQ4BKwhddXUPBUiG/Hpd8waJeH76ktzIuaDA/EMy1s5MjnFJ5WZY6PkBGcqIGWdb6TGIPpYOa9U8pj+JlLSPwmagIq2oO9TSMR88W+CAdczQK7ghMoLrPjAN5h52iKdEsOnfAxvPTi5qeO/yM1u4GdvLoKI6JcXi6fX04tvlvfOUz57ppyTr/zkHnt0eCbIgYknvNJrMxfHNMDAo0PUKYI41VAM+8Z7NmDeCocbZHNzjEW3ONjggyxDCQLtWxnA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7566a3a9-2c74-4d39-5579-08df60c90aa0
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:47:49.4623
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 47pvfi+1UVLUB/Gzsh2w//r6iEWpjBK6DvNkijRYopspa0zfpQfrdvTXDcijft2fGz5VpCgvV8msew6vaTaKeA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB423842
X-OriginatorOrg: intel.com

On 22/12/2026 21:14, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - What hardware the change was tested on. For driver fixes please
>     mention the device (and if relevant firmware version) used for
>     testing, or say that the change was not tested on real hardware.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
For my patches in this pull request:

[PATCH net 3/6] e1000e: Add additional systems to disable K1 list
- It was tested on the same systems that it was reported on. The systems 
whose DMI info is included in the patch.

[PATCH net 5/6] e1000e: introduce new board type for Nova Lake PCH
[PATCH net 6/6] e1000e: remove K1 workaround from Nova Lake
- The issue was reproduced and the fix was tested on the device in the 
commit message of patch 6 (8086:57ba). It was then independently 
verified on the other Nova Lake device IDs specified in patch 5.
This is the reason why these two must be taken together, because removal 
of the workaround relies on the board type being different.

