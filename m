Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.65.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796193349;
	b=Kdf9q1BZRXxswsXb3bkObba1Cl7Vb5ftLErKI2hPAjIkPqe+R8plOi60exf9/zSTUN78
	 gi1eEz7jijmsfWs6LCM7cfOgTjX/h7+en+P0IQSCUy3KJd8B21NgE9Y3nsdHFs0iBz8xd
	 taFk/JbixMd2CHqgcvWTMOZy0WpPRjFmJGxMBFjL/Uv5aWy8BfQjtkgQergEJkGdw5UjM
	 2UBoEZ9ITCBYEIi2f1eKHHHk8i1fnFCldiSOYQ941N5+NME025/Qf670El4uUa0XTMHcx
	 AuLOSg2LVPxUO7RXpIEwxm2PNMurvH3a0sSt7K1Se8TLq8vD8OTecRxC2ASmzMUnTBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193349;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yPgO66e/6eLRTjMTstY8xL8DzJYOArxpdp19s1UBHRo=;
	b=BxW+AjkkfB4AMFGxBJloGCmwhIZSFL3QbX4Xl8Z9eFhzVVI9XmJOo3+Y6v9qaha5mg4Y
	 c6U0SolGIjHDPF94kk8445Eh3MIwv9Rd2OGkNxRk2XOkFiudYvUY/FW4vlbXSrJlFBzbM
	 KF7AJoeWjiHi6nEn/1QvrkTBY8SJIh7pfg+C2A2Rzlnpb5l5CA0KpSrvRC/4eoq3jxv+2
	 rzdgy4Tnmcx1GjMcpwMnvSf4u0XeE56xvUc+LIx/DxCfEQhMbjoYKCVRxPXq07u+765FC
	 VrhGrc1hCKQQKox8wzmnSjyVwndTtC5msHdZEZDJAxq8dRxjQZ3s+P7Qwcz03ZhvvoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com.cn;
	spf=fail smtp.mailfrom=leica-geosystems.com.cn;
	dkim=pass header.d=leica-geosystems.com.cn header.i=@leica-geosystems.com.cn header.a=rsa-sha256 header.s=selector1 header.b=pcffdWuC;
	arc=fail smtp.remote-ip=52.101.65.28
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011028.outbound.protection.outlook.com [52.101.65.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FE7606A338
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98FE7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com.cn header.i=@leica-geosystems.com.cn header.a=rsa-sha256 header.s=selector1 header.b=pcffdWuC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pdRg/HFf/r/zD0BnH6eqWxoMOQ/WosuRtSaaU1F3d8eV7dh5RhIhFTB5kn58p8jwH0aLDHzxT6ScJpCGpJf/wPUiwyi1ZMaplKp6nHNhtQg3x+pV8jS+BGZ/+B1ktuRRpS8cI76jjegSssIWlsRtsqo4KZT5csgeTazQdQetAXdUHFQ4Eb9gaTT6+SSXZ8tBNEKBZXXKWuidyUjpGg+lpckXKNpzOz8mi+pSrUZ2QSELb/v0SCuqtWSvlQnQr1K0EIA0l2TV8t2k/o557atDRaIGD360avgre8SuKy06VDydmlx6pTVcy3Z7pgHQ+4cmIw/YHNA3dCqHgBDNoOCPdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yPgO66e/6eLRTjMTstY8xL8DzJYOArxpdp19s1UBHRo=;
 b=DGY5p6YdhViFbBTE+JDveEMwzv+BlZDBi6deczZ9W+/7FYzqCg6rSRa6s318iFG7BHZ8LV6tivaNnSwv8EGEgo9y7WySkGDy1Dct9ZhWSRxzk/LT8ikmliwn6wt3O6V0k7Rxy6caesu0r6Z2KZS7UdgAEnhZ17BF3aBtNJl1lr0wdSXGbe1Jzigo94W/+JAa+IZlQhPCNzYlUhiZZSfl2fQ/w6Yyrg1UL6zXKWOkemnsv7TM3Nt7t8AzgWBuF4IPU67C6Y+Y495t9gc1MqsbOOjlJyLp2hkSuqahrsowSxn/LK6tIak+9Qno3vzDZATW/AaHaHtJQoqoXbtmnN7Vig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=leica-geosystems.com.cn; dmarc=pass action=none
 header.from=leica-geosystems.com.cn; dkim=pass
 header.d=leica-geosystems.com.cn; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=leica-geosystems.com.cn; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yPgO66e/6eLRTjMTstY8xL8DzJYOArxpdp19s1UBHRo=;
 b=pcffdWuCTn8+1nPJ7CsVOGQpeVkWfaqcMPZcDBZku4h3oHIXOEETH+nuR6D4cYToRnlK6iwCee7BrCrTc4BrLX5te+y0XKLGzpl6LWNrRIePuE+Iv4N6BliZh0Vnn6rKuGW6ZqbGyBdTf1i5RpLSXmuY1OMZRaSztERZdSDWRFI=
Received: from DUZPR06MB9005.eurprd06.prod.outlook.com (2603:10a6:10:4ae::21)
 by GV2PR06MB9851.eurprd06.prod.outlook.com (2603:10a6:150:27a::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 06:35:44 +0000
Received: from DUZPR06MB9005.eurprd06.prod.outlook.com
 ([fe80::4dc3:39ae:b3ca:b3a]) by DUZPR06MB9005.eurprd06.prod.outlook.com
 ([fe80::4dc3:39ae:b3ca:b3a%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:35:44 +0000
From: GU Jie <jie.gu@leica-geosystems.com.cn>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
	<andrew@lunn.ch>
CC: Jie Gu <jie.gu@leica-geosystems.com>, Heiner Kallweit
	<hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: RE: [PATCH net-next] net: phy: dp83822: add EDPD support for DP83826
Thread-Topic: [PATCH net-next] net: phy: dp83822: add EDPD support for DP83826
Thread-Index: AQHdgWAfairE/7CTrEOHBUtddo5327dH1+8AgABaUACAAAljAIABCD/w
Date: Wed, 2 Dec 2026 06:35:43 +0000
Message-ID:
 <DUZPR06MB9005A29A943D65603628EDD8984C2@DUZPR06MB9005.eurprd06.prod.outlook.com>
References: <20261201064909.2698827-1-jie.gu@leica-geosystems.com>
 <96d79cf6-6451-4c36-942b-f1c424724fa2@bootlin.com>
 <36f6f4aa-dc85-46f5-aa2a-6f0251b737db@lunn.ch>
 <d64b1e0e-84a2-4022-8beb-4c288d091402@bootlin.com>
In-Reply-To: <d64b1e0e-84a2-4022-8beb-4c288d091402@bootlin.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=leica-geosystems.com.cn;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DUZPR06MB9005:EE_|GV2PR06MB9851:EE_
x-ms-office365-filtering-correlation-id: 9cfdb1e9-9197-40cb-34ab-08df503e7ddc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|376014|366016|1800799024|23010399003|4143699003|11063799006|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 nNj5vsFvfWtOF69HEIQCjvVEj/Y6a7E+IqVBF6FDjbL+4UG4gVnYj0cbWTLYi+G72vIEwcUPMwPG8Qn0IOUrlF0LYqxdf5+2dcpTqkTwqGgLLbH0MCUbtqEaO/Inqsrsk4Xv2+OCByR2ZrUFAw/WtcTHZzK/txKc0YsMZNJQotUE2iOTu4whFMpVNvLk2HG4KXCLuM73b6DlZBsL8Ppl+Ov6LLoIsbnJUQGErpb0gexJ2IPOGItGdktnFJkdCMiARotaoA+J0PISy46DNqj8roYh5Qop2EfcjYcMqRHOZ1ghaujNdiaoTPQeuodmyaHTCqHNfC81wcTsXZ1aARnLNuKxgnzSuegHyc7LKogDNUs0rUoTMbbfO6X8hQdAAcIpFNh+OGw6LJyQ/dXi690yv9FEqN2AS+ZteRUq0iC6+EQodxs4NjGS5njUkUBgGQmgtkaDMNO+OkeUWeOUEdIZqndYf2uCRirnmCZB1rsVY8RErkRzIRJBmqOh0KD7dwomXg/Bcsq6mxCO1+rMQwDloniDL4kAwy+k9HgC4Tm5cCsuDNyitXIxG7AqGndTmYQH/45WRns5YkkA33sLQrosza6099ZM2KZxmvWnI5BTjywLMvkY//hRI8kggUnDodd/wQzjoiGtE/EJVUaWN892Th6caod5QhJPprri4YH4vAbyZx3BXnIyvBFz3k9OmRdmkQ+n0D4cnbAPJpEguSqSr0oE/nXuTDM/UXOpasqi3Fg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DUZPR06MB9005.eurprd06.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?PDQFE2B6r/B9BUpROxlHLZoP5skpHgak4Lau7aBJRZKMuGZu8epNLwzbLhRc?=
 =?us-ascii?Q?G0Naltu2Ce0isiytATXHKh+tcws8gYe4L4iFi+MJyAzSdnvaV2XcRrhV8S5S?=
 =?us-ascii?Q?f/xhdFmryMM70mgrZUjIzOSZ9qOVxgkPYKr/ByK7p7wAahoS9BfzCQK2NMH4?=
 =?us-ascii?Q?rsuxu959ZLEntY4aYj7BbnFm9jj3Ey/83mdxhGZ425qR3PSyUBnvFrXVqX+s?=
 =?us-ascii?Q?SuQybXoOXbu8rWyNlAznDdxu2hG6r+qHv4dD05PleoYhGaqXyDkLy4Mo/bEo?=
 =?us-ascii?Q?FX5d/rgJ7T12MVe3N1Yw37XZKgi0UlPxdzOGQiy0go/yBe24G2Ry+SFiAzwl?=
 =?us-ascii?Q?PeE6jc6b9jIOh5VQVla0q+zmZ2ZzYURN84YWnrsDeFvYEIdUd6D2nmFw7hgm?=
 =?us-ascii?Q?UlzWJDpqEMsQB3uT1v8eS34tPNwHdRzGuAQuTGG5c4XgjQQBQ6pF/s7eEhOu?=
 =?us-ascii?Q?HN/FzCLM/i7Z2e4YPS9M9P0YWDlSJFPPtw+hgSbmX2YiStXJrFOOfHmjLyBp?=
 =?us-ascii?Q?ZCM9KMfa+bjLK18by0COWf35MKXw6KZYlZ0qBagRJ6dVSxfa0TM5VnHAhGjS?=
 =?us-ascii?Q?ib0Tv6iYoksBacatGriLwxPjfGstxBUzYevelGu10Ewn6aPFL3G3qCEf2ubA?=
 =?us-ascii?Q?sYIhR6c3SalNUvIFkoA4CcaVG86odHAFwSx0WJDBeC74bhSVAhAce28x+J77?=
 =?us-ascii?Q?EzQ8IGklAnUfW8YiuqDGVRU9iuEpAzQUuFUHM09mFkdAoFn6BJ0Vu1gsbZdI?=
 =?us-ascii?Q?RYgtjbJBoIqo2mweH6E3C4+wkrWToQcZRXBKV4tuOKarT7vhsY/WzRuBVleS?=
 =?us-ascii?Q?4nC3iQsswEUaS5MZPRiu0/6tCKwbUUBHYDBzzfYjrtSLxxT1IRUV6WwGRu3K?=
 =?us-ascii?Q?SraRJocfnCNfUvQjrNtkOIkhOir+dK2+YT8VwmKvWbfsLMdgdR3Em78Cse/F?=
 =?us-ascii?Q?xkPaUs8O/dW2QKvSZRY44WlS7RCp9Hqrol4ehzwkf/ST6lBt/k9oFZd6MRMe?=
 =?us-ascii?Q?pSJ0oNeCPSSTpvGS8ePxChL38kt1gNhXL6eCYUhjTT+GvdIdocsGGF13QCIg?=
 =?us-ascii?Q?v2YuL294GetTVnX46MlAYOO/77Ad6Zg4UIL3hohJuV7+3r4LtTRscdaGVqlE?=
 =?us-ascii?Q?VDEMVWYx6e+aNiEfEG4SZmeKGT1sbwZsyIrQeyTNK6/tLrrbUzhBRnpbhCXe?=
 =?us-ascii?Q?VnQ/lJG1IYWBCU1sk8lxEK5QYdztUsMJ6YHK6SXmkoJEpzdJTKdc2mkWnrqe?=
 =?us-ascii?Q?GSRwNvGUqwUKZxg+YHQu6hAgRjtokb7Fn89QclnUWyGNC44M/iu3WWTdETfc?=
 =?us-ascii?Q?b0lmqvbOP0XEN1Ce31/PwFvU5RPzN3U/Wi4Qr3kXL/4ekOmSFjTEpdbhniVS?=
 =?us-ascii?Q?8B/bNuxTbMulPbQEUJnlsk4LE88Q+bqlJ/pk08EukVt2Gj+M2oOSz+gYwIXF?=
 =?us-ascii?Q?nqGTkUhLSzdO2HMDqEf0cHoTms1gbmu34nUUfKhAofDs1ABpcJJ9XF5wMOgf?=
 =?us-ascii?Q?jcQpalXyhhTx5bhBmbFbaZCCZkdTcAKIlM73/8LKO5//kXlGLmbM7kL1BLO1?=
 =?us-ascii?Q?VP1ayjb/c6CjIq0FcVQDsq5U8tNHfCejZCdafPgftRxSpc87PisV/2CYyVbJ?=
 =?us-ascii?Q?AmbEmtXhnkMrSdNiCLBqnMt7mx8s8GzpSFTXZ2qw2NKpCZ832tNZ6JVwsTJS?=
 =?us-ascii?Q?oOGj0fhYFxSAz5QRHeZ9g99fOWErVSqWbL3wore38JUHhbVc8GxRFVJl/Osj?=
 =?us-ascii?Q?DqiiTIDuewNTE4n3q9sKLgilcPNy0D8=3D?=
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
X-OriginatorOrg: leica-geosystems.com.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DUZPR06MB9005.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cfdb1e9-9197-40cb-34ab-08df503e7ddc
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 06:35:43.9038
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kgxA6kv7jf10fhPym9e/HY5OkjSTw6dn28juaFZ83Rv8jCu19gNt0HEkrTaLBzVBHJQOFcvQebWr21J5oySdstzjUrRrb5w9ilKpoeRQ8xE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR06MB9851


Thanks Andrew for the explanation.=20

Regarding the remaining questions:

> What does this do exactly and what's the use-case for that?

Our product is battery-powered, so reducing power consumption is
important. The use-case is to reduce PHY power consumption while the
link is down, for example when the cable is unplugged or the peer is
powered off.

> What happens if this is enabled and the link-partner doesn't support it?

The link partner does not need to support EDPD. In Active Sleep, the
DP83826 retains energy detection and periodically sends NLPs every
1.4 seconds. When it detects energy from the link partner, it wakes
up and resumes normal link establishment.

Thanks,
Jie
