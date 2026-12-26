Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=44.245.243.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798286628;
	b=tLrPMz+7DL45wo29eoQYtjsWcWK4FBlPevxn1V+tQQkAdg4E0jR8bBn87WoVM/R5VKAY
	 fy+ZLCk9iUjYTCzXHRMugzwGGciNnd6ND33h/sBR0R7RW+ygjJjgOteXY4ZjPVsLzVGcX
	 y5R5B60cAKVD+WMbqbRF0KhFmS9iEaBWaEWThJDq12d6rETrIxUsUwQv4CoAixrFVZKrz
	 6uSbXoYp1nK8cM33AyARuouNKYly+loj25lQl0qNXjju76NjWh6JX94YZtTqHjusp50Vz
	 ZA6nes5ltduxqbXoMflI7fv/UZC1Zjnhfzdd1wILZwI8V5pEEs77LUWvdrMqC++GM6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286628;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Subject:Thread-Topic:Received:Received:
	 X-Farcaster-Flow-ID:Received:Received:Received:Received:From:To:CC:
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
	bh=BdC/gu6yLtsRhhVjDwwEmuptpuvi1Oyn0TupmOvvhnk=;
	b=TNDRRm6PYy/vWbbGpLrfmW9C6AiC09g7YaqC9NnBsAkp93o4or4Nape14nXfZrl4Jqyn
	 XbD17x1YnEj+EH9HseGhF500NZbJL7IWnw24F9JRsmTs6h4Bad8O0Q/wsYJAuoMLpWENt
	 uEXZyNBiAb73ZxPemiPQk7PIq5OVSQ5dmZJ9ZPHvGJlVwgvkET0UJWuDBijVIXsuU9MUl
	 HvlfVL8IiTdqjHBIJYNewnQ8cdeYtXWFfvHvMoA/PRMo2nNmn0MUHz6ANlOD7koffIJ9l
	 FKKyMsoLM4I6Uy8kYVnIwXoHDOTP4PIZYCgv2v7NRCkdrOqfewoEILbGwDGPczjfQcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=pp3qi76h;
	arc=fail smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41A8606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 12:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A41A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=pp3qi76h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798286627; x=1829822627;
  h=from:to:cc:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version:subject;
  bh=BdC/gu6yLtsRhhVjDwwEmuptpuvi1Oyn0TupmOvvhnk=;
  b=pp3qi76hW/RD4tIxoP9FbnaDyOdlYQAn0ngB8KkwF5isiAuF3zV7LoKL
   FgBGWdBcIFZmQePdnqiNsuGiIchWPlmMkv/9sQ8YwIqYQpf9/8mBoEsGk
   wQEs983JQybTqNRGG+oAlKeDJ7hj84m0qWshu1M9yHzMLenP1Cp+qgoGP
   RRLyUbOm+6fXdKofi7O2dzOGg0ze9glmECcUH4gQwpixR7SgdgIvkmRsz
   cpZCJkIuNhvHkoBfuNaUqKW/gHzG19wgMGYV4iZmmZmafoppLAkwWlyDt
   2EYOMDGwlGDLVjDt3ml3m3I+FXkjm/zfQVe7GwIQz2hvxCvIfvH+o84Iu
   A==;
X-CSE-ConnectionGUID: TUD7GNbhSZy8hbvdFwu6eQ==
X-CSE-MsgGUID: 4WGl8/ARSs2THBlztJuiXA==
X-IronPort-AV: E=Sophos;i="6.29,128,1794873600"; 
   d="scan'208";a="37672801"
Subject: RE: Re: [PATCH net 0/3] ptp: fix uninitialized sts in PTP_SYS_OFFSET_EXTENDED
Thread-Topic: Re: [PATCH net 0/3] ptp: fix uninitialized sts in PTP_SYS_OFFSET_EXTENDED
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 12:03:45 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:12655]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.29.92:2525] with esmtp (Farcaster)
 id a596a891-d725-4b40-a0bc-ad61e029d43c; Sat, 26 Dec 2026 12:03:45 +0000 (UTC)
