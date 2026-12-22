Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955106;
	b=kLHkZ5/70KtctU3+W6lyuFsTuNg8A2jCEqa57lLzAhmMsju3yhwJ9taCFbCgp4VxtET5
	 VL2NkAtA7p02S0673g0jWfsj0oN0wfpx2vsqMBMHXMKMoOwY+spnlvQWSIfOnIQBRewtS
	 TaGLbAHI5cihvNFGTtU4omjC3FZ7y7IrxmlUAR2Y0jZ/7U/YXiHXBik2ZRLfK0cgRM6tm
	 om9A6v55Gt0NBi2h/lSVhM9PIPVPSwwV23WkxGcopZcTk8b4v3SMoTaQgBcBrfGMxlRKi
	 ebbqSmdSwjk05vohDwrU8A+djxP2IjHAIekFIA52R2Yw+Ea6fQPcNG2VWUT7ZiDHkhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955106;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=izrhOFfZRfN5YnBXPYvr/JOiltZr6qT+ex714oGQ1go=;
	b=42B3x91b0lFFJhzMVsy3rUoFYWqooVxk9VxWf1HXMNd8ENjjYIDukipzEIqyWR7Oxrwd
	 tcNZsX0NzideubJz1lVbQ9shHJGvjolVZyoOx5K1hcK7MEaJK/HjwMaahzMhDGqtLz3AI
	 fMjY4Oxo7fZvdWyvbCqBoS5Ajqi+NOmNY4WksTPYobMZF+9iAxXCnmM8qm86xVwXScCtN
	 C8tMuRgFZL2APOFPdHS6NvWcu9iveJWOufr3ROWXSd6lKCndzL3JWCBbz/efT2vreIWVs
	 FFFstYWkjO3NoLUCBV8jX1HwmBcBj7ixy2KI5XPyb4jZmjjWJYt7o2E8lR1dE2bU1Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B6PI644r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CCB606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CCB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B6PI644r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797955106; x=1829491106;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=izrhOFfZRfN5YnBXPYvr/JOiltZr6qT+ex714oGQ1go=;
  b=B6PI644rhZ7KODGF5kgOHpEj+C4H+uO99qg7YYd/bnqcZrL1feQopaDy
   e7HLEHtOlUioK7EulkXRjhqQVhrXXgyYtWxudT5k8N4ITnqtmPszI0Ndq
   sgHHRqAeKdc72LfvKP3NkfOku3ylegqQKlpELSazA7zwy9vbcctuLcP8q
   KsSaEjZ5V85S/P9hefXldvH2AU7nF1tR6KBghlR8UCOrlPaZoZ+Pgwag4
   Kw4x3Wkb5qNAk1aCH3dUtF7z3TYHRems/UqxVKxq+Ad5aX+8dHStYXwdw
   PUVLm/7nCKoYykvGupBkHSl1Hqzi2YranXiXlLZ7dc/AKFPZxeMXjPl6O
   g==;
