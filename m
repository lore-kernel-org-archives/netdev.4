Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901638;
	b=NJHiCbz1fwIaCk6LPHfMWfE67Z0dj89T9He84MMbBc/c/7U12Q5mzjlvMgJkKAmQiwrn
	 eOSRzFp0UnmuAvxsPp+vMsgofSAThqhMs/qTlGo8AWmjLGqxyUGCAl/oSoglAGyDJnKaJ
	 1+W8tGBgJGzwcPpUJtaXMOjB5IPcRNb1+lcR0PZlyiuBPlOx6b/v1c8Cz7WhC0Nw95Rvm
	 N5V4aXfvtx6wLS4Mc1GuzBjL80SWmF1V1iY9pBigkB9zi6wFeEMxfPiYqoWDx69dXQl4o
	 dmxu7bzeKki9GqtrZOIszdq8kwH2Spbx0px3FBTN2ArCbiwP+luNKwGmazv1bFbpKwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901638;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=IreBQ1fVlckrpXu0jhDZ/TvS0mzrRbmxwKunmbRzPnU=;
	b=Pu5ZvPkA56niJylKWoxF6RZunur6NMI3fLixeCvthVn2HMUYirtWm3+td0kvWneAeUzo
	 3oN+GAstRDz1pbxjYB2ah+CP1+CvYEjcGQ3kByzVkW6K6QICP0UbWde6cmynOeaO1uRjH
	 XQB/doSv2auHXSW774qDQ8C4EGeLccy1xgjNrZLoPN3OFIdZYe2bUludlgIzRSF3IkS51
	 xc8WPrhIKkha+dJmSlaevpKiY/JkYEsRTW11asnVULYp0NXnxvwbIpHOWDh1abgoZJJCa
	 0IQbxrJs+NYFOKWCO10/W87+ATjcNWuQHKq011/Jyg+rcj3Hpk0xevGXGPw+atj33bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oj4SQDZh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88436606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88436606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oj4SQDZh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796901637; x=1828437637;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=IreBQ1fVlckrpXu0jhDZ/TvS0mzrRbmxwKunmbRzPnU=;
  b=Oj4SQDZhiZQFRcj6VnQCDEmCUlwyjCfWIwY3JRkdnwUWsRm1xC9yO85N
   /9Am3GK1QplL4dcUb2UU/r2W9OTb5wKTYGDNrPK2FnzBbwmOm+Yo+zGYO
   Zth2yn+Fpg/ThLi48kgqu2+dNLooCk76KBoginAuFVBER+pDDk8/iXCrS
   XeBv8NuoUqygPPGVxf+/JNCDQFyX4PBBS0sSPU5A1btLgQfyntI6Ur0sV
   q60r6WaAV0qwkxm0TsXoagJZ62F5sYdOZJvmHpMJn21y817fQXQwidfkJ
   1rdXgpnNMUkhQxV9BIruKT/MgfnH8t+xo+oP/ENrdyiwbOmvvPQQj4ufz
   g==;
