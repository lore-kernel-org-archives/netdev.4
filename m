Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796324019;
	b=N9wjpS7os0aHwkseHdgUpKTp5/QBicvdsO/xUT/pG2qU8tw+XJGce2/9gK/zV4mVwFXq
	 7MMkgT2YfHXwXtpTLleVxf9u2+IlVAO9s4zmsnKSRFUc229oTP/d+psmu7J9y9Qtr3xbj
	 ssQtbrV3q+Oj5Sc5sRdNLuLJrUx4cfqbwKMbGiSXIP6n3QvsVkao+lRCxGEDzaQYR1tIE
	 PfQMcOD92oFTgcs021GK20dpL8j6Ta1zZuSLbO1XC84pWLKBe6PPmaOGNcGEj834Zs0mm
	 xrfPaIrVm7tbZCjnkYlggnRZEYEIBanKQzNFGOG5gQ8YNp2Xa3tl5Oxf9HLmFYz2y6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324019;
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
	bh=S2cG36pU3LSg4QnVcUgbzioCiLkILa85lyifNn/VTbs=;
	b=ZnwlP4YDSyH1FwwQTwkYMIUJjMCZ/bjCp407c0CbczdCeCYE2MGDmKP4t8siYBf2AQUz
	 5pQzHxhO55jbml6ZbF+yjioLkl15Zm7CW5iJvgMChrI+QW69qgAgCA3g7SSV+wmCf12+M
	 GZ3ldHRFstwukTw+4gLqMkpX0sL4LNC7iPjWAIeD1gBM/ZR9avsqmXx680JcqOPUdYSKO
	 Kf8d3NFk+OMt00ZlpJuXEdxpZMbT9d8yOaxqj6Ets1MizdAKuWy2R0POd3rWAB0TRnKb9
	 IaZxwv7MtlL8tIHjepk8EQl+qtiFVuFIZcEUICNMjcLfFvM0eOyQbn0/d0X12IUD1ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bb9u5Bjn;
	arc=fail smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62FA606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 18:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62FA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bb9u5Bjn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796324018; x=1827860018;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=S2cG36pU3LSg4QnVcUgbzioCiLkILa85lyifNn/VTbs=;
  b=bb9u5Bjnq+HucPW9AMwJX/PilZgrXGr3wbxsmSG5RP7rJT2WbBn5GftS
   DvRxNKou6VBDiOIu+LPvkZxq4AJSH46H3odV/vd0SAWiM3wFqIq/c2CNR
   ZpsFSJogWNsXL/uKZsd/L+82Nms2GRRalduFheT2n+dQJiZ0c/2FbiAK5
   +FcMkELlIub+1JfhCqbXiDAzjkC+Sr+gVIFIjjaCnBHnzeHk9ic4II+Aa
   /4dveuFlfGQ/g+oO5wWfhs20XyEB1POqI5KhyFY0soecVXM9OtcLF996F
   MPAyUucPF7p4fAT7c+RAliXqDi581Zy/E2x6kDne/XI6E9pflnhz/81nP
   w==;
