Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797321593;
	b=VNUwLKDfVhaXJ4ag2uwvYEDOAcnd7Nm85R3jTvo7RoNT3IwOqQYRRMkCGeJwaVviHfSS
	 IMdXccgZnVhzZCi/EnpwOgNOANelaKTuEaRDWr4EH9ja+gIYtAd4zSCI1G648D3QQ3Nli
	 zKx/hjx5luk/0Nrv8vTYTQtHxUoMKwc9BgV7N+ktUs3EwZvFqeYgyye68BEaIZSr/6zyM
	 poajbYyQjuhGmY88hvXqVv8ebCZ0xvP9TcBKuT6gwR2Tp3Np5RMkpTrQrwOLggnew+5zZ
	 AXVaxboLNEANymZz3UeWxIV9NkLAx0xMMtpj755dh/dWzRFysaLikBbYwyCTc+3CvjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321593;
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
	bh=1raTKSwsCgAYI7j4y4DFgtnDcaDG4Nh5A83S067+8o0=;
	b=syOEJh97haCy3cJMSzUxIQpAWKCabhU+3wobD76J/7bIL5Fbw8raY8q9uYIpyQdFjMPK
	 cqz1UOvKLV9upK865z2+fxZjqH0JiX1/QHXY5qeI7SsEw3fgo76ky+k9wvoTtFjEOv2A1
	 kxMu5CgEdiNMHFpz2941HWM7QoVIyQHMH86DlCXThfzYHprBQa6JJcIPItOZ6ljAJ0/Ds
	 gKLAbjZBd+ONkg4bqhTebPhr8nt9MKHY7qRiHcYoHFcJzLOjts/baY+vGxHW2hWZi6Y1c
	 xyfzQfd+hqXatAKiexNVgquJiHkBwrfMy1wieIGFF5A2X8vosXd5DjNImAjwB3e7jaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gtlmdpni;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329AC606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gtlmdpni
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797321592; x=1828857592;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=1raTKSwsCgAYI7j4y4DFgtnDcaDG4Nh5A83S067+8o0=;
  b=gtlmdpnispZ+gKsMOJMKKdESY0xHk73DOSgs+zaKzTesxbf1qu90FDd8
   LR/8bnepqMyCDvc4LqPC3eR3wt1ITPmeBtLL7Qwpbf6ORgPnXlIoO+IDX
   Qr3kfjzyNmxzvqJGgXDG76S3crXMFaC+n4YhLpGGBwp15bWohSVFDdUTh
   quyRPsO+YnzTqfL6DR/l8iyNAtgdlm5+mSYCWy983JJsqH4ch2y33Y9Ft
   rMECQ3Ckc/rXKweRMe7niMXPzB/Qf66MKKpv3Zso/MU1F8ODV8gs0yEZC
   swIITTmvqJAPzH1YslzwNP4J3r8YcM9H7PhoXhWGSDAHHTk38kPt6fsNh
   Q==;
