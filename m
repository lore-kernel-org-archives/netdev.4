Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436677;
	b=QrnAR5L+BowfnoXuydJS4ChrOcKGrT3YDvZ1da58kB5/K1ATpa8bqdsuFLhmHWTp3Oih
	 +IpagfBHgwd7TsafRm2sZWeVpl1XVu1MoF1KImRy4VwRAoPuCzNWFpyFGvu2Lx6KWT+7M
	 FSOahZfk6c6V9bLdPuhXHsWoYOTUgrIwMiQO9fzj/afP5YulFVAvMc+sthZR2sr0ShTsK
	 DS7Y/PJtudnM3/XYOvrb8+ONNlrpCdGBQLK4PgXm3t7+TPRdxAGp+y6/gOl1+quzE8rzK
	 lKAEN/ltQezXBLRvvdRtIvnRz/4VZ9xT/vMKd13/h0M4yYljYOZydmf8npLMxVQ4OLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436677;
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
	bh=0cXEqZAVoTzPbuTFQxtXtasqfqMw13vK4EaTxlew6GY=;
	b=rLoKmfTg3NVvrXUff0aXvReMDs6AdBflpDORXC9g9wYwcjSWPO3JGfrVVJhuZhJUFBrb
	 RmlLQy/akYJBO8wjm9Eki7NJuW/4ulesN7RVhmzy35vbBxakG9tVE0vvj1vL0pt7nrWNE
	 uaobZRkNaESPOpXBoIryY3NGkKdbKq5srEGH5dqCTf/jWbbmwo5YjWtZqcNwRYKaTjJSv
	 onjL9ObtA95JiQhG0B+h5q9Jh1YaQVo2j19YVrPUvgXFgrtY1HQD75Vs+Smf9aRcRkt8u
	 UvN3I9dqoBdbKu6sjgj9KZAvpgawTPZLV7vEx0TYhBLIXIYuHEEq9B1m9YKU4zL9L7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=foLTePJm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.14
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013014.outbound.protection.outlook.com [40.107.162.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58275606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58275606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=foLTePJm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a/4Oc7Y9kAM6Y8QUt85s2G5/QT8fBWtNEqBnaSuDIWc0v6iDE15t3iNoPDOf7L9J7m1hYgvqLE9qI58WWDhRj3nN1FQdZNP0WoLiNSffHfFoRsU8CoBBhPFQyqHheHce7ToTBEozUzv/ZVCdrKgo9HRcKnQ3v3GsJzxAK+KOuDG/bNZtRokIRLl3NRJCDYe1YJV0hUn7C2rxB+TOGdayBlISD4fWU91FDHoSBa/mPljOTXTQ6HCgec3ySKzKJD6w7VlkfPBAy1Rn7aKDIP0Rvu3CN5LW9LXwjI7cpngUYxi3xfkbZ4ArRkITgo/UfWB3EK+kRBxBBtPXt5DdX8V1lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0cXEqZAVoTzPbuTFQxtXtasqfqMw13vK4EaTxlew6GY=;
 b=J7fZuxoVxP6yaUeIlyUx1R0w862G3zno2bXgVJcMkCCDg7iK2IlPEWFaFATxzd3PrEKFZZq8xU6oMAh1rcwArxiPdomSA0PzyC4btzzJJXtRg6mlozl+wMIZlB0Zz8i2U25L7rfYJWsityA1fqRHxJDCjQmCkdC2e6KoENJyRyPQB4YQvjdXhqtdzKvupesmkTSatLIbint9Bg6rf7Sg3plqURFyKJtfevMz0yGETC5Wh24CgcgHHezHvjP04xsG2owR0phyvPfo3BrwGXgI3rCBFgpgD3VwMDuzSPqnbT1LOUjh3HxbhI38CUQfI+sWqAIWB6ubt2aqvgEe1/3V0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0cXEqZAVoTzPbuTFQxtXtasqfqMw13vK4EaTxlew6GY=;
 b=foLTePJmaOgHdpSuakK5PBz8fpEE/ko0VpXk6lyUTcuM/829EKvYAR62v8NeWVBtrbaR7LEdS9Yafob24WdzChimF9aOufmzW4IExUmavUKBKIpnve9zExIfI1sG6b0LK9pHbRPTpEThhjCkRQP/EGAkLOcntFZ0eaPfT+lKtxbpZE3Sct4336M4YWquYQIL5kM6pbZnYIqyyIbsyAt6axKtwvDNd18v3J3rb1DYx04pEp7zcOr/EnydZY3Ok8Whf6DdJD+MslkKGiIlpKSPDE0DLulyWxoKJ3R3yTs6VNMSQLAAaOPmilJ50wMCgHXSpAJHgjqWj98z126Yb7qBWA==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 AS4P189MB2014.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 15:57:52 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 15:57:52 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Sasha Levin <sashal@kernel.org>
CC: Jon Maloy <jmaloy@redhat.com>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>
Subject: Re: [PATCH net] tipc: drop tunnel messages received on the broadcast
 link
Thread-Topic: [PATCH net] tipc: drop tunnel messages received on the broadcast
 link
Thread-Index: AQHdjLbcPxk7o1tV80uDmXaOt1Sqmrde+j42gACeugCAAAJM2IAAMc0AgAACCnk=
Date: Wed, 16 Dec 2026 15:57:52 +0000
Message-ID:
 <DU0P189MB2369D0208262186F9A90A379C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261215170802.852106-1-sashal@kernel.org>
 <DU0P189MB2369CC3C713C6AB0C8CB7DD5C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
 <20261216123014.2891644-1-sashal@kernel.org>
 <DU0P189MB23694A34996A9E97C3336060C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
 <20261216153642.750334-1-sashal@kernel.org>
In-Reply-To: <20261216153642.750334-1-sashal@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|AS4P189MB2014:EE_
x-ms-publictraffictype: Email
client-request-id: 3e4e1ab6-b0a9-4333-a91f-fb8981eba615
request-id: 33472801-394a-455f-6ace-08df5b8d5746
x-ms-office365-filtering-correlation-id: 33472801-394a-455f-6ace-08df5b8d5746
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|1800799024|366016|10070799003|376014|18002099003|22082099003|38070700021|10067099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261009223027099003|4143699003|11063799006|5023799004|56012099006|3023799007;
x-microsoft-antispam-message-info:
 0RrKRdh5fqglY0ldujyKIxiyY1qJ2erjdcoqSoSNsaE4aEgMYmdOFNFvKK/g9dpoxV7sgJlu3gUVZJDn/ZWbjsN1DaQ7/w8DVOkd3g8gATC3UTIOtbvCFYoes6XJJ1PF/Eb49cj7LhzyVmFUgVDdvpnJni+1Tg94/WMv93LT8Au8++zK0TuRFjAn/fz+DjNy2V2ZknWcN5aiDn5QY6d574ACQsECjjJ2Moy2WFUbxlyapVTJLPw3LNWkfSik0BnhGKKLwHguK4bwFJS/FL463Y3JUHohIAEcmp+fxMVbhL6727ySvYEwIVIp/xwJZwBvApBwALyeqBgZI9KEgbI52zS+MnzvdWI2S92ZIi0gxPyPv6QQt8TL5HGeAvYF9pisYpJ367Z4DkAaFSoK7rW179S1jHZSfcev4wAauhC8RNSLWKI9/t8jQmtOQVBa/wVkuuAhT2dFbl99S53gy8G54N7LC+n4YEyhvzHl7SM7Un7hmNwWz++yN57ivud22XPfRGAJpEUkCrYV/HifVP09QMP7KIDQYr3kezUbFSa9g4wA1KfMtq0EQHPnMOwQDvmzsF3Mss8anGX7WNUNWFpp2SbwH3yWgQAa9vZzbI3auXpQn72jsRiaC3fk2C8+xeCaNa3I9v1aM146PFnrLx6JDTEt/BB2t5Lc0ICtTeM8qAeNWoRxg5K0rWUDuyb2UBhzY3W1MaFIiO6yx2lLUW0C2t0TsV3MQrBhYYrRP66U9BU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(1800799024)(366016)(10070799003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Mp/YrpbpSUtKAbjwoy/Ax0o+Pj3/aaTkcwOIhuHkuipI2b97Z/hDo6nNJG?=
 =?iso-8859-1?Q?GBHyC75nLeienkWizG89i/T9fJH1RF/3O/QczD6B3Q/5WKEC56hWU0Fmux?=
 =?iso-8859-1?Q?OOtGUYRXEE7zVdXlPbzgaFlAu7OeVxcesZAUP5HJ0fe4gKaTwYxL7Z0FTN?=
 =?iso-8859-1?Q?2R9V7wHKlQ9OcKozPiofagG+4FQNd6pBvaIg1KiTD5V/jg3XQQJNqZRznh?=
 =?iso-8859-1?Q?8OzHRbhYIPehFomg5NQSGDuNpJS9NMERX/4J0EmzZHrxzcIbmEP0IX3RFa?=
 =?iso-8859-1?Q?iSe6fJ3yja03RBfRXCYmgglqZ87D+cLR3/NlhHHAQkND0VIARCBq9sX/3L?=
 =?iso-8859-1?Q?+NmAaMCjWzrqy7nkJ8DnvOclNTP9q5cZs+GJC9D/HP2KdtEKOZKKkxXSEt?=
 =?iso-8859-1?Q?RNUsRKEreN65MKgVm9mSvVITMwADBH47W7dDASF5A1XWWCtgGVXVzIbjtq?=
 =?iso-8859-1?Q?YKHe/LzkCZzmRmSrInZFinz+Tnc25SlsvqeHz09euV5/GFiJzRvyANCU/M?=
 =?iso-8859-1?Q?9ri2W6UVfpuOkrGqH8ID3wBLyD/bio7oDCXiUd2JQ3ESK+jJE6zXhbD1JE?=
 =?iso-8859-1?Q?FFvIQNkvSvErHcIDsSU85ez7ykuYlpyZxwJWd+3XedN8ij4mB6aKDpkNTp?=
 =?iso-8859-1?Q?O5CIA9UvohgTYODWjU5v7yb2yrLJmwt7rR1Re+Wgu2jXtbFg7yc6twwLVs?=
 =?iso-8859-1?Q?xf2o1sSHq/99H8l7bQKRw8cgwxGWpeuU0R00ZykNCWj7xZ9Hd8aGEKMfzR?=
 =?iso-8859-1?Q?Xj6Nn97OakIBFc4USNlzrqSdQsIZY5b/dY86C7F0/3yv5GvVuIE+MSrzOX?=
 =?iso-8859-1?Q?3vBVXlEpIAWCZEoeRyyPV8zGXLxW/3Phgjb75uZBqsQKVZQy+G5F2Qb7jh?=
 =?iso-8859-1?Q?RGrMYnANFPTWmNC5dfwiRqYjtdjVgBUM5y7754M7yoSv0H5vJCR13qB6iS?=
 =?iso-8859-1?Q?AaFO7Xfb9Tc0N4OR+euXEoPOBiO91K3qSircJadocpx6tlpQ4407IupYcU?=
 =?iso-8859-1?Q?og3yxNRWiS2vT1Re9DBoH1vyRy0hzBmFvPX2yrLK8KD5QewofO9ueCe/70?=
 =?iso-8859-1?Q?09VgIFzBv0QIQJGdnAJooBt4BhdA9Z80EYc5NvTIWMfl9bCuC4edXlWyZF?=
 =?iso-8859-1?Q?/Ok3SpDJMZ0fQ0Ch4z8gWqRpB0bTSXQpL9JkWuBM2N3PVAlHL235Qx6nEM?=
 =?iso-8859-1?Q?yon2gkfob53hPYXpQ8lALO7p/+P3n6LmZ2BU+r/1RjDguyAA4l/30PLHqO?=
 =?iso-8859-1?Q?HUnbY34/ZAT7wBC9lQyVlBc8SPkyuNctpQH53NcOWtxfCTSYlO9E4VYe5S?=
 =?iso-8859-1?Q?MIqHiR1YzIsKe5+HiXuL8gRnyePEhQArPtfwVtpZcvAaj5/tZc+yf8tTl0?=
 =?iso-8859-1?Q?FCzVwSG7BY8OH6r6d3lePNPVlznBWJ9cc8kuo2Zrp6YwmQLs42cLM5EPMX?=
 =?iso-8859-1?Q?tY2io9CmI6HUZYGnejUa/Z/VUgaCUm4YxrZPkPeyYTQoskwYHfnJcv6SZR?=
 =?iso-8859-1?Q?vyUdWn5X9R2FcZ2wjQPjt+MxpcQM+46stKgJ8onbKGUik/ffx8ejKqXLke?=
 =?iso-8859-1?Q?Ewaxlb02W0z+oqSRetr7ETVQZcS66GuN8KCqhbp/HTqf6cLflAhlyi5PG0?=
 =?iso-8859-1?Q?7dpjRClDUXQ47tMtJVxm1J6W3aAK0g2gAPow6ae2IW4xoEkZ2F3XAlxaua?=
 =?iso-8859-1?Q?bj6l+zKobBJWA6nc+s4amrIWyeHsObafgR0uROEKkVd+xhggpikqRggL/e?=
 =?iso-8859-1?Q?okFzL147PlBZPYTVHs4mSoUNwyE1OsDzpcKbmFcIy2Q8oJCqqO4F6S9Tsj?=
 =?iso-8859-1?Q?eTkB+yWEtbBzwn8tpkAt1UQde8DyJUyWvUI4BgVBLh5jXjoMpTDG/grMmh?=
 =?iso-8859-1?Q?Gf?=
x-ms-exchange-antispam-messagedata-1: MlEk5ddCgQ2Ziw==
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
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 33472801-394a-455f-6ace-08df5b8d5746
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 15:57:52.1803
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mMPsPSeO1a5mISS3hNSJ50vtSGExT0d1JzYJrXcfJEG3wm4/XehAeuouX47zooIvtQ8i7NIle+gtc4mQvqEHLwRl6Vi9Tt68vQE3c0fKTFw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4P189MB2014

> Subject: Re: [PATCH net] tipc: drop tunnel messages received on the broad=
cast link=0A=
>=0A=
> On Wed, Dec 16, 2026 at 01:03:56PM +0000, Tung Quang Nguyen wrote:=0A=
>=0A=
> > > This isn't about tampering. It's a remote DoS: one packet and the\=0A=
> > > receiving CPU spins on bclock in softirq forever.=0A=
> >=0A=
> > It is a tempering. As you wrote: "A peer can reach this with a single c=
rafted broadcast-link\=0A=
> > TUNNEL_PROTOCOL/FAILOVER packet wrapping a BCAST_PROTOCOL message."\=0A=
> > The correctly-configured TIPC node never sends that  message.=0A=
>=0A=
> This has nothing to do with how anyone's TIPC nodes are configured. On a\=
=0A=
> machine with tipc loaded, an unprivileged user can create a user\=0A=
> namespace with two network namespaces, set up a TIPC node in each over\=
=0A=
> veth, and send this packet from one to the other. The CPU that gets it\=
=0A=
> spins in softirq forever. That's a local DoS by any user.=0A=
=0A=
That unprivileged user is the problem as TIPC requires a secure, closed net=
work=0A=
interconnecting nodes within a  cluster.=0A=
I have been working on a patch that prohibits unprivileged users from enabl=
ing the bearer.=0A=
TIPC stack cannot accept tampered messages from those users as no check can=
 be=0A=
reliable.=0A=
=0A=
>=0A=
> > > Which earlier stage do you mean? The check is in tipc_bcast_rcv(), ri=
ght\=0A=
> > > before the broadcast lock is taken.=0A=
> >=0A=
> > I mean during TIPC decryption.=0A=
>=0A=
> Decryption tells you who sent the packet. It doesn't check what's\=0A=
> inside it.=0A=
>=0A=
> > > It's one compare on msg_user(), which tipc_bcast_rcv() reads again ri=
ght\=0A=
> > > after. We already drop bad packets from peers in the broadcast code, =
see\=0A=
> > > 2b66974a1b61 ("tipc: fix out-of-bounds read in broadcast Gap ACK bloc=
ks").=0A=
> >=0A=
> > That was also the same case. But at that time, it was the follow-up of =
commit\=0A=
> > 9aa422ad3266 ("tipc: improve size validations for received domain recor=
ds"),\=0A=
> > I did not question how it was reproduced.=0A=
>=0A=
> That commit is Jon's fix for CVE-2022-0435, a stack overflow from a\=0A=
> crafted domain record sent by a peer. It's the same situation as this\=0A=
> one, and it was fixed in the receive path too.=0A=
=0A=
Jon did not understand how that could happen and did not ask for reproducti=
on.=0A=
=0A=
>=0A=
> > > That doesn't help here. A node that has the key can still send the\=
=0A=
> > > packet and hang its peers.=0A=
> >=0A=
> > It is expected to help here. If not, something in TIPC encryption must =
be fixed.=0A=
>=0A=
> It can't help in the case above. Both nodes belong to the same user, who\=
=0A=
> can set the key on both. More generally, a node that has the key can\=0A=
> send this packet and it decrypts just fine. Encryption can't tell a\=0A=
> valid message from a crafted one, that's up to the receive path.=0A=
>=0A=
> "=