X-CSE-ConnectionGUID: 3GouSs+wSa+E+NXYaJ8i3w==
X-CSE-MsgGUID: MolbVfiASEe7zaLKFUqbuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5307831"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5307831"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:53:36 -0800
X-CSE-ConnectionGUID: hlTkueY1Qlyb1SW4LDzCtg==
X-CSE-MsgGUID: C3f24M+0QJuwwOFbm7y0UQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14054361"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:53:35 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:53:34 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:53:34 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.70) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:53:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vOqEYX1xWqWe0EVHyU+l5CkppqJ4QxfxVT/THMvNBa38MhzfA2Qm6/tB2zZ3EYiwEsCMUhR1Hz1Osn5kBvf28FpiSLzI2Yn+75rg4ySfaf0w62YOxQJNqOkmdqrKvHZXubjOvBYO8B6E3NcsbdEIE3TACPazz2zZMu5bLCUupPlIgQW1dPpunysI8zXW6S6WfdiRCTHgbwZUgheCzmQFBmDcQ7cEGx3xtmF7PW2NX+ffYxF7DoYNze3Npg7Bkets3frXRPBYlr6e0bc9kVxtF/ALseCyPizkSW2MGJL8zFkdT0maVPKc8jUO9kodrhYLHtlHqWf8L+LfNGjQl47yFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QB+JtNOT8IXrkGKmxQ0CdzZeOB4fJYAobpYNSRYeDMA=;
 b=LKMc3E1/GH1Zl6OVVWUyT1IcvK6231Iux1XpQKuYVVoWdVDRO3OnBssj+vFBIRircg1lFkVDMxaZ4CYBvwcDeKKyNvsVxDcdQBXv9bE5KS4IXnvEl4gQxQPyorXMQynwCGKUr8FoeYVVrwSJ8sA3/A899Gs8z9Y3bRKuirWtBfkpEh8GNSPAOxZP05Ivi/RtqWa7LYCS0SwCHMZsD7DxQQvcHY+VADjqLifFhdT+UqjYNpJ9RUKqIGibm5i9Qp39MPKhI+8qsrIEZyUvP7IiODVULpwP1/nQ7fuYnVwbZsrf+6C6LmiqI5LZDIZ20xN2DqVNmhj3PhMGIc+7wfovsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by DM3PPF213267FEE.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 18:52:53 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:52:53 +0000
Date: Thu, 3 Dec 2026 19:52:45 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Matthieu Baerts <matttbe@kernel.org>
CC: =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	<netdev@vger.kernel.org>, <magnus.karlsson@intel.com>,
	<stfomichev@gmail.com>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<tushar.vyavahare@intel.com>, <kerneljasonxing@gmail.com>,
	<willemb@google.com>
Subject: Re: [PATCH v6 net-next 00/15] selftests: net: adjust xskxceiver to
 drv-net
Message-ID: <axG6fZMPFRThRpDv@boxer>
References: <20261127150527.1122049-1-maciej.fijalkowski@intel.com>
 <87v75a1q9k.fsf@all.your.base.are.belong.to.us>
 <axFtSWtrDbAY4ras@boxer>
 <ccc5ef8c-dae0-4f64-8767-5f720f00d1b6@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ccc5ef8c-dae0-4f64-8767-5f720f00d1b6@kernel.org>
