Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143987;
	b=ZRc3u+V47FMT4dKyCcwyafTyV9oMXjIfLrfDORnnfTNi6aV8Dld0s/caPLSTCwusr6Cg
	 GAzaxMhj8d+BBBRfTHWwQVkHX0tJjxzV6Ek5LAHnME0FYCk0UoIod1Zf8HuwSkZQl94eU
	 DVsvaAdtWW5Zs0Z0UUZbqnBULBA19XEZh8HsU2vMKm70TU/7z2kxJMXHOdKZ5zMaKA7N8
	 3D3u+pceeiqQd6AVPdiETa86wWdt8SCrVpIgmJ9XZbnEpCVCePZqawehZNh6nl/9FWBIo
	 XH9yrPe7RCEyI1ERT1pJxXu55o2fFkxA8TkaZayKB3Ymte2Rhbgiod12e8ti/jyky5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143987;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=M68g8a5uXCdzq6uU3fB8ie63qoEFa0Hx+4RAUX3+Mgk=;
	b=McoqfgR6vKpQ4Tun+hd2idWzp0K08nxR3IEJvD4q3d+Y0jN9l626ASz3qFafHlG7lb2Q
	 xz24W/I8P6G7xUFKPafb0tUTV477SiQnRzT6PVTTHNjUxj50e/DjdnpDXJZu+wpsYZdOU
	 RQqabCr2xh9dajyVlBZVb0CrCy66S1/fB4YD/Lut4VYPmy/7/JfUXuA0Z8b16LW919IeJ
	 Q/ukdICgl03uP8HfKmK/i06oBDHGdIMoADOvVfKQt3KPN9hBVnyPz9DJea8djifvIY1NN
	 SZQ3WSSj0e6tj/XXFOAi/kWTkcCGE4rZAbd0aJgnEwwXmxB8h07O0vwA+ZoCASbmmPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MohsfY9v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8F4606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 16:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F8F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MohsfY9v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796143987; x=1827679987;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=M68g8a5uXCdzq6uU3fB8ie63qoEFa0Hx+4RAUX3+Mgk=;
  b=MohsfY9vZ4/CayMTUJn+XjTFHoSNeD0vDmgeRd3M0POa19WlfE5lbTZl
   5/CRETZBkIYUh4MLrbpqB9jIdZTt5sOyDc9iqGkfwfcA/ALwK9jAcsNsr
   pRSgyMFhsWQvyeiJDadEJUFp7fKncBYGMwItFQVJQCOE5sTt8E766M1AR
   HBPvJGcnbPEsOeCzInZtPo2Tqk+h1qBhytJdv/SDlKxLBkP5FQQrU8JLn
   UmITpTVnphkL5ENP/9UOaHg9GXpTKpJIT/2r9uV0X2DPt0Xf+A9sY7scN
   y/dVLQZvSELzfcHzdE2i8ibESYr28LZiuEqTIc1cFZ2Itwf4DHJu8cKe+
   g==;
