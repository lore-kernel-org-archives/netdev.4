Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797467823;
	b=n/zyuriylNIkCyDlKFTIUPVksLNl/Gapnc8kSTfj+6SUo+ShU37f13gO+7+QtWxlMOXV
	 b7iuUS5YLbIIuq5/MriiRhruKERzb/fDKiOZP0XyvVmZoztDTL6OJp4giXvOUoRx4ygfF
	 LIizEzi0LJEfUBQdRJQ9xQxWuRNKACiOroUjvpAa7ILhivCFRmqiSbFGuLHUUsVWeS5q4
	 VO551Wj1Da1322LVqqR0e2tJupYeMjzZEhobosBKOFSMPI4NuLgLifHlIlQYGwfWfQvTc
	 VXNjgJiksHuC3TBtF7vl5CPqC0sePLruYC1ckjjpZtfv4VyxZnGmjq/3nwUo1IpNUlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467823;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=JoRV0TP8svAFD1ZiobJMhM9mg0uff7QuBTOoTvLMiu4=;
	b=0+GcTDBpzUgsAIh/SL/DOdfisGBLWqVWcVzM4zpmDfFQJd+fXwm7EQIGeV/UUFahNYku
	 y4Jbd28fm2n3lmhY1cxZDHhuxIwFSIJ4lW2JgweR1CuVDYdxuwfrxj482CO9XWGvzZYIF
	 jl+Eu6bFfCh4uVpzh5/PqammWZRQ25g7wk7PoEqujSdMQIofDnWOFgE4ktRx/Mm8ZNimc
	 gzaxbltC9BxfvVTgcgBupD1/BsOhcRcYgBWxoTuY5e3TcCGvNPhKr5XA/rU9J7nHJlu/H
	 ZuqAgcEIkJVmcSbf29YqtqmpKNzfYn+HIVseya+AQ068U5w2fH1uF2P+YWK/o6mAciA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k5AvPUKz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967AC606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 967AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k5AvPUKz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797467822; x=1829003822;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=JoRV0TP8svAFD1ZiobJMhM9mg0uff7QuBTOoTvLMiu4=;
  b=k5AvPUKzwdMAGXH/Xy6TIgt153U5tBbgX2KukYH9SKg1FgeHWfRBDTfd
   oKXWhaOAml575P+MmQcMQ/eTzmPpcAtTxyhD0+smKY5Y9pDDrADtglJTX
   Ujr5R6aL3xAxk/G1gdeqdYgvKwTVTTE75EtG5oIokXH9tmaFEiKsHvsAQ
   Nt3nsACm6xc+uPz9BW0kmrP/lf3g1f4vH6PckzVCe/XnAjDPqSo6yz4tu
   1DEbFE/PztkqFiufaqgouLJ8MEu+ZPDm9ZO78Xw4TM6OwCSlZgWoGgpMo
   7/+9jCKG2LEclUDcdO5fNidpf5UkiN89tfV/OlhhpUgXzjbFOzB4MliWi
   w==;
X-CSE-ConnectionGUID: qy/DSZTwSsuMSqqzJM46ww==
X-CSE-MsgGUID: bEQm5nR3SqS114d8TjQdFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6599033"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6599033"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 16:37:02 -0800
X-CSE-ConnectionGUID: syxUdDiPQvCJWavzfvTC+Q==
X-CSE-MsgGUID: A7wm6eUFTuCjl2HM8hpNtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17762404"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 16:37:02 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 16:37:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 16:37:01 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.25) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 16:37:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hZ3WDv21UCIhQOprzeXD/u9J8PsB/r1BsrGdDF+ZaAwZlJ7meUAecxDr6PHm1hGv3phxe928bU6vfdts/J5ytePJ8LV4Zv/BJyh1u6t+K0Kv4S16ouLb1P0DEvTU09YxbKnyyEEBxkI7ILyznK8jFnEvEvu9w2OslRXLVvyJWNfrFeSqOgPMJTuLokb+u5ExgMnWuZPtURtnkkSVdmk4l9+x+jUI6CTZZzAEVYpzG0qUv1AvNiFrK222NlK1aZkexOASqF45zVICK8koB03O2JaKknoJOYI00S5Vncq/fVySVGMj+6kqp11GsJXu9lQ761PbnJ762lWF6aGmfy/6QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JoRV0TP8svAFD1ZiobJMhM9mg0uff7QuBTOoTvLMiu4=;
 b=hnEfKGegWg3v0yfpKwzcPvdDotdCqqV9ysszsZ4rPIrhcKVVq5RiKJlWZiIgGnPrID3cy8pQhMfKz2nex63E+xBd9TSXkJ+hNKSvZIiMn0UNMnBbwnlCCSQYiDXo/wt+Glh5sFixcOn598xwlfGbOcVKhCMSNWWyV83mCWtuI/zw6FXS5c34PJp/McKlQ97c81XM5qr5EuFbXQYcsFtuitHRp8t67n//V419BL0TUKd4EA1kyCiOVCZiKscGTgY4Ic4bacUmthJEwdkp7/E/M1RVXN6RI/uz7cC1s3ApjJhxnIF/ll4uNzNpgdT4m7Wqy9JW4ehQJ5SE/SpISUv+Fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by MW3PR11MB4602.namprd11.prod.outlook.com (2603:10b6:303:52::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 00:36:52 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 00:36:52 +0000
