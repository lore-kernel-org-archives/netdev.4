Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295571;
	b=yWGeOoJSd372ojStbRZMtgZE8IaITGd+9cOzbvF0uy/0Lxbi9Ekwgwrfn6X+SYByXL3X
	 h4NCEE3Uluu50mZts6sGQ6w+LZZ5L/4XdC8CuRLGmGHHeJvEwr4RJAIV0aLoW2nYiAVjR
	 qF32N+wZ8HH2iRWsYPkvRaTNrZ9mbxXZjq+dFo2R9hiPUkZgbTOVYt38ieXs8VQv6nHo9
	 IjF5kq1DOEDawQs64BdTM4+lnNyjS69dxs0HYKMlNTwxBRTsJegBBMNRjXj2KYUohok4g
	 G7a+7p5wdT4k6HPTJGUQSdFXk/x/Jv1QWv4M3Jh20Doh0bRB94e5Z2c8sRHWpi5X0Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295571;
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
	bh=56bsTKcJTANKklZmc1/SPZ0u1RAqJFr4yp8TXwSUQmI=;
	b=DZjVO5OOq7efLjt1+4G+/JU4vL4soQ4T687yIYndTGzQ9a5JDAYxWbnwLQTtWxDomkla
	 wnyAbrLGop0PxklKOYKeCFIuYII8BcElJYiRNWvLee200/6+xmMQzPykmXXb/TLx9ofvM
	 rRB3z1zZcdNwB+Bl4k0YiI2G7ZYBMTI2ObqL8FPcitnSqP0+GEi6PZrCkKH7VkcKefPXF
	 TLP7NMBi1q9z7GVVva/f/2DaKsvlJMIts4G6FK/mNqph4URWrooAtkdUygO+pBVEfsTtn
	 GjSk67A7d+y5sEnEanIBTyPbRMq5+cGj673wgySsv7f8Tm96dNTFqsb1MEKWQvMzcqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=vPgFj8sI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.56
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013056.outbound.protection.outlook.com [52.101.83.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A36606A332
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 10:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A36606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=vPgFj8sI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=el/XkswylyXVWL1wo+HaDAswpeIRpXevzIUxv3o71aleaE+3OO9iaYXEfgpPdIIxDtHZUYz45gw61eqm+Zj02mZSN3I4HFPlYRK2tBhHoLgZWgYF1xPsK4TOi8O5ZWGLVha10hjHouP7cUuNYSw2QGw7lyBnb24pp2ijNWGoKK5B5FU5WpWopnlzvjYTUNLqzWM9mSR1JbBduvdKTFcJRVu8ZH5iKXp07n5LcEmMXUF3RM+C0mZ3+N53++/fE7x7NZGZ+4quVo78Mg36vgNS+kYzik5nj5I/8s/ZI6TiSOhhnFhJjeENw3BAnWs9bcip02XHf0lNPS30TRoHlBZhvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=56bsTKcJTANKklZmc1/SPZ0u1RAqJFr4yp8TXwSUQmI=;
 b=GaauLZPxommZSii4kNmQQeFDao75tYbL+OjmUT2qqWIxH65bF6xRigYCBT6DmmIlOj2ttUa93LkA1Qx6O7KdqyQMttt3bWDaU1XEuKlGAo9viBx284lU0uKklNN0l6JyIYT5EIOle5IJ1NxKzpd+KWFgErm+QxiXieeZz3XrBL+wwd7TZk0Oz3cMDX1g3c2zDF7xclDM7OAUd1czaLHlobTZaiJSQvduYMBZprMxW5xhLnBL83sWQ75tGl6Hs5HDG+JjCvhv7un76+TpsRUnPY9BLwD8VBuV3duW4iZGavzeOuN89OggWmS+1zL0lnczFBLj4eC8m5oq5tNbCFBrxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=56bsTKcJTANKklZmc1/SPZ0u1RAqJFr4yp8TXwSUQmI=;
 b=vPgFj8sIF+VNrEu09PEwZv1Gb8uXPCuEH3Plz1mWe5ZAtjIvzEXdJx4MR1OxHtY+v/SrPWaJ8yzmkqAY6uX3W8xnJigzvT2Ef83Gm/KLRPARJMLBez1JOW4rj6BdfzGjb6Y++Omm2A8Wj/zul0nGtIXRGP6Q8KZYJRUKwJuWf/bMcAiHMX5Xc5/qkxXB/Hn1xu3/T0c9ZSAoqEbZpXsuFmBhkE0CBCMGksKoLGIxUe3XkIU/qla4/bfblxmfVgGSdDr54uwA+cyaOyqS2PGrpykBCmXAs+xc90ehMSPheBfzmzdr/4ytVOZ6b4nTrCDM1EIlzUpr/F+itEJjj3kWUw==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by AM4P189MB3547.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6e2::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 10:59:25 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:59:25 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Andrew Stellman <bugs@stellman-greene.com>
CC: "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jon
 Maloy <jmaloy@redhat.com>, Simon Horman <horms@kernel.org>, Willem de Bruijn
	<willemb@google.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>
Subject: RE: [PATCH net] tipc: reject service-range connection messages sent
 to a datagram server
Thread-Topic: [PATCH net] tipc: reject service-range connection messages sent
 to a datagram server
Thread-Index: AQHdgkH62YT9vzIqyUioggr32BqBJbdJ9bgAgAEwLdA=
Date: Thu, 3 Dec 2026 10:59:25 +0000
Message-ID:
 <AM7P189MB1137F296E5BF1466E3870F31C64B2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261202094607.219027-1-tung.quang.nguyen@est.tech>
 <20261202164938.49722-1-bugs@stellman-greene.com>
In-Reply-To: <20261202164938.49722-1-bugs@stellman-greene.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|AM4P189MB3547:EE_
x-ms-office365-filtering-correlation-id: 9dd616cb-d6c1-4c6b-2c7e-08df512c7e9a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|22082099003|38070700021|56012099006|261021121427099003|261022075727099003|261102123227099003|10067099003|261009223027099003|11063799006|18002099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 H6eULOjChovTCXoCn6gCgayb4ei2OyDtzWcxXHz9h6AXmY2Dgu7qR8AwkKq9gDCymx3HKJQdJM4xnyb/h+Q2KSrHwxoX4FH0gmlf1FYLcwvOmqCWrB3a3mWHZ1J+IVZPCADoWsQRQMo0Gxbfp3Fo8sDgggRd9gLwjhsPNIYIOTpLcDC4zgAptoTKltcJEB8VDlwImiCRYdAYQVWKWVTZtQjqYHNpQ2Dkj6NOYd+1zWkc6gy7ZZtLez2ZlCOoHwgNkIvXZ0PSnlAb23Zb4b5EBphZE9lBVbZi2BqMt996YEOeV3nthzOAASyMEPUG6Ze7Fz9kryuCgeo6i2pjJG6l8FS3c361OWLdy08B9BvkVP7IyT54cZqu762LFThFKNx+o8at8OpQ4fzy3vN/jRUpx364vGjGL4747QOm+4DcOrjF00VNikX3haVM4XhJmNgQSSEHwi02+jquyWKKMaDv5m/J38cpQi6Ks3BCd1L+i/LFwApzQDGkSV4Y8tyxo43546r6ISLneraDj22OGOzQcFkBekq+K/urUaD3XuagjcO0e6vwpSwT8Ax2nQXPUG9QnwdUnigHVRGfP01XOy+ETCbbCT7bexD7kg6XHXExVGNl+mgTcXYKyUBEq6Hb/sSN552wxhn+uKY4wIwSFYi1xq6I74KSadv0Goy6vApWVbc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(22082099003)(38070700021)(56012099006)(261021121427099003)(261022075727099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?/c8UzLKGf2HRrSuOr6GoJJHPFtkkCr5ySHqOa3NexcBUYtC+A46Hmh8I9BPP?=
 =?us-ascii?Q?z5Iy25JVUoqNAmDVQ4P81Bd2wL+9k0jY+eodNyZ3FFJ1Zi9ifLSsVrEbrQFM?=
 =?us-ascii?Q?2Sex1x2BY7H5IJz48FKRpxWB09UGwNgBfG7TN4XTpS1c862My8yfFouixcRa?=
 =?us-ascii?Q?J+2ODPwklprtkuL7POFrtYIGokdqUAWt7yvAVsmZyOM9EbUshhvgZp01kA+a?=
 =?us-ascii?Q?v3s47CTAsBorHex+GKjMtyBERf3EKe784NfMBZ1LUI55jIuBzOhwZjS9rdu0?=
 =?us-ascii?Q?vUCS8yVzqkzTG+kFwWDrWY275OALVk2AyQRq7brloAYuw2/ltVw7mrgLSXua?=
 =?us-ascii?Q?Kx6tN9XeY1gGbUuTPMrTXG5AddmTPd7IGfWza63gRZFsdmyPmDp0mv9OwSEx?=
 =?us-ascii?Q?iLsl7FirF27iyqZqcR2Ceu6igjvGzSADNUfezfiFEnntqJT82O0lflz7zM/+?=
 =?us-ascii?Q?nE2ynOh8DyUk90mQFxBmEG+f3LW3X+EjdH3lcAYsFtILJB3BTXLsIN1n1Nu1?=
 =?us-ascii?Q?1Y3Im45plfnbrsqsMYlYzsq4TRrQi/OeE1QkC3NNC9wPI4d9g+fVanYp39We?=
 =?us-ascii?Q?iTKhio4tvaUoLQkLP+3r/uC17ehJxfVFwkOHtnlIbALL7d+2o4AbQXXXfXdp?=
 =?us-ascii?Q?7ij3Db8LnK1yUuH8E7KHJqH5mxG9WBb9SPgNWDzpGB8UCnQG9wpppYj3COAE?=
 =?us-ascii?Q?q0eYqizx1/Gb9F31ep/8t6WCC9rWBdxuEG53lvozJC2Rvtde+x3PKm8EPUn3?=
 =?us-ascii?Q?gdrYQwDc0PHKvJIAuhdBi4VgmqgDHO6IBORRFOn9amm7VY+4nxXIKWRTiXqN?=
 =?us-ascii?Q?wi8QWxPxKKJ0MSRkGslqVIw22GazgoFvIZm0aHnrUKH1HJ1pIbvakeYWN6f+?=
 =?us-ascii?Q?zXPHqTHJcrDjTrTcjkB9YKISIyus1WpDfB36CM5zH4dcBlGlbcLd2pNIHwqT?=
 =?us-ascii?Q?6HLQeG4DzY6ZlbWdXXkNDcVk6Wviv91+oWsoO0rAGjCz6CgRew+yhC440gXb?=
 =?us-ascii?Q?/lhqqsW1SFlx/bgTgDzW90u0vJnGYC0s1SGsP2pawJEep3/b3gG3B0QePuPI?=
 =?us-ascii?Q?kyZ6poIEY6GD0r917GtQMiUJUs5YI2hRWkbmFDGe76ohMY79Df4mvxl+L+Kh?=
 =?us-ascii?Q?mXiWC8Jqd1D0/4yFyfEKvPMR9iAt3fsjhxdlgYVqp2Tpv9vArABq4COUEzNS?=
 =?us-ascii?Q?YEatRsKnRDqdsRoju9bzzz4Znu1Fw4d+42i75pwcjRDMsSv58xR3AXQ971fe?=
 =?us-ascii?Q?fAdReTItrYf2pj/6fETizbP9FS/s560xN/kQ3mNJbnqKOC2OGnA+Mj5WivR6?=
 =?us-ascii?Q?30126pFSFgtrl5h16VYrZlwRYHWHCgKqGD9y0DL96nqKsHtegezu++S/z4qy?=
 =?us-ascii?Q?Jv7OPmwTH6urHy8L2hmhsLgfFv5yKG+c/ipBi3G1nzVD6gvC0B42F1s1BW4U?=
 =?us-ascii?Q?F74jiB4piyTaCgYc1lNoBV8q547x6QwUNXmzRHKK0kll4TCqYQ7Jenqnja9H?=
 =?us-ascii?Q?LYGZhqSZ+0sRmA62d/PADKf1e8FszKs7V/gFqDYk4VXk0Mwkg1TnigqJU4cg?=
 =?us-ascii?Q?txjuleb3rzo7GkQn89Rc6Mu51CA711Teh97DsF+NvM9/O2tn2tWVc/FJx9Bm?=
 =?us-ascii?Q?u1Qw/mj3Goa9Vc3uRZAwkKRG0idwmf2qUS09TZqeKzwlkRymVjKqML5vSchH?=
 =?us-ascii?Q?F1HC5BqBOR7I06GP0xSOWm2hTc+HmWQqQMLm8L4/d30Px6xK6dKk/qA2iex1?=
 =?us-ascii?Q?05V3LS/hyQ=3D=3D?=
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dd616cb-d6c1-4c6b-2c7e-08df512c7e9a
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 10:59:25.3221
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: f6zpBHGLdN60v/6xSTfNyKoWFJzA46ND0cAJ3jP7bbTRpE6R3mSbEROka57ItL7hDrD0bqoZkGQQ6+mtKcfBl9vWhddEV5bWi8ADJCa7et0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM4P189MB3547

>Subject: Re: [PATCH net] tipc: reject service-range connection messages se=
nt to
>a datagram server
>
>On Wed, Dec 02, 2026 at 04:45:41PM +0700, Tung Nguyen wrote:
>> Closes:
>> https://lore.kernel.org/netdev/20261129001748.78733-1-bugs@stellman-gr
>> eene.com/
>
>Thanks for the fix, Tung. This link points to my patch for the duplicate d=
iscovery
>request capabilities issue. The service-range report this patch fixes is:
>
>Closes: https://lore.kernel.org/netdev/20261129144901.90934-1-
>bugs@stellman-greene.com/
>
Thanks. I will correct it in v2.
