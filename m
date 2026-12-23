Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797994396;
	b=oA7bvjgeehTxIXR0n2jbs4ZUznWH/pxSra1umPxK0Gju5bn2zdnNJM53vDfI3uloQRHn
	 cogAvGQRQVAK3zNeAk/W2LLX1yqE4o98sExMqSLguiUo9g4vhODrCXLBhreN6nvTAsEmn
	 xHFr5B8MDnTrbIaxhLYiz/weTGNXONIt/OQTiIQqGDFvwcnimwUh2zGztyl7kxLf3pzT2
	 jhmACMTxuLw7kePFMpgvafl7+vL6fwF7ebpUjyp9ZCDXFM94sKk/Wx0VKf/Y068xbhbgr
	 jqn8YHDEPcIZiBYGU55GKB5M9S468zLGZ24CH44+OBLIw4RE3oKtQVb9EcgbZg+PsKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994396;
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
	bh=K0TQDsreITY0yXRhr9bv68n6/T4n2CC/3+4+veCAYkc=;
	b=eUqulGDGupXbKPacdCQwyH9vUQNUaA6YJR0xzjD3Ui4ZoKsFwMR6N0G/AUKddGI6Ehor
	 iP4GJMYtL8VNkEeFbAS/yyNZ1HI9yaVPAlKULihpHlYFXEQtbr6Ig8jm6uGbC9FdwpER7
	 WMm9FxHUa7g/wz3TgZmmlNx2MtqSzAKGyxmjEiE1hX8u8GXijxoCn432OE4Q3DtRC3Aar
	 Nf6Qary/RZzb8z/M01UMfi0FFQwXNRxEDFmlFwadU+O3e15+f1/vCxYqwkWbVEWlWHw7a
	 N0Npn+XR4QhdO5Z5WQ3xvGN2CmJYLE5boNw1qroLXnLvKZoAXwtJbZ7gpZ8MoH81tNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=rNV4HUPm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013042.outbound.protection.outlook.com [40.107.162.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A436606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A436606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=rNV4HUPm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fXLaJJQzzIbImgRdg6tlCeebzvDAk2SC60UlyibcTznmQ3mkhBjuoaT73JgP+sTuf9pSSCXVAoerSsN9OLVzwoRBampK+TTYDjbVh7GOFcwy1Gfko83ltbRw7jOtQMW76+/IeZO6WFeqDn2AmeMvGPylqwbPYmNoqZqQj3TxVdxRjpC+1/ffrk5IS5+/xT0bAHDKRf5g3pvuiE+UTwWfVfcF2uArqJGuhTqi5wc8CwVU8ul5V2kbA9IrE/XB3CXDJP0q0VD+dCSUqzZjXAzzla6M6KI/8rlirJlgcg+TmkUex7cQsA4YjAIT+htfu+dbL26y7cliGqEQr/dGS9U8Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K0TQDsreITY0yXRhr9bv68n6/T4n2CC/3+4+veCAYkc=;
 b=EJ8AGW+eNDnrvRr6d61JQthAMWDfA2Z4d8UFMHhjUkkJcMywBzax8kWmabVLlXfrsG3D48ekchpG5LrRb4HXCEwFj7JUP2/QuxocQU3IeISp2+c0oCV8lHWq31geg2CNZOXhOx/zlGUrql54MPuwoQX9hqcsVBN5x2kQIcqt2sDpzfoGHxygvFt/boX1MXY63E+a4eqepj20yMzm1IDOFj8lIKhSv8ifjw5PlqtPyzFnsdBUry5K5CN+MB2BwwvjYVGTVFou7HxXDLW2qetGKhv/jl3hA6eGc7tDEPHoDdk6RAGG4wJ2jZg1cGr2+nLW3vHmGHiEo2ma0Qju8KvVcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K0TQDsreITY0yXRhr9bv68n6/T4n2CC/3+4+veCAYkc=;
 b=rNV4HUPmjII1KxfVXNe2lH1pw8UsN+E+c1+dG0da65ijftB5mRzPEYPzdz6iGUHXUY4Xx97Z0X3pMdsb+gCNxUCUjKNBdqWxiq/rzZK+E5iLQa4fBRhApXfW7wBV8ih/cp08CYxb6leeJxXnqxoWgEj7zTefe2cyzVa18osXailGf2r/tk3UvxIzvqMVc0+l9DFWD7E6VEvVqe+HrmVPr5gTntrDklu98P321pzJihXghLlY+PeJm3WmGiY7F1H43ilH1LFQyauZd+b830RkQ5O+6dvUENo+jqFdO35FV3L/zXttIuc1oVP41XRXJO5wZ8b2DMxgbldyz/7aAwSGKg==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 FRWP189MB3254.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 02:53:12 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 02:53:12 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Zong Cao <zong.carry@gmail.com>
CC: Jon Maloy <jmaloy@redhat.com>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>
Subject: Re: [PATCH net v3 5/7] tipc: validate original address of received
 skb in tipc_named_rcv()
Thread-Topic: [PATCH net v3 5/7] tipc: validate original address of received
 skb in tipc_named_rcv()
Thread-Index: AQHddZTQog4jaMFL0E+qkPzsIDu2fbcymlwAgACBE7CANwAnAIAACS4G
Date: Wed, 23 Dec 2026 02:53:12 +0000
Message-ID:
 <DU0P189MB2369FD87F30ABB2A57A4EA2EC627A@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261116063529.6185-6-tung.quang.nguyen@est.tech>
 <179494067612.3136.6822690964741396713@kernel.org>
 <AM7P189MB1137B096ADC51773D291B17FC67A2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
 <20261223021445.1864662-1-zong.carry@gmail.com>
In-Reply-To: <20261223021445.1864662-1-zong.carry@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|FRWP189MB3254:EE_
x-ms-publictraffictype: Email
client-request-id: 66e39e24-7d41-43d0-b243-cf90ee89497a
request-id: 8ce244f9-28f2-4e1c-9d10-08df609fe27b
x-ms-office365-filtering-correlation-id: 8ce244f9-28f2-4e1c-9d10-08df609fe27b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|6133799003|18002099003|22082099003|261102123227099003|261026121527099003|261009223027099003|261021121427099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 vUxUCI9EpQC3OlQsE0iAGdR6pCKqzRYtag9gLoQt2Tw+2rXEfkfoCKmclj99PC7O6jXVLGx0Of19s5uLEBqAEy/ph6oCCm/Gh86EvQCtNscZagoTZApiZViR2xw/xx+OHEz9e6j4RXi0pJ+J3YXNLSLBQmwp7ze/5UFtMJ8R3JAifOidPHZN+PU0vYpvAWD48ud8WjfWqT5M8L+yYFyii2fJsNKOAg4nKmjKYlb/R8BR4LCI09kDrxrzRHG1D5AaQw5kjcdn8ZSBJH7TZZ2hxVj86907naFxWnt4KyAzjEMN8oytB22IMk96Kj/QvBIIEcPHpz8ucNDnZAxxdlw9ei9wBSVzqRLpFtT3AC/KzbcnIR93Pbmx76lT21369FttZKbkg2ZljyRVI2YkxkD8xM+U1EQIaSoB3b5u6dJuTj7JllOJsUvTz6WCbqKKNkxeZL8O56+OlWWFTxSZ9wRzD0u7LB+7PUJEzoM5NGsPmL4PZncEjpOxkAv2JWoIm4GkX5mXXqxdtgQLRuCih3ZdKO2n8lOlY95/LbsT9hgYL/YGDdgt/1iCoqR4UH5qF1U6UQEtVDKFBR+QGqV2l0XUMZ97Y5JyaJRv2tq5fqCfwXoYGsfLsvzg2kUrhlyxegM9dlGqSzPUQQTeKeicuR/u9SnKeV7E6Aofpx8+2v1lakg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261009223027099003)(261021121427099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?J/UvbwrNkUph/cugrUTTC9t8QTCfswN16Z26+c9yNfHR0dsWijbz4O0fLP?=
 =?iso-8859-1?Q?z149Equ9Uj1lw9/0ZZNQt62Yvu1ejhcyuTFAKZlGZfmYGEsWFsnevQKmrJ?=
 =?iso-8859-1?Q?u2LwYP3a76zVG47Q+PGB30Q12uATEZcjcKuKHNmTR2SOmbIg1yJaPBpnHz?=
 =?iso-8859-1?Q?V3b2/yBq5Wgc1fckieEFWWGxuBP2gSXmHHTYjC09/98F9HoWm5BUMsyt0+?=
 =?iso-8859-1?Q?tECW38SUQTn2YPzb+KLLXGMwwZgcDYp+fbiLUKejUy6KXmc/8kdueXioeB?=
 =?iso-8859-1?Q?8N0UVSnm4anCF7DLHwqTAL1AKM1K2LVISLv02tXfS8gxfn9A7l4rdn0g3C?=
 =?iso-8859-1?Q?3bhkV/JFMeTGmOmSBptRHsL5erpjQRejhJpGsjQ7kpztC2t2gA6sZZzUJV?=
 =?iso-8859-1?Q?SLSeU4lKfwl9GKDrHVHqRZi2TU+0jwqfc2+n9pudBWF91zQPHqZOM4LcY6?=
 =?iso-8859-1?Q?/w+AL2sweTSeIcHp4bgFR3Vdpfbwrom5cd+Dkyfz0A2K4P9By734+b9d2E?=
 =?iso-8859-1?Q?POBRMQ8CCR7tB/cNu2cIQ2A1NpV9kv77YTBEAujbTTwRx5afopQ3eLHwrj?=
 =?iso-8859-1?Q?NT1LQ9ebC3eVczXYg9HbZ0IdnIkAwicvAFnIJefuDzlifLao1VZMxr/2Xi?=
 =?iso-8859-1?Q?s1wJT43HYKpBJZHOYUXY394o/itL382N5jFAeGsLHnnPhCuTZubhVhHUV8?=
 =?iso-8859-1?Q?a5DqRvN0YWOwfMq8ycNFuyAdzBOeNhknPSF3019JSgjwfB29/VYxbk1+TA?=
 =?iso-8859-1?Q?KIr6/j3FauVIdCv0v2bqT23mz/tCYcRk4UrWWuQY/igZw4Z42N6pwuD8x3?=
 =?iso-8859-1?Q?/oqAE/jhaSxiNVqz+hVUUWuX6p8BsOsfWhkFUl2HuUXwPlRZLQqrep51wU?=
 =?iso-8859-1?Q?g2VvbZGULjzHytKwMq8xvh5umNnevJ/bupkkDUMf8paKTV2c55VkljKt2Q?=
 =?iso-8859-1?Q?v+n1jL/5Cris5Q3s8cUF6TYJfwsMb2e4pGGZU7x3dnrgELm4MNKLuE1HVE?=
 =?iso-8859-1?Q?ckEsqsAeddcGEFaxQMRaQ/3TjBKB9vHNDjlRgHzUWcAi0vD1d5LFPIjwQo?=
 =?iso-8859-1?Q?HGwSdYVMvvGhedbH0+XD7H4ZbOp3CBJ/SWnZM6rUXFYXli2jtQ7kGZmajP?=
 =?iso-8859-1?Q?DrrPRpCji01yA7pSIU5Qkd1Aive34E8kydooPqtAdD/ySXBt6Ez5ZWMQnd?=
 =?iso-8859-1?Q?p9hsWNo/QIPy9NUI2eWcBFjKmZl/5d0G/ruhTEIPfbcGtHihF0bhZs9pPP?=
 =?iso-8859-1?Q?+Y7jG2Qw1MGcU6RXnTAhsBSsX0pKHQiEMoFA5OVznkpUWDTPvGYf2Swb0Y?=
 =?iso-8859-1?Q?CVk9CEZD39MtlTD3p+mpacy0encjqUQtWzbdT43FZhjF5wBcHvv0hm3ihG?=
 =?iso-8859-1?Q?KKVoHm74M8q0Aa/hXduoiCP/K/pcCb/AXdkLcM14HQEhfnXWnf7LbRLLRs?=
 =?iso-8859-1?Q?2OzjEnKkvhaZNKsJ7vc9ppDpIV9uuCzW6EheK7yuZR16YlfgOLhW+kyIOx?=
 =?iso-8859-1?Q?hxltBTtzdoFVRQAJDWma6/Ic47GLCPExO0WzdytRCCJVCHtzU2OMHKb+8Q?=
 =?iso-8859-1?Q?JtRie+0X1t82iNr4J7bK6EJq9Q4qZaQnYcwLmlD7t7yhqGDC3mCV8h595C?=
 =?iso-8859-1?Q?Qy5sYUJjjfj7BnunOFeKpDmboiFaG5EZvpssoKBIKWnu9dnv6vIDRdV5BI?=
 =?iso-8859-1?Q?JiH9kTaY8n3f3/6jAIgk4QBddqhdm50l+Bs+MEmvdxTri7Mue/VBy1Wc9z?=
 =?iso-8859-1?Q?C0QF8SxK7w3fqEji0gx9OZcSTWAZihk1k/BxX9yHS5IqoV7pRFWmQazsvM?=
 =?iso-8859-1?Q?5yN3yUD1GE9vibFGGDgaqt+IYXpdCy22wDfANnjTBAV8jh0RgXafd5KpN4?=
 =?iso-8859-1?Q?FD?=
x-ms-exchange-antispam-messagedata-1: CTG8hMopH2hnlg==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ce244f9-28f2-4e1c-9d10-08df609fe27b
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 02:53:12.5674
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ck7ScClRnlTG1tDvoHLPkAGbZpmkYxtIqiwUDAQy/5QKB3+LAuw7GhEAbWvh+/5CUrvK2ODCLTYdFefqc8I5hvZUDGMocEVe5O96RQd0+o4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWP189MB3254

> Subject: Re: [PATCH net v3 5/7] tipc: validate original address of receiv=
ed skb in tipc_named_rcv()=0A=
=0A=
> Hi Tung,=0A=
=0A=
> On the pre-existing tipc_publ_notify() issue you deferred to a=0A=
> follow-up: we can trigger it with KASAN on v7.4-rc5+ (d14d00a5fea1).  A=
=0A=
> local close() overflows the link to node N and forces=0A=
> TIPC_NOTIFY_NODE_DOWN, while tipc_named_rcv() processes WITHDRAWAL=0A=
> messages whose originating node is N.  In our setup those withdrawals=0A=
> are sent by a second emulated node using N's address.=0A=
=0A=
This is being addressed in my on-going patch:=0A=
https://lore.kernel.org/netdev/20261006052312.30382-1-tung.quang.nguyen@est=
.tech/=
