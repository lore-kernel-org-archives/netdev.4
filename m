Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797952073;
	b=tKxve2SNSMqdqm8Nj3DS1jz0hUAjvN9TL6pSZoNG8pDqYZL8WvpoHhNdIOuL1JeU+3+W
	 dzVh5KvLTI6X5YzQq8eE/wmTbPAzLP/AuR+gd6xwsnIu7sdZCBBK0i7hql5PBKrX5XaLG
	 FEybF0D/ErscrZ9rOqGSSrWLUDVIPOKWQNO7CsmhlnzztrSaG+bBBd3w+9dT3YeWt6zqQ
	 JWktzEcnCsrmIedRjnHWRiwMNbMsIJoJHmqCEMGf1oVpCymIaZp4nogv4DA9BRPWldCk6
	 zVudYxBdKmDkQ1DDRdysjhnfv83aGlVIRv4Am2pwWsPgQNy0/2IilxoyTS1MBNZ/Z2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952073;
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
	bh=hNE0Nt+LVmJPzF2KKWl1Wcp8NjPoTULdU/YZG+IJDXE=;
	b=1T+rsa7z2uL1L7CoadNEiQxoJ1EJWkl8aoKCu+U/QntTT0E7LWwq29NueWHqgjniHNAN
	 hRbrbm9LWBgBKkPFdqVF5USzi94RHTqCqeFfSw3+3M3nZCI0dJYZRVDwkBgIGQJZm7TwS
	 fEuNswGobMAZwoz8o0xh58OZ4THxOV4R281V7AM09dgckG6u+s8wlQgqBjrI5mGeWnIIX
	 r8lAdI6CAPV+dEzr+AzvRFbaOGQ09Q57iwYmHem36F090ewQcn/8xGUOdD0XsFo0TOyG+
	 gqlZYF66igpf0r5XsVO6PlStnHRTXbXwBcngMa0ZIu8q9RxjoqWsTthuiC4Dp7tfTvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N3p7H4cB;
	arc=fail smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F029606A680
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F029606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N3p7H4cB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797952071; x=1829488071;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=3lh6rNJMY1FQeo1JFa2xKV7XK5hvMbWU5rSFkgetyrM=;
  b=N3p7H4cBJCkL6o00yIIGbJZgEo698hNsvFFyj0q1qAsAbJGbBhFQF8AF
   aS3NihJxhrKOdmrozw5IdSFbrdvFnuMG3UhEq7myltyCEJbTLruN1r9Jn
   nL/qoFrAeIMpjlLaZRcCF8jWmNJwN3nR2NwWs91zTiy+XY3zc+T9PW7H5
   2FEdzrfoMcjlJBoTX7Dcl2DfNWpZLKzsHdLMtX0juslYTeY6ANBOvaD9S
   zwU02byCn7aZaxCNP2WrQu3rIFdGDEO94AUJsA0LmaWfBRb5Gz0NAwKVJ
   /HczWQ+CcAeuksfX9cHn/UgW/2+ri1UXDJRy4nPluyQsl4FU7mkBCJZuv
   g==;
