Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.34.181.151
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798718628;
	b=ZPCdBHw52avmaYgXpO8vm99L9ND94ER7CEps0M/sBXk2eJ8qpsPYoT5v+BLmkmWjCQ1w
	 1cKDX0vJqEgmGAi6tUjUJzKvjGq+qTyp5ubPIg+OOd1wiw5gKiamw6QVqbiee+SEAJQIH
	 B6BNnoW4lnPAsLegRv9i66+/8m0x7rs0y/37oLBAkP+TGVzOQh8gg5NE3ykPnyBxPPVPt
	 dF26rh+Jp+5QUnvMWzTLygKqPEaTXEV99vmmMt500wAoIxMYJ7wkdmkP7iUVFCYzYaOxc
	 kTnNXrIZ5/uMG38iXcZVzW5uJPcmfKozoezx/yZFnCf8GyQNh+geCtVPR+JRor8O48Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718628;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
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
	bh=xM5INtunZtQAotyRgtZQrNBEJhBgeuPfGwe4svpMNb0=;
	b=sda4uz7XiDP2uQz6PG7dsiVwcnvO6+J9hAIqmM9B40ph8pRZ63xTNAmyGGVwpjt49nQd
	 Wh3fOHv/yU533KxU0/tVV9Rml3SMRUVkIPTOvla+wdpNU1h9xQeYNW9bcDDHVz0eJ6G/H
	 ESu4KutdyjuEjnWqiwZ9pdaozv8MPiipmhp7ojSaEtFZ4uNWj9VIw+e9CTix1pSXJyV+M
	 L1OPNECSIX9No69VZn/3ViikOZi6xokLeTYlBgL0UPS/kqRUQh5pONEjeOkr0BKHs/Hwv
	 tYPSLO0EXXTpZuLPz3SMXwkScLOGBB0Bnvx+rIWjOXsC4HD26aGqC5hIie/QMG5RWLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=tGSj9yDw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7575E606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7575E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=tGSj9yDw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798718628; x=1830254628;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=xM5INtunZtQAotyRgtZQrNBEJhBgeuPfGwe4svpMNb0=;
  b=tGSj9yDwM++xGX/kTr48CRNpNJOAhR/rKywBn365AjsSIaNgKQ47wz6p
   lXiyvJEt29+dLUN7x3doDPTp8oZungTkAT9a+hkwL6TaKoQnha/j9dSLe
   YzwViE5ZuQFp5hNIa77ouEAZaeqWAiGFyFY/B5oOmVGPTNJcUD1eYLyjI
   OY1bGoy275NpRSABS3ykFU5kFgre9WnN+dPo+5P/yOtjIp1NmBpNvrBQN
   etowrTDy3xKi6ffSUCutUEglN0Io567s2mLDa1BYLTUcfdUPq1Ir5btrW
   XMdeXa10q/9epiJJQp43PCiT5UngR3IOyN0rHc13wW9eZOD9Wtr3ARgIN
   w==;
X-CSE-ConnectionGUID: p/4iyG5NTfOuKE5jacAhPQ==
X-CSE-MsgGUID: bmRrmdTRQOenIY+V4vIksg==
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208";a="38510605"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 12:03:48 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:13168]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.217:2525] with esmtp (Farcaster)
 id 74d0f74f-46cd-41b9-9618-c54fc622444b; Thu, 31 Dec 2026 12:03:47 +0000 (UTC)
