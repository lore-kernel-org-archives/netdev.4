Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798513668;
	b=RXLUk/ynKZPPFlZxvIHePvGVyMNV1c9grwJTNVA0vGU8pSdr7SzD/5U5+cvhnaXYATKE
	 SWP3jIEy2Bnkp5GFv70/ap92IALHT7xSRAAYCnQjfQx3fZzE3He6+NEVputKKZ42xOEB1
	 I/9/7vzrt/xUtB332MMu1n/CScnTx+EQe58hvh0bgxLza60vAhvkS4m5JzEeVpa96Y634
	 9z/uLlVQ18TF4ooAv9q/kDBZWbfuTPwGynUC7VJup4w4PgtIBUqhUPvxiIKau2DncfFXL
	 rjdib8uTOIqzTZy09C/jTvZSInnFKP80NPMlt/D1ISefyv/90sYPx03P11NJSKaHj9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513668;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ssTytFtu+wG/BWWG+Bt5CE7ugKz6xVOcJveOUYvzfAw=;
	b=0tJgFj73AE93CUsqwjN+Kg2XPQAR+jMLMrydVqmKGKOzg4YsOJsbP+6JMRO/00EopVRW
	 SWUk10gXxKJiUPS+MM99jQ0IEkaPgNkxJjcCsfo2nuAJMu5wTfKQizC7l+84FNck7TDAu
	 s3K7K68w/Jxzzudv1vnSdVNFglPq+GBE1G46z+fCco3s8Ga01GI0lTTQ7crDWnK52PN45
	 JWeD7EQgXS+POb8bSeqqSS9U0qf02B7qmePatU2kqc05KwVEDUFsfNhYBYn9Vj4qq3Qn0
	 0SLjA/DCbjzjdtrNcxxygMDJOUrOG+XdFLoRjc7GpbrjMzouhTbFavt68X1bEiVpMpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tesla.com;
	spf=pass smtp.mailfrom=tesla.com;
	dkim=pass header.d=tesla.com header.i=@tesla.com header.a=rsa-sha256 header.s=selector1 header.b=DosEWohD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.63
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012063.outbound.protection.outlook.com [40.107.200.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14347606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14347606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tesla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tesla.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tesla.com header.i=@tesla.com header.a=rsa-sha256 header.s=selector1 header.b=DosEWohD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S12xZzn4Ai4lpASNXlRyXe+kice3EZmjeFuxcNjgaIUkoE4pCB8wPSg/p3k/FcT6VUpUmQqjMR5cyU3YVcIBl3O4h3liIkHyP38Zko8Owsp1POwn8M6hGItjq/61N8C2WOZHg1qEKMbV8FxbeNprp+sYL4pX7IsPU0WGh205/av5IzYgmOEhjPhh4jjCo//6XwH9c0bFEPQUtmq+KWbbSV4GbNAjS3fHOiuZJnlYpb/6o7B9K5hns3W9TVbk78hcKiVw1AAZExCIk/980bnKuwEIJ4La4c6a6921Ee9gcLNfsvX4J1rp+hxpy7ZV4NfR43cd9kHZVTz690oTke6CNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ssTytFtu+wG/BWWG+Bt5CE7ugKz6xVOcJveOUYvzfAw=;
 b=XUj5f1xzAnhp3mqHdeVy3oxKtCf6BB1IG6PHAFlF4/aG1sfhRYP1fBEcW38nSZMO3G52l4AINhYa21DXumLYjUBYxz/LEOPdHTpM7cTSCIhgp/uNs41amRrUsk+WHQxFTk457LISDduvm0A7yDj8qr759mm5YFVtKFkYLKOL66Pr/aZovpfk+suS6I7zZqNeGJeWi20/Rb3fJh8EEbO6vxMT6vKyX7nEWf8Ia+mCnE/NZUOYicTEF+RcjLOlEpSztR1/CNsMaotSN2o+8aiaAVCuU1wrRh42IK/9bG2FiNx14GGF8k0gSF1kof+aej0+AyatcWUHdtE1sIQAaHOcVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tesla.com; dmarc=pass action=none header.from=tesla.com;
 dkim=pass header.d=tesla.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tesla.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ssTytFtu+wG/BWWG+Bt5CE7ugKz6xVOcJveOUYvzfAw=;
 b=DosEWohD3XIM82o+ejB+Vlqmms7L3GRBvH+2Ai3olxJjHcm1p5HtrbM4oZR5LoMOxGPzKHsusteA+H2SGZGQEAblCKI4mFPw56t2rPhynCI9RTiZLbXxvXYDh7Xzb64yT0q3o+s65A+g+l+6tMKVwMHkVxwoRjRRZeIXc/CLTf0=
Received: from SJ5PPF0B811DB11.namprd16.prod.outlook.com
 (2603:10b6:a0f:fc02::ac7) by SJ0PR16MB4721.namprd16.prod.outlook.com
 (2603:10b6:a03:429::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 03:07:44 +0000
Received: from SJ5PPF0B811DB11.namprd16.prod.outlook.com
 ([fe80::63c2:7bf1:b4dd:fd4f]) by SJ5PPF0B811DB11.namprd16.prod.outlook.com
 ([fe80::63c2:7bf1:b4dd:fd4f%2]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 03:07:44 +0000
From: Charlie Jenkins <charjenkins@tesla.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sasha Levin <sashal@kernel.org>, Johan Alvarado <contact@c127.dev>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>, Christian Marangi
	<ansuelsmth@gmail.com>, "Nazle Asmade, Muhammad Nazim Amirul"
	<muhammad.nazim.amirul.nazle.asmade@altera.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] net: stmmac: skip end-of-burst TX IC while the TX timer
 is pending
Thread-Topic: [PATCH] net: stmmac: skip end-of-burst TX IC while the TX timer
 is pending
Thread-Index: AQHdkpi967ALgVfgFkWefe9s4a6dlbdqcnMAgAjr44A=
Date: Tue, 29 Dec 2026 03:07:44 +0000
Message-ID: <azMj_XBWnBpxETun@LUSHFWLN903JX.teslamotors.com>
References: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
 <4667e6e5-410f-42d3-bd69-99060647f0ee@bootlin.com>
In-Reply-To: <4667e6e5-410f-42d3-bd69-99060647f0ee@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tesla.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPF0B811DB11:EE_|SJ0PR16MB4721:EE_
x-ms-office365-filtering-correlation-id: 0f876808-c3d1-4a97-2fa2-08df6558e8a3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|366016|23010399003|376014|7416014|1800799024|11063799006|56012099006|4143699003|261009223027099003|6133799003|4133799003|38070700021|22082099003|18002099003|261026130827099003|261022115727099003|261026121527099003|261021135927099003|261028144727099003|261022105027099003|261021130227099003|261022113327099003|261021121427099003|261021123027099003|261022075727099003|261026135527099003|261021133027099003|261026140227099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 LL6B1nj3aL3jlRhHzfSs+E9NWa6g27QDSEKH8rxV6Paroq5DdT+1uZ0xgqrJL5pqM75DjMME/KMkOIDizEAYk/xOBR49Hbay35MIEAFTeEViGUzEPD2xlbvJiqrR2vk13SshOJlnzZM1kMUOZOoIQe8n40z6hAwczS44IMhFz8NuFXbuZSpa7ihI++3ik4rzmiPRUsYxucTGqV97639lCz4rpFvdMYZ6C8R2ONwPi8XHi1+1Q7JGraQTfTd2vX3Afbv1yIYe2tUL4RcziEJWh0c1wIkZYAW+QBLLBSceU3ZW0IM9WsGNiD8+/RQqP/D3D3tMwnIcmEtZtKfCVXYuSIZWBbcvtaHlCX+a4zm7hJAd+HWdA0B956JszB0MFtHGxlXy0f1AnGmL49cP1gXy5f4fAs/WcO4vjRBS3VHivWIOCY7XymxtwTQixj5k9brTB3sQvpAji/Sxdx2XbXJugChs0Sbs4tQrIBCNK6iNhFmUbvEh1dOh35qXMllUwfuc6JViTuxMaCuU2eTdVGSp7TFXr4v5FN2pjiXGU/VgttCKApoWmKCcbYYWrLhqLS5q4zU1sPTmk0TddDhviJGb7FAlgl7XQSDswKDM5ovTQy+a82h3PUXHLD/L45WJkK0ZakR7mqwxDq/VEaDcZK7BMehMfk/CBeZ8/A5E3fXs+Ns=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPF0B811DB11.namprd16.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(7416014)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(4133799003)(38070700021)(22082099003)(18002099003)(261026130827099003)(261022115727099003)(261026121527099003)(261021135927099003)(261028144727099003)(261022105027099003)(261021130227099003)(261022113327099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026135527099003)(261021133027099003)(261026140227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?EX5vbib5EvCqrhfjvlhog4sRm/tUacxJfjti6A1ifxSGbNfNBDKvsgSWA1?=
 =?iso-8859-1?Q?oNccB44WSx4VstsmRbBUx+/aa8Te73v+/ItNNK3ciR1n4SwvAFcePBeYFW?=
 =?iso-8859-1?Q?/s3fj+5MjaFtyO04WWPRQnPN5zHsE2ISJhv9u5jbcR5XGuWzuE9EmzqfxX?=
 =?iso-8859-1?Q?ynXq+K5toLGrHm8FqYjNm93hd77l38K8FNREj1xBvR1DW591ddrORFXW1F?=
 =?iso-8859-1?Q?QXOp9UEmKckTFbJzl3jDTeZeElsLZtp0NzXnBu78rIUplhylltq90Q3nvj?=
 =?iso-8859-1?Q?aPUB0nCZS+g40AfERJK7dZPdF0rA+3RnZk9Nu+8LPcuOaT3KRWHMEhlD0T?=
 =?iso-8859-1?Q?uAv0P+4+lVjzGL+j9KUhvK62WyDgXPf9cMmqn7s+VOYBIjLoKoG/Z9Upzj?=
 =?iso-8859-1?Q?oFq4NtlqftXi9ncJrKRUU1v+ZJ2bQVbfdvH/x1bMWA48+kWB0uRjpev3eN?=
 =?iso-8859-1?Q?b3rcl2TxFii3c7tgBI6uopK5QKLRjs9M0Vy8HdPJbs+Z83pdDa5uHETvKS?=
 =?iso-8859-1?Q?5xM7MsMRZYJ//qK7XOZWwReY62N8L5c4BrnNwpOAnprzQSedK987IbD4jq?=
 =?iso-8859-1?Q?Mc6KS7FEXx5mh3BskSarV/kdEoGtQGdIQpIypz6Q/6/l7gL3nVnbjv+k87?=
 =?iso-8859-1?Q?e+Bx7yWitCO762Oxm6LRSAnsVcMPwE5Dd5Wnm0zfRk+13U2PN/imICSWYd?=
 =?iso-8859-1?Q?gsb8Ze8nNB9WlDyw9oC0eHw+N7cglo5Vvtd0GKQmGOMAwbtKQB/FroWcgu?=
 =?iso-8859-1?Q?J7kEP3x/AuuIwp8Y/knj4n5ojIlEOV0LKUo6yWqJkPkKbbUWdJOcpYQRKB?=
 =?iso-8859-1?Q?BUD28WQ0qL/7hbaQIIg6dppC4X+MjPXrM1fyVTvAVAiR1EVxwnAD9GRn80?=
 =?iso-8859-1?Q?c/DTsKAIqwYY+S+KsrMAi692r79/6OW5eXIsWGAQzHAspoauM/Z79D01nX?=
 =?iso-8859-1?Q?v9s+3ZLu48KS0AmigmiqAQOoFHp/JaM0FWfyUtwgZk/8Uad0dx+qfraqp0?=
 =?iso-8859-1?Q?dESeIcPO0TYhMwMO3qQiSNINzlviwFw2yUBLsndTWBBcMAzfl4iObwuZ34?=
 =?iso-8859-1?Q?mi2cvmBTNWlfjClG2kfhqyY/V8yyCV1IqE0dz3vvFd7xBA6F2xfKWRUgGN?=
 =?iso-8859-1?Q?/hRJwThNdRC6MhWkwvfgPYoa+6mFMRPaFOUg9ExZsGlQoF4VSCKY90jN4y?=
 =?iso-8859-1?Q?3PBeIKK8c9h1IEHalGab+48/FmiEzh9wby1XbLtmN1tg4E8DiDoF2f8HAE?=
 =?iso-8859-1?Q?LjD67QLw5ylMrxTDcnqx8zANTXtn4oXY15nKwl10In2moTybJ2vLM/E/lp?=
 =?iso-8859-1?Q?QNwuS2sl0jyOZr/+bTJvdmf6O2ksV0XzWDKj92cV/3s5IdCeHIIt7oaET5?=
 =?iso-8859-1?Q?I//g9fd3YNQSvknnMIOIaDQrIWqt+yfoJbBvWRUXAX0b29FeyNHxOMqNu6?=
 =?iso-8859-1?Q?iUH1Ds9+U4WX852lgakOxYx/z0Och/PWBu6AsvoSJGGdBvLdA7wx8P9zD/?=
 =?iso-8859-1?Q?QKGfqnJXy/QY1lExOAdLJOf+/KfzTLp9p0t7fEXBKkpYgL/1eNKozi1GcZ?=
 =?iso-8859-1?Q?h87MBpov8+byhoCS5SdEch/Rj7w5gjl1xfOXELnH++3Gwfadk0gD7pgHJz?=
 =?iso-8859-1?Q?bJibnqajho0+pvXBaxTFWeasb7uNzhZo+DjAwIn/UBMnt1IFl9DKp//vTa?=
 =?iso-8859-1?Q?C0YLDAxNF2rjJS6uA9Ed56FjvA4xKKRfohJSvoMcaoEJ2JwAi9UIj+pLlr?=
 =?iso-8859-1?Q?Pot0X+ptNw4JVeH09zSxbR/19CbcjCDw625SkCngXdbZKF?=
Content-Type: text/plain; charset="iso-8859-1"
Content-ID: <E7A70F70FECAB944A16772B5A86D9F7D@namprd16.prod.outlook.com>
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
X-OriginatorOrg: tesla.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF0B811DB11.namprd16.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f876808-c3d1-4a97-2fa2-08df6558e8a3
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 03:07:44.3942
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 9026c5f4-86d0-4b9f-bd39-b7d4d0fb4674
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2mQRS+66EFzWSNqWZ1M6zCXUWJqmsyh8UE8QWybZOxvTLGT+av0zVktZCJPqawjU/e6SCo7Pz/FuxlD3Z1xG9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR16MB4721

On Wed, Dec 23, 2026 at 11:53:20AM +0100, Maxime Chevallier wrote:
> Hi Charlie,
>
> On 12/23/26 05:47, Charlie Jenkins via B4 Relay wrote:
> > From: Charlie Jenkins <charjenkins@tesla.com>
> >
> > Commit d21a374995df ("net: stmmac: raise TX completion interrupt at the=
 end
> > of an xmit burst") sets the IC bit on the last frame of every xmit burs=
t.
> > Traffic that is sent one frame per xmit then gets an IC on every frame =
and
> > tx-frames coalescing no longer has any effect. Without coalescing, thes=
e
> > extra interrupts can start starving other processes.
> >
> > If the TX coalescing timer is already pending, a TX clean is guaranteed
> > within tx-usecs, so the end-of-burst IC is not needed. Only set it when=
 the
> > timer is idle. A frame sent after an idle period will complete immediat=
ely.
> >
> > Fixes: d21a374995df ("net: stmmac: raise TX completion interrupt at the=
 end of an xmit burst")
> > Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
> > ---
> > On my hardware with a udp/tcp mixed workload:
> >
> >                                pkts/irq   pkts/ic
> >   Before d21a374995df           24.20      24.41
> >   After d21a374995df            2.22       2.11
> >   After this series             8.23       6.18
> >
> > Before commit d21a374995df ("net: stmmac: skip end-of-burst TX IC while=
 the
> > TX timer is pending"), the IC rate was close to the default tx-frames
> > setting of 25. After it, every burst raises its own interrupt, one for
> > every ~2 packets here, and one per packet for traffic that is never
> > batched.
> >
> > This series is a middle ground. Packets sent while the TX coalescing ti=
mer
> > is already pending are coalesced, while a packet sent after an idle per=
iod
> > still raises an interrupt and completes promptly.
>
> There's still the possibility that this regresses the BBR use-case that
> d21a374995df fixed though ?
>
> If we want to even things out even further, I think we could lower the de=
fault
> value for the tx coalescing to something like 1ms now.
>
> The value of 5ms that was problematic for Johan came from another perform=
ance
> regression on ipq806x, reported by Christian [1]. However, this problem h=
as
> been solved since then by Nazim [2], I tested on ipq806x and indeed the p=
erf
> regression is gone on ipq806x even with a 1ms coalescing timer.
>
> I haven't tested BBR with this series though, but it'd make sense to lowe=
r
> the default timer to 1ms alongside this change.

Yes the 1ms default seems reasonable alongside this patch. I don't appear t=
o
get the BBR slowdown on my hardware (Tesla FSD SoC) so if you can test it t=
hat
would be great.

>
> [1]: https://lore.kernel.org/netdev/20231018123550.27110-1-ansuelsmth@gma=
il.com/
> [2]: https://lore.kernel.org/netdev/20260529064659.32287-1-muhammad.nazim
>
>
> Side note, you're missing the tree name in the patch, please follow this =
:
>
> https://docs.kernel.org/process/maintainer-netdev.html
>
> net-next is closed for now, it'll re-open in 2 weeks, please re-send at t=
hat moment.

Oops, I will resend in two weeks with the tree name in the patch, thank you=
!

- Charlie

>
> Thanks,
>
> Maxime
>
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 20 +++++++++++++++=
-----
> >  1 file changed, 15 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 296ada1990f90..2b6c91dae3b71 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -3372,18 +3372,24 @@ static int stmmac_init_dma_engine(struct stmmac=
_priv *priv)
> >     return ret;
> >  }
> >
> > +static struct napi_struct *stmmac_tx_napi(struct stmmac_priv *priv,
> > +                                     struct stmmac_tx_queue *tx_q)
> > +{
> > +   struct stmmac_channel *ch =3D &priv->channel[tx_q->queue_index];
> > +
> > +   return tx_q->xsk_pool ? &ch->rxtx_napi : &ch->tx_napi;
> > +}
> > +
> >  static void stmmac_tx_timer_arm(struct stmmac_priv *priv, u32 queue)
> >  {
> >     struct stmmac_tx_queue *tx_q =3D &priv->dma_conf.tx_queue[queue];
> >     u32 tx_coal_timer =3D priv->tx_coal_timer[queue];
> > -   struct stmmac_channel *ch;
> >     struct napi_struct *napi;
> >
> >     if (!tx_coal_timer)
> >             return;
> >
> > -   ch =3D &priv->channel[queue];
> > -   napi =3D tx_q->xsk_pool ? &ch->rxtx_napi : &ch->tx_napi;
> > +   napi =3D stmmac_tx_napi(priv, tx_q);
> >
> >     /* Arm timer only if napi is not already scheduled.
> >      * Try to cancel any timer if napi is scheduled, timer will be arme=
d
> > @@ -4707,7 +4713,9 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff=
 *skb, struct net_device *dev)
> >             set_ic =3D true;
> >     else if (!tx_coal)
> >             set_ic =3D false;
> > -   else if (!netdev_xmit_more())
> > +   else if (!netdev_xmit_more() &&
> > +            (!hrtimer_active(&tx_q->txtimer) ||
> > +             napi_is_scheduled(stmmac_tx_napi(priv, tx_q))))
> >             set_ic =3D true;
> >     else if (tx_packets > tx_coal)
> >             set_ic =3D true;
> > @@ -5014,7 +5022,9 @@ static netdev_tx_t stmmac_xmit(struct sk_buff *sk=
b, struct net_device *dev)
> >             set_ic =3D true;
> >     else if (!tx_coal)
> >             set_ic =3D false;
> > -   else if (!netdev_xmit_more())
> > +   else if (!netdev_xmit_more() &&
> > +            (!hrtimer_active(&tx_q->txtimer) ||
> > +             napi_is_scheduled(stmmac_tx_napi(priv, tx_q))))
> >             set_ic =3D true;
> >     else if (tx_packets > tx_coal)
> >             set_ic =3D true;
> >
> > ---
> > base-commit: 8092f60a2062c617212ef365fc78259a89286a02
> > change-id: 20261221-stmmac_burst-de28b76f9d71
> >
> > Best regards,
> > --
> > Charlie Jenkins <charjenkins@tesla.com>
>