X-CSE-ConnectionGUID: XddHgpR+SwS1G9shbvRlSA==
X-CSE-MsgGUID: kj9sbf3uRUyPYmT3VSqurg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5799375"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5799375"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:20:36 -0800
X-CSE-ConnectionGUID: cXLIy9D7RrCmBV3pum+Eaw==
X-CSE-MsgGUID: 9UrHPqASQUKNMiiS8qZf5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15517140"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:20:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:20:36 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 03:20:36 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.31) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:20:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r3G38O54fOOkOVwe8apBkLYfnpFHJbpE/1jFcfOLiOn27uSGKyvZXO5d3ZuWyfJqaB/n71BP5n6gyshwcyx8eCbz9qAb+lx1PhWRGWvacdaEKFUcy82S8e8EMYdv8LE6LQGYlskGkx4mzC3JQvrdgzIDzLvKoZ+vYwFMS5LQuuy1oeT+MpEuRV6FmKC2yNdCq3Pruiy7zI2X2yEuwnpfx4NE4mt+02mmMwxz9chIcfycD3zEwZkJ5cAB9ACBim+G2YyKlDlVeDdXSXrNIPnN7ku+XBsvhEVo8tV5ldjRWme9eUncXtJPIcrzgtyKFSiKuK3YkBnSnTwlvzeopeD5Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IreBQ1fVlckrpXu0jhDZ/TvS0mzrRbmxwKunmbRzPnU=;
 b=tf+tgIqybiaJ0FcxWtqaRSbuzT7O1fvPp4nM4LmbXNcZOfKhfKT+25O0btb73aoSKktL1IqQUF8oi6O5OoRKssFkrBjIDITRgcxDy+RfT1qqE2m5180KWfWxCzegPfML/6sH2l7CGDQ1TZrunWB1DF4FL/gOFA2DU9DfToKga6SyAWQ0kkd1wTf+pIE+bSsAwfZ7VcwcnYGkPuDY9Ohm8I+F6uOMZQCqPp/EOti4X5dAdnNuLQzN/xdMqOTLj18UMu8Szvv/p7l8FWftTmzq2YN1JwFFquIF5u+3DzmeWw/7ZURaBjDtSQkCPBdoalP39dgqAaKaxSRubLWHBBfnyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB3978.namprd11.prod.outlook.com (2603:10b6:5:19a::14)
 by IA1PR11MB6345.namprd11.prod.outlook.com (2603:10b6:208:38b::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 11:20:28 +0000
Received: from DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca]) by DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:20:28 +0000
From: "Singh, Ayush1X" <ayush1x.singh@intel.com>
To: "mheib@redhat.com" <mheib@redhat.com>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "jiri@resnulli.us"
	<jiri@resnulli.us>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@google.com" <edumazet@google.com>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "Nguyen, Anthony
 L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "horms@kernel.org" <horms@kernel.org>
Subject: RE: [PATCH iwl-next v6 1/2] i40e: move ATR sample rate from ring to
 PF level
Thread-Topic: [PATCH iwl-next v6 1/2] i40e: move ATR sample rate from ring to
 PF level
Thread-Index: AQHdWYeCKaPaspHbUkiLiOxTAIOYf7dWfMGA
Date: Thu, 10 Dec 2026 11:20:27 +0000
Message-ID: <DM6PR11MB3978B2D30A7EB629B135923FA5542@DM6PR11MB3978.namprd11.prod.outlook.com>
References: <20261011134952.54887-1-mheib@redhat.com>
 <20261011134952.54887-2-mheib@redhat.com>