X-CSE-ConnectionGUID: PkPqaeTLRmqhq/D0xOssGQ==
X-CSE-MsgGUID: 09krAwE1TGiIQCrBuk6w5w==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7026683"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7026683"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:58:25 -0800
X-CSE-ConnectionGUID: mlsxz/i0RXO6McYJDD3Zlw==
X-CSE-MsgGUID: esE7YfCzQwCDR+rOsXIOew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20790817"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:58:23 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:58:22 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 07:58:22 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.28) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:58:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qJj482N9B4Aeny5inKNy5AcYyzlPOsVQ5qW6SQtTLbNa9DXhkcwYbUZP6PkQmhERgXuMhPpNGT6Xh57W0EE5YZFcLf6UUCTdNPV9heebMYtc898bQ7u+3Rf7sgbIzGimUzeBn2xagbv6vErzKrFJTV+dawF5rnmj4ehnjRkp0MHe09K12cfvmNm/mjYLVlHC6wiTvoTrTktppwwYv7HFcjKH2Yy/0bgdUdR0sM313Xr8GeSlbqJbfUk90QM5vN55f/TGDRwIcpdiYmec+BlohKEtyfskL9FXarb0whfXpTWx47qNqmO1eycEws1gqMs8sZyX7G53PwA8fon2XDKpTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=izrhOFfZRfN5YnBXPYvr/JOiltZr6qT+ex714oGQ1go=;
 b=mNXxtxYmtwkpCP3JwD7Sa76Q1pjQTa33ZMgAuxtrKw4tA9DZPz8cla6OdZvuApS+H/eAEH0HW7j5ks5nUXUxn0VqXjW/jd/tt8vYcsIyBRdKwYdUSP7aDzfCzCn2o44kYWilgp3HOaJHDPbrWUwsgyRTtB3s8kVjjI7UPNgQCsEWwrCVRcfN7Z4H8V1oMcVyYD8eUVJjBXYWJb6ssvICd/MQZU8SmNm5e0n/CQOOXnRWk8N+8tBCWqp2pF6cTFF+etdavOYWFHR4vG1X12Ds1eXP7UFcfL5DSWViemsRpApW2++4tzx1sDznOWnvBTTM9EZbbJZKFLC1zGjShWM8KA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by IA1PR11MB9469.namprd11.prod.outlook.com
 (2603:10b6:208:5b1::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:58:20 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 15:58:20 +0000
Date: Tue, 22 Dec 2026 16:58:08 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Michal Schmidt <mschmidt@redhat.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
	<jacob.e.keller@intel.com>, <aleksander.lobakin@intel.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <tirthendu.sarkar@intel.com>,
	<aleksandr.loktionov@intel.com>
Subject: Re: [PATCH net v2] i40e: free the armed xdp_buff when cleaning the
 Rx ring
Message-ID: <ayqeENELvw2HEyJV@boxer>
References: <20261219172829.153772-1-mschmidt@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219172829.153772-1-mschmidt@redhat.com>
X-ClientProxiedBy: DUZP191CA0015.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f9::14) To LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13)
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|IA1PR11MB9469:EE_
X-MS-Office365-Filtering-Correlation-Id: d7d1c07c-b8c1-449a-9654-08df60446641
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|261028144727099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: BRX2mndxEyrQx6l0i1dwWF5xWc6SyNuwZf2OOLFUYpBmCk9lBP/ZkYAFViAa9HnawVMUXYqCwJRkL1nh9iLPxFrhc8TR4912yhwHnpVpfVAe+fYcoaPix5fjfpSRxORkpDUq+EKxGU3Hm0EjhWZ3hTYa3KNvzX6cJnPzVoL25aKpnGC+q6NODjIyibeGR20N9zc28zwFSv0egDE8o/KU2pa2ewjWwC2Y2xeMqLOscE1WWE2n8M0DiMOwuDLgjYwf1jxz2mC1f4Mo96bCHdSQfVT+YLS9CX1f4hNZhMrpaceXn0sUROgRPD3SW7mP6wAOf/BgCnizuu3LUMr7rYhZqnX02Wl60/1NV9OFlSfFOofTETIAdoAKuOXigq28OGtzcLuaXlyM6uAO9mmQQ5pQHk0qf8AHybk4oQwMcx1gCc3CeHqoue/nywyE/oXKiKE6gfGmojjWDdNA9FeJJCTLBKCWjKgIBqj4bDIr1F3lAsfkenGDn2jn/n3IX+dgd1IRqcC9JOWA86vKovvEVPZ01W4Hnj5+M42B0C2R1MO/cTczZbmoxV398+xfUCN4W7x2Pt0qu5bZc5BjE7JWWJ8H45TiyL6sw9rbGX9y1y6e1bDnr3x5Eb/HQTeBj3XqsKXG
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YqV6O6kTuHB7I9YEB7Pl+pLrjViQsczqc0dn8/qBfz40Bfxk9u5O7KvBmozn?=
 =?us-ascii?Q?qokI8dEOZ0PITao3/2+xAzT7zlBDw2+K4KHKi2L82ROlsXTxk5gXsCaeO15s?=
 =?us-ascii?Q?8nFafau21SzLL1ZUV6x8pq51UatPwGdJZ7vMMH3KyRbANn9/KfWfkW6jA3hh?=
 =?us-ascii?Q?5xPn/vwWTmrFCI2WsPy6gEAVZ+Q0jx0ndWxL9N2+T/Fht/kL0JEqtNx0Wtne?=
 =?us-ascii?Q?Y+NKz/A9A3rdw7St5hp6TYxUwT/FQVHwpSmuFmvvp5o1WqKrZEITY5LfPd55?=
 =?us-ascii?Q?wJdYWJ6jDEid7vxQiCobCuARi+kwn7xXeZ3rus0+5VpwUwGdybliwH5+UM4Q?=
 =?us-ascii?Q?96EiccpVbmCyTN21GZCcSuzqEmTEYWBqqx76xFLDLuoZO7+9G7N6mDNAAPEO?=
 =?us-ascii?Q?td7bQ4antWlL/WtiGwX2dxmZOapckM75lowL+zw77vPSsI+kOrNmoHi+aWkX?=
 =?us-ascii?Q?Srh12PV8/R+2jiWr4tnPiwPiyCcTkgYvPqyNWVshO/e9mv9B5czp9+mTgB9T?=
 =?us-ascii?Q?cuaSBILH25Qr8l54c747OCTc4wh4TeVStbgasGoJyFEJNBPgAvBtQuJy3RVl?=
 =?us-ascii?Q?pFNx/RLw5gnrKSBHkiO08sLcRT2Q4j5PUmjJTgKi4DL3xh5Wmg8C27jNdA5E?=
 =?us-ascii?Q?ZxbuInqcgAuYeAvbKa46woSpx9kuOO/F8G9UCDyoBV7W8gfhV3pWeiRWuaIJ?=
 =?us-ascii?Q?w0hOg1ziuTJH77Ddnzct9fSwv3W+aiP62XcifLd+GK00CNfvw1TdQjl5kPNM?=
 =?us-ascii?Q?eu+CgqCRqbTDil1Cm20/22x3TbiYNiBYwfzT2MkEQE+4rmz6WJgSx+KrdKCw?=
 =?us-ascii?Q?IXF0UpBYWaKvxkvxsy5ROodmivQWx6xzpyutgjTH6CQQm9obhc023z8MIPzt?=
 =?us-ascii?Q?qm3zrnwmWhCCwZxU8NfLfrLVFor8hZ4AQvtOUS9m7oiG+B8c1kuxtIdUPxVH?=
 =?us-ascii?Q?aoEm5MdDpBJnMJW/YPUKWiWdMVUNDdgF+ltpiNVsVG2bnJrCfi55iHafKvoF?=
 =?us-ascii?Q?p2wt5vqYjMESfOZX/J5S/455tlFHlAtbZgJ7c2B4lAfBbIVbod6dmHWSsnZI?=
 =?us-ascii?Q?Y51czXmC2s7jV6nRHVVgZS6q8LkLx5AXdsXulhjBhJEZGCNHL9sa9birLc82?=
 =?us-ascii?Q?gXcIM2EeFV++Fz913Nzb3YD7un0MoLE8VQixMFXwV074viEymdYtYMALh4B1?=
 =?us-ascii?Q?o/8ERx6/IAUd2xxNzfIfqcKik4t/RrGMRcMZ8Ns/QMomUJLCInHsfY/ACzCK?=
 =?us-ascii?Q?17vLUbI0HNz8sT+277dRnw7vjx8UGFJHeX689UkOGdpwwdHIZneVnadho67c?=
 =?us-ascii?Q?ZyzrrDwDdZwcw8zzRtcXNAUzQrbJmtk9hVrhC6+dMcugmNTQW3Tb43odXr4b?=
 =?us-ascii?Q?+I0MGjy9oX5YdR/fQcer71JlUzg2ilItjj6G7RqfSESHd/8fz78X0U0U/NDC?=
 =?us-ascii?Q?0MfKkM+rmm5ge7pCYluC7AmB9KLJG5MVJx+GrBpkD2gUiA8PBEA0tXVUbh1c?=
 =?us-ascii?Q?0+ECkaiSeHu2Klxlvd3sQdmvUvvRhLbbpwCohL15JeV42sQE3Gvq7CSWjMMY?=
 =?us-ascii?Q?OfOnT9r9ai5c/3OrReYBCwKnxT3aXfjrNAZDD9AsWGfPdIOBV5A8a7n8Xbs5?=
 =?us-ascii?Q?qXxE69cVJLpXRG/K/6bGQvsJURguTm9OSQ4gFwmBEG/vmJ41lJqxKeb7UyRn?=
 =?us-ascii?Q?W/QyuFfcb1nTWSW5dUR/WwIQBV0P9Z5PSjDL0Yn48gdMPcnKKAfdySCnEgkN?=
 =?us-ascii?Q?03s6xxtMKpROiXmc7U1pSqnk9nPzgzk=3D?=
