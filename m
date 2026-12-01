Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796149775;
	b=OoKvg0evAqOz0OV6ppMV74pgmA3wh/JOJNF0Hgru4JFAEcu/MXSUa1TX7WZJjdQum5Vg
	 5S377YdexCJ4Ispv0vjpFk8TDXJOL3ey9VtUU+cM6b19pfNw/T9xjVvA11cPjDfm4rq8p
	 dkYnh1s/rrnKPbhuX0cbF0ceb4U1DXUOUVCg9J+qrPxAeUXcQL0vqcNObkHA/JZkmrIE0
	 C/pFDtZ4cDkSr1N+Gj1xGBZ3+18KEsz6CQpzqgXShjswwAty/CTTAU+9AKeZbFuz1KN55
	 S9hgTStYYZ+rC2ZI8OnoEbB0Oqs1639KRbmJm1DtypaybTMuz0Z6s826PM0UDbwCKVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149775;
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
	bh=ecbt+QcuRR6FI/wFcwDbvrasbtS1Om0o88Ui2XFF2H4=;
	b=nkS3T4LCXDP5WM8TuCAnhze4kox9RegqrHR6XM31UEIkfMorj1ss2w/rQqM8OK7wcwQh
	 tbzM6OZfVxv7MPGz/jYi00U59YtQE0F5wbof5KfI3ZDHZHwxs044vix+wqJy2czK/MSut
	 d3dSY9Ww2+QGRjxOhA8DjpJ+sf/9FbNnsU6HsGDveZfjyLhjSoghSdTJE9nMIIzDrCl7G
	 hmU+dNRH0NuTl0IGGsRK4SiNaMrtCxb5Q7kjLOXUdnahbk6I6J34O5JWCEXXLS1d16m1U
	 ee/T3K0ADu0QGzJ5nMuVuIfI8C2ShZWtAnzM2lJSFIdynhPJQwB2sx8YU57J0ER9H3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=xA1Z5vaH;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=n8jC8pGm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAAC606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 18:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFAAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=xA1Z5vaH;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=n8jC8pGm
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1DA3Ou3814248;
	Tue, 1 Dec 2026 22:29:11 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=ecbt+QcuRR6FI/wFcwDbvrasbtS1Om0o88Ui2XFF2H4=; b=xA1Z5va
	H0qNpL4gHPQjpKlpFYjeAUoUyWlJyLC73NFrTT1gQw8NeeYwccTO9COYLeA9pm3Q
	mQpX8GGF5StmgK/WCSdPkNZCtuxtaoY8THHXghDxfhyx7ON1I9zII339U31AH195
	eAvo0HwkXp57qSbNn2MLyoq24+DoGck31+gU+wbX0X7/Y2miWnH6myL3iZNSmwcq
	wHdUv6RhtoJHcWM4BlxYHKvgD5vOVjnmzj4ggO5tRM44KiWUYUCo20+jZSmLETDz
	NTThheMPUADeZxQsMqV57Wh5QXeWYJniQFsKe/3/1dSw0WEYzVrSj4BxdKA6VMhv
	+XebnqY0+b/na2w==