X-Farcaster-Flow-ID: 74d0f74f-46cd-41b9-9618-c54fc622444b
Received: from EX19EXOUWC001.ant.amazon.com (10.250.64.135) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 12:03:47 +0000
Received: from EX19EXOUWB002.ant.amazon.com (10.250.64.247) by
 EX19EXOUWC001.ant.amazon.com (10.250.64.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 12:03:47 +0000
Received: from CY3PR08CU001.outbound.protection.outlook.com (10.250.64.168) by
 EX19EXOUWB002.ant.amazon.com (10.250.64.247) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58
 via Frontend Transport; Thu, 31 Dec 2026 12:03:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C2mVMVa1CiYJhjAnsn7+zxUWqejt/kKc2Df/lZH04Pf8WkbQxi7pALbxah+zgcQOVT+w8DbX6CRvaJB4ot6bl4jdb5eeQMBxx9uAAIJarEM5SSw3ZH/EmJA5pST17AlpOE/afGHpjb+Arf0pCRgo4cnH8wti4lCtTDxiLk678bExlPQ7doOnQZmP2VceCaJQ12TuLEkxE+qOBi9SgLHQS3tTV4A7RjjhHxnaozO1NtRgKbffWDlX8ymuZsLJOJjcaL9rXNuVY0VHanmBNSrljDJWCM3ZKrDvRp6BH7LPTHiGZkHsvRJWyKw+DaPqMxPLdaInEo19Yahh7xkNniIl/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xM5INtunZtQAotyRgtZQrNBEJhBgeuPfGwe4svpMNb0=;
 b=BymFko3CL9MF5ZsJ+vbmA5eH1v8KyBGq90JA6pZdHxzBWMroQ3juBfKkzZYy0KSWdrY179iaix3t7eoD6Boi2XOFIbQnT+mIC9gmxHy5OAZ9KvebwrEMLS5WIOo/QdhGyNr55HbyVdWbUFu+sAedHJSS9QGnsiyhaceum9eo7AjsUONIwq02snnhGcS6Fz8LM7xXwuIXemTIIT23y2VukAuOka9FK2Ce3oOVYlTtXSdmro2wB2ywlsOtVt4LZDakl6zxkJZZaJ0me9b+DG1F+NGD2hf6C1lF+Dgsh63mWxELeGRD/HxuqL6FNwPr6H1XhhmAtfJzbvvrGFQofH6jNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by PH3PPF1A380B41B.namprd18.prod.outlook.com (2603:10b6:518:1::c88) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 12:03:40 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%5]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 12:03:40 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: Richard Cochran <richardcochran@gmail.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>, Andrei Botila <andrei.botila@oss.nxp.com>,
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
	"Kiyanovski, Arthur" <akiyano@amazon.com>, "Bernstein, Amit"
	<amitbern@amazon.com>, Vadim Fedorenko <vadim.fedorenko@linux.dev>
Subject: RE: Re: [PATCH net v2 0/3] ptp: fix uninitialized sts in
 PTP_SYS_OFFSET_EXTENDED
Thread-Topic: Re: [PATCH net v2 0/3] ptp: fix uninitialized sts in
 PTP_SYS_OFFSET_EXTENDED
Thread-Index: AQHdmR75D3pAgYOjZ0OXUO+pJfCEug==
Date: Thu, 31 Dec 2026 12:03:40 +0000
Message-ID: <DS4PR18MB9883721770476B5FCE00C36E45B72FA@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <20261231114826.3252519-1-saeedb@amazon.com>
 <179871783469.3287.2807902342429934626@kernel.org>
