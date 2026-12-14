Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249487;
	b=FNomPpWBMVEwfG3CKUyAwV6rwXsg42WxNYi5bmIS+aqKbGw56M1eeMbq7CJE/2MDYUEg
	 t02bs7zvyoy/HmzkgkEb5xmp/aYg0WqjrMLX2xEFxuvaQ9wBVjNXMJBAmHqFEtYjVAMVK
	 UX10QY0MuxKPPchG3GVwfwB73YL76OIuAOd+HU1HRcTmfqYh6pdcJFjiOQbRlb+GbK4OM
	 8LZrLiHUPLxoqnnYZapmiGDbz8Zmf+YGHpi6KvUncdJ/EkP5VkqtOdteCKw0TykxydEJ+
	 udGtLfRPZTomqGru2WxMago1ThHPUae63Ywhkxs8gqNULWScNoCmyaY8dPGtDJ51TPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249487;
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
	bh=fC/n62NNN6knI946iJ9LIHSLqK/8CuZPgwS2Dy+izL0=;
	b=kirsyiljZUbgyegn+GvG6S53Y5AV0YiZ9DBE9kri/riIMeqwqB6NtAOWqQoSPMJNVHDT
	 2CrZNsmkRRnq7Ua/3vqb3wheXSDnfNCSHrfVeedxKVitwXtuKoESXQFscnD1ZmNVTKMzB
	 sXHf/b8+KL9604NdM0+MdmNvpBn7ijXRRazCfuFPtlBgeTUXFlpVYHbj27zEXDzM+21HN
	 GiHOcqcYBJl3lIre03OW00+z9TvMw+XmmT35ED/uULO+tFrfXvt2q8vJQibBTLxd7J1lz
	 wjD6jNj4Z8Rn2CcgFix2Tj7xpYlNFMVDfnALTNiEIwI5IakbCIS691MjZ1WdkumzGoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=ttU1bq5M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.61
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013061.outbound.protection.outlook.com [52.101.83.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFDC606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEFDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=ttU1bq5M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NBuRTqMJ60jPxx6M3bipxqY+wpspCSy71XjW08Opj639NpzqMp4oDQy7NqCv4bVWZV3I3oL2dp6jA3LVqEoVkDLtT8glOC481wxWyPnIimP8++EhSxQyeYcsYJJwoQKCbXvN+d+NgUWqoAee7mAEzMPKYo3xCqog3sSFRwI1zyUSP/bX0erUeMt5pKgvkqw1FQTT95yk7YDe4yxbG5xZTkFR8y2p6tvGIvaKr/IxFDOsGsYZmP48jNzTsYFMOFj7s3u6SvH7obRbl5l+KJLM+OMm7R/KrLtNqDR9i/Qd5b/k5cWQ1oerrrjHl+yYAmwEyT169qohcVzvXip4JL8H5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fC/n62NNN6knI946iJ9LIHSLqK/8CuZPgwS2Dy+izL0=;
 b=P0vJMscvPbbg04AcOxCb4AQXwr7C7Y7ahngSf8Lol0yqOkfmkRAgAq9xhrfwieZvEgxxziOF79hupNfvfGYOsCeY81oqUe3A7qPnLNsiC6rm2ADh1bc6GdcMKJyUBIS+CHjjO3C9pJHzOjfLJImp/MU1P7V+9375WhCJSc8VgSGaKkAstn3LSCLcvuyvSnfBnELSVuSzxLCyh0DalwdYWUwsQbPpuwLsek//ab6yELv09CqJFt1ypqmBaHD9NobB8fmO+I7NF47yDSiwi2ypaSkbBNzk49WpndxN5Fq3DmPkCJ0XO0NySjGkbOe+rTaTEROPZlayI3TecAkb/fuGOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fC/n62NNN6knI946iJ9LIHSLqK/8CuZPgwS2Dy+izL0=;
 b=ttU1bq5MM0jLf23C9UT/9PieiMZOuDyGQ7+yxbBmu5ZwRYe6LhHGvkFVNtbEEjHdaZazbRvFgxo6M9EMcek7n8SEd2WZAs2RNgFpzkQcnlLWLhR/7/lg+71ZZqx9BKc89M2zFnmzMtRzXDNS2ovMsNN3gh7vkdozIfaTxg1Hqpr6sf1WAmOBGZqqhLOLwMrY+Ysx42lsOkRzj4mLjRowjSr3Qy31xiCUOoEkrQ7xEt3C+G8iwNvqlB+c9S+5Y+KhcsUt9rA3kZF59LLBXqNqyKfrsLMVV2XfP5NVThQDU17WN9+Kkuc4Xbpahv8mDr4S39qIB8tpRzqkM9lr2hsJ0w==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 FRWP189MB3206.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 11:58:03 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:58:03 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: =?iso-8859-1?Q?J=E9r=E9my_Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "stable@kernel.org"
	<stable@kernel.org>, Jon Maloy <jmaloy@redhat.com>
Subject: RE: [PATCH net] tipc: bind decrypted per-node packets to sender
 identity
Thread-Topic: [PATCH net] tipc: bind decrypted per-node packets to sender
 identity
Thread-Index: AQHdiwm4NC8N+AyJY0Wn45Ko5Mu3e7dcW62g
Date: Mon, 14 Dec 2026 11:58:03 +0000
Message-ID:
 <DU0P189MB2369E6FEF110F89752A68F93C6502@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261213135409.3851810-2-Jeremy.Jean@oss.cyber.gouv.fr>
In-Reply-To: <20261213135409.3851810-2-Jeremy.Jean@oss.cyber.gouv.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|FRWP189MB3206:EE_
x-ms-publictraffictype: Email
client-request-id: 5c8cca36-476f-4e06-9be9-4048b59022cd
request-id: f88e2c90-816b-48a1-40f5-08df59d98214
x-ms-office365-filtering-correlation-id: f88e2c90-816b-48a1-40f5-08df59d98214
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|7416014|366016|376014|1800799024|23010399003|38070700021|11063799006|56012099006|22082099003|18002099003|10067099003|261021135927099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003;
x-microsoft-antispam-message-info:
 OAEPNPPbZT3BBxcceWoqOzupcqICbG1mDOTwgwf1EJahMx9fcOeypowy3DJTci2IWzzTnHdkFpMYiYnofiqVdPKutITf91naDOIpyQ1nIQ+Qv4TaL3tsNAxc3Kg0Yo47nKLVsSNZmHjjdcUirWoV3/C86x0X5VUYE/Vn3EntdEQ0sncPvxRSGWHaNBrZxH7oQQQYJyT3yQ417j892tCzGX3blI2YClm8gZ4sietbTckoAB23bOYNHevKmWFRrtSQn3MMWWT9KsRtyruCr7csfXaJVvX9IASXz84916DqC9BkCjOVS2pR/7RXCSSMl5ES/hwFeQA1o/GKqLD3t0ffp77/LzMcWpef+T/n7ZsAg8QIZ4cpKaGUSJKdIpLPwN83PwsPUVMYJT+MMq7+dWLR3QACV0cDmHXnTMOUow3IQ0pIQaBf6TXz/Cduds2O4y1X1SJrTdUgjLdLAd/3TQZn+N4JAAa4lg+A/hw9vvaP+0EVFAwA/ZRB1g6mbW7SIt3kjSmW7rfBbpFyqYhRjVqOMErPm237PW95dD6J1MlAmf+NMM2kJw4/wfaDMjZ9Yo0QL+ejpvpm3hERCCYYH6oY1CWtVOdvrSBAlN7VpHHK7yeC2alE0IkGub7VLYyumvNP+OcsIlnxDIIxXxu55kuc9AARoIuHs6fahn1q9x3ZkCwT/cuOp9bEpsRIOFQo92grZzVTJkMLQdyg0M8HkjFeCxyD0iKDVIuBN55u3lXulW8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(366016)(376014)(1800799024)(23010399003)(38070700021)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?sRfVu6nODuoX/sWTTqYLv7HNy9IgcfYcUTs1oUfZbYa9KTjwSo9nKnDxQb?=
 =?iso-8859-1?Q?PuPtKUzhMCWNuOCg8dy7rDkYhW+LTDbx9bP03boRvNo09zqH9y4BYhJtJr?=
 =?iso-8859-1?Q?rvYFl33pBJF4YBbs+QynbH1+TYmz4BAHR9a1zxot3btrfHE/MDLb9mCJYI?=
 =?iso-8859-1?Q?U63AsMYyZeud4hi0QmInLfWPDPDnh/2G2HaVklh7RJdLzAUBCmHdjglCfW?=
 =?iso-8859-1?Q?sz8GmFPvC7ruK5bUhpljmxtCyOUgEq0445B+j9m66COV18dMyu/T4VR4q2?=
 =?iso-8859-1?Q?8Q/69Ex7MIa7Z+1QuVZe9KkVL18+35lXyoQDa5XfGTr3oNTn6lCf0Qou2/?=
 =?iso-8859-1?Q?UTYGuItEh5+e5zpYMevb6MU1UceL+avUmmWYRx9QP+h9JwU6+U72mxG4g7?=
 =?iso-8859-1?Q?rI6SXD+eKyPBxNlcoBczZ4BTZEGzkA5eaQpZ6RLOBlwsg7cxsOWTQ65ZOK?=
 =?iso-8859-1?Q?pHezsCkUj4mKV8OoV8DAAyD5YCl1FNdJg1JKkFT7ZTfW9WjOz1kJM9uv+m?=
 =?iso-8859-1?Q?39xmRnoNc8CqRbriMszO+KlQbotkTFsMnJGASnmjvZJxE5in0uqXYPentO?=
 =?iso-8859-1?Q?5QKujrzOgUSuY3XedHqO0vvuk2DBQus4EUyRmEXAq/3S1dqIg4Q4/X2o2Z?=
 =?iso-8859-1?Q?l3N90wMtrIK6r/2h4ThX4SuxRJIXh0JsZvi2fiR5i9IWbTxULh8msAA8ye?=
 =?iso-8859-1?Q?625w+1IAh5Wy5fNF5cz9qHyX7qVHy+NdtCcKfXmAv2YzKalx+iKBx1dLHX?=
 =?iso-8859-1?Q?k3YX9J2tYRJfpN9KRZYK+DQfVzLwP85yCqjFFGV5+t7hMNJu2BKWAtgadP?=
 =?iso-8859-1?Q?Uas4WyJGnXEDmqDJEvBsz9mhKhSjIl9aTjuM9jrF3NFQhSbmTNw6X5VULT?=
 =?iso-8859-1?Q?9Znx7v2h6ttjopXkDOL2oWW3CNwVvEeHnouYZHMuyt5NxuTNhN5QWII/XL?=
 =?iso-8859-1?Q?fglda1QNh3wfu//4LZJYbpNhhBfdnWWLqg6dcN6AvTnfl/2HxmwmvEmB+i?=
 =?iso-8859-1?Q?RGaUdp6py6EMWTAxeSdMhEuZsL3cXe43Pcf2QeYPG1YX/5vURMBDByU11C?=
 =?iso-8859-1?Q?c9+z7Z9lL77JcBcvA/tYbQ5wYuE2NKyOBIztikrR3x8XtnKodGOA4oN6yS?=
 =?iso-8859-1?Q?k5MC3ZGUKhO5M9lxOSRHq5UPpopDsM/ptmNcmcCKeeO4KXr4sjIhnWPpLV?=
 =?iso-8859-1?Q?eALrvmTnLd5NUJTyHax6lnQZpCtmVFoGEnO0Grjfws3HYqrQ8FP1SfM/78?=
 =?iso-8859-1?Q?WaXCUn9u667BfOh6MsfhjRoyvfUGJeC9AR7DKCdPHq7dTNPl74zenxDNgd?=
 =?iso-8859-1?Q?JMNUNgcwONyBWNS9Qxxio9EollUiEABu+TVe4qQflIU1CBRWEacyMjUb1F?=
 =?iso-8859-1?Q?HiQZ3foyN070kF35VmQ3CLpXYXntpfm6+OmvP0+X34Kw/ivSUdAdz4YhTp?=
 =?iso-8859-1?Q?QFPADyOwnBaOWG5Kowqb1F25c8E4tHV3q+BT0JLFobPQ/FRLpJF/HKTt0E?=
 =?iso-8859-1?Q?8LLu/yzUllUGoBFcPy/98mAuSZDz+PuS9G1qyR1ICpWfjybDQFmoYvTslU?=
 =?iso-8859-1?Q?oSr7rl1BFPr5XNWpGXI92k9nDzHxKfi3h5AcepV664VGM2V5W/YvktHm5d?=
 =?iso-8859-1?Q?57yyk6UfsAOCUR3U/25nxbTtipFXPIXxJSQSxmStzbR3t+V35K1BIex9Jh?=
 =?iso-8859-1?Q?F7OICYi14RqerAO/PJ8bRBfXh0XSdrNlDoW5dP8sy0VZxuN5KOSgDKWY9V?=
 =?iso-8859-1?Q?JVGkA/PPzFuBEE5cgq6wWPUW3OX42csGsM/Bai305oteNmYDk8dx2gJa38?=
 =?iso-8859-1?Q?jeGyf6LMCJi3HrEpUzkamQWla61ddahNDLJWYhySwH7QdRm622/luzVgPI?=
 =?iso-8859-1?Q?9h?=
x-ms-exchange-antispam-messagedata-1: yq0c9yfTmrG4Aw==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f88e2c90-816b-48a1-40f5-08df59d98214
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 11:58:03.3878
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FpOQDgm3cDBrnHMqh78hem0rrDlNKTzANL+mr9bgwjMnX1gPWy0/vOCyUaT4LWxGYjq/TgAvefJbfUy/WhM/T2PmKCY/PIkEq6LWBvrYJBU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWP189MB3206

>Subject: [PATCH net] tipc: bind decrypted per-node packets to sender ident=
ity=0A=
>=0A=
>For PER_NODE_KEY traffic, the outer TIPC encryption header identifies the=
=0A=
>sender and is covered as AEAD associated data. A valid tag therefore binds=
 the=0A=
>encrypted payload to that sender. However, tipc_crypto_rcv_complete(), onl=
y=0A=
>records TIPC_SKB_CB(skb)->decrypted as a Boolean, without binding that=0A=
>result to the sender identity.=0A=
>During reassembly, tipc_buf_append() keeps this Boolean from the first=0A=
>fragment after removing the MSG_FRAGMENTER wrapper, so it is also applied=
=0A=
>to an inner message whose msg_prevnode() selects a different RX context. A=
=0A=
>reassembled MSG_CRYPTO/KEY_DISTR can therefore install a new RX key for=0A=
>another peer. Subsequent packets authenticated with that key are accepted =
as=0A=
>coming from the impersonated peer.=0A=
>=0A=
>When PER_NODE_KEY is used, compare the authenticated outer identity with=
=0A=
>the direct inner header after decryption. At encrypted reassembly boundari=
es,=0A=
>also require the inner source to be the link peer that supplied the fragme=
nts.=0A=
>=0A=
>Fixes: 1ef6f7c9390f ("tipc: add automatic session key exchange")=0A=
>Cc: stable@kernel.org=0A=
>Signed-off-by: J=E9r=E9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>=0A=
>---=0A=
> net/tipc/crypto.c | 18 ++++++++++++++++++=0A=
> net/tipc/link.c   |  7 +++++++=0A=
> 2 files changed, 25 insertions(+)=0A=
>=0A=
>diff --git a/net/tipc/crypto.c b/net/tipc/crypto.c index=0A=
>4409bdb70fe9..7530377e71a6 100644=0A=
>--- a/net/tipc/crypto.c=0A=
>+++ b/net/tipc/crypto.c=0A=
>@@ -1892,7 +1892,9 @@ static void tipc_crypto_rcv_complete(struct net *net=
,=0A=
>struct tipc_aead *aead,=0A=
> 	struct tipc_crypto *rx =3D aead->crypto;=0A=
> 	struct tipc_aead *tmp =3D NULL;=0A=
> 	struct tipc_ehdr *ehdr;=0A=
>+	struct tipc_msg *hdr;=0A=
> 	struct tipc_node *n;=0A=
>+	u8 peer_id[NODE_ID_LEN];=0A=
>=0A=
> 	/* Is this completed by TX? */=0A=
> 	if (unlikely(is_tx(aead->crypto))) {=0A=
>@@ -1968,6 +1970,22 @@ static void tipc_crypto_rcv_complete(struct net=0A=
>*net, struct tipc_aead *aead,=0A=
> 		goto free_skb;=0A=
> 	}=0A=
>=0A=
>+	/* A per-node key authenticates one sender, not arbitrary node=0A=
>headers. */=0A=
>+	ehdr =3D (struct tipc_ehdr *)skb_network_header(*skb);=0A=
>+	hdr =3D buf_msg(*skb);=0A=
>+	if (aead->mode =3D=3D PER_NODE_KEY) {=0A=
>+		if (ehdr->user =3D=3D LINK_CONFIG) {=0A=
>+			if (msg_user(hdr) !=3D LINK_CONFIG ||=0A=
=0A=
In what circumstances the above condition hits ? Please show function call =
sequences.=0A=
=0A=
>+			    msg_data_sz(hdr) < NODE_ID_LEN ||=0A=
=0A=
In what circumstances the above condition hits ? Please show function call =
sequences.=0A=
=0A=
>+			    skb_copy_bits(*skb, msg_hdr_sz(hdr), peer_id,=0A=
>+					  NODE_ID_LEN) ||=0A=
=0A=
Why this is needed ? If not, what happens ?=0A=
=0A=
>+			    memcmp(ehdr->id, peer_id, NODE_ID_LEN))=0A=
>+				goto free_skb;=0A=
=0A=
Why this is needed ? If not, what happens ?=0A=
=0A=
>+		} else if (ntohl(ehdr->addr) !=3D msg_prevnode(hdr)) {=0A=
=0A=
In what circumstances the above condition hits ? Please show function call =
sequences.=0A=
=0A=
>+			goto free_skb;=0A=
>+		}=0A=
>+	}=0A=
>+=0A=
> 	/* Ok, everything's fine, try to synch own keys according to peers' */=
=0A=
> 	tipc_crypto_key_synch(rx, *skb);=0A=
>=0A=
>diff --git a/net/tipc/link.c b/net/tipc/link.c index 6427c69f8929..9e373a8=
7197f=0A=
>100644=0A=
>--- a/net/tipc/link.c=0A=
>+++ b/net/tipc/link.c=0A=
>@@ -1247,6 +1247,13 @@ static bool tipc_data_input(struct tipc_link *l, st=
ruct=0A=
>sk_buff *skb,=0A=
> 	struct sk_buff_head *mc_inputq =3D l->bc_rcvlink->inputq;=0A=
> 	struct tipc_msg *hdr =3D buf_msg(skb);=0A=
>=0A=
>+	if (unlikely(TIPC_SKB_CB(skb)->decrypted &&=0A=
=0A=
This causes compile error when CONFIG_TIPC_CRYPTO is not set:=0A=
net/tipc/link.c: error: 'struct tipc_skb_cb' has no member named 'decrypted=
'=0A=
=0A=
>+		     msg_prevnode(hdr) !=3D l->addr)) {=0A=
=0A=
In what circumstances the above condition hits ? Please show function call =
sequences.=0A=
=0A=
Please send me your reproducer.=0A=
=0A=
---=0A=
pw-bot: cr=