X-CSE-ConnectionGUID: 9h3XUNHjTkaTA3StJ4ledQ==
X-CSE-MsgGUID: 9OpSOJPrTnaCMAtNgOQ8Gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4918312"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4918312"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:53:06 -0800
X-CSE-ConnectionGUID: y/Pu3f6bTpini12W/Z8AJg==
X-CSE-MsgGUID: pfMWVd4XTf21zvzf1Q3nDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13855563"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:53:06 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:53:06 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:53:06 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.18) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:53:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TFlfEwvvvc848dkp4zMQZwW9qRrQctXhxgktsyol3gtIQJIaGbU1yyg02uwfbqIHO1NFeXmfaaEuP99Z9IDr8aQNFIT5vZ8VzEz+slNT4B6hA5/LOrk2wh7szBxId1HJmOv7dYPLRP6Se/AHUrdDF6eK2OTWPtABH2gZyF3YIqjXCVdr/fpe0F2RWfOdD4YlHGmxlpS/avf8S70SxG0S87Ho2T1x1mbiP0ogPQjW08gEcuCUfQTrw8ImrN8z3nFC3VGke2qphr/sTYNcsdtWMNd8NWzSLeMXBewMX/PGhWWrn9+twxd0A80hAVXGS45OvTi9NKFgBTfutqxfSahiZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M68g8a5uXCdzq6uU3fB8ie63qoEFa0Hx+4RAUX3+Mgk=;
 b=WCns6dz13rA3/IdU7/ndYI1+TnAYGH1uoKJItVSM0/ilinZg1cTvYQgIT6sk6bsmXYig5Hh1IuncmNS7m4PkYXqhsQ5gSzIf1UvfyBT579Ye5Hadw4sWMD991ILByVV+TJFInn1GdxeqtxGNjePqyR9MKzV68JENDTOKSMWAO18oCn33gAPsmY3/9OLCCehUNg4QfY1U1dAOupIISsbZqbqHdAGB7Lx9Ump+RyBTkZUzbNmZv3wzupqmUkNAR0J463VICx7vZqgc1hSHBYdPJyA1OdG0N1PhNxYtSym+25kCGlfKrDnNVSypFxH9CbaQENfi0DSOZrl+ZOjnwGIECA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by IA0PR11MB7308.namprd11.prod.outlook.com (2603:10b6:208:436::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 16:52:32 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 16:52:31 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: "Hadi Salim, Jamal" <jhs@mojatatu.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"jiri@resnulli.us" <jiri@resnulli.us>, "edumazet@google.com"
	<edumazet@google.com>
Subject: RE: [PATCH net v3 5/5] selftests: tc-testing: add u32 skip_sw test
Thread-Topic: [PATCH net v3 5/5] selftests: tc-testing: add u32 skip_sw test
Thread-Index: AQHdgMnFNWc0N/PobUKP5fELP8sMrLdG/8qAgAFmutA=
Date: Tue, 1 Dec 2026 16:52:31 +0000
Message-ID: <PH0PR11MB59020896120D29952CBF5F38F04D2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com>
 <20261130123028.516696-6-jedrzej.jagielski@intel.com>
 <CAM0EoMkS2zmO001h7cds5onEzg1HB4ssQnRyvjXVAUTtfBUm4Q@mail.gmail.com>
In-Reply-To: <CAM0EoMkS2zmO001h7cds5onEzg1HB4ssQnRyvjXVAUTtfBUm4Q@mail.gmail.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|IA0PR11MB7308:EE_
x-ms-office365-filtering-correlation-id: c58499ab-9339-4a97-48f2-08df4fcb7ddd
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: 6+hgxdjTbVHSpcSCFV9Qa0A05XSvR4Nl/QAUf7iPcVzLl4pQZ5IW19oH7M5YAh0zNISsU3SukTm8vKNUg616gi+HdXRGNlJUS2PhwCkofU9DwGYEy9HXbdQAnngkIVxdfM8s4klAGEskmq8WWBXpum/bbhc9dALHgGzd2PNnUeaDVmuhndCFs4Y3B624dPEplayklZCzOQBFPFCSHQAsgpjS5G0++5KEPn0tSGitDYJ6XX3M/p5BEac+/Iol5uG3roc41Fr1FuQr2FMQ2c/urGzC8K89Q4bpu1lpD4Urp5HEsmcZLOFpJxwqGi6khARK6LY9uOSOtsYrVQOOur2OsZsotnCDyw75wsiXZAa/GLneDIU6S343VgzHHEoLYo3iXJydeXr4nJxh0QiYp3iwkl9n8b92TMQGzodDuwH4S/bNWwQipGEGPdA+dFcEVNzB9TXX0+Fh4DpOCSt2jTJamlqM9mouyfgH+oNnqbEQNOaHZdR7zt/Vt9bKJwPO/Qzf+9QNVyvEvthdL6O8bNdpD6PaRnnyxhi26imnUBRVZj91K3l6k/cKvj/GE55EmkKw3vZpYjUg5YLFSVRk/FXgxEX1i/xF9nshg93A5CZzlW1X/hmjI6vvli4Wz7WmE3v6RgESTL6cCql0jiODBoXUHxtK4STFlFNx+l2DAXEamOIpQBcDtxUanBInj/2IuUDglZOFdq2jns/+3z7BjQT24Ba9mQ3dP+k5qwcQv0IvA6A=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RHpZWUVCQVZ5bUhSeXdJUStpQXNWSm1OeUtkLzRKcEd4TitScG00R2ozc2FK?=
 =?utf-8?B?cFFzZjlYc0hoZHJOeVlhVlZDbFltalVSeW5iTFBJamprdzFseHI2ZkNqbjA3?=
 =?utf-8?B?UXFLcU9KUmM3WWluOHJ6TnNUN1piNHFDSDlockQ0dCtkOGc2NHllaElUS0Q3?=
 =?utf-8?B?QXZoUDZXTTEwSzVFMXA4SmdhbDg0M25KaVJMVlhVNzNhWEZYai82QjlnL1ZZ?=
 =?utf-8?B?MUVHVXl5RnZVQlozSFlqdDgrMXppa3BSU3BMVWZxMHh3THhRQ01YcTRkWEZ4?=
 =?utf-8?B?U09JYzhjeFBVTWk0NmxlMTVqTFRsaDkzTlJUcTdRdGNyUFYyVDUvaXU5RkQ1?=
 =?utf-8?B?V1VGWjVSVmNFUVdLWjF5aEZwdXJ1MFFEWmlTMloxUnFrbjZqbHAvdzhJMFJh?=
 =?utf-8?B?V1lZeU51dmJuVFFRMlZXYkpoVE9wRWZjbGsxRmJhamdnYUFDeWZMM0tiQVNh?=
 =?utf-8?B?QVZtcUZFSkc3elFXaW5XaDZuWHJ0Z0ZOSldJeS9uZTMzcGRHMFRwZlFldnNC?=
 =?utf-8?B?YkRuQTdWOEdHZ2RGVUtCVXdxbUU2TitHVStrdnRrYVR3Z0daQmZ3azFWZFpj?=
 =?utf-8?B?akFYVXZ3WGlETGw3SWlFSDRSNiswM24rYTNsbGt4U0tHcWovbTYrUkVlUnhh?=
 =?utf-8?B?RGlKSHVsSnpHbzFaMStCTjFRSC9kVEJwSzJyclAzM2E5a2Q4ajFGMUcyVDFM?=
 =?utf-8?B?Y25kZFEzNjRTOTJ1aVNZNjA2OEtHMGErLzM4Q0JFc3RyaWJkUkFpVDNYMTFs?=
 =?utf-8?B?UllXNWRRNmJqSzNsa28wL2RrakF5VTZKSldJd1BKNGQweHdWQlE0TjBrZytp?=
 =?utf-8?B?NWhQamdNWndJUDFwMHQvQjJ6QTNwYmNBTVp0N1JOaFZpTUdoU3ZtR2dqWE5D?=
 =?utf-8?B?VFRSQ2JVOWhWYTY4UTN2R1pFQm5oYW1CRDNPSXRDN0JLMkJtM3hJVVQwWkpX?=
 =?utf-8?B?dWxxeTdLUmsxYzJlVnBja21kL3JyWlBwbGVwY3ZwbWt6V0RUblZoNEtnYkI5?=
 =?utf-8?B?U0UwaUdRK2JuVWdvaVRycWxrTVRUdDNpL1FyZng3SlRPTTMyejg4VU5mM0hL?=
 =?utf-8?B?ZkhVbGtPYVlmdGtuVFBPMVJKMlhtVXJGRE9ORlAvOFA5eXppaGhNNkpzQkVV?=
 =?utf-8?B?cW9TT3lMZkg4Tkpid1hLMitWZFB1QXVsOWxhYnd0ZmZ0dGF3UmJTQmdIN2gx?=
 =?utf-8?B?YVRieEVHUnNtRHNpbVRCQzlSb1NKUVhGUS92UC9rRm9HNk1Femx1UitDM3lh?=
 =?utf-8?B?ZklMaVBObWhpK0dCOFpZUURUNGtlTE52bXdpNmdjRUdPQVUwa1d0ckQvRXZO?=
 =?utf-8?B?ZGxRa0oxVjJUNUNlQ2RxTXhibktXaExTemQ2VzlTaHgrRy92RGs1ZE5yY1ZI?=
 =?utf-8?B?SWtQYTVMOHIxSEQyV2hsa1F5Rzl3ajRmcnZEbE9sQWdaaFg1cUFzYzA1SzVr?=
 =?utf-8?B?bytjSlp6ZGZoMDl6eTZNdSsvUU9hc21NSHd5NHo1TmloYm5aT1pIVmVDdEVM?=
 =?utf-8?B?c2J2YjdoTHBabFRMY2JDZkEvSjRuNURQdHdXRDlhcWtPM1djMTNoVWNlU0tZ?=
 =?utf-8?B?cXkwOU1DMzVVZWF6TjJoQWc0Q3ZsRWx4WWVVWk0rZ0FLMGFra1M2bGd5dmRo?=
 =?utf-8?B?U3RYV1l1dmtUSWFVT0VSTWJJRXpER3JsKyttY3hOdy9NSmtsbklCNExHOStB?=
 =?utf-8?B?NUNGa2RKNmEwRGZDVUtzQWQ0V21scjBPN3NuRkdzYitxeDNPZ3Nmd3ZMVEFt?=
 =?utf-8?B?QXBqdGlHQzRRcWlNcjBKYXArTmxMN2habmpHVCtmdXE5d2R2VGJSVTF1NDls?=
 =?utf-8?B?YnNMWXplWjhKdDNVWGhwSGhndnQzK1BXenJIa0d1MGxWNXpWOG96VW1aMEFH?=
 =?utf-8?B?bVJuMkhEdEtZS3puOE9ScDR4aW1yeUU0RjVWUmVsdjdtMXVabDIzdWphYkY1?=
 =?utf-8?B?ZzBpamVoQ2VSdDVzdjJ4SnkzUmNqelBJcmtJMEhhY0JQRmFOaUgxdzlQeVZa?=
 =?utf-8?B?bXRoQWZuYlg0RlRBaU1IWDBNNGEwZTkrR2g5bkFzUktic2RIY0xQSVRoQk5l?=
 =?utf-8?B?WE13Mk5HUGlQa1FVcSswdGJUTTF6d1kvY0dIODBvNUU1YXl5VytmZlNqUUtr?=
 =?utf-8?B?SjRjUHl3Z1FCVFdIWURPYlFuc0Rvdk00WUxQN3huYk5iYzc1UE1KcWhzQlh2?=
 =?utf-8?B?aGhod042RmRuN2tCWTg2WWxoZXZQd0V5ZVUzRU9hdzI4dVE1Z09ieXh1ZEgv?=
 =?utf-8?B?WWsvRml5ZVlZMGszZGFTa2s1YmtIcHg5SXFZeVRPaFlIYmJYbjUwbndCS1ZT?=
 =?utf-8?B?Vk1iNXVyWTgwMVZZb1UrM3hvUCs0N1prek95b25tUVZNMTBFTTJsUT09?=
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
X-Exchange-RoutingPolicyChecked: h/C/icPe2QeXGvku+Sdec0xgGawcaYRpuafsxaTCpgc3xCgO8vyMEMWrQ7o+b0kStx7jPgJFqProEFRc92YfGE9mOxrb3D6v2CABokIq76eVchqFXZ6wl6FSuLHfafnwVTHc2fbkxZEcyAiw4d+i04JUAKKg77Ao40CHoH5SFKsMeqWpjbtqqpi6M0UQRvQnoSnCEaZBZ0BFyEsvSJ9WXHedARGvMpqpOuoK8faCKUVrwGAwg/vbZ8AVMFKhHOnnvroL9U8n3KvxMzhvWQtW2NZ+QbjfZYcXivWwohLxQQ2LX8GnN/gJ6LmxXnoqKD6mJtwO//Ae/1f2f3iqirDPIQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c58499ab-9339-4a97-48f2-08df4fcb7ddd
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 16:52:31.8439
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dnzhwPE6FruGbo/Rw8uUmtYRRGo47hOOr0Fwn0+6H+u1Z8uEhzy7grcN5ZEB6xsIP3x5jxT7EDN1ae8hQwov8caXIU9SQx24LvvAnHluYcY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7308
X-OriginatorOrg: intel.com

RnJvbTogSmFtYWwgSGFkaSBTYWxpbSA8amhzQG1vamF0YXR1LmNvbT4gDQpTZW50OiBNb25kYXks
IE5vdmVtYmVyIDMwLCAyMDI2IDg6MjYgUE0NCg0KPk9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDc6
NTPigK9BTSBKZWRyemVqIEphZ2llbHNraSA8amVkcnplai5qYWdpZWxza2lAaW50ZWwuY29tPiB3
cm90ZToNCj4+DQo+PiBBZGQgYSB0ZGMgdGVzdCBjYXNlIGNoZWNraW5nIHRoYXQgY2xzX3UzMiBo
b25vcnMgc2tpcF9zdy4gVGhlIGR1bW15IA0KPj4gZGV2aWNlIGhhcyBubyB0YyBvZmZsb2FkLCBz
byB0aGUgYmxvY2sgYm91bmQgdG8gaXRzIGluZ3Jlc3MgcWRpc2MgDQo+PiBjb3VudHMgYSBub24g
b2ZmbG9hZC1jYXBhYmxlIGRldmljZSBhbmQgYSBza2lwX3N3IGZpbHRlciBjYW5ub3QgYmUgDQo+
PiBvZmZsb2FkZWQgYW55d2hlcmUuDQo+Pg0KPj4gVGhlIGZpbHRlciBhZGQgaXMgZXhwZWN0ZWQg
dG8gZmFpbCB3aXRoIEVPUE5PVFNVUFAgKGV4aXQgMikgYW5kIGxlYXZlIA0KPj4gbm8gdTMyIGZp
bHRlciBiZWhpbmQuIEJlZm9yZSB0aGUgZml4LCBza2lwX3N3IHdhcyBpZ25vcmVkIGZvciB1MzIg
DQo+PiBrbm9kZXMsIHRoZSBhZGQgc2lsZW50bHkgc3VjY2VlZGVkIGFuZCB0aGUgZmlsdGVyIG1h
dGNoZWQgbmVpdGhlciBpbiANCj4+IHNvZnR3YXJlIG5vciBpbiBoYXJkd2FyZS4NCj4+DQo+PiBT
aWduZWQtb2ZmLWJ5OiBKZWRyemVqIEphZ2llbHNraSA8amVkcnplai5qYWdpZWxza2lAaW50ZWwu
Y29tPg0KPg0KPlRoaXMgb25lIGxvb2tzIGdvb2QgdG8gbWUgLSBhc3N1bWluZyB5b3UgZGlkIHJ1
biBpdC4gSSBkaWQgYSBjb21waWxlIHRlc3Qgb25seS4NCg0KWWVhaCBpIGhhdmUgY2hlY2tlZCBp
dCAtIHBhc3NlZA0KDQo+DQo+UmV2aWV3ZWQtYnk6IEphbWFsIEhhZGkgU2FsaW0gPGpoc0Btb2ph
dGF0dS5jb20+DQo+DQo+UGxlYXNlIGRvbnQgcmVzZW5kIGFueXRoaW5nIC0gd2FpdCBmb3IgdGhl
IHNhc2hpa29zIHRvIHJldmlldy4NCg0KU2FzaGlrbyByZXZpZXcgaXMgYWxyZWFkeSB0aGVyZQ0K
SSBkb24ndCBzZWUgdGhlcmUgYW55dGhpbmcgd2hpY2ggc2hvdWxkIGJlIGFkZGl0aW9uYWxseSBh
ZGRyZXNzZWQuDQoNClJlcG9ydGVkIGNvbmNlcm4gaXMgcmF0aGVyIGl4Z2JlIGlzc3VlDQoNCj4N
Cj5jaGVlcnMsDQo+amFtYWwNCj4NCj4+IC0tLQ0KPj4gIC4uLi90Yy10ZXN0aW5nL3RjLXRlc3Rz
L2ZpbHRlcnMvdTMyLmpzb24gICAgICB8IDIyICsrKysrKysrKysrKysrKysrKysNCj4+ICAxIGZp
bGUgY2hhbmdlZCwgMjIgaW5zZXJ0aW9ucygrKQ0KPj4NCj4+IGRpZmYgLS1naXQgDQo+PiBhL3Rv
b2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL3RjLXRlc3RpbmcvdGMtdGVzdHMvZmlsdGVycy91MzIuanNv
biANCj4+IGIvdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvdGMtdGVzdGluZy90Yy10ZXN0cy9maWx0
ZXJzL3UzMi5qc29uDQo+PiBpbmRleCBlZGM1MTQ4YThkOTcuLmE5N2NhZjlmZjg1ZCAxMDA2NDQN
Cj4+IC0tLSBhL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL3RjLXRlc3RpbmcvdGMtdGVzdHMvZmls
dGVycy91MzIuanNvbg0KPj4gKysrIGIvdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvdGMtdGVzdGlu
Zy90Yy10ZXN0cy9maWx0ZXJzL3UzMi5qc29uDQo+PiBAQCAtNDI0LDUgKzQyNCwyNyBAQA0KPj4g
ICAgICAgICAgInRlYXJkb3duIjogWw0KPj4gICAgICAgICAgICAgICIkVEMgcWRpc2MgZGVsIGRl
diAkREVWMSBpbmdyZXNzIg0KPj4gICAgICAgICAgXQ0KPj4gKyAgICB9LA0KPj4gKyAgICB7DQo+
PiArICAgICAgICAiaWQiOiAiYTZlOSIsDQo+PiArICAgICAgICAibmFtZSI6ICJSZWplY3QgdTMy
IHdpdGggc2tpcF9zdyBvbiBkZXZpY2Ugd2l0aG91dCBvZmZsb2FkIHN1cHBvcnQiLA0KPj4gKyAg
ICAgICAgImNhdGVnb3J5IjogWw0KPj4gKyAgICAgICAgICAgICJmaWx0ZXIiLA0KPj4gKyAgICAg
ICAgICAgICJ1MzIiDQo+PiArICAgICAgICBdLA0KPj4gKyAgICAgICAgInBsdWdpbnMiOiB7DQo+
PiArICAgICAgICAgICAgInJlcXVpcmVzIjogIm5zUGx1Z2luIg0KPj4gKyAgICAgICAgfSwNCj4+
ICsgICAgICAgICJzZXR1cCI6IFsNCj4+ICsgICAgICAgICAgICAiJFRDIHFkaXNjIGFkZCBkZXYg
JERVTU1ZIGluZ3Jlc3MiDQo+PiArICAgICAgICBdLA0KPj4gKyAgICAgICAgImNtZFVuZGVyVGVz
dCI6ICIkVEMgZmlsdGVyIGFkZCBkZXYgJERVTU1ZIGluZ3Jlc3MgdTMyIG1hdGNoIHUzMiAwIDAg
c2tpcF9zdyIsDQo+PiArICAgICAgICAiZXhwRXhpdENvZGUiOiAiMiIsDQo+PiArICAgICAgICAi
dmVyaWZ5Q21kIjogIiRUQyBmaWx0ZXIgc2hvdyBkZXYgJERVTU1ZIGluZ3Jlc3MiLA0KPj4gKyAg
ICAgICAgIm1hdGNoUGF0dGVybiI6ICJ1MzIiLA0KPj4gKyAgICAgICAgIm1hdGNoQ291bnQiOiAi
MCIsDQo+PiArICAgICAgICAidGVhcmRvd24iOiBbDQo+PiArICAgICAgICAgICAgIiRUQyBxZGlz
YyBkZWwgZGV2ICREVU1NWSBpbmdyZXNzIg0KPj4gKyAgICAgICAgXQ0KPj4gICAgICB9DQo+PiAg
XQ0KPj4gLS0NCj4+IDIuMzEuMQ0KPj4NCg==
