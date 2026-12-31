Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=44.245.243.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798716468;
	b=CNaDNmftbq81IiUFBTeFa9bXH+3QndcWCA1kceTHPSr+z7xgQZocI7cjzfJczRxG6/j2
	 w11cTt0RrR0oitwVlRqU7KpO0pYeHrmAtVqL94QvSWjuKcUPGzVdkM//B0TnCrBaJ1ST4
	 qC+f9xaiO+a6wiyp7aMzjAqjsB2BVdHMsNacqR8rNKPKU+fBcFGvWN5QPVa2Pnb5d2xLf
	 UwLfYmM/vSpjM6rE2bVBph2H87728IqZpIBGlwUldseuG7EthPXjgioGTOcmuKM3n0gHT
	 7ujT1fjjZ9l1xQIynGbnIdhZqmLuH8LAqnJ7+65h0swaXW7RU3FrwVvYgSsSvAgdUnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716468;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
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
	bh=jD0InpKg89P8qS9AMrBM5FgK4gfvrUR5ksdbu5kHxl8=;
	b=casEkIPb/dNQdkKGh/yGg5Z71aOT6/CDisCQdqRgE8njd1MSZawrRRYcGwhxQ/K8AP+e
	 Dq0Z9WwURW4kQLvdslGHvaK9IQfgBAH97Cxfko6U47GPyn3dXmDz9/7Hwrci2Vdy04zbC
	 g9h+xjGplFfPZbMCugWH5W8XK1sUl3h4yAX531gBTowCXPrEGPz/1bNdvavdnxWkdSZ86
	 6gxKweWY+Nju5od1cOr6AFgSTH141Z4vRAL6pdgOxEoofLLzUDUtKn/Dbw2HKwq9DB559
	 7YOlvTFN8WZy65qRixWUyimr619srniCWhom7i0OOPhkDv/MNFYDPyHofd0MvE34guA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cD+jUpNq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EB2606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cD+jUpNq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798716468; x=1830252468;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=jD0InpKg89P8qS9AMrBM5FgK4gfvrUR5ksdbu5kHxl8=;
  b=cD+jUpNqA0VC2hgXa7K++ZDY0isA7+kcZONY2e6dDARP1LkeWkWdUBNM
   nx6E7TKga74zYhKsogbEiPKpz2KkHTwJYZSUd6hkEhyb8sMZY97ioFqB8
   1R6lpz5m8DsqkqZsaUE1McU0uzoEzg0VbgY7jEYOObOLQNwSj1Kp01IoX
   lxoSBKY2vkejuRdF0GyhnPHVc1jr98hhtnNeIDnmOHCg/tffaIbCaa4l4
   mjuRp0yn+KF/5hrqCKx8kZ39BgGIo+j7UTK+a9X7nWggTRzUsEhQ/wmo8
   XeqCSl1JVgRi0vfxzUiqbJ1uhJIsZI4zYQsDJL9ZlTya5zxKV7t0BmvXU
   Q==;
X-CSE-ConnectionGUID: eF8RaDAWTMiEDfbmrd0MWQ==
X-CSE-MsgGUID: YbG5KxBvSgevXYco14yZpg==
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208";a="38049071"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:27:46 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:18804]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.1.42:2525] with esmtp (Farcaster)
 id b9c468ac-0602-4ebb-a007-42e0d0056d19; Thu, 31 Dec 2026 11:27:45 +0000 (UTC)