X-CSE-ConnectionGUID: TqDdlydzTY6+1yKzpfYI9Q==
X-CSE-MsgGUID: uvb33987RMSMgFHc8iYBqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1020654"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1020654"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:07:51 -0800
X-CSE-ConnectionGUID: G74trjdmQ9iRXGDmKFZ1/w==
X-CSE-MsgGUID: 6mePUzxCRyy6BcBXk7EkIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20778312"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:07:51 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:07:50 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 07:07:50 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.43) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:07:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KpxI+8J4bsAk5di+wDmUhyaXa1famIJSf3qn5l4ogyoF7z0w2tP29JLqj9hZnDxW+ZsQwMuN2brTDP9xbCThARyVfTjDGfhZUh3jo6VvGFZIVSAigWuX50v54jrbHWnz4rb7joKSP52bCX5S2WqWPJhne5Gd7ghUlgmWOz9fsypJR670fTZvKW4ezID5o3mJ2caCI1mMA9ThqUhuynsGKQJ8gsSCwV4JZvywW8+HFrUx7huCwUdiVNXsrE7HvoZ5WmwN4XIivsjZpVlzUa8qX+XF1qPo7prQgH3JU/mIInXK9fcZb+Pur6JLCJy+fJ/DLnmQYHke27qoxXOWq1H6Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aYpyFdqm4s5lKTTyVh1THqROf4ch5ubUzWpPqs3h2rI=;
 b=rBilfr8XxjlwYIgS5DtnfsuXCnXVXY+TCPeCA+s0MoxDUEaB+Fn4CIfRcqy5O9nGZQd87QD9K5N4WgIVQdu2NdZTihKPn/vmqhn+Nxje9kAcD8q9vwZuoJcYLvLG1gPmTBAXgPpX4clf5FGZ9Wsk57AY2kwGcDtATkIDRG0ovulIPY3C95zSiuaG4dFISB5m2DSZcxtvyg5+DrSubZuYiQ/t66C4CBBsCqZVTFOunZPV5B9evCZparVEVLwyXH/BGTXTiSb2dUdkGvKLD48ZRfLLlO93sq606ePWfFQ4bhL/LZI1O41Y0I+qKbnb/ceJS+rOI63TVPmPuu+4/8Hi2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by PH8PR11MB6878.namprd11.prod.outlook.com
 (2603:10b6:510:22a::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:07:47 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 15:07:47 +0000
Date: Tue, 22 Dec 2026 16:07:38 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Jakub Kicinski <kuba@kernel.org>
CC: <netdev@vger.kernel.org>
Subject: Re: [ANN] netdev development stats for 7.5
Message-ID: <ayqSOv+Dyla+rUuj@boxer>
References: <20261221152440.30aeeab5@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221152440.30aeeab5@kernel.org>
X-ClientProxiedBy: DU7P190CA0022.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:10:550::8) To LV2PR11MB868673.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|PH8PR11MB6878:EE_
X-MS-Office365-Filtering-Correlation-Id: 18fe7f7b-35df-4fa8-323b-08df603d56d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|11063799006|56012099006|3023799007|22082099003|18002099003|261021121427099003|261021135927099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261026135527099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: jW5J5pZ71KSZDA4UpvWK+igr6i0HQQgazoVvJlDYiaJ7PtKRF5ceIUPRUe9aCHhK1kF0D8xlq2NB1C8m/hkKHZIcnIzZ0+WiWCg3BHT4fxlAbFzthJ+S8nAhuI7LShwCsxoGm4iCiMP9ZyA1zyaprtM0mw/xpOSBq7KH0RY7ivUBhnf0wDYt5Z9lTvdFrvarfPnNLab9B/ZL6u72Lnj113jGogISTMptEz9CeLv5bkyG8DPbpHRuw5j0RyoE7rsqKqLLuKbVakE/fXSwU/YBb51J/3kfsKs/9zkgAR2c9xFxJ5JunsMSMrGEt//XFD95oFeK6uwGjZuF8VVoZV/IiIhM1EsjaGHSD1SfDcWRQOvAMPnj1wdqSdZGhqTQdhGNqpja3KtHZ7DilMcVV+Of7EOUhHlQj47c4G/V5O/0Bdm80xOnALFtA8t15iIMUGh49X5PBFC43idorAor7R759Ec2jm4kZhjRT8A1HHS0JepitBEUyRtfxpptxdX7OOYND9pDbcdNBu07U3eVjlXZcNzJhXBIUvXlKhS3R3gFOkJMLW+TuFtoQH3OikZz53gyY8h8lqjtQvmSc6JkVJNABUjLOx7XRHMPoNeFVJGUMT4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(11063799006)(56012099006)(3023799007)(22082099003)(18002099003)(261021121427099003)(261021135927099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026135527099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?dZTa1jSLmMPxZu6b48LnCWQCvLJbT2oVGqQd0PVQG1L90eKOBk48cIVjjA?=
 =?iso-8859-1?Q?uiOs4q9lNK4dPg1hwDD5dGLDYApzijqMBTSFYErZEpHZu6zPwGZI3F4Tq+?=
 =?iso-8859-1?Q?NAxFrXGir9DWudVM+/D8lQRN717597e5n67JhtsicoKuSbfyhTTXW4JyjT?=
 =?iso-8859-1?Q?VMdAXLVLTfo8gdQtZnGrfMQGMVJst+k7S79daAEIJhWnO+CS7euul2p5PP?=
 =?iso-8859-1?Q?dSY3mUMImqxulFgxKe2BbZn0+eTMIqNUM4uNUT9f/1vxHVrjcl1oiaTZg2?=
 =?iso-8859-1?Q?Zz/HtsDnmDlcFpELZE+F8vHxEE3p2NSMumz2jk3ySNQvp/hzbA8y361AJB?=
 =?iso-8859-1?Q?POpQg9MkcfWQBXXedmIMLfmW7lY8ibV8odUnzYDBDeeXSV8Nv0ksGhjVm5?=
 =?iso-8859-1?Q?DCLCgqs5EFbGWGitAN93vwVg7NrRJYrCNK62FxtIPdE45ZBohIO+AbQ8eB?=
 =?iso-8859-1?Q?uWGl1Zc7K+24FgNoXHC+WHmWBnRJJAwbOPZltJ7T48qvdggib8tq1ovR9d?=
 =?iso-8859-1?Q?oaGhIQlIA3PoLCKrVIMSjYur1eYxUdaMPbGqllWBhXK8dPDhkD2n8cZ1kK?=
 =?iso-8859-1?Q?EhWrUTRfzLPqHf4K+J3rRclEtnXhbpLY+cKRkiIsJbtGYRqQMWYS2bxjvk?=
 =?iso-8859-1?Q?vvzf8OB9rY4eiyoNS0vywyYlOwDFTaL7r7zEIylCvdEIRuOGc9z1WC5DTD?=
 =?iso-8859-1?Q?GlTO4BeoN3HrptDw5T+Rr3Aod0wDNDTT1/hp8q9tUs/aMGq+3hBZjeKrpw?=
 =?iso-8859-1?Q?+Y72ZynWjo0XWh3lQZCbJt68DAOlpYRkMffiYTk5BDP/0bWWczr+AngpRM?=
 =?iso-8859-1?Q?9ICzRJWz/Uk9cYqw8JSMhM1PsVBeX7uY1J/ECYeQxK2mzwYZ0b16BWGyaa?=
 =?iso-8859-1?Q?y+CnbKL6fJYovpaM2W/ZcdC5gSUZp2nWAlIQD85tU7jsdi5UbUK1bdYqTm?=
 =?iso-8859-1?Q?I9CMPRKPjNUc8o8eZykbZOjAG+3eIH+RYAW/6gGRPIFGGQTWZKU4zKPx1R?=
 =?iso-8859-1?Q?skA2Bc85YSmQXDTuCCGZijGS6mPiyxbwJKk4KaaLnGrWjEZwGH1+KsIGE7?=
 =?iso-8859-1?Q?2m2EXJhaG55ggPxd5qaraHLDHftNmYQS2VZkcXXxcVslVo8B4goKipbSaM?=
 =?iso-8859-1?Q?IFJjgpKXnSi3pnF0Yi+rnlr53sKVaJdPMk/LVdF5AHnJA/xGocXF8MfFlf?=
 =?iso-8859-1?Q?U3InQki4nCddANpyWXYyx846lzlldcf/y+mnR4g7y3q+0ptZVjUmKRoxAp?=
 =?iso-8859-1?Q?GvwGxiRvWwDxklnlPpNkjhxrD0N/VaqrKGeP4E76SLZCuFos6HZaS6ZPZf?=
 =?iso-8859-1?Q?vFkBLr3E3rxJ7siEHTovMCOsPCSQRTabN7w350SVglJeaPK4n0GrNprB5I?=
 =?iso-8859-1?Q?6LROniQxbHg9Ew4vYQMAzEjFpJiNt8lGAJq3xXSyBY4uSLD2uJfQkWks6P?=
 =?iso-8859-1?Q?SdQVMLANHVNqiGfKjvf1PjsrY2i96i3dKj3ZnOxFea0YO88IGGYXdmNmFR?=
 =?iso-8859-1?Q?BoIODR1qczB7VLrOqA6rbFtcl/A8phFjOpn2GBaqo43eljDeRE2CWKKszB?=
 =?iso-8859-1?Q?jEbg8TFeWzk2qlqjgNffUqgtZmAIMTcZODgz2GM552TW6XKuUBeKEyoBoy?=
 =?iso-8859-1?Q?wBawxSfcc3oC0XxAszz7jM62YXASTaQ7gBidkZSFLoevK9rdKe4XiZMW1s?=
 =?iso-8859-1?Q?5eHfACP1NJXf8SQbl+DqLJqaoyi9fmMgc7UMp1azdZnMjjOWcIsD74RBc2?=
 =?iso-8859-1?Q?OVvDXzUhJnosNUJ/6w4U4IkZRFOdgagdZxKOjP/HUD2RUtlH2Rv6pKOjcg?=
 =?iso-8859-1?Q?rOTbtI37RHwmw5l+UHrXS3y0/c4Emo0=3D?=