X-ClientProxiedBy: TL2P290CA0016.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::18) To LV2PR11MB868673.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|DM3PPF213267FEE:EE_
X-MS-Office365-Filtering-Correlation-Id: 354a4e62-8a29-4f79-7afe-08df516ea2c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|261021135927099003|261028144727099003|10067099003|11063799006|56012099006|261022105027099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|261026140227099003|4143699003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: 5NtWGkGSTPKAvngHNLeOO5PELYyiBqLKb13DjtXdpXBsZD48izNBTdz0c0YJr3lVZRF6tbugw3AXQu3rSAo6UDA6cTzh4Mf1X1BWLnkOFtZSBlqmvblXQT4jjYSgWdTH9qnUjfvfm8M8zc66yo2s9AQxhjJR6BJgR2HT11B3Kquz1/DyZpCeBlYHy4GcNWxhqbEqfhZqO6SusZPNLag2Yb1iBNzb2Iq9qF0w4CWudi7BbY3Vn8Ni41dQMMwlSOsc3vZapmunYzW5rigzJUGQ+LxYRdyFhc1sU2t0RxIK+FlujBaCPVuSZIiVEdOHBXRYLQsArEaTc0lu3hfpnzglP65Xs40U6VgwuwZnH3GkC5PFKdtz+eWKWq7OyXrBGMKrStre1C+4pAjMcQ2GrBJTv0jG2jdmq+PghLSHmhqRLdF53+DYiRk4X6iB1CSYhdZcCuRauMZQy3xw78QR73P5J+gynYtCkK9PAreOiap57d+rvUvYyfiaCF3QBHeR8Zf2Ta6FKN+8fnUwuVxl/ROsmSAawCQ0pglaqvX2ISfy8frOULevUWUWVZ2nceNSRuChdsTJ7Modk5CtjMwb5WXzP/aOG8RkNM3xqj+V6xCsWsK+p25ITfrbZjYFBUABv+tPGAgKBY2mxM3m+mccsxjtX9e6MB9A0lVm5+3OMIz9bHI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(261021135927099003)(261028144727099003)(10067099003)(11063799006)(56012099006)(261022105027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(261026140227099003)(4143699003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?SM2dncfUKFS9b1SU7/XTa2FzTVYwbE8QkbMDggquruiUCrctqGDOKiyKhL?=
 =?iso-8859-1?Q?O1URHLAdhNdKLGi41At+0ZbWL9enN6qTm4S1wCs8QybNxyg2n1E3U2Hida?=
 =?iso-8859-1?Q?S2z9GqcXLVF4I9o1pe06a/hPIo7aQ1HJZvcmZFINOgal/w/Nt5aHo/sN33?=
 =?iso-8859-1?Q?AmCW2j0NLlIhLUOz7HD8DqsUtXwcQHo04PDx7Ewi4/MkIAoisQGI3aAY0o?=
 =?iso-8859-1?Q?e/3ZbpZhLl54HEEfBj6YIrixpo1C6wxfuxX+XIJksH2eqeSXgbzivFfXBd?=
 =?iso-8859-1?Q?xPKIf6hy0s20RagduHirVKjZedsxs0Zqmj8jW/W2kbRym8yubXmS9/5m4X?=
 =?iso-8859-1?Q?pMD0wLXRfkL4gAuehCmzG1J9L9kCzNRBvCfDRNT1nm36f2m2T293FsvWpz?=
 =?iso-8859-1?Q?nGzrSJGRynkpfJwk5joJU2V79fcRO+D5fJXc2MxhplSrU0S6mZgO+CplIx?=
 =?iso-8859-1?Q?EkxmwjSymArTgUstQpvU+zVVHJd/QBJxo3Up80pfxh6P2z9D5DcZEXzaWI?=
 =?iso-8859-1?Q?f8glHb0hs05lcKz715YS2BtXQGq0+FnIPTrRw0/SNOC7HphWBgIqlFoXIx?=
 =?iso-8859-1?Q?MSQKLylLzUsDc0cJNsGyw+UO2Oc3Lp81bFxgzQFDq2seshR9U5JJvOinfb?=
 =?iso-8859-1?Q?rJXRYxsbu0qO7uh3TdmO96OLfXHLdX+QCwIvBP7uBJrde6qu8qPoQwduy6?=
 =?iso-8859-1?Q?gE+vWVQlSsfsYv6sSgYBjssRss26z+S31Gy3FSM7OD0hQgShpt3LUUlVlZ?=
 =?iso-8859-1?Q?Y5FqSqLWUeThqQ4RWAJHSlD3p0TGneCkhVUYpSOL6pck+Y//CRMUROwNq5?=
 =?iso-8859-1?Q?YHOhOX56xAP0m1N0tKfxDJ627RAl1MKaa40MiV7kGWlaIOjZlVnNIDEA48?=
 =?iso-8859-1?Q?4i432dBnENnEwfvdedD8tfdHs2yumHonx3hMkfsBWUYvP+oQBoWpuCWCtC?=
 =?iso-8859-1?Q?/Qa28xVOd8zgZFrnM54rjhyoc+NdL/bP2s/ZDRLiauFZFnCR46QrkwtvwD?=
 =?iso-8859-1?Q?4ErvRUjgYa3jyXTFKQg5mHz5OMXCCa2U1uz74lCihvvsxoRtXP/Ot4Q9lR?=
 =?iso-8859-1?Q?JQTeo6aXIZc5Nd70zO+hyrs0+5kR+zHdMrhK8eIrz+OXTVgad0WuYx78oN?=
 =?iso-8859-1?Q?BtjRJJd5kFAgOkuVeQvaL+yVMFgv2OXMn+Epoj9EjaxEf7AH1kuZF30wOB?=
 =?iso-8859-1?Q?bE6Ci3SWbQ1++g7DzkmWzcaqgyqPxVAec1RGA7RjKPZ4grkiIF1LxIWzmL?=
 =?iso-8859-1?Q?kaGUpRSQdrwNUPJ/HX03T1EOhmdbHom81tva4GcOgENBD2ARk10Ovlkqyr?=
 =?iso-8859-1?Q?zGfAYni1Rx4ROZiK14thoG6YzoLoFreHTLQKVjkyH5mqlFOY1PAOSpLD1c?=
 =?iso-8859-1?Q?hUP7ov6BC0bFUI82NaIxOctSi9lLiv6M9ir2RV9RfhUYEb5POQYolDS/ta?=
 =?iso-8859-1?Q?Szge5vSTr6tVl9ahYcXby87cQ3g4l5H6izfrUFNh8S7tPNvNMBM36Mh2fH?=
 =?iso-8859-1?Q?J3v5BSQd3osWytGAyuhhsAVQQL9RvJ7u/QdfwG6rBs+7LutXtPVYwSZjVW?=
 =?iso-8859-1?Q?ShDB6zzv+Kw0nYbON31Ua75PhFHcGBDizT+VjvXQbaAk6HBvi15xBrvcbL?=
 =?iso-8859-1?Q?KHuy3IDrWQoBwWkD5j8n2UjCgq5zVLMBmqERBgCVQx9pX4cA9ALXkiYq6e?=
 =?iso-8859-1?Q?I5FI4xP4Ab7Ko4GoeQX+nV/IS4YqPXsgLN7plsOSjJrhNrskTk9YggElt8?=
 =?iso-8859-1?Q?M6gQM0VEwhaoFxq1Vj/q9Jt/1Y/yXUbBLz76sWRcfUj3JfXweaBc0S98xC?=
 =?iso-8859-1?Q?OaaTKDYGZ8zPa8MHAC4OegT1GCVvJ8Q=3D?=
X-Exchange-RoutingPolicyChecked: Mq4XLujtolW5Ge/FUgyKpyw4zU9zK3Xs9LGtsJOAyAAZXeGxiWVsHDOwWaK2J0aHhQubJNeovRAzVkgdRrXz2FQV7VoMM2ptHj2vLwBGVwzKncCHCUxAA3iMoXYTKND8GSrY8rE1Fioh/jBsEvLNsSfuxWCv0vvmx7f3HJYgH7bebt8ZkkzwvQZ9wh45+HAw3oI/s+WjKtO+pBEHDMa9UmmiNb41SYvOO/bE8KnUrhd6He/hBPLY2BvVX2fPiDsBTxU+8AQrsDjVKXk6MQzR9CinGcqxRG3VxWynS0y7RdVEWv8cU55AkvHNnvPmvh8gcOg/lYeNndO1I1IeEtAuSw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 354a4e62-8a29-4f79-7afe-08df516ea2c3
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:52:52.9895
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M87usyTJO+QJoax4XXYo/qjzaQjMCxzv9yiD8ZuTG8m7On/Ff4fp7XTw5oW8OzZa94D3SJbxLru/9crW6dhzR79387r70WdHsd0uc/RLHNc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF213267FEE
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 07:19:39PM +0100, Matthieu Baerts wrote:
> Hi Maciej,
> 
> On 03/12/2026 14:23, Maciej Fijalkowski wrote:
> > On Thu, Dec 03, 2026 at 01:51:19PM +0100, Björn Töpel wrote:
> >> Maciej Fijalkowski <maciej.fijalkowski@intel.com> writes:
> >>
> >>> [0] moved the AF_XDP test suite from selftests/bpf to selftests/net.
> >>> This series hooks it up to drv-net, so that it runs over veth in SW CI
> >>> and on a NIC in HW CI; so far our HW runs have been manual. We keep the
> >>> existing xskxceiver cases rather than start from scratch.
> >>>
> >>> xskxceiver ran the RX and TX sides of a case as two threads of one
> >>> process. drv-net needs a process per side, so each endpoint becomes a
> >>> process of its own, and the two talk over xsk_peer, a small TCP control
> >>> channel: READY separates the steps, PROGRESS paces TX by what RX has
> >>> consumed, ABORT stops the peer after a failure, and SKIP makes the peer
> >>> skip a case that its endpoint skips.
> >>>
> >>> drivers/net/xsk.py runs each case between a local and a remote
> >>> endpoint. The remote one is always an SKB-mode xskxceiver, so the remote
> >>> needs no zero-copy support, and both ends share the packet generation
> >>> and validation of the cases.
> >>> - Without NETIF, they run over a veth pair, the remote end in a
> >>>   namespace, with the local endpoint receiving in SKB and DRV mode
> >>>   (skb_<case> and drv_<case> variants).
> >>> - With NETIF, the local endpoint runs in zero-copy mode once per role
> >>>   that xskxceiver -l lists for the case (rx_<case> and tx_<case>), e.g.
> >>>   rx_SEND_RECEIVE tests ice_clean_rx_irq_zc() and tx_SEND_RECEIVE
> >>>   ice_xmit_zc(). ntuple rules steer the test flow to the AF_XDP queue.
> >>> Every case also runs with the local endpoint busy polling. The single
> >>> interface (loopback) mode is removed.
> >>>
> >>> Over veth, the cases that cannot pass are expected failures without
> >>> being run: XDP_ADJUST_TAIL_SHRINK_MULTI_BUFF and the XDP_ADJUST_TAIL_GROW
> >>> cases, which hit veth and generic XDP limits, and
> >>> HW_SW_{MIN,MAX}_RING_SIZE, as veth has no rings. We can keep them, drop
> >>> them or run them on HW only. The UNALIGNED cases are expected failures
> >>> without huge pages.
> >>>
> >>> Patch 1 fixes a stack overrun, 2-4 prepare the split, 5-8 make the
> >>> endpoints separate processes and remove test_xsk.sh, 9-12 adapt the
> >>> endpoints to two hosts and list the roles of each case, 13-14 prepare
> >>> NetDrvEpEnv for veth, and 15 adds xsk.py.
> >>>
> >>> Known issues:
> >>> - On ice, the RSS reset over netlink fails without [1], which NIPA
> >>>   already carries.
> >>> - BIDIRECTIONAL, STAT_RX_DROPPED and TX_QUEUE_CONSUMER do not run on
> >>>   HW. I think BIDIRECTIONAL can go, as the rx_ and tx_ variants cover
> >>>   both directions.
> >>
> >> This passed the NIPA run, right? It would be nice to get it run AF_XDP,
> > 
> > Yes and no ;) SW pass because it runs, HW runs were skipped.
> > 
> > HW runners are skipping this because of lacking bpftool. Matthieu, are you
> > in power of installing it on hwksft build node, the way liburing is there
> > for iou-zcrx? Only the build node needs it, to generate the xskxceiver
> > skeleton. clang is already there, nk_forward.bpf.o builds.
> 
> Thank you, I didn't check why these tests were failing. Do you need a
> specific version, or the one from Fedora 44 repo is OK? (bpftool from
> F44 is now on the build server)

it will be sufficient, we only needs to build skeleton as mentioned above
so no fancy feature usage.

Thanks for getting back to me!

> 
> > None of this shows on the contest page, since new tests on HW are
> > autoignored until they pass;
> 
> Indeed, it might be a bit confusing... Once the tests are stable, I will
> look at improving this.

Awesome.

> 
> Cheers,
> Matt
> -- 
> Sponsored by the NGI0 Core fund.
> 
> 
