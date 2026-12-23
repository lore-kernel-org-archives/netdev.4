Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.159
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798023190;
	b=4/6vNMPf5PFtrqKv5D2aF7kFMW7MtG5Tc1Ns4uNLgmJzkX+4iBZec9SSYTj97XdNe9w/
	 xkG4MObR4Q81504NbTKtkXSboTTPNuqt/kLYqsvWskyvpkJbAGtH2wVDs8Tb4I6M1yX4u
	 ake760sq6ekygXoAvXRk8J8nCFMzcaXw+NNd/LxPm9EjRXdxoIwb/4WF+084ep5cTO8ZX
	 n7PlC2du75h0gUKni4en9CoLhzL1MuoeudCCQUXO2ydUEtE16WnBf/sR+4+x32ofWNwKu
	 velnU3vVAodkYwHumOFLfjHXRwT/7H7pyfC9pCqArca1blBJzvWRTZnAKs5wk6ZZieg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023190;
	h=DMARC-Filter:Received:X-TM-MAIL-RECEIVED-TIME:X-TM-MAIL-UUID:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-TM-AS-ERS:
	 X-TMASE-Version:X-TMASE-Result:X-TMASE-MatchedRID:X-TMASE-XGENCLOUD:
	 X-TM-Addin-Auth:X-TM-Addin-ProductCode:X-TM-Deliver-Signature;
	bh=0A64WHYk+uSZ/8NUOOORGsU9ICjmdUHKlK0auhN3j6I=;
	b=xeVWkdwbkRebLDIwS1WuGEyB/HXmvdJx0rLXt0zKOCiGLh5RDYfcM/CsSn5ZZFB2MuAj
	 iLAKcdDPKB6sD4kvMMLF2NqmEDHYbm4rFIZ+kK2+8dd3fEGYt76tOKXdeVH0V5TSHCYnM
	 Ee4V3lRe4/f7tm1D3h2+UNB7JQaSxDeN15Fmv9g/14jhGk3XJnAwXQ3ID9ViAB2Tj1nUW
	 NTtiDn86nTtXE9tM+EKVKQ5iVmh1UL3BM6Sqpj8XMRLzQhv1b09on22nOnAXPNPh9he02
	 w/rWdqXTgcYV4lL8Qp7BgmQD/ZWja+5lXFjmP9qDzq40uhUgihdZUnjGELO5hcOInfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=electrifex.com;
	spf=pass smtp.mailfrom=electrifex.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.159