X-Exchange-RoutingPolicyChecked: CO3m/7YFqqBaF1rQU1XKVCel7xmqQxtX81C1cR6AFwP2VaoqmfLpylY7E6kOY0L/Hbsx19CL2sG2q8FPIwbidPjom2Ea9LmKN3qj/PZcn8QSOUHo331RaF2jinFneGnCxrMzfZc/en8/gwNoJvvWox2pwBezvChgBT6ql1MrIH28JTqmgtJCIZLmt4HF7zVGit6lQ7iAv2lMljjfnZuWVIHzAYnhJd0T/+yPps5KGBzsZ/Cvj8KSAa8NdCIZGBeLjfCGvzk5sivN5nu/ypvBcHpLZHn81JDcMR4uivjebTuFlkI9Iwgj1PjV4gxjUb0lsEgJBzsFNOk84tquY+qtOQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 18fe7f7b-35df-4fa8-323b-08df603d56d8
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:07:47.7021
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +2mpjsfRM94E92L+ef1f41SPwzk6MmBLecURqQkdjypkYLgAdJHvGCdbmTUXbgGi3tlBu4UYYD5wfd8wp3Twq7jX94TZ3IW8msJFxYW7xO4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6878
X-OriginatorOrg: intel.com

On Mon, Dec 21, 2026 at 03:24:40PM -0800, Jakub Kicinski wrote:
> Preface
> -------
> 
> As is tradition here are the development statistics based on mailing
> list traffic on netdev@vger.
> 
> These stats are somewhat like LWN stats: https://lwn.net/Articles/1088776/
> but more focused on mailing list participation. In particular "review
> score" tries to capture the balance between reviewing other people's
> code vs posting patches.
> 
> Previous 3 reports:
>  - for 7.2:  https://lore.kernel.org/20260617115319.43a5942d@kernel.org
>  - for 7.3:  https://lore.kernel.org/20260819114659.271292db@kernel.org
>  - for 7.4:  https://lore.kernel.org/20261022135723.07412855@kernel.org
> 
> Stats
> =====
> 
> General
> -------
> 
> Number of messages posted to the list increased by 42%, to a crazy 660
> messages a day. We saw a 25% increase in the number of contributors.
> netdev maintainers only averaged applying 27 commits a day, which is 
> a 17% drop. Our stats for this release may have been impacted by my 
> 3 week absence.
> 
> 42% of merged patches had a Fixes tag, increase of 4%.
> 
> Developer rankings
> ------------------
> 
> Top reviewers (cs):                  Top reviewers (msg):                
>    1 (   ) [32] Jakub Kicinski          1 ( +1) [62] Andrew Lunn         
>    2 ( +2) [26] Paolo Abeni             2 ( -1) [47] Jakub Kicinski      
>    3 ( +7) [25] Willem de Bruijn        3 ( +4) [42] Willem de Bruijn    
>    4 ( -1) [25] Andrew Lunn             4 ( +1) [37] Paolo Abeni         
>    5 ( -3) [20] Simon Horman            5 ( -2) [33] Simon Horman        
>    6 ( -1) [13] Eric Dumazet            6 ( -2) [24] Eric Dumazet        
>    7 ( -1) [12] Ido Schimmel            7 ( +5) [22] Hangbin Liu         
>    8 ( +1) [12] Hangbin Liu             8 ( -2) [19] Ido Schimmel        
>    9 ( +2) [10] Kuniyuki Iwashima       9 ( -1) [16] Maxime Chevallier   
>   10 ( +3) [10] Krzysztof Kozlowski    10 ( +1) [16] Kuniyuki Iwashima   
>   11 ( -4) [ 9] Maxime Chevallier      11 ( +3) [16] Krzysztof Kozlowski 
>   12 (+11) [ 9] Alexei Starovoitov     12 (+17) [14] Alexei Starovoitov  
>   13 ( +2) [ 7] Daniel Machon          13 ( -4) [10] Nicolai Buchwitz    
>   14 ( +5) [ 6] Jiayuan Chen           14 ( +7) [10] Daniel Machon       
>   15 ( +5) [ 5] Matthieu Baerts        15 ( +4) [ 9] Matthieu Baerts     
> 
> Only minor movements. As always thanks a ton to all the code reviewers!
> 
> Top authors (cs):                    Top authors (msg):                  
>    1 (   ) [8] Eric Dumazet             1 (+17) [64] Christian Brauner   
>    2 ( +6) [7] Tariq Toukan             2 (+31) [34] Florian Fainelli    
>    3 (***) [6] Stephen Hemminger        3 ( +8) [25] David Yang          
>    4 (***) [6] Kyuwon Cho               4 (+12) [24] Jamal Hadi Salim    
>    5 (***) [4] Yuanfu Xie               5 ( +7) [24] Christian Marangi (Ansuel)
>    6 ( -2) [4] Wentao Liang             6 (+49) [20] Julius Bairaktaris  
>    7 (***) [4] Shawn Shao               7 (***) [19] Petr Oros           
>    8 (+30) [4] David Yang               8 (***) [18] Stephen Hemminger   
>    9 (***) [4] Piyus Kedia              9 ( -8) [17] Eric Dumazet        
>   10 (***) [3] Kyle Zeng               10 (***) [16] Todd Freed          
>   11 (***) [3] Daniel Machon           11 (***) [15] Leon Romanovsky     
>   12 (+13) [3] Jiayuan Chen            12 (+30) [15] Omar Ramadan        
>   13 (+32) [3] Julius Bairaktaris      13 (***) [15] Björn Töpel         
>   14 (***) [3] Cheng Yongkang          14 (-12) [15] Kuniyuki Iwashima   
>   15 (+47) [3] Joas Antonio dos Santos 15 ( -1) [14] Josef Bacik         
> 
> Top scores (positive):               Top scores (negative):              
>    1 ( +1) [435] Andrew Lunn            1 ( +9) [242] Christian Brauner  
>    2 ( -1) [407] Jakub Kicinski         2 ( +6) [ 95] David Yang         
>    3 ( +4) [366] Willem de Bruijn       3 ( +4) [ 90] Christian Marangi (Ansuel)
>    4 (   ) [358] Paolo Abeni            4 (***) [ 90] Florian Fainelli   
>    5 ( -2) [270] Simon Horman           5 (+25) [ 76] Julius Bairaktaris 
>    6 ( -1) [164] Ido Schimmel           6 (***) [ 63] Todd Freed         
>    7 ( +6) [144] Hangbin Liu            7 (***) [ 61] Petr Oros          
>    8 ( +1) [138] Krzysztof Kozlowski    8 ( +9) [ 61] Jamal Hadi Salim   
>    9 ( -3) [136] Eric Dumazet           9 (+16) [ 60] Omar Ramadan       
>   10 ( +6) [116] Alexei Starovoitov    10 ( -4) [ 56] Josef Bacik        
>   11 ( -1) [110] Maxime Chevallier     11 (***) [ 53] Fil Dunsky         
>   12 (***) [ 93] Kuniyuki Iwashima     12 (+42) [ 46] Vikas Gupta        
>   13 (+22) [ 65] Steffen Klassert      13 (***) [ 43] Bryam Vargas       
>   14 ( +3) [ 58] Rob Herring           14 (***) [ 43] Antonio Quartulli  
>   15 ( +3) [ 58] Matthieu Baerts       15 (***) [ 40] Alexandre Cassen   
> 
> Top contributors to selftests:
>    1 [  6] Eric Dumazet
>    2 [  5] Ido Schimmel
>    3 [  5] Kuniyuki Iwashima
>    4 [  5] Stanislav Fomichev
>    5 [  5] Maciej Fijalkowski
>    6 [  4] Dimitri Daskalakis
>    7 [  4] Yongjian Wang
>    8 [  4] Sasha Levin
>    9 [  3] Omokefe Emmanuel Onanaroghene
>   10 [  3] Jingjing Xu 

