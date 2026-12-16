Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431588;
	b=uRRxymBggBEJMCwE1NwsToxJGIdpRdgk3vsS2blvHXPdFU3gRvPMPNPVcWX99y/UG1pY
	 m+Fgb4Gwzvp4qer2Pzr0Ruh+OOtjGavfHSuLej4LrJt5TLEpMifseS3aQ5NEay98FckdF
	 MJ1IoQ4lKV9x5mZSCQ27Jz594nwzNbAH7R23u+3NB2erdjqLLjls2Nl+8P0CnFOFJrSxC
	 NQ2Vtkg3V210OqgMog8nQ7gJ3BrJ/b0TCdLzpHKJYKCmoShFgBK5S+ZtQQzcGOj4BWgX6
	 F+arn6boRaH6bBroplfj5te3yy1ZtxivYb63d0vF6TRuLKWmvLWl3oMWZSVtcPVOmAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431588;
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
	bh=vB8/qOyGperohc6O4WqjT1IxwD8XC8yyPeLTM4j7Eoc=;
	b=mszWGdD5IMrGUrWQ/idbU4WjmZUojFyclaAvBN8sjHNxy1rI2xb7T3VykrD2xHPJo9dr
	 jNgrMbvIqO3870ddwl93jMXpl0e+RdEHMjDYwTImPj7TXQd+bURuuMAm+wAaFojzsvq6C
	 Zn5mInO9PkYsvwZ/ZXkBxVtmBvILNi4jE1N9quAQC+WJayo2Ao03lMohRBuxpRiUbZgLX
	 D0pxkYIEmcvDyY+Lc5nQzP+KEPaBUJZwhBeAv9mbnAN88nw2//ZKyLNXL86QaqHheluHU
	 mvAtOGS+zW29UB3rxwUt05M9umvwCEPJ/9FlhRM7ts/4/IBx6hBHJ+FH5mQUS2ARN+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CeNOwUiK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D5A606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CeNOwUiK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797431588; x=1828967588;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=vB8/qOyGperohc6O4WqjT1IxwD8XC8yyPeLTM4j7Eoc=;
  b=CeNOwUiKp7/VA7Kvd34Ng2GUuZCTHWyQtqKD5fkpfgLQvOzlq4BXz397
   T3rxqnprKVUfvrebW0/Gu/g04CG3q5StvKFehJ/A9bCBM2DOC1vNNZjDC
   ne+5Yv3bSHb2PwNRIOYQ3wujpzro+TJd29NXgic3NQIWL+xME/kyDVuUS
   PICy14mhZlyPrSAl8wYidugC28XSIs9KzeJGuAKpB06Bm73ieL9sC8B7+
   /aKPUlIDuCTyBHwv7P/1KZ4Qde6WXRqfw8gTbOtFLvWefi4kVIRflqr8B
   j261GWHsecsdO0/u5rLTbUdU+awqnqvjzeURbcQ0uC3oQ6T24Rcxumtzm
   w==;
X-CSE-ConnectionGUID: 0KBN44imQGiqUXceayeSeQ==
X-CSE-MsgGUID: 43QzGO50SrewyTQ8Q3S4fA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6512839"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6512839"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:33:05 -0800
X-CSE-ConnectionGUID: Y2Ga1lrUSzGGkHJ9B8JEvA==
X-CSE-MsgGUID: hfWtjlFETyKFd6g9ealAqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17604603"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:32:54 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:32:54 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:32:54 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.31) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:32:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SH6K0YXgPy5bK7YVw+pAqSVcZpr+hJntp3kcJw8uEJRHwD2c1cWfjDD12MEppyunWlxJcFEMTvikBzleo44Ob7lJpnWqL5Nq9UGZ4FaSNFMT8x/nfEwM8PVe727ulINmJAFPM94c046yIaV8y+s7GDimJqYCTTwjFl7n3pmzxNLTwUQpM6rqyH4QGjW5MJcWel5CbkI3upb1eahQyx/oJCys2R6sTUZuR7JHp0vKfGo+u3fgsngsFtrpPgtnXNujDlO5k8RuQD4MMFLZ93HUsi8Tlk3XwlbngcJAe3DQd2/RfBlVkF9Cfs1sbIt/TEdMosYjh6ay1A5bPQarNEXr0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vB8/qOyGperohc6O4WqjT1IxwD8XC8yyPeLTM4j7Eoc=;
 b=D5dTSz4yFMNgLR1GZXTUDGdrURdB1g+yAnywtiCpiYGcTEGw1ODboYyoBWpOjGWQwHwcvS5w3JuGubUYpHCy0fM0cIjGl8fqwkXSvl+EsGGaus7BBouSoHFF5FHte/uwkt79v0WHTcEsqUVhgGE00ILJivZvQaD9U7jPaqp3LgUNg4p7yIPb3T/zbQG8p4JA2ULoRKbBvbMh0I7hDi++z7aN84yD3R4ofCKTaySXH+LKtW88uXYHrAdfa892FI2v88kCosNNHCN/OQjFKOposOVOB6AcfpzBD8yFB9z+w/SmmFo4g29cnnzbQFamsAn4xyce/N4iIMaFRObgZOvk4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by SA7PR11MB9594.namprd11.prod.outlook.com (2603:10b6:806:4cf::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 14:32:50 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 14:32:50 +0000
Message-ID: <003f6452-e9c9-4a76-880c-a4e1fea5425a@intel.com>
Date: Wed, 16 Dec 2026 15:32:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v4 1/2] ice: restore DDP state during PFR recovery
To: Aaron Ma <aaron.ma@canonical.com>, Tony Nguyen
	<anthony.l.nguyen@intel.com>, <netdev@vger.kernel.org>, Petr Oros
	<poros@redhat.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Jakub Kicinski
	<kuba@kernel.org>, Qi Zhang <qi.z.zhang@intel.com>, Beilei Xing
	<beilei.xing@intel.com>, Yahui Cao <yahui.cao@intel.com>, Eric Dumazet
	<edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, Andrew Lunn
	<andrew+netdev@lunn.ch>, <intel-wired-lan@lists.osuosl.org>, Paolo Abeni
	<pabeni@redhat.com>