Received: from dx2p273cu003.outbound.protection.outlook.com (mail-uaenorthazon11022088.outbound.protection.outlook.com [40.107.55.88])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4j85p623n3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 22:29:11 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZOhJDp1iHus/gA5C7+WMtjPaAMAI9uQ+5NMlCPhy38fie3+CbIaqDnCY1bz8qvJXOjt0jCzgytQY+WZc4CnBEMqa01mRZZjiUWW4eD3jeQG6a7P//Xy4iyk8Zp4ConxUuhao8bWIGYzhmpdZFuzVrgvFL7PBphraaj5Vg79DO7Klqw2viFHWXlmIg3dShVpXtgFLHdcRuDj+BHActVrp2vtNWxhwKlsQ+iTTAKDSaAXfIs7L9KLP5Gh0UbREZQLSzoUpzQMUXdNjhfRfPt22Yqa3Jb09uOoJ1q3gm4QAivazYIeoNPzTQVzza81LnQ8KPre3VFnbDkawzIfdosKYIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ecbt+QcuRR6FI/wFcwDbvrasbtS1Om0o88Ui2XFF2H4=;
 b=TwatpJUF/Ex21g3I2rN9TUhkAocepqp2GtJJIxzaD9PFHSzEzs/3Y/fZZKYDK+DTJNw5I39ZS3f3EwdudgnQ+0anEg+Hw1M9WAvEvm08Rj7nLw+c46aUGqv1iQF3BK/Pb+KLHYXXMdB2wzibQY8qfvLiCL9Vh59ig+SgwoOUZGGKCj7PcBINKps+6PaJyZy5dhL+z964M1UYc0lGjXaklrwSw1paPG/8h7FSL71bm8aBC5BkvRTlpLMf8fNq3gtVO3SoiGAJhIU15139dA4FrQwkWZHEC9xwlsT5KUAus7LVkUAzHwT690+dW0XqY1QbxdKvwVEYlR5QNQUJxO6kCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ecbt+QcuRR6FI/wFcwDbvrasbtS1Om0o88Ui2XFF2H4=;
 b=n8jC8pGm0EVrSj5weFELy8EsJTvQDcg68YCB4QVXjAaIRtMegybqY/kwl4W87+G5Lep1O2pNioL2o/1XJtZqvSGHYycf1d91/Zu/N3JeyGkmzPjWyCDkFjzS28kxxw9XLNl+69Naxp+sKcMf4UTQNWJINGjLp0mKwkn4iDCezas=
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM (2603:1086:300:3f::7) by
 AU1P273MB2381.AREP273.PROD.OUTLOOK.COM (2603:1086:200:6a::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 18:29:06 +0000
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711]) by DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:29:06 +0000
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
Thread-Index: AQHdf9M/WZsyMen500unT2n2vMhOjrdEqFkAgAPbnoA=
Date: Tue, 1 Dec 2026 18:29:06 +0000
Message-ID: <89B417F3-BA30-42CC-8D8D-152931ED9E2C@mbzuai.ac.ae>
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
x-ms-office365-filtering-correlation-id: a339dfbf-15a3-436b-e35b-08df4fd8fbc6
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|786006|366016|1800799024|23010399003|10070799003|376014|38070700021|22082099003|10067099003|56012099006|261026140227099003|261026130827099003|261026121527099003|261102123227099003|261021135927099003|261021121427099003|261021130227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261022115727099003|261022113327099003|18002099003|5023799004|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 J9moknIbi8ORZPJourUVpNhLkyh1l7Jszum21a1knyYmbTPAJCOteZ5CvCWpGq6tRXLN0ugYkGh+WhMW3QK1kk0opO1yZiamlBGOxrqbrHqapKdanly+02OKaOTK1JIjLiuKArKNCOlTC9riQGHZufShEnu7ICJF44/hAst54dGTkAU7LPNAgmBMvIWFCVq8czGNVaWxkKBdQshmZ022L429bxMCqkTRRBVE/EqKEfcoAgOVxSdANE5zA1PCbXGpFFB/9Rd0voR7So2/FTWybuM0ds0aO360MohM2Irafo+XEwJwDkf4BZgn2parjMl7HiQ85h9y62DBrcXgikQWaWTzZLGekZ0DwOrOXRIKF3yU+ZmDKtG6lo2uPjr5tY845e1RCo0leN+BjWDzd9lqqosxQK4kXlp0uj+fZoRadMNZtD7XWgcrL7ZFTarRw9f6S/SsIjVgVm5gqt5t7zz4MXQAE84OW3kM6z0BC8CETSw10rcnOi0TFXKQPMB7VUzwG0aPdp2QEaPHLedzWogdTVQbu2Vme23Jgvr5V6Fa7pEEkDR5Ql54VFPB447pFVx068JDbsqg+Ytvg5lQgNEOvOtue9Nl6J/d64N+Y9sP5cOfvX29nlg5Mx3+V3M3vv/ryrGJ9GIA2LY/x4iNtUbNHkAdKHixEhoaUCkLZ8Simx9QcM9QchbM8kCWUDGVzFMY
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX3P273MB1075.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(786006)(366016)(1800799024)(23010399003)(10070799003)(376014)(38070700021)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026130827099003)(261026121527099003)(261102123227099003)(261021135927099003)(261021121427099003)(261021130227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261022115727099003)(261022113327099003)(18002099003)(5023799004)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?MV/uhBKPKjrLgveN4Mu8CWIjUNnLOm1UeqOMZ+8U+3ZZOFvE3bdlr+EKQKXk?=
 =?us-ascii?Q?fxHrs1HMtWTRy5zI30COgVN0b0wpaw9cZTwB8GQChbRMadHuQXiTWRoL61w1?=
 =?us-ascii?Q?Y80qrFjUSrO4JRxHF9T+T6iP4gAbdId+223MCqJIPk9ylwgEDtTW6rgnPGgH?=
 =?us-ascii?Q?TIFByJrQCk/bp1PAGYgO3rgZJZp5S2RtZqSnnB2IdWSMpSeWdtk45CMF9HY2?=
 =?us-ascii?Q?T9iDpQqulJVg6g2BB5WNok5oDkMlmVe5WVWm/W3xH4Fud8fF5GB/8gyaq9zg?=
 =?us-ascii?Q?7qeaputViKAWf514gZc/rr7fEoEQFQrJMrpT63o0+4H/Jbx4pMuVeRP6NLl3?=
 =?us-ascii?Q?gNi9pa+JxLm2MjOtBCcfUE/B6RA0cKHKRDQUXSGBdEKa48aGCv6hQV1PDk76?=
 =?us-ascii?Q?pxOJASw679bWFttN+MvSzcgReBtpJg3oa0uamZPpgoztiDFdZCkluVkE1mil?=
 =?us-ascii?Q?GXkVwT8Z9Tk5JbhnJyePqjP7FAxGSjjyPaLYYvRsAPVNbfpg7mJXMmLbgQtk?=
 =?us-ascii?Q?57mrWebsllKRNlyOQPUSjAaHl+baacOnLwZBaIkmlYSul5MxUcb3mfE8BvLV?=
 =?us-ascii?Q?HOS/G6G5SzEZFL/Hg+oHsPA3Yv8ZdKx4zIjtJMRMdrQ7re5TrCFg0om22WFm?=
 =?us-ascii?Q?xHi4Z1Op9y6WdYSEWyICrcOTk+E9hKnPSDTije3gg/t3+ITf2FW7SCVNFrBK?=
 =?us-ascii?Q?XyayyrD+JjgWmIv9gRqCH7a1shVp+1lYj6/ppRtSuCv9WwzeVGLGsTosIWFE?=
 =?us-ascii?Q?bF0M7SXDmd+UHNpf4CjzfhmnOCYjQ0qh1NIByJhYudvVcw39c93/HCftt/0Q?=
 =?us-ascii?Q?4ElC8bMedYYgmj0KAmOBBfA6hLd9tJu7+hSmTfMQxhxR8H+Pb9YjiPAwioBg?=
 =?us-ascii?Q?4vyu/0IQE86vbUP+h8CeGajs5exGIxJspI3O+t7lQ3dRMFkxOHz3lQpircay?=
 =?us-ascii?Q?N+d8PL9FQygaz7Rq5dH92lQuOgDrbuhi28UG/mLmRvXkjdV7ROXH1IFa04az?=
 =?us-ascii?Q?1npb1yU5a0SfA0WQAHNvRfmWQZqQxSS5qwfbCuSAGKcz7YOXn2kofXHS0fN1?=
 =?us-ascii?Q?cdjog32yO33bEfIvGKC2p+QBN6/tltIEhKcKEwiYEDJPfy+QukVNtG66C7XK?=
 =?us-ascii?Q?SqUm8ZXAxriBQ6SgZ/QHVi+b/AfTMapla4b0AUf10Fb2R5iQtErZGF4PLJL9?=
 =?us-ascii?Q?BhbVe1tpkLpyduuoRLcqjgXb0IH+UdYYmc51Cv69vcYnVKyB7S/qPmMXVSle?=
 =?us-ascii?Q?k+yfg1yLoADg/bo6BhMEw2y/N1mpD7DmuzVDfv35aBLfrxA8H2GbOy9BvlLH?=
 =?us-ascii?Q?MkqD3IKSpVlcd9xQE5hIfIql/HanMhjn7w1uW/L71Mcit+5tDJMPCg3yGkDy?=
 =?us-ascii?Q?Gh6qOKbqdhnYNW1zfV7VmoJ/pqdbuDGVgpzL3AsAgfpq/h34jc7fA0qyAV5a?=
 =?us-ascii?Q?VuBO0W4K18yz8xR71+M+Y2B1OQ9vmcBO2VVuk9CAY7LPIcsWMvH4QvQNBbbL?=
 =?us-ascii?Q?gGZNSy81tS9e7c2Wu/G+h9AvMJKy0VH3oxwWEDEDxSiCA6RHlXC+UZotUkD/?=
 =?us-ascii?Q?VDzI6eEJdla/wMEdV3pnwH/H6PiJzivbcfa19IRcPKhwdlwjjBKi/uAozDbr?=
 =?us-ascii?Q?fjfuPt6D4c7SF7L+Rultk6T8mau+cePY62Y2Njoes6rF38b79ghjxE+b4aRd?=
 =?us-ascii?Q?pxvnroUQEATzbSJwcoNKWXqykUNjUd9W6x7ioqJQTYcNA+x97lijA3cKtlfA?=
 =?us-ascii?Q?fI3L1ZdMPmbKZ0J+aLYMfTdsmvVbqPn12bE2DRnF4+rKqzezUT0mQxMhe9Hx?=