Hi Jakub,

I think Willem might be missing from the list of committers passed to
git-stat.py.

I noticed that I have 5 selftest commits in the stats, while the networking PR
contains 20. The remaining 15 were applied by Willem.

I was able to reproduce your numbers exactly without Willem. Adding
willemb@google.com brings the direct commit count from 1594 to 2347 and the
selftest commit count from 106 to 190.

Could you double-check?

Thanks!

> 
> Company rankings
> ----------------
> 
> Top reviewers (cs):                  Top reviewers (msg):                
>    1 (   ) [59] RedHat                  1 ( +1) [104] RedHat             
>    2 (   ) [42] Meta                    2 ( -1) [ 76] Meta               
>    3 ( +3) [42] Google                  3 ( +2) [ 75] Google             
>    4 ( -1) [25] Andrew Lunn             4 ( -1) [ 62] Andrew Lunn        
>    5 ( -1) [25] nVidia                  5 ( -1) [ 42] nVidia             
>    6 ( +1) [16] Intel                   6 (   ) [ 35] Intel              
>    7 ( -2) [13] Eric Dumazet            7 (   ) [ 24] Eric Dumazet       
>    8 ( +2) [13] Linaro                  8 ( +2) [ 23] Kylin Software     
>    9 (   ) [13] Kylin Software          9 (   ) [ 22] Linaro             
>   10 ( -2) [12] Bootlin                10 ( -2) [ 21] Bootlin                    
> 
> Top authors (cs):                    Top authors (msg):                  
>    1 (   ) [15] Google                  1 ( +7) [99] Microsoft           
>    2 (   ) [13] Meta                    2 (   ) [92] Meta                
>    3 ( +2) [12] nVidia                  3 ( +1) [81] nVidia              
>    4 ( +9) [11] Microsoft               4 ( -3) [65] Google              
>    5 (***) [11] China Mobile            5 ( +1) [61] RedHat              
>    6 ( -2) [ 8] Eric Dumazet            6 ( +6) [60] Broadcom            
>    7 ( -4) [ 8] Kylin Software          7 ( -2) [53] Qualcomm            
>    8 ( -1) [ 7] RedHat                  8 ( -5) [49] Intel               
>    9 ( -1) [ 6] Qualcomm                9 ( -2) [27] Kylin Software      
>   10 (***) [ 6] Kyuwon Cho             10 (***) [26] China Mobile             
> 
> Top scores (positive):               Top scores (negative):              
>    1 (   ) [626] RedHat                 1 (   ) [309] Microsoft          
>    2 ( +1) [435] Andrew Lunn            2 (+19) [149] Broadcom           
>    3 (***) [373] Google                 3 ( +2) [117] Qualcomm           
>    4 ( -2) [281] Meta                   4 ( +6) [ 95] David Yang         
>    5 (   ) [136] Eric Dumazet           5 ( +4) [ 90] Christian Marangi (Ansuel)
>    6 (   ) [132] Bootlin                6 (***) [ 86] China Mobile       
>    7 ( +4) [101] Linaro                 7 (+22) [ 76] Julius Bairaktaris 
>    8 (***) [ 84] Kylin Software         8 ( +5) [ 68] Mojatatu           
>    9 (***) [ 66] Intel                  9 (***) [ 61] Pengutronix        
>   10 (***) [ 64] Secunet               10 (+14) [ 60] Blockcast          
> 
> Great to see companies which used to be in debt now on the positive
> side: Bootlin (thanks Maxime!), Kylin (thanks Hangbin Liu!).
> 
> Broadcom is only getting deeper in debt, Florian's review work used
> to balance out the rest of Broadcom, which is no longer the case.
> China Mobile blesses us with a ton of fixes and no review help.
> Last but not least data bears out my feeling that Mojatatu re-focused
> on slop-generating fixes and not reviewing what others post.
> -- 
> Code: https://github.com/kuba-moo/ml-stat
> Raw output: https://netdev.bots.linux.dev/ml-stats/stats-7.5
> 
