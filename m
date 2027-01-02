Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798912300;
	b=zGabNPtb99zSp6i921q7Ha/sAO6PAi5qmvoFKq8z/H5Itbl2pgYh1MCWnlsM8X1Q6sHm
	 OCl7Q4ZzzQ11CIshtCX4p+zEupN9aowpYBd/kL9BM0v/luBrBd/k71a5pflEaLoBHAwJk
	 ncJ3CF1so8TbiOIDSPP0a7bvNDAeiksY8cl1j/DEKp7+5ICafx/nrfeNHjVKmPdXBq/lY
	 mgvb0mEwUI3mb2Se2/P2B4Nj+tXT7ziK8bfYSEafG6FPEawV/AqFtAeOTve3pj+vQDCfa
	 CocMCgCtjXFDmWMLcleuJQ75bscsflEVP3TAzgPcTfw25LLPDCt2IZ2IBHKwRycFtsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798912300;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Fux6fRRtj7nEoKPwkJZhFdGYGZHmpTsuE+3JsGk2p/U=;
	b=3kDhAw6sbgBeXPWY0bMiStyPX64pCm6agIqi03M3DKIdKLG4IqCJFnjQR5BGmR56IuCj
	 u9zzqIpExE7AGhZYkdCk6QGrU0gY0SaiqA6PkqG9pp0gQjJ+9SoqnYU0cPNN3ssVSYs/u
	 ZPa4yP8oiSHyMx15N8426CAE6yArsVVCrBMcceJ2yqdMOhm1hiPGhpVTknAstLvINC81y
	 ajFHmuunIZ/NZOTRqbur2wOCaDYe7ZesBZ/Jyi1hU534vKRYyFo1idbAZ+oFO9opHXskl
	 Pa1UC0TB8fZmQfx0+B/AiFf4mbyyNtc56/htNAmsPOd1gp4btSPGc5SuFqQSlfe/6XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=08SHaVjB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.46
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0046.outbound.protection.office365.us [23.103.208.46])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF6E606A68C;
	Sat,  2 Jan 2027 17:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF6E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=08SHaVjB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=XcrKcFMxVqkdlaCn9dX7EZQPGvJZpzSdHD10osjePfJIY+iTD4XN2fYQIU6htSjZSO7hhC7wE3x0vZii1xWtCkco2iZmSRm3g+N4uzUxaa36nvJAws+CZrahgUgGGG0ZGX9SOrAMBZD+24mNyK6wrSe4Pcq4ibg4hFmflJDR5hmdPk2dofLzH9ZZU1se+dzmQTgFSjvzbFIdppig971gJ8eKSiaBFeB13M1xop56qFab22z68drLKifi8P8HOQyUgZbhsFWHxNBItS2Q201vHoUR7CDQf35yanijpUpqDdsS0ANwuluujs9M4WJd3bzt8YXtAW3kewgQsmfFh31g2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fux6fRRtj7nEoKPwkJZhFdGYGZHmpTsuE+3JsGk2p/U=;
 b=xLkxWn4YLKtuc0K39PKpo8mFoI1xV1+11HMWAJcL9+HbyQiFivHYBmUEfJ6TQO+MTFVBcixlR8A9CloiFGXilsihTVKaKuuA7QjqIH0VlxTAjxErtyb+TA4e9a2cC/y9giCzI9kCb9vRZYpVHNpECjGGENcbNHMEn2B9Gy70mr+l+Q3ybE8J5uyfu7Iz8aakQaiHKqfJeAGU9mavoLJoWQHlna/WxiUa3f84bHzeJRgD4ax6WyI2xgJDDy7Yj3ewEgqDMh6k2qK2xLYzNUkK6pguMrbflx7XFKPr+OlmK1/4ZwG35VdHeVGnk1wQYXIHTLy5G7DzodNFxg3yBcNflA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fux6fRRtj7nEoKPwkJZhFdGYGZHmpTsuE+3JsGk2p/U=;
 b=08SHaVjBI2T3Hntg1FivDEoIUxdsHiLIrd3SIg3MlH3VK0E7fDLvgGJPB8j2MAOrqShn0UoqaR59n+qmpN5eGh4CKEunc70VujcISarzIJVv9q1yJVGqO4ChxYQePjHF+Ex1QFdn/66jlmSq6VWagLq6ELrBglyWqVCYhHyRobNLdHmGzkmUi62+N8USxc3KWanke6KBZKhXdi2UVvY75fOz+PVDXz5Jlf8pgkhLUdYiDkidllKGBEotuJpeD8FxAogPMCDOhe9nyNl87rN44mDAkI/sdmeINlul2Hag1feHhDcyV5qHLgZV+cxYqw/72nciPwMTXAQHtsvq1laQdQ==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by SA1P110MB2252.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:198::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.12; Sat, 2 Jan
 2027 17:51:30 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Sat, 2 Jan 2027
 17:51:30 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: Greg KH <gregkh@linuxfoundation.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>
