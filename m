Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150149;
	b=cbmdvbCoYNl/iQWJb9WCnKASFtnxjmujXMyTfWKgWiFqlEnyi38u1mIA0IcgS1E1JhLU
	 jOM5jYb5eKIDTgV1L0vvtYbcq/0Z09ZjOBkWXqw0XU8MBoIZ+1okl+rc9snsoEYyfKjmO
	 dQMZoK53b6pASewsMkyz79aPYHHl7lP2m4z2pMPoVMl6nQGKAEhFqaeYZ7sT6ur3n2bvi
	 CnMaYdquzcq+76Si1pVK4bIE5GwhHhyMcZOt2J4+GHLMl1lY487LEpJBLEmeDD4PPYsG8
	 9OvVufY+6bV8M++FlvBJIfWuOOLt4aYvjSwPLtEtX2tpW5XY2qdHXC2q3nRoL9QzGng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason;
	bh=rWBrMdV07gTZPWVTw7y80lJvvAhWsE+nZ2nquCjPSMI=;
	b=BaA78lktyl/e2FT7/r3HGgeyBkK/svkPCIMxkxqLskmO0JFo/mKhxG0fBSe3y0jV3Wx8
	 do7WrELJfwo8OBecDkskFUmVQX8SsmkNX6AnvBNMlFjeq8N+WFyN2jTe3o+cguMH3eEKy
	 Ieq8FHaK4MWd3qdH/dqnMnRrH1Gq9/q5JmjOR4C6LeGE28qwQXCsYbmSK5cJIqERgV312
	 ejTwhLvvakOQjOWnrQa0LaeAt9bm5I2T6WZsa2nXyS5KrXhPQfQw/0uknoGEBUlizaMWs
	 ISIIprlRWljrnFrxnwW5WZeHCeuVsx7CCdHQIhSXgunNpTlfY4QMzI25+JHo69yLD8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=RrizuFTF;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=6rJa8Tkr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FA4606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 18:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=RrizuFTF;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=6rJa8Tkr
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1DA3PH3814248;
	Tue, 1 Dec 2026 22:35:28 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=rWBrMdV07gTZPWVTw7y80lJvvAhWsE+nZ2nquCjPSMI=; b=RrizuFT
	FR3t86KaZfSPlSwHyVEwr3mdSeKOZ196B6E6niCS/M9CdvdZGATqev3XBdrySTOH
	QS5pOC0Z1SAlMOouSEOFHBb4KPbTzjkmo4XI+6XaTvOMbpNaL1GhuNNOhyeuTgli
	VJLPWtDPYLKFTyXFXawb2MvATTyCYbuoF6WlYWhsFpGwm6fvvC21GMb6iAcY4tHo
	jhiP+ZyDzoq6zIZrMENHIVnjRU6m6Ew/eyDt59BjSWne2Zj/QGmu0RzglgL1svYd
	3d8EtD3/lvN+CYT/JytgigfIzZhFrr++fyj2xvzPyu06eQG4hrcIqGHNeTwX/e5L
	HIGwuJQ4p+cBKKw==
