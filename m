Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798536240;
	b=QPpELs79D8Pn0iYacrlrru+B9KyltRSDL+oRauoXkBwlXifLmBrLIQHj8fHjCR1oUAs8
	 jhArYiPhLm5BYZa6GV7H988Zi8OFWeuBxieY9/HCc1IDIDXSWJZxxxdk9EuCRxpcLb6lw
	 +1zROXV3citvdw3OY0MOlBtZvADegS32Jb3ZkT7hEOo99mDMcZyAr7uByGewPZv+pom8a
	 MEoiLNObY8v2qzikYqotMjwsy8wCmG1lC9I5jrwtco+PnfTeeGBCAhg9oP9DesWA5T2pw
	 q7dHgtQSIDAg5IwZqHj9Dk1aW5qq2XfimtbSLJ4PQK2f3juwQYCwevmrc5isKRtADVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536240;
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
	bh=g9DVFIjB2Vfz+bbhr8cPZAbFXijddknfbpZtt3aKum4=;
	b=VsltQ1VCQOLIW0Ui1u139O93eXbTlYi3QG2rl2ANOw1QPiZIeto+QNQIdaeehQJh4JX3
	 1nTUhkeLihYt7ZvpqY9fbOJn1OAiSKqoxjzaDNmmWCKWvZvqqoE5FK3fJIF6hIXSCiVAS
	 wCgU0DUECokZVIDcLHuBE/YMXoZLmHhxINh5IWMxJIaNwQ7F14VZVKnLZJcdSNN3IUZw+
	 HyyeA7mAClea1iZDzjqkKG166t8dlfgk1aEcYbDO+pvmoSt2q4xG+M4J0f7bU6KC8BpTh
	 lVywg/scO0zDT0P9WBmT0T2dXVJQ2Sy0G2B7xK8JZ6PFy8xVc9SaRobhfEkFz7stv0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=zpglCd9T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013037.outbound.protection.outlook.com [52.101.72.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5CF606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=zpglCd9T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DkKs1tZ4IZLJeMIrL6RWaJBsuX4t+iupboCjZ3x+EvrcNWGwX9sl+a5JYV5feo2aYzT9p5bJyH9wJkQ3osghTXiPnnSCB7qDETASu8kceIFEz7ENUrK/tl+CVlbmywW79w/OuDr0b9WiqIy/7A0bheB6m2DTIQeW8mtRyiDHUdofDK8TxNXmcQJSPmlXli35q8aoUhZ4ziQxJQ0C96P1/I5kIVbmgsHM5kvIvsYC7I9F50ogjqymFK/Lij8G9VAZyyLbjljVVgAgRPiLzVBHz9EKhsYiwKKTFqjH5jRI1rmqQmjjQCsNUY6jA6TF0aLvXA+DVn3laq5XF/XMBCJxuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g9DVFIjB2Vfz+bbhr8cPZAbFXijddknfbpZtt3aKum4=;
 b=EinLV+RA39Sw+TDGUyu1wIE+vfmqAsSk3Kqhw36mbRU6948BjUs2t/ivZHvhySGDlkeEmUW/U7MGYDYSU2Fy/+CQ670eedqPZUodn2/QboLw9EalqpFwxce6jk/ikG6tH+KX6RweuE8HMgD3j6T9vZZm3/s/UtQKFPyztUxTiH7ojg3GYTc2VG63bgTSmfhTvZ2dCY6fnsdgWLGb+duWhtpLTZQs6k4sPnHnoRXk+EsaONyp3396evmXcxxlbZROXReEkBNWgAECVgqNSVgE4t67V/zSdblRBdNdHA2jz/NMFerSceESO/59bIRg+WZBMxETDz0MZmBcHHh8LxCutA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g9DVFIjB2Vfz+bbhr8cPZAbFXijddknfbpZtt3aKum4=;
 b=zpglCd9TcYH21w2kX9D9LLuMz4i0plYiU1oNtqUk0JZd2PdAjbUULr8dtTSxK50ekfq0/WubNE1mC9OlqIip6/yNXKYHIIbKqjpaE9VCcTU5cISrtnzZVDnqUM+jBF9sHz7fDe8TEeUHDVcVkhuWF7wKYZ+91iAhwh4ji+1DujYmkiFeFEEKNa5yzs+bp5eQ8GuGbSdKCS2AI9gqsB0GGAJYlkq3bTgHZU5oMmIbwSk4MmhWJxRutBN8hDiKStP1PdMvGS7fwYR6XOVCzWyR5AEVSQskNjgmIbVpCqGrzHRzGuoQ4Dxkx92Jgh55cEU8r0j8/wd1STAHZ6H7rerhZQ==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 VI1P18901MB0685.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec 2026
 09:23:55 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 09:23:54 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: "zong.carry@gmail.com" <zong.carry@gmail.com>
CC: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>,
	"jmaloy@redhat.com" <jmaloy@redhat.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"willemb@google.com" <willemb@google.com>, "horms@kernel.org"
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "david.lee@trailofbits.com"
	<david.lee@trailofbits.com>
Subject: Re: [PATCH net] tipc: prevent re-arming node timer after node
 deletion
Thread-Topic: [PATCH net] tipc: prevent re-arming node timer after node
 deletion
Thread-Index: AQHdkoNpeYBwbWOciU6iVVuglkht6rdwLbYAgAOZBfQ=
Date: Tue, 29 Dec 2026 09:23:54 +0000
Message-ID:
 <DU0P189MB2369A9B9F9FCE0FCD8C9D25FC621A@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261223021437.1864601-1-zong.carry@gmail.com>
 <179833825677.179043.13011457247946333149@kernel.org>
In-Reply-To: <179833825677.179043.13011457247946333149@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|VI1P18901MB0685:EE_
x-ms-publictraffictype: Email
client-request-id: f4b44b3d-6d36-4e22-853b-2ee5409fad44
request-id: e4bf79dd-d59a-4a94-e911-08df658d75aa
x-ms-office365-filtering-correlation-id: e4bf79dd-d59a-4a94-e911-08df658d75aa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|366016|23010399003|261223233116899003|1800799024|11063799006|4143699003|56012099006|38070700021|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 ldFFzOEHEU2pmg/vgN4G6RkHqp0NyRujeU/1yUyF9rL1ATbzSyTsezNJmMqGvmJbVovMeBC9gzB+BllsyyiSE3PI/qjPbuWAOyfrAenmO+fczsIkcYMdMsu8FEy5+VmrCAbM8lN/NgF0nFnh+5bGVA3Znml84ZNhrok76eA6O0cY/OPA8D28laWtNw9kmx8foYLJCw0botwOA+fdc8UejmU0bYRSdq5vpLsk9BUUclMqDP8rLhG2WozjnqIRLglFO30JkpkANuknfEQ36HGAHiP7RXeB3GUOfLqkuR4ARgs0A7DtVoDMJTXVjLz1OSXtKdsrLLUp7S5a4gbHSALL7T7bd9AHPNKcf7RT8O8HzePyoNfdmjxE3yrMlE4boJ4O+4fdVvvkPZlVNKoo32hUZx9k1bG9Jyf4AfJtjKaI+KIt2BX6UtdDhlMScMqyp07issSahJt5MrrzdfmernV7d5lNhFjIzKNI7OUuhBLklRZr2Xf8UH0Msw8Jc7VeeOOucBcECFJcleqWI1KVe86qZ1ALXhregrnAt5R7ih/BlG0JrxdSoLpzfod2IxMyhSDcxL6Mu3lo+mesRq7HelsGTax+N7lI+lUnK2dFG5hfYEeHnU274B6JMwdT9Y1rZdA4KcR4yG6dYuzg26yPH0wUXpAX2tTVJSni+BIcGDu/S0WfoSuplu7R7w9EJJmsGWUBWFzCK7x0uYmaIlcWBZB/2A==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(261223233116899003)(1800799024)(11063799006)(4143699003)(56012099006)(38070700021)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?ETdsrQs12tMwbwam+Ip4Z12pgci5VINhbaXwSp9YIlYcUOth2Zx/Sld8?=
 =?Windows-1252?Q?VOXmi/b/K6ZhlBBsO8tEGduj45Yh0Ry/uin5ijRMKJcL14mhvUb2fAkW?=
 =?Windows-1252?Q?4mbrbfGytrrRxfv10Rws5iFFm/u5lCggMmJ3QuOG3kizOqPET6SbG0Qq?=
 =?Windows-1252?Q?MsbMw7GxmMizDhp9LsMJwhAqKOwKK6Paw+iCuqumtQHWzG+//zJRlcM0?=
 =?Windows-1252?Q?K4uMusqSqyRBQHL2QCXdX2/c/x9RQ9pPFQbw7ZUHPWHGw4aYRqpHyvKD?=
 =?Windows-1252?Q?9FbFjM65iYKfSnw9npSZyZWOhJPY3QzfHFuucFZ3SW/nEnIenkRiD4bG?=
 =?Windows-1252?Q?kCM2RnTfozqafNAQnnevJLNMkOSP/Ofdw27sDFrgqoBWepGJ9X/EGNce?=
 =?Windows-1252?Q?jnrg5mfcjQh9owNwfztEU7k0AIHQGnsAXYkBM8RyRVcRRqyp5aMOLSlu?=
 =?Windows-1252?Q?YJ9b0l5wSc6mI9jc6W5oSFgR1q2CdDB10WsQuqnVD1W86EuhiymQj7E1?=
 =?Windows-1252?Q?HMnTOefRuLjHoB7ofQwqeD2ZfRfP7s6qjYgBq/2o0vK2OGbCMFawLZxg?=
 =?Windows-1252?Q?J8uEQwW/v+HFBDHbJIcXvu/O5WX+t8G/dXAha4uw80GRnwyoByZNHsoR?=
 =?Windows-1252?Q?l8oNlY66qi1+KqoY+DMHhA6Ya6TW1sSlhPRpGOo0ar5VIKlzcV4NCtlo?=
 =?Windows-1252?Q?7HOm9yjQXAJ/f3TPzhDN65sNeQolBqrA7U6X8peYT7tQGYaBtlr0AB1S?=
 =?Windows-1252?Q?6PgFuY8CoQP4jOU6OuOFjmkKOXnxM4+hkbbvzSsu5cWzdbQsRusAK+ct?=
 =?Windows-1252?Q?0qr7fWIVIGOapipsi1eTK+4O/7WTzdECeNE6hw0RSAKRtKQJL6tlAFxA?=
 =?Windows-1252?Q?wOnG+WDQQ6rnT+6QP4W3L1ti0sXJN2+YaZRI4XWNdIWa38Heej7uD7JR?=
 =?Windows-1252?Q?xH/C8lmQpEuiyluQymvwHc5KD9OB44b3O3G0nD4Ryzp0rrIErer9Omb+?=
 =?Windows-1252?Q?RP6KFlBqY2gke8qRS8YEEpaVMDcEPRssxgPZmm8diGn2xvm/kRFiCMDc?=
 =?Windows-1252?Q?AMn3rPvQg9Lvg3X/WaKqIaX6m7VuUYVR5506th4prGw2dqsSVUQ4UR17?=
 =?Windows-1252?Q?MQlq+Kl4ptqxQ6zVzjazMWVKfNyAJgT5OCWdxELnt8OmTq6aifbUTyWx?=
 =?Windows-1252?Q?5iove+ZUiQ3bc3vUCSVn39/mwEBfe+HFKhUDMoJ9S9iQ78i+//Xg9p3n?=
 =?Windows-1252?Q?wHPpCQP8fC/LQyxzhOlw5c34Eb2AZnEKqfFGZxnX8mmRnY5gyrleVTjp?=
 =?Windows-1252?Q?PjA9GjA5C9eY0/MG2Mp4qPnwXgalQgFQUIEDuK8patiVm1l618Wt9qlM?=
 =?Windows-1252?Q?RkBW1No4mmyfw6knGkTVZI17yzSfWqxRnE7ATSXHA2WPUVlcg8L78y54?=
 =?Windows-1252?Q?x1hpZaY1Q/8SD20wSspIMDAJqJF5jxPBL8Om3ANjxkqeKcuAzfuBL/+a?=
 =?Windows-1252?Q?AN+xn4x/CNfO5vspax4bJf4+RrLOU7zRe3NzH3ZdZ9pqNZbSdum7ayjO?=
 =?Windows-1252?Q?8OWhnZhRIGgUZfRK+8OnZozH2iQUmu6OX6rw8uL+cg36e5ARVErT8lM6?=
 =?Windows-1252?Q?JiIluh9XmTlb6MoxyIOWPeBeTF+Wo/nNrP0FylkSCgKybhuiyX0tV3Kb?=
 =?Windows-1252?Q?49XfzfqOdZPbKjFO9xVVZO6TfbrxkI9ikf3vMxaiFtmtl2LHPM0F5u8F?=
 =?Windows-1252?Q?5a1Bc971EkCUjqUuxJAri3+0YhbYApYpx73u8GCk/iUK2Py1IZqtX+jJ?=
 =?Windows-1252?Q?7sdLW9TDpcesIvfWeIM5t7AsCxJ1SeKoVu/q+lmZualyACxh3VsKHcHv?=
 =?Windows-1252?Q?i/2N0Zar0wmztA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e4bf79dd-d59a-4a94-e911-08df658d75aa
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 09:23:54.8582
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: A+XCH3hvCGYJScDbsUNtEdoYOAba1WbVYCgyoNzWD4RW9b0sRu3/iuNBVx0aBe4Lf8rVHzQhApHLiav1G/4eMH9KXDi64XfC3BDYuLgD/Ck=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P18901MB0685

> Thank you for your contribution! Sashiko AI review found 3 potential=0A=
> issue(s) to consider.=0A=
>=0A=
> Critical: 0 =B7 High: 1 (1) =B7 Medium: 0 (1) =B7 Low: 2=0A=
>=0A=
> If you believe none of the issues are legitimate, please reply to each=0A=
> issue of Medium severity or higher and explain why the AI is wrong.=0A=
> If any of them are legitimate and you plan to respin, please let patchwor=
k=0A=
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y=0A=
> (one such reply per series is enough).=0A=
>=0A=
> - [High] The orphaned-timer use-after-free that this patch claims to=0A=
>   close is still reachable through tipc_node_cleanup() in=85=0A=
> - [Low] The patch is tagged Cc: stable and the author has a KASAN=0A=
>   reproducer, but the commit message says the fix was only compile-=85=0A=
> - [Low] The new kernel-doc for struct tipc_node in net/tipc/node.c says=
=0A=
>   '@deleted: node has been deleted from node list', but the flag is set=
=85=0A=
=0A=
Please address above finding.=0A=
=0A=
---=0A=
pw-bot: cr=
