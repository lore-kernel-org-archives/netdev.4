Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247194;
	b=ts9JIAT/WLq67G1LQLmfoJKf4ArmI4gav/oAgLNsvu/+Saq49cXKpOEjhdktF0de/qqy
	 vKPJ7hdLhKdRJdJ0YQ4fxrYo9kSU1zEF0tuNTQzaC3q27BlTJZ1pfzsVBfdjtjlQnRD/H
	 qk1V3LU5Cz14EkNByJ7YdEQo0HRGxv23gcPB13SpT3S7z496laLc3mfrefCXav/fWZOse
	 5hWhqAHQum1WgBIyarGs7lABM7oMPNWWqaEfGsW6UTXgBfstcR1NDHeyhCq2t5MUB6CVj
	 j3L88jQFNwMkYMW3Y5PL3mmxEyCE9aPXIygNzUPPz4MuF7yeDFRcQEcKb/Zap/lgkKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247194;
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
	bh=YlKlfuX/4R8+xBq4JVAbCubAbIMYb1rE8Q5e7YNLuAg=;
	b=eCushDzbZQSzd9fcXikRZLBk6Z1cUxFOzjgY/NsktWaYT+9vwVZBuHkJoQYK0xYA/zUK
	 PODxesCJ4FJ3+9KHpD/KQOngnMi/DuoMDRz63/V/eagcAhBTF4XGhrV7g/Zd7cFuJH1eY
	 iTGUIRBuvKyIfNjtA9NRaP8SUEUKnLdy3PWG8L2Vcd1Uwl+0t14eo9Cr28CB//iwgfKmi
	 cI2+g1S5YOhBsqCRZe/QABCtDqZurWmBnf9mEZx+gvRwhK4fUhnY7bSm/cclSlcSJ0Yec
	 3VpdAJbtif442cFm4WcKB5B8Opj0AZ4OZgPeblQNfkA8IOCWROhaCELcud/AYNVitYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bfTtH3YB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC29606A6B0
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC29606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bfTtH3YB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797247193; x=1828783193;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/aTJaURc6QyOqnwLFg7HqSBlE6X9b/L5GvIESDL8NPc=;
  b=bfTtH3YByN+Sm22kQ7YAnyNtYxkIYIDajLGqPIe5fVcr/VmN0tDsLDn8
   8pm4ZBPUeAdOgWxcy5S3febZJB4rzdjq/8Q4E12JeCEP2ZmxYNVFEIufl
   GfIA1ZlQNXUVJr25nerDYISmJcCqQ2K6i3LHat0lmGuRB9se425uMfNKh
   TtFvioZmrjaJwLKUDBRDDkr+RK5SANWBnQRAVxT0O2Q0kSk0phhynGQlW
   bpluoBQVbEHousCofkAcHTEZvXhGOa4W00LhlNtsT8e3ovuIR5Y3sMPVE
   zkCRgLgA7czk7JcgG/80HqMI8EpTOLZs3V5FUR71GNLaj3+CSgXeJnMs+
   A==;