Subject: Re: [PATCH 6.1-6.18] caif: fix stack buffer overflow in
 cfctrl_link_setup()
Thread-Topic: [PATCH 6.1-6.18] caif: fix stack buffer overflow in
 cfctrl_link_setup()
Thread-Index: AQHdmuHlgaRA/K94k0isNtEjumB7OA==
Date: Sat, 2 Jan 2027 17:51:30 +0000
Message-ID:
 <PH1P110MB1363180A0E0F8F6F30FEE655DA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References:
 <PH1P110MB1363BC312A6C12075DF219C6DA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
 <2027010221-uncapped-battering-cea9@gregkh>
In-Reply-To: <2027010221-uncapped-battering-cea9@gregkh>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|SA1P110MB2252:EE_
x-ms-office365-filtering-correlation-id: 41c8b310-eeef-4646-460d-08df68f9085b
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|366016|41320700013|1800799024|23010399003|56012099006|4143699003|38070700021|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 VYNPGaBwAUA1UCVZtGOdlvQB5nHFDByCf0mRq3HEdpnfWSrkJFbLQy0ZGBwXgp9gB0ZbCo2Qrb9FS01Mf9Y6y4dpwPCl4EaQKOi7tRsUPzq7Lyl5x+DKHQyCAYPihUDtm+my8clFAspAn7UKKDvMljCHDO0Je7zrHY2GO/iiLRsB2nu8nMnZZX/DcrOaDGU9lYBZd/SvdXLRJDkJ5QMUM8SWWDdSXEGsnb9Eo7ILUmaDOSvUCDAuOX5qqAo3/VoRbuCPz2YCPirblkfEUj80vTYejScWRQn0/eFjEUbjKEydLMMx3JXCU/i5uU9RvH0XJ7jlYoua9pJZn7MRCOAEXiI8iMJ3u+CA44yLA7/fLBut6ajpOiwBUQsBEydziit2lIErXfOcxRYIEySti0vExhzuRZ9X9ssX7UF2WVPxG/2UvGehqudiWVjeEFHXxJ03tefTj7bYRzaAJyTsLJrmA3Rzt4RdcjHqXxR8zbX2jK1u0sLvBq317yIEw1TM44ng9b4VY1r8woy/2No6nJKxajIt+/bC2vCF6vLeqCxiOUFJjsSzTsAgzim4n1LyQSaT4Pgpvi6Lo8OdYzrzwD/Cvfol+RPh74sCIUWa7rjzwSOMy9W+Fz5O0DepQf1d4waPHDKPcnBeRcObMcp64PCZEx7CXSDKHygkXiSz5rVl2Dezm80taK526UCBmdRIcbgrwn/5mx51R7nwNul1tVxtsgAsX0o5OQjBKyXRUlL8ga4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(41320700013)(1800799024)(23010399003)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?6TOKTrjpaJLlaWp2xFB1W426sI8kSwWpOy3AiLWlwOdg1y6ZdyVYrS6SUFMq?=
 =?us-ascii?Q?H+iv/8dnnu3jpCB7V6pTaaAqqOqb36Rn0HTXEB258U1fb/steo5Ms6yXKWr2?=
 =?us-ascii?Q?g7NfCRQ5CRTOjUZ020PkMLBLGJmJ/FnprTis9aEcDdBqgwZ4AevCc5dV/wxQ?=
 =?us-ascii?Q?Jpb0I4RECvP+WQd/h4YtQg0B+1OUW48b/sJFNNLJG5rHWNn4sO4svEq1X4LT?=
 =?us-ascii?Q?RVVyS58BFSrAolQiCMkeIM4hEgsETm33UmvoR04062yYCMJ0/vCDzqXKPbQx?=
 =?us-ascii?Q?h5LkNHZdratp9QbUGVjPI7esqqineFNd1ZUJfG1BxKwO7B6JS3PFjoJeOXSx?=
 =?us-ascii?Q?ErnKPe5ZzKEPwmcGpYHkVhFmMjeNPdX0qNZ3dtOSmiWS/mfAYwfSOZQEosle?=
 =?us-ascii?Q?Ah5UElGBXDUmc4EkdpC2OqRMhD1hF0Ad3Iyyu26z2HktbcdPoQ32NpLxt88x?=
 =?us-ascii?Q?elsDAl8t22BPeztaZl5LmmbSKZH5+X/ccC0USeOGP92gOE7VpOenpJ53N3aD?=
 =?us-ascii?Q?cCNvCPZW3UNRqOAorDGjD1YctCvYbX1T0NfbaOAkO8FM3sAeNzthQ5E+25FX?=
 =?us-ascii?Q?GoXlCzle0Z7B+w8wh20az4HahXZBrDYl4AtjMYG84a5zssjfq/p2zQP/3bwq?=
 =?us-ascii?Q?Ni42MKkNDaJwYufkF8q5ecPJ5zlePphOiyCeIbr9fQ2NTkYJZ2AQThczDlu+?=
 =?us-ascii?Q?Drrn0w2BRIa4QrJWJeFX3Txmc5iFD5bqXPgLayDTfJ5hY8k17oEtupxdPK9G?=
 =?us-ascii?Q?24OVrcowCVOvo3MC8V71tRk66UpwR6hOwIDjr8BoALY4GIDjJDBucmh97X8P?=
 =?us-ascii?Q?+niFJ+6r5TOiNxeqTqf1L5hfNGhntCYgPQSqnsnGUJ37YI9XM530z1gQniIL?=
 =?us-ascii?Q?YSbZa9JnwTg+/wpKrluHhVroGf64hzKm7CSw632G1Rt6daVrQtuWDU36LD9q?=
 =?us-ascii?Q?3ploelvsqMHPz4XnD87bUYHxrx/gTWdvY12qR0/VxOGWkjnT8BQNtm2E/dyM?=
 =?us-ascii?Q?xU5d+cGnRzTWJLNd48trlU2SoRI9G8DE+KNDcPCxCuVQ0AvQ6JVfqMXWMBou?=
 =?us-ascii?Q?8Kzrcw2kb1Yw0h68T8z7eaXIUPhzp+nL/jOx+WKkJfS3AF1JxklbKlOPSLsM?=
 =?us-ascii?Q?NZyeffKjliWWdOwF8EVGrYTJqnjZlRJT7J2sdCa6goxdl3EMYP305ta9WjKr?=
 =?us-ascii?Q?ue3g86AuDJkZSfVvm45PSLNH5lPNe1As2KczU8laiDkKuhFgCs6yvPRh0AWx?=
 =?us-ascii?Q?cV8cSZ4C+HTns2ExVREWr9IidVBMtqPKcFVldPGS2X0nndmNDkueQ2xt94di?=
 =?us-ascii?Q?jT5ceLOJYUnPP5UQVgbJRNWMeTcx+y5FuNGU4h1tDSHPqK1IEJe6afiKJssp?=
 =?us-ascii?Q?fsGOToxsMOcCPzWyoMV782iKsWGZpX/Ws0H8oo2WgVXMGBiD8bM2x/kbJwCl?=
 =?us-ascii?Q?oJwPJ1iL9Pfb77+rsEuohSUqFSAiBZV0LNG3RfSGzY6I0kldH9X0fE6rYQ/+?=
 =?us-ascii?Q?PbqWClkyQI+7LViDJFNWC47Qx3cuMiN4nxDdX3wDZ8AUzDtt0pof/HBmckIs?=
 =?us-ascii?Q?OEpL2bTq8Vwd4SaYLBjdT/evHgNJCFSLNAZSTIwXwwAQ0J/yuNioH4ywWUQr?=
 =?us-ascii?Q?AowIkHksBr7dps/75mqYupoxFgq0lZV/cP70ju2yuXbM0uj2oEUf8UQrqOmH?=
 =?us-ascii?Q?XTNG/w=3D=3D?=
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
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 41c8b310-eeef-4646-460d-08df68f9085b
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 17:51:30.6088
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB2252