X-Exchange-RoutingPolicyChecked: EAwt6gQ1gbjnC2oiPrSIInISBUBrmtLp/YbL1a4gafIKGhgF2sP/xvdjW2hiMePuetimEYzwUoe6zy3aizLIRx1GT4CtezBl65jXX+IB8a8yToI8I+h1MmJQu6Xq9it9aP2fe1WtAn/0hUyWWSq62OwmWTbt4uGjAdfwZIUXxOMOhrO99Dg5tYr5T1IWZ5jkaga5md+rbEF1vmd09kqGBGlzQuqtZwgQtafh0WtBXCWGoz44v00BaCCjDlsTR0JqhHXvGlExDv6C2dOupiGazNTWDymHqyef7CFRrwWlYQQfZk46HRzpM9WMuIr3V/naEhunW2fwpQ46HW+K9Z0/AA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d7d1c07c-b8c1-449a-9654-08df60446641
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:58:20.0987
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xjOO8vgAzpzuOxbkf1nTjcifwB8Th/UqJCr2eTDYnL6ebwxBf9fSRBt/WdsyNXVMVlVQAGw3XKokJof6Nk8URr9xQzx7vmYbxuWuVTRJXzA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9469
X-OriginatorOrg: intel.com

On Sat, Dec 19, 2026 at 06:28:29PM +0100, Michal Schmidt wrote:
> i40e_clean_rx_irq() legitimately exits mid-packet with the ring's
> xdp_buff armed ("if (!size) break"): the remaining descriptors of a
> chained frame are processed in the next poll, so an armed
> rx_ring->xdp_ctx.xdp across polls is by design.
> 
> If the ring is torn down while a packet is pending (ifdown/ifup,
> ethtool -G, MTU change, PF reset), the drain in i40e_clean_rx_ring()
> drops the pagecnt_bias references of every Rx buffer slot, but the
> reference that i40e_get_rx_buffer() lent to the pending packet's
> head (and to each registered frag) is not accounted for by the
> drain: the head page is left with one leaked reference. Nothing
> clears the armed xdp_buff's data pointers either:
> xdp_init_buff() at reconfiguration only resets frame_sz/rxq/flags.
> The first frame received after the rebuild is therefore misprocessed
> as a continuation of the phantom packet: i40e_add_xdp_frag() writes
> skb_shared_info state into the stale page and i40e_build_skb()
> constructs an skb over it.
> 
> i40e_set_ringparam() can also resurrect an armed xdp_buff that
> points at freed pages: it clones the live rings into temporary ones
> while the interface is still running, so a clone can inherit an
> armed xdp_buff. If the pending packet completes between the clone
> and i40e_down(), the pages are freed by the time of the copy-back,
> and the clone's xdp_buff is copied over the live ring pointing at
> them. The first frame received after the rebuild then writes into
> freed memory, as reproduced on net/main v7.4-rc6:
> 
>     BUG: KASAN: use-after-free in i40e_clean_rx_irq [i40e]
>     Write of size 1 at addr ffff8881d6297ec2 by task swapper/8/0
>     ...
>     kernel BUG at include/linux/mm.h:1189!  /* page_frag_free(),
>        VM_BUG_ON_PAGE(page_ref_count(page) == 0), from skb_release_data()
>        of an skb built over the same freed page */
> 
> The same signature was observed twice in an ethtool feature-toggle
> test under traffic, originally reported by the Red Hat QE team on
> RHEL 9.8. With an instrumented driver, the armed xdp_buff
> surviving i40e_clean_rx_ring() and the misprocessed first frame
> afterwards are directly observable within a few ring teardown
> cycles under a flood of chained frames. A self-contained
> reproducer and the instrumentation are available at
> https://gitlab.com/mschmidt2/repro/-/tree/master/RHEL-156006.
> 
> The sibling ice driver handles this state in ice_clean_rx_ring() by
> returning the armed buffer before draining the ring slots. Do the
> same in i40e: xdp_return_buff() drops the reference that
> i40e_get_rx_buffer() lent to the pending packet's head and to each
> registered frag, so the subsequent __page_frag_cache_drain() of the
> same slots returns the pages to the allocator exactly once.
> Clearing the cloned xdp_ctx in i40e_set_ringparam() together with
> the already cleared xdp_rxq prevents the clone from carrying the
> stale state back. With the i40e_clean_rx_ring() change alone, the
> allocation-failure unwind path in i40e_set_ringparam() would call
> xdp_return_buff() on a clone that may still share pages with the
> live ring; the memset prevents this as well.
> 
> This bug was found, analyzed, and the fix developed with AI
> assistance (GLM 5.3, via the OpenCode agent). The commit message
> was revised following review by Claude Opus 5.5, also via OpenCode.
> Reproduction and validation were performed on an Intel XL710.
> 
> Fixes: e213ced19bef ("i40e: add support for XDP multi-buffer Rx")
> Signed-off-by: Michal Schmidt <mschmidt@redhat.com>
> ---
> Changes in v2: also clear the cloned xdp_ctx in i40e_set_ringparam()
> and drop the comment above the i40e_clean_rx_ring() hunk (feedback
> from Aleksandr Loktionov and the Sashiko AI review); reword the
> commit message to accurately describe the page reference accounting;
> add AI assistance disclosure.

Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