X-CSE-ConnectionGUID: xl73SDEpQ4mjMRK5LemSrg==
X-CSE-MsgGUID: nyzCl/bITaGkXzDg10hvfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="1020683"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="1020683"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:19:53 -0800
X-CSE-ConnectionGUID: Z3fIrHqQTQiT9W0HMTymmg==
X-CSE-MsgGUID: +H7KcSQ/SdO8tTsYTDuHuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17214176"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:19:53 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:19:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 03:19:52 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.3) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:19:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XZFGjPXvclXbdJoaeV3M1SbbF+m4SgvdhsCCjendQ1CZHAzzc/klnowIndvypp52k6sfntIAfJOarscf5SaZBh5CjgE/FTHOCUrYcF/SWqjtkyYnWDLJInIR73Fvl2omu4vbgJoOFluInBCKHwIIEmAXFRaHcRTd3EVCWQmGZMznEaIUhkYLe+vT+udMX+LjfwSm9GwlLZMW2RDu0Mvs9MZ0I18EBvUryMueNgd55WjTfS2rWTxJWv36gkMarWlJ0uLuOdSleZ9Zc0Jy/MDug+vJuCCqPd36TJMHoeXXiIt7IZlOTs/38ThBpP12aaI9l7sqJVaVr2dUPoGgP1Pjqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YlKlfuX/4R8+xBq4JVAbCubAbIMYb1rE8Q5e7YNLuAg=;
 b=R9h8y5AOIOI9AJHcSX6t5p05IxjNoQb6+yfB0izgOJbf3wuAVFjK+PkX6U1BGyUwTmG8X3+UGKaMTNmVfbONI7UWGFmQK1nf0wMm2qKl6pCnfnS3X9j3E/jEY13MMqlS0SYXkJZDqR6nNCTNLuX11AWFYiBz/Nbu4UBbHktdPAxqriAy2oqTAt3NnC8T7r/v2xTgThogPQfrBi1G2JRalfYczPOlDXMMYC2qW+BXV6S/e2QyY3s6KNpRiIuZyzYGKbyvflcPcgZSjbZq10AxFr9yjMYGUGjfFxeuHdwN+icve9S9/V16wWl93L/aeEOKE9AnWwQFRY1763QP6VlYJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by EA3PR11MB899369.namprd11.prod.outlook.com (2603:10b6:303:30a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 11:19:44 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 11:19:44 +0000
Message-ID: <6777e256-bae8-4474-99f7-fc4eaffda2ea@intel.com>
Date: Mon, 14 Dec 2026 12:26:56 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [net-next 0/2] ice: fix devlink rate tree teardown from
 DCB/mqprio
To: <netdev-bot+sinfo@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>
CC: <netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>,
	<anthony.l.nguyen@intel.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<horms@kernel.org>, <jacob.e.keller@intel.com>, <kuba@kernel.org>,
	<poros@redhat.com>
References: <20261210104933.232032-1-przemyslaw.kitszel@intel.com>
 <179689938939.3307.7908392539885511307@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179689938939.3307.7908392539885511307@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZP191CA0059.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4fa::13) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|EA3PR11MB899369:EE_
