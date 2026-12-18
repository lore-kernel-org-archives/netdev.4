Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602514;
	b=siLWe4rr6GMoMPA+C0I57PRaGkn+gngN23RIG7inI34SuLjB6rNMu6UDLOj4J5YiuHit
	 hnXhj+uDnHd2bXxsCv8jiUW3J+ryM+CvsIFLWN9h0eg0qZj/7PCWbA9amPa89tL5P1URW
	 bokJtut2hu7Ho+7lHqdjtsdIfpGX0MHANmawoJrvjuNOIfmvckLJUzJ5XatxErEYflSUQ
	 MTEXEyKVgQRhjqgrbhkaxcAorP93IcQVQ5LSTZiqELsruQAaKEB5FCrOFq5p7AxyHEp6Y
	 wz9wUC62ceRud+Lu4o1VFlTiCHB7IBtk5DK2ViIb7H93gzmgAoO6N5AS9dcUALu4kZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602514;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=chgjsUcmIN/F1kYF1c6QUDlEmyw7pTpKr9KGPuLcfAg=;
	b=bZCZWDCSZJMshxDiRaKihhkI9OsFyvz+6tCu9jNUoxADrpAkPhLVgLTqnR0HAGxulFf3
	 mXpsJZRaemWEKA33GBgsakkVteJ4M4qA1m67rvDWIz7jXM9vz0XVOYFrdMSmVU68Uk5bi
	 4FxTYv3AA8T0lwOg4e/0UwPYdMXZP39lWB8Xsncw7U1RQvjP01N3gfu+eEx+sUMBDX60b
	 PD1CH0LXrNKuyprZsZKQG6QLlRGGYiJOix34HmFazh7TbgZ4T7Vtb13SMcb4Gh4j09KoG
	 cc+r1fUM6vPAhge9NtJMIyENyW6aYehsJZxRmeQ01snjPPFIn7DTjQSZblWOTYSPBhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=k9E6AKw+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.52
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012052.outbound.protection.outlook.com [52.101.66.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62252606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62252606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=k9E6AKw+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E06I7bLH8R44Qjc1cguzFtZazgBwqpC4oPXoIfV/b2xXlwOaub75ZfG3N9Iv/KQLGC3gsWs48NAWHiI0pJPc0KZGKg/zWeN/Cxl5uHt6v9b6meEAEszZLp2S52/ujgS+4eLwFwNIrq34GOXTGcyozXSrV9khny6jUMeKW87+yxd3yvqMSVUIesJfs7PnabS5U+I6NzF4AQZo3RoiXUGVSlpaQy0qz6Onie+rpf+jD+3cFRQuOtxkC30t9jkwFG10KKn/Oq0MhAqiiUp32xAcIAEmmQEKIYiVHQuEjG1ds8YdRR1ejyKt6GowPeb91+AvuHzPSyzqnJgFSBqeeuNkjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=chgjsUcmIN/F1kYF1c6QUDlEmyw7pTpKr9KGPuLcfAg=;
 b=Inh7YNAo6X90aYuO+gDErYWEZdkWaWoTPiz0Cy0+QQh5BqwOHlSWkrL+XpfkUOi/7kUfmAe0onFcgTkOlKK0+c/bzzMWKLu/Fwnf1ZOdb6aPSuRXXpxFQKTveg0t7sJLQ5O1WzLYyEBf2VurCDqGuQZRhqec32NiC7qLNUngpS1j2z8N02sfviwaVvdG375f5wMIQVLo67dNxLLU3x2auaxEW4HtNFKBHFvZHhu9Yyzdkfd4yo/0tDRP8KXCQ+c5PqCe5Z7GiLIABrQxkfKxm+nVTlEi1HTWBz5kD2VCi3VGmZtk9iUX/zAG6ZePfMvm8vrnrfXeWJeqUZ5pM8YAHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=chgjsUcmIN/F1kYF1c6QUDlEmyw7pTpKr9KGPuLcfAg=;
 b=k9E6AKw+BaOAe9Rip4R5hRl+7RZvTtVtem1AwSi19yH93LtMue1yH4A445jxyqVrHaQl26770sjXi1arKHnKngkGBS6QFblBiDMsuQZ6avdJlmHPVg9GvSi9PSL30XY3VpvwQVf7eHVTrYYJZv3U/i0rfeiW0lPqyWaS9zLkrXvoZuFDBppNafqgMX2SEg2Gw8G5cdEE8R0KPxMmjjCpj7cciIczG56N09k39Dg/sOMMzUU+hmy3eXTTOanFXbMARCHtAob+AUMv4Wr5c0gIJwdPo2pk6B7oErzcTvr5hoSDSxbUKL4dh1dyvD5Bacik5hjh92KxBafstmmi+K/ruw==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 AM8P189MB1202.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 14:01:47 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 14:01:47 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "jmaloy@redhat.com" <jmaloy@redhat.com>,
	"horms@kernel.org" <horms@kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "willemb@google.com"
	<willemb@google.com>
Subject: Re: [PATCH net-next] tipc: require global CAP_NET_ADMIN for netlink
 configuration
Thread-Topic: [PATCH net-next] tipc: require global CAP_NET_ADMIN for netlink
 configuration
Thread-Index: AQHdjgG6m0z05w1i/Uula+9Z+vtoVLdieZgAgABWXOg=
Date: Fri, 18 Dec 2026 14:01:47 +0000
Message-ID:
 <DU0P189MB23691733EDBE42AE0E401F47C65C2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261217083628.193036-1-tung.quang.nguyen@est.tech>
 <179758295852.3147.2533726762119153554@kernel.org>
In-Reply-To: <179758295852.3147.2533726762119153554@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|AM8P189MB1202:EE_
x-ms-publictraffictype: Email
client-request-id: 7c60b3c0-bae9-43a7-927f-9e02357850fb
request-id: 82cecd02-b3c7-4b47-cce3-08df5d0f74da
x-ms-office365-filtering-correlation-id: 82cecd02-b3c7-4b47-cce3-08df5d0f74da
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|10070799003|1800799024|7416014|18002099003|22082099003|38070700021|261021121427099003|10067099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|5023799004|4143699003|3023799007;
x-microsoft-antispam-message-info:
 0+ccb3r7HixJaxtQAO+nT9tub4as4MA+B/hGyvB7YyaCHD7Pk6/s/qC/+PmcqEyVU8iFi3FtcY21On49xw+CbDZomWRWMnUtwOo4rE/g5qQF89zfVG4uNXsxY2T4xuEfr9sP/b98MpfnI0s17sALjvW/NCy2cow4lCSC0q/xJqtObyL2k85NTdeNkLeQpv7TmS7njOR+F6Ot2pVa6J+fqxVfVhkozdIa+bhKobJRLdFOuFDN/1I68z/DgV8BRBIuOkVTBJXUMCfD9D1vGhp1nEiVqUtGJtVE2Ebz9NCKMO7nP8l6qDAFaj9lGTKWFRlV+YwcUJ7ACG9xcD4HcNWAAXgIlZ8UPOeCkRwuc1EfUHb29dWusK/QPzlaI08r76YkTN+nrOSbeKcKszAeKs4+L1dxmmKZ+SrTnqZm/j3smTOO80XHoivZguP1vknXGyBriD14y0sHUTNSQCfKA66VJnmknL6buZB2Zar2IsTvgu8stWc8LpL4JNtqSk9eCAYRVEE7F8PGJK6Y8sjmzbogRZw0lxqx9O6Pu5VZcNwiqqPN3A0tZKy/QRWlw+i1Zz1kYei+C5w1VUfPoKVCRlTf8+UT47hKr3bnyCN6DCLUEGe8+KgpEwrWD0W7JQUyjLEInxf7hwXKRPhS7TPAXtIz1+enVk9KYwGMm/mqYyJeIv4GPPl9fqb0v93+9NJBzxGpeJt6/0oR80R7arNMTDQ0zG/jXKvkSzt7qvM5Cj6obZQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(7416014)(18002099003)(22082099003)(38070700021)(261021121427099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?hLuhKGAYpVfeyy+xFjv6M5DDnZhButykpoBsIXYYuuAwqoy+ZQOdkhZl?=
 =?Windows-1252?Q?NogLebaXmlCqvLwWG9LErQVspTUoydZlyUhE5J6zI0zpaJ9gHIAff7Wc?=
 =?Windows-1252?Q?zKyjWvxfUZ06Z0o1qbpJjfCByajqmUbvngtYEU+SWa/Xyf6TKmfy1YgW?=
 =?Windows-1252?Q?Vzep9ZFPZOaw2LRYXaB0C3h2TL6NDNwo4zutipailC2fy48aqBVWaHc3?=
 =?Windows-1252?Q?B4CVVpz/Q1fHro6lFMj721KzavkN8rJEKumfN9776fZoynVX931LFl+F?=
 =?Windows-1252?Q?3OHiSycz9QuV7EGNSlSKUmO2phUGIFYAqEnfg7rGvhw6B5Aux1eJ2hKK?=
 =?Windows-1252?Q?hirSo+CM+BBnCvWGHTcDOSa3FpmVrrzhux/+wfeHZvfDfOMYjGjckCY2?=
 =?Windows-1252?Q?ht29HlwkGqY001DtofYqZNxIvUU1tvgl2C0N9kb7r6MV7wJWFUpW5LYD?=
 =?Windows-1252?Q?xZDTGa8QNM/6y6KQpGWSDg6Y099+5oafUNDw6flWvozSSedTHI0DWcIv?=
 =?Windows-1252?Q?lcP5UxvBk7lnz5aZvOKwRaKOUTRpuJ+XhrDrZeCVF4VQS3XCRKV6YA9w?=
 =?Windows-1252?Q?PirkYlQMoUOtz40hjBnvzvRM6+Y3DImOPBf4rPwmXkC7qwFv8zoPv35A?=
 =?Windows-1252?Q?ouO5uoQd2e5nQwJLEYNcNoTbWl+kbU10bzzKUeV9ZnTfQclsAJUUQziI?=
 =?Windows-1252?Q?+DrsWIf7EHAHnKTcC9zgm/eAe/Qf8X18NP6lHkBhXa/NOv9Eg3PEAr+8?=
 =?Windows-1252?Q?8+/tY858Ni55pEtooaXN6kGST8WKdCFPf63gGLGO7wdcUjqkXcKJJF1z?=
 =?Windows-1252?Q?2f6MOOzA1JunnoG6idk1vFwXi4hrgsiiDYRTKj7oQCXCLo4V3vxyNgDy?=
 =?Windows-1252?Q?tP2ZRfWT2qU8A5Gem8Ylo4Y+WpN9ifY9/AUUFi7PifauxkSrbQg3LgNl?=
 =?Windows-1252?Q?TYWyJQo9VK40wSWS+t2ujtQXqlYdKun74Qtp5fQROM8sQxlE96zsWZtG?=
 =?Windows-1252?Q?t9Qynr8ZlREvmLO+QbGc3p6GyKEYL7sirRWr3kIlki+siuwwVyMRz0fV?=
 =?Windows-1252?Q?m5DtGtH+SsaD0agTSFyduSQVAeYR4p2oQWdpej2Dh04XBq+BsHHXgF4O?=
 =?Windows-1252?Q?60HcKK4G7jJUyBU3ONOqSqIckzP+b+MDYPcHjnhjIPCSpypod7MzOiXK?=
 =?Windows-1252?Q?8yTFoi+tXpuY44cb1VNJVFMqxw2Nqgpcdjcc7Md2xEStbzvWp+XZmign?=
 =?Windows-1252?Q?2AYxlheddmoR2H9JneO6NCrXRaya5lE2Hi84ksbfjVvx6LCxG3oYlBON?=
 =?Windows-1252?Q?DCfpCPDWr27M3sVmDt9WXwKrnmuKeqQD0kavCA3mBwxUqHY/qgj73KvT?=
 =?Windows-1252?Q?WgdqvE2J7PgkgcWbjSa05xwmeep8bYQJ4gMnJUhy9hQDgW6+Am5cvb2b?=
 =?Windows-1252?Q?h5/wp3c6zVd1nQHXgyA8YG2Ulz5OtrJuTtRRK7BGOEwE4kIs6lJV5ybA?=
 =?Windows-1252?Q?feiO0AemYN5yzFWyXg9GJEnRdC0jb4roxnb7mzsjq9tHoPFXCHVQA29o?=
 =?Windows-1252?Q?m6QWQi5VZzhCbtZZquNXMibU3oXZ2qTmcAyHkteGYtxSRUSchOL63koR?=
 =?Windows-1252?Q?XjvxgsLQUEJlIusLtaP58OaAqx/Prdps/xV2tGkm4Sljiy6o0oZTm5fi?=
 =?Windows-1252?Q?ylbWuAdwltomGSx0+yr7AFMOvy4VeImvtKwS6PqvUSc/5lUVQuj0NDDa?=
 =?Windows-1252?Q?jaZxFiT3YFTJMzXdnheG7bGYS9WibLkbCG66U3wVM9Mgvaotrg/lEN29?=
 =?Windows-1252?Q?z3+fsd/8XSTinzc5+BX2JCB8lVfi0oVQbfaC/Tzdb6r2ZXOz7H6dkALT?=
 =?Windows-1252?Q?ducdynHBndMqRmtPxF8jmOv4gZw3fqvrmUI7QjKnvrLjkdZCa27DRWsI?=
 =?Windows-1252?Q?byZ1rgoF?=
x-ms-exchange-antispam-messagedata-1: hzd9wBZ24efuFg==
Content-Type: text/plain; charset="Windows-1252"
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 82cecd02-b3c7-4b47-cce3-08df5d0f74da
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 14:01:47.5766
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: b0p/FidwEQ50ISpVL4E207njh+P9KOiWSX3Hg1VTh8TeuYnSO3N6EuyHliOjDOyi/6gTH5GMmimf2yOiTsbNB45OsGMTRkiUkDBFF8dao7w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB1202

> Subject: Re: [PATCH net-next] tipc: require global CAP_NET_ADMIN for netl=
ink configuration=0A=
>=0A=
> Thank you for your contribution! Sashiko AI review found 2 potential=0A=
> issue(s) to consider.=0A=
>=0A=
> Critical: 0 =B7 High: 0 =B7 Medium: 1 =B7 Low: 1=0A=
>=0A=
> If you believe none of the issues are legitimate, please reply to each=0A=
> issue of Medium severity or higher and explain why the AI is wrong.=0A=
> If any of them are legitimate and you plan to respin, please let patchwor=
k=0A=
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y=0A=
> (one such reply per series is enough).=0A=
>=0A=
> - [Medium] In net/tipc/netlink.c (tipc_genl_v2_ops), every mutating op is=
=0A=
>   switched from GENL_UNS_ADMIN_PERM to GENL_ADMIN_PERM:=85=0A=
> - [Low] The new carve-out in tipc_nl_compat_recv()=0A=
>   (net/tipc/netlink_compat.c) and its comment ("Keep the historic=85=0A=
>=0A=
> --=0A=
>=0A=
> tipc: require global CAP_NET_ADMIN for netlink configuration=0A=
>=0A=
> This patch switches all mutating TIPCv2 generic netlink ops from=0A=
> GENL_UNS_ADMIN_PERM to GENL_ADMIN_PERM. It also changes the legacy check =
in=0A=
> tipc_nl_compat_recv() so that protected and private commands need=0A=
> CAP_NET_ADMIN in init_user_ns. Three legacy GET commands keep the=0A=
> netns-scoped netlink_net_capable() check.=0A=
>=0A=
>> diff --git a/net/tipc/netlink.c b/net/tipc/netlink.c=0A=
>> index 4a861a7eb3f6e..cc940a021f50c 100644=0A=
>> --- a/net/tipc/netlink.c=0A=
>> +++ b/net/tipc/netlink.c=0A=
>> @@ -157,13 +157,13 @@ static const struct genl_ops tipc_genl_v2_ops[] =
=3D {=0A=
>>       {=0A=
>>               .cmd    =3D TIPC_NL_BEARER_DISABLE,=0A=
>>               .validate =3D GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDA=
TE_DUMP,=0A=
>> -             .flags  =3D GENL_UNS_ADMIN_PERM,=0A=
>> +             .flags  =3D GENL_ADMIN_PERM,=0A=
>>               .doit   =3D tipc_nl_bearer_disable,=0A=
>>       },=0A=
>=0A=
> [Severity: Medium]=0A=
>=0A=
> This reverses a choice made on purpose about six months ago. Commit=0A=
> 86b0c540e2ea ("tipc: require net admin for TIPCv2 netlink mutators") adde=
d=0A=
> every GENL_UNS_ADMIN_PERM flag converted here, and its message says:=0A=
>=0A=
>     Use GENL_UNS_ADMIN_PERM, which maps to the same namespace-aware=0A=
>     CAP_NET_ADMIN check that netlink_net_capable() performs, so the=0A=
>     behaviour matches the legacy path and keeps working for CAP_NET_ADMIN=
=0A=
>     holders in a non-initial user namespace (containers).=0A=
>=0A=
> That commit has a Fixes: tag and lists the author of this patch as=0A=
> Reviewed-by. This commit message presents GENL_UNS_ADMIN_PERM as the stat=
us=0A=
> quo and doesn't mention 86b0c540e2ea.=0A=
>=0A=
> Could the message cite that commit and explain what changed since then?=
=0A=
=0A=
I will add this in v2.=0A=
=0A=
>=0A=
> After this patch, a process that holds CAP_NET_ADMIN only in its own user=
=0A=
> namespace gets -EPERM for every v2 mutator. Examples of such processes ar=
e=0A=
> unprivileged LXC, rootless Podman and Kubernetes pods with hostUsers: fal=
se.=0A=
> TIPC_NL_BEARER_ENABLE and TIPC_NL_NET_SET are two of the ops affected.=0A=
>=0A=
> The same process also gets -EACCES and TIPC_CFG_NOT_NET_ADMIN from=0A=
> tipc_nl_compat_recv() for legacy commands such as TIPC_CMD_ENABLE_BEARER.=
 The=0A=
> compat path has used netlink_net_capable() since d0796d1ef63d in 2015.=0A=
>=0A=
> Should the commit message say outright that root in a user namespace can =
no=0A=
> longer configure TIPC through either interface?=0A=
=0A=
I will add this in v2.=0A=
=0A=
>=0A=
> There is also no Fixes: tag or stable guidance. Stable trees that took=0A=
> 86b0c540e2ea will keep the userns-scoped behaviour that this patch calls =
an=0A=
> attack surface problem. Is this meant for stable, and if so, should the=
=0A=
> message say so?=0A=
=0A=
Commit 86b0c540e2ea made tipc_genl_v2_ops  netlink behave the same way the =
legacy=0A=
netlink does. This patch is security hardening for both since unprivileged =
user can=0A=
configure TIPC since day 1. It is not meant for stable.=0A=
=0A=
>=0A=
> [ ... ]=0A=
>=0A=
>> diff --git a/net/tipc/netlink_compat.c b/net/tipc/netlink_compat.c=0A=
>> index d9a4f94ea2d43..3a9b8e8a64086 100644=0A=
>> --- a/net/tipc/netlink_compat.c=0A=
>> +++ b/net/tipc/netlink_compat.c=0A=
>> @@ -1306,7 +1306,16 @@ static int tipc_nl_compat_recv(struct sk_buff *sk=
b, struct genl_info *info)=0A=
>>       msg.net =3D genl_info_net(info);=0A=
>>       msg.dst_sk =3D skb->sk;=0A=
>>=0A=
>> -     if ((msg.cmd & 0xC000) && (!netlink_net_capable(skb, CAP_NET_ADMIN=
))) {=0A=
>> +     /* Keep the historic network-namespace-scoped check for the three=
=0A=
>> +      * protected read-only commands; all other protected/private comma=
nds=0A=
>> +      * now require CAP_NET_ADMIN in the initial user namespace.=0A=
>> +      */=0A=
>> +     if ((msg.cmd & 0xC000) &&=0A=
>> +         ((msg.cmd =3D=3D TIPC_CMD_GET_REMOTE_MNG ||=0A=
>> +           msg.cmd =3D=3D TIPC_CMD_GET_MAX_PORTS ||=0A=
>> +           msg.cmd =3D=3D TIPC_CMD_GET_NETID) ?=0A=
>> +          !netlink_net_capable(skb, CAP_NET_ADMIN) :=0A=
>> +          !netlink_capable(skb, CAP_NET_ADMIN))) {=0A=
>=0A=
> [Severity: Low]=0A=
>=0A=
> Is the "three protected read-only commands" wording in this comment accur=
ate?=0A=
>=0A=
> tipc_nl_compat_handle() has no case for TIPC_CMD_GET_REMOTE_MNG (0x4003) =
or=0A=
> TIPC_CMD_GET_MAX_PORTS (0x4004). Both fall through to the end of the swit=
ch,=0A=
> whatever the capability check decides:=0A=
>=0A=
> net/tipc/netlink_compat.c:tipc_nl_compat_handle() {=0A=
>     ...=0A=
>         case TIPC_CMD_GET_NETID:=0A=
>                 msg->rep_size =3D sizeof(u32);=0A=
>                 dump.dumpit =3D tipc_nl_net_dump;=0A=
>                 dump.format =3D tipc_nl_compat_net_dump;=0A=
>                 return tipc_nl_compat_dumpit(&dump, msg);=0A=
>         case TIPC_CMD_SHOW_STATS:=0A=
>                 return tipc_cmd_show_stats_compat(msg);=0A=
>         }=0A=
>=0A=
>         return -EOPNOTSUPP;=0A=
> }=0A=
>=0A=
> That leaves TIPC_CMD_GET_NETID as the only one of the three exemptions wi=
th=0A=
> any effect. The other two are dead code.=0A=
>=0A=
> include/uapi/linux/tipc_config.h also lists nine read-only GET commands u=
nder=0A=
> the protected commands (0x4003 to 0x400B), not three. The six obsoleted o=
nes,=0A=
> TIPC_CMD_GET_MAX_PUBL through TIPC_CMD_GET_MAX_SLAVES, are no more=0A=
> implemented than 0x4003 and 0x4004. Even so, they now get the init_user_n=
s=0A=
> check.=0A=
>=0A=
> The error a caller with CAP_NET_ADMIN only in a non-init user namespace g=
ets=0A=
> now depends on which list the ID is in:=0A=
>=0A=
>     0x4003, 0x4004:  TIPC_CFG_NOT_SUPPORTED / -EOPNOTSUPP=0A=
>     0x4005..0x400A:  TIPC_CFG_NOT_NET_ADMIN / -EACCES=0A=
>=0A=
> Would exempting only TIPC_CMD_GET_NETID be simpler, and also remove the=
=0A=
> nested ternary from this permission check?=0A=
=0A=
I will do it in v2.=0A=
=0A=
>=0A=
> The commit message also says:=0A=
>=0A=
>     Read-only netlink queries handled by the legacy netlink interface=0A=
>     in tipc_nl_compat_recv() also remain unrestricted, except for=0A=
>     TIPC_CMD_GET_REMOTE_MNG, TIPC_CMD_GET_MAX_PORTS, and=0A=
>     TIPC_CMD_GET_NETID.=0A=
>=0A=
> These three commands were never unrestricted, and this patch doesn't add =
a=0A=
> restriction to them. They keep the netns-scoped CAP_NET_ADMIN check they=
=0A=
> already had.=0A=
>=0A=
> Could this paragraph be reworded so it doesn't read as a new restriction?=
=0A=
=0A=
I will correct it in v2.=0A=
=0A=
---=0A=
pw-bot: cr=
