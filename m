Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796304217;
	b=gsA9CIk0moUOioVBlQzZbmPyrpUEStLgTioyVCLd1IoodVfD7QqZ5m83b+zK/KJLy/Ps
	 /NqMGtSi134Lbw0ySrIL1H2FDfSwaM4Qonmh5GbMOpmt0s1DfF1ZfpKqS+VpU+f2uK1eh
	 rRRV5RBylJJyl1Lo5oT7n2sZtoLekAWDbrGiEu0yBaiabIj44cAJCnbturzYIpptFL0ph
	 rlqFpZoYUCGRDxCmNjGZB/W/XKPVMZywS/7/FJNxiwEMvOgxMXl8IJU9LxjWt/wC1OZek
	 EyMTsrmp2DbpPcGO2GmMGSXiccRKZfqvrKdS0bDMQCs3P3gUaZFX6EEztbqaORzLRVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304217;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=mbaAYwkc8/I3LE+9abxm+N2MP/fY0qTCKhhCOoPM7eE=;
	b=uf3905baE3PtPJHoZLXlxx98MKqNRYSwAaySk2OjLFLFWuVQYkjqmF11DKOZzzyNAZSA
	 QiPCuFV79nm9W6ypDYdaU0hlIw/p7ZmI3/LUQUVBbQjDHLXaVbAxMzBC3414TTJgP74/U
	 Iif3Olxh+al3xMN60qiS6Do4vu528JaaDOIYe50aTjZ8xjlcu37593bsRR4Jl/5/1LSrT
	 8UQ6/XV3p436d50i3jB1zqmXsnHUmRhbIECAQE+5mH47wqARP94kdbTza+xSJSuqLtqCV
	 bjvmTXZjIZuYOqrO63CpDaYPVjdPraZPc/HXZy8TSehrNqOXasYx7hf/8hPHxRPDJ7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="KGU/aH5B";
	arc=fail smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBA6606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 13:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBA6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KGU/aH5B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796304217; x=1827840217;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=GqLb1Iq3ky2nxzF0ZL1SQmpUsuFX6BOyJg84xvGAmcY=;
  b=KGU/aH5BeZhm3iENz8lfA+SAs6SepIrRqL7YNJQ20GcqWRd+1Yv44ArM
   GNBehyjXKaia6PcGL5rD9kw4n/ginkyq8N3BnEUs4o7XtJtd7yj5F2otF
   Z2NBR+1jJxHybFxhg8SiO14Gl5F3EXmbfCA2Ld031wyhh7DpL8zitL2rm
   hLDWQ4EVW9aPe9+m0XZLYjcAm2ji7jOIsgXLELuzB2KnQN2WRFQJGCY7y
   OiyhahWDJFfnLirnSuR6QlzzpZt8hS7JYVofZXNNhpnaCwCKNxcBkI0DU
   HZhKSCXljtRbZIciDHWo+MRWbhj7VSP+I/HW7KaflGR7Wcf7mEfyZsVip
   g==;