X-MS-Office365-Filtering-Correlation-Id: 1701db51-8e9f-4428-eafb-08df59d42753
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|7416014|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: jTS1a94qv5uAhcarfCZ5fuywgU19iJ9Me4xJxUOVPgXse9uRD4WwAtxZydrA6eW2gRwO9gWNPTihz8QzrgKnUAUhr4+DpAassAKbBOq3I/48o4UK2CGoFl5gQo01HvhtZLoaSUjJ3Zi16gMbsOQ4Dxi5qVMij/zuEO84/vK8Xq/fruRKFCzhnzhSxsWz8Jg2nNrCOp3ktDZ5BvJs3htI+e1YjIAQPJ6AlwBW3Jms75Hz3bU+g2FZguzh/16MYUuISRr7KjwqbMAD59QDxAROeoQ4IJ55fMUYfgvBgSQidV2rLwwzxq0fnnyZqMJFL2KREpCrNq18sOHnE1swDV9IEKMbfUtDQXwnooWkliLesfyo/9zW+TPNhJ/rZi5iwejQDb5uVxx3lyB1dJzmaxqQJJoK9EJGKhS/YVm9Mc0gHRaujKM6VLGcOqL6PgIUPo4mGdK2O2jSXcRoUuFTyaK4Pj1lZUfmD0ftGh2U7sxOh/QTbkvAb1QLZERXVPD56d2470hEcYXGTN6QwN0aXYUym4DWEhdAPaV2NA5mWsZw/UBBgQjJwZLGGqLRqXC3tPzhP5pZXvgqk/qWOrrU8Zy3dNkt1vMSxFJGKjzch5gpJqw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFg3UWdQcVRCb2pjc1V5RWNBMEc4cXAzeDVpR21GSFQxSEVDZ3ZPdTNXNFhr?=
 =?utf-8?B?OVdiVW53Tit5R1RFcXNoczFscDNFUUhrSThWaHRZeWxqR1Fjd3B2U0RrNFNR?=
 =?utf-8?B?NzErR3dlZ3VzMkg4RkFkcVNRWHhQaVR0K214b3ZmZjdBRkhURkszUCtodWIv?=
 =?utf-8?B?K1dDOHlvYU5RbTJuSTYzQlJ2RXFBeEhXb0xWVGN0aHZOQTJCT2txWG9MaEo1?=
 =?utf-8?B?dlp2MVNzaG9NZGx1MEJIZ200RXg4YklvSXo0bENDOTVRUTJERjVISnpVblJE?=
 =?utf-8?B?dVAySExWbjdxZmNxQ2NqbG5mTUlnVW1WMXd6Ry80QUY0Y24vcmFMblBhQ2Zz?=
 =?utf-8?B?ZHJiaUNFRkQ2aU1QcmpGUzNZNGNWczNKb3dnYW1Od2RrV2s0R0NnbEh6Qi9q?=
 =?utf-8?B?cWVJRlQ4c0dVd1Nna05vaFRDY3E4STJIVGhlMTM3NExZZ0IxNk93aEthY0xM?=
 =?utf-8?B?YXFJYjIvL1lYUXJLNXBFNEJYVHJrbzRsRm5hSWYvSkZBakVDeEZUYzJZM2NJ?=
 =?utf-8?B?b3hTUDJKSzZWcWpDcDFKWWcvWlN0QnFqMG1rWmthZ2VWMG5LZ3VYV1NKL0Qz?=
 =?utf-8?B?NFpadEMyUnBqZGJjaUVLR3JzK1hYK2dZY3Nnb1NkSG5lVGFRZGsxNHhXUHRL?=
 =?utf-8?B?WU9BVnpIenlrTDduOUFTREw4SDNMYlZZYkhMeU82UmcvaHdOQUp1UGk4M3dI?=
 =?utf-8?B?cWl0MVJSRUttbUYzKzE3LzlaRStia1pJRXB6b3hiWUxMc0NEbXdSMWZyQnVD?=
 =?utf-8?B?SEt6RGF5bDNrQk9JZmt5SGx1aDBOZzRObDJZenRhNkUwT0lXVUtYRkZOYmRR?=
 =?utf-8?B?T25lSlpVVTAySUFhWDNnblNYU05IZXZMT0IzRXQwTlV4Q0RJZUk4a2o4WWV1?=
 =?utf-8?B?V3h3eVZiNW9IRHVWdzNUdFlCMHQ2M1BVdVlIWVM1S3dpa2crU21qMk9kMHFp?=
 =?utf-8?B?ZyszNnI2MkFlZm9FQ2JvazMrRkp5L3RacnA0eDZCUEQ4WTZsUkJDNEFUSy84?=
 =?utf-8?B?M2pEWXpZUWswa0JPdzNUdWd4aGxXbkJMa3pXb082TU5BbEJvaXIyaDJjR1hn?=
 =?utf-8?B?bFdic0E3R3FlTUNCMHpFVmRCUU5oTWVNVlQ5MkJmMnN4WS9qcllRSUwvV1kx?=
 =?utf-8?B?bXBWdnZ4cjBZbE9OYW1FUk1nc2FjYmVwR0c2QkZydU9mRDhHUWlnVkdUditm?=
 =?utf-8?B?dFJHQ0ZnQVJ0aFFaempQQlFHZFNBa0MxSE9xVkp2c3hOa0wvKzkrbVdHNzhm?=
 =?utf-8?B?SCtWVC9NU2lrZk9GWEFyMnhHUm5JdTUwbUdBeVd0cWVlRFBNS21ISzlGM3Fq?=
 =?utf-8?B?eWZxdlhnV0ZlKzZMTWhOMk11R3k5anAwTVFEVDQvVndBcmV1VUcwZVEzdkJ0?=
 =?utf-8?B?RHFZMXpiQ2VNanpCWUdRd05MZG5CdkFKbHBTa2dlZjBYNVdzSkRBSHYxZVps?=
 =?utf-8?B?WVo3b0g2ckN3OWc4cDMxMmtZSGVLQjdWTU5zRWQ3UGdvTEE4L0RMTVREc0I2?=
 =?utf-8?B?WUJ2ZnowbVBMWGF2cU01M3hRSVlVVnI4WE1vWUhvRjAxcmRDMFQ4S3czcmhs?=
 =?utf-8?B?WElwcGRMdWJKS3gwYlNiUTBUR3M3R3poM3RsTmpBMWRuSGhqanpvRVBTWVJU?=
 =?utf-8?B?ZkZLeUVKK216Wk0rd3BZazJ2SWF2cXkvamlNbE5WNkh6bGRtMUFwb0FLTDJH?=
 =?utf-8?B?L2ZYNXZOMlJzZUF4Q2pkSnFBL0hJUnVlSnZ0eGdKSWJJS3BlRWN3OGFjaWtB?=
 =?utf-8?B?bVVTTGlyMkx1TFdsQ3MzbXJXdjNlV0N5K2J6UWMxMWNNUXV6WkpHSC9UdDZh?=
 =?utf-8?B?KzNxczNJdXJFTXJzRnZ6WDVFZU5uNzBIVnRoY1RoV200RFhrcEI1TDhEYWl4?=
 =?utf-8?B?ME01SnMvalJiNlFZMUR1ODdoL0R3K2NHNThNRTR0bFcvRXh1R1pPL2xMUG15?=
 =?utf-8?B?WTdkUTZjVFdGdnV3cTBVbGVXMjdNcGVjTGkrcGs4ZS9YbUswdnNwWHMrVXg4?=
 =?utf-8?B?WUVCeU04ZkR5eTZ5TGx1OFFNNmNmZG10S1VpUVRLY2ZRaUJPajY1Z0E2aURw?=
 =?utf-8?B?RkcvN0VlZ3dsYmFhMk1pVXNhVkNyZUxsdVdHRExUTnFvUnlCOVFyWUxaN0RN?=
 =?utf-8?B?MnlpYmI1dUFEY2RFZUh3cHEyR010NUFHWnBnelI0WkkwRmptd0FOOXVXVlRI?=
 =?utf-8?B?ZUs3TFB0dFRXRXlEUzNBVnNXUUlTRzVlSkdVVG96UkttQTFVaHRxSytKejZi?=
 =?utf-8?B?TGFSbW1tbHQ0bG40L3psNDN5YnQ4N294MlJsbmQ4UCsybTQrQUxBL1JXOXVZ?=
 =?utf-8?B?L1p2V1JQK0E0b2RwUFh0djhBQTVsT3E0N2J6ZjBNcWRBZTVDa0U5R0VISXUy?=
 =?utf-8?Q?iNwtIMI657osLQqg=3D?=