In-Reply-To: <179871783469.3287.2807902342429934626@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|PH3PPF1A380B41B:EE_
x-ms-office365-filtering-correlation-id: a6952db3-9a22-46d3-df59-08df67361bd0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|10070799003|376014|1800799024|7416014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261022075727099003|261102123227099003|261021121427099003|6133799003|11063799006|4143699003|56012099006|261009223027099003;
x-microsoft-antispam-message-info: an1i+3UTb2STIn/Bf+53nh6jW876u1HybHSLGm81hBnrCsNFWLiojO9YMSqLw4EY9JWhyB8wB/CJ548lfKXuVLqj9Dsi3ZZ9gSMhyIM5DwF8UrIpBEL1wLi3WtTjsFFIgHkbeSrWiYA0D/EMRZSES0ZU7ldyQKNRvL+MJKE6YPHguFzvXujR+qUqwPTX1ZoFZPeSNu7GZOUCfFVPOdEs6qXeEMsSyIEphMjJTT/Abohjmoy+QdH2gdxI5tVL/kup/ukP+vHOHHsL3qYhEnUAVIEDsUfi+7MV85bbFa6hR5Rm7u3ZL/f0IFJsfFFlLF9EunCJtpJhOHYLh6gLpOD/R6T12GXbUA/PFhn3IO6AZDWrakWcaOpgL27rPJ0ifHr0J5KrFas3eDQ24QRxTDydSUgYwfeaq1VPOCiVtaDg91j0k3QWRpYTINt3XsuqESoDQAQc57im9nFDCJmviQ0CAafhYadYqhULGyNamxPLGXbAmpmPLVtBCpntjaieQjWQH4ldLAFUnQLu9wihBXJOsULUTcB89gGlsEjncnxZPrmApev/0OFa3wC1FdOrBW+m7TuYIETGWE8kZaHzIPHvX03MPRNgV3VzDBynucyVRxHAI8r7AY+9b0lr/00tQbotrgxznOjwRmkTEtMCdvxuOvsYlVFtrQYkmJkseh7uQ8M=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(10070799003)(376014)(1800799024)(7416014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(6133799003)(11063799006)(4143699003)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RkpUbExYeTg4VzVGSXFaWnNDOE9xZlRHOVlBOUIrWGRBOFMwY2FWMGQvem16?=
 =?utf-8?B?Q1pMNDl3WTE0SUlEYk10b0NoRm94ZEN2anU3QTZvSjVKYXNzcU0wSW5SUFJv?=
 =?utf-8?B?eTVocFAxTXR5QmRwbGNMSmZaaHNvQVBRQS9EZDlRb2htV25FNHQ2Tkd0d1Aw?=
 =?utf-8?B?bjVSOWJSbTZ4MjVBem1hNldmYVFiMmRrckJSUEpIUW83VU5VclhNVzFXNkZs?=
 =?utf-8?B?V1BnQlpYZWsrTmNUR3cvWjBoZlF2OXVNSnNEcFJFemE2NXp5U0NUMEY3MCt6?=
 =?utf-8?B?cFlRMllNUkE4V1o1Y2l5QlpQazJzSFFrUTl4c3psRGhtb2N5aVM1WjFyM3Zx?=
 =?utf-8?B?b0g4c0N1UG44M0tPZWh3Vzd5WkwrWGpScTZNVHNkQ2E5VTJlUlBieUFjOVNR?=
 =?utf-8?B?OWN0RG8rTFBlN1RDQTZBMUkzTDFTdlowN1dIZjlWdHR5cm1XVnZhMWV0WUVj?=
 =?utf-8?B?MzFGSlI1UzM3V2JZOFdRMXBzclA1Q2tUYktWcFhYVXJsRUU0a2E4MnNQMXc3?=
 =?utf-8?B?MVRlZGYremhKa1hhL05teVV1VkZpY1FQaFIveFZxM3lxTjVhR3NjQTAvbUx5?=
 =?utf-8?B?VkkvbFZqeTFQeWpFK1hMNzRjVytISnFnem5UTjcxZDk0alVtQTEwT1hEOUdo?=
 =?utf-8?B?WlVSTjFGeEhodCttZzZhYnhsL2VZa0pUSjRUbnc3NTJkRDZCWlI5ZjU0RmdX?=
 =?utf-8?B?eW52ajN0Y2dtcWtxcWU5RUNLanpGeXdZSElPaGNHcWFuWFFEeVVjMFdFZVYx?=
 =?utf-8?B?aE9zQXR6MC9XNi82VnhBZFpCU3N3U2RlYit0anROWjBtTStNdzl5cVlaWFcz?=
 =?utf-8?B?STZ3Wjg0RUlrc0NUK0hyQWV4bzZGQ0YxM2JydGFEUFFpQU1pUXBlRFZlL2FB?=
 =?utf-8?B?a0JjbW0xMFZRUCt6eWFrS1dwNGlwL2lta0hwRWFzUi9sT1gzak56NlBXTEw1?=
 =?utf-8?B?c2QxeTFWWkFUdlM0RjBKbytXNkpNYjd4c2JQWXh1QnJqTThYMHpBRjJIUVhM?=
 =?utf-8?B?RTkwc1NZYU5SK1FiTG01THcxSmRXQkhIbVlWb3BQVVpKMnprS2VUNk5GQnFw?=
 =?utf-8?B?Z2FDU0J1bUZkNVROR2dueHZtMENJUTQ4c2hETmxnWHkxbG4xU3NOcERzaHcy?=
 =?utf-8?B?cnpMNFZUb1NvZlV6cW96Tmc3UXhFRWVNeGJZUm55V1VXdTZLb3dyRFF4aUZY?=
 =?utf-8?B?SFlGRExCQk1oVFdoQUFaM2JxN0MyZ3dzZVNOWlhpYkZpZzN1a1lMdmxlK1ZL?=
 =?utf-8?B?K2NuNmVHT05nK1UwdEY5TFRXYktsbTB3cG84QlA4eHN5YkFTN3NqWjNhZlhn?=
 =?utf-8?B?NDkveFhYb0xUcGYxNUxZVktLOFluUmZKYTg1WnJiVTdpdnhNZmpHQlZ3Kzkz?=
 =?utf-8?B?ZktaWXdVSkZ1WlBBUEFYZDlNUGN0MWRweHY2MXIrRjh0THhsVWVCa1dXejFu?=
 =?utf-8?B?aWdPbDNHYldVVGJYQzVmeHI2S3ZBaDladWJkaExFWENEdUpzZE9ZYWgwcUhC?=
 =?utf-8?B?WXdZcFdLSXo0UWtHaFI2SXZVcDRVR0M4cTFPbzJKd0R5OFFHYmdhRzkyYjV0?=
 =?utf-8?B?TmxGU2cySTFZVEN2QmdLcHZibE81RFprQ0tlQjlnamJQb0l2SkMvU3cyVWV4?=
 =?utf-8?B?b25pbEVGWDF5UWNadlYrSDcrVmRiaEcwa3B0RS8xaVM1RUMyRkhGeThuYVg1?=
 =?utf-8?B?WDZTcVRFaVpyMnNGVFQ2VExvajF4Sk1vSzNxb2Y5ZkduOHB6b3I2ZGI1c3cr?=
 =?utf-8?B?bXhkNXVZTkt6Z0NtU0ZUVDhXV2dQaFllb1NKejBJNzdvZENXZjBUZWpzYmJR?=
 =?utf-8?B?SWJvVGxQYUxqZTdUSVUrOGdqVGo1Y2xXK1lMTGRjNThJVHFLQlhZa0lNVkNR?=
 =?utf-8?B?WHE4YkdBM3YwcG9yazBETkpSZzFJOUQyenpuYTZhb01Dc3ZuN1YrRCtQSWxK?=
 =?utf-8?B?c3Y3cWIrTGNQdmE3aXlIeVBoaG1tRnRKaG1CSi9vV24wdmVmOTIrMDVrWVdY?=
 =?utf-8?B?RnZSbEVoQWl2RGJjNUhPQ25NYUY2OHFjMUFJS1ZPa2lqZ3lNMFZ3cDZIdzhU?=
 =?utf-8?B?OHJObEJGczRVeENkY3U1blB4L1B5VG1OcFZNc0l4MHpId3hidThqOXNIdGc2?=
 =?utf-8?B?ckQ3S3hiaUVCVjRRZ0crbWZjcFVnZTZiM0F2anZmekJ3MzBuNVBaK01IbEVp?=
 =?utf-8?B?eTROelZFVnBEcXNNSHJvZFdMUEVkQlV5eFZoNWNHSXE4c3dSMGcvZzZLVVU3?=
 =?utf-8?B?aVQyWk5qUFdPd1BibGlrL3JlNVAvQXcxUkRXZHlQdmdzbndjU1hiWlY4Tkg3?=
 =?utf-8?B?SmZWQXA0Smxqbk1HRzhMSlMyUERqbUFqN1lOUDJTYU52cWNUcUcrcldudUJN?=
 =?utf-8?Q?9qC1ShO0WY9QrcLH5vCdop5Q7mUjQoCqaUSfp?=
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
X-Exchange-RoutingPolicyChecked: MIfqRNbNwkLr93wPuyC+rSRTtwqk0pF1wk3MHvZQPufRN09gL/0Fqje9z2sbvpliIL8go2A8OH8eXVZAZ1UtvbzKY1+yF853MDv4QQogLTZ5cIAX5G4aTBhZDmh6YP3EshWJMoQ9a/d7mlHbWMQiWxExJN/6M0wflcb6XbpiR3GDcp5n6NtFOuhE1MUJfs+Y6nQjYYwFueIp3y/lQHsBu0q0zvi8I7dv1OcvrOiRd4TZ8+ORuTO22mwaHrrA3kcxy6qRDm0Z10Mkmb3yr/yuHY/H9oDQT0Kyj6O+6t2fWXKx6dgOf7nxaZzLBsEJKBLr5TzQMUY/yxRLJ1+k88dZxg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6952db3-9a22-46d3-df59-08df67361bd0
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 12:03:40.1407
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cLDN235A/fp1VjfHRRr8KEPS18sTikLUuNASFF5arIaGA6Y1UgPhloJr7N99Qg3nqjG8dWYHDKItOXbauXk82w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF1A380B41B
X-OriginatorOrg: amazon.com

PiBIaSENCj4gDQo+IFRoaXMgaXMgYW4gYXV0b21hdGVkIG1lc3NhZ2UuIFRoaXMgc2VyaWVzIGxv
b2tzIGxpa2UgYSBmaXgsIGJ1dCBpdHMgY29tbWl0DQo+IG1lc3NhZ2VzIHNlZW0gdG8gYmUgbWlz
c2luZyBzb21lIGluZm9ybWF0aW9uOg0KPiANCj4gIC0gSG93IHRoZSBpc3N1ZSB3YXMgZGlzY292
ZXJlZCwgZS5nLiBoaXQgaW4gcHJvZHVjdGlvbiwgaGl0IGR1cmluZw0KPiAgICBkZXZlbG9wbWVu
dCwgc3l6Ym90IHJlcG9ydCwgbWFudWFsIGNvZGUgaW5zcGVjdGlvbiwgTExNIG9yIHN0YXRpYw0K
PiAgICBhbmFseXNpcyB0b29sIHNjYW4uDQo+IA0KPiAgLSBXaGV0aGVyIHRoZSBpc3N1ZSB3YXMg
YWN0dWFsbHkgdHJpZ2dlcmVkLCBvciBpcyBvbmx5IHRoZW9yZXRpY2FsDQo+ICAgIChlLmcuIGZv
dW5kIGJ5IExMTSBhbmQgbm90IHByb3ZlbiBhdCBydW50aW1lKS4gSWYgaXQgd2FzIHRyaWdnZXJl
ZA0KPiAgICBwbGVhc2UgaW5jbHVkZSB0aGUgc3ltcHRvbXMsIGxpa2UgdGhlIHN0YWNrIHRyYWNl
IG9yIGtlcm5lbCBtZXNzYWdlcy4NCj4gDQpIaSwNCg0KVGhpcyBpcyB0aGUgc2FtZSBpbmZvcm1h
dGlvbiBJIGdhdmUgaW4gbXkgcmVwbHkgdG8gdjEgWzFdOg0KDQpUaGUgaXNzdWUgd2FzIGZvdW5k
IGJ5IG1hbnVhbCBjb2RlIGluc3BlY3Rpb24uIEl0IHdhcyBub3QgdHJpZ2dlcmVkIGF0DQpydW50
aW1lOiBJIGhhdmUgbm8gaG5zMyBvciBueHAtYzQ1IGhhcmR3YXJlLCBzbyB0aG9zZSB0d28gZHJp
dmVyIHBhdGNoZXMgYXJlDQpjb21waWxlIHRlc3RlZCBvbmx5Lg0KDQpJIGFtIG5vdCByZXBvc3Rp
bmcgdGhlIHNlcmllcyBmb3IgdGhpcywgYXMgcmVxdWVzdGVkLg0KDQpbMV0gaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvYWxsL0RTNFBSMThNQjk4ODM3MkQ1MTNCOEM1MzA3ODcyMDgwMDJFQjcyNEFA
RFM0UFIxOE1COTg4MzcyLm5hbXByZDE4LnByb2Qub3V0bG9vay5jb20vDQo=
