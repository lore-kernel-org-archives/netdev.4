Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.106
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888540;
	b=eJ4iYE6q246TeVltm3bAhEKz2z8YgVyfRpkrxPNn2sbJ85j+uWah9eosj0ui0HdGRV3S
	 BZ8m8rEKhEvub2bZDNiHIGOGt43OdxY7bJFJWwD1eF85rExDoNqfDhLTTpYI+jwVY+sSy
	 bd1EX6SfUufJ3uPyaZIGKbyrnf8nuhA0sx00lK+Oc2U7v0y1DA5oyLKrq2VBrYRQ/X5Co
	 AkX3XOQZQdgzDQwY1xSP4thTKO93buNV2UL3T5s0y2TdI6i1UfTOk79hRk3pZNGXmOsDY
	 RQcItNimJIkFKXpH5yjwqMfIndSuXcKGPQEdirNJD7ygKpFkECuniNwVWciLxAC5jsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888540;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	bh=64CcqoROfXAYDnDjVjtpotUedthcFyrhf4qvLyiFuUQ=;
	b=rUhaZf4n6K0B3UkxhtynlVIHFGZXKHiCuSTP7lGArE7abEZ+Luca2zAdEBw/J50MwK7u
	 i61VdgyJR6oB1mRHjNgNhuGIfegMHbbT1r8GYByu78Qwc8NMwCGFh69uckQnlSY655xnB
	 XywOa86rTWbV74EZcmQFaTb/GIP1h8amRplFTNnQqDDqsULdImvT7lcf1ROLhcJm3tmev
	 nDWb+hioYU4gMCHf0RSUu/7Av1Q1kKQHs8XpemBEFiKgd36+fB5iGof8iyER3Io55ygwu
	 Y79DtfVrz6zxtp2TEbaBAjOw2EQkliWz/2bzfRgeKstz+Mo3s4ERA0NeLQjY8FKcdYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=littleit.sk;
	spf=pass smtp.mailfrom=littleit.sk;
	dkim=pass header.d=littleit.sk header.i=@littleit.sk header.a=rsa-sha256 header.s=selector1 header.b=sxkDxhm5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.106
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020106.outbound.protection.outlook.com [52.101.84.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170E9606A321
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 17:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170E9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=littleit.sk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=littleit.sk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=littleit.sk header.i=@littleit.sk header.a=rsa-sha256 header.s=selector1 header.b=sxkDxhm5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b8KJTBDM7uyadDSqSRRVC0F+SiDz/SuuWerlAoBX7Xx/FwBShf28NTPfPS+dOeRuN73EHWrH04qB5agVpeBe267US8azyV0OajOKSxNY5sN37Advuh+GkYX+ttVWln8HuM3UrOSEZuGfm+Ln4dHiPFPz8S5YJUsBuX7AqX/c4gcEdxL+GkkL/L94bf1nITzL58FTEs2WoY894CVNbph2GdKJufnMP/y6nEFCfyIBZs72IRlOMoUg5piyP1fBJY2ziBYmeO7LlTI7SM/O72QUoSaEQxA7RlcxYa94xbEK99P1L/9kx3Y3prkPI5R0GwyhLgce0o+z6FcMFMTAsyd8fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=64CcqoROfXAYDnDjVjtpotUedthcFyrhf4qvLyiFuUQ=;
 b=FYw0kSsDBzgb5tytQg9mkwtLNCDdxRqqsg907crCCMl4WFMrEvEYEzqFC8eW//QN8gu3xk6WlWvuEEBH+eVycdDKnborw7yauL0CbU7fq5NiNT99I/as+LOOTj3Bq+vvyANkByCHfhk2cOr1Qvni54Y3zkwDoouk45nugNvwB62EOyZTzwpSxwU/VBmiYSgxbKRFNT8mcHRwpx7l5Q2YDXUWg1p9HrT/zJr+mVN+FAJZTZGiajqfvk/yXqZxXYGiW0J29rSNtqh5H+U8/KXKbT4xEfD7mEPHCtLu1v6Zjmulv9AQ1ozwlNHI89EplV3gU7mFkYrjTKfv3L47if6m0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=littleit.sk; dmarc=pass action=none header.from=littleit.sk;
 dkim=pass header.d=littleit.sk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=littleit.sk;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=64CcqoROfXAYDnDjVjtpotUedthcFyrhf4qvLyiFuUQ=;
 b=sxkDxhm5+aTlgtihYjM626WeQP4BInEVhGGxsYV/QOc1bPrsoRU4Md3yb/fsukahH2f0DpVxUj4DTsRU3b+WZnfustL8DFvg24fruMHoIoUCKHXv/AsKo8CJDVLrwLBHJPluWuYvbRuqcGJj2njBR5mZJs8K66Ys++uQJj9tEbeUZ+3o36K/tK5ppDlf4otUgQmCCSwBUocmrXfu9Yaca9b2oz1LE+YTGrNFR/6O06KFoi+GqTiSz/DqbSJUTfFD+P8mYsng4w1Hl7UfAH2rjSj0GhWy0ruUMIYFmBtNN8ZCsgAP2fHNSuEoxycfKNfhOS2kCK2A2psALqH9xbNNuw==
Received: from AS8P193MB1782.EURP193.PROD.OUTLOOK.COM (2603:10a6:20b:3ff::8)
 by AM9P193MB0919.EURP193.PROD.OUTLOOK.COM (2603:10a6:20b:1f4::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Sat, 28 Nov
 2026 17:55:35 +0000
Received: from AS8P193MB1782.EURP193.PROD.OUTLOOK.COM
 ([fe80::be3c:7f00:2f39:6289]) by AS8P193MB1782.EURP193.PROD.OUTLOOK.COM
 ([fe80::be3c:7f00:2f39:6289%6]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 17:55:34 +0000
From: =?iso-8859-9?Q?Juraj_Sl=E1dek?= <juraj.sladek@littleit.sk>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "linusw@kernel.org" <linusw@kernel.org>, "luizluca@gmail.com"
	<luizluca@gmail.com>, "alvin.sipraga@analog.com" <alvin.sipraga@analog.com>,
	"andrew@lunn.ch" <andrew@lunn.ch>, "olteanv@gmail.com" <olteanv@gmail.com>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "linux@armlinux.org.uk"
	<linux@armlinux.org.uk>, "contact@c127.dev" <contact@c127.dev>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: [PATCH net 2/2] net: dsa: realtek: rtl8365mb: soft reset switch
 core after conduit comes up
Thread-Topic: [PATCH net 2/2] net: dsa: realtek: rtl8365mb: soft reset switch
 core after conduit comes up
Thread-Index: AQHdfnF6jdO3Kaos5k6focGKu4Oq17dDee0AgABMYM0=
Date: Sat, 28 Nov 2026 17:55:34 +0000
Message-ID:
 <AS8P193MB1782FD3FB0E15C15DE1845E581402@AS8P193MB1782.EURP193.PROD.OUTLOOK.COM>
References: <20261127-rtl8365mb-hsgmii-fix-v1-2-f2827126aa6a@littleit.sk>
 <179587210275.3135.16334129438019832908@kernel.org>
In-Reply-To: <179587210275.3135.16334129438019832908@kernel.org>
Accept-Language: en-150, en-US
Content-Language: aa
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=littleit.sk;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8P193MB1782:EE_|AM9P193MB0919:EE_
x-ms-office365-filtering-correlation-id: c1703ed4-1cfd-4dc0-21d8-08df4d78cd18
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|38070700021|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261022113327099003|261021123027099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info:
 ZLL/PmpJOMy6+M3WcwLkugwtRiHpXSEDUe4Yi0lHGrrZcVRgN3VvKRRItt+4UITQV7mFBVycpuItoxvgPNSCXXHkwtRmWqZ+xpzpZM14fJ//sJcIj9wMPl3mkr+cMZRs+5F1W3S4/OzPJOkI7T4po7+imnG/HFR4PLfmm3tn6lprUvsTnB+uB71ZDZu4w+Ztn1KDE7K83O8K0p0pRXRe6KE2sgm7I+N+tiaU/ZjG/O+i6AAW8Fnkn4SwhMLHnJSPSNbFT5NoesCvcebASD28SlPxrKnU6mq1iKQqOmaag7vRzlewaQymHdc17P65Xe3zyZI7ueU0BH0b6g4WTEDJ7rCNa0KWWFnWQ1FWNA2UjJSWIM1E5vhfjaGolpeunT2CAteGWKIkdsCWF1R7pZiZM+cdIfViWvLU7CmEiKZG9SD/eznXLYJEU2/3kWf/AoyCUWsF8QJ0OguIj5G0zVmjyhcv/P+45h/O4bjvvMqOy/bFsxRhwcXc3kpJlOzb5xPmvf3hLRN0hMwBKy7aksj+r4u0IgAvSvFFwzCnkHB6L4xZDFS30ezX8k6pvJpzw2HUKqEPD57OnBdjgbQRwRY5/2eaRyUF0Gym7XKs3uN12RrTzcQEsKdr9TqDOJTpghwR4Pc47UwfeF643kPeOxtr/SDvNBgpeDUuk7U1C+JprD2PUastjAgctyOhNbrcCidS0sEvX8xc6bD+HkFMt114WcYZaS74dF2sKHGsy94ep6I=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8P193MB1782.EURP193.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021123027099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-9?Q?HAdJNe9iiwHrPpFdF9+GUWakpO4dVmtIRwdRRUY42hmZ4Tox88qtUbL4kh?=
 =?iso-8859-9?Q?def07DH3ofSrCPWtkNW/moQpNNuwGv6YaUQQ8aofCJtHQzu5AFYlS3f8sB?=
 =?iso-8859-9?Q?PWsGQWREvWWbN2RimHFL/I78T48V7+hSYlBDIiDlxQmxIdR7lmVOXBVyAa?=
 =?iso-8859-9?Q?i2f2IQPCuSkPpMptqWS84df+Mm7U8cR2TtbHOE3DNyAzH3vYs4XHPAiaGS?=
 =?iso-8859-9?Q?9AGE5MCRQDawP0lchmgnQ9LHF8GrrAkNjIwHOg1hJcI2+wN2F5O+gGfMND?=
 =?iso-8859-9?Q?KRdftEQWbLDtEIb0EYKe43rG5Fn06qS3RL3vVMXP77bgph8ffPjdcABnsb?=
 =?iso-8859-9?Q?ufwKfPiAXUMCKF59iIcu6RhPHbo1sgeRh2fr1yhAqJp2WqIT8gpFPSqFO9?=
 =?iso-8859-9?Q?Iva6oSN31RZGGvikRgFp1OSYwmacoiYX0TaX8BqLCe3yUafjWUMH8SuxMq?=
 =?iso-8859-9?Q?2hNVSKqubZ4t5wQVLLBI49WwoXD/3ZbCi+1T6PXbOvlEXgFGZotFnFzSyk?=
 =?iso-8859-9?Q?eajNR5uyXYH/Ox/MZnY4rhCTBHQhT6P00AYaBN1ot/4clEWzH6swCe6XA3?=
 =?iso-8859-9?Q?C7FPa5DDuL/4ogBqzslrZ914aMYli328UcwhTx1Q50BBq/a+O9ii06ataB?=
 =?iso-8859-9?Q?lXTdD6X2Ziaa/eduwjmJfR1nj8nWq559tIXHMaqJPRO6Xg2cjxWHyObJ9i?=
 =?iso-8859-9?Q?uh6Z7Bbj8zlUWlCbjRd7EAlrEZbOm5Q1IRzlH9/eiyU83Ertt/SB5VS4Xz?=
 =?iso-8859-9?Q?o4LYDfNeUuCxWvFdOzNUT361PZ2Y59jsexbsseGaUesoiRHneA4k37pUfY?=
 =?iso-8859-9?Q?32LkzSHcrGYuWegTynXgPg50A27X5/1XzV3yHyneHMq2nkE5KV2r35eTIQ?=
 =?iso-8859-9?Q?E9pTUtkpzOUVQiT0tnlNzwX3NgXuCMT6N6JH6X99q1oppiwJuKdqHzS7jz?=
 =?iso-8859-9?Q?10c7EIZat1Yfu/obGMjuzo5qqhFGQyFn3+vN4z3CYhAAQJG6/Pg53rK0dW?=
 =?iso-8859-9?Q?LuzBgxs+UZXjF5zfVfh9zuUG7LfF7c2xZbHwKf6YJHSPqhsgAdTO4SIVHr?=
 =?iso-8859-9?Q?R4hSiVSTdlAmmfCsjo6sKYtZLzBiFMTn9Qmi1z0oyPNLc+Fx4afAXQu/YN?=
 =?iso-8859-9?Q?m1GS94WYO+zfz0Cj3vfHxHdDSRwGY2FGep6BKQiZSKT3F95GjJhQkPj7tp?=
 =?iso-8859-9?Q?J+c0FiYP4GdUhazWFAHTF1m6z5vHeIvvd46aYjQMllyjaJNM+fOeGXOm2A?=
 =?iso-8859-9?Q?dk5IEUbGeieCmW0NbxcfSSyy9fgWmyGUz8fkUStm2Feag3kNT7TWd3tmZ+?=
 =?iso-8859-9?Q?0O2EIbFxcG0o0/dWhUqSgBX48ByGCsBDdFUrlm+lV6M5OMEA6uK1FUZg4o?=
 =?iso-8859-9?Q?makyb5xSXcN8v54S3iu91aQak6kKH2pnwVawG8qIugbMdNimac67W8stKL?=
 =?iso-8859-9?Q?dVpQLtGJfrhyB75zJCvFJZ7Kt4A93ThvTQZboN77Q1Y6xslAQ9AKOrEyv+?=
 =?iso-8859-9?Q?ZnYVB1w4Ild+Ru28wVE0JiCs3Ad5A/0OK4MSCwnr6OJOnEbKMx4O/dMSSU?=
 =?iso-8859-9?Q?a8lRNYYKhSV4Qr9UKiNCKN8PqSXg89RdMoRQt6+xlw5h+z7uFOnukinVlR?=
 =?iso-8859-9?Q?yKMlYQq0S+w5Ws5qEHD6TF4UV9K9aV5V9Pb7adsffs4QIGOZuN5Bn6UycR?=
 =?iso-8859-9?Q?ynOYfps9UrqkRZ0/YhmbkTf5BMqXZOTbTn/4WfMBn5ZC3yc7kRzeCAzZUg?=
 =?iso-8859-9?Q?4g9whi8i1l7yjdqiR5i2DKTznYRaObmivKqOGARrH3UiSqrHD3HhLdMuRF?=
 =?iso-8859-9?Q?KU44xF9/cg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-9"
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
X-OriginatorOrg: littleit.sk
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8P193MB1782.EURP193.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: c1703ed4-1cfd-4dc0-21d8-08df4d78cd18
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Nov 2026 17:55:34.1770
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1cd60003-6c4a-4fb4-8b26-bb476dab9c06
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 08ss5yJ43NDhYujmpwGdhbNfsyzOBagE0R79kwX0Dhqkfo4H9zEY5rAKQOUCRHgXLuE+AyF/FAlV3ou9CqY93f413nsZ3/wTbWmd2ChFV+c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P193MB0919

Hi,=0A=
=0A=
Thanks for the review. The points raised on both patches are valid,=0A=
in particular:=0A=
=0A=
- the callback ignores the conduit argument, so it reacts to any conduit=0A=
  (e.g. an RGMII CPU port on port 7) and not only to the one behind the=0A=
  SerDes CPU port;=0A=
- the conduit notifier path is not serialised against the phylink resolve=
=0A=
  worker on the SerDes indirect access window;=0A=
- in patch 2, the switch core soft reset runs on every conduit up, not=0A=
  only the first one after setup, it isn't limited to HSGMII, and it isn't=
=0A=
  serialised against other register sequences. cancel_delayed_work() on=0A=
  the shutdown path also doesn't wait for a running worker.=0A=
=0A=
I'm not respinning this series. The root cause is on the SoC side: the=0A=
IPQ5018 UNIPHY stays in the bootloader's SGMII mode until the conduit's=0A=
first ndo_open. OpenWrt PR #26597 fixes it there, and with it I had 0 of=0A=
40 boots broken on the same board. The series is withdrawn, see my earlier=
=0A=
reply in this thread.=0A=
=0A=
pw-bot: cr=0A=