Received: from au1p273cu002.outbound.protection.outlook.com (mail-uaecentralazon11020137.outbound.protection.outlook.com [52.101.159.137])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4j85p623rm-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 22:35:27 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f1hXG+EqGgdZ1q+/1rH3f49PcwQtq3h94mJ0Mr1r5Pm8dhgCoa52LYVkmlF7EsTPhoqZq0AM8vY+6ftZRW/lUK1SsHxXKDCBf4bGf50eQ9URp0wC3FOA2z7lFeUr0PMsOHQu41EE39TZL1OvXlykvCqKtRM2/Zg8ErpJ68VsL8iztMSNGmdghyANF3zKDPr6SmRsb+ouEM78nda7Wqo7iTZs8DJwHeDDMP8hgbHc4V5WGNQZbfMJFjQjUrTFAjiblT4RfEeSQyrZo7a9guQSDx690iBWyAsmyUqj4GJGMywpF4XnKxU+TxfaefhZSt3NogzOF8rIUBFm4rv3pW9o+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rWBrMdV07gTZPWVTw7y80lJvvAhWsE+nZ2nquCjPSMI=;
 b=YpIMVAASXkAGHBDs8BfP4x7A+s446PaAPjEA2E+p0M9GizwNpez8FFYqkUWDd0R56n07RKQ9Ef3jNS+5sLrt22OoG9pcbnxPfkUyWAXqtSO/gHTOgTWPvGFfQ2tkGiEJt1BCxLo4Mf4TTCblCg7MkuZ3i9iWBOSDCm1OhpVCrfcvJDP5rlH5o6DbZ1vVEVBQQb5r721l58IDN9IFfzOYnm3Q/bXXgiCivrM4xX8U/3++IkY9uYKxCqIWX/KDr1NAGfu1zjh6hdWaHFKfpECxayvbf6oWdWDaGkkKJgdl8cix3w5wwX7gaHLfJFY1Sxw8a1PT7RcXWF294nzDYRo2LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rWBrMdV07gTZPWVTw7y80lJvvAhWsE+nZ2nquCjPSMI=;
 b=6rJa8TkrvJLX7mFYglfOOYLykMZIYdohWjuWHlB1u98jubY39DXQoLRSvnud11gv+xifGxLTkWUKlwX+hwrH2Zb0cnwxhGVY7xZlqhJEWpRXhrLBGghVETZAV0SEjF8uvilcBaIUdrEBRxiTpTUHb82Z5fP719tRvmRVzeyz+fA=
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM (2603:1086:300:3f::7) by
 AU1P273MB2381.AREP273.PROD.OUTLOOK.COM (2603:1086:200:6a::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 18:35:25 +0000
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711]) by DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:35:25 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        Timur Tabi
	<timur@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Timur Tabi
	<timur@codeaurora.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: [PATCH net] net: qcom/emac: only disable the clocks that probe
 enabled
Thread-Topic: [PATCH net] net: qcom/emac: only disable the clocks that probe
 enabled
Thread-Index: AQHdf9M/WZsyMen500unT2n2vMhOjrdEqFkAgAPdaoA=
Date: Tue, 1 Dec 2026 18:35:25 +0000
Message-ID: <40884A88-E227-4C06-8669-50041DC35AD3@mbzuai.ac.ae>
References: <20261129-s2p-v09-v1-1-6b488c52f34e@mbzuai.ac.ae>
 <179593764092.3305.9171344435636509835@kernel.org>