Message-ID: <75dc8345-7846-4326-a2cc-f32041282b3a@intel.com>
Date: Wed, 16 Dec 2026 16:36:49 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/6] MAINTAINERS updates for Intel ethernet drivers
To: Jakub Kicinski <kuba@kernel.org>
CC: <davem@davemloft.net>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<andrew+netdev@lunn.ch>, <willemb@google.com>, <netdev@vger.kernel.org>,
	<przemyslaw.kitszel@intel.com>, <jacob.e.keller@intel.com>,
	<emil.s.tantilov@intel.com>, <dima.ruinskiy@intel.com>,
	<aleksander.lobakin@intel.com>, <maciej.fijalkowski@intel.com>,
	<poros@redhat.com>, <adrian.pielech@intel.com>
References: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
 <20261216163219.7ba24555@kernel.org>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261216163219.7ba24555@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0167.namprd04.prod.outlook.com
 (2603:10b6:303:85::22) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|MW3PR11MB4602:EE_
X-MS-Office365-Filtering-Correlation-Id: 19330ef3-1bcc-4d55-9906-08df5bd5d7ea
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|4143699003|11063799006|56012099006|22082099003|18002099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: RUD3nOgj36omNfaFIDa3IZ4Xs+JLawdZi960mjyNyOv0mL0CcwxR7VkzaE+oVVBy57OifwIo8QElIgDw83LAYbBbZtAFmt8lRCG3mGHqkY7K39Jnn2WD7KZ5CC8k8pmkueJyq2ksoyHmeGMKTQvIN1KCgmd87RFo8fCWAfGBbr9cpd7tRp5oPgIcknGGMOpfvgN0oth1d7XTM2CeZ7e0YlKIilM8d8bdOd4tjztLccpiMAiISN+k0wBJrDlRY62qP35Bn8j8qPiVK07Q4TGciBAInv0/BpcwVx/RetzMsAYNuxwYtjBaMhJuiB31ecPXyaXiQDSpZm6PUEQydmyRVv5KeIwia2y/wA0sQKvjIOtfGtvvy0H8pJVpWIEBBWZnlAkUW64xZKCzXY6Zfe7Ez9vf0DQ87yDJAloNUD1V/viPz4XLfZwm02WnLCjCJE5lBhxMnX7RLOQsPlES6iE9/raBhRozl8MYKFC7rip16N6u3FRY8PyyIs/3lE/wfXZ/sTpGJBKz+ilWwSbmP2fTMvpRLzGEtWbOb2bspg9U2ppnRvefXlyQrUw8TzSo6Lr/ML5cvYnKzkQSJxV09JHJLa1hnxa5hrqHSZcImSKNP9FrDhcAkMADUfpzzqa2/ceObxusN2CMcu8aarm1PCO6Q0jN/ILPGcWt/wcKGgMQzE0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b21CR3o4MXBnK29wdkU5M0dNMFFHNHFOZDViTWtpK1BBYnZnakxDLzJteERJ?=
 =?utf-8?B?eE5XdnVJeS9EbktwbTM1R2JwRzFwS0hBdzVyTEFTb3M2S2IvVjlrdm1xNnYy?=
 =?utf-8?B?aHJGK0ZUNnEvaFZRMUE0Uy9XaEZJRnU2UGo0NXc0VkhUZDBwVlgxSnQyWXlV?=
 =?utf-8?B?Wk5oVFpqS2Rxa3AvQndNR2lVc1dNQ2RnQ3VyQlp3enpXSTltUFNpamcwVWNp?=
 =?utf-8?B?Y0ppQmpIVG5ZUlVPTU1ROGU1VGFGVk5IaFl1OGZ3N2gvWjJtRzZkRk9MNHNh?=
 =?utf-8?B?aUNPbjVwb211cTdhQnhJRlJEVmFNUkJMV2xiU0tHN2JoR3l1ellEZ2R6ZUp5?=
 =?utf-8?B?SjYxMVdvT1Q0a21vSm5BL1RDSTFpdmltSUcvclprUzl0WXZHSEJWQVVmS25J?=
 =?utf-8?B?Ukp1eEt4Q3kzcFVaVlhwRDJwaWJ6ZHFxT0tSVG96TlJpQkRLUXM0TERPaWx3?=
 =?utf-8?B?eTVOcmRaVk5yM0pVV01FRkZBbHFBcUZGdW5yVEo4cFZ0MDRFZU9XQUpqclNY?=
 =?utf-8?B?OSs2TElLWllIUWlURjduZmt5dmFKRzFuVGZUMHBqVmozZkY1bWNDZ3pQNC9r?=
 =?utf-8?B?RGVONW1lL3FDaDZac3RXeGdKTVJGSkVVWGtpTks1Z3MrRUcxd3A5VGhXMkll?=
 =?utf-8?B?WlIyVktIT3NsY1c4bXdwNm1VcklHbVNSdUtERXRHSFRzdEh4MkdId2EybGpZ?=
 =?utf-8?B?eW55UDRrTDZDczI5UFFOMlBXREtuanY1NnpBZDZHQjRaeS91aFZJWHFoNmNV?=
 =?utf-8?B?YmRXSEw2REwrSFNSNThCZVducEllbzhWZ1Jyb1d5d2pybFhqUlpIRVdsRHJZ?=
 =?utf-8?B?MHM3Um1KK29Icml5Z3ZUUVNqWFkzUnFDVzNlT0dUY1ExNnVkOFo4bmFXVVhY?=
 =?utf-8?B?NGdEV0U5RjhiWUVFanM4d2w1V0VUcU1xOVVOcWo0QzB5eWt5SVE4SXJ0emdz?=
 =?utf-8?B?NGZJa1YzSUo4Ujg0S1VhaFNRQ1ZYWCtpcEI5Q00vUXNvUGRHc1I2KzlnK3Fm?=
 =?utf-8?B?Wm0ydUo5Y1M1ZjRwR2ZsOFVQK00vVVNTeDRCVTFxMUhha2VxczBqNFlVbk5I?=
 =?utf-8?B?amZHWWZqc1R1ZXNzeE1ybXFsOE12cloxRU5SOXlHMy9HcENZN20wQkZBTHkr?=
 =?utf-8?B?ZGIwaXNvWUJQYnpRdWNTTHBqbWdEeGxDYWRBTnREV20reVlLSkJ2MzhTZ3ND?=
 =?utf-8?B?ZWNYNFZJK29Ib3ZJVEhwQ0hzUFpONEM5L0xnSlRIWU9MSTVQTk8yM1Bpblhm?=
 =?utf-8?B?d09kb2tUb0R3TTJoSzA1MFZwaVJLamIyMlB4OUE2Wm5ObllFR0tqYmRlNTZm?=
 =?utf-8?B?TGxvZnZFYjdlV3NhY3FqOHZxa0xSL0FiMHhVUTVUVXNrc0ZkdlB3TWxPYWNk?=
 =?utf-8?B?QTJISjB1L2lRRnEwa1hZMDRkVXJCWHBqYkxIOTFoN3Ftd0dvc053U0Zwb0lw?=
 =?utf-8?B?b1UyS2RNdlhNamJUZGNFbnhHRlJINFkxOFlQdTU0WjdiZDlmSlVCSitHVkpV?=
 =?utf-8?B?ZWtEdXl3QjRUWEgra3VheWQ1bW0wbG1YYUg4dFR5UjJEQTBZUjlxWXhrS3pX?=
 =?utf-8?B?R2Yrd3dWbSs0V2pDUjZyWHJacUZodml2VHJDTmFnTTRaU1BRSHk0TkRicGln?=
 =?utf-8?B?cWZ3Q29Za0hZL0FtM1NseTVMcFo2QTNHQmtRS3VtYmx4ZWJ3SE1VbVhidzFW?=
 =?utf-8?B?c0VGeWhGZC9ObDgvZXJha2NqUnYzUWY5UU9EZ1ZNT2d3S2pHeUs0NW0zeTY3?=
 =?utf-8?B?eVJrNWdDUEJ3cEY5YXJnRXJwUWhERFp1ZXBmU3NRRmpTTTdQczNKSHV6QUZq?=
 =?utf-8?B?dVBjMkttdGxzZjcwbjVrMlBkdDI4aGVpQXlwRjY3Z1pnU21MVzV6VW4zZXda?=
 =?utf-8?B?N3lybWRLRWlXUzVXYUY4azJSb2NZR1VDU1g5eVhsV0tGcEpVTkpmbmJBNG44?=
 =?utf-8?B?Zng4YWt2bDZtV2VZeEpDbnM0ZG1mS3FTK1d1SFVNMEdpcWEwUCs2NG9SR1RR?=
 =?utf-8?B?OVMyUy9rUzd1cFQwUzdBeVplbUwxUzNHaHQ2cE5yaTUyMW84Q1FtN2RYbHhR?=
 =?utf-8?B?N3ZNM3c0cWF0bWRIUFBqdXlteEpISlhDVHNNZ0NUa0svc1N0bXZ0NVBPUUpR?=
 =?utf-8?B?ampEZ1g0dHpBSXF0M3NJdWpuR2t3M3JFWVArTHBZd0p0MmR4a1dXZUJZckIr?=
 =?utf-8?B?YVVDWklONWhmSmMrd3hhTDl0TDhyRVdoQzZzNjRZbHl6MmlvY1VwUTdjR056?=
 =?utf-8?B?REllZlZTQWNWeExIMkRDM0hYVUxpWXVSd1RlZzFxZDgwY1NmV0MzRzJZUlJO?=
 =?utf-8?B?VS8rdmRySjJzc2pIUVdoamRCZGEzYjVYZGNqbUpDZU9VTjlmcUIxRUd4ZXJN?=
 =?utf-8?Q?ZPcE7jbtsAH30xeA=3D?=