X-Farcaster-Flow-ID: b9c468ac-0602-4ebb-a007-42e0d0056d19
Received: from EX19EXOUWC002.ant.amazon.com (10.250.64.172) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:27:45 +0000
Received: from PH0PR07CU006.outbound.protection.outlook.com (10.250.64.168) by
 EX19EXOUWC002.ant.amazon.com (10.250.64.172) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58
 via Frontend Transport; Thu, 31 Dec 2026 11:27:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U0qZPEIovY9zrwfEx80Y4ZfFsO46v9mGAP67qexWFQFltU9IYJfBNuMxWK+A9z+ALMMJHh+L4Ey1trX5P0m5AJ0G3Gug0dRojbEjVTaRTHTjl81Bh9OlfY/EUXcA1WKyk7D50AUlrku6F0Ras95y0ru2JWC1P2q2SEBxTVoOMcqhbpbRiDPXriyG1Uv69uObnu+7zvX0GaoKrozXCufstuesw2vwp2JmTE+cseGwOSrzJv9CpyQj9i72QnhRPNi5wXk8gWaEmtOmpYAJuxPiwGjWhRNvrJU+t90qPNZd8ZkR53Cf3lJMF/05HaIIbSUb4hndPtnJjDLMqVpgAxI3xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jD0InpKg89P8qS9AMrBM5FgK4gfvrUR5ksdbu5kHxl8=;
 b=YKxl3uwRTGgKyBDyp1zDBUgEkGDz7FEb9uiMWY+hmrVloHDBnNEG1migCbVvUnCSmhhQ7VVDFQsJT6u2ON/ATq+SNBo94pURPVaEkFdNxc9pUeVHo0dgFqdCDsCg6BHNBRCK0UBfO4LGXnUcD5MzPv6Clwh8d+haRaV6Y+X1wZc51kJ/YaQZ/xubGwfN/XxyHzKh45NcS+k0khgGpAD3wpSr2ri5LNDMjEL++YpO0618nbcXzpvOBZQqUtp811VUz05v9/Lk48a2RUQGsGBw0B2wQXLxbniOVyXT/MUM+bjX8GyN3xcwQoFNW+WEXvg6txvJq56pT93ruROZI0yhNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by MW4PR18MB5182.namprd18.prod.outlook.com (2603:10b6:303:1b5::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Thu, 31 Dec
 2026 11:27:42 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%5]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 11:27:42 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "richardcochran@gmail.com" <richardcochran@gmail.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "mlichvar@redhat.com"
	<mlichvar@redhat.com>, "shenjian15@huawei.com" <shenjian15@huawei.com>,
	"shaojijie@huawei.com" <shaojijie@huawei.com>, "tanhuazhong@huawei.com"
	<tanhuazhong@huawei.com>, "moyufeng@huawei.com" <moyufeng@huawei.com>,
	"huangguangbin2@huawei.com" <huangguangbin2@huawei.com>,
	"andrei.botila@oss.nxp.com" <andrei.botila@oss.nxp.com>,
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>, "linux@armlinux.org.uk"
	<linux@armlinux.org.uk>, "radu-nicolae.pirea@oss.nxp.com"
	<radu-nicolae.pirea@oss.nxp.com>, "Kiyanovski, Arthur" <akiyano@amazon.com>,
	"Bernstein, Amit" <amitbern@amazon.com>
Subject: RE: [PATCH net 3/3] net: phy: nxp-c45-tja11xx: fill system timestamps
 in gettimex64()
Thread-Topic: [PATCH net 3/3] net: phy: nxp-c45-tja11xx: fill system
 timestamps in gettimex64()
Thread-Index: AQHdmRnzsbYmA63DIU6tgKQTGovnSA==
Date: Thu, 31 Dec 2026 11:27:42 +0000
Message-ID: <DS4PR18MB988372A796BD2BDFA89BC7F837B72FA@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <20261226114652.3854815-4-saeedb@amazon.com>
 <179863245002.2435140.13095400213108324797@kernel.org>