In-Reply-To: <179593764092.3305.9171344435636509835@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX3P273MB1075:EE_|AU1P273MB2381:EE_
x-ms-office365-filtering-correlation-id: 02a49d87-2e7c-4a09-024b-08df4fd9ddcc
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|786006|10070799003|366016|1800799024|23010399003|4143699003|11063799006|5023799004|6133799003|18002099003|56012099006|10067099003|261028144727099003|261102123227099003|261021135927099003|261021121427099003|261021130227099003|261026140227099003|261026130827099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003|261022113327099003|261022115727099003|38070700021|22082099003;
x-microsoft-antispam-message-info:
 1tH3BeXE9xp7qlH7iDfyotlR/FOzaVL/Dnv6WOSgMU6aOFr5JHoEI6nS8SjBMOYGm7p93tReLfs09Zok4HTBtlbugjEXezrtZsGArMRDCOCz5G5piiMKDMz6Q4cJU5Ghg+pXp9S1y/JrOGvNo3se/eiBDbvwgPJhIqVkVeAUNWLmbhy00vAj8WdAwuTYAzrDsQR0XRO3/3W31htwd47qOONq4zCEbJf56CEYX/7YyhPWyWE02QWdwpmX4AT9pPAmLn6mfVoCyP+L1AuQ+5VDtT+EN3KZh7Qa/oA2JoYCA6CYMVqL2xVgm6t8aqyGNbLWy8LkA/riZrzVEQ8+yS1cdIRWSB2dumfuM4g/2uYMz0rIC+zQSR/8to8DZGN5JG3LsfYRcNPUgZvmPmLczJm/YIMY/Qs94Zh/4aF2SySfcFLnu7YzKXlxooB2KF7xwOyM630fMfW/5dWCz/h4Wiujp1qH1Sx0+JoRU95Ezg+kmVmP2cW/IVBjW7XsitHKEiqT5/J/0fWYmppf712EKn27A7xt/YP2JJMQaOdlMFrIYknXWuZaK++mDJ8oGjrVjEJ9yJvY5VbQKM+kqFwaOf4hnilDiFIo0FhEP7oA/hx/qztLvWo2ga/6ABFNIbb3bySfdrdwX3eIZojWGH1VlqzkOUtqtgHY+2c6jShaNyuU0+oA+xkBM7t7rxG0Qw3ybHlMMeEB5TpLthPnW3gIe942V2JTx0JShVpGZVrA4ACMipc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX3P273MB1075.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(786006)(10070799003)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261021135927099003)(261021121427099003)(261021130227099003)(261026140227099003)(261026130827099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003)(261022113327099003)(261022115727099003)(38070700021)(22082099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?BUdeqa2NJRwC+vRk2Az8JwR1b0Pu/aozpqYXImJsmwm9tWQmOD7mFVA4eKLr?=
 =?us-ascii?Q?OjCYALttMyehrzfFmpqCASMMIzv5SmpM/FdiIWQ27vk8J6mXhNK3C3AS8Jda?=
 =?us-ascii?Q?QN2sH6+oXtz4gU08ItRjFM9RCZ/TW3StDNUWDg2AGlHbC3oTeGOIVhvgtI9N?=
 =?us-ascii?Q?aTGCbQREIyt9AODsubJJrVGRLEmJ+opbdzOiCes41QV991NFOQD6ylcaMeX4?=
 =?us-ascii?Q?LSZM9hGXpjBW3WiaTfjYGgnrwhgHy0m1XNzPapuhcWRzRmKqEFXxh7tY4HkJ?=
 =?us-ascii?Q?eL3UWBP7feuyKGaz63R+8vi9sr5fZW0YI9ji9ZOFT3QQ0ONVU4pDgEYHx91j?=
 =?us-ascii?Q?bc5NhXZmJRPlIchW+lD81KI78BnTkEgJRB2ucOniJrS92TtTz2ZmnJTJfLfc?=
 =?us-ascii?Q?Q3xAzt/mN853ubPSPUSJvxkT/BNusewqsq0Wieht0j0g25ZFkI8ZfIe2KSQC?=
 =?us-ascii?Q?BX4U0CSfJez6fwDbRNjwyH4/EZZO3+Ws/rtxTscA6Z7LVGLWi6JvvktMCdcP?=
 =?us-ascii?Q?/h7cHxhFSt+62POgiyce2BgRlSlxTkwEKWFQJNSXpeiCnxGImlu6lChpTJx2?=
 =?us-ascii?Q?0kw7fntRmJxl5qfqJpZ/HJSnTOh/AnK9OKNoQAmNG0Lk7AXU/g6SeuZ3oEaV?=
 =?us-ascii?Q?UjiCk33weA1vtPaVuE0ehmW/l4GlDB2mGT/U/KVYDY4Yx8tbN/73+Hf/cLgX?=
 =?us-ascii?Q?ZVgcIdvJna4LKrheqyhcqyS60e9pVtLDE6XQPlF4+LrpzWa55CC7EqYy56Ut?=
 =?us-ascii?Q?2hb69IgHDsywa/d0R59SgXAgYmmZJPuLGQuUPCSA98lEKmULVYQ6mfWKFuYA?=
 =?us-ascii?Q?FOK1kUC5j0pFl6UMQe7D7g6AnMGwzuo0kauhvg6HuZP3wqH09Gul9bvcg0pD?=
 =?us-ascii?Q?Y9bijoeduw8mji4Jvx7U/cm+vTB6lImiNH3NPpRxlG00iELH4TODmLwAFoiD?=
 =?us-ascii?Q?kZDOKnURoRxophL6wGe+IMBjGMmEis3lVoliABgZgMNJVI233X1kwYWcISrZ?=
 =?us-ascii?Q?oP3JxWxS+Vq/e4k9Lj5pH72ZX0Gi1F2i6a8eCEAK3KM7/zCtMvyUtRXTq+Z0?=
 =?us-ascii?Q?uNDgq3uTC2tBYxDfKwac4FbljIiJ41FU3f2Sdf0d/1Pa/CGb1yiMlQQJvbdm?=
 =?us-ascii?Q?wOzcBLkkTwGO9Cl0qJE0o2UwrNRZDuucc/VSNQkit+W/E7m8hpbs6msDSn2C?=
 =?us-ascii?Q?0hnIhhIGKpmM0e/gnhSYLozHASIe+mmURuQkNluvGXboJP1NV26MR9m75D+B?=
 =?us-ascii?Q?A2czj+puwxRkEYvJ7Xh7/vQ6A8Onu5YzcTI8VzHxk1ckkHZLcESYtA2Qn7m4?=
 =?us-ascii?Q?3LDD3cUT8bZpuwAbBGTQ+bYhTwG1Sdxm/iUW6P45wNZU/xlK0g+TQpfOZQkZ?=
 =?us-ascii?Q?KBvyEwcOJPK7/aKFYalnLFcswXk6E92lvSfqStaAQzNX/7ReeiykUJOKMtHJ?=
 =?us-ascii?Q?BMAqa3YaLaEcpMWumKIhAOlfd0RMNm8P+VgKD1V2XcR3n9MtklK+xm1xKNWe?=
 =?us-ascii?Q?GOVjSqn3dNd1Z5fQRqzL0yDSzEI5b/rQK28zzF2PzyzkiCp350HPZOROtQZe?=
 =?us-ascii?Q?8XJGBPCKaMiWUlKsTDO/RtXNBsSo/92DPRY1DIfRQ56iDvVaGA4VMOMfN+Ul?=
 =?us-ascii?Q?mSZZa4nlPgkktfUgPr7wlR8w70Ko3Wj1n/dHUG2dScTgMNAk+V50/kCmXGAW?=
 =?us-ascii?Q?Dh0bXGmeZPvqzL+VvXWCkNqbFLl0WOwgEKZ3x+ValMu8nvMddFCysFrtjoAW?=
 =?us-ascii?Q?L3RGjCDsYEyNdpP9j2Pw3ofNxb85scgx9uRElo3akNA7Ocrgg7z5v+1PlXva?=
x-ms-exchange-antispam-messagedata-1: x7PYZGfrhXaM2UfytyX4nvRSzd+kyqtrBrI=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <A5A5C2818939324A8AF2AC95769DBADE@AREP273.PROD.OUTLOOK.COM>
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
X-Exchange-RoutingPolicyChecked:
	jUav/ni9NKCIyk0y8pD/6S9zrR9vLDP+o58zOvQn1ucqzgSO3tN3Vf+KpTXSAsmEizX5MLeEmscjZwqP83DN+mPcu0edeF23Z39uGhxDM4u/Z7MDrFfUz9c6qoEKmGOhP6bzSGt8iQFxI6Gf3tYE0RHFfsIlqYQ+O/yuhF3zLxzxqqvk93Pfk9vIDJkys8Wj6YAzYtWiQfKCSqx3GhW6i2zColvGdn0M0JioscZyeiTRAAokcivRvK1zM3BG94rhAOXXBuKRX4lhNfLUmXCReuG6anEHfJnc7n44OWMfIe1TJFg0SHOM3If0/YDdzBLN6hMNBi5DU1NWRDr7P5nvrw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	YXTIUjTD5nLo0TWWaomUcK2qbRDO6u6vTtB87KBw4DwOeqsK+fJnI/I8+3EMbDynsoaBcIPMv71ynkCx1alVStiiblWWHy5k84midUvjlJP9cegdIjXEnnmQPF8BEb6qTA6PkhR7VLPdLN2IkF+NoSRlx4NkY17kM9s622JylLFvP6vvSWKdTknK6ShrUY88K/iuwWRznU+elPy0PC0cpK/dUqTKWogR8FJnbTx0M0yXbOF0aNHSBnSI9xIVY8X22jgqATzSW5W22KzbOkBHZ6IRok40WdN0a9wGioKNAt3jJOL2QSYvQL3ezI/tjET52xnhNnz7L+WVYZuJTDBJGPbduYnBAyunse0GI8u/hIrEglCuI5W7VypcTjFL+yFWQWsUfAjb2HMvBPSkAbNgjtij4zJBIw7mXPSQKwphO7dnFgFIeIvFZN2QPyO2F4TklLrlxR3TzaAXGJKVkw5/XC9mSIDsczUu+4pbBCyRIu/sP0qEJ0J5bpzuA8rfTLMzbIYbFVHCh/b4JfDFz8zUkYpEpzo8xykdpeq6J54RORBSm77sxJRXL6cno4GdpBJc+vh9xIQZAyvIqtlpl+JfENAIb+mxldsqIWbi5be8ugUxe6u/Dy2nzy78eUpDDvBT
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 02a49d87-2e7c-4a09-024b-08df4fd9ddcc
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 18:35:25.6908
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0xuWqKl4EiyvInPHfCL7FBcCXv5VyTCF1DroW2QZyHfMKDx1MAkFgvbPxB0yCCEZgqesyEkpPUSYHV7n4d72FAFOL33rPxUmktrnWnBcTq8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AU1P273MB2381
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfXwsyB5HnLwM0M
 tvRbBWQM3KUtuXgmOYuD2/+ztJteuKGpxgye9aRl7bjr4EJwmpx9DDrvo98UJX5a5t87/uOe+9F
 JlzlvUMFRVEh6YF37uvXWr8/K4AcDb8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX7CHI7lP4e//O
 oTkCba4L56O/aXeCkN1w0uwHEQ2/XDOuXVLQOX0ubxcG6FYuL/ftBQN3m2qwmcWaXCDsTkQJ6hE
 BlzPguI+waw5Z/W0JJX0oY2TKM+PT9hF/+/gVYmdVpb2DlEFynF9LigW/YA47s/ZDa0igqZIkgQ
 yGeBJYZin07aKNyMskcueO9Ustv93gQMygjvYNbhRrMmibLvEBXCqEASNLdxQiHD5s94X84z0+W
 2iHqdxGewEstRGhWL83e2R1AyuJLJQHPgTFOogLG227xQXHvfxnFUmll7IzML2vunih2IRLH+xc
 4OjFurdg7CZA0dCfZsJJ7eNPIsqHlWEaXMaThXHJh5Zh/e4GRMXKsNGStdeRlOFZXFJPAtYrU55
 tHlPCNYMUsxHoM8WEfpCuvaDyNAlrLET8uMGNf+2yTgzuoICG9HrYqV+1Iikeuc3L/zknMvul9A
 tjyImATOzd/4ntHpJ9A==
X-Proofpoint-ORIG-GUID: lIaQ_FmuX5iqU6HOpDNgpgz6ObYdjj9q
X-Authority-Analysis: v=2.4 cv=c/c+0h9l c=1 sm=1 tr=0 ts=6b0f136f cx=c_pps
 a=Xf9cl28oHtMfzi5FYwYYPg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=VwQbUJbxAAAA:8 a=dB8PHGjO7sGQ_G3cikUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: lIaQ_FmuX5iqU6HOpDNgpgz6ObYdjj9q
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe

Hi,

> - Whether the issue was actually triggered, or is only theoretical
>  (e.g. found by LLM and not proven at runtime).

It was not triggered at runtime. I found it statically: the CBMC model
checker ran the driver's probe and remove paths against our formal
specifications of the kernel APIs (spec2patch), with the help of an AI
coding assistant (Claude). I then checked the path by reading the probe
error paths:
after phase 1, every failure runs emac_clks_teardown(), which disables
all seven clocks while only three are enabled.

> - What hardware the change was tested on.

The change was not tested on real hardware. It is compile-tested only
(x86_64 and arm64 allmodconfig).

One more note: this patch conflicts with "net: emac: Unmap emac phy base
address and digital block" from Wanhui Fu, which adds a label at the
same place in the probe error path. I will rebase on top of it once it
is applied.

Thanks,
Arina

> On 29 Nov 2026, at 11:34, netdev-bot+sinfo@kernel.org wrote:
>=20
> This Message Is From an Untrusted Sender
> You have not previously corresponded with this sender.
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
> - Whether the issue was actually triggered, or is only theoretical
> (e.g. found by LLM and not proven at runtime). If it was triggered
> please include the symptoms, like the stack trace or kernel messages.
>=20
> - What hardware the change was tested on. For driver fixes please
> mention the device (and if relevant firmware version) used for
> testing, or say that the change was not tested on real hardware.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
>=20