In-Reply-To: <20261011134952.54887-2-mheib@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB3978:EE_|IA1PR11MB6345:EE_
x-ms-office365-filtering-correlation-id: 5c2169a0-ce7b-47b3-4677-08df56af980c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|22082099003|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|4143699003|11063799006|56012099006|6133799003;
x-microsoft-antispam-message-info: BM0cmeDzYfCi+5VxY8qoLAKNxp57VjJTMvX2e89x9Ln6Qfynok9KROu7NuqafTwKEeMr33K3tP3udJHktFj2dnSQLqzVwfbn1aI99uHbWSpwMfUmOoUxikUhqjs1YSXnPi3RMCtYv11W0bNhePdUlCtBnmLw+MDRd8q4lKQsv8oBSjwM4l0hPQDMyBu99rToibFmbd8KQi5ZrIbOis2kAQXjSdqatB9b1aPz/cl9pd6R6vW5C7aR+z22aw8jJPxb6iVfvxIbxrvRUaaaiDxCnaCKmJzjBJYoZSOjxDv1ixtbR8vx73A2xN+wP4lb8bpcglHVJHN8LLRXL/UUsITM6iFXJ4lcqqAIFmL70KSp7O/VyCF0oDe/xTOmYEgTJ7l7ccI6Iu6wJL+GrBfEPCERL48sBziAj5uHBHb5snwvi2WBK0wRSqf+sNiAmUWLc4DAlOwjUBngDAU2FvL5HCBMDDHJpu6tcyFN7WQyu4+86MtlJNzMlfWXW3RdcJwJmi/buL0OiHXIVZmI0rhE6XsdYvp/TJ3kOTq/dRINtBPly//77x7yHL70dq8R8U697TnM/den7mhFv1iiPp7JKjph6cYPquz+kj7hIvMwbsP+Gyw7tfX3tBkxTE7zQEF8h2q7F6cWtlTWePe6mwM5U/L1YkgfrGqkuWzxnaErMambQqTLFi6BoVM2tqA6C+icFg9C4S68V5jIXM9B6QZ8BlDeXGPlJpkKwy5UPNBzH1CVzqI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB3978.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(4143699003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?45gdXfPmNmFXsZQdt/iiWxYTY5vL+05gCFFldG/Sz8k147tMJ4twZsJB7WAW?=
 =?us-ascii?Q?aSpCyid2eR2ZOAKModDsNUwHlSGmcYYh/iaL6p4BR2FqoSO/M4ft7sBveYqP?=
 =?us-ascii?Q?4uZxONnSqj69LEoP60FW24UHsYdyEmPIg72z0AeNdy+l/MSzLdkliJwex+tK?=
 =?us-ascii?Q?hDNlsjtXnGdTeY2oWHacKoFAGuw2iIo8SiPqrNeMMFugWbub47y7g2227v+v?=
 =?us-ascii?Q?eiz03mIXUOsUx0nFV7felON9IxbcsS/yVhmCaMN14qKT7DbvcTY7825GGb0U?=
 =?us-ascii?Q?jBmuE8Yk/DhYBzvSxbTes72yXnjB77KeuQXtxN+WdTfIxzfqBoa2ox+iDIqw?=
 =?us-ascii?Q?iCXgnyyt0sTomun8t1NUVcHOUTlkmEhqII/GHTFhW9vbgctAZeVlxmbZEQw5?=
 =?us-ascii?Q?oM3eEqov4f2QuMEfb5ksqv5ihcEe9vdHON8DT6eHucj7MBPEjwl50cdHm4zR?=
 =?us-ascii?Q?hkzg9Ps7qQ+hDb8dbVMJDxpztuamwxy85ZSjsez1o2ce5YqbRwl/SXnsChj1?=
 =?us-ascii?Q?zRHLCrdpBcqGIkYK/A80TdiGfeldu5StWByd/Tv+6fFD6LJ6RipSG+7hWHm+?=
 =?us-ascii?Q?DSnRuexuXkI/+nfPGO+LHMpvbUMrtDkwKUiBd1rmyozcxP4fLyyJ2DYYNtOr?=
 =?us-ascii?Q?NAcKMloqwtxPVLnqntB3VVmo5XuYgPUgXNZ30xtHCVO6p+r2nm6T/d3CeAPn?=
 =?us-ascii?Q?pqeWCWtCPvQKXuxelMfXB4cPFEJ3n+GZYVrnBypb/vkivrOMYcMrNz4QCEz+?=
 =?us-ascii?Q?v7MLoVRqq0KCOzUc+dKjmMmhTNnFG4OaQiItTJgcD4IdMP/TZE5LTex9IqVn?=
 =?us-ascii?Q?pnZzbhzHw8MQNCv87fgeHMgsQPfnPCJPc0lv1fhVZhwJ2hM4yCCXUyg39rix?=
 =?us-ascii?Q?H1wpzKw344f3g3LUZkCfa2qFeFLquMXnKHstHAIKyIH6jF6bMy59J634foqE?=
 =?us-ascii?Q?/L1O9LjexUv0VjufUX6MDEwrMh3MI8uNeEc3wzbr0MTwpDtF1edXoXbeh2RN?=
 =?us-ascii?Q?EvNgbSW6Vx7nA/85Jarh5Y2P3SPVy0F0zGdV3htu6vg46MXfikNRcHI+gASt?=
 =?us-ascii?Q?sDvIIv2Mb85RB5EeoGtXzyR2pqigsQFoFk5ekV+UoqFtOcYZOGVioZZ6D1xa?=
 =?us-ascii?Q?yaJbzk1V3m4OqqQC3h2RgQdYlPAcpFv4VJSEfBc++pGDT4XDbPcIOiJyB/Xe?=
 =?us-ascii?Q?RNe+lxld9yfMq5sBGZpTfYRSnwcGRy67Zkqsl3pc6xAZS0qU0WnVX3dtOzSK?=
 =?us-ascii?Q?lattmbnz4mKbdkXaJVPuNbS0bVSttRVioN7+Wzc7ca3BEJm7S5XwBkUAQsCo?=
 =?us-ascii?Q?z5+xBh6HxF5SUXqWKG//BLg6gxceHTuBHy+sWLsRI6mYZullA6V1TeZhwziC?=
 =?us-ascii?Q?6FXPPCBxJGTknArom8cwAol0mh0EwgC3dzueAGerRgrPvJ+q+XX9HgLmjrsw?=
 =?us-ascii?Q?+TQXxI1MpIp9O51qVOuGmrvEqBtSuynT495VBVVIJy0BNVkdpy3vwgI20B1R?=
 =?us-ascii?Q?szSmq0+J3Mz4tpE4NAYLaqqW8VCF7S0foa7k5PHRTQERp9lR6R6RINX2WrWO?=
 =?us-ascii?Q?RcZUg5pDuWUTR0uERb27VKK/v/JhzMGsCXXBkPzdozfCcMoAyhvHoqQBkxim?=
 =?us-ascii?Q?pirQomLxy655VjPIwv/m/kzeluv0RSIMDRvzVULodWiuNvh1FrpVGCQhP+O0?=
 =?us-ascii?Q?zolJcRcQNWDL901rHFbRr61PVfcGFrM/MscAf7xrVgAQASpjdjIz5zUZZq9b?=
 =?us-ascii?Q?v5LmE41xgg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PuHCFMIZIIWQa8xsTwiXJTMYD55PyzJgdSwA3OmUiMWemKzObl1D2IPzqJYRfOGJTVnAde1lqwcByAjuYSWuZpGLjnNm9klwraRlspergrpevQhOLgV3LjYwNS/OUnu411g4V1KGJ+sWpRfyCN69JCsEz0xWu6Npc+pvQ0FNnbNne/qmw/dT3jqsq8G0uMR2YO9DL/w5ogdXbWC1WMin1N86s7tmEMdx4p0BcrTjpwdDCcVfon1h0Q8bPGnSkHbX7Ja0oQAgUtmN+uq8KsLPF/3vY+8t4V9H84LelrGteG4AwOlxAXP3CW9R2ZVuKZDRnf4KFBD2+V5uEe1nzVbO7Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3978.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c2169a0-ce7b-47b3-4677-08df56af980c
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 11:20:27.9629
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3jyO8VVWQjriVStfp1DcI+iPIyTJhHMugZHNfEQ2l1e42x0qnCKftYBKZ3U1kReU6JN7+MmOka3UXfiPMWyWsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6345
X-OriginatorOrg: intel.com