X-CSE-ConnectionGUID: jJLYM/pSQYqi9pVJUV4MHw==
X-CSE-MsgGUID: ihgfidqFQzSsLEs5He3Few==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="2714"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="2714"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:23:36 -0800
X-CSE-ConnectionGUID: 8F+nG1xOS02Mt90Eg36Fag==
X-CSE-MsgGUID: alqr1iSUTWWrD3MuYPLagw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14317053"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:23:37 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:23:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 05:23:36 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.12)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:23:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e8Vjg3jcZeQV69Q/d+LQX+G/PfntS36QKjQNTQrXJqOGWnCirbnD0gtdzLhiE5UvZTlNs7QBcw/bP2BTRH/yB0TAeNFSUOWoXdC0QOGz8ijWGj7DLfJLd0MR83ObcjEA06nVeeVSVTxpi2F4RqSETcPcP8cma2FngfHPDDXoshiNjbX5FHyjCikYxGEWaw9mJNdp/QFSqRSYgcknl4KZia0vCwV0kikx8qyki4HiYQH+ZtNr6XGdL3dCV4m9D9gPa+Q0hV31ceN5a1XFl/3HXnwR4GGuxb+Sz7GOjp72R7AJQRVwG2DNEvuXceLyppvrVsBayLodiwHdaHjL8ap7Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jmC4dTb6i4IdQMVsFEMClXkDgJX26MerSXkvinzJfu4=;
 b=e0DWT2kfh13H291EX1E2ZEIZZLRt0YN7bxAsf8JDGOvoEffgZb5YZD4u3E6XTB3M6Kf8re5lUiV/1RCL5kwCG6/5y7Wvx5kLF7aX/+3AI2LEd6Zdq8hNU07vv6D7DsgeLf7eg7IZzDwIQehdhA1QBgwUwsHqRxmgHZqs5pLsaClMm5WH/NGk5V4Vd/nzGPvES/1VRPuusiYmj7uziHIba0MWUo5+IxYYbjuh7J4JyR1hKEnxbR0DuWlfPOo7pxF5n6B5NdVNKKF5hsoc/D6yn4mdGYeg4wetlDrjlrHgqjnByPL2W5HeTmN0Jv9RHxDy0k1ZLBFphJTH7yhUQRRfpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by SA0PR11MB4623.namprd11.prod.outlook.com
 (2603:10b6:806:95::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 13:23:32 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 13:23:32 +0000
Date: Thu, 3 Dec 2026 14:23:21 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>
CC: <netdev@vger.kernel.org>, <magnus.karlsson@intel.com>,
	<stfomichev@gmail.com>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<tushar.vyavahare@intel.com>, <kerneljasonxing@gmail.com>,
	<matttbe@kernel.org>, <willemb@google.com>
Subject: Re: [PATCH v6 net-next 00/15] selftests: net: adjust xskxceiver to
 drv-net
Message-ID: <axFtSWtrDbAY4ras@boxer>
References: <20261127150527.1122049-1-maciej.fijalkowski@intel.com>
 <87v75a1q9k.fsf@all.your.base.are.belong.to.us>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87v75a1q9k.fsf@all.your.base.are.belong.to.us>
X-ClientProxiedBy: DUZPR01CA0199.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::28) To LV2PR11MB868673.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|SA0PR11MB4623:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f62e92b-555c-4300-2daf-08df5140a062
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|4143699003|5023799004|6133799003|11063799006|18002099003|22082099003|3023799007|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|261021121427099003|261021135927099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: fg+Hxuv/hHwHrPi5ynBmjEJWncK6D5FV9gPu6O4/Iavc8yxBrmn0OkRMM+DbF0JozL9Fx9KQblx6t9X091LJngBnHBLfSCWTBGMVYg2e5H04MaWDNLzEiBNUMroeHTB5CK5jgBsZMeirPgQgTtMLrLlD+7JB7DZ4t3zrZX/hjiiakxaf92QIGtNqnqqtMcdhfICyNZYXOKjWUMTFRPs8a6qis+sx1O21k9l4tEz2ibbiEVMiMNiTunpwPyuSckmfD/p42gT9bbpqSX7AXiBcm0jI9ZvMNB/lxgOiu6K2RCodaqP0oQMIWCTMu9KKM5SgQViYvn/s5Z6vixGPl6dRG177tDoZH2yFiFFPrU0ziCNxbIcctSeL7D8p2TcSNho4DuGpyED5AQATxa3sHaZksvEM8zZclLwySMRvRbulV6EsINWeRuIxirFGXiQz+WU9kA7262l44ibrJfwDE4Ylv6IGwYqxaEXO9jXxfXOQB6sPW5jOMsAOumpyenuUAYOs0MfUpNqxkdLVbyAL5My4p0hObC2DAiwVl5w2RSO8vCRkGDPc4irscQRUF+mv5HOnjm87Dc65zyRGeL9zeQQf0hE+PXuY5zNlDfSEGRP0FdM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(5023799004)(6133799003)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021135927099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?vaFwf1rzkvEa5xP0Q5ka8PcrOtlQGVlJdB0IWHgTFQ5Lf/izu5xziCtp3Y?=
 =?iso-8859-1?Q?yiECU2TXBWupY1oXXiTohuAAe1+mhSCSskSmZSIS+JIahwI1B4neiLfN1R?=
 =?iso-8859-1?Q?Y8Ca12JsQlFt4frioSWosQX78pN9mS8g9XXv4YRbTQDyPHyLtUsDi2GwO9?=
 =?iso-8859-1?Q?Kka4hs443DAf7tp6xMGfYV6tK0o+QHamIsqBeXpTOlzaaI5FocUdzOUhPq?=
 =?iso-8859-1?Q?AQO57Xn2jdMoVaRq++4or2M5kI1JrMCp0tk2DZPjoTdBEfGJiTeKODYH0h?=
 =?iso-8859-1?Q?3fjOCvuu+4ZpuwCOKPTGRars9YVmjccVBL0ZI/LVnNCJs7e8Mc3NFBCamA?=
 =?iso-8859-1?Q?jp90H/pwMK+6jiiA+wVWc6Wk6khGdrXlw0UCHVxN+Es8WKWRBGdibJ0Zff?=
 =?iso-8859-1?Q?rri9VessgLgZ0cdku1NLLsY0GeeLtm1nvSsaAUkO+cekXl/yZ6vPRnqRU5?=
 =?iso-8859-1?Q?RaaPB6/Fk4lkyhAs9KtYohd1sfGVGVzK8pUCSf8c1CJiL70rVky1dEky35?=
 =?iso-8859-1?Q?mmaoXJykG5sjiWCZuWMFxCjYMPVNxcIz1ngaO7i3VjdBRffFY6fSloVp58?=
 =?iso-8859-1?Q?nbAR5RMbc5ELfcWjjtdAzM+LSvf6yg5cwOVzIzmuJ5qrZ7TKlb4dBh9Ajd?=
 =?iso-8859-1?Q?CVpNtLdUR/WKbU33cFWBL8FCsLx9f+xKjRPC23y9szN9QbbJtfxD74im8h?=
 =?iso-8859-1?Q?x+2ZnXTZu66MQ2BdooXmrWjTbQC6VUZvnIsIz0a3IPgwztQwT6togYbQ6q?=
 =?iso-8859-1?Q?pt3dtcVCCdj03kiVieMx/BaWXuPQRj7PCoE98NMfQO2228+I+RxI8olVyr?=
 =?iso-8859-1?Q?yi3gTZVnJADyI1dp0egX4SJxvvBVuu+/GiGniWO1iM18L+p90mNHLBjkmy?=
 =?iso-8859-1?Q?Tp+WWgpBL9GAyW4dJ2bc0a1knmT6vAKzHe3o1eO3zIZgNYW621fP470KcB?=
 =?iso-8859-1?Q?ynpCR68qa51qHg8eAQ6FRMGvT4BZ6lMIcQdFDrgbuHiaDRZ1WWtBsFE6Y+?=
 =?iso-8859-1?Q?SGPrdN5XIRhjFv66PIlKd3z1eE60aGRXDiqTyztrHU+P/gGmON3Rf61gPt?=
 =?iso-8859-1?Q?++f1BJopl6ZSJ7zMjRXrSQIyIvhelDCCAv1KUrlZNCTJaNcG+LbeBwJwhr?=
 =?iso-8859-1?Q?2UcFGrVQ/P53Je+NSQX7juq/v+yEw1EtIOc4ieJKJJIVN9qoVzFy2y1j07?=
 =?iso-8859-1?Q?ewuvEWXa7NnyIqpbc10t68GpIR4Y4JbnUsoUUCMkKn0ex+FDmV0kKV2Nco?=
 =?iso-8859-1?Q?LtyJeOI6plYEOZF5rDJBqSfsK/czfGugjxUe4WIWyF3DnWGIsFowmRX+WA?=
 =?iso-8859-1?Q?LuiwK+6/aAo332m3zIinQYgnQV1DruyRMngeg1X4rjgXw5D0vp7vIoslp8?=
 =?iso-8859-1?Q?MKyp/czXcYetJp0Ti7bVqNmX4OWolxQCneQnpA/Y+738D3JTJsm13dpWlk?=
 =?iso-8859-1?Q?7mRIVhoRdFh0x0QbvgRvTvJcoldMVaVv4qEno1MDCcZRLFFybmGDnu471S?=
 =?iso-8859-1?Q?/CbPlQkAwyQSppPPSTWXJT/OS1v+VeLeFcS6l1tBN5iDvTFIIG/EyeKIqt?=
 =?iso-8859-1?Q?b+H6PBhe44D6OY9jaFj7AHpf2PsgxCt+rtCePNcdszlBogaje/S483HxWK?=
 =?iso-8859-1?Q?xI5qmXYf3c/JbqUkTO4jAWNZvZX3xUSQfF6JxjWmssmYTp29sYEzdmlcKx?=
 =?iso-8859-1?Q?24WqKAnyK6fbCr+94VBFqkCvEYqGaUzBC+BNEPhKRPoxsjM1S+1yzT8/zb?=
 =?iso-8859-1?Q?CmRsih+RxGwfSTK/qzeM1wyUUNqcaI5xvq/Tam0BNjCuRbOpn0xyDRUpeL?=
 =?iso-8859-1?Q?w3T+xkQuJrXMNS5AD24bEthhtMwYKAE=3D?=
