Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426247;
	b=htwoVvxSgKZyZWKSM2eYr+Bjgy7GtQ/sfOl9jbGqhbt5rMJWJ0O8NAkOkof1eOhZnQj5
	 8f/WOiVZeAtkJSTsuQC3Ln49kNC8xXFiQe/MI5tIkVuYj5a7s1jksuICvOTP9Aw7uc2GG
	 B3rmvGG56feTV1F1IEoqi4RAIgNFYURImQoshBHT9rGVXFcnBcyoHqhV74fpTR/h8wyQw
	 WeGYo4E2CaK84IkXYTIjQHvY6qFzvWOpPuYAC41e4knQNsDRYo5jnVX70orGpaLgcn6Om
	 a1814OaSeIbXgQKglban1cRsTiOtq15IHKMlniYF4tUs03hWVKzawAUu4/58/eYCSig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426247;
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
	bh=3Q/TPkt3QmW0KyomwTBBoVGyam6LIYjkLSW4BHlx4r0=;
	b=pONdYzl5ayzhVFaYSFGDuF/XnOo2yWTlIKdQGxV5EpVspmRaRv11Q/FnS2qS3t8o5qwn
	 +v1Rjm6zSmR+eraZg/0wugGgBdGt5X6fL25huS5oIDZXwJ6jhCQ83o4sbL/a5njMLLsSs
	 KryBjNfaQp6uF0qDshMQVZ5Rj8T1gQLYq+7Fb32LpYiHqxdZrjQ3OgLCANVbuND2pcfLq
	 JARFJ2qPs46kfbtIFMZKecPg6Mif7zEjTlyBPdeVYAvX5FVTrEFl6Cu23G5B+RkYKcUKE
	 bl2QzuhYmN/Knl3jmDZZ6pQOk90ZgeslGEZUgcW7oyAIBNxTHyaLvgtdxZLM0K0AWNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=VmHTS2hE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.28
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011028.outbound.protection.outlook.com [40.107.130.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4FC606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=VmHTS2hE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H2MGUV0ptc90PH1jKG0YwCxng0Gnt86Khg8wmNE+wBBDWYgYaNKLpVjYZf3ExwLhA5oEv+5UXRZ9zINrYJR6TU3qyb0zUO3VKqqbIZQK7uYHcwiD+ycZ+1wehi5LuiCcKJ6JmGvIjvOCqma/BqTkoGeB6R3wjPv0/H/S1JukxIJqa699n9Zp/CGF8HwPs79QRSVwqJ3mYA+sUWROvkgZ8ZCEpEXd6SXVNJQRGrhxAhBgnpgHui4SsbkJT+T0I+hfJW+4Pb2t79CbOtesnlR+YDjFjCvsJtuMHYG0wdFPxBVUYqGWBiVq0/Hj7wbagPRNPtJYnBDmRtu9GsRE0mXmFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Q/TPkt3QmW0KyomwTBBoVGyam6LIYjkLSW4BHlx4r0=;
 b=jOs7VAi8EIQmfqr8OwhYqzt6a6JuZpfQsn531zl3DpoLUBke75nZ+Vrp0ZxavZiZAn3I5RCyua/ged6cJUROarrCjkklnr7TRisuwtLP/r0k0kB2KDHiR/NJtLiBre8kdNYdN19HP7ayGR8ZGyy3BuvBnQWEXU67TViXDl/zOvDyBjaaVTAA1dOgIu2PmHvZTzuRvbQh6o+BKjcYAGt/Zd+f8uVMgz2XH+Mhd3zaMWRs/YMj9smAeT/i1U9XTmpR1t7DH9U3ALXvG9mKrJFaBqRTF/YrAo77u+hgrcq/Jvg9S8I8PBUoeffEnyM3vKlr/PDxvcRfULmla/i2tqTZ4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3Q/TPkt3QmW0KyomwTBBoVGyam6LIYjkLSW4BHlx4r0=;
 b=VmHTS2hENJle07PAJaBhGcg9x08dhGlLKGZkI+30Lb+V9pFUmBAIxkb9YGXomEcy1Bs/euK7MlkEMIqmJqPxkRvKgiovre3g+y3fYurOnUXBMWFa2xlxtwBntI50eC0XRjmtFmTY+f8bbu2LIVeHJFEN/JqZGQ0qZuVTsn0H9dLs5ylSpJx7JugNAQEqtZe28U52/0vIeBSa81KHy2VLxfushzLwRhmX0PmsJueYm16gmz9t7qd2UwKRCd1KgH/Nw6NVsRHjyEqLu7/EqBUhTC9ffmuTuuwzSVA/no6nm5rtce8sW2X+TDpA//uY8Pnb97bIcfHUn7WqpfQMq1xhTQ==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 GV1P189MB2132.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 13:03:56 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 13:03:56 +0000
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
Thread-Index: AQHdjLbcPxk7o1tV80uDmXaOt1Sqmrde+j42gACeugCAAAJM2A==
Date: Wed, 16 Dec 2026 13:03:56 +0000
Message-ID:
 <DU0P189MB23694A34996A9E97C3336060C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261215170802.852106-1-sashal@kernel.org>
 <DU0P189MB2369CC3C713C6AB0C8CB7DD5C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
 <20261216123014.2891644-1-sashal@kernel.org>
In-Reply-To: <20261216123014.2891644-1-sashal@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|GV1P189MB2132:EE_
x-ms-publictraffictype: Email
client-request-id: 11f3bad9-5df9-4be7-877c-8be4cecb7310
request-id: fed6505c-0043-4914-3b60-08df5b750b1d
x-ms-office365-filtering-correlation-id: fed6505c-0043-4914-3b60-08df5b750b1d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|10070799003|11063799006|56012099006|4143699003|261009223027099003|3023799007|38070700021|22082099003|18002099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 pxLHz38PTl70yhuQOvequ/C1xZx/edsUgzXYBKWG7mvf/Ru++QGZSAmyYT+zWwFiw+YtuaQPG9gf3gnvJnW1eIbDynd2TxTL+xdH+qfkhUyh2pAO8joSwemJ8ba8FT7EojtUEBK8OkPh72ngsA8tUywrQ74ffGBWSi6We8sBgyjxam+ZY60YNPlbNBAAWS6A8FrtuRBppbw+rC8lx0VlGiVZgPLaYpeoRppIPvzfDnpRETF9Gm+DnOz0AlAxpw8wCkkw4PbUZt28cMK5bAQ+7rh2p8JOyXh2ZPrmZWAJ9/kX1gZO59D3m8OBwToW5QbCUEgnNto+u9f4QUUnI2g5uxvcAqaZimt4dBma3hgkUreFZiR6pJ3BPKs+3HZFDTVeM+3Y/CeuGvCGH4EEKWDAeUcXIoGSnh6TL5OiVWBpnH1bKXLUInF31fYB7E/ypMGJ5lpOlVoyCRXxU6J46VBqfGMTLTquVA6GzOMo+fY10RN58PVUQgjicc7w17d3sPWNIk4V/HwMYdNjA9tEqXX+l0HNhNbA3teFlEcsOcfRXj7ZbolwZb8e/s1ec8Veg2hFSPLo2mOxiX29foW4Qngu7P6cs32q1XpcCVZTdf8zuC8Hileac8KrHTvOaHyy8uMIGWHVHJ/60GSwmq+ZUZ7qcu+GKFFdNMuwB+fqHCHm8UI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(10070799003)(11063799006)(56012099006)(4143699003)(261009223027099003)(3023799007)(38070700021)(22082099003)(18002099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?+rQi1e2Y/8BZem4nXq6DjVGDX/QPJ78B2tcxHb8YEUDOdkA/iYDDpL4SXa?=
 =?iso-8859-1?Q?lfbIpWUT43KI8cR9l/uPyq8ZZFLYbuOIYAvGr9GHOWEUqF+y9cO7C2QMmN?=
 =?iso-8859-1?Q?CFRhkWQeOfDyohprUDU7eThY4jCzJ+HEFxJzwbIWTCmYofY4C+ycWYkCuj?=
 =?iso-8859-1?Q?IVaHGUXQux1xZ5EBYbqkA96tOiODHUCInEr8UQtzOeLJl4IyS22QlEgWEq?=
 =?iso-8859-1?Q?sOpXcwWibACPSP0tsbP8CtGjsX+E/GwUbYWt/BPGXHENP5h/C5fVf6F0pg?=
 =?iso-8859-1?Q?rdTDjv9OfGXK5K7hauA30KRuagYZe6z3YJ2tAV1FL2CxTc5Xt9TpfSLg9s?=
 =?iso-8859-1?Q?UBnvXOvpwJAv/IW5Sd1d6vVNjUX0NalyPDMCWQcTBnAXxjNUzmstPtaabi?=
 =?iso-8859-1?Q?Y3saDnrWIQk6nh3QBrRzxzdUbPne2eKkL2DkYD5aMB8aJyeN+ol85CotNk?=
 =?iso-8859-1?Q?MyD3nYZJKk0n+eAAiyTujP64dOXSV/B+Ehkd46hXPM66sjtpJy4sj2DsMw?=
 =?iso-8859-1?Q?uaV8ggjgWUBTeEWmyqqL14Npj534UO5DyKXWBujB2uk+GsKTaOGJDx3I6m?=
 =?iso-8859-1?Q?wdfkqFBP0nlZxvwBIjsDuQ7sBGpbkoOVyF+clCIvh+UmoRXKZ+wHH1oKDO?=
 =?iso-8859-1?Q?4e8PEcpqJHoHHoaHSWysEEKDmWywO4R/V5o3lEN4xRIzMvdMDOnivDw5ST?=
 =?iso-8859-1?Q?iUmpJKa8cJClbfVWhYlqb1cgQ6AfEexN8t7+wS6ACpwaidux09WRiNDDKJ?=
 =?iso-8859-1?Q?NzHmSt93XzbTu9Kx3bRK0nq9KQGL26BzCVogLi+JMIP2FIUK/D64zqXwdL?=
 =?iso-8859-1?Q?N9Q/si1XVvN5abV+00U6dn2Rqugt/KcOCpr329JwC+A0tNWNYXfuFgw8oh?=
 =?iso-8859-1?Q?yZN40GGibqna/opJUhb7oQ7E+dWE4G7F/G2csYzLczu+yxt5KeSPEaGeC4?=
 =?iso-8859-1?Q?Rwql+hOpIV456oc1BrzgSIGDsKv7ZXE/dFl6OlcohtZSuawb3/aj48cILt?=
 =?iso-8859-1?Q?CDgxC6SXA56h+qgcd05sJJDw4MtVCW6WL2jjpSxe3HxdtL5wSOu/L5BkzD?=
 =?iso-8859-1?Q?P7qhhcJV0I/MdZPL7M59w1Yo+WyoG2AsPQdwxNAiLrLDDNxxP84HFiOFoW?=
 =?iso-8859-1?Q?WvXFf46l0CTySeuOxjKcgJUvPr6mrjuHnqeqk+fgwwd5ZFljD+3gYwDM9R?=
 =?iso-8859-1?Q?Cc4XfgshFyQvEg3ywDwLaLTSYx4IGIH2OZdtnAJ+YRaGVAk3ciPHmQsDLy?=
 =?iso-8859-1?Q?iHdZNPsdfcN68dIGY3/7FdSSVcombtdtC8F+zQ8j6hhWwcBfu+onu7Is9l?=
 =?iso-8859-1?Q?phsSibFKj7RFrUay4C6HidR/WtrOFTfEwEkP+LpIplKBlxXn8vLOE2c8KK?=
 =?iso-8859-1?Q?ZgfK5cEA5b/KxqpqSwL2fAhmA0FnDMrDMejuKJpdGogigLlgABth+CidUu?=
 =?iso-8859-1?Q?/suO2CeDb6GU92tG+YnpzsVD7g3QCfigGh14tG3uy0y7bCmx3PvMfzEDz1?=
 =?iso-8859-1?Q?KxwUw2fMgjqW07B0AjDbvK0S5TQ39hJ9cjXk4FJr2SKETqQqTT+h9WBnhM?=
 =?iso-8859-1?Q?R5Sjp+Wa/Nf3JFsY7W/VMLoG0t6tQzoitnLi4avJBUDYaCvaNfS1wNILGV?=
 =?iso-8859-1?Q?FDv2gJjfYyhz5Z2NaiDDvKzunYsN0uWdmmSdZSK0zkoXyQjpBGh9X6UreW?=
 =?iso-8859-1?Q?i5Z12pRx9eAGY4ugBiGXO/4NYZfotWAEglTVMe1uuM/l5Ztb7QOEYHEtUR?=
 =?iso-8859-1?Q?11min2+QmOMatlJedAHxROcehrAqGEabsQ8IDTmBH7BD8jbl+cQw+wFSf7?=
 =?iso-8859-1?Q?lSctIiqvGUT8kGMimgWlXXhSvtHZ7tCyE+RD9ahthYU5Wr+D2fUrnCHEV0?=
 =?iso-8859-1?Q?jY?=
x-ms-exchange-antispam-messagedata-1: TVFGBW8xOGzWmg==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: fed6505c-0043-4914-3b60-08df5b750b1d
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:03:56.5511
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CF10FnXfmoEOvO140XNDCCkVlBSC6H3PHfA6yPR5d8Nak7rOsl0RXI1iUQTs1xBPR9GHq46RDReZFWgojgCBsIuaNG5foCpT4nfefgMuofE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2132

> Subject: Re: [PATCH net] tipc: drop tunnel messages received on the broad=
cast link=0A=
>=0A=
> On Wed, Dec 16, 2026 at 03:19:44AM +0000, Tung Quang Nguyen wrote:=0A=
> > Man-in-the-middle (MITM) tampering and crafted messages must be rejecte=
d at=0A=
> > an earlier stage, not here.=0A=
>=0A=
> This isn't about tampering. It's a remote DoS: one packet and the=0A=
> receiving CPU spins on bclock in softirq forever.=0A=
=0A=
It is a tempering. As you wrote: "A peer can reach this with a single craft=
ed broadcast-link=0A=
TUNNEL_PROTOCOL/FAILOVER packet wrapping a BCAST_PROTOCOL message."=0A=
The correctly-configured TIPC node never sends that  message.=0A=
=0A=
>=0A=
> No man in the middle is needed. tipc_node_bc_rcv() looks the node up by=
=0A=
> the prevnode field of the header, so any node in the cluster can send=0A=
> this.=0A=
>=0A=
> Which earlier stage do you mean? The check is in tipc_bcast_rcv(), right=
=0A=
> before the broadcast lock is taken.=0A=
>=0A=
=0A=
I mean during TIPC decryption.=0A=
=0A=
> > Furthermore, detecting other types of crafted messages would require=0A=
> > additional checks, which could negatively impact TIPC performance.=0A=
>=0A=
> It's one compare on msg_user(), which tipc_bcast_rcv() reads again right=
=0A=
> after. We already drop bad packets from peers in the broadcast code, see=
=0A=
> 2b66974a1b61 ("tipc: fix out-of-bounds read in broadcast Gap ACK blocks")=
.=0A=
>=0A=
=0A=
That was also the same case. But at that time, it was the follow-up of comm=
it=0A=
9aa422ad3266 ("tipc: improve size validations for received domain records")=
,=0A=
I did not question how it was reproduced.=0A=
=0A=
> > The solution is to use IPsec or TIPC's encryption feature, as described=
 here:=0A=
> > https://datatracker.ietf.org/doc/html/draft-maloy-tipc-01.txt#section-6=
=0A=
>=0A=
> That doesn't help here. A node that has the key can still send the=0A=
> packet and hang its peers.=0A=
=0A=
It is expected to help here. If not, something in TIPC encryption must be f=
ixed.=0A=