> ---
>  drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 1 +
>  drivers/net/ethernet/intel/i40e/i40e_txrx.c    | 5 +++++
>  2 files changed, 6 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
> index 58d842d67642..26b009eccb75 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
> @@ -2180,6 +2180,7 @@ static int i40e_set_ringparam(struct net_device *netdev,
>  			rx_rings[i].rx_bi = NULL;
>  			/* Clear cloned XDP RX-queue info before setup call */
>  			memset(&rx_rings[i].xdp_rxq, 0, sizeof(rx_rings[i].xdp_rxq));
> +			memset(&rx_rings[i].xdp_ctx, 0, sizeof(rx_rings[i].xdp_ctx));
>  			/* this is to allow wr32 to have something to write to
>  			 * during early allocation of Rx buffers
>  			 */
> diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> index 7f68adb5109b..98676d22c1b2 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> @@ -1470,6 +1470,11 @@ void i40e_clean_rx_ring(struct i40e_ring *rx_ring)
>  	if (!rx_ring->rx_bi)
>  		return;
>  
> +	if (rx_ring->xdp_ctx.xdp.data) {
> +		xdp_return_buff(&rx_ring->xdp_ctx.xdp);
> +		rx_ring->xdp_ctx.xdp.data = NULL;
> +	}
> +
>  	if (xdp_rxq_info_is_reg(&rx_ring->xdp_rxq))
>  		xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
>  
> -- 
> 2.56.1
> 
> 