X-Exchange-RoutingPolicyChecked: LbOB6kMyMFxOSUMUiW0kiiccqgDKa5HrXQS1611hNnqZpUoLN3JzsyFmh/PjLjMQCco1p3rHPJqoSBAUmqw1rcAcwyHpDd2vJlyv37vkdoKsNne/ZOep8HMRmNkR30eCxGbWd6l4rklwoZwuFRC8+FTxn3RwQO1Bg0l3MlvyfB3DrAtpxXBoNYEzYln7/HMnYH6EM590lea9Ugu8g4bsmTnBBR5UHBJYMHx1Pr5nXABHOPxMTHu1erQONKZoYvy/1G76Op4lY61oshG2v7AVlZsGc6nQ7n/LkjcrjSn1tZp42ZyMc3KXlQV6adtGZ5Us78Kku3URadnQaE6W0yLxaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f62e92b-555c-4300-2daf-08df5140a062
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:23:32.1426
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xi7SIptiXpoz14Wo/pinDB3ud6ghqUpj41PSbvbhNaRkfnpzDeRzbCrDPEu8xAEeCF15FY+O/0C+tBscUU0DecYSY6MvnCi46cN4FSeiZkU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4623
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 01:51:19PM +0100, Björn Töpel wrote:
> Maciej Fijalkowski <maciej.fijalkowski@intel.com> writes:
> 
> > [0] moved the AF_XDP test suite from selftests/bpf to selftests/net.
> > This series hooks it up to drv-net, so that it runs over veth in SW CI
> > and on a NIC in HW CI; so far our HW runs have been manual. We keep the
> > existing xskxceiver cases rather than start from scratch.
> >
> > xskxceiver ran the RX and TX sides of a case as two threads of one
> > process. drv-net needs a process per side, so each endpoint becomes a
> > process of its own, and the two talk over xsk_peer, a small TCP control
> > channel: READY separates the steps, PROGRESS paces TX by what RX has
> > consumed, ABORT stops the peer after a failure, and SKIP makes the peer
> > skip a case that its endpoint skips.
> >
> > drivers/net/xsk.py runs each case between a local and a remote
> > endpoint. The remote one is always an SKB-mode xskxceiver, so the remote
> > needs no zero-copy support, and both ends share the packet generation
> > and validation of the cases.
> > - Without NETIF, they run over a veth pair, the remote end in a
> >   namespace, with the local endpoint receiving in SKB and DRV mode
> >   (skb_<case> and drv_<case> variants).
> > - With NETIF, the local endpoint runs in zero-copy mode once per role
> >   that xskxceiver -l lists for the case (rx_<case> and tx_<case>), e.g.
> >   rx_SEND_RECEIVE tests ice_clean_rx_irq_zc() and tx_SEND_RECEIVE
> >   ice_xmit_zc(). ntuple rules steer the test flow to the AF_XDP queue.
> > Every case also runs with the local endpoint busy polling. The single
> > interface (loopback) mode is removed.
> >
> > Over veth, the cases that cannot pass are expected failures without
> > being run: XDP_ADJUST_TAIL_SHRINK_MULTI_BUFF and the XDP_ADJUST_TAIL_GROW
> > cases, which hit veth and generic XDP limits, and
> > HW_SW_{MIN,MAX}_RING_SIZE, as veth has no rings. We can keep them, drop
> > them or run them on HW only. The UNALIGNED cases are expected failures
> > without huge pages.
> >
> > Patch 1 fixes a stack overrun, 2-4 prepare the split, 5-8 make the
> > endpoints separate processes and remove test_xsk.sh, 9-12 adapt the
> > endpoints to two hosts and list the roles of each case, 13-14 prepare
> > NetDrvEpEnv for veth, and 15 adds xsk.py.
> >
> > Known issues:
> > - On ice, the RSS reset over netlink fails without [1], which NIPA
> >   already carries.
> > - BIDIRECTIONAL, STAT_RX_DROPPED and TX_QUEUE_CONSUMER do not run on
> >   HW. I think BIDIRECTIONAL can go, as the rx_ and tx_ variants cover
> >   both directions.
> 
> This passed the NIPA run, right? It would be nice to get it run AF_XDP,

