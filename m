Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349138;
	b=46XKTZNkipiIfgKEtqpAA9uAB/v8SukbYAM+8Jbk37nQzJl7n1dZHrfUWkrg0d84M+Tc
	 n3GHqCjaeakD33yQRAiD8ElhA+VuTwxKJsnJ8kXOCYeTMpIkOotLEwZn75YJLaAkttpHM
	 FvV3VqlySPV9LiKzviWUYxIYR53JcNTT7pNo6ZsPyQOj+2W9VUJ43jB+/M2faOHHqIRa5
	 XYMd7zBNpka+gxTg6MNDGwquZv47k7Ed5L8cWImNNIhLvb7DpJICHmnba/qe/kUlkaLWp
	 0ToWwprWibrsn9DeQ2zodHfZ7tO4AGUtFQVaLA0ugST4npLJv2g03zGLroOY4hUlE+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349138;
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
	bh=hUTDtbarlCrnMWqDRTfro4bPMhXGmdmJdVvAKF+BuLc=;
	b=vRvaWfFOW/1WIAG3XWMaDuMk9bz8jwRe6SUNbPHqiM9ZvcP9QOuVF0lB3x2OeDxghWOV
	 AuesM+QJosV1ApNj48KXskl3V82GdRmTkdK1lIgMqL+kwHqZq2fNaSUOJJz48cndqgeTE
	 NATXDzThrF45ZFvn9gxSX1GUnvB0COJq6J1PQNZq9lpF/WEG5+ptqWnaYkDBaTlPrdBFu
	 x8y98Jo/RgsORrIFsw6lN5I5/skepsdVOiQEONd/JUQ0Qr8v1/anm0RD8ZhmVvS7JUQJQ
	 gQgjI3jEba0/Pby0+JKs6VIa6hYmrk9yLH6tJrhvltm9UOOqINE/2OCuxJksPxy9vFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=WAPyLSUg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.30
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013030.outbound.protection.outlook.com [40.107.162.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DAC606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 01:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=WAPyLSUg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HNLjuMV5QnyF4RbtYaAsXmN+nQLi2jJQQNnY6TK+eGRa03w0zLORIhgX/Ljbal9TKDptwyLf0MlNsCAWeCv+dywzm0xtJbKilXJfh85dyLjpOzXeWfrLGVm8zPLObRo8jsGh7mBaqi3ORDOPvjQUL+moYdm/OWImZSid85Pw57maJb2g1JasbunfQGo3KGn6XIzT5Ibtp5Fjn0EwbZurh3HIvgjHjInJGllNipIiLHyjaE85oh31StwMlLGjSHTO7p5poj9pCcs4zwcAkkEJPukYCU53uUMJBmcjIWdUKhMqeKLa5XDAGO7QrnMXiLWJ+NmfGRMg61Y8o1ILTJnUzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hUTDtbarlCrnMWqDRTfro4bPMhXGmdmJdVvAKF+BuLc=;
 b=q8VWosr6JqqFe+Iw2Cbqn3HPwUwh1fJRQMw7MhRI4ycnfU5wo92T+PqG51U3WxZETvGqt+0nVFMus9uRPeo1RwMsZy8zWPGdLUCK86i3uZ+Mj9maa+MZwz4Or2uo/Ro3AH2bjXKyISU88WhrjSJ6EgOSk+q0mnhMyNhF3NGc1JtcdRrzEGqxaTwCj57LiTpjr1FMFmiuXTIq7VJEL+I6vNr36/6cz/pWCpweTvUYr0xj+eyTDWjMkq9vP0U9JZ//NdaHlrfDrnyzAjEOfKPMpz0wmL+8+kgcVHyLuH966eET369h9Hg0EHj7oqmTaql/xb8gvdJNLgSV/gUVVU2okg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hUTDtbarlCrnMWqDRTfro4bPMhXGmdmJdVvAKF+BuLc=;
 b=WAPyLSUgkiBiHVjU/N7mCRbwyDyP6sKpqZOSa2ZCmym5dwcOfcVITxOOwMdkUtw0IWm/JLu5P+4/IKzpWAU5GiihRUnqZxpAIESd5faW+DdH6NZk+5X9gLP8A8slELunsV1/fV5S7gmay5g472GdWLJl3BUe/ltuWkrcttZt1PA88LVDmNsxeewwktt+gNWfFpiUo85mbMFKxxRp/iG+XNSFuA88+y/H8+F0WIrhbo3XnsGMnBYWCDOK1gAGuisuzqAEWouBF2XoltaeaFE82yZrlvO2MERd6srrupisT4QXzazFPwzxJM92GlDbuGoE49cDaQFtOLjO/8QnjZdJNg==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by AS8P189MB1160.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 4 Dec 2026
 01:52:14 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 01:52:14 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Haoxiang Li <haoxiang_li2024@163.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "jmaloy@redhat.com"
	<jmaloy@redhat.com>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"horms@kernel.org" <horms@kernel.org>
Subject: RE: [PATCH net] tipc: Fix skb leak on multicast synchronization
 failure
Thread-Topic: [PATCH net] tipc: Fix skb leak on multicast synchronization
 failure
Thread-Index: AQHdg0cXRlQ3+mGuyEOQQZppDJpwVrdMG9iA
Date: Fri, 4 Dec 2026 01:52:14 +0000
Message-ID:
 <AM7P189MB1137C8607A193D07FC9AA662C64A2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261203165440.1053583-1-haoxiang_li2024@163.com>
In-Reply-To: <20261203165440.1053583-1-haoxiang_li2024@163.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|AS8P189MB1160:EE_
x-ms-publictraffictype: Email
client-request-id: 6d5c113c-591b-4b93-a49a-50a5bafddd0d
request-id: d590700e-3f8d-411d-5938-08df51a93808
x-ms-office365-filtering-correlation-id: d590700e-3f8d-411d-5938-08df51a93808
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|366016|1800799024|376014|23010399003|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info:
 8nTKNy99PltdcUE7R472tFP2nXh7FhG0iOlSbI8IpUpZrXFwdjYSnPyEb3K0lv/5pm6HzWUM/8xmX0NovuNFGBe1wd940I8lcvFhLpvXkrKGdQ8s+CRvpXT9IyVGf05AZx3Hl2FgzgYtmQPGdIlbxUE3H+nsS3zWuFE34iK3ErUSbbYhq9OgewLlD0fH8vdcEyGUykZvDZcQMFv902ELPCMEfVbyXgnoKWMe8TVsgFQ0IT4MXflJUK7JnXdAx6jMAmodzrJXR/oashCnM7xZgWUO+FbZnvn5HZ2QREoi2wHjk2LPOfYFprQwOVCoC/l/e72/6cyhuxu55uCUgfkcBu7ExXPSnLDv2bz9rNxVbSUkJ3daTULTQuHvVQHD+h3AhBTiJ5f8zYHQ5RXh9btlJkxIK66GWjCN4sxHSpLIWjxppx0j+y7dlPRXB9zS7fmZj/dAdX/qoiGGTZHR8R+C4kx1J9aSeyWSkeSzg1NWO0y5J7J9+MtFzq4jmj/V2IMK2m7sgKkWmwVUMXVh9J9Hqy2kWoTpSzS3LKgRwRYPRlMFXypkGmPWNCfTcvwbEGMzfw1N9bmBL71JDXs1M6f35AYK1WCsHyqZ2/WOsATOc3mcUKgFS0VOEgVJOHTjXeVg9JqrGvMwjJwdgbvi9YTfMsz4r+tm0Rg37za/p3qmA/SMjTbPe0QlxbQ9Obqzl8ikY0/ycAaF63xzec7Q5IjAbbHQ+nYRaE2X8hNVt8O/fno=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(376014)(23010399003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?87dhZ5SgW2f6Vb3XjDeYHAGP+CWWjVeez1DsnbvgvsNZXU7rmCFnMlxtlo?=
 =?iso-8859-1?Q?nHoMhdov35MS2U6uLN2JgEqMNv3wag/mySPEEi84aZhmMelR0ilkEt4iJz?=
 =?iso-8859-1?Q?U7XuGugiKDw0qrsaVQwB+6yq4RGsJw9sBWH+E4hoC2PcBemqPnTI+U1lgp?=
 =?iso-8859-1?Q?f202Gnj0pNVrD8OfBii64U0eWUKtuh9EA8nc0RhJifVMZmZFKpC6aEfQ/6?=
 =?iso-8859-1?Q?1FtFyAL6KNOlaUm7q3LiQ/ooVYYm01WGdZoo4Di8V9i5tzynFI374ttruq?=
 =?iso-8859-1?Q?1ztV2nMiaFZWH39z1erlb4OwIFhFmFwOWH92mJY0uIBg60Gh0fEncQfTxn?=
 =?iso-8859-1?Q?1Bnvy57mMhfqjM2k16xXj3iTH+14+F7IPHbcacl5/FxMe6B0XYjOQ9O20j?=
 =?iso-8859-1?Q?tox+vQL/TsovQZScCHshkgxUdldH7DS+XGkz4Zh7tzUIQhFmPNgG1hNAny?=
 =?iso-8859-1?Q?itlXj7Bl6FdHqF3ADgQnJyIwiAIMuqLffDlLV19AEnn8nMAvdEDDR3uDDF?=
 =?iso-8859-1?Q?822wN4vg+5rUSsxeY7c7uiGEWuJBdUjk+ziNOWB2fYcdzU5GnceBYMrpbC?=
 =?iso-8859-1?Q?XOR3PO06oyMtHM6WVLey8eWmf18SV1feFggrlioyqSEdnP3lEoOyXs9+CL?=
 =?iso-8859-1?Q?bXjMa3d4yd/YmGcjIOsBL0CET9be6pRKSVyF5HNWLisOmBH/8v49szGzG+?=
 =?iso-8859-1?Q?xdO2uTbp6HuC3/C+dod30wIB1mTqbss7t1V3JEP3AYypcIRxNbb5sdnhlx?=
 =?iso-8859-1?Q?jFSUkXjSRWcDTqjA9AY+GcRWl6uzmSUeo6IQVLm4klgISbzxC0onZhW3lF?=
 =?iso-8859-1?Q?IpjKIFmuvA5gsGYZ9IxxQtRZFfkKg/Cs9vMxmYx7MhqBtwN8iZGIgibBKN?=
 =?iso-8859-1?Q?e9RA9Yl9nGiWBakdj0WqGPGC5gMAPvmp09gLOJvpZMWLRyxkI2rSvkI//f?=
 =?iso-8859-1?Q?TArYj/uStB6YC0R2PUYzEJ8UxTbpoWeYLtaNa5xvYdRUETzrBcQuAaK2Nx?=
 =?iso-8859-1?Q?vBP6xy/Q+8/TWvx0INy4tGsv/qDZMgaVv48ElcBn9XxgWtJjCJj5he67ng?=
 =?iso-8859-1?Q?xUw227NXkbj3CgapQ9s3KE1RjzHCVcstcu/Oe/qfb351005mGWd/8FNpGg?=
 =?iso-8859-1?Q?4lqQd5nyzMKR5tu2PLDhAqwfdXB1p+bT8+KxyygrftRVXJLkQlHlSVx/QO?=
 =?iso-8859-1?Q?InYD3JS8jJHj1vJbNTJ44l8m7oD/hrxPOWBZy0rapkNF/jnup4Qpj1fLPA?=
 =?iso-8859-1?Q?IMd2Y7wJmfFL6SRIxClRvbdEgS5r+tAQDZdwOmi9JI8L3ZfoJvPcSBtuCv?=
 =?iso-8859-1?Q?QSI0YC/uwcSfjw+kQPo1Br84NngyuEwvUC/qMSDrFDlqYduu9dviuh7Rw2?=
 =?iso-8859-1?Q?SwPSBPmffwF/ASvli8EuS7+3EJNg2GgjEeBS2c1lBsjx1hPOhdtqdv/nIq?=
 =?iso-8859-1?Q?x+Uay3XgJZtGeatODPuetbsv9/woHGXfGaLyah1CmjHV5rFAae0g4OXW5j?=
 =?iso-8859-1?Q?wIYDMCkuXq0j5A3duQPqs3PXRDoe6MhIQlf13xTbZPI43zRhqSzsxVXknO?=
 =?iso-8859-1?Q?RWTPIlr/1rNNod1pkvTiFkJvFJPqzRxNb4oDO0Y8Ix6DQ3TKnq+LwxUAUu?=
 =?iso-8859-1?Q?sYlpf9bRRdQ3RfDoHEqnyH5Ba4QwDKZ+ymzH7YYXtdR5YrLT151CUMgUnv?=
 =?iso-8859-1?Q?YAZwd35zB/SmoIR4nygDGfaf0p17iymBRzZLNOkSjRCDepIyKQ3aYrAggg?=
 =?iso-8859-1?Q?amCsYOu+R7pCo174deivGhEQJF/V0WvA0MckMlp9Ot+KyOiHfLNNq9fPqE?=
 =?iso-8859-1?Q?WEwpHUK7eRczUTy439eV9uTOzegSJhhrD0RqSlypQtu1yPBTWdZZsJsHYT?=
 =?iso-8859-1?Q?jl?=
x-ms-exchange-antispam-messagedata-1: 25ZGD5V8CgA07w==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d590700e-3f8d-411d-5938-08df51a93808
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 01:52:14.0831
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GPnBLDfRpAjGiOkoVi24lJ+dI3epguYcVnY1xayR6E//TpUNjgV4TyO/MfwHhbyX25Ph2l/3vl85R3GMTlraDh+tB9iwMoP+BnSoq2+g9gU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB1160

>Subject: [PATCH net] tipc: Fix skb leak on multicast synchronization failu=
re=0A=
>=0A=
>tipc_mcast_xmit() calls tipc_msg_reassemble() to prepare an skb for local=
=0A=
>delivery and queues it in localq. If the subsequent=0A=
>tipc_mcast_send_sync() fails, the function skips local delivery and purges=
 only=0A=
>the original packet queue, leaking the skb in localq. Purge localq before =
exiting=0A=
>on synchronization failure.=0A=
>=0A=
>Fixes: dca4a17d24ee ("tipc: fix potential hanging after b/rcast changing")=
=0A=
>Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>=0A=
>---=0A=
> net/tipc/bcast.c | 1 +=0A=
> 1 file changed, 1 insertion(+)=0A=
>=0A=
>diff --git a/net/tipc/bcast.c b/net/tipc/bcast.c index=0A=
>10d1ec593084..086e2a953a13 100644=0A=
>--- a/net/tipc/bcast.c=0A=
>+++ b/net/tipc/bcast.c=0A=
>@@ -409,6 +409,7 @@ int tipc_mcast_xmit(struct net *net, struct=0A=
>sk_buff_head *pkts,=0A=
> 			if (unlikely(rc)) {=0A=
> 				pr_err("Unable to send SYN: method %d, rc=0A=
>%d\n",=0A=
> 				       rcast, rc);=0A=
>+				__skb_queue_purge(&localq);=0A=
=0A=
This fix is incomplete because we still have another leak if tipc_msg_reass=
emble() fails.=0A=
This issue was known and already in my to-do list.=0A=
I will post this complete fix and add you as Co-developer:=0A=
=0A=
diff --git a/net/tipc/bcast.c b/net/tipc/bcast.c=0A=
index 10d1ec593084..f6d43ee99713 100644=0A=
--- a/net/tipc/bcast.c=0A=
+++ b/net/tipc/bcast.c=0A=
@@ -426,6 +426,7 @@ int tipc_mcast_xmit(struct net *net, struct sk_buff_hea=
d *pkts,=0A=
 exit:=0A=
        /* This queue should normally be empty by now */=0A=
        __skb_queue_purge(pkts);=0A=
+       __skb_queue_purge(&localq);=0A=
        return rc;=0A=
 }=0A=
=0A=
---=0A=
pw-bot: rejected=0A=
=0A=