References: <20261208080908.109246-1-aaron.ma@canonical.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <20261208080908.109246-1-aaron.ma@canonical.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7PR01CA0034.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::9) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|SA7PR11MB9594:EE_
X-MS-Office365-Filtering-Correlation-Id: fba68362-6c84-49d7-0dbd-08df5b817619
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|11063799006|56012099006|5023799004|6133799003|261021135927099003|22082099003|18002099003|261028144727099003|261021121427099003|261009223027099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: R2QNohWxSHfCgmZDETPajPtF8Hx0+Pt3uMuBa0l5QgOnv9dkLOBb5zpVJTHQHRg1yLlTenRU08zKM1WwFrD0q132ZQG2fY5z3O+1ER6VxA4IiHD6DYqeID/ZNicbaBaB8cEuucxdD74Mge1LIk28SJDg2NodXb4s45USKeinzrFYU7Xo4bzFkwPt1wtXWXbyuSWD+6xO/GqrVGeKX3OtULxM0gw/lWMRcY8+gikynERhW2iy1D5GObnMmwokHKU7MNmQroIw1heXSnCh9mA+cFpw0z/9AGreTMsZAz2QRg2SyPkEAYEhvbtRcI6fd6e0jgsAw9yPZIp9gPfCo7H08sKBqTAa5y6RThm9FDQVCb3y+VRr9aobJIjo1ZdOnul49dTAqHYjjcUldvwHenf5rh2ZYOmdtnbuFmkjVkJgfXMk3LLRqN50X2MkCQ8LXFHmvHKM/W8DexQqRhaNm0zSdrb0UIR7W6kiH4YOWx2atNE57Q7AtG0XgtgAlsXgn5jnNYZ5Miskz0HoTfIPI3BAH8FhawiVUiWnivP1mklG1AC/0tnlnP+T6Q4OdU1H7s1ZaO3EFCFQ8f4HsCk/4MALBVVL4AJscxVLkOk+zyWxr2aj/Z3JWZl89nen1ciEMovF
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(5023799004)(6133799003)(261021135927099003)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261009223027099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z0xha1hwM25SUlNDT2gzK0dYRmliRTY3UVJlNEhWRFJMb09oY0dWLzJoRWVN?=
 =?utf-8?B?dDVUSC90eno1QUJhK0lrVk5Mcno0bUh1Q2ZyaFA2Z3hVT0txT1g5aTBKNnRs?=
 =?utf-8?B?MnVXc0tWQVlVbk5hOWl5WWUwWVB6WStzZXZUZnp0TDR0UGVFVGRFTjRpK1RC?=
 =?utf-8?B?OUF5b1VHZnNLUXkvRkcvbDVBd1ZKck5OZnFZU0FybVZTVUF6anVTZjNNRkt5?=
 =?utf-8?B?eG1QMDdTRHlJaWhGclpmbG02bGR4ajVDNnJXUU5mVXluYnUzYlhERDlTaUYv?=
 =?utf-8?B?cGd1dUpsRWZsZThLTTJvTkhRVjVRcFpNSHhxUWR1L0FrNU9hakVPTFM4Vkdv?=
 =?utf-8?B?ZmYrUUJ6bldoWnpoMCtnN1l4QXdYTWpnUHhHRzUwbDdobytwVU9LWUJiM1N3?=
 =?utf-8?B?ZGZaUDdMVTJEMzZQSy82RlNCK29ad1c4dEkwY1NoOHZkdFV6aG9oTzZTb1Qz?=
 =?utf-8?B?VmIyanRiWXNEb0pVRFZSR0tkT0xtMVZyUDZMdDVQSHV1c2xRMmlZTy9GNTBI?=
 =?utf-8?B?MkJoQVN5VFY3WUJPcEI3VW8xdjNhWFJ1aTRZdm1BWmd3cytFVGVuU2kvQmZw?=
 =?utf-8?B?VGJ5TlpuUGZyRzBzbVFXTjlKTkdrbjZuTE0raHM2eklDeHlyODBsSDJyMlE5?=
 =?utf-8?B?WHBNd0hNcEJvVGdtUUJoVU5HbmV2NTZqa1VlZXF0c04weSt3NHR6TzRsNzR4?=
 =?utf-8?B?d2g3QmVad2M1T0FUL05ldmZVSUhGSnpyNGJQNnE5Rk9zcUtITnNjbmpxb3lw?=
 =?utf-8?B?N0xxc09zNCtlZTZvd204YmZVQmdDZENQeGJsK3luU0VyREs4cGlQcjFRY0ZL?=
 =?utf-8?B?RkJCTXcxZHRRUTI0aTNlVFdvUEp1ejF6UStMVW1vSFFjOGo0YzJWcDhEYlIr?=
 =?utf-8?B?Y3JBQ2pMdmZnNU0wSDJhaDdQT21SeW0rc21OTUVCdXB4enJxSkVlWVZKSDlP?=
 =?utf-8?B?ZmlBS0psWHdQTkJsM3dQdmp3R1JMcGpZQ2cyYlEvL3RWNWhnZlZjMmRmVWNV?=
 =?utf-8?B?NWdKV0hYRUdRRVF5TXU4VjdwSUZJSWNzQkMvakJOREZDRE9CTFVyWURacGJl?=
 =?utf-8?B?eE5WYWtWS20rTzB3ZlhQWUtTWWdwOHNZREx6TndSNXRKaGkwYldRR3BFNkRh?=
 =?utf-8?B?WS9yeDFGd0I5bFBTYUwxWGMzUjlEUWZzbjNaUkZBeXVDM1BZbld4ZGdVZTNn?=
 =?utf-8?B?L2ZGK084VUV0bmpzTG1pdnllZWRvZUorTFRqWUZPc1BTeWowMkdNaUpsUEkz?=
 =?utf-8?B?TXJIM0dnSjFKNUxzeDQ0TEZqdFpLMityZkY0WmxsOWM4VG5BV2lucUJtTko1?=
 =?utf-8?B?TWtvZ2hnNHVhVXFXekxYMm5EZHVnSUFZdlJqcnNiN0k0OXlGL0U0ampuM1FU?=
 =?utf-8?B?Vy9ieUNyS1pocVpWbGJUWkxJWUUyUjk5OWJ3OTQ5QW94Z3VvdmE0Wjl0cjkw?=
 =?utf-8?B?b0IwUWZMRzBPWGpzdnI2RmwwVS8xR3ljaEVVR3BSMkQzN0JEQzMycXRPMUph?=
 =?utf-8?B?a0lFbWlwdkcyeHB4cGx6d04rUlNmT29KZGxMZFpJYzFZRTRld2NocWg5c1RL?=
 =?utf-8?B?SUpjVVFxekNpS05jVzA2MnVxYWhXR0JVbjBZajIxUWpFM0hKM0NKNFBEV0Zs?=
 =?utf-8?B?S3NZVlkzUEp1cTV3azE0a2NGNjNtOEI1NE5oZjkzWDB1QUdzRk1SQkRHVlFU?=
 =?utf-8?B?SlBaOUN0S0Y1ZXl4bTBtOUM5SVA4OENaUHBYOXUydjFORk1wU1d6MFVESUgw?=
 =?utf-8?B?ZGFFd2FGMEhBcDFycHNmdTBYdzl6anEydzJQcDFvZjVPcXZZdGwyMndmNm85?=
 =?utf-8?B?TmZiUXBJRjcyQTFzb3RFeDRGNTdZOUZndDhIbXNvMHpLZkUvMWdiZkk3b2dW?=
 =?utf-8?B?bnpwdzRIclpKK0RKSWxwdkFGUmREcG5Qb0hEY0E2RnpLVXg1OWd3bjBKL0tR?=
 =?utf-8?B?aDltN1VNMzYyTmZ1dlNzTHJ3ejgvK3JpOUpNbUlkbEQzK1pEYlRTTnJGNjBx?=
 =?utf-8?B?cFZYVTNpT2x2eGJGNXV1U0xJbzdoZXd2SERGVHg5SE9LOFI4T0pYeStERXlL?=
 =?utf-8?B?ZWN1dkFaRXI5YllUcElEelNSM3hYTVptbVhPTzlZN1dEcURxR2FaOGhWSlpL?=
 =?utf-8?B?V3NQRlNFY3FBTDU5NFdXRFFjSTdCaGs0TGxvN3I3K0FRb0R6Q1R4eHIvQWhR?=
 =?utf-8?B?emJwZWJVTEtBVTBRTThSU0dkUHZYQlpUbDYxV25Ca0ZZem9pdWZyQ2FGVmc0?=
 =?utf-8?B?RCtVYjRIeWZjVlNoZVRZVk5pamwrQUpjdUtrTTd2RVgyRTM3Z2VSbVc5amtI?=
 =?utf-8?B?T0tYdXdtQkt5bVdtdjU5R2taS2llRmNNeG02blpTWm0wQzBtNy95WldZdXhK?=
 =?utf-8?Q?vEIfT234JerSLqcA=3D?=