X-CSE-ConnectionGUID: g2mmFrTyTMKoPl9PR9IxAg==
X-CSE-MsgGUID: Fws47WbORr6o2MjGmAWO6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6361855"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6361855"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:59:51 -0800
X-CSE-ConnectionGUID: NxAL4mWYSB6PyirnLCyEjA==
X-CSE-MsgGUID: BVYcJXodRpSSOwIR4HigSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17076979"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:59:50 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 23:59:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 23:59:50 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.26) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 23:59:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PLWN8D2QwuTLPBsms+O+QqgTJ5s0VhtlrQxGHKqirwRNLf32bJ3gNYNcxZhLjKinfMjHJ1gq1TIc2B4oB6Lys57z+XDlgMcy/tycAhiSQY0e2yQubiU2x4S95traEjtLJx5syQbRwagmD6VIov+/NLx1yrTfFa1osdyFUN5Igq5Gd2jNZZ8/Emp1yu1YaM09uBxQLOs+dQceqQcHuVlczmT0rpKYJz2EdtjGofX1TBnn+4f+evITwNlVHbZR0aS1T4/qpExha52nIqvSo6ZV8x0kkDwWy0hne3DL6PTFACZFXQva+uPn7uszOYUl/yXOxub9ArjWqXcGWSsE0g1Nag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1raTKSwsCgAYI7j4y4DFgtnDcaDG4Nh5A83S067+8o0=;
 b=SP+kLEXP1OCcGXr1uBPrbDiTsu82VB1eudYn9VfNlLj1IclyTjs2yFCPomNnIyQZ0VnEANf6zwnMRo7U0f4/vAevTfnV/rDqEOdb7f1SMFEvBW6MVvM6OjGxusrMjMchoF7sbWEEJtOSBnDOhfbSd+UX2l8uuyDDg5LaqmMIcPG6TNQbQHKPZTH9c7bkQB0w5sD6CkBXPrg5U4sQ8qfudyh7VCowbiRXWTwPCb0/85KzvzSEVzCdOSJbkvCfnVxR5KMW2BCd8q9PhxKEBPjmzSN5jgr3aSrhcAyRqkhtKFzv2oJpRkQ6smUjhcvF2TY4P2YqGLjqIYxmfe8JUtemMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by IA3PR11MB9085.namprd11.prod.outlook.com (2603:10b6:208:574::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 07:59:42 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 07:59:42 +0000
Message-ID: <67728930-e28a-4b6e-9aa1-2baa615309e8@intel.com>
Date: Tue, 15 Dec 2026 08:59:35 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v8 01/15] iavf: keep RSS config across resets
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <anthony.l.nguyen@intel.com>,
	<aleksandr.loktionov@intel.com>, <mschmidt@redhat.com>,
	<edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>,
	<jiri@resnulli.us>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>,
	<jedrzej.jagielski@intel.com>, <anzaki@gmail.com>, <brett.creeley@amd.com>,
	<poros@redhat.com>, <donald.hunter@gmail.com>, <cratiu@nvidia.com>