Yes and no ;) SW pass because it runs, HW runs were skipped.

HW runners are skipping this because of lacking bpftool. Matthieu, are you
in power of installing it on hwksft build node, the way liburing is there
for iou-zcrx? Only the build node needs it, to generate the xskxceiver
skeleton. clang is already there, nk_forward.bpf.o builds.

v6 made it into five net-next-hw branches (2026-11-29--16-00 to
2026-12-01--00-00), and in each of them, on all eight hwksft executors
(E810C, X710, CX7, BCM57508 and their -dbg variants), it died before the
first case:

  FileNotFoundError: [Errno 2] No such file or directory: '/srv/hw-worker/tests/6165/net/lib/xskxceiver'

The build node has no working bpftool, so net/lib skips xskxceiver.
The ksft-build log of the same run says:

  Makefile:14: excluding xskxceiver, bpftool not installed or not working

https://netdev.bots.linux.dev/logs/hwksft/E810-C/results/933767/test-outputs/18-xsk-py/stdout
https://netdev.bots.linux.dev/logs/hwksft/E810-C/results/933767/ksft-build

None of this shows on the contest page, since new tests on HW are
autoignored until they pass; I found it in the raw logs. The VM
builders do have bpftool, and xsk.py passes on vmksft-net-drv and
vmksft-net-drv-dbg.