X-Exchange-RoutingPolicyChecked: FrgoCG04Tn+Y1DBCAGhGtXkYBXb4Hilpmbrgnxf9PdNhd87UnEcyeBjoGjWSe+SowlAR+9JiJsIuSqOEjnIlP+1ftycCJjp7NmMORQXW1TFQrLDYJMJeK6IW1gPMxrPbNIOUF/T47rdOdsk5NH9qnVHkI4j7iQNimU87GPHh9/I8P1YuMrlzpbubgdVhpPycovVyAnpixRpY4BIq2bCsoRwk3ouk4RDwoql8ZutCRaGpP4PfZgCb3E7oj9SO0YQicg04/GhpdsnohvbQ+4qzpKzXfNdz8wUW5wy9yES19hGNOBRFTr/UX06ydeNOFt0d+zRI14EikuxDw7jg2b3qow==
X-MS-Exchange-CrossTenant-Network-Message-Id: fba68362-6c84-49d7-0dbd-08df5b817619
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:32:50.2718
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bplMxAATvLL6DZRDiEg0TvaFQYrzHK6+yvf07vHsktOqL3pdXB/uezHKt3bYBHJqlPsLTBuw98GXMUzwdueTQ7VMERESjy3pr4QJ7RG0W6A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA7PR11MB9594
X-OriginatorOrg: intel.com