References: <20261211215053.87951-2-przemyslaw.kitszel@intel.com>
 <179712485231.3136.11942023906471674210@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179712485231.3136.11942023906471674210@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0349.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::14) To LV3PR11MB8508.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|IA3PR11MB9085:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fba333e-f4a4-4493-7616-08df5a816022
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|7416014|366016|4143699003|11063799006|56012099006|22082099003|18002099003|10067099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: sMT8GoubyaJGxq3zmF8n2RIg6hpmhFSH78SU89P82gunJpdZf6zUSsHaF9VbPmguc9vtS8h2eaRjhpZV+5c24vWk5zOzpYeXUxiiPjCe6S53YUctr05KaGfRW2/N4yRG+nftK+PpZ3gUpBgbAnMU9FJxviMo6WVO8ExeoyGxKHsjulVvWknVZ9jP675rS9iitXyPT+DcAf7suBHBcNH/XZEnFe9/Ov8w/Baqz8nGMvu+E4c8l4kvUYGmLlYSFpr4v0dBxpyhtnlnXgP6JFS+W9o9VUD6cFf0YR6lgfUrkaXkzQ+SEeyL+IBgoKx0IIsvhXrwj4OH+YnYZnMWHZnyV+59vIkz8o/LQn9Se0zoIIV5S4WtMZuWYFdpG61As8YXPNzO5t8TlAfhb1Z/dDpW/gykzOv1z46ihcaDTh2yL3DK+dGy9zywWJErgzaHzoU8zoxxdb9kdCm6n1J3+sQ9Mmr3hlwVqohItCcc27GQA+H+lI7C0OoznzU8w1C262Ra6lfCxQ29gonjclYZcmrGO+GRACdux9HlRFVpMUOKmMSPk4mEU+Hbi9N/inqV18b43o+M84uRQvq2iLn6YYsItkcNLJAlH5bPdHQDEUOo6PURUMBYeif4QWE9zZCOHudiV1ESLCju/pSmFD5mj//4DnAmovITuno84pNES6ZgpfY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(7416014)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YnM1Mnd4MWFxSjZPT2JsQ3dXeXoxZTJveWhIcDRjWkhaZld4b2dIbWRnODZT?=
 =?utf-8?B?ZjREVlZYczB5N2lBRjgvYnZ0S1hsZDczNmZxOEt0THJtUXN2NC9yL25STFpQ?=
 =?utf-8?B?RnZYaldMZVl5djBvckhSaFFteU45ZVMvTUpCWk5xa3FjekFYVUw4YXVKb0Iw?=
 =?utf-8?B?SEN5ZVNLejVjeGFqZlJWekNQSUxJeDMyRjQ2cURZZ3B2ZG1IWG1EYVdrRVdW?=
 =?utf-8?B?aTVsQjY4eUVCMis5akY0eDl4UHRydzZGak9TT0V4ZDZxTWxjaWZMVFA3YnpR?=
 =?utf-8?B?SzNneitTb1loc1EycUxJUGRVZmJlTHJvTkxPaTRBNlMvS2ZqcllvS3hNbG0v?=
 =?utf-8?B?RFZuTWt1Q3gwRnhibGRBdmx5RXByMGVpRktCUERNTDdJYXJsUVVpYlhGbDY3?=
 =?utf-8?B?dzNBNkxtbmJ1WEFYL1hIOTdxalRrelRLOXdCNEQrTlQvOGR3QWwzKzJzcG15?=
 =?utf-8?B?eHJGYUVuck44djdHdDJUWkYzbHFNMjRGSDRBRVZMVk9RNENIRUJCZWwxV1lI?=
 =?utf-8?B?VGxWM3p1cFFNUkxja3c3UUc1ZGZINGlYWmEyeU00cmFwUGNTNkw5MC9aUXAw?=
 =?utf-8?B?dDdscWx6bTN0eW4wNkdZUjJwbzZoTHRmS2FDYVRzQnNvYlM1cEx4b1AweGdQ?=
 =?utf-8?B?eEFOOWhBVXQrNU5SYTYydjNSWGNJMGNXc0paNWdpcGViWTQyckJlVTJObzlk?=
 =?utf-8?B?QnhJNDFUbHNVZ2tSL1NBN1VnMCtnaTFic2xVN2dEQW5NS00wM0JDelBBVmZw?=
 =?utf-8?B?TlB2akZUallnV1BqeEtUT1BWYW0zbGhBaEJLQ3U0WlhxZnAvNGJNNTY0WDAz?=
 =?utf-8?B?US84QjY4NktxOG1vdWk5V21EeWYxOXJkUnJobzRRY29RZlpVVWR2a3R5TENO?=
 =?utf-8?B?bUtuMHpQZi91Ty80REx6ajhndlJ0aDFtUmVYbVFqd3A1KzVSaGg4b2lxaDQr?=
 =?utf-8?B?VWxnV1U5UTRveFhmR2tpU2Zpcy9sUUp6TW05a2pMcXdRS3RlMys3N1ZmVHR6?=
 =?utf-8?B?M1dmNlBXQUVKYm5JdmNUclVGY3dxQjlKMnNVdWRJaHR4dE1PdzRONys4NWc0?=
 =?utf-8?B?a1RoN05VVzNnWDlFNzRYN0lDV3ZhejVsUUhCVXYwaUhmdTljOUZsMVlMMEJ4?=
 =?utf-8?B?RTk3djVNVjVGbmZHbWVINFpYbGliSWlURU50aVd5TmVLV0QzZkhlL2J6OXJD?=
 =?utf-8?B?SWlwci9tWHl1NVMwangzLzh1Qi9YR2hKZDkySTM3ZDc1NVgwSWk0MXYzZVpL?=
 =?utf-8?B?RnpoWmdaTUFjK0dBVUFwU1dwcGlSbEJrcENJbFYwQjdCNzEzQ3RGandNL3Bu?=
 =?utf-8?B?NGdWN2tUWVF5b2tjMDdDT2dmQmVjODdFZitiNG9oeDM3L2ZHcVVWYnBqS1NU?=
 =?utf-8?B?SUpZaDlBU0cxSjEyb2tWa3hkQSs1VXd6cU9tTDl1SnF6YnMwazVGRm5tMXRv?=
 =?utf-8?B?WWg3RXpnMWQrRGxBTkR0UDRuMGhVYTkyK3lmaUViTzNXNEh0V2Z0VU9vQWF1?=
 =?utf-8?B?bHVuVCtFSFU2cDhRWGhkcU1HRm5yZnBpUE9zcGJGNzdMeDBaZkhPdHFUNE5z?=
 =?utf-8?B?S2hSWGQwOU5wenlqT293S05zSWxnYS80QmNrcElrZWM4TVVpVGt2SkhERjBU?=
 =?utf-8?B?aUFDdkNEQ2N5UkVPM1dNWnVVVzkyeExUL29LNnF3dUVrNjAwbFQ0anhGR0Yz?=
 =?utf-8?B?dW9ocWVMTmhlYllxN212blJ3U1NKdWpuMjNpQVBISHM4MzVlSW5MV2U5SzdO?=
 =?utf-8?B?cnUyaVE5ZEpqWmpWSVdBa2hnemZWUFVHV2UxZVNDa3lIVE9HcVFsKzJhUlFB?=
 =?utf-8?B?Um5HdUZCblNRYzBBUldnOHM5SmdLYWpoUTVGOUZjTEhvZkhvMm9yOXdzdU01?=
 =?utf-8?B?SW0wMjFjdWt2NEltYU9rYmRpdFlqMXBDWWRzOUdFQjVQSzhxRi9LSW9OeTls?=
 =?utf-8?B?ZkRReXVIdmtHdEdySVVVa0MvL09UbGxFYzJXaXI0d1YxcDkraFF0NzA5L3RH?=
 =?utf-8?B?YjRwbnZKOTlhSnF6cUhjOEdxMVpsNS9VL0YxQW1aejBIVnM3d0tlZThwVm9s?=
 =?utf-8?B?YnZBNVh2MzM3bEdsYjNDT1FFQ2JnS3dwYnlIMW8wcVNpU1cxQk5QVnVqL2ly?=
 =?utf-8?B?R1RkQWJISVVvU3NEWllxOGZTaTA3c1ArYnNlTmx6eVUxNlZwQVJCOWIybWNi?=
 =?utf-8?B?WDhibFcyQU1UcGF2MmNLRTR3T1JFeHhVcmliS3FDMzdCSHJZSkw2cVhtdW5x?=
 =?utf-8?B?cTc1d0cyUDExekl6KzVxT0k5SmpXb2xCUGxSQ3hIVWVTRVc4U2tZWmVmRmFW?=
 =?utf-8?B?U1RXWWlUOTJTR2tESjJqcGFjWnlGK0o0Tys4Nmxyd01RSnk5alhESjRNcUor?=
 =?utf-8?Q?fcrmGZlvoqIDDiBY=3D?=