> -----Original Message-----
> From: mheib@redhat.com <mheib@redhat.com>=20
> Sent: 11 October 2026 19:20
> To: intel-wired-lan@lists.osuosl.org
> Cc: netdev@vger.kernel.org; jiri@resnulli.us; davem@davemloft.net; edumaz=
et@google.com; kuba@kernel.org; pabeni@redhat.com; Nguyen, Anthony L <antho=
ny.l.nguyen@intel.com>; Kitszel, Przemyslaw <przemyslaw.kitszel@intel.com>;=
 andrew+netdev@lunn.ch; horms@kernel.org; Mohammad Heib <mheib@redhat.com>
> Subject: [PATCH iwl-next v6 1/2] i40e: move ATR sample rate from ring to =
PF level
>
> From: Mohammad Heib <mheib@redhat.com>
>
> The ATR sample rate is currently stored per-ring and initialized when eac=
h TX ring is configured. Since the sample rate is a global policy that appl=
ies uniformly across all rings, it makes more sense to store it at the PF l=
evel.
>=20
> Move atr_sample_rate from struct i40e_ring to struct i40e_pf and initiali=
ze it once during i40e_sw_init(). Update i40e_atr() to reference the PF-lev=
el field. Change atr_count from u8 to u32 to match the sample rate type.
>
> This also changes a user-visible behavior: previously, re-enabling ATR vi=
a "ethtool --set-priv-flags ethX flow-director-atr on" did not resume sampl=
ing until an ifdown/ifup or PF reset, because the per-ring sample rate was =
latched at ring configuration time. With the PF-level rate always initializ=
ed, the flag takes effect immediately.
>
> Trigger a PF reset when re-enabling ATR so that fd_ena is re-evaluated in=
 the TX queue HW context.
>
> Signed-off-by: Mohammad Heib <mheib@redhat.com>
> ---
> drivers/net/ethernet/intel/i40e/i40e.h         |  1 +
> drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 12 +++++++++++-
> drivers/net/ethernet/intel/i40e/i40e_main.c    |  9 +++------
> drivers/net/ethernet/intel/i40e/i40e_txrx.c    |  6 ++++--
> drivers/net/ethernet/intel/i40e/i40e_txrx.h    |  3 +--
> 5 files changed, 20 insertions(+), 11 deletions(-)

Tested-by: Singh, Ayush1X < ayush1x.singh@intel.com > (A Contingent worker =
at Intel)
