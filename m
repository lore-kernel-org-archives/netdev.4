Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796347652;
	b=P6vC27eEqZ1aFy1OH6FElQLI1rECk+JfnfC9Fo/0M1Bxpb0cdEfaQ5OvFHJgsOR1HHuh
	 SGh0tpDib5Bdu9lTFxLp/FY9Rqf/2OPSM2N7kxRqPR7cJ73lPw37KOiN/hI4UxAoBTtAM
	 lc/oS0mqwxIIiva4QBOt3mGu1+qF3EpXqQ5VvYGgKnpvkiZ3AWJKMuV2oC2oBWuL97ZJG
	 8e5fDWrPQuQJwYPhg3AQ4SsZxzwWDocsRHtUpea8ZiId65veH21CeZJW8H+a4V7qsTWo3
	 nAtmwza4WD35XJBBmJ8+5PggSIMgTi13Qj5be7JvTvYJCptk9Rh4AAo21amPASTS6MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347652;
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
	bh=7qG+1qVIrMt55LPPppSf8hpOxwRyXQm+Y6t23mAF4Q0=;
	b=gvOSfCURBe7o+9bDPXNaAAD3H6+adIITdEGOr8N2vqyFtgLsG56RJc1alqJDF8R1IUoe
	 j/ruagqpA1IS9Nxh6/V2e+dV585c9n3ACUFnCbiQGA/heYGguyVdgD5fLrl0ye3RcpKbc
	 Z0z05UEPLTQW3mTA8F7qbAqpHCMQGrJ/WXFea7iu5x+2cmJE31QHfAXl6LlZsMyNaPgPB
	 vbwlNazeg8S/0/ivVBxGbrJCKz0llyftpAKFSSqFwvj0CJC7DhWFyX6jHoEYwjCo2Gg/U
	 2RHWaIojXHgRE08kWeMMZP4XzZ4lDaGz+a50rkvaz/OKLiniWJGUqKjxI2A3nPmoEUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=PGfsr1UG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.32
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011032.outbound.protection.outlook.com [40.107.130.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F62F606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 01:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F62F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=PGfsr1UG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aUwvbbNiNvwg/rXYzo4jKa2TfvJEu7R4hx+w1rJaQp6OL2UkZPd6yPh8dIvcu7s1s1oOKH340fFg/oewdY43g3O5ssE6dOECzpeuLyNoxsL64Kb3OJ9dwFrGUaAD2KKxaUde9hWhVcXB+qfSWhX1GVx28rrKZZvadneg65WSZcYP+BmsXL2TICUFPodm4k2udqP3oIJWcoeQesJk5MvgUoj9uYvJaa6haD9mj88QYChysRDsOnWZrY3IYWWgzeXCeQjB1kDp9zRMFgyYjaL5uYBo4/3kO0OMJPa1CeLOqBkAifM3wPxX5qC9sfQq6uDGKDDUvNGkeLXcxlwnWDLz8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7qG+1qVIrMt55LPPppSf8hpOxwRyXQm+Y6t23mAF4Q0=;
 b=FxGKd1k/2FkufjgCGRBHorVx3WQrwvpYmsTKKGxNxrI50172vy6u3xZsOtZXpXZt+8T73Bb6jmuuALadU9pZ0cyc4iJFyCFbxmtxSdz81hp28HWgvDfxi6ozrEnalDil67IcQ0Y5g7t27w9dWLrfo53synBZ0vPrRtbcXKiKR0UZ+rZ6pGMxnj/iqWl2fJCneLUsZ4XoJv5/+q+bH7Kam1qDWoQzzTbe4/ofGsLQouU6VnODp+KCV6v14m7Qhy0WXdHjH3RUvEci2GcsQhleUrD7K0RjI7EwucbosMKK3Jw4Zn0hwDL/w+tDGpZ+zWv5jhw3v0gFL9NYp+trhpyLjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7qG+1qVIrMt55LPPppSf8hpOxwRyXQm+Y6t23mAF4Q0=;
 b=PGfsr1UGukI8Z/k/CNiqJ1Xw+PH/fMcMIT+JAqot7KRdpvwAPYMbejdl6vyeRvDKRPnnd7D13EMPh0Qd69nj5kNI2dGQ1IbQ/0SXPlr5BkWyNx2x/6fVtMTyGhs7F40D0lqP5IObyDyfa52Zux98aMImtPKHYhZPq79JEl6MTapnVh+9MwWG4GHyrxG/BBOXsUU4uXCq70j+d7azEiZjAEXrrpIAqi7vf+uOpMg48ykGdhj1VCdBpfzxd4rDDO101B+pWRB4gSM6uvMaDRfQCsDz9fWFQNP/ziUmajA2cQQphZHJACNrwmMksuaaRIb5pkE3GxTXufceKFcxqH3GcA==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by VI0P189MB3476.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:2cf::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 01:27:27 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 01:27:27 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Andrew Stellman <bugs@stellman-greene.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "David S. Miller"
	<davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet
	<edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jon Maloy
	<jmaloy@redhat.com>, Simon Horman <horms@kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, Willem de Bruijn
	<willemb@google.com>
Subject: Re: [PATCH net v2 2/2] tipc: reject SYN sent from a
 connection-oriented socket to a datagram server
Thread-Topic: [PATCH net v2 2/2] tipc: reject SYN sent from a
 connection-oriented socket to a datagram server
Thread-Index: AQHdg4cHvpO+Rk/EokOGyu1kMBiv7bdME1SAgAABuAY=
Date: Fri, 4 Dec 2026 01:27:26 +0000
Message-ID:
 <AM7P189MB11376488FCCF07DDF530AB9AC64A2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261204003240.63452-1-tung.quang.nguyen@est.tech>
 <20261204003240.63452-3-tung.quang.nguyen@est.tech>
 <20261204011713.38929-1-bugs@stellman-greene.com>
In-Reply-To: <20261204011713.38929-1-bugs@stellman-greene.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|VI0P189MB3476:EE_
x-ms-office365-filtering-correlation-id: f97b44a1-8102-452a-7717-08df51a5c1a0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|7416014|56012099006|18002099003|22082099003|38070700021|261022075727099003|261026121527099003|10067099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 7qFGqluY8wN3ao5jh9rYrLqIyhr6magCayE9IAOwwJLB6gy875oiJqhtsBtea7bHc0TsXTrYYby9IH97KnbYKNWNsifCVfV6ZM1oNwAjN516bCzdFC+rqAgAdNLly7nFXNApGpWEb48c/qpk/O09VoLveRe4jQfwVVCsVJwZgGzEpcLtSiuAV8jr3RaXvs6vesKamFeql9g502QZZnY+mEzw4yL/Kn6/MPmYqI1daMwDb0QXpxpFmTEH7b20W0rPN4549gPsMYDRBUNUHzkiQqd4YM1XKzVagK8dno2PWug5isI63HgjyYisDzRvSr4vinkIfc/OXIqpYVN+2HlBU4m84g82XQ4xuJyrIgqWaDEB4XPLnAzmTO12jCkXJSicbS87+ZzxmXJymFBttvW/z0+UTQtPDjOjJ+se6d+AU054WsM+HOkAtFaejCZKdCGBIf8XCydgzvsX2QjUKbF4NNB9JqeimkEcu43E+Ibv+oMNKqkZ7Pcl8NwmlU4tZZFiQYYblpCdZtULLeHqjw2WPS2eLQsM6MZmU8c3GekDYZQmMEIN9M6vPv8rOZ/3VOOZMOtTot2Zli7HdojsIhiBiREEvoLsYiC4TkOTaXvF3YZ3kBQDMw183Sj9s4xff+93CxZ7WqhN6NAaLXTZBCKkf3aQ0l2wfbJ8mffemb3flrF32TygUD0ECpLPu1soSJv9EhJQNcn2ZKdi38hKtyOH7g==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(7416014)(56012099006)(18002099003)(22082099003)(38070700021)(261022075727099003)(261026121527099003)(10067099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?OkDuNEMAOwivxDbt7wJWtbIXH17HaOlec+M8ZQPgl6i8WVd29K8eMx/bv2?=
 =?iso-8859-1?Q?7ZUnKpqVNellWpgWQ4gRMD1PNINN4hGlGfpgJlNaQyKtum3oGuqvbLYwa6?=
 =?iso-8859-1?Q?pDy/b9Cvd5g7x0Ykm/1E5214fcRnOKb9Hzph3fpNkxhfBFslGsjAEqfwVF?=
 =?iso-8859-1?Q?g52K3+KKmL5LRCkEx1Y/lpnApUWG2Pp0L0jhjvhD+p9eH8zQhLJh7kiLSR?=
 =?iso-8859-1?Q?Q1fGv+rcuZ3ht1SgIkBnWZkNs5Zo7kHggYDs37Vxuqz9/RHl+SQBQDiT5G?=
 =?iso-8859-1?Q?KI8OYiSeYX3GgSw0+rSMr6ouUOiJTOq4DF2jlc3Q8QVXHNpLWPQ3SdvrSB?=
 =?iso-8859-1?Q?1nxjYEns+mxBghxWg+rb0RkexoPwiDRc8TMLyYg8kXOPnYidttD0+6XBh5?=
 =?iso-8859-1?Q?+dLWOmF2GsFxLbbvJXkenK+HzqcfS0CTeNHh1981EUZohUZxkaYoco36Ze?=
 =?iso-8859-1?Q?4A0hONO9jq0vvIvif2aA+tVyV8GU2Mbqf1VtlZFjVu9aZsxIp9mjip6ui+?=
 =?iso-8859-1?Q?pJeKmorhqBUPHoXG2vm7gsTFO4fqBUtyDygI7+5O48Uu6FgUa1bnRbVejP?=
 =?iso-8859-1?Q?I5Eryr003VLjy9uXhSXu28MikRwfCEL02TWtKSVbaLDFUVn4aPNxU/crcK?=
 =?iso-8859-1?Q?KlJR+y6P7Fgkmqi2XRWWB2O/jOUTgoEdOoVLiNZ60JAGTmyuHey5cWL5jd?=
 =?iso-8859-1?Q?WJnktpVnsdfyLyXEZEn/V6m1M+N/U+AsooHtc5Iw08WEVaQ5DbynDaVbPk?=
 =?iso-8859-1?Q?c+WcrOmABwZZTOG5sMRnvpwwEuo09l92WcDZkOy7UsgOMis42AyW6cnV7A?=
 =?iso-8859-1?Q?ozIfUx9v27UIZGXs5UYxZYS3uCMNsOlDBz0BiBDn79hIrj+18fZG/SFBsw?=
 =?iso-8859-1?Q?8acPqTuo4oaJyDMmZmQKJ+G482p2Gd6NyaLFWyhnOiWZNAhtiGBasnIClR?=
 =?iso-8859-1?Q?XSkdmm8Di4RHGTrT+ffcXeIiQlwYPKiz3xQsNhTYQCoO5hETOlnuwoDRjC?=
 =?iso-8859-1?Q?bF1ae/3PwazhkLWv+NnyULyghxMLalZQsICBw2rzKHiIYUnSI9MlGkRBan?=
 =?iso-8859-1?Q?g1v9E1qvhvLRw2v6dt7RRVg9c1/v6hqk30/YZux3gOfn16lHTttc3pDa1I?=
 =?iso-8859-1?Q?u42yMNBsrucc1eAg3X541GBS8lpXwjyt0Z4SB0GsWBRW/hIU5zUmb4DNNI?=
 =?iso-8859-1?Q?5T3le6SzkEs/3iMoNEaAcQxwE0cSOShco+cky4vdFD1FxFz7689Q4ba1Hv?=
 =?iso-8859-1?Q?5hCP4MknlqCzUTIvF4lABA7NUFII7GVJPh01qxTU8DWfsmKnvSL94QuKfx?=
 =?iso-8859-1?Q?YAzUwo+X3xcWpOEbBgUEeVx8fSgWmp6yetvg9ksgSok2wJYMaBK+qUsvQ9?=
 =?iso-8859-1?Q?hamv0y+T+d7JaJn30CM++fRQOfi91+E8LIdzgWI3dAbwHA4tdeofkmKRF1?=
 =?iso-8859-1?Q?GHeF1ENz9gZ3VUlYBvSbOH1z0XkFF3/Iq7iR/jsfu47jCF/Nz7L9PbJ0Kg?=
 =?iso-8859-1?Q?D6pBQisZoOE2zFDFhQ8N94yxb7fpd/XU91KQosGx5gLsL9MKXd6lERa4PF?=
 =?iso-8859-1?Q?4O+uuSD46iXU25cxJ5nAiOsYcApvnJGYRyPEXZV8z/MSrbQJ0ldqBK1kRi?=
 =?iso-8859-1?Q?Slx9bKeUIbPtiSnpsCGzK/HD8xHUDAbHtlTSabE3vHS1aLy2PIAkd6Tjlg?=
 =?iso-8859-1?Q?gSKbpXDExkzkpeGhu8zbnQCaV3SInGozfGw0ugJXZwPiNAEQQcIFH0D7GK?=
 =?iso-8859-1?Q?R/ScztadpNl8EZsMYms1139tVsPz/ww9bGLB1zWeZJy0kE4+CYGJZOmitS?=
 =?iso-8859-1?Q?GwK6K18I3MaJ0V5IytYnyyhVzWUw3AkeOkjay4Obv0ebt224KS4Bf+Z26y?=
 =?iso-8859-1?Q?Oz?=
x-ms-exchange-antispam-messagedata-1: avOzPPTKGG48MQ==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f97b44a1-8102-452a-7717-08df51a5c1a0
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 01:27:26.8883
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vMWZzesLs9eTKje3wGdhWqRSCUKgF7iGukormLymNF31NYolCfS8W4ZUee1Iit9CEzliUZGY7AIJDlxBO1ws7zyCPbwvz1O4kQgFitJkjOA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3476

=0A=
> Subject: Re: [PATCH net v2 2/2] tipc: reject SYN sent from a connection-o=
riented socket to a datagram server=0A=
=0A=
> Hi Tung,=0A=
=0A=
> Thanks for picking these up. In 2/2, the new condition is narrower=0A=
> than the existing (!sk_conn && msg_connected(hdr)) line right after it,=
=0A=
> which the patch leaves in place, so as far as I can tell it doesn't=0A=
> change behaviour. __tipc_sendmsg() sends a SYN as a NAMED or DIRECT=0A=
> message with the SYN bit set, so msg_connected() (TIPC_CONN_MSG) won't=0A=
> match it. Did you mean msg_is_syn(hdr) instead of msg_connected(hdr)?=0A=
Oops. My bad !=0A=
I believe I copied  "msg_connected(hdr)" from a wrong place.=0A=
I will correct in v3 after 24 hours.=0A=
Thanks for your quick check.=0A=
=0A=