X-Exchange-RoutingPolicyChecked: KH/uNW00CX4ntP4AdX7zTX0eTFDf8rFgGiuhmyCMB4AoPGcdjjqVXvqPmUDH1xiVUpsUzpULD36ZWd7H00ExRCMQkv2NTzpdWmsAlYvxWc2KQJM8Td3KfoJncrs2TSXQJvhSfhcbTQX8AQs3wIBBKzVKmLXXIm/jB7O2v4dqoSxUqyAs1Z0gkfLk7zKfchanozUoPDJMU0nPME91v5oDLu7qDp7dKNavnvyQcmHNobh78CI9OOkzyuccU992HXEs26uHQHp1CDET7lDPXn1GUZKQvoSNZbmt2QQAfcVRU7fzsPlwPfi1cIGaPJAsHqUYfvFWS4kiKqf9bHGWuBNOvQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fba333e-f4a4-4493-7616-08df5a816022
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:59:42.1902
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VkdNs5cIfavkNhAtBgu/oOMuRpz0TYBWuw1PRaOAaocb2cMDKUgs4zVvqPZ3Vr7SYf6km8DUnOsWdPwUEGIKa/r7OHxFuIly/fdJzb3A6g8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9085
X-OriginatorOrg: intel.com

On 12/13/26 2:20 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The aq_wait_count part of the fix is incomplete.

the worst thing prior to the series was a 5 sec back-off and init
starting over in some cases, now it's the same
I've cleared the counter in some of the cases it should be cleared (my
new code), but have not cleared it proactively everywhere

> - [Medium] iavf: IAVF_FLAG_AQ_CONFIGURE_RSS queued on RSS resize is a no-
>    op

IAVF_FLAG_AQ_CONFIGURE_RSS being a no-op: pre-existing,
the iavf_init_rss() call was lost in commit b476b0030e61, and the two
existing users of the flag have the same problem. No in-tree PF
negotiates RSS_AQ (iavf asks for RSS_PF, ice and i40e grant it). 
Unrelated to the series.