In-Reply-To: <179863245002.2435140.13095400213108324797@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|MW4PR18MB5182:EE_
x-ms-office365-filtering-correlation-id: c733f785-7cce-4385-5143-08df673115c1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|38070700021|261026121527099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: Z4dGvpwQ7ZXNh2Xqj/LstuBoQM0qo36FmCjspwDC51/cWYykScDARl6ugMYTMNqZJS4NZgGJQ6LE13zAKqKK+gMC84W2wYbHVcSCrtazVVhrsnq4tsRgokf2owpILUp1tr76PTY/xSyVIr32uNscC31UMGH4mq5wxqfwYBOqtwm9gDk9HJ8+IqmvAzqM35Zo09v2m33ZAMuzeb5Zj/etPHua07y7PqiGvR1z+bCmMGOxKX5eWD6ExuKBhljvnlQJ7bXZnpWl0a/8MZaTf2s4cjBYrrK+gtxrwRl+ECjUSP3F0P2gx9Hg01rtKfwsPxikf1NMwzVG2RJt02o0uN55/3gKaiJ6+/Imx2780LrGuRSWSTRlkzdHykxrin0hIQzzoWX8x94pdwxb9gdCcvzmf4K0uH/caqkCqx+P++y0KKghTQ7mcboV0S7B72pmBS8wpAYp1HH4T6X89vEXbP0Lc0oBgD7XhamDVr+CmerSHVnXFivbA8ZXHkKAnQIT6skis+vlFM/z4d8R3uuH01nEhkh/dZA2dWAllcM9LEvcpy39WDWqnRmgMd59yjSy19WL0NCmSpqCeEZ7oeH0s0Nb3ohY/IHoo3YrjWa62YcjcLtIUlC8gxRm2EljFKzt0Hglon8jyosEfN+vWUOiu+nF8lLiMWcmio6N7WbmCOcUn40wSz6NI7KCXbv1Q3s1bWw/f9lqup0AfKSKMgKUVVt33uFwA2ToY1rcXQQ46qG10Qo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(38070700021)(261026121527099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TTA1WXJKTjVkRWsvNlhTa2IxdG1ONzZzWkgxbks2K0dsbVNrSEVYNnc4bGNV?=
 =?utf-8?B?dHdUKzNRSXJQUlRSdzNnTnRKcngvUW9rMWNhcnNONnZBQnJmVm9aS3BFRENx?=
 =?utf-8?B?TnpydTRVNlRwQjBTclpvNEQ0SCsyOEZCZ3VKQ1FTNUVxNDd3OFlKOWlCL0cy?=
 =?utf-8?B?QStUK1o0dUozV1k2VXpZNGNadlpMSUNGWmJtdTdtS1NoaHk3Q3lGQVV0UjFu?=
 =?utf-8?B?SzZYNXY0TGZFYzE5RWZlOG85d3RUTnZKblZoRGVESEZNSkR5UkRoQ3dROTlo?=
 =?utf-8?B?MUVxbkpZOHpqRm8zdzgyNGVvSjBnZXRTZmJycGZ5ZU9QMHAzYXE5bUV6b0Jm?=
 =?utf-8?B?Y2U4cWVYbjdXbG5uNUtBa3ltODdxbkRzNlZuWGt5L2doMVJiSEp0OHFXME9K?=
 =?utf-8?B?TklXZGZSZWk5WFA2SEtEZVoyRm5CQk0zRXFrRnpWSUx2a1FiMkhkL2ptTzBj?=
 =?utf-8?B?Um1BZS9sUnFaL1lndlNDUDhIWUhWV3ZnQkhReVFVT2diRk4vWVRhT1VCZUtr?=
 =?utf-8?B?WjZmR1FhTnJTazhjV0lSSGZqOVJoS1UvQlRJdWYrOG0zMC9qSXlRUmJXdFVa?=
 =?utf-8?B?VnRVSG9nWG92TGxaSXozNitkTUdzRGdITkg5a3ZmOU1NR3VRSnp5NlkvYUpR?=
 =?utf-8?B?OExPSnNGWTRJWGl0NHVCbDFSQmNjeFlFSmt1K3NmQ0E4eU1Vd3hIajZRbTZm?=
 =?utf-8?B?TFRnTUE5c2NIK3M2VERLem41cTRWOWVqK0dpNFZpZkNCTlp3WGlIS2F5Vzh1?=
 =?utf-8?B?Nkkza21CMWhkTkIyeXZGKys2emQ3K3p1ZFZaRjVDM0MzNkY4RzU5bzYvaXJ1?=
 =?utf-8?B?WGNaRWxyTU5SWW1nL2s5blp6VTZxY0hMbnlzR2JMdGwwV0RaSldqaFN5L0NM?=
 =?utf-8?B?TkdLdFVkWVcvSEs1NzhvVGhkK2hDNmdNNzZMSWt5cFlmUXh5MEJCY3RDLzZS?=
 =?utf-8?B?Tld6SHI0anJUaEpGa0d3YW92ek1UQTNYbDF6VjlaVlE2aHZTZDV6Y2hRUDVk?=
 =?utf-8?B?UDZXSENqd3Exd2NETERNelBHd1BHNHlqa0JCMXRpdVM4SWM1dzlhMjFnUEI4?=
 =?utf-8?B?TmRIeFVHK2ZtcHFsdDQrRGNTdXQ2NisyQmFDeFYzYkQ2M2N0eEZpSFFxMzh1?=
 =?utf-8?B?bUhjUlowemhIZzhKR0hPVENzZGxjL0U2MXFiRklyd0pSaXl4WXBZWWxuMmpB?=
 =?utf-8?B?MVlyTDRpeWJqK1pXcHdMRjZCRFRYTWtjQ3hpMERqWVdPdVRESE4zTlFtTEtB?=
 =?utf-8?B?cWp5Y2RHemFuZFBzNFpYSjZVSWFUQWtoUEs1T1ZLRVlTaHdUSkZRZDZPS3RQ?=
 =?utf-8?B?QjN4NnpJSlBXM3NYa3IvQmZESjhUWXNIWXpFNThrbURqaENPcVgyTWYzRG9E?=
 =?utf-8?B?UnRyVDJmL2E3QUlKdXMrUE1JNTUzYUptSHZFbW5MYnRQWHQxQ0VjU3pyTkVG?=
 =?utf-8?B?aXZXZlhac3h3MzNiV0c3SkxqVVJGZ1cvTUc2V0NWd3ZJZVE3U2Fkc1B2M29x?=
 =?utf-8?B?YWs2SEZoQzZPYzluNmNBdmhXNG5WTVo5Z0ppNHJzN0cyVytqUTZlQ0pGYmNn?=
 =?utf-8?B?THg1TW9ZM1Vua2hvUDhkUDJ4OXRlbUhBcjBINVp1ZFg3c2xSVitvbS9KeUlF?=
 =?utf-8?B?VExhcnhMZ0hhU0lwb0hTR2NlR01jV0ZJazlqRHJIMzBERVQvT0dlQk9kNnBt?=
 =?utf-8?B?NUFHcElPL1pTTnkvUTdOaGhWTnpiV0FNdm45RytnVEh5dUNNY2ZXQTJka1Nw?=
 =?utf-8?B?SFQvczRRUTRBVnlaSXA3cmNmRnlxaXQ5T2pDZ2s5ajJDYU1Ddm5oaGZQMEZM?=
 =?utf-8?B?QnFRdHVwMUJScXZrTVNjZVpLS0U3elg3eVBQZGp2Umlwc0d4TmxWZHdPVVNj?=
 =?utf-8?B?UUFQV1hlK3MvbEVGMk9SS2wzUFhHaEN1dkE0MmtONUFpRndqd1FhaFQwbWJ1?=
 =?utf-8?B?MTNTZHRkdG1VVkp2dER2VE9uWGlJUjBNQm9BUnRweG9zZndHb0h0d1U2c0Jv?=
 =?utf-8?B?MzRMN3Frc2VieXVvZjBBem1LbjJPdnZuejlPNEhXZGl0NFc2MVRnc2FOTHZO?=
 =?utf-8?B?L0Q3aVJYUzR6Z1NQMFhsNG9NTlBYWC8veUIwU0JGcm9Ld3haWmIvakl5eUZN?=
 =?utf-8?B?Vm1MVno0V3A0aUdUYjFYUld2WU83bEI1a01JVTkzWnlSR0VQWGlINW12YkNC?=
 =?utf-8?B?Lzd1bW90RW1TSjdHMkNBUTc3RlBIQ3g1RmpCOXpvOGVpUXMvM0c2WllPbDQ3?=
 =?utf-8?B?dlFhNDhSZjh3RUIvMk9UN2pFaENjSzVTeVNFVExUdlNlbkNERnJmZnozZUlr?=
 =?utf-8?B?dER0R2VsbWI0SFQzVXc3WHVyQ2gwTE0razA5NDhpbHhmdlp6ZnRRcGpDNzFW?=
 =?utf-8?Q?GRRtAPBGBntPU3EsH+CfInRGZbLpeM6WbZsH2?=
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
X-Exchange-RoutingPolicyChecked: GA6WU2uLSXmONJUPA6BtXpAeb1DZtLtrN6AO+ldGI8jFQA7dRlot50IWtjRjM3xRS5sI5F+gUxqueriLmyWrchfNpr+pr85WKS2bsGQFSZOODGX9CxKv/qr93bt7EKk6MItl4qltmbgYC5l/zAPkNfV0R2DypCI74cy71j7nSb4MkJy8OfQ84PO54G1ttLyMLu3HveJ1dJNGQBaC16HWDY5ZhK0fZpJV42VOvKl6zzkxDKTJoIILknU2oP+tTjl6TDhnt2F0OMHv6a7WaHFY7ly6zx0742vLvaAM+y38oUf22S8QeKm65TS8AqYK4PRzMS3jjCjgHVJySwI8GhtC6w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c733f785-7cce-4385-5143-08df673115c1
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 11:27:42.5525
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VqAETsUtEUJF9lyHzuJoNaQe+4Jf7bngpw/G41v+jWOwe5r60iiafqg55IwPpEHsCfmYSWvi9sNzIX/kyaV8jg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR18MB5182
X-OriginatorOrg: amazon.com

PiAgICAgICBueHBfYzQ1X3NldF9yZWdfZmllbGQocHJpdi0+cGh5ZGV2LCAmcmVnbWFwLT5sdGNf
cmVhZCk7DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gSXMgdGhlIHdpbmRvdyBpbiBfbnhw
X2M0NV9wdHBfZ2V0dGltZXg2NCgpIHdpZGVyIHRoYW4gdGhlIGNvbW1lbnQgYW5kDQo+IHRoZSBj
b21taXQgbWVzc2FnZSAoIlRha2UgdGhlIHRpbWVzdGFtcHMgYXJvdW5kIHRoYXQgd3JpdGUiKSBz
dWdnZXN0Pw0KVHJ1ZSwgdGhlIHJlYWQgaGFsZiBvZiB0aGUgcmVhZC1tb2RpZnktd3JpdGUgZmFs
bHMgaW5zaWRlIHRoZSBicmFja2V0Lg0KTmFycm93aW5nIGl0IG1lYW5zIHRha2luZyB0aGUgTURJ
TyBidXMgbG9jayBhbmQgb3Blbi1jb2RpbmcgdGhlIG1vZGlmeSwgd2hpY2gNCmlzIG1vcmUgdGhh
biB0aGlzIGZpeCBuZWVkcy4gVGhpcyBwYXRjaCBvbmx5IGFkZHMgdGhlIG1pc3NpbmcgcHJldHMv
cG9zdHRzDQpjYWxscywgc28gSSdsbCBrZWVwIHRoZSB3aW5kb3cgYXMgaXMuDQoNCg0KPiBbU2V2
ZXJpdHk6IE1lZGl1bV0NCj4gQ2FuIHRoaXMgcG9zdCB0aW1lc3RhbXAgYmUgdGFrZW4gYmVmb3Jl
IHRoZSBQSFkgaGFzIGxhdGNoZWQgdGhlIExUQz8NCkkgZG9uJ3QgdGhpbmsgc28uIFRoZSBtZGlv
YnVzIHdyaXRlIG9wZXJhdGlvbiBpcyBleHBlY3RlZCB0byByZXR1cm4gYWZ0ZXIgdGhlDQp0cmFu
c2FjdGlvbiBoYXMgY29tcGxldGVkLCBzbyBhIGNvbnRyb2xsZXIgdGhhdCByZXR1cm5zIGVhcmx5
IHdvdWxkIGJlIGJ1Z2d5DQpvbiBpdHMgb3duLiBUaGUgcmV2aWV3IGFsc28gZGlkIG5vdCBmaW5k
IGEgYm9hcmQgdGhhdCBwYWlycyB0aGlzIFBIWSB3aXRoDQpzdWNoIGEgY29udHJvbGxlciwgYW5k
IGJjbS1waHktcHRwLmMgdGFrZXMgaXRzIHBvc3QgdGltZXN0YW1wIHRoZSBzYW1lIHdheS4NCg0K
DQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBUaGlzIGlzIGEgcHJlLWV4aXN0aW5nIGlzc3VlIGFu
ZCB3YXMgbm90IGludHJvZHVjZWQgYnkgdGhpcyBwYXRjaCwgYnV0IHNob3VsZA0KPiBfbnhwX2M0
NV9wdHBfZ2V0dGltZXg2NCgpIGNoZWNrIGZvciBNRElPIGVycm9ycyBoZXJlPw0KPiBbU2V2ZXJp
dHk6IE1lZGl1bV0NCj4gVGhpcyBpc24ndCBhIGJ1ZyBpbnRyb2R1Y2VkIGJ5IHRoaXMgcGF0Y2gs
IGJ1dCBjYW4gdHZfc2VjIGJlIHNpZ24tZXh0ZW5kZWQgYQ0KPiBmZXcgbGluZXMgZnVydGhlciBk
b3duIGluIF9ueHBfYzQ1X3B0cF9nZXR0aW1leDY0KCk/DQpCb3RoIGFyZSB2YWxpZCBidXQgcHJl
ZGF0ZSB0aGlzIHBhdGNoIGFuZCBhcmUgb3V0c2lkZSB0aGUgc2NvcGUgb2YgdGhpcw0KZml4LCBz
byBJJ2xsIGxlYXZlIHRoZW0gYXMgdGhleSBhcmUuDQoNCnNhZWVkYg0K