On 12/8/26 9:09 AM, Aaron Ma wrote:
> During system suspend and resume, affected adapters can lose firmware
> DDP, Double VLAN Mode (DVM) recipe, and offloaded UDP tunnel state. On

expanding a bit my last comment, after additional tests and twiddling
and cross-checking with Petr's stuff in flight.
perhaps it would be worth re-posting your series with Petr's fix, and
one from me (feel free to cherry-pick both), one PR that is overall
sashiko clear and fixes (as the main purpose) real bugs found outside
of intel is most likely to get merged this year ;)

I have read back the boost TCAM before and after a PFR on E810-CQDA1,
E810-CQDA2T, E810-XXV (your card), E810-C and E830. On all of them:
- a PFR wipes the VXLAN/GENEVE entries of the resetting PF, and nothing
   programs them again (an upstream bug, not only on resume);
- the DVM entries, the DVM recipes and the package survive a PFR.

So the package is most likely lost at suspend, not by the PFR:
ice_prepare_for_shutdown() shuts the control queues down with the
"driver unloading" flag, as rmmod does, and FW drops the package once
all PFs did that. The PFR on resume does not download it again.
Please describe it like that in the commit message.

For v5:
1. Keep the package reload on PFR.

2. Drop ice_dvm_update_dflt_recipes(), unless you have a readback that
    shows the recipes lost while the package stayed loaded.

3. Keep udp_tunnel_nic_reset_ntf(), for every PFR, as a separate patch
    with Fixes: a4e82a81f573 ("ice: Add support for tunnel offloads").
    Petr's "ice: replay UDP tunnel ports after a core or global reset"
    skips the PFR on the wrong assumption that a PFR keeps the table;
    would be best to agree with him on one call site for all reset types.
https://lore.kernel.org/netdev/20261209143152.1367868-2-poros@redhat.com

4. Split out the service task part. Stop the task at the beginning of
    ice_unload() and in ice_deinit(); ice_remove() is covered by Petr's
    "ice: stop the service task before the PF is unloaded".

5. Then drop the reg_state checks and the rtnl_lock() calls, they are
    not needed. rtnl under adapter->rebuild_lock also deadlocks with
    ice_dcbnl_devreset() on another PF, which waits for its reset under
    rtnl (until my "ice: don't wait out a reset in ice_dcbnl_devreset()",
    now in Tony's dev-queue, lands).
https://lore.kernel.org/netdev/20261102105346.30739-2-przemyslaw.kitszel@intel.com

6. Keep the PFR quiet when the package stayed loaded (no "already
    present" message on every PFR).

7. One Fixes: tag per patch.