x-ms-exchange-antispam-messagedata-1: dIjEba9HmLcdYMluCDWF0l4hgegRe3jbVW0=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <3884AB15B9E5C0488DBA4FBC3717CAD1@AREP273.PROD.OUTLOOK.COM>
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
	X2S0nf7Z/J8QZk+ykhvcYS5e9MBd9E1NnhqipDqMMujzFhxaMQQfKI8TcloxAdM/jVlsVPLho/wSXSQz4rgjYOXwfUXxaUid1MvIzoOWY0F1L8BQT0wT+CMMm/q7wzLiDld9C9pxpyndkh8hAlpdysZ/fSJTaVCuTIb8T9a6PNCqA7FW76MmeuYfSIxnMGbrnL2vfzi1lP9Npp5R0glgt1MThaS+ybzmqGkycXwInHfYPalzZ5o8NTminuakZCJKlo2z67FuiOHiWFiXcjrfSgJH634hqbXS10jKAGUljA295NCNtVxvNa6u0Heo4+Nu8tHWKV7FawwTeJrw6nEwEg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	noyhyKwgXm8SuuagGQ6AtmeOB7W86dt5XpRU6e45ewcyjr+/Ur+vcKZoTqVlcrnv965GWPJTWVCYs5jM0SzJg6SIxC2FsF7/Uk4yF52NlRMeJrs2EQMvwkypU/40FBDyw90+1SoMjnYC1TUdqqIdIaktcSvkzvG4wYXBxqj6bk84e7yUOA1pXWO8sDKKVjAAc7kL7aJI8kFOOzjRBUBsfk81F2/RWivEPyNK4+d7vB5X5gpFHV4Gghhz95+GoseZh3BSPUG8cPLjDu7ezbJkS7rUMExFfXqr6U3jPeMHpJD5JRX8R3Bq3+YhL3JrylKn+uqtn++LWgIKv/BjICJ7tXavVQ4qgkQ8zWHj3LjhGHgnHW6bmHsm6iitTHfD9K8gv8Mg1lJxeYba2LTAEMC0k35AqDJbsXgOSSd9oLRDUVH9z0im+ANMOjfBA/Yq1R2z3V6l5OJ1OvB/c1tboZSgDc2j1iYdax7BAn2XgN6D3woaTa7hSguyWwl7YUzVfkEkvBlBEkCSJCeXquIBhfbc852YODF5sAwMPFCKA0s62WkOCGU+DqTV/lcZAUA+U5CDlr2VXk4Gl2RVtfS7clgyhL+ZlEEQ4YXFsjcHyAob3sDaRrpbnT4c5bEKSokFuw6L
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a339dfbf-15a3-436b-e35b-08df4fd8fbc6
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 18:29:06.5116
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Recucc8pvn5Ro6T3c2pe3y0Afrm5y+RlVRqnYjj1S29T+SUb8BpHXeJAIEvYs1uXCktktYLB1niLZ6e9UMJAEtd+dtDmmp4QG8+LuzXWwzY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AU1P273MB2381
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX5BF6GtjrgsOt
 lffRGVaR4WzqF27JjLeIm+yEKtEgbWHhYLmxFESUVGgqf53+CGUdnvY+9WQdyNW8AFH/ktx/2hs
 3LwxGOWnsz3/7IQKjSuSndLJgk3/12U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX4tVKDZ6sX3wT
 rg5wJzFEZ2p+uks0YxskzEHeDP5Ro6WjyaI7XTvkIFUpQSnaZ39lpAAPO/LV+bxTIMZ1c8FXgOR
 3wkBmFWOQlt6QSue4YgpXC5SsoiYcceozgvkCsJRXouih9otg8wh2WwNfjIzkJuSagWkiFDgRUw
 3N50uKcrTLtbgs+IvdriLy8c1a07WkTFm8przvwDFRtR647RKhIu8K/2CJmmIvudjC6X2FtvOZp
 cRZfffNp4EZTnqnIoFqnzY71rzFH6dbnVLxV8AHeNhrgrl8RIU/HJ2aC8yd8A0ypjAx76JPO0o/
 4cfN4P+90CrtbEb1JziTj904fHl2c+Dk6sy7UhX986hpq/es+/UobiaeIQ7vP6IX5oSoVtQOPsk
 Yssd4PI2lagIl8wBPyZ4sjpX5OJtPRpdvZVnR8Cq6jorF7kLpCoBYJuFkK5btY4McVrQDrWxofM
 SA+8m7ugiQDATi0c5kQ==
X-Proofpoint-ORIG-GUID: nueJ7JglY8riQs5i2ti_VlhVYFzumSB8
X-Authority-Analysis: v=2.4 cv=c/c+0h9l c=1 sm=1 tr=0 ts=6b0f11f7 cx=c_pps
 a=Xf0r6mBTk6e+y9HSEa4QfQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=dB8PHGjO7sGQ_G3cikUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: nueJ7JglY8riQs5i2ti_VlhVYFzumSB8
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe

Hi,

> - Whether the issue was actually triggered, or is only theoretical
>   (e.g. found by LLM and not proven at runtime).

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
address and digital block" from Wanhui Fu [1], which adds a label at the
same place in the probe error path. I will rebase on top of it once it
is applied.

[1] https://lore.kernel.org/all/20261126154607.4112077-1-fuwh1120@163.com/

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

