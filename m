Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798516661;
	b=RUclZHQwkNWtpVYNOG1R7n/k9XOSLPZhYmqgu0OPKn2wLstO5GbRjZoPNyT8bS8rcM6d
	 OUEUtcI6bqmmS0zbcS6fImyXk1kB8uNhyZx3GMVB938SoX4eR+YJlnF/UK2XA6QKYFjPz
	 YPjRLLTpzV/JGASO3rKuQwLqM62BvevZDwncvTRCApCSjQb6GJ70fyiTiVrmuWXxv+DVd
	 TKmB6/ak8xs+HH0O4yy4Ug7cXjhDQ7DvzC/5tZ6+S3cyWgFOdFAKaRKlXhAQdw2A0HgBd
	 GlMT1gcuY4WcZ6l+6EIEZ4bM2p4HAzWVWjXOWIBcu0FR+IHf8tdXtYiaPgi4y43PaVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516661;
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
	bh=vyK5f7q+0q/Z9Y+Uac1TjdhzHE3jooTxZ2MvnOZXmus=;
	b=RPvs+JzSFQWg1WoAsU4i/pq3PISr9CCafit+HSyjBlqwfybFEAPCraKn8BuwISQU85PU
	 5P4+gdAiR0HoZnK2iH7DEs0spDwQwMBk1lluw0Dd9pFTnq5NckAOVsXLtCmnJ9Fj1TOJB
	 a+N5AMgkAvJgcPj1Bxh+tPt8JA2fJmTmzNZkbXxkfcOPXoykr6+9EJEUExyaxYXueB10V
	 imFsAke0SQcMNLnY7zFnkpNwx1KgAXJnGFvL6Qpqqcr+JHzyOBnN0VcZN/rvbkjTYjOfa
	 dEBsbLxlwSx7xkg/S79eVPtH5rQRd67jcJz3yxqig2wyEWajY5G8Aq6uNsAZKghYx1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=IJ1b6pqY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.47
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012047.outbound.protection.outlook.com [52.101.66.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D37606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=IJ1b6pqY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SgIOdJg5/KGVZNvDk0zxYtJkqE+avf9BaF3J2szBHrcVTKD2Kz/N8qexyf9e/qbMCogEnHQ4wIpoMXYT9a2Vc2Dyk6uZ14Cc1FMYdt4mGwwYMQFTHsoNCrYb8nRJiJNbcv2MOJqnKRqLFZXVxVwljQuwT7to9h68Js33x+s+gfClxz6JJOWOSs1j1hmiQKW8DkKy1X/utj9aJ88o3s9HklksydOhjGfcUO6YeQMCEksN5vUZP19HRCtwW9nd2PYd8YUSSSLdMkU11y2rmE7gYYJlgp9rO1x8YpsoNTnMHgnf2vABR5Pwm5vkSecKKmVCyOjCWfqyTngycLoDF9tWkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vyK5f7q+0q/Z9Y+Uac1TjdhzHE3jooTxZ2MvnOZXmus=;
 b=hsGohBeC3ajEKrza5B92/O/NkSK5nycFYfYoCSKf0Qzk3juvLvhvyC72bjVXG5vQDEeU19hynVw+1VGerZ+SlP9BuHNRQwl/ve6ukEA4m75k3TR0vHP501bYYaMK5FtJnSvx93Xk5yGVWtSmsT2x9F4/EhgKs9+tjEkAIixCkrtKbN1RZL2jsOF5JmEL4ElU4ADRjYVC35TYqlp+tcAQv0kM1vCK0nDlNKMOYc5LOhoCR9BRnat/wg3BUyMihIAbAVCPKNLmXvlmLgHeGCXwgB2PrHt/SxV8HUOfHVfHRpaqt7SY32jfVZ3coPvaP1+km/VUEb2QRO91WJ67KewA4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vyK5f7q+0q/Z9Y+Uac1TjdhzHE3jooTxZ2MvnOZXmus=;
 b=IJ1b6pqY0A17es8oUUaPnDwu+xjMMd7mmNXSX5zOwgF7vRTIgKPH2Ezm/V8JQTY5/w2PYFSxe71Rp26Y+MOdaRptzKpmdXKPMyhaLboumvImq9J5CSL1XTrvmP6qKIAZnIofSYl1qJjkWsuf+E0/5AnnUd7bnZK5bcWNQY4K5DMQwhyKerjd/+hReARUkl1A+Hdh54PNpA4/GMKgWy955ORAK7WXe7EduFn0Yis7aJbXGDG6SspKXhGTjshkVTg8C8OJ7cbzjb8xzR8Yi4blu1a3UOPNJZ8lTYpHEujleT/zHxaGehN7Ob8xph7hiSm+wPtuUKbH84XV0usDKUyKqA==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 PR3P189MB1146.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec 2026
 03:57:36 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 03:57:36 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com"
	<syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com>, "jmaloy@redhat.com"
	<jmaloy@redhat.com>, "davem@davemloft.net" <davem@davemloft.net>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "willemb@google.com"
	<willemb@google.com>, "horms@kernel.org" <horms@kernel.org>
Subject: Re: [PATCH] tipc: fix uninit-value read of destnode in
 tipc_skb_dump()
Thread-Topic: [PATCH] tipc: fix uninit-value read of destnode in
 tipc_skb_dump()
Thread-Index: AQHdl0dqwfZ636D50kqtgYRmz8AHKbdzYMGA
Date: Tue, 29 Dec 2026 03:57:36 +0000
Message-ID:
 <DU0P189MB236939C3A038F7C590A7D4C7C621A@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261229034747.1730864-1-wangxiaolei01@kaihong.com>
In-Reply-To: <20261229034747.1730864-1-wangxiaolei01@kaihong.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|PR3P189MB1146:EE_
x-ms-publictraffictype: Email
client-request-id: f6a49d71-31b9-4174-9f66-7a6902fe1237
request-id: ca1e06f0-8934-40be-fc12-08df655fe004
x-ms-office365-filtering-correlation-id: ca1e06f0-8934-40be-fc12-08df655fe004
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|7416014|376014|366016|23010399003|1800799024|5023799004|11063799006|56012099006|261009223027099003|6133799003|38070700021|22082099003|18002099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 dlLSPpYkFZNIs2foHPnTi1ygy7knwmbE1Vg1gBW2ju4CnKfY5pXdaV+MfzzZ/DerrkohOYxeVKRz6tzVrMYKuAIX5K48MgNNQ2O0xK7XFw8XLFLl/b1QZb77MGAioY2a76HMHGcwOQhJTJMYMdTkdYrHS9FqL6A86ozmHQXbtXhyZ6HriVHe6ucOpVVIwgf+DXxiNsYda5Dhqpz2Y2FLSe5qftzRAqz+Lqr+8N7RflKOvmnIxJNBxXw6xrBUy3EC8QKKw9Km3VU5ygcdapWhw0wMbOFhVsp0idj2o0rs/I3dKYbkMCtQzr1i8JZdQcXzSDLq5+sc3BdHZ05Boqi5jI+DHxPWMOPOIteez4KvssmgoPvC/Z59NMTvu4D9MafZI027IuPwpH57xEj7p3h9uGDhpEwSjXzh0C5RQ8wP273udI3mAiU/wXuoitFLfQbUbQttEnRCHT6SaE/8HS0oIP7nqG2ELMqDRIpGd9OSXUjO+ZDYJvGQwViJZj/y/LuvF86lAA6yPdJUVtOwBiVTF1Y38bmJM3SS9t3/TQsRifENpVEA7+2F9Dc8TYtm/mql7UeoxAsSXbeX3fCut+BTwcRbfH3MWH6+7BYR1riBKNHcZiUJhwtn3V8/38V+Jxt6gpKttVSYzpPux6XpnnFQDk9HcGn7+tpZ4fEBEeol1wk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(7416014)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?lo+tfIPYwM+9il52WJzXLDlfEZpWISoxpv3nb8KrEE288HAEYM7GPuWqX2?=
 =?iso-8859-1?Q?n5PPPFL6vPTzEUqXRI+Ab8wObMRLyTF51CBmgsg47y0aKZ3vRpxlZAfWmf?=
 =?iso-8859-1?Q?WwEWvLCQLb+0KNtja39ddzwEYNzjT1X05hwm/XqzVPOp3g2sTzT12e+UCC?=
 =?iso-8859-1?Q?LAneYg8k2XI09dP6yOSmN5ebkoUT8oWliaWJx61cvD57S0VXs9HeWfbOZ4?=
 =?iso-8859-1?Q?2Z2Pcyyl+LdRAmd0yuND8fb7dYVqTFQP6F38OJK8Jup7oJitwXFPLSH9/V?=
 =?iso-8859-1?Q?DZKPyYGXRnCBenyNbyeYLEHw/yfkcHFtqpmBtS/xQlKBAWJou+tbSFxn5O?=
 =?iso-8859-1?Q?kyTAx2S27FB2aC7XC2hXF3ERqi7eCvbT+hND3Hr7yKR0FM27DLcF/dkd/u?=
 =?iso-8859-1?Q?BUOxb/fSSXUNeE1VitkFpdScTbdQtqZlCgXVp97jfCZDPshAvaPXchLC2M?=
 =?iso-8859-1?Q?IsGF/Vap+dWTdTCVtM/+faCXZMzMhgpcHrRyZIpihYCThHUsiQDRfCCk2d?=
 =?iso-8859-1?Q?GivoeLUCUHZVLsrD+AUCTru0xK0BRdjb8tE+guVizLBxFAvPh5dQCeyRaC?=
 =?iso-8859-1?Q?pqsuRxZUoo4NOdIG3VREtIGA8+oeqjWc73egQ6ImHi3SNNqRtBqhKePfvr?=
 =?iso-8859-1?Q?4+FsGh1fN3JxSHvu42NnpdVvo5WUUdbzhixxi95y870TFGVi7ExgjIFAoZ?=
 =?iso-8859-1?Q?Vhh2d7DsNAcX4HO2+WX4lCEBhxkfaKI8/aaK9cYQ3y3L1D0h3cg59TwSLr?=
 =?iso-8859-1?Q?W6TkOF1D4wce+XONHBQnVIC/y5hvUCC81vDq7SfIj3KmC8E+HHZfX3Tc/Y?=
 =?iso-8859-1?Q?0bMw+1LeEtmKeBqRej50GaeuDk6l2ozIcqjfql4C1bH7H6t116jBUwez1/?=
 =?iso-8859-1?Q?+sPPSVRuTSuRvWiaEN1psnDCUZOlx0y0GxIHbWzZFvO7CrVD8Tf4EDDRku?=
 =?iso-8859-1?Q?t07uFxgyIE04aN3HXWOaJwIeVABVseB/naqqRlqWlX+hjHfN5v0lB8/fmG?=
 =?iso-8859-1?Q?BzodCGDllp0oqfgpnUNf/KFLaRoSWAbyzD8ABay+iEnEPgHsL2qsa3rup3?=
 =?iso-8859-1?Q?gMfe7qHWsU3ADKVYUXx1/tuoLiVoEXmCPxChLqywvmMtI9SHwQbOAXMEG9?=
 =?iso-8859-1?Q?hu2ZLjMSVr2C4vkLQ8XgmYqjc7nMFfEkq6WXkzLGVqPtyyRFcZ0kUomsJ3?=
 =?iso-8859-1?Q?JNJ6ITnR//omGa3YYSpFBM335YAx6akNZ9oOfo9LLEpw/l+tY8QhxemJRu?=
 =?iso-8859-1?Q?c1o6noIKihk4mZS0Jiwnb2kB3HTh0YTU9oX0TD/ljTzUyuuWKSyNu+a5m2?=
 =?iso-8859-1?Q?FuEkE/I1AsyUlU9Hm0R+iN1oVb9ykBlO0HAUvfv+f6pwgx2HWUPSqjQKZL?=
 =?iso-8859-1?Q?O2ItG1uEYh2P59A0Mb+NRuvAKZjoy/NewbMgaqDvsMCI6PhLOwClSP9aMU?=
 =?iso-8859-1?Q?WuJsRa1Wmehaz9t/UQTfYoRS3hgErLdlZNUHirAlakzYmkSH80/IfwWqFk?=
 =?iso-8859-1?Q?39dmEGy2fdsa5EgxlyABGl2huqxuslB0pRz+gN9PW2uFiygWYPRYRGJS6M?=
 =?iso-8859-1?Q?3w8uPrxPtelHGugQp1zVt/xjJH/jXFH4byjTCURy8ztimcGsa8lc+WBAJs?=
 =?iso-8859-1?Q?k7hk0xi13XQeRwBH4s84kFqPfsTgQBbUSPkl9qVxvj/LCWmpXJ+JjBjwv3?=
 =?iso-8859-1?Q?cTW8Z70OtRTca58Rd1SM5pOIE1I2AbmEA5u32qOadfEv+HGABXzimmtZU7?=
 =?iso-8859-1?Q?YwCWTmbtZZur42O9xgEFCnZZdxkvmTvZJukRmZ1MLY+yNBh4nYtCELu4vr?=
 =?iso-8859-1?Q?epa6ot1LKw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ca1e06f0-8934-40be-fc12-08df655fe004
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 03:57:36.4082
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 66M5LZDvbbmB+N+ENktyjxriOn/joNMLfv1z9IkplM1GEH4DuXCwYYOa1PKE7qXRaPor7wGEciyQ/T2UjBS/B0CXCZLXZe9kBbMQixTu3rc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3P189MB1146

> Subject: [PATCH] tipc: fix uninit-value read of destnode in tipc_skb_dump=
()=0A=
>=0A=
> syzbot reports a KMSAN uninit-value on the TIPC tracepoint dump path:=0A=
>=0A=
>   BUG: KMSAN: uninit-value in tipc_skb_dump+0x238b/0x2cc0=0A=
>    tipc_skb_dump=0A=
>    trace_event_raw_event_tipc_sk_class=0A=
>    tipc_sk_filter_rcv=0A=
>    tipc_sk_rcv=0A=
>    tipc_node_xmit=0A=
>    tipc_node_xmit_skb=0A=
>    __tipc_shutdown=0A=
>    tipc_release=0A=
>   Uninit was created at:=0A=
>    kmalloc_reserve=0A=
>    __alloc_skb=0A=
>    tipc_msg_create=0A=
>    __tipc_shutdown=0A=
>=0A=
> When a connection is still in TIPC_CONNECTING, close() makes=0A=
> __tipc_shutdown() send a FIN built with SHORT_H_SIZE.  tipc_msg_init()=0A=
> only initialises the first SHORT_H_SIZE bytes and deliberately leaves=0A=
> word 7 (the destnode field) alone for short messages, while the skb comes=
=0A=
> from __alloc_skb() and its tailroom is uninitialised.=0A=
>=0A=
> tipc_skb_dump() formats msg_destnode() unconditionally.  Unlike=0A=
> msg_orignode(), which falls back to word 3 through msg_short(), that=0A=
> helper is a plain msg_word(m, 7) with no short-message check, so dumping=
=0A=
> a short header reads 4 bytes of uninitialised memory.=0A=
>=0A=
> Only print the destnode field for long messages.=0A=
>=0A=
> Verified with a KMSAN-enabled 7.4.0 kernel: a short-header FIN sent from=
=0A=
> __tipc_shutdown() reproduces the report before this change and produces=
=0A=
> no report after it.=0A=
>=0A=
> Fixes: b4b9771bcbbd ("tipc: enable tracepoints in tipc")=0A=
> Reported-by: syzbot+d00b329f053c4ed77a7a@syzkaller.appspotmail.com=0A=
> Closes: https://syzkaller.appspot.com/bug?extid=3Dd00b329f053c4ed77a7a=0A=
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>=0A=
> ---=0A=
>  net/tipc/trace.c | 3 ++-=0A=
>  1 file changed, 2 insertions(+), 1 deletion(-)=0A=
>=0A=
> diff --git a/net/tipc/trace.c b/net/tipc/trace.c=0A=
> index 7d2931521e0eb..d863094ca0380 100644=0A=
> --- a/net/tipc/trace.c=0A=
> +++ b/net/tipc/trace.c=0A=
> @@ -71,7 +71,8 @@ int tipc_skb_dump(struct sk_buff *skb, bool more, char =
*buf)=0A=
>         i +=3D scnprintf(buf + i, sz - i, " %u", msg_hdr_sz(hdr));=0A=
>         i +=3D scnprintf(buf + i, sz - i, " %u", msg_data_sz(hdr));=0A=
>         i +=3D scnprintf(buf + i, sz - i, " %x", msg_orignode(hdr));=0A=
> -       i +=3D scnprintf(buf + i, sz - i, " %x", msg_destnode(hdr));=0A=
> +       if (!msg_short(hdr))=0A=
> +               i +=3D scnprintf(buf + i, sz - i, " %x", msg_destnode(hdr=
));=0A=
=0A=
This is wrong because it breaks user space tools which always expect dest n=
ode printout.=0A=
This is incomplete because there is another place that requires the non-sho=
rt message=0A=
check before calling msg_destnode()  as well.=0A=
=0A=
I am working on the complete fix.=0A=
=0A=
---=0A=
pw-bot: rejected=