Received: from repost.tmes-in.trendmicro.com (repost.tmes-in.trendmicro.com [3.110.59.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21EF606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 10:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=electrifex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=electrifex.com
Received: from 40.107.57.138_.trendmicro.com (unknown [172.26.33.163])
	by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 8E8EDC000A56;
	Wed, 23 Dec 2026 10:53:01 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1798023176.997000
X-TM-MAIL-UUID: ff5204b7-ebf3-48d0-8217-3bb1651e6a44
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown [40.107.57.138])
	by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id F3ABBC00042B;
	Wed, 23 Dec 2026 10:52:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ij7MygUqcsWL2pc+G1tauSCwvdDEuQgCe4SBFilgmOjicbUw7mux3Qfe17tKT1khfZPKQo8AdghdJBpTI5r6ehmMKZlpzdYykH1x/vbsUv6Bq7cN4ZpGqW09W3ZUjncveckhjrAV5utf3tezjZmS4GcSey4XuFd94me17NXgbXFgXAVDoQnE2gdlmbekAMqpb6IZUXPkFFgL46eGQE3y3PfxPfekwnqY5ejyvJpa9p/O2/mU5WV7HeGFoekFpl3VD7uwa7uqmys1cs5K9fGPQFcMPKB/BHNyuXvhye8QNbVb7omH1GmmdZUqSwbEdNUIpljNQnVigvhaGLLpu2laXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0A64WHYk+uSZ/8NUOOORGsU9ICjmdUHKlK0auhN3j6I=;
 b=JfS6X8XKjMiCSYjwvADcRY5c4jU7OBzL7e1/Grwqm6lMcXaXG6/KRAUcll4GcwvJSYY3W6Z0MCMPTyODOKiW1IY3iD6iCRc5Mh8tTme18oj5eegOty6DP7bPe23AsrPDGSdB5QL3TTArEzI8Qk6wJELTsuEEZykVxM8UESn/dnWsiZP6XLbav+Ijb51ZUFE/10P5IhUhhNH9h811NBvC9sFhn5kQpnSOM+qZQbU+lWI3v51OmZ3n1UhBWkeS6cHFTW3VIzQALZKg6l4hFmXrVz1sq/Hfm/aGWZjKjaE0Aa+qi2eWOlkJ0R3AggnA3hgB59Ok4ikFbfd1QT7tP210+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by MA0PR01MB6030.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:49::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 10:52:54 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 10:52:54 +0000
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Nazim Amirul
	<muhammad.nazim.amirul.nazle.asmade@altera.com>, Rohan G Thomas
	<rohan.g.thomas@altera.com>, Jakub Raczynski <j.raczynski@samsung.com>,
	"mcoquelin.stm32@gmail.com" <mcoquelin.stm32@gmail.com>,
	"alexandre.torgue@foss.st.com" <alexandre.torgue@foss.st.com>
Subject: [PATCH net] net: stmmac: reset the flow action before parsing it
Thread-Topic: [PATCH net] net: stmmac: reset the flow action before parsing it
Thread-Index: AQHdksfP20wE8srf0UWWmDv6tjfeCw==
Date: Wed, 23 Dec 2026 10:52:54 +0000
Message-ID:
 <MA0PR01MB9217AA53B80DEE7EFAA09B3DFD27A@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|MA0PR01MB6030:EE_
x-ms-office365-filtering-correlation-id: a6b4286a-78ae-481c-63f6-08df60e2e608
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|56012099006|5023799004|3023799007|38070700021|18002099003|261022105027099003|261022075727099003|261009223327099003|261021121427099003|261026140227099003|261009221227099003|261102123227099003|261009223027099003|261009221727099003|261009220027099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 Acdf6tPJAPf7wFUhqygpFMysQw1zp7Vf0EESonK66uxz6FMG0XuhQlwVCz9IYIYOrqYvYlbBmWYIUi7Yg69CmEfo8O8nNpeZ8pHAH4eiAKs6HfkCbrxWOiDuIZbtKHwBiB3vmrJ9btuBrR40wuYbjUgWDYaEByKTEmkBQ8XzFJiAo4BrE34UkUYO1GXYntfzhsz950ssUWYowTxktytxvvW7RAL4BI11oZaYdBWh+H6WgCLeNdC1iBdmAE0aer+1WxSfqCq6pnUiOdqanV3qexW9QYEiNwjeVe4Iu3hwDPQJHsTs5mNaLTg0lqfbL0rh8VleSwSt5hIM2jlHCknkfHNPg8+4wXarflFIuiH5fQW/gLPK6YtR00BWg0xZvRfU1/v1q1WI8HMnzstYh1aYZqehVYva5ynFKSU2rM7l1X51dEbDVuQpJWNonY141bHJDBuK2CbJg/yhFXglYBHEjrX33SnAC6cGoA6vjG7/AlFr8tBzFLqNXqSqAFOLTNjXy1AHajDzT02V81fcR4czC2QXc0ySwssCxUS47avNLQA03NJOqDzzeWHRz0A+QqRR5gGSJ0lfb1ZfaKS87M9qG/ay/6q9n6HYFa+c0swC2kdLnmZopE/CBqonUYe0vL5zLbkCxaG6rRQtg3w7YQiwGVuTtqIp35O8yya74JHRxRSEpbVUNI0keuX9oeS2f07nD9W4yG9vPxcd7lk2UyhE5A==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(56012099006)(5023799004)(3023799007)(38070700021)(18002099003)(261022105027099003)(261022075727099003)(261009223327099003)(261021121427099003)(261026140227099003)(261009221227099003)(261102123227099003)(261009223027099003)(261009221727099003)(261009220027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?DRAuIdp0wpupUU6499Ut/JdlucoxV/Jel/aTZJgdio8UgeUo/Fmnwu8ySM?=
 =?iso-8859-1?Q?X5aGiGidB0f1M2CR1h8KZSH0BDMU6p8nX9OQRQ5Aq3KTPivmghhzBiK1Q7?=
 =?iso-8859-1?Q?1cfhUiz+3ES+gQ+d+GL1Wye3wRQvPqiUYQuf6DOXxVBjIiRlDlHKzgL3QH?=
 =?iso-8859-1?Q?AbDQ/WsdsglAY8B4C/nyaiL4DATyIvMXECwy1bhf+lKPXHJxlT4Bc7NPOL?=
 =?iso-8859-1?Q?luNNqdhtHTwT34cVHocUiK3JkNO6bJMlZZ5GVoZ8svxgOlUlyHHFU7Xve/?=
 =?iso-8859-1?Q?w+G4LEcMLDG5nyEtxElPOd5SV4/L/U5KjqoUSDlsU3oElZnQnaBthxTb25?=
 =?iso-8859-1?Q?fguB5VLbenKLWv6geQaxJ1ou8lpA5AdkLHEDmZU2XQZ/0twvHVnFN1aN5k?=
 =?iso-8859-1?Q?nOZhc5CKR79UqVYXQdrfaSBneptk2LREnmizBDXvu70YyGMc1ExpYrG72I?=
 =?iso-8859-1?Q?7wkXAmjWjNbA+g9rJK3mjDurWTyOzd5PR+j3AieEEoA7JVmFtpVWptSbE7?=
 =?iso-8859-1?Q?iy4Hlk1AsUlrcCMx7TNrt7W2lNoueIVA/u0viX9g6KOPSmkMRmGHD6K5AN?=
 =?iso-8859-1?Q?1y7ZJZAMNYZLzU3bariqKTt2iR6POrN83yOj3THJ+HiiXwxGd5DDHQdY9R?=
 =?iso-8859-1?Q?tUE3jl/LHWJ6J3txOgceVdim4rtvCuitYSq3KGopps5humbksfdCzSKMc2?=
 =?iso-8859-1?Q?XYCWe4Ly1GRh75b0NK4FH91chSi7O9yl3C89bvp0XcYHwE/1gv9OR+bagO?=
 =?iso-8859-1?Q?z2ZdboiAQgBMFO/sOX6uLQFCT3WnpV2Xwi1XAGdNRDsGUggPoIwMGCCbrl?=
 =?iso-8859-1?Q?4c2phAID5q8zgJNLoXKgqZAZZKtATID4gBXisuj24cEbWArvPAcvk4SeFi?=
 =?iso-8859-1?Q?dnTALegLJKFa7rfFPz2eHQmrQ7M00F1Pjb2nxDB2SkyvEylSuDTW6OnTmd?=
 =?iso-8859-1?Q?Y6ONWW5VtmLqlvvcrPgsCKwtkaN1c35e/C+1SG581yF2miugYfHZFAuQ0S?=
 =?iso-8859-1?Q?4MaaVGXIjzu8F7fmm0eOsyHQjn/npX//J4EgGmWdIomnPx7uu0n3O1E9WG?=
 =?iso-8859-1?Q?SO1s52Xg1uq3Av3LdTLR7oDoDTS+0rAiMB+LZvivmyKqrDdbuKU6WUCnlx?=
 =?iso-8859-1?Q?DUDc3EZYQk0aUIWvdkPn+ndFf6iIRNV8gRPEbGUCMQIWT07n9AewOK8BPE?=
 =?iso-8859-1?Q?W0ALV43fi5LI1RVnhmb8TWeDzaHXqPOkA1LGOM/noXGNG3kVANxWuAM/zw?=
 =?iso-8859-1?Q?N3RezEqgEhQajRJLC4FnridfoitI/P+3T24QLThOss8bDp0QXirhMl6EOw?=
 =?iso-8859-1?Q?yEFxXRpRCAXyQSNrfAn9V/qUuo2gnEmpoSqbNe0DE1fPTgaGIsrIn1V4Cj?=
 =?iso-8859-1?Q?v88C497AKf35g5iHPfh/RQ9EgPD7je9pG46rT+fIn0b5JVVH6IhmPAzMf8?=
 =?iso-8859-1?Q?/WeKj5tSSOBjyxJD8qnfJO2pZdDmEkDE6ExBFY8LyNUVg8y2Qsujx3SRrU?=
 =?iso-8859-1?Q?nuGLKF06nCYkzgLUBN/enMV89opg7/3e4MqGdTwR4auW9+BUGI6+jD4p2f?=
 =?iso-8859-1?Q?ppCuCNDfCOLU3EKCoHkYMAVuQc6dIx4XB/tDDELHdnCwJ4kWi7/lfHfrH6?=
 =?iso-8859-1?Q?Anp1SziGJhAxf0JPKFlcGpqr/z4ntTdHXfUK4mLuIxkJoHNsNt+Hr6wq/o?=
 =?iso-8859-1?Q?P29q6LE+PFCREiUjb5xeIsQx06LwueK8abgs7jmKAHyUYmLVbLIEz+a02o?=
 =?iso-8859-1?Q?Bo1w3O6KYXrg7fI6c2LF0BfIoCgmuUvJS2wSb5Jq0KhtT3r6uuc5uPEvNE?=
 =?iso-8859-1?Q?pBu1yidSYQjg4Dby6d9LIUKW3phc+CeCC0kEgIuylhb32ox0BvdW?=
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
X-Exchange-RoutingPolicyChecked:
	EieecFzXNGCQ7l3Aa11ZwWVHgUTK84t7UW3oJD35vgNOrRKsFc7pHxyy7R1ZAw3pjz6X0AxlsFE4ais+0EG9w6lDTQA8e1owr7DCpgAXKceSH8U8zj5yIzfObak2jvkE6BXSCmPvfF4Jm/VGx5vztHk6bE/HUBEG4OLF8lVV3nrUl85RL16zSnrJ3riZeBcAab3Axo49Z52OyXzJUVdZRjHLK4TABZSPxNgy3jXMEOJmxe4mLhWzAqazNIf37+/ibgHjk8/C9fXUcJMKz96etQoQAeuRHB5hjSKPyIYTzt5h00fUsDkDR6T96iCfdtvtb9PV+fzc3AyoaA7FeEOdBw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	IT4CQfdiKxXkfnVrY+iwxO9J3zF+i7tJ8D+UzaewU1/ZNKYeUpNzJW6VsTxTzVxDzgk5zB5ySghnfrk6mu4tf0D5/eUjLcj/Sx/ghdkxg9kvLhHDAvN8pwRmCDfl81+64X0FuwfHwiuDx/Dl9K5Z1sd70vrejVUwPY8bBUsPgrX11w6+Izswq23mS7clefQraEaou4BT3X4d8wkJ5+spvU4PTlVbwFfT6gFXvuLR6Nkp2/cBAgqxnfe2sP0K6OznaL/QiRuNRd3wHSUeyprvLvzDVsIUaI72Ag81rwEUuDxrCYYnWyXb4mXn7fGC5VCFj5NdICgx3XdEp3Od7DfLqvfKBUEjOjx2NpXWWnAgD49YvUglURgh1ObH25FS7tP8ZvNnInF/56dHdN9id4EakBkhAXhhb2e4Jop2sp/EOSseze/JbWRlHxh2bMpLGeCF+5PzBG6sWKRhdP+VBp1St5u1b/+tqF0qPf06j4xP3Ba8gwE7snVgZfWmVELtksCyksqCL8eKUe7ahreX92Ld3Xskj5delwOt339ZihKqiQEQBcznjEgW52Ug6P4kcV9VfpgJibD+eMehi1zDbCbA8Is8FPvKKOtwlVecqrSQUk4=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a6b4286a-78ae-481c-63f6-08df60e2e608
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 10:52:54.7692
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pep1hbTB44/6adAiynhk5T+905O3ubxvNDJumZkqRLSJmw2w3DNs0HTnplhccUyFveOCYIuV4+Y9wS/YStpqHznKJCfwW6X3YrCCbnciZ3U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA0PR01MB6030
X-TM-AS-ERS: 40.107.57.138-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30398.007
X-TMASE-Result: 10--0.885000-7.000000
X-TMASE-MatchedRID: 1e4GURu5ZSkm6W0B8rdIYz4zJKoi4/aMQahV9NsL7Q/vrdTNgTN1cEm6
	zKX/LJcmJdmzs47nfM2ASOYKNKkffII/FTsTYO4LAZiMK6zpatVxgwIs4Z0XUnTn3uYVmu6IuOe
	+7SbQNCU1q1z7mCYI9BKUvdryfsCXBvfy2eqmIekgNdPS3TDRY2StUhdkd3nY5TQA00qx4JXqZ0
	Wv0mYJF+xTyTdFFz585RN50ieMXjOJHPiCScEioBxNoswiMvs7DYubAdPuL6fW6I4Shu1jquihC
	Tu0kel4rOgtKN46VjcLgXaeIFHdZeerSjt0aAEbgngGSNsNcydaOxpgjiWHdYsAMg/4cQi8AGSS
	b/zFaZsDAsxTbY4q/qqVkH52vjqn9RXmXp4sW5+OqmVZwOVyfg==
X-TMASE-XGENCLOUD: f1b49c7c-bfe4-49d7-8e44-2f4d4eb8962b-0-0-200-0
X-TM-Addin-Auth: y04/a8w6nb/1kdSOshm5w6/sp7zPoCa7zAfi5LQWi9xgKvvBpBtl9F5zv2r
	Wz+WtsyWzm0bYLHut444aNfW9J3+XeP6eUYIFm8LjdEvCJjfm5iL8zT8HRthhFgqJBWIjCJ+ewF
	gIpmR25U165YKxwkSAE66pP7HNuVzYK0djoNxA++piudtP7S7pyzF0ub2qjFZYZhnZVn2WMdnvM
	rqRdRzz93y8ZmuKOgRXc5tTrQm5tqozifnFUS1y4O9kryXC4RmAQnzV2TAwEAAOrtH5zi5u7eQw
	t1z28RJp/j5cCnrVb+J0dQ3uvwonrDcY5yXbcm6lwKC2IlX8WfwJm5H+Ug==.MSyEWKMAvjFAUs
	jm7mklkWVYxoypi7yvDgUn4a2J/Ihko/pex+1RC0W1MPR1wJt7ikwqJq7ixCQdzR+E8rLpZZ9c4
	kWccCsexCgeJ0qOF3FLK0c/emNguoqJje83pjTw+pn4WkdKnPPt7jx8hfDhNJkHDdNtK06dfxLo
	EEEPumVRtCaGkEQmF9tEAMrVGeDh2VOKlZ+REit76HwidU24aO+qGS14ApFb6abnoEuKvvnO7Rq
	KKPMSJbBBo44VrZdrAnZFDYD0k4GnrJL1XDkBaIxCPGF5WdkyHP7C7LrVjbCTC56Y6UE4YYlgq9
	jCkLphweu0fsh46QqUu5PZo6XIGQ==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: C53AF0E0B5DFA4A6C8C93D53F43C6335

tc_parse_flow_actions() only sets STMMAC_FLOW_ACTION_DROP in=0A=
entry->action and never clears it. Since commit 5536d7c84363 ("net:=0A=
stmmac: fix l3l4 filter rejecting unsupported offload requests"),=0A=
tc_add_flow() returns early when tc_add_basic_flow() rejects a drop=0A=
rule, e.g. ICMP or IPv6, leaving the parsed DROP on the free entry. The=0A=
next L3/L4 rule in that entry then gets the inverse match bits, even=0A=
with "action pass". Without skip_sw the rejection is not reported.=0A=
=0A=
Reset entry->action before parsing the actions.=0A=
=0A=
Found by an AI code review agent. Reproduced without instrumentation=0A=
on an ADSP-SC598 EZ-KIT (snps,dwmac-5.20), with eth0 up, hw-tc-offload=0A=
on and an ingress qdisc:=0A=
=0A=
  tc filter add dev eth0 ingress protocol ip flower skip_sw \=0A=
          ip_proto icmp action drop              # rejected=0A=
  tc filter add dev eth0 ingress protocol ip flower skip_sw \=0A=
          ip_proto udp dst_port 5001 action pass=0A=
=0A=
devmem then shows GMAC_L3L4_CTRL(0) =3D 0x00310000 (L4DPIM0 set, as for a=
=0A=
drop rule), and 0x00110000 with this patch. "ethtool -t" passes as before.=
=0A=
Kernel selftests were not run.=0A=
=0A=
Fixes: 5536d7c84363 ("net: stmmac: fix l3l4 filter rejecting unsupported of=
fload requests")=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
Also checked with an IPv6 rule, without skip_sw, with an L3 rule and on=0A=
the second filter entry. Traffic through a pass rule and XGMAC were not=0A=
tested.=0A=
=0A=
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c | 2 ++=0A=
 1 file changed, 2 insertions(+)=0A=
=0A=
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/=
ethernet/stmicro/stmmac/stmmac_tc.c=0A=
index 5df6ef1dd438..b1124fad3939 100644=0A=
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c=0A=
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c=0A=
@@ -424,6 +424,8 @@ static int tc_parse_flow_actions(struct stmmac_priv *pr=
iv,=0A=
 	struct flow_action_entry *act;=0A=
 	int i;=0A=
 =0A=
+	entry->action =3D 0;=0A=
+=0A=
 	if (!flow_action_has_entries(action))=0A=
 		return -EINVAL;=0A=
 =0A=
=0A=
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb=0A=
-- =0A=
2.53.0=0A=
