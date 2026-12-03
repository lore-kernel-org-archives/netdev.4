Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297280;
	b=NOv4DyxXnSrJevt+x3hOGH5KXJJBh0Ac1qNsKRO0OmmJJwT8FN9FQaUoLg5cHsIq/5Lc
	 qESpYM1eOEz3En1GkXp9fB4yIRyF1DaZPuZOCqr7Ca5l2MhoerYOvbSy+RhPznGUU/F+y
	 RgBvt+vjCtoA1Mx5b9JXjBORDs6yBAHnzT6rQUqdfCkm9yOte//cIOJwH538W7Jn/4SjP
	 OruMzd2hOCWHU64wbrQcp7M2QIUtH+CtWaA/FXl7LJOmyXjGYUbBCVE6GKQ4ikDX0aITR
	 QyBWaxc0CV2n+dNibDkVK4EoXHkKpYB84J3eLPUqX9qzKkP5xlNxWiUtMkLKOFVVGvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297280;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xZQVsmA7a0WqpkIfCFoaVLY9x+OgSmxb6xGXF1Uh3k0=;
	b=QbWYIORiifTfHGQOxYVsWy0BiEjjTm3I0Pio1RuXYcyuEIIWBUyYb9+5MkbTYqbxOG2+
	 pfHw3aXgNn3PBHXN2NaWlvyct+VsEvtNYEyy6jM9ITdU9Qk0X6QQiGSbNFOTmHKKCVOck
	 v73wcCUabYnFSmNMWTb4o3a4OOQkFbE4HUFqCJ/C1n50zY8w5OgGzAuGHnNXxTpRHc5f5
	 zfvIlATLFrl9wWp8LJjPEqO3GPLbw8K7SctnVyGtdNbLeRXqj7cOfknjyGwa58q5Klz3h
	 qfvto8jRZj02qECtxOjJEJ1p4R3B0Pm970PimlJn2K/MMAYzeloWb674uQgqXs2+83g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=AUzUnBLr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.17
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010017.outbound.protection.outlook.com [52.103.66.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137DD606A330
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 11:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137DD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=AUzUnBLr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e0gSUJkBDniUZlRVq0MMpE2Lr2VLB+a+EGKtNRvxpEWJI8B0GtlsQ0h88Lsai2c3lpL0U0K4xR608f8+QJT0Yhujjp09aX/RlILd72cL2+1Yr31OJ2pJfQ0f7Pp+IBoXzGQsQBly3QWSDRpWsvzuAYlbYQWs4hffP4522arHuLH2i0HAX+WgZg1iNaV4KJVz7xcW3YBMBQg3MKEMfv96TM9z6mV/sIBiNLP+mUGml/c45wbiVMT+Gvw1aNznHxFU9/t8kpya7ZOnzWuRDJ7UkVgPF258KoF6AmJQ2L+spwvlnGCdadbZxoh7OulpUJGqSryLegNcPqpmY2TXSyE67w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xZQVsmA7a0WqpkIfCFoaVLY9x+OgSmxb6xGXF1Uh3k0=;
 b=taopTgHso2uEGAn4BdyTzI6wNVLCpbTGpQl/SFsPqjT9RbsDY8HjOifDndO8tHYLE0jDdIAhANo138fbzGFz+X5Pwn3PB1H3BHPd0+5yH+2DpUjqfPS7L6H9Qz0bqQGRQsn/EdUj6TDAmpQcqdQ2XWzOtyvHNak0bWxIAQSu/1q2kdArABaTyddTAtdgZHmugp4Gq3d4j+zOtpoJjKM1QylBq8KLR1uIFBTC5Z2UmDduoT4fy+KuoPlxUKMeqllhKZlbTwj7u9I5mkAVM7xLJ1fZ/e5cx/f31fdTtM1GZtvZgeG+l5jERtTyGxF+xSDat5J+E2DcFXLWwTYKDpfN0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xZQVsmA7a0WqpkIfCFoaVLY9x+OgSmxb6xGXF1Uh3k0=;
 b=AUzUnBLrccL/vYxeDyrRU2X5is7OyT7zUbhuoduxQJNn1L2+zsSZlBxHpXCMDVKC404o2RUEmH/N5YkPERfp6+HmPdDhRNQuWCqIbHHU2cZeOT9sh6/yMjn2ptStE88WrYnF/+qnVLMMJJ9DgGCG8F9xBgWBs7jn8jW4Cs7JuTanb+O9fKo9nOQ4EY+gZrOEYFwdHV3dsD1pi/zjW4F4LA5omUAhwuLqyZFsB/uAe6vP66GOttvICZEyVNdD73ijrmN2T+lPkN5KLRX1kod5rlY88/y2D2ceFc+bJYc7kmxWaupUfiKrAw6X0dAgfSJRGG+BOILklZuvmaIU35hCXQ==
Received: from OS7PR01MB16909.jpnprd01.prod.outlook.com (2603:1096:604:41d::7)
 by TYRPR01MB16472.jpnprd01.prod.outlook.com (2603:1096:405:2ee::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:27:55 +0000
Received: from OS7PR01MB16909.jpnprd01.prod.outlook.com
 ([fe80::835e:ae4a:6479:20a7]) by OS7PR01MB16909.jpnprd01.prod.outlook.com
 ([fe80::835e:ae4a:6479:20a7%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 11:27:55 +0000
From: Zhaowei Wang <march_happy@outlook.com>
To: "lorenzo@kernel.org" <lorenzo@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "chad@monroe.io" <chad@monroe.io>,
	"sayantann11@gmail.com" <sayantann11@gmail.com>
Subject: net: airoha: MT7996 NPU firmware does not implement flow stats setup
Thread-Topic: net: airoha: MT7996 NPU firmware does not implement flow stats
 setup
Thread-Index: AQHdgxjc6Knp0Oa1VUiuCSKRWwOO1w==
Date: Thu, 3 Dec 2026 11:27:55 +0000
Message-ID:
 <OS7PR01MB16909A98F46F48529C37F6812864B2@OS7PR01MB16909.jpnprd01.prod.outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB16909:EE_|TYRPR01MB16472:EE_
x-ms-office365-filtering-correlation-id: cd96cf61-417e-4c6a-745e-08df513079ba
x-ms-exchange-slblob-mailprops:
 Z68gl6A5j2981iOqa3TIFE7v3cGH1r/4fzwpS1mHEgCZWX19OschXDzDgeppz8Qd8iV1cTeM89sEQMOdd7DsmNpuQdSt3SNDMRd2PmssGrd1dUo8PCKwXATdP4lYBGHzQuhjVKoLiWp+lcH1SweppWVcoxmsF7qwYAB7JgsSPLUywzgp+hIvJbKDu3qki4nxkiSnRm5Sc7zTntr+9YeXaaj50TrnSNml5EVpnup8tlaYik3sJOYcDfXy3SXJJ14BlsRWKtlXpUbaiQmrm41kpIN+Bv9d3SHCm5PZCrv5g+vBvbhH1b2HwnStYcvZK1VrhnvlTl0jZ0Ak716JzowBTW8IJ6B5IfkRksYU3qMBQoKBcsKZfH1Xi++cnGffzOH/B4UWlg0/C+XwhAhF8lTXsYCRQRfJy/piw4OKgsW4Yas1RcJzp5hcoD/t/VFWifCdMUdCE2e6SxHEvxs6XQHFMi+frv8LYO5ArORKwcsKrsU/xYjL5kE2FEq2x16juJqcs6RjzrSInkQWhOzIlBFyiEtr7dxHESooBlgm5ICT0rD9XFevgq5rt3wtbyw81SO+eOjIRk60eluc9JWbdRyw814al9EMEk99xjGVFEtGwwnZ7+VLFiGYFtiA050K55zf3bppeMEa4C3y9Cip8aqP8dGyVqyCe6ahWmy1GHLxk/RMiSsop/C1f0kpnStpji9NfiCpUm5yqq1lU9FcrVwXQ/CReVWAavMhbZo/TDVn/U5/UFohNgYpbSl0On6WUAqOoWEOrtsZ1Soqn4YSBsU6vJ882jy0Dfz2mZykVLVgdNzW74oE95YJb1oG0Pt2OYQD
x-microsoft-antispam:
 BCL:0;ARA:14566002|12121999013|15030799006|15080799012|5062599005|37011999003|41001999006|24021099003|7071999006|4140399003|25010399006|39105399006|31061999003|20031999006|8060799015|8062599012|19110799012|3412199025|4302099013|440099028|102099032|1602099012|40105399003|10035399007|23121099006;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?DrcgeZvI8uXXkN78gNdb8SdrVQ0xAcIeSwXaun4Fjr1n5qZ/FtqOu8LIIA?=
 =?iso-8859-1?Q?Okc7Zjgjqxs1+t+F3ckNEdtSmmp72d5qMoFOH2enOdxDBdgLK61IV+qPkD?=
 =?iso-8859-1?Q?gIyHQ2gy2OpZqHcBVSCH6bEkpYr/S62IP/RKLhussjITwiEFK29jrMj6oj?=
 =?iso-8859-1?Q?ZGzamnjWOnRZN0lx/2RXK/37tDPQnH1Y/0qG/SZk1oKo0M8GTVdtjhdJJC?=
 =?iso-8859-1?Q?iF8ZvOTqi2XDurJNEgDBhhaDL6Ymq1J+hdmCOSb3C04fGP83sWrWGJQifa?=
 =?iso-8859-1?Q?0ATw6MGnuYMvT/ytE8yOZ40KM/a34HbntxCCqCetMYFYL7yozbjK8YCppa?=
 =?iso-8859-1?Q?e75MdcQ+GWkANopzw3c/I+o88v/REBnQd6oz8ZM2V76vAf0eDjq65AYDdR?=
 =?iso-8859-1?Q?wuh4b94LhFmEjlzEcA/53D0+KOERCjbBFlyentQ740jXJprS4YquD2cI+R?=
 =?iso-8859-1?Q?BvV2eDjgPJgDvNeWNLoodwDbsEDQaO2bnjZTxPKib3BUKUa1DhB4zzx67P?=
 =?iso-8859-1?Q?SA0IcD2l+fFTiHKKmHF8ArUMxNpqZF8ygNFo/Ol/AwUOfPF1iwLToZRIUA?=
 =?iso-8859-1?Q?CVKzB5x8id4h5lbtPjGsOzM+2kS25a9k00SFpNQ/lF4buQF0whAuk4VVLF?=
 =?iso-8859-1?Q?sTGqImgZ+WTL44qE0kSqnLQooSLg0n24rn2b7pi2dxR4CmJNwx6DRS9smJ?=
 =?iso-8859-1?Q?w5KoEOiHyF2yhgnwDBlcDUnc1ouygF1Kb1OV86BCABRhxIA+MG6D/a3APj?=
 =?iso-8859-1?Q?lFAjCokTMlx8dg0lozkzifO3rPPJAcErYiGqSft39aDZXp3oYshAK/04rv?=
 =?iso-8859-1?Q?lW/UmFaufBxnD5n+bjfdBJ+ZMQ6pcWYtdw22m3Qyex/sHAzwGnp4EeqhKb?=
 =?iso-8859-1?Q?C/9JVvMGAlcfVn93lCcdoenhBX9bJpb2MT05ekV8sZ+fNFZTPodp5EPJDo?=
 =?iso-8859-1?Q?p6bR3X2V7Pn0NbdycJdbNppzTdh95CeXDblAYCHKLsVjiPjuvrkUbZc88c?=
 =?iso-8859-1?Q?TzDnzTW4JIncAOO9a9o30xXRzzZyPYci/9g/WWOkahInJAqnr452GgOkD/?=
 =?iso-8859-1?Q?p4lxc3eA/umbymmK3MJeeTWIk1ZRx59RswMU4oLA72/5NeJeFYryhnaUJu?=
 =?iso-8859-1?Q?1JioiIBKwVapL+GrhlfQ12PmeLNOCYWNnvfTMMEx7i4ik9Ozuh3+V6WTbq?=
 =?iso-8859-1?Q?dFpaiSjHrCxGG2KZLk7saYBcQrtiEgNso8wocd/fBU9QHglVcftIH/88Sg?=
 =?iso-8859-1?Q?/BId1KYaiYHtOxjcyZb5t6pYIyEWUhHlHJbxKNs+U=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Wz0hD3kuwx0H/g1+lMOwSgW+Y+kbBGh49GUYC/uPfU8z3xsqVPHkqXTDlc?=
 =?iso-8859-1?Q?lUhjzKd0IdURuGkaB1/VDXFWOxuBHoP9uxoaW4SRTlQQHvtLZjLPW1j5D3?=
 =?iso-8859-1?Q?3cfjhM6dYEOdo9bxzK9pbi5QpsiNVY3HaTZUTS3ITotKaVKrbt1qTL5GKr?=
 =?iso-8859-1?Q?wLV6yrej+at/sPLVrLsQzi9E55to+vSQ2SzieByllJw0X7o0ua64t2e5Ko?=
 =?iso-8859-1?Q?hIf1Kx6ou81i1rB4QYkZUtzbSdvs858f7DsJ60ugRL7rFHP/DriXM9cxH/?=
 =?iso-8859-1?Q?/nGGsmIMrzW8a9Sm/YZcLjHE1HwBRlN44oYDVs46keaX/96Hm+msPTko/y?=
 =?iso-8859-1?Q?ry+FWP0Z+tzRz0Wn6ScvhBgeGRjtOPmmx3iCuPgAqPuQ5NFrONrfryoYbe?=
 =?iso-8859-1?Q?OtmOO2ITLqOa9pnR2M9qUqD0MdXJ6tHIUA77j11UK6yPmteY6vHxSM509O?=
 =?iso-8859-1?Q?iVXmla48aiT1eW4hdlqXhb8vJCOVPqVtf46whs8qR23ABjlj/TcFzEuKpV?=
 =?iso-8859-1?Q?fE3eo7dV7GiiZA2vmZxxriLLu9TbUBXohog4Hkwodtw9gLdmDN1OW9iPKY?=
 =?iso-8859-1?Q?XXFE3uzP7xf7XXYfNju2MnH+e146HBMd/d5+WocDkNAcQtFf/cHi0o80ry?=
 =?iso-8859-1?Q?0y3gz7sV5Dku1zbAEgjjb79UklB9ccUUKq5xGI/DORNAmd+s18mwzvcyBq?=
 =?iso-8859-1?Q?e6t/BGZawX1bV23VFFGLmAvSunCrpE+T6KLh9N4essyUH4ABR8Ib+EG1u6?=
 =?iso-8859-1?Q?HIIFrXV+guYDwr/3wsY5t6h7costfJ/h2Bn9XXTudiRP0t5nS4RmexF5AW?=
 =?iso-8859-1?Q?hkYvKB+ZYI6lbJuK6K0hlcqv0myAjnEan7EFdSQF+u1on6Qj7PZmqkMT/e?=
 =?iso-8859-1?Q?MXlGWoF1h5kL2i3z7I/j+wCoHOYSDz9X2K7AjZP8xI44MS/wYNB2JqpbuK?=
 =?iso-8859-1?Q?Atl3mLmlgh53V13T8Ztz7g+yO70E5YE+QC4DuMkmEDhBT8yUaAFbKa5MNc?=
 =?iso-8859-1?Q?oZpFQHlryNvSna80cQgbztk3crcet2wcqL4IEBuWXxivV5k4cQQSam5kA6?=
 =?iso-8859-1?Q?+lGGGYs8dlwkfMngrBl6zl/slcAsMugUn4uWKKEO6sLqm3RfQt7uFCmRe4?=
 =?iso-8859-1?Q?8sFnW1oiz3C42cHYQl2q0yhVAGnRwgMlddfz76ieZkKCsmUdcAXaUl1UyL?=
 =?iso-8859-1?Q?V3O23NE/6eI/rKVQvpGKJT9SVxN7GgiYD3aRP2rg87tKlP1OZM86drDXr/?=
 =?iso-8859-1?Q?DO9PRIfrNo+DB3RdXh7PI9/2Tu5qsYaJWnsdW4b+oTFgy/qjtmm5XyNRDu?=
 =?iso-8859-1?Q?uQTqP2dW2WtguEgGtubVtdtMyF93yNAprPs799y1qMfgJ37X57nrrwZH8e?=
 =?iso-8859-1?Q?OrQU3o1/wRqzARk/8+w61bdwcfH2vm7Hqkj7+2Sk6jbTM/3jXz3Yhhm2rr?=
 =?iso-8859-1?Q?aKqvVrQEF4fqrzMd?=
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB16909.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: cd96cf61-417e-4c6a-745e-08df513079ba
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 11:27:55.1902
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16472

Hi Lorenzo,=0A=
=0A=
I'm trying to get per-flow packet/byte counters for hardware-offloaded=0A=
traffic on a Gemtek W1700K (AN7581 + MT7996), so that nlbwmon can=0A=
account for it. With CONFIG_NET_AIROHA_FLOW_STATS=3Dy, the NPU rejects=0A=
PPE_FUNC_SET_WAIT_FLOW_STATS_SETUP, airoha_npu_ppe_stats_setup()=0A=
returns -EINVAL and airoha_ppe_offload_setup() gives up, so PPE offload=0A=
never starts.=0A=
=0A=
It then keeps retrying. eth->npu is only set when setup succeeds, so=0A=
airoha_ppe_setup_tc_block_cb() runs the whole setup again for every=0A=
flow command it gets, FLOW_CLS_STATS included. nf_flowtable leaves=0A=
NF_FLOW_HW set on flows whose offload failed, so its gc sends a stats=0A=
request for each of them every second, and flow_offload_refresh()=0A=
requeues FLOW_CLS_REPLACE while packets are flowing. So every active=0A=
flow re-runs HWNAT init and the stats request on the NPU about once a=0A=
second. The unpatched driver does this silently. I added a dev_warn()=0A=
at the failure point, and dmesg filled up with this warning from=0A=
airoha-npu 1e900000.npu:=0A=
=0A=
  NPU flow statistics setup failed: -22; PPE offload setup aborted=0A=
=0A=
The firmware is the unmodified MT7996 pair from linux-firmware=0A=
(SHA-256):=0A=
=0A=
  airoha/en7581_MT7996_npu_rv32.bin=0A=
    e743d1b59a9ca6d043e38ff71075e8d28702a104b94abb17a4035514efda4643=0A=
  airoha/en7581_MT7996_npu_data.bin=0A=
    61a75afb052feed2ceb2f3023e16f50317c05c78f9c8e564bf01924ce39c7ec1=0A=
=0A=
Neither file has changed since commit 1043c0303910 ("linux-firmware:=0A=
Add firmware for airoha-npu-7581 driver used for MT7990 offloading"),=0A=
so this is the current MT7996 firmware, not an old one.=0A=
=0A=
To find out why the request is rejected, I disassembled the firmware.=0A=
The PPE set dispatcher (rv32 offset 0x60a8) sends command 4 to=0A=
0x84005df2, and this is the whole handler:=0A=
=0A=
  5df2: 4501    li   a0, 0=0A=
  5df4: 8082    ret=0A=
=0A=
The dispatcher treats a zero return as failure, so this command fails=0A=
whatever the request contains. I also checked whether stats setup had=0A=
moved to another command ID. It hasn't: the dispatcher only accepts=0A=
IDs 1-5 (1 and 2 are HWNAT init/deinit, 3 is the SRAM entry API, 5=0A=
only prints "L4S not support!!!"), and none of them takes a counter=0A=
buffer.=0A=
=0A=
The generic EN7581 firmware (the one used with MT7992) does have a=0A=
real command 4 handler. It stores the host counter buffer address,=0A=
writes the NPU counter address into the reply and returns success. (I=0A=
haven't tried that firmware on the MT7996 board.) So it looks like=0A=
flow stats were left out of the MT7996 build.=0A=
=0A=
Is that intentional? If so, is an MT7996 firmware with flow stats=0A=
support planned, and would it need driver or ABI changes?=0A=
=0A=
In the v4 thread for "net: airoha: keep PPE offload when NPU refuses=0A=
flow stats" [1], the question came up whether firmware without flow=0A=
stats is just old firmware or something Airoha ships. The MT7996=0A=
firmware is the second case: it is the newest file for this chip, and=0A=
its flow stats setup is a stub. I've Cc'd Chad and Sayantan, who=0A=
wrote that patch.=0A=
=0A=
That patch would let setup carry on past the refusal and set eth->npu,=0A=
which would also end the retry loop. But the offloaded traffic would=0A=
still have no counters, and counters are what I need. Separately, any=0A=
other setup error that doesn't go away would still cause the same=0A=
per-flow retries, so some kind of backoff might be worth having.=0A=
=0A=
For now I've rebuilt without CONFIG_NET_AIROHA_FLOW_STATS, and I keep=0A=
hardware flow offload disabled when I need accurate accounting.=0A=
=0A=
Setup:=0A=
=0A=
  - Gemtek W1700K, AN7581 + MT7996=0A=
  - self-built ImmortalWrt snapshot r38159-4765b65762, Linux 6.18.60=0A=
  - mt76 at 0936617dc529=0A=
  - local patches: the debug patch above (the dev_warn() plus a=0A=
    zero-address check, both after the mailbox call returns) and a=0A=
    port of MediaTek's CSI vendor command for mt7996=0A=
=0A=
I haven't tried a mainline kernel. The firmware handler ignores the=0A=
request fields, so I'd expect the same result there. I can send the=0A=
kernel config and the local patches if they would help.=0A=
=0A=
[1] https://lore.kernel.org/r/20261021100423.9159-1-sayantann11@gmail.com=
=0A=
=0A=
Thanks,=0A=
=0A=
Zhaowei Wang=