X-Exchange-RoutingPolicyChecked: dm0V7fNHdDGZ6GhWGHjOVN9inOcRl9HfsRvAhp4egktOBks5Ll8MEypLoeoR0gUxXCzJSKr9IIrB65B3eY8LFahdbY7ig+wHZRCnR1N9KsUCVBrWKCdQhCgAxhox3n5uJhEVhWwBypBOp03mV5MgJ8DqSfj+ibDeyTlCvt7q4uXAQzSvwrJk4ChL9/aRNDtv5JkadcmTr85HFysYXjyPZDwhZwWLZ3YItCqxC/cZsGAABH5YorSIz1WrV49xWV602FQNkuQ0S3k4tUifGxAk4swVQrfNyzX/7DyVOrb/ba3A6LKavhStyQCDPNAKH0Cy8Jk8z1XwSbb0llMLql9juw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1701db51-8e9f-4428-eafb-08df59d42753
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:19:43.9190
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 37ptoNukIo2J5D64b+7Fq2kObknMZ4/lkU5sGJdlUIXGHULnGcPqPCDe+vPw0ooH2KOnMm0MqRjy7MP66ULFRWxWJiBU7WZb3aO+tIiDato=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR11MB899369
X-OriginatorOrg: intel.com

On 12/10/26 11:43 AM, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - What hardware the change was tested on. For driver fixes please
>     mention the device (and if relevant firmware version) used for
>     testing, or say that the change was not tested on real hardware

Intel E810-C for QSFP [8086:1592]

.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

I hope not, no idea why it "Failed to apply" on clashiko, I was sending
while based on correct tree, and checked with current git state and it
was applying fine too

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210104933.232032-3-przemyslaw.kitszel%40intel.com