X-Exchange-RoutingPolicyChecked: jb6l+Pcn3TnuF5/JFM4g5UvJm1FlkaOs63rMxlKjdTTwXrqAUgR3e5lL06XuEyyunmhzmTyudOhNpyav7CwuGx3j7sUai11uufkOFhnTibAwffFdTxMR8HHz0SIKspf6/1+mWLSCLXctCqs2XxbT4ziGo2xNDePU5hstj4XevTP57rl1WhUmsaCY8XIX6P5jx320ENNqX1IscjYSDowqZXuRjnCwD6FLFE2xzwmBW8mzfacgj5Y9FmkWLqElpBlTq3n7C46LQ9M+JWqxELWPhh+/8ztJYDOxhFPlL2qpQKYRR0B0D5TcxaA/VMMdjIrSfXwXmu8R/XNynpLRZVbK4A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 19330ef3-1bcc-4d55-9906-08df5bd5d7ea
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 00:36:52.0308
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ck4BajVBJkw1EDofUgtT4hR2uAdV8DE4r66JHB9WYgu5eQMdZc6h8wJd/g8VVsGNo0zlaEd6xyhu7aJpvW2+BmRugc+tA9UIGv4V0SeEfbw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4602
X-OriginatorOrg: intel.com



On 12/16/2026 4:32 PM, Jakub Kicinski wrote:
> On Thu, 10 Dec 2026 14:36:45 -0800 Tony Nguyen wrote:
>> A collection of miscellaneous updates to the MAINTAINERS file for
>> Intel ethernet drivers. Add Jake as a maintainer, add additional
>> reviewers, and split out entries as needed. Update the status of
>> drivers participating in netdev CI and update the Patchwork link.
> 
> Thanks a lot for the split, long overdue IMHO :)
> 
> One clarifying question since you now have both Ms and Rs -
> do you intend an ack from an R: to be sufficient for netdev
> maintainers to take the patch directly? Or should we wait
> for M?

An ack from an R: is sufficient to be taken directly.

Thanks,
Tony
