Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798429584;
	b=xQjQpdh94H5XW8IxIQHPwIzEx1oP3zbkCPpD4Zgk3GOgzg//DrvhZyMuyxh/5w6T6Jk9
	 P7rNcujgJjp4wRadQgteDuwOvqa4BV+7Q7phh28NkOvGSlXB07qZZNgi5LRTsIkTqW6XA
	 gOYekj0OjuOc/jNapAk/5jYvEAq/Zdr7Y5fUJnQ/Ym/9xVqtxuotPeiXOHp4M0gLr2wNK
	 VDVWoAYjACLbnmR3ItwEv03SuAz/33Fc9GCSELIckhMxNVyzAA9/kX0dZ4AuRdz7CfT5I
	 E+pa/coEO/CdBgjO2KxbkYF3Kv7n0yPvpeGKhS1cIZWf967K7UZKCw95fXlU9hLWjAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429584;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=7magkzWWSBHlRWuQh6+KinvBkqECVJKdr58PhT47lqI=;
	b=mJngjB56MtayJ5KVZxpxQCdJAD2CnrJgGIBedbrVwoZ09EDMLEiNNl3VeZVEfjAhjmaT
	 cApdxfHZD3e2pzUqcnaxURHI8F5toDcaDVC1YPMBB+DHGH+pnYuAPcbT9ERXs0BtRQS1i
	 V6rUN3f8+iLUaIp9eNJqZ+0g/LgzsZX7zg/dCXox6eH+nd/t0IWoXmWRppnQtMSWzqXfM
	 GlTJM7SXdCFCm6yFP8gf0Ehjb4Iwh1LdoWCQXRuFV1PPj+6YxcADQ8RDp3BWMPAXYy5Fn
	 1FVLC7WNnHuX0nlXRdDXp0M9NuqY0PuZnT2I5TK9CjkS8civfYzbUaTcuW9kiL9cdVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=be2rgBcf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.36
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010036.outbound.protection.outlook.com [52.101.69.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51184606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 03:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51184606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=be2rgBcf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fs/NlqNsv4PxVP2S0E5vlYW/jpnJtZFcrnQGfNL+orZSZhzU1FfmnsB9Uw7I8vLwhNzqVAFt6Mp65foYJF6cnKFZH7YONuaXWjlND11d/1WhA///+BZ2mQepMIcrlZdbhAWw6D5mAdbJZ0Sli8xXjOBrElFkl7MG0pzfXPz0NmKeXE0IT0hEwPDzhTqpq0HyE1ghhqh1a/g/1GN6UH3x6etJo54MWHDxBLqitD/2BmHSZmOzJFcQTASDYTRyHosh6sFttUzuXEuxGtCVxadJYZL9H85o8j3Y7v5RPaq0H3UE3TZeojo/CJwpITc7kUctX16lc2zcZhtV3yW5SUwuXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7magkzWWSBHlRWuQh6+KinvBkqECVJKdr58PhT47lqI=;
 b=Xb6x30RfRFi7Y4hJfr79YR8oi1xqS8vALw7P0lGntKuJQpR/BEB62jFQyQJkQvKnu3ESlj4+T2ZLXO/4cN46qwprvYC7Cm93LVFlpt3+GxIbMuU0+YXP7ZY+l52eEfL1m3PJj3vjk6PHUea/dqu/AOyR3zv6QHT2qenqkkVMQ/689H+yfUIlVXqjyNOEsfYjGeUY820cy9RIgsZE3e5H3azWSsJcSHotOUg2X3Rp5U08+O6QD3G46gg+ykIGahCvo6WouRVqgehnjBQAyiM+XZ96XVCmbTmFAOl9Vg6A13t3fBxcqUIH/o9A+WGaRDVGzlc6rU/n/GYWhNDvGhndZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7magkzWWSBHlRWuQh6+KinvBkqECVJKdr58PhT47lqI=;
 b=be2rgBcfvXV0joHzrhJ/lDeS5Aum+XX8qU7XowmDbfQ09SReJ/Fz8xOh0xvDqtwFPiIb2l2xYDzZk++Bf2zcfuOqgxXLExDTP2/lRH7TifTSzVK5W+R6rO0cX4J51NWlfgXVetr2WecFTM5VAh+//apt23UHEAn076qgzJPokwZXD9HbCe5TQwf1Fx35swMMyIJnomi+KmrA4BgWkabl33QH+dKrwiIFVtCgFaxM2oCvyh4L/Ca7uxe2Y0Ix+jMvmYn8rvkjh+Wz4jy4EjY0QRfx2MJMTBifDb+KRYzfhwkHYgvh31HrsQPb9mg8EQ8eAvfPOq+oMeQeKGHLJPqBDQ==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 GV2P189MB2861.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 28 Dec 2026
 03:46:18 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 03:46:17 +0000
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
Subject: Re: [PATCH net v2] tipc: reject message whose source address is local
 node's address in tipc_rcv()
Thread-Topic: [PATCH net v2] tipc: reject message whose source address is
 local node's address in tipc_rcv()
Thread-Index: AQHdk4FYfLqyhlzyXkauTUWKe+/auLdtdOSAgARQFEs=
Date: Mon, 28 Dec 2026 03:46:17 +0000
Message-ID:
 <DU0P189MB23698BC306BD58C2EAA06413C622A@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261224083237.165750-1-tung.quang.nguyen@est.tech>
 <179818904134.179043.17528316271390632396@kernel.org>
In-Reply-To: <179818904134.179043.17528316271390632396@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|GV2P189MB2861:EE_
x-ms-publictraffictype: Email
client-request-id: ef3df144-2a45-4165-9afc-128e12386fd7
request-id: b7359ab0-a359-4426-f579-08df64952128
x-ms-office365-filtering-correlation-id: b7359ab0-a359-4426-f579-08df64952128
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|4022899009|1800799024|23010399003|366016|376014|261223233116899003|7416014|22082099003|18002099003|38070700021|261102123227099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|261021135927099003|261021121427099003|261021123027099003|261009223027099003|11063799006|4143699003|56012099006|3023799007;
x-microsoft-antispam-message-info:
 +O7Ca4ZtUngHMUzDuK07h9xV2ojO4yRjWOO3LexgO5YGfv4aKEO/QMYM7mcoGetk5IzGCtv1Wnn20PK5PpCJ1iStSikYgfJufzAjn9h3dlJvL8bmgR8UhVpXAgClnLrVIU8amdG4DE/1SA+PuTtTm4bizxDnZHb21mgOXMjrmwdCilKQnbLii8SgOxuTIu0T4asGKUBS5t/cXx5I0L6iGl5pqedUmWtk472cbUlFfQzRFkRmcmCdI5yIr0eA7cgk8Uv4vwtKnr5zEHDI/NSyB0C8Yrlt5F09ESo7rMz1fOAtgtdX0oA/CLumUmwDu6B2gnrIDm00Hd21kGgB9sCIRBSfYeTT21qj4kMyuI2dPb1ATeih6352TC0U5CWLKa81u2tHhjguYtVnqwQsEm7nzxd/bUbfV4tNcatTxG4tK4b0CX5SXZ4eUmQVh5BBTAl+JehduDAWxf289X6vItIfT6enHQKSC1yR1chXvE/T3gCvGrv1vz4GY5db8jlza0IWh8xf5QX/x7egk9YKJjmSZ+AENwTCmlPCzWpdAxLvaNQ8Sn6WqincCdR7eN5+xLIY2J2iqNQCJNjIRvnOLd0Od9nfF5EGK7dPpvuujXrFKaaNF8SQt3iGhxjXesC8PGm/LN53PKe/f/NqkoIn6XZieSiQu1bXSUOHSc7YfJnq2ro=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(4022899009)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(7416014)(22082099003)(18002099003)(38070700021)(261102123227099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021135927099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?SjuikP1qgxFs7cHJpl5TBMMLclVfFCxEKvYC2htvObcwiyiGBx1/slnx?=
 =?Windows-1252?Q?uo8cmyYd9HxwCDpb2B5MvL6+En6B42051/HbxS8bXVo0CDqeXKsTOFjQ?=
 =?Windows-1252?Q?xcHSdFE0HELXMbpb/ystv/blffCqk84OgKASx2iuuGMWVc2Hh27mo2ff?=
 =?Windows-1252?Q?3cd3xPsCVGmdPvl5+7yglLh7VUcLsAScPNEIMcytPyvBTwzkkWs9xS0U?=
 =?Windows-1252?Q?Xby6MLdxE2EElxKa3ryWvmZ8T+J+8lLAfeJb9YHmS5gnlrAOmTbFfBDQ?=
 =?Windows-1252?Q?MdFzu5YitXL3g8pnEKS6W1zvjjQfOjztTTnJQoXU75CpDDw21SAdzw3y?=
 =?Windows-1252?Q?aSNyi7j+UAJeCf9xqc+p9tzJrAAJ5zuT1Yc1BKWARdWBFrUe+9i6ewM5?=
 =?Windows-1252?Q?FvwRQNV15CVqztOKx3nNwEpeK3Y6CbKw3p1Lkty5apudqYEeOjFfpYO0?=
 =?Windows-1252?Q?AefED+EdfuzPOXetzDCZFHHSnYMH9eqB4xv00J6buPFAMxQnZc3T5zPy?=
 =?Windows-1252?Q?6xEZG8cXlHFa1TWpWLZl7b1iqwsyVnsw/hQcNdFcJdUxcqU4x3g4SSVG?=
 =?Windows-1252?Q?XUyudrTZOt8geXtRCRven4VBM+eVBe1QOqNOyAVb3ExWs8iFugzWakHD?=
 =?Windows-1252?Q?QrFv+H027TbS1qDpoW93BSN+5JZfGlDamcELZunMGqv8yWsWTEnIkN1y?=
 =?Windows-1252?Q?nhpi2KYbwmqn4BJk9BuQE2NFqsg7kqtkk978QE7RSfqs+3BiW8+XlXMF?=
 =?Windows-1252?Q?cZjkILx/kyLXBDrLNanhZdaeeuAB3C2Gt4WrppaDgLLut/ro8GbXUbYF?=
 =?Windows-1252?Q?GQ+MfesDzNAGylyxrEejgV73HJeKpZGdoHbSHD/9oHifDoiq78Rkqno2?=
 =?Windows-1252?Q?HRWByV48OxV+ALkJCvzXuxnhmpIubbAXTuILOlfX9hjSpsF0NSUGmJGN?=
 =?Windows-1252?Q?E2mhKNL8LuyPmU5ymUuFaiTkVims2eLY17iGI8S9mVWVZSMHgDGRGY/F?=
 =?Windows-1252?Q?PkM+T+lYkc+4ciq8iv2/cfi3fgje6MZdrR0Qb8CeDQZ225IX8rWU+z/E?=
 =?Windows-1252?Q?tSlfhF0nUkzWi/faBJXiaYz8N9FMPemzdtStqu8VPXGITINsHDgKV4t6?=
 =?Windows-1252?Q?7j0gJDu8xOlOxQCUw0PgQL2QIGHXHuKYMtGM/uzBAPYo5vZiuvPE5iha?=
 =?Windows-1252?Q?btZ4/sz81RlbIrW7L5cFRTx+rmaOilLu+j6AtpO4lDv7MCKmJPrklPtH?=
 =?Windows-1252?Q?09u+8PquVu/igO+FCaB0YPqrQ0hM9TghTmVD0tSISg9Ef7rlcak1crZN?=
 =?Windows-1252?Q?itGhKVrJbjLK3MVm+4eAJSAyebJHL0DB734jCiPLjN6U1IphKUlK1T2W?=
 =?Windows-1252?Q?BaxxnsQF/ZSeb9bNUW3z3POChsrXlXG42juFJvjQ/Eio1S3kUyb1QcRC?=
 =?Windows-1252?Q?OaeSFzo4b8sLc8qeCv9M/1SDQDunxVNbTEI9SWGONvgTGDb78BZ7gTOx?=
 =?Windows-1252?Q?I9m9YMWBzPWJ4tBdKGYkVN+Opfoevr6AcLkHjzbCQmoCiyvVFuQNBaDP?=
 =?Windows-1252?Q?8V+QnR5o/IJ+1YhPxZ0a32N3dU9queVRquHtd+P5otiihpx/5PZIf3he?=
 =?Windows-1252?Q?xnu9FfCF5BGyv/gfL9UPCTIBiOsC1E37aaE4WlALXGQK+kNzMEQl20OY?=
 =?Windows-1252?Q?T7g4YKDaq/z7O8V8EtLWdV+oSrHrSEvju1Ekww0urvf3Ss5V4TVIqiBm?=
 =?Windows-1252?Q?3nLps3X219Jn2obhFQW07kTOyV/hg+qIPdwJcvIaz5XAWzmlJV2MHc/O?=
 =?Windows-1252?Q?aHFwioqePfdZJ3zQ2SDpN2L5SDPXXIh1eBuoOnmAY4UCFXli4efiGB/U?=
 =?Windows-1252?Q?3K5OBTSn64duWw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b7359ab0-a359-4426-f579-08df64952128
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 03:46:17.8593
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DP/SFfhgqyuSV7EMZQDVrgl8vGqIKmS6XQGHQXI6V8gC8gQrAiPqeD/ZRTTnQ3aUBHJ71npzEsi+Mh2wCUQxdnTDmXbGY1ShNLMv1fhwlgE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P189MB2861

> Subject: Re: [PATCH net v2] tipc: reject message whose source address is =
local node's address in tipc_rcv()=0A=
>=0A=
> Thank you for your contribution! Sashiko AI review found 4 potential=0A=
> issue(s) to consider.=0A=
>=0A=
> Critical: 0 =B7 High: 1 (1) =B7 Medium: 2 =B7 Low: 1=0A=
>=0A=
> If you believe none of the issues are legitimate, please reply to each=0A=
> issue of Medium severity or higher and explain why the AI is wrong.=0A=
> If any of them are legitimate and you plan to respin, please let patchwor=
k=0A=
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y=0A=
> (one such reply per series is enough).=0A=
>=0A=
> - [High] The new source checks in tipc_rcv() and tipc_node_bc_rcv()=0A=
>   (net/tipc/node.c) look only at the outer TIPC header, so the use-=85=0A=
> - [Medium] The rerouted-message exemption in tipc_rcv()=0A=
>   (net/tipc/node.c:2155-2158) is too broad.=0A=
> - [Medium] The new check in tipc_rcv() and tipc_node_bc_rcv() compares=0A=
>   msg_orignode() with tn->node_addr once, at arrival.=0A=
> - [Low] The commit message does not match the code in tipc_rcv()=0A=
>   (net/tipc/node.c).=0A=
>=0A=
> Pre-existing issues:=0A=
> - [High] This problem wasn't introduced by this patch, but=0A=
>   tipc_link_input() (net/tipc/link.c) leaks skbs that a remote peer can=
=85=0A=
>=0A=
> --=0A=
>=0A=
> tipc: reject message whose source address is local node's address in tipc=
_rcv()=0A=
>=0A=
> This commit makes tipc_rcv() and tipc_node_bc_rcv() discard messages whos=
e=0A=
> originating node is the local node or zero. The unicast path exempts name=
d=0A=
> data messages that carry a non-zero reroute count. Checking the source of=
=0A=
> inner messages in bundles, fragments and tunnel messages is deferred to=
=0A=
> separate patches.=0A=
>=0A=
> > Reject invalid source addresses in tipc_rcv() and its broadcast=0A=
> > message handler, tipc_node_bc_rcv(), by discarding messages whose=0A=
> > source address belongs to the local node or is zero before they reach=
=0A=
> > the link layer.=0A=
>=0A=
> [Severity: Low]=0A=
> This isn't a bug, but does this paragraph match the code in tipc_rcv() in=
=0A=
> net/tipc/node.c?=0A=
>=0A=
> The code lets one class of these messages through to the link layer:=0A=
>=0A=
>         if (msg_isdata(hdr) && msg_named(hdr) &&=0A=
>             !msg_errcode(hdr) && msg_reroute_cnt(hdr))=0A=
>                 goto dest_check;=0A=
>=0A=
> The exemption is only mentioned in the v2 notes below the --- line, which=
 are=0A=
> not part of the commit.=0A=
>=0A=
> It is needed because tipc_msg_lookup_dest() on a peer can reroute a named=
=0A=
> message back to its origin, leaving orignode unchanged:=0A=
>=0A=
> net/tipc/msg.c:tipc_msg_lookup_dest() {=0A=
>         ...=0A=
>         msg_incr_reroute_cnt(msg);=0A=
>         if (sk.node !=3D self)=0A=
>                 msg_set_prevnode(msg, self);=0A=
>         ...=0A=
> }=0A=
>=0A=
> Could the changelog describe the exemption, the reroute case that require=
s it,=0A=
> and the fact that it relies on header bits set by the sender?=0A=
=0A=
I will add the exemption to the changelog in v2.=0A=
=0A=
>=0A=
> > diff --git a/net/tipc/node.c b/net/tipc/node.c=0A=
> > index d066fd95c2a35..7ab29d211e4f9 100644=0A=
> > --- a/net/tipc/node.c=0A=
> > +++ b/net/tipc/node.c=0A=
> > @@ -1890,6 +1890,14 @@ static void tipc_node_bc_rcv(struct net *net, st=
ruct sk_buff *skb, int bearer_id=0A=
> >       u32 dnode =3D msg_destnode(hdr);=0A=
> >       struct tipc_node *n;=0A=
> >=0A=
> > +     /* Discard messages whose source address belongs to local node=0A=
> > +      * or is zero=0A=
> > +      */=0A=
> > +     if (unlikely(in_own_node(net, msg_orignode(hdr)))) {=0A=
> > +             kfree_skb(skb);=0A=
> > +             return;=0A=
> > +     }=0A=
> > +=0A=
>=0A=
> [ ... ]=0A=
>=0A=
> > @@ -2141,6 +2149,18 @@ void tipc_rcv(struct net *net, struct sk_buff *s=
kb, struct tipc_bearer *b)=0A=
> >                       return tipc_node_bc_rcv(net, skb, bearer_id);=0A=
> >       }=0A=
> >=0A=
> > +     /* Discard messages whose source address belongs to local node=0A=
> > +      * or is zero, and they are not rerouted messages=0A=
> > +      */=0A=
> > +     if (unlikely(in_own_node(net, msg_orignode(hdr)))) {=0A=
>=0A=
> [Severity: High]=0A=
> Can the use-after-free described in the changelog still be reached with o=
ne=0A=
> layer of encapsulation?=0A=
>=0A=
> This check, and the matching one in tipc_node_bc_rcv(), only look at the =
outer=0A=
> header. A peer with an established link could send a MSG_BUNDLER, a=0A=
> MSG_FRAGMENTER train or a TUNNEL_PROTOCOL message with its own valid addr=
ess=0A=
> in the outer header. The inner NAME_DISTRIBUTOR WITHDRAWAL could then car=
ry an=0A=
> orignode equal to the receiver's address, or zero.=0A=
>=0A=
> For a bundle, the inner message is delivered without a source check:=0A=
>=0A=
> tipc_rcv()=0A=
>   tipc_link_rcv()=0A=
>     tipc_link_input()=0A=
>       tipc_msg_extract()=0A=
>       tipc_data_input()=0A=
>         skb_queue_tail(l->namedq, skb);=0A=
>=0A=
> Reassembled fragments in tipc_link_input() and tunnelled messages in=0A=
> tipc_link_tnl_rcv() reach tipc_data_input() in the same way.=0A=
>=0A=
> tipc_named_rcv() in net/tipc/name_distr.c then trusts the inner orignode:=
=0A=
>=0A=
>         node =3D msg_orignode(hdr);=0A=
>         ...=0A=
>         tipc_update_nametbl(net, item, node, msg_type(hdr));=0A=
>=0A=
> and the WITHDRAWAL branch of tipc_update_nametbl() frees the local=0A=
> publication:=0A=
>=0A=
>         p =3D tipc_nametbl_remove_publ(net, &ua, &sk, key);=0A=
>         if (p) {=0A=
>                 tipc_node_unsubscribe(net, &p->binding_node, node);=0A=
>                 kfree_rcu(p, rcu);=0A=
>         }=0A=
>=0A=
> The publication is still linked through binding_sock and binding_node at =
that=0A=
> point, so a later walk of tsk->publications in tipc_sk_withdraw() would=
=0A=
> dereference freed memory.=0A=
>=0A=
> A zero inner orignode also works, because tipc_service_remove_publ() trea=
ts=0A=
> node =3D=3D 0 as a wildcard:=0A=
>=0A=
>         (node && node !=3D p->sk.node))=0A=
>=0A=
> The changelog defers inner message checks to separate patches, but no suc=
h=0A=
> patch is present here.=0A=
=0A=
I will implement the check for MSG_BUNDLER, TUNNEL_PROTOCOL and=0A=
MSG_FRAGMENTER in v2.=0A=
=0A=
>=0A=
> Would an in_own_node(net, node) check in tipc_named_rcv() cover the direc=
t,=0A=
> bundled, fragmented, tunnelled and broadcast cases in one place?=0A=
=0A=
No, it cannot be done like that. It is too late. We need to reject the mess=
ages=0A=
earlier to void changing link variables that control ack/retransmission.=0A=
=0A=
>=0A=
> [Severity: Medium]=0A=
> Is checking orignode once at arrival enough when the message can be parke=
d in=0A=
> n->bc_entry.namedq and used later?=0A=
>=0A=
> in_own_node() compares against tn->node_addr. After the address trial per=
iod=0A=
> ends, node_addr stays 0 until tipc_net_finalize_work() gets rtnl_lock and=
=0A=
> tipc_net_finalize() runs. In that window only orignode =3D=3D 0 is reject=
ed here,=0A=
> so a message with orignode =3D=3D tn->trial_addr is accepted.=0A=
>=0A=
> tipc_disc_addr_trial_msg() already lets regular discovery messages throug=
h at=0A=
> that stage, so a peer node and link can be created while self is 0.=0A=
>=0A=
> Could this sequence happen with a crafted peer?=0A=
=0A=
We do not deal with crafted peer because no check can be reliable.=0A=
The check is for messages sent from genuine peer. Crafted peer=0A=
initiated by unprivileged users will be prohibited soon via this patch:=0A=
https://lore.kernel.org/netdev/20261217083628.193036-1-tung.quang.nguyen@es=
t.tech/=0A=
=0A=
>=0A=
>   trial period ends, node_addr =3D=3D 0=0A=
>   peer sends a discovery request, then a link ACTIVATE_MSG=0A=
>   peer sends a non-bulk, non-legacy WITHDRAWAL with=0A=
>       orignode =3D=3D trial_addr, destnode =3D=3D 0=0A=
>   tipc_rcv() accepts it and it waits in namedq, as *open is false=0A=
>   tipc_net_finalize()=0A=
>       sets node_addr=0A=
>       tipc_named_reinit() moves local publications to the new address=0A=
>   peer sends the last bulk message, which opens the queue=0A=
>   tipc_named_rcv()=0A=
>       tipc_update_nametbl() matches a local publication and frees it=0A=
>       while it is still linked=0A=
>=0A=
> I have not shown at runtime that the packets fit in this window, but I fo=
und=0A=
> no structural barrier, and rtnl_lock contention would lengthen it.=0A=
>=0A=
> Would re-checking in_own_node(net, node) in tipc_named_rcv() under=0A=
> nametbl_lock close this as well?=0A=
>=0A=
> > +             if (msg_isdata(hdr) && msg_named(hdr) &&=0A=
> > +                 !msg_errcode(hdr) && msg_reroute_cnt(hdr))=0A=
> > +                     goto dest_check;=0A=
>=0A=
> [Severity: Medium]=0A=
> Should this exemption in tipc_rcv() also apply when orignode is zero?=0A=
>=0A=
> in_own_node() in net/tipc/addr.h is true for both cases:=0A=
>=0A=
>         return addr =3D=3D tipc_own_addr(net) || !addr;=0A=
>=0A=
> A peer can send a TIPC_NAMED_MSG data message with orignode =3D 0, errcod=
e =3D 0,=0A=
> a non-zero reroute count, destnode =3D self and its own valid prevnode. T=
hat=0A=
> message passes, although the comment above says zero sources are discarde=
d.=0A=
> tipc_node_bc_rcv() rejects a zero source unconditionally.=0A=
>=0A=
> A genuine reroute does not appear to need this. tipc_msg_lookup_dest() le=
aves=0A=
> orignode untouched, so a message returning to its sender has orignode =3D=
=3D self=0A=
> and a reroute count of 1.=0A=
>=0A=
> If the message is a SYN to a listening socket, tipc_sk_filter_connect()=
=0A=
> accepts it, and tipc_accept() in net/tipc/socket.c uses the zero address =
as=0A=
> the peer node:=0A=
>=0A=
>         tipc_sk_finish_conn(new_tsock, msg_origport(msg), msg_orignode(ms=
g));=0A=
>=0A=
> tipc_node_add_conn() then returns early without tying the connection to t=
he=0A=
> real peer. tipc_node_xmit() loops the accept ACK and later traffic back t=
o a=0A=
> local port number chosen by the remote sender.=0A=
>=0A=
> Could the exemption require msg_orignode(hdr) =3D=3D self, and perhaps a =
reroute=0A=
> count of exactly 1?=0A=
=0A=
I will use msg_orignode(hdr) =3D=3D self and reroute count =3D=3D 1 in v2.=
=0A=
=0A=
>=0A=
> Even then, all the tested fields are set by the sender, so a peer could s=
till=0A=
> make named data or SYN messages appear to come from the local node. Is th=
at=0A=
> remaining gap acceptable?=0A=
=0A=
We are checking messages sent from genuine peer. There is no gap here.=0A=
=0A=
>=0A=
> > +=0A=
> > +             goto discard;=0A=
> > +     }=0A=
> > +=0A=
> > +dest_check:=0A=
> >       /* Discard unicast link messages destined for another node */=0A=
> >       if (unlikely(!msg_short(hdr) && (msg_destnode(hdr) !=3D self)))=
=0A=
> >               goto discard;=0A=
>=0A=
> [Severity: High]=0A=
> This is a pre-existing issue and was not introduced by this patch, but do=
es=0A=
> tipc_link_input() in net/tipc/link.c leak the inner skb when=0A=
> tipc_data_input() returns false?=0A=
>=0A=
> tipc_data_input() neither queues nor frees the skb for these users:=0A=
>=0A=
>         case MSG_BUNDLER:=0A=
>         case TUNNEL_PROTOCOL:=0A=
>         case MSG_FRAGMENTER:=0A=
>         case BCAST_PROTOCOL:=0A=
>                 return false;=0A=
>=0A=
> tipc_link_input() ignores the return value in the bundle loop:=0A=
>=0A=
>         while (tipc_msg_extract(skb, &iskb, &pos))=0A=
>                 tipc_data_input(l, iskb, &tmpq);=0A=
>=0A=
> The next tipc_msg_extract() call starts with *iskb =3D NULL, so the last=
=0A=
> reference to the unconsumed skb is lost.=0A=
>=0A=
> The fragment branch has the same problem with the reassembled skb:=0A=
>=0A=
>         if (tipc_buf_append(reasm_skb, &skb)) {=0A=
>                 l->stats.recv_fragmented++;=0A=
>                 tipc_data_input(l, skb, inputq);=0A=
>=0A=
> tipc_msg_extract() does not validate the inner user, so a peer with an=0A=
> established link could repeat this without limit by sending bundles that=
=0A=
> contain such inner messages. The new source checks do not affect this, si=
nce=0A=
> the outer source address is valid.=0A=
>=0A=
> Should both callers free the skb when tipc_data_input() returns false?=0A=
No, genuine peer does not send this kind of tampered messages. No check=0A=
can be reliable for that kind of messages.=0A=
=0A=
---=0A=
pw-bot: cr=