There is no upstream commit ID because the entire CAIF subsystem (net/caif/=
) was removed from Linus's tree after 6.18 (ahead of 7.0), so the vulnerabl=
e code no longer exists in mainline but does exist in the 6.x LTS branches.=
  Per Documentation/process/stable-kernel-rules.rst, this is submitted dire=
ctly for the affected active LTS branches where net/caif/cfctrl.c is still =
present (6.1.y, 6.6.y, 6.12.y, and 6.18.y).

Thank you and please let me know if you have any other questions,
Daniel

> Subject: [PATCH 6.1-6.18] caif: fix stack buffer overflow in cfctrl_link_=
setup()

Why is this here?

>
> cfctrl_link_setup() copies the remote modem's variable-length RFM
> volume string into the 20-byte linkparam.u.rfm.volume stack field
> with a loop that stops only on a NUL byte or packet exhaustion, with
> no comparison against the destination's own size anywhere in the
> loop.  A malicious or malfunctioning modem can send a LINK_SETUP
> request of service type CFCTRL_SRV_RFM with a long, unterminated
> volume field, making the loop write past the end of linkparam and
> into the rest of cfctrl_link_setup()'s own stack frame.
>
> The adjacent CFCTRL_SRV_UTIL case copies its own analogous name[16]
> field with an explicit bound against UTILITY_NAME_LENGTH and a
> caif_assert() tying that bound to the field's real size, so the
> missing bound in the RFM case is a specific gap in that branch, not
> a general limitation of how this function copies variable-length
> fields.
>
> Bound the RFM copy the same way.  Precompute cp_end as a pointer to
> the last writable byte of volume and add 'cp < cp_end' to the loop
> condition, so at most 19 bytes are stored and the existing
> unconditional '*cp =3D \0' terminator always lands inside the array.
> This leaves the behaviour for any volume of up to 19 characters
> unchanged, and bounds what an oversized, unterminated field from the
> peer can write at the field's own real capacity.

What is the git id of this in Linus's tree?

