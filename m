Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798093202;
	b=AAooP8QSolG+0YnY6g8SwctWn1zcKwo8PYt66dV41eWT2/OhFkGMttil2d3IEdp9JrWi
	 vvhqTRsioMs0VXg83HlS/qkkHKL0v9v5FikpdrepUPwRy2Lye77Hy12LH8P0rOOPir11q
	 jRBHy1gJ8/cmoplGJQasxzrXwhwGCWC3bAW/NCWYh8Jnan7kBVIE363AFV2ns7oUv5A7R
	 xkKqVFttxnKPmbzxS0enj/NZq+puCfwWDAPz9FtASRQXE8vwA18dfRIeE4mdgaNHqQ+/Q
	 +oy2qFfUFLKWVaLrprRlZvhcs4oomq6yPbS+A68UTgNNuwVE/em1CR0lxE4Ey/XyFTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093202;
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
	bh=PTfkdCanHu2Wqe+II332uYI9AeNBaqF+c1yYMJQ6TKY=;
	b=Bq/iL8oMUUiicVY9+X53L+/WFfnWqIoTe/E8c2gjJm0Fru4cDvu2bOH7Nhow4y5HNS9R
	 FRTEHXS7c99ywJl1z4I9oRMQd3ZfYZy9gJsNYYWilBzwdImmdhnZseaXr3fR7uLaRKO+t
	 jjDl4zvn8AFfS0mEa30y1faifV3grWnXjjphIl0juuh5PWIe3mtYP4Pu5w44Y17tMSFoh
	 DtvIednj/jSxWySpmmQWrvLFUg+b8ANbJZXMQUsAyo8i7atd5QC8ynmTYl/8BLD3K9T0t
	 IER/oyS3q6XIJ8Leu5i+UCA4iBvFBMhXiu9TGAuMTIAaqTKdd5cTMZ+AUB12fsDJd+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=wnVEp11m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.27
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011027.outbound.protection.outlook.com [40.107.130.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51688606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51688606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=wnVEp11m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WniVwocis7r7tQINnvhYJyqu5nIoK4i1GAdRDCX74Gm9lU5ezqauevwig8PsQ2PKWkn4SVN2NwEzelFKpwVQuwm+wYMdGxSyEZxCia/Y/2BlSQfuV51ihdGc7QciQ9POZKuTx9u5N3GcW/KW8DcVo0s1rFcaDR/eJx7JxBFClHAYfrJGoHEhClIRydHARr/j9Qhna8l/+SxBPS68uRmNZkngISpCjr79rM/zbCc3rMxlw71eB9iQKwM8oSNLRXDzAL52nvD+AF62VuZ7y88GPY7sQFmAw/aItbn+aiRtVH0OPLu0nett3MOxeD/SOq+fznDHmhg5keefy4OgeMHelA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PTfkdCanHu2Wqe+II332uYI9AeNBaqF+c1yYMJQ6TKY=;
 b=DchKezfeMIlKsNIROPvveeDfp3ePbygtJ3EORy7+jJeEc2zj9wy89B1cCJAualsTlwVa/Br1kRM+4SAvVNKnlVmgM+VcLpmLcRdP9BPy34g0w41ntFL+Zjl8wX5WOmKXjMpEd8iF/a9ke+YhrYBnE+KoDAZpOR79HrQu/JWaxLs8k0vmY5aKAqIfFUVTqojU5Ax7ExxPLsJ67mhdjSFPXZp+54aRuPaRNFqGypoUIU5W3a4dsfNMplE6JmDLXNVJd/GTlrWEvHEzjgaD4YKw/sQYQiUfIqcSNDI9QdqQmxI2gwjOM/pD3jJhq90sMJhWKzCPt82q3GgPnOXFyZJSDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PTfkdCanHu2Wqe+II332uYI9AeNBaqF+c1yYMJQ6TKY=;
 b=wnVEp11mGLK/f968N14YlYOUufV0KcBaiFkU+dDgZvO0qT3QBAoWCMMBOw7luKqLsrHazVCjM1KS5nmopdZp2LJ5zGvgAUbBqAI9dUpfEfx4isFCayaJ+/ogIhaPAvuGY9F33gQN0vXko62u+AC/+DNKvAZqNNjzec95co8uMXikbxhYWZ5YvdPGgLq/IB7u5Q83MjNjhWTEd28xQ1IPXVW+KRecwBiKIdAP8U7NS0WPQgYHjp+4MBgEk3t9VvXkDuo/0DfuDXqo7gNqaud0SK+48kS7EndIQfia/tizu6LVA8aev5rP8JDt/ujR3mJKpNSK5ewdcGZR3oUUwK3HSw==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 VE1P189MB0911.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 06:19:55 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 06:19:55 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "jmaloy@redhat.com" <jmaloy@redhat.com>,
	"horms@kernel.org" <horms@kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "willemb@google.com"
	<willemb@google.com>
Subject: Re: [PATCH net] tipc: reject message whose source address is local
 node's address in tipc_rcv()
Thread-Topic: [PATCH net] tipc: reject message whose source address is local
 node's address in tipc_rcv()
Thread-Index: AQHdkgmMhH/6ic0fd0ykXSlFEq+CB7dqjBIAgAErY7A=
Date: Thu, 24 Dec 2026 06:19:55 +0000
Message-ID:
 <DU0P189MB2369B6DEAD35355FC8EE6E05C626A@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261222114233.402555-1-tung.quang.nguyen@est.tech>
 <179802846223.179043.4059612213361755105@kernel.org>
In-Reply-To: <179802846223.179043.4059612213361755105@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|VE1P189MB0911:EE_
x-ms-publictraffictype: Email
client-request-id: 1470831d-a8c8-48cd-922f-50843a08361e
request-id: 3b63e84c-9d74-46a2-f015-08df6185ed65
x-ms-office365-filtering-correlation-id: 3b63e84c-9d74-46a2-f015-08df6185ed65
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|10070799003|376014|7416014|366016|4022899009|23010399003|18002099003|22082099003|38070700021|10067099003|261021135927099003|261026140227099003|261026121527099003|261021123027099003|261009223027099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|6133799003|4143699003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 1gIazi4TRGj+HXAHf/wjj2ChW3CE0bhqtJjLRtwm2DlGWASraAdXhwUfAJg8oe6vCW5nglgJ3SisNBTzvhQ/7eskdzGCJo93hQt1J3R+mvYriEi3yUmApejlIT/kQXQi9duHsEFxUOxXAo5lKVGVC/fNIazxQt705CzcurFuBixG87hIg8FUMOedPhm5htxFzSOSb9SFoYWiwqAfHZ8yUTq6i9pp3uWZPLfJ6OJmcdGyGhJOvgr2JFeOqapDBxiNYn0RqnaWe6YdqD5ogKSr6X/v9NKtgG+brnh6IYg+QIdSgs24nHtALIYeO1M5f7lceUUDy+76RgqLU5HfNqk2jMYmkPYmGr3oSacVHBdzP3AVoPAxZODORlSA9Y8F6I/fV1MHou9xpQKXVXjWwu8Pzz1WjdiH3qwWKY3YoJD2lL3RHiXi+WZbxOX/AHxd85awudgW4LXDybPQVXvtuq2kNKtb9k5RDUn+WAZZ955g6fqchfNX9APAQcI9XpdS2zr8StpojVHaMOWgwu/RRh9X3iT2rgSC5o3ZjZfsIxKdaSWHghyRUfJXG86b6HdoizlUpJilhP0Ebr+32wL1d7mbjWscUNDRZsd1swDtr1IWjXB1NBZmMg+ZXrvHk0agxVXzouJUOJqnx0RiHOUxa0Jaa/BG+YkIf+fP/c9fOD6nC7ohuX441WOo322l0GdTycGjr1fOAwbqOaS2ATJGaBjkXINQejWqIyaCHSqBlJXNwrU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(10070799003)(376014)(7416014)(366016)(4022899009)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261021135927099003)(261026140227099003)(261026121527099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(6133799003)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?OUUx2Y15e8whz39f7egU27hhGyXGgyNz2cmDYwBZfjUaAqO1OwdrX3cY?=
 =?Windows-1252?Q?ju4TmN9cT8Dlj/DV36J3iRhNmx74Bk4wb2zZfqi2ykBnAyvDepikXDFf?=
 =?Windows-1252?Q?nK0RZtpZEPfjTBZQ0oyyrUbNx5B8F4Fb4lFv57tAITbXlZtE9yd493x3?=
 =?Windows-1252?Q?HYl1wZrPEliQAuekkabHQEt8eLYjUkI/5bJcfPCvWdkcrXYzaXJ4McV7?=
 =?Windows-1252?Q?yqrRfFfisxK6o5sqsZLYDmvXST0DN2HF1n5wrQrPEUKThu5PQn2O/7gG?=
 =?Windows-1252?Q?0kbbkDrdowxAkzxdSvVB1uwyF0BUU/loyX342iZbi2UAI0Ozmvjvb8Rc?=
 =?Windows-1252?Q?/TUPtZPCqKo76ejTJhfJNb83qnbAapmjEEWcWWUvF+uLAJmNazx6LSF/?=
 =?Windows-1252?Q?sLgtuUWBCi9v2iYQDrqF4cKhi1B7DH2E4ZsREZAmWyD2VCQwng0dtRL8?=
 =?Windows-1252?Q?gPtoSIInlRp4632ScE4YAArN5wFoAFj+yGw+UepqcI6ToBIjKfcmxuM5?=
 =?Windows-1252?Q?mA78th5RMIoFxffJ0Hv29EYu/0ulN9ZxxnRURatdyHKWVkWpbZ+ryOpY?=
 =?Windows-1252?Q?bbWESkLs2y7uWKIcyLxEFMf7XydpyC3J7+ApzKzhImU8lCZGsT5fqWKo?=
 =?Windows-1252?Q?3uXZzYPE96nYVTiRwispfen6M2oGJXxAS7iaMbpO8oDaGfF+L03CgplZ?=
 =?Windows-1252?Q?oyLd5NjGdrgMYvmBDnkLHuEalej7mAWf/wL6L4uWqBHagy8KI+OtXAi6?=
 =?Windows-1252?Q?wyCwphJbtjmIJG7XPcitvVndEtrcdRjD53O8elDk7+ZaqNAiPylDLdfV?=
 =?Windows-1252?Q?v0mIxsq2fDj/3+OjwxYT3DunZonfmHXAnvjN0S15q/5gbiCY2l/26Ma7?=
 =?Windows-1252?Q?UfU3Dive53fRs/bpqzC1iLgwrJmnG20NrvPcVGTRJ10wz9Y59MUkpxP5?=
 =?Windows-1252?Q?0jBs08lNtpqI8eP4V87sF5b4O/2dLAaseKDKH4gaKpi1z/q5qIFFC7gB?=
 =?Windows-1252?Q?NTVmsDma3kTfm4jjEW3SrARDv37jXE7bAWzu77VKOVD4OenpZFi3dLJw?=
 =?Windows-1252?Q?E3wBxeQxGv+f29HHyib9wkM+DWhWuGql+55TcyaaCoBZeZQ8t1eAeoZh?=
 =?Windows-1252?Q?m42VRb3J7XCgM8S/5tcIpSDDgCR6zWJk4hBJwpKdTekgM+/q/jm3CCbP?=
 =?Windows-1252?Q?Ovpmn+0TytHWhBoDTQAEeG8mIEM4j5Vbtr65Z81gRC4MqmIb+PnWxpYc?=
 =?Windows-1252?Q?5B0GruhimQKpfQT5frhMreFJ70KacDgyt3gLVwyPXOkM8a0C3xdipWEH?=
 =?Windows-1252?Q?utfdF85EKdmZh38X179T6OimZdH9FegzYkECvoXsPxnvid+6Y9R63EJ2?=
 =?Windows-1252?Q?TOewWkw6JfQQjdpItxPJAEify+hb692bf5FyDETZaVxU4ethWI/uc7NQ?=
 =?Windows-1252?Q?mXKc9hLGPf4dPXpwSfty4xPDUU8MnkPWiJtUsMxhiTv1IF6V0bWrt0Oz?=
 =?Windows-1252?Q?1FkTEISWDUdtWjXJB9cA63atXlW4uZ91Zh7y92H9VC4jaRA6nfNWDUfO?=
 =?Windows-1252?Q?i04lDEhvn2YAX1PjDbUek5va9qcTtw9+e/kTjNNSd3HgUbdZsEU449Oj?=
 =?Windows-1252?Q?8h7YE1Uyg2qd0QzGmAK758nCmcHvoaoL+TyN2oj3O10+zoU1Yd8aqfaR?=
 =?Windows-1252?Q?wicoaZ7rdQstYf4Gijxeo8bENDp4ibhDHh+E173L8s/8Qchk3SHuGaE0?=
 =?Windows-1252?Q?tOUTlVOFdhHXLvjRLXl4brEKid99L0yqCtHDKkypivBM7ED0AIuKwron?=
 =?Windows-1252?Q?7XuFVJzTwN423RBv2ZHN3T5BvwWHPoJ8oEEVC4Roq5xets1nAfqZOnLh?=
 =?Windows-1252?Q?uz/a05ThCYiI+ULvw6JnvaVIyQNg0ue6v3jxkvL6MtZqhKcIPOcGDwPh?=
 =?Windows-1252?Q?KO+Iv1Gz?=
x-ms-exchange-antispam-messagedata-1: lHov7glh6XY0pg==
Content-Type: text/plain; charset="Windows-1252"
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b63e84c-9d74-46a2-f015-08df6185ed65
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 06:19:55.1123
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ueWENIvRxBuQ/n5ipNgHr6Besv0f5gLYEgq1ZpMbE6uMSZ5SjPbPoE93udd4cSDfljKYEBpc+hd6GnaO5FSMexV1GRXnWWVqtKFK8xogfaw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1P189MB0911

> Subject: Re: [PATCH net] tipc: reject message whose source address is loc=
al node's address in tipc_rcv()=0A=
>=0A=
> Thank you for your contribution! Sashiko AI review found 3 potential=0A=
> issue(s) to consider.=0A=
>=0A=
> Critical: 0 =B7 High: 2 =B7 Medium: 0 =B7 Low: 1=0A=
>=0A=
> If you believe none of the issues are legitimate, please reply to each=0A=
> issue of Medium severity or higher and explain why the AI is wrong.=0A=
> If any of them are legitimate and you plan to respin, please let patchwor=
k=0A=
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y=0A=
> (one such reply per series is enough).=0A=
>=0A=
> - [High] The new check in tipc_rcv() (`if (unlikely(in_own_node(net,=0A=
>   msg_orignode(hdr)))) goto discard;`, net/tipc/node.c:2152-2156) drops=
=85=0A=
> - [High] The fix only checks the outer link-level header, so a peer can=
=0A=
>   still deliver messages with a local or zero source address.=0A=
> - [Low] The commit carries a Fixes: tag (b97bf3fd8f6a) but describes no=
=0A=
>   concrete failure.=0A=
>=0A=
> --=0A=
>=0A=
> tipc: reject message whose source address is local node's address in tipc=
_rcv()=0A=
>=0A=
> This patch adds checks to tipc_rcv() and tipc_node_bc_rcv(). Both now dro=
p=0A=
> incoming messages whose msg_orignode() is the local node's address or zer=
o,=0A=
> before any other processing. The commit message notes that tipc_disc_rcv(=
)=0A=
> already rejects such discovery messages, but other message types could=0A=
> still get through tipc_rcv().=0A=
>=0A=
> > Author: Tung Nguyen <tung.quang.nguyen@est.tech>=0A=
> > Date:   Tue Dec 22 11:42:07 2026 +0000=0A=
> >=0A=
> >     tipc: reject message whose source address is local node's address i=
n tipc_rcv()=0A=
>=0A=
> [ ... ]=0A=
>=0A=
> >     tipc_disc_rcv(), which is called by tipc_rcv(), rejects discovery=
=0A=
> >     messages whose source uses this node's address. However, code=0A=
> >     inspection revealed that other message types that use this node's=
=0A=
> >     address as source can still pass through tipc_rcv(), which is an=0A=
> >     unexpected design.=0A=
>=0A=
> [ ... ]=0A=
>=0A=
> >     Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")=0A=
>=0A=
> [Severity: Low]=0A=
>=0A=
> The commit has a Fixes: tag, but the message describes an "unexpected=0A=
> design" rather than a concrete failure.=0A=
>=0A=
> The code does show a failure a peer can trigger. A remote NAME_DISTRIBUTO=
R=0A=
> message whose orignode is the receiver's address reaches=0A=
> tipc_named_rcv()->tipc_update_nametbl(). That path can insert or withdraw=
=0A=
> bindings attributed to the local node. With WITHDRAWAL it can kfree_rcu()=
 a=0A=
> publication that a local socket still links through binding_sock.=0A=
>=0A=
> The message also doesn't say that the new drops happen before link-level=
=0A=
> sequence processing, which is tipc_link_rcv() in tipc_rcv() and=0A=
> tipc_bcast_rcv() in tipc_node_bc_rcv().=0A=
>=0A=
> Could the commit message describe the actual impact? That would let stabl=
e=0A=
> backporters tell whether this is a security fix or hardening, and weigh t=
he=0A=
> regression risk.=0A=
>=0A=
=0A=
I will add an example (as above) of actual impact to changelog in v2.=0A=
=0A=
> > diff --git a/net/tipc/node.c b/net/tipc/node.c=0A=
> > index d84b0274fefc4..8317f2698499d 100644=0A=
> > --- a/net/tipc/node.c=0A=
> > +++ b/net/tipc/node.c=0A=
> > @@ -1890,6 +1890,14 @@ static void tipc_node_bc_rcv(struct net *net, st=
ruct sk_buff *skb, int bearer_id=0A=
> >       u32 dnode =3D msg_destnode(hdr);=0A=
> >       struct tipc_node *n;=0A=
> >=0A=
> > +     /* Discard messages whose source address belongs to local node=0A=
> > +      * or is zero=0A=
> > +      */=0A=
> > +     if (unlikely(in_own_node(net, msg_orignode(hdr)))) {=0A=
> > +             kfree_skb(skb);=0A=
> > +             return;=0A=
> > +     }=0A=
>=0A=
> [Severity: High]=0A=
>=0A=
> This check, and the matching one added to tipc_rcv() below, only look at=
=0A=
> msg_orignode() of the outer header. Are inner messages covered?=0A=
>=0A=
> Some inner messages never pass through tipc_rcv() again:=0A=
>=0A=
>   - messages extracted from a MSG_BUNDLER=0A=
>   - messages reassembled from MSG_FRAGMENTER packets by tipc_buf_append()=
=0A=
>   - TUNNEL_PROTOCOL payloads handled by tipc_link_tnl_rcv()=0A=
>=0A=
> For example:=0A=
>=0A=
> net/tipc/link.c:tipc_link_input() {=0A=
>     ...=0A=
>                 while (tipc_msg_extract(skb, &iskb, &pos))=0A=
>                         tipc_data_input(l, iskb, &tmpq);=0A=
>     ...=0A=
> }=0A=
>=0A=
> tipc_msg_extract() and tipc_msg_validate() check the header format only.=
=0A=
> Neither looks at the source address.=0A=
>=0A=
> A peer could wrap a NAME_DISTRIBUTOR WITHDRAWAL in a bundle or fragment=
=0A=
> whose outer orignode is the peer's own valid address. The inner orignode=
=0A=
> would be the receiver's address, or 0. The outer header passes the new=0A=
> check, and tipc_named_rcv() then takes the inner value:=0A=
>=0A=
> net/tipc/name_distr.c:tipc_named_rcv() {=0A=
>     ...=0A=
>                 node =3D msg_orignode(hdr);=0A=
>     ...=0A=
> }=0A=
>=0A=
> In tipc_service_remove_publ(), node 0 acts as a wildcard and node =3D=3D =
self=0A=
> matches local publications. Only all_publ and local_publ are unlinked:=0A=
>=0A=
> net/tipc/name_table.c:tipc_service_remove_publ() {=0A=
>     ...=0A=
>                 if (p->key !=3D key || p->sk.ref !=3D sk->ref ||=0A=
>                     (node && node !=3D p->sk.node))=0A=
>                         continue;=0A=
>                 list_del(&p->all_publ);=0A=
>                 list_del(&p->local_publ);=0A=
>     ...=0A=
> }=0A=
>=0A=
> tipc_node_unsubscribe() returns early for the own node, and then=0A=
> tipc_update_nametbl() frees the publication:=0A=
>=0A=
> net/tipc/name_distr.c:tipc_update_nametbl() {=0A=
>     ...=0A=
>                 p =3D tipc_nametbl_remove_publ(net, &ua, &sk, key);=0A=
>                 if (p) {=0A=
>                         tipc_node_unsubscribe(net, &p->binding_node, node=
);=0A=
>                         kfree_rcu(p, rcu);=0A=
>     ...=0A=
> }=0A=
>=0A=
> At that point the publication is still on the owning socket's=0A=
> tsk->publications list through p->binding_sock. Wouldn't tipc_sk_withdraw=
()=0A=
> walk freed memory when that socket later unbinds or closes?=0A=
>=0A=
> The peer can learn the port and key from the normal PUBLICATION=0A=
> distribution of cluster-scope bindings.=0A=
>=0A=
> The use-after-free existed before this patch. This patch is meant to reje=
ct=0A=
> exactly this class of source address, though, and the class is still=0A=
> reachable through one layer of encapsulation.=0A=
>=0A=
> Should the check also apply to inner messages, for example in=0A=
> tipc_data_input(), tipc_link_input() or tipc_link_tnl_rcv()? Or should=0A=
> tipc_named_rcv() and tipc_update_nametbl() reject node =3D=3D self or 0?=
=0A=
>=0A=
> > +=0A=
> >       __skb_queue_head_init(&xmitq);=0A=
> >=0A=
> >       /* If NACK for other node, let rcv link for that node peek into i=
t */=0A=
> > @@ -2141,6 +2149,12 @@ void tipc_rcv(struct net *net, struct sk_buff *s=
kb, struct tipc_bearer *b)=0A=
> >                       return tipc_node_bc_rcv(net, skb, bearer_id);=0A=
> >       }=0A=
> >=0A=
> > +     /* Discard messages whose source address belongs to local node=0A=
> > +      * or is zero=0A=
> > +      */=0A=
> > +     if (unlikely(in_own_node(net, msg_orignode(hdr))))=0A=
> > +             goto discard;=0A=
>=0A=
=0A=
For checking inner messages of MSG_BUNDLER, MSG_FRAGMENTER, TUNNEL_PROTOCOL=
, it must=0A=
be done at link layer and should be addresses in separate patches to make c=
urrent patch simple.=0A=
=0A=
> [Severity: High]=0A=
>=0A=
> Can this drop legitimate rerouted named messages?=0A=
>=0A=
> When the destination port on a peer has gone away, tipc_sk_rcv() reroutes=
=0A=
> the message through tipc_msg_lookup_dest(). The secondary lookup uses=0A=
> sk.node =3D 0, and tipc_nametbl_lookup_anycast() round-robins over all_pu=
bl,=0A=
> so it can return the originating node's own publication:=0A=
>=0A=
> net/tipc/msg.c:tipc_msg_lookup_dest() {=0A=
>     ...=0A=
>         if (sk.node !=3D self)=0A=
>                 msg_set_prevnode(msg, self);=0A=
>         msg_set_destnode(msg, sk.node);=0A=
>         msg_set_destport(msg, sk.ref);=0A=
>     ...=0A=
> }=0A=
>=0A=
> This updates prevnode and destnode, but orignode stays the same. A possib=
le=0A=
> sequence:=0A=
>=0A=
>   1. Node A sends a cluster-scope named message. The header is=0A=
>      NAMED_H_SIZE, so word 6 holds orignode =3D A.=0A=
>   2. A's round-robin lookup selects B's publication.=0A=
>   3. On B, the socket is gone. The secondary lookup picks A's=0A=
>      publication.=0A=
>   4. B sends the message back with tipc_node_xmit_skb() as a sequenced=0A=
>      unicast link packet, with prevnode =3D B, destnode =3D A, orignode =
=3D A.=0A=
>   5. On A, tipc_rcv() now discards it because msg_orignode(hdr) =3D=3D se=
lf.=0A=
>=0A=
> Before this patch, A delivered this message to its local socket.=0A=
>=0A=
> The discard also runs before tipc_link_rcv(), so A never advances rcv_nxt=
=0A=
> past this packet. Later packets from B are deferred, A NACKs the gap, and=
 B=0A=
> retransmits the same packet, which A drops again. Doesn't that continue=
=0A=
> until link_retransmit_failure() fires?=0A=
>=0A=
> net/tipc/link.c:link_retransmit_failure() {=0A=
>     ...=0A=
>         if (!time_after(jiffies, TIPC_SKB_CB(skb)->retr_stamp +=0A=
>                         msecs_to_jiffies(r->tolerance * 10)))=0A=
>                 return false;=0A=
>     ...=0A=
> }=0A=
>=0A=
> The link then resets. With a single link between A and B, the node goes=
=0A=
> down and every connection between them is aborted.=0A=
>=0A=
> The outcome also depends on framing. If B bundles the rerouted message,=
=0A=
> tipc_msg_try_bundle() takes the outer orignode from the inner prevnode,=
=0A=
> which is B:=0A=
>=0A=
> net/tipc/msg.c:tipc_msg_try_bundle() {=0A=
>     ...=0A=
>         tipc_msg_init(msg_prevnode(inner), outer, MSG_BUNDLER, 0, INT_H_S=
IZE,=0A=
>                       dnode);=0A=
>     ...=0A=
> }=0A=
>=0A=
> So the bundled copy passes the new check and is delivered, and the=0A=
> unbundled copy is dropped.=0A=
>=0A=
> The commit message calls these messages an "unexpected design". Should it=
=0A=
> mention this rerouting path and the risk of stalling the link?=0A=
=0A=
I will add more code to exempt rerouted messages in v2.=0A=
=0A=
---=0A=
pw-bot: cr=