X-Farcaster-Flow-ID: a596a891-d725-4b40-a0bc-ad61e029d43c
Received: from EX19EXOUWA001.ant.amazon.com (10.250.64.209) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 26 Dec 2026 12:03:44 +0000
Received: from SJ0PR08CU001.outbound.protection.outlook.com (10.250.64.206) by
 EX19EXOUWA001.ant.amazon.com (10.250.64.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58
 via Frontend Transport; Sat, 26 Dec 2026 12:03:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=toptfNS3ir5BDG6MiWEKUaKJKGmtCoCem4bHF5cnnS2acmrRnYec4Oc2Jf0DkGpKs3f0nPajPjxeI/jKu3p21mTdACWMjbR/Qj/00FlM8T3skh3X+5uHWJsAlGZd5lKd3z4eE7tc8CXeYOddjqNXxKEPiDrt14nKnX11fcBiCM2kIgL/FEd55/MrWh1PKLpFLO93YzQ5xf5igb34xSWOf6NaSk+PSei2uwiHe7QdWRf5fSYMn7FGnicMmR5JsVp8lNkuDJe9IFA4ZH08/2dEf7xprZdcno3vDSBg5g3xLiP5+Z9saeR3/0qZIaNZIbYouNWFgGBTWzLFk2Y1xjRDYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BdC/gu6yLtsRhhVjDwwEmuptpuvi1Oyn0TupmOvvhnk=;
 b=fi/avUlhLOsmRwhJsok+L0gNLf++BtbHljgfXXjFkY/hEsX2XolqSx4x++qaS8qOEdtbqqP1xyG0N1BvXwEn+OM/102fzsiKuH8tYj5E+c+VXYVJ/NK2dciW5clzqu87gftjfIuHAn6bmRsSLfTHUj3kGPPjCteEl7mPvuVgNIe+yeI+ezFhpzlrPvWkCXp4vCW6OP2TX/p8XM9e0TYkinlzI8xZfBhrbPsbDtgTRTtaWy1KzGb1ZoMs7P2Mpx60BWAjsPld4Zqh5sxKntnFsy3qCc4lefvYu/nXeakuQu/kCfDFaCv/efeXBdlEi71YF4xMRDGOWKFvkf8H+gfInA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by CH0PR18MB4276.namprd18.prod.outlook.com (2603:10b6:610:bb::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Sat, 26 Dec
 2026 12:03:39 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%5]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 12:03:39 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: Richard Cochran <richardcochran@gmail.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>, Huazhong Tan <tanhuazhong@huawei.com>,
	Yufeng Mo <moyufeng@huawei.com>, Guangbin Huang <huangguangbin2@huawei.com>,
	Andrei Botila <andrei.botila@oss.nxp.com>, Heiner Kallweit
	<hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "Radu Pirea
 (NXP OSS)" <radu-nicolae.pirea@oss.nxp.com>, "Kiyanovski, Arthur"
	<akiyano@amazon.com>, "Bernstein, Amit" <amitbern@amazon.com>
Thread-Index: AQHdlS70Cjc7CNe7lkCvypMbOpRROrdvNImAgAACMIA=
Date: Sat, 26 Dec 2026 12:03:39 +0000
Message-ID: <DS4PR18MB988372D513B8C530787208002EB724A@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <20261226114652.3854815-1-saeedb@amazon.com>
 <179828589380.3287.1831994983362047089@kernel.org>
In-Reply-To: <179828589380.3287.1831994983362047089@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|CH0PR18MB4276:EE_
x-ms-office365-filtering-correlation-id: 1fc870e7-c8b6-4283-e6a9-08df63484738
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|10070799003|366016|261223233116899003|1800799024|23010399003|376014|7416014|38070700021|6133799003|18002099003|22082099003|261021121427099003|261022075727099003|11063799006|261009223027099003|10067099003|4143699003|56012099006|261102123227099003;
x-microsoft-antispam-message-info: JoiuuXSfDkCnLKTuzTelTQiQqQEimaWNaflmhQMLurATKcllqIm46YcuaHLMh1b1apxrsMSl7Qpx/CK+auifJnMrKYRKTNaQSjTSWcOM+xtsBl+mkbZz07tLJcpdubBZkWnoFC8TXExI+Mza6gJD0yqCF+Eumn006b1vn28gys85qn2WRlhqrtNA9lYFv2NkoLCkxR+UbfIjoJVTF7jV2O7wzd9fg2br2xBzl+rQk6NCeM7uW2cKRLWULww33vcBvsl0A9wwmQqiGJVYPE2KCpvVcp6iRkQ2TVvDDgsbidl45ouR7WSlaRbxek5NM8eCZOU1rJifeNukqJaL/O8tukl/SNd2XD8MubX6TB19cj+dYhpGiWkuwKkZz+9hNWpymF+zAXEIpnO4jfj2aQB7lw7/nSAp9FILMN1KPH66LPxYXHeJWnGugWg/n7IB54O+UvIin0qvE6KfqjLUit3wZrNJQvV1pk+l6fOe2+TzqpEq/TNQWuUcXR6gGvi6X53yVhO9T38ot5cEBu3FHgZmcoURkS3unlu58A1CFzEs4toUM+4nsJU4OdQFaH9UOMPiWy78QE3uFe/Y8vbRBw4ZdAD1Jtgly9K0fFegDNwiMCdmb2WxLLg0wHqCE2kGW9zGYCgQSVQ0N3w2KvmIwugWjOQDDSG3UFCMxT3BtGs9CsA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(261223233116899003)(1800799024)(23010399003)(376014)(7416014)(38070700021)(6133799003)(18002099003)(22082099003)(261021121427099003)(261022075727099003)(11063799006)(261009223027099003)(10067099003)(4143699003)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZllhdjM3eVc5WGxTQWdwMVJHd01IRDNUYWgreTAvUWxQd2tiZVBHZ2dFMDha?=
 =?utf-8?B?NW5WRy9wWGJ4MlVxQmNxZXkzTTY5WUV6Q21Td2hsT3lUelBVdUlsM0ZSUk9G?=
 =?utf-8?B?eE12aWdEemEzNGZWaUhHczRaMVI4WUhMd25ZeGJ1L1B3VFBuUk81bG93dHdy?=
 =?utf-8?B?bEorc1ZseGt6VytvdElHSzg0dU1UWW9tU2V3Q21VUnBwUExnL2pUck5NWU9n?=
 =?utf-8?B?NVE2N2FRa0NIc2wxNTNCS24wWXlDNUJYYlk1YnpvTGVSOGxocVJORGcvSTVh?=
 =?utf-8?B?ZzJ6UXpQR3FLM2M0RmlMRFB5WEg1MmF2MEE4akk4VkUyK1FVNWtCNEVVVXhZ?=
 =?utf-8?B?dXh0azhvN2tGc0JDK0VKSytRWWRDZU5MYjd1TXJzeDRka3FFaC8xaDZCNTBn?=
 =?utf-8?B?V2FnUjhaOWZQTWdrOTBERUtIZjc2SWVMSW0rK3ViKzJNS1VmaWhxVzVHNXhx?=
 =?utf-8?B?d0JUbWhqeE9MQ1A4bzNyNWdxUzE5c0lvRnluR1JwL2krUmhSOGt5bDd5cWd1?=
 =?utf-8?B?NGQ5b0FycHNRV3I3dmNtUmtoL081N0tIUDhBdFhKMVZxSzhZZEg0UmFNVDF2?=
 =?utf-8?B?R1lvekJzYzd6anQvWG1DekRrNVFYR1RZWFZ4VUFaYk5VQWsrY2RHNjFPdWEx?=
 =?utf-8?B?V29rOTUvaHZYaWdsL0VUbkVOMlNEMG9ETHRuTllla0dSbEVuOHNmTVVVcVg0?=
 =?utf-8?B?YUVLNVgxVlBvZFZ3YnhiY1FvaXRQK1Q1cmY0K0w1Ky95cEVXNkcyYTRpaCs1?=
 =?utf-8?B?Vk1oS0xhQm5ES0orZzRGOEZ3S1VWdHVxTFJaMnNPR0ZqWTFQUXZOVDRxa1dn?=
 =?utf-8?B?V2VYYU04dUV2ZUV3SGVtQVAwTUdTbEcvTWk2REJqLy9LRE9ubnZYcGFHc3k1?=
 =?utf-8?B?ZGhvTDYzbFZ6aUhiSUpHLzE4QjNvdzhzemlXVXFjT0VsVUR3dEdzWHBxUUJm?=
 =?utf-8?B?UHovRlQ0TTltcTk5NGQ3bHRsSVlHUmpvc1RKZFBQaEJBc0VaRXV6Nm9CMjV1?=
 =?utf-8?B?UStrL09aYkEvOHVmU1hnQ3BJUkZXcmE2RkJLY1AzWWtOYWJwVWZXV2RFRzNq?=
 =?utf-8?B?TWVsNXh0MEhaV1I1ZGhqZ09XUjhtM2c1czl6REhSQndBdFowenF4Y2lDSmYy?=
 =?utf-8?B?OUM2SXNZemEwOFFweUJqS1ZvOGorT2dyd0dNVVk4SG11cDlpSlhjL1N4YjR5?=
 =?utf-8?B?UDh2WXhnWmRVdW9iNTBLOHh3UHhZcit0ejV2OXNmTStXRnJaakhCSmcycWdE?=
 =?utf-8?B?c2QxZXJXNEhpWGdKUVZ6UkxBYmFaYTVZUDc0UHBPU1RDSjBXTkFkeHdLVmFQ?=
 =?utf-8?B?cUxVTnJvV2tDYTJuVkoyZjdlZ0swR0tDZ0sxdU9nQWovc0p3Uk1TTGlRM0sz?=
 =?utf-8?B?RXJhSENBMm54SW1NTGVzN1J1Z0hEN09LN1kzRnJhSHI1cTlEQ1p3UWRWbFc5?=
 =?utf-8?B?T0N4L01HVko2N3UwRjB2QXRPMEV6aFU0MkNST1krZ0lGVFF5aUt6L0FJNkRw?=
 =?utf-8?B?Z3VyL3lTR2NIUjBvVFQ4Q2RTS1BObHJiamJDVFZaTWRxRGRTV1ZabkF3OGZa?=
 =?utf-8?B?MGx6cENnaE9NQWt5NG9qVVBtTzZ6WUtpVjUxdlZLZlZMSWtKdXhIYU5mMWhN?=
 =?utf-8?B?SnAyaFFSOUxPSjNWNFIzZE50Wkx0L2dyamMzTGFDaUswK0pCTFFKWnk4d3FY?=
 =?utf-8?B?RVZUWmdOdHFWMjhWekJLSlc5amd4Rk1pbUhGWmcrdzlnd2hRbW1TdUxMOG5H?=
 =?utf-8?B?WjRLVzljSFk4dGxadnpSTXcvc3FxcWwzc0svNGtoeWtEbTVlcHlFeXhKbXcw?=
 =?utf-8?B?VmZ5b2JYSE90NEVzYi8vVllpNTIxclN0NFhYRzVuY0N1YUJtTitmUUczWFlM?=
 =?utf-8?B?V3owSEFrd2dNYmcwWFlzM1VMemZCLzFTTFN1WmhrS2F4UWgxMjdBb1lxdFJF?=
 =?utf-8?B?disyRVV3TjNwMHBlQUFJS0Yrd1hZVEVDTFdycTNIczR2ZXEyQ1JvdnZuNGVW?=
 =?utf-8?B?eHVXcHo4aWhmTHhrYmlPdW1UeG9pOTlWVzlRRDFvRmFvSDRiaWdPTFpJcGly?=
 =?utf-8?B?Z1IwTk82cDljSkRXVHBIeUs5Z3VvVkVBYUUyV3dXYWFRQ3Z4TWxuSEl5aGVS?=
 =?utf-8?B?R2RLMlVWUksyWUQzbU50SnpaZWlLZ3ZHQ0hjWVRRSlY3bGpIRUlKWithV0or?=
 =?utf-8?B?K1NYNjNjbUhQWnpWM2cycEdzTGxSeXhkcHVNZjRicFdGWDNSZTVCN3F4YlY5?=
 =?utf-8?B?VE9TakFiMER5QUh1QmVWMXErWi9WRE04cWlvc2IrbDdPNnY3OGx0OVRsM3ly?=
 =?utf-8?B?MlVzdEV5WVoxU1VxNW45d2tQN2pZWFpaZ3FSN3R4WHhxaElVQWVLTUxvWStt?=
 =?utf-8?Q?T2ZWq7Hj50XpWaqVWmIlz89wSobqA8FT/ZRZW?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Ami5hQT9936T+GnQBjkGjXZga5ijyHfXO66kGIaXtQV8kBnaelZ43Dj/3Zy1SPmDWKAJoCcTkQ4la4CnKz/4cKPDlSxbnU0AI3gYb8D+sAZwQ6XFHDcu798g/uzhSxp0pPArvL3chLqLI23nL4YYQXWnof9bW5BVWR3pZeysjliHASzUTMv+vKvqp3dGS9dVTjYETkHqxBBGzfyRBdjfsBZE/ewh38GsC8+SgUVvSutO4MofYo2LfbkP+ETZM21MGI05jpRGB0xpEqYOfxoHOSFcqNMQYDqnZeowx9bq+OLOFBSVi2+Ci7HDK3p8KwRFZ4UBkRRQlLOGI4mTigkwzw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fc870e7-c8b6-4283-e6a9-08df63484738
X-MS-Exchange-CrossTenant-originalarrivaltime: 26 Dec 2026 12:03:39.2422
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qGsUAGcvPw5V4WJ7wWT6UfO6rggtg9v+OrY3GBqf8rnd0mgMcZkV3g/ox1xJCRRlJZGpBb7FxqJo7NYHg8R55g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR18MB4276
X-OriginatorOrg: amazon.com

DQo+ICAtIEhvdyB0aGUgaXNzdWUgd2FzIGRpc2NvdmVyZWQsIGUuZy4gaGl0IGluIHByb2R1Y3Rp
b24sIGhpdCBkdXJpbmcNCj4gICAgZGV2ZWxvcG1lbnQsIHN5emJvdCByZXBvcnQsIG1hbnVhbCBj
b2RlIGluc3BlY3Rpb24sIExMTSBvciBzdGF0aWMNCj4gICAgYW5hbHlzaXMgdG9vbCBzY2FuLg0K
PiANCj4gIC0gV2hldGhlciB0aGUgaXNzdWUgd2FzIGFjdHVhbGx5IHRyaWdnZXJlZCwgb3IgaXMg
b25seSB0aGVvcmV0aWNhbA0KPiAgICAoZS5nLiBmb3VuZCBieSBMTE0gYW5kIG5vdCBwcm92ZW4g
YXQgcnVudGltZSkuIElmIGl0IHdhcyB0cmlnZ2VyZWQNCj4gICAgcGxlYXNlIGluY2x1ZGUgdGhl
IHN5bXB0b21zLCBsaWtlIHRoZSBzdGFjayB0cmFjZSBvciBrZXJuZWwgbWVzc2FnZXMuDQo+IA0K
DQpUaGUgYnVnIHdhcyBmb3VuZCBieSBTYXNoaWtvIExMTSB3aGVuIFBUUCBjbG9jayBhdHRyaWJ1
dGUgWzFdIHNlcnJpZXMgd2FzIHNlbnQuDQpUaGUgcHJvYmxlbSBpcyB0aGVvcmV0aWNhbCBmcm9t
IHRoZSBjb2RlLiBJIGhhdmUgbm8gaG5zMyBvciBueHAtYzQ1IGhhcmR3YXJlLCBzbw0KSSBoYXZl
IG5vdCByZXByb2R1Y2VkIGl0LCBhbmQgdGhlcmUgaXMgbm8gc3RhY2sgdHJhY2Ugb3Iga2VybmVs
IG1lc3NhZ2UgdG8NCnF1b3RlLiBQYXRjaGVzIDIgYW5kIDMgYXJlIGNvbXBpbGUgdGVzdGVkIG9u
bHkuDQoNClsxXSBodHRwczovL3BhdGNod29yay5rZXJuZWwub3JnL3Byb2plY3QvbmV0ZGV2YnBm
L3BhdGNoLzIwMjYwOTA5MDczMTM2LjEyODYzLTItYWtpeWFub0BhbWF6b24uY29tLw0KDQpzYWVl
ZGINCg==
