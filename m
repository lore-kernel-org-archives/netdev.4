Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796434809;
	b=Zl/YDc5AtfsiCT14J8lcww4u6WRxLDokgWsJLQaJbrYIPKwXZKaESi798FkaRfhThvuA
	 3AWZAO/KS7sxwqj2Rh8fYjpbdafVKy3hG4+vZJPj0kKvZeCRLY95CZzHjzRot6Y37bqNn
	 hnHvZ2MBU4rqrjtzQuD5yjPkCWd28+03DAk2PMiFyKRfwclYRjKmUrt36nnSoFvvdbZ+6
	 LtbrrN8O6C6mepnggiArjszqWz9aOwc2YG9qLBoeDtAYC+TMawZ+5WXAT7enbKmOfRTmN
	 hWevkJdCkmdUINjjpoZWeUr0sdJJDV3GfUWghHPYgE6o+P17ct0ktQhjxSCSggqwUpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434809;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=QWQymbMgkDrX8pZ6gDeKZyX/KGy9rjRxSsFN2tOo5+w=;
	b=SOF4STxLpkmb6lvW00uCSSVqwcB7u6sQT4ArikSZk5+dfORM3BD/MQvg0mjye3uX66+9
	 fq50/cD7d8gufb+5sQz9x2/HF4JpvelEuKhYp0TXVLnSLNVgSoq8r7qpi3wBHEr+Gnymn
	 gKJ+KZVtvF4gGPc0778YRNrv+Ii1NZ1FGMHJmD8b1YkA3WQvKtjxce20dZnfu0YDYzm7r
	 2XIr+tkI3K2iteSydKMWD3nlx/DAjNSQVcF1L2/dITZTcE+jVC5SZ+yEgWUSQL1qutoYG
	 3pGM2yViHK2wqKEENjCEBHElbQTNBy0Z0GnCz4j9KFLAKboo5fgUTmcYEpK7/3bSfvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=tCvHxE8r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.42
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011042.outbound.protection.outlook.com [52.101.65.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226D1606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=tCvHxE8r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UU1Bz9aal+N625SxAxoMaYrwMsw3qWgB0slATm88ZES+88eqn1KWPmNUw2REncPu83o5Eb2Ffl/WNDGPCMIhnWHR4vqzE/B0+HD7jh+/G6U0e3ALq0ubmnojZlK4864UPF6puW6g0r5V5YXKnkm9PXWhxHGjn1nmvjdwLrDX2Oc98FWFCqgK/+ljYkgM+Sl553Kjb4jNxxfqH0kNhehY5G882pSkokbLYYm9mCm+ciN8RWRZBOOLHnQ1zCquXS7l1gJs5knnrXjeRHfUmZg5fvuRlQY4rVaC2hSj/IfXTBGYfD9niWe3zT7u4ZvZOLG+IIJn3txXBtSLyRSE2k0FUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QWQymbMgkDrX8pZ6gDeKZyX/KGy9rjRxSsFN2tOo5+w=;
 b=xXF3iTacoWmaPlLzfzb6jwOfWgCGYfPKkowoD63w6Z3+zPF/CR/qTTvjcWEphtk6X8LJLzqN62PxoRtNEZxphDCZS+Z+W83SSDx6I14NUcSHn/ick/fGJNsTbF7BPdZE7K1+rJFN2qI5WnhQ/It1uQ8GdoqThakoEfGgIYKBeV8/WZbztcta426hbEGBfjwK0U9JH1uukrJRRTFajrz4SxXvV6Emd8l7IpOHC9RT5hc3lA5jG/sYFADEjy5SXQ5zrvZrEHRrsnyfi+DGcCyazy13s+HR98+R/wgmoGf/UshIloH1nuQUl5PDCGUKGNeq2zd9BGkborSiqYjfBo8XHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QWQymbMgkDrX8pZ6gDeKZyX/KGy9rjRxSsFN2tOo5+w=;
 b=tCvHxE8r94e8TM8V2PW5Pfzx31smCOOXIFTT3VmYYgtTMKVMmM/FoMZdxKXxYRrVaws88tShOFRo2MjdmtX4c1fNOA4uUSMv0SN2Gc9j6A1VamYBE8fA6kdK0fGL7WFQ4XagPQ3GUYeyqJatnK2O6gaXfg9+yx2oWLFttN4F09HzNNYE3NIGVSSeoQscv6ecboEx+IJjJVk5o9zRdUd+ItjLfeqylMXgkgtYsRlWvGIACKl9GDdHMwue5tb2ckeVwbQqJyAXU38egf2ymZk0dYMMb9XcitUooHAC9sNZMr6t1qoWqzJeOF8w+5Z2JcVPiromp9sxGO5gEg9MXkBOcQ==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by AS8P189MB1221.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:2a6::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 01:40:06 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 01:40:06 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "jmaloy@redhat.com" <jmaloy@redhat.com>,
	"horms@kernel.org" <horms@kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "willemb@google.com"
	<willemb@google.com>, "astellman@stellman-greene.com"
	<astellman@stellman-greene.com>
Subject: Re: [PATCH net v2 2/2] tipc: reject SYN sent from a
 connection-oriented socket to a datagram server
Thread-Topic: [PATCH net v2 2/2] tipc: reject SYN sent from a
 connection-oriented socket to a datagram server
Thread-Index: AQHdg4cHvpO+Rk/EokOGyu1kMBiv7bdNpCMAgAAHOfU=
Date: Sat, 5 Dec 2026 01:40:06 +0000
Message-ID:
 <AM7P189MB1137BB12AB2D26CAC5E0DAF9C6492@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261204003240.63452-3-tung.quang.nguyen@est.tech>
 <179643310693.3146.4275269356282190125@kernel.org>
In-Reply-To: <179643310693.3146.4275269356282190125@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|AS8P189MB1221:EE_
x-ms-office365-filtering-correlation-id: 6b44adc0-5ca4-4886-58f3-08df5270b0fa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|7416014|376014|23010399003|10070799003|38070700021|10067099003|56012099006|261022075727099003|18002099003|22082099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 n32Mz5dUAukoPPd6r/jT16QaYi/dSF4CWjUvLtX2qory1ST1hvL22QZRLNPsz8H80bh7gzZH7Rsdv5GcCrFZG679W/UyXXuKnw3BunBR7iPpRAX5jAKoOPs4XMQ+0h4Kwyi8CCYy9+v0RYvMgNoKwyz+RKlGHM5C5qMbKlLGef9AShnio909RQkHtm2evF1H8filesOwvHE20L/koa7AKsqOdT+DvaLSalRndLQ7PIKN8doWieas+eTCudpAj2aYlM+D0bJP3tgvk1pHl81BJEKOO5G29yuYJDwH+FDH7v/4nQxwr8llZTZsaPBAs4lcgtDtrlo74zRUb8Kb5b21mi/Af7kQKYOFmlEKjuX2Yaq+Wu2QqyBC2faTeP8q2GVcMf5E4IVS7NwxYawBlOoIYsha0Clj/pL+lSWk5B+VrFtOKCDBWXyULlkBQ7VAv+0QHuVyCzfaN/DTUhwSxKqlUpc/QQWKIoothGtZjU4OsyZyPoSi19V2cy68AusJPFcA43Sk7dJxs/oh6Sijytqpw3dhY02QLG5RGGVzi2AvBTQsusre4sYL9dw/9e7Nnu77InrFPUqKJke+5hJe+n/byC7tJpUSIt1LKFqblp1GgVbjzb6xPnAhcGas/RHJuhUJZCeYLrfNfUAZ7kAJuhwjbYkNJuzT/+cYs8LaN9oFZ3jkTBLZoMfb+l63IJ7LBLvX293XGZVgCfJ+k2v5a6wUlA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(23010399003)(10070799003)(38070700021)(10067099003)(56012099006)(261022075727099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?s/8RWKHmF4ADnxeZ/mvf+ls6MYU14ohfEB2x/MEmzlGNLx7n0ANVX+wZVY?=
 =?iso-8859-1?Q?ExLanH+HMyZajRDKJqOyRmYklhh7BjqH6eQr543CZXI6IQvlulFWxlpT1W?=
 =?iso-8859-1?Q?yLPzJgmX0mWqLBAorRm0C7YGyf6JPgcm4l+facJnoZ2vvV0sMcRkCDLO0J?=
 =?iso-8859-1?Q?Kxi3B+K7xwkEvMhMRwf0Q2XSb5JbkxgT9QyoK0gXmHfr5jzrRmRwCFpCkP?=
 =?iso-8859-1?Q?2Rt8yNqFO0SJUd+UBQAgz9vY/N659WnpP7ni2AW+hc80z+KrLOhAEjXMxp?=
 =?iso-8859-1?Q?R6G3S+MUA9nvI6wGslJnXAVAo1X4x7KkVAyTqJ2J4USdxFqAsnf8VFNWcs?=
 =?iso-8859-1?Q?n4NFFqeHskspbJie/ZvUPU53+b2/0rhfY3prQLebPENP7oiD9Pp4RaLd/U?=
 =?iso-8859-1?Q?4jEk5eBWFqJarq2MuW1K3nktp8q0AmnlBL5TFVew0oGAM4WsZfDWwIHPp7?=
 =?iso-8859-1?Q?LwmSClKatFUL6Oh4wpvvwoV6AqZ/zDt6uZeTQGkog0hCoJBwN/6LBMJ1Ho?=
 =?iso-8859-1?Q?vxiL/tCdLcqSjpsB15H1Md+Nu6cOlQSAcKrso38PSeCJuQlzihd/oDvD2r?=
 =?iso-8859-1?Q?jdm7OyNl1hrS96zrBxjS5Q54/hxsrdy0rXq549NjpUN4FNZZQ9KpKT5EWj?=
 =?iso-8859-1?Q?7DcOOCDCMdR4qqmasLJG3nsRGun9JgFqFKa0hagEEfEE0O57Kfvtdq3WMA?=
 =?iso-8859-1?Q?K8HEDxW+03Ts+sWfZSbvwv/0g6ITDPRQ8/waVdOSxyqHXuMKdBsavN++Zr?=
 =?iso-8859-1?Q?F2l5JVumTkPVPbAFlkitaSLCqVJMiSrHOBZzhRWc9euGBPr2nivQM0M+1S?=
 =?iso-8859-1?Q?AUioaNTHz8TFIJpZvQB7zHPhzatcDZTBYPPRlID0Qagj7NrBqHGp5OcujZ?=
 =?iso-8859-1?Q?Zdn8QWxG9fOVaWvbFF6bha1WCxxFZoM17r/GavsdJ1QsVZEcv/XXmbU2x1?=
 =?iso-8859-1?Q?iT+3n+U6cApiaI7WN3oOMiI/3shflxzAkP7Yxx7dl/lS7/W9QLSyyXuJgN?=
 =?iso-8859-1?Q?N9u9BhBdssZfWymj27gAtJS5FATMuHZ1QmgmXSEQCk0C4nSMHqO4uin6Je?=
 =?iso-8859-1?Q?Y3eOHijLeoN+99poa3yTbrPKUWjYm2lf6HVthQk/MDNcvls0mVbuKL9FCO?=
 =?iso-8859-1?Q?H5+aaRjZzBWDn6hT8TLguyxnVHaDF+lC/LCItKPHBLsHr+8k8lQzgKhRzq?=
 =?iso-8859-1?Q?i45dReK4xyloauLjLprwgVsulUc3jnJfV2QbUm0Kdqv9KgdAZlrD/4A904?=
 =?iso-8859-1?Q?StMqVo4jnXfcNrD9e16U73+m2LzvKdpuwdific2/3oeQ5qNDhRl58INPWl?=
 =?iso-8859-1?Q?kveEftqZ0gmDmTCODxh/GxzIfXxXh1+WVrc81agQJ8grjFnxf4FZQoOyYu?=
 =?iso-8859-1?Q?KJfQh2zm8WGuwNlehZGtJqSrOfpvAnliTPNkcwzF7fEIzCk/zXw3cN4tMF?=
 =?iso-8859-1?Q?OE1uDwazvtjRamjBMfTHL9OsyHfHJJWuXorAwDkx3GOwFenxncnha0kokA?=
 =?iso-8859-1?Q?CYYdzsdHP6G9Wzo0Vit2GefKCCKPOPar/B4dtBdgRGVIpIxB/tfuBIqIFH?=
 =?iso-8859-1?Q?aXAdGtO/SvxUFOv1t7v69QrioCyCTOCdAWJHYzc/hdYK/3VJTtFNv7+Et5?=
 =?iso-8859-1?Q?Wz5bxzgZoAJWIboIgKF9X6xVp7BRmlT1Fbs4Z6iNb9sdSZUnEx/eN90dnH?=
 =?iso-8859-1?Q?xjn8ZkCN+5kcC4SRE/WscXeMKKk+4QczU2l0ptKaRq04Pcj2wCNrPUYZVG?=
 =?iso-8859-1?Q?xofTtigpj6mF6Rx6QVAeKgOyAiMPsuCJH8Cri9iyyU7zwWJMDRLDC1joVD?=
 =?iso-8859-1?Q?YZHGFWPGc4l4CAbhY6gxy/EJwTa2yMOBCY2asx/5WKScehzDYSBZF1Tr3+?=
 =?iso-8859-1?Q?kg?=
x-ms-exchange-antispam-messagedata-1: ZONniaInmH1jCA==
Content-Type: text/plain; charset="iso-8859-1"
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
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b44adc0-5ca4-4886-58f3-08df5270b0fa
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 01:40:06.8578
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2gfb93cN0HpMgvAp2nJk1BAxZLqapNjnDlm3c805IXRyWLVd59ykyjI7Wc2PwR6vuvsihYxo39jWrWisZGj+lTsFK58hWT/7F59ADhAAOT4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB1221

> Subject: Re: [PATCH net v2 2/2] tipc: reject SYN sent from a connection-o=
riented socket to a datagram server=0A=
=0A=
> - [High] This patch has no effect: a datagram server still accepts the=0A=
  SYN that the commit message says it rejects.=0A=
=0A=
I will address above mistake in v3 (also found by Andrew).=0A=
--=0A=
pw-bot: cr=0A=
=0A=
