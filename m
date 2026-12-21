Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849220;
	b=2zt5IZ/3Zq1lQg6d1P/n3xijKaUjavX+rm/No2IllUz09MoWWcnNdtCjM8ExqIGHscJz
	 deVM9E/FC8rkyyS30xLzdOW0z1nh7kY2Ca/zijZOHvceaEbh+WLHo1NW81SzKdeMC+Y8l
	 Q9A+l3Vs7gSyWwDFCusZVbg3EiwLsMPUTra51bMhozjEyr5hPIek+ePJIapYMy7FZ2KEi
	 EkSJi9FbnRUHF+ahHcx8twv8Gwbn+wIsJ/lIA76ubFJakF/5R4dKI9Gq4pnmYVRJHO51X
	 G88NHXJoLzw8yiNXxAWwrwuBCYewrAyNeQTZwrqmvtYPUkAPAPgYcdBeq4MqGZ8Gqrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849220;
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
	bh=s/AJr8uqkEg2wPM9DpboVLBbr2SbITw2tEZC+nMY0iM=;
	b=JSYuiPl9yfFX5RCZaIzRNoJmewSJnJFgOwuuFsdtufXCgiy7IzJRPZmIy12qrAwNB76G
	 0va4eiyku3u24ygaP1t/6CSM2EG6J5heOeDZEm31J/iSAvfVo+A9ft+6UoPX97A3GIMVj
	 2/TNTxeY9uJ/GblSmnOx1Zr5Hm8z+ygyvWnbmhCuA45/um0vYMyQ5fdh7GmoKbbveRpiq
	 sGcq/HA+pRhr37WhN3s74BP3cDgrgWY9zaUZtQeDA3mA94Uz+VBYhuhC0uQ8YuFQi4ckN
	 BVL3WrGitTb3o/fShKNIm85HEF0+Bgtet1crAuu0PuMHj70k5PUieD+UOQ8ceyuiIWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=deTVpR7E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.4
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012004.outbound.protection.outlook.com [52.101.66.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46946606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46946606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=deTVpR7E
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ce/vWLlpdE3OzeOPHCy3XI9ZcWvpIII4/FtDpPuLmxKR+KdFe6g9g1ZZAQFEb1M/XOR+0rXKaSnhlw2L+X7Tka++6Za6k+sptqQHLbtMvLYCNJDiS5Sm/AlplNzhefb9j4lz9wt7rtZPLETdR7d9resh0y+jUqbyPDYqSb9rfimBp3Hd6KsTOeQ/lYVrTXemXswuEjumMwklEjYYIKPOa+M2AOnFUg/z58VUjpzlr5M9/qxpphqyMSqRFUOwdZQ4+GX2BudELFUdC62LZSbwEN7m4ysPnbYsY7Gh8E8IITwqHIyl3dKOF0TO4pSN386aBROGThcox/Z68zPb6vU6VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s/AJr8uqkEg2wPM9DpboVLBbr2SbITw2tEZC+nMY0iM=;
 b=bksmO+lg5VI4L73dwXPEVC4po3ciOYfhKP28jw9u1FCOhO7+/1mteYBTy3YNpM1D1UE3U9I8dEZjliG4iJg3CJV+OOypjB4kJSB4lwga/yKtJjfLf6Y27HTgkuyR1e18cXh1lOIEEpDQ2Gbt/b6Sb7CMxmvPamep1+soFfeGUFWBlZdK9qkujS0pmu9z2S6PjfPcOjNytPFZnQyjol/2Oi7K741Zcm6Z17FgyjivXLQ6hHE7Ou1dgXXtRxF/6tCSBL+SX2f9Yog8xuiOJKTcYDZB3b0UMQv7HT/qn2bWc3N/CNkuL9To1p4VkpLSxQShmUHveSDVHFy7oob0eEzjqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s/AJr8uqkEg2wPM9DpboVLBbr2SbITw2tEZC+nMY0iM=;
 b=deTVpR7ERgUMm8o82XbPAC7MKOEf+XBkpgOfMPRHYU6Uj+iQ1TrS4NZ9eM4zHnKsMJYVi4K3nucECo2jZ/0TbDMKFOAUWwZVh84M7aBq+dRfD8E39rxMOWdhijyJTK6dV8cE7PEyyN6Ke78C5nOMMyoLApgTzAbVCMWbYpmTXa+sikMs/5PsOs5zBqJFsIyQXqh9xoCPbAmOyCDfhAdM+JUJAJ0zUnEYRTjEbGUU8T1PmpA535RzeuCsKmMYs4HwQH2TzIIFrnae6YPBvTcsJyMtZLN00eb4iyuYJDK3OHj/HpgrohLshJhRO8yY+R90YjwuDE7UIYR26hqhW9Dlmw==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 VI1P18901MB0816.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec 2026
 10:33:36 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:33:35 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Zhenwen Liang <zhenwenliang@google.com>
CC: Jon Maloy <jmaloy@redhat.com>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, "tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: Re: [PATCH net] tipc: don't distribute an empty bulk publication list
Thread-Topic: [PATCH net] tipc: don't distribute an empty bulk publication
 list
Thread-Index: AQHdkTMRnV4gM9GiRkGvkaGnob3P0LdnSGKk
Date: Mon, 21 Dec 2026 10:33:35 +0000
Message-ID:
 <DU0P189MB236940F3B416639C29B9682BC6592@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261221100715.2136192-1-zhenwenliang@google.com>
In-Reply-To: <20261221100715.2136192-1-zhenwenliang@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|VI1P18901MB0816:EE_
x-ms-publictraffictype: Email
client-request-id: becc8a87-c86e-4a87-97f3-1dfef5e54cf5
request-id: 61418bdd-8f75-4dd8-40f1-08df5f4dde71
x-ms-office365-filtering-correlation-id: 61418bdd-8f75-4dd8-40f1-08df5f4dde71
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|22082099003|18002099003|38070700021|261026140227099003|10067099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info:
 k5iqOEo5jDQdi3U/lYnuUIKDDb1DOFOJzA20M9+qeUcVxRt3ftNzlLNOFasRprCYJSXJLpsNhA27rSKVpOYZWEd4kQh7QI9EA/zCqaE2ZMXH6NL9e7IqD+uIjjSCFF0fEnhED5xHtjB3daKk8UVA3IwCk/UrYByPo+izSQkZGWI6hKvmMV65MKv9YmvFBd0ccL6Bs0mIuYJQU9bE9spYgEqhxYFCCi4U/oCkV72+7GrzoPFBRDltse9f0AtNeJS3/XYIFb3cdPg6WZNhSsMX3k71qO24O2ApHHYciqE8l8fEuh0MMBqx34RZ3pjTp/gh5CMqOQ6IXSiUJT84oEyS1CQwiv4VwQnt8LE792QEl+TDC+4CkXffV54VeYshRBcpzIbrK9+9M3CNlVMnJs/ZfVuPEmecmRZkFIMQx1gWUmKtaR/HgEoY300v6SLl5aDCEnLunQvlikJBJejL/Cf8B8himfX762ldphwzinYnp47hUGiA/9mHSxD7+8axMvkwb4Xc2D5Re5cwQZsUZipjfCdTpE/eF3qe3SFvEdFpsCoeK+THH05dDtJcp/c54H31b9JQj3M+ab4e3NeUNOpio7EY5uPdyBsxAdsHjR2UikZuXQWxJAF16aOluxMU1UbEUTmDwG8NuuVFwDxn1kT90aQnZsZjbMQ9pzORcTvypO8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(261026140227099003)(10067099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?jZN2ePw6Y0+y1ePyVRkXaKjlPL7Rpj0IDB/0mOug3KX8ha7pY34G2e4EFT?=
 =?iso-8859-1?Q?L8QKknkVeQsZcX90P7+ivjgEgvuJOjlDKyTB8nb6OiFljjj0exBEBX+6gA?=
 =?iso-8859-1?Q?in43qmzzilUd0NNa/NzTxNPJpvpSxlBoCysYIZdB+EVbL3lq+NpfDt2c8+?=
 =?iso-8859-1?Q?+MXdvZLZzUghjfPY/ogG/TmMgsdy2r8f8Pv0ckhUQXNX2lJwNjVMMO3Gh0?=
 =?iso-8859-1?Q?t7yWaTv96Tm6RcSBIM3xpPU1fA3Vo5dkrbWhquZbYbjrL7q+sp5ZxARxSI?=
 =?iso-8859-1?Q?nF1duJqqPdb2RbBjuphDobD3T+mYDmTvz8fcYeZbBVoRKrYMqM4zADOcGJ?=
 =?iso-8859-1?Q?Ko9a3nwImPpreffPFsURJsh4e9aExaBHF6m3LPGXqjvo47cDY6CnA8/9MA?=
 =?iso-8859-1?Q?nygulgSSJMQC27R9AzbeeaCBxi26gsXknSg3dHnvrPxi2cQ6BMK80MSYPV?=
 =?iso-8859-1?Q?ki3xfhcQadP+PZvblPDnQDTCwoXawh255B/WY9YZ5Ze5YuAEu0StQdVQIr?=
 =?iso-8859-1?Q?ZVh3O/6azTVpuzsG1zQPGsJG/pvqRuRsNYH7v6cyqZEQn+tgzu8wGuwRsi?=
 =?iso-8859-1?Q?+1O+tNbtqhk5eC85Tm4ji/l/e1TJiVrHVKP94Z5q1x/KlX1C/PTf8J5Pfn?=
 =?iso-8859-1?Q?kxoMZ1N95l3vmqIaijQawkY5n40f5M9tPnh80+FgPmx0aE/3gooKA7VbQo?=
 =?iso-8859-1?Q?dNxPpF846mnRInvMV8qf3kWEMBsU3jRAKnoQ+uneAqVprz2XnOLkyJCbCw?=
 =?iso-8859-1?Q?V7qoKxPDDdis4tQg9eWRpY1i6r7lQFzgD7CsvxPt4L8JjHej83R6qbKZVU?=
 =?iso-8859-1?Q?M7QPj3WONvHtJYMWm5yR+REIYAM1y7/+RLznEfGw/q2EzuyPU6p5RboqTn?=
 =?iso-8859-1?Q?i/K+gzvXCQZ1NWDRR9OLS6QONFzsTbdCZ87WO40nu0RIS23IPrn1+5m1MJ?=
 =?iso-8859-1?Q?FmXCi0NmAD/rkCvqSmjRaq5hLmKfu3tr2P1s+T9o+2IFuwrAkBIGBSIFvz?=
 =?iso-8859-1?Q?g5WkMEO70nnb2IuFjzTJ5czAB8zJbPUqVt3v5rWNVARdbjgMST1swGxzRj?=
 =?iso-8859-1?Q?T73zaRSkOQE4wHa6G11j1WbC4ibvIIG+UCirQ2T9+H8OlyFpCu8XPfyaD+?=
 =?iso-8859-1?Q?dj4ojlIxcDz8wBy9PDkFxdKSTw+g+eI5zshh7MWnf0Enxxw2Ab0vJJ2TqD?=
 =?iso-8859-1?Q?F39vPf/1qcP3IrF1C/wC3hnDiIYXV7/3HHZ8VtSlhtm6542eknPHtgdtbK?=
 =?iso-8859-1?Q?+RSqnBljBlwbHirQ+QDOhPdAwTfmArI6PGvQBdwJtPnAcTdCBe/M4MAb5B?=
 =?iso-8859-1?Q?4Zl8e9pbncgylIeayEadctA0CK26Z7vAl0J2M/9Xb/6UYSH1n7pKsgznwK?=
 =?iso-8859-1?Q?quW6LrscvNUvICewltwAZHQlMzN4ilsjEW0bL37wnPKVEP4k/2Pbu4pTNI?=
 =?iso-8859-1?Q?toOnXyJ6ki0CbE6Hi1n7ltuxramhxQKp0XYXElq5dvKVdaZgBsyJ+yz77Z?=
 =?iso-8859-1?Q?nMyVnqsZZQedsEV8l8qUGb8JYv1RaX+OEKadCLwnLzjKWQBrCeirtWZitH?=
 =?iso-8859-1?Q?tJESwhqXuxVe6YTMmL/zEzk0JiO9B/9qKcGwvRKHW6kvVxlcjh9eozTEOj?=
 =?iso-8859-1?Q?311WcmEqW83AgQWbhOaZeUPO5ysAjalPQE0LoacU7aLL0s1vXgS2qqurFw?=
 =?iso-8859-1?Q?39cyyBtdrlw5aq/ysqsyUrNeCn8m8rHSv9tpaQLAITKSUDiff5713fnWcX?=
 =?iso-8859-1?Q?MgXB6PpQ2tJlN52UqQ+P+jVZzWJbNm4fgF2LEgtYPlhbxYeFsdB3UhiOQB?=
 =?iso-8859-1?Q?CF/IXdUCZxt0moX6ekGLsWfe4CpKyyiQQBDFyfKPi6+80k683J6lhk9Tb7?=
 =?iso-8859-1?Q?Zo?=
x-ms-exchange-antispam-messagedata-1: L10UjAiy0GQCtA==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 61418bdd-8f75-4dd8-40f1-08df5f4dde71
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 10:33:35.8938
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mXKGu7ln6k4f0f5gnpu8FD4dbNLeexKABWUXfDCNxckzPPCNRom/KxM+GHuKAKFE7pfTeEhDuHCY6xoNMHovZk8ckeywr/zmLHrKKGn7jLs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P18901MB0816

>Subject: [PATCH net] tipc: don't distribute an empty bulk publication list=
=0A=
>=0A=
>tipc_net_finalize() ignores the result of publishing TIPC_NODE_STATE.=0A=
>If that GFP_ATOMIC allocation fails, cluster_scope stays empty, and the=0A=
>next peer that comes up makes tipc_named_node_up() run=0A=
>buf_msg(skb_peek_tail()) on an empty list in named_distribute(), a NULL=0A=
>pointer dereference in softirq.=0A=
>=0A=
>Return early from named_distribute() and skip the transmit when there=0A=
>is nothing to send.=0A=
>=0A=
>Reproduced with failslab on tipc_nametbl_publish() during=0A=
>"tipc node set address" in one netns, then a TIPC link to a peer netns=0A=
>over veth: Oops in tipc_named_node_up(). With this patch the same=0A=
>injected failure is harmless and the link comes up.=0A=
>=0A=
>The problem was found, and this patch prepared, with the help of a=0A=
>formal analysis tool we are developing that uses AI assistance; I have=0A=
>reviewed the analysis and the patch.=0A=
>=0A=
>Fixes: cad2929dc432 ("tipc: update a binding service via broadcast")=0A=
>Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>=0A=
>---=0A=
>An empty cluster_scope is a valid state, and retrying the publish in=0A=
>tipc_net_finalize() would not help with a list that is empty for other=0A=
>reasons.=0A=
>=0A=
> net/tipc/name_distr.c | 5 ++++-=0A=
> 1 file changed, 4 insertions(+), 1 deletion(-)=0A=
>=0A=
>diff --git a/net/tipc/name_distr.c b/net/tipc/name_distr.c=0A=
>--- a/net/tipc/name_distr.c=0A=
>+++ b/net/tipc/name_distr.c=0A=
>@@ -192,6 +192,8 @@=0A=
>                skb_trim(skb, INT_H_SIZE + (msg_dsz - msg_rem));=0A=
>                __skb_queue_tail(list, skb);=0A=
>        }=0A=
>+       if (skb_queue_empty(list))=0A=
>+               return;=0A=
>        hdr =3D buf_msg(skb_peek_tail(list));=0A=
>        msg_set_last_bulk(hdr);=0A=
>        msg_set_named_seqno(hdr, seqno);=0A=
>@@ -219,7 +221,8 @@=0A=
>=0A=
>        read_lock_bh(&nt->cluster_scope_lock);=0A=
>        named_distribute(net, &head, dnode, &nt->cluster_scope, seqno);=0A=
>-       tipc_node_xmit(net, &head, dnode, 0);=0A=
>+       if (!skb_queue_empty(&head))=0A=
>+               tipc_node_xmit(net, &head, dnode, 0);=0A=
>        read_unlock_bh(&nt->cluster_scope_lock);=0A=
>}=0A=
=0A=
This patch is wrong because the list must not be empty.=0A=
I am working on the fix: https://lore.kernel.org/netdev/20261116063529.6185=
-8-tung.quang.nguyen@est.tech/=0A=
(The fix is not merged yet because many pre-existing issues need to be hand=
led first).=0A=
=0A=
---=0A=
pw-bot: rejected=
