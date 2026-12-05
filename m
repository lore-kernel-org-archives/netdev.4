Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796434654;
	b=u8O3lavixcFTN9C9ZaSjvmt8cmk/iIsX2wNY2CECsWCJKmdn7zisq3uhmYya+qNjY9WO
	 P0PkQmqyPy88na0TQbLGaiBJ2KngDO9LyLLVqGSK50NjW+buoxxhrw9S/qwReLv2+IhlK
	 BelYDI38zVYBfSWBTD6GyfyUC0N3prWxvGtUneZTYUs+JHM23OE+uxQ7hqK0kohlqt5b+
	 GDWbclkLxYeTIKKOmpBsP1LO44a5HDBRye8T8kqdK0lEdeYrcL9nUvsNBrmaYlaPtWJ4G
	 xfd2iuViZwLGF71Zr/JEylKpAFHAFqZTYl/RjVF+E/x3vJ/Dkg4WZMg4FXsOPD6m5jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434654;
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
	bh=0Q4ZXPFarWRpjyyfXUT0B9G4F0/yTOGuSZgW2pgWshw=;
	b=ZofUPttuh+89Ky7swrDqtx7YepOZDihIBBqhNJRTBHqB94+eNjjuFTMHfErsKpIIaH+B
	 ATHxEyUQm62XxJ+wDl1AVcSDydckOzQMV9ySO0xgJKZTHog6n00NGOwhLM64q704KgwfT
	 TEIiBKd4g9QtfM6es9lOPUekr27aqBV1DieAAHt88cf7nqxC1WHBHQt+AD5hG4nHyLJK9
	 vA6hUTXJXJB0KctaySLK3+Z3CwYcRGHYl598TO04Fpk+E1TdxIzkmFjZvNN3bH/42aqGC
	 Jsvmt8CAC97O3cIZaH7GUWdU6SkHwuYYJS/SpS2lUdLGNGlP1jEYw1meC1U8ZbbNDXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=WToaK4aP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.2
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012002.outbound.protection.outlook.com [52.101.66.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C619E606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C619E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=WToaK4aP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jrM11EODPUWVu5pYw3oIR5O86nfElzlI3NdYRda7iusHFWY0tYnUcydlbWODjRZvL46lG6FRVXqibULa25GgFXcaS7Gt0sqHg5omxVRKKLh5gmi8n7ZDbKt+hXMV4M4xiEhfGk5mQ2z2H6Lbr0mx3yk7huubEt7ieH+nekV/TgWG06lUziRAztgYtSkYjymm7dXl+TeLsh7taV4Azmzl/a9dPQm5uq73GKleJchTAI3+PToSmFsgmZ4FBdhmGuruQrElsuGkNXcZgOBibvtcKRyjHL/Z3T9cBPdwyfwwZapAH7OoDfKhj+d1crdzinFgIMvT1hLdf6hz+5HGPNe7VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Q4ZXPFarWRpjyyfXUT0B9G4F0/yTOGuSZgW2pgWshw=;
 b=cl6pWIIvrYGtKR1f3IKqGbpCMuBqoBd/HHZ5ZAKc03qA3vbA7i9OavHYYSz/46L42s2G/Z9JbzNL8eXOHO7/JR8wPrqvvphLQyMYR+FCw5R7NN81wyV2yCQQ2EvwT4JNSGChy4y+vXoUxhg1hemDT825A1XnuDBp8YmbzM5Et+gdr8tVGh8AdMCKN5XBwNzN6mhYzAU2Pzt837kQtMBE3vKmZLWUpiy5c312vj3YF8xuUMz5xxNbxwglBvw6TWTa1VJdcic0Lm1+Pdtkge4RalZ/gNUrHNLuXMXgrHu+AgIRaYJBbOlkJ+Mscn0yBs21wFQmNoHBgl0EcScnkQZ1NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0Q4ZXPFarWRpjyyfXUT0B9G4F0/yTOGuSZgW2pgWshw=;
 b=WToaK4aPZbO+n6zuOF4PzOa+Rdlm/SbqYfByh0yrSZm4beSeYAH5fHMAD0OjE85Ub8nO/y08AKiqUR4fICUqNLaCijpVfX3kwK+0jHyCOPpfsqSlxPYMH/kMgzv+mXL3COZDkNNcaxUoB5a421niSmViszjruHgiBaDUY09CcqLehTGCgAmKQuCzOMPZNwXR/QnHBUWqwxEhtN3HUMAMbt1BhH3Psh4f2VDGWv5tWQKBm4XMzHjFSrI4d7s4+NZrGMkD2CBieZyAoj04L1DcrwcUc5cxALfLibU34+rP8JRJDP6MKEtxStPNjcgmPTR4vW5HOT9WD2xZ1tG630Z5RA==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by AS8P189MB1221.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:2a6::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 01:37:29 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 01:37:29 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "jmaloy@redhat.com" <jmaloy@redhat.com>,
	"horms@kernel.org" <horms@kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "willemb@google.com"
	<willemb@google.com>, "astellman@stellman-greene.com"
	<astellman@stellman-greene.com>
Subject: Re: [PATCH net v2 1/2] tipc: reject service-range SYN sent from
 connection-oriented socket
Thread-Topic: [PATCH net v2 1/2] tipc: reject service-range SYN sent from
 connection-oriented socket
Thread-Index: AQHdg4cDOOPa9Kn8LEetWMMlhSfSTbdNpCKAgAAGpgI=
Date: Sat, 5 Dec 2026 01:37:29 +0000
Message-ID:
 <AM7P189MB11379D26936039FC455116A1C6492@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261204003240.63452-2-tung.quang.nguyen@est.tech>
 <179643310566.3146.7461447303310470606@kernel.org>
In-Reply-To: <179643310566.3146.7461447303310470606@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|AS8P189MB1221:EE_
x-ms-office365-filtering-correlation-id: c3b48d79-1e77-4ec9-9170-08df5270534a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|366016|1800799024|376014|7416014|23010399003|4143699003|11063799006|18002099003|22082099003|56012099006|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 2oZvwlmbUOunrT+OyidFAqaRyQLwGfhEgVYSoB2vlMAwzBijNnp7vuO39RylOEV9fdtxS/DctxLBrhYZYQ4E0TQkNv09vVXiFNtfWAedtY2u4ATdA92UBVEePZEzZLvTt4DOAaeG/c44W5t+EBrzMc3D6mOlrX3cvoXIwCm7M2c9nTm/nUQNE3OgBx3CEsumFfm0gUeUa5Tui1OEIWmeY+KCtVk9/6V8QFOD3I9LVCBT7tFkZeGkxSQV6BXiFFW/l9eKFoiY/l09B/1gPaWGios/oIQ/YQsMp4Yc5vFssTNiByIRY4GzF38aZ9Zm4HY7ok6xzUU90OwXgnL7YxD5tWK7vXTSYLntMAveaD0cnfs0xrhRjaQzUoqehbaEZCZ5jg6DiaMYysXF58tOs5Ie6WSyd0BB7Z82uB/ADlv7Se1sGjlcsvAN/R+4tJJ3tylKbXRXfzxYtwpMBOX/nI3NTtDBXp4T6GJRlk5uN7ODOjzr3PdB3cXTEXUIzFJHhEBAXXWcOgrEsA2Wee3shqy5p7U26NkpFD16SYkdZupNYac+udHdaoDQNoRZOE0Hfl+RRzBvbe2RxGJyfKLVDK9BbAyctVkpTeFlpkzwWv2bW+WQwtANFPuPG/3CF0tHhTWFiVeAY4Qtg3w3OGZyfCkXm4jLmghyr1zeMRZxnx4rbVT9YbBbblUqotlrTIRHVlmc8XUvoJMOHmxSpk9vRmJcYX1GSVpNJdMk0h06AB8eCsc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(1800799024)(376014)(7416014)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?UPCVNA253KRAx1Fz91zQpl04+IpOQkrryV8BPOVfyBKhvPobkps5kfqiZJ?=
 =?iso-8859-1?Q?vZ6op6UyMQHsJh48CFf4Hcu/dFsB49Pty2OwYQHta0cbsUp5eq+J221qJ9?=
 =?iso-8859-1?Q?idBUbQkPAg4lgCA8ELWIA94993ks3HrbJg6evRAQhxLAXL+40p48Dj6PtB?=
 =?iso-8859-1?Q?VmKE5+ynfcRG3+ATwA4nOAtsk8Va9jL7mCsxwV1R7KOBFjyb32YtLqrZLU?=
 =?iso-8859-1?Q?aJh8/2h9Br+sMg7K3vDPswppPWPv8mwpIT976yVKY+JcUTKWI/HmsfeUA4?=
 =?iso-8859-1?Q?xLcKuw9XWqbSBEhgbyAXiBrgUnSvgdz3UKMMXJj4TfBoyhBZAadK4UQ5Bu?=
 =?iso-8859-1?Q?67heqOO0jRFsKmeoBnDKhAPNB+OApvJntyiXlo3ee+FvaMEYdSf3bCA2pa?=
 =?iso-8859-1?Q?bjTZYf0L+CXVbsC3YvGW/oXyMF+m6WdO+ny9/6KxCXxa9b5nlzLZRrou9g?=
 =?iso-8859-1?Q?nH7yZgBAAjtDR+/GjcpV4bCwD1ErI8RJ+1FpoPdPxhfMnS3FgrgknC5ovM?=
 =?iso-8859-1?Q?a1372jsigu7VSXhsA6ni9PjqZ7V3tjNDq0viqpUeR23luhC3sGHhp2U8sh?=
 =?iso-8859-1?Q?iNH1qG2mllWAhT1HoEVhY6Fj7SV9NsuN6HR8+pQuwFtC2fHyYJhqCo8J/f?=
 =?iso-8859-1?Q?ymSg+iEkMSOTpFcqPzr8107scL/H7Y8HGwgyFcP5UeC8pPD5kz7T67brV0?=
 =?iso-8859-1?Q?MF9fZVmd4d5mRSqHDTnmbbdldsVM++Rtkavv8/jHhMI3hP8nVA8sw7bdUC?=
 =?iso-8859-1?Q?o7WFe73NlDsObVpkqvcDNU7qGnrvWCqSI735v1ro3P6FwjeSnRaWPUBHms?=
 =?iso-8859-1?Q?6TnKakuvZXllSwGgzzK+WizkEsKBRHK9tGL9juh/D0WRaXa+B0aEK9zwfq?=
 =?iso-8859-1?Q?Nyz1ojth0LZGstqUazP1jVZh9p/biQKpoqLHvfV18UyXneLpqOQtDq72Ee?=
 =?iso-8859-1?Q?iVpZEdMFXIjlSs2/awPG4UjoGng3L/3sP+eOJdkgIgOZQOsKYiZ7lVJvaT?=
 =?iso-8859-1?Q?FkU+J6Cm7DVh06OxXLMmcItdj74KRPtASH/5jw8vJ9aIO6pG+9kHPw3wxW?=
 =?iso-8859-1?Q?372a/DaPX1V8BT1qjhllyYj4UvlyeCWzBWIV9A7yUZL/6XDUtJSYOvGclI?=
 =?iso-8859-1?Q?8fAk4pPi1ABRCNHESN0Oc0YoZVeqG+L9B3STzcHYqRMS5jUAHZeA3cpmfW?=
 =?iso-8859-1?Q?EpESapz9kH4UUt5zaW9nkQQ/V8rT4ahh+QEtYPaBe0VblqUmU80geVcVmy?=
 =?iso-8859-1?Q?sUXtDFUTnU6Eccb/PLjYWvu+LIFQ9QBJcsby4n84mA0LLpykG6IBvVABTm?=
 =?iso-8859-1?Q?Wyolno2NhbLiM49yLaDz5IockjDVQMecdoLpE9GART1M3mNVAVtqI7xAX9?=
 =?iso-8859-1?Q?BOBaMPbthK7XWlCge48bjvRakz6RVDWR7ymIaJ7kUTbJN69veLfn9mkX+t?=
 =?iso-8859-1?Q?Y1Hm3GOtihBokCfnZBIzOglw0GPd9L0DV6qR1HtAEVSkJOxqpIfrd1runs?=
 =?iso-8859-1?Q?QWSd6kEJcvcbndmsH2+u0AYnw7U0qpziA9LJiS5+m3QR/gG3v5Y1ncK7VS?=
 =?iso-8859-1?Q?SBaaaxR1MsTTHcdqI+pMfIwg3oR97+tggZrY6Q7l7plneqXc3/02si2aed?=
 =?iso-8859-1?Q?eeQkRAVykXGal4pVy+VoPsbMCXZzaB0+N8HzA95GOYhcdHAtBpGj33AL0v?=
 =?iso-8859-1?Q?jW56X26LR0YUgIbK5PQqeiAH9IqhMepS0Ur/B6e/FwikxAkgwXP/icID0C?=
 =?iso-8859-1?Q?khzlKZdgJwgRPDN85wIkihYoP/8HXw6IxmyTuszr9f0t197pmQhjILI+qX?=
 =?iso-8859-1?Q?ieCM6aSsm3o1HtPKGCRWjAYBwHOp0hS0URMK7as+3oIS8aYsachwlhmHta?=
 =?iso-8859-1?Q?YH?=
x-ms-exchange-antispam-messagedata-1: BsGMD14Uumlt1A==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c3b48d79-1e77-4ec9-9170-08df5270534a
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 01:37:29.6314
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LuMbvDZViDNMuiRDIAQATpEE/jq6yJUHTEFyY42gc7TJaks9/NbsQoVUibszsRT7wYkT82Ncpl6A6+ZuGuKtMCybTdxn7WRIBQhN2yxCz44=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB1221

> Subject: Re: [PATCH net v2 1/2] tipc: reject service-range SYN sent from =
connection-oriented socket=0A=
=0A=
> Low priority / nit picks for your consideration:=0A=
=0A=
> - [Low] The commit message's reproducer and problem statement don't match=
=0A=
  the code.=0A=
> - [Low] tipc: Fixes trailer cites initial merge instead of 0abd8ff21f19=
=0A=
=0A=
I will address above comments in v3.=0A=
--=0A=
=0A=
pw-bot: cr=
