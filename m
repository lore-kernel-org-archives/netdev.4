Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796010880;
	b=l5CbB9lJfWdUQxpEcyr47C0Wp444oDkpkmTPk7OL/Rfl69p9xoYshDk7pdDaMq/6LTsS
	 MsiNvwly56uGiMSu5IrCXEDZwtyBvSBrvjuYwb0uJQKj9qydV4atUufRur7gqL2eXEYNL
	 F40TWPpefxIEHa6+cZ5dQG8q7MP23YQ/eEuHj6+nP7/DUWigtd2mFOSAElgkhH0BVHYbz
	 wgajSKHvTcJsdvlP2Mew3Fs5biPBwZdo2MefjhsbVqf0wyVJSYXxtnS+JfpwkzczUP+as
	 m1A5XE/yFYqj05NWiTM/3Fol5nEZMqhFANhHclVshIF99pk37zN12SpFF3d2K50Dd0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010880;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	bh=qnTlcNDDjQu+6ELCVn/7AbWOC/JzMOGLx/V+pv1g+wQ=;
	b=C2LBW2KhGzCPjBVixLz9zKj/Dhp+f5RmBkQ3JJpVmERPp2+chdOXxZw6KGqCarsMRpIT
	 +x/lDmsgKDmBDVzzShvKk6D2e0Y0zeySc1+NA7AyJZsGcToOBIWQi5B+B7ZtKbuIrNjGm
	 Fr0bcM7bQRBxBYPLrNpOofda+szalJtRwb5UERuIxGzu3U0QXJEI8Z54kdjaqebgsZzL2
	 mSgMFH0YGyAwaDnPThc45JiXocriXYkInp4IrpRIwxm5U4ZmkbTK6peD6kFiAqP+wdSi5
	 Go04Vr60oRIV8sq0/C7k8fgamonmDom4s14fhf0zisKfCfiDiobGkrvDIAxs0DBCEcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=JXgc3EbS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.67
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011067.outbound.protection.outlook.com [52.101.70.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE16606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE16606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=JXgc3EbS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yecvyHXCpO9LmIAcHxsOZpzslf0o0/DabifIG2zr3E3vIGO58r2rHiVDryOW5Sp8i7pl0frkDd+HK6ObIIci2IG0SSTOdpm/YH3B45p8OUy8F1UFRDYVJ4FmvRh1A3z3rHt3Wxj+DZnzOsZYy8gCBa1RXVc5OzlhP7b38/Gzr/+zAsD7kZ4YGldiVYVAqS0lgVDKEEn56r+v8mcVQAVKx4rWYdSH91WLAk0ecMef8nvy6HDNQrzuBDTmln3QWmVmoxSVqFsLs0NiMCELL3YXh2AbZOrais8qucABkGiQ0/9vq7W7G1ax/o4EjhJb6Y+4/enMW2QZxOBERJjNI9L1kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qnTlcNDDjQu+6ELCVn/7AbWOC/JzMOGLx/V+pv1g+wQ=;
 b=GqOFQCVPYG5A6A9szHi3PL538rNrPbAftdrvvrZX71nUuMRc/yHXm3x7RmKZd28EBtgAdrFCLMNEChIPidiVDPdoDLrY3RP9pJwZ67SWEViqP/xXGWxk1oLjkU9gq1IPW52oSRDtmsuuFCZg+feEO2f1xrnKiY6FsGeTlgXXFcGerb2d5fWzBdus05GtW+9Mu05KNpUldw8kvRpwH+1GpyzALrJg069FFlqkSK/X0zDp0qtpJTYNhgugdUnUL+IQesugCracH1Nsc+taRFxjf12kL/wtYwcfdg+9pRFCH+1N/KznrG/jfZUhv661BqWf/rs7lE0oTfd2BZsBCAHxpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qnTlcNDDjQu+6ELCVn/7AbWOC/JzMOGLx/V+pv1g+wQ=;
 b=JXgc3EbSilvfwK/yUNhGoovTdjZjCR4AI98qvUgnk0mjOXG1dUIcDCuYGgufVf3b2/A2aQPuVDWRVTT0h9v0IKiuNTxF/6HNI2poboTXt+pwBgIsfFyJg5O4Lp6F1JyhVLK8hr2kcpcyRo+GRlngw1TjMA3NKV7zLa/AAEl+/3gBP9/tRwfHJwzsIrq0gIjfk2KwnPwJZV2xtymqmjmht4qn8DkQymx2LddEaVn4li4mKImY0mrFsplExsC90lwIvrUn3pqSdJ9vkmcJmR51L2fCAPlz8FbSxoswZopLtanjScx+0hcVyZsnf05D2uub2AMkVQchFdCNkrUGwrwO5A==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by PAXP189MB1831.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 30 Nov 2026
 03:54:36 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 03:54:36 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, Jon Maloy <jmaloy@redhat.com>
Subject: RE: [PATCH net] tipc: require a NUL-terminated media name
Thread-Topic: [PATCH net] tipc: require a NUL-terminated media name
Thread-Index: AQHdfIFv/MDZK02GLkSQlgMaQUV6ZbdGA5oQ
Date: Mon, 30 Nov 2026 03:54:36 +0000
Message-ID:
 <AM7P189MB11373C0A642FFB1A7AB9FDEBC64E2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <179553307369.1670514.10258867019821056369@gmail.com>
In-Reply-To: <179553307369.1670514.10258867019821056369@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|PAXP189MB1831:EE_
x-ms-publictraffictype: Email
client-request-id: 108806e0-f6c4-44af-a76e-7925b9e8f042
request-id: 14bc9318-52ae-4061-4d23-08df4e95a694
x-ms-office365-filtering-correlation-id: 14bc9318-52ae-4061-4d23-08df4e95a694
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 Tm4evlVsMN5Fn9gcmMYf2wN2bUKim5gPAMMbeEdKLSOXdHmTpNYlu4SN3L0F40K06CudGKYWQGLi6w64+dJmirXQMGY9dd251GTsvjfszXbR8DIoNdIXCEtI+ZpJjfaj5JXJeG0z+T4fgRXWuD3eFtwuPDlVNJedkvKb1ll95o6AffWU81LgLaIj0WuL1eMjiWCkbrnWMle9r1N779XDEBEEKI+rPIyPTvXRxyuWuOgLf4RFfIJ1EM8QilnnezQbe5nw/CuwHN86+zWFGKFaHRLV4aejGbaGzUxrTrv+xeuPofARmo8NH0F3qhBjeAMooj3dm0fELQv5YrZ8w4FVMJXstPW3YxbffSfFLKLOrmhuOByrOAxb+36NU3vxd4Fc6HAT8P3IRTTbAX7y5uCe/DkE5WBZmn8zwRQZIEUZylWft2VpVPtAhkvhY2S4Mf4JOrK672MF74K2oD/EfXY5CCp1qWLBV4lnjOXePR7vZ+Jz5OZxdz4WK8NJCh7S0MMAIIPs7RtzDL0trl71/Vji/Shcox/zGzwF325ZAiRzSjrhUsYYs7UMfLEdHUQwwsjLraqpv9mT/Z5GgovHis8cqcih5IEq1zE1GOWyxlFy09vmBcnq3tq69GFR1uJd66LXGfLfuM6UM6F5/YVHOMgIl2Elc9AnsK0D3Cp6X7vbJ2dXvfwynAVIKlkrdwrUReQREyiEFUKJ4Ht47gusJexvDA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?qZrcOFrj4triN+ZfNwbMZbK4+YMhgkI+UnIQ6z6ctxOKe4fNdiEm8NRII88O?=
 =?us-ascii?Q?ltCK2ScOkzqezV9unyzDMCuSIitg/iRi9UzAJSk35zKaS4stbqMZ1jBjZIZJ?=
 =?us-ascii?Q?SeNPqSJaSXXhkEPxLjjjTYSXfCZGecfG7bbCIVpHZB045t5iXQYOshZTaqLJ?=
 =?us-ascii?Q?Xj4ESdKk9T8f1CjembE0cuxEeE7YJ9K9togadZ1x0ZEwsF2uKDT9jEmmhuHV?=
 =?us-ascii?Q?lfLkrtNxtb/R441d3bpcr+PZ8qfiVDiylKaMYqAhztLLk6u78SAHN485PfXP?=
 =?us-ascii?Q?9Tb46jWPUzDE1QXbU3QVkuX3x0mokKb5eAsz0e+718W4hNPYoGlhneEw18tR?=
 =?us-ascii?Q?0uyfqUCyclOhv7Y9WGrfZYjlfSREh1mtvZgRmvKhcYf7uFxxA9jMLpCQbmkc?=
 =?us-ascii?Q?lmxEAdKbUJrwTRRnwiUhUQbqCEhcFri7dv/0DPalRWcnSpr6Y6Je/xiAF/sD?=
 =?us-ascii?Q?wd3nZe8M5E7G2V+UKJq0CK1JRAUwavbKTRqbNkWdRbQRbBXDRFlLenOnrTBH?=
 =?us-ascii?Q?lZjOhD+udRv3DzYBp5iyMgzXrMayvr2s8nE625f/dN+Hl1r2bXnPRIRBs9zI?=
 =?us-ascii?Q?1zrm264WPhdFimgNSsy8cmMqHJygZONg/5OS3xb6rAJjwLe0NH8RV5yOcoZM?=
 =?us-ascii?Q?mSxNfQuLEbOzqFumX4D3KJFYl6fv6aTTPJ8kUaW88ab6SoPBAsIWJcFo1cOF?=
 =?us-ascii?Q?ox/rDId3m5x2f53t8IBM1SU4LkbsSHikNgYJlJ1ENisy+RL7rCqjGdYO7TeD?=
 =?us-ascii?Q?SDNY/5Kk2KHhdv3nozFvpLBsdtGKBL41ADLLCVTMfpZP0tonkAc9GgT3SW3q?=
 =?us-ascii?Q?1aRYYh7p2jeB7icYFBx15EayM/jzGNDc6PAF3JmP5/Ii9oHTWRmHYlNAAQ9Y?=
 =?us-ascii?Q?b4D4GlwplFst/43mDjIez6Z00nB55gaV94rcjvIxU4a97MzMrx9AjVc8+CRV?=
 =?us-ascii?Q?LyA4iW5lD2U53YLmOKw8f0PlbaZyqez9/1Y0Q+7tyIwKLkzAu+ZY1eMvLYLT?=
 =?us-ascii?Q?nu3IrqQYH1E9n5OdK+g0+bBaA0VNEOg229a6AjS4AgTO+JQV+eWiF8+PFsDP?=
 =?us-ascii?Q?mNI3Yh3iu3gWijhtLQiYAJ9fKU98HiUPdLO6bP0Nv60K/OtZVnhLc0tuNjus?=
 =?us-ascii?Q?C69thk+OVh17ZsVZ/j8rzLcEhXzzGdnKV8taLQ6nPZAsJAAThgodEsccYRMO?=
 =?us-ascii?Q?PV7VY51X8LD+lfiUI8HAsaTDFvJ/58FkjG/L+Rp51SuvO2RNftT/xzYreHyG?=
 =?us-ascii?Q?PuUDhHGMUo2cuVr3Mc7zz21X1AqKdsqN36cmqNhibaaRu/syMqm5A4IlgY5F?=
 =?us-ascii?Q?ItB476A5o2dDs5frBWGVUSfoguUWtvEILcVQQsBZK0kWfJxHWsk6zIyWkac9?=
 =?us-ascii?Q?MCn3NjNrODl38PekNEQJ0RJmgu/9rUN7j/6Q4ObDFT5vE42Lt3LIkThw7Zm4?=
 =?us-ascii?Q?ZG+j8dp3/YHC3KWxLk7AczhRuPqnjbnsz0AM/li9AiSBTBbdT6q+WFJD69yV?=
 =?us-ascii?Q?0zidxZHBEF4U8gvUYiWWDPSJ3G7KyHZsFm3mmAAMwpNc4poXnCzF2mSfukgv?=
 =?us-ascii?Q?T1raqMMOoywKFV/paxOYH+9olPgetVknpAGuTZFl45Savn4H//B367+svDTa?=
 =?us-ascii?Q?A8UDVZn4PE/1KsRZs64ZaxWv1DVB4cIB1vqqs9xXOjGIg1VQL9zyy39NAF/x?=
 =?us-ascii?Q?8dxuabLU/YVGzcYOgXwLDfvgwxXjNjIcv6kxznix4TBQRrqeuW783EwVdjN8?=
 =?us-ascii?Q?4kFcjBx0Kg=3D=3D?=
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 14bc9318-52ae-4061-4d23-08df4e95a694
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 03:54:36.1468
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZxgJytYr54aYGwmk7ZzHmwjZIuV9PheXlR5Plmr3Ongz1/DeoM3JVsygZz9kZ5/QJUZ4XpYT35wqRNeEsPT0GzuSzTK6g40nsqD7DPlJ+Ds=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXP189MB1831

>Subject: [PATCH net] tipc: require a NUL-terminated media name
>
>TIPC_NLA_MEDIA_NAME is an NLA_STRING, which may lack a NUL terminator,
>but tipc_nl_media_get() and __tipc_nl_media_set() pass it to
>tipc_media_find(), which compares it with strcmp(). A name without a
>terminator at the end of the message makes strcmp() read past the
>attribute:
>
>  BUG: KMSAN: uninit-value in strcmp (lib/string.c:267)
>   strcmp (lib/string.c:267)
>   __tipc_nl_media_set (net/tipc/bearer.c:82 net/tipc/bearer.c:1381)
>   tipc_nl_media_set (net/tipc/bearer.c:1426)
>   genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)
>   genl_rcv_msg (net/netlink/genetlink.c:1209)
>   netlink_rcv_skb (net/netlink/af_netlink.c:2585)
>  Uninit was created at:
>   __alloc_skb (net/core/skbuff.c:716)
>   netlink_alloc_large_skb (net/netlink/af_netlink.c:1202)
>   netlink_sendmsg (net/netlink/af_netlink.c:1896)
>
>Make it an NLA_NUL_STRING bounded by TIPC_MAX_MEDIA_NAME, as the
>link and bearer names already are.
>
>Fixes: 46f15c6794fb ("tipc: add media get/dump to new netlink api")
>Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>

Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>