We don't build bpftool from source like selftests/bpf, hid and
sched_ext do. net/bpf.mk, net/Makefile and exec/Makefile take it from
PATH, and a bpftool build that breaks takes the whole target down
instead of dropping one binary. 0-day shows that with hid's copy [0]:

  make[1]: *** [Makefile:117: tools/testing/selftests/hid/tools/sbin/bpftool] Error 2

The warning Jakub wanted to keep [1] is what pointed me at this.

  [0] https://lore.kernel.org/r/202611140904.io658Rze-lkp@intel.com/
  [1] https://lore.kernel.org/netdev/20261120180307.363312fd@kernel.org/


> so we can start adding all the missing testcases! ;-) Are there any big

Right, I already had to let people know few times that there is a pending
refactor of xsk tests runner. SW side looks stable now, if HW tests will
not cause major issues then maybe it would worth considering letting this
in so people are unblocked with these additions of missing test cases.
Jakub could nitpick on python style once he is back :P

> blockers on this version? Or is it good enough so we can start iterating
> on the tests?
> 
> FWIW, for the two patches, and the series:
> 
> Reviewed-by: Björn Töpel <bjorn@kernel.org>

Thanks for being persistent :P and Matthieu let us know what are your
thoughts here.

Maciej

> 
> 
> 
